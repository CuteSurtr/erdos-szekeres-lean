import DeletionFormulaUnsat
import TripleFormulaUnsat
import SmallReplay7
import SmallReplay8
import WeakDeltaTwice

/-! The eighteen verdicts are theorems, so the main results hold without hypotheses. -/

namespace PlanarUnconditional

open ErdosSzekeres ErdosSzekeres.LowerBound TwoDeletions SharpPlanarCertificate PlanarVerdicts PlanarCupExtension
open TenPointReduction

theorem deletion_verdicts : DeletionVerdicts where
  small7 := SmallDeletion.unsat7
  small8 := SmallDeletion.unsat8
  deletion9 := DeletionSystems.formula_unsat (by decide)
  deletion10 := DeletionSystems.formula_unsat (by decide)
  deletion11 := DeletionSystems.formula_unsat (by decide)
  deletion12 := DeletionSystems.formula_unsat (by decide)
  deletion13 := DeletionSystems.formula_unsat (by decide)
  deletion14 := DeletionSystems.formula_unsat (by decide)
  deletion15 := DeletionSystems.formula_unsat (by decide)
  deletion16 := DeletionSystems.formula_unsat (by decide)

theorem triple_verdicts : TripleVerdicts where
  triple11 := TripleSystems.formula_unsat (by decide)
  triple12 := TripleSystems.formula_unsat (by decide)
  triple13 := TripleSystems.formula_unsat (by decide)
  triple14 := TripleSystems.formula_unsat (by decide)
  triple15 := TripleSystems.formula_unsat (by decide)
  triple16 := TripleSystems.formula_unsat (by decide)
  triple17 := TripleSystems.formula_unsat (by decide)
  triple18 := TripleSystems.formula_unsat (by decide)

/-- All eighteen formulas are unsatisfiable. -/
theorem verdicts : Verdicts := ⟨deletion_verdicts,triple_verdicts⟩

/-- Every set of N ≥ 7 real points in general position without a convex (N-1)-gon
has a point whose deletion leaves no convex (N-2)-gon. -/
theorem plane_local_deletion (W : Finset Point) (gp : GeneralPosition W) (large : 7 ≤ W.card)
    (none : ¬ HasConvexNGon (W.card-1) W) :
    ∃ v ∈ W, ¬ HasConvexNGon (W.card-2) (W.erase v) :=
  PlanarLocalDeletion.plane_local_deletion deletion_verdicts W gp large none

/-- Every one-deletion obstruction contains a six-point set with no convex pentagon. -/
theorem six_point_core {W : Finset Point} (gp : GeneralPosition W) (large : 6 ≤ W.card)
    (none : ¬ HasConvexNGon (W.card-1) W) :
    ∃ C ⊆ W, C.card = 6 ∧ ¬ HasConvexNGon 5 C :=
  PlanarLocalDeletion.six_point_core deletion_verdicts gp large none

/-- The other members of all repairing triples through one point lie in a set of size six. -/
theorem six_neighbours {W : Finset Point} (gp : GeneralPosition W) (large : 7 ≤ W.card)
    (none : ¬ HasConvexNGon (W.card-2) W) {v : Point} (hv : v ∈ W) :
    ∃ C ⊆ W.erase v, C.card = 6 ∧ ∀ T, omission ConvexPosition W T → v ∈ T → T.erase v ⊆ C :=
  PlanarLocalDeletion.six_neighbours deletion_verdicts gp large none hv

/-- A minimal two-deletion obstruction has at most 18 points. (The sharp bound is `minimal_bound`.) -/
theorem plane_eighteen {W : Finset Point} (gp : GeneralPosition W) (large : 7 ≤ W.card)
    (none : ¬ HasConvexNGon (W.card-2) W)
    (minimal : ∀ v ∈ W, HasConvexNGon (W.card-3) (W.erase v)) : W.card ≤ 18 :=
  PlanarOmissionBound.plane_eighteen deletion_verdicts gp large none minimal

/-- For n ≥ 6 and N ≥ n+1 points without a convex n-gon, N-n points meet every convex (n-1)-gon. -/
theorem first_bound {W : Finset Point} {n : Nat} (gp : GeneralPosition W) (hn : 6 ≤ n)
    (large : n+1 ≤ W.card) (none : ¬ HasConvexNGon n W) :
    ∃ D ⊆ W, D.card = W.card-n ∧ ¬ HasConvexNGon (n-1) (W \ D) :=
  PlanarTransversals.first_bound deletion_verdicts gp hn large none

