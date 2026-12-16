import Res116.Cat
import Res117.Bridge

/-!
# Bridge from `fcatRes116` exclusion tree to `Partition.ResidualBound 116`

Reuses `Res117.Bridge` (`holesOf`, `Base2650Valid`, `baseAgree`, `fsupp_of_list`), `Res117.ExtraRows`
(`lo_row_54`, `f_row_of_n857`), and `ES301Rows.Residual` (`loStar_row`, `r5a_row`, `r5b_row`, `r5c_row`).
Proves:
- `Res116.excludes_2656_zero_of_root`: unconditional 521,403-leaf exclusion at budget 37 over the 2,650 base
  residual rows plus `Lo(16), Lo*(16), F(20), R5a(14), R5b(14), R5c(14)`.
- `Res116.residual_bound_116_of_excludes`: from `Excludes2656Zero`, `Base2650Valid`, `N66Bound 54`, and
  `N857Bound 42`, proves `Partition.ResidualBound 116` (zero residual coupled rows, zero `ETV5N`!).
-/

open scoped BigOperators
open ErdosSzekeres ErdosSzekeres.Omission CompactChecker
open OmissionResidual32Bridge2650 ES301Rows Res117

namespace Res116

set_option maxRecDepth 100000

/-- Pure arithmetic statement proved by the 521,403-leaf kernel-checked tree `Res116.root`. -/
def Excludes2656Zero : Prop :=
  ¬ ∃ holes : Fin 154 → ℕ, (∀ i, holes i ≤ 1) ∧ holes 0 = 0 ∧
    (∀ r : Fin 2650, demand2650 r ≤ ∑ i ∈ support2650 r, holes i) ∧
    16 ≤ ∑ i ∈ Lo, holes i ∧
    16 ≤ ∑ i ∈ LoStar, holes i ∧
    20 ≤ ∑ i ∈ F, holes i ∧
    14 ≤ ∑ i ∈ R5a, holes i ∧
    14 ≤ ∑ i ∈ R5b, holes i ∧
    14 ≤ ∑ i ∈ R5c, holes i ∧
    (∑ i, holes i) ≤ 37

theorem base_agree : baseAgree fcatRes116 = true := by decide +kernel

theorem row2650_supp : (fcatRes116.get 2650).1 = loIndices := by decide +kernel
theorem row2650_dem  : fcatRes116.dem 2650 = 16 := by decide +kernel
theorem row2651_supp : (fcatRes116.get 2651).1 = loStarIndices := by decide +kernel
theorem row2651_dem  : fcatRes116.dem 2651 = 16 := by decide +kernel
theorem row2652_supp : (fcatRes116.get 2652).1 = fIndices := by decide +kernel
theorem row2652_dem  : fcatRes116.dem 2652 = 20 := by decide +kernel
theorem row2653_supp : (fcatRes116.get 2653).1 = r5aIndices := by decide +kernel
theorem row2653_dem  : fcatRes116.dem 2653 = 14 := by decide +kernel
theorem row2654_supp : (fcatRes116.get 2654).1 = r5bIndices := by decide +kernel
theorem row2654_dem  : fcatRes116.dem 2654 = 14 := by decide +kernel
theorem row2655_supp : (fcatRes116.get 2655).1 = r5cIndices := by decide +kernel
theorem row2655_dem  : fcatRes116.dem 2655 = 14 := by decide +kernel

theorem f_row_42 {n : ℕ} (n857 : N857Bound 42) (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : Subsets.NoJunctionOn c.cup (Finset.range n)) :
    20 ≤ (F \ c.residualOccupied noCap noOct noJunc).card :=
  f_row_of_n857 n857 c noCap noOct noJunc

/-- Adapter turning `Res116.root` (`FFeas fcatRes116`) into `Excludes2656Zero`. -/
theorem excludes_2656_zero_of_root
    (hroot : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes116 2656 154 37 (pmask (zerosF 154) [(0, 2)]) holes) :
    Excludes2656Zero := by
  rintro ⟨holes, hbool, h0, hbase, hLo, hLoS, hF, h5a, h5b, h5c, hbud⟩
  apply hroot
  refine ⟨holes, hbool, ?_, hbud, ?_, ?_⟩
  · intro r
    by_cases hlt : r.val < 2650
    · let r0 : Fin 2650 := ⟨r.val, hlt⟩
      have hag := base_of_agree base_agree r0
      have hsup : fsupp fcatRes116 154 r.val = support2650 r0 := by
        have e : fsupp fcatRes116 154 r.val = fsupp fcat2650 154 r.val := by
          unfold fsupp; rw [hag.1]
        rw [e]
        exact Bridge311Res.res_support r0
      have hdem : fcatRes116.dem r.val = demand2650 r0 := by
        show (fcatRes116.get r.val).2.1 = _
        rw [hag.2]
        exact Bridge311Res.res_demand r0
      rw [hsup, hdem]
      exact hbase r0
    · have hcases : r.val = 2650 ∨ r.val = 2651 ∨ r.val = 2652 ∨ r.val = 2653 ∨ r.val = 2654 ∨ r.val = 2655 := by
        omega
      rcases hcases with h | h | h | h | h | h
      · rw [h, row2650_dem, fsupp_of_list row2650_supp Lo_eq]; exact hLo
      · rw [h, row2651_dem, fsupp_of_list row2651_supp LoStar_eq]; exact hLoS
      · rw [h, row2652_dem, fsupp_of_list row2652_supp F_eq]; exact hF
      · rw [h, row2653_dem, fsupp_of_list row2653_supp R5a_eq]; exact h5a
      · rw [h, row2654_dem, fsupp_of_list row2654_supp R5b_eq]; exact h5b
      · rw [h, row2655_dem, fsupp_of_list row2655_supp R5c_eq]; exact h5c
  · intro i hi
    have := mem_mset_zero_occupied 1 i hi
    omega
  · intro i hi
    rcases mem_mset_zero_occupied 2 i hi with ⟨hi0, _⟩ | h20
    · have : i = 0 := Fin.ext hi0
      subst this; exact h0
    · omega

/-- **`Partition.ResidualBound 116`** from `Excludes2656Zero`, `Base2650Valid`, `N66Bound 54`, and `N857Bound 42`. -/
theorem residual_bound_116_of_excludes
    (hex : Excludes2656Zero) (h2650 : Base2650Valid)
    (n66 : N66Bound 54) (n857 : N857Bound 42) :
    Partition.ResidualBound 116 := by
  intro n c noCap noOct noJunc
  by_contra hgt
  have hpos : 0 < n := by omega
  have hsum := holes_sum_add_population c noCap noOct noJunc
  have hzero := OmissionResidualZeroState.zero_mem_residualOccupied c noCap noOct noJunc hpos
  let h := holesOf (c.residualOccupied noCap noOct noJunc)
  apply hex
  refine ⟨h, holesOf_boolean _, by simp only [h, holesOf, if_pos hzero],
    h2650 c noCap noOct noJunc,
    ?_, ?_, ?_, ?_, ?_, ?_, by dsimp only [h]; omega⟩
  · rw [holesOf_sum]; exact lo_row_54 n66 c noCap noOct noJunc
  · rw [holesOf_sum]; exact loStar_row n66 c noCap noOct noJunc
  · rw [holesOf_sum]; exact f_row_42 n857 c noCap noOct noJunc
  · rw [holesOf_sum]; exact r5a_row n857 c noCap noOct noJunc
  · rw [holesOf_sum]; exact r5b_row n857 c noCap noOct noJunc
  · rw [holesOf_sum]; exact r5c_row n857 c noCap noOct noJunc

end Res116
