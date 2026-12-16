import ES301Rows.Defs
import ErdosSzekeres.Omission.ResidualCycleGeometry
import ErdosSzekeres.Omission.SlopePartition

/-!
# Four new elementary omission rows on the 154-state Residual catalog (`ES301ROWS20261216`)

Proves soundness of the four new elementary residual omission rows (matching `build_residual_b36.py`
on `ResidualCatalog.catalog` / `source-2650.json.gz`):
- `LoStar = {f_0 ≤ 5 ∧ f_3 ≥ 1}` (70 states): `N66Bound B → 70 - B ≤ (LoStar \ c.residualOccupied ...).card`
- `R5a    = {f_0 = 5}`           (56 states): `N857Bound C → 56 - C ≤ (R5a \ c.residualOccupied ...).card`
- `R5b    = {f_0 ≤ 5 ∧ f_3 = 0}` (56 states): `N857Bound C → 56 - C ≤ (R5b \ c.residualOccupied ...).card`
- `R5c    = {f_0 ≥ 5 ∧ f_3 ≥ 1}` (56 states): `N857Bound C → 56 - C ≤ (R5c \ c.residualOccupied ...).card`
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
  ErdosSzekeres.Omission.Subsets ErdosSzekeres.Omission.SlopePartition

namespace ES301Rows

/-! ### Exact supports on `Fin 154` -/

def loStarProfile (xs : List ℕ) : Bool := decide (xs.getD 0 0 ≤ 5) && decide (1 ≤ xs.getD 3 0)
def r5aProfile (xs : List ℕ) : Bool := decide (xs.getD 0 0 = 5)
def r5bProfile (xs : List ℕ) : Bool := decide (xs.getD 0 0 ≤ 5) && decide (xs.getD 3 0 = 0)
def r5cProfile (xs : List ℕ) : Bool := decide (5 ≤ xs.getD 0 0) && decide (1 ≤ xs.getD 3 0)

def LoStar : Finset (Fin 154) :=
  Finset.univ.filter (fun i => loStarProfile (ResidualCatalog.catalog.getD i.val []) = true)

def R5a : Finset (Fin 154) :=
  Finset.univ.filter (fun i => r5aProfile (ResidualCatalog.catalog.getD i.val []) = true)

def R5b : Finset (Fin 154) :=
  Finset.univ.filter (fun i => r5bProfile (ResidualCatalog.catalog.getD i.val []) = true)

def R5c : Finset (Fin 154) :=
  Finset.univ.filter (fun i => r5cProfile (ResidualCatalog.catalog.getD i.val []) = true)

def loStarIndices : List ℕ :=
  [7, 12, 18, 20, 26, 27, 30, 35, 36, 37, 39, 43, 46, 47, 49, 50, 53, 57, 58, 59, 60, 62, 64, 65,
   69, 70, 71, 72, 74, 75, 77, 80, 81, 82, 83, 85, 86, 87, 89, 92, 93, 94, 95, 96, 97, 99, 102,
   103, 104, 105, 106, 107, 108, 112, 113, 114, 115, 116, 120, 121, 122, 123, 124, 128, 129, 130,
   134, 135, 140, 144]

def r5aIndices : List ℕ :=
  [17, 25, 33, 34, 43, 44, 45, 53, 54, 55, 56, 64, 65, 66, 67, 68, 74, 75, 76, 77, 78, 79, 85, 86,
   87, 88, 89, 90, 95, 96, 97, 98, 99, 100, 104, 105, 106, 107, 108, 109, 113, 114, 115, 116, 117,
   121, 122, 123, 124, 128, 129, 130, 134, 135, 140, 144]

def r5bIndices : List ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 14, 15, 16, 17, 19, 21, 22, 23, 24, 25, 28, 29, 31, 32,
   33, 34, 38, 40, 41, 42, 44, 45, 48, 51, 52, 54, 55, 56, 61, 63, 66, 67, 68, 73, 76, 78, 79, 84,
   88, 90, 98, 100, 109, 117]

def r5cIndices : List ℕ :=
  [43, 53, 64, 65, 74, 75, 77, 85, 86, 87, 89, 95, 96, 97, 99, 104, 105, 106, 107, 108, 110, 113,
   114, 115, 116, 118, 121, 122, 123, 124, 125, 126, 128, 129, 130, 131, 132, 134, 135, 136, 137,
   138, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153]

theorem LoStar_eq : ∀ i : Fin 154, i ∈ LoStar ↔ i.val ∈ loStarIndices := by
  unfold LoStar; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; decide +kernel

