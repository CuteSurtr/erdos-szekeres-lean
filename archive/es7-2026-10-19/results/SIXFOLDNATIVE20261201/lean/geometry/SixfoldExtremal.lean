import SixfoldRotationSets
import Sixfold00

namespace HistoricalSixfoldAngles

open ErdosSzekeres

/-- Cardinalities of finite planar general-position sets closed under a sixty-degree turn
about some centre and avoiding convex octagons. -/
def sixfoldAvoidingSizes : Set Nat :=
  {n | ∃ (S : Finset Point) (o : Point), S.card = n ∧ GeneralPosition S ∧
    (∀ p ∈ S, sixtyDegreeTurn o p ∈ S) ∧ ¬ HasConvexNGon 8 S}

theorem archived_rotation (p : Point) : sixtyDegreeTurn 0 p = SixfoldCoordinates.sixtyDegrees p := by
  ext i
  fin_cases i <;> simp [sixtyDegreeTurn,SixfoldCoordinates.sixtyDegrees,Real.cos_pi_div_three,Real.sin_pi_div_three] <;> ring

/-- The coordinate list c6_60pts_A.pts attains sixty. -/
theorem witness_attains_sixty : 60 ∈ sixfoldAvoidingSizes :=
  ⟨Sixfold00.W,0,Sixfold00.size,Sixfold00.gp,fun p hp => archived_rotation p ▸ Sixfold00.rotated p hp,
   Sixfold00.no_octagon⟩

theorem greatest_sixfold_size_of_refutation
    (refuted : Std.Sat.CNF.Unsat (ArchivedResearchCNF.formula ArchivedBase479e31a9e8d58d752c86.pages)) :
    IsGreatest sixfoldAvoidingSizes 60 := by
  refine ⟨witness_attains_sixty, ?_⟩
  rintro n ⟨S,o,rfl,gp,closed,no⟩
  exact sixfold_set_bound_of_refutation S o gp closed no refuted

end HistoricalSixfoldAngles
