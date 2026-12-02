import GeoAng.Edges

/-!
# The edge facts of the model
-/

namespace Ang.Geo
open ErdosSzekeres Real HT.Geo
open ErdosSzekeres.Omission EncB

section Sem
variable {p : Par} (C : Conf p.n p.t p.m) (s : ℕ) (hm : 2 ≤ p.m) (hs : 2 ≤ s) (hK : 5 ≤ p.K) (hsK : p.K ≤ p.m * s)
  (F : Fits p C) {S : Finset Point} (hS : ∀ q : ℕ, C.P q ∈ S) (hno : ¬HasConvexNGon p.K S) (hp : ParOk p)

include F hm in
/-- Supported pairs are edges. -/
theorem edge_of_support (hp : ParOk p) {U : List ℕ} (h3 : 3 ≤ (p.free U).toFinset.card) {x y : ℕ} (hx : x ∈ p.free U)
    (hy : y ∈ p.free U) (hxy : x ≠ y) (h : ∀ z ∈ p.free U, z ≠ x → z ≠ y → C.T x y z) :
    x ∈ p.free U ∧ y ∈ p.free U ∧ p.pos x y = true ∧ ∀ z ∈ p.free U, z ≠ x → z ≠ y → C.T x y z := by
  classical
  refine ⟨hx, hy, ?_, h⟩
  rw [F.pos x y (mem_free.1 hx).1 (mem_free.1 hy).1]
  obtain ⟨z₀, hz₀⟩ : ((p.free U).toFinset \ {x, y}).Nonempty := by
    rw [← Finset.card_pos]
    have h1 := Finset.le_card_sdiff {x, y} (p.free U).toFinset
    have h2 : ({x, y} : Finset ℕ).card ≤ 2 := Finset.card_le_two
    omega
  rw [Finset.mem_sdiff, List.mem_toFinset, Finset.mem_insert, Finset.mem_singleton, not_or] at hz₀
  refine C.pos_of_support hm (p.free U).toFinset (fun z hz => (mem_free.1 (List.mem_toFinset.1 hz)).1) ?_
    (List.mem_toFinset.2 hz₀.1) hz₀.2.1 hz₀.2.2 (fun z hz => h z (List.mem_toFinset.1 hz))
  intro z hz
  rw [List.mem_toFinset] at hz ⊢
  exact (free_shift hp (mem_free.1 hz).1).2 hz

include hp in
theorem edge_exists {U : List ℕ} (h3 : 3 ≤ (p.free U).toFinset.card) :
    ∃ x y, (semOf C s hm hs hK hsK F hS hno).Edge U x y := by
  classical
  have hlt : ∀ z ∈ p.free U, z < p.n := fun z hz => (mem_free.1 hz).1
  have hn3 : 3 ≤ p.n := by
    have : (p.free U).toFinset.card ≤ (Finset.range p.n).card :=
      Finset.card_le_card fun z hz => Finset.mem_range.2 (hlt z (List.mem_toFinset.1 hz))
    rw [Finset.card_range] at this
    omega
  set A := (p.free U).toFinset.image (fun z : ℕ => C.P z) with hA
  have hinj : Set.InjOn (fun z : ℕ => C.P z) ((p.free U).toFinset : Set ℕ) := by
    intro a ha b hb he
    exact C.P_inj hn3 (hlt a (List.mem_toFinset.1 ha)) (hlt b (List.mem_toFinset.1 hb)) he
  have hcard : A.card = (p.free U).toFinset.card := Finset.card_image_of_injOn hinj
  have hgp : GeneralPosition A := by
    rw [generalPosition_iff_orient_ne_zero]
    intro u hu v hv w hw huv huw hvw
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hv
    obtain ⟨d, hd, rfl⟩ := Finset.mem_image.mp hw
    exact C.gp' (hlt a (List.mem_toFinset.1 ha)) (hlt b (List.mem_toFinset.1 hb)) (hlt d (List.mem_toFinset.1 hd))
      (fun h => huv (by rw [h])) (fun h => huw (by rw [h])) (fun h => hvw (by rw [h]))
  obtain ⟨u, hu, v, hv, huv, hedge⟩ := exists_hull_edge A hgp (by omega)
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hu
  obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hv
  rw [List.mem_toFinset] at ha hb
  have hab : a ≠ b := fun h => huv (by rw [h])
  refine ⟨b, a, edge_of_support C hm F hp h3 hb ha (Ne.symm hab) ?_⟩
  intro z hz hzb hza
  have h := hedge (C.P z) (Finset.mem_image_of_mem _ (List.mem_toFinset.2 hz))
    (fun he => hza (C.P_inj hn3 (hlt z hz) (hlt a ha) he)) (fun he => hzb (C.P_inj hn3 (hlt z hz) (hlt b hb) he))
  have e : orient (C.P b) (C.P a) (C.P z) = -orient (C.P a) (C.P b) (C.P z) := by unfold orient; ring
  change 0 < orient (C.P b) (C.P a) (C.P z)
  rw [e]
  linarith

