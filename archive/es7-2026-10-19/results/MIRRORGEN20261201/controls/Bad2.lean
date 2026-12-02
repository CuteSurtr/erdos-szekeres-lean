import MirrorGen.Theorem
open ErdosSzekeres MirrorGen
-- must fail: `j = 1` is not covered
example : ∃ v, IsGreatest (etvSizes 2 1 2) v ∧ IsGreatest (mirrorSizes 2) (2 * v + 2) := mirror_even 1 (by omega)
