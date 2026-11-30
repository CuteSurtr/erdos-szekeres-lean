import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Mathlib.Util.AssertNoSorry

namespace ArchivedLRATPages

open Std.Sat Std.Tactic.BVDecide LRAT LRAT.Internal
open Formula

/-- A completed page either passes the live clause database to the next page or ends the proof. -/
inductive PageResult (n : Nat) where
  | next (f : DefaultFormula n)
  | done (r : Result)

def consume {n : Nat} (f : DefaultFormula n) (actions : List (DefaultClauseAction n)) : PageResult n :=
  match actions with
  | [] => .next f
  | .addEmpty _ hints :: _ =>
    let (_, success) := performRupAdd f Clause.empty hints
    if success then .done .success else .done .rupFailure
  | .addRup _ c hints :: rest =>
    let (updated, success) := performRupAdd f c hints
    if success then consume updated rest else .done .rupFailure
  | .addRat _ c pivot rup rat :: rest =>
    let (updated, success) := performRatAdd f c pivot rup rat
    if success then consume updated rest else .done .rupFailure
  | .del ids :: rest => consume (delete f ids) rest

def resume {n} (state : PageResult n) (tail : List (DefaultClauseAction n)) : Result :=
  match state with
  | .next f => lratChecker f tail
  | .done r => r

theorem consume_spec {n} (f : DefaultFormula n) (xs tail : List (DefaultClauseAction n)) :
    resume (consume f xs) tail = lratChecker f (xs ++ tail) := by
  induction xs generalizing f with
  | nil => rfl
  | cons act rest ih =>
    cases act with
    | addEmpty id hints =>
      simp only [consume,List.cons_append,lratChecker]
      split <;> rfl
    | addRup id c hints =>
      simp only [consume,List.cons_append,lratChecker]
      split <;> first | exact ih _ | rfl
    | addRat id c pivot rup rat =>
      simp only [consume,List.cons_append,lratChecker]
      split <;> first | exact ih _ | rfl
    | del ids => simpa only [consume,List.cons_append,lratChecker] using ih (delete f ids)

def normalize (n : Nat) (xs : List IntAction) : List (DefaultClauseAction n) :=
  (xs.map (intActionToDefaultClauseAction n)).filterMap fun
    | none => none
    | some (.addEmpty id hints) => some (.addEmpty id hints)
    | some (.addRup id c hints) => some (.addRup id c hints)
    | some (.del ids) => some (.del ids)
    | some (.addRat id c pivot rup rat) =>
      if pivot ∈ Clause.toList c then some (.addRat id c pivot rup rat) else none

theorem normalize_append (n) (a b : List IntAction) :
    normalize n (a ++ b) = normalize n a ++ normalize n b := by simp [normalize]

def parsePage (text : String) : List IntAction :=
  ((LRAT.parseLRATProof text.toUTF8).toOption.getD #[]).toList

def run {n} (f : DefaultFormula n) (pages : List String) : Result :=
  match pages with
  | [] => .outOfProof
  | text :: rest =>
    match consume f (normalize n (parsePage text)) with
    | .next updated => run updated rest
    | .done result => result

theorem run_spec {n} (f : DefaultFormula n) (pages : List String) :
    run f pages = lratChecker f (normalize n (pages.flatMap parsePage)) := by
  induction pages generalizing f with
  | nil => rfl
  | cons text rest ih =>
    rw [List.flatMap_cons,normalize_append, ← consume_spec]
    unfold run
    cases h : consume f (normalize n (parsePage text)) with
    | next g => exact ih g
    | done r => rfl

def check (pages : List String) (cnf : CNF Nat) : Bool :=
  run (CNF.convertLRAT cnf) pages == .success

theorem check_sound (pages : List String) (cnf : CNF Nat) (ok : check pages cnf = true) : cnf.Unsat := by
  apply LRAT.check_sound (pages.flatMap parsePage).toArray
  unfold check at ok
  rw [run_spec] at ok
  unfold LRAT.check
  simp only [beq_iff_eq] at ok
  simp only [decide_eq_true_eq]
  rw [← ok]
  congr 1
  unfold normalize
  congr 1
  funext entry
  cases entry with
  | none => rfl
  | some action => cases action <;> rfl

end ArchivedLRATPages

assert_no_sorry ArchivedLRATPages.check_sound
#print axioms ArchivedLRATPages.check_sound
