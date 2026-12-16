import Res117.Main

/-! Positive control: type-checks the exact headline theorems of `RES117LEAN20261216`. -/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows

example : Res117.Excludes2656Zero := Res117.excludes_2656_zero

example : Res117.Base2650Valid → N66Bound 54 → N857Bound 43 → Partition.ResidualBound 117 :=
  Res117.residual_bound_117

example : Partition.BalancedBound 182 → Res117.Base2650Valid → N66Bound 54 → N857Bound 43 →
    ForcesConvexNGon 301 8 :=
  Res117.forces_301

example : Partition.BalancedBound 182 → Res117.Base2650Valid → N66Bound 54 → N857Bound 43 →
    ∀ S : Finset Point, GeneralPosition S → ¬ HasConvexNGon 8 S → S.card ≤ 300 :=
  Res117.avoiding_300
