import PlanarUnconditional
import PlanarDirect
import OctagonAnchor
import PlanarSharpness

/-! Independent import of all results. The compiler prints every statement and every list of axioms. -/

/-! ### The hypotheses, and the theorem which proves them -/

#print PlanarVerdicts.DeletionVerdicts
#print PlanarVerdicts.TripleVerdicts
#print PlanarVerdicts.Verdicts
#check @PlanarUnconditional.verdicts

/-! ### With the verdicts as hypotheses -/

#check @PlanarLocalDeletion.plane_local_deletion
#check @PlanarLocalDeletion.six_point_core
#check @PlanarLocalDeletion.six_neighbours
#check @PlanarOmissionBound.plane_eighteen
#check @PlanarTransversals.first_bound
#check @SharpPlanarObstruction.minimal_bound
#check @SharpPlanarObstruction.sharp
#check @SharpPlanarObstruction.small_obstruction
#check @SharpPlanarObstruction.ten_point_test
#check @SharpPlanarObstruction.common_vertices
#check @SharpPlanarObstruction.transversal
#check @SharpPlanarObstruction.cup_extension
#check @PlanarSmallCups.weak_delta_through_twice

/-! ### Without hypotheses -/

#check @PlanarUnconditional.plane_local_deletion
#check @PlanarUnconditional.six_point_core
#check @PlanarUnconditional.six_neighbours
#check @PlanarUnconditional.plane_eighteen
#check @PlanarUnconditional.first_bound
#check @PlanarUnconditional.minimal_bound
#check @PlanarUnconditional.sharp
#check @PlanarUnconditional.small_obstruction
#check @PlanarUnconditional.ten_point_test
#check @PlanarUnconditional.common_vertices
#check @PlanarUnconditional.transversal
#check @PlanarUnconditional.cup_extension
#check @PlanarUnconditional.weak_delta_through_twice

/-! ### Never had hypotheses -/

#check @PlanarTenWitness.minimal_witness
#check @PlanarSmallCups.small_cup_delta
#check @ConvexBoundaryChains.split_chains

/-! ### The bound ten without the triple formulas -/

#check @OmissionSearch.Covering
#print OmissionSearch.Covering
#check @OmissionSearch.card_le_ten
#check @PlanarDirect.minimal_bound
#check @PairModelBound.no_pair_model
#check @DeletionSystems.formula_unsat
#check @TripleSystems.formula_unsat
#check @SmallDeletion.unsat7
#check @SmallDeletion.unsat8

/-! ### The seventeen points -/

#print OctagonAnchor.coords
#print OctagonAnchor.Turns
#print OctagonAnchor.HasChain
#print OctagonAnchor.Weak
#print OctagonAnchor.allowed
#check @OctagonAnchor.general_position
#check @OctagonAnchor.avoids
#check @OctagonAnchor.right_ending_cup
#check @OctagonAnchor.anchor_cup
#check @OctagonAnchor.right_ending_cap
#check @OctagonAnchor.weak_repair
#check @OctagonAnchor.no_single_repair
#check @OctagonAnchor.heptagon_counts
#check @OctagonAnchor.extension_counts
#check @OctagonAnchor.shape_counts
#check @OctagonAnchor.repair_counts

/-! ### Hypotheses that cannot be dropped -/

#check @PlanarSharpness.covering_attained
#check @PlanarSharpness.transversal_fails_for_eight
#check @PlanarSharpness.cup_extension_fails_for_eight

/-! ### Definitions used in the statements -/

#print ErdosSzekeres.Point
#print ErdosSzekeres.GeneralPosition
#print ErdosSzekeres.ConvexPosition
#print ErdosSzekeres.HasConvexNGon
#print TwoDeletions.Repairable
#print TwoDeletions.MinimalBound
#print SharpPlanarCertificate.BoundsAll
#print PlanarCupExtension.Cup
#print PlanarCupExtension.HasFourCap
#print PlanarCupExtension.WeakDelta
#print ErdosSzekeres.LowerBound.DistinctX
#print ErdosSzekeres.LowerBound.IsChain
#print ErdosSzekeres.LowerBound.ChainBound
#print PlanarTenWitness.coords

/-! ### The statements without hypotheses are the statements with hypotheses, minus the first argument -/

