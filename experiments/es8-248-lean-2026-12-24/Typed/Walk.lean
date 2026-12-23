import Typed.Cover

/-!
# The kernel walk

A set of the 654 "half classes" is a number: bit `n < 327` stands for "class `n` has `V`", bit `327 + n` for "class `n` has `Y`".
A type has the set `O ∩ I`, where `O` depends on its outgoing word and kind and `I` on its incoming word and mirror kind.

For one outgoing side `r` all incoming sides are the leaves of a tree. A node carries a set `M` that contains the sets of all types
below it. A step `hit p w` tests once, for all types below, that row `p` hits them: `M` meets neither the kill sets of the row nor
the classes that forbid the word `w` of its family. The trees are untrusted: `run` returns the set of leaves for which
everything was verified.

The functions are written with recursors and `Nat.land`, `Nat.beq`, …, which the kernel evaluates directly.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3

namespace TwoCase.Typed

/-- A table with entries at the leaves; the index is read from its lowest binary digit on. -/
inductive BT (α : Type) where
  | leaf (a : α)
  | node (l r : BT α)

noncomputable def BT.get {α : Type} (T : BT α) : ℕ → α :=
  BT.rec (motive := fun _ => ℕ → α) (fun a _ => a)
    (fun _ _ l r i => Bool.rec (r (Nat.div i 2)) (l (Nat.div i 2)) (Nat.beq (Nat.mod i 2) 0)) T

/-- An entry of a table together with its place. -/
structure At {α : Type} (T : BT α) (N : ℕ) where
  i : ℕ
  d : α
  ok : T.get i = d
  lt : i < N

/-- Row: kill sets, the sets on which the word is tested, words of the family, multiplier, number of the family. -/
structure RowD where
  K : ℕ
  L : ℕ
  F : ℕ
  y : ℕ
  f : ℕ

/-- Word: heights, and the half classes that forbid it. -/
structure WordD where
  w : List ℕ
  B : ℕ

/-- One side of a type: word, kind, sets as outgoing and as incoming side, rows on types, slack, weights. -/
structure SideD where
  w : List ℕ
  k : Kind
  O : ℕ
  I : ℕ
  E : ℕ
  s : ℕ
  G : ℕ

inductive Tr (ρ ω ι : Type) where
  | leaf (j : ι)
  | fork (a b : Tr ρ ω ι)
  | hit (r : ρ) (w : ω) (t : Tr ρ ω ι)
  | node (M : ℕ) (t : Tr ρ ω ι)

/-- Digit `j` of `T` in base `2 ^ 40`, as in `dg`. -/
abbrev d40 (T j : ℕ) : ℕ := Nat.mod (Nat.shiftRight T (Nat.mul 40 j)) 1099511627776

section Run

variable {RT : BT RowD} {WT : BT WordD} {ST : BT SideD} {R W J : ℕ}

/-- `O`, `s`, `G`: data of the outgoing side number `r`. Arguments of the result: set of the node, rows already used, weight. -/
noncomputable def Tr.run (O s G r need : ℕ) (t : Tr (At RT R) (At WT W) (At ST J)) : ℕ → ℕ → ℕ → ℕ :=
  Tr.rec (motive := fun _ => ℕ → ℕ → ℕ → ℕ)
    (fun j M _ a => Bool.rec 0 (Bool.rec 0 (Bool.rec 0 (Nat.pow 2 j.i)
        (Nat.ble need (Nat.add (Nat.add a (d40 j.d.G r)) s))) (Nat.ble (d40 G j.i) a))
      (Nat.beq (Nat.land j.d.I (Nat.xor O M)) 0))
    (fun _ _ a b M A g => Nat.lor (a M A g) (b M A g))
    (fun p w _ t M A g => Bool.rec 0 (Bool.rec (Bool.rec 0 (t M (Nat.lor A (Nat.pow 2 p.i)) (Nat.add g p.d.y))
        (Nat.beq (Nat.land A (Nat.pow 2 p.i)) 0)) 0 (Nat.beq (Nat.land p.d.F (Nat.pow 2 w.i)) 0))
      (Nat.beq (Nat.land M (Nat.lor p.d.K (Nat.land p.d.L w.d.B))) 0))
    (fun M' _ t M A g => Bool.rec 0 (t M' A g) (Nat.beq (Nat.land M' M) M')) t

end Run

end TwoCase.Typed
