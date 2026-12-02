import Lean.Replay
open Lean
/-- own kernel replay of one module (as lean4checker does): import its direct imports only, send its constants to the kernel. -/
unsafe def main (args : List String) : IO UInt32 := do
  initSearchPath (← findSysroot)
  let m := args[0]!.toName
  let (d, _) ← readModuleData (← findOLean m)
  let env ← importModules d.imports {} (trustLevel := 0)
  let mut map : Std.HashMap Name ConstantInfo := {}
  let mut nax : Array Name := #[]
  for (n, ci) in d.constNames.zip d.constants do
    map := map.insert n ci
    if ci.isAxiom then nax := nax.push n
  let env' ← env.replay map
  let missing := (map.toList.filter fun (n, ci) => (env'.find? n).isNone && !ci.isUnsafe && !ci.isPartial).map (·.1)
  IO.println s!"{m} constants {map.size} axioms {nax} not-added(safe) {missing} unsafe/partial {(map.toList.filter fun (_, ci) => ci.isUnsafe || ci.isPartial).map (·.1)}"
  return (if nax.isEmpty && missing.isEmpty then 0 else 1)
