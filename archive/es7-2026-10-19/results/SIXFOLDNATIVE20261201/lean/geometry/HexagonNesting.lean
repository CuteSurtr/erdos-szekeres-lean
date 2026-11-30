import PolarAngles
import ErdosSzekeres.Suk.SupportingLines

namespace ErdosSzekeres.SixfoldEncoding

private theorem sin_gap_product (x y : ℝ) :
    Real.sin x + Real.sin y - Real.sin (x + y) =
      4 * Real.sin (x / 2) * Real.sin (y / 2) * Real.sin ((x + y) / 2) := by
  have diff : Real.cos ((x - y) / 2) - Real.cos ((x + y) / 2) =
      2 * Real.sin (x / 2) * Real.sin (y / 2) := by
    rw [Real.cos_sub_cos, show ((x - y) / 2 + (x + y) / 2) / 2 = x / 2 by ring,
      show ((x - y) / 2 - (x + y) / 2) / 2 = -(y / 2) by ring, Real.sin_neg]
    ring
  have twice : Real.sin (x + y) = 2 * Real.sin ((x + y) / 2) * Real.cos ((x + y) / 2) := by
    conv_lhs => rw [show x + y = 2 * ((x + y) / 2) by ring, Real.sin_two_mul]
  rw [Real.sin_add_sin, twice]
  linear_combination 2 * Real.sin ((x + y) / 2) * diff

/-- Every positively ordered triple of distinct points on one circle turns left. -/
theorem polar_same_circle {o : Point} {r α β γ : ℝ} (hr : 0 < r)
    (ab : α < β) (bc : β < γ) (turn : γ < α + 2 * Real.pi) :
    0 < orient (polar o r α) (polar o r β) (polar o r γ) := by
  have gap : (β - α) + (γ - β) = γ - α := by ring
  have product := sin_gap_product (β - α) (γ - β)
  rw [gap] at product
  have h₁ := Real.sin_pos_of_pos_of_lt_pi (show 0 < (β - α) / 2 by linarith) (by linarith)
  have h₂ := Real.sin_pos_of_pos_of_lt_pi (show 0 < (γ - β) / 2 by linarith) (by linarith)
  have h₃ := Real.sin_pos_of_pos_of_lt_pi (show 0 < (γ - α) / 2 by linarith) (by linarith)
  have pos : 0 < Real.sin (β - α) + Real.sin (γ - β) - Real.sin (γ - α) := by
    rw [product]
    positivity
  rw [orient_polar]
  nlinarith only [mul_pos (mul_pos hr hr) pos]

noncomputable def hexVertex (o : Point) (r θ : ℝ) (j : Fin 6) : Point :=
  polar o r (θ + j.val * (Real.pi / 3))

theorem hex_edge_nonnegative (o : Point) {r : ℝ} (hr : 0 < r) (θ : ℝ) (j : Fin 6) :
    0 ≤ orient (hexVertex o r θ 0) (hexVertex o r θ 1) (hexVertex o r θ j) := by
  by_cases z : j = 0
  · subst j
    simp [orient]
  by_cases one : j = 1
  · subst j
    simp [orient, mul_comm]
  have jn : 1 < j.val := by
    have nz : j.val ≠ 0 := fun h => z (Fin.ext h)
    have no : j.val ≠ 1 := fun h => one (Fin.ext h)
    omega
  have lo : (1 : ℝ) < j.val := by exact_mod_cast jn
  have hi : (j.val : ℝ) < 6 := by exact_mod_cast j.isLt
  apply (polar_same_circle hr _ _ _).le
  · simp only [Fin.val_zero, Fin.val_one, Nat.cast_zero, Nat.cast_one, zero_mul, one_mul]
    linarith [Real.pi_pos]
  · simp only [Fin.val_one, Nat.cast_one, one_mul]
    linarith only [mul_lt_mul_of_pos_right lo (show 0 < Real.pi / 3 by positivity)]
  · simp only [Fin.val_zero, Nat.cast_zero, zero_mul]
    linarith only [mul_lt_mul_of_pos_right hi (show 0 < Real.pi / 3 by positivity)]

/-- The orientation unit emitted for every inner vertex follows from containment
in the outer hexagon and noncollinearity with the two endpoints of its edge. -/
theorem nested_hexagon_edge {o x : Point} {r θ : ℝ} (hr : 0 < r)
    (nested : x ∈ convexHull ℝ (Set.range (hexVertex o r θ)))
    (noncollinear : orient (hexVertex o r θ 0) (hexVertex o r θ 1) x ≠ 0) :
    0 < orient (hexVertex o r θ 0) (hexVertex o r θ 1) x := by
  have subset : Set.range (hexVertex o r θ) ⊆
      {u : Point | 0 ≤ orient (hexVertex o r θ 0) (hexVertex o r θ 1) u} := by
    rintro _ ⟨j, rfl⟩
    exact hex_edge_nonnegative o hr θ j
  have h := convexHull_min subset (Suk.convex_orient_nonnegative _ _) nested
  exact lt_of_le_of_ne h noncollinear.symm

end ErdosSzekeres.SixfoldEncoding
