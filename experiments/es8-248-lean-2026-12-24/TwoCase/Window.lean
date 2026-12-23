import TwoCase.System

/-!
# Rows and one-letter windows of a labelled system

`letters s` is the set of letters of a Boolean word `s` of length `S`: letter `l` stands at position `S - l`.
`InRow` and `WindowCap` are written for `L13.WordDeletion.Admissible`, the interface of the existing development.
`WindowCap 1 7` (the row lemma, for every labelled system) is proved here. `WindowCap k m` for `k ≥ 2` is an input.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase

/-- Eight points in x-order such that the colour of every triple depends only on its middle point are in convex position.
(Second half of the proof of `ES8H3.row_card_le_seven`.) -/
theorem octagon_of_middle_colour {n : ℕ} (c : Configuration n) (v : Fin 8 → Fin n) (hv_mono : StrictMono v)
    (isRed : Fin 8 → Bool)
    (hcolor : ∀ i j l : Fin 8, i < j → j < l →
      (isRed j = true → 0 < orient (c.point (v i)) (c.point (v j)) (c.point (v l))) ∧
      (isRed j = false → orient (c.point (v i)) (c.point (v j)) (c.point (v l)) < 0)) :
    HasConvexNGon 8 (Finset.univ.image c.point) := by
  classical
  by_contra noOct
  -- Build cyclic 8-list: [0] ++ L ++ [7] ++ U.reverse
  let mid : List (Fin 8) := [1, 2, 3, 4, 5, 6]
  let L : List (Fin 8) := mid.filter (fun i => isRed i)
  let U : List (Fin 8) := mid.filter (fun i => !isRed i)
  let cyc : List (Fin 8) := [0] ++ L ++ [7] ++ U.reverse
  have hmid_sorted : mid.Pairwise (· < ·) := by decide
  have hmid_nodup : mid.Nodup := by decide
  have hLU_len : L.length + U.length = 6 := by
    have haux : ∀ (l : List (Fin 8)), (l.filter isRed).length + (l.filter (fun i => !isRed i)).length = l.length := by
      intro l; induction l with
      | nil => simp
      | cons x xs ih => cases h : isRed x <;> simp [h] <;> omega
    simpa [L, U, mid] using haux mid
  have hcyc_len : cyc.length = 8 := by
    simp [cyc, List.length_append, List.length_reverse]; omega
  -- Key position helper: give each element of `Fin 8` a rank in `cyc` or simply compare positions!
  -- Even simpler: define `tag : Fin 8 → Bool` where `tag 0 = true, tag 7 = true`, `tag i = isRed i` for middle.
  -- Notice `cyc` is strictly sorted by the linear order:
  --   lower elements (0, L, 7) first in increasing `Fin 8` order, then upper elements (U) in decreasing `Fin 8` order!
  let lower (i : Fin 8) : Bool := decide (i = 0 ∨ i = 7) || isRed i
  let cycLt (a b : Fin 8) : Prop :=
    (lower a = true ∧ lower b = true ∧ a < b) ∨
    (lower a = true ∧ lower b = false) ∨
    (lower a = false ∧ lower b = false ∧ b < a)
  have hL_low : ∀ x ∈ L, lower x = true ∧ (0 : Fin 8) < x ∧ x < 7 := by
    intro x hx
    have ⟨hm, hr⟩ := List.mem_filter.mp hx
    have hbd : (0 : Fin 8) < x ∧ x < 7 := by
      simp [mid] at hm; rcases hm with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
    exact ⟨by simp [lower, hr], hbd⟩
  have hU_up : ∀ x ∈ U, lower x = false ∧ (0 : Fin 8) < x ∧ x < 7 := by
    intro x hx
    have ⟨hm, hr⟩ := List.mem_filter.mp hx
    have hbd : (0 : Fin 8) < x ∧ x < 7 := by
      simp [mid] at hm; rcases hm with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
    have h0 : x ≠ 0 := ne_of_gt hbd.1
    have h7 : x ≠ 7 := ne_of_lt hbd.2
    have hred : isRed x = false := by cases h : isRed x <;> simp_all
    exact ⟨by simp [lower, h0, h7, hred], hbd⟩
  have hcyc_pw : cyc.Pairwise cycLt := by
    have hL_pw : L.Pairwise (· < ·) := hmid_sorted.filter _
    have hU_pw : U.Pairwise (· < ·) := hmid_sorted.filter _
    have hUr_pw : U.reverse.Pairwise (· > ·) := List.pairwise_reverse.mpr hU_pw
    have h0L7 : ([0] ++ L ++ [7]).Pairwise (· < ·) := by
      rw [List.pairwise_append, List.pairwise_append]
      refine ⟨⟨by simp, hL_pw, fun a ha b hb => ?_⟩, by simp, fun a ha b hb => ?_⟩
      · simp at ha; subst ha; exact (hL_low b hb).2.1
      · simp at hb; subst hb
        rcases List.mem_append.mp ha with h0 | hL
        · simp at h0; subst h0; decide
        · exact (hL_low a hL).2.2
    have h0L7_low : ∀ x ∈ [0] ++ L ++ [7], lower x = true := by
      intro x hx
      rcases List.mem_append.mp hx with hx1 | hx7
      · rcases List.mem_append.mp hx1 with hx0 | hxL
        · simp at hx0; subst hx0; simp [lower]
        · exact (hL_low x hxL).1
      · simp at hx7; subst hx7; simp [lower]
    rw [show cyc = ([0] ++ L ++ [7]) ++ U.reverse by rfl, List.pairwise_append]
    refine ⟨h0L7.imp_of_mem fun {a b} ha hb ab => Or.inl ⟨h0L7_low a ha, h0L7_low b hb, ab⟩,
      hUr_pw.imp_of_mem fun {a b} ha hb ab => Or.inr (Or.inr ⟨(hU_up a (List.mem_reverse.mp ha)).1,
        (hU_up b (List.mem_reverse.mp hb)).1, ab⟩),
      fun a ha b hb => Or.inr (Or.inl ⟨h0L7_low a ha, (hU_up b (List.mem_reverse.mp hb)).1⟩)⟩
  let idx : Fin 8 → Fin 8 := fun i => cyc.get ⟨i.val, by omega⟩
  have hidx_lt : ∀ i j : Fin 8, i < j → cycLt (idx i) (idx j) := fun i j ij =>
    List.Sorted.rel_get_of_lt hcyc_pw ij
  have hcycLt_irrefl : ∀ a, ¬ cycLt a a := by
    intro a h; rcases h with ⟨_, _, h⟩ | ⟨h1, h2⟩ | ⟨_, _, h⟩ <;> simp_all
  have hidx_inj : Function.Injective idx := by
    intro i j eq
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact False.elim (hcycLt_irrefl _ (eq ▸ hidx_lt i j hij))
    · rfl
    · exact False.elim (hcycLt_irrefl _ (eq ▸ hidx_lt j i hji))
  let f : Fin 8 → Fin n := fun i => v (idx i)
  have hf_inj : Function.Injective f := hv_mono.injective.comp hidx_inj
  have hp_inj : Function.Injective c.point := fun _ _ eq => c.xOrder.injective (congrArg (· 0) eq)
  apply noOct
  apply hasConvexNGon_of_positive_cycle (by omega) c.point hp_inj ⟨f, hf_inj⟩
    (fun _ => Finset.mem_image_of_mem c.point (Finset.mem_univ _))
  intro i j l hij hjl
  -- Let a = idx i, b = idx j, d = idx l. We have cycLt a b, cycLt b d, cycLt a d.
  have hab := hidx_lt i j hij
  have hbd := hidx_lt j l hjl
  have had := hidx_lt i l (lt_trans hij hjl)
  set a := idx i; set b := idx j; set d := idx l
  change 0 < orient (c.point (v a)) (c.point (v b)) (c.point (v d))
  change cycLt a b at hab
  change cycLt b d at hbd
  change cycLt a d at had
  have hmid_isRed (x : Fin 8) (hx0 : x ≠ 0) (hx7 : x ≠ 7) : lower x = isRed x := by
    simp [lower, hx0, hx7]
  have hlow_zero : ∀ x : Fin 8, lower x = false → x ≠ 0 ∧ x ≠ 7 := by
    intro x hx; constructor <;> rintro rfl <;> simp [lower] at hx
  have horient_dab : orient (c.point (v a)) (c.point (v b)) (c.point (v d)) =
      orient (c.point (v d)) (c.point (v a)) (c.point (v b)) := by unfold orient; ring
  have horient_dba : orient (c.point (v a)) (c.point (v b)) (c.point (v d)) =
      - orient (c.point (v d)) (c.point (v b)) (c.point (v a)) := by unfold orient; ring
  -- Case split on (lower a, lower b, lower d):
  -- Since cycLt prevents false before true, only 4 combinations are possible!
  rcases hab with ⟨haT, hbT, hab_lt⟩ | ⟨haT, hbF⟩ | ⟨haF, hbF, hba_lt⟩
  · rcases hbd with ⟨_, hdT, hbd_lt⟩ | ⟨_, hdF⟩ | ⟨hbF, _, _⟩
    · -- (T, T, T): a < b < d, b is strictly between a and d, so b ≠ 0, 7 and lower b = true => isRed b = true!
      have hb0 : b ≠ 0 := fun h => Fin.not_lt_zero _ (h ▸ hab_lt)
      have hb7 : b ≠ 7 := fun h => by have := congrArg Fin.val h; have : b.val < d.val := hbd_lt; omega
      have hrb : isRed b = true := by rw [← hmid_isRed b hb0 hb7]; exact hbT
      exact (hcolor a b d hab_lt hbd_lt).1 hrb
    · -- (T, T, F): a < b, d is upper (0 < d < 7). Compare d with a and b!
      have ⟨hd0, hd7⟩ := hlow_zero d hdF
      have hrd : isRed d = false := by rw [← hmid_isRed d hd0 hd7]; exact hdF
      rcases lt_trichotomy d b with hdb | hdb_eq | hbd_lt
      · rcases lt_trichotomy d a with hda | hda_eq | had_lt
        · -- d < a < b: middle is a (lower = T => isRed a = T), orient a b d = orient d a b > 0!
          have ha0 : a ≠ 0 := fun h => Fin.not_lt_zero _ (h ▸ hda)
          have ha7 : a ≠ 7 := fun h => by have := congrArg Fin.val h; have : a.val < b.val := hab_lt; omega
          have hra : isRed a = true := by rw [← hmid_isRed a ha0 ha7]; exact haT
          rw [horient_dab]
          exact (hcolor d a b hda hab_lt).1 hra
        · rw [hda_eq] at hdF; simp [haT] at hdF
        · -- a < d < b: middle is d (isRed d = F => orient a d b < 0 => orient a b d > 0)!
          have hneg := (hcolor a d b had_lt hdb).2 hrd
          rw [orient_swap]; linarith
      · rw [hdb_eq] at hdF; simp [hbT] at hdF
      · -- a < b < d: middle is b (lower = T => isRed b = T), orient a b d > 0!
        have hb0 : b ≠ 0 := fun h => Fin.not_lt_zero _ (h ▸ hab_lt)
        have hb7 : b ≠ 7 := fun h => by have := congrArg Fin.val h; have : b.val < d.val := hbd_lt; omega
        have hrb : isRed b = true := by rw [← hmid_isRed b hb0 hb7]; exact hbT
        exact (hcolor a b d hab_lt hbd_lt).1 hrb
    · simp [hbT] at hbF
  · rcases hbd with ⟨hbT, _, _⟩ | ⟨hbT, _⟩ | ⟨_, hdF, hdb_lt⟩
    · simp [hbF] at hbT
    · simp [hbF] at hbT
    · -- (T, F, F): d < b, both b, d upper; a is lower. Compare a with d < b!
      have ⟨hb0, hb7⟩ := hlow_zero b hbF
      have ⟨hd0, hd7⟩ := hlow_zero d hdF
      have hrb : isRed b = false := by rw [← hmid_isRed b hb0 hb7]; exact hbF
      have hrd : isRed d = false := by rw [← hmid_isRed d hd0 hd7]; exact hdF
      rcases lt_trichotomy a d with had_lt | had_eq | hda_lt
      · -- a < d < b: middle is d (isRed d = F => orient a d b < 0 => orient a b d > 0)!
        have hneg := (hcolor a d b had_lt hdb_lt).2 hrd
        rw [orient_swap]; linarith
      · rw [had_eq] at haT; simp [hdF] at haT
      · rcases lt_trichotomy a b with hab_lt | hab_eq | hba_lt
        · -- d < a < b: middle is a (lower = T => isRed a = T), orient a b d = orient d a b > 0!
          have ha0 : a ≠ 0 := fun h => Fin.not_lt_zero _ (h ▸ hda_lt)
          have ha7 : a ≠ 7 := fun h => by have := congrArg Fin.val h; have : a.val < b.val := hab_lt; omega
          have hra : isRed a = true := by rw [← hmid_isRed a ha0 ha7]; exact haT
          rw [horient_dab]
          exact (hcolor d a b hda_lt hab_lt).1 hra
        · rw [hab_eq] at haT; simp [hbF] at haT
        · -- d < b < a: middle is b (isRed b = F => orient d b a < 0 => orient a b d > 0)!
          have hneg := (hcolor d b a hdb_lt hba_lt).2 hrb
          linarith
  · rcases hbd with ⟨hbT, _, _⟩ | ⟨hbT, _⟩ | ⟨_, hdF, hdb_lt⟩
    · simp [hbF] at hbT
    · simp [hbF] at hbT
    · -- (F, F, F): d < b < a, middle is b (isRed b = F => orient d b a < 0 => orient a b d > 0)!
      have ⟨hb0, hb7⟩ := hlow_zero b hbF
      have hrb : isRed b = false := by rw [← hmid_isRed b hb0 hb7]; exact hbF
      have hneg := (hcolor d b a hdb_lt hba_lt).2 hrb
      linarith

