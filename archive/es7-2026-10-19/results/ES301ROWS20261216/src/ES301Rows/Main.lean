import ES301Rows.Residual
import ES301Rows.Balanced
import ErdosSzekeres.Omission.PopulationBounds

/-!
# Headline theorems for `ES301ROWS20261216`

Unconditional Lean-checked geometric soundness of all 10 new elementary omission rows discovered for
`ES(8) < 302` (standard axioms `[propext, Classical.choice, Quot.sound]`, zero SAT verdicts):
- Residual catalog (`Fin 154`): `loStar_row`, `r5a_row`, `r5b_row`, `r5c_row` (and specializations at
  `N66Bound 54` / `N857Bound 43`: `loStar_row_54`, `r5a_row_43`, `r5b_row_43`, `r5c_row_43`).
- Balanced catalog (`Fin 252`): `w1_row`, `w2_row`, `f1_row`, `f2_row`, `f3_row`, `f4_row` (and
  specializations at `N857Bound 43`), plus the exact 4-way partition `univ_partition_ZZsW1W2`.
- Global composition for `ES(8) ≤ 301`: `composition_301` and `avoiding_300`.
-/

open ErdosSzekeres ErdosSzekeres.Omission

namespace ES301Rows

/-! ### Specializations at `N(8, 6, 6) ≤ 54` and `N(8, 5, 7) ≤ 43` -/

theorem loStar_row_54 {n : ℕ} (n66 : N66Bound 54) (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : Subsets.NoJunctionOn c.cup (Finset.range n)) :
    16 ≤ (LoStar \ c.residualOccupied noCap noOct noJunc).card :=
  loStar_row n66 c noCap noOct noJunc

theorem r5a_row_43 {n : ℕ} (n857 : N857Bound 43) (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : Subsets.NoJunctionOn c.cup (Finset.range n)) :
    13 ≤ (R5a \ c.residualOccupied noCap noOct noJunc).card :=
  r5a_row n857 c noCap noOct noJunc

theorem r5b_row_43 {n : ℕ} (n857 : N857Bound 43) (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : Subsets.NoJunctionOn c.cup (Finset.range n)) :
    13 ≤ (R5b \ c.residualOccupied noCap noOct noJunc).card :=
  r5b_row n857 c noCap noOct noJunc

theorem r5c_row_43 {n : ℕ} (n857 : N857Bound 43) (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : Subsets.NoJunctionOn c.cup (Finset.range n)) :
    13 ≤ (R5c \ c.residualOccupied noCap noOct noJunc).card :=
  r5c_row n857 c noCap noOct noJunc

theorem w1_row_43 {n : ℕ} (n857 : N857Bound 43) (c : Configuration n)
    (noCap : ¬ c.HasCap 7) (noCup : ¬ c.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    13 ≤ (W1 \ c.occupied noCap noCup).card :=
  w1_row n857 c noCap noCup noOct

theorem w2_row_43 {n : ℕ} (n857 : N857Bound 43) (c : Configuration n)
    (noCap : ¬ c.HasCap 7) (noCup : ¬ c.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    13 ≤ (W2 \ c.occupied noCap noCup).card :=
  w2_row n857 c noCap noCup noOct

theorem f1_row_43 {n : ℕ} (n857 : N857Bound 43) (c : Configuration n)
    (noCap : ¬ c.HasCap 7) (noCup : ¬ c.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    13 ≤ (F1 \ c.occupied noCap noCup).card :=
  f1_row n857 c noCap noCup noOct

theorem f2_row_43 {n : ℕ} (n857 : N857Bound 43) (c : Configuration n)
    (noCap : ¬ c.HasCap 7) (noCup : ¬ c.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    13 ≤ (F2 \ c.occupied noCap noCup).card :=
  f2_row n857 c noCap noCup noOct

theorem f3_row_43 {n : ℕ} (n857 : N857Bound 43) (c : Configuration n)
    (noCap : ¬ c.HasCap 7) (noCup : ¬ c.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    13 ≤ (F3 \ c.occupied noCap noCup).card :=
  f3_row n857 c noCap noCup noOct

theorem f4_row_43 {n : ℕ} (n857 : N857Bound 43) (c : Configuration n)
    (noCap : ¬ c.HasCap 7) (noCup : ¬ c.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    13 ≤ (F4 \ c.occupied noCap noCup).card :=
  f4_row n857 c noCap noCup noOct

/-! ### Global composition for `ES(8) ≤ 301` (`182 + 117 + 2 = 301`) -/

/-- **`ES(8) ≤ 301`** from `BalancedBound 182` and `ResidualBound 117`. -/
theorem composition_301 (hB : Partition.BalancedBound 182)
    (hR : Partition.ResidualBound 117) : ForcesConvexNGon 301 8 :=
  Partition.forces_of_population_bounds (by omega) hB hR

/-- Every octagon-free general-position point set has at most 300 points, given
`BalancedBound 182` and `ResidualBound 117`. -/
theorem avoiding_300 (hB : Partition.BalancedBound 182)
    (hR : Partition.ResidualBound 117) (S : Finset Point) (gp : GeneralPosition S)
    (avoid : ¬ HasConvexNGon 8 S) : S.card ≤ 300 :=
  Partition.avoiding_card_le_of_population_bounds (by omega) hB hR S gp avoid

end ES301Rows
