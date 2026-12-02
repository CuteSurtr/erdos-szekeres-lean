import TwoLayer.Basic
import Mathlib.Analysis.NormedSpace.HahnBanach.Separation
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Algebra.Order.Round

/-!
# No convex `(m + 1)`-gon below the threshold
-/

namespace TwoLayer

open ErdosSzekeres Real

theorem pol_add_int (r a : ℝ) (j : ℤ) : pol r (a + j * (2 * π)) = pol r a := by
  unfold pol
  rw [cos_add_int_mul_two_pi, sin_add_int_mul_two_pi]

/-- The outer vertices. -/
noncomputable def v (m : ℕ) (n : ℤ) : Point := pol 1 (2 * (π / m) * n)

/-- The inner vertices. -/
noncomputable def w (m : ℕ) (ρ D : ℝ) (n : ℤ) : Point := pol ρ (D + 2 * (π / m) * n)

theorem v_mod {m : ℕ} (hm : 0 < m) {n n' : ℤ} (h : (n : ZMod m) = (n' : ZMod m)) : v m n = v m n' := by
  obtain ⟨j, hj⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub n n' m).1 h
  have hm0 : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
  have e : (n' : ℝ) = n + m * j := by
    have : n' = n + m * j := by linarith
    rw [this]; push_cast; ring
  unfold v
  rw [e, show 2 * (π / m) * ((n : ℝ) + m * j) = 2 * (π / m) * n + j * (2 * π) by field_simp, pol_add_int]

theorem w_mod {m : ℕ} (hm : 0 < m) {ρ D : ℝ} {n n' : ℤ} (h : (n : ZMod m) = (n' : ZMod m)) : w m ρ D n = w m ρ D n' := by
  obtain ⟨j, hj⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub n n' m).1 h
  have hm0 : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
  have e : (n' : ℝ) = n + m * j := by
    have : n' = n + m * j := by linarith
    rw [this]; push_cast; ring
  unfold w
  rw [e, show D + 2 * (π / m) * ((n : ℝ) + m * j) = D + 2 * (π / m) * n + j * (2 * π) by field_simp; ring, pol_add_int]

/-- The `2m` points. -/
noncomputable def twoLayer (m : ℕ) (ρ D : ℝ) : Finset Point :=
  ((Finset.range m).image fun k : ℕ => v m k) ∪ (Finset.range m).image fun k : ℕ => w m ρ D k

/-! ## Residues on an open half-turn -/

/-- Residues with a positive cosine lie on a run of `(m + 1) / 2` consecutive ones. -/
theorem run {m : ℕ} (hm : 0 < m) {t : ℝ} {k : ℤ} (h : 0 < cos (2 * (π / m) * (k - t))) :
    ∃ i : ℕ, i < (m + 1) / 2 ∧ ((k : ℤ) : ZMod m) = ((⌊t - m / 4⌋ + 1 + i : ℤ) : ZMod m) := by
  have hmr : (0 : ℝ) < m := by exact_mod_cast hm
  have hpi := pi_pos
  set x := 2 * (π / m) * (k - t) with hx
  set j := round (x / (2 * π)) with hj
  have hy : |x - j * (2 * π)| ≤ π := by
    have h1 := abs_sub_round (x / (2 * π))
    rw [← hj] at h1
    have e : x - j * (2 * π) = (x / (2 * π) - j) * (2 * π) := by field_simp
    rw [e, abs_mul, abs_of_pos (by positivity : 0 < 2 * π)]
    nlinarith [abs_nonneg (x / (2 * π) - (j : ℝ))]
  have hc : 0 < cos (x - j * (2 * π)) := by rw [cos_sub_int_mul_two_pi]; exact h
  have hy2 : |x - j * (2 * π)| < π / 2 := by
    by_contra hge
    rw [not_lt] at hge
    have := cos_nonpos_of_pi_div_two_le_of_le hge (by linarith)
    rw [cos_abs] at this
    linarith
  -- the representative `n = k - m j`
  have hn : |((k - m * j : ℤ) : ℝ) - t| < m / 4 := by
    have e : x - j * (2 * π) = 2 * (π / m) * (((k - m * j : ℤ) : ℝ) - t) := by
      rw [hx]; push_cast; field_simp; ring
    rw [e, abs_mul, abs_of_pos (by positivity : 0 < 2 * (π / m))] at hy2
    have h2 : 2 * (π / m) * |((k - m * j : ℤ) : ℝ) - t| < 2 * (π / m) * (m / 4) := by
      have : 2 * (π / m) * ((m : ℝ) / 4) = π / 2 := by field_simp; ring
      rw [this]; exact hy2
    exact lt_of_mul_lt_mul_left h2 (by positivity)
  rw [abs_lt] at hn
  have hlo : ⌊t - m / 4⌋ < k - m * j := Int.floor_lt.2 (by linarith [hn.1])
  have hhi : 2 * ((k - m * j : ℤ) - (⌊t - m / 4⌋ + 1)) < (m : ℤ) := by
    have h3 : t - m / 4 < ⌊t - (m : ℝ) / 4⌋ + 1 := Int.lt_floor_add_one _
    have h4 : (2 : ℝ) * (((k - m * j : ℤ) : ℝ) - ((⌊t - (m : ℝ) / 4⌋ : ℝ) + 1)) < m := by linarith [hn.2]
    exact_mod_cast h4
  refine ⟨(k - m * j - (⌊t - m / 4⌋ + 1)).toNat, by omega, ?_⟩
  have e : (⌊t - m / 4⌋ + 1 + ((k - m * j - (⌊t - m / 4⌋ + 1)).toNat : ℤ) : ℤ) = k - m * j := by
    rw [Int.toNat_of_nonneg (by omega)]; ring
  rw [show ((⌊t - m / 4⌋ + 1 + (((k - m * j - (⌊t - m / 4⌋ + 1)).toNat : ℕ) : ℤ) : ℤ) : ZMod m) = ((k - m * j : ℤ) : ZMod m) by rw [e]]
  push_cast
  simp

/-! ## Linear functionals -/

theorem functional_polar (f : Point →ₗ[ℝ] ℝ) : ∃ R u : ℝ, 0 ≤ R ∧ ∀ r t : ℝ, f (pol r t) = r * (R * cos (t - u)) := by
  set A := f ![1, 0]
  set B := f ![0, 1]
  refine ⟨‖(⟨A, B⟩ : ℂ)‖, Complex.arg ⟨A, B⟩, norm_nonneg _, fun r t => ?_⟩
  have hA : ‖(⟨A, B⟩ : ℂ)‖ * cos (Complex.arg ⟨A, B⟩) = A := Complex.norm_mul_cos_arg _
  have hB : ‖(⟨A, B⟩ : ℂ)‖ * sin (Complex.arg ⟨A, B⟩) = B := Complex.norm_mul_sin_arg _
  have e : pol r t = (r * cos t) • ![(1 : ℝ), 0] + (r * sin t) • ![(0 : ℝ), 1] := by
    funext i; fin_cases i <;> simp [pol]
  rw [e, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, cos_sub]
  change r * cos t * A + r * sin t * B = _
  linear_combination (-(r * cos t)) * hA - (r * sin t) * hB

/-! ## The main lemma -/

theorem mem_twoLayer {m : ℕ} {ρ D : ℝ} {x : Point} (hx : x ∈ twoLayer m ρ D) :
    (∃ k : ℕ, k < m ∧ x = v m k) ∨ ∃ k : ℕ, k < m ∧ x = w m ρ D k := by
  unfold twoLayer at hx
  rw [Finset.mem_union, Finset.mem_image, Finset.mem_image] at hx
  rcases hx with ⟨k, hk, rfl⟩ | ⟨k, hk, rfl⟩
  · exact Or.inl ⟨k, Finset.mem_range.1 hk, rfl⟩
  · exact Or.inr ⟨k, Finset.mem_range.1 hk, rfl⟩

/-- Two subsets of the residues with more than `m` elements together: some common residue is followed by a residue of one of them. -/
theorem exists_pair {m : ℕ} [NeZero m] (V W : Finset (ZMod m)) (h : m + 1 ≤ V.card + W.card) :
    ∃ k, k ∈ V ∧ k ∈ W ∧ (k + 1 ∈ V ∨ k + 1 ∈ W) := by
  by_contra hne
  push_neg at hne
  have hsub : (V ∩ W).image (fun k => k + 1) ⊆ (V ∪ W)ᶜ := by
    intro x hx
    rw [Finset.mem_image] at hx
    obtain ⟨k, hk, rfl⟩ := hx
    rw [Finset.mem_inter] at hk
    rw [Finset.mem_compl, Finset.mem_union, not_or]
    exact hne k hk.1 hk.2
  have h1 := Finset.card_le_card hsub
  rw [Finset.card_image_of_injective _ (add_left_injective (1 : ZMod m)), Finset.card_compl, ZMod.card] at h1
  have h2 := Finset.card_union_add_card_inter V W
  have h3 : (V ∪ W).card ≤ m := by
    have := Finset.card_le_univ (V ∪ W)
    rwa [ZMod.card] at this
  omega

theorem val_cast {m : ℕ} [NeZero m] (k : ZMod m) : (((k.val : ℕ) : ℤ) : ZMod m) = k := by
  rw [Int.cast_natCast, ZMod.natCast_zmod_val]

section Core

variable {m : ℕ} {ρ D : ℝ}

/-- The numerical facts about `a = π/m`. -/
theorem angle_facts (hm : 4 ≤ m) (hD0 : 0 < D) (hD : D < 2 * (π / m)) :
    0 < π / m ∧ π / m ≤ π / 4 ∧ D + 2 * (π / m) < π := by
  have hm4 : (4 : ℝ) ≤ m := by exact_mod_cast hm
  have hpi := pi_pos
  have h1 : π / m ≤ π / 4 := div_le_div_of_nonneg_left hpi.le (by norm_num) hm4
  exact ⟨by positivity, h1, by linarith⟩

theorem rho_lt_one (hm : 4 ≤ m) (hD0 : 0 < D) (hD : D < 2 * (π / m)) (hg : ρ * cos (π / m) ≤ cos (π / m + D)) : ρ < 1 := by
  obtain ⟨ha, ha4, hsum⟩ := angle_facts hm hD0 hD
  have hpi := pi_pos
  have hc : 0 < cos (π / m) := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have h1 : cos (π / m + D) < cos (π / m) := cos_lt_cos_of_nonneg_of_le_pi ha.le (by linarith) (by linarith)
  by_contra hge
  rw [not_lt] at hge
  nlinarith

theorem norm_pol (r t : ℝ) : pol r t 0 ^ 2 + pol r t 1 ^ 2 = r ^ 2 := by
  rw [pol_zero, pol_one]
  linear_combination r ^ 2 * cos_sq_add_sin_sq t

theorem v_ne_w (hρ0 : 0 < ρ) (hρ1 : ρ < 1) (n n' : ℤ) : v m n ≠ w m ρ D n' := by
  intro h
  have h1 := norm_pol 1 (2 * (π / m) * n)
  have h2 := norm_pol ρ (D + 2 * (π / m) * n')
  unfold v w at h
  rw [h, h2] at h1
  nlinarith

theorem w_ne (hm : 4 ≤ m) (hD0 : 0 < D) (hD : D < 2 * (π / m)) (hρ0 : 0 < ρ) (n : ℤ) (j : ℤ) (hj : j = 1 ∨ j = -1) :
    w m ρ D (n + j) ≠ w m ρ D n := by
  obtain ⟨ha, ha4, hsum⟩ := angle_facts hm hD0 hD
  have hpi := pi_pos
  intro h
  have h1 := congrArg (dirLin (D + 2 * (π / m) * n)) h
  unfold w at h1
  rw [dirLin_pol, dirLin_pol, sub_self, cos_zero, mul_one] at h1
  have e : D + 2 * (π / m) * ((n + j : ℤ) : ℝ) - (D + 2 * (π / m) * n) = 2 * (π / m) * j := by push_cast; ring
  rw [e] at h1
  have hlt : cos (2 * (π / m) * (j : ℝ)) < 1 := by
    have h2 : cos (2 * (π / m)) < 1 := by
      have := cos_lt_cos_of_nonneg_of_le_pi (x := 0) (y := 2 * (π / m)) le_rfl (by linarith) (by linarith)
      rwa [cos_zero] at this
    rcases hj with rfl | rfl
    · simpa using h2
    · have e2 : 2 * (π / m) * (((-1 : ℤ)) : ℝ) = -(2 * (π / m)) := by push_cast; ring
      rw [e2, cos_neg]; exact h2
  nlinarith

/-- The nesting inequality. -/
theorem nesting (hm : 4 ≤ m) (hD0 : 0 < D) (hD : D < 2 * (π / m)) (hρ0 : 0 < ρ) (hg : ρ * cos (π / m) ≤ cos (π / m + D)) :
    ρ * cos (π / m - D) ≤ cos (π / m) := by
  obtain ⟨ha, ha4, hsum⟩ := angle_facts hm hD0 hD
  have hpi := pi_pos
  have hc : 0 < cos (π / m) := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hc2 : 0 < cos (π / m - D) := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have h1 : cos (π / m + D) * cos (π / m - D) ≤ cos (π / m) ^ 2 := by
    rw [cos_add, cos_sub]
    nlinarith [sin_sq_add_cos_sq D, sin_sq_add_cos_sq (π / m), sq_nonneg (sin D)]
  have h2 : ρ * cos (π / m) * cos (π / m - D) ≤ cos (π / m) * cos (π / m) := by
    calc ρ * cos (π / m) * cos (π / m - D) ≤ cos (π / m + D) * cos (π / m - D) := mul_le_mul_of_nonneg_right hg hc2.le
      _ ≤ cos (π / m) * cos (π / m) := by rw [← sq]; exact h1
  have h3 : cos (π / m) * (ρ * cos (π / m - D)) ≤ cos (π / m) * cos (π / m) := by linarith
  exact le_of_mul_le_mul_left h3 hc

/-- `w n` as a combination of `v n` and `v (n+1)`, the weights have sum `ρ cos (a - D) / cos a`. -/
theorem w_comb_vv (hm : 4 ≤ m) (hD0 : 0 < D) (hD : D < 2 * (π / m)) (hρ0 : 0 < ρ) (n : ℤ) :
    ∃ b c : ℝ, 0 < b ∧ 0 < c ∧ b + c = ρ * cos (π / m - D) / cos (π / m) ∧ w m ρ D n = b • v m n + c • v m (n + 1) := by
  obtain ⟨ha, ha4, hsum⟩ := angle_facts hm hD0 hD
  have hpi := pi_pos
  have hs : 0 < sin (2 * (π / m)) := sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hs1 : 0 < sin (2 * (π / m) - D) := sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hs2 : 0 < sin D := sin_pos_of_pos_of_lt_pi hD0 (by linarith)
  have hc : 0 < cos (π / m) := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hsa : 0 < sin (π / m) := sin_pos_of_pos_of_lt_pi ha (by linarith)
  refine ⟨ρ * sin (2 * (π / m) - D) / sin (2 * (π / m)), ρ * sin D / sin (2 * (π / m)), by positivity, by positivity, ?_, ?_⟩
  · have e1 : sin (2 * (π / m) - D) + sin D = 2 * sin (π / m) * cos (π / m - D) := by
      have key : ∀ x y : ℝ, sin (x + y) + sin (x - y) = 2 * sin x * cos y := by
        intro x y; rw [sin_add, sin_sub]; ring
      have h := key (π / m) (π / m - D)
      rwa [show π / m + (π / m - D) = 2 * (π / m) - D by ring, show π / m - (π / m - D) = D by ring] at h
    rw [← add_div, ← mul_add, e1, sin_two_mul]
    field_simp
  · have h := comb_vv (ρ := ρ) (D := D) (a := π / m) (c := 2 * (π / m) * n) hs.ne'
    unfold w v
    rw [show D + 2 * (π / m) * (n : ℝ) = 2 * (π / m) * n + D by ring,
      show 2 * (π / m) * (((n + 1 : ℤ)) : ℝ) = 2 * (π / m) * n + 2 * (π / m) by push_cast; ring]
    exact h

/-- `w n` as a combination of `v n` and `w (n+1)`, of weight at most one below the threshold. -/
theorem w_comb_vw (hm : 4 ≤ m) (hD0 : 0 < D) (hD : D < 2 * (π / m)) (hρ0 : 0 < ρ) (hg : ρ * cos (π / m) ≤ cos (π / m + D)) (n : ℤ) :
    ∃ b c : ℝ, 0 < b ∧ 0 < c ∧ b + c ≤ 1 ∧ w m ρ D n = b • v m n + c • w m ρ D (n + 1) := by
  obtain ⟨ha, ha4, hsum⟩ := angle_facts hm hD0 hD
  have hpi := pi_pos
  have hs : 0 < sin (D + 2 * (π / m)) := sin_pos_of_pos_of_lt_pi (by linarith) hsum
  have hs1 : 0 < sin (2 * (π / m)) := sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hs2 : 0 < sin D := sin_pos_of_pos_of_lt_pi hD0 (by linarith)
  have hsa : 0 < sin (π / m) := sin_pos_of_pos_of_lt_pi ha (by linarith)
  refine ⟨ρ * sin (2 * (π / m)) / sin (D + 2 * (π / m)), sin D / sin (D + 2 * (π / m)), by positivity, by positivity, ?_, ?_⟩
  · rw [← add_div, div_le_one hs]
    have e1 : sin (D + 2 * (π / m)) - sin D = 2 * sin (π / m) * cos (π / m + D) := by
      have key : ∀ x y : ℝ, sin (x + y) - sin (x - y) = 2 * sin y * cos x := by
        intro x y; rw [sin_add, sin_sub]; ring
      have h := key (π / m + D) (π / m)
      rwa [show π / m + D + π / m = D + 2 * (π / m) by ring, show π / m + D - π / m = D by ring] at h
    rw [sin_two_mul]
    nlinarith
  · have h := comb_vw (ρ := ρ) (D := D) (a := π / m) (c := 2 * (π / m) * n) hs.ne'
    unfold w v
    rw [show D + 2 * (π / m) * (n : ℝ) = 2 * (π / m) * n + D by ring,
      show D + 2 * (π / m) * (((n + 1 : ℤ)) : ℝ) = 2 * (π / m) * n + D + 2 * (π / m) by push_cast; ring]
    exact h

/-- Five consecutive points `w, v, w, v, w` are not in convex position. -/
theorem five (hm : 4 ≤ m) (hD0 : 0 < D) (hD : D < 2 * (π / m)) (hρ0 : 0 < ρ) (hg : ρ * cos (π / m) ≤ cos (π / m + D)) {X : Finset Point}
    (hX : ConvexPosition X) (n : ℤ) (h1 : w m ρ D (n - 1) ∈ X) (h2 : v m n ∈ X) (h3 : w m ρ D n ∈ X) (h4 : v m (n + 1) ∈ X)
    (h5 : w m ρ D (n + 1) ∈ X) : False := by
  obtain ⟨ha, ha4, hsum⟩ := angle_facts hm hD0 hD
  have hpi := pi_pos
  have hρ1 := rho_lt_one hm hD0 hD hg
  have hc : 0 < cos (π / m) := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  obtain ⟨b, c, hb, hc', hbc, hw⟩ := w_comb_vv hm hD0 hD hρ0 n
  set s := ρ * cos (π / m - D) / cos (π / m) with hs
  have hs1 : s ≤ 1 := by rw [hs, div_le_one hc]; exact nesting hm hD0 hD hρ0 hg
  have hs0 : 0 < s := by rw [← hbc]; positivity
  set C := cos (2 * (π / m)) with hC
  have hC1 : C < 1 := by
    have := cos_lt_cos_of_nonneg_of_le_pi (x := 0) (y := 2 * (π / m)) le_rfl (by linarith) (by linarith)
    rwa [cos_zero] at this
  have hT : 0 < 1 - s * C := by nlinarith
  have hsum2 : w m ρ D (n - 1) + w m ρ D (n + 1) = (2 * C) • w m ρ D n := by
    have h := sum_neighbours ρ (π / m) (D + 2 * (π / m) * n)
    unfold w
    rw [show D + 2 * (π / m) * (((n - 1 : ℤ)) : ℝ) = D + 2 * (π / m) * n - 2 * (π / m) by push_cast; ring,
      show D + 2 * (π / m) * (((n + 1 : ℤ)) : ℝ) = D + 2 * (π / m) * n + 2 * (π / m) by push_cast; ring]
    exact h
  have hne1 : w m ρ D (n - 1) ≠ w m ρ D n := by
    have := w_ne (m := m) (ρ := ρ) hm hD0 hD hρ0 n (-1) (Or.inr rfl)
    rwa [← sub_eq_add_neg] at this
  have hne2 : w m ρ D (n + 1) ≠ w m ρ D n := w_ne hm hD0 hD hρ0 n 1 (Or.inl rfl)
  have hmem := (convexPosition_iff X).1 hX (w m ρ D n) h3
  clear_value s C
  obtain ⟨T, hTd⟩ : ∃ T, T = 1 - s * C := ⟨_, rfl⟩
  rw [← hTd] at hT
  have hT' := hT.ne'
  apply hmem
  refine mem_hull_four (a := b * (1 - C) / T) (b := c * (1 - C) / T) (c := (1 - s) / (2 * T))
    (d := (1 - s) / (2 * T)) (p := v m n) (q := v m (n + 1)) (r := w m ρ D (n - 1)) (s := w m ρ D (n + 1))
    (div_nonneg (mul_nonneg hb.le (by linarith)) hT.le) (div_nonneg (mul_nonneg hc'.le (by linarith)) hT.le)
    (div_nonneg (by linarith) (by linarith)) (div_nonneg (by linarith) (by linarith)) ?_ ?_
    ⟨h2, v_ne_w hρ0 hρ1 _ _⟩ ⟨h4, v_ne_w hρ0 hρ1 _ _⟩ ⟨h1, hne1⟩ ⟨h5, hne2⟩
  · have e : b * (1 - C) / T + c * (1 - C) / T + (1 - s) / (2 * T) + (1 - s) / (2 * T) = ((b + c) * (1 - C) + (1 - s)) / T := by
      field_simp
      ring
    rw [e, hbc, div_eq_one_iff_eq hT', hTd]
    ring
  · have e1 : (b * (1 - C) / T) • v m n + (c * (1 - C) / T) • v m (n + 1) = ((1 - C) / T) • w m ρ D n := by
      rw [hw, smul_add, smul_smul, smul_smul]
      congr 2 <;> ring
    have e2 : ((1 - s) / (2 * T)) • w m ρ D (n - 1) + ((1 - s) / (2 * T)) • w m ρ D (n + 1) =
        ((1 - s) / (2 * T) * (2 * C)) • w m ρ D n := by
      rw [← smul_add, hsum2, smul_smul]
    rw [e1, add_assoc, e2, ← add_smul]
    have e3 : (1 - C) / T + (1 - s) / (2 * T) * (2 * C) = 1 := by
      have e4 : (1 - C) / T + (1 - s) / (2 * T) * (2 * C) = ((1 - C) + (1 - s) * C) / T := by
        field_simp
      rw [e4, div_eq_one_iff_eq hT', hTd]
      ring
    rw [e3, one_smul]

end Core

end TwoLayer
