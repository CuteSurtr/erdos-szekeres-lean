import OneLetter.Build
import Mathlib.Data.List.GetD

/-!
# Transposition

Reading the words backwards and exchanging `true` and `false` exchanges caps and cups.  A co-one-letter window (rows
`D + (F - y)`, `y` in the block `F`) becomes a one-letter window.
-/

open L13.WordDeletion

namespace OneLetter

/-- The words of the co-one-letter window with block `F = {a, ..., a+k-1}` and fixed letters `D`. -/
def InCoWindow (S : ℕ) (D : Finset ℕ) (a k : ℕ) (W : Finset ℕ) : Prop :=
  ∃ y ∈ Finset.Ico a (a + k), InRow S (D ∪ (Finset.Ico a (a + k)).erase y) W

/-- the reflected complement of a word -/
def flip (w : List Bool) : List Bool := (w.map not).reverse

theorem count_not (l : List Bool) (b : Bool) : (l.map not).count b = l.count (!b) := by
  induction l with
  | nil => rfl
  | cons c l ih => cases b <;> cases c <;> simp_all

theorem flip_length (w : List Bool) : (flip w).length = w.length := by simp [flip]

theorem flip_count (w : List Bool) (b : Bool) : (flip w).count b = w.count (!b) := by
  rw [flip, List.count_reverse, count_not]

theorem flip_x (w : List Bool) (m : ℕ) (hm : m ≤ w.length) :
    x (flip w) (w.length - m) + m = w.count false + x w m := by
  have h1 : (flip w).take (w.length - m) = ((w.drop m).map not).reverse := by
    unfold flip
    rw [List.take_reverse, List.length_map, show w.length - (w.length - m) = m by omega, List.map_drop]
  have h2 : (w.take m).count false + (w.drop m).count false = w.count false := by
    rw [← List.count_append, List.take_append_drop]
  have h3 := count_bits (w.take m)
  rw [List.length_take, min_eq_left hm] at h3
  unfold x
  rw [h1, List.count_reverse, count_not, Bool.not_true]
  omega

theorem flip_admissible {V : Type*} {before : V → V → Prop} {cap cup : V → V → V → Prop} {w : V → List Bool} {A B : ℕ}
    {f : V → V → ℕ × ℕ} (h : Admissible before cap cup w A B f) :
    Admissible before cup cap (fun v => flip (w v)) B A fun u v => ((f u v).2, (f u v).1) where
  counts v := by
    have := h.counts v
    exact ⟨by rw [flip_count]; exact this.2, by rw [flip_count]; exact this.1⟩
  edge {u v} uv := by
    have e := h.edge uv
    have e1 := e.xpos; have e2 := e.xbound; have e3 := e.ypos; have e4 := e.ybound
    have e5 := e.source; have e6 := e.target
    have len (z : V) : (w z).length = A + B := by
      have := h.counts z; have := count_bits (w z); omega
    have key (z : V) := flip_x (w z) ((f u v).1 + B - (f u v).2) (by rw [len]; omega)
    have k1 := key u; have k2 := key v
    rw [len, (h.counts _).2, show A + B - ((f u v).1 + B - (f u v).2) = (f u v).2 + A - (f u v).1 by omega] at k1 k2
    exact ⟨e3, e4, e1, e2, by dsimp only; omega, by dsimp only; omega⟩
  cap_growth := h.cup_growth
  cup_growth := h.cap_growth

theorem mem_letters {w : List Bool} {l : ℕ} : l ∈ letters w ↔ 1 ≤ l ∧ l ≤ w.length ∧ w.getD (l - 1) false = true := by
  simp [letters, and_assoc]

