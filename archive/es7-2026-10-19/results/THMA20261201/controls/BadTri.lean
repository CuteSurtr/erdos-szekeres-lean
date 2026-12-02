import GeoTri.SymLink
-- must fail: the theorem does not give 30 points (a 30-point threefold set without a convex heptagon exists, SYMMAX)
open ErdosSzekeres in
theorem bad (h : Tri.TextsOk 1) (S : Finset Point) (c : Point) (hgp : GeneralPosition S) (hcard : S.card = 30) (hc : c ∉ S)
    (hi : SymReduction.Invariant (SymReduction.rotAbout c (2 * Real.pi / 3)) S) : HasConvexNGon 7 S :=
  Tri.Geo.symThreefold33_of_texts h S c hgp hcard hc hi
