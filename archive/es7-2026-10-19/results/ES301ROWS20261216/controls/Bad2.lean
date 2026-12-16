import ES301Rows.Main

/-! Negative control 2 (must fail): demand off by 1 on `r5a_row_43` (`14` instead of `13`). -/

open ErdosSzekeres ErdosSzekeres.Omission

example {n : ℕ} (n857 : ES301Rows.N857Bound 43) (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : Subsets.NoJunctionOn c.cup (Finset.range n)) :
    14 ≤ (ES301Rows.R5a \ c.residualOccupied noCap noOct noJunc).card :=
  ES301Rows.r5a_row_43 n857 c noCap noOct noJunc