theorem R5a_eq : ∀ i : Fin 154, i ∈ R5a ↔ i.val ∈ r5aIndices := by
  unfold R5a; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; decide +kernel

theorem R5b_eq : ∀ i : Fin 154, i ∈ R5b ↔ i.val ∈ r5bIndices := by
  unfold R5b; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; decide +kernel

theorem R5c_eq : ∀ i : Fin 154, i ∈ R5c ↔ i.val ∈ r5cIndices := by
  unfold R5c; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; decide +kernel

theorem LoStar_card : LoStar.card = 70 := by decide +kernel
theorem R5a_card : R5a.card = 56 := by decide +kernel
theorem R5b_card : R5b.card = 56 := by decide +kernel
theorem R5c_card : R5c.card = 56 := by decide +kernel

/-! ### Path & column helper lemmas -/

/-- Drop the earliest vertex of an `EndingPath`, keeping the exact final pair `(u, v)`. -/
theorem endingPath_drop_first {cup : ℕ → ℕ → ℕ → Bool} {color : Bool} {u v m : ℕ}
    (p : EndingPath cup color u v m) : ∀ {l : ℕ}, 2 ≤ l → l ≤ m → EndingPath cup color u v l := by
  induction p with
  | pair huv =>
    intro l hl hlm
    have : l = 2 := by omega
    subst this; exact .pair huv
  | step prev huv same ih =>
    intro l hl hlm
    by_cases h2 : l = 2
    · subst h2; exact .pair huv
    · have hm : l - 1 + 1 = l := by omega
      rw [← hm]
      exact .step (ih (by omega) (by omega)) huv same

theorem res_owner_profile {n : ℕ} (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : NoJunctionOn c.cup (Finset.range n)) (v : Fin n) :
    ResidualCatalog.catalog.getD (c.residualOwner noCap noOct noJunc v).val [] =
      List.ofFn (fun i : Fin 4 => ResidualStates.column n c.cup v i) ++ [0] := by
  have h := ResidualCatalog.ownerIndex_profile n c.cup
    (fun h => noCap (ListGeometry.hasCap_of_list c h))
    (c.residual_avoids_cup noOct) (ResidualRanks.noJunction_of_lists n c.cup noJunc) v
  rw [List.getD_eq_getElem _ _ (by
    rw [ResidualCatalog.catalog_length]; exact (c.residualOwner noCap noOct noJunc v).isLt)]
  exact h

/-- A 7-cup ending with `(u, v)` forces `f_0(v) ≥ 6`. -/
theorem six_le_res_col0_of_cup {n : ℕ} {cup : ℕ → ℕ → ℕ → Bool}
    (noCap : ¬ (colorConfig cup true).HasNCap 6 (Finset.range n))
    {u v : ℕ} (huv : u < v) (hvn : v < n) (path : EndingPath cup true u v 7) :
    6 ≤ ResidualStates.column n cup v 0 := by
  have r1 := ActualRanks.rank_ge path
  have r2 := ResidualRanks.rank_lt_no_cap n cup u v noCap huv hvn
  unfold ResidualStates.column
  refine Finset.le_sup_of_le (Finset.mem_range.mpr huv) ?_
  simp only [ResidualRanks.labels]
  rw [if_pos (by omega)]
  omega

/-- If `f_0(v) ≥ 5` (`v < n`), then some 6-cup ends at `v`. -/
theorem six_cup_into_of_res_col0 {n : ℕ} {cup : ℕ → ℕ → ℕ → Bool}
    {v : ℕ} (h0 : 5 ≤ ResidualStates.column n cup v 0) :
    ∃ u, u < v ∧ EndingPath cup true u v 6 := by
  unfold ResidualStates.column at h0
  obtain ⟨u, hu, hle⟩ := (Finset.le_sup_iff (show (⊥ : ℕ) < 5 by decide)).mp h0
  have huv : u < v := Finset.mem_range.mp hu
  split_ifs at hle with hc
  · simp only [ResidualRanks.labels] at hle
    have hr : 6 ≤ ActualRanks.rank cup true u v := by omega
    exact ⟨u, huv, endingPath_drop_first (ActualRanks.rank_attained cup true u v huv) (by omega) hr⟩
  · omega