/-! ### Letters -/

/-- The set of letters of a word of length `S`; position `p` carries the letter `S - p`. -/
def letters (s : List Bool) : Finset ℕ :=
  (Finset.Icc 1 s.length).filter fun l => s.getD (s.length - l) false = true

/-- The word `W` lies in the row `R_C`: `W = C + x` with `x` not in `C`, or `W = C + 1 + S - y` with `y` in `C`. -/
def InRow (S : ℕ) (C W : Finset ℕ) : Prop :=
  (∃ x, x ∉ C ∧ W = insert x C) ∨ (∃ y ∈ C, W = (insert 1 (insert S C)).erase y)

/-- **Input shape.** In every labelled system of a box `A × B` with `A + B ≤ 11`, on real points without convex octagon,
every one-letter window with `k` rows (`D` with `A - 2` letters, block `a, …, a+k-1`, both inside `2..A+B-1`, disjoint)
holds at most `m` points. -/
def WindowCap (k m : ℕ) : Prop :=
  ∀ (A B n : ℕ) (c : Configuration n) (s : Fin n → List Bool) (f : Fin n → Fin n → ℕ × ℕ), A + B ≤ 11 →
    ¬ HasConvexNGon 8 (Finset.univ.image c.point) →
    Admissible (· < ·) (fun u v z : Fin n => c.cup u v z = false) (fun u v z : Fin n => c.cup u v z = true) s A B f →
    ∀ (D : Finset ℕ) (a : ℕ), D.card + 2 = A → D ⊆ Finset.Icc 2 (A + B - 1) →
      Finset.Ico a (a + k) ⊆ Finset.Icc 2 (A + B - 1) → Disjoint D (Finset.Ico a (a + k)) →
      (∀ v, ∃ y ∈ Finset.Ico a (a + k), InRow (A + B) (insert y D) (letters (s v))) → n ≤ m

