import Wide.A248Check
import B5Text.Five
import TwoCase.Bridge
import ES8H3.Verdicts287

/-!
# ES(8) ≤ 248 from solver verdicts and `LockSum 5`

Inputs: the four label formulas, the verdicts behind N(8;6,6) ≤ 54 and N(8;5,7) ≤ 42, the 272 texts of B5 (`B5Text.B5Verdicts`) and `LockSum 5`: the lock points of a set
and of its mirror image are together at most five. `LockSum 5` is a hypothesis here, not a verdict.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 N857Enc TwoCase.Typed

namespace TwoCase.Wide

/-- **Main theorem.** The hypotheses are the window caps, the two capacities 54 and 42, `B5Cap` and `LockSum 5`. -/
theorem forces_248 (h2 : WindowCap 2 12) (h3 : WindowCap 3 16) (h4 : WindowCap 4 19) (h5 : WindowCap 5 21)
    (h6 : WindowCap 6 22) (h66 : N66Bound 54) (h857 : N857Bound 42) (hB5 : B5Cap) (hL : LockSum 5) : ForcesConvexNGon 248 8 :=
  forces_of_asymmetric_bound (A248.asymmetric ⟨fun k a b => by
    obtain rfl | rfl | rfl | rfl | rfl : k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 := by omega
    exacts [h2, h3, h4, h5, h6], h66, h857⟩ hB5 hL)

/-- The hypotheses are the four label formulas, the verdicts behind 54 and 42, the 272 texts of B5 and `LockSum 5`:
every external input but `LockSum 5` is a named verdict. -/
theorem forces_248_of_lockSum (V : OneLetter.LabelVerdicts) {accept} (sound : ∀ t, accept t → TextUnsat t)
    (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : L13.CubeVerdicts accept) (hr : L13.RowVerdicts accept)
    (b5 : B5Text.B5Verdicts)
    (hL : LockSum 5) : ForcesConvexNGon 248 8 :=
  forces_248 (windowCap_cap V (k := 2) (by omega)) (windowCap_cap V (k := 3) (by omega))
    (windowCap_cap V (k := 4) (by omega)) (windowCap_cap V (k := 5) (by omega)) (windowCap_22 (by omega))
    (N66R15.n66_bound_54 c r)
    (N857Geo.n857_bound_of_verdicts 13 (by decide) L13.rows L13.leaves L13.rows_nodup L13.covers
      (L13.cubes_of_verdicts sound hc) (L13.rows_of_verdicts sound hr))
    (B5Text.b5Cap_of_verdicts (windowCap_cap V (k := 2) (by omega)) (windowCap_cap V (k := 3) (by omega)) b5)
    hL

theorem esNumber_eight_le_248_of_lockSum (V : OneLetter.LabelVerdicts) {accept} (sound : ∀ t, accept t → TextUnsat t)
    (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : L13.CubeVerdicts accept) (hr : L13.RowVerdicts accept)
    (b5 : B5Text.B5Verdicts)
    (hL : LockSum 5) : esNumber 8 ≤ 248 :=
  esNumber_le_of_forces (forces_248_of_lockSum V sound c r hc hr b5 hL)

end TwoCase.Wide

#print axioms TwoCase.Wide.A248.asymmetric
#print axioms TwoCase.Wide.forces_248
#print axioms TwoCase.Wide.forces_248_of_lockSum
#print axioms TwoCase.Wide.esNumber_eight_le_248_of_lockSum
