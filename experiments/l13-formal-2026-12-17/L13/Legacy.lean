import L13.Composition
import Residual32Bridge2650.Rows
import N66R15Geo.Final
import BalancedBudgetsZZsN

/-! Bridge the base catalogue, the level-15 N66 certificates and the budget-69 exclusion. -/

namespace L13

open N857Enc ErdosSzekeres ErdosSzekeres.Omission

theorem base_valid : Res117.Base2650Valid := @OmissionResidual32Bridge2650.all_rows_2650

theorem n66_of_verdicts (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat) :
    ES301Rows.N66Bound 54 :=
  N66R15.n66_bound_54 c r

theorem balanced_of_budget69 (h66 : ES301Rows.N66Bound 54)
    (h69 : OmissionBalancedZZsN.ExcludesHoleBudgetZZsN 16 69) : Partition.BalancedBound 182 :=
  OmissionBalancedZZsN.balanced_bound_of_hole_budget_zzsn (B := 54) (budget := 69)
    (by decide) h66 h69

theorem forces_of_budget69 {accept} (sound : ∀ t, accept t → TextUnsat t)
    (h69 : OmissionBalancedZZsN.ExcludesHoleBudgetZZsN 16 69)
    (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : CubeVerdicts accept) (hr : RowVerdicts accept) : ForcesConvexNGon 300 8 :=
  let h66 := n66_of_verdicts c r
  Res116.forces_300 (balanced_of_budget69 h66 h69) base_valid h66 (n857_of_verdicts sound hc hr)

end L13
