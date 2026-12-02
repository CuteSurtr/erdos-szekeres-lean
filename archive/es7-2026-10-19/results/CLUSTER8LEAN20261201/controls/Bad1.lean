import Cluster8.Main
open ErdosSzekeres ErdosSzekeres.LowerBound Cluster8
-- must fail: 14 points (the clauses are satisfiable for 14 points, EXACT; whether such a cluster exists is open)
example (C : Finset Point) (hcard : 14 ≤ C.card) (gp : GeneralPosition C) (hx : DistinctX C)
    (gen : ∀ c ∈ C, ∀ c' ∈ C, c 0 < c' 0 → ∀ e, 1 ≤ e → e ≤ 7 → c' 1 - c 1 ≠ ct 8 e * (c' 0 - c 0)) :
    ∀ᶠ κ : ℝ in nhdsWithin 0 (Set.Ioi 0), ∀ S : Finset Point, (∀ j < 8, ∀ c ∈ C, bp 8 κ j c ∈ S) → HasConvexNGon 9 S := cluster8 C hcard gp hx gen
