import SizeRule.Main
open ErdosSzekeres SizeRule
-- m = 8: 128 points; m = 11: 1,024 points; m = 341 = 11 · 31, the first base-2 pseudoprime
example : ∃ (c : Point) (S : Finset Point), S.card = 2 ^ (8 - 1) ∧ LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / (8 : ℕ))) S := (size_rule 8 (by norm_num)).2 (Or.inl ⟨3, by norm_num⟩)
example : ∃ (c : Point) (S : Finset Point), S.card = 2 ^ (11 - 1) ∧ LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / (11 : ℕ))) S :=
  (size_rule 11 (by norm_num)).2 (Or.inr ⟨by decide, Or.inl (by norm_num)⟩)
example : Nat.FermatPsp 341 2 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  unfold Nat.ProbablePrime
  decide +kernel
-- m = 6 and m = 9 (k = 7 and k = 10) are impossible
example : ¬∃ (c : Point) (S : Finset Point), S.card = 2 ^ (6 - 1) ∧ LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / (6 : ℕ))) S := by
  rw [size_rule 6 (by norm_num)]
  rintro (⟨j, hj⟩ | ⟨h, -⟩)
  · rcases Nat.lt_or_ge j 3 with h | h
    · interval_cases j <;> omega
    · have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) h
      omega
  · exact absurd h (by decide)
