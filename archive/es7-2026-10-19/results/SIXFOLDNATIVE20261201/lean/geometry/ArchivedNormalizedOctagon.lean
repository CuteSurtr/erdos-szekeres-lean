import AngularClauses
import HistoricalSixfoldFiniteConclusions

namespace HistoricalSixfoldAngles

/-- The archived finite refutation and the geometric model together force a convex octagon
in every normalized nested family of eleven concentric regular hexagons in general position. -/
theorem convex_octagon (family : NormalizedFamily) : ErdosSzekeres.HasConvexNGon 8 family.points :=
  convex_octagon_of_refutation family HistoricalSixfoldFiniteConclusions.B_unsat

end HistoricalSixfoldAngles
