import SymSets.Main
open SymSets
-- must fail: a list with a repeated set does not have pairwise different invariants
example : ∀ i j : Fin 49, i ≠ j →
    ((vals.set 1 (vals.getD 0 (0, 0))).getD i (0, 0)).1 ≠ ((vals.set 1 (vals.getD 0 (0, 0))).getD j (0, 0)).1 := by decide +kernel
