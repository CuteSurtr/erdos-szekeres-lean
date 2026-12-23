import Lean.Replay
/-! `lean --run Replay.lean MODULE`: check every constant of one compiled module again with the kernel at trust level 0. A false
proof is put in first as a control; the run stops if the kernel accepts it, or if the module contains an axiom. -/
open Lean
def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  for a in args do
    let mod := a.toName
    let (md, _) ← readModuleData (← findOLean mod)
    let env ← importModules md.imports {} (trustLevel := 0) (loadExts := false)
    let bad : ConstantInfo := .thmInfo { name := `Bad, levelParams := [], type := mkConst ``False, value := mkConst ``True.intro }
    let refused ← try let _ ← env.replay (({} : Std.HashMap Name ConstantInfo).insert `Bad bad); pure false catch _ => pure true
    unless refused do throw <| IO.userError "control failed"
    let mut batch : Std.HashMap Name ConstantInfo := {}
    for ci in md.constants do
      if ci.isAxiom then throw <| IO.userError s!"axiom: {ci.name}"
      if ci.isUnsafe || ci.isPartial then continue -- compiler artefacts; the kernel refuses their use in theorems
      batch := batch.insert ci.name ci
    let _ ← env.replay batch
    IO.println s!"{mod}: {batch.size} constants replayed, no axiom"
