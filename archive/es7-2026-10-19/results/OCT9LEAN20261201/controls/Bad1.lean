import Oct9.Main
open ErdosSzekeres ErdosSzekeres.LayerLemma EncB.Geo Oct9
-- must fail: a shorter window
example (V : Verdicts) {T : Finset Point} {c : Point} (hgp : GeneralPosition T) (hcard : T.card = 128) (hinv : Invariant (rotAbout c (2 * Real.pi / (8 : ℕ))) T) (hno : ¬HasConvexNGon 9 T)
    (L : PolarLabelling 8 16 T c) : NotMonotone L 3 12 := ((oct9 V hgp hcard hinv hno).2 L).1.mono (by norm_num) (by norm_num)
