import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Mathlib.Util.AssertNoSorry

namespace ErdosSzekeres.HalfTurn.LRATPages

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

end ErdosSzekeres.HalfTurn.LRATPages

namespace ErdosSzekeres.HalfTurn.Dimacs

open Std.Sat

private def decodeLiteral (i : Int) : Option (Literal Nat) :=
  if i = 0 then none else some (i.natAbs - 1, decide (0 < i))

/-- Read the canonical, one-clause-per-line DIMACS generated for the C2 search. -/
def readDimacs (input : String) : CNF Nat :=
  ((input.splitOn "\n").filter fun row ↦ !row.isEmpty && !row.startsWith "p" && !row.startsWith "c").map
    fun row ↦ (row.splitOn " ").filterMap fun token ↦ token.toInt?.bind decodeLiteral


/-- A complete DIMACS file can be represented by consecutive text blocks ending at clause boundaries. -/
def formula (blocks : Array String) : CNF Nat :=
  blocks.toList.flatMap readDimacs

structure Positions where
  block : Nat
  lines : List Nat

def readPositions (text : String) : List Positions :=
  (text.splitOn "\n").filterMap fun row ↦
    match (row.splitOn " ").filterMap String.toNat? with
    | n :: ns => some ⟨n,ns⟩
    | [] => none

def selectedFrom (blocks : Array String) (g : Positions) : CNF Nat :=
  match blocks[g.block]? with
  | none => []
  | some source =>
    let clauses := (readDimacs source).toArray
    g.lines.filterMap fun i ↦ clauses[i]?

def selected (blocks : Array String) (groups : List Positions) : CNF Nat :=
  groups.flatMap (selectedFrom blocks)

theorem selected_mem {blocks : Array String} {groups : List Positions} {clause : CNF.Clause Nat}
    (h : clause ∈ selected blocks groups) : clause ∈ formula blocks := by
  obtain ⟨g, _, hg⟩ := List.mem_flatMap.mp h
  unfold selectedFrom at hg
  split at hg
  · simp at hg
  · rename_i raw eqn
    obtain ⟨i, _, found⟩ := List.mem_filterMap.mp hg
    obtain ⟨hi, val⟩ := getElem?_eq_some_iff.mp found
    have hcl := Array.getElem_mem_toList (xs := (readDimacs raw).toArray) (i := i) hi
    rw [val] at hcl
    obtain ⟨hb, block⟩ := getElem?_eq_some_iff.mp eqn
    have hm := Array.getElem_mem_toList (xs := blocks) (i := g.block) hb
    rw [block] at hm
    exact List.mem_flatMap.mpr ⟨raw, hm, by simpa using hcl⟩

theorem unsat_of_member_subset {part full : CNF Nat} (sub : ∀ c ∈ part, c ∈ full)
    (bad : part.Unsat) : full.Unsat := by
  intro assignment
  cases h : CNF.eval assignment full with
  | false => rfl
  | true =>
    have ok : CNF.eval assignment part = true :=
      List.all_eq_true.mpr (fun c hc => List.all_eq_true.mp h c (sub c hc))
    have impossible := bad assignment
    rw [ok] at impossible
    contradiction

theorem unsat_of_selected_pages (blocks : Array String) (groups : List Positions) (pages : List String)
    (ok : ErdosSzekeres.HalfTurn.LRATPages.check pages (selected blocks groups) = true) : CNF.Unsat (formula blocks) :=
  unsat_of_member_subset (fun _ hc => selected_mem hc) (ErdosSzekeres.HalfTurn.LRATPages.check_sound _ _ ok)

/-- A named cube requires all of its signed literals to hold. -/
def readCubes (input : String) : List (String × CNF.Clause Nat) :=
  (input.splitOn "\n").filterMap fun row ↦
    if row.isEmpty then none else
    match row.splitOn " " with
    | name :: tokens => some (name, tokens.filterMap fun t ↦ t.toInt?.bind decodeLiteral)
    | [] => none

def excludeCubes (cubes : List (String × CNF.Clause Nat)) : CNF Nat :=
  cubes.map fun entry ↦ entry.2.map Literal.negate

theorem formula_append (a b : Array String) : formula (a ++ b) = formula a ++ formula b := by
  simp [formula]

/-- A refutation of the base together with all cube exclusions forces some named cube. -/
theorem covered_of_unsat {base : CNF Nat} {cubes : List (String × CNF.Clause Nat)}
    (bad : (base ++ excludeCubes cubes).Unsat) (v : Nat → Bool) (sat : base.eval v = true) :
    ∃ e ∈ cubes, ∀ l ∈ e.2, v l.1 = l.2 := by
  classical
  apply Classical.byContradiction
  intro h
  have allExcluded : (excludeCubes cubes).eval v = true := by
    apply List.all_eq_true.mpr
    intro clause hm
    obtain ⟨e, he, rfl⟩ := List.mem_map.mp hm
    apply List.any_eq_true.mpr
    have someFalse : ¬ ∀ l ∈ e.2, v l.1 = l.2 := fun ok ↦ h ⟨e, he, ok⟩
    simp only [Classical.not_forall] at someFalse
    obtain ⟨l, member, diff⟩ := someFalse
    refine ⟨l.negate, List.mem_map.mpr ⟨l, member, rfl⟩, ?_⟩
    change (v l.1 == !l.2) = true
    cases x : v l.1 <;> cases y : l.2 <;> simp_all only [Bool.not_true, Bool.not_false, beq_self_eq_true, not_true_eq_false]
  have clash := bad v
  rw [CNF.eval_append, sat, allExcluded] at clash
  contradiction

end ErdosSzekeres.HalfTurn.Dimacs

assert_no_sorry ErdosSzekeres.HalfTurn.Dimacs.unsat_of_selected_pages
#print axioms ErdosSzekeres.HalfTurn.Dimacs.unsat_of_selected_pages
