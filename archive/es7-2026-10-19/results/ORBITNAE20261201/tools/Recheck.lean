import Lean.Replay

/-! Second kernel run from compiled files: for every named module the imports are loaded, and the constants stored in the
module's object file are added again, one by one, with the kernel's checks. `Lean.Environment.replay` skips unsafe and partial
constants (here compiler auxiliaries `f._unsafe_rec`); they are left out of the count and named. Any other constant that is
missing after the run and any axiom in a module is an error.

    lean --run Recheck.lean Module1 Module2 ...      (with the object files on LEAN_PATH)
-/

open Lean

def recheck (module : Name) : IO Unit := do
  let file ← findOLean module
  unless ← file.pathExists do throw <| IO.userError s!"no object file for {module}"
  let (data, _) ← readModuleData file
  let env ← importModules data.imports {} 0
  let mut new : Std.HashMap Name ConstantInfo := {}
  let mut theorems := 0
  let mut axioms := #[]
  let mut skipped := #[]
  for name in data.constNames, info in data.constants do
    new := new.insert name info
    if info matches .thmInfo _ then theorems := theorems + 1
    if info matches .axiomInfo _ then axioms := axioms.push name
    if info.isUnsafe || info.isPartial then skipped := skipped.push name      -- the test of `Lean.Environment.replay`
  let env' ← env.replay new
  for name in data.constNames do
    unless skipped.contains name || (env'.toKernelEnv.find? name).isSome do
      throw <| IO.userError s!"not added again: {name}"
  let again := data.constNames.size - skipped.size
  let note := if skipped.isEmpty then "" else s!"; skipped: {(skipped.qsort Name.lt).toList}"
  IO.println s!"{module}: {again} of {data.constNames.size} stored constants ({theorems} theorems, {axioms.size} axioms) accepted again{note}"
  unless axioms.isEmpty do throw <| IO.userError s!"axioms in {module}: {axioms}"

def main (names : List String) : IO Unit := do
  for n in names do recheck n.toName
  IO.println s!"{names.length} modules rechecked"
