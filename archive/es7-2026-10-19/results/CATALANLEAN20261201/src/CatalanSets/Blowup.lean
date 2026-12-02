import CatalanSets.Cluster
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Tiny rotated copies of a cluster on the regular `(2h+1)`-gon (RESULTS row D7; Lemma 1 of `PRIMEFOLD/cluster/PROOFS.md` for this case)

The vertex `j` of the polygon is the vertex `(-1, 0)` turned by `2 j α`, `α = π / (2h+1)`. Directions of a cluster are measured by their slopes; the direction from the vertex
`0` to the vertex `i` has slope `sl h i = -cot (i α)`.
-/

namespace CatalanSets

open ErdosSzekeres ErdosSzekeres.LowerBound

/-- Half of the angle between two neighbouring vertices. -/
noncomputable def al (h : ℕ) : ℝ := Real.pi / (2 * h + 1)

theorem den_pos (h : ℕ) : (0 : ℝ) < 2 * h + 1 := by positivity

theorem al_pos (h : ℕ) : 0 < al h := div_pos Real.pi_pos (den_pos h)

theorem al_mul (h : ℕ) : (2 * h + 1) * al h = Real.pi := by
  rw [al, mul_div_cancel₀ _ (den_pos h).ne']

theorem al_lt {h i : ℕ} (hi : i ≤ 2 * h) : i * al h < Real.pi := by
  rw [← al_mul h]
  refine mul_lt_mul_of_pos_right ?_ (al_pos h)
  have : (i : ℝ) ≤ 2 * h := by exact_mod_cast hi
  linarith

theorem sin_pos' {h i : ℕ} (h1 : 1 ≤ i) (hi : i ≤ 2 * h) : 0 < Real.sin (i * al h) :=
  Real.sin_pos_of_pos_of_lt_pi (mul_pos (by exact_mod_cast h1) (al_pos h)) (al_lt hi)

/-- The slope `-cot (i α)`. -/
noncomputable def ct (h i : ℕ) : ℝ := -(Real.cos (i * al h) / Real.sin (i * al h))

theorem ct_lt {h i j : ℕ} (h1 : 1 ≤ i) (hij : i < j) (hj : j ≤ 2 * h) : ct h i < ct h j := by
  have si := sin_pos' h1 (by omega : i ≤ 2 * h)
  have sj := sin_pos' (by omega : 1 ≤ j) hj
  have hd : 0 < Real.sin (j * al h - i * al h) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · rw [← sub_mul]
      refine mul_pos ?_ (al_pos h)
      have : (i : ℝ) < j := by exact_mod_cast hij
      linarith
    · have h2 := al_lt hj
      have h3 : 0 ≤ i * al h := mul_nonneg (Nat.cast_nonneg i) (al_pos h).le
      linarith
  rw [Real.sin_sub] at hd
  rw [ct, ct, neg_lt_neg_iff, div_lt_div_iff₀ sj si]
  linarith

/-- The slopes, continued to all natural numbers. -/
noncomputable def sl (h i : ℕ) : ℝ := if i = 0 then ct h 1 - 1 else if i ≤ 2 * h then ct h i else ct h (2 * h) + (i - 2 * h : ℝ)

theorem sl_eq {h i : ℕ} (h1 : 1 ≤ i) (hi : i ≤ 2 * h) : sl h i = ct h i := by
  rw [sl, if_neg (by omega), if_pos hi]

theorem sl_strictMono {h : ℕ} (hh : 1 ≤ h) : StrictMono (sl h) := by
  apply strictMono_nat_of_lt_succ
  intro i
  rcases Nat.eq_zero_or_pos i with rfl | hi
  · rw [sl_eq (by omega : 1 ≤ 0 + 1) (by omega), sl, if_pos rfl]
    linarith
  · rcases Nat.lt_or_ge i (2 * h) with h2 | h2
    · rw [sl_eq hi h2.le, sl_eq (by omega) (by omega)]
      exact ct_lt hi (Nat.lt_succ_self i) (by omega)
    · rw [show sl h (i + 1) = ct h (2 * h) + (((i + 1 : ℕ) : ℝ) - 2 * h) by rw [sl, if_neg (by omega), if_neg (by omega)]]
      rcases Nat.lt_or_ge (2 * h) i with h3 | h3
      · rw [sl, if_neg (by omega), if_neg (by omega)]
        push_cast
        linarith
      · obtain rfl : i = 2 * h := by omega
        rw [sl_eq hi le_rfl]
        push_cast
        linarith

/-- The slope of the direction to the vertex `h` is negative. -/
theorem sl_neg {h : ℕ} (hh : 1 ≤ h) : sl h h < 0 := by
  rw [sl_eq hh (by omega), ct, neg_lt_zero]
  refine div_pos (Real.cos_pos_of_mem_Ioo ⟨?_, ?_⟩) (sin_pos' hh (by omega))
  · have : 0 < (h : ℝ) * al h := mul_pos (by exact_mod_cast hh) (al_pos h)
    linarith [Real.pi_pos]
  · have := al_mul h
    have h1 := al_pos h
    nlinarith

/-! ## Rotations -/

/-- The rotation about the origin. -/
noncomputable def rotP (t : ℝ) (p : Point) : Point := ![Real.cos t * p 0 - Real.sin t * p 1, Real.sin t * p 0 + Real.cos t * p 1]

@[simp] theorem rotP_x (t : ℝ) (p : Point) : rotP t p 0 = Real.cos t * p 0 - Real.sin t * p 1 := rfl
@[simp] theorem rotP_y (t : ℝ) (p : Point) : rotP t p 1 = Real.sin t * p 0 + Real.cos t * p 1 := rfl

theorem orient_rotP (t : ℝ) (p q r : Point) : orient (rotP t p) (rotP t q) (rotP t r) = orient p q r := by
  have h := Real.sin_sq_add_cos_sq t
  simp only [orient, rotP_x, rotP_y]
  linear_combination ((q 0 - p 0) * (r 1 - p 1) - (q 1 - p 1) * (r 0 - p 0)) * h

theorem rotP_zero (t : ℝ) : rotP t 0 = 0 := by
  funext i
  fin_cases i
  · change Real.cos t * 0 - Real.sin t * 0 = 0
    ring
  · change Real.sin t * 0 + Real.cos t * 0 = 0
    ring

theorem rotP_add (t u : ℝ) (p : Point) : rotP (t + u) p = rotP t (rotP u p) := by
  funext i
  fin_cases i
  · change Real.cos (t + u) * p 0 - Real.sin (t + u) * p 1 = Real.cos t * (Real.cos u * p 0 - Real.sin u * p 1) - Real.sin t * (Real.sin u * p 0 + Real.cos u * p 1)
    rw [Real.cos_add, Real.sin_add]
    ring
  · change Real.sin (t + u) * p 0 + Real.cos (t + u) * p 1 = Real.sin t * (Real.cos u * p 0 - Real.sin u * p 1) + Real.cos t * (Real.sin u * p 0 + Real.cos u * p 1)
    rw [Real.cos_add, Real.sin_add]
    ring

/-- The point of the cluster point `c` at the vertex `j`. -/
noncomputable def bp (h : ℕ) (κ : ℝ) (j : ℕ) (c : Point) : Point := rotP (j * (2 * al h)) ![-1 + κ * c 0, κ * c 1]

theorem bp_add (h : ℕ) (κ : ℝ) (j i : ℕ) (c : Point) : bp h κ (j + i) c = rotP (j * (2 * al h)) (bp h κ i c) := by
  rw [bp, bp, ← rotP_add]
  congr 1
  push_cast
  ring

theorem bp_per (h : ℕ) (κ : ℝ) (j : ℕ) (c : Point) : bp h κ (j + (2 * h + 1)) c = bp h κ j c := by
  have e : ((j + (2 * h + 1) : ℕ) : ℝ) * (2 * al h) = j * (2 * al h) + 2 * Real.pi := by
    rw [← al_mul h]
    push_cast
    ring
  unfold bp
  rw [e]
  unfold rotP
  rw [Real.cos_add_two_pi, Real.sin_add_two_pi]

theorem bp_zero (h : ℕ) (κ : ℝ) (c : Point) : bp h κ 0 c = ![-1 + κ * c 0, κ * c 1] := by
  funext i
  unfold bp
  fin_cases i
  · change Real.cos (((0 : ℕ) : ℝ) * (2 * al h)) * (-1 + κ * c 0) - Real.sin (((0 : ℕ) : ℝ) * (2 * al h)) * (κ * c 1) = -1 + κ * c 0
    rw [Nat.cast_zero, zero_mul, Real.cos_zero, Real.sin_zero]
    ring
  · change Real.sin (((0 : ℕ) : ℝ) * (2 * al h)) * (-1 + κ * c 0) + Real.cos (((0 : ℕ) : ℝ) * (2 * al h)) * (κ * c 1) = κ * c 1
    rw [Nat.cast_zero, zero_mul, Real.cos_zero, Real.sin_zero]
    ring

theorem bp_x (h : ℕ) (κ : ℝ) (i : ℕ) (c : Point) : bp h κ i c 0 = Real.cos (i * (2 * al h)) * (-1 + κ * c 0) - Real.sin (i * (2 * al h)) * (κ * c 1) := rfl
theorem bp_y (h : ℕ) (κ : ℝ) (i : ℕ) (c : Point) : bp h κ i c 1 = Real.sin (i * (2 * al h)) * (-1 + κ * c 0) + Real.cos (i * (2 * al h)) * (κ * c 1) := rfl

theorem ang (h i : ℕ) : (i : ℝ) * (2 * al h) = 2 * (i * al h) := by ring

theorem cos_two (x : ℝ) : Real.cos (2 * x) = 1 - 2 * Real.sin x ^ 2 := by
  rw [Real.cos_two_mul, Real.cos_sq']
  ring

/-! ## The signs for small `κ` -/

/-- All orientation signs of the blow-up. -/
structure Blow (h : ℕ) (C : Finset Point) (p : ℕ → Point → Point) : Prop where
  per : ∀ j c, p (j + (2 * h + 1)) c = p j c
  same : ∃ w : ℝ, 0 < w ∧ ∀ j c c' c'', orient (p j c) (p j c') (p j c'') = w * orient c c' c''
  inj : ∀ j c c', p j c = p j c' → c = c'
  conv : ∀ j, ∀ T : Finset Point, ConvexPosition (T.image (p j)) → ConvexPosition T
  lt : ∀ j i, 1 ≤ i → i ≤ 2 * h → ∀ c ∈ C, ∀ c' ∈ C, ∀ d ∈ C, c 0 < c' 0 → c' 1 - c 1 < sl h i * (c' 0 - c 0) → 0 < orient (p j c) (p j c') (p (j + i) d)
  gt : ∀ j i, 1 ≤ i → i ≤ 2 * h → ∀ c ∈ C, ∀ c' ∈ C, ∀ d ∈ C, c 0 < c' 0 → sl h i * (c' 0 - c 0) < c' 1 - c 1 → orient (p j c) (p j c') (p (j + i) d) < 0
  ctr : ∀ j, ∀ c ∈ C, ∀ c' ∈ C, c 0 < c' 0 → 0 < orient (p j c) (p j c') 0
  tri : ∀ j i k, 1 ≤ i → i < k → k ≤ 2 * h → ∀ c ∈ C, ∀ d ∈ C, ∀ e ∈ C, 0 < orient (p j c) (p (j + i) d) (p (j + k) e)
  cen : ∀ j i, 1 ≤ i → i ≤ h → ∀ c ∈ C, ∀ d ∈ C, 0 < orient 0 (p j c) (p (j + i) d)

/-- The second factor of the orientation of two points of the cluster `0` and a point of the cluster `i`. -/
noncomputable def fac (h i : ℕ) (c c' d : Point) (κ : ℝ) : ℝ :=
  (c' 0 - c 0) * (Real.sin (i * (2 * al h)) * (-1 + κ * d 0) + Real.cos (i * (2 * al h)) * (κ * d 1) - κ * c 1) -
    (c' 1 - c 1) * (Real.cos (i * (2 * al h)) * (-1 + κ * d 0) - Real.sin (i * (2 * al h)) * (κ * d 1) - (-1 + κ * c 0))

theorem orient_fac (h i : ℕ) (c c' d : Point) (κ : ℝ) : orient (bp h κ 0 c) (bp h κ 0 c') (bp h κ i d) = κ * fac h i c c' d κ := by
  rw [bp_zero, bp_zero]
  simp only [orient, Matrix.cons_val_zero, Matrix.cons_val_one, bp_x, bp_y, fac]
  ring

theorem fac_zero {h i : ℕ} (h1 : 1 ≤ i) (hi : i ≤ 2 * h) (c c' d : Point) :
    fac h i c c' d 0 = 2 * Real.sin (i * al h) ^ 2 * (sl h i * (c' 0 - c 0) - (c' 1 - c 1)) := by
  have hs := (sin_pos' h1 hi).ne'
  rw [sl_eq h1 hi, ct, fac, ang, Real.sin_two_mul, cos_two]
  field_simp
  ring

theorem fac_cont (h i : ℕ) (c c' d : Point) : Continuous (fac h i c c' d) := by
  unfold fac
  fun_prop

open Filter Topology in
theorem ev_lt (h : ℕ) (C : Finset Point) : ∀ᶠ κ : ℝ in 𝓝[>] 0, ∀ i ∈ Finset.Icc 1 (2 * h), ∀ c ∈ C, ∀ c' ∈ C, ∀ d ∈ C, c 0 < c' 0 →
    c' 1 - c 1 < sl h i * (c' 0 - c 0) → 0 < orient (bp h κ 0 c) (bp h κ 0 c') (bp h κ i d) := by
  refine (eventually_all_finset _).2 fun i hi => (eventually_all_finset C).2 fun c _ => (eventually_all_finset C).2 fun c' _ => (eventually_all_finset C).2 fun d _ =>
    eventually_imp_distrib_left.2 fun _ => eventually_imp_distrib_left.2 fun hlt => ?_
  rw [Finset.mem_Icc] at hi
  have h0 : 0 < fac h i c c' d 0 := by
    rw [fac_zero hi.1 hi.2]
    exact mul_pos (mul_pos two_pos (pow_pos (sin_pos' hi.1 hi.2) 2)) (by linarith)
  have hev : ∀ᶠ κ : ℝ in 𝓝[>] 0, 0 < fac h i c c' d κ := (((fac_cont h i c c' d).tendsto 0).mono_left nhdsWithin_le_nhds).eventually (lt_mem_nhds h0)
  filter_upwards [hev, self_mem_nhdsWithin] with κ h1 h2
  rw [orient_fac]
  exact mul_pos h2 h1

open Filter Topology in
theorem ev_gt (h : ℕ) (C : Finset Point) : ∀ᶠ κ : ℝ in 𝓝[>] 0, ∀ i ∈ Finset.Icc 1 (2 * h), ∀ c ∈ C, ∀ c' ∈ C, ∀ d ∈ C, c 0 < c' 0 →
    sl h i * (c' 0 - c 0) < c' 1 - c 1 → orient (bp h κ 0 c) (bp h κ 0 c') (bp h κ i d) < 0 := by
  refine (eventually_all_finset _).2 fun i hi => (eventually_all_finset C).2 fun c _ => (eventually_all_finset C).2 fun c' _ => (eventually_all_finset C).2 fun d _ =>
    eventually_imp_distrib_left.2 fun _ => eventually_imp_distrib_left.2 fun hlt => ?_
  rw [Finset.mem_Icc] at hi
  have h0 : fac h i c c' d 0 < 0 := by
    rw [fac_zero hi.1 hi.2]
    exact mul_neg_of_pos_of_neg (mul_pos two_pos (pow_pos (sin_pos' hi.1 hi.2) 2)) (by linarith)
  have hev : ∀ᶠ κ : ℝ in 𝓝[>] 0, fac h i c c' d κ < 0 := (((fac_cont h i c c' d).tendsto 0).mono_left nhdsWithin_le_nhds).eventually (gt_mem_nhds h0)
  filter_upwards [hev, self_mem_nhdsWithin] with κ h1 h2
  rw [orient_fac]
  exact mul_neg_of_pos_of_neg h2 h1

open Filter Topology in
theorem ev_ctr (h : ℕ) (C : Finset Point) (hneg : ∀ c ∈ C, ∀ c' ∈ C, c 0 < c' 0 → c' 1 < c 1) : ∀ᶠ κ : ℝ in 𝓝[>] 0, ∀ c ∈ C, ∀ c' ∈ C, c 0 < c' 0 →
    0 < orient (bp h κ 0 c) (bp h κ 0 c') 0 := by
  refine (eventually_all_finset C).2 fun c hc => (eventually_all_finset C).2 fun c' hc' => eventually_imp_distrib_left.2 fun hlt => ?_
  have hn := hneg c hc c' hc' hlt
  have hcont : Continuous fun κ : ℝ => (c' 0 - c 0) * (0 - κ * c 1) - (c' 1 - c 1) * (0 - (-1 + κ * c 0)) := by fun_prop
  have h0 : 0 < (fun κ : ℝ => (c' 0 - c 0) * (0 - κ * c 1) - (c' 1 - c 1) * (0 - (-1 + κ * c 0))) 0 := by
    simp only [zero_mul]
    linarith
  have hev := ((hcont.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Set.Ioi 0))).eventually (lt_mem_nhds h0)
  filter_upwards [hev, self_mem_nhdsWithin] with κ h1 h2
  rw [bp_zero, bp_zero]
  have e : orient ![-1 + κ * c 0, κ * c 1] ![-1 + κ * c' 0, κ * c' 1] 0 = κ * ((c' 0 - c 0) * (0 - κ * c 1) - (c' 1 - c 1) * (0 - (-1 + κ * c 0))) := by
    simp only [orient, Matrix.cons_val_zero, Matrix.cons_val_one, Pi.zero_apply]
    ring
  rw [e]
  exact mul_pos h2 h1

theorem tri_zero (h i k : ℕ) (c d e : Point) : orient (bp h 0 0 c) (bp h 0 i d) (bp h 0 k e) =
    4 * Real.sin (i * al h) * Real.sin (k * al h) * Real.sin (k * al h - i * al h) := by
  rw [bp_zero]
  simp only [orient, Matrix.cons_val_zero, Matrix.cons_val_one, bp_x, bp_y, ang]
  rw [Real.sin_two_mul, Real.sin_two_mul, cos_two, cos_two, Real.sin_sub]
  ring

open Filter Topology in
theorem ev_tri (h : ℕ) (C : Finset Point) : ∀ᶠ κ : ℝ in 𝓝[>] 0, ∀ i ∈ Finset.Icc 1 (2 * h), ∀ k ∈ Finset.Icc 1 (2 * h), ∀ c ∈ C, ∀ d ∈ C, ∀ e ∈ C, i < k →
    0 < orient (bp h κ 0 c) (bp h κ i d) (bp h κ k e) := by
  refine (eventually_all_finset _).2 fun i hi => (eventually_all_finset _).2 fun k hk => (eventually_all_finset C).2 fun c _ => (eventually_all_finset C).2 fun d _ =>
    (eventually_all_finset C).2 fun e _ => eventually_imp_distrib_left.2 fun hik => ?_
  rw [Finset.mem_Icc] at hi hk
  have hcont : Continuous fun κ : ℝ => orient (bp h κ 0 c) (bp h κ i d) (bp h κ k e) := by
    simp only [orient, bp_x, bp_y]
    fun_prop
  have hd : 0 < Real.sin (k * al h - i * al h) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · rw [← sub_mul]
      refine mul_pos ?_ (al_pos h)
      have : (i : ℝ) < k := by exact_mod_cast hik
      linarith
    · have h2 := al_lt hk.2
      have h3 : 0 ≤ i * al h := mul_nonneg (Nat.cast_nonneg i) (al_pos h).le
      linarith
  have h0 : 0 < (fun κ : ℝ => orient (bp h κ 0 c) (bp h κ i d) (bp h κ k e)) 0 := by
    change 0 < orient (bp h 0 0 c) (bp h 0 i d) (bp h 0 k e)
    rw [tri_zero]
    exact mul_pos (mul_pos (mul_pos four_pos (sin_pos' hi.1 hi.2)) (sin_pos' hk.1 hk.2)) hd
  exact ((hcont.tendsto 0).mono_left nhdsWithin_le_nhds).eventually (lt_mem_nhds h0)

open Filter Topology in
theorem ev_cen (h : ℕ) (C : Finset Point) : ∀ᶠ κ : ℝ in 𝓝[>] 0, ∀ i ∈ Finset.Icc 1 h, ∀ c ∈ C, ∀ d ∈ C, 0 < orient 0 (bp h κ 0 c) (bp h κ i d) := by
  refine (eventually_all_finset _).2 fun i hi => (eventually_all_finset C).2 fun c _ => (eventually_all_finset C).2 fun d _ => ?_
  rw [Finset.mem_Icc] at hi
  have hcont : Continuous fun κ : ℝ => orient 0 (bp h κ 0 c) (bp h κ i d) := by
    simp only [orient, bp_x, bp_y]
    fun_prop
  have h0 : 0 < (fun κ : ℝ => orient 0 (bp h κ 0 c) (bp h κ i d)) 0 := by
    change 0 < orient 0 (bp h 0 0 c) (bp h 0 i d)
    have e : orient 0 (bp h 0 0 c) (bp h 0 i d) = Real.sin (i * (2 * al h)) := by
      rw [bp_zero]
      simp only [orient, Matrix.cons_val_zero, Matrix.cons_val_one, bp_x, bp_y, Pi.zero_apply]
      ring
    rw [e]
    apply Real.sin_pos_of_pos_of_lt_pi
    · exact mul_pos (by exact_mod_cast hi.1) (mul_pos two_pos (al_pos h))
    · have h2 : ((2 * i : ℕ) : ℝ) * al h < Real.pi := al_lt (by omega)
      push_cast at h2
      linarith
  exact ((hcont.tendsto 0).mono_left nhdsWithin_le_nhds).eventually (lt_mem_nhds h0)

/-- Convex position of the image under an injective affine map implies convex position. -/
theorem convexPosition_of_affine (f : Point →ᵃ[ℝ] Point) (hf : Function.Injective f) {T : Finset Point} (h : ConvexPosition (T.image f)) : ConvexPosition T := by
  classical
  rw [convexPosition_iff] at h ⊢
  intro p hp hmem
  refine h (f p) (Finset.mem_image_of_mem f hp) ?_
  have hm : f p ∈ f '' convexHull ℝ ((T : Set Point) \ {p}) := Set.mem_image_of_mem f hmem
  rw [f.image_convexHull] at hm
  refine convexHull_mono ?_ hm
  rintro _ ⟨q, ⟨hq, hqp⟩, rfl⟩
  refine ⟨Finset.mem_coe.2 (Finset.mem_image_of_mem f hq), fun he => hqp ?_⟩
  exact Set.mem_singleton_iff.2 (hf (Set.mem_singleton_iff.1 he))

/-- The linear part of the placement at the vertex `j`. -/
noncomputable def linP (t κ : ℝ) : Point →ₗ[ℝ] Point where
  toFun c := ![Real.cos t * (κ * c 0) - Real.sin t * (κ * c 1), Real.sin t * (κ * c 0) + Real.cos t * (κ * c 1)]
  map_add' p q := by
    funext i
    fin_cases i
    · change Real.cos t * (κ * (p 0 + q 0)) - Real.sin t * (κ * (p 1 + q 1)) =
        (Real.cos t * (κ * p 0) - Real.sin t * (κ * p 1)) + (Real.cos t * (κ * q 0) - Real.sin t * (κ * q 1))
      ring
    · change Real.sin t * (κ * (p 0 + q 0)) + Real.cos t * (κ * (p 1 + q 1)) =
        (Real.sin t * (κ * p 0) + Real.cos t * (κ * p 1)) + (Real.sin t * (κ * q 0) + Real.cos t * (κ * q 1))
      ring
  map_smul' r p := by
    funext i
    fin_cases i
    · change Real.cos t * (κ * (r * p 0)) - Real.sin t * (κ * (r * p 1)) = r * (Real.cos t * (κ * p 0) - Real.sin t * (κ * p 1))
      ring
    · change Real.sin t * (κ * (r * p 0)) + Real.cos t * (κ * (r * p 1)) = r * (Real.sin t * (κ * p 0) + Real.cos t * (κ * p 1))
      ring

/-- The placement at the vertex `j` is affine. -/
noncomputable def affP (h : ℕ) (κ : ℝ) (j : ℕ) : Point →ᵃ[ℝ] Point :=
  (linP (j * (2 * al h)) κ).toAffineMap + AffineMap.const ℝ Point ![-Real.cos (j * (2 * al h)), -Real.sin (j * (2 * al h))]

theorem affP_eq (h : ℕ) (κ : ℝ) (j : ℕ) : ⇑(affP h κ j) = bp h κ j := by
  funext c i
  fin_cases i
  · change (Real.cos (j * (2 * al h)) * (κ * c 0) - Real.sin (j * (2 * al h)) * (κ * c 1)) + -Real.cos (j * (2 * al h)) =
      Real.cos (j * (2 * al h)) * (-1 + κ * c 0) - Real.sin (j * (2 * al h)) * (κ * c 1)
    ring
  · change (Real.sin (j * (2 * al h)) * (κ * c 0) + Real.cos (j * (2 * al h)) * (κ * c 1)) + -Real.sin (j * (2 * al h)) =
      Real.sin (j * (2 * al h)) * (-1 + κ * c 0) + Real.cos (j * (2 * al h)) * (κ * c 1)
    ring

/-- **Small copies have the signs.** -/
theorem exists_blow (h : ℕ) (C : Finset Point) (hneg : ∀ c ∈ C, ∀ c' ∈ C, c 0 < c' 0 → c' 1 < c 1) : ∃ κ : ℝ, 0 < κ ∧ Blow h C (bp h κ) := by
  obtain ⟨κ, ⟨h1, h2, h3, h4, h5⟩, hκ⟩ := ((ev_lt h C).and ((ev_gt h C).and ((ev_ctr h C hneg).and ((ev_tri h C).and (ev_cen h C))))).and
    self_mem_nhdsWithin |>.exists
  have hκ' : 0 < κ := hκ
  have turn : ∀ j c, bp h κ j c = rotP (j * (2 * al h)) (bp h κ 0 c) := fun j c => by rw [← bp_add, Nat.add_zero]
  have turn0 : ∀ j : ℕ, (0 : Point) = rotP (j * (2 * al h)) 0 := fun j => (rotP_zero _).symm
  have hinj : ∀ j c c', bp h κ j c = bp h κ j c' → c = c' := by
    intro j c c' he
    rw [turn j c, turn j c'] at he
    have hb : bp h κ 0 c = bp h κ 0 c' := by
      have := congrArg (rotP (-(j * (2 * al h)))) he
      rw [← rotP_add, ← rotP_add, neg_add_cancel] at this
      have hz : ∀ q : Point, rotP 0 q = q := by
        intro q
        funext i
        fin_cases i
        · change Real.cos 0 * q 0 - Real.sin 0 * q 1 = q 0
          rw [Real.cos_zero, Real.sin_zero]; ring
        · change Real.sin 0 * q 0 + Real.cos 0 * q 1 = q 1
          rw [Real.cos_zero, Real.sin_zero]; ring
      rwa [hz, hz] at this
    rw [bp_zero, bp_zero] at hb
    have e0 : -1 + κ * c 0 = -1 + κ * c' 0 := congrFun hb 0
    have e1 : κ * c 1 = κ * c' 1 := congrFun hb 1
    have e2 : c 0 = c' 0 := mul_left_cancel₀ hκ'.ne' (by linarith)
    have e3 : c 1 = c' 1 := mul_left_cancel₀ hκ'.ne' e1
    funext i
    fin_cases i
    · exact e2
    · exact e3
  refine ⟨κ, hκ', bp_per h κ, ⟨κ ^ 2, pow_pos hκ' 2, ?_⟩, hinj, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro j c c' c''
    rw [turn j c, turn j c', turn j c'', orient_rotP, bp_zero, bp_zero, bp_zero]
    simp only [orient, Matrix.cons_val_zero, Matrix.cons_val_one]
    ring
  · intro j T hT
    rw [← affP_eq] at hT
    refine convexPosition_of_affine (affP h κ j) ?_ hT
    rw [affP_eq]
    exact fun c c' he => hinj j c c' he
  · intro j i hi1 hi2 c hc c' hc' d hd hlt hs
    rw [turn j c, turn j c', bp_add, orient_rotP]
    exact h1 i (Finset.mem_Icc.2 ⟨hi1, hi2⟩) c hc c' hc' d hd hlt hs
  · intro j i hi1 hi2 c hc c' hc' d hd hlt hs
    rw [turn j c, turn j c', bp_add, orient_rotP]
    exact h2 i (Finset.mem_Icc.2 ⟨hi1, hi2⟩) c hc c' hc' d hd hlt hs
  · intro j c hc c' hc' hlt
    rw [turn j c, turn j c', turn0 j, orient_rotP]
    exact h3 c hc c' hc' hlt
  · intro j i k hi hik hk c hc d hd e he
    rw [turn j c, bp_add, bp_add, orient_rotP]
    exact h4 i (Finset.mem_Icc.2 ⟨hi, by omega⟩) k (Finset.mem_Icc.2 ⟨by omega, hk⟩) c hc d hd e he hik
  · intro j i hi hi2 c hc d hd
    rw [turn j c, bp_add, turn0 j, orient_rotP]
    exact h5 i (Finset.mem_Icc.2 ⟨hi, hi2⟩) c hc d hd

end CatalanSets
