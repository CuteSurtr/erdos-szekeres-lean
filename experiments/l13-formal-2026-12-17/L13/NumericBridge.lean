import L13.Legacy
import L13.ShortResidual
import ErdosSzekeres.LowerBound.Number

/-! Numeric bounds from the archived balanced exclusion and the four certificate families. -/

namespace L13

open N857Enc ErdosSzekeres

theorem short_forces_of_budget69 {accept} (sound : ∀ t, accept t → TextUnsat t)
    (h69 : OmissionBalancedZZsN.ExcludesHoleBudgetZZsN 16 69)
    (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : CubeVerdicts accept) (hr : RowVerdicts accept) : ForcesConvexNGon 300 8 :=
  ShortResidual.forces_300 (balanced_of_budget69 (n66_of_verdicts c r) h69)
    (n857_of_verdicts sound hc hr)

theorem number_of_budget69 {accept} (sound : ∀ t, accept t → TextUnsat t)
    (h69 : OmissionBalancedZZsN.ExcludesHoleBudgetZZsN 16 69)
    (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : CubeVerdicts accept) (hr : RowVerdicts accept) : esNumber 8 ≤ 300 :=
  esNumber_le_of_forces (forces_of_budget69 sound h69 c r hc hr)

theorem short_number_of_budget69 {accept} (sound : ∀ t, accept t → TextUnsat t)
    (h69 : OmissionBalancedZZsN.ExcludesHoleBudgetZZsN 16 69)
    (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : CubeVerdicts accept) (hr : RowVerdicts accept) : esNumber 8 ≤ 300 :=
  esNumber_le_of_forces (short_forces_of_budget69 sound h69 c r hc hr)

end L13
