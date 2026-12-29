import Lean
/-! list every constant name stored in two modules of the 5,315, with its kind and whether statements and universe parameters agree -/
open Lean
def main (args : List String) : IO UInt32 := do
  initSearchPath (← findSysroot)
  let mut seen : Std.HashMap Name (Name × ConstantInfo) := {}
  let mut n := 0; let mut twice := 0; let mut bad := 0; let mut mods := 0; let mut ax := 0
  for f in args do for l in ← IO.FS.lines f do
    let mod := l.toName; mods := mods + 1
    let base ← findOLean mod
    let mut fs := #[base]
    for e in ["server", "private"] do
      let g := base.addExtension e
      if ← g.pathExists then fs := fs.push g
    let some (md, _) := (← readModuleDataParts fs).back? | throw <| IO.userError "no data"
    for ci in md.constants do
      n := n + 1
      if ci.isAxiom then ax := ax + 1; IO.println s!"AXIOM {ci.name} in {mod}"
      match seen[ci.name]? with
      | none => seen := seen.insert ci.name (mod, ci)
      | some (m1, c1) =>
        twice := twice + 1
        let thm := (ci matches .thmInfo _) && (c1 matches .thmInfo _)
        let same := c1.levelParams == ci.levelParams && c1.type == ci.type
        unless thm && same do bad := bad + 1
        IO.println s!"TWICE {ci.name} in {m1} and {mod} theorem {thm} same statement {same}"
  IO.println s!"SCAN modules {mods} constants {n} different names {seen.size} second copies {twice} of them not (theorem with the same statement) {bad} axioms {ax}"
  return 0
