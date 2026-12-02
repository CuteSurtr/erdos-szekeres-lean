import ThmA.Main
-- must fail: the hypothesis that the map is not the identity cannot be dropped
open ErdosSzekeres in
theorem bad {d : ℕ} (V : ThmA.Verdicts d) (S : Finset Point) (g : Point → Point) (hgp : GeneralPosition S)
    (hcard : 33 ≤ S.card) (hg : SymReduction.IsEucIsometry g) (hinv : SymReduction.Invariant g S) :
    HasConvexNGon 7 S :=
  ThmA.theoremA V S g hgp hcard hg (by decide) hinv
