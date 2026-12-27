import Parse
/-! `check FILE ROOT PLAN OUT`: build an environment from nothing with the kernel of the Lean version this is compiled with. The declarations whose numbers stand in PLAN are type checked, the others only
added (another part checks them; `k2.py` tests that the parts cover all numbers). OUT gets one line per checked declaration: number, milliseconds, name; or REFUSED. `Quot` and the inductive types are always checked. Every recursor is compared with the one this kernel generates. -/
open Lean Rd
def kex (e : Kernel.Exception) : IO String := do try (e.toMessageData {}).toString catch _ => pure "kernel exception"
def main (args : List String) : IO UInt32 := do
  let [f, root, plan, outf] := args | return 2
  let mut todo : Std.HashSet Nat := {}
  for l in ← IO.FS.lines plan do match l.toNat? with | some n => todo := todo.insert n | none => throw (.userError s!"plan: {l}")
  let o ← IO.FS.Handle.mk outf .write
  let h ← IO.FS.Handle.mk f .read
  let mut t : Tab := {}
  let mut env : Kernel.Environment := (← mkEmptyEnvironment 0).toKernelEnv
  let mut n := 0; let mut chk := 0; let mut add := 0; let mut recs := 0; let mut inds := 0; let mut quot := false; let mut lineNo := 0; let mut recBad := 0; let mut refused := 0
  let t0 ← IO.monoMsNow
  let ref ← IO.mkRef 0
  let out ← IO.getStdout
  repeat
    let s ← h.getLine
    if s.isEmpty then break
    lineNo := lineNo + 1
    let s := (line1 s)
    match line t s with
    | .error e => throw (.userError s!"line {lineNo}: {e}")
    | .ok (t', none) => t := t'
    | .ok (t', some d) =>
      t := t'
      let j := n; n := n + 1
      let mine := todo.contains j
      let a ← IO.monoMsNow
      let run (env : Kernel.Environment) (D : Declaration) (mine : Bool) : IO Kernel.Environment := do
        match if mine then env.addDeclCore 0 0 D none else env.addDeclWithoutChecking D with
        | .ok e => return e
        | .error x =>
          -- note it and go on, so that one run shows every refusal; the result is NOT ACCEPTED
          o.putStrLn s!"REFUSED {j} {d.name}: {← kex x}"; o.flush; ref.modify (· + 1)
          match env.addDeclWithoutChecking D with | .ok e => return e | .error x => throw (.userError s!"cannot add {d.name}: {← kex x}")
      if env.find? d.name |>.isSome then unless d matches .recu .. || d matches .quot _ do throw (.userError s!"declared twice {d.name}")
      match d with
      | .ax c => out.putStrLn s!"AXIOM {c.name} : {c.type}"; env ← run env (.axiomDecl { c with isUnsafe := false }) true; chk := chk + 1
      | .defn c v hi => env ← run env (.defnDecl { c with value := v, hints := hi, safety := .safe, all := [c.name] }) mine; if mine then chk := chk + 1 else add := add + 1
      | .thm c v => env ← run env (.thmDecl { c with value := v, all := [c.name] }) mine; if mine then chk := chk + 1 else add := add + 1
      | .opq c v => env ← run env (.opaqueDecl { c with value := v, isUnsafe := false, all := [c.name] }) mine; if mine then chk := chk + 1 else add := add + 1
      | .quot c =>
        unless quot do env ← run env .quotDecl true; quot := true
        let some ci := env.find? c.name | throw (.userError s!"no {c.name}")
        unless ci.type == c.type && ci.levelParams == c.levelParams && ci matches .quotInfo _ do throw (.userError s!"different {c.name}")
        chk := chk + 1
      | .ind ts =>
        let some (c0, np, _) := ts[0]? | throw (.userError "empty inductive")
        for (c, p, _) in ts do unless p == np && c.levelParams == c0.levelParams do throw (.userError s!"block {c0.name}")
        env ← run env (.inductDecl c0.levelParams np (ts.toList.map fun (c, _, ks) => { name := c.name, type := c.type, ctors := ks.toList.map fun k => { name := k.name, type := k.type } }) false) true
        chk := chk + 1; inds := inds + ts.size
        -- This kernel reads the literal "ab" as `String.ofList ['a', 'b']`; v4.24.0 read it as `String.mk ['a', 'b']`, and its library has no `String.ofList`. The checked definition
        -- `String.ofList := String.mk` gives the literals the meaning they had. If the file had this name itself, the test "declared twice" would stop the program.
        if c0.name == ``String then
          let ty := .forallE `data (.app (.const ``List [.zero]) (.const ``Char [])) (.const ``String []) .default
          env ← run env (.defnDecl { name := `String.ofList, levelParams := [], type := ty, value := .const `String.mk [], hints := .abbrev, safety := .safe, all := [`String.ofList] }) true
          out.putStrLn "BRIDGE String.ofList := String.mk"
      | .recu c a rs =>
        let some (.recInfo r) := env.find? c.name | throw (.userError s!"no recursor {c.name}")
        let same := r.levelParams == c.levelParams && r.type == c.type && #[r.numParams, r.numIndices, r.numMotives, r.numMinors, if r.k then 1 else 0] == a && r.rules == rs
        unless same do recBad := recBad + 1; out.putStrLn s!"RECURSOR DIFFERS {c.name}"
        recs := recs + 1; chk := chk + 1
      if mine then o.putStrLn s!"{j} {(← IO.monoMsNow) - a} {d.name}"; o.flush
  let bad : Declaration := .thmDecl { name := `Bad, levelParams := [], type := mkConst ``False, value := mkConst ``True.intro, all := [`Bad] }
  let ctl := match env.addDeclCore 0 0 bad none with | .error (.declTypeMismatch ..) => true | _ => false
  let some r := env.find? root.toName | throw (.userError "root missing")
  unless r matches .thmInfo _ do throw (.userError "root is not a theorem")
  refused ← ref.get
  let ok := ctl && recBad == 0 && refused == 0
  out.putStrLn s!"{if ok then "ACCEPTED" else "NOT ACCEPTED"} root {root} by Lean {Lean.versionString} plan {plan}: declarations {n} planned {todo.size} checked {chk} refused {refused} only added {add} inductive types {inds} recursors equal {recs - recBad} of {recs} false theorem refused {ctl} lines {lineNo} seconds {((← IO.monoMsNow) - t0)/1000}"
  return if ok then 0 else 1
