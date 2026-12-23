import ES8H3.LockDisjoint

/-!
# Labelled systems in height form, curve deletion (Theorem E), raising columns (Theorem A)

A word of the box `A × B` is written as the list of its column heights `h 0 ≥ h 1 ≥ … ≥ h (A-1)`, all `≤ B`.
Its letters are `h i + (A - i)`, so the list runs through the letters from the largest to the smallest.
A label is a pair `(i, b)`: column `i` (zero-based) and row `b ≥ 1`.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase

/-- Height of column `i`; zero outside the word. -/
abbrev hgt (w : List ℕ) (i : ℕ) : ℕ := w.getD i 0

structure IsWord (A B : ℕ) (w : List ℕ) : Prop where
  len : w.length = A
  anti : ∀ i j, i ≤ j → hgt w j ≤ hgt w i
  le : ∀ i, hgt w i ≤ B

theorem hgt_pos_lt {w : List ℕ} {i : ℕ} (h : 0 < hgt w i) : i < w.length := by
  by_contra hi
  rw [hgt, List.getD_eq_default _ _ (not_lt.mp hi)] at h; omega

/-- A labelled system (axioms (H1), (H2)) on the points of a configuration. (H3) and (H4) are facts about
caps, cups and convex octagons of the configuration, so they are not fields. -/
structure LSys {n : ℕ} (c : Configuration n) (A B : ℕ) (w : Fin n → List ℕ) (f : Fin n → Fin n → ℕ × ℕ) : Prop where
  word (v) : IsWord A B (w v)
  source {u v} : u < v → hgt (w u) (f u v).1 < (f u v).2
  target {u v} : u < v → (f u v).2 ≤ hgt (w v) (f u v).1
  cap {u v z : Fin n} : u < v → v < z → c.cup u v z = false → (f u v).1 < (f v z).1
  cup {u v z : Fin n} : u < v → v < z → c.cup u v z = true → (f u v).2 < (f v z).2

variable {n : ℕ} {c : Configuration n} {A B : ℕ} {w : Fin n → List ℕ} {f : Fin n → Fin n → ℕ × ℕ}

theorem LSys.injective (S : LSys c A B w f) : Function.Injective w := by
  intro u v eq
  rcases lt_trichotomy u v with h | h | h
  · have a := S.source h; have b := S.target h; rw [eq] at a; omega
  · exact h
  · have a := S.source h; have b := S.target h; rw [eq] at b; omega

/-! ### Subsets -/

theorem restrict_cup (c : Configuration n) (T : Finset (Fin n)) (u v z : Fin T.card) :
    (restrict c T).cup u v z =
      c.cup (T.orderEmbOfFin rfl u).val (T.orderEmbOfFin rfl v).val (T.orderEmbOfFin rfl z).val := by
  rw [cup_eq c T u v z u.isLt v.isLt z.isLt, enum_eq T u u.isLt, enum_eq T v v.isLt, enum_eq T z z.isLt]

theorem LSys.restrict (S : LSys c A B w f) (T : Finset (Fin n)) :
    LSys (Subsets.restrict c T) A B (fun v => w (T.orderEmbOfFin rfl v))
      (fun u v => f (T.orderEmbOfFin rfl u) (T.orderEmbOfFin rfl v)) := by
  have m := (T.orderEmbOfFin rfl).strictMono
  refine ⟨fun v => S.word _, fun uv => S.source (m uv), fun uv => S.target (m uv), ?_, ?_⟩
  · intro u v z uv vz h; rw [restrict_cup] at h; exact S.cap (m uv) (m vz) h
  · intro u v z uv vz h; rw [restrict_cup] at h; exact S.cup (m uv) (m vz) h

/-! ### Valid families -/

/-- `Valid A B F m`: every labelled system in the box `A × B` without convex octagon, all of whose words
satisfy `F`, has at most `m` points. -/
def Valid (A B : ℕ) (F : List ℕ → Bool) (m : ℕ) : Prop :=
  ∀ (n : ℕ) (c : Configuration n) (w : Fin n → List ℕ) (f : Fin n → Fin n → ℕ × ℕ),
    ¬ HasConvexNGon 8 (Finset.univ.image c.point) → LSys c A B w f → (∀ v, F (w v) = true) → n ≤ m

