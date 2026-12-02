-- written by the reviewer of 30 Nov 2026 (an AI model, not a person); kept as received except for this line
import GeoTri.Five
import SymRed.SymmetricReduction
/-! Reviewer's file: the RESULTS wording of row C4 (any rotation of order 5, at least 32 points) from the new fivefold text only. -/
open ErdosSzekeres ErdosSzekeres.SymReduction Function

theorem rowC4 (h : HT.TextUnsat (Tri.textT Tri.fiveBound Tri.fiveAll)) {S : Finset Point} {c w : ℂ} (hgp : GeneralPosition S)
    (hcard : 32 ≤ S.card) (hprim : IsPrimitiveRoot w 5) (hinvw : Invariant (crot c w) S) : HasConvexNGon 7 S := by
  have h5 : Fivefold35 := Tri.Geo.fivefold35_of_text h
  have hw : w ^ 5 = 1 := hprim.pow_eq_one
  have hw1 : w ≠ 1 := hprim.ne_one (by norm_num)
  have hlow : S.card - 1 ≤ (S.erase (ofC c)).card := Finset.pred_card_le_card_erase
  obtain ⟨hdvd, hsel⟩ := rot_erase_facts Nat.prime_five hw hw1 hinvw
  obtain ⟨T, hTS, hcT, hTinv, hTcard⟩ := hsel 7 (by omega)
  obtain ⟨e, -, he⟩ := hprim.eq_pow_of_pow_eq_one isPrimitiveRoot_rot5.pow_eq_one
  have hTinv' : Invariant (rotAbout (ofC c) (2 * Real.pi / 5)) T := by
    rw [rotAbout_eq_crot, toC_ofC, ← he, ← crot_iterate]
    exact hTinv.iterate e
  exact (h5 T (ofC c) (hgp.mono hTS) (by omega) hcT hTinv').mono hTS
#print axioms rowC4
