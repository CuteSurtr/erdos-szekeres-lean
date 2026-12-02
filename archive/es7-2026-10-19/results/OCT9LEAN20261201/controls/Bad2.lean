import Oct9.Main
open ErdosSzekeres ErdosSzekeres.LayerLemma EncB.Geo Oct9
-- must fail: without the hypothesis on 9-gons
example (V : Verdicts) {T : Finset Point} {c : Point} (hgp : GeneralPosition T) (hcard : T.card = 128) (hinv : Invariant (rotAbout c (2 * Real.pi / (8 : ℕ))) T)
    (L : PolarLabelling 8 16 T c) : NotMonotone L 3 13 := ((oct9 V hgp hcard hinv (by simp)).2 L).1
