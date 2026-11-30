import PublicSixfoldTheorem
import PublicSixtyPoints

/-! # The attained maximum with the public geometry and the public 60-point set

The only native parts are `HistoricalSixfoldFiniteConclusions.B_unsat` and `same_formula`, both inside the upper bound.
New file of 1 December 2026. -/

set_option autoImplicit false

namespace SixfoldPublicBridge
open ErdosSzekeres

/-- Sizes of octagon-free general-position sets that are invariant under the rotation by `2π/6` about some point, in
the definitions of the public records. -/
def sixfoldSizes : Set Nat :=
  {n | ∃ (S : Finset Point) (c : Point), S.card = n ∧ GeneralPosition S ∧
    LayerLemma.Invariant (LayerLemma.rotAbout c (2 * Real.pi / 6)) S ∧ ¬ HasConvexNGon 8 S}

theorem sixty_attained : 60 ∈ sixfoldSizes :=
  ⟨LeanLB.setC6N60, 0, sixfold60.1, sixfold60.2.1, sixfold60.2.2.1, sixfold60.2.2.2⟩

theorem greatest_sixfold_size : IsGreatest sixfoldSizes 60 := by
  refine ⟨sixty_attained, ?_⟩
  rintro n ⟨S, c, rfl, gp, closed, no⟩
  by_contra large
  exact no (sixfold_es8 S c gp closed (by omega))

end SixfoldPublicBridge
