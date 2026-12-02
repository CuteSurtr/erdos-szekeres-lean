import CatalanSets.Theorem
open ErdosSzekeres LeanLB CatalanSets
-- must fail: `m` instead of `m + 1` (an orbit is a convex `m`-gon)
example (h : ℕ) (hh : 1 ≤ h) : ∃ S : Finset Point, S.card = (2 * h + 1) * (catalan (h + 1) - catalan h) + 1 ∧ GeneralPosition S ∧
    Invariant (rotAbout 0 (2 * Real.pi / (2 * h + 1 : ℕ))) S ∧ ¬HasConvexNGon (2 * h + 1) S := catalan_rule h hh
