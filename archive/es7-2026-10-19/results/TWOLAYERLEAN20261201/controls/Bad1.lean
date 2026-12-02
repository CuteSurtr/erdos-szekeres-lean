import TwoLayer.Main
open ErdosSzekeres Real TwoLayer
-- must fail: the theorem is false for m = 3 and does not give it
example {m : ℕ} {ρ D : ℝ} (hm : 3 ≤ m) (hD0 : 0 < D) (hD : D < 2 * (π / m)) (hρ0 : 0 < ρ) (hρ1 : ρ ≤ 1) :
    HasConvexNGon (m + 1) (twoLayer m ρ D) ↔ cos (π / m + min D (2 * (π / m) - D)) / cos (π / m) < ρ :=
  threshold hm hD0 hD hρ0 hρ1
