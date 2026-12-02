import GeoTri.Five
import Five.Chain

/-!
# The fivefold theorem without a verdict (RESULTS row C4)
-/

namespace Tri.Geo
open ErdosSzekeres Real HT HT.Geo Ang.Geo
open ErdosSzekeres.Omission EncB

/-- The clauses have no model: the refutation checked by the kernel. -/
theorem no_model (τ : ℕ → Prop) (h1 : τ 1) (hτ : ∀ cl ∈ fiveAll, ∃ x ∈ cl, CodeLitHolds τ x) : False :=
  KRup.refute (B := Five.base) (D := Five.hbase) (σ := fun v => τ (Five.vcAt v)) (fun i hi => Five.form_sound h1 hτ (Five.all_forms i hi)) Five.all_steps Five.last_step

/-- **The fivefold theorem from "the clauses have no model"** (the proof of `fivefold35_of_text`, with the verdict replaced). -/
theorem fivefold35_of_no_model (hV : ∀ τ : ℕ → Prop, τ 1 → (∀ cl ∈ fiveAll, ∃ x ∈ cl, CodeLitHolds τ x) → False) : Fivefold35 := by
  classical
  intro S c hgp hcard hc hinv
  by_contra hno
  set S₁ := S.image (Ang.Geo.trans c) with hS₁
  have hinj : Function.Injective (Ang.Geo.trans c) := fun a b h => by simpa [Ang.Geo.trans] using h
  have hcard₁ : S₁.card = 5 * 7 := by rw [hS₁, Finset.card_image_of_injective _ hinj, hcard]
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
  have hR : ∀ p ∈ S₁, rotJ 5 1 p ∈ S₁ := by
    intro p hp
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hp
    refine Finset.mem_image.2 ⟨rotAbout c (2 * π / 5) q, hinv q hq, ?_⟩
    ext i
    fin_cases i <;> simp [Ang.Geo.trans, rotAbout, rotJ, rotP] <;> ring
  obtain ⟨S₂, hcard₂, hgp₂, h02, hR2, hbr, hno₂⟩ := exists_generic_odd (k := 7) (m := 5) (by decide) (by decide)
    (by decide) hgp₁ h0 hR hno₁
  rw [hcard₁] at hcard₂
  have hrot : ∀ p ∈ S₂, rotP (2 * π / (5 : ℕ)) p ∈ S₂ := by
    intro p hp
    have := hR2 p hp
    unfold rotJ at this
    simpa using this
  have hdir : ∀ p ∈ S₂, ∀ q ∈ S₂, dir p = dir q → p = q := by
    intro p hp q hq hd
    by_contra hpq
    apply hbr p hp q hq hpq
    rw [← pol_nrm_dir p, ← pol_nrm_dir q, br_pol, hd, sub_self, sin_zero, mul_zero]
  obtain ⟨u, hu, v, hv, huv, hedge⟩ := exists_hull_edge S₂ hgp₂ (by omega)
  obtain ⟨C, hS, hsurj, hC0⟩ := exists_conf (m := 5) (t := 7) (by decide) (by decide) hcard₂ h02 hrot hdir hgp₂ hv
  obtain ⟨w, hw, hwu⟩ := hsurj u hu
  have hC0' : C.P ((0 : ℕ) : ℤ) = v := by simpa using hC0
  have hne : ∀ a b : ℕ, a < 35 → b < 35 → a ≠ b → br (C.P a) (C.P b) ≠ 0 := by
    intro a b ha hb hab
    exact hbr _ (hS a) _ (hS b) (fun h => hab (C.P_inj (by decide) ha hb h))
  have F : Fits five35 C := fits_five C hne
  let M : Sem five35 2 := semOf (p := five35) C 2 (by decide) (by decide) (by decide) (by decide) F hS hno₂
  have hst : ∀ z, z < 35 → z ≠ 0 → z ≠ w → C.T 0 w z := by
    intro z hz hz0 hzw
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
  have hw0 : w ≠ 0 := by
    rintro rfl
    exact huv (by rw [← hwu, hC0'])
  refine hV (M.tau []) (tau_one M []) ?_
  intro cl hcl
  rw [fiveAll, List.mem_append, List.mem_append] at hcl
  rcases hcl with (hcl | hcl) | hcl
  · exact base_holds five_ok (by decide) (by decide) (by decide) M [] cl hcl
  · exact edge_holds five_ok (by decide) M []
      (edge_exists (p := five35) C 2 (by decide) (by decide) (by decide) (by decide) F hS hno₂ five_ok five_free)
      (edge_next (p := five35) C 2 (by decide) (by decide) (by decide) (by decide) F hS hno₂ five_ok five_free) cl hcl
  · exact start_holds five_ok (by decide) M
      (edge_start (p := five35) C 2 (by decide) (by decide) (by decide) (by decide) F hS hno₂ five_ok (by decide) hw hw0 hst)
      cl hcl

/-- **Fivefold, 35 points, no hypotheses.** -/
theorem fivefold35 : Fivefold35 := fivefold35_of_no_model no_model

end Tri.Geo
