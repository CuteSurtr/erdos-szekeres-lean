import HexagonOrbitHulls
import HistoricalSixfoldFiniteConclusions

namespace HistoricalSixfoldAngles

open ErdosSzekeres ErdosSzekeres.SixfoldEncoding

/-- Eleven regular hexagons with one centre and 66 distinct vertices in general position
contain a convex octagon among their vertices. Each phase and each positive radius is arbitrary. -/
theorem regular_hexagons (o : Point) (r θ : RingIndex → ℝ)
    (positive : ∀ i, 0 < r i)
    (distinct : Function.Injective (fun p : RingIndex × SectorIndex => hexVertex o (r p.1) (θ p.1) p.2))
    (gp : GeneralPosition (hexagonVertices o r θ)) :
    HasConvexNGon 8 (hexagonVertices o r θ) :=
  regular_hexagons_of_refutation o r θ positive distinct gp HistoricalSixfoldFiniteConclusions.B_unsat

/-- Any larger finite family with the same hypotheses contains a convex octagon. -/
theorem sixfold_octagon {m : Nat} (enough : 11 ≤ m) (o : Point) (r θ : Fin m → ℝ)
    (positive : ∀ i, 0 < r i)
    (distinct : Function.Injective (fun p : Fin m × SectorIndex => hexVertex o (r p.1) (θ p.1) p.2))
    (gp : GeneralPosition (orbitFamilyVertices o r θ)) :
    HasConvexNGon 8 (orbitFamilyVertices o r θ) :=
  many_hexagons_of_refutation enough o r θ positive distinct gp HistoricalSixfoldFiniteConclusions.B_unsat

/-- An octagon-free family of complete concentric regular hexagons in general position
has at most ten hexagons and at most sixty vertices. -/
theorem sixfold_maximum {m : Nat} (o : Point) (r θ : Fin m → ℝ)
    (positive : ∀ i, 0 < r i)
    (distinct : Function.Injective (fun p : Fin m × SectorIndex => hexVertex o (r p.1) (θ p.1) p.2))
    (gp : GeneralPosition (orbitFamilyVertices o r θ))
    (no : ¬ HasConvexNGon 8 (orbitFamilyVertices o r θ)) :
    m ≤ 10 ∧ (orbitFamilyVertices o r θ).card ≤ 60 :=
  sixty_vertices_of_no_octagon o r θ positive distinct gp no HistoricalSixfoldFiniteConclusions.B_unsat

end HistoricalSixfoldAngles
