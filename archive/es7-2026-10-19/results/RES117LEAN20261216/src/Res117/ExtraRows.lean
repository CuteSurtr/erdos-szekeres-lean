import ES301Rows.Residual
import ErdosSzekeres.Omission.BaekGeometry

/-!
# Capacity rows `Lo` (`rhs = 16`) and `F` (`rhs = 19`) for `RES117LEAN20261216`

Proves:
- `lo_row_54`: `ES301Rows.N66Bound 54 → 16 ≤ (Lo \ c.residualOccupied ...).card`
- `f_row_of_n857`: `ES301Rows.N857Bound C → 84 - (C + 22) ≤ (F \ c.residualOccupied ...).card`,
  proved by splitting `F = R5a ⊔ {f_0 = 6}` (`|{f_0 = 5}| ≤ C` from `N857Bound C`, and
  `|{f_0 = 6}| ≤ 22` from `ResidualStates.top_cell_constraint` (`f_0 = 6 ⇒ f_1 = 6` ⇒ no 4-cap)
  + Baek's Lean-checked theorem `ErdosSzekeres.Vendor.ETV.Main.Main.main 5`, giving `N(8, 4, 8) ≤ 22`).
- `f_row_43`: `ES301Rows.N857Bound 43 → 19 ≤ (F \ c.residualOccupied ...).card`.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
  ErdosSzekeres.Omission.Subsets ErdosSzekeres.Omission.SlopePartition
open ES301Rows

namespace Res117

/-! ### Exact supports `Lo` (70 states) and `F` (84 states) on `Fin 154` -/

def loProfile (xs : List ℕ) : Bool := decide (xs.getD 0 0 ≤ 4)
def fProfile (xs : List ℕ) : Bool := decide (5 ≤ xs.getD 0 0)

def Lo : Finset (Fin 154) :=
  Finset.univ.filter (fun i => loProfile (ResidualCatalog.catalog.getD i.val []) = true)

def F : Finset (Fin 154) :=
  Finset.univ.filter (fun i => fProfile (ResidualCatalog.catalog.getD i.val []) = true)

def loIndices : List ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 19, 20, 21, 22, 23, 24, 26,
   27, 28, 29, 30, 31, 32, 35, 36, 37, 38, 39, 40, 41, 42, 46, 47, 48, 49, 50, 51, 52, 57, 58,
   59, 60, 61, 62, 63, 69, 70, 71, 72, 73, 80, 81, 82, 83, 84, 92, 93, 94, 102, 103, 112, 120]

def fIndices : List ℕ :=
  [17, 25, 33, 34, 43, 44, 45, 53, 54, 55, 56, 64, 65, 66, 67, 68, 74, 75, 76, 77, 78, 79, 85,
   86, 87, 88, 89, 90, 91, 95, 96, 97, 98, 99, 100, 101, 104, 105, 106, 107, 108, 109, 110, 111,
   113, 114, 115, 116, 117, 118, 119, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132,
   133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151,
   152, 153]

theorem Lo_eq : ∀ i : Fin 154, i ∈ Lo ↔ i.val ∈ loIndices := by
  unfold Lo; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; decide +kernel

theorem F_eq : ∀ i : Fin 154, i ∈ F ↔ i.val ∈ fIndices := by
  unfold F; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; decide +kernel

theorem Lo_card : Lo.card = 70 := by decide +kernel
theorem F_card : F.card = 84 := by decide +kernel

/-! ### `Lo` row (`rhs = 70 - B` from `N66Bound B`) -/

theorem five_le_res_col0_of_cup {n : ℕ} {cup : ℕ → ℕ → ℕ → Bool}
    (noCap : ¬ (colorConfig cup true).HasNCap 6 (Finset.range n))
    {u v : ℕ} (huv : u < v) (hvn : v < n) (path : EndingPath cup true u v 6) :
    5 ≤ ResidualStates.column n cup v 0 := by
  have r1 := ActualRanks.rank_ge path
  have r2 := ResidualRanks.rank_lt_no_cap n cup u v noCap huv hvn
  unfold ResidualStates.column
  refine Finset.le_sup_of_le (Finset.mem_range.mpr huv) ?_
  simp only [ResidualRanks.labels]
  rw [if_pos (by omega)]
  omega

