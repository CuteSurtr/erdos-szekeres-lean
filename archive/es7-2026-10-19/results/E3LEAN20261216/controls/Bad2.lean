import E3.Main

open EncB Std.Sat E3

-- Negative control: mismatched formula `[[1], [-1]]` vs `[[1], [2]]` must be rejected cleanly
def cnfA : CNF Nat := [[(0, true)], [(0, false)]]
def wrongEncB : List (List Int) := [[1], [2]]

example : cnfToEncB cnfA = wrongEncB := by decide
