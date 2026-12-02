import Five.RowC4
import GeoAng.Main
import Tri.Texts

/-!
# Theorem A without the fivefold verdict

The statements of `THMA20261201/src/ThmA/Main.lean` with the half-turn and the threefold verdicts only.
-/

namespace Five
open ErdosSzekeres

/-- The verdict hypotheses: the half-turn texts (2,345) and the threefold texts (387). -/
structure Verdicts (d : ℕ) : Prop where
  half : Ang.HalfVerdicts
  three : Tri.TextsOk d

/-- **Theorem A, isometries.** -/
theorem theoremA {d : ℕ} (V : Verdicts d) (S : Finset Point) (g : Point → Point) (hgp : GeneralPosition S) (hcard : 33 ≤ S.card) (hg : SymReduction.IsEucIsometry g) (hne : g ≠ id)
    (hinv : SymReduction.Invariant g S) : HasConvexNGon 7 S :=
  SymReduction.heptagon_of_nontrivial_isometry_3 (Ang.Geo.halfTurn34_of_verdicts V.half) (Tri.Geo.threefold33_of_verdicts (Tri.verdicts_of_texts V.three)) Tri.Geo.fivefold35
    S g hgp hcard hg hne hinv

/-- **Theorem A, affine bijections.** -/
theorem theoremA_affine {d : ℕ} (V : Verdicts d) (S : Finset Point) (g : Point ≃ᵃ[ℝ] Point) (hgp : GeneralPosition S) (hcard : 33 ≤ S.card) (hne : g ≠ AffineEquiv.refl ℝ Point)
    (hinv : SymReduction.Invariant g S) : HasConvexNGon 7 S :=
  SymReduction.heptagon_of_nontrivial_affineEquiv_3 (Ang.Geo.halfTurn34_of_verdicts V.half) (Tri.Geo.threefold33_of_verdicts (Tri.verdicts_of_texts V.three)) Tri.Geo.fivefold35
    S g hgp hcard hne hinv

end Five
