import SixfoldExtremal
import HistoricalSixfoldFiniteConclusions

namespace HistoricalSixfoldAngles

open ErdosSzekeres

theorem sixfold_set_upper_bound (S : Finset Point) (o : Point)
    (gp : GeneralPosition S) (closed : ∀ p ∈ S, sixtyDegreeTurn o p ∈ S)
    (no : ¬ HasConvexNGon 8 S) : S.card ≤ 60 :=
  sixfold_set_bound_of_refutation S o gp closed no HistoricalSixfoldFiniteConclusions.B_unsat

theorem sixty_one_forces_octagon (S : Finset Point) (o : Point)
    (gp : GeneralPosition S) (closed : ∀ p ∈ S, sixtyDegreeTurn o p ∈ S)
    (size : 61 ≤ S.card) : HasConvexNGon 8 S :=
  sixty_one_points_of_refutation S o gp closed size HistoricalSixfoldFiniteConclusions.B_unsat

/-- Sixty is the attained maximum among octagon-free general-position point sets invariant
under rotation by sixty degrees about some centre. -/
theorem greatest_sixfold_size : IsGreatest sixfoldAvoidingSizes 60 :=
  greatest_sixfold_size_of_refutation HistoricalSixfoldFiniteConclusions.B_unsat

end HistoricalSixfoldAngles
