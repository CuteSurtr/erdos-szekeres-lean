import Lean.Replay

/-! Second kernel run from compiled files: for every named module the imports are loaded, and all constants stored in
the module's object file are added again, one by one, with the kernel's checks.

    lean --run Recheck.lean Module1 Module2 ...      (with the object files on LEAN_PATH)
-/

open Lean

def recheck (module : Name) : IO Unit := do
  let file ← findOLean module
  unless ← file.pathExists do throw <| IO.userError s!"no object file for {module}"
  let (data,_) ← readModuleData file
  let env ← importModules data.imports {} 0
  let mut new : Std.HashMap Name ConstantInfo := {}
  let mut theorems := 0
  let mut axioms := #[]
  for name in data.constNames, info in data.constants do
    new := new.insert name info
    if info matches .thmInfo _ then theorems := theorems + 1
    if info matches .axiomInfo _ then axioms := axioms.push name
  let _ ← env.replay new
  IO.println s!"{module}: {data.constNames.size} constants ({theorems} theorems, {axioms.size} axioms) accepted again"
  unless axioms.isEmpty do throw <| IO.userError s!"axioms in {module}: {axioms}"

def main (names : List String) : IO Unit := do
  for n in names do recheck n.toName
  IO.println s!"{names.length} modules rechecked"
