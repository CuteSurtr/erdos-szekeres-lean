import SixteenPointCertificate

set_option autoImplicit false
namespace ArchivedResearchCNF

open Std.Sat Std.Tactic.BVDecide

/-- A complete DIMACS file can be represented by consecutive text blocks ending at clause boundaries. -/
def formula (blocks : Array String) : CNF Nat :=
  blocks.toList.flatMap Erdos810.SixteenCertificate.readDimacs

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
    let clauses := (Erdos810.SixteenCertificate.readDimacs source).toArray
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
    have hcl := Array.getElem_mem_toList (xs := (Erdos810.SixteenCertificate.readDimacs raw).toArray) (i := i) hi
    rw [val] at hcl
    obtain ⟨hb, block⟩ := getElem?_eq_some_iff.mp eqn
    have hm := Array.getElem_mem_toList (xs := blocks) (i := g.block) hb
    rw [block] at hm
    exact List.mem_flatMap.mpr ⟨raw, hm, by simpa using hcl⟩

/-- Lean only evaluates selected blocks when checking the certificate. The conclusion covers every original clause. -/
theorem unsat_of_checked_blocks (blocks : Array String) (groups : List Positions) (proof : Array LRAT.IntAction)
    (ok : LRAT.check proof (selected blocks groups) = true) : CNF.Unsat (formula blocks) := by
  have refuted := LRAT.check_sound proof (selected blocks groups) ok
  intro assignment
  cases full : CNF.eval assignment (formula blocks) with
  | false => rfl
  | true =>
    have sub : CNF.eval assignment (selected blocks groups) = true := by
      apply List.all_eq_true.mpr
      intro c hc
      exact List.all_eq_true.mp full c (selected_mem hc)
    have impossible := refuted assignment
    rw [sub] at impossible
    contradiction

end ArchivedResearchCNF

assert_no_sorry ArchivedResearchCNF.unsat_of_checked_blocks
#print axioms ArchivedResearchCNF.unsat_of_checked_blocks
