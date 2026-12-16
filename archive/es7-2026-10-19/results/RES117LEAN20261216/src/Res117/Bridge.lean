import Res117.Cat
import Res117.ExtraRows
import CompactChecker.Path
import CompactChecker.Bridge311Res
import ErdosSzekeres.Omission.Partition
import ZeroState

/-!
# Bridge from `fcatRes117` exclusion tree to `Partition.ResidualBound 117`

Imports only `CompactChecker.Bridge311Res` (`Residual32Bridge2650.Catalog`) and `ZeroState`
(avoiding the 42-minute legacy `ResidualCoverCutsV2` compile). Proves:
- `Res117.excludes_2656_zero`: unconditional kernel-checked arithmetic exclusion of all 208,118
  leaves at budget 36 over the 2,650 base residual rows (`OmissionResidual32Bridge2650.support2650`/
  `demand2650`) plus the 6 elementary capacity rows `Lo(16), Lo*(16), F(19), R5a(13), R5b(13), R5c(13)`.
- `Res117.residual_bound_117_of_root`: from `Base2650Valid` (definitionally the exact type of the
  repository's already Lean-checked `OmissionResidual32Bridge2650.all_rows_2650`), `N66Bound 54`,
  `N857Bound 43`, and `Res117.root`, proves `Partition.ResidualBound 117`.
-/

open scoped BigOperators
open ErdosSzekeres ErdosSzekeres.Omission CompactChecker
open OmissionResidual32Bridge2650 ES301Rows

namespace Res117

set_option maxRecDepth 100000

/-- Indicator of unoccupied residual states (definitionally identical to `OmissionResidual32Transfer.holesOf`). -/
def holesOf (occupied : Finset (Fin 154)) (i : Fin 154) : ℕ :=
  if i ∈ occupied then 0 else 1

theorem holesOf_boolean (occupied : Finset (Fin 154)) (i : Fin 154) :
    holesOf occupied i ≤ 1 := by
  unfold holesOf; split_ifs <;> omega

theorem holesOf_sum (occupied support : Finset (Fin 154)) :
    (∑ i ∈ support, holesOf occupied i) = (support \ occupied).card := by
  simp [holesOf, Finset.sum_ite, Finset.filter_notMem_eq_sdiff]

theorem holes_sum_add_population {n : ℕ} (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : Subsets.NoJunctionOn c.cup (Finset.range n)) :
    (∑ i : Fin 154, holesOf (c.residualOccupied noCap noOct noJunc) i) + n = 154 := by
  have h1 := holesOf_sum (c.residualOccupied noCap noOct noJunc) Finset.univ
  have h2 := Finset.card_sdiff_add_card_inter (Finset.univ : Finset (Fin 154))
    (c.residualOccupied noCap noOct noJunc)
  have hcard : (c.residualOccupied noCap noOct noJunc).card = n := by
    unfold Configuration.residualOccupied
    rw [Finset.card_image_of_injective _ (c.residualOwner_injective noCap noOct noJunc),
      Finset.card_univ, Fintype.card_fin]
  simp only [Finset.univ_inter, Finset.card_univ, Fintype.card_fin] at h2
  omega

/-- Exact type of the repository's Lean-checked `OmissionResidual32Bridge2650.all_rows_2650`. -/
def Base2650Valid : Prop :=
  ∀ {n : ℕ} (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : Subsets.NoJunctionOn c.cup (Finset.range n))
    (r : Fin 2650),
    demand2650 r ≤ ∑ i ∈ support2650 r, holesOf (c.residualOccupied noCap noOct noJunc) i

/-- Pure arithmetic statement proved by the 208,118-leaf kernel-checked tree `Res117.root`. -/
def Excludes2656Zero : Prop :=
  ¬ ∃ holes : Fin 154 → ℕ, (∀ i, holes i ≤ 1) ∧ holes 0 = 0 ∧
    (∀ r : Fin 2650, demand2650 r ≤ ∑ i ∈ support2650 r, holes i) ∧
    16 ≤ ∑ i ∈ Lo, holes i ∧
    16 ≤ ∑ i ∈ LoStar, holes i ∧
    19 ≤ ∑ i ∈ F, holes i ∧
    13 ≤ ∑ i ∈ R5a, holes i ∧
    13 ≤ ∑ i ∈ R5b, holes i ∧
    13 ≤ ∑ i ∈ R5c, holes i ∧
    (∑ i, holes i) ≤ 36

noncomputable def baseAgree (cat : FCat) : Bool :=
  (List.range 2650).all fun r =>
    decide ((cat.get r).1 = (fcat2650.get r).1) && decide ((cat.get r).2.1 = (fcat2650.get r).2.1)

theorem base_of_agree {cat : FCat} (h : baseAgree cat = true) (r : Fin 2650) :
    (cat.get r.val).1 = (fcat2650.get r.val).1 ∧ (cat.get r.val).2.1 = (fcat2650.get r.val).2.1 := by
  have := List.all_eq_true.mp h r.val (List.mem_range.mpr r.isLt)
  simpa [Bool.and_eq_true, decide_eq_true_eq] using this

theorem fsupp_of_list {cat : FCat} {k : ℕ} {s : List ℕ} {S : Finset (Fin 154)}
    (hl : (cat.get k).1 = s) (hS : ∀ i : Fin 154, i ∈ S ↔ i.val ∈ s) : fsupp cat 154 k = S := by
  ext i
  simp only [fsupp, Finset.mem_filter, Finset.mem_univ, true_and, hl, hS]

theorem base_agree : baseAgree fcatRes117 = true := by decide +kernel

theorem row2650_supp : (fcatRes117.get 2650).1 = loIndices := by decide +kernel
theorem row2650_dem  : fcatRes117.dem 2650 = 16 := by decide +kernel
theorem row2651_supp : (fcatRes117.get 2651).1 = loStarIndices := by decide +kernel
theorem row2651_dem  : fcatRes117.dem 2651 = 16 := by decide +kernel
theorem row2652_supp : (fcatRes117.get 2652).1 = fIndices := by decide +kernel
theorem row2652_dem  : fcatRes117.dem 2652 = 19 := by decide +kernel
theorem row2653_supp : (fcatRes117.get 2653).1 = r5aIndices := by decide +kernel
theorem row2653_dem  : fcatRes117.dem 2653 = 13 := by decide +kernel
theorem row2654_supp : (fcatRes117.get 2654).1 = r5bIndices := by decide +kernel
theorem row2654_dem  : fcatRes117.dem 2654 = 13 := by decide +kernel
theorem row2655_supp : (fcatRes117.get 2655).1 = r5cIndices := by decide +kernel
theorem row2655_dem  : fcatRes117.dem 2655 = 13 := by decide +kernel

/-- Adapter turning `Res117.root` (`FFeas fcatRes117`) into `Excludes2656Zero`. -/
theorem excludes_2656_zero_of_root
    (hroot : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(0, 2)]) holes) :
    Excludes2656Zero := by
  rintro ⟨holes, hbool, h0, hbase, hLo, hLoS, hF, h5a, h5b, h5c, hbud⟩
  apply hroot
  refine ⟨holes, hbool, ?_, hbud, ?_, ?_⟩
  · intro r
    by_cases hlt : r.val < 2650
    · let r0 : Fin 2650 := ⟨r.val, hlt⟩
      have hag := base_of_agree base_agree r0
      have hsup : fsupp fcatRes117 154 r.val = support2650 r0 := by
        have e : fsupp fcatRes117 154 r.val = fsupp fcat2650 154 r.val := by
          unfold fsupp; rw [hag.1]
        rw [e]
        exact Bridge311Res.res_support r0
      have hdem : fcatRes117.dem r.val = demand2650 r0 := by
        show (fcatRes117.get r.val).2.1 = _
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

/-- **`Partition.ResidualBound 117`** from `Excludes2656Zero`, `Base2650Valid`, `N66Bound 54`, and `N857Bound 43`. -/
theorem residual_bound_117_of_excludes
    (hex : Excludes2656Zero) (h2650 : Base2650Valid)
    (n66 : N66Bound 54) (n857 : N857Bound 43) :
    Partition.ResidualBound 117 := by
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
  · rw [holesOf_sum]; exact f_row_43 n857 c noCap noOct noJunc
  · rw [holesOf_sum]; exact r5a_row n857 c noCap noOct noJunc
  · rw [holesOf_sum]; exact r5b_row n857 c noCap noOct noJunc
  · rw [holesOf_sum]; exact r5c_row n857 c noCap noOct noJunc

end Res117
