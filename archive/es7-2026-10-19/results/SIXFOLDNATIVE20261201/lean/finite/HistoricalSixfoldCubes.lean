import PagedFormula
import CyclicFrontierSoundness

set_option autoImplicit false

namespace HistoricalSixfoldCubes
open Std.Sat Std.Tactic.BVDecide ArchivedResearchCNF Erdos810.CyclicFrontier

def proof (text : String) : Array LRAT.IntAction := (LRAT.parseLRATProof text.toUTF8).toOption.getD #[]

/-- An assignment to the complete base satisfies every selected clause. -/
theorem selected_true {base : Array String} {positions : List Positions} (a : Nat → Bool)
    (model : CNF.eval a (formula base)=true) : CNF.eval a (selected base positions)=true :=
  List.all_eq_true.mpr fun _ mem ↦ List.all_eq_true.mp model _ (selected_mem mem)

/-- The blockers of the listed six-literal cubes cannot all hold with these original clauses. -/
theorem covered {core fixedUnits cubes : CNF Nat} {cert : Array LRAT.IntAction}
    (checked : LRAT.check cert (core ++ fixedUnits ++ blockers cubes)=true)
    (a : Nat → Bool) (hcore : CNF.eval a core=true) (hprefix : CNF.eval a fixedUnits=true) :
    ∃ cube∈cubes, CNF.eval a (units cube)=true := by
  apply Classical.byContradiction
  intro missing
  have hb : CNF.eval a (blockers cubes)=true := by
    apply List.all_eq_true.mpr
    intro cl h
    obtain ⟨cube,mem,rfl⟩ := List.mem_map.mp h
    rw [blocked_eval]
    cases val : CNF.eval a (units cube) with
    | false => rfl
    | true => exact False.elim (missing ⟨cube,mem,val⟩)
  have impossible := LRAT.check_sound cert _ checked a
  simp [hcore,hprefix,hb] at impossible

/-- Checking against the selected ordering clauses refutes the original formula with that cube. -/
theorem rejected {base : Array String} {positions : List Positions}
    {core : CNF Nat} (eq : selected base positions=core) {evidence : List (CNF.Clause Nat × Array LRAT.IntAction)}
    (checked : evidence.all (fun e ↦ LRAT.check e.2 (core ++ units e.1))=true) :
    ∀ e∈evidence, CNF.Unsat (formula base ++ units e.1) := by
  intro e mem a
  have refuted := LRAT.check_sound e.2 _ (List.all_eq_true.mp checked e mem) a
  cases full : CNF.eval a (formula base ++ units e.1) with
  | false => rfl
  | true =>
    simp only [CNF.eval_append, Bool.and_eq_true] at full
    have haveCore := selected_true (positions := positions) a full.1
    rw [eq] at haveCore
    simp [haveCore,full.2] at refuted

end HistoricalSixfoldCubes

assert_no_sorry HistoricalSixfoldCubes.selected_true
assert_no_sorry HistoricalSixfoldCubes.covered
assert_no_sorry HistoricalSixfoldCubes.rejected
#print axioms HistoricalSixfoldCubes.selected_true
#print axioms HistoricalSixfoldCubes.covered
#print axioms HistoricalSixfoldCubes.rejected
