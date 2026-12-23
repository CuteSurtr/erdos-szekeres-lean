import L13.Legacy

open L13 N857Enc ErdosSzekeres
example : OmissionBalancedZZsN.ExcludesHoleBudgetZZsN 16 69 →
    N66R15Enc.CubesUnsat105R → N66R15Geo.RowCertsUnsat →
    CubeVerdicts TextUnsat → RowVerdicts TextUnsat → ForcesConvexNGon 299 8 :=
  L13.forces_of_budget69 (fun _ h ↦ h)