/-- The prefix count of a word counts its large letters. -/
theorem x_eq_card (s : List Bool) (k : ℕ) (hk : k ≤ s.length) :
    x s k = ((letters s).filter fun l => s.length - k < l).card := by
  classical
  induction k with
  | zero =>
    have : ((letters s).filter fun l => s.length - 0 < l) = ∅ := by
      ext l; simp only [letters, Finset.mem_filter, Finset.mem_Icc, Finset.notMem_empty, iff_false]; omega
    rw [this]; simp [x]
  | succ k ih =>
    have ih := ih (by omega)
    have step : x s (k + 1) = x s k + if s.getD k false = true then 1 else 0 := by
      have hk' : k < s.length := by omega
      unfold x
      rw [List.take_succ_eq_append_getElem hk', List.count_append, List.getD_eq_getElem _ _ hk']
      cases s[k] <;> simp
    rw [step, ih]
    by_cases hb : s.getD k false = true
    · have : ((letters s).filter fun l => s.length - (k + 1) < l) =
          insert (s.length - k) ((letters s).filter fun l => s.length - k < l) := by
        ext l
        simp only [letters, Finset.mem_filter, Finset.mem_Icc, Finset.mem_insert]
        constructor
        · rintro ⟨⟨h1, h2⟩, h3⟩
          by_cases h : l = s.length - k
          · exact Or.inl h
          · exact Or.inr ⟨⟨h1, h2⟩, by omega⟩
        · rintro (rfl | ⟨h1, h2⟩)
          · exact ⟨⟨by omega, by rw [Nat.sub_sub_self (by omega)]; exact hb⟩, by omega⟩
          · exact ⟨h1, by omega⟩
      rw [this, Finset.card_insert_of_notMem (by simp), if_pos hb]
    · have : ((letters s).filter fun l => s.length - (k + 1) < l) =
          ((letters s).filter fun l => s.length - k < l) := by
        ext l
        simp only [letters, Finset.mem_filter, Finset.mem_Icc]
        constructor
        · rintro ⟨⟨h1, h2⟩, h3⟩
          refine ⟨⟨h1, h2⟩, ?_⟩
          by_contra h
          have : l = s.length - k := by omega
          subst this
          rw [Nat.sub_sub_self (by omega)] at h2
          exact hb h2
        · rintro ⟨h1, h2⟩; exact ⟨h1, by omega⟩
      rw [this, if_neg hb, Nat.add_zero]

