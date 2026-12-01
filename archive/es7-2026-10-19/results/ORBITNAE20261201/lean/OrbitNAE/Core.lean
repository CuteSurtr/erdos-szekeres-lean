import ErdosSzekeres.Orientation
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Sign.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
# Three orbits of an order-three sign symmetry: the algebraic core

`A, B, C : ZMod 3 → Point` are nine points of the real plane. Write `p r j` for the determinant of
`A (r+1), A (r+2), B j` and `q r k` for the determinant of `A (r+1), A (r+2), C k`. The three-term
Grassmann–Plücker relation gives, for all `i j k`,

  `det(A 0, A 1, A 2) * det(A i, B j, C k) = p (i+1) j * q (i+2) k - p (i+2) j * q (i+1) k`.

Suppose the nine determinants with `i + j + k = s` have the same strict sign. Then the nine right-hand
sides have the same strict sign, say all positive:  `y i j < x i j`  for `k = s - i - j`.

* The sign of `p r j` depends only on `j - r` and the sign of `q r k` only on `k - r`. Hence the sign of
  `x i j` is `e (j - i - 1)` and the sign of `y i j` is `e (j - i - 2)` for one function `e` on `ZMod 3`.
  From `y i j < x i j`: if `e (v - 1)` is positive, so is `e v`. Going around the cycle, `e` is constant.
* The product of the nine `x i j` and the product of the nine `y i j` are the same product of the eighteen
  numbers `p r j`, `q r k`. If `e` is positive, multiplying the nine inequalities gives `P < P`; if `e` is
  negative, the nine inequalities `-x i j < -y i j` between positive numbers give `P < P` again.

No convex hull is used, only the signs of the triples (A,A,B), (A,A,C) and (A,B,C) and that
(A,A,A), (A,A,B), (A,A,C) are not collinear.
-/

namespace OrbitNAE

open ErdosSzekeres (orient)

/-- Points of the real plane (the same abbreviation as `ErdosSzekeres.Point`). The determinant
`orient a b c = (b 0 - a 0) * (c 1 - a 1) - (b 1 - a 1) * (c 0 - a 0)` is the one of the library. -/
abbrev Point := Fin 2 → ℝ

/-! ### Arithmetic modulo three -/

