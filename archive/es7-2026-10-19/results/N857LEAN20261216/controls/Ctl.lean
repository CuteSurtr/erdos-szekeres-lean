import N857Geo.Main

/-!
# Positive control (`Ctl`): exact type-pinning of all headline theorems of `N857LEAN20261216`
-/

open ErdosSzekeres ErdosSzekeres.Omission N857Enc N857Geo

example : N857Enc.CubesUnsat96 → N857Enc.RowsUnsat2364 → ES301Rows.N857Bound 43 :=
  N857Geo.n857_bound_43

example : Partition.BalancedBound 182 → Res117.Base2650Valid → ES301Rows.N66Bound 54 →
    N857Enc.CubesUnsat96 → N857Enc.RowsUnsat2364 → ForcesConvexNGon 301 8 :=
  N857Geo.forces_301_of_verdicts

example : Partition.BalancedBound 182 → Res117.Base2650Valid → ES301Rows.N66Bound 54 →
    N857Enc.CubesUnsat96 → N857Enc.RowsUnsat2364 →
    ∀ S : Finset Point, GeneralPosition S → ¬ HasConvexNGon 8 S → S.card ≤ 300 :=
  N857Geo.avoiding_300_of_verdicts
