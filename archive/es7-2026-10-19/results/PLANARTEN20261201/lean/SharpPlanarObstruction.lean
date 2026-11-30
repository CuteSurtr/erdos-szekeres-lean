import SharpPlanarCertificate

namespace SharpPlanarObstruction

open ErdosSzekeres TwoDeletions SharpPlanarCertificate PlanarVerdicts

theorem refuted (checked : TripleVerdicts) : Refutations := checked.all

theorem minimal_bound (checked : Verdicts) : MinimalBound 10 :=
  bound_of_refutations checked.deletion (refuted checked.triple)

/-- Every finite real set in general position needing at least three deletions has a subset
of at most ten points with the same property. The least possible universal bound is ten. -/
theorem sharp (checked : Verdicts) : IsLeast {k | BoundsAll k} 10 :=
  sharp_of_refutations checked.deletion (refuted checked.triple)

theorem small_obstruction (checked : Verdicts) {W : Finset Point} (gp : GeneralPosition W) (bad : ¬ Repairable W) :
    ∃ C ⊆ W, C.card ≤ 10 ∧ ¬ Repairable C := (sharp checked).1 W gp bad

theorem ten_point_test (checked : Verdicts) {W : Finset Point} (gp : GeneralPosition W) (large : 10 ≤ W.card) :
    (∀ S ⊆ W, S.card=10 → HasConvexNGon 8 S) ↔ Repairable W :=
  tests_of_bound (minimal_bound checked) gp large

theorem common_vertices (checked : Verdicts) {W : Finset Point} {n : Nat} (gp : GeneralPosition W)
    (hn : 9 ≤ n) (size : W.card=n+2) (none : ¬ HasConvexNGon n W) :
    ∃ B ⊆ W, W.card-10 ≤ B.card ∧ ∀ Q ⊆ W, Q.card=n-1 → ConvexPosition Q → B ⊆ Q :=
  PlanarTransversals.common_of_bound (minimal_bound checked) gp hn size none

theorem transversal (checked : Verdicts) {W : Finset Point} {n : Nat} (gp : GeneralPosition W)
    (hn : 9 ≤ n) (large : n+2 ≤ W.card) (none : ¬ HasConvexNGon n W) :
    ∃ D ⊆ W, D.card=W.card-n-1 ∧ ¬ HasConvexNGon (n-1) (W \ D) :=
  PlanarTransversals.stronger_of_bound (minimal_bound checked) gp hn large none

end SharpPlanarObstruction

assert_no_sorry SharpPlanarObstruction.refuted
#print axioms SharpPlanarObstruction.refuted
assert_no_sorry SharpPlanarObstruction.minimal_bound
#print axioms SharpPlanarObstruction.minimal_bound
assert_no_sorry SharpPlanarObstruction.sharp
#print axioms SharpPlanarObstruction.sharp
assert_no_sorry SharpPlanarObstruction.small_obstruction
#print axioms SharpPlanarObstruction.small_obstruction
assert_no_sorry SharpPlanarObstruction.ten_point_test
#print axioms SharpPlanarObstruction.ten_point_test
assert_no_sorry SharpPlanarObstruction.common_vertices
#print axioms SharpPlanarObstruction.common_vertices
assert_no_sorry SharpPlanarObstruction.transversal
#print axioms SharpPlanarObstruction.transversal