/-- A minimal obstruction to making a set convex by two deletions has at most ten points. -/
theorem minimal_bound : MinimalBound 10 := SharpPlanarObstruction.minimal_bound verdicts

/-- Every finite real set in general position needing at least three deletions has a subset
of at most ten points with the same property. The least possible universal bound is ten. -/
theorem sharp : IsLeast {k | BoundsAll k} 10 := SharpPlanarObstruction.sharp verdicts

theorem small_obstruction {W : Finset Point} (gp : GeneralPosition W) (bad : ¬ Repairable W) :
    ∃ C ⊆ W, C.card ≤ 10 ∧ ¬ Repairable C := SharpPlanarObstruction.small_obstruction verdicts gp bad

/-- At least ten points become convex after at most two deletions iff every ten of them contain a convex octagon. -/
theorem ten_point_test {W : Finset Point} (gp : GeneralPosition W) (large : 10 ≤ W.card) :
    (∀ S ⊆ W, S.card=10 → HasConvexNGon 8 S) ↔ Repairable W :=
  SharpPlanarObstruction.ten_point_test verdicts gp large

theorem common_vertices {W : Finset Point} {n : Nat} (gp : GeneralPosition W)
    (hn : 9 ≤ n) (size : W.card=n+2) (none : ¬ HasConvexNGon n W) :
    ∃ B ⊆ W, W.card-10 ≤ B.card ∧ ∀ Q ⊆ W, Q.card=n-1 → ConvexPosition Q → B ⊆ Q :=
  SharpPlanarObstruction.common_vertices verdicts gp hn size none

theorem transversal {W : Finset Point} {n : Nat} (gp : GeneralPosition W)
    (hn : 9 ≤ n) (large : n+2 ≤ W.card) (none : ¬ HasConvexNGon n W) :
    ∃ D ⊆ W, D.card=W.card-n-1 ∧ ¬ HasConvexNGon (n-1) (W \ D) :=
  SharpPlanarObstruction.transversal verdicts gp hn large none

/-- A cup with at most n+2 points outside it extends by at most one point to a weak delta. -/
theorem cup_extension {W K : Finset Point} {n : Nat} (gp : GeneralPosition W) (hn : 9 ≤ n)
    (none : ¬ HasConvexNGon n W) (kw : K ⊆ W) (cup : Cup K) (outside : (W \ K).card ≤ n+2) :
    ∃ D, K ⊆ D ∧ (D \ K).card ≤ 1 ∧ WeakDelta n W D :=
  SharpPlanarObstruction.cup_extension verdicts gp hn none kw cup outside

/-- On at most twice n points, an ordered real configuration with neither a
five-cap nor a convex n-gon has a four-cap-free set meeting every convex (n−1)-gon. -/
theorem weak_delta_through_twice {W : Finset Point} {n : Nat} (hn : 9 ≤ n)
    (gp : GeneralPosition W) (dx : DistinctX W) (caps : ChainBound (-1) 4 W)
    (none : ¬ HasConvexNGon n W) (size : W.card ≤ 2*n) : ∃ D, WeakDelta n W D :=
  PlanarSmallCups.weak_delta_through_twice verdicts hn gp dx caps none size

end PlanarUnconditional

assert_no_sorry PlanarUnconditional.verdicts
#print axioms PlanarUnconditional.deletion_verdicts
#print axioms PlanarUnconditional.triple_verdicts
#print axioms PlanarUnconditional.verdicts
#print axioms PlanarUnconditional.plane_local_deletion
#print axioms PlanarUnconditional.six_point_core
#print axioms PlanarUnconditional.six_neighbours
#print axioms PlanarUnconditional.plane_eighteen
#print axioms PlanarUnconditional.first_bound
#print axioms PlanarUnconditional.minimal_bound
#print axioms PlanarUnconditional.sharp
#print axioms PlanarUnconditional.small_obstruction
#print axioms PlanarUnconditional.ten_point_test
#print axioms PlanarUnconditional.common_vertices
#print axioms PlanarUnconditional.transversal
#print axioms PlanarUnconditional.cup_extension
#print axioms PlanarUnconditional.weak_delta_through_twice
