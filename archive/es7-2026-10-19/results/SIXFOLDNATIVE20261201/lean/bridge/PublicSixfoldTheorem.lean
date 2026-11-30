import ES8Geo.Main
import PublicEncoderFormula
import HistoricalSixfoldFiniteConclusions

/-! # The public sixfold theorem without its hypothesis

`EncB.Geo.sixfold_es8` (public, standard axioms) takes the 64 cube verdicts as a hypothesis. Here the hypothesis is
replaced by the native refutation of this development. The geometry, the soundness of encoder B and the layer lemma are
the public kernel-checked proofs; native evaluation enters only through `HistoricalSixfoldFiniteConclusions.B_unsat`
(24 LRAT leaves, phase covers, signed reflection) and `same_formula`. New file of 1 December 2026. -/

set_option autoImplicit false

namespace SixfoldPublicBridge
open ErdosSzekeres ErdosSzekeres.LayerLemma

theorem encB_unsat : ¬ EncB.DimacsSatisfiable (EncB.encB 6 8 11) :=
  encB_unsat_of_equal same_formula HistoricalSixfoldFiniteConclusions.B_unsat

theorem sixfold66 : Sixfold66 := EncB.Geo.sixfold66_of_unsat encB_unsat

/-- Every set of at least 61 points in general position that is invariant under the rotation by `2π/6` about some
point contains a convex octagon. -/
theorem sixfold_es8 (S : Finset Point) (c : Point) (hgp : GeneralPosition S)
    (hinv : Invariant (rotAbout c (2 * Real.pi / 6)) S) (hcard : 61 ≤ S.card) : HasConvexNGon 8 S :=
  sixfold_octagon sixfold66 S c hgp hinv hcard

/-- The same for a rotation of order 6 in either direction. -/
theorem sixfold_es8_order6 (S : Finset Point) (c : Point) (hgp : GeneralPosition S)
    (hinv : Invariant (rotAbout c (2 * Real.pi / 6)) S ∨ Invariant (rotAbout c (2 * Real.pi * 5 / 6)) S)
    (hcard : 61 ≤ S.card) : HasConvexNGon 8 S :=
  sixfold_es8 S c hgp (EncB.Geo.invariant_sixth_of_order6 hinv) hcard

end SixfoldPublicBridge