/-- Counting form on a subset `T` that carries a labelled system with words `g`. -/
theorem Valid.countOn {F : List ℕ → Bool} {m : ℕ} (h : Valid A B F m)
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (T : Finset (Fin n)) {g : Fin n → List ℕ}
    {f' : Fin T.card → Fin T.card → ℕ × ℕ}
    (S : LSys (Subsets.restrict c T) A B (fun v => g (T.orderEmbOfFin rfl v)) f') :
    (T.filter fun v => F (g v) = true).card ≤ m := by
  classical
  let e := T.orderEmbOfFin rfl
  let U : Finset (Fin T.card) := Finset.univ.filter fun i => F (g (e i)) = true
  have hU : (T.filter fun v => F (g v) = true) = U.image e := by
    ext v
    simp only [Finset.mem_filter, Finset.mem_image, U, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨hv, hF⟩
      have : v ∈ Finset.univ.image (T.orderEmbOfFin rfl) := by rw [Finset.image_orderEmbOfFin_univ]; exact hv
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp this
      exact ⟨i, hF, rfl⟩
    · rintro ⟨i, hF, rfl⟩; exact ⟨T.orderEmbOfFin_mem rfl i, hF⟩
  rw [hU, Finset.card_image_of_injective _ e.injective]
  exact h _ _ _ _ (restrict_no_octagon _ U (restrict_no_octagon c T oct)) (S.restrict U)
    fun v => (Finset.mem_filter.mp (U.orderEmbOfFin_mem rfl v)).2

theorem Valid.count {F : List ℕ → Bool} {m : ℕ} (h : Valid A B F m)
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (S : LSys c A B w f) :
    (Finset.univ.filter fun v => F (w v) = true).card ≤ m := by
  classical
  let U : Finset (Fin n) := Finset.univ.filter fun v => F (w v) = true
  exact h _ _ _ _ (restrict_no_octagon c U oct) (S.restrict U)
    fun v => (Finset.mem_filter.mp (U.orderEmbOfFin_mem rfl v)).2

/-! ### Theorem E: deletion along a curve -/

/-- Delete the first column whose height is the value of the curve `e`. -/
def del : List ℕ → List ℕ → Option (List ℕ)
  | e :: es, x :: xs => bif Nat.beq x e then some xs else (del es xs).map (x :: ·)
  | _, _ => none

theorem del_spec {e w w' : List ℕ} (h : del e w = some w') :
    ∃ k, k < w.length ∧ hgt w k = hgt e k ∧ w' = w.eraseIdx k := by
  induction e generalizing w w' with
  | nil => simp [del] at h
  | cons a es ih =>
    cases w with
    | nil => simp [del] at h
    | cons x xs =>
      rw [del] at h
      cases hb : Nat.beq x a with
      | true =>
        simp only [hb, cond_true, Option.some.injEq] at h
        exact ⟨0, by simp, by simpa [hgt] using Nat.eq_of_beq_eq_true hb, by simp [h]⟩
      | false =>
        simp only [hb, cond_false, Option.map_eq_some_iff] at h
        obtain ⟨y, hy, rfl⟩ := h
        obtain ⟨k, hk, he, rfl⟩ := ih hy
        exact ⟨k + 1, by simpa using hk, by simpa [hgt] using he, by simp⟩

theorem hgt_eraseIdx (w : List ℕ) (k i : ℕ) :
    hgt (w.eraseIdx k) i = if i < k then hgt w i else hgt w (i + 1) := by
  simp only [hgt, List.getD_eq_getElem?_getD, List.getElem?_eraseIdx]
  split <;> rfl

/-- **Theorem E.** Let the curve `e` be nondecreasing on the columns. If every word meets `e`, then deleting the
column where it does gives a labelled system in the box with one column less, on the same points. -/
theorem LSys.curve (S : LSys c A B w f) {e : List ℕ}
    (he : ∀ i j, i ≤ j → j < A → hgt e i ≤ hgt e j) {w' : Fin n → List ℕ}
    (hd : ∀ v, del e (w v) = some (w' v)) :
    LSys c (A - 1) B w' (fun u v =>
      if (f u v).2 ≤ hgt e (f u v).1 then ((f u v).1 - 1, (f u v).2) else f u v) := by
  choose k hk heq hw using fun v => del_spec (hd v)
  have hkA (v) : k v < A := (S.word v).len ▸ hk v
  have H (v i) : hgt (w' v) i = if i < k v then hgt (w v) i else hgt (w v) (i + 1) := by
    rw [hw v, hgt_eraseIdx]
  -- the two cases of the proof
  have below {u v : Fin n} (uv : u < v) (h : (f u v).2 ≤ hgt e (f u v).1) : k u < (f u v).1 := by
    by_contra hle
    have h1 := he (f u v).1 (k u) (by omega) (hkA u)
    have h2 := (S.word u).anti (f u v).1 (k u) (by omega)
    have h3 := S.source uv
    have h4 := heq u
    omega
  have above {u v : Fin n} (uv : u < v) (h : ¬ (f u v).2 ≤ hgt e (f u v).1) : (f u v).1 < k v := by
    by_contra hle
    have h0 := S.target uv
    have hA : (f u v).1 < A := (S.word v).len ▸ hgt_pos_lt (by omega)
    have h1 := he (k v) (f u v).1 (by omega) hA
    have h2 := (S.word v).anti (k v) (f u v).1 (by omega)
    have h4 := heq v
    omega
  refine ⟨fun v => ⟨?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · rw [hw v, List.length_eraseIdx_of_lt (hk v), (S.word v).len]
  · intro i j ij
    rw [H, H]
    have a1 := (S.word v).anti i j ij
    have a2 := (S.word v).anti i (j + 1) (by omega)
    have a3 := (S.word v).anti (i + 1) (j + 1) (by omega)
    split <;> split <;> omega
  · intro i; rw [H]
    have a1 := (S.word v).le i
    have a2 := (S.word v).le (i + 1)
    split <;> omega
  · intro u v uv
    have s := S.source uv
    split
    · next h =>
      have b := below uv h
      dsimp only
      rw [H, if_neg (by omega), Nat.sub_add_cancel (by omega)]; exact s
    · next h =>
      rw [H]
      have a := (S.word u).anti (f u v).1 ((f u v).1 + 1) (by omega)
      split <;> omega
  · intro u v uv
    have t := S.target uv
    split
    · next h =>
      have b := below uv h
      have a := (S.word v).anti ((f u v).1 - 1) (f u v).1 (by omega)
      dsimp only
      rw [H, Nat.sub_add_cancel (by omega)]
      split <;> omega
    · next h =>
      rw [H, if_pos (above uv h)]; exact t
  · intro u v z uv vz h
    have g := S.cap uv vz h
    have b1 := fun h => below uv h
    have b2 := fun h => below vz h
    have b3 := fun h => above uv h
    split <;> split
    · have := b1 ‹_›; dsimp only; omega
    · dsimp only; omega
    · have := b3 ‹_›; have := b2 ‹_›; dsimp only; omega
    · exact g
  · intro u v z uv vz h
    have g := S.cup uv vz h
    split <;> split <;> exact g

theorem Valid.curve {F : List ℕ → Bool} {m : ℕ} (h : Valid (A - 1) B F m) {e : List ℕ}
    (he : ∀ i j, i ≤ j → j < A → hgt e i ≤ hgt e j) :
    Valid A B (fun w => match del e w with | some w' => F w' | none => false) m := by
  intro n c w f oct S hF
  have ex (v) : ∃ w', del e (w v) = some w' ∧ F w' = true := by
    have := hF v
    cases hd : del e (w v) with
    | none => simp [hd] at this
    | some w' => exact ⟨w', rfl, by simpa [hd] using this⟩
  choose w' hd hF' using ex
  exact h n c w' _ oct (S.curve he hd) hF'

/-! ### Transpose: exchange caps and cups -/

/-- Row lengths of a word of a box with `B` rows. -/
def tr (B : ℕ) (w : List ℕ) : List ℕ := (List.range B).map fun b => w.countP fun x => Nat.blt b x

theorem lt_countP {w : List ℕ} (anti : ∀ i j, i ≤ j → hgt w j ≤ hgt w i) (b i : ℕ) :
    i < w.countP (fun x => Nat.blt b x) ↔ b < hgt w i := by
  induction w generalizing i with
  | nil => simp [hgt]
  | cons x xs ih =>
    have anti' : ∀ i j, i ≤ j → hgt xs j ≤ hgt xs i := fun i j ij => by
      simpa [hgt] using anti (i + 1) (j + 1) (by omega)
    have ih := ih anti'
    have top (j) : hgt xs j ≤ x := by simpa [hgt] using anti 0 (j + 1) (by omega)
    rw [List.countP_cons]
    by_cases hx : b < x
    · have : Nat.blt b x = true := by simpa [Nat.blt_eq] using hx
      rw [if_pos this]
      cases i with
      | zero => simp [hgt, hx]
      | succ i =>
        have := ih i
        have e : hgt (x :: xs) (i + 1) = hgt xs i := by simp [hgt]
        rw [e]; omega
    · have : ¬ Nat.blt b x = true := by simpa [Nat.blt_eq] using hx
      rw [if_neg this]
      have z := (ih 0).not.mpr (by have := top 0; omega)
      have : hgt (x :: xs) i ≤ x := by
        cases i with
        | zero => simp [hgt]
        | succ i => simpa [hgt] using top i
      omega

theorem lt_hgt_tr {w : List ℕ} (h : IsWord A B w) (b i : ℕ) : i < hgt (tr B w) b ↔ b < hgt w i := by
  rw [← lt_countP h.anti]
  by_cases hb : b < B
  · simp [tr, hgt, List.getD_eq_getElem?_getD, hb]
  · have z : hgt (tr B w) b = 0 := by simp [tr, hgt, List.getD_eq_getElem?_getD, hb]
    have : ¬ i < w.countP fun x => Nat.blt b x := by
      rw [lt_countP h.anti]; have := h.le i; omega
    omega

theorem isWord_tr {w : List ℕ} (h : IsWord A B w) : IsWord B A (tr B w) := by
  refine ⟨by simp [tr], fun i j ij => ?_, fun i => ?_⟩
  · by_contra hlt
    have h1 := (lt_hgt_tr h j (hgt (tr B w) i)).mp (by omega)
    have h2 := (lt_hgt_tr h i (hgt (tr B w) i)).mpr (by omega)
    omega
  · by_contra hlt
    have h1 := (lt_hgt_tr h i A).mp (by omega)
    have := hgt_pos_lt (w := w) (i := A) (by omega)
    have := h.len
    omega

theorem reflect_cup (c : Configuration n) {u v z : Fin n} (uv : u < v) (vz : v < z) :
    (reflectConfig c).cup u v z = !c.cup u v z := by
  have key : (reflectConfig c).cup u v z = true ↔ c.cup u v z = false := by
    rw [Configuration.cup_true_iff, Configuration.cup_false_iff _ _ _ _ uv vz]
    simp [reflectConfig, Suk.orient_reflectY]
  cases h : c.cup u v z <;> cases h' : (reflectConfig c).cup u v z <;> simp_all

theorem LSys.transpose (S : LSys c A B w f) :
    LSys (reflectConfig c) B A (fun v => tr B (w v)) (fun u v => ((f u v).2 - 1, (f u v).1 + 1)) := by
  have pos {u v : Fin n} (uv : u < v) : 0 < (f u v).2 := by have := S.source uv; omega
  refine ⟨fun v => isWord_tr (S.word v), ?_, ?_, ?_, ?_⟩
  · intro u v uv
    have h := (lt_hgt_tr (S.word u) ((f u v).2 - 1) (f u v).1).not.mpr
      (by have := S.source uv; omega)
    dsimp only; omega
  · intro u v uv
    have h := (lt_hgt_tr (S.word v) ((f u v).2 - 1) (f u v).1).mpr
      (by have := S.target uv; have := pos uv; omega)
    dsimp only; omega
  · intro u v z uv vz h
    rw [reflect_cup c uv vz] at h
    have := S.cup uv vz (by simpa using h)
    have := pos uv
    dsimp only; omega
  · intro u v z uv vz h
    rw [reflect_cup c uv vz] at h
    have := S.cap uv vz (by simpa using h)
    dsimp only; omega

theorem Valid.transpose {F : List ℕ → Bool} {m : ℕ} (h : Valid B A F m) : Valid A B (fun w => F (tr B w)) m :=
  fun n c _ _ oct S hF => h n (reflectConfig c) _ _ (reflectConfig_no_gon c oct) S.transpose hF

/-! ### Theorem A: raising the first columns of some points -/

/-- Fill the first `j` columns up to the height `B`. For `j = 1` the largest letter becomes `A + B`. -/
def raise (j B : ℕ) (w : List ℕ) : List ℕ := List.replicate j B ++ w.drop j

theorem hgt_raise (j B : ℕ) (w : List ℕ) (i : ℕ) :
    hgt (raise j B w) i = if i < j then B else hgt w i := by
  simp only [hgt, raise, List.getD_eq_getElem?_getD, List.getElem?_append, List.length_replicate]
  split
  · next h => simp [h]
  · next h => simp [List.getElem?_drop, Nat.add_sub_cancel' (not_lt.mp h)]

/-- **Theorem A** (general form). `L` and `Z` are sets of points such that every label in one of the first `j`
columns that starts at a point of `Z` ends in `L`. Then the points outside `L`, with the old labels, and with the
first `j` columns of the points of `Z` raised to the top, form a labelled system in the same box. -/
theorem LSys.raise (S : LSys c A B w f) (j : ℕ) (hj : j ≤ A) (L Z : Finset (Fin n))
    (hZ : ∀ u ∈ Z, ∀ v, u < v → (f u v).1 < j → v ∈ L) :
    LSys (Subsets.restrict c Lᶜ) A B
      (fun v => (fun x => if x ∈ Z then TwoCase.raise j B (w x) else w x) (Lᶜ.orderEmbOfFin rfl v))
      (fun u v => f (Lᶜ.orderEmbOfFin rfl u) (Lᶜ.orderEmbOfFin rfl v)) := by
  have R := S.restrict Lᶜ
  refine ⟨fun v => ?_, fun {u v} uv => ?_, fun {u v} uv => ?_, R.cap, R.cup⟩
  · have W := R.word v
    dsimp only
    split
    · refine ⟨?_, fun i k ik => ?_, fun i => ?_⟩
      · have := W.len; simp [TwoCase.raise, this]; omega
      · have := W.anti i k ik; have := W.le k
        rw [hgt_raise, hgt_raise]; split <;> split <;> omega
      · have := W.le i; rw [hgt_raise]; split <;> omega
    · exact W
  · have s := R.source uv
    have notL : (Lᶜ.orderEmbOfFin rfl v) ∉ L := Finset.mem_compl.mp (Lᶜ.orderEmbOfFin_mem rfl v)
    have uv' := (Lᶜ.orderEmbOfFin rfl).strictMono uv
    dsimp only at s ⊢
    split
    · next hu =>
      rw [hgt_raise, if_neg]
      · exact s
      · exact fun h => notL (hZ _ hu _ uv' h)
    · exact s
  · have t := R.target uv
    have := (R.word v).le (f (Lᶜ.orderEmbOfFin rfl u) (Lᶜ.orderEmbOfFin rfl v)).1
    dsimp only at t ⊢
    split
    · rw [hgt_raise]; split <;> omega
    · exact t

/-! ### Back to Boolean words: the interface to `L13.WordDeletion.Admissible` -/

theorem LSys.admissible (S : LSys c A B w f) :
    Admissible (· < ·) (fun u v z : Fin n => c.cup u v z = false) (fun u v z : Fin n => c.cup u v z = true)
      (fun v => L13.Boundary.path A B (hgt (w v))) A B (fun u v => ((f u v).1 + 1, (f u v).2)) := by
  have anti (v) : Antitone (hgt (w v)) := fun i j ij => (S.word v).anti i j ij
  refine ⟨fun v => L13.Boundary.counts A B _ (anti v) ((S.word v).le 0), ?_, ?_, S.cup⟩
  · intro u v uv
    have s := S.source uv
    have t := S.target uv
    have hA : (f u v).1 < A := (S.word v).len ▸ hgt_pos_lt (by omega)
    have hB : (f u v).2 ≤ B := t.trans ((S.word v).le _)
    have cell (y) : (f u v).1 + 1 ≤ x (L13.Boundary.path A B (hgt (w y))) ((f u v).1 + 1 + B - (f u v).2) ↔
        (f u v).2 ≤ hgt (w y) (f u v).1 :=
      L13.Boundary.cell (a := (f u v).1 + 1) (anti y) ((S.word y).le 0) (by omega) (by omega) hB
    refine ⟨by omega, by omega, by dsimp only; omega, hB, ?_, ?_⟩
    · exact Nat.lt_of_not_ge fun h => by have := (cell u).mp h; omega
    · exact (cell v).mpr t
  · intro u v z uv vz h
    have := S.cap uv vz h
    dsimp only; omega

theorem LSys.no_cap (S : LSys c A B w f) : ¬ c.HasCap (A + 2) := cap_free_of_admissible S.admissible
theorem LSys.no_cup (S : LSys c A B w f) : ¬ c.HasCup (B + 2) := cup_free_of_admissible S.admissible

end TwoCase
