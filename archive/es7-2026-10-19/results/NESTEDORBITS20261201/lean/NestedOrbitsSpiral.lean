import NestedOrbitsSharp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# The logarithmic spiral of the written proof

The written sharpness proof takes the outer representatives on the spiral
`p(t) = e^{-2t} (cos t, sin t)`, `0 < t < 1/100`, and as innermost orbit the triangle
`(1/20, √3/20), (-1/10, 0), (1/20, -√3/20)`.  `spiral_admissible` proves what that proof needs of
the spiral (strict nesting, a supporting line at every outer point, the bounds that expose the
three inner points) in the form needed here, for `0 < t < 1/100` and by other estimates.  The
intermediate formulas of the written proof are not stated here; `exp_gt` covers only `|x| < 1/100`.
Hence for all parameters the orbits are strictly nested and the largest subset in convex position
has exactly `k + 3` points (`spiral_all`), and for suitable parameters the configuration is
moreover in general position (`sharp_spiral`).
-/

namespace ErdosSzekeres.NestedOrbits

/-- The spiral `p(t) = e^{-2t} (cos t, sin t)`. -/
noncomputable def spiral (t : ℝ) : Point :=
  ![Real.exp (-(2 * t)) * Real.cos t, Real.exp (-(2 * t)) * Real.sin t]

theorem spiral_zero (t : ℝ) : spiral t 0 = Real.exp (-(2 * t)) * Real.cos t := rfl

theorem spiral_one (t : ℝ) : spiral t 1 = Real.exp (-(2 * t)) * Real.sin t := rfl

theorem spiral_sq (t : ℝ) :
    spiral t 0 ^ 2 + spiral t 1 ^ 2 = Real.exp (-(2 * t)) ^ 2 := by
  rw [spiral_zero, spiral_one]
  linear_combination (Real.exp (-(2 * t)) ^ 2) * (Real.sin_sq_add_cos_sq t)

theorem spiral_dot (t u : ℝ) : spiral t 0 * spiral u 0 + spiral t 1 * spiral u 1 =
    Real.exp (-(2 * t)) * Real.exp (-(2 * u)) * Real.cos (u - t) := by
  simp only [spiral_zero, spiral_one, Real.cos_sub]
  ring

theorem spiral_cross (t u : ℝ) : spiral t 0 * spiral u 1 - spiral t 1 * spiral u 0 =
    Real.exp (-(2 * t)) * Real.exp (-(2 * u)) * Real.sin (u - t) := by
  simp only [spiral_zero, spiral_one, Real.sin_sub]
  ring

theorem exp_ratio (t u : ℝ) :
    Real.exp (-(2 * t)) = Real.exp (-(2 * u)) * Real.exp (2 * (u - t)) := by
  rw [← Real.exp_add]
  congr 1
  ring

theorem spiral_key {E F c s δ : ℝ} (hE : 0 < E) (hF : 0 < F) (hδ : 0 < δ)
    (hratio : F * (1 + 2 * δ) ≤ E) (hc : c ≤ 1) (hs : s < δ) :
    3 * (E * F * s) < √3 * (E ^ 2 - E * F * c) := by
  have hs0 := sqrt_three_pos
  have hs1 := sqrt_three_gt
  have h0 : F * c ≤ F * 1 := mul_le_mul_of_nonneg_left hc hF.le
  have h1 : F * (2 * δ) ≤ E - F * c := by linarith
  have h2 : √3 * (F * (2 * δ)) ≤ √3 * (E - F * c) := mul_le_mul_of_nonneg_left h1 hs0.le
  have h3 : F * s < F * δ := mul_lt_mul_of_pos_left hs hF
  have h4 : 0 < F * δ := mul_pos hF hδ
  have h5 : 17 / 10 * (F * (2 * δ)) < √3 * (F * (2 * δ)) :=
    mul_lt_mul_of_pos_right hs1 (by linarith)
  have key : 3 * (F * s) < √3 * (E - F * c) := by linarith
  have h6 := mul_lt_mul_of_pos_left key hE
  linarith

