import ES301Rows.Defs
import ES301Rows.Residual
import ErdosSzekeres.Omission.CycleGeometry
import ErdosSzekeres.Omission.Subsets
import ErdosSzekeres.Omission.SlopePartition

/-!
# Six new elementary `N(8, 5, 7)`-class omission rows on the 252-state Balanced catalog (`ES301ROWS20261216`)

Proves soundness of all six new 56-state balanced omission rows (matching `bal_zz16_wf15.rows` on
`BalancedCatalog.catalog`) from a single `N857Bound C` hypothesis (using vertical reflection
`n875_of_n857` for the cap↔cup mirror rows `W2`, `F3`, `F4`):
- `W1 = {f_0 = 5 ∧ f_4 = 0}` (56 states): `N(8, 5, 7)`-class
- `W2 = {f_0 ≤ 4 ∧ f_4 ≥ 1}` (56 states): `N(8, 7, 5)`-class
- `F1 = {f_1 ≥ 5}`           (56 states): `N(8, 5, 7)`-class
- `F2 = {f_3 = 0}`           (56 states): `N(8, 5, 7)`-class
- `F3 = {f_4 ≥ 2}`           (56 states): `N(8, 7, 5)`-class
- `F4 = {f_0 ≤ 3}`           (56 states): `N(8, 7, 5)`-class

Also proves the exact 4-way partition `Z ⊔ Zs ⊔ W1 ⊔ W2 = Finset.univ` (`70 + 70 + 56 + 56 = 252`).
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
  ErdosSzekeres.Omission.BalancedCatalog ErdosSzekeres.Omission.Ferrers
  ErdosSzekeres.Omission.Subsets ErdosSzekeres.Omission.SlopePartition

namespace ES301Rows

/-! ### Exact supports on `Fin 252` -/

def zProfile (xs : List ℕ) : Bool := decide (xs.getD 0 0 ≤ 4) && decide (xs.getD 4 0 = 0)
def zsProfile (xs : List ℕ) : Bool := decide (xs.getD 0 0 = 5) && decide (1 ≤ xs.getD 4 0)
def w1Profile (xs : List ℕ) : Bool := decide (xs.getD 0 0 = 5) && decide (xs.getD 4 0 = 0)
def w2Profile (xs : List ℕ) : Bool := decide (xs.getD 0 0 ≤ 4) && decide (1 ≤ xs.getD 4 0)
def f1Profile (xs : List ℕ) : Bool := decide (5 ≤ xs.getD 1 0)
def f2Profile (xs : List ℕ) : Bool := decide (xs.getD 3 0 = 0)
def f3Profile (xs : List ℕ) : Bool := decide (2 ≤ xs.getD 4 0)
def f4Profile (xs : List ℕ) : Bool := decide (xs.getD 0 0 ≤ 3)

def BalZ  : Finset (Fin 252) := Finset.univ.filter (fun i => zProfile (catalog.getD i.val []) = true)
def BalZs : Finset (Fin 252) := Finset.univ.filter (fun i => zsProfile (catalog.getD i.val []) = true)
def W1    : Finset (Fin 252) := Finset.univ.filter (fun i => w1Profile (catalog.getD i.val []) = true)
def W2    : Finset (Fin 252) := Finset.univ.filter (fun i => w2Profile (catalog.getD i.val []) = true)
def F1    : Finset (Fin 252) := Finset.univ.filter (fun i => f1Profile (catalog.getD i.val []) = true)
def F2    : Finset (Fin 252) := Finset.univ.filter (fun i => f2Profile (catalog.getD i.val []) = true)
def F3    : Finset (Fin 252) := Finset.univ.filter (fun i => f3Profile (catalog.getD i.val []) = true)
def F4    : Finset (Fin 252) := Finset.univ.filter (fun i => f4Profile (catalog.getD i.val []) = true)

def w1Indices : List ℕ :=
  [18, 27, 37, 38, 50, 51, 52, 65, 66, 67, 68, 82, 83, 84, 85, 86, 99, 101, 102, 103, 104, 105,
   119, 120, 122, 123, 124, 125, 138, 140, 141, 142, 144, 145, 156, 159, 160, 162, 163, 164, 175,
   177, 180, 181, 182, 192, 195, 197, 198, 206, 210, 212, 221, 223, 232, 239]

