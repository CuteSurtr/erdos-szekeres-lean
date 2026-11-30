import DeletionSystems
import TripleSystems

/-! The eighteen statements which Result B takes as hypotheses. Each field says that one
Lean-defined CNF is unsatisfiable. Field names agree with the rows of `certificates/verdicts.tsv`:
there cake_lpr accepted a refutation of the DIMACS text printed from the same Lean term. Nothing here
is an axiom: Result B has the fields as arguments, and `PlanarUnconditional.verdicts` proves all of them. -/

namespace PlanarVerdicts

open Std.Sat

/-- The ten formulas of the one-point deletion lemma, for 7 to 16 points. -/
structure DeletionVerdicts : Prop where
  small7 : CNF.Unsat (SmallDeletion.numbered (SmallDeletion.constraints 7))
  small8 : CNF.Unsat (SmallDeletion.numbered (SmallDeletion.constraints 8))
  deletion9 : CNF.Unsat (DeletionSystems.formula 9)
  deletion10 : CNF.Unsat (DeletionSystems.formula 10)
  deletion11 : CNF.Unsat (DeletionSystems.formula 11)
  deletion12 : CNF.Unsat (DeletionSystems.formula 12)
  deletion13 : CNF.Unsat (DeletionSystems.formula 13)
  deletion14 : CNF.Unsat (DeletionSystems.formula 14)
  deletion15 : CNF.Unsat (DeletionSystems.formula 15)
  deletion16 : CNF.Unsat (DeletionSystems.formula 16)

/-- The eight formulas which exclude minimal two-deletion obstructions with 11 to 18 points. -/
structure TripleVerdicts : Prop where
  triple11 : CNF.Unsat (TripleSystems.formula 11)
  triple12 : CNF.Unsat (TripleSystems.formula 12)
  triple13 : CNF.Unsat (TripleSystems.formula 13)
  triple14 : CNF.Unsat (TripleSystems.formula 14)
  triple15 : CNF.Unsat (TripleSystems.formula 15)
  triple16 : CNF.Unsat (TripleSystems.formula 16)
  triple17 : CNF.Unsat (TripleSystems.formula 17)
  triple18 : CNF.Unsat (TripleSystems.formula 18)

/-- All eighteen. -/
structure Verdicts : Prop where
  deletion : DeletionVerdicts
  triple : TripleVerdicts

theorem TripleVerdicts.all (v : TripleVerdicts) : ∀ n, 11 ≤ n → n ≤ 18 → CNF.Unsat (TripleSystems.formula n) := by
  intro n lo hi
  have cases : n = 11 ∨ n = 12 ∨ n = 13 ∨ n = 14 ∨ n = 15 ∨ n = 16 ∨ n = 17 ∨ n = 18 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact v.triple11
  · exact v.triple12
  · exact v.triple13
  · exact v.triple14
  · exact v.triple15
  · exact v.triple16
  · exact v.triple17
  · exact v.triple18

end PlanarVerdicts

assert_no_sorry PlanarVerdicts.TripleVerdicts.all
#print axioms PlanarVerdicts.TripleVerdicts.all
