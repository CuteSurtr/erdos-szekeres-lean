import Five.RowC4
open ErdosSzekeres ErdosSzekeres.SymReduction
-- must fail: 31 points (false: LeanLB.fivefold31 of LEANLB7_20261126 is a 31-point set without a convex 7-gon)
example {S : Finset Point} {c w : ℂ} (hgp : GeneralPosition S) (hcard : 31 ≤ S.card) (hprim : IsPrimitiveRoot w 5) (hinvw : Invariant (crot c w) S) : HasConvexNGon 7 S :=
  Five.rowC4 hgp hcard hprim hinvw
