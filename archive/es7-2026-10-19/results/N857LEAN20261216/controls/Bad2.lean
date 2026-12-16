import N857Geo.Main

/-!
# Negative control (`Bad2`): must fail — `forces_301_of_verdicts` does NOT prove `ForcesConvexNGon 300 8`
-/

open ErdosSzekeres ErdosSzekeres.Omission

example : Partition.BalancedBound 182 → Res117.Base2650Valid → ES301Rows.N66Bound 54 →
    N857Enc.CubesUnsat96 → N857Enc.RowsUnsat2364 → ForcesConvexNGon 300 8 :=
  N857Geo.forces_301_of_verdicts
