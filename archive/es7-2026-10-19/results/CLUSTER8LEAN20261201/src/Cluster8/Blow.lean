import CatalanSets.Blowup

/-!
# Tiny rotated copies of a cluster on the regular `m`-gon, without a centre (`PRIMEFOLD/cluster/PROOFS.md`, Lemma 1 and Theorem E)

The vertex `j` is the vertex `(-1, 0)` turned by `2 j α`, `α = π / m`; the direction from the vertex `0` to the vertex `i` has slope `ct m i = -cot (i α)`.
-/

namespace Cluster8

open ErdosSzekeres ErdosSzekeres.LowerBound CatalanSets

/-- Half of the angle between two neighbouring vertices. -/
noncomputable def al (m : ℕ) : ℝ := Real.pi / m

section

variable {m : ℕ} (hm : 1 ≤ m)

include hm in
theorem al_pos : 0 < al m := div_pos Real.pi_pos (by exact_mod_cast hm)

include hm in
theorem al_mul : (m : ℝ) * al m = Real.pi := by
  have : (m : ℝ) ≠ 0 := by
    have : 0 < m := hm
    exact_mod_cast this.ne'
  rw [al, mul_div_cancel₀ _ this]

include hm in
theorem al_lt {i : ℕ} (hi : i < m) : i * al m < Real.pi := by
  rw [← al_mul hm]
  exact mul_lt_mul_of_pos_right (by exact_mod_cast hi) (al_pos hm)

include hm in
theorem sin_pos' {i : ℕ} (h1 : 1 ≤ i) (hi : i < m) : 0 < Real.sin (i * al m) :=
  Real.sin_pos_of_pos_of_lt_pi (mul_pos (by exact_mod_cast h1) (al_pos hm)) (al_lt hm hi)

/-- The slope `-cot (i α)`. -/
noncomputable def ct (m i : ℕ) : ℝ := -(Real.cos (i * al m) / Real.sin (i * al m))

include hm in
theorem ct_lt {i j : ℕ} (h1 : 1 ≤ i) (hij : i < j) (hj : j < m) : ct m i < ct m j := by
  have si := sin_pos' hm h1 (by omega : i < m)
  have sj := sin_pos' hm (by omega : 1 ≤ j) hj
  have hd : 0 < Real.sin (j * al m - i * al m) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · rw [← sub_mul]
      refine mul_pos ?_ (al_pos hm)
      have : (i : ℝ) < j := by exact_mod_cast hij
      linarith
    · have h2 := al_lt hm hj
      have h3 : 0 ≤ i * al m := mul_nonneg (Nat.cast_nonneg i) (al_pos hm).le
      linarith
  rw [Real.sin_sub] at hd
  rw [ct, ct, neg_lt_neg_iff, div_lt_div_iff₀ sj si]
  linarith

include hm in
theorem ct_le {i j : ℕ} (h1 : 1 ≤ i) (hij : i ≤ j) (hj : j < m) : ct m i ≤ ct m j := by
  rcases Nat.eq_or_lt_of_le hij with h | h
  · rw [h]
  · exact (ct_lt hm h1 h hj).le

/-- The point of the cluster point `c` at the vertex `j`. -/
noncomputable def bp (m : ℕ) (κ : ℝ) (j : ℕ) (c : Point) : Point := rotP (j * (2 * al m)) ![-1 + κ * c 0, κ * c 1]

theorem bp_add (m : ℕ) (κ : ℝ) (j i : ℕ) (c : Point) : bp m κ (j + i) c = rotP (j * (2 * al m)) (bp m κ i c) := by
  rw [bp, bp, ← rotP_add]
  congr 1
  push_cast
  ring

include hm in
theorem bp_per (κ : ℝ) (j : ℕ) (c : Point) : bp m κ (j + m) c = bp m κ j c := by
  have e : ((j + m : ℕ) : ℝ) * (2 * al m) = j * (2 * al m) + 2 * Real.pi := by
    rw [← al_mul hm]
    push_cast
    ring
  unfold bp
  rw [e]
  unfold rotP
  rw [Real.cos_add_two_pi, Real.sin_add_two_pi]

