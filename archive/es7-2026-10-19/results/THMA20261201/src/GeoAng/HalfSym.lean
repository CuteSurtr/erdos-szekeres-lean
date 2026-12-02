import GeoAng.Main
import SymRed.SymmetricReduction

/-!
# The half-turn theorem in the form of the symmetric reduction

`SymRed/SymmetricReduction.lean` is a verbatim copy of `SYMLEAN/SymmetricReduction.lean`.
-/

namespace Ang.Geo
open ErdosSzekeres

/-- The statement proved here is the statement `SymReduction.HalfTurn34`. -/
theorem symHalfTurn34_of_verdicts (V : HalfVerdicts) : SymReduction.HalfTurn34 := halfTurn34_of_verdicts V

/-- **Every centrally symmetric set of at least 33 points in general position contains a convex heptagon** (a set of 33
points has the centre or is not symmetric; the number of points of a symmetric set without the centre is even). -/
theorem halfTurn_heptagon_of_verdicts (V : HalfVerdicts) {S : Finset Point} {c : Point} (hgp : GeneralPosition S)
    (hcard : 33 ≤ S.card) (hinv : SymReduction.Invariant (SymReduction.halfTurn c) S) : HasConvexNGon 7 S :=
  SymReduction.case_halfTurn (symHalfTurn34_of_verdicts V) hgp hcard hinv

end Ang.Geo
