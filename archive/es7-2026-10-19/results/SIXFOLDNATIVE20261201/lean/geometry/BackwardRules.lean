import OrientationLiterals
import PhaseOrder

namespace HistoricalSixfoldBackward

open Std.Sat HistoricalSixfoldOrbits

abbrev Vertex := Fin 66
abbrev Literal := Nat × Bool

structure Endpoints where
  depth : Nat
  pivot : Vertex
  first : Vertex
  second : Vertex

private def codes : Array Nat :=
  ((include_str "BackwardVariables.txt").splitOn " ").toArray.map String.toNat!

private def vertex (n : Nat) : Vertex := ⟨n % 66, Nat.mod_lt _ (by decide)⟩

/-- The clause parser numbers variables from zero. The archived variable map uses DIMACS numbering. -/
def endpoints (v : Nat) : Endpoints :=
  let n := (codes[v + 1]?.getD 0) - 1
  ⟨2 + n / 287496, vertex (n / 4356), vertex (n / 66), vertex n⟩

def auxiliary (v : Nat) : Prop := 7679 ≤ v ∧ v < 78059
instance (v : Nat) : Decidable (auxiliary v) := inferInstanceAs (Decidable (_ ∧ _))

theorem variable_layout : codes.size = 78060 ∧
    (List.range 78059).all (fun v => decide (auxiliary v) == (codes[v + 1]?.getD 0 != 0)) = true := by
  native_decide

def negativeTurn (p a b : Vertex) : Literal :=
  (dimacsVariable p a b - 1, !(literalPolarity p a b))

inductive Rule where
  | seed (head : Nat)
  | extend (tail head : Nat)
  | terminal (tail : Nat) (a : Vertex)

def Rule.clause : Rule → CNF.Clause Nat
  | .seed head =>
    let d := endpoints head
    [(head, true), negativeTurn d.pivot d.first d.second]
  | .extend tail head =>
    let t := endpoints tail
    let a := (endpoints head).first
    [(tail, false), negativeTurn t.pivot a t.first, negativeTurn a t.first t.second, (head, true)]
  | .terminal tail a =>
    let t := endpoints tail
    [(tail, false), negativeTurn t.pivot a t.first, negativeTurn a t.first t.second]

/-- These inequalities put the new vertex in the pivot's pool and make both turns strict tests. -/
def joins (d : Endpoints) (a : Vertex) : Prop :=
  d.pivot < a ∧ d.pivot < d.first ∧ a ≠ d.first ∧ a ≠ d.second ∧ d.first ≠ d.second

instance (d : Endpoints) (a : Vertex) : Decidable (joins d a) := inferInstanceAs (Decidable (_ ∧ _))

def Rule.valid : Rule → Bool
  | .seed head =>
    let d := endpoints head
    decide (auxiliary head ∧ d.depth = 2 ∧ d.pivot < d.first ∧ d.pivot < d.second ∧ d.first ≠ d.second)
  | .extend tail head =>
    let t := endpoints tail
    let d := endpoints head
    decide (auxiliary tail ∧ auxiliary head ∧ 2 ≤ t.depth ∧ t.depth < 6 ∧ d.depth = t.depth + 1 ∧
      d.pivot = t.pivot ∧ d.second = t.first ∧ joins t d.first)
  | .terminal tail a =>
    let t := endpoints tail
    decide (auxiliary tail ∧ t.depth = 6 ∧ joins t a)

private def suggested : CNF.Clause Nat → Option Rule
  | [(v, true), _] => some (.seed v)
  | [(t, false), _, _, (v, true)] => some (.extend t v)
  | [(t, false), radial, turn] =>
    let d := endpoints t
    let matchStart := fun (a : Vertex) =>
      radial == negativeTurn d.pivot a d.first && turn == negativeTurn a d.first d.second
    ((List.finRange 66).find? matchStart).map (.terminal t)
  | _ => none

/-- Accept only if the rule reconstructs every signed literal of the supplied original row. -/
def checked (row : CNF.Clause Nat) : Bool :=
  match suggested row with
  | some rule => decide (row = rule.clause) && rule.valid
  | none => false

theorem checked_witness {row : CNF.Clause Nat} (ok : checked row = true) :
    ∃ rule : Rule, row = rule.clause ∧ rule.valid = true := by
  unfold checked at ok
  split at ok
  · rename_i rule _
    exact ⟨rule, by simpa using ok⟩
  · contradiction

end HistoricalSixfoldBackward
