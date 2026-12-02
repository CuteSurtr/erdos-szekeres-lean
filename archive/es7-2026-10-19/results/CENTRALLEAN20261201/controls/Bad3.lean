import Central.General
open ErdosSzekeres LeanLB Central
-- must fail: `k = 4` is the exception (the statement is false, see `Ctl.lean`)
example : ∃ S : Finset Point, S.card = 2 ^ (4 - 2) ∧ GeneralPosition S ∧ Invariant (rotAbout 0 (2 * Real.pi / 2)) S ∧ ¬ HasConvexNGon 4 S :=
  central 4 (by norm_num) (by norm_num)
