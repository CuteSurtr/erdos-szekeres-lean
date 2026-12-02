import GeoTri.SymTri
import GeoTri.Perturb
import GeoAng.Main

/-!
# The threefold theorem modulo verdicts

`threefold33_of_verdicts : TriVerdicts deep d → Threefold33` (the statement `SymReduction.Threefold33`; see `GeoTri/SymLink.lean`).
-/

namespace Tri.Geo
open ErdosSzekeres Real HT.Geo Ang.Geo
open ErdosSzekeres.Omission EncB

theorem free_card {U : List ℕ} (h : 3 ≤ (tri33.free U).length) : 3 ≤ (tri33.free U).toFinset.card := by
  rw [List.toFinset_card_of_nodup]
  · exact h
  · unfold Par.free
    apply List.Nodup.filter
    unfold rng
    exact List.nodup_range' (step := 1) (by decide)

theorem free_len_nil : 3 ≤ (tri33.free []).length := by decide +kernel

theorem free_len_hull : ∀ L ∈ canonHull, 3 ≤ (tri33.free L).length := by decide +kernel

section
variable (C : Conf 33 11 3) (hne : ∀ a b : ℕ, a < 33 → b < 33 → a ≠ b → br (C.P a) (C.P b) ≠ 0)
  {S : Finset Point} (hS : ∀ q : ℕ, C.P q ∈ S) (hno : ¬HasConvexNGon 7 S)

/-- The model of a configuration. -/
noncomputable def mdl : Sem tri33 3 :=
  semOf (p := tri33) C 3 (by decide) (by decide) (by decide) (by decide) (fits_tri C hne) hS hno

theorem mdl_exists {U : List ℕ} (h3 : 3 ≤ (tri33.free U).length) : ∃ x y, (mdl C hne hS hno).Edge U x y :=
  edge_exists (p := tri33) C 3 (by decide) (by decide) (by decide) (by decide) (fits_tri C hne) hS hno tri_ok (free_card h3)

theorem mdl_next {U : List ℕ} (h3 : 3 ≤ (tri33.free U).length) (w x : ℕ) (hE : (mdl C hne hS hno).Edge U w x) :
    ∃ y, (mdl C hne hS hno).Edge U x y :=
  edge_next (p := tri33) C 3 (by decide) (by decide) (by decide) (by decide) (fits_tri C hne) hS hno tri_ok (free_card h3)
    w x hE

theorem lay_of_layer {U L : List ℕ} (h : (mdl C hne hS hno).Layer U L) : Lay C U L := by
  intro e he
  obtain ⟨h1, h2, h3, -, h4⟩ := h e he
  have l1 : e.1 < 33 := (mem_free.1 h1).1
  have l2 : e.2 < 33 := (mem_free.1 h2).1
  refine ⟨by rw [Nat.mod_eq_of_lt l1]; exact h1, by rw [Nat.mod_eq_of_lt l2]; exact h2, ?_, ?_⟩
  · rw [Nat.mod_eq_of_lt l1, Nat.mod_eq_of_lt l2]
    exact h3
  · intro z hz hz1 hz2
    rw [Nat.mod_eq_of_lt l1] at hz1
    rw [Nat.mod_eq_of_lt l2] at hz2
    exact h4 z hz hz1 hz2

theorem layer_of_lay {U L : List ℕ} (h3 : 3 ≤ (tri33.free U).length)
    (hlt : ∀ e ∈ tri33.layerEdges L, e.1 < 33 ∧ e.2 < 33) (h : Lay C U L) : (mdl C hne hS hno).Layer U L := by
  intro e he
  obtain ⟨hx, hy, hxy, hT⟩ := h e he
  obtain ⟨l1, l2⟩ := hlt e he
  rw [Nat.mod_eq_of_lt l1] at hx hxy hT
  rw [Nat.mod_eq_of_lt l2] at hy hxy hT
  exact edge_of_support (p := tri33) C (by decide) tri_ok (free_card h3) hx hy hxy hT

theorem layers_append (M : Sem tri33 3) (L : List ℕ) : ∀ (Ls : List (List ℕ)) (U : List ℕ), M.Layers U Ls →
    M.Layer (U ++ Ls.flatten) L → M.Layers U (Ls ++ [L])
  | [], U, _, h => by
    refine ⟨?_, trivial⟩
    simpa using h
  | K :: Ls, U, h, h' => by
    refine ⟨h.1, layers_append M L Ls (U ++ K) h.2 ?_⟩
    simpa using h'

/-- Refuted lists of layers. -/
theorem no_need {deep : List (List ℕ) → Bool} : ∀ (d : ℕ) (Ls : List (List ℕ)), Need deep d Ls →
    (mdl C hne hS hno).Layers [] Ls → False
  | 0, Ls, h, hL => no_node (mdl C hne hS hno) h hL
  | d + 1, Ls, h, hL => by
    unfold Need at h
    split at h
    · rename_i hdeep
      rw [Bool.and_eq_true, decide_eq_true_eq] at hdeep
      obtain ⟨L, hmem, hlay⟩ := next_shape (mdl C hne hS hno) h.1 hL (mdl_exists C hne hS hno hdeep.2)
        (mdl_next C hne hS hno hdeep.2)
      refine no_need d (Ls ++ [L]) (h.2 L hmem) (layers_append _ L Ls [] hL ?_)
      simpa using hlay
    · exact no_node (mdl C hne hS hno) h hL

