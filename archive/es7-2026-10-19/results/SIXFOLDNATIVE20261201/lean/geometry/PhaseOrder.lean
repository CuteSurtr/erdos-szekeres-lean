import ArchivedBase542c8a3a2c4484a7d60b
import ArchivedBase479e31a9e8d58d752c86
import PagedFormula
import Mathlib.Tactic

namespace HistoricalSixfoldOrder

open Std.Sat ArchivedResearchCNF Erdos810.SixteenCertificate

/-- The ten inner hexagons are indexed from zero here. The historical generators
enumerate all unordered pairs in lexicographic order. -/
abbrev Layer := Fin 10

def index (i j : Layer) : Nat := i.val * (19 - i.val) / 2 + (j.val - i.val - 1)

def pairs : List (Layer × Layer) :=
  (List.finRange 10).flatMap fun i =>
    ((List.finRange 10).filter (fun j => i < j)).map (fun j => (i, j))

def pairOf (k : Nat) : Option (Layer × Layer) := pairs[k]?

private theorem lookup : ∀ i j : Layer, i < j → pairOf (index i j) = some (i, j) := by
  native_decide

def assign {α : Type*} [LinearOrder α] (phase : Layer → α) (off : Nat)
    (rest : Nat → Bool) (v : Nat) : Bool :=
  if off ≤ v then
    match pairOf (v - off) with
    | some (i, j) => decide (phase i < phase j)
    | none => rest v
  else rest v

theorem assign_pair {α : Type*} [LinearOrder α] (phase : Layer → α) (off : Nat)
    (rest : Nat → Bool) {i j : Layer} (h : i < j) :
    assign phase off rest (off + index i j) = decide (phase i < phase j) := by
  simp [assign, lookup i j h]

theorem assign_outside {α : Type*} [LinearOrder α] (phase : Layer → α) (off : Nat)
    (rest : Nat → Bool) {v : Nat} (outside : v < off ∨ off + 45 ≤ v) :
    assign phase off rest v = rest v := by
  have count : pairs.length = 45 := by native_decide
  rcases outside with h | h
  · simp [assign, Nat.not_le.mpr h]
  · have none : pairOf (v - off) = none := by
      apply List.getElem?_eq_none
      omega
    simp [assign, show off ≤ v by omega, none]

def triples : List (Layer × Layer × Layer) :=
  pairs.flatMap fun ij =>
    ((List.finRange 10).filter (fun k => ij.2 < k)).map fun k => (ij.1, ij.2, k)

private theorem increasing : ∀ t : Layer × Layer × Layer, t ∈ triples →
    t.1 < t.2.1 ∧ t.2.1 < t.2.2 := by native_decide

def rows (off : Nat) (i j k : Layer) : CNF Nat :=
  [[(off + index i j, false), (off + index j k, false), (off + index i k, true)],
   [(off + index i j, true), (off + index j k, true), (off + index i k, false)]]

def orderCNF (off : Nat) : CNF Nat := triples.flatMap (fun t => rows off t.1 t.2.1 t.2.2)

theorem rows_true {α : Type*} [LinearOrder α] (phase : Layer → α) (off : Nat)
    (rest : Nat → Bool) {i j k : Layer} (ij : i < j) (jk : j < k) :
    CNF.eval (assign phase off rest) (rows off i j k) = true := by
  simp only [rows, CNF.eval_cons, CNF.eval_nil, CNF.Clause.eval_cons, CNF.Clause.eval_nil,
    assign_pair phase off rest ij, assign_pair phase off rest jk, assign_pair phase off rest (ij.trans jk)]
  by_cases ab : phase i < phase j <;> by_cases bc : phase j < phase k <;>
    by_cases ac : phase i < phase k <;> simp_all <;> order

theorem order_true {α : Type*} [LinearOrder α] (phase : Layer → α) (off : Nat)
    (rest : Nat → Bool) : CNF.eval (assign phase off rest) (orderCNF off) = true := by
  apply List.all_eq_true.mpr
  intro clause member
  obtain ⟨t, ht, hc⟩ := List.mem_flatMap.mp member
  obtain ⟨ij, jk⟩ := increasing t ht
  exact List.all_eq_true.mp (rows_true phase off rest ij jk) clause hc

private def prefixMatches (off : Nat) : List String → Bool
  | [] => false
  | first :: _ =>
    let parsed := readDimacs first
    decide (240 ≤ parsed.length ∧ parsed.take 240 = orderCNF off)

private theorem matches_sound (off : Nat) (blocks : List String) (h : prefixMatches off blocks = true) :
    (blocks.flatMap readDimacs).take 240 = orderCNF off := by
  cases blocks with
  | nil => contradiction
  | cons first rest =>
    have valid : 240 ≤ (readDimacs first).length ∧ (readDimacs first).take 240 = orderCNF off :=
      of_decide_eq_true h
    rw [List.flatMap_cons, List.take_append_of_le_length valid.1, valid.2]

private theorem first_orders {α : Type*} [LinearOrder α] (phase : Layer → α)
    (rest : Nat → Bool) (off : Nat) (pages : Array String) (hit : prefixMatches off pages.toList = true) :
    CNF.eval (assign phase off rest) ((formula pages).take 240) = true := by
  unfold formula
  rw [matches_sound _ _ hit]
  exact order_true phase off rest

private theorem matchA : prefixMatches 7634 ArchivedBase542c8a3a2c4484a7d60b.pages.toList = true := by
  native_decide

private theorem matchB : prefixMatches 0 ArchivedBase479e31a9e8d58d752c86.pages.toList = true := by
  native_decide

/-- Both complete, independently refuted DIMACS inputs have these exact first
240 clauses. Their phase variables occupy different offsets. -/
theorem historical_order_clauses {α : Type*} [LinearOrder α] (phase : Layer → α)
    (rest : Nat → Bool) :
    CNF.eval (assign phase 7634 rest) ((formula ArchivedBase542c8a3a2c4484a7d60b.pages).take 240) = true ∧
    CNF.eval (assign phase 0 rest) ((formula ArchivedBase479e31a9e8d58d752c86.pages).take 240) = true := by
  exact ⟨first_orders phase rest 7634 _ matchA, first_orders phase rest 0 _ matchB⟩

end HistoricalSixfoldOrder
