import EncB.Satisfiable
import PagedFormula

/-! # From a refutation in Lean's CNF type to the public DIMACS semantics

`EncB.DimacsSatisfiable` (public record ENCBLEAN) speaks about lists of integer clauses, the refutations of this
development about `Std.Sat.CNF Nat`, whose variables start at 0. New file of 1 December 2026; standard axioms only. -/

set_option autoImplicit false

namespace SixfoldPublicBridge
open Std.Sat

/-- A nonzero DIMACS integer as a literal, variables shifted by one (as `readDimacs` does). -/
def literal (i : Int) : Literal Nat := (i.natAbs - 1, decide (0 < i))

def toCNF (F : List (List Int)) : CNF Nat := F.map (List.map literal)

/-- The shift is the one of the DIMACS reader. -/
theorem decodeLit_eq (i : Int) (h : i ≠ 0) : Erdos810.SixteenCertificate.decodeLit i = some (literal i) := by
  simp [Erdos810.SixteenCertificate.decodeLit, literal, h]

theorem not_satisfiable_of_unsat {F : List (List Int)} (nonzero : ∀ cl ∈ F, ∀ l ∈ cl, l ≠ 0)
    (refuted : CNF.Unsat (toCNF F)) : ¬ EncB.DimacsSatisfiable F := by
  rintro ⟨ν, sat⟩
  have value : CNF.eval (fun n => ν (n + 1)) (toCNF F) = true := by
    apply List.all_eq_true.mpr
    intro c hc
    obtain ⟨cl, hcl, rfl⟩ := List.mem_map.mp hc
    obtain ⟨l, hl, holds⟩ := sat cl hcl
    have back : l.natAbs - 1 + 1 = l.natAbs := by
      have := nonzero cl hcl l hl
      omega
    apply List.any_eq_true.mpr
    refine ⟨literal l, List.mem_map_of_mem hl, ?_⟩
    rcases holds with ⟨pos, v⟩ | ⟨neg, v⟩
    · have d : decide (0 < l) = true := decide_eq_true pos
      simp only [literal, d, back, v, beq_self_eq_true]
    · have d : decide (0 < l) = false := decide_eq_false (by omega)
      simp only [literal, d, back, v, beq_self_eq_true]
  have no := refuted (fun n => ν (n + 1))
  rw [value] at no
  exact Bool.noConfusion no

/-- A refutation of a formula that equals the public encoder's clause list refutes the public encoder. -/
theorem encB_unsat_of_equal {G : CNF Nat} (same : G = toCNF (EncB.encB 6 8 11)) (refuted : CNF.Unsat G) :
    ¬ EncB.DimacsSatisfiable (EncB.encB 6 8 11) :=
  not_satisfiable_of_unsat (fun cl hcl l hl => (EncB.encB_wf cl hcl l hl).1) (same ▸ refuted)

end SixfoldPublicBridge