/-- If `f_3(v) ≥ 1`, then there is an earlier vertex `u < v` such that every later `w > v` (`w < n`)
turns upward (`cup u v w = true`). -/
theorem res_f3_pos_witness {n : ℕ} {cup : ℕ → ℕ → ℕ → Bool} {v : ℕ}
    (h3 : 1 ≤ ResidualStates.column n cup v 3) :
    ∃ u, u < v ∧ ∀ w, v < w → w < n → cup u v w = true := by
  unfold ResidualStates.column at h3
  obtain ⟨u, hu, hle⟩ := (Finset.le_sup_iff (show (⊥ : ℕ) < 1 by decide)).mp h3
  have huv : u < v := Finset.mem_range.mp hu
  split_ifs at hle with hc
  · simp only [ResidualRanks.labels] at hc
    refine ⟨u, huv, fun w hvw hwn => ?_⟩
    cases hcol : cup u v w with
    | true => rfl
    | false =>
      have h3cap : ResidualRanks.StartingPath n cup false u v 3 :=
        .step (.pair hvw hwn) huv hcol
      have hge := ResidualRanks.rank_ge h3cap
      omega
  · omega

/-- If `f_3(v) = 0`, then every earlier `u < v` (`v < n`) can be extended rightward to a 3-cap `(u, v, w)`. -/
theorem res_f3_zero_extends_cap {n : ℕ} {cup : ℕ → ℕ → ℕ → Bool} {u v : ℕ}
    (h3 : ResidualStates.column n cup v 3 = 0) (huv : u < v) (hvn : v < n) :
    ∃ w, v < w ∧ w < n ∧ cup u v w = false := by
  have hge3 : 3 ≤ ResidualRanks.rank n cup false u v := by
    by_contra hlt
    have hlow := (ActualRanks.length_bounds (ActualRanks.rank_attained cup true u v huv)).1
    have hsup : 1 ≤ ResidualStates.column n cup v 3 := by
      unfold ResidualStates.column
      refine Finset.le_sup_of_le (Finset.mem_range.mpr huv) ?_
      simp only [ResidualRanks.labels]
      rw [if_pos (by omega)]
      omega
    omega
  have hp3 := ResidualRanks.truncate (ResidualRanks.rank_attained n cup false u v huv hvn)
    3 (by omega) hge3
  cases hp3 with
  | @step _ _ w _ prev _ hcol =>
    have hb := ResidualRanks.path_bounds prev
    exact ⟨w, hb.2.2.1, hb.2.2.2, hcol⟩

