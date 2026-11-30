import ArchivedLRATPages
import PagedFormula

namespace ArchivedResearchCNF

open Std.Sat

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

def directSelection (full : CNF Nat) (positions : List Nat) : CNF Nat :=
  let indexed := full.toArray
  positions.filterMap fun i => indexed[i]?

theorem unsat_of_direct_pages (full : CNF Nat) (positions : List Nat) (pages : List String)
    (ok : ArchivedLRATPages.check pages (directSelection full positions) = true) : full.Unsat := by
  apply unsat_of_member_subset (part := directSelection full positions) _ (ArchivedLRATPages.check_sound _ _ ok)
  intro c hc
  obtain ⟨i,_,found⟩ := List.mem_filterMap.mp hc
  obtain ⟨within,eq⟩ := getElem?_eq_some_iff.mp found
  have mem := Array.getElem_mem_toList (xs := full.toArray) (i := i) within
  simpa [eq] using mem

theorem unsat_of_selected_pages (blocks : Array String) (groups : List Positions) (pages : List String)
    (ok : ArchivedLRATPages.check pages (selected blocks groups) = true) : CNF.Unsat (formula blocks) :=
  unsat_of_member_subset (fun _ hc => selected_mem hc) (ArchivedLRATPages.check_sound _ _ ok)

end ArchivedResearchCNF

assert_no_sorry ArchivedResearchCNF.unsat_of_direct_pages
#print axioms ArchivedResearchCNF.unsat_of_direct_pages
assert_no_sorry ArchivedResearchCNF.unsat_of_selected_pages
#print axioms ArchivedResearchCNF.unsat_of_selected_pages