theorem zmod3_cases : ∀ t : ZMod 3, t = 0 ∨ t = 1 ∨ t = 2 := by decide
theorem zmod3_x : ∀ s i j : ZMod 3, s - i - j - (i + 2) = s - (j - (i + 1)) := by decide
theorem zmod3_y : ∀ s i j : ZMod 3, s - i - j - (i + 1) = s - (j - (i + 2)) := by decide
theorem zmod3_v1 : ∀ v : ZMod 3, v + 1 - (0 + 2) = v - 1 := by decide
theorem zmod3_v2 : ∀ v : ZMod 3, v + 1 - (0 + 1) = v := by decide
theorem zmod3_11 : ∀ i : ZMod 3, i + 1 + 1 = i + 2 := by decide
theorem zmod3_12 : ∀ i : ZMod 3, i + 1 + 2 = i := by decide
theorem zmod3_21 : ∀ i : ZMod 3, i + 2 + 1 = i := by decide
theorem zmod3_22 : ∀ i : ZMod 3, i + 2 + 2 = i + 1 := by decide
theorem zmod3_phase : ∀ i s i' j' : ZMod 3,
    i + s - i' - j' = s - (j' - (i' - i)) + (i' - i) := by decide

/-! ### Real numbers -/

/-- All nine products `p (i+u) j * q (i+v) (s-i-j)` together contain every `p r j` and every `q r k` once. -/
theorem prod_shift (p q : ZMod 3 → ZMod 3 → ℝ) (s u v : ZMod 3) :
    ∏ i, ∏ j, p (i + u) j * q (i + v) (s - i - j) =
      (∏ r, ∏ j, p r j) * ∏ r, ∏ k, q r k := by
  have h1 : ∏ i, ∏ j, p (i + u) j = ∏ r, ∏ j, p r j :=
    Equiv.prod_comp (Equiv.addRight u) (fun r => ∏ j, p r j)
  have h2 : ∏ i, ∏ j, q (i + v) (s - i - j) = ∏ r, ∏ k, q r k :=
    calc ∏ i, ∏ j, q (i + v) (s - i - j) = ∏ i, ∏ k, q (i + v) k :=
          Finset.prod_congr rfl fun i _ =>
            Equiv.prod_comp (Equiv.subLeft (s - i)) (fun k => q (i + v) k)
      _ = ∏ r, ∏ k, q r k := Equiv.prod_comp (Equiv.addRight v) (fun r => ∏ k, q r k)
  simp_rw [Finset.prod_mul_distrib]
  rw [h1, h2]

/-- Nine strict inequalities between positive products with the same eighteen factors are impossible. -/
theorem no_positive_cycle (p q : ZMod 3 → ZMod 3 → ℝ) (s u v u' v' : ZMod 3)
    (hpos : ∀ i j, 0 < p (i + u) j * q (i + v) (s - i - j))
    (h : ∀ i j, p (i + u) j * q (i + v) (s - i - j) < p (i + u') j * q (i + v') (s - i - j)) :
    False := by
  have hlt : ∏ i, ∏ j, p (i + u) j * q (i + v) (s - i - j) <
      ∏ i, ∏ j, p (i + u') j * q (i + v') (s - i - j) :=
    Finset.prod_lt_prod_of_nonempty (fun i _ => Finset.prod_pos fun j _ => hpos i j)
      (fun i _ => Finset.prod_lt_prod_of_nonempty (fun j _ => hpos i j) (fun j _ => h i j)
        Finset.univ_nonempty)
      Finset.univ_nonempty
  rw [prod_shift p q s u v, prod_shift p q s u' v'] at hlt
  exact lt_irrefl _ hlt

theorem pos_iff_of_sign_eq {a b : ℝ} (h : SignType.sign a = SignType.sign b) : 0 < a ↔ 0 < b := by
  rw [← sign_eq_one_iff, h, sign_eq_one_iff]

theorem neg_iff_of_sign_eq {a b : ℝ} (h : SignType.sign a = SignType.sign b) : a < 0 ↔ b < 0 := by
  rw [← sign_eq_neg_one_iff, h, sign_eq_neg_one_iff]

/-- A sign function invariant under the simultaneous shift of both indices depends only on the difference. -/
theorem sign_diff (p : ZMod 3 → ZMod 3 → ℝ)
    (hp : ∀ r j, SignType.sign (p (r + 1) (j + 1)) = SignType.sign (p r j)) (r j : ZMod 3) :
    SignType.sign (p r j) = SignType.sign (p 0 (j - r)) := by
  have step : ∀ t : ZMod 3, ∀ a b : ZMod 3,
      SignType.sign (p (a + t) (b + t)) = SignType.sign (p a b) := by
    intro t a b
    rcases zmod3_cases t with rfl | rfl | rfl
    · rw [add_zero, add_zero]
    · exact hp a b
    · rw [← zmod3_11 a, ← zmod3_11 b, hp, hp]
  have := step r 0 (j - r)
  rw [zero_add, sub_add_cancel] at this
  exact this

/-- The cyclic comparison: with shift-invariant nonzero signs, the nine strict inequalities
`p (i+2) j * q (i+1) (s-i-j) < p (i+1) j * q (i+2) (s-i-j)` cannot all hold. -/
theorem no_cycle (p q : ZMod 3 → ZMod 3 → ℝ) (s : ZMod 3)
    (hp0 : ∀ r j, p r j ≠ 0) (hq0 : ∀ r k, q r k ≠ 0)
    (hp : ∀ r j, SignType.sign (p (r + 1) (j + 1)) = SignType.sign (p r j))
    (hq : ∀ r k, SignType.sign (q (r + 1) (k + 1)) = SignType.sign (q r k))
    (h : ∀ i j, p (i + 2) j * q (i + 1) (s - i - j) < p (i + 1) j * q (i + 2) (s - i - j)) :
    False := by
  -- the common sign function
  obtain ⟨e, he⟩ : ∃ e : ZMod 3 → ℝ, ∀ v, e v = p 0 v * q 0 (s - v) := ⟨_, fun _ => rfl⟩
  have hsx : ∀ i j, SignType.sign (p (i + 1) j * q (i + 2) (s - i - j)) =
      SignType.sign (e (j - (i + 1))) := by
    intro i j
    rw [he, sign_mul, sign_mul, sign_diff p hp (i + 1) j, sign_diff q hq (i + 2) (s - i - j),
      zmod3_x s i j]
  have hsy : ∀ i j, SignType.sign (p (i + 2) j * q (i + 1) (s - i - j)) =
      SignType.sign (e (j - (i + 2))) := by
    intro i j
    rw [he, sign_mul, sign_mul, sign_diff p hp (i + 2) j, sign_diff q hq (i + 1) (s - i - j),
      zmod3_y s i j]
  -- going around the cycle
  have hstep : ∀ v : ZMod 3, 0 < e (v - 1) → 0 < e v := by
    intro v hv
    have hy : 0 < p (0 + 2) (v + 1) * q (0 + 1) (s - 0 - (v + 1)) := by
      rw [pos_iff_of_sign_eq (hsy 0 (v + 1)), zmod3_v1 v]
      exact hv
    have hx := hy.trans (h 0 (v + 1))
    rw [pos_iff_of_sign_eq (hsx 0 (v + 1)), zmod3_v2 v] at hx
    exact hx
  have he0 : ∀ v, e v ≠ 0 := fun v => by
    rw [he]; exact mul_ne_zero (hp0 0 v) (hq0 0 (s - v))
  have h01 : 0 < e 0 → 0 < e 1 := fun h0 => hstep 1 (by simpa using h0)
  have h12 : 0 < e 1 → 0 < e 2 := fun h1 => hstep 2 (by
    have : (2 : ZMod 3) - 1 = 1 := by decide
    rw [this]; exact h1)
  have h20 : 0 < e 2 → 0 < e 0 := fun h2 => hstep 0 (by
    have : (0 : ZMod 3) - 1 = 2 := by decide
    rw [this]; exact h2)
  by_cases h0 : 0 < e 0
  · -- all products are positive
    have hpos : ∀ v, 0 < e v := by
      intro v
      rcases zmod3_cases v with rfl | rfl | rfl
      · exact h0
      · exact h01 h0
      · exact h12 (h01 h0)
    exact no_positive_cycle p q s 2 1 1 2
      (fun i j => (pos_iff_of_sign_eq (hsy i j)).2 (hpos _)) h
  · -- all products are negative
    have hneg : ∀ v, e v < 0 := by
      intro v
      refine lt_of_le_of_ne (not_lt.1 ?_) (he0 v)
      rcases zmod3_cases v with rfl | rfl | rfl
      · exact h0
      · exact fun h1 => h0 (h20 (h12 h1))
      · exact fun h2 => h0 (h20 h2)
    refine no_positive_cycle p (fun r k => -q r k) s 1 2 2 1 (fun i j => ?_) (fun i j => ?_)
    · have := (neg_iff_of_sign_eq (hsx i j)).2 (hneg _)
      simp only [mul_neg]
      linarith
    · have := h i j
      simp only [mul_neg]
      linarith

/-! ### Nine points -/

/-- The three-term Grassmann–Plücker relation for five points of the plane. -/
theorem grassmann_pluecker (X Y Z U V : Point) :
    orient X Y Z * orient X U V = orient Z X U * orient X Y V - orient X Y U * orient Z X V := by
  unfold orient; ring

theorem orient_A (A : ZMod 3 → Point) (i : ZMod 3) :
    orient (A i) (A (i + 1)) (A (i + 2)) = orient (A 0) (A 1) (A 2) := by
  have e11 : (1 : ZMod 3) + 1 = 2 := by decide
  have e12 : (1 : ZMod 3) + 2 = 0 := by decide
  have e21 : (2 : ZMod 3) + 1 = 0 := by decide
  have e22 : (2 : ZMod 3) + 2 = 1 := by decide
  rcases zmod3_cases i with rfl | rfl | rfl
  · rw [zero_add, zero_add]
  · rw [e11, e12]; unfold orient; ring
  · rw [e21, e22]; unfold orient; ring

/-- The relation in the form used here (all indices modulo three). -/
theorem phase_identity (A B C : ZMod 3 → Point) (i j k : ZMod 3) :
    orient (A 0) (A 1) (A 2) * orient (A i) (B j) (C k) =
      orient (A (i + 1 + 1)) (A (i + 1 + 2)) (B j) * orient (A (i + 2 + 1)) (A (i + 2 + 2)) (C k) -
      orient (A (i + 2 + 1)) (A (i + 2 + 2)) (B j) * orient (A (i + 1 + 1)) (A (i + 1 + 2)) (C k) := by
  rw [zmod3_11, zmod3_12, zmod3_21, zmod3_22, ← orient_A A i]
  exact grassmann_pluecker _ _ _ _ _

/-- **Core theorem.** Nine points `A i, B j, C k`. Assume that no triple (A,A,A), (A,A,B), (A,A,C) used below
is collinear and that the signs of the triples (A,A,B) and (A,A,C) do not change when all indices are
increased by one. Then, for every phase `s`, the nine determinants of `A i, B j, C k` with `i + j + k = s`
are not all positive and not all negative. -/
theorem nine_not_monochromatic (A B C : ZMod 3 → Point)
    (hA : orient (A 0) (A 1) (A 2) ≠ 0)
    (hB0 : ∀ r j, orient (A (r + 1)) (A (r + 2)) (B j) ≠ 0)
    (hC0 : ∀ r k, orient (A (r + 1)) (A (r + 2)) (C k) ≠ 0)
    (hB : ∀ r j, SignType.sign (orient (A (r + 1 + 1)) (A (r + 1 + 2)) (B (j + 1))) =
      SignType.sign (orient (A (r + 1)) (A (r + 2)) (B j)))
    (hC : ∀ r k, SignType.sign (orient (A (r + 1 + 1)) (A (r + 1 + 2)) (C (k + 1))) =
      SignType.sign (orient (A (r + 1)) (A (r + 2)) (C k)))
    (s : ZMod 3) :
    (¬ ∀ i j, 0 < orient (A i) (B j) (C (s - i - j))) ∧
      ¬ ∀ i j, orient (A i) (B j) (C (s - i - j)) < 0 := by
  let p : ZMod 3 → ZMod 3 → ℝ := fun r j => orient (A (r + 1)) (A (r + 2)) (B j)
  let q : ZMod 3 → ZMod 3 → ℝ := fun r k => orient (A (r + 1)) (A (r + 2)) (C k)
  have hid : ∀ i j, orient (A 0) (A 1) (A 2) * orient (A i) (B j) (C (s - i - j)) =
      p (i + 1) j * q (i + 2) (s - i - j) - p (i + 2) j * q (i + 1) (s - i - j) :=
    fun i j => phase_identity A B C i j (s - i - j)
  have hpos : ¬ ∀ i j, 0 < orient (A 0) (A 1) (A 2) * orient (A i) (B j) (C (s - i - j)) := by
    intro h
    refine no_cycle p q s hB0 hC0 hB hC fun i j => ?_
    have := h i j
    rw [hid] at this
    linarith
  have hneg : ¬ ∀ i j, orient (A 0) (A 1) (A 2) * orient (A i) (B j) (C (s - i - j)) < 0 := by
    intro h
    refine no_cycle q p s hC0 hB0 hC hB fun i k => ?_
    have := h i (s - i - k)
    rw [hid] at this
    have hk : s - i - (s - i - k) = k := by ring
    rw [hk] at this
    linarith [mul_comm (q (i + 2) k) (p (i + 1) (s - i - k)),
      mul_comm (q (i + 1) k) (p (i + 2) (s - i - k))]
  rcases lt_or_gt_of_ne hA with hΔ | hΔ
  · exact ⟨fun h => hneg fun i j => mul_neg_of_neg_of_pos hΔ (h i j),
      fun h => hpos fun i j => mul_pos_of_neg_of_neg hΔ (h i j)⟩
  · exact ⟨fun h => hpos fun i j => mul_pos hΔ (h i j),
      fun h => hneg fun i j => mul_neg_of_pos_of_neg hΔ (h i j)⟩

end OrbitNAE
