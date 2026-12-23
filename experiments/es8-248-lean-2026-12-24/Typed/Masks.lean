import Typed.Walk

/-!
# Sets of half classes and of sides as numbers

`covers a l M`: bit `n` of `M` is set whenever the entry `n` of the list `l` satisfies `a`. `within a l M`: the converse inclusion.
A condition on a word that is a conjunction over the five columns is covered by the intersection of five table entries
(`and5`), so only 35 masks per table have to be checked against the list, not one per word.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3

namespace TwoCase.Typed

section Lists

variable {α : Type}

def covers (a : α → Bool) : List α → ℕ → Bool
  | [], _ => true
  | x :: l, M => (!a x || Nat.beq (Nat.mod M 2) 1) && covers a l (Nat.div M 2)

def within (a : α → Bool) : List α → ℕ → Bool
  | [], _ => true
  | x :: l, M => (Nat.beq (Nat.mod M 2) 0 || a x) && within a l (Nat.div M 2)

theorem covers_spec {a : α → Bool} {l : List α} {M : ℕ} (h : covers a l M = true) {n : ℕ} {x : α} (hx : l[n]? = some x)
    (ha : a x = true) : M.testBit n = true := by
  induction l generalizing M n with
  | nil => simp at hx
  | cons z l ih =>
    simp only [covers, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', Nat.beq_eq] at h
    cases n with
    | zero =>
      simp only [List.getElem?_cons_zero, Option.some.injEq] at hx
      subst hx
      have h1 : M % 2 = 1 := h.1.resolve_left (by simp [ha])
      simp [Nat.testBit_zero, h1]
    | succ n => rw [Nat.testBit_succ]; exact ih h.2 (by simpa using hx)

theorem within_spec {a : α → Bool} {l : List α} {M : ℕ} (h : within a l M = true) {n : ℕ} {x : α} (hx : l[n]? = some x)
    (hM : M.testBit n = true) : a x = true := by
  induction l generalizing M n with
  | nil => simp at hx
  | cons z l ih =>
    simp only [within, Bool.and_eq_true, Bool.or_eq_true, Nat.beq_eq] at h
    cases n with
    | zero =>
      simp only [List.getElem?_cons_zero, Option.some.injEq] at hx
      subst hx
      simp only [Nat.testBit_zero, decide_eq_true_eq] at hM
      exact h.1.resolve_left fun h0 => by have h0 : M % 2 = 0 := h0; omega
    | succ n => rw [Nat.testBit_succ] at hM; exact ih h.2 (by simpa using hx) hM

/-- Entry of a table of masks: column `i`, height `h`. -/
def ent (T : List (List ℕ)) (i h : ℕ) : ℕ := (T.getD i []).getD h 0

/-- The intersection of the five entries of a word. -/
def and5 (T : List (List ℕ)) (w : List ℕ) : ℕ :=
  Nat.land (ent T 0 (hgt w 0)) (Nat.land (ent T 1 (hgt w 1)) (Nat.land (ent T 2 (hgt w 2)) (Nat.land (ent T 3 (hgt w 3))
    (ent T 4 (hgt w 4)))))

/-- All 35 entries of a table cover their conditions. -/
def tableOK (a : ℕ → ℕ → α → Bool) (l : List α) (T : List (List ℕ)) : Bool :=
  (List.range 5).all fun i => (List.range 7).all fun h => covers (a i h) l (ent T i h)

theorem and5_spec {a : ℕ → ℕ → α → Bool} {l : List α} {T : List (List ℕ)} (h : tableOK a l T = true) {w : List ℕ}
    (hw : IsWord 5 6 w) {n : ℕ} {x : α} (hx : l[n]? = some x) (ha : ∀ i < 5, a i (hgt w i) x = true) :
    (and5 T w).testBit n = true := by
  simp only [tableOK, List.all_eq_true, List.mem_range] at h
  have key (i) (hi : i < 5) := covers_spec (h i hi (hgt w i) (Nat.lt_succ_of_le (hw.le i))) hx (ha i hi)
  change Nat.testBit (_ &&& (_ &&& (_ &&& (_ &&& _)))) n = true
  simp only [Nat.testBit_and, key 0 (by omega), key 1 (by omega), key 2 (by omega), key 3 (by omega), key 4 (by omega),
    Bool.and_self]

end Lists

/-! ### Half classes -/

deriving instance DecidableEq for Cls

/-- `f`: first point of the edge, `s`: second point, `b`: the label is not in the down-set, `g`: it is. -/
inductive HC where
  | f | s | b | g

def Half (x : HC × Cls) (w : List ℕ) (k : Kind) : Prop :=
  match x.1 with
  | .f => FstA x.2 w k
  | .s => SndA x.2 w k
  | .b => 7 - x.2.q ≤ hgt w (5 - x.2.p)
  | .g => hgt w (5 - x.2.p) < 7 - x.2.q

/-- What `Half x` says about column `i` of height `h`. -/
def atom (i h : ℕ) (x : HC × Cls) : Bool :=
  match x.1 with
  | .f | .g => !Nat.beq i (Nat.sub 5 x.2.p) || Nat.blt h (Nat.sub 7 x.2.q)
  | .b => !Nat.beq i (Nat.sub 5 x.2.p) || Nat.ble (Nat.sub 7 x.2.q) h
  | .s => (!Nat.beq i (Nat.sub 5 x.2.p) || Nat.ble (Nat.sub 7 x.2.q) h) && ((!Nat.beq i (Nat.sub 6 x.2.p) || Nat.blt h 6) &&
      (!Nat.beq i 4 || (Nat.beq x.2.q 1 || Nat.blt h (Nat.sub 8 x.2.q))))

/-- What it says about the kind. -/
def atomK (k : Kind) (x : HC × Cls) : Bool :=
  match x.1 with
  | .f => !Nat.beq x.2.p 5 || (x.2.k == k.kv)
  | .s => !x.2.k || (match k with | .L => true | _ => false)
  | .b | .g => true

theorem half_atom {x : HC × Cls} (hp : 1 ≤ x.2.p) {w : List ℕ} {k : Kind} (h : Half x w k) :
    (∀ i < 5, atom i (hgt w i) x = true) ∧ atomK k x = true := by
  obtain ⟨c, e⟩ := x
  have or {i j : ℕ} {b : Bool} (h : i = j → b = true) : (!Nat.beq i j || b) = true := by
    by_cases e : i = j
    · simp [h e]
    · have : Nat.beq i j = false := by rw [← Bool.not_eq_true, Nat.beq_eq]; exact e
      simp [this]
  cases c with
  | f =>
    refine ⟨fun i hi => or fun e => ?_, or fun e => ?_⟩
    · rw [Nat.blt_eq, e]; exact h.1
    · rw [beq_iff_eq]; exact h.2 e
  | s =>
    obtain ⟨h1, h2, h3, h4⟩ := h
    refine ⟨fun i hi => ?_, ?_⟩
    · simp only [atom, Bool.and_eq_true]
      refine ⟨or fun e => ?_, or fun e => ?_, or fun e => ?_⟩
      · rw [Nat.ble_eq, e]; exact h1
      · rw [Nat.blt_eq, e]
        exact h2.resolve_left fun p1 => by have e : i = 6 - _ := e; dsimp only at p1 e; omega
      · rw [Bool.or_eq_true, Nat.beq_eq, Nat.blt_eq, e]; exact h3
    · simp only [atomK, Bool.or_eq_true, Bool.not_eq_true']
      by_cases hk : e.k = true
      · right; simp [h4 hk]
      · left; simpa using hk
  | b => exact ⟨fun i hi => or fun e => by rw [Nat.ble_eq, e]; exact h, rfl⟩
  | g => exact ⟨fun i hi => or fun e => by rw [Nat.blt_eq, e]; exact h, rfl⟩

/-- Mask of a kind out of a table with four entries. -/
def kmask (T : List ℕ) : Kind → ℕ
  | .o => T.getD 0 0
  | .K => T.getD 1 0
  | .V => T.getD 2 0
  | .L => T.getD 3 0

def kindsOK (l : List (HC × Cls)) (T : List ℕ) : Bool :=
  covers (atomK .o) l (kmask T .o) && (covers (atomK .K) l (kmask T .K) && (covers (atomK .V) l (kmask T .V) &&
    covers (atomK .L) l (kmask T .L)))

theorem half_mask {l : List (HC × Cls)} {T : List (List ℕ)} {U : List ℕ} (h : tableOK atom l T = true) (hU : kindsOK l U = true)
    {w : List ℕ} (hw : IsWord 5 6 w) {k : Kind} {n : ℕ} {x : HC × Cls} (hx : l[n]? = some x) (hp : 1 ≤ x.2.p) (H : Half x w k) :
    (Nat.land (and5 T w) (kmask U k)).testBit n = true := by
  obtain ⟨a, b⟩ := half_atom hp H
  simp only [kindsOK, Bool.and_eq_true] at hU
  have c : covers (atomK k) l (kmask U k) = true := by
    cases k
    exacts [hU.1, hU.2.1, hU.2.2.1, hU.2.2.2]
  change Nat.testBit (_ &&& _) n = true
  rw [Nat.testBit_and, and5_spec h hw hx a, covers_spec c hx b, Bool.and_self]

/-! ### Which sides fit together -/

/-- Conditions of `compat` and `kindOK` on the incoming side `x`, column `i` of the outgoing word having height `h`. -/
def atomC (i h : ℕ) (x : List ℕ × Kind) : Bool :=
  Nat.ble 6 (Nat.add h (hgt x.1 (Nat.sub 4 i))) && (!Nat.beq i 4 ||
    match x.2 with
    | .o => !isB x.1 || Nat.ble 2 h
    | .K | .V => Nat.ble h 1
    | .L => Nat.beq h 0)

/-- Conditions of the outgoing kind on the incoming word; `b`: the outgoing word has a 7-cup and a 6-cap. -/
def atomD (k : Kind) (b : Bool) (x : List ℕ × Kind) : Bool :=
  match k with
  | .o => !b || Nat.ble 2 (hgt x.1 4)
  | .K | .V => Nat.ble (hgt x.1 4) 1
  | .L => Nat.beq (hgt x.1 4) 0

/-- Table entries for the outgoing kind: ordinary with `b`, `K` or `V`, `L`. -/
def dmask (T : List ℕ) (k : Kind) (b : Bool) : ℕ :=
  match k with
  | .o => bif b then T.getD 0 0 else T.getD 3 0
  | .K | .V => T.getD 1 0
  | .L => T.getD 2 0

/-- All incoming sides that a point with outgoing word `w` and kind `k` can have. -/
def allowed (T : List (List ℕ)) (U : List ℕ) (w : List ℕ) (k : Kind) : ℕ := Nat.land (and5 T w) (dmask U k (isB w))

def sidesOK (l : List (List ℕ × Kind)) (T : List (List ℕ)) (U : List ℕ) : Bool :=
  tableOK atomC l T && (covers (atomD .o true) l (dmask U .o true) && (covers (atomD .o false) l (dmask U .o false) &&
    (covers (atomD .K true) l (dmask U .K true) && covers (atomD .L true) l (dmask U .L true))))

theorem allowed_spec {l : List (List ℕ × Kind)} {T : List (List ℕ)} {U : List ℕ} (h : sidesOK l T U = true) {o i : List ℕ}
    {k ks : Kind} (ho : IsWord 5 6 o) {n : ℕ} (hx : l[n]? = some (i, ks)) (hc : compat i o = true) (hk : kindOK k i o = true)
    (hs : kindOK ks o i = true) : (allowed T U o k).testBit n = true := by
  simp only [sidesOK, Bool.and_eq_true] at h
  obtain ⟨hT, d1, d2, d3, d4⟩ := h
  simp only [compat, Bool.and_eq_true, Nat.ble_eq] at hc
  have A : (and5 T o).testBit n = true := by
    refine and5_spec hT ho hx fun j hj => ?_
    simp only [atomC, Bool.and_eq_true, Nat.ble_eq]
    constructor
    · obtain rfl | rfl | rfl | rfl | rfl : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 := by omega
      exacts [hc.1.1.1.1, hc.1.1.1.2, hc.1.1.2, hc.1.2, hc.2]
    · by_cases e : j = 4
      · subst e
        have : (!Nat.beq 4 4) = false := rfl
        rw [this, Bool.false_or]
        cases ks <;> simp only [kindOK, Bool.and_eq_true] at hs ⊢
        exacts [hs, hs.2, hs.2, hs.2]
      · have : Nat.beq j 4 = false := by rw [← Bool.not_eq_true, Nat.beq_eq]; exact e
        simp [this]
  have B : (dmask U k (isB o)).testBit n = true := by
    cases k <;> simp only [kindOK, Bool.and_eq_true] at hk
    · cases hb : isB o
      · exact covers_spec d2 hx (by simp [atomD])
      · rw [hb] at hk; exact covers_spec d1 hx (by simpa [atomD] using hk)
    · exact covers_spec d3 hx hk.2
    · exact covers_spec d3 hx hk.2
    · exact covers_spec d4 hx hk.2
  change Nat.testBit (_ &&& _) n = true
  rw [Nat.testBit_and, A, B, Bool.and_self]

end TwoCase.Typed

#print axioms TwoCase.Typed.half_mask
#print axioms TwoCase.Typed.allowed_spec
