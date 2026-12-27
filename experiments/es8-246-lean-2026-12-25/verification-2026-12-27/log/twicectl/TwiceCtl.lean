import Lean
/-! `lean --run ReplayLib.lean MODULE…`: library version of ReplayAll.lean. The replay code is the one of `Lean/Replay.lean` (v4.24.0), word for word, but on the bare kernel
environment: the wrapped one does not find the auxiliary recursors of nested types and stops on `Quot`. All parts of a module file are read (the core library keeps theorem bodies
in a private part). Every axiom is listed; the list is compared afterwards. Controls in each run: a false theorem and three forged inductive types must be refused.
Taken over from later versions of the official file: #16717 (`all` and `ctors` must name stored inductive types and constructors, the type must stand in its own `all`, and the stored data must equal
what the kernel generates) and #16894 (constants marked unsafe or partial count as absent, not only as skipped). At the end every constant of the module must be in the new environment. -/
open Lean
namespace KReplay
structure Context where
  newConstants : Std.HashMap Name ConstantInfo

structure State where
  env : Kernel.Environment
  remaining : NameSet := {}
  pending : NameSet := {}
  postponedConstructors : NameSet := {}
  postponedRecursors : NameSet := {}

abbrev M := ReaderT Context <| StateRefT State IO

def sameInd (v w : InductiveVal) : Bool := v.name == w.name && v.levelParams == w.levelParams && v.type == w.type && v.numParams == w.numParams && v.numIndices == w.numIndices &&
  v.all == w.all && v.ctors == w.ctors && v.numNested == w.numNested && v.isRec == w.isRec && v.isUnsafe == w.isUnsafe && v.isReflexive == w.isReflexive

/-- Check if a `Name` still needs processing. If so, move it from `remaining` to `pending`. -/
def isTodo (name : Name) : M Bool := do
  let r := (← get).remaining
  if r.contains name then
    modify fun s => { s with remaining := s.remaining.erase name, pending := s.pending.insert name }
    return true
  else
    return false

/-- Use the current `Environment` to throw a `Kernel.Exception`. -/
def throwKernelException (ex : Kernel.Exception) : M Unit := do
  throw <| .userError <| (← ex.toMessageData {} |>.toString)

/-- Add a declaration, possibly throwing a `Kernel.Exception`. -/
def addDecl (d : Declaration) : M Unit := do
  match (← get).env.addDeclCore 0 d none with
  | .ok env => modify fun s => { s with env := env }
  | .error ex => throwKernelException ex

mutual
/--
Check if a `Name` still needs to be processed (i.e. is in `remaining`).

If so, recursively replay any constants it refers to,
to ensure we add declarations in the right order.

