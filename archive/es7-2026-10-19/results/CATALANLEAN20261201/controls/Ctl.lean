import CatalanSets.Theorem
open ErdosSzekeres LeanLB CatalanSets
-- the sizes of the record: 4, 16, 64, 253, 991, 3862 points for m = 3, 5, 7, 9, 11, 13
example : (List.range 6).map (fun i => (2 * (i + 1) + 1) * (catalan (i + 2) - catalan (i + 1)) + 1) = [4, 16, 64, 253, 991, 3862] := by
  simp [List.range_succ, catalan_eq_centralBinom_div, Nat.centralBinom]
  decide
-- in words for h = 3 and h = 4
example : ∃ S : Finset Point, S.card = 64 ∧ GeneralPosition S ∧ Invariant (rotAbout 0 (2 * Real.pi / (7 : ℕ))) S ∧ ¬HasConvexNGon 8 S := by
  obtain ⟨S, h1, h2, h3, h4⟩ := catalan_rule 3 (by norm_num)
  refine ⟨S, ?_, h2, h3, h4⟩
  rw [h1]
  simp [catalan_eq_centralBinom_div, Nat.centralBinom]
  decide
example : ∃ S : Finset Point, S.card = 253 ∧ GeneralPosition S ∧ Invariant (rotAbout 0 (2 * Real.pi / (9 : ℕ))) S ∧ ¬HasConvexNGon 10 S := by
  obtain ⟨S, h1, h2, h3, h4⟩ := catalan_rule 4 (by norm_num)
  refine ⟨S, ?_, h2, h3, h4⟩
  rw [h1]
  simp [catalan_eq_centralBinom_div, Nat.centralBinom]
  decide
