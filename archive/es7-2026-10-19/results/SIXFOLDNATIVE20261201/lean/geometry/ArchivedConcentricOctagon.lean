import HexagonNormalization
import HistoricalSixfoldFiniteConclusions

namespace HistoricalSixfoldAngles

/-- The 66 distinct vertices of eleven nested concentric regular hexagons in general
position contain a convex octagon. The phase of every hexagon is arbitrary. -/
theorem concentric_octagon (family : ConcentricHexagons) : ErdosSzekeres.HasConvexNGon 8 family.vertices :=
  concentric_octagon_of_refutation family HistoricalSixfoldFiniteConclusions.B_unsat

end HistoricalSixfoldAngles

