import Central.General
open ErdosSzekeres LeanLB Central
-- the row's exception: no four points with the half-turn symmetry avoid a convex 4-gon
example : ¬∃ S : Finset Point, S.card = 2 ^ (4 - 2) ∧ GeneralPosition S ∧ Invariant (rotAbout 0 (2 * Real.pi / 2)) S ∧ ¬ HasConvexNGon 4 S := by
  rintro ⟨S, h1, h2, h3, h4⟩
  exact h4 (four S 0 (by rw [h1]; norm_num) h2 h3)
-- the symmetry in words: the point reflection about the origin
example (p : Point) : rotAbout 0 (2 * Real.pi / 2) p = -p := by
  rw [half_turn]
  funext i
  fin_cases i
  · change 2 * (0 : ℝ) - p 0 = -p 0
    ring
  · change 2 * (0 : ℝ) - p 1 = -p 1
    ring
-- 1,024 points for k = 12 and 2,048 points for k = 13
example : ∃ S : Finset Point, S.card = 1024 ∧ GeneralPosition S ∧ Invariant (rotAbout 0 (2 * Real.pi / 2)) S ∧ ¬ HasConvexNGon 12 S := by
  obtain ⟨S, h1, h2⟩ := central 12 (by norm_num) (by norm_num)
  exact ⟨S, by rw [h1]; norm_num, h2⟩
example : ∃ S : Finset Point, S.card = 2048 ∧ GeneralPosition S ∧ Invariant (rotAbout 0 (2 * Real.pi / 2)) S ∧ ¬ HasConvexNGon 13 S := by
  obtain ⟨S, h1, h2⟩ := central 13 (by norm_num) (by norm_num)
  exact ⟨S, by rw [h1]; norm_num, h2⟩
