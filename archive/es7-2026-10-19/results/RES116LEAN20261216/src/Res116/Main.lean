import Res116.Bridge
import Res116.Root
import N857Geo.Main

/-!
# Headline theorems of `RES116LEAN20261216`

Kernel-checks the entire 521,403-leaf `ResidualBound 116` exclusion tree (`Res116.root` and
`Res116.excludes_2656_zero`, zero residual coupled row SAT verdicts!) and proves:
- `Res116.excludes_2656_zero : Res116.Excludes2656Zero` (unconditional, zero hypotheses)
- `Res116.residual_bound_116 : Res117.Base2650Valid → ES301Rows.N66Bound 54 → ES301Rows.N857Bound 42 → Partition.ResidualBound 116`
- `Res116.forces_300 : Partition.BalancedBound 182 → Res117.Base2650Valid → ES301Rows.N66Bound 54 → ES301Rows.N857Bound 42 → ForcesConvexNGon 300 8`
- `Res116.avoiding_299`
- `Res116.forces_300_of_verdicts`: composes directly with `N857Geo.n857_bound_of_verdicts 13` for any `L = 13` SAT campaign!
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows Res117 N857Enc N857Geo

namespace Res116

/-- **Unconditional arithmetic exclusion (521,403 leaves, zero hypotheses):** no Boolean hole vector
on the 154 residual states with state 0 occupied and at most 37 holes satisfies the 2,650 base rows
plus `Lo(16), Lo*(16), F(20), R5a(14), R5b(14), R5c(14)`. -/
theorem excludes_2656_zero : Excludes2656Zero :=
  excludes_2656_zero_of_root Res116.root

/-- **`Partition.ResidualBound 116`** from `Base2650Valid`, `N66Bound 54`, and `N857Bound 42`.
Zero residual coupled row SAT verdicts, zero `ETV5N` dependency. -/
theorem residual_bound_116 (h2650 : Base2650Valid) (n66 : N66Bound 54) (n857 : N857Bound 42) :
    Partition.ResidualBound 116 :=
  residual_bound_116_of_excludes excludes_2656_zero h2650 n66 n857

/-- **`ES(8) ≤ 300`** from `BalancedBound 182`, `Base2650Valid`, `N66Bound 54`, and `N857Bound 42`. -/
theorem forces_300 (hB : Partition.BalancedBound 182) (h2650 : Base2650Valid)
    (n66 : N66Bound 54) (n857 : N857Bound 42) :
    ForcesConvexNGon 300 8 :=
  Partition.forces_of_population_bounds (by omega) hB (residual_bound_116 h2650 n66 n857)

/-- Every octagon-free general-position point set has at most 299 points, given
`BalancedBound 182`, `Base2650Valid`, `N66Bound 54`, and `N857Bound 42`. -/
theorem avoiding_299 (hB : Partition.BalancedBound 182) (h2650 : Base2650Valid)
    (n66 : N66Bound 54) (n857 : N857Bound 42)
    (S : Finset Point) (gp : GeneralPosition S) (avoid : ¬ HasConvexNGon 8 S) : S.card ≤ 299 :=
  Partition.avoiding_card_le_of_population_bounds (by omega) hB (residual_bound_116 h2650 n66 n857) S gp avoid

/-- **`ES(8) ≤ 300` directly from any `L = 13` (`N(8, 5, 7) ≤ 42`) SAT verdict campaign**
(via `N857Geo.n857_bound_of_verdicts 13`). -/
theorem forces_300_of_verdicts
    (hB : Partition.BalancedBound 182) (h2650 : Base2650Valid) (n66 : N66Bound 54)
    (R : List (List (Fin 56))) (leaves : List Cube)
    (hR_nodup : ∀ T ∈ R, T.Nodup)
    (hcov : ∀ σ : Fin 56 → Bool, ∃ c ∈ leaves, CubeSat σ c)
    (hcubes : CubesUnsat 13 R leaves)
    (hrows : RowsUnsat R) :
    ForcesConvexNGon 300 8 :=
  forces_300 hB h2650 n66 (n857_bound_of_verdicts 13 (by decide) R leaves hR_nodup hcov hcubes hrows)

end Res116