end

/-- No configuration with a canonical hull shape. -/
theorem no_canon {deep : List (List ℕ) → Bool} {d : ℕ} (V : TriVerdicts deep d) (C : Conf 33 11 3)
    (hne : ∀ a b : ℕ, a < 33 → b < 33 → a ≠ b → br (C.P a) (C.P b) ≠ 0) {S : Finset Point} (hS : ∀ q : ℕ, C.P q ∈ S)
    (hno : ¬HasConvexNGon 7 S) {L : List ℕ} (hLay : Lay C [] L) (hc : L ∈ canonHull) : False := by
  classical
  have hlt := layerEdges_lt tri_ok (by decide) (canonHull_lt L hc)
  have hL := layer_of_lay C hne hS hno free_len_nil hlt hLay
  have hflat : ([L] : List (List ℕ)).flatten = L := by simp
  have hfree := free_len_hull L hc
  obtain ⟨L₂, hL₂, hlay₂⟩ := next_shape (Ls := [L]) (mdl C hne hS hno) (V.cover L hc) ⟨hL, trivial⟩
    (by rw [hflat]; exact mdl_exists C hne hS hno hfree) (by rw [hflat]; exact mdl_next C hne hS hno hfree)
  rw [hflat] at hL₂ hlay₂
  rcases canon_refl L hc L₂ hL₂ with hcan | ⟨hcan, hmr⟩
  · exact no_need C hne hS hno d [L, L₂] (V.second L hc L₂ hcan) ⟨hL, by simpa using hlay₂, trivial⟩
  · -- reflect
    set a := axis L with ha
    have hS' : ∀ q : ℕ, (C.reflect a).P q ∈ S.image Suk.reflectY := by
      intro q
      rw [← (C.reflect a).P_mod, C.reflect_P a (q % 33) (Nat.mod_lt _ (by decide)).le]
      exact Finset.mem_image.2 ⟨_, hS (a + 33 - q % 33), rfl⟩
    have hno' : ¬HasConvexNGon 7 (S.image Suk.reflectY) := fun h => hno (Suk.hasConvexNGon_of_reflectY h)
    have hne' : ∀ x y : ℕ, x < 33 → y < 33 → x ≠ y → br ((C.reflect a).P x) ((C.reflect a).P y) ≠ 0 := by
      intro x y hx hy hxy
      rw [C.reflect_P a x hx.le, C.reflect_P a y hy.le]
      have e : br ![C.P ((a + 33 - x : ℕ) : ℤ) 0, -C.P ((a + 33 - x : ℕ) : ℤ) 1]
          ![C.P ((a + 33 - y : ℕ) : ℤ) 0, -C.P ((a + 33 - y : ℕ) : ℤ) 1] =
          -br (C.P ((a + 33 - x : ℕ) : ℤ)) (C.P ((a + 33 - y : ℕ) : ℤ)) := by
        unfold br
        simp
        ring
      rw [e, neg_ne_zero, ← C.P_mod, ← C.P_mod (a + 33 - y)]
      exact hne _ _ (Nat.mod_lt _ (by decide)) (Nat.mod_lt _ (by decide)) (by omega)
    have hLay' : Lay (C.reflect a) [] L := hLay.reflect (hull_refl L hc) (free_refl_nil L hc)
    have hLay₂' : Lay (C.reflect a) L (reflL a L₂) := (lay_of_layer C hne hS hno hlay₂).reflect hmr (free_refl L hc)
    have hmem : reflL a L₂ ∈ layersOf L := (List.mem_filter.1 hcan).1
    refine no_need (C.reflect a) hne' hS' hno' d [L, reflL a L₂] (V.second L hc _ hcan)
      ⟨layer_of_lay _ hne' hS' hno' free_len_nil hlt hLay', ?_, trivial⟩
    have := layer_of_lay _ hne' hS' hno' hfree (layerEdges_lt tri_ok (by decide) (layersOf_lt hmem)) hLay₂'
    simpa using this

