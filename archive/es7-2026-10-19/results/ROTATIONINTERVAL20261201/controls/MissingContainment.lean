import RotInterval.Polygon

/-! Negative control: a proof term for Lemma 3 without the hypothesis that `Y` is not contained in the hull of `X`
(a trivial term stands in its place).  Lean must reject the term; this does not show that the statement is false. -/

open ErdosSzekeres ErdosSzekeres.RotationInterval

theorem control_missing_containment {k : ℕ} (hk : 2 ≤ k) {c : Point} {A B X Y : Finset Point}
    (hA : IsOrbit c k A) (hB : IsOrbit c k B) (hX : IsOrbit c k X) (hY : IsOrbit c k Y)
    (dAB : A ≠ B) (dAX : A ≠ X) (dAY : A ≠ Y) (dBX : B ≠ X) (dBY : B ≠ Y) (dXY : X ≠ Y)
    (iAB : ¬ (A : Set Point) ⊆ convexHull ℝ (B : Set Point))
    (iBA : ¬ (B : Set Point) ⊆ convexHull ℝ (A : Set Point))
    (iAX : ¬ (A : Set Point) ⊆ convexHull ℝ (X : Set Point))
    (iXA : ¬ (X : Set Point) ⊆ convexHull ℝ (A : Set Point))
    (iBX : ¬ (B : Set Point) ⊆ convexHull ℝ (X : Set Point))
    (iXB : ¬ (X : Set Point) ⊆ convexHull ℝ (B : Set Point))
    (hXAB : (X : Set Point) ⊆ convexHull ℝ ((A : Set Point) ∪ (B : Set Point)))
    (hYAX : (Y : Set Point) ⊆ convexHull ℝ ((A : Set Point) ∪ (X : Set Point)))
    (hYBX : (Y : Set Point) ⊆ convexHull ℝ ((B : Set Point) ∪ (X : Set Point))) :
    HasConvexNGon (5 * k / 2) (A ∪ B ∪ X ∪ Y) :=
  four_orbit_polygon hk hA hB hX hY dAB dAX dAY dBX dBY dXY iAB iBA iAX iXA iBX iXB hXAB hYAX hYBX
    (fun _ => trivial)
