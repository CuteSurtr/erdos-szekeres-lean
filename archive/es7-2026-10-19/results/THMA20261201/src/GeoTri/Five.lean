import GeoTri.EdgeTri
import GeoTri.PerturbM
import GeoTri.Main
import Tri.Five

/-!
# The fivefold theorem from one verdict, with the same encoder

`fivefold35_of_text : TextUnsat (textT fiveBound fiveAll) → Fivefold35`.
-/

namespace Tri.Geo
open ErdosSzekeres Real HT HT.Geo Ang.Geo
open ErdosSzekeres.Omission EncB

theorem five_ok : ParOk five35 where
  tpos := by decide
  nt := by decide
  knShift := by
    have h : ∀ a < 35, ∀ b < 35, five35.kn ((a + five35.t) % five35.n) ((b + five35.t) % five35.n) = five35.kn a b := by
      decide +kernel
    exact fun a b ha hb => h a ha b hb
  knSwap := by
    have h : ∀ a < 35, ∀ b < 35, a ≠ b → five35.kn b a = (five35.kn a b).map (!·) := by decide +kernel
    exact fun a b ha hb hab => h a ha b hb hab
  knIrrefl := by
    have h : ∀ a < 35, five35.kn a a = some false := by decide +kernel
    exact h
  odd := by
    intro a b ha hb
    change 2 * ((b + 35 - a) % 35) ≠ 35
    omega

/-- A generic configuration fits the fivefold parameters. -/
theorem fits_five (C : Conf 35 7 5) (hne : ∀ a b : ℕ, a < 35 → b < 35 → a ≠ b → br (C.P a) (C.P b) ≠ 0) :
    Fits five35 C := by
  have hθ7 : ∀ q : ℤ, C.θ (q + 7) = C.θ q + 2 * π / 5 := by
    intro q
    have := C.θt q
    push_cast at this
    exact this
  have hθ14 : ∀ q : ℤ, C.θ (q + 14) = C.θ q + 4 * π / 5 := by
    intro q
    rw [show q + 14 = (q + 7) + 7 by ring, hθ7, hθ7]
    ring
  have hθ21 : ∀ q : ℤ, C.θ (q + 21) = C.θ q + 6 * π / 5 := by
    intro q
    rw [show q + 21 = (q + 14) + 7 by ring, hθ7, hθ14]
    ring
  have key : ∀ a b : ℕ, a < b → b < 35 → (b - a ≤ 14 → 0 < br (C.P a) (C.P b)) ∧ (21 ≤ b - a → ¬0 < br (C.P a) (C.P b)) := by
    intro a b hab hb
    refine ⟨fun h => ?_, fun h hpos => ?_⟩
    · refine C.br_pos_of _ _ (by exact_mod_cast hab) ?_
      have : C.θ b ≤ C.θ ((a : ℤ) + 14) := C.mono.monotone (by omega)
      rw [hθ14] at this
      linarith [pi_pos]
    · have hgap := C.gap_lt_pi a b (by push_cast; omega) hpos
      have h1 : C.θ ((a : ℤ) + 21) ≤ C.θ b := C.mono.monotone (by omega)
      rw [hθ21] at h1
      linarith [pi_pos]
  refine ⟨?_, hne⟩
  intro a b v ha hb hk
  change a < 35 at ha
  change b < 35 at hb
  simp only [five35] at hk
  rcases Nat.lt_trichotomy a b with hab | rfl | hab
  · obtain ⟨k1, k2⟩ := key a b hab hb
    have hd : (b + 35 - a) % 35 = b - a := by
      rw [show b + 35 - a = (b - a) + 35 by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
    rw [hd, if_neg (by omega)] at hk
    split at hk
    · rename_i h
      have := Option.some.inj hk
      subst this
      simp [k1 h]
    · split at hk
      · rename_i h
        have := Option.some.inj hk
        subst this
        simpa using k2 h
      · exact absurd hk (by simp)
  · have hd : (a + 35 - a) % 35 = 0 := by rw [show a + 35 - a = 35 by omega]
    rw [hd, if_pos rfl] at hk
    have := Option.some.inj hk
    subst this
    have : br (C.P a) (C.P a) = 0 := by unfold br; ring
    rw [this]
    simp
  · obtain ⟨k1, k2⟩ := key b a hab ha
    have hd : (b + 35 - a) % 35 = 35 - (a - b) := by
      rw [show b + 35 - a = 35 - (a - b) by omega, Nat.mod_eq_of_lt (by omega)]
    rw [hd, if_neg (by omega)] at hk
    have h0 := hne b a hb ha (by omega)
    rw [br_swap]
    split at hk
    · rename_i h
      have := Option.some.inj hk
      subst this
      have := k2 (by omega)
      have hneg : br (C.P b) (C.P a) < 0 := lt_of_le_of_ne (not_lt.1 this) h0
      simp [hneg]
    · split at hk
      · rename_i h
        have := Option.some.inj hk
        subst this
        have := k1 (by omega)
        simpa using this.le
      · exact absurd hk (by simp)

theorem five_free : 3 ≤ (five35.free []).toFinset.card := by decide +kernel

/-- Fivefold symmetric, 35 points, centre not in the set (the statement of `SymReduction.Fivefold35`). -/
def Fivefold35 : Prop :=
  ∀ (S : Finset Point) (c : Point), GeneralPosition S → S.card = 35 → c ∉ S →
    Invariant (rotAbout c (2 * Real.pi / 5)) S → HasConvexNGon 7 S

/-- **The fivefold theorem modulo one verdict.** -/
theorem fivefold35_of_text (hV : TextUnsat (textT fiveBound fiveAll)) : Fivefold35 := by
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
  refine no_model_of_textT hV (M.tau []) (tau_one M []) ?_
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

end Tri.Geo
