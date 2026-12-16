import Res117.Bridge
import Res117.Root
import ES301Rows.Main

/-!
# Headline theorems of `RES117LEAN20261216`

Kernel-checks the entire 208,118-leaf `ResidualBound 117` exclusion tree (`Res117.root` and
`Res117.excludes_2656_zero`, zero residual coupled row SAT verdicts!) and proves:
- `Res117.excludes_2656_zero : Res117.Excludes2656Zero` (unconditional, zero hypotheses)
- `Res117.residual_bound_117 : Res117.Base2650Valid → ES301Rows.N66Bound 54 → ES301Rows.N857Bound 43 → Partition.ResidualBound 117`
- `Res117.forces_301 : Partition.BalancedBound 182 → Res117.Base2650Valid → ES301Rows.N66Bound 54 → ES301Rows.N857Bound 43 → ForcesConvexNGon 301 8`
- `Res117.avoiding_300 : Partition.BalancedBound 182 → Res117.Base2650Valid → ES301Rows.N66Bound 54 → ES301Rows.N857Bound 43 → ∀ S, GeneralPosition S → ¬HasConvexNGon 8 S → S.card ≤ 300`
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows

namespace Res117

/-- **Unconditional arithmetic exclusion (208,118 leaves, zero hypotheses):** no Boolean hole vector
on the 154 residual states with state 0 occupied and at most 36 holes satisfies the 2,650 base rows
plus `Lo(16), Lo*(16), F(19), R5a(13), R5b(13), R5c(13)`. -/
theorem excludes_2656_zero : Excludes2656Zero :=
  excludes_2656_zero_of_root Res117.root

/-- **`Partition.ResidualBound 117`** from `Base2650Valid` (discharged by the repository's Lean-checked
`OmissionResidual32Bridge2650.all_rows_2650`), `N66Bound 54`, and `N857Bound 43`. Zero residual
coupled row SAT verdicts. -/
theorem residual_bound_117 (h2650 : Base2650Valid) (n66 : N66Bound 54) (n857 : N857Bound 43) :
    Partition.ResidualBound 117 :=
  residual_bound_117_of_excludes excludes_2656_zero h2650 n66 n857

/-- **`ES(8) ≤ 301`** from `BalancedBound 182`, `Base2650Valid`, `N66Bound 54`, and `N857Bound 43`. -/
theorem forces_301 (hB : Partition.BalancedBound 182) (h2650 : Base2650Valid)
    (n66 : N66Bound 54) (n857 : N857Bound 43) :
    ForcesConvexNGon 301 8 :=
  composition_301 hB (residual_bound_117 h2650 n66 n857)

/-- Every octagon-free general-position point set has at most 300 points, given
`BalancedBound 182`, `Base2650Valid`, `N66Bound 54`, and `N857Bound 43`. -/
theorem avoiding_300 (hB : Partition.BalancedBound 182) (h2650 : Base2650Valid)
    (n66 : N66Bound 54) (n857 : N857Bound 43)
    (S : Finset Point) (gp : GeneralPosition S) (avoid : ¬ HasConvexNGon 8 S) : S.card ≤ 300 :=
  ES301Rows.avoiding_300 hB (residual_bound_117 h2650 n66 n857) S gp avoid

end Res117
