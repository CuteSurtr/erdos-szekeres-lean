import Split.Facts

/-!
# Half classes with F1 and F2 as numbers

F1 is one more condition on a column. F2 is a disjunction of two conditions on columns: the mask of a side is
`columns ∧ kind ∧ (first alternative ∨ second alternative)` (`sm`).
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 TwoCase.Typed

namespace TwoCase.Wide.Facts

def Half (x : HC × Cls) (w : List ℕ) (k : Kind) : Prop :=
  match x.1 with
  | .f => FstA x.2 w k
  | .s => SndA x.2 w k
  | .b | .g => Wide.Half x w k

/-- `a`, `b` at least 2, then `c`. -/
def two (a b : ℕ) (c : Bool) : Bool := !Nat.ble 2 a || (!Nat.ble 2 b || c)

theorem two_of {a b : ℕ} {c : Bool} (h : 2 ≤ a → 2 ≤ b → c = true) : two a b c = true := by
  by_cases ha : 2 ≤ a
  · by_cases hb : 2 ≤ b
    · simp [two, h ha hb]
    · have : Nat.ble 2 b = false := by rw [← Bool.not_eq_true, Nat.ble_eq]; exact hb
      simp [two, this]
  · have : Nat.ble 2 a = false := by rw [← Bool.not_eq_true, Nat.ble_eq]; exact ha
    simp [two, this]

/-- What `Half x` says about column `i` of height `h`, F2 left out. -/
def atom (i h : ℕ) (x : HC × Cls) : Bool :=
  Wide.atom i h x && (match x.1 with
    | .f => two x.2.ps x.2.qs (!Nat.beq i (Nat.sub x.2.ps 2) || Nat.ble (Nat.sub x.2.qs 1) h)
    | _ => true)

/-- First alternative of F2. -/
def atomA (i h : ℕ) (x : HC × Cls) : Bool :=
  match x.1 with
  | .s => two x.2.p x.2.q (!Nat.beq i 3 || Nat.blt h (Nat.sub 8 x.2.q))
  | _ => true

/-- Second alternative of F2. -/
def atomB (i h : ℕ) (x : HC × Cls) : Bool :=
  match x.1 with
  | .s => two x.2.p x.2.q (!Nat.beq i (Nat.sub 6 x.2.p) || Nat.blt h 5)
  | _ => true

theorem half_wide {x : HC × Cls} {w : List ℕ} {k : Kind} (h : Half x w k) : Wide.Half x w k := by
  obtain ⟨c, e⟩ := x
  cases c
  exacts [h.1, h.1, h, h]

theorem half_atom {x : HC × Cls} (hp : 1 ≤ x.2.p) {w : List ℕ} {k : Kind} (h : Half x w k) :
    (∀ i < 5, atom i (hgt w i) x = true) ∧ atomK k x = true ∧
      ((∀ i < 5, atomA i (hgt w i) x = true) ∨ ∀ i < 5, atomB i (hgt w i) x = true) := by
  have W := Wide.half_atom hp (half_wide h)
  have or {i j : ℕ} {b : Bool} (h : i = j → b = true) : (!Nat.beq i j || b) = true := by
    by_cases e : i = j
    · simp [h e]
    · have : Nat.beq i j = false := by rw [← Bool.not_eq_true, Nat.beq_eq]; exact e
      simp [this]
  refine ⟨fun i hi => ?_, W.2, ?_⟩
  · rw [atom, W.1 i hi, Bool.true_and]
    obtain ⟨c, e⟩ := x
    cases c with
    | f => exact two_of fun a b => or fun j => by rw [Nat.ble_eq, j]; exact h.2 a b
    | s => rfl
    | b => rfl
    | g => rfl
  · obtain ⟨c, e⟩ := x
    cases c with
    | s =>
      by_cases a : 2 ≤ e.p ∧ 2 ≤ e.q
      · refine (h.2 a.1 a.2).imp (fun h i _ => two_of fun _ _ => or fun j => ?_) fun h i _ => two_of fun _ _ => or fun j => ?_
        · rw [Nat.blt_eq, j]; exact h
        · rw [Nat.blt_eq, j]; exact h
      · exact .inl fun i _ => two_of fun a1 a2 => absurd ⟨a1, a2⟩ a
    | f => exact .inl fun _ _ => rfl
    | b => exact .inl fun _ _ => rfl
    | g => exact .inl fun _ _ => rfl

/-- The mask of a side. -/
def sm (T TA TB : List (List ℕ)) (U : List ℕ) (w : List ℕ) (k : Kind) : ℕ :=
  Nat.land (Nat.land (and5 T w) (kmask U k)) (Nat.lor (and5 TA w) (and5 TB w))

theorem half_mask {l : List (HC × Cls)} {T TA TB : List (List ℕ)} {U : List ℕ} (h : tableOK atom l T = true)
    (hA : tableOK atomA l TA = true) (hB : tableOK atomB l TB = true) (hU : kindsOK l U = true) {w : List ℕ} (hw : IsWord 5 6 w)
    {k : Kind} {n : ℕ} {x : HC × Cls} (hx : l[n]? = some x) (hp : 1 ≤ x.2.p) (H : Half x w k) : (sm T TA TB U w k).testBit n = true := by
  obtain ⟨a, b, d⟩ := half_atom hp H
  simp only [kindsOK, Bool.and_eq_true] at hU
  have c : covers (atomK k) l (kmask U k) = true := by
    cases k
    exacts [hU.1, hU.2.1, hU.2.2.1, hU.2.2.2]
  change Nat.testBit ((_ &&& _) &&& (_ ||| _)) n = true
  rw [Nat.testBit_and, Nat.testBit_and, Nat.testBit_or, and5_spec h hw hx a, covers_spec c hx b, Bool.true_and, Bool.true_and, Bool.or_eq_true]
  exact d.imp (and5_spec hA hw hx) (and5_spec hB hw hx)

end TwoCase.Wide.Facts

#print axioms TwoCase.Wide.Facts.half_mask