example (h : PlanarVerdicts.DeletionVerdicts) : @PlanarUnconditional.plane_local_deletion = @PlanarLocalDeletion.plane_local_deletion h := rfl
example (h : PlanarVerdicts.DeletionVerdicts) : @PlanarUnconditional.six_point_core = @PlanarLocalDeletion.six_point_core h := rfl
example (h : PlanarVerdicts.DeletionVerdicts) : @PlanarUnconditional.six_neighbours = @PlanarLocalDeletion.six_neighbours h := rfl
example (h : PlanarVerdicts.DeletionVerdicts) : @PlanarUnconditional.plane_eighteen = @PlanarOmissionBound.plane_eighteen h := rfl
example (h : PlanarVerdicts.DeletionVerdicts) : @PlanarUnconditional.first_bound = @PlanarTransversals.first_bound h := rfl
example (h : PlanarVerdicts.Verdicts) : PlanarUnconditional.minimal_bound = SharpPlanarObstruction.minimal_bound h := rfl
example (h : PlanarVerdicts.Verdicts) : PlanarUnconditional.sharp = SharpPlanarObstruction.sharp h := rfl
example (h : PlanarVerdicts.Verdicts) : @PlanarUnconditional.small_obstruction = @SharpPlanarObstruction.small_obstruction h := rfl
example (h : PlanarVerdicts.Verdicts) : @PlanarUnconditional.ten_point_test = @SharpPlanarObstruction.ten_point_test h := rfl
example (h : PlanarVerdicts.Verdicts) : @PlanarUnconditional.common_vertices = @SharpPlanarObstruction.common_vertices h := rfl
example (h : PlanarVerdicts.Verdicts) : @PlanarUnconditional.transversal = @SharpPlanarObstruction.transversal h := rfl
example (h : PlanarVerdicts.Verdicts) : @PlanarUnconditional.cup_extension = @SharpPlanarObstruction.cup_extension h := rfl
example (h : PlanarVerdicts.Verdicts) : @PlanarUnconditional.weak_delta_through_twice = @PlanarSmallCups.weak_delta_through_twice h := rfl

assert_no_sorry PlanarUnconditional.verdicts
assert_no_sorry PlanarUnconditional.sharp
assert_no_sorry PlanarUnconditional.weak_delta_through_twice

#print axioms PlanarLocalDeletion.plane_local_deletion
#print axioms PlanarLocalDeletion.six_point_core
#print axioms PlanarLocalDeletion.six_neighbours
#print axioms PlanarOmissionBound.plane_eighteen
#print axioms PlanarTransversals.first_bound
#print axioms SharpPlanarObstruction.minimal_bound
#print axioms SharpPlanarObstruction.sharp
#print axioms SharpPlanarObstruction.small_obstruction
#print axioms SharpPlanarObstruction.ten_point_test
#print axioms SharpPlanarObstruction.common_vertices
#print axioms SharpPlanarObstruction.transversal
#print axioms SharpPlanarObstruction.cup_extension
#print axioms PlanarSmallCups.weak_delta_through_twice
#print axioms PlanarTenWitness.minimal_witness
#print axioms PlanarSmallCups.small_cup_delta
#print axioms ConvexBoundaryChains.split_chains
#print axioms OmissionSearch.card_le_ten
#print axioms PlanarDirect.minimal_bound
#print axioms PairModelBound.no_pair_model
#print axioms DeletionSystems.formula_unsat
#print axioms TripleSystems.formula_unsat
#print axioms SmallDeletion.unsat7
#print axioms SmallDeletion.unsat8
#print axioms OctagonAnchor.general_position
#print axioms OctagonAnchor.avoids
#print axioms OctagonAnchor.right_ending_cup
#print axioms OctagonAnchor.anchor_cup
#print axioms OctagonAnchor.right_ending_cap
#print axioms OctagonAnchor.weak_repair
#print axioms OctagonAnchor.no_single_repair
#print axioms OctagonAnchor.heptagon_counts
#print axioms OctagonAnchor.extension_counts
#print axioms OctagonAnchor.shape_counts
#print axioms OctagonAnchor.repair_counts
#print axioms PlanarSharpness.covering_attained
#print axioms PlanarSharpness.transversal_fails_for_eight
#print axioms PlanarSharpness.cup_extension_fails_for_eight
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
