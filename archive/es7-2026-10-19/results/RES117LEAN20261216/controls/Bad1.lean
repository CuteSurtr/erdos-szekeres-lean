import Res117.Main

/-! Negative control 1 (must fail): `ResidualBound 116` cannot be proved by `residual_bound_117`. -/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows

example : Res117.Base2650Valid → N66Bound 54 → N857Bound 43 → Partition.ResidualBound 116 :=
  Res117.residual_bound_117
