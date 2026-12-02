import SymSets.Main
open SymSets ErdosSzekeres LeanLB
-- must fail: the theorem does not give 50 sets
example : ∃ F : Fin 50 → Finset Point,
    (∀ i, (F i).card = 16 ∧ GeneralPosition (F i) ∧ Invariant (rotAbout 0 (2 * Real.pi / 5)) (F i) ∧ ¬ HasConvexNGon 6 (F i)) ∧
    ∀ i j, i ≠ j → ¬ SameOrderType (F i) (F j) := fortyNine
