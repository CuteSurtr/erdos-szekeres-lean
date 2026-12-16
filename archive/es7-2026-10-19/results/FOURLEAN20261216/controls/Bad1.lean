import Four.RowC5
open ErdosSzekeres ErdosSzekeres.SymReduction
-- must fail: 28 points (false: LeanLB.fourfold28 of LEANLB7_20261126 is a 28-point 4-fold set without a convex 7-gon)
example {S : Finset Point} {c w : ℂ} (hgp : GeneralPosition S) (hcard : 28 ≤ S.card)
    (hprim : IsPrimitiveRoot w 4) (hinvw : Invariant (crot c w) S) : HasConvexNGon 7 S :=
  Four.rowC5 hgp hcard hprim hinvw
