import TwoLayer.OnlyIf
import ErdosSzekeres.Suk.Reflection

/-!
# The two-layer threshold (RESULTS row D10, Lemma 2)
-/

namespace TwoLayer

open ErdosSzekeres Real

variable {m : ℕ} {ρ D : ℝ}

/-- **No polygon below the threshold** `cos (a + D) / cos a`, `a = π/m`. -/
theorem no_polygon (hm : 4 ≤ m) (hD0 : 0 < D) (hD : D < 2 * (π / m)) (hρ0 : 0 < ρ) (hg : ρ * cos (π / m) ≤ cos (π / m + D)) :
    ¬ HasConvexNGon (m + 1) (twoLayer m ρ D) := by
  classical
  rintro ⟨X, hXS, hcard, hX⟩
  haveI : NeZero m := ⟨by omega⟩
  have hm0 : 0 < m := by omega
  obtain ⟨ha, ha4, hsum⟩ := angle_facts hm hD0 hD
  have hρ1 := rho_lt_one hm hD0 hD hg
  have hpi := pi_pos
  have hcpos : 0 < cos (π / m) := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hext := (convexPosition_iff X).1 hX
  set V : Finset (ZMod m) := Finset.univ.filter (fun k => v m ((k.val : ℕ) : ℤ) ∈ X) with hV
  set W : Finset (ZMod m) := Finset.univ.filter (fun k => w m ρ D ((k.val : ℕ) : ℤ) ∈ X) with hW
  have hvV : ∀ n : ℤ, v m n ∈ X ↔ (n : ZMod m) ∈ V := by
    intro n
    rw [hV, Finset.mem_filter, v_mod hm0 (n := (((n : ZMod m).val : ℕ) : ℤ)) (n' := n) (val_cast _)]
    simp
  have hwW : ∀ n : ℤ, w m ρ D n ∈ X ↔ (n : ZMod m) ∈ W := by
    intro n
    rw [hW, Finset.mem_filter, w_mod hm0 (n := (((n : ZMod m).val : ℕ) : ℤ)) (n' := n) (val_cast _)]
    simp
  have hsub : X ⊆ V.image (fun k => v m ((k.val : ℕ) : ℤ)) ∪ W.image (fun k => w m ρ D ((k.val : ℕ) : ℤ)) := by
    intro x hx
    rcases mem_twoLayer (hXS hx) with ⟨k, hk, rfl⟩ | ⟨k, hk, rfl⟩
    · exact Finset.mem_union_left _ (Finset.mem_image.2 ⟨((k : ℤ) : ZMod m), (hvV k).1 hx, v_mod hm0 (val_cast _)⟩)
    · exact Finset.mem_union_right _ (Finset.mem_image.2 ⟨((k : ℤ) : ZMod m), (hwW k).1 hx, w_mod hm0 (val_cast _)⟩)
  have hcount : m + 1 ≤ V.card + W.card := by
    calc m + 1 = X.card := hcard.symm
      _ ≤ _ := Finset.card_le_card hsub
      _ ≤ _ := Finset.card_union_le _ _
      _ ≤ _ := add_le_add Finset.card_image_le Finset.card_image_le
  obtain ⟨k, hkV, hkW, hk1⟩ := exists_pair V W hcount
  obtain ⟨n, hn⟩ : ∃ n : ℤ, (n : ZMod m) = k := ⟨_, val_cast k⟩
  have hvn : v m n ∈ X := (hvV n).2 (by rw [hn]; exact hkV)
  have hwn : w m ρ D n ∈ X := (hwW n).2 (by rw [hn]; exact hkW)
  have hn1 : ((n + 1 : ℤ) : ZMod m) = k + 1 := by rw [Int.cast_add, hn, Int.cast_one]
  obtain ⟨b, c, z, hb, hc, hbc, hz, hzne, hw⟩ : ∃ (b c : ℝ) (z : Point), 0 < b ∧ 0 ≤ c ∧ b + c ≤ 1 ∧ z ∈ X ∧ z ≠ w m ρ D n ∧
      w m ρ D n = b • v m n + c • z := by
    rcases hk1 with h | h
    · obtain ⟨b, c, hb, hc, hbc, hw⟩ := w_comb_vv hm hD0 hD hρ0 n
      refine ⟨b, c, v m (n + 1), hb, hc.le, ?_, (hvV _).2 (by rw [hn1]; exact h), v_ne_w hρ0 hρ1 _ _, hw⟩
      rw [hbc, div_le_one hcpos]
      exact nesting hm hD0 hD hρ0 hg
    · obtain ⟨b, c, hb, hc, hbc, hw⟩ := w_comb_vw hm hD0 hD hρ0 hg n
      exact ⟨b, c, w m ρ D (n + 1), hb, hc.le, hbc, (hwW _).2 (by rw [hn1]; exact h), w_ne hm hD0 hD hρ0 n 1 (Or.inl rfl), hw⟩
  have hvmem : v m n ∈ (X : Set Point) \ {w m ρ D n} := ⟨hvn, v_ne_w hρ0 hρ1 _ _⟩
  have hzmem : z ∈ (X : Set Point) \ {w m ρ D n} := ⟨hz, hzne⟩
  have h0 : (0 : Point) ∉ convexHull ℝ ((X : Set Point) \ {w m ρ D n}) := fun h0 =>
    hext _ hwn (mem_hull_of_comb hb.le hc hbc hw hvmem hzmem h0)
  have hfin : ((X : Set Point) \ {w m ρ D n}).Finite := X.finite_toSet.subset Set.diff_subset
  obtain ⟨f, r, hf0, hfr⟩ := geometric_hahn_banach_point_closed (convex_convexHull ℝ _) hfin.isClosed_convexHull h0
  rw [map_zero] at hf0
  have hfpos : ∀ x ∈ X, 0 < f x := by
    intro x hx
    by_cases hxw : x = w m ρ D n
    · rw [hxw, hw, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
      have h1 := hfr _ (subset_convexHull ℝ _ hvmem)
      have h2 := hfr _ (subset_convexHull ℝ _ hzmem)
      have h3 : 0 < b * f (v m n) := mul_pos hb (by linarith)
      have h4 : 0 ≤ c * f z := mul_nonneg hc (by linarith)
      linarith
    · have h1 := hfr _ (subset_convexHull ℝ _ ⟨hx, hxw⟩)
      linarith
  obtain ⟨R, u, hR, hpol⟩ := functional_polar (f : Point →ₗ[ℝ] ℝ)
  have hcosV : ∀ n : ℤ, v m n ∈ X → 0 < cos (2 * (π / m) * (n - u / (2 * (π / m)))) := by
    intro n hn'
    have h1 := hfpos _ hn'
    have h2 : f (v m n) = 1 * (R * cos (2 * (π / m) * n - u)) := hpol 1 _
    have e : 2 * (π / m) * ((n : ℝ) - u / (2 * (π / m))) = 2 * (π / m) * n - u := by
      have := ha.ne'
      field_simp
    rw [e]
    by_contra hle
    rw [not_lt] at hle
    nlinarith
  have hcosW : ∀ n : ℤ, w m ρ D n ∈ X → 0 < cos (2 * (π / m) * (n - (u - D) / (2 * (π / m)))) := by
    intro n hn'
    have h1 := hfpos _ hn'
    have h2 : f (w m ρ D n) = ρ * (R * cos (D + 2 * (π / m) * n - u)) := hpol ρ _
    have e : 2 * (π / m) * ((n : ℝ) - (u - D) / (2 * (π / m))) = D + 2 * (π / m) * n - u := by
      have := ha.ne'
      field_simp
      ring
    rw [e]
    by_contra hle
    rw [not_lt] at hle
    have h3 : R * cos (D + 2 * (π / m) * n - u) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hR hle
    nlinarith
  set tV := u / (2 * (π / m)) with htV
  set tW := (u - D) / (2 * (π / m)) with htW
  set pV : ℤ := ⌊tV - m / 4⌋ + 1 with hpV
  set pW : ℤ := ⌊tW - m / 4⌋ + 1 with hpW
  set c := (m + 1) / 2 with hcdef
  have hVsub : V ⊆ (Finset.range c).image (fun i : ℕ => ((pV + i : ℤ) : ZMod m)) := by
    intro k hk
    obtain ⟨n, rfl⟩ : ∃ n : ℤ, (n : ZMod m) = k := ⟨_, val_cast k⟩
    obtain ⟨i, hi, he⟩ := run hm0 (hcosV n ((hvV n).2 hk))
    exact Finset.mem_image.2 ⟨i, Finset.mem_range.2 hi, he.symm⟩
  have hWsub : W ⊆ (Finset.range c).image (fun i : ℕ => ((pW + i : ℤ) : ZMod m)) := by
    intro k hk
    obtain ⟨n, rfl⟩ : ∃ n : ℤ, (n : ZMod m) = k := ⟨_, val_cast k⟩
    obtain ⟨i, hi, he⟩ := run hm0 (hcosW n ((hwW n).2 hk))
    exact Finset.mem_image.2 ⟨i, Finset.mem_range.2 hi, he.symm⟩
  have hVi : ((Finset.range c).image (fun i : ℕ => ((pV + i : ℤ) : ZMod m))).card ≤ c :=
    le_trans Finset.card_image_le (by rw [Finset.card_range])
  have hWi : ((Finset.range c).image (fun i : ℕ => ((pW + i : ℤ) : ZMod m))).card ≤ c :=
    le_trans Finset.card_image_le (by rw [Finset.card_range])
  have hVc := le_trans (Finset.card_le_card hVsub) hVi
  have hWc := le_trans (Finset.card_le_card hWsub) hWi
  have hc3 : 3 ≤ c := by omega
  have hVeq := Finset.eq_of_subset_of_card_le hVsub (by omega)
  have hWeq := Finset.eq_of_subset_of_card_le hWsub (by omega)
  have hvall : ∀ i : ℕ, i < c → v m (pV + i) ∈ X := fun i hi =>
    (hvV _).2 (by rw [hVeq]; exact Finset.mem_image.2 ⟨i, Finset.mem_range.2 hi, rfl⟩)
  have hwall : ∀ i : ℕ, i < c → w m ρ D (pW + i) ∈ X := fun i hi =>
    (hwW _).2 (by rw [hWeq]; exact Finset.mem_image.2 ⟨i, Finset.mem_range.2 hi, rfl⟩)
  have htle : tW ≤ tV := by rw [htW, htV]; exact div_le_div_of_nonneg_right (by linarith) (by positivity)
  have htge : tV - 1 ≤ tW := by
    have e : tV - tW = D / (2 * (π / m)) := by rw [htV, htW]; ring
    have : D / (2 * (π / m)) ≤ 1 := by rw [div_le_one (by positivity)]; exact hD.le
    linarith
  have h1 : ⌊tW - (m : ℝ) / 4⌋ ≤ ⌊tV - (m : ℝ) / 4⌋ := Int.floor_le_floor (by linarith)
  have h2 : ⌊tV - (m : ℝ) / 4⌋ - 1 ≤ ⌊tW - (m : ℝ) / 4⌋ := by
    rw [← Int.floor_sub_one]
    exact Int.floor_le_floor (by linarith)
  have hcase : pW = pV ∨ pW = pV - 1 := by omega
  rcases hcase with he | he
  · refine five hm hD0 hD hρ0 hg hX (pV + 1) ?_ ?_ ?_ ?_ ?_
    · have := hwall 0 (by omega); rw [he] at this
      rw [show pV + 1 - 1 = pV + ((0 : ℕ) : ℤ) by push_cast; ring]; exact this
    · have := hvall 1 (by omega)
      rw [show pV + 1 = pV + ((1 : ℕ) : ℤ) by push_cast; ring]; exact this
    · have := hwall 1 (by omega); rw [he] at this
      rw [show pV + 1 = pV + ((1 : ℕ) : ℤ) by push_cast; ring]; exact this
    · have := hvall 2 (by omega)
      rw [show pV + 1 + 1 = pV + ((2 : ℕ) : ℤ) by push_cast; ring]; exact this
    · have := hwall 2 (by omega); rw [he] at this
      rw [show pV + 1 + 1 = pV + ((2 : ℕ) : ℤ) by push_cast; ring]; exact this
  · refine five hm hD0 hD hρ0 hg hX pV ?_ ?_ ?_ ?_ ?_
    · have := hwall 0 (by omega); rw [he] at this
      rw [show pV - 1 = pV - 1 + ((0 : ℕ) : ℤ) by push_cast; ring]; exact this
    · have := hvall 0 (by omega)
      rw [show pV = pV + ((0 : ℕ) : ℤ) by push_cast; ring]; exact this
    · have := hwall 1 (by omega); rw [he] at this
      rw [show pV = pV - 1 + ((1 : ℕ) : ℤ) by push_cast; ring]; exact this
    · have := hvall 1 (by omega)
      rw [show pV + 1 = pV + ((1 : ℕ) : ℤ) by push_cast; ring]; exact this
    · have := hwall 2 (by omega); rw [he] at this
      rw [show pV + 1 = pV - 1 + ((2 : ℕ) : ℤ) by push_cast; ring]; exact this

/-! ## The reflection -/

theorem v_mem (hm : 0 < m) (n : ℤ) : v m n ∈ twoLayer m ρ D := by
  haveI : NeZero m := ⟨hm.ne'⟩
  unfold twoLayer
  refine Finset.mem_union_left _ (Finset.mem_image.2 ⟨((n : ℤ) : ZMod m).val, Finset.mem_range.2 (ZMod.val_lt _), ?_⟩)
  exact v_mod hm (val_cast _)

theorem w_mem (hm : 0 < m) (n : ℤ) : w m ρ D n ∈ twoLayer m ρ D := by
  haveI : NeZero m := ⟨hm.ne'⟩
  unfold twoLayer
  refine Finset.mem_union_right _ (Finset.mem_image.2 ⟨((n : ℤ) : ZMod m).val, Finset.mem_range.2 (ZMod.val_lt _), ?_⟩)
  exact w_mod hm (val_cast _)

theorem reflect_pol (r t : ℝ) : Suk.reflectY (pol r t) = pol r (-t) := by
  funext i
  fin_cases i
  · change r * cos t = r * cos (-t)
    rw [cos_neg]
  · change -(r * sin t) = r * sin (-t)
    rw [sin_neg]; ring

theorem reflect_sub (hm : 0 < m) : (twoLayer m ρ D).image Suk.reflectY ⊆ twoLayer m ρ (2 * (π / m) - D) := by
  intro x hx
  rw [Finset.mem_image] at hx
  obtain ⟨y, hy, rfl⟩ := hx
  rcases mem_twoLayer hy with ⟨k, -, rfl⟩ | ⟨k, -, rfl⟩
  · have e : Suk.reflectY (v m k) = v m (-k) := by
      unfold v
      rw [reflect_pol]
      congr 1; push_cast; ring
    rw [e]; exact v_mem hm _
  · have e : Suk.reflectY (w m ρ D k) = w m ρ (2 * (π / m) - D) (-k - 1) := by
      unfold w
      rw [reflect_pol]
      congr 1; push_cast; ring
    rw [e]; exact w_mem hm _

/-! ## A polygon above the threshold -/

theorem v_high (hm : 4 ≤ m) (hD0 : 0 < D) (hD : D < 2 * (π / m)) (hρ0 : 0 < ρ) (hρ1 : ρ ≤ 1) {k l : ℕ} (hk : k < m) (hl : l < m) :
    dirLin (2 * (π / m) * k) (w m ρ D l) < 1 := by
  obtain ⟨ha, ha4, hsum⟩ := angle_facts hm hD0 hD
  have hmr : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hpi := pi_pos
  unfold w
  rw [dirLin_pol]
  set x := D + 2 * (π / m) * ((l : ℕ) : ℤ) - 2 * (π / m) * k with hx
  have hle := cos_le_one x
  by_contra hge
  rw [not_lt] at hge
  have hc1 : cos x = 1 := by nlinarith
  have hk' : (k : ℝ) ≤ m - 1 := by have : k + 1 ≤ m := hk; have : ((k + 1 : ℕ) : ℝ) ≤ m := by exact_mod_cast this
                                   push_cast at this; linarith
  have hl' : (l : ℝ) ≤ m - 1 := by have : l + 1 ≤ m := hl; have : ((l + 1 : ℕ) : ℝ) ≤ m := by exact_mod_cast this
                                   push_cast at this; linarith
  have h2 : 2 * (π / m) * m = 2 * π := by field_simp
  have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have hl0 : (0 : ℝ) ≤ l := Nat.cast_nonneg l
  have hx' : x = D + 2 * (π / m) * (l - k) := by rw [hx]; push_cast; ring
  have hlow : -(2 * π) < x := by
    rw [hx']
    nlinarith
  have hupp : x < 2 * π := by
    rw [hx']
    nlinarith
  have hx0 := (cos_eq_one_iff_of_lt_of_lt hlow hupp).1 hc1
  rw [hx'] at hx0
  -- `D = 2a (k - l)` with an integer `k - l`
  have hi : D = 2 * (π / m) * (((k : ℤ) - (l : ℤ) : ℤ) : ℝ) := by push_cast; linarith
  have h3 : (0 : ℝ) < (((k : ℤ) - (l : ℤ) : ℤ) : ℝ) := by
    by_contra hneg
    rw [not_lt] at hneg
    have : 2 * (π / m) * (((k : ℤ) - (l : ℤ) : ℤ) : ℝ) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) hneg
    linarith
  have h4 : (((k : ℤ) - (l : ℤ) : ℤ) : ℝ) < 1 := by
    by_contra hge1
    rw [not_lt] at hge1
    nlinarith
  have h5 : (0 : ℤ) < (k : ℤ) - l := by exact_mod_cast h3
  have h6 : (k : ℤ) - l < 1 := by exact_mod_cast h4
  omega

theorem v_low (hm : 4 ≤ m) {i j : ℕ} (hi : i < m) (hj : j < m) (hij : i ≠ j) : dirLin (2 * (π / m) * j) (v m i) < 1 := by
  have hmr : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hpi := pi_pos
  unfold v
  rw [dirLin_pol, one_mul]
  have e : 2 * (π / m) * (((i : ℕ) : ℤ) : ℝ) - 2 * (π / m) * j = 2 * (π / m) * (i - j) := by push_cast; ring
  rw [e]
  have h2 : 2 * (π / m) * m = 2 * π := by field_simp
  have hi' : (i : ℝ) < m := by exact_mod_cast hi
  have hj' : (j : ℝ) < m := by exact_mod_cast hj
  have hi0 : (0 : ℝ) ≤ i := Nat.cast_nonneg i
  have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg j
  have hp : 0 < 2 * (π / m) := by positivity
  refine lt_of_le_of_ne (cos_le_one _) fun h => hij ?_
  have hx0 := (cos_eq_one_iff_of_lt_of_lt (x := 2 * (π / m) * ((i : ℝ) - j)) (by nlinarith) (by nlinarith)).1 h
  have h3 : (i : ℝ) - j = 0 := by
    rcases mul_eq_zero.1 hx0 with h4 | h4
    · linarith
    · exact h4
  exact_mod_cast (sub_eq_zero.1 h3)

/-- **A polygon above the threshold.** -/
theorem polygon (hm : 4 ≤ m) (hD0 : 0 < D) (hD : D < 2 * (π / m)) (hρ0 : 0 < ρ) (hρ1 : ρ ≤ 1)
    (h1 : cos (π / m + D) < ρ * cos (π / m)) (h2 : cos (3 * (π / m) - D) < ρ * cos (π / m)) :
    HasConvexNGon (m + 1) (twoLayer m ρ D) := by
  classical
  obtain ⟨ha, ha4, hsum⟩ := angle_facts hm hD0 hD
  have hm0 : 0 < m := by omega
  have hmr : (0 : ℝ) < m := by exact_mod_cast hm0
  have hpi := pi_pos
  have h2pi : 2 * (π / m) * m = 2 * π := by field_simp
  obtain ⟨M, rfl⟩ : ∃ M, m = M + 2 := ⟨m - 2, by omega⟩
  set a := π / ((M + 2 : ℕ) : ℝ) with hadef
  set A := w (M + 2) ρ D (M : ℕ) with hA
  set B := w (M + 2) ρ D ((M + 1 : ℕ) : ℤ) with hB
  set Vs := (Finset.range (M + 1)).image (fun k : ℕ => v (M + 2) k) with hVs
  have hvw : ∀ k : ℕ, k < M + 2 → ∀ l : ℕ, l < M + 2 → v (M + 2) k ≠ w (M + 2) ρ D l := by
    intro k hk l hl h
    have hh := v_high (k := k) (l := l) hm hD0 hD hρ0 hρ1 hk hl
    rw [← h] at hh
    unfold v at hh
    rw [dirLin_pol, one_mul, show 2 * (π / ((M + 2 : ℕ) : ℝ)) * (((k : ℕ) : ℤ) : ℝ) - 2 * (π / ((M + 2 : ℕ) : ℝ)) * k = 0 by push_cast; ring,
      cos_zero] at hh
    exact lt_irrefl _ hh
  have hvinj : Set.InjOn (fun k : ℕ => v (M + 2) k) (Finset.range (M + 1)) := by
    intro i hi j hj hij
    by_contra hne
    have hi' : i < M + 2 := by have := Finset.mem_range.1 (Finset.mem_coe.1 hi); omega
    have hj' : j < M + 2 := by have := Finset.mem_range.1 (Finset.mem_coe.1 hj); omega
    have hh := v_low hm hi' hj' hne
    simp only at hij
    rw [hij] at hh
    unfold v at hh
    rw [dirLin_pol, one_mul, show 2 * (π / ((M + 2 : ℕ) : ℝ)) * (((j : ℕ) : ℤ) : ℝ) - 2 * (π / ((M + 2 : ℕ) : ℝ)) * j = 0 by push_cast; ring,
      cos_zero] at hh
    exact lt_irrefl _ hh
  have hAB : B ≠ A := by
    have := w_ne (m := M + 2) (ρ := ρ) hm hD0 hD hρ0 (M : ℕ) 1 (Or.inl rfl)
    rw [hA, hB]
    push_cast at this ⊢
    exact this
  have hA' : A ∉ Vs := by
    intro h
    obtain ⟨k, hk, hkA⟩ := Finset.mem_image.1 h
    exact hvw k (by have := Finset.mem_range.1 hk; omega) M (by omega) hkA
  have hB' : B ∉ Vs := by
    intro h
    obtain ⟨k, hk, hkB⟩ := Finset.mem_image.1 h
    exact hvw k (by have := Finset.mem_range.1 hk; omega) (M + 1) (by omega) hkB
  -- the direction of the edge `A B`
  set u := D + 2 * a * M + a with hu
  have hAu : dirLin u A = ρ * cos a := by
    rw [hA]; unfold w
    rw [dirLin_pol, show D + 2 * (π / ((M + 2 : ℕ) : ℝ)) * (((M : ℕ) : ℤ) : ℝ) - u = -a by rw [hu, hadef]; push_cast; ring, cos_neg]
  have hBu : dirLin u B = ρ * cos a := by
    rw [hB]; unfold w
    rw [dirLin_pol, show D + 2 * (π / ((M + 2 : ℕ) : ℝ)) * (((M + 1 : ℕ) : ℤ) : ℝ) - u = a by rw [hu, hadef]; push_cast; ring]
  have hlow : ∀ k : ℕ, k < M + 1 → dirLin u (v (M + 2) k) < ρ * cos a := by
    intro k hk
    unfold v
    rw [dirLin_pol, one_mul]
    obtain ⟨l, hl⟩ : ∃ l : ℕ, M = k + l := ⟨M - k, by omega⟩
    have hl0 : (0 : ℝ) ≤ l := Nat.cast_nonneg l
    have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    have hMr : (M : ℝ) = k + l := by rw [hl]; push_cast; ring
    have e : 2 * (π / ((M + 2 : ℕ) : ℝ)) * (((k : ℕ) : ℤ) : ℝ) - u = -(2 * a * l + a + D) := by
      rw [hu, hadef, hMr]; push_cast; ring
    rw [e, cos_neg]
    have ha0 : 0 < a := ha
    have hx1 : a + D ≤ 2 * a * l + a + D := by nlinarith
    have h2pi' : 2 * a * (M + 2) = 2 * π := by
      have := h2pi; push_cast at this; exact this
    have hx2 : 2 * a * l + a + D ≤ 2 * π - (3 * a - D) := by
      rw [← h2pi', hMr]; nlinarith
    rcases le_total (2 * a * l + a + D) π with hπ | hπ
    · exact lt_of_le_of_lt (cos_le_cos_of_nonneg_of_le_pi (by linarith) hπ hx1) h1
    · have e2 : cos (2 * a * l + a + D) = cos (2 * π - (2 * a * l + a + D)) := by rw [cos_two_pi_sub]
      rw [e2]
      refine lt_of_le_of_lt (cos_le_cos_of_nonneg_of_le_pi ?_ (by linarith) (by linarith)) h2
      have : D < 2 * a := hD
      linarith
  refine ⟨Vs ∪ {A, B}, ?_, ?_, ?_⟩
  · intro x hx
    rw [Finset.mem_union, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with hx | rfl | rfl
    · obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hx
      exact v_mem hm0 _
    · exact w_mem hm0 _
    · exact w_mem hm0 _
  · rw [Finset.card_union_of_disjoint, Finset.card_image_of_injOn hvinj, Finset.card_range, Finset.card_pair hAB.symm]
    rw [Finset.disjoint_right]
    intro x hx
    rw [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl
    · exact hA'
    · exact hB'
  · rw [convexPosition_iff]
    intro p hp
    rw [Finset.mem_coe, Finset.mem_union, Finset.mem_insert, Finset.mem_singleton] at hp
    have hmemT : ∀ x ∈ ((Vs ∪ {A, B} : Finset Point) : Set Point), (∃ k : ℕ, k < M + 1 ∧ x = v (M + 2) k) ∨ x = A ∨ x = B := by
      intro x hx
      rw [Finset.mem_coe, Finset.mem_union, Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with hx | hx
      · obtain ⟨k, hk, rfl⟩ := Finset.mem_image.1 hx
        exact Or.inl ⟨k, Finset.mem_range.1 hk, rfl⟩
      · exact Or.inr hx
    rcases hp with hp | rfl | rfl
    · obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hp
      have hj' := Finset.mem_range.1 hj
      have hself : dirLin (2 * (π / ((M + 2 : ℕ) : ℝ)) * j) (v (M + 2) j) = 1 := by
        unfold v
        rw [dirLin_pol, one_mul, show 2 * (π / ((M + 2 : ℕ) : ℝ)) * (((j : ℕ) : ℤ) : ℝ) - 2 * (π / ((M + 2 : ℕ) : ℝ)) * j = 0 by push_cast; ring,
          cos_zero]
      have hAh : dirLin (2 * (π / ((M + 2 : ℕ) : ℝ)) * j) A < 1 := v_high (l := M) hm hD0 hD hρ0 hρ1 (by omega) (by omega)
      have hBh : dirLin (2 * (π / ((M + 2 : ℕ) : ℝ)) * j) B < 1 := v_high (l := M + 1) hm hD0 hD hρ0 hρ1 (by omega) (by omega)
      refine notMem_hull_of_dir (q := A) (2 * (π / ((M + 2 : ℕ) : ℝ)) * j) (hvw j (by omega) M (by omega)) (by rw [hself]; exact hAh.le) ?_
      intro x hx hxp hxA
      rw [hself]
      rcases hmemT x hx with ⟨k, hk, rfl⟩ | rfl | rfl
      · exact v_low hm (by omega) (by omega) fun h => hxp (by rw [h])
      · exact hAh
      · exact hBh
    · refine notMem_hull_of_dir (q := B) u hAB.symm (by rw [hAu, hBu]) ?_
      intro x hx hxp hxq
      rw [hAu]
      rcases hmemT x hx with ⟨k, hk, rfl⟩ | rfl | rfl
      · exact hlow k hk
      · exact absurd rfl hxp
      · exact absurd rfl hxq
    · refine notMem_hull_of_dir (q := A) u hAB (by rw [hAu, hBu]) ?_
      intro x hx hxp hxq
      rw [hBu]
      rcases hmemT x hx with ⟨k, hk, rfl⟩ | rfl | rfl
      · exact hlow k hk
      · exact absurd rfl hxq
      · exact absurd rfl hxp

/-- **Lemma 2 (two-layer threshold).** For `m ≥ 4`, the two concentric regular `m`-gons with radius ratio `ρ ≤ 1` and rotation
offset `D ∈ (0, 2π/m)` contain `m + 1` points in convex position exactly when `ρ > cos(π/m + δ) / cos(π/m)`,
`δ = min(D, 2π/m - D)`. -/
theorem threshold (hm : 4 ≤ m) (hD0 : 0 < D) (hD : D < 2 * (π / m)) (hρ0 : 0 < ρ) (hρ1 : ρ ≤ 1) :
    HasConvexNGon (m + 1) (twoLayer m ρ D) ↔ cos (π / m + min D (2 * (π / m) - D)) / cos (π / m) < ρ := by
  obtain ⟨ha, ha4, hsum⟩ := angle_facts hm hD0 hD
  have hpi := pi_pos
  have hc : 0 < cos (π / m) := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  rw [div_lt_iff₀ hc]
  constructor
  · intro h
    by_contra hle
    rw [not_lt] at hle
    rcases min_choice D (2 * (π / m) - D) with hmin | hmin
    · rw [hmin] at hle
      exact no_polygon hm hD0 hD hρ0 hle h
    · rw [hmin] at hle
      refine no_polygon (D := 2 * (π / m) - D) hm (by linarith) (by linarith) hρ0 hle ?_
      exact (h.linearEquiv Suk.reflectY).mono (reflect_sub (by omega))
  · intro h
    refine polygon hm hD0 hD hρ0 hρ1 ?_ ?_
    · refine lt_of_le_of_lt (cos_le_cos_of_nonneg_of_le_pi ?_ (by linarith) ?_) h
      · have := lt_min hD0 (by linarith : (0 : ℝ) < 2 * (π / m) - D)
        linarith
      · linarith [min_le_left D (2 * (π / m) - D)]
    · refine lt_of_le_of_lt (cos_le_cos_of_nonneg_of_le_pi ?_ (by linarith) ?_) h
      · have := lt_min hD0 (by linarith : (0 : ℝ) < 2 * (π / m) - D)
        linarith
      · linarith [min_le_right D (2 * (π / m) - D)]

end TwoLayer
