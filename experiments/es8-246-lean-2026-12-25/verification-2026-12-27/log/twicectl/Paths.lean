import Lean
/-! for each second copy in log/twice.out: does the later module import the other one (then the second-copy branch of ReplayLib.lean was used), or are they unrelated (then each was an ordinary replay)? -/
open Lean
def main (args : List String) : IO UInt32 := do
  initSearchPath (← findSysroot)
  let mut imp : Std.HashMap Name (Array Name) := {}
  for f in args.drop 1 do for l in ← IO.FS.lines f do
    let (md, _) ← readModuleData (← findOLean l.toName); imp := imp.insert l.toName (md.imports.map (·.module))
  let below (m : Name) : Std.HashSet Name := Id.run do
    let mut s : Std.HashSet Name := {}; let mut st := #[m]
    while h : st.size > 0 do
      let x := st[st.size-1]; st := st.pop
      for y in imp.getD x #[] do unless s.contains y do s := s.insert y; st := st.push y
    return s
  let mut used := 0; let mut free := 0; let mut mods : Std.HashSet Name := {}
  for l in ← IO.FS.lines args.head! do
    if l.startsWith "TWICE " then
      let w := l.splitOn " "; let a := w[3]!.toName; let b := w[5]!.toName
      if (below a).contains b then used := used + 1; mods := mods.insert a
      else if (below b).contains a then used := used + 1; mods := mods.insert b
      else free := free + 1
  IO.println s!"PATHS second copy with the first one imported {used} in {mods.size} modules, unrelated modules {free}"
  return 0
