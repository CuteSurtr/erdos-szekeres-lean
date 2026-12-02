import TwoLayer.Main
open ErdosSzekeres Real TwoLayer

/-- the threshold for two squares at offset 30 degrees is `(√3 - 1) / 2 = 0.366…` -/
theorem value : cos (π / (4 : ℕ) + min (π / 6) (2 * (π / (4 : ℕ)) - π / 6)) / cos (π / (4 : ℕ)) = (Real.sqrt 3 - 1) / 2 := by
  have hmin : min (π / 6) (2 * (π / ((4 : ℕ) : ℝ)) - π / 6) = π / 6 := min_eq_left (by push_cast; linarith [pi_pos])
  rw [hmin, cos_add]
  push_cast
  rw [cos_pi_div_four, cos_pi_div_six, sin_pi_div_four, sin_pi_div_six]
  have h2 : Real.sqrt 2 ≠ 0 := (Real.sqrt_pos.2 (by norm_num)).ne'
  field_simp

-- below the threshold there is no convex pentagon, above it there is one: both sides of the theorem occur
example : ¬ HasConvexNGon 5 (twoLayer 4 (3 / 10) (π / 6)) := by
  have h := (threshold (m := 4) (ρ := 3 / 10) (D := π / 6) (by norm_num) (by positivity) (by push_cast; linarith [pi_pos]) (by norm_num) (by norm_num)).not
  rw [value] at h
  refine h.2 ?_
  rw [not_lt, le_div_iff₀ (by norm_num)]
  have : (8 / 5 : ℝ) ≤ Real.sqrt 3 := Real.le_sqrt_of_sq_le (by norm_num)
  linarith

example : HasConvexNGon 5 (twoLayer 4 (4 / 10) (π / 6)) := by
  rw [threshold (m := 4) (ρ := 4 / 10) (D := π / 6) (by norm_num) (by positivity) (by push_cast; linarith [pi_pos]) (by norm_num) (by norm_num), value,
    div_lt_iff₀ (by norm_num)]
  have : Real.sqrt 3 < 9 / 5 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  linarith
