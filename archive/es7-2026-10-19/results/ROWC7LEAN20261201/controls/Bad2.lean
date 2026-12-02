import RowC7.Main
open ErdosSzekeres RowC7
-- must fail: the upper bound for the rotation of order 3 without the verdicts
example : IsGreatest (rotSizes (2 * Real.pi / 3)) 31 := by
  refine ⟨⟨0, _, LeanLB.threefold31.2.1, LeanLB.threefold31.2.2.1, LeanLB.threefold31.2.2.2, LeanLB.threefold31.1⟩, ?_⟩
  rintro m ⟨c, S, hgp, hinv, hno, rfl⟩
  exact upper3 (by assumption) hgp hinv hno