/-- No configuration whose label `0` is the start of a hull edge. -/
theorem no_conf {deep : List (List ℕ) → Bool} {d : ℕ} (V : TriVerdicts deep d) (C : Conf 33 11 3)
    (hne : ∀ a b : ℕ, a < 33 → b < 33 → a ≠ b → br (C.P a) (C.P b) ≠ 0) {S : Finset Point} (hS : ∀ q : ℕ, C.P q ∈ S)
    (hno : ¬HasConvexNGon 7 S) {w : ℕ} (hw : w < 33) (hw0 : w ≠ 0)
    (hst : ∀ z, z < 33 → z ≠ 0 → z ≠ w → C.T 0 w z) : False := by
  obtain ⟨L, hL, hlay⟩ := hull_shape (mdl C hne hS hno) V.top (mdl_exists C hne hS hno free_len_nil)
    (mdl_next C hne hS hno free_len_nil)
    (edge_start (p := tri33) C 3 (by decide) (by decide) (by decide) (by decide) (fits_tri C hne) hS hno tri_ok (by decide)
      hw hw0 hst)
  obtain ⟨s, -, L', hL', hm⟩ := canon_shift L hL
  refine no_canon V (C.shift s) ?_ (S := S) ?_ hno ((lay_of_layer C hne hS hno hlay).shift hm) hL'
  · intro a b ha hb hab
    rw [C.shift_P, C.shift_P]
    have e : ∀ q : ℕ, C.P ((q : ℤ) + s) = C.P ((q + s) % 33 : ℕ) := by
      intro q
      rw [C.P_mod]
      push_cast
      rfl
    rw [e, e]
    exact hne _ _ (Nat.mod_lt _ (by decide)) (Nat.mod_lt _ (by decide)) (by omega)
  · intro q
    have := hS (q + s)
    rw [C.shift_P]
    push_cast at this
    exact this

/-- Rotation about `c` by the angle `θ`, in coordinates (as in `SymReduction`). -/
noncomputable def rotAbout (c : Point) (θ : ℝ) (p : Point) : Point :=
  ![c 0 + Real.cos θ * (p 0 - c 0) - Real.sin θ * (p 1 - c 1),
    c 1 + Real.sin θ * (p 0 - c 0) + Real.cos θ * (p 1 - c 1)]

/-- Threefold symmetric, 33 points, centre not in the set (the statement of `SymReduction.Threefold33`). -/
def Threefold33 : Prop :=
  ∀ (S : Finset Point) (c : Point), GeneralPosition S → S.card = 33 → c ∉ S →
    Invariant (rotAbout c (2 * Real.pi / 3)) S → HasConvexNGon 7 S

/-- **The threefold theorem modulo the verdicts.** -/
theorem threefold33_of_verdicts {deep : List (List ℕ) → Bool} {d : ℕ} (V : TriVerdicts deep d) :
    Threefold33 := by
  classical
  intro S c hgp hcard hc hinv
  by_contra hno
  -- translate the centre to the origin
  set S₁ := S.image (Ang.Geo.trans c) with hS₁
  have hinj : Function.Injective (Ang.Geo.trans c) := fun a b h => by simpa [Ang.Geo.trans] using h
  have hcard₁ : S₁.card = 3 * 11 := by rw [hS₁, Finset.card_image_of_injective _ hinj, hcard]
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
    have : q = c := by simpa [Ang.Geo.trans, sub_eq_zero] using hp0
    rwa [← this]
  have hR : ∀ p ∈ S₁, R3 p ∈ S₁ := by
    intro p hp
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hp
    refine Finset.mem_image.2 ⟨rotAbout c (2 * π / 3) q, hinv q hq, ?_⟩
    ext i
    fin_cases i <;> simp [Ang.Geo.trans, rotAbout, R3, rotP] <;> ring
  -- a generic perturbation
  obtain ⟨S₂, hcard₂, hgp₂, h02, hR2, hbr, hno₂⟩ := exists_generic (k := 7) (by decide) hgp₁ h0 hR hno₁
  rw [hcard₁] at hcard₂
  have hrot : ∀ p ∈ S₂, rotP (2 * π / (3 : ℕ)) p ∈ S₂ := by
    intro p hp
    have := hR2 p hp
    unfold R3 at this
    push_cast
    exact this
  have hdir : ∀ p ∈ S₂, ∀ q ∈ S₂, dir p = dir q → p = q := by
    intro p hp q hq hd
    by_contra hpq
    apply hbr p hp q hq hpq
    rw [← pol_nrm_dir p, ← pol_nrm_dir q, br_pol, hd, sub_self, sin_zero, mul_zero]
  obtain ⟨u, hu, v, hv, huv, hedge⟩ := exists_hull_edge S₂ hgp₂ (by omega)
  obtain ⟨C, hS, hsurj, hC0⟩ := exists_conf (m := 3) (t := 11) (by decide) (by decide) hcard₂ h02 hrot hdir hgp₂ hv
  obtain ⟨w, hw, hwu⟩ := hsurj u hu
  have hC0' : C.P ((0 : ℕ) : ℤ) = v := by simpa using hC0
  have hne : ∀ a b : ℕ, a < 33 → b < 33 → a ≠ b → br (C.P a) (C.P b) ≠ 0 := by
    intro a b ha hb hab
    exact hbr _ (hS a) _ (hS b) (fun h => hab (C.P_inj (by decide) ha hb h))
  refine no_conf V C hne hS hno₂ (w := w) hw ?_ ?_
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

end Tri.Geo
