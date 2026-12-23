import SixPts.Main
import Five.Text

/-! # Every clause schema is true for the points of a configuration -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks ES8H3 EncB TwoCase TwoCase.B5M
open LockPts (Ch F E mx lit lit_sat tag_spec no_cap no_cup)
open SixPts (code t f)

namespace Five

variable {n : ℕ} {c : Configuration n}

/-! ### Chains with a given last or first edge -/

/-- some chain with `j` edges of colour `q` ends with the edge `u v` -/
def GP (c : Configuration n) (q : Bool) (j : ℕ) (u v : Fin n) : Prop := ∃ g, Ch c q g j ∧ g (j - 1) = u ∧ g j = v
/-- some chain with `j` edges of colour `q` begins with the edge `u v` -/
def HP (c : Configuration n) (q : Bool) (j : ℕ) (u v : Fin n) : Prop := ∃ g, Ch c q g j ∧ g 0 = u ∧ g 1 = v

theorem snoc {q : Bool} {g : ℕ → Fin n} {j : ℕ} {w : Fin n} (hj : 1 ≤ j) (C : Ch c q g j) (lt : g j < w) (h : c.cup (g (j - 1)) (g j) w = q) :
    ∃ g', Ch c q g' (j + 1) ∧ (∀ k ≤ j, g' k = g k) ∧ g' (j + 1) = w := by
  refine ⟨fun k => if k ≤ j then g k else w, ⟨fun k hk => ?_, fun k hk => ?_⟩, fun k hk => if_pos hk, if_neg (by omega)⟩ <;> dsimp only
  · by_cases e : k = j
    · subst e; simpa using lt
    · rw [if_pos (by omega), if_pos (by omega)]; exact C.1 k (by omega)
  · by_cases e : k + 1 = j
    · subst e; simpa using h
    · rw [if_pos (by omega), if_pos (by omega), if_pos (by omega)]; exact C.2 k (by omega)

theorem GP.first {q : Bool} {u v w : Fin n} (h1 : u < v) (h2 : v < w) (h : c.cup u v w = q) : GP c q 2 v w := by
  obtain ⟨g, C, -, g1, g2⟩ := LockPts.F.first (c := c) (φ := fun k => if k = 0 then u else if k = 1 then v else w) (x := 0) (r := 1) (y := 2) (q := q)
    (by simpa using h1) (by simpa using h2) (by simpa using h)
  exact ⟨g, C, by simpa using g1, by simpa using g2⟩

theorem GP.next {q : Bool} {j : ℕ} {u v w : Fin n} (hj : 1 ≤ j) : GP c q j u v → v < w → c.cup u v w = q → GP c q (j + 1) v w := by
  rintro ⟨g, C, rfl, rfl⟩ lt h
  obtain ⟨g', C', e, e'⟩ := snoc hj C lt h
  exact ⟨g', C', e j le_rfl, e'⟩

/-- the edge `a b` or `a d` in place of the last edge `a x` -/
theorem GP.turn {q : Bool} {j : ℕ} {a x y : Fin n} (hj : 2 ≤ j) : GP c q j a x → a < y → (∀ u < a, c.cup u a x = q → c.cup u a y = q) → GP c q j a y := by
  rintro ⟨g, C, rfl, rfl⟩ lt h
  obtain ⟨i, rfl⟩ : ∃ i, j = i + 2 := ⟨j - 2, by omega⟩
  obtain ⟨g', C', e, e'⟩ := snoc (j := i + 1) (by omega) (SixPts.Ch.sub C (by omega)) lt (h _ (C.1 i (by omega)) (C.2 i (by omega)))
  exact ⟨g', C', e (i + 1) le_rfl, e'⟩

theorem GP.up {q : Bool} {j : ℕ} {a b d : Fin n} (hj : 2 ≤ j) (H : GP c q j a b) (h1 : a < b) (h2 : b < d) (h : c.cup a b d = q) : GP c q j a d := by
  refine H.turn hj (h1.trans h2) fun u hu e => ?_
  have s := (OneLetter.orientation c).sig hu h1 h2
  revert s; rw [h, e]
  cases c.cup u a d <;> cases c.cup u b d <;> cases q <;> simp [OneLetter.sigOk]

theorem GP.down {q : Bool} {j : ℕ} {a b d : Fin n} (hj : 2 ≤ j) (H : GP c q j a d) (h1 : a < b) (h2 : b < d) (h : c.cup a b d = !q) : GP c q j a b := by
  refine H.turn hj h1 fun u hu e => ?_
  have s := (OneLetter.orientation c).sig hu h1 h2
  revert s; rw [h, e]
  cases c.cup u a b <;> cases c.cup u b d <;> cases q <;> simp [OneLetter.sigOk]

/-! The same for first edges, by the mirror image. -/

theorem HP.mir {q : Bool} {j : ℕ} {u v : Fin n} (hj : 1 ≤ j) : HP c q j u v ↔ GP (horizReflect c) q j v.rev u.rev := by
  constructor
  · rintro ⟨g, C, rfl, rfl⟩
    exact ⟨_, SixPts.Ch.rev C, by simp [show j - (j - 1) = 1 by omega], by simp⟩
  · rintro ⟨g, C, h1, h2⟩
    exact ⟨_, SixPts.Ch.rev' C, by simp [h2], by simp [h1]⟩

theorem mcup (u v w : Fin n) : (horizReflect c).cup w.rev v.rev u.rev = c.cup u v w := by rw [horizReflect_cup, Fin.rev_rev, Fin.rev_rev, Fin.rev_rev]

theorem HP.first {q : Bool} {u v w : Fin n} (h1 : u < v) (h2 : v < w) (h : c.cup u v w = q) : HP c q 2 u v :=
  (HP.mir (by omega)).mpr (GP.first (Fin.rev_lt_rev.mpr h2) (Fin.rev_lt_rev.mpr h1) ((mcup u v w).trans h))

theorem HP.next {q : Bool} {j : ℕ} {u v w : Fin n} (hj : 1 ≤ j) (H : HP c q j v w) (h1 : u < v) (h : c.cup u v w = q) : HP c q (j + 1) u v :=
  (HP.mir (by omega)).mpr (((HP.mir hj).mp H).next hj (Fin.rev_lt_rev.mpr h1) ((mcup u v w).trans h))

theorem HP.up {q : Bool} {j : ℕ} {a b d : Fin n} (hj : 2 ≤ j) (H : HP c q j b d) (h1 : a < b) (h2 : b < d) (h : c.cup a b d = q) : HP c q j a d :=
  (HP.mir (by omega)).mpr (((HP.mir (by omega)).mp H).up hj (Fin.rev_lt_rev.mpr h2) (Fin.rev_lt_rev.mpr h1) ((mcup a b d).trans h))

theorem HP.down {q : Bool} {j : ℕ} {a b d : Fin n} (hj : 2 ≤ j) (H : HP c q j a d) (h1 : a < b) (h2 : b < d) (h : c.cup a b d = !q) : HP c q j b d :=
  (HP.mir (by omega)).mpr (((HP.mir (by omega)).mp H).down hj (Fin.rev_lt_rev.mpr h2) (Fin.rev_lt_rev.mpr h1) ((mcup a b d).trans h))

section
variable (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
include nc oct

theorem top {q : Bool} {g : ℕ → Fin n} (C : Ch c q g (mx q + 1)) : False := by
  cases q
  · exact no_cap nc C
  · exact no_cup oct C

theorem join {q : Bool} {j : ℕ} {u v : Fin n} (h2 : 2 ≤ j) (hj : j ≤ mx q) : GP c q j u v → HP c q (mx q + 2 - j) u v → False := by
  rintro ⟨g, C, g1, g2⟩ ⟨h, D, h0, h1⟩
  obtain ⟨i, rfl⟩ : ∃ i, j = i + 2 := ⟨j - 2, by omega⟩
  obtain ⟨l, hl⟩ : ∃ l, mx q + 2 - (i + 2) = l + 1 := ⟨mx q - i - 1, by omega⟩
  rw [hl] at D
  have e : g (i + 1) = h 0 := g1.trans h0.symm
  obtain ⟨k, K⟩ := SixPts.Ch.join (SixPts.Ch.sub C (by omega : i + 1 ≤ i + 2)) D e
    (by rw [← e, h1, ← g2]; exact C.2 i (by omega))
  rw [show i + l + 2 = mx q + 1 by omega] at K
  exact top nc oct K

end

/-! ### The meaning of a variable -/

variable (c) (φ : ℕ → Fin n)

def val (tag a b d : ℕ) : Prop :=
  if tag < 11 then SixPts.val c φ tag a b d else if tag = 11 then φ a < φ b
  else if tag < 14 then GP c (tag == 13) d (φ a) (φ b) else HP c (tag == 15) d (φ a) (φ b)

noncomputable def ν (k : ℕ) : Bool :=
  open Classical in decide (val c φ ((k - 1) / 64 / 64 / 64) ((k - 1) % 64) ((k - 1) / 64 % 64) ((k - 1) / 64 / 64 % 64))

variable {c φ}

theorem ν_code {tag a b d : ℕ} (ha : a < 51) (hb : b < 51) (hd : d < 51) : ν c φ (code tag a b d) = true ↔ val c φ tag a b d := by
  have e1 : (code tag a b d - 1) % 64 = a := by unfold code; omega
  have e2 : (code tag a b d - 1) / 64 = b + 64 * (d + 64 * tag) := by unfold code; omega
  have e3 : (b + 64 * (d + 64 * tag)) / 64 = d + 64 * tag := by omega
  simp only [ν, decide_eq_true_eq]
  rw [e1, e2, e3, show (b + 64 * (d + 64 * tag)) % 64 = b by omega, show (d + 64 * tag) % 64 = d by omega,
    show (d + 64 * tag) / 64 = tag by omega]

theorem t_sat {q : Bool} {a b d : ℕ} (ha : a < 51) (hb : b < 51) (hd : d < 51) :
    LitSat (ν c φ) (t q a b d) ↔ c.cup (φ a) (φ b) (φ d) = q := by
  have h : ν c φ (code 0 a b d) = true ↔ c.cup (φ a) (φ b) (φ d) = true := ν_code ha hb hd
  rw [t, lit_sat (SixPts.code_pos _ _ _ _)]
  cases q
  · rw [← Bool.not_eq_true, h, Bool.not_eq_true]
  · exact h

theorem tag_lt (q : Bool) {j : ℕ} (hj : j ≤ mx q) : 2 * j + q.toNat - 3 < 11 := by cases q <;> simp [mx] at * <;> omega

theorem f_sat {s q : Bool} {j x r y : ℕ} (hj : 2 ≤ j) (hm : j ≤ mx q) (hx : x < 51) (hr : r < 51) (hy : y < 51) (r0 : r ≠ 0) :
    LitSat (ν c φ) (f s q j x r y) ↔ (F c φ q j x r y ↔ s = true) := by
  obtain ⟨h1, h2, h3⟩ := tag_spec q hj
  have h := ν_code (c := c) (φ := φ) (tag := 2 * j + q.toNat - 3) hx hr hy
  rw [val, if_pos (tag_lt q hm), SixPts.val, if_neg h1, if_neg r0, h2, h3] at h
  rw [f, lit_sat (SixPts.code_pos _ _ _ _), ← h]
  cases s <;> simp

theorem g_sat {s q : Bool} {j x y : ℕ} (hj : 2 ≤ j) (hm : j ≤ mx q) (hx : x < 51) (hy : y < 51) :
    LitSat (ν c φ) (f s q j x 0 y) ↔ (E c φ q j x y ↔ s = true) := by
  obtain ⟨h1, h2, h3⟩ := tag_spec q hj
  have h := ν_code (c := c) (φ := φ) (tag := 2 * j + q.toNat - 3) (b := 0) hx (by omega) hy
  rw [val, if_pos (tag_lt q hm), SixPts.val, if_neg h1, if_pos rfl, h2, h3] at h
  rw [f, lit_sat (SixPts.code_pos _ _ _ _), ← h]
  cases s <;> simp

theorem L_sat {s : Bool} {a b : ℕ} (ha : a < 51) (hb : b < 51) : LitSat (ν c φ) (L s a b) ↔ (φ a < φ b ↔ s = true) := by
  have h : ν c φ (code 11 a b 0) = true ↔ φ a < φ b := ν_code ha hb (by omega)
  rw [L, lit_sat (SixPts.code_pos _ _ _ _), ← h]
  cases s <;> simp

theorem G_sat {s q : Bool} {j r y : ℕ} (hj : j < 51) (hr : r < 51) (hy : y < 51) : LitSat (ν c φ) (G s q j r y) ↔ (GP c q j (φ r) (φ y) ↔ s = true) := by
  have h : ν c φ (code (12 + q.toNat) r y j) = true ↔ GP c q j (φ r) (φ y) := by cases q <;> exact ν_code hr hy hj
  rw [G, lit_sat (SixPts.code_pos _ _ _ _), ← h]
  cases s <;> simp

theorem H_sat {s q : Bool} {j r y : ℕ} (hj : j < 51) (hr : r < 51) (hy : y < 51) : LitSat (ν c φ) (H s q j r y) ↔ (HP c q j (φ r) (φ y) ↔ s = true) := by
  have h : ν c φ (code (14 + q.toNat) r y j) = true ↔ HP c q j (φ r) (φ y) := by cases q <;> exact ν_code hr hy hj
  rw [H, lit_sat (SixPts.code_pos _ _ _ _), ← h]
  cases s <;> simp

/-! ### Clauses -/

def Sat (ν : ℕ → Bool) (cl : List ℤ) : Prop := ∃ l ∈ cl, LitSat ν l

theorem sat_cons {ν : ℕ → Bool} {l : ℤ} {cl : List ℤ} : Sat ν (l :: cl) ↔ LitSat ν l ∨ Sat ν cl := by simp [Sat]
theorem sat_nil {ν : ℕ → Bool} : ¬ Sat ν [] := by simp [Sat]
theorem Sat.left {ν : ℕ → Bool} {a b : List ℤ} : Sat ν a → Sat ν (a ++ b) := fun ⟨l, h, s⟩ => ⟨l, List.mem_append_left _ h, s⟩
theorem Sat.right {ν : ℕ → Bool} {a b : List ℤ} : Sat ν b → Sat ν (a ++ b) := fun ⟨l, h, s⟩ => ⟨l, List.mem_append_right _ h, s⟩

variable {Q : ℕ} (K : ∀ a b, known Q a b = true → φ a < φ b)

include K in
theorem no_sat {a b : ℕ} (ha : a < 51) (hb : b < 51) (h : ¬ φ a < φ b) : Sat (ν c φ) (no Q a b) := by
  unfold no
  split
  · exact absurd (K _ _ ‹_›) h
  · exact ⟨_, List.mem_singleton_self _, (L_sat ha hb).mpr (iff_of_false h (by simp))⟩

include K in
/-- the condition "if `a` is in front of `b`" may be used -/
theorem gd {a b : ℕ} {cl : List ℤ} (ha : a < 51) (hb : b < 51) (h : φ a < φ b → Sat (ν c φ) cl) : Sat (ν c φ) (cl ++ no Q a b) := by
  by_cases e : φ a < φ b
  · exact (h e).left
  · exact (no_sat K ha hb e).right

end Five