/-! ### Rows of a labelled system hold at most seven points -/

/-- Letters of `C` that are at least `t`. -/
def above (C : Finset ℕ) (t : ℕ) : ℕ := (C.filter fun l => t ≤ l).card

theorem above_anti (C : Finset ℕ) {t t' : ℕ} (h : t ≤ t') : above C t' ≤ above C t :=
  Finset.card_le_card fun l hl => by
    simp only [Finset.mem_filter] at hl ⊢; exact ⟨hl.1, h.trans hl.2⟩

theorem above_lip (C : Finset ℕ) {t t' : ℕ} (h : t ≤ t') : above C t ≤ above C t' + (t' - t) := by
  classical
  have : (C.filter fun l => t ≤ l) ⊆ (C.filter fun l => t' ≤ l) ∪ Finset.Ico t t' := fun l hl => by
    simp only [Finset.mem_filter, Finset.mem_union, Finset.mem_Ico] at hl ⊢
    by_cases h' : t' ≤ l
    · exact Or.inl ⟨hl.1, h'⟩
    · exact Or.inr ⟨hl.2, by omega⟩
  have := (Finset.card_le_card this).trans (Finset.card_union_le _ _)
  simpa [above, Nat.card_Ico] using this

theorem above_insert {C : Finset ℕ} {x : ℕ} (hx : x ∉ C) (t : ℕ) :
    above (insert x C) t = above C t + if t ≤ x then 1 else 0 := by
  classical
  unfold above
  rw [Finset.filter_insert]
  split
  · rw [Finset.card_insert_of_notMem (by simp [hx])]
  · rfl

theorem above_erase {C : Finset ℕ} {y : ℕ} (hy : y ∈ C) (t : ℕ) :
    above (C.erase y) t + (if t ≤ y then 1 else 0) = above C t := by
  have := above_insert (Finset.notMem_erase y C) t
  rw [Finset.insert_erase hy] at this
  exact this.symm

theorem windowCap_one : WindowCap 1 7 := by
  classical
  intro A B n c s f _ oct S D a hD hD2 hF hdis hrow
  by_contra hbig
  let C := insert a D
  have haF : a ∈ Finset.Ico a (a + 1) := by simp
  have haD : a ∉ D := fun h => Finset.disjoint_left.mp hdis h haF
  have hCM : C ⊆ Finset.Icc 2 (A + B - 1) := Finset.insert_subset (hF haF) hD2
  have len (v) : (s v).length = A + B := list_length_of_counts _ _ _ (S.counts v).1 (S.counts v).2
  have row (v) : InRow (A + B) C (letters (s v)) := by
    obtain ⟨y, hy, h⟩ := hrow v
    have : y = a := by simp at hy; omega
    subst this; exact h
  have h1C : 1 ∉ C := fun h => by have := Finset.mem_Icc.mp (hCM h); omega
  have hSC : A + B ∉ insert 1 C := fun h => by
    rcases Finset.mem_insert.mp h with h | h
    · have := Finset.mem_Icc.mp (hF haF); omega
    · have := Finset.mem_Icc.mp (hCM h); have := Finset.mem_Icc.mp (hF haF); omega
  -- `red v`: the word has the form `C + x`
  let red (v : Fin n) : Prop := ∃ x, x ∉ C ∧ letters (s v) = insert x C
  -- number of letters `≥ t` of a word of the row, for `2 ≤ t ≤ A + B`
  have cnt' (v : Fin n) : (∃ x, ∀ t, 2 ≤ t → t ≤ A + B → above (letters (s v)) t = above C t + if t ≤ x then 1 else 0) ∧ red v ∨
      (∃ y, ∀ t, 2 ≤ t → t ≤ A + B → above (letters (s v)) t + (if t ≤ y then 1 else 0) = above C t + 1) ∧ ¬ red v := by
    by_cases hr : red v
    · obtain ⟨x, hx, h⟩ := id hr
      exact Or.inl ⟨⟨x, fun t _ _ => by rw [h, above_insert hx]⟩, hr⟩
    · rcases row v with ⟨x, hx, h⟩ | ⟨y, hy, h⟩
      · exact absurd ⟨x, hx, h⟩ hr
      · refine Or.inr ⟨⟨y, fun t h2 ht => ?_⟩, hr⟩
        have e : letters (s v) = (insert (A + B) (insert 1 C)).erase y := by rw [h, Finset.insert_comm]
        rw [e, above_erase (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hy)), above_insert hSC, above_insert h1C]
        simp [ht, show ¬ t ≤ 1 by omega]
  -- a label in terms of the threshold `t = b + A - a + 1`
  have edge {u v : Fin n} (uv : u < v) : ∃ t, 2 ≤ t ∧ t ≤ A + B ∧ above (letters (s u)) t < (f u v).1 ∧
      (f u v).1 ≤ above (letters (s v)) t ∧ t + (f u v).1 = (f u v).2 + A + 1 := by
    have e := S.edge uv
    have h1 := e.xpos; have h2 := e.xbound; have h3 := e.ypos; have h4 := e.ybound
    have hs := e.source; have ht := e.target
    have hx (w : Fin n) : x (s w) ((f u v).1 + B - (f u v).2) =
        above (letters (s w)) ((f u v).2 + A + 1 - (f u v).1) := by
      rw [x_eq_card _ _ (by rw [len]; omega), len]
      unfold above
      congr 1
      ext l; simp only [Finset.mem_filter]
      refine and_congr_right fun _ => ?_
      omega
    rw [hx] at hs ht
    exact ⟨_, by omega, by omega, hs, ht, by omega⟩
  have bound (v : Fin n) (t : ℕ) (h2 : 2 ≤ t) (ht : t ≤ A + B) :
      above C t ≤ above (letters (s v)) t ∧ above (letters (s v)) t ≤ above C t + 1 := by
    rcases cnt' v with ⟨⟨x, h⟩, _⟩ | ⟨⟨x, h⟩, _⟩
    · have := h t h2 ht; split at this <;> omega
    · have := h t h2 ht; split at this <;> omega
  have colour {u v z : Fin n} (uv : u < v) (vz : v < z) :
      (red v → c.cup u v z = true) ∧ (¬ red v → c.cup u v z = false) := by
    obtain ⟨t, t2, tS, a1, a2, a3⟩ := edge uv
    obtain ⟨t', t2', tS', b1, b2, b3⟩ := edge vz
    have c1 := bound u t t2 tS; have c2 := bound z t' t2' tS'
    have d1 := bound v t t2 tS; have d2 := bound v t' t2' tS'
    constructor
    · intro hr
      rcases cnt' v with ⟨⟨x, h⟩, _⟩ | ⟨_, hn⟩
      · have e1 := h t t2 tS; have e2 := h t' t2' tS'
        have tt : t ≤ t' := by split at e1 <;> split at e2 <;> omega
        have m := above_anti C tt
        cases hc : c.cup u v z with
        | true => rfl
        | false => have := S.cap_growth uv vz hc; omega
      · exact absurd hr hn
    · intro hr
      rcases cnt' v with ⟨_, hn⟩ | ⟨⟨x, h⟩, _⟩
      · exact absurd hn hr
      · have e1 := h t t2 tS; have e2 := h t' t2' tS'
        have tt : t' ≤ t := by split at e1 <;> split at e2 <;> omega
        have m := above_lip C tt
        have m' := above_anti C tt
        cases hc : c.cup u v z with
        | false => rfl
        | true => have := S.cup_growth uv vz hc; omega
  let v : Fin 8 → Fin n := fun i => ⟨i.val, by omega⟩
  have hv : StrictMono v := fun i j ij => ij
  refine oct (octagon_of_middle_colour c v hv (fun i => decide (red (v i))) fun i j l ij jl => ?_)
  have h := colour (hv ij) (hv jl)
  constructor
  · intro hr; exact (c.cup_true_iff _ _ _).mp (h.1 (by simpa using hr))
  · intro hr; exact (c.cup_false_iff _ _ _ (hv ij) (hv jl)).mp (h.2 (by simpa using hr))