theorem spiral_nested {t u : ℝ} (ht : 0 < t) (htu : t < u) (hu : u < 1 / 100) :
    StrictlyNested 0 (spiral t) (spiral u) := by
  have hs0 := sqrt_three_pos
  have hpi := Real.two_le_pi
  have hd : 0 < u - t := sub_pos.2 htu
  have hF : 0 < Real.exp (-(2 * u)) := Real.exp_pos _
  have hE : 0 < Real.exp (-(2 * t)) := Real.exp_pos _
  have hsin0 : 0 < Real.sin (u - t) := Real.sin_pos_of_pos_of_lt_pi hd (by linarith)
  have hsin1 : Real.sin (u - t) < u - t := Real.sin_lt hd
  have hcos1 : Real.cos (u - t) ≤ 1 := Real.cos_le_one _
  have hcos0 : 0 < Real.cos (u - t) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hratio : Real.exp (-(2 * u)) * (1 + 2 * (u - t)) ≤ Real.exp (-(2 * t)) := by
    rw [exp_ratio t u]
    exact mul_le_mul_of_nonneg_left (by linarith [Real.add_one_le_exp (2 * (u - t))]) hF.le
  have key := spiral_key hE hF hd hratio hcos1 hsin1
  have p1 : 0 < Real.exp (-(2 * t)) * Real.exp (-(2 * u)) * Real.sin (u - t) :=
    mul_pos (mul_pos hE hF) hsin0
  have p2 : 0 < Real.exp (-(2 * t)) * Real.exp (-(2 * u)) * Real.cos (u - t) :=
    mul_pos (mul_pos hE hF) hcos0
  apply nested_of_dot
  · rw [spiral_cross, spiral_sq, spiral_dot]
    exact key
  · rw [spiral_cross, spiral_sq, spiral_dot]
    linarith
  · rw [spiral_sq, spiral_dot]
    have p3 := pow_pos hE 2
    linarith

/-- Bounds used for the parameters `0 < t < 1/100`. -/
theorem spiral_bounds {t : ℝ} (ht : 0 < t) (ht1 : t < 1 / 100) :
    98 / 100 ≤ Real.exp (-(2 * t)) ∧ Real.exp (-(2 * t)) ≤ 1 ∧ 0 < Real.sin t ∧
      Real.sin t < 1 / 100 ∧ 0 < Real.cos t ∧ Real.cos t ≤ 1 := by
  have hpi := Real.two_le_pi
  refine ⟨by linarith [Real.add_one_le_exp (-(2 * t))], Real.exp_le_one_iff.2 (by linarith),
    Real.sin_pos_of_pos_of_lt_pi ht (by linarith), (Real.sin_lt ht).trans ht1,
    Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩, Real.cos_le_one _⟩

theorem spiral_inner_nested {t : ℝ} (ht : 0 < t) (ht1 : t < 1 / 100) :
    StrictlyNested 0 (spiral t) inner := by
  have hs0 := sqrt_three_pos
  have hs1 := sqrt_three_gt
  obtain ⟨hE1, hE2, hsin0, hsin1, hcos0, hcos1⟩ := spiral_bounds ht ht1
  have hE : 0 < Real.exp (-(2 * t)) := Real.exp_pos _
  have eD : spiral t 0 * inner 0 + spiral t 1 * inner 1 =
      -(Real.exp (-(2 * t)) * Real.cos t / 10) := by
    rw [spiral_zero, spiral_one, inner_zero, inner_one]
    ring
  have eC : spiral t 0 * inner 1 - spiral t 1 * inner 0 =
      Real.exp (-(2 * t)) * Real.sin t / 10 := by
    rw [spiral_zero, spiral_one, inner_zero, inner_one]
    ring
  have hEs : Real.exp (-(2 * t)) * Real.sin t ≤ 1 * Real.sin t :=
    mul_le_mul_of_nonneg_right hE2 hsin0.le
  have hEs0 : 0 < Real.exp (-(2 * t)) * Real.sin t := mul_pos hE hsin0
  have hEc0 : 0 < Real.exp (-(2 * t)) * Real.cos t := mul_pos hE hcos0
  have hEc1 : Real.exp (-(2 * t)) * Real.cos t ≤ Real.exp (-(2 * t)) * 1 :=
    mul_le_mul_of_nonneg_left hcos1 hE.le
  have hE3 : (98 / 100 : ℝ) ^ 2 ≤ Real.exp (-(2 * t)) ^ 2 := pow_le_pow_left₀ (by norm_num) hE1 2
  norm_num at hE3
  have h1 : √3 * (9 / 10) ≤
      √3 * (Real.exp (-(2 * t)) ^ 2 - -(Real.exp (-(2 * t)) * Real.cos t / 10)) :=
    mul_le_mul_of_nonneg_left (by linarith) hs0.le
  apply nested_of_dot
  · rw [eC, spiral_sq, eD]
    linarith
  · rw [eC, spiral_sq, eD]
    linarith
  · rw [spiral_sq, eD]
    linarith

