import L13.Composition

open L13 N857Enc
example : CubeVerdicts TextUnsat → RowVerdicts TextUnsat → ES301Rows.N857Bound 41 :=
  L13.n857_of_verdicts (fun _ h ↦ h)
