import Res117.Main

/-! Negative control 2 (must fail): `ForcesConvexNGon 300 8` cannot be proved by `forces_301`. -/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows

example : Partition.BalancedBound 182 → Res117.Base2650Valid → N66Bound 54 → N857Bound 43 →
    ForcesConvexNGon 300 8 :=
  Res117.forces_301