theorem lo_row {B n : ℕ} (n66 : N66Bound B) (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : NoJunctionOn c.cup (Finset.range n)) :
    70 - B ≤ (Lo \ c.residualOccupied noCap noOct noJunc).card := by
  rw [← Lo_card]
  apply res_row_of_owners_le c noCap noOct noJunc Lo
  let A := Finset.univ.filter (fun v => c.residualOwner noCap noOct noJunc v ∈ Lo)
  have hcol : ∀ {a : ℕ}, a ∈ natSet A → a < n ∧ ResidualStates.column n c.cup a 0 ≤ 4 := by
    intro a ha
    have an := Finset.mem_range.mp (natSet_bounded _ ha)
    have hm := (Finset.mem_filter.mp ((natSet_member _ ⟨a, an⟩).mp ha)).2
    simp only [Lo, Finset.mem_filter, Finset.mem_univ, true_and,
      res_owner_profile c noCap noOct noJunc ⟨a, an⟩, loProfile, decide_eq_true_eq] at hm
    exact ⟨an, by simpa [List.ofFn_succ] using hm⟩
  have hnoCup : ¬ (colorConfig c.cup true).HasNCup 6 (natSet A) := by
    rintro ⟨xs, ⟨cup, len⟩, inside⟩
    obtain ⟨p1, p2, p3, p4, p5, p6, rfl⟩ := six_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cup
    obtain ⟨h12, c123, h23, c234, h34, c345, h45, c456, h56⟩ := cup
    obtain ⟨hp6n, hp6_0⟩ := hcol (inside p6 (by simp))
    have p6cup : EndingPath c.cup true p5 p6 6 :=
      .step (.step (.step (.step (.pair h12) h23 c123) h34 c234) h45 c345) h56 c456
    have h5 := five_le_res_col0_of_cup (fun h => noCap (ListGeometry.hasCap_of_list c h)) h56 hp6n p6cup
    omega
  exact n66 _ (restrict c A)
    (restrict_no_cap c A (res_subset_no_cap c noCap A))
    (restrict_no_cup c A hnoCup)
    (restrict_no_octagon c A noOct)

theorem lo_row_54 {n : ℕ} (n66 : N66Bound 54) (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : NoJunctionOn c.cup (Finset.range n)) :
    16 ≤ (Lo \ c.residualOccupied noCap noOct noJunc).card :=
  lo_row n66 c noCap noOct noJunc

/-! ### `F` row (`rhs = 84 - (C + 22)` from `N857Bound C` and `BaekGeometry.geometric_capacity22`) -/

/-- If `f_0(v) = 6` in a residual configuration, then `f_1(v) = 6` by `top_cell_constraint`,
yielding an earlier `u < v` with an incoming 7-cup at `(u, v)` and `R_cap(u, v) ≤ 4`. -/
theorem f0_eq_six_witness {n : ℕ} (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : NoJunctionOn c.cup (Finset.range n))
    {v : ℕ} (hvn : v < n) (h0 : 6 ≤ ResidualStates.column n c.cup v 0) :
    ∃ u, u < v ∧ ResidualRanks.rank n c.cup false u v ≤ 4 ∧ EndingPath c.cup true u v 7 := by
  have htop := ResidualStates.top_cell_constraint n c.cup
    (fun h => noCap (ListGeometry.hasCap_of_list c h))
    (c.residual_avoids_cup noOct) (ResidualRanks.noJunction_of_lists n c.cup noJunc) v hvn
  have hcol1 : 6 ≤ ResidualStates.column n c.cup v 1 := by omega
  unfold ResidualStates.column at hcol1
  obtain ⟨u, hu, hle⟩ := (Finset.le_sup_iff (show (⊥ : ℕ) < 6 by decide)).mp hcol1
  have huv : u < v := Finset.mem_range.mp hu
  split_ifs at hle with hc
  · simp only [ResidualRanks.labels] at hc hle
    have h7 : EndingPath c.cup true u v 7 :=
      endingPath_drop_first (ActualRanks.rank_attained c.cup true u v huv) (by omega) (by omega)
    exact ⟨u, huv, by omega, h7⟩
  · omega

theorem four_list {xs : List ℕ} (len : xs.length = 4) :
    ∃ p1 p2 p3 p4, xs = [p1, p2, p3, p4] := by
  rcases xs with _ | ⟨p1, _ | ⟨p2, _ | ⟨p3, _ | ⟨p4, _ | ⟨p5, xs⟩⟩⟩⟩⟩ <;> simp at len
  exact ⟨p1, p2, p3, p4, rfl⟩