def w2Indices : List ℕ :=
  [12, 19, 28, 30, 39, 41, 45, 53, 54, 56, 59, 69, 70, 71, 74, 76, 87, 88, 89, 91, 92, 95, 106,
   107, 109, 110, 111, 113, 126, 127, 128, 129, 131, 132, 146, 147, 148, 149, 150, 152, 165, 166,
   167, 168, 169, 183, 184, 185, 186, 199, 200, 201, 213, 214, 224, 233]

def f1Indices : List ℕ :=
  [86, 105, 124, 125, 143, 144, 145, 161, 162, 163, 164, 178, 179, 180, 181, 182, 193, 194, 195,
   196, 197, 198, 207, 208, 209, 210, 211, 212, 218, 219, 220, 221, 222, 223, 227, 228, 229, 230,
   231, 232, 235, 236, 237, 238, 239, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251]

def f2Indices : List ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 14, 15, 16, 17, 18, 21, 23, 24, 25, 26, 27, 32, 33, 35, 36,
   37, 38, 44, 47, 48, 49, 51, 52, 58, 62, 63, 66, 67, 68, 78, 80, 84, 85, 86, 97, 102, 104, 105,
   116, 123, 125, 142, 145, 164, 182]

def f3Indices : List ℕ :=
  [69, 87, 106, 109, 126, 128, 135, 146, 147, 149, 154, 165, 166, 167, 171, 173, 183, 184, 185,
   188, 189, 193, 199, 200, 202, 203, 204, 207, 213, 214, 215, 216, 218, 219, 224, 225, 226, 227,
   228, 230, 233, 234, 235, 236, 237, 240, 241, 242, 243, 245, 246, 247, 248, 249, 250, 251]

def f4Indices : List ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 15, 16, 19, 20, 21, 22, 23, 24, 28, 29, 30, 31,
   32, 33, 39, 40, 41, 42, 43, 44, 53, 54, 55, 56, 57, 58, 69, 70, 71, 72, 73, 87, 88, 89, 90, 106,
   107, 108, 126, 127, 146, 165]

theorem W1_eq : ∀ i : Fin 252, i ∈ W1 ↔ i.val ∈ w1Indices := by
  unfold W1; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; decide +kernel

theorem W2_eq : ∀ i : Fin 252, i ∈ W2 ↔ i.val ∈ w2Indices := by
  unfold W2; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; decide +kernel

theorem F1_eq : ∀ i : Fin 252, i ∈ F1 ↔ i.val ∈ f1Indices := by
  unfold F1; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; decide +kernel

theorem F2_eq : ∀ i : Fin 252, i ∈ F2 ↔ i.val ∈ f2Indices := by
  unfold F2; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; decide +kernel

theorem F3_eq : ∀ i : Fin 252, i ∈ F3 ↔ i.val ∈ f3Indices := by
  unfold F3; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; decide +kernel

theorem F4_eq : ∀ i : Fin 252, i ∈ F4 ↔ i.val ∈ f4Indices := by
  unfold F4; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; decide +kernel

theorem W1_card : W1.card = 56 := by decide +kernel
theorem W2_card : W2.card = 56 := by decide +kernel
theorem F1_card : F1.card = 56 := by decide +kernel
theorem F2_card : F2.card = 56 := by decide +kernel
theorem F3_card : F3.card = 56 := by decide +kernel
theorem F4_card : F4.card = 56 := by decide +kernel

/-- Exact 4-way partition of the 252 balanced states: `BalZ ⊔ BalZs ⊔ W1 ⊔ W2 = Finset.univ`. -/
theorem univ_partition_ZZsW1W2 :
    BalZ ∪ BalZs ∪ W1 ∪ W2 = Finset.univ ∧
    Disjoint BalZ BalZs ∧ Disjoint BalZ W1 ∧ Disjoint BalZ W2 ∧
    Disjoint BalZs W1 ∧ Disjoint BalZs W2 ∧ Disjoint W1 W2 := by
  decide +kernel

/-! ### Helper lemmas for balanced incoming states -/

