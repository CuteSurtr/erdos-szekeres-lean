import Geo4.Main4
import Four.Chain

/-!
# The fourfold heptagon theorem without a SAT verdict (RESULTS row C5)

`N(4-fold) = 28`: every set of at least 29 points in general position that is invariant under a rotation of order 4
about some point contains a convex 7-gon. Sharp: `LeanLB.fourfold28` gives a 28-point fourfold set with no convex
7-gon.

Replaces the SAT verdict hypothesis of `FORMAL20261122/fourfold` (`EncB.Cut4.fourfold_heptagon_of_text`) by a
kernel-checked RUP refutation (`KRup4.refute` on `Four.Chain`) of `EncB 4 7 8 + cuts`. No hypotheses, no SAT
verdict, no trust items E1–E6; standard axioms only (`propext`, `Classical.choice`, `Quot.sound`).
-/

namespace Four
open ErdosSzekeres ErdosSzekeres.LayerLemma EncB EncB.Cut4 EncB.Geo

/-- No `Model 4 7 8` satisfies all valid cuts (`C.ok = true`): kernel-checked RUP refutation. -/
theorem no_model (M : Model 4 7 8)
    (hcut : ∀ C : Cut, C.ok = true → ∃ x ∈ C.clause, CodeLitHolds M.τc x) : False :=
  KRup4.refute (bb := bb) (bmask := bmask) (db := db) (dmask := dmask)
    (σ := fun v => M.τc (vcAt v))
    (fun i hi => form_sound M hcut (all_forms i hi))
    all_steps last_step

/-- **Fourfold, 32 points, centre not in the set, no hypotheses.** -/
theorem fourfold32 : Fourfold32 := by
  intro T c hgp hc hinv hcard
  by_contra hno
  obtain ⟨⟨L⟩⟩ : Nonempty (Nonempty (PolarLabelling 4 8 T c)) := ⟨by
    exact labelling_of_counterexample (m := 4) (K := 7) (t := 8) numerals4.2.1 numerals4.2.2.1 numerals4.2.2.2.2.1 hgp
      hc (invariant_cast_four hinv) hno (hcard.trans numerals4.2.2.2.2.2)⟩
  have hM : (modelOfLabelling (m := 4) (K := 7) (t := 8) numerals4.1 numerals4.2.2.1 numerals4.2.2.2.1
      numerals4.2.2.2.2.1 hgp hc (invariant_cast_four hinv) hno L).chi = L.chi := rfl
  exact no_model (modelOfLabelling (m := 4) (K := 7) (t := 8) numerals4.1 numerals4.2.2.1 numerals4.2.2.2.1
      numerals4.2.2.2.2.1 hgp hc (invariant_cast_four hinv) hno L)
    (fun C hC => cut_clause_holds hgp hc L _ hM hC)

/-- **RESULTS row C5 (unconditional, no SAT verdict):** every set of at least 29 points in general position that is
invariant under the rotation by `π/2` about some point contains a convex 7-gon. -/
theorem fourfold_heptagon (S : Finset Point) (c : Point) (hgp : GeneralPosition S)
    (hinv : Invariant (rotAbout c (2 * Real.pi / 4)) S) (hcard : 29 ≤ S.card) : HasConvexNGon 7 S :=
  EncB.Cut4.fourfold_heptagon fourfold32 S c hgp hinv hcard

/-- **RESULTS row C5 for any rotation of order 4 (`j = 1` or `j = 3`), unconditional.** -/
theorem fourfold_heptagon_order4 (S : Finset Point) (c : Point) (hgp : GeneralPosition S) (j : ℕ)
    (hj : j = 1 ∨ j = 3) (hinv : Invariant (rotAbout c (2 * Real.pi * j / 4)) S) (hcard : 29 ≤ S.card) :
    HasConvexNGon 7 S :=
  fourfold_heptagon S c hgp (invariant_fourth_of_order4 hj hinv) hcard

end Four
