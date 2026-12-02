import Central.Main
open ErdosSzekeres LeanLB Central
-- must fail: k = 4 is not in the list
example : ∃ S : Finset Point, S.card = 2 ^ (4 - 2) ∧ GeneralPosition S ∧ Invariant (rotAbout 0 (2 * Real.pi / 2)) S ∧ ¬ HasConvexNGon 4 S :=
  sets 4 (by decide)
