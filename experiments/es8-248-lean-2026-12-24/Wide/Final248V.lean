import Wide.Final248
import Five.Frame

/-!
# ES(8) ≤ 248 from solver verdicts

Inputs: the four label formulas, the verdicts behind N(8;6,6) ≤ 54 and N(8;5,7) ≤ 42, the 272 texts of B5 (`B5Text.B5Verdicts`) and the five texts of
`Five.lockSum_five`: the lock points of a set and of its mirror image are together at most five.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 N857Enc TwoCase.Typed

namespace TwoCase.Wide

/-- The hypotheses are the four label formulas, the verdicts behind 54 and 42, the 272 texts of B5 and the five texts on lock points:
every external input is a named verdict. -/
theorem forces_248_of_verdicts (V : OneLetter.LabelVerdicts) {accept} (sound : ∀ t, accept t → TextUnsat t)
    (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : L13.CubeVerdicts accept) (hr : L13.RowVerdicts accept)
    (b5 : B5Text.B5Verdicts)
    (l5 : TextUnsat LockPts.lockText) (ll : TextUnsat SixPts.ll.text) (ml : TextUnsat SixPts.ml.text)
    (l4m2 : TextUnsat Five.l4m2) (l3m3 : TextUnsat Five.l3m3) : ForcesConvexNGon 248 8 :=
  forces_248_of_lockSum V sound c r hc hr b5 (Five.lockSum_five l5 ll ml l4m2 l3m3)

theorem esNumber_eight_le_248_of_verdicts (V : OneLetter.LabelVerdicts) {accept} (sound : ∀ t, accept t → TextUnsat t)
    (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : L13.CubeVerdicts accept) (hr : L13.RowVerdicts accept)
    (b5 : B5Text.B5Verdicts)
    (l5 : TextUnsat LockPts.lockText) (ll : TextUnsat SixPts.ll.text) (ml : TextUnsat SixPts.ml.text)
    (l4m2 : TextUnsat Five.l4m2) (l3m3 : TextUnsat Five.l3m3) : esNumber 8 ≤ 248 :=
  esNumber_le_of_forces (forces_248_of_verdicts V sound c r hc hr b5 l5 ll ml l4m2 l3m3)

end TwoCase.Wide

#print axioms TwoCase.Wide.forces_248_of_verdicts
#print axioms TwoCase.Wide.esNumber_eight_le_248_of_verdicts
