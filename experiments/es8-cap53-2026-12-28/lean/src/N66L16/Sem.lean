import N66L16.Formula
import N66L16.TailChk
import N66R15Geo.Final

/-!
# N66L16.Sem: meanings and the lemma list for the step 54 -> 53

`Gaps16` lists every new fact that the end theorem needs, one field per lemma; `n66_bound_53_of_gaps` (Assembly.lean) is
proved from `Gaps16`, the verdicts and November's lemmas alone, so the list is complete.
-/

namespace N66L16
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks N66E15 N66G15

open Classical in
/-- Number of states of the mask `m` that are used (`u = true`) or unused (`u = false`). -/
noncomputable def cnt (x : Fin 70 → Prop) (u : Bool) (m : ℕ) : ℕ :=
  (Finset.univ.filter fun s : Fin 70 => m.testBit s.val = true ∧ (x s ↔ u = true)).card

open Classical in
/-- The intended assignment: November's for the old atoms, the counting facts for the auxiliary variables. -/
noncomputable def meaning16 (M : Model) : Var → Bool
  | .old a => M.meaning a
  | .aux k => match auxFact k with
    | some (u, m, t) => decide (t ≤ cnt M.occ u m)
    | none => false

def Holds16 (M : Model) (F : List (List Lit)) : Prop := ∀ cl ∈ F, ∃ l ∈ cl, meaning16 M l.2 = l.1

/-- "Unused in D >= unused in C", written with used states (C and D have 20 states each). -/
def MirIneq (x : Fin 70 → Prop) : Prop := cnt x true dMask ≤ cnt x true cMask

/-- `v` ends a 5-cap and a 5-cup. -/
def EndsBoth (cup : ℕ → ℕ → ℕ → Bool) (v : ℕ) : Prop :=
  (∃ p u, SEPath cup false p u v 5) ∧ ∃ p u, SEPath cup true p u v 5

/-- `v` starts a 5-cap and a 5-cup (inside `0 .. n - 1`). -/
def StartsBoth (cup : ℕ → ℕ → ℕ → Bool) (n v : ℕ) : Prop :=
  (∃ u q, q < n ∧ SEPath cup false v u q 5) ∧ ∃ u q, q < n ∧ SEPath cup true v u q 5

/-- `cup'` is `cup` with the order of the points reversed and the colours of the triples kept. -/
def Reversed (n : ℕ) (cup cup' : ℕ → ℕ → ℕ → Bool) : Prop :=
  ∀ i j k, i < j → j < k → k < n → cup' i j k = cup (n - 1 - k) (n - 1 - j) (n - 1 - i)

/-- **The new facts**, one field per lemma of Lemmas.lean. -/
structure Gaps16 : Prop where
  /-- N1: an inner clause of a totalizer holds in every model. -/
  inner : ∀ (M : Model) (cl : List Lit), okInner cl = true → ∃ l ∈ cl, meaning16 M l.2 = l.1
  /-- N2: a closing clause of the counter holds if at most 16 free states are unused. -/
  count : ∀ (M : Model) (cl : List Lit), cnt M.occ false freeMask ≤ 16 → okCount cl = true →
    ∃ l ∈ cl, meaning16 M l.2 = l.1
  /-- N3: a closing clause of the mirror block holds under the mirror inequality. -/
  mirror : ∀ (M : Model) (cl : List Lit), MirIneq M.occ → okMirror cl = true → ∃ l ∈ cl, meaning16 M l.2 = l.1
  /-- N4: 54 points leave at most 16 free states unused. -/
  unused : ∀ M : Model, 54 ≤ M.n → cnt M.occ false freeMask ≤ 16
  /-- N5: x -> -x stays in the class and reverses the order, colours kept. -/
  reverse : ∀ n (c : Configuration n), InClass c → ∃ c' : Configuration n, InClass c' ∧ Reversed n c.cup c'.cup
  /-- N6: reversal exchanges "ends both" and "starts both". -/
  ends_rev : ∀ n (cup cup' : ℕ → ℕ → ℕ → Bool), Reversed n cup cup' → ∀ v < n,
    (EndsBoth cup' v ↔ StartsBoth cup n (n - 1 - v)) ∧ (StartsBoth cup' n v ↔ EndsBoth cup (n - 1 - v))
  /-- N7: the points that end both are exactly those with state in D. -/
  ends_D : ∀ (M : Model), ∀ v < M.n, EndsBoth M.cup v ↔ dMask.testBit (idxOf M.cup v) = true
  /-- N8 (P1 + P2): the points that start both have their state in C. -/
  starts_C : ∀ (M : Model), ∀ v < M.n, StartsBoth M.cup M.n v → cMask.testBit (idxOf M.cup v) = true
  /-- N9: used states of a mask = points with state in the mask. -/
  cnt_points : ∀ (M : Model) (m : ℕ),
    cnt M.occ true m = ((Finset.range M.n).filter fun v => m.testBit (idxOf M.cup v) = true).card
  /-- N10: C and D are closed under the colour exchange. -/
  cnt_tau : ∀ x : Fin 70 → Prop, cnt (fun s => x (tau s)) true dMask = cnt x true dMask ∧
    cnt (fun s => x (tau s)) true cMask = cnt x true cMask
  /-- N11: the 15,648 rows, from November's 629 row-certificate verdicts. -/
  rows : N66R15Geo.RowCertsUnsat → RowsValid R16

end N66L16