theorem mem_letters_flip {w : List Bool} {l : ℕ} :
    l ∈ letters (flip w) ↔ 1 ≤ l ∧ l ≤ w.length ∧ w.length + 1 - l ∉ letters w := by
  rw [mem_letters, flip_length]
  refine and_congr_right fun h1 => and_congr_right fun h2 => ?_
  have h3 : l - 1 < (flip w).length := by rw [flip_length]; omega
  rw [mem_letters, List.getD_eq_getElem _ _ h3, List.getD_eq_getElem _ _ (by omega)]
  simp only [flip, List.getElem_reverse, List.getElem_map, List.length_map,
    show w.length - 1 - (l - 1) = w.length + 1 - l - 1 by omega]
  rw [Bool.not_eq_true']
  constructor
  · rintro h ⟨-, -, h'⟩; rw [h] at h'; exact Bool.noConfusion h'
  · intro h
    by_contra hc
    exact h ⟨by omega, by omega, by simpa using hc⟩

/-- the fixed letters of the transposed window -/
def flipD (S : ℕ) (D : Finset ℕ) (a k : ℕ) : Finset ℕ :=
  (Finset.Icc 2 (S - 1)).filter fun l => S + 1 - l ∉ D ∧ ¬ (a ≤ S + 1 - l ∧ S + 1 - l < a + k)

theorem flip_isWindow {S a k : ℕ} {D : Finset ℕ} (h : IsWindow S D a k) :
    IsWindow S (flipD S D a k) (S + 2 - a - k) k := by
  have := h.pos; have := h.low; have := h.high
  refine ⟨h.pos, by omega, by omega, fun d hd => ?_, fun d hd => ?_⟩ <;>
    simp only [flipD, Finset.mem_filter, Finset.mem_Icc] at hd <;> omega

theorem flip_inWindow {S a k : ℕ} {D : Finset ℕ} (hw : IsWindow S D a k) {w : List Bool} (len : w.length = S)
    (h : InCoWindow S D a k (letters w)) : InWindow S (flipD S D a k) (S + 2 - a - k) k (letters (flip w)) := by
  have hp := hw.pos; have hl := hw.low; have hh := hw.high
  obtain ⟨y, hy, h⟩ := h
  rw [Finset.mem_Ico] at hy
  have sub (l : ℕ) : l ∈ letters w → 1 ≤ l ∧ l ≤ S := fun h => by rw [mem_letters, len] at h; exact ⟨h.1, h.2.1⟩
  have memC (l : ℕ) : l ∈ D ∪ (Finset.Ico a (a + k)).erase y ↔ l ∈ D ∨ (l ≠ y ∧ a ≤ l ∧ l < a + k) := by
    simp only [Finset.mem_union, Finset.mem_erase, Finset.mem_Ico]
  have memT (l : ℕ) : l ∈ insert (S + 1 - y) (flipD S D a k) ↔
      2 ≤ l ∧ l < S ∧ S + 1 - l ∉ D ∪ (Finset.Ico a (a + k)).erase y := by
    rw [memC, Finset.mem_insert]
    simp only [flipD, Finset.mem_filter, Finset.mem_Icc]
    have yD := hw.disj y
    constructor
    · rintro (rfl | ⟨h1, h2, h3⟩)
      · refine ⟨by omega, by omega, ?_⟩
        rw [show S + 1 - (S + 1 - y) = y by omega]
        rintro (h | h)
        · exact yD h hy
        · exact h.1 rfl
      · refine ⟨h1.1, by omega, ?_⟩
        rintro (h | h)
        · exact h2 h
        · exact h3 h.2
    · rintro ⟨h1, h2, h3⟩
      by_cases e : l = S + 1 - y
      · exact Or.inl e
      · refine Or.inr ⟨⟨h1, by omega⟩, fun h => h3 (Or.inl h), fun h => h3 (Or.inr ⟨by omega, h⟩)⟩
  refine ⟨S + 1 - y, by rw [Finset.mem_Ico]; omega, ?_⟩
  generalize insert (S + 1 - y) (flipD S D a k) = T at memT ⊢
  have midC (l : ℕ) : l ∈ D ∪ (Finset.Ico a (a + k)).erase y → 2 ≤ l ∧ l < S := by
    rw [memC]; rintro (h | h)
    · exact hw.mid l h
    · omega
  generalize D ∪ (Finset.Ico a (a + k)).erase y = C at memT midC h
  have memF (l : ℕ) : l ∈ letters (flip w) ↔ 1 ≤ l ∧ l ≤ S ∧ S + 1 - l ∉ letters w := by
    rw [mem_letters_flip, len]
  have back {l : ℕ} (h1 : 1 ≤ l) (h2 : l ≤ S) : S + 1 - (S + 1 - l) = l := by omega
  rcases h with ⟨z, hz, hzC, e⟩ | ⟨c, hc, e⟩
  · rw [Finset.mem_Icc] at hz
    rw [e] at memF
    by_cases z1 : z = 1
    · refine Or.inl ⟨1, by rw [Finset.mem_Icc]; omega, fun h => by have := (memT 1).mp h; omega, ?_⟩
      ext l
      rw [memF, Finset.mem_insert, Finset.mem_insert, memT]
      constructor
      · rintro ⟨h1, h2, h3⟩
        by_cases l1 : l = 1
        · exact Or.inl l1
        · exact Or.inr ⟨by omega, by by_contra h; exact h3 (Or.inl (by omega)), fun h => h3 (Or.inr h)⟩
      · rintro (rfl | ⟨h1, h2, h3⟩)
        · refine ⟨le_rfl, by omega, ?_⟩
          rintro (h | h)
          · omega
          · have := midC _ h; omega
        · refine ⟨by omega, by omega, ?_⟩
          rintro (h | h)
          · omega
          · exact h3 h
    by_cases zS : z = S
    · refine Or.inl ⟨S, by rw [Finset.mem_Icc]; omega, fun h => by have := (memT S).mp h; omega, ?_⟩
      ext l
      rw [memF, Finset.mem_insert, Finset.mem_insert, memT]
      constructor
      · rintro ⟨h1, h2, h3⟩
        by_cases l1 : l = S
        · exact Or.inl l1
        · exact Or.inr ⟨by by_contra h; exact h3 (Or.inl (by omega)), by omega, fun h => h3 (Or.inr h)⟩
      · rintro (rfl | ⟨h1, h2, h3⟩)
        · refine ⟨by omega, le_rfl, ?_⟩
          rintro (h | h)
          · omega
          · have := midC _ h; omega
        · refine ⟨by omega, by omega, ?_⟩
          rintro (h | h)
          · omega
          · exact h3 h
    · refine Or.inr ⟨S + 1 - z, (memT _).mpr ⟨by omega, by omega, by rwa [back hz.1 hz.2]⟩, ?_⟩
      ext l
      rw [memF, Finset.mem_erase, Finset.mem_insert, Finset.mem_insert, Finset.mem_insert, memT]
      constructor
      · rintro ⟨h1, h2, h3⟩
        refine ⟨fun h => h3 (Or.inl (by omega)), ?_⟩
        by_cases l1 : l = 1
        · exact Or.inl l1
        by_cases l2 : l = S
        · exact Or.inr (Or.inl l2)
        · exact Or.inr (Or.inr ⟨by omega, by omega, fun h => h3 (Or.inr h)⟩)
      · rintro ⟨h0, h⟩
        have h12 : 1 ≤ l ∧ l ≤ S := by rcases h with h | h | h <;> omega
        refine ⟨h12.1, h12.2, ?_⟩
        rintro (h' | h')
        · omega
        · rcases h with h | h | h
          · have := midC _ h'; omega
          · have := midC _ h'; omega
          · exact h.2.2 h'
  · have cm := midC c hc
    rw [e] at memF
    refine Or.inl ⟨S + 1 - c, by rw [Finset.mem_Icc]; omega,
      fun h => ((memT _).mp h).2.2 (by rwa [back (by omega) (by omega)]), ?_⟩
    ext l
    rw [memF, Finset.mem_insert, Finset.mem_erase, Finset.mem_insert, Finset.mem_insert, memT]
    constructor
    · rintro ⟨h1, h2, h3⟩
      by_cases l1 : l = S + 1 - c
      · exact Or.inl l1
      · have h4 : S + 1 - l ≠ c := by omega
        refine Or.inr ⟨?_, ?_, fun h => h3 ⟨h4, Or.inr (Or.inr h)⟩⟩
        · by_contra h; exact h3 ⟨h4, Or.inr (Or.inl (by omega))⟩
        · by_contra h; exact h3 ⟨h4, Or.inl (by omega)⟩
    · rintro (rfl | ⟨h1, h2, h3⟩)
      · exact ⟨by omega, by omega, fun h => h.1 (by omega)⟩
      · refine ⟨by omega, by omega, ?_⟩
        rintro ⟨-, h | h | h⟩
        · omega
        · omega
        · exact h3 h

theorem Orientation.not {n : ℕ} {cc : Fin n → Fin n → Fin n → Bool} (h : Orientation cc) :
    Orientation fun x y z => !cc x y z where
  swap12 h1 h2 h3 := by rw [h.swap12 h1 h2 h3]
  swap23 h1 h2 h3 := by rw [h.swap23 h1 h2 h3]
  sig h1 h2 h3 := by rw [sigOk_not]; exact h.sig h1 h2 h3

theorem not_hasOct {n : ℕ} {cc : Fin n → Fin n → Fin n → Bool} (h : Orientation cc) (no : ¬ Sys.HasOct cc) :
    ¬ Sys.HasOct fun x y z => !cc x y z := by
  rintro ⟨e, inj, pos⟩
  refine no ⟨fun i => e i.rev, fun i j h => Fin.rev_injective (inj h), fun i j k ij jk => ?_⟩
  have p := pos k.rev j.rev i.rev (Fin.rev_lt_rev.mpr jk) (Fin.rev_lt_rev.mpr ij)
  have a1 : e k.rev ≠ e j.rev := inj.ne (Fin.rev_lt_rev.mpr jk).ne
  have a2 : e j.rev ≠ e i.rev := inj.ne (Fin.rev_lt_rev.mpr ij).ne
  have a3 : e k.rev ≠ e i.rev := inj.ne (Fin.rev_lt_rev.mpr (ij.trans jk)).ne
  -- `cc c b a = ! cc a b c`
  have r : cc (e i.rev) (e j.rev) (e k.rev) = !cc (e k.rev) (e j.rev) (e i.rev) := by
    rw [h.swap12 a2 a3.symm a1.symm, h.swap23 a1.symm a3 a2, h.swap12 a1 a2 a3]; simp
  rw [r]; exact p

end OneLetter