theorem bal_owner_profile {n : ℕ} (c : Configuration n) (noCap : ¬ c.HasCap 7) (noCup : ¬ c.HasCup 7)
    (v : Fin n) :
    catalog.getD (c.balancedOwner noCap noCup v).val [] =
      List.ofFn (fun i : Fin 5 => ActualRanks.column c.cup v i) := by
  have h := ownerIndex_profile n c.cup (c.avoids_of_noCap noCap) (c.avoids_of_noCup noCup) v
  rw [List.getD_eq_getElem _ _ (by rw [catalog_length]; exact (c.balancedOwner noCap noCup v).isLt)]
  exact h

theorem bal_column_witness {cup : ℕ → ℕ → ℕ → Bool} {v i k : ℕ} (hk : 1 ≤ k)
    (h : k ≤ ActualRanks.column cup v i) :
    ∃ u, u < v ∧ i + 1 ≤ (ActualRanks.labels cup u v).1 ∧ k ≤ (ActualRanks.labels cup u v).2 := by
  unfold ActualRanks.column at h
  obtain ⟨u, hu, hle⟩ := (Finset.le_sup_iff (show (⊥ : ℕ) < k from hk)).mp h
  refine ⟨u, Finset.mem_range.mp hu, ?_⟩
  split_ifs at hle with hc
  · exact ⟨hc, hle⟩
  · omega

theorem bal_col_ge_of_paths {cup : ℕ → ℕ → ℕ → Bool} {u v i k : ℕ}
    (huv : u < v) (hcap : EndingPath cup false u v (i + 2)) (hcup : EndingPath cup true u v (k + 1)) :
    k ≤ ActualRanks.column cup v i := by
  have r1 := ActualRanks.rank_ge hcap
  have r2 := ActualRanks.rank_ge hcup
  unfold ActualRanks.column
  refine Finset.le_sup_of_le (Finset.mem_range.mpr huv) ?_
  simp only [ActualRanks.labels]
  rw [if_pos (by omega)]
  omega