theorem exp_gt {x : ℝ} (hx : x ≠ 0) (h1 : -(1 / 100) < x) (h2 : x < 1 / 100) :
    Real.cos x + 2 * Real.sin x < Real.exp (2 * x) := by
  rcases lt_or_gt_of_ne hx with h | h
  · obtain ⟨v, rfl⟩ : ∃ v, x = -v := ⟨-x, by ring⟩
    have hv0 : 0 < v := by linarith
    have hv1 : v < 1 / 100 := by linarith
    rw [Real.cos_neg, Real.sin_neg]
    have e1 := Real.add_one_le_exp (2 * -v)
    have s1 := Real.sin_gt_sub_cube hv0 (by linarith)
    have s2 := Real.sin_gt_sub_cube (show 0 < v / 2 by linarith) (by linarith)
    have c1 : Real.cos v = 1 - 2 * Real.sin (v / 2) ^ 2 := by
      have h3 := Real.cos_two_mul (v / 2)
      rw [show 2 * (v / 2) = v by ring] at h3
      have h4 := Real.sin_sq_add_cos_sq (v / 2)
      linarith
    have hv3 : v * v ≤ 1 / 100 * (1 / 100) :=
      mul_le_mul hv1.le hv1.le hv0.le (by norm_num)
    have hv4 := mul_le_mul_of_nonneg_left hv3 hv0.le
    have s3 : 49 / 100 * v ≤ Real.sin (v / 2) := by linarith
    have s4 : (49 / 100 * v) ^ 2 ≤ Real.sin (v / 2) ^ 2 :=
      pow_le_pow_left₀ (by linarith) s3 2
    have hv5 := mul_le_mul_of_nonneg_right hv1.le (sq_nonneg v)
    have hv6 := pow_pos hv0 2
    rw [c1]
    linarith
  · have e1 := Real.add_one_le_exp (2 * x)
    have s1 := Real.sin_lt h
    have c1 := Real.cos_le_one x
    linarith