include hp in
theorem edge_next {U : List ℕ} (h3 : 3 ≤ (p.free U).toFinset.card) (w x : ℕ)
    (hE : (semOf C s hm hs hK hsK F hS hno).Edge U w x) : ∃ y, (semOf C s hm hs hK hsK F hS hno).Edge U x y := by
  classical
  obtain ⟨hw, hx, hpos, hT⟩ := hE
  have hlt : ∀ z ∈ p.free U, z < p.n := fun z hz => (mem_free.1 hz).1
  have hn3 : 3 ≤ p.n := by
    have : (p.free U).toFinset.card ≤ (Finset.range p.n).card :=
      Finset.card_le_card fun z hz => Finset.mem_range.2 (hlt z (List.mem_toFinset.1 hz))
    rw [Finset.card_range] at this
    omega
  have hwx : w ≠ x := by
    rintro rfl
    rw [hp.posIrrefl w (hlt w hw)] at hpos
    exact absurd hpos (by simp)
  set A := ((p.free U).toFinset.erase x).image (fun z : ℕ => C.P z) with hA
  have hPwx : C.P w ≠ C.P x := fun he => hwx (C.P_inj hn3 (hlt w hw) (hlt x hx) he)
  obtain ⟨d, hd⟩ := exists_direction A (C.P w) (C.P x) hPwx (by
    intro z hz hzw
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hz
    rw [Finset.mem_erase, List.mem_toFinset] at ha
    exact hT a ha.2 (fun he => hzw (by rw [he])) ha.1)
  have hAne : A.Nonempty := ⟨C.P w, Finset.mem_image_of_mem _ (Finset.mem_erase.2 ⟨hwx, List.mem_toFinset.2 hw⟩)⟩
  obtain ⟨y, hy, hmin⟩ := exists_next A hAne (C.P x) d hd (by
    intro u hu v hv huv
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hv
    rw [Finset.mem_erase, List.mem_toFinset] at ha hb
    exact C.gp' (hlt x hx) (hlt a ha.2) (hlt b hb.2) (Ne.symm ha.1) (Ne.symm hb.1) (fun h => huv (by rw [h])))
  obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hy
  rw [Finset.mem_erase, List.mem_toFinset] at hb
  refine ⟨b, edge_of_support C hm F hp h3 hx hb.2 (Ne.symm hb.1) ?_⟩
  intro z hz hzx hzb
  exact hmin (C.P z) (Finset.mem_image_of_mem _ (Finset.mem_erase.2 ⟨hzx, List.mem_toFinset.2 hz⟩))
    (fun he => hzb (C.P_inj hn3 (hlt z hz) (hlt b hb.2) he))

/-- The start edge from a supporting pair `0, w`. -/
theorem edge_start (hp : ParOk p) (h3 : 3 ≤ p.n) {w : ℕ} (hw : w < p.n) (hw0 : w ≠ 0)
    (h : ∀ z, z < p.n → z ≠ 0 → z ≠ w → C.T 0 w z) : ∃ w, (semOf C s hm hs hK hsK F hS hno).Edge [] 0 w := by
  classical
  have hfree : ∀ z, z ∈ p.free [] ↔ z < p.n := by
    intro z
    rw [mem_free]
    simp
  have hcard : (p.free []).toFinset = Finset.range p.n := by
    ext z
    rw [List.mem_toFinset, hfree, Finset.mem_range]
  refine ⟨w, edge_of_support C hm F hp (by rw [hcard, Finset.card_range]; exact h3) ((hfree 0).2 (by omega))
    ((hfree w).2 hw) (Ne.symm hw0) ?_⟩
  intro z hz hz0 hzw
  exact h z ((hfree z).1 hz) hz0 hzw

end Sem
end Ang.Geo
