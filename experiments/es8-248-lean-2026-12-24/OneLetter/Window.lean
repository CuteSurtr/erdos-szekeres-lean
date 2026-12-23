import OneLetter.System
import L13.WordDeletion

/-!
# From words to window systems

Words are lists of Booleans with `A` entries `true` and `B` entries `false`; letter `l` (`1 ≤ l ≤ A + B`) of the word
is the entry number `l - 1`.  A one-letter window is given by a block `a, ..., a+k-1` of consecutive letters and a set
`D` of further letters, all between `2` and `A + B - 1`; its words are the words of the rows `R_C`, `C = D + y`.
-/

open L13.WordDeletion

namespace OneLetter

/-- The letters (counted from 1) of a word. -/
def letters (w : List Bool) : Finset ℕ :=
  (Finset.Icc 1 w.length).filter fun l => w.getD (l - 1) false = true

/-- The words of the row `R_C`: `C + x` for `x` not in `C`, and `C + 1 + S - c` for `c` in `C`. -/
def InRow (S : ℕ) (C W : Finset ℕ) : Prop :=
  (∃ x ∈ Finset.Icc 1 S, x ∉ C ∧ W = insert x C) ∨ (∃ c ∈ C, W = (insert 1 (insert S C)).erase c)

/-- The words of the one-letter window with block `a, ..., a+k-1` and fixed letters `D`. -/
def InWindow (S : ℕ) (D : Finset ℕ) (a k : ℕ) (W : Finset ℕ) : Prop :=
  ∃ y ∈ Finset.Ico a (a + k), InRow S (insert y D) W

/-- Block and fixed letters are middle letters, and they are disjoint. -/
structure IsWindow (S : ℕ) (D : Finset ℕ) (a k : ℕ) : Prop where
  pos : 1 ≤ k
  low : 2 ≤ a
  high : a + k ≤ S
  mid : ∀ d ∈ D, 2 ≤ d ∧ d < S
  disj : ∀ d ∈ D, ¬ (a ≤ d ∧ d < a + k)

/-! ### Counting letters -/

def cnt (W : Finset ℕ) (m : ℕ) : ℕ := (W.filter (· ≤ m)).card

