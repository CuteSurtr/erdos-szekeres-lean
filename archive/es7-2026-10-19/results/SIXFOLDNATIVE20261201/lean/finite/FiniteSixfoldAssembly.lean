import HistoricalSixfoldPhaseA
import HistoricalSixfoldPhaseB
import HistoricalSixfoldReflection

set_option autoImplicit false

namespace CompleteSixfoldSAT
open Std.Sat ArchivedResearchCNF SixfoldEncoderReflection

abbrev positiveA := HistoricalSixfoldPhaseA.possible

/-- The first 32 archived B cubes fix the positive sign of the first comparison. -/
def positiveB := HistoricalSixfoldPhaseB.possible.filter fun c =>
  (HistoricalSixfoldPhaseB.cases.take 32).contains c

def paired := HistoricalSixfoldReflection.cases.filter fun p => positiveA.contains p.1

theorem counts : positiveA.length = 12 ∧ positiveB.length = 12 ∧ paired.length = 12 := by
  native_decide

private theorem b_cases_checked :
    HistoricalSixfoldPhaseB.possible.all
      (fun c => positiveB.contains c || (paired.map Prod.snd).contains c) = true := by
  native_decide

theorem b_cases (c : Cl) (h : c ∈ HistoricalSixfoldPhaseB.possible) :
    c ∈ positiveB ∨ c ∈ paired.map Prod.snd := by
  simpa using List.all_eq_true.mp b_cases_checked c h

private theorem close {base : Array String} {gate : CNF Nat} {cases : List Cl}
    (cover : ∀ a, CNF.eval a (formula base) = true → CNF.eval a gate = true →
      ∃ c ∈ cases, CNF.eval a (cubeUnits c) = true)
    (leaves : ∀ c ∈ cases, CNF.Unsat (formula base ++ cubeUnits c)) :
    CNF.Unsat (formula base ++ gate) := by
  intro a
  cases h : CNF.eval a (formula base ++ gate) with
  | false => rfl
  | true =>
    rw [CNF.eval_append, Bool.and_eq_true] at h
    obtain ⟨c, member, holds⟩ := cover a h.1 h.2
    have impossible := leaves c member a
    simp [h.1, holds] at impossible

theorem forward_of_positive
    (forward : ∀ c ∈ positiveA, CNF.Unsat (formula HistoricalSixfoldPhaseA.base ++ cubeUnits c)) :
    CNF.Unsat (formula HistoricalSixfoldPhaseA.base ++ HistoricalSixfoldPhaseA.gate) :=
  close HistoricalSixfoldPhaseA.covers_by_phase_orders forward

theorem backward_of_positive
    (forward : ∀ c ∈ positiveA, CNF.Unsat (formula HistoricalSixfoldPhaseA.base ++ cubeUnits c))
    (backward : ∀ c ∈ positiveB, CNF.Unsat (formula HistoricalSixfoldPhaseB.base ++ cubeUnits c)) :
    CNF.Unsat (formula HistoricalSixfoldPhaseB.base) := by
  have leaves (c : Cl) (member : c ∈ HistoricalSixfoldPhaseB.possible) :
      CNF.Unsat (formula HistoricalSixfoldPhaseB.base ++ cubeUnits c) := by
    rcases b_cases c member with pos | neg
    · exact backward c pos
    · obtain ⟨pair, belongs, rfl⟩ := List.mem_map.mp neg
      obtain ⟨original, active⟩ := List.mem_filter.mp belongs
      exact HistoricalSixfoldReflection.phase_refutations pair original (forward pair.1 (by simpa using active))
  have gate_empty : HistoricalSixfoldPhaseB.gate = [] := by native_decide
  have result := close HistoricalSixfoldPhaseB.covers_by_phase_orders leaves
  rwa [gate_empty, List.append_nil] at result

end CompleteSixfoldSAT

assert_no_sorry CompleteSixfoldSAT.counts
assert_no_sorry CompleteSixfoldSAT.b_cases
assert_no_sorry CompleteSixfoldSAT.forward_of_positive
assert_no_sorry CompleteSixfoldSAT.backward_of_positive
#print axioms CompleteSixfoldSAT.counts
#print axioms CompleteSixfoldSAT.b_cases
#print axioms CompleteSixfoldSAT.forward_of_positive
#print axioms CompleteSixfoldSAT.backward_of_positive

