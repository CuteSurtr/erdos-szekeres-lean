import Lean
/-! are the 5,315 modules closed under imports, and does the set contain the module of the end theorem? -/
open Lean
def main (args : List String) : IO UInt32 := do
  initSearchPath (← findSysroot)
  let mut all : Std.HashSet Name := {}
  for f in args do for l in ← IO.FS.lines f do all := all.insert l.toName
  let mut miss := 0; let mut imps := 0; let mut used : Std.HashSet Name := {}; let mut home : List Name := []
  for m in all do
    let base ← findOLean m
    let mut fs := #[base]
    for e in ["server", "private"] do
      let g := base.addExtension e
      if ← g.pathExists then fs := fs.push g
    -- every part of the file lists the imports: look at all of them
    let parts ← readModuleDataParts fs
    for (md, _) in parts do for i in md.imports do
      imps := imps + 1; used := used.insert i.module
      unless all.contains i.module do miss := miss + 1; IO.println s!"MISSING {i.module} imported by {m}"
    if let some (md, _) := parts.back? then if md.constNames.contains `TwoCase.Split.esNumber_eight_le_246_of_texts then home := m :: home
  let tops := all.toList.filter (!used.contains ·)
  IO.println s!"CLOSURE modules {all.size} import lines {imps} missing {miss} end theorem in {home} modules nobody imports {tops.length}: {tops.take 5}"
  return 0
