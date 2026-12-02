import ErdosSzekeres.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Convex.Combination
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# Two concentric regular polygons (RESULTS row D10, record `ALGAN20261112` §5)

The outer polygon has the vertices `v k = e^{2πik/m}`, the inner one `w k = ρ e^{i(D + 2πk/m)}` (`k : ℤ`, period `m`). Here: points by
angle, a criterion for extreme points and for points of the hull, and the three local facts.
-/

namespace TwoLayer

open ErdosSzekeres Real

/-- The point with polar coordinates `(r, a)`. -/
noncomputable def pol (r a : ℝ) : Point := ![r * cos a, r * sin a]

@[simp] theorem pol_zero (r a : ℝ) : pol r a 0 = r * cos a := rfl
@[simp] theorem pol_one (r a : ℝ) : pol r a 1 = r * sin a := rfl

/-- The inner product with the direction `u`. -/
noncomputable def dirLin (u : ℝ) : Point →ₗ[ℝ] ℝ where
  toFun p := p 0 * cos u + p 1 * sin u
  map_add' p q := by simp only [Pi.add_apply]; ring
  map_smul' c p := by simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem dirLin_apply (u : ℝ) (p : Point) : dirLin u p = p 0 * cos u + p 1 * sin u := rfl

theorem dirLin_pol (u r a : ℝ) : dirLin u (pol r a) = r * cos (a - u) := by
  rw [dirLin_apply, pol_zero, pol_one, cos_sub]; ring

theorem comb_lt {a b X Y M : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : a + b = 1) (hX : X < M) (hY : Y ≤ M) : a * X + b * Y < M := by
  have h1 : a * X < a * M := mul_lt_mul_of_pos_left hX ha
  have h2 : b * Y ≤ b * M := mul_le_mul_of_nonneg_left hY hb.le
  have h3 : a * M + b * M = M := by rw [← add_mul, hab, one_mul]
  linarith

/-- A point that is strictly higher than all the others in some direction, up to one exception at most as high, is extreme. -/
theorem notMem_hull_of_dir {S : Set Point} {p q : Point} (u : ℝ) (hpq : p ≠ q) (hq : dirLin u q ≤ dirLin u p)
    (h : ∀ x ∈ S, x ≠ p → x ≠ q → dirLin u x < dirLin u p) : p ∉ convexHull ℝ (S \ {p}) := by
  intro hp
  have hray : ∀ t : ℝ, 0 ≤ t → dirLin u (q + t • (q - p)) ≤ dirLin u p := by
    intro t ht
    rw [map_add, map_smul, map_sub, smul_eq_mul]
    nlinarith
  have hconv : Convex ℝ {x : Point | dirLin u x < dirLin u p ∨ ∃ t : ℝ, 0 ≤ t ∧ x = q + t • (q - p)} := by
    rw [convex_iff_forall_pos]
    intro x hx y hy a b ha hb hab
    have hlin : ∀ z z' : Point, dirLin u (a • z + b • z') = a * dirLin u z + b * dirLin u z' := by
      intro z z'
      rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
    rcases hx with hx | ⟨t, ht, rfl⟩ <;> rcases hy with hy | ⟨s, hs, rfl⟩
    · left
      rw [hlin]
      exact comb_lt ha hb hab hx hy.le
    · left
      rw [hlin]
      exact comb_lt ha hb hab hx (hray s hs)
    · left
      rw [hlin, add_comm]
      exact comb_lt hb ha (by linarith) hy (hray t ht)
    · right
      refine ⟨a * t + b * s, by positivity, ?_⟩
      have hb1 : b = 1 - a := by linarith
      subst hb1
      module
  have hsub : S \ {p} ⊆ {x : Point | dirLin u x < dirLin u p ∨ ∃ t : ℝ, 0 ≤ t ∧ x = q + t • (q - p)} := by
    rintro x ⟨hx, hxp⟩
    by_cases hxq : x = q
    · right; exact ⟨0, le_rfl, by rw [hxq, zero_smul, add_zero]⟩
    · left; exact h x hx hxp hxq
  rcases convexHull_min hsub hconv hp with h1 | ⟨t, ht, h2⟩
  · exact lt_irrefl _ h1
  · apply hpq
    have h3 : (1 + t) • (p - q) = 0 := by
      have e : (1 + t) • (p - q) = p - (q + t • (q - p)) := by module
      rw [e, ← h2, sub_self]
    rcases smul_eq_zero.1 h3 with h4 | h4
    · linarith
    · exact sub_eq_zero.1 h4

/-! ## Combinations -/