theorem bp_zero (m : ℕ) (κ : ℝ) (c : Point) : bp m κ 0 c = ![-1 + κ * c 0, κ * c 1] := by
  funext i
  unfold bp
  fin_cases i
  · change Real.cos (((0 : ℕ) : ℝ) * (2 * al m)) * (-1 + κ * c 0) - Real.sin (((0 : ℕ) : ℝ) * (2 * al m)) * (κ * c 1) = -1 + κ * c 0
    rw [Nat.cast_zero, zero_mul, Real.cos_zero, Real.sin_zero]
    ring
  · change Real.sin (((0 : ℕ) : ℝ) * (2 * al m)) * (-1 + κ * c 0) + Real.cos (((0 : ℕ) : ℝ) * (2 * al m)) * (κ * c 1) = κ * c 1
    rw [Nat.cast_zero, zero_mul, Real.cos_zero, Real.sin_zero]
    ring

theorem bp_x (m : ℕ) (κ : ℝ) (i : ℕ) (c : Point) : bp m κ i c 0 = Real.cos (i * (2 * al m)) * (-1 + κ * c 0) - Real.sin (i * (2 * al m)) * (κ * c 1) := rfl
theorem bp_y (m : ℕ) (κ : ℝ) (i : ℕ) (c : Point) : bp m κ i c 1 = Real.sin (i * (2 * al m)) * (-1 + κ * c 0) + Real.cos (i * (2 * al m)) * (κ * c 1) := rfl

theorem ang (m i : ℕ) : (i : ℝ) * (2 * al m) = 2 * (i * al m) := by ring