/-- Generic cardinality-to-holes bridge for any subset `S` of the 154 residual states. -/
theorem res_row_of_owners_le {n B : ℕ} (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : NoJunctionOn c.cup (Finset.range n))
    (S : Finset (Fin 154))
    (hcard : (Finset.univ.filter (fun v => c.residualOwner noCap noOct noJunc v ∈ S)).card ≤ B) :
    S.card - B ≤ (S \ c.residualOccupied noCap noOct noJunc).card := by
  have hinter : S ∩ c.residualOccupied noCap noOct noJunc =
      (Finset.univ.filter (fun v => c.residualOwner noCap noOct noJunc v ∈ S)).image
        (c.residualOwner noCap noOct noJunc) := by
    ext i
    simp only [Finset.mem_inter, Configuration.residualOccupied, Finset.mem_image,
      Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨hi, v, rfl⟩; exact ⟨v, hi, rfl⟩
    · rintro ⟨v, hi, rfl⟩; exact ⟨hi, v, rfl⟩
  have h1 := Finset.card_sdiff_add_card_inter S (c.residualOccupied noCap noOct noJunc)
  rw [hinter, Finset.card_image_of_injective _ (c.residualOwner_injective noCap noOct noJunc)] at h1
  omega

/-- Any subset of residual owners automatically avoids 6-caps. -/
theorem res_subset_no_cap {n : ℕ} (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (A : Finset (Fin n)) : ¬ (colorConfig c.cup true).HasNCap 6 (natSet A) := by
  rintro ⟨xs, hcap, inside⟩
  exact noCap (ListGeometry.hasCap_of_list c ⟨xs, hcap, fun a ha => natSet_bounded _ (inside a ha)⟩)

/-! ### Row 1: `Lo* = {f_0 ≤ 5 ∧ f_3 ≥ 1}` (70 states, `N(8, 6, 6)`-class) -/

theorem loStar_row {B n : ℕ} (n66 : N66Bound B) (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : NoJunctionOn c.cup (Finset.range n)) :
    70 - B ≤ (LoStar \ c.residualOccupied noCap noOct noJunc).card := by
  rw [← LoStar_card]
  apply res_row_of_owners_le c noCap noOct noJunc LoStar
  let A := Finset.univ.filter (fun v => c.residualOwner noCap noOct noJunc v ∈ LoStar)
  have hcol : ∀ {a : ℕ}, a ∈ natSet A →
      a < n ∧ ResidualStates.column n c.cup a 0 ≤ 5 ∧ 1 ≤ ResidualStates.column n c.cup a 3 := by
    intro a ha
    have an := Finset.mem_range.mp (natSet_bounded _ ha)
    have hm := (Finset.mem_filter.mp ((natSet_member _ ⟨a, an⟩).mp ha)).2
    simp only [LoStar, Finset.mem_filter, Finset.mem_univ, true_and,
      res_owner_profile c noCap noOct noJunc ⟨a, an⟩, loStarProfile,
      Bool.and_eq_true, decide_eq_true_eq] at hm
    exact ⟨an, by simpa [List.ofFn_succ] using hm.1, by simpa [List.ofFn_succ] using hm.2⟩
  have hnoCup : ¬ (colorConfig c.cup true).HasNCup 6 (natSet A) := by
    rintro ⟨xs, ⟨cup, len⟩, inside⟩
    obtain ⟨p1, p2, p3, p4, p5, p6, rfl⟩ := six_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cup
    obtain ⟨h12, c123, h23, c234, h34, c345, h45, c456, h56⟩ := cup
    obtain ⟨_, _, hp1_3⟩ := hcol (inside p1 (by simp))
    obtain ⟨hp2n, _, _⟩ := hcol (inside p2 (by simp))
    obtain ⟨hp6n, hp6_0, _⟩ := hcol (inside p6 (by simp))
    obtain ⟨u, hup1, hall⟩ := res_f3_pos_witness hp1_3
    have hup12 : c.cup u p1 p2 = true := hall p2 h12 hp2n
    have p7 : EndingPath c.cup true p5 p6 7 :=
      .step (.step (.step (.step (.step (.pair hup1) h12 hup12) h23 c123) h34 c234) h45 c345) h56 c456
    have h6 := six_le_res_col0_of_cup (fun h => noCap (ListGeometry.hasCap_of_list c h)) h56 hp6n p7
    omega
  exact n66 _ (restrict c A)
    (restrict_no_cap c A (res_subset_no_cap c noCap A))
    (restrict_no_cup c A hnoCup)
    (restrict_no_octagon c A noOct)

/-! ### Row 2: `R5a = {f_0 = 5}` (56 states, `N(8, 5, 7)`-class) -/

theorem r5a_row {C n : ℕ} (n857 : N857Bound C) (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : NoJunctionOn c.cup (Finset.range n)) :
    56 - C ≤ (R5a \ c.residualOccupied noCap noOct noJunc).card := by
  rw [← R5a_card]
  apply res_row_of_owners_le c noCap noOct noJunc R5a
  let A := Finset.univ.filter (fun v => c.residualOwner noCap noOct noJunc v ∈ R5a)
  have hcol : ∀ {a : ℕ}, a ∈ natSet A → a < n ∧ ResidualStates.column n c.cup a 0 = 5 := by
    intro a ha
    have an := Finset.mem_range.mp (natSet_bounded _ ha)
    have hm := (Finset.mem_filter.mp ((natSet_member _ ⟨a, an⟩).mp ha)).2
    simp only [R5a, Finset.mem_filter, Finset.mem_univ, true_and,
      res_owner_profile c noCap noOct noJunc ⟨a, an⟩, r5aProfile, decide_eq_true_eq] at hm
    exact ⟨an, by simpa [List.ofFn_succ] using hm⟩
  have hnoCap5 : ¬ (colorConfig c.cup true).HasNCap 5 (natSet A) := by
    rintro ⟨xs, ⟨cap, len⟩, inside⟩
    have cupF := (false_cup_iff_cap c.cup xs).mpr cap
    obtain ⟨p1, p2, p3, p4, p5, rfl⟩ := five_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cupF
    obtain ⟨h12, c123, h23, c234, h34, c345, h45⟩ := cupF
    obtain ⟨hp1n, hp1_0⟩ := hcol (inside p1 (by simp))
    obtain ⟨hp5n, _⟩ := hcol (inside p5 (by simp))
    obtain ⟨t, _, p6cup⟩ := six_cup_into_of_res_col0 (show 5 ≤ ResidualStates.column n c.cup p1 0 by omega)
    have p5cap : ResidualRanks.StartingPath n c.cup false p1 p2 5 :=
      .step (.step (.step (.pair h45 hp5n) h34 c345) h23 c234) h12 c123
    exact ResidualRanks.noJunction_of_lists n c.cup noJunc t p1 p2 hp1n ⟨p6cup, p5cap⟩
  have hnoCup7 : ¬ (colorConfig c.cup true).HasNCup 7 (natSet A) := by
    rintro ⟨xs, ⟨cup, len⟩, inside⟩
    obtain ⟨p1, p2, p3, p4, p5, p6, p7, rfl⟩ := seven_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cup
    obtain ⟨h12, c123, h23, c234, h34, c345, h45, c456, h56, c567, h67⟩ := cup
    obtain ⟨hp7n, hp7_0⟩ := hcol (inside p7 (by simp))
    have p7cup : EndingPath c.cup true p6 p7 7 :=
      .step (.step (.step (.step (.step (.pair h12) h23 c123) h34 c234) h45 c345) h56 c456) h67 c567
    have h6 := six_le_res_col0_of_cup (fun h => noCap (ListGeometry.hasCap_of_list c h)) h67 hp7n p7cup
    omega
  exact n857 _ (restrict c A)
    (restrict_no_cap c A hnoCap5)
    (restrict_no_cup c A hnoCup7)
    (restrict_no_octagon c A noOct)

/-! ### Row 3: `R5b = {f_0 ≤ 5 ∧ f_3 = 0}` (56 states, `N(8, 5, 7)`-class) -/

theorem r5b_row {C n : ℕ} (n857 : N857Bound C) (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : NoJunctionOn c.cup (Finset.range n)) :
    56 - C ≤ (R5b \ c.residualOccupied noCap noOct noJunc).card := by
  rw [← R5b_card]
  apply res_row_of_owners_le c noCap noOct noJunc R5b
  let A := Finset.univ.filter (fun v => c.residualOwner noCap noOct noJunc v ∈ R5b)
  have hcol : ∀ {a : ℕ}, a ∈ natSet A →
      a < n ∧ ResidualStates.column n c.cup a 0 ≤ 5 ∧ ResidualStates.column n c.cup a 3 = 0 := by
    intro a ha
    have an := Finset.mem_range.mp (natSet_bounded _ ha)
    have hm := (Finset.mem_filter.mp ((natSet_member _ ⟨a, an⟩).mp ha)).2
    simp only [R5b, Finset.mem_filter, Finset.mem_univ, true_and,
      res_owner_profile c noCap noOct noJunc ⟨a, an⟩, r5bProfile,
      Bool.and_eq_true, decide_eq_true_eq] at hm
    exact ⟨an, by simpa [List.ofFn_succ] using hm.1, by simpa [List.ofFn_succ] using hm.2⟩
  have hnoCap5 : ¬ (colorConfig c.cup true).HasNCap 5 (natSet A) := by
    rintro ⟨xs, ⟨cap, len⟩, inside⟩
    have cupF := (false_cup_iff_cap c.cup xs).mpr cap
    obtain ⟨p1, p2, p3, p4, p5, rfl⟩ := five_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cupF
    obtain ⟨h12, c123, h23, c234, h34, c345, h45⟩ := cupF
    obtain ⟨hp5n, _, hp5_3⟩ := hcol (inside p5 (by simp))
    obtain ⟨w, h5w, hwn, c45w⟩ := res_f3_zero_extends_cap hp5_3 h45 hp5n
    apply noCap
    apply ListGeometry.hasCap_of_list c
    refine ⟨[p1, p2, p3, p4, p5, w], ⟨(false_cup_iff_cap c.cup _).mp ?_, rfl⟩, ?_⟩
    · simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig]
      exact ⟨h12, c123, h23, c234, h34, c345, h45, c45w, h5w⟩
    · intro z hz
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      apply Finset.mem_range.mpr
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> omega
  have hnoCup7 : ¬ (colorConfig c.cup true).HasNCup 7 (natSet A) := by
    rintro ⟨xs, ⟨cup, len⟩, inside⟩
    obtain ⟨p1, p2, p3, p4, p5, p6, p7, rfl⟩ := seven_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cup
    obtain ⟨h12, c123, h23, c234, h34, c345, h45, c456, h56, c567, h67⟩ := cup
    obtain ⟨hp7n, hp7_0, _⟩ := hcol (inside p7 (by simp))
    have p7cup : EndingPath c.cup true p6 p7 7 :=
      .step (.step (.step (.step (.step (.pair h12) h23 c123) h34 c234) h45 c345) h56 c456) h67 c567
    have h6 := six_le_res_col0_of_cup (fun h => noCap (ListGeometry.hasCap_of_list c h)) h67 hp7n p7cup
    omega
  exact n857 _ (restrict c A)
    (restrict_no_cap c A hnoCap5)
    (restrict_no_cup c A hnoCup7)
    (restrict_no_octagon c A noOct)

/-! ### Row 4: `R5c = {f_0 ≥ 5 ∧ f_3 ≥ 1}` (56 states, `N(8, 5, 7)`-class) -/

theorem r5c_row {C n : ℕ} (n857 : N857Bound C) (c : Configuration n) (noCap : ¬ c.HasCap 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (noJunc : NoJunctionOn c.cup (Finset.range n)) :
    56 - C ≤ (R5c \ c.residualOccupied noCap noOct noJunc).card := by
  rw [← R5c_card]
  apply res_row_of_owners_le c noCap noOct noJunc R5c
  let A := Finset.univ.filter (fun v => c.residualOwner noCap noOct noJunc v ∈ R5c)
  have hcol : ∀ {a : ℕ}, a ∈ natSet A →
      a < n ∧ 5 ≤ ResidualStates.column n c.cup a 0 ∧ 1 ≤ ResidualStates.column n c.cup a 3 := by
    intro a ha
    have an := Finset.mem_range.mp (natSet_bounded _ ha)
    have hm := (Finset.mem_filter.mp ((natSet_member _ ⟨a, an⟩).mp ha)).2
    simp only [R5c, Finset.mem_filter, Finset.mem_univ, true_and,
      res_owner_profile c noCap noOct noJunc ⟨a, an⟩, r5cProfile,
      Bool.and_eq_true, decide_eq_true_eq] at hm
    exact ⟨an, by simpa [List.ofFn_succ] using hm.1, by simpa [List.ofFn_succ] using hm.2⟩
  have hnoCap5 : ¬ (colorConfig c.cup true).HasNCap 5 (natSet A) := by
    rintro ⟨xs, ⟨cap, len⟩, inside⟩
    have cupF := (false_cup_iff_cap c.cup xs).mpr cap
    obtain ⟨p1, p2, p3, p4, p5, rfl⟩ := five_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cupF
    obtain ⟨h12, c123, h23, c234, h34, c345, h45⟩ := cupF
    obtain ⟨hp1n, hp1_0, _⟩ := hcol (inside p1 (by simp))
    obtain ⟨hp5n, _, _⟩ := hcol (inside p5 (by simp))
    obtain ⟨t, _, p6cup⟩ := six_cup_into_of_res_col0 hp1_0
    have p5cap : ResidualRanks.StartingPath n c.cup false p1 p2 5 :=
      .step (.step (.step (.pair h45 hp5n) h34 c345) h23 c234) h12 c123
    exact ResidualRanks.noJunction_of_lists n c.cup noJunc t p1 p2 hp1n ⟨p6cup, p5cap⟩
  have hnoCup7 : ¬ (colorConfig c.cup true).HasNCup 7 (natSet A) := by
    rintro ⟨xs, ⟨cup, len⟩, inside⟩
    obtain ⟨p1, p2, p3, p4, p5, p6, p7, rfl⟩ := seven_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cup
    obtain ⟨h12, c123, h23, c234, h34, c345, h45, c456, h56, c567, h67⟩ := cup
    obtain ⟨_, _, hp1_3⟩ := hcol (inside p1 (by simp))
    obtain ⟨hp2n, _, _⟩ := hcol (inside p2 (by simp))
    obtain ⟨hp7n, _, _⟩ := hcol (inside p7 (by simp))
    obtain ⟨u, hup1, hall⟩ := res_f3_pos_witness hp1_3
    have hup12 : c.cup u p1 p2 = true := hall p2 h12 hp2n
    apply noOct
    apply ListGeometry.hasNCup_octagon c
    refine ⟨[u, p1, p2, p3, p4, p5, p6, p7], ⟨?_, rfl⟩, ?_⟩
    · simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig]
      exact ⟨hup1, hup12, h12, c123, h23, c234, h34, c345, h45, c456, h56, c567, h67⟩
    · intro z hz
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      apply Finset.mem_range.mpr
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> omega
  exact n857 _ (restrict c A)
    (restrict_no_cap c A hnoCap5)
    (restrict_no_cup c A hnoCup7)
    (restrict_no_octagon c A noOct)

end ES301Rows
