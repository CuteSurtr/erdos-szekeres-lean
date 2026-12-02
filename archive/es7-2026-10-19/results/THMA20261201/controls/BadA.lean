import ThmA.Main
-- must fail: 32 points are not enough (the 32-point centrally symmetric set SYM2)
open ErdosSzekeres in
theorem bad {d : ℕ} (V : ThmA.Verdicts d) (S : Finset Point) (g : Point → Point) (hgp : GeneralPosition S)
    (hcard : 32 ≤ S.card) (hg : SymReduction.IsEucIsometry g) (hne : g ≠ id) (hinv : SymReduction.Invariant g S) :
    HasConvexNGon 7 S :=
  ThmA.theoremA V S g hgp hcard hg hne hinv
