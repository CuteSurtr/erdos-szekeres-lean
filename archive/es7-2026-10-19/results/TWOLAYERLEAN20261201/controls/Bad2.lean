import TwoLayer.Main
open ErdosSzekeres Real TwoLayer
-- must fail: with the raw offset D instead of min(D, 2π/m - D) the formula is false (RESULTS, correction of 25 November)
example {m : ℕ} {ρ D : ℝ} (hm : 4 ≤ m) (hD0 : 0 < D) (hD : D < 2 * (π / m)) (hρ0 : 0 < ρ) (hρ1 : ρ ≤ 1) :
    HasConvexNGon (m + 1) (twoLayer m ρ D) ↔ cos (π / m + D) / cos (π / m) < ρ :=
  threshold hm hD0 hD hρ0 hρ1
