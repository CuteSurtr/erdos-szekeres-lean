import C3LGen
import OrbitNAE.Clauses

/-! Evaluation (not a proof): the literals `OrbitNAE.ccw 11 x y z` and the literals `C3.Tables.ccw` of the earlier Lean copy of
the encoder (`archive/es7-2026-10-19/results/C3L/C3Encoding/Gen.lean` of the public repository) for all ordered triples. -/

open OrbitNAE

def ccw' (fc : List Nat) (base : Nat) (m x y z : Nat) : Int :=
  let f := firstCopy m x y z
  let v := base + 1 + fc.idxOf (code (3 * m) f.1)
  if f.2 then -(v : Int) else (v : Int)

theorem ccw'_eq (m x y z : Nat) : ccw' (firstCodes m) (tBase m) m x y z = ccw m x y z := rfl

def main : IO Unit := do
  let mut total := 0
  let mut bad := 0
  for m in [2, 3, 4, 5, 6, 7, 8, 9, 10, 11] do
    let fc := firstCodes m
    let base := tBase m
    let E := C3.mkTables m
    for x in List.range (3 * m) do
      for y in List.range (3 * m) do
        for z in List.range (3 * m) do
          if x != y && x != z && y != z then
            total := total + 1
            if E.ccw x y z != ccw' fc base m x y z then bad := bad + 1
  IO.println s!"4. earlier Lean copy of the encoder: {total} ordered triples for m = 2..11, {bad} differences"