/-- `x = b y + c z` with weights of sum at most one lies in the hull as soon as the origin does. -/
theorem mem_hull_of_comb {S : Set Point} {x y z : Point} {b c : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c) (hbc : b + c ≤ 1) (hx : x = b • y + c • z)
    (hy : y ∈ S) (hz : z ∈ S) (h0 : (0 : Point) ∈ convexHull ℝ S) : x ∈ convexHull ℝ S := by
  have hS := convex_convexHull ℝ S
  have hy' := subset_convexHull ℝ S hy
  have hz' := subset_convexHull ℝ S hz
  have h := hS.sum_mem (t := Finset.univ) (w := ![b, c, 1 - b - c]) (z := ![y, z, 0])
    (by intro i _; fin_cases i <;> simp <;> linarith) (by simp [Fin.sum_univ_three])
    (by intro i _; fin_cases i <;> simp [hy', hz', h0])
  simpa [Fin.sum_univ_three, hx] using h

/-- A convex combination of four points. -/
theorem mem_hull_four {S : Set Point} {x p q r s : Point} {a b c d : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hsum : a + b + c + d = 1) (hx : x = a • p + b • q + c • r + d • s) (hp : p ∈ S) (hq : q ∈ S) (hr : r ∈ S) (hs : s ∈ S) :
    x ∈ convexHull ℝ S := by
  have hS := convex_convexHull ℝ S
  have h := hS.sum_mem (t := Finset.univ) (w := ![a, b, c, d]) (z := ![p, q, r, s])
    (by intro i _; fin_cases i <;> simp <;> assumption) (by simp [Fin.sum_univ_four]; linarith)
    (by
      intro i _
      fin_cases i <;> simp
      · exact subset_convexHull ℝ S hp
      · exact subset_convexHull ℝ S hq
      · exact subset_convexHull ℝ S hr
      · exact subset_convexHull ℝ S hs)
  simpa [Fin.sum_univ_four, hx] using h

/-! ## The local facts -/

/-- `w` between `v` and the next `w`: a combination of them. -/
theorem comb_vw {ρ D a c : ℝ} (hs : sin (D + 2 * a) ≠ 0) :
    pol ρ (c + D) = (ρ * sin (2 * a) / sin (D + 2 * a)) • pol 1 c + (sin D / sin (D + 2 * a)) • pol ρ (c + D + 2 * a) := by
  have key1 : sin (2 * a) * cos c + sin D * cos (c + D + 2 * a) = sin (D + 2 * a) * cos (c + D) := by
    rw [show c + D + 2 * a = c + (D + 2 * a) by ring, cos_add c (D + 2 * a), cos_add c D]
    have h1 : sin (2 * a) = sin (D + 2 * a) * cos D - cos (D + 2 * a) * sin D := by
      rw [← sin_sub]; ring_nf
    rw [h1]; ring
  have key2 : sin (2 * a) * sin c + sin D * sin (c + D + 2 * a) = sin (D + 2 * a) * sin (c + D) := by
    rw [show c + D + 2 * a = c + (D + 2 * a) by ring, sin_add c (D + 2 * a), sin_add c D]
    have h1 : sin (2 * a) = sin (D + 2 * a) * cos D - cos (D + 2 * a) * sin D := by
      rw [← sin_sub]; ring_nf
    rw [h1]; ring
  funext i
  fin_cases i
  · simp only [Fin.zero_eta, pol_zero, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    field_simp
    linear_combination (-ρ) * key1
  · simp only [Fin.mk_one, pol_one, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    field_simp
    linear_combination (-ρ) * key2

/-- `w` between two consecutive `v`: a combination of them. -/
theorem comb_vv {ρ D a c : ℝ} (hs : sin (2 * a) ≠ 0) :
    pol ρ (c + D) = (ρ * sin (2 * a - D) / sin (2 * a)) • pol 1 c + (ρ * sin D / sin (2 * a)) • pol 1 (c + 2 * a) := by
  have key1 : sin (2 * a - D) * cos c + sin D * cos (c + 2 * a) = sin (2 * a) * cos (c + D) := by
    rw [cos_add c (2 * a), cos_add c D, sin_sub]; ring
  have key2 : sin (2 * a - D) * sin c + sin D * sin (c + 2 * a) = sin (2 * a) * sin (c + D) := by
    rw [sin_add c (2 * a), sin_add c D, sin_sub]; ring
  funext i
  fin_cases i
  · simp only [Fin.zero_eta, pol_zero, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    field_simp
    linear_combination (-ρ) * key1
  · simp only [Fin.mk_one, pol_one, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    field_simp
    linear_combination (-ρ) * key2

/-- The sum of the two neighbours of `w`. -/
theorem sum_neighbours (ρ a c : ℝ) : pol ρ (c - 2 * a) + pol ρ (c + 2 * a) = (2 * cos (2 * a)) • pol ρ c := by
  funext i
  fin_cases i
  · simp only [Fin.zero_eta, pol_zero, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rw [cos_sub, cos_add]; ring
  · simp only [Fin.mk_one, pol_one, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rw [sin_sub, sin_add]; ring

end TwoLayer
