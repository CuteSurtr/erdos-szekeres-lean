import SixteenPointCertificate

set_option autoImplicit false
namespace Erdos810.CyclicArchive

open Std.Sat Std.Tactic.BVDecide

/-- A cube's recorded units, original zero-based clause positions and dense LRAT derivation. -/
structure LeafEvidence where
  formulaDigest : String
  units : CNF Nat
  positions : List Nat
  certificate : Array LRAT.IntAction

def evidence (digest units positions derivation : String) : LeafEvidence :=
  ⟨digest, SixteenCertificate.readDimacs units, (positions.splitOn " ").filterMap String.toNat?,
   (LRAT.parseLRATProof derivation.toUTF8).toOption.getD #[]⟩

/-- Selected clauses are drawn from the canonical base followed by the cube's units. -/
def selectedClauses (base : Array (CNF.Clause Nat)) (leaf : LeafEvidence) : CNF Nat :=
  let all := base ++ leaf.units.toArray
  leaf.positions.filterMap (fun i ↦ all[i]?)

def accepted (base : Array (CNF.Clause Nat)) (leaf : LeafEvidence) : Bool :=
  LRAT.check leaf.certificate (selectedClauses base leaf)

theorem exact_formula_unsat (base : Array (CNF.Clause Nat)) (leaf : LeafEvidence)
    (checked : accepted base leaf = true) : CNF.Unsat (base.toList ++ leaf.units) := by
  have refuted := LRAT.check_sound leaf.certificate (selectedClauses base leaf) checked
  intro assign
  cases full : CNF.eval assign (base.toList ++ leaf.units) with
  | false => rfl
  | true =>
    have every := List.all_eq_true.mp full
    have sub : CNF.eval assign (selectedClauses base leaf) = true := by
      apply List.all_eq_true.mpr
      intro clause belongs
      obtain ⟨i, _, equal⟩ := List.mem_filterMap.mp belongs
      obtain ⟨hi, found⟩ := getElem?_eq_some_iff.mp equal
      have mem := Array.getElem_mem_toList (xs := base ++ leaf.units.toArray) (i := i) hi
      rw [found] at mem
      apply every
      simpa using mem
    have impossible := refuted assign
    rw [sub] at impossible
    contradiction

theorem all_exact_formulas_unsat (base : Array (CNF.Clause Nat)) (leaves : List LeafEvidence)
    (checked : leaves.all (accepted base) = true) :
    ∀ leaf ∈ leaves, CNF.Unsat (base.toList ++ leaf.units) := by
  intro leaf member
  exact exact_formula_unsat base leaf (List.all_eq_true.mp checked leaf member)

end Erdos810.CyclicArchive

assert_no_sorry Erdos810.CyclicArchive.all_exact_formulas_unsat
#print axioms Erdos810.CyclicArchive.all_exact_formulas_unsat