/-! ### Letters of a height word -/

theorem path_getD (A B : ℕ) (h : ℕ → ℕ) (anti : Antitone h) (top : h 0 ≤ B) (p : ℕ) :
    (L13.Boundary.path A B h).getD p false = true ↔ ∃ i, i < A ∧ p + h i = i + B := by
  induction A generalizing B h p with
  | zero => simp [List.getD_eq_getElem?_getD, List.getElem?_replicate]; split <;> simp
  | succ A ih =>
    have anti' : Antitone fun i => h (i + 1) := fun i j ij => anti (by omega)
    have dec (i) : h (i + 1) ≤ h 0 := anti (by omega)
    rw [L13.Boundary.path_succ]
    rcases lt_trichotomy p (B - h 0) with hp | hp | hp
    · rw [List.getD_append _ _ _ _ (by simpa using hp)]
      constructor
      · simp [List.getD_eq_getElem?_getD, hp]
      · rintro ⟨i, _, hi⟩
        have := anti (Nat.zero_le i); omega
    · rw [List.getD_append_right _ _ _ _ (by simp; omega)]
      simp only [List.length_replicate, hp, Nat.sub_self, List.getD_cons_zero, true_iff]
      exact ⟨0, by omega, by omega⟩
    · rw [List.getD_append_right _ _ _ _ (by simp; omega)]
      obtain ⟨q, hq⟩ : ∃ q, p - (B - h 0) = q + 1 := ⟨p - (B - h 0) - 1, by omega⟩
      simp only [List.length_replicate, hq, List.getD_cons_succ]
      rw [ih (h 0) (fun i => h (i + 1)) anti' (dec 0)]
      constructor
      · rintro ⟨i, hi, e⟩; exact ⟨i + 1, by omega, by omega⟩
      · rintro ⟨i, hi, e⟩
        cases i with
        | zero => omega
        | succ i => exact ⟨i, by omega, by omega⟩

/-- Letters of a height word, from the largest to the smallest. -/
def lets : List ℕ → List ℕ
  | [] => []
  | x :: xs => (x + xs.length + 1) :: lets xs

theorem mem_lets {w : List ℕ} {l : ℕ} : l ∈ lets w ↔ ∃ i, i < w.length ∧ l + i = hgt w i + w.length := by
  induction w with
  | nil => simp [lets]
  | cons x xs ih =>
    simp only [lets, List.mem_cons, ih, List.length_cons]
    constructor
    · rintro (rfl | ⟨i, hi, e⟩)
      · exact ⟨0, by omega, by simp [hgt]; omega⟩
      · refine ⟨i + 1, by omega, ?_⟩
        have : hgt (x :: xs) (i + 1) = hgt xs i := by simp [hgt]
        omega
    · rintro ⟨i, hi, e⟩
      cases i with
      | zero => left; simp [hgt] at e; omega
      | succ i =>
        have : hgt (x :: xs) (i + 1) = hgt xs i := by simp [hgt]
        exact Or.inr ⟨i, by omega, by omega⟩

theorem length_lets (w : List ℕ) : (lets w).length = w.length := by
  induction w with
  | nil => rfl
  | cons x xs ih => simp [lets, ih]

theorem nodup_lets {w : List ℕ} (anti : ∀ i j, i ≤ j → hgt w j ≤ hgt w i) : (lets w).Nodup := by
  induction w with
  | nil => simp [lets]
  | cons x xs ih =>
    have e (i) : hgt (x :: xs) (i + 1) = hgt xs i := by simp [hgt]
    rw [lets, List.nodup_cons]
    refine ⟨?_, ih fun i j ij => by rw [← e, ← e]; exact anti _ _ (by omega)⟩
    rw [mem_lets]
    rintro ⟨i, hi, h⟩
    have := anti 0 (i + 1) (by omega)
    rw [e] at this
    simp [hgt] at this h
    omega

theorem letters_path {A B : ℕ} {w : List ℕ} (h : IsWord A B w) :
    letters (L13.Boundary.path A B (hgt w)) = (lets w).toFinset := by
  have anti : Antitone (hgt w) := fun i j ij => h.anti i j ij
  have cs := L13.Boundary.counts A B _ anti (h.le 0)
  have len := list_length_of_counts _ _ _ cs.1 cs.2
  ext l
  rw [letters, Finset.mem_filter, len, Finset.mem_Icc, path_getD A B _ anti (h.le 0), List.mem_toFinset, mem_lets, h.len]
  constructor
  · rintro ⟨⟨h1, h2⟩, i, hi, e⟩; exact ⟨i, hi, by omega⟩
  · rintro ⟨i, hi, e⟩
    have := h.le i
    exact ⟨⟨by omega, by omega⟩, i, hi, by omega⟩

/-! ### The computable window predicate -/

/-- `w` lies in the window with letters `D` and block `a, …, a+k-1` in the box with `S = A + B` letters. -/
def inWin (S : ℕ) (D : List ℕ) (a k : ℕ) (w : List ℕ) : Bool :=
  let r := (lets w).filter fun l => !D.contains l
  let inF := fun l => Nat.ble a l && Nat.blt l (a + k)
  (Nat.beq r.length 2 && r.any inF) ||
    ((lets w).contains 1 && (lets w).contains S &&
      match r.filter (fun l => !Nat.beq l 1 && !Nat.beq l S) with
      | [] => true
      | [y] => inF y
      | _ => false)

theorem inWin_sound {A B : ℕ} {D : List ℕ} {a k : ℕ} {w : List ℕ} (h : IsWord A B w) (hk : 0 < k)
    (nd : D.Nodup) (hD : D.length + 2 = A) (hD2 : D.toFinset ⊆ Finset.Icc 2 (A + B - 1))
    (hF : Finset.Ico a (a + k) ⊆ Finset.Icc 2 (A + B - 1)) (dis : Disjoint D.toFinset (Finset.Ico a (a + k)))
    (hw : inWin (A + B) D a k w = true) :
    ∃ y ∈ Finset.Ico a (a + k), InRow (A + B) (insert y D.toFinset) (lets w).toFinset := by
  classical
  set W := (lets w).toFinset with hW
  have cW : W.card = A := by rw [hW, List.toFinset_card_of_nodup (nodup_lets h.anti), length_lets, h.len]
  have cD : D.toFinset.card + 2 = A := by rw [List.toFinset_card_of_nodup nd, hD]
  have ha : a ∈ Finset.Ico a (a + k) := by simp; omega
  have hS := Finset.mem_Icc.mp (hF ha)
  set r := (lets w).filter fun l => !D.contains l with hr
  have ndr : r.Nodup := (nodup_lets h.anti).filter _
  have er : r.toFinset = W \ D.toFinset := by
    ext l; simp [hr, hW]
  unfold inWin at hw
  rw [← hr] at hw
  simp only [Bool.or_eq_true, Bool.and_eq_true, List.any_eq_true] at hw
  rcases hw with ⟨h2, y, hy, hyF⟩ | ⟨⟨h1, hS1⟩, hm⟩
  · -- `W = D + y + x`
    have h2 : r.length = 2 := Nat.eq_of_beq_eq_true h2
    have hyF : y ∈ Finset.Ico a (a + k) := by
      simp only [Nat.ble_eq, Nat.blt_eq] at hyF; exact Finset.mem_Ico.mpr hyF
    have c2 : (W \ D.toFinset).card = 2 := by rw [← er, List.toFinset_card_of_nodup ndr, h2]
    have hsub : D.toFinset ⊆ W := by
      have h3 := Finset.card_sdiff_add_card_inter W D.toFinset
      have h4 : W ∩ D.toFinset = D.toFinset :=
        Finset.eq_of_subset_of_card_le Finset.inter_subset_right (by omega)
      exact fun l hl => (Finset.mem_inter.mp (h4 ▸ hl)).1
    have hyW : y ∈ W \ D.toFinset := er ▸ List.mem_toFinset.mpr hy
    obtain ⟨x, hx⟩ : ∃ x, x ∈ (W \ D.toFinset).erase y :=
      Finset.card_pos.mp (by rw [Finset.card_erase_of_mem hyW]; omega)
    have ⟨hxy, hxW⟩ := Finset.mem_erase.mp hx
    have hx' := Finset.mem_sdiff.mp hxW; have hy' := Finset.mem_sdiff.mp hyW
    refine ⟨y, hyF, Or.inl ⟨x, by simp only [Finset.mem_insert, not_or]; exact ⟨hxy, hx'.2⟩, ?_⟩⟩
    symm
    apply Finset.eq_of_subset_of_card_le
    · exact Finset.insert_subset hx'.1 (Finset.insert_subset hy'.1 hsub)
    · rw [Finset.card_insert_of_notMem (by simp only [Finset.mem_insert, not_or]; exact ⟨hxy, hx'.2⟩),
        Finset.card_insert_of_notMem hy'.2]; omega
  · have h1 : 1 ∈ W := by simpa [hW] using h1
    have hS1 : A + B ∈ W := by simpa [hW] using hS1
    set q := r.filter fun l => !Nat.beq l 1 && !Nat.beq l (A + B) with hq
    have eq' (l) : l ∈ q ↔ l ∈ W ∧ l ∉ D.toFinset ∧ l ≠ 1 ∧ l ≠ A + B := by
      rw [hq, List.mem_filter, ← List.mem_toFinset, er, Finset.mem_sdiff]
      simp only [Bool.and_eq_true, Bool.not_eq_true', ne_eq, and_assoc]
      refine and_congr_right fun _ => and_congr_right fun _ => and_congr ?_ ?_ <;>
      · rw [← Bool.not_eq_true, Nat.beq_eq]
    -- in both cases `W ⊆ D + 1 + S + y` for some `y` of the block
    obtain ⟨y, hyF, hsub, hor⟩ : ∃ y ∈ Finset.Ico a (a + k), W ⊆ insert 1 (insert (A + B) (insert y D.toFinset)) ∧
        (y ∈ W ∨ W ⊆ insert 1 (insert (A + B) D.toFinset)) := by
      match hqq : q, hm with
      | [], _ =>
        have : W ⊆ insert 1 (insert (A + B) D.toFinset) := fun l hl => by
          by_contra hn
          simp only [Finset.mem_insert, not_or] at hn
          have := (eq' l).mpr ⟨hl, hn.2.2, hn.1, hn.2.1⟩
          simp at this
        refine ⟨a, ha, fun l hl => ?_, Or.inr this⟩
        have := this hl
        simp only [Finset.mem_insert] at this ⊢; tauto
      | [y], hm =>
        have hyF : y ∈ Finset.Ico a (a + k) := by
          simp only [Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq] at hm; exact Finset.mem_Ico.mpr hm
        refine ⟨y, hyF, fun l hl => ?_, Or.inl ((eq' y).mp (by simp)).1⟩
        by_contra hn
        simp only [Finset.mem_insert, not_or] at hn
        have := (eq' l).mpr ⟨hl, hn.2.2.2, hn.1, hn.2.1⟩
        simp at this
        exact hn.2.2.1 this
    have hyI := Finset.mem_Icc.mp (hF hyF)
    have hyD : y ∉ D.toFinset := fun h => Finset.disjoint_left.mp dis h hyF
    have hSC : A + B ∉ insert y D.toFinset := fun h => by
      rcases Finset.mem_insert.mp h with h | h
      · omega
      · have := Finset.mem_Icc.mp (hD2 h); omega
    have h1C : 1 ∉ insert (A + B) (insert y D.toFinset) := fun h => by
      rcases Finset.mem_insert.mp h with h | h
      · omega
      · rcases Finset.mem_insert.mp h with h | h
        · omega
        · have := Finset.mem_Icc.mp (hD2 h); omega
    set U := insert 1 (insert (A + B) (insert y D.toFinset)) with hU
    have cU : U.card = A + 1 := by
      rw [hU, Finset.card_insert_of_notMem h1C, Finset.card_insert_of_notMem hSC, Finset.card_insert_of_notMem hyD]; omega
    obtain ⟨z, hz⟩ : ∃ z, z ∈ U \ W := Finset.card_pos.mp (by
      have := Finset.card_sdiff_add_card_eq_card hsub; omega)
    have ⟨hzU, hzW⟩ := Finset.mem_sdiff.mp hz
    have hWz : W = U.erase z := by
      apply Finset.eq_of_subset_of_card_le
      · exact fun l hl => Finset.mem_erase.mpr ⟨fun e => hzW (e ▸ hl), hsub hl⟩
      · rw [Finset.card_erase_of_mem hzU, cU, cW]; omega
    refine ⟨y, hyF, Or.inr ⟨z, ?_, hWz⟩⟩
    rcases Finset.mem_insert.mp hzU with rfl | hz1
    · exact absurd h1 hzW
    · rcases Finset.mem_insert.mp hz1 with rfl | hz2
      · exact absurd hS1 hzW
      · exact hz2

theorem WindowCap.valid {k m A B : ℕ} (H : WindowCap k m) (hAB : A + B ≤ 11) {D : List ℕ} {a : ℕ} (hk : 0 < k)
    (nd : D.Nodup) (hD : D.length + 2 = A) (hD2 : D.toFinset ⊆ Finset.Icc 2 (A + B - 1))
    (hF : Finset.Ico a (a + k) ⊆ Finset.Icc 2 (A + B - 1)) (dis : Disjoint D.toFinset (Finset.Ico a (a + k))) :
    Valid A B (inWin (A + B) D a k) m := by
  intro n c w f oct S hw
  refine H A B n c _ _ hAB oct S.admissible D.toFinset a (by rw [List.toFinset_card_of_nodup nd, hD]) hD2 hF dis fun v => ?_
  rw [letters_path (S.word v)]
  exact inWin_sound (S.word v) hk nd hD hD2 hF dis (hw v)

/-! ### Capacities of the small boxes -/

/-- The boxes that carry the two capacity inputs, and the two boxes that follow from them. -/
theorem box_valid (h66 : N66Bound 54) (h857 : N857Bound 42) :
    Valid 4 4 (fun _ => true) 54 ∧ Valid 3 5 (fun _ => true) 42 ∧ Valid 5 3 (fun _ => true) 42 ∧
      Valid 4 5 (fun _ => true) 94 ∧ Valid 5 4 (fun _ => true) 94 := by
  have h35 : Valid 3 5 (fun _ => true) 42 := fun n c _ _ oct S _ => h857 n c S.no_cap S.no_cup oct
  have h45 : Valid 4 5 (fun _ => true) 94 := fun n c _ _ oct S _ => n67_94 h857 n c S.no_cap S.no_cup oct
  exact ⟨fun n c _ _ oct S _ => h66 n c S.no_cap S.no_cup oct, h35, h35.transpose, h45, h45.transpose⟩

/-- One word belongs to at most one point. -/
theorem word_valid (A B : ℕ) (x : List ℕ) : Valid A B (fun w => decide (w = x)) 1 := by
  intro n c w f _ S h
  have := Fintype.card_le_one_iff.mpr fun u v : Fin n =>
    S.injective ((of_decide_eq_true (h u)).trans (of_decide_eq_true (h v)).symm)
  simpa using this

end TwoCase
