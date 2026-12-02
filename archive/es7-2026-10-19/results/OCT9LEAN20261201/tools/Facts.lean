import Oct9.Defs
open EncB Oct9

/-- print the facts of a cube: for every orbit `a b d` (as 6 numbers) its outcome clauses -/
def main (args : List String) : IO Unit := do
  let n (i : Nat) : Nat := ((args[i]?).getD "0" : String).toNat!
  let q : Cube := ⟨n 0, n 1, n 2⟩
  let outs := (orbList 8 16).map (outsOf q)
  let units := outs.filterMap unitOf
  let cond := outs.flatMap fun o => if (unitOf o).isSome then [] else angClOf o
  IO.eprintln s!"orbits {outs.length} units {units.length} conditional {cond.length}"
  let fn : String := (args[3]?).getD "/dev/null"
  let h ← IO.FS.Handle.mk fn .write
  for u in units do h.putStrLn s!"{u}"
  for c in cond do h.putStrLn (" ".intercalate (c.map toString))
