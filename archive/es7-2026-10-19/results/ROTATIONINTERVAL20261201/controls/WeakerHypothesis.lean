import RotInterval.Main

/-! Negative control: the hypothesis "no convex `(⌊5k/2⌋ + 1)`-gon" is too weak (the statement is false by
`threshold_optimal`); the proof of Theorem 1 must not be accepted for it. -/

open ErdosSzekeres ErdosSzekeres.RotationInterval

theorem control_weaker_hypothesis {k : ℕ} (hk : 2 ≤ k) {c : Point} {P : Finset Point}
    (inv : Invariant (rotAbout c (2 * Real.pi / k)) P) (hno : ¬ HasConvexNGon (5 * k / 2 + 1) P) :
    IntervalRepresentable (orbits c k P) :=
  interval_theorem hk inv hno
