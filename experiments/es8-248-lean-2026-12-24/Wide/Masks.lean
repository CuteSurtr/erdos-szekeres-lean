import Wide.Cover
import Typed.Sound
import Typed.Kernel

/-! # Half classes of the 345 classes as numbers. Lists, tables and sides are those of `Typed.Masks`. -/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 TwoCase.Typed

namespace TwoCase.Wide

deriving instance DecidableEq for Cls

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
      ((!Nat.beq i 4 || (Nat.beq x.2.q 1 || Nat.blt h (Nat.sub 8 x.2.q))) &&
        (!Nat.beq i 0 || (!Nat.beq x.2.k 2 || Nat.blt h 6))))

def Kind.isK : Kind → Bool
  | .K => true
  | _ => false

def Kind.isL : Kind → Bool
  | .L => true
  | _ => false

def Kind.iso : Kind → Bool
  | .o => true
  | _ => false

/-- What it says about the kind. -/
def atomK (k : Kind) (x : HC × Cls) : Bool :=
  match x.1 with
  | .f => (!Nat.beq x.2.p 5 || (Nat.beq x.2.k 1 == k.kv)) && ((!Nat.beq x.2.q 6 || (Nat.beq x.2.k 2 == Kind.isK k)) &&
      (!Nat.beq x.2.ks 2 || Kind.iso k))
  | .s => (!Nat.beq x.2.k 1 || Kind.isL k) && (!Nat.beq x.2.k 2 || !Kind.isL k)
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
    obtain ⟨h1, h2, h3, h4⟩ := h
    refine ⟨fun i hi => or fun e => ?_, ?_⟩
    · rw [Nat.blt_eq, e]; exact h1
    · simp only [atomK, Bool.and_eq_true]
      refine ⟨or fun e => ?_, or fun e => ?_, or fun e => ?_⟩
      · rw [beq_iff_eq, Bool.eq_iff_iff, Nat.beq_eq]; exact h2 e
      · rw [beq_iff_eq, Bool.eq_iff_iff, Nat.beq_eq]
        exact (h3 e).trans (by cases k <;> simp [Kind.isK])
      · rw [h4 e]; rfl
  | s =>
    obtain ⟨h1, h2, h3, h4, h5⟩ := h
    refine ⟨fun i hi => ?_, ?_⟩
    · simp only [atom, Bool.and_eq_true]
      refine ⟨or fun e => ?_, or fun e => ?_, or fun e => ?_, or fun e => or fun e2 => ?_⟩
      · rw [Nat.ble_eq, e]; exact h1
      · rw [Nat.blt_eq, e]
        exact h2.resolve_left fun p1 => by have e : i = 6 - _ := e; dsimp only at p1 e; omega
      · rw [Bool.or_eq_true, Nat.beq_eq, Nat.blt_eq, e]; exact h3
      · rw [Nat.blt_eq, e]; exact (h5 e2).1
    · simp only [atomK, Bool.and_eq_true]
      refine ⟨or fun e => ?_, or fun e => ?_⟩
      · rw [h4 e]; rfl
      · have := (h5 e).2
        cases k <;> simp_all [Kind.isL]
  | b => exact ⟨fun i hi => or fun e => by rw [Nat.ble_eq, e]; exact h, rfl⟩
  | g => exact ⟨fun i hi => or fun e => by rw [Nat.blt_eq, e]; exact h, rfl⟩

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

end TwoCase.Wide

#print axioms TwoCase.Wide.half_mask
