/-!
# Abstract orientation signs with a rotation of order three

`Geo` collects exactly the sign rules used by the generated derivations: cyclic symmetry, strictness,
the three-term Grassmann-Pluecker implication and invariance under the rotation. The plane with the rotation
through a third of a turn is an instance (`geo` in `CapBase`). This file has no imports.
-/

namespace ErdosSzekeres.CapOrbit

structure Geo (Pt : Type) where
  /-- strictly counterclockwise triple -/
  Pos : Pt → Pt → Pt → Prop
  /-- the rotation -/
  R : Pt → Pt
  /-- the centre -/
  O : Pt
  c : ∀ {x y z : Pt}, Pos x y z → Pos y z x
  absurd : ∀ {x y z : Pt}, Pos x y z → Pos x z y → False
  gpp : ∀ {x p q r s : Pt}, Pos x p q → Pos x r s → Pos x p s → Pos x q r → Pos x q s → Pos x p r
  gpq : ∀ {x p q r s : Pt}, Pos x p q → Pos x r s → Pos x p s → Pos x q r → Pos x p r → Pos x q s
  gpn : ∀ {x p q r s : Pt}, Pos x p q → Pos x r s → Pos x p s → Pos x q r → Pos x s q → Pos x r p
  gpm : ∀ {x p q r s : Pt}, Pos x p q → Pos x r s → Pos x p s → Pos x q r → Pos x r p → Pos x s q
  cube : ∀ x, R (R (R x)) = x
  RO : R O = O
  rot : ∀ {x y z : Pt}, Pos x y z → Pos (R x) (R y) (R z)

variable {Pt : Type}

theorem Geo.d (G : Geo Pt) {x y z : Pt} (h : G.Pos x y z) : G.Pos z x y := G.c (G.c h)

theorem Geo.rotP (G : Geo Pt) {x y z x' y' z' : Pt} (hx : x' = G.R x) (hy : y' = G.R y)
    (hz : z' = G.R z) (h : G.Pos x y z) : G.Pos x' y' z' := by
  subst hx hy hz; exact G.rot h

/-- `x, z` represent two incomparable orbits, `z` angularly between `x` and `R x`. -/
structure Hx (G : Geo Pt) (x z : Pt) : Prop where
  o1 : G.Pos G.O x z
  o2 : G.Pos G.O z (G.R x)
  t1 : G.Pos x z (G.R x)
  t2 : G.Pos z (G.R x) (G.R z)

/-- `x` lies in the open cap adjacent to the hull edge `a b`: left of `a b`, outside the triangle of `a`
(right of the edge `a, R a`) and outside the triangle of `b` (right of the edge `R² b, b`). -/
structure Ccap (G : Geo Pt) (a b x : Pt) : Prop where
  c1 : G.Pos a b x
  c2 : G.Pos a x (G.R a)
  c3 : G.Pos b (G.R (G.R b)) x

/-- `x` lies in the open cap adjacent to the hull edge `b, R a`. -/
structure Dcap (G : Geo Pt) (a b x : Pt) : Prop where
  d1 : G.Pos b (G.R a) x
  d2 : G.Pos b x (G.R b)
  d3 : G.Pos a x (G.R a)

/-- The orbit of `y` lies strictly inside the hexagon `x, z, R x, R z, R² x, R² z`. -/
structure Sup (G : Geo Pt) (x z y : Pt) : Prop where
  u0 : G.Pos x z y
  u1 : G.Pos x z (G.R y)
  u2 : G.Pos x z (G.R (G.R y))
  v0 : G.Pos z (G.R x) y
  v1 : G.Pos z (G.R x) (G.R y)
  v2 : G.Pos z (G.R x) (G.R (G.R y))

/-- The orbit of `y` lies strictly inside the triangle of the orbit of `x`. -/
structure Tri (G : Geo Pt) (x y : Pt) : Prop where
  t0 : G.Pos x (G.R x) y
  t1 : G.Pos x (G.R x) (G.R y)
  t2 : G.Pos x (G.R x) (G.R (G.R y))

/-- Seven points with all thirty-five ordered triples counterclockwise. -/
structure Hept (G : Geo Pt) (v0 v1 v2 v3 v4 v5 v6 : Pt) : Prop where
  h012 : G.Pos v0 v1 v2
  h013 : G.Pos v0 v1 v3
  h014 : G.Pos v0 v1 v4
  h015 : G.Pos v0 v1 v5
  h016 : G.Pos v0 v1 v6
  h023 : G.Pos v0 v2 v3
  h024 : G.Pos v0 v2 v4
  h025 : G.Pos v0 v2 v5
  h026 : G.Pos v0 v2 v6
  h034 : G.Pos v0 v3 v4
  h035 : G.Pos v0 v3 v5
  h036 : G.Pos v0 v3 v6
  h045 : G.Pos v0 v4 v5
  h046 : G.Pos v0 v4 v6
  h056 : G.Pos v0 v5 v6
  h123 : G.Pos v1 v2 v3
  h124 : G.Pos v1 v2 v4
  h125 : G.Pos v1 v2 v5
  h126 : G.Pos v1 v2 v6
  h134 : G.Pos v1 v3 v4
  h135 : G.Pos v1 v3 v5
  h136 : G.Pos v1 v3 v6
  h145 : G.Pos v1 v4 v5
  h146 : G.Pos v1 v4 v6
  h156 : G.Pos v1 v5 v6
  h234 : G.Pos v2 v3 v4
  h235 : G.Pos v2 v3 v5
  h236 : G.Pos v2 v3 v6
  h245 : G.Pos v2 v4 v5
  h246 : G.Pos v2 v4 v6
  h256 : G.Pos v2 v5 v6
  h345 : G.Pos v3 v4 v5
  h346 : G.Pos v3 v4 v6
  h356 : G.Pos v3 v5 v6
  h456 : G.Pos v4 v5 v6

end ErdosSzekeres.CapOrbit
