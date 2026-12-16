import Mirror910.Main
open ErdosSzekeres MirrorGen

-- Mirror reflection in the y-axis (x = 0): n0 = 1, n1 = 0, c = 0
example (S : Finset Point) (hgp : GeneralPosition S)
    (hinv : ∀ p ∈ S, MirrorOdd.lineRefl 1 0 0 p ∈ S) (hcard : 207 ≤ S.card) :
    HasConvexNGon 9 S :=
  Mirror910.mirror_9 S 1 0 0 (by norm_num) hgp hinv hcard

example (S : Finset Point) (hgp : GeneralPosition S)
    (hinv : ∀ p ∈ S, MirrorOdd.lineRefl 1 0 0 p ∈ S) (hcard : 293 ≤ S.card) :
    HasConvexNGon 10 S :=
  Mirror910.mirror_10 S 1 0 0 (by norm_num) hgp hinv hcard