theorem spiral_admissible : AdmissibleCurve spiral where
  nested := fun t u ht htu hu => spiral_nested ht htu hu
  inside := fun t ht ht1 => spiral_inner_nested ht ht1
  tangent := by
    intro t ht0 ht1
    have hs0 := sqrt_three_pos
    have hs := sqrt_three_mul_self
    have hs2 : √3 < 2 := by nlinarith
    obtain ⟨hE1, hE2, hsin0, hsin1, hcos0, hcos1⟩ := spiral_bounds ht0 ht1
    refine ⟨(![-(2 * Real.cos t) - Real.sin t, -(2 * Real.sin t) + Real.cos t] : Point), ?_, ?_⟩
    · intro u hu0 hu1 hut
      rw [orient_dir, vec_zero, vec_one]
      have e : (-(2 * Real.cos t) - Real.sin t) * (spiral u 1 - spiral t 1) -
          (-(2 * Real.sin t) + Real.cos t) * (spiral u 0 - spiral t 0) =
          Real.exp (-(2 * t)) -
            Real.exp (-(2 * u)) * (Real.cos (u - t) + 2 * Real.sin (u - t)) := by
        simp only [spiral_zero, spiral_one, Real.cos_sub, Real.sin_sub]
        linear_combination (Real.exp (-(2 * t))) * (Real.sin_sq_add_cos_sq t)
      rw [e, exp_ratio t u]
      have h1 := exp_gt (sub_ne_zero.2 hut) (by linarith) (by linarith)
      have h2 := mul_lt_mul_of_pos_left h1 (Real.exp_pos (-(2 * u)))
      linarith
    · intro z hz
      rw [orient_dir, vec_zero, vec_one]
      have e : (-(2 * Real.cos t) - Real.sin t) * (z 1 - spiral t 1) -
          (-(2 * Real.sin t) + Real.cos t) * (z 0 - spiral t 0) =
          (-(2 * Real.cos t) - Real.sin t) * z 1 -
            (-(2 * Real.sin t) + Real.cos t) * z 0 + Real.exp (-(2 * t)) := by
        simp only [spiral_zero, spiral_one]
        linear_combination (Real.exp (-(2 * t))) * (Real.sin_sq_add_cos_sq t)
      rw [e]
      have p1 := mul_pos hs0 hcos0
      have p2 := mul_pos hs0 hsin0
      have p3 := mul_le_mul_of_nonneg_left hcos1 hs0.le
      have p4 := mul_le_mul_of_nonneg_left hsin1.le hs0.le
      rcases mem_orbit3.1 hz with h | h | h
      · rw [h, inner_zero, inner_one]
        linarith
      · rw [h, rot_inner_zero, rot_inner_one]
        linarith
      · rw [h, rot_rot_inner_zero, rot_rot_inner_one]
        linarith
  bounds := by
    intro t ht0 ht1
    have hs1 := sqrt_three_gt
    obtain ⟨hE1, hE2, hsin0, hsin1, hcos0, hcos1⟩ := spiral_bounds ht0 ht1
    have hE : 0 < Real.exp (-(2 * t)) := Real.exp_pos _
    have p1 := mul_pos hE hcos0
    have p2 := mul_pos hE hsin0
    have p3 := mul_le_mul_of_nonneg_right hE2 hsin0.le
    rw [spiral_zero, spiral_one]
    exact ⟨p1, by linarith, by linarith⟩

/-- The displayed configuration of the written proof, for all parameters: strictly nested, and the
largest subset in convex position has exactly `k + 3 = h + 2` points (`h = k + 1` orbits). -/
theorem spiral_all {k : ℕ} {t : Fin k → ℝ} (ht : StrictMono t)
    (hb : ∀ i, 0 < t i ∧ t i < 1 / 100) :
    (∀ i j, i < j → StrictlyNested 0 (family spiral t i) (family spiral t j)) ∧
    IsGreatest {n | HasConvexNGon n (config 0 (family spiral t))} (k + 3) :=
  ⟨family_nested spiral_admissible ht hb, family_greatest spiral_admissible ht hb⟩

/-- For suitable parameters the configuration is moreover in general position. -/
theorem sharp_spiral (k : ℕ) :
    ∃ t : Fin k → ℝ, StrictMono t ∧ (∀ i, 0 < t i ∧ t i < 1 / 100) ∧
      (∀ i j, i < j → StrictlyNested 0 (family spiral t i) (family spiral t j)) ∧
      (∀ i, (orbit3 0 (family spiral t i)).card = 3) ∧
      (config 0 (family spiral t)).card = 3 * (k + 1) ∧
      GeneralPosition (config 0 (family spiral t)) ∧
      IsGreatest {n | HasConvexNGon n (config 0 (family spiral t))} (k + 3) :=
  sharp_of_admissible spiral_admissible k

end ErdosSzekeres.NestedOrbits
