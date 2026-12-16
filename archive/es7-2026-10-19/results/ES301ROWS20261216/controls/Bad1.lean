import ES301Rows.Main

/-! Negative control 1 (must fail): `BalancedBound 182` + `ResidualBound 117` cannot yield `ForcesConvexNGon 300 8`. -/

open ErdosSzekeres ErdosSzekeres.Omission

example : Partition.BalancedBound 182 → Partition.ResidualBound 117 → ForcesConvexNGon 300 8 :=
  ES301Rows.composition_301