/-- **`F` row (`rhs = 84 - (C + 22)`)** from `N857Bound C` and Baek's `N(8, 4, 8) ≤ 22`. -/
theorem f_row_of_n857 {C n : ℕ} (n857 : N857Bound C) (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : NoJunctionOn c.cup (Finset.range n)) :
    84 - (C + 22) ≤ (F \ c.residualOccupied noCap noOct noJunc).card := by
  rw [← F_card]
  apply res_row_of_owners_le c noCap noOct noJunc F
  let A := Finset.univ.filter (fun v => c.residualOwner noCap noOct noJunc v ∈ F)
  let A1 := Finset.univ.filter (fun v => c.residualOwner noCap noOct noJunc v ∈ R5a)
  let A2 := A.filter (fun (v : Fin n) => 6 ≤ ResidualStates.column n c.cup v.val 0)
  have hsub : A ⊆ A1 ∪ A2 := by
    intro v hv
    have hm := (Finset.mem_filter.mp hv).2
    have hge5 : 5 ≤ ResidualStates.column n c.cup v 0 := by
      simp only [F, Finset.mem_filter, Finset.mem_univ, true_and,
        res_owner_profile c noCap noOct noJunc v, fProfile, decide_eq_true_eq] at hm
      simpa [List.ofFn_succ] using hm
    by_cases h6 : 6 ≤ ResidualStates.column n c.cup v 0
    · exact Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨hv, h6⟩)
    · apply Finset.mem_union_left
      simp only [A1, R5a, Finset.mem_filter, Finset.mem_univ, true_and,
        res_owner_profile c noCap noOct noJunc v, r5aProfile, decide_eq_true_eq]
      simpa [List.ofFn_succ] using (show ResidualStates.column n c.cup v 0 = 5 by omega)
  have hA1 : A1.card ≤ C := by
    have hr := r5a_row n857 c noCap noOct noJunc
    have hinter : R5a ∩ c.residualOccupied noCap noOct noJunc =
        A1.image (c.residualOwner noCap noOct noJunc) := by
      ext i
      simp only [Finset.mem_inter, Configuration.residualOccupied, A1, Finset.mem_image,
        Finset.mem_filter, Finset.mem_univ, true_and]
      constructor
      · rintro ⟨hi, v, rfl⟩; exact ⟨v, hi, rfl⟩
      · rintro ⟨v, hi, rfl⟩; exact ⟨hi, v, rfl⟩
    have h1 := Finset.card_sdiff_add_card_inter R5a (c.residualOccupied noCap noOct noJunc)
    rw [hinter, Finset.card_image_of_injective _ (c.residualOwner_injective noCap noOct noJunc),
      R5a_card] at h1
    omega
  have hA2 : A2.card ≤ 22 := by
    have hcard_eq : (natSet A2).card = A2.card :=
      Finset.card_image_of_injective A2 Fin.val_injective
    rw [← hcard_eq]
    apply BaekGeometry.geometric_capacity22 c (natSet A2) (natSet_bounded A2) _ noOct
    rintro ⟨xs, ⟨cap, len⟩, inside⟩
    have cupF := (false_cup_iff_cap c.cup xs).mpr cap
    obtain ⟨p1, p2, p3, p4, rfl⟩ := four_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cupF
    obtain ⟨h12, c123, h23, c234, h34⟩ := cupF
    have hp1n := Finset.mem_range.mp (natSet_bounded _ (inside p1 (by simp)))
    have hp2n := Finset.mem_range.mp (natSet_bounded _ (inside p2 (by simp)))
    have hp4n := Finset.mem_range.mp (natSet_bounded _ (inside p4 (by simp)))
    have hp1A2 := (natSet_member A2 ⟨p1, hp1n⟩).mp (inside p1 (by simp))
    have hp1_6 : 6 ≤ ResidualStates.column n c.cup p1 0 := (Finset.mem_filter.mp hp1A2).2
    obtain ⟨u, hup1, hcaple4, p7cup⟩ := f0_eq_six_witness c noCap noOct noJunc hp1n hp1_6
    cases hcol3 : c.cup u p1 p2
    · have p5cap : ResidualRanks.StartingPath n c.cup false u p1 5 :=
        .step (.step (.step (.pair h34 hp4n) h23 c234) h12 c123) hup1 hcol3
      have hge := ResidualRanks.rank_ge p5cap
      omega
    · exact c.residual_avoids_cup noOct p1 p2 hp2n (.step p7cup h12 hcol3)
  have hle := Finset.card_le_card hsub
  have hunion := Finset.card_union_le A1 A2
  change A.card ≤ C + 22
  omega

theorem f_row_43 {n : ℕ} (n857 : N857Bound 43) (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : NoJunctionOn c.cup (Finset.range n)) :
    19 ≤ (F \ c.residualOccupied noCap noOct noJunc).card :=
  f_row_of_n857 n857 c noCap noOct noJunc

end Res117