theorem bal_row_of_owners_le {n B : ℕ} (c : Configuration n) (noCap : ¬ c.HasCap 7)
    (noCup : ¬ c.HasCup 7) (S : Finset (Fin 252))
    (hcard : (Finset.univ.filter (fun v => c.balancedOwner noCap noCup v ∈ S)).card ≤ B) :
    S.card - B ≤ (S \ c.occupied noCap noCup).card := by
  have hinter : S ∩ c.occupied noCap noCup =
      (Finset.univ.filter (fun v => c.balancedOwner noCap noCup v ∈ S)).image
        (c.balancedOwner noCap noCup) := by
    ext i
    simp only [Finset.mem_inter, Configuration.occupied, Finset.mem_image,
      Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨hi, v, rfl⟩; exact ⟨v, hi, rfl⟩
    · rintro ⟨v, hi, rfl⟩; exact ⟨hi, v, rfl⟩
  have h1 := Finset.card_sdiff_add_card_inter S (c.occupied noCap noCup)
  rw [hinter, Finset.card_image_of_injective _ (c.balancedOwner_injective noCap noCup)] at h1
  omega

theorem bal_subset_no_cap7 {n : ℕ} (c : Configuration n) (noCap : ¬ c.HasCap 7)
    (A : Finset (Fin n)) : ¬ (colorConfig c.cup true).HasNCap 7 (natSet A) := by
  rintro ⟨xs, hcap, inside⟩
  exact noCap (ListGeometry.hasCap_of_list c ⟨xs, hcap, fun a ha => natSet_bounded _ (inside a ha)⟩)

theorem bal_subset_no_cup7 {n : ℕ} (c : Configuration n) (noCup : ¬ c.HasCup 7)
    (A : Finset (Fin n)) : ¬ (colorConfig c.cup true).HasNCup 7 (natSet A) := by
  rintro ⟨xs, hcup, inside⟩
  exact noCup (ListGeometry.hasCup_of_list c ⟨xs, hcup, fun a ha => natSet_bounded _ (inside a ha)⟩)

/-! ### Row 1: `W1 = {f_0 = 5 ∧ f_4 = 0}` (`N(8, 5, 7)`-class) -/

theorem w1_row {C n : ℕ} (n857 : N857Bound C) (c : Configuration n)
    (noCap : ¬ c.HasCap 7) (noCup : ¬ c.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    56 - C ≤ (W1 \ c.occupied noCap noCup).card := by
  rw [← W1_card]
  apply bal_row_of_owners_le c noCap noCup W1
  let A := Finset.univ.filter (fun v => c.balancedOwner noCap noCup v ∈ W1)
  have hcol : ∀ {a : ℕ}, a ∈ natSet A →
      a < n ∧ ActualRanks.column c.cup a 0 = 5 ∧ ActualRanks.column c.cup a 4 = 0 := by
    intro a ha
    have an := Finset.mem_range.mp (natSet_bounded _ ha)
    have hm := (Finset.mem_filter.mp ((natSet_member _ ⟨a, an⟩).mp ha)).2
    simp only [W1, Finset.mem_filter, Finset.mem_univ, true_and, bal_owner_profile c noCap noCup ⟨a, an⟩,
      w1Profile, Bool.and_eq_true, decide_eq_true_eq] at hm
    exact ⟨an, by simpa [List.ofFn_succ] using hm.1, by simpa [List.ofFn_succ] using hm.2⟩
  have hnoCap5 : ¬ (colorConfig c.cup true).HasNCap 5 (natSet A) := by
    rintro ⟨xs, ⟨cap, len⟩, inside⟩
    have cupF := (false_cup_iff_cap c.cup xs).mpr cap
    obtain ⟨p1, p2, p3, p4, p5, rfl⟩ := five_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cupF
    obtain ⟨h12, c123, h23, c234, h34, c345, h45⟩ := cupF
    obtain ⟨_, hp1_0, _⟩ := hcol (inside p1 (by simp))
    obtain ⟨hp2n, _, _⟩ := hcol (inside p2 (by simp))
    obtain ⟨_, _, hp5_4⟩ := hcol (inside p5 (by simp))
    obtain ⟨u, hup1, _, hl⟩ := bal_column_witness (by omega : 1 ≤ 5) (show 5 ≤ ActualRanks.column c.cup p1 0 by omega)
    simp only [ActualRanks.labels] at hl
    have p6cup : EndingPath c.cup true u p1 6 :=
      endingPath_drop_first (ActualRanks.rank_attained c.cup true u p1 hup1) (by omega) (by omega)
    cases hcol3 : c.cup u p1 p2
    · have p6cap : EndingPath c.cup false p4 p5 6 :=
        .step (.step (.step (.step (.pair hup1) h12 hcol3) h23 c123) h34 c234) h45 c345
      have hge := bal_col_ge_of_paths (i := 4) (k := 1) h45 p6cap (.pair h45)
      omega
    · exact c.avoids_of_noCup noCup p1 p2 hp2n (.step p6cup h12 hcol3)
  exact n857 _ (restrict c A)
    (restrict_no_cap c A hnoCap5)
    (restrict_no_cup c A (bal_subset_no_cup7 c noCup A))
    (restrict_no_octagon c A noOct)

/-! ### Row 2: `W2 = {f_0 ≤ 4 ∧ f_4 ≥ 1}` (`N(8, 7, 5)`-class via `n875_of_n857`) -/

theorem w2_row {C n : ℕ} (n857 : N857Bound C) (c : Configuration n)
    (noCap : ¬ c.HasCap 7) (noCup : ¬ c.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    56 - C ≤ (W2 \ c.occupied noCap noCup).card := by
  rw [← W2_card]
  apply bal_row_of_owners_le c noCap noCup W2
  let A := Finset.univ.filter (fun v => c.balancedOwner noCap noCup v ∈ W2)
  have hcol : ∀ {a : ℕ}, a ∈ natSet A →
      a < n ∧ ActualRanks.column c.cup a 0 ≤ 4 ∧ 1 ≤ ActualRanks.column c.cup a 4 := by
    intro a ha
    have an := Finset.mem_range.mp (natSet_bounded _ ha)
    have hm := (Finset.mem_filter.mp ((natSet_member _ ⟨a, an⟩).mp ha)).2
    simp only [W2, Finset.mem_filter, Finset.mem_univ, true_and, bal_owner_profile c noCap noCup ⟨a, an⟩,
      w2Profile, Bool.and_eq_true, decide_eq_true_eq] at hm
    exact ⟨an, by simpa [List.ofFn_succ] using hm.1, by simpa [List.ofFn_succ] using hm.2⟩
  have hnoCup5 : ¬ (colorConfig c.cup true).HasNCup 5 (natSet A) := by
    rintro ⟨xs, ⟨cup, len⟩, inside⟩
    obtain ⟨p1, p2, p3, p4, p5, rfl⟩ := five_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cup
    obtain ⟨h12, c123, h23, c234, h34, c345, h45⟩ := cup
    obtain ⟨_, _, hp1_4⟩ := hcol (inside p1 (by simp))
    obtain ⟨hp2n, _, _⟩ := hcol (inside p2 (by simp))
    obtain ⟨_, hp5_0, _⟩ := hcol (inside p5 (by simp))
    obtain ⟨u, hup1, hl, _⟩ := bal_column_witness (le_refl 1) hp1_4
    simp only [ActualRanks.labels] at hl
    have p6cap : EndingPath c.cup false u p1 6 :=
      endingPath_drop_first (ActualRanks.rank_attained c.cup false u p1 hup1) (by omega) (by omega)
    cases hcol3 : c.cup u p1 p2
    · exact c.avoids_of_noCap noCap p1 p2 hp2n (.step p6cap h12 hcol3)
    · have p6cup : EndingPath c.cup true p4 p5 6 :=
        .step (.step (.step (.step (.pair hup1) h12 hcol3) h23 c123) h34 c234) h45 c345
      have hge := bal_col_ge_of_paths (i := 0) (k := 5) h45 (.pair h45) p6cup
      omega
  exact n875_of_n857 n857 _ (restrict c A)
    (restrict_no_cap c A (bal_subset_no_cap7 c noCap A))
    (restrict_no_cup c A hnoCup5)
    (restrict_no_octagon c A noOct)

/-! ### Row 3: `F1 = {f_1 ≥ 5}` (`N(8, 5, 7)`-class) -/

theorem f1_row {C n : ℕ} (n857 : N857Bound C) (c : Configuration n)
    (noCap : ¬ c.HasCap 7) (noCup : ¬ c.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    56 - C ≤ (F1 \ c.occupied noCap noCup).card := by
  rw [← F1_card]
  apply bal_row_of_owners_le c noCap noCup F1
  let A := Finset.univ.filter (fun v => c.balancedOwner noCap noCup v ∈ F1)
  have hcol : ∀ {a : ℕ}, a ∈ natSet A → a < n ∧ 5 ≤ ActualRanks.column c.cup a 1 := by
    intro a ha
    have an := Finset.mem_range.mp (natSet_bounded _ ha)
    have hm := (Finset.mem_filter.mp ((natSet_member _ ⟨a, an⟩).mp ha)).2
    simp only [F1, Finset.mem_filter, Finset.mem_univ, true_and, bal_owner_profile c noCap noCup ⟨a, an⟩,
      f1Profile, decide_eq_true_eq] at hm
    exact ⟨an, by simpa [List.ofFn_succ] using hm⟩
  have hnoCap5 : ¬ (colorConfig c.cup true).HasNCap 5 (natSet A) := by
    rintro ⟨xs, ⟨cap, len⟩, inside⟩
    have cupF := (false_cup_iff_cap c.cup xs).mpr cap
    obtain ⟨p1, p2, p3, p4, p5, rfl⟩ := five_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cupF
    obtain ⟨h12, c123, h23, c234, h34, c345, h45⟩ := cupF
    obtain ⟨_, hp1_1⟩ := hcol (inside p1 (by simp))
    obtain ⟨hp2n, _⟩ := hcol (inside p2 (by simp))
    obtain ⟨hp5n, _⟩ := hcol (inside p5 (by simp))
    obtain ⟨u, hup1, hcap3, hcup6⟩ := bal_column_witness (by omega : 1 ≤ 5) hp1_1
    simp only [ActualRanks.labels] at hcap3 hcup6
    have p3cap : EndingPath c.cup false u p1 3 :=
      endingPath_drop_first (ActualRanks.rank_attained c.cup false u p1 hup1) (by omega) (by omega)
    have p6cup : EndingPath c.cup true u p1 6 :=
      endingPath_drop_first (ActualRanks.rank_attained c.cup true u p1 hup1) (by omega) (by omega)
    cases hcol3 : c.cup u p1 p2
    · exact c.avoids_of_noCap noCap p4 p5 hp5n
        (.step (.step (.step (.step p3cap h12 hcol3) h23 c123) h34 c234) h45 c345)
    · exact c.avoids_of_noCup noCup p1 p2 hp2n (.step p6cup h12 hcol3)
  exact n857 _ (restrict c A)
    (restrict_no_cap c A hnoCap5)
    (restrict_no_cup c A (bal_subset_no_cup7 c noCup A))
    (restrict_no_octagon c A noOct)

/-! ### Row 4: `F2 = {f_3 = 0}` (`N(8, 5, 7)`-class) -/

theorem f2_row {C n : ℕ} (n857 : N857Bound C) (c : Configuration n)
    (noCap : ¬ c.HasCap 7) (noCup : ¬ c.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    56 - C ≤ (F2 \ c.occupied noCap noCup).card := by
  rw [← F2_card]
  apply bal_row_of_owners_le c noCap noCup F2
  let A := Finset.univ.filter (fun v => c.balancedOwner noCap noCup v ∈ F2)
  have hcol : ∀ {a : ℕ}, a ∈ natSet A → a < n ∧ ActualRanks.column c.cup a 3 = 0 := by
    intro a ha
    have an := Finset.mem_range.mp (natSet_bounded _ ha)
    have hm := (Finset.mem_filter.mp ((natSet_member _ ⟨a, an⟩).mp ha)).2
    simp only [F2, Finset.mem_filter, Finset.mem_univ, true_and, bal_owner_profile c noCap noCup ⟨a, an⟩,
      f2Profile, decide_eq_true_eq] at hm
    exact ⟨an, by simpa [List.ofFn_succ] using hm⟩
  have hnoCap5 : ¬ (colorConfig c.cup true).HasNCap 5 (natSet A) := by
    rintro ⟨xs, ⟨cap, len⟩, inside⟩
    have cupF := (false_cup_iff_cap c.cup xs).mpr cap
    obtain ⟨p1, p2, p3, p4, p5, rfl⟩ := five_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cupF
    obtain ⟨h12, c123, h23, c234, h34, c345, h45⟩ := cupF
    obtain ⟨_, hp5_3⟩ := hcol (inside p5 (by simp))
    have p5cap : EndingPath c.cup false p4 p5 5 :=
      .step (.step (.step (.pair h12) h23 c123) h34 c234) h45 c345
    have hge := bal_col_ge_of_paths (i := 3) (k := 1) h45 p5cap (.pair h45)
    omega
  exact n857 _ (restrict c A)
    (restrict_no_cap c A hnoCap5)
    (restrict_no_cup c A (bal_subset_no_cup7 c noCup A))
    (restrict_no_octagon c A noOct)

/-! ### Row 5: `F3 = {f_4 ≥ 2}` (`N(8, 7, 5)`-class via `n875_of_n857`) -/

theorem f3_row {C n : ℕ} (n857 : N857Bound C) (c : Configuration n)
    (noCap : ¬ c.HasCap 7) (noCup : ¬ c.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    56 - C ≤ (F3 \ c.occupied noCap noCup).card := by
  rw [← F3_card]
  apply bal_row_of_owners_le c noCap noCup F3
  let A := Finset.univ.filter (fun v => c.balancedOwner noCap noCup v ∈ F3)
  have hcol : ∀ {a : ℕ}, a ∈ natSet A → a < n ∧ 2 ≤ ActualRanks.column c.cup a 4 := by
    intro a ha
    have an := Finset.mem_range.mp (natSet_bounded _ ha)
    have hm := (Finset.mem_filter.mp ((natSet_member _ ⟨a, an⟩).mp ha)).2
    simp only [F3, Finset.mem_filter, Finset.mem_univ, true_and, bal_owner_profile c noCap noCup ⟨a, an⟩,
      f3Profile, decide_eq_true_eq] at hm
    exact ⟨an, by simpa [List.ofFn_succ] using hm⟩
  have hnoCup5 : ¬ (colorConfig c.cup true).HasNCup 5 (natSet A) := by
    rintro ⟨xs, ⟨cup, len⟩, inside⟩
    obtain ⟨p1, p2, p3, p4, p5, rfl⟩ := five_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cup
    obtain ⟨h12, c123, h23, c234, h34, c345, h45⟩ := cup
    obtain ⟨_, hp1_4⟩ := hcol (inside p1 (by simp))
    obtain ⟨hp2n, _⟩ := hcol (inside p2 (by simp))
    obtain ⟨hp5n, _⟩ := hcol (inside p5 (by simp))
    obtain ⟨u, hup1, hcap6, hcup3⟩ := bal_column_witness (by omega : 1 ≤ 2) hp1_4
    simp only [ActualRanks.labels] at hcap6 hcup3
    have p6cap : EndingPath c.cup false u p1 6 :=
      endingPath_drop_first (ActualRanks.rank_attained c.cup false u p1 hup1) (by omega) (by omega)
    have p3cup : EndingPath c.cup true u p1 3 :=
      endingPath_drop_first (ActualRanks.rank_attained c.cup true u p1 hup1) (by omega) (by omega)
    cases hcol3 : c.cup u p1 p2
    · exact c.avoids_of_noCap noCap p1 p2 hp2n (.step p6cap h12 hcol3)
    · exact c.avoids_of_noCup noCup p4 p5 hp5n
        (.step (.step (.step (.step p3cup h12 hcol3) h23 c123) h34 c234) h45 c345)
  exact n875_of_n857 n857 _ (restrict c A)
    (restrict_no_cap c A (bal_subset_no_cap7 c noCap A))
    (restrict_no_cup c A hnoCup5)
    (restrict_no_octagon c A noOct)

/-! ### Row 6: `F4 = {f_0 ≤ 3}` (`N(8, 7, 5)`-class via `n875_of_n857`) -/

theorem f4_row {C n : ℕ} (n857 : N857Bound C) (c : Configuration n)
    (noCap : ¬ c.HasCap 7) (noCup : ¬ c.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    56 - C ≤ (F4 \ c.occupied noCap noCup).card := by
  rw [← F4_card]
  apply bal_row_of_owners_le c noCap noCup F4
  let A := Finset.univ.filter (fun v => c.balancedOwner noCap noCup v ∈ F4)
  have hcol : ∀ {a : ℕ}, a ∈ natSet A → a < n ∧ ActualRanks.column c.cup a 0 ≤ 3 := by
    intro a ha
    have an := Finset.mem_range.mp (natSet_bounded _ ha)
    have hm := (Finset.mem_filter.mp ((natSet_member _ ⟨a, an⟩).mp ha)).2
    simp only [F4, Finset.mem_filter, Finset.mem_univ, true_and, bal_owner_profile c noCap noCup ⟨a, an⟩,
      f4Profile, decide_eq_true_eq] at hm
    exact ⟨an, by simpa [List.ofFn_succ] using hm⟩
  have hnoCup5 : ¬ (colorConfig c.cup true).HasNCup 5 (natSet A) := by
    rintro ⟨xs, ⟨cup, len⟩, inside⟩
    obtain ⟨p1, p2, p3, p4, p5, rfl⟩ := five_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cup
    obtain ⟨h12, c123, h23, c234, h34, c345, h45⟩ := cup
    obtain ⟨_, hp5_0⟩ := hcol (inside p5 (by simp))
    have p5cup : EndingPath c.cup true p4 p5 5 :=
      .step (.step (.step (.pair h12) h23 c123) h34 c234) h45 c345
    have hge := bal_col_ge_of_paths (i := 0) (k := 4) h45 (.pair h45) p5cup
    omega
  exact n875_of_n857 n857 _ (restrict c A)
    (restrict_no_cap c A (bal_subset_no_cap7 c noCap A))
    (restrict_no_cup c A hnoCup5)
    (restrict_no_octagon c A noOct)

end ES301Rows
