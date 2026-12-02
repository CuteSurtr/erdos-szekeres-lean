import GeoAng.Main
import GeoTri.Main
import GeoTri.Five
import Tri.Texts
import SymAll.ReductionThreeClasses

/-!
# Theorem A modulo verdicts

Every set of at least 33 points in general position that a Euclidean isometry other than the identity (or an affine
bijection other than the identity) maps into itself contains a convex heptagon.

`SymAll/ReductionThreeClasses.lean` is a verbatim copy of `SYMLEAN/mirror/ReductionThreeClasses.lean` (the reduction to the
classes `HalfTurn34`, `Threefold33`, `Fivefold35`; the mirror classes are proved there without SAT).
-/

namespace ThmA
open ErdosSzekeres

/-- The verdict hypotheses: the half-turn texts, the threefold texts (triangles split up to `d` further layers) and the
fivefold text. -/
structure Verdicts (d : ℕ) : Prop where
  half : Ang.HalfVerdicts
  three : Tri.TextsOk d
  five : HT.TextUnsat (Tri.textT Tri.fiveBound Tri.fiveAll)

theorem halfTurn34 {d : ℕ} (V : Verdicts d) : SymReduction.HalfTurn34 := Ang.Geo.halfTurn34_of_verdicts V.half

theorem threefold33 {d : ℕ} (V : Verdicts d) : SymReduction.Threefold33 :=
  Tri.Geo.threefold33_of_verdicts (Tri.verdicts_of_texts V.three)

theorem fivefold35 {d : ℕ} (V : Verdicts d) : SymReduction.Fivefold35 := Tri.Geo.fivefold35_of_text V.five

/-- **Theorem A, isometries.** -/
theorem theoremA {d : ℕ} (V : Verdicts d) (S : Finset Point) (g : Point → Point) (hgp : GeneralPosition S)
    (hcard : 33 ≤ S.card) (hg : SymReduction.IsEucIsometry g) (hne : g ≠ id) (hinv : SymReduction.Invariant g S) :
    HasConvexNGon 7 S :=
  SymReduction.heptagon_of_nontrivial_isometry_3 (halfTurn34 V) (threefold33 V) (fivefold35 V) S g hgp hcard hg hne hinv

/-- **Theorem A, affine bijections.** -/
theorem theoremA_affine {d : ℕ} (V : Verdicts d) (S : Finset Point) (g : Point ≃ᵃ[ℝ] Point) (hgp : GeneralPosition S)
    (hcard : 33 ≤ S.card) (hne : g ≠ AffineEquiv.refl ℝ Point) (hinv : SymReduction.Invariant g S) : HasConvexNGon 7 S :=
  SymReduction.heptagon_of_nontrivial_affineEquiv_3 (halfTurn34 V) (threefold33 V) (fivefold35 V) S g hgp hcard hne hinv

end ThmA
