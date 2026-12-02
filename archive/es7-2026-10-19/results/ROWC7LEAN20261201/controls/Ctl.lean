import RowC7.Main
open ErdosSzekeres RowC7
-- the definitions of the records agree
example (c : Point) (θ : ℝ) : LeanLB.rotAbout c θ = SymReduction.rotAbout c θ := rfl
example (c : Point) (θ : ℝ) : LeanLB.rotAbout c θ = LayerLemma.rotAbout c θ := rfl
example (n0 n1 c : ℝ) (p : Point) : LeanLB.lineRefl n0 n1 c p = MirrorOdd.lineRefl n0 n1 c p := rfl
-- the mirror value and the statement on large orders need no verdict
example : IsGreatest mirSizes 32 := by
  refine ⟨⟨1, 0, 0, _, by norm_num, LeanLB.mirror32.2.1, LeanLB.mirror32.2.2.1, LeanLB.mirror32.2.2.2, LeanLB.mirror32.1⟩, ?_⟩
  rintro m ⟨n0, n1, c, S, hn, hgp, hinv, hno, rfl⟩
  exact MirrorOdd.mirror_seven_line hn S hgp hinv hno
-- maxima are unique: the statement determines the numbers
example {d : ℕ} (V : ThmA.Verdicts d) (h4 : ∀ (nv : ℕ) (G : List (List ℤ)), EncB.parseDimacs EncB.Cut4.cutText = some (nv, G) → ¬EncB.DimacsSatisfiable G) (v : ℕ)
    (hv : IsGreatest (rotSizes (2 * Real.pi / 6)) v) : v = 30 := hv.unique (rowC7 V h4).2.2.2.1
