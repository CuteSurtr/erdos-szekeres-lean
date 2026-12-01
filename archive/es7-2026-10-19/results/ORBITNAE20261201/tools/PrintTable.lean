import OrbitNAE.Clauses

/-! Prints `x y z ccw(x, y, z)` for all ordered triples of different labels, eleven orbits.
`lean --run PrintTable.lean > table.txt` with the object files on `LEAN_PATH`. The list of first members is evaluated
once and the rest of `OrbitNAE.ccw` is repeated here with it (`ccw'`); `check` compares `ccw'` with `OrbitNAE.ccw` on one triple. -/

open OrbitNAE

def ccw' (fc : List Nat) (base : Nat) (m x y z : Nat) : Int :=
  let f := firstCopy m x y z
  let v := base + 1 + fc.idxOf (code (3 * m) f.1)
  if f.2 then -(v : Int) else (v : Int)

theorem ccw'_eq (m x y z : Nat) : ccw' (firstCodes m) (tBase m) m x y z = ccw m x y z := rfl

def main : IO Unit := do
  let fc := firstCodes 11
  let base := tBase 11
  for x in List.range 33 do
    for y in List.range 33 do
      for z in List.range 33 do
        if x != y && x != z && y != z then
          IO.println s!"{x} {y} {z} {ccw' fc base 11 x y z}"
