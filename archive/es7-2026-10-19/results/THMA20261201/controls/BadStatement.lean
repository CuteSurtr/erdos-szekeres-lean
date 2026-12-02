import GeoAng.HalfSym
-- must fail: the theorem does not give 32 points
open ErdosSzekeres in
theorem bad (V : Ang.HalfVerdicts) (S : Finset Point) (c : Point) (h : GeneralPosition S) (h' : S.card = 32) (hc : c ∉ S)
    (hi : SymReduction.Invariant (SymReduction.halfTurn c) S) : HasConvexNGon 7 S :=
  Ang.Geo.symHalfTurn34_of_verdicts V S c h h' hc hi
