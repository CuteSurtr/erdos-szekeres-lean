import RowC7.Main
open ErdosSzekeres RowC7
-- must fail: 30 instead of 31 for the rotation of order 3 (the statement contradicts `rowC7`)
example {d : ℕ} (V : ThmA.Verdicts d) (h4 : ∀ (nv : ℕ) (G : List (List ℤ)), EncB.parseDimacs EncB.Cut4.cutText = some (nv, G) → ¬EncB.DimacsSatisfiable G) :
    IsGreatest (rotSizes (2 * Real.pi / 3)) 30 := (rowC7 V h4).1
