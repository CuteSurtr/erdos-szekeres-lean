import Parse
/-! Round trip (Lean v4.24.0): `Back MODULE FILE`: every declaration of the file equals the constant of the same name in the compiled library, up to `mdata` and names of bound variables. -/
open Lean Rd
def strip (e : Expr) : Expr := e.replace fun | .mdata _ b => some (go b) | _ => none
where go : Expr → Expr | .mdata _ b => go b | b => b
partial def strip' (e : Expr) : Expr := let r := strip e; if (r.find? (·.isMData)).isSome then strip' r else r
def main (args : List String) : IO UInt32 := do
  let [m, f] := args | return 2
  initSearchPath (← findSysroot)
  let env ← importModules #[{ module := m.toName, importAll := true }] {} (trustLevel := 0) (loadExts := false) (level := .private)
  let h ← IO.FS.Handle.mk f .read
  let mut t : Tab := {}; let mut n := 0; let mut lineNo := 0; let mut parts := 0; let mut used : NameSet := {}; let mut have_ : NameSet := {}
  let cv (c : ConstantVal) : IO ConstantInfo := do
    let some ci := env.find? c.name | throw (.userError s!"unknown {c.name}")
    unless ci.levelParams == c.levelParams && strip' ci.type == c.type do throw (.userError s!"type differs {c.name}")
    return ci
  repeat
    let s ← h.getLine
    if s.isEmpty then break
    lineNo := lineNo + 1
    match line t (line1 s) with
    | .error e => throw (.userError s!"line {lineNo}: {e}")
    | .ok (t', none) => t := t'
    | .ok (t', some d) =>
      t := t'; n := n + 1
      let bad : IO Unit := throw (.userError s!"differs {d.name}")
      match d with
      | .ax c => let ci ← cv c; unless ci matches .axiomInfo _ do bad
      | .defn c v hi => match ← cv c with | .defnInfo i => unless strip' i.value == v && i.hints == hi do bad | _ => bad
      | .thm c v => match ← cv c with | .thmInfo i => unless strip' i.value == v do bad | _ => bad
      | .opq c v => match ← cv c with | .opaqueInfo i => unless strip' i.value == v do bad | _ => bad
      | .quot c => let ci ← cv c; unless ci matches .quotInfo _ do bad
      | .recu c a rs =>
        let some (.recInfo r) := env.find? c.name | bad
        let _ ← cv c
        unless #[r.numParams, r.numIndices, r.numMotives, r.numMinors, if r.k then 1 else 0] == a && (r.rules.map fun x => { x with rhs := strip' x.rhs }) == rs do bad
      | .ind ts =>
        for (c, np, ks) in ts do
          let some (.inductInfo i) := env.find? c.name | bad
          let _ ← cv c
          unless i.numParams == np && i.ctors == ks.toList.map (·.name) && i.all == ts.toList.map (·.1.name) && !i.isUnsafe do bad
          for k in ks do have_ := have_.insert k.name; parts := parts + 1; let ci ← cv k; unless ci matches .ctorInfo _ do bad
          have_ := have_.insert c.name; parts := parts + 1; used := (← cv c).getUsedConstantsAsSet.foldl (·.insert ·) used
      unless d matches .ind _ do
        have_ := have_.insert d.name; parts := parts + 1; used := (env.find? d.name).get!.getUsedConstantsAsSet.foldl (·.insert ·) used
  for u in used do unless have_.contains u do throw (.userError s!"missing {u}")
  IO.println s!"ROUND TRIP OK {f}: lines {lineNo} declarations {n} constants {parts}"
  return 0
