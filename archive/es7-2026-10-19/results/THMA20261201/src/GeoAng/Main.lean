import GeoAng.Sym
import Ang.Checks
import GeoAng.Exists

/-!
# The half-turn theorem modulo verdicts

`halfTurn34_of_verdicts : HalfVerdicts → HalfTurn34`.
-/

namespace Ang.Geo
open ErdosSzekeres Real HT.Geo
open ErdosSzekeres.Omission EncB

/-- All edges of a layer are supporting pairs. -/
def Lay (C : Conf 34 17 2) (U L : List ℕ) : Prop := ∀ e ∈ half.layerEdges L, Sup C U e.1 e.2

theorem mem_free_nil {z : ℕ} : z ∈ half.free [] ↔ z < 34 := by
  rw [mem_free]
  simp [half]

theorem Lay.shift {C : Conf 34 17 2} {s : ℕ} {L L' : List ℕ} (h : Lay C [] L) (hm : matchShift s L L' = true) :
    Lay (C.shift s) [] L' := by
  intro e he
  simp only [matchShift, List.all_eq_true, List.any_eq_true, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at hm
  obtain ⟨e', he', hh⟩ := hm e he
  refine Sup.shift (U := []) ?_ (fun z hz => by rw [mem_free_nil, mem_free_nil]; omega)
  rcases hh with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact (h e' he').congr h1 h2
  · exact (h e' he').rot.congr h1 h2

theorem Lay.reflect {C : Conf 34 17 2} {a : ℕ} {U L L' : List ℕ} (h : Lay C U L) (hm : matchRefl a L L' = true)
    (hf : ∀ z, z < 34 → (z ∈ half.free U ↔ (a + 34 - z) % 34 ∈ half.free U)) : Lay (C.reflect a) U L' := by
  intro e he
  simp only [matchRefl, List.all_eq_true, List.any_eq_true, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq,
    decide_eq_true_eq] at hm
  obtain ⟨⟨b1, b2⟩, e', he', hh⟩ := hm e he
  refine Sup.reflect (U := U) b1 b2 ?_ hf
  rcases hh with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact (h e' he').congr h1 h2
  · exact (h e' he').rot.congr h1 h2

theorem free_card_nil : 3 ≤ (half.free []).toFinset.card := by decide +kernel

theorem free_card : ∀ a ∈ rng 1 9, 3 ≤ (half.free [0, a]).toFinset.card := by decide +kernel

/-! ### Edges of the model and supporting pairs -/

section
variable (C : Conf 34 17 2) {S : Finset Point} (hS : ∀ q : ℕ, C.P q ∈ S) (hno : ¬HasConvexNGon 7 S)

/-- The model of a configuration. -/
noncomputable def mdl : Sem half 4 :=
  semOf (p := half) C 4 (by decide) (by decide) (by decide) (by decide) (fits_half C) hS hno

theorem lay_of_layer {U L : List ℕ} (h : (mdl C hS hno).Layer U L) : Lay C U L := by
  intro e he
  obtain ⟨h1, h2, h3, h4⟩ := h e he
  have l1 : e.1 < 34 := (mem_free.1 h1).1
  have l2 : e.2 < 34 := (mem_free.1 h2).1
  refine ⟨by rw [Nat.mod_eq_of_lt l1]; exact h1, by rw [Nat.mod_eq_of_lt l2]; exact h2, ?_, ?_⟩
  · rw [Nat.mod_eq_of_lt l1, Nat.mod_eq_of_lt l2]
    intro he'
    rw [he', half_ok.posIrrefl e.2 l2] at h3
    exact absurd h3 (by simp)
  · intro z hz hz1 hz2
    rw [Nat.mod_eq_of_lt l1] at hz1
    rw [Nat.mod_eq_of_lt l2] at hz2
    exact h4 z hz hz1 hz2

theorem layer_of_lay {U L : List ℕ} (h3 : 3 ≤ (half.free U).toFinset.card)
    (hlt : ∀ e ∈ half.layerEdges L, e.1 < 34 ∧ e.2 < 34) (h : Lay C U L) : (mdl C hS hno).Layer U L := by
  intro e he
  obtain ⟨hx, hy, hne, hT⟩ := h e he
  obtain ⟨l1, l2⟩ := hlt e he
  rw [Nat.mod_eq_of_lt l1] at hx hne hT
  rw [Nat.mod_eq_of_lt l2] at hy hne hT
  exact edge_of_support (p := half) C (by decide) (fits_half C) half_ok h3 hx hy hne hT

end

/-- No configuration with a canonical hull shape. -/
theorem no_canon (V : HalfVerdicts) (C : Conf 34 17 2) {S : Finset Point} (hS : ∀ q : ℕ, C.P q ∈ S)
    (hno : ¬HasConvexNGon 7 S) {L : List ℕ} (hLay : Lay C [] L) (hc : L ∈ canonHull) : False := by
  classical
  rw [canonHull, List.mem_append, List.mem_map] at hc
  rcases hc with hc | ⟨a, ha, rfl⟩
  · -- hexagonal hull
    have hmem : L ∈ hullShapes := by
      rw [canonHex, List.mem_filter, List.mem_filter] at hc
      exact hc.1.1
    exact no_hex (mdl C hS hno) (V.hex L hc)
      (layer_of_lay C hS hno free_card_nil (layerEdges_lt half_ok (by decide) (hullShapes_lt L hmem)) hLay)
  · -- parallelogram hull
    have ha17 : ∀ x ∈ [0, a], x < half.t := by
      intro x hx
      have := (mem_rng.1 ha).2
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      change x < 17
      omega
    have hlt := layerEdges_lt half_ok (by decide) ha17
    have hL := layer_of_lay C hS hno free_card_nil hlt hLay
    obtain ⟨L₂, hL₂, hlay₂⟩ := second_shape (mdl C hS hno) (V.cover a ha) hL
      (edge_exists (p := half) C 4 (by decide) (by decide) (by decide) (by decide) (fits_half C) hS hno half_ok
        (free_card a ha))
      (edge_next (p := half) C 4 (by decide) (by decide) (by decide) (by decide) (fits_half C) hS hno half_ok
        (free_card a ha))
    rcases canon_refl a ha L₂ hL₂ with hcan | ⟨hcan, hmr⟩
    · exact no_second (mdl C hS hno) (V.piece a ha L₂ hcan) hL hlay₂
    · -- reflect
      have hS' : ∀ q : ℕ, (C.reflect a).P q ∈ S.image Suk.reflectY := by
        intro q
        rw [← (C.reflect a).P_mod, C.reflect_P a (q % 34) (Nat.mod_lt _ (by decide)).le]
        exact Finset.mem_image.2 ⟨_, hS (a + 34 - q % 34), rfl⟩
      have hno' : ¬HasConvexNGon 7 (S.image Suk.reflectY) := fun h => hno (Suk.hasConvexNGon_of_reflectY h)
      have hLay' : Lay (C.reflect a) [] [0, a] := hLay.reflect (hull_refl a ha) (free_refl_nil a ha)
      have hLay₂' : Lay (C.reflect a) [0, a] (reflL a L₂) :=
        (lay_of_layer C hS hno hlay₂).reflect hmr (free_refl a ha)
      have hmem : reflL a L₂ ∈ secondLayers a := (List.mem_filter.1 hcan).1
      exact no_second (mdl (C.reflect a) hS' hno') (V.piece a ha _ hcan)
        (layer_of_lay _ hS' hno' free_card_nil hlt hLay')
        (layer_of_lay _ hS' hno' (free_card a ha)
          (layerEdges_lt half_ok (by decide) (secondLayers_lt a _ hmem)) hLay₂')

/-- No configuration whose label `0` is the start of a hull edge. -/
theorem no_conf (V : HalfVerdicts) (C : Conf 34 17 2) {S : Finset Point} (hS : ∀ q : ℕ, C.P q ∈ S)
    (hno : ¬HasConvexNGon 7 S) {w : ℕ} (hw : w < 34) (hw0 : w ≠ 0)
    (hst : ∀ z, z < 34 → z ≠ 0 → z ≠ w → C.T 0 w z) : False := by
  obtain ⟨L, hL, hlay⟩ := hull_shape (mdl C hS hno) V.top
    (edge_exists (p := half) C 4 (by decide) (by decide) (by decide) (by decide) (fits_half C) hS hno half_ok free_card_nil)
    (edge_next (p := half) C 4 (by decide) (by decide) (by decide) (by decide) (fits_half C) hS hno half_ok free_card_nil)
    (edge_start (p := half) C 4 (by decide) (by decide) (by decide) (by decide) (fits_half C) hS hno half_ok (by decide)
      hw hw0 hst)
  obtain ⟨s, -, L', hL', hm⟩ := canon_shift L hL
  refine no_canon V (C.shift s) (S := S) ?_ hno ((lay_of_layer C hS hno hlay).shift hm) hL'
  intro q
  have := hS (q + s)
  rw [C.shift_P]
  push_cast at this
  exact this

/-! ### From a point set -/

/-- Translation. -/
def trans (c p : Point) : Point := p - c

theorem orient_trans (c x y z : Point) : orient (trans c x) (trans c y) (trans c z) = orient x y z := by
  simp [orient, trans]

theorem hasConvexNGon_trans {n : ℕ} {S : Finset Point} {c : Point} (h : HasConvexNGon n (S.image (trans c))) :
    HasConvexNGon n S := by
  classical
  obtain ⟨U, hU, hcard, hconv⟩ := h
  refine ⟨U.image (trans (-c)), ?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨r, hr, rfl⟩ := Finset.mem_image.mp (hU hq)
    simpa [trans] using hr
  · rw [Finset.card_image_of_injective _ (fun a b h => by simpa [trans] using h), hcard]
  · rw [convexPosition_iff] at hconv ⊢
    intro p hp hmem
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hp
    apply hconv q hq
    have hset : ((U.image (trans (-c)) : Finset Point) : Set Point) \ {trans (-c) q} =
        (fun x => x + c) '' ((U : Set Point) \ {q}) := by
      ext x
      simp only [Finset.coe_image, Set.mem_diff, Set.mem_image, Finset.mem_coe, Set.mem_singleton_iff, trans]
      constructor
      · rintro ⟨⟨y, hy, rfl⟩, hne⟩
        exact ⟨y, ⟨hy, fun h => hne (by rw [h])⟩, by simp⟩
      · rintro ⟨y, ⟨hy, hne⟩, rfl⟩
        refine ⟨⟨y, hy, by simp⟩, ?_⟩
        intro h
        apply hne
        simpa using h
    rw [hset] at hmem
    have hc : (convexHull ℝ) ((fun x : Point => x + c) '' ((U : Set Point) \ {q})) =
        (fun x => x + c) '' convexHull ℝ ((U : Set Point) \ {q}) := by
      have := (AffineMap.image_convexHull ((AffineEquiv.vaddConst ℝ c).toAffineMap) ((U : Set Point) \ {q})).symm
      simpa using this
    rw [hc] at hmem
    obtain ⟨y, hy, hyq⟩ := hmem
    have : y = q := by simpa [trans] using hyq
    rwa [this] at hy

/-- Half-turn symmetric, 34 points, centre not in the set (the statement of `SymReduction.HalfTurn34`). -/
def HalfTurn34 : Prop :=
  ∀ (S : Finset Point) (c : Point), GeneralPosition S → S.card = 34 → c ∉ S →
    Invariant (halfTurn c) S → HasConvexNGon 7 S

/-- **The half-turn theorem modulo the verdicts.** -/
theorem halfTurn34_of_verdicts (V : HalfVerdicts) : HalfTurn34 := by
  classical
  intro S c hgp hcard hc hinv
  by_contra hno
  -- translate the centre to the origin
  set S₁ := S.image (trans c) with hS₁
  have hinj : Function.Injective (trans c) := fun a b h => by simpa [trans] using h
  have hcard₁ : S₁.card = 2 * 17 := by rw [hS₁, Finset.card_image_of_injective _ hinj, hcard]
  have hno₁ : ¬HasConvexNGon 7 S₁ := fun h => hno (hasConvexNGon_trans h)
  have hgp₁ : GeneralPosition S₁ := by
    rw [generalPosition_iff_orient_ne_zero] at hgp ⊢
    intro u hu v hv w hw huv huw hvw
    obtain ⟨u', hu', rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨v', hv', rfl⟩ := Finset.mem_image.mp hv
    obtain ⟨w', hw', rfl⟩ := Finset.mem_image.mp hw
    rw [orient_trans]
    exact hgp u' hu' v' hv' w' hw' (fun h => huv (by rw [h])) (fun h => huw (by rw [h])) (fun h => hvw (by rw [h]))
  have h0 : ∀ p ∈ S₁, p ≠ 0 := by
    intro p hp hp0
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hp
    apply hc
    have : q = c := by simpa [trans, sub_eq_zero] using hp0
    rwa [← this]
  have hneg : ∀ p ∈ S₁, -p ∈ S₁ := by
    intro p hp
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hp
    refine Finset.mem_image.2 ⟨halfTurn c q, hinv q hq, ?_⟩
    ext i
    fin_cases i <;> simp [trans, halfTurn] <;> ring
  have hrot : ∀ p ∈ S₁, rotP (2 * π / (2 : ℕ)) p ∈ S₁ := by
    intro p hp
    have e : rotP (2 * π / (2 : ℕ)) p = -p := by
      have : 2 * π / ((2 : ℕ) : ℝ) = π := by push_cast; ring
      rw [this]
      ext i
      fin_cases i <;> simp [rotP]
    rw [e]
    exact hneg p hp
  have hdir : ∀ p ∈ S₁, ∀ q ∈ S₁, dir p = dir q → p = q := by
    intro p hp q hq hd
    by_contra hpq
    have hgp' := (generalPosition_iff_orient_ne_zero S₁).1 hgp₁
    have hp' := pol_nrm_dir p
    have hq' := pol_nrm_dir q
    rw [← hd] at hq'
    have np := nrm_pos (h0 p hp)
    have nq := nrm_pos (h0 q hq)
    have hbr : br p q = 0 := by
      rw [← hp', ← hq', br_pol, sub_self, sin_zero, mul_zero]
    have h1 : p ≠ -p := by
      intro h
      apply h0 p hp
      have : (2 : ℝ) • p = 0 := by rw [two_smul]; nth_rewrite 2 [h]; exact add_neg_cancel p
      simpa using this
    have h2 : q ≠ -p := by
      intro h
      have e0 : nrm q * cos (dir p) = -(nrm p * cos (dir p)) := by
        have a0 : nrm q * cos (dir p) = q 0 := congrFun hq' 0
        have b0 : nrm p * cos (dir p) = p 0 := congrFun hp' 0
        have c0 : q 0 = -(p 0) := congrFun h 0
        rw [a0, b0, c0]
      have e1 : nrm q * sin (dir p) = -(nrm p * sin (dir p)) := by
        have a0 : nrm q * sin (dir p) = q 1 := congrFun hq' 1
        have b0 : nrm p * sin (dir p) = p 1 := congrFun hp' 1
        have c0 : q 1 = -(p 1) := congrFun h 1
        rw [a0, b0, c0]
      have hs := sin_sq_add_cos_sq (dir p)
      have f0 : (nrm q + nrm p) * cos (dir p) = 0 := by linarith
      have f1 : (nrm q + nrm p) * sin (dir p) = 0 := by linarith
      have hne : nrm q + nrm p ≠ 0 := by linarith
      have g0 := (mul_eq_zero.1 f0).resolve_left hne
      have g1 := (mul_eq_zero.1 f1).resolve_left hne
      rw [g0, g1] at hs
      norm_num at hs
    apply hgp' p hp q hq (-p) (hneg p hp) hpq h1 h2
    rw [orient_eq]
    have e1 : br q (-p) = br p q := by unfold br; simp; ring
    have e2 : br (-p) p = 0 := by unfold br; simp; ring
    rw [e1, e2, hbr]
    ring
  obtain ⟨u, hu, v, hv, huv, hedge⟩ := exists_hull_edge S₁ hgp₁ (by omega)
  obtain ⟨C, hS, hsurj, hC0⟩ := exists_conf (m := 2) (t := 17) (by decide) (by decide) hcard₁ h0 hrot hdir hgp₁ hv
  obtain ⟨w, hw, hwu⟩ := hsurj u hu
  have hC0' : C.P ((0 : ℕ) : ℤ) = v := by simpa using hC0
  refine no_conf V C hS hno₁ (w := w) hw ?_ ?_
  · rintro rfl
    exact huv (by rw [← hwu, hC0'])
  · intro z hz hz0 hzw
    have hzu : C.P z ≠ u := by
      rw [← hwu]
      intro h
      exact hzw (C.P_inj (by decide) hz hw h)
    have hzv : C.P z ≠ v := by
      rw [← hC0']
      intro h
      exact hz0 (C.P_inj (by decide) hz (by decide) h)
    have h := hedge _ (hS z) hzu hzv
    unfold Conf.T
    rw [hC0', hwu]
    have e : orient v u (C.P z) = -orient u v (C.P z) := by unfold orient; ring
    rw [e]
    linarith

end Ang.Geo