The construct the `Declaration` from its stored `ConstantInfo`,
and add it to the environment.
-/
partial def replayConstant (name : Name) : M Unit := do
  if ← isTodo name then
    let some ci := (← read).newConstants[name]? | unreachable!
    replayConstants ci.getUsedConstantsAsSet
    -- Check that this name is still pending: a mutual block may have taken care of it.
    if (← get).pending.contains name then
      match ci with
      | .defnInfo   info =>
        addDecl (Declaration.defnDecl   info)
      | .thmInfo    info =>
        -- Two modules of the core library can store the same generated theorem (`congr_simp`, `eq_1`), because one does not see the private part of the other. The official file skips the second one
        -- when the statements agree. Here its proof is checked too, under another name in an environment that is not kept.
        if let some old := (← get).env.find? info.name then
          unless (old matches .thmInfo _) && old.levelParams == info.levelParams && old.type == info.type do throw <| .userError s!"{info.name} is imported with another statement"
          let env := (← get).env
          let n2 := `SecondCopy ++ info.name
          addDecl (Declaration.thmDecl { info with name := n2, all := [n2] })
          modify fun s => { s with env := env }
          IO.println s!"TWICE {info.name}"
        else
          addDecl (Declaration.thmDecl    info)
      | .axiomInfo  info =>
        addDecl (Declaration.axiomDecl  info)
      | .opaqueInfo info =>
        addDecl (Declaration.opaqueDecl info)
      | .inductInfo info =>
        let lparams := info.levelParams
        let nparams := info.numParams
        unless info.all.contains name do throw <| .userError s!"inductive type {name} is not in its own list"
        let all : List ConstantInfo ← info.all.mapM fun n => do
          let c? : Option ConstantInfo := (← read).newConstants[n]?
          match c? with
          | some (ConstantInfo.inductInfo v) => pure (ConstantInfo.inductInfo v)
          | _ => throw <| IO.userError s!"{n}, listed with {name}, is not a stored inductive type"
        for o in all do
          modify fun s =>
            { s with remaining := s.remaining.erase o.name, pending := s.pending.erase o.name }
        let ctorInfo : List (ConstantInfo × List ConstantInfo) ← all.mapM fun ci => do
          let cs : List ConstantInfo ← ci.inductiveVal!.ctors.mapM fun n => do
            let c? : Option ConstantInfo := (← read).newConstants[n]?
            match c? with
            | some (ConstantInfo.ctorInfo v) => pure (ConstantInfo.ctorInfo v)
            | _ => throw <| IO.userError s!"{n}, listed as a constructor of {ci.name}, is not a stored constructor"
          pure (ci, cs)
        -- Make sure we are really finished with the constructors.
        for (ci, ctors) in ctorInfo do
          replayConstants ci.getUsedConstantsAsSet
          for ctor in ctors do
            replayConstants ctor.getUsedConstantsAsSet
        let types : List InductiveType := ctorInfo.map fun ⟨ci, ctors⟩ =>
          { name := ci.name
            type := ci.type
            ctors := ctors.map fun ci => { name := ci.name, type := ci.type } }
        addDecl (Declaration.inductDecl lparams nparams types false)
        for ci in all do
          match (← get).env.find? ci.name, ci with
          | some (.inductInfo v), .inductInfo w => unless sameInd v w do throw <| IO.userError s!"stored data of {ci.name} differ from the generated ones"
          | _, _ => throw <| IO.userError s!"no inductive type {ci.name}"
      -- We postpone checking constructors,
      -- and at the end make sure they are identical
      -- to the constructors generated when we replay the inductives.
      | .ctorInfo info =>
        modify fun s => { s with postponedConstructors := s.postponedConstructors.insert info.name }
      -- Similarly we postpone checking recursors.
      | .recInfo info =>
        modify fun s => { s with postponedRecursors := s.postponedRecursors.insert info.name }
      | .quotInfo _ =>
        addDecl (Declaration.quotDecl)
      modify fun s => { s with pending := s.pending.erase name }

/-- Replay a set of constants one at a time. -/
partial def replayConstants (names : NameSet) : M Unit := do
  for n in names do replayConstant n

end

/--
Check that all postponed constructors are identical to those generated
when we replayed the inductives.
-/
def checkPostponedConstructors : M Unit := do
  for ctor in (← get).postponedConstructors do
    match (← get).env.find? ctor, (← read).newConstants[ctor]? with
    | some (.ctorInfo info), some (.ctorInfo info') =>
      if ! (info == info') then throw <| IO.userError s!"Invalid constructor {ctor}"
    | _, _ => throw <| IO.userError s!"No such constructor {ctor}"

/--
Check that all postponed recursors are identical to those generated
when we replayed the inductives.
-/
def checkPostponedRecursors : M Unit := do
  for ctor in (← get).postponedRecursors do
    match (← get).env.find? ctor, (← read).newConstants[ctor]? with
    | some (.recInfo info), some (.recInfo info') =>
      if ! (info == info') then throw <| IO.userError s!"Invalid recursor {ctor}"
    | _, _ => throw <| IO.userError s!"No such recursor {ctor}"


def replay (newConstants : Std.HashMap Name ConstantInfo) (env : Kernel.Environment) : IO Kernel.Environment := do
  for (n, ci) in newConstants.toList do unless n == ci.name do throw <| .userError s!"{ci.name} is stored as {n}"
  let newConstants := newConstants.filter fun _ ci => !ci.isUnsafe && !ci.isPartial
  let mut remaining : NameSet := ∅
  for (n, _) in newConstants.toList do remaining := remaining.insert n
  let (_, s) ← StateRefT'.run (s := { env, remaining }) do
    ReaderT.run (r := { newConstants }) do
      for n in remaining do replayConstant n
      checkPostponedConstructors
      checkPostponedRecursors
  for (n, ci) in newConstants.toList do
    let some c := s.env.find? n | throw <| .userError s!"{n} is missing after the replay"
    unless c.type == ci.type && c.levelParams == ci.levelParams && (c.value? (allowOpaque := true) == ci.value? (allowOpaque := true) || ((env.find? n).isSome && ci matches .thmInfo _)) do throw <| .userError s!"{n} differs after the replay"
  return s.env
end KReplay
/-- negative controls for the branch "second copy of an imported theorem"; the code above is ReplayLib.lean, unchanged -/
def main : IO UInt32 := do
  initSearchPath (← findSysroot)
  let env := (← importModules #[{ module := `Init }] {} (trustLevel := 0) (loadExts := false)).toKernelEnv
  let get (n : Name) : IO TheoremVal := do match env.find? n with | some (.thmInfo v) => pure v | _ => throw (.userError s!"no theorem {n}")
  let a ← get ``Nat.add_comm; let m ← get ``Nat.mul_comm
  let d : DefinitionVal ← do match env.find? ``Nat.pred with | some (.defnInfo v) => pure v | _ => throw (.userError "no Nat.pred")
  let one (what : String) (want : Bool) (ci : ConstantInfo) : IO Bool := do
    let r ← try let _ ← KReplay.replay (({} : Std.HashMap Name ConstantInfo).insert ci.name ci) env; pure "accepted" catch e => pure s!"refused: {((toString e).splitOn "\n").head!}"
    let ok := r.startsWith "accepted" == want
    IO.println s!"{if ok then "as expected" else "WRONG"} | {what} | {r}"; return ok
  let rs ← [("honest second copy", true, ConstantInfo.thmInfo a),
    ("same statement, proof of another theorem", false, .thmInfo { a with value := m.value }),
    ("same statement, proof is True.intro", false, .thmInfo { a with value := mkConst ``True.intro }),
    ("same statement, proof with an unknown constant", false, .thmInfo { a with value := mkConst `Nowhere }),
    ("another statement with its own right proof", false, .thmInfo { a with type := m.type, value := m.value }),
    ("another list of universe parameters", false, .thmInfo { a with levelParams := [`u] }),
    ("a definition under the name of an imported theorem", false, .defnInfo { d with name := a.name }),
    ("a theorem under the name of an imported definition", false, .thmInfo { a with name := d.name }),
    ("a second copy of a definition", false, .defnInfo d),
    ("an axiom under the name of an imported theorem", false, .axiomInfo { name := a.name, levelParams := [], type := a.type, isUnsafe := false })].mapM fun (w, x, c) => one w x c
  IO.println s!"TWICECTL {(rs.filter id).length} of {rs.length}"
  return if rs.all id then 0 else 1