/-- The orientation signs of the blow-up. -/
structure Blow (m : ℕ) (C : Finset Point) (p : ℕ → Point → Point) : Prop where
  per : ∀ j c, p (j + m) c = p j c
  same : ∃ w : ℝ, 0 < w ∧ ∀ j c c' c'', orient (p j c) (p j c') (p j c'') = w * orient c c' c''
  lt : ∀ j i, 1 ≤ i → i < m → ∀ c ∈ C, ∀ c' ∈ C, ∀ d ∈ C, c 0 < c' 0 → c' 1 - c 1 < ct m i * (c' 0 - c 0) → 0 < orient (p j c) (p j c') (p (j + i) d)
  gt : ∀ j i, 1 ≤ i → i < m → ∀ c ∈ C, ∀ c' ∈ C, ∀ d ∈ C, c 0 < c' 0 → ct m i * (c' 0 - c 0) < c' 1 - c 1 → orient (p j c) (p j c') (p (j + i) d) < 0
  tri : ∀ j i k, 1 ≤ i → i < k → k < m → ∀ c ∈ C, ∀ d ∈ C, ∀ e ∈ C, 0 < orient (p j c) (p (j + i) d) (p (j + k) e)

/-- The second factor of the orientation of two points of the cluster `0` and a point of the cluster `i`. -/
noncomputable def fac (m i : ℕ) (c c' d : Point) (κ : ℝ) : ℝ :=
  (c' 0 - c 0) * (Real.sin (i * (2 * al m)) * (-1 + κ * d 0) + Real.cos (i * (2 * al m)) * (κ * d 1) - κ * c 1) -
    (c' 1 - c 1) * (Real.cos (i * (2 * al m)) * (-1 + κ * d 0) - Real.sin (i * (2 * al m)) * (κ * d 1) - (-1 + κ * c 0))

theorem orient_fac (m i : ℕ) (c c' d : Point) (κ : ℝ) : orient (bp m κ 0 c) (bp m κ 0 c') (bp m κ i d) = κ * fac m i c c' d κ := by
  rw [bp_zero, bp_zero]
  simp only [orient, Matrix.cons_val_zero, Matrix.cons_val_one, bp_x, bp_y, fac]
  ring

include hm in
theorem fac_zero {i : ℕ} (h1 : 1 ≤ i) (hi : i < m) (c c' d : Point) :
    fac m i c c' d 0 = 2 * Real.sin (i * al m) ^ 2 * (ct m i * (c' 0 - c 0) - (c' 1 - c 1)) := by
  have hs := (sin_pos' hm h1 hi).ne'
  rw [ct, fac, ang, Real.sin_two_mul, cos_two]
  field_simp
  ring

theorem fac_cont (m i : ℕ) (c c' d : Point) : Continuous (fac m i c c' d) := by
  unfold fac
  fun_prop

open Filter Topology in
include hm in
theorem ev_lt (C : Finset Point) : ∀ᶠ κ : ℝ in 𝓝[>] 0, ∀ i ∈ Finset.Ico 1 m, ∀ c ∈ C, ∀ c' ∈ C, ∀ d ∈ C, c 0 < c' 0 →
    c' 1 - c 1 < ct m i * (c' 0 - c 0) → 0 < orient (bp m κ 0 c) (bp m κ 0 c') (bp m κ i d) := by
  refine (eventually_all_finset _).2 fun i hi => (eventually_all_finset C).2 fun c _ => (eventually_all_finset C).2 fun c' _ => (eventually_all_finset C).2 fun d _ =>
    eventually_imp_distrib_left.2 fun _ => eventually_imp_distrib_left.2 fun hlt => ?_
  rw [Finset.mem_Ico] at hi
  have h0 : 0 < fac m i c c' d 0 := by
    rw [fac_zero hm hi.1 hi.2]
    exact mul_pos (mul_pos two_pos (pow_pos (sin_pos' hm hi.1 hi.2) 2)) (by linarith)
  have hev : ∀ᶠ κ : ℝ in 𝓝[>] 0, 0 < fac m i c c' d κ := (((fac_cont m i c c' d).tendsto 0).mono_left nhdsWithin_le_nhds).eventually (lt_mem_nhds h0)
  filter_upwards [hev, self_mem_nhdsWithin] with κ h1 h2
  rw [orient_fac]
  exact mul_pos h2 h1

open Filter Topology in
include hm in
theorem ev_gt (C : Finset Point) : ∀ᶠ κ : ℝ in 𝓝[>] 0, ∀ i ∈ Finset.Ico 1 m, ∀ c ∈ C, ∀ c' ∈ C, ∀ d ∈ C, c 0 < c' 0 →
    ct m i * (c' 0 - c 0) < c' 1 - c 1 → orient (bp m κ 0 c) (bp m κ 0 c') (bp m κ i d) < 0 := by
  refine (eventually_all_finset _).2 fun i hi => (eventually_all_finset C).2 fun c _ => (eventually_all_finset C).2 fun c' _ => (eventually_all_finset C).2 fun d _ =>
    eventually_imp_distrib_left.2 fun _ => eventually_imp_distrib_left.2 fun hlt => ?_
  rw [Finset.mem_Ico] at hi
  have h0 : fac m i c c' d 0 < 0 := by
    rw [fac_zero hm hi.1 hi.2]
    exact mul_neg_of_pos_of_neg (mul_pos two_pos (pow_pos (sin_pos' hm hi.1 hi.2) 2)) (by linarith)
  have hev : ∀ᶠ κ : ℝ in 𝓝[>] 0, fac m i c c' d κ < 0 := (((fac_cont m i c c' d).tendsto 0).mono_left nhdsWithin_le_nhds).eventually (gt_mem_nhds h0)
  filter_upwards [hev, self_mem_nhdsWithin] with κ h1 h2
  rw [orient_fac]
  exact mul_neg_of_pos_of_neg h2 h1

theorem tri_zero (m i k : ℕ) (c d e : Point) : orient (bp m 0 0 c) (bp m 0 i d) (bp m 0 k e) =
    4 * Real.sin (i * al m) * Real.sin (k * al m) * Real.sin (k * al m - i * al m) := by
  rw [bp_zero]
  simp only [orient, Matrix.cons_val_zero, Matrix.cons_val_one, bp_x, bp_y, ang]
  rw [Real.sin_two_mul, Real.sin_two_mul, cos_two, cos_two, Real.sin_sub]
  ring

open Filter Topology in
include hm in
theorem ev_tri (C : Finset Point) : ∀ᶠ κ : ℝ in 𝓝[>] 0, ∀ i ∈ Finset.Ico 1 m, ∀ k ∈ Finset.Ico 1 m, ∀ c ∈ C, ∀ d ∈ C, ∀ e ∈ C, i < k →
    0 < orient (bp m κ 0 c) (bp m κ i d) (bp m κ k e) := by
  refine (eventually_all_finset _).2 fun i hi => (eventually_all_finset _).2 fun k hk => (eventually_all_finset C).2 fun c _ => (eventually_all_finset C).2 fun d _ =>
    (eventually_all_finset C).2 fun e _ => eventually_imp_distrib_left.2 fun hik => ?_
  rw [Finset.mem_Ico] at hi hk
  have hcont : Continuous fun κ : ℝ => orient (bp m κ 0 c) (bp m κ i d) (bp m κ k e) := by
    simp only [orient, bp_x, bp_y]
    fun_prop
  have hd : 0 < Real.sin (k * al m - i * al m) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · rw [← sub_mul]
      refine mul_pos ?_ (al_pos hm)
      have : (i : ℝ) < k := by exact_mod_cast hik
      linarith
    · have h2 := al_lt hm hk.2
      have h3 : 0 ≤ i * al m := mul_nonneg (Nat.cast_nonneg i) (al_pos hm).le
      linarith
  have h0 : 0 < (fun κ : ℝ => orient (bp m κ 0 c) (bp m κ i d) (bp m κ k e)) 0 := by
    change 0 < orient (bp m 0 0 c) (bp m 0 i d) (bp m 0 k e)
    rw [tri_zero]
    exact mul_pos (mul_pos (mul_pos four_pos (sin_pos' hm hi.1 hi.2)) (sin_pos' hm hk.1 hk.2)) hd
  exact ((hcont.tendsto 0).mono_left nhdsWithin_le_nhds).eventually (lt_mem_nhds h0)

open Filter Topology in
include hm in
/-- **Small copies have the signs.** -/
theorem ev_blow (C : Finset Point) : ∀ᶠ κ : ℝ in 𝓝[>] 0, Blow m C (bp m κ) := by
  filter_upwards [ev_lt hm C, ev_gt hm C, ev_tri hm C, self_mem_nhdsWithin] with κ h1 h2 h4 hκ
  have hκ' : 0 < κ := hκ
  have turn : ∀ j c, bp m κ j c = rotP (j * (2 * al m)) (bp m κ 0 c) := fun j c => by rw [← bp_add, Nat.add_zero]
  refine ⟨bp_per hm κ, ⟨κ ^ 2, pow_pos hκ' 2, ?_⟩, ?_, ?_, ?_⟩
  · intro j c c' c''
    rw [turn j c, turn j c', turn j c'', orient_rotP, bp_zero, bp_zero, bp_zero]
    simp only [orient, Matrix.cons_val_zero, Matrix.cons_val_one]
    ring
  · intro j i hi1 hi2 c hc c' hc' d hd hlt hs
    rw [turn j c, turn j c', bp_add, orient_rotP]
    exact h1 i (Finset.mem_Ico.2 ⟨hi1, hi2⟩) c hc c' hc' d hd hlt hs
  · intro j i hi1 hi2 c hc c' hc' d hd hlt hs
    rw [turn j c, turn j c', bp_add, orient_rotP]
    exact h2 i (Finset.mem_Ico.2 ⟨hi1, hi2⟩) c hc c' hc' d hd hlt hs
  · intro j i k hi hik hk c hc d hd e he
    rw [turn j c, bp_add, bp_add, orient_rotP]
    exact h4 i (Finset.mem_Ico.2 ⟨hi, by omega⟩) k (Finset.mem_Ico.2 ⟨by omega, hk⟩) c hc d hd e he hik

end

end Cluster8
