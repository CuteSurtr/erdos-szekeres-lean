import FanChain
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

namespace ErdosSzekeres.SixfoldEncoding

/-- A vertex in polar coordinates about the common centre of the hexagons. -/
noncomputable def polar (o : Point) (r θ : ℝ) : Point :=
  ![o 0 + r * Real.cos θ, o 1 + r * Real.sin θ]

theorem polar_radius (o : Point) (r θ : ℝ) :
    (polar o r θ 0 - o 0)^2 + (polar o r θ 1 - o 1)^2 = r^2 := by
  simp only [polar, Matrix.cons_val_zero, Matrix.cons_val_one, add_sub_cancel_left]
  linear_combination r^2 * Real.sin_sq_add_cos_sq θ

/-- Signed area in polar coordinates. The common centre cancels. -/
theorem orient_polar (o : Point) (a b c α β γ : ℝ) :
    orient (polar o a α) (polar o b β) (polar o c γ) =
      a * b * Real.sin (β - α) + b * c * Real.sin (γ - β) - a * c * Real.sin (γ - α) := by
  simp only [orient, polar, Matrix.cons_val_zero, Matrix.cons_val_one, Real.sin_sub]
  ring

theorem sin_split_strict {x y : ℝ} (hx : 0 < x) (hy : 0 < y) (span : x + y < Real.pi) :
    0 < Real.sin x + Real.sin y - Real.sin (x + y) := by
  have xp : x < Real.pi := by linarith
  have yp : y < Real.pi := by linarith
  have cx : Real.cos x < 1 := by
    simpa using Real.cos_lt_cos_of_nonneg_of_le_pi (le_refl 0) xp.le hx
  have cy : Real.cos y < 1 := by
    simpa using Real.cos_lt_cos_of_nonneg_of_le_pi (le_refl 0) yp.le hy
  have sx := Real.sin_pos_of_pos_of_lt_pi hx xp
  have sy := Real.sin_pos_of_pos_of_lt_pi hy yp
  rw [Real.sin_add]
  nlinarith only [mul_pos sx (sub_pos.mpr cy), mul_pos sy (sub_pos.mpr cx)]

/-- For three ordered rays in an open semicircle, placing the middle vertex
at least as far from the centre as the endpoints forces a positive turn. -/
theorem polar_outer_middle {o : Point} {a b c α β γ : ℝ}
    (ha : 0 < a) (hc : 0 < c) (ab : a ≤ b) (cb : c ≤ b)
    (first : α < β) (second : β < γ) (span : γ - α < Real.pi) :
    0 < orient (polar o a α) (polar o b β) (polar o c γ) := by
  have x := sub_pos.mpr first
  have y := sub_pos.mpr second
  have gap : (β - α) + (γ - β) = γ - α := by ring
  have s₁ := Real.sin_pos_of_pos_of_lt_pi x (by linarith : β - α < Real.pi)
  have s₂ := Real.sin_pos_of_pos_of_lt_pi y (by linarith : γ - β < Real.pi)
  have strict := sin_split_strict x y (gap.trans_lt span)
  rw [gap] at strict
  rw [orient_polar]
  nlinarith only [mul_pos (mul_pos ha hc) strict,
    mul_nonneg (mul_nonneg ha.le (sub_nonneg.mpr cb)) s₁.le,
    mul_nonneg (mul_nonneg hc.le (sub_nonneg.mpr ab)) s₂.le]

/-- When each of the three successive circular gaps is less than π, the
orientation in their circular order is positive for every positive radius. -/
theorem polar_surrounding {o : Point} {a b c α β γ : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (first : 0 < β - α) (first_span : β - α < Real.pi)
    (second : 0 < γ - β) (second_span : γ - β < Real.pi)
    (wrap : Real.pi < γ - α) :
    0 < orient (polar o a α) (polar o b β) (polar o c γ) := by
  have s₁ := Real.sin_pos_of_pos_of_lt_pi first first_span
  have s₂ := Real.sin_pos_of_pos_of_lt_pi second second_span
  have s₃ := Real.sin_pos_of_pos_of_lt_pi (sub_pos.mpr wrap)
    (by linarith only [first_span, second_span] : γ - α - Real.pi < Real.pi)
  rw [Real.sin_sub_pi] at s₃
  rw [orient_polar, sub_eq_add_neg]
  exact add_pos (add_pos (mul_pos (mul_pos ha hb) s₁) (mul_pos (mul_pos hb hc) s₂))
    (neg_pos.mpr (mul_neg_of_pos_of_neg (mul_pos ha hc) (neg_pos.mp s₃)))

/-- Nested concentric rings provide the complete geometric hypothesis of the
terminal search clause. Distinct points on the pivot's own ring are allowed. -/
theorem terminal_clause_for_rings {o x y z : Point} {r θ : ℝ} {Q : Set Point} {S : Finset Point}
    (ha : polar o r θ ∈ S) (inside : Q ⊆ (S : Set Point))
    (apart : ∀ u ∈ Q, u ≠ polar o r θ) (hr : 0 < r)
    (rings : ∀ u ∈ Q, ∃ ρ φ, 0 ≤ ρ ∧ ρ ≤ r ∧ u = polar o ρ φ)
    (avoids : ¬ HasConvexNGon 8 S) (hz : z ∈ Q) :
    ¬ (Reach (polar o r θ) Q 6 x y ∧ 0 < orient (polar o r θ) y z ∧ 0 < orient x y z) := by
  apply terminal_clause_in_disk ha inside apart r hr (polar_radius o r θ) _ avoids hz
  intro u hu
  obtain ⟨ρ, φ, nonneg, le, rfl⟩ := rings u hu
  rw [polar_radius]
  exact pow_le_pow_left₀ nonneg le 2

end ErdosSzekeres.SixfoldEncoding