theorem x_eq_cnt (w : List Bool) (m : ℕ) (hm : m ≤ w.length) : x w m = cnt (letters w) m := by
  induction m with
  | zero =>
    simp only [x, List.take_zero, List.count_nil, cnt]
    symm; rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
    intro l hl; simp only [letters, Finset.mem_filter, Finset.mem_Icc] at hl; omega
  | succ m ih =>
    have hm' : m < w.length := by omega
    have ih := ih (by omega)
    have split : (letters w).filter (· ≤ m + 1) =
        if w[m] = true then insert (m + 1) ((letters w).filter (· ≤ m)) else (letters w).filter (· ≤ m) := by
      ext l
      split_ifs with h
      · simp only [Finset.mem_filter, Finset.mem_insert, letters, Finset.mem_Icc]
        constructor
        · rintro ⟨⟨h1, h2⟩, h3⟩
          rcases Nat.lt_or_ge m l with h4 | h4
          · left; omega
          · right; exact ⟨⟨h1, h2⟩, h4⟩
        · rintro (rfl | ⟨h1, h2⟩)
          · refine ⟨⟨by omega, ?_⟩, le_rfl⟩
            simp [List.getElem?_eq_getElem hm', h]
          · exact ⟨h1, by omega⟩
      · simp only [Finset.mem_filter, letters, Finset.mem_Icc]
        constructor
        · rintro ⟨⟨h1, h2⟩, h3⟩
          refine ⟨⟨h1, h2⟩, ?_⟩
          by_contra h4
          obtain rfl : l = m + 1 := by omega
          simp [List.getElem?_eq_getElem hm', h] at h2
        · rintro ⟨h1, h2⟩; exact ⟨h1, by omega⟩
    unfold cnt x at *
    rw [split, List.take_succ_eq_append_getElem hm', List.count_append, ih]
    split_ifs with h
    · rw [Finset.card_insert_of_notMem (by simp)]; simp [h]
    · simp [h]

theorem cnt_insert {W : Finset ℕ} {l : ℕ} (h : l ∉ W) (m : ℕ) :
    cnt (insert l W) m = cnt W m + if l ≤ m then 1 else 0 := by
  unfold cnt
  rw [Finset.filter_insert]
  split_ifs with h1
  · rw [Finset.card_insert_of_notMem (by simp [h])]
  · rfl

theorem cnt_erase {W : Finset ℕ} {l : ℕ} (h : l ∈ W) (m : ℕ) :
    cnt (W.erase l) m + (if l ≤ m then 1 else 0) = cnt W m := by
  have := cnt_insert (Finset.notMem_erase l W) m
  rw [Finset.insert_erase h] at this
  exact this.symm

theorem cnt_mono (D : Finset ℕ) {m m' : ℕ} (h : m ≤ m') : cnt D m ≤ cnt D m' :=
  Finset.card_le_card fun x hx => by
    simp only [Finset.mem_filter] at hx ⊢; exact ⟨hx.1, hx.2.trans h⟩

theorem cnt_succ (D : Finset ℕ) (m : ℕ) : cnt D (m + 1) = cnt D m + if m + 1 ∈ D then 1 else 0 := by
  unfold cnt
  have : D.filter (· ≤ m + 1) = if m + 1 ∈ D then insert (m + 1) (D.filter (· ≤ m)) else D.filter (· ≤ m) := by
    ext l
    split_ifs with h
    · simp only [Finset.mem_filter, Finset.mem_insert]
      constructor
      · rintro ⟨h1, h2⟩
        rcases Nat.lt_or_ge m l with h3 | h3
        · left; omega
        · right; exact ⟨h1, h3⟩
      · rintro (rfl | ⟨h1, h2⟩)
        · exact ⟨h, le_rfl⟩
        · exact ⟨h1, by omega⟩
    · simp only [Finset.mem_filter]
      constructor
      · rintro ⟨h1, h2⟩
        refine ⟨h1, ?_⟩
        by_contra h3
        obtain rfl : l = m + 1 := by omega
        exact h h1
      · rintro ⟨h1, h2⟩; exact ⟨h1, by omega⟩
  rw [this]
  split_ifs with h
  · rw [Finset.card_insert_of_notMem (by simp)]
  · rfl

theorem cnt_slope (D : Finset ℕ) {m m' : ℕ} (h : m ≤ m') : m + cnt D m' ≤ m' + cnt D m := by
  induction m', h using Nat.le_induction with
  | base => rfl
  | succ j _ ih => rw [cnt_succ]; split_ifs <;> omega

/-- The slope is strict when a letter outside `D` lies in between. -/
theorem cnt_strict (D : Finset ℕ) {m l m' : ℕ} (h1 : m < l) (h2 : l ≤ m') (hl : l ∉ D) :
    m + 1 + cnt D m' ≤ m' + cnt D m := by
  obtain ⟨j, rfl⟩ : ∃ j, l = j + 1 := ⟨l - 1, by omega⟩
  have a := cnt_slope D (show m ≤ j by omega)
  have b := cnt_slope D h2
  have c := cnt_succ D j
  rw [if_neg hl] at c
  omega

theorem cnt_const (D : Finset ℕ) {m m' : ℕ} (h : m ≤ m') (hD : ∀ l, m < l → l ≤ m' → l ∉ D) :
    cnt D m' = cnt D m := by
  induction m', h using Nat.le_induction with
  | base => rfl
  | succ j hj ih =>
    rw [cnt_succ, if_neg (hD (j + 1) (by omega) le_rfl), ih fun l h1 h2 => hD l h1 (by omega)]; rfl

/-! ### The four numbers of a window word -/

/-- `Z = [zl, zh)`, `T = [tl, th)`: the diagonals on which the word has the smallest and the largest level. -/
structure Shape (S a k : ℕ) where
  zl : ℕ
  zh : ℕ
  tl : ℕ
  th : ℕ
  h1 : 1 ≤ zl
  h2 : zl ≤ zh
  h3 : zh < a + k
  h4 : a ≤ tl
  h5 : tl ≤ th
  h6 : th ≤ S
  /-- the word is High-B unless `zl = 1` -/
  h7 : 1 < zl → zl < a ∧ a ≤ zh ∧ tl = S
  /-- the word is Low-B unless `th = S` -/
  h8 : th < S → zl = zh ∧ a + k ≤ th ∧ tl < a + k
  h9 : zh < tl
  /-- only `rho` has no letter pair that meets the block -/
  h10 : zh < a → a + k ≤ tl → zl = zh ∧ tl = th

/-- The table of the four numbers. -/
theorem exists_shape {S a k : ℕ} {D W : Finset ℕ} (hw : IsWindow S D a k) (h : InWindow S D a k W) :
    ∃ q : Shape S a k, ∀ m, 1 ≤ m → m < S →
      cnt W m + (if q.zl ≤ m ∧ m < q.zh then 1 else 0) = cnt D m + 1 + (if q.tl ≤ m ∧ m < q.th then 1 else 0) := by
  obtain ⟨y, hy, h⟩ := h
  rw [Finset.mem_Ico] at hy
  have low := hw.low
  have high := hw.high
  have yD : y ∉ D := fun h => hw.disj y h hy
  rcases h with ⟨x, hx, hxC, rfl⟩ | ⟨c, hc, rfl⟩
  · rw [Finset.mem_Icc] at hx
    have hxy : x ≠ y := fun h => hxC (by simp [h])
    have form (m : ℕ) : cnt (insert x (insert y D)) m =
        cnt D m + (if y ≤ m then 1 else 0) + (if x ≤ m then 1 else 0) := by
      rw [cnt_insert hxC, cnt_insert yD]
    rcases lt_or_gt_of_ne hxy with h | h
    · refine ⟨⟨1, x, y, S, le_rfl, hx.1, by omega, hy.1, by omega, le_rfl, by omega, by omega, by omega, by omega⟩, ?_⟩
      intro m m1 mS; rw [form]; simp only; split_ifs <;> omega
    · refine ⟨⟨1, y, x, S, le_rfl, by omega, hy.2, by omega, hx.2, le_rfl, by omega, by omega, by omega, by omega⟩, ?_⟩
      intro m m1 mS; rw [form]; simp only; split_ifs <;> omega
  · have oneD : 1 ∉ insert S (insert y D) := by
      simp only [Finset.mem_insert, not_or]
      exact ⟨by omega, by omega, fun h => by have := hw.mid 1 h; omega⟩
    have SD : S ∉ insert y D := by
      simp only [Finset.mem_insert, not_or]
      exact ⟨by omega, fun h => by have := hw.mid S h; omega⟩
    have hc' : c ∈ insert 1 (insert S (insert y D)) := Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hc)
    have form (m : ℕ) (m1 : 1 ≤ m) (mS : m < S) : cnt ((insert 1 (insert S (insert y D))).erase c) m +
        (if c ≤ m then 1 else 0) = cnt D m + 1 + (if y ≤ m then 1 else 0) := by
      rw [cnt_erase hc', cnt_insert oneD, cnt_insert SD, cnt_insert yD, if_neg (show ¬ S ≤ m by omega), if_pos m1]
      omega
    rcases Finset.mem_insert.mp hc with rfl | hcD
    · refine ⟨⟨1, 1, S, S, le_rfl, le_rfl, by omega, by omega, le_rfl, le_rfl, by omega, by omega, by omega, by omega⟩, ?_⟩
      intro m m1 mS; have := form m m1 mS; simp only; split_ifs at this ⊢ <;> omega
    · have c1 := hw.mid c hcD
      have c2 := hw.disj c hcD
      rcases Nat.lt_or_ge c a with h | h
      · refine ⟨⟨c, y, S, S, by omega, by omega, hy.2, by omega, le_rfl, le_rfl, by omega, by omega, by omega, by omega⟩, ?_⟩
        intro m m1 mS; have := form m m1 mS; simp only; split_ifs at this ⊢ <;> omega
      · refine ⟨⟨1, 1, y, c, le_rfl, le_rfl, by omega, hy.1, by omega, by omega, by omega, by omega, by omega, by omega⟩, ?_⟩
        intro m m1 mS; have := form m m1 mS; simp only; split_ifs at this ⊢ <;> omega

end OneLetter
