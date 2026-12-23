import L13.Legacy

open L13 N857Enc ErdosSzekeres

example : ∀ c ∈ L13.rows, c.Nodup := L13.rows_nodup
example : ∀ σ, ∃ c ∈ L13.leaves, CubeSat σ c := L13.covers
example : Res117.Base2650Valid := L13.base_valid
example : N66R15Enc.CubesUnsat105R → N66R15Geo.RowCertsUnsat → ES301Rows.N66Bound 54 :=
  L13.n66_of_verdicts
example : CubeVerdicts TextUnsat → RowVerdicts TextUnsat → ES301Rows.N857Bound 42 :=
  L13.n857_of_verdicts (fun _ h ↦ h)
example : OmissionBalancedZZsN.ExcludesHoleBudgetZZsN 16 69 →
    N66R15Enc.CubesUnsat105R → N66R15Geo.RowCertsUnsat →
    CubeVerdicts TextUnsat → RowVerdicts TextUnsat → ForcesConvexNGon 300 8 :=
  L13.forces_of_budget69 (fun _ h ↦ h)

#print axioms L13.rows_length
#print axioms L13.rows_nodup
#print axioms L13.leaves_length
#print axioms L13.covers
#print axioms L13.checkedText_spec
#print axioms L13.cube_unsat_of_print
#print axioms L13.row_unsat_of_print
#print axioms L13.leanLrat_sound
#print axioms L13.n857_of_verdicts
#print axioms L13.base_valid
#print axioms L13.n66_of_verdicts
#print axioms L13.balanced_of_budget69
#print axioms L13.forces_of_budget69
