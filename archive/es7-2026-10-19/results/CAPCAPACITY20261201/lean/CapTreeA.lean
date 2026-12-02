import CapTreeBase

/-!
# Case trees (generated)

The tree was found by a search program; every step below is an explicit term checked by the kernel.
-/

set_option maxRecDepth 4000

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Two hull orbits, four incomparable orbits of one cap and an orbit containing all six force a convex heptagon. Case tree with 37 leaves. -/
theorem par4 (G : HullGeo Pt) {a b u v w x y : Pt}
    (ma : G.mem a) (mb : G.mem b) (mu : G.mem u) (mv : G.mem v) (mw : G.mem w) (mx : G.mem x) (my : G.mem y)
    (disab : Dis G.toGeo a b) (disau : Dis G.toGeo a u) (disav : Dis G.toGeo a v) (disaw : Dis G.toGeo a w) (disax : Dis G.toGeo a x) (disay : Dis G.toGeo a y) (disbu : Dis G.toGeo b u) (disbv : Dis G.toGeo b v) (disbw : Dis G.toGeo b w) (disbx : Dis G.toGeo b x) (disby : Dis G.toGeo b y) (disuy : Dis G.toGeo u y) (disvy : Dis G.toGeo v y) (diswy : Dis G.toGeo w y) (disxy : Dis G.toGeo x y)
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nu : G.Pos G.O u (G.R u))
    (nv : G.Pos G.O v (G.R v))
    (nw : G.Pos G.O w (G.R w))
    (nx : G.Pos G.O x (G.R x))
    (hab : Hx G.toGeo a b)
    (cu : Ccap G.toGeo a b u)
    (cv : Ccap G.toGeo a b v)
    (cw : Ccap G.toGeo a b w)
    (cx : Ccap G.toGeo a b x)
    (luv : Sup G.toGeo a v u)
    (ruv : Sup G.toGeo u b v)
    (quv : Hx G.toGeo u v)
    (buvw : Sup G.toGeo u w v)
    (buvx : Sup G.toGeo u x v)
    (luw : Sup G.toGeo a w u)
    (ruw : Sup G.toGeo u b w)
    (quw : Hx G.toGeo u w)
    (buwx : Sup G.toGeo u x w)
    (lux : Sup G.toGeo a x u)
    (rux : Sup G.toGeo u b x)
    (qux : Hx G.toGeo u x)
    (lvw : Sup G.toGeo a w v)
    (rvw : Sup G.toGeo v b w)
    (qvw : Hx G.toGeo v w)
    (bvwx : Sup G.toGeo v x w)
    (lvx : Sup G.toGeo a x v)
    (rvx : Sup G.toGeo v b x)
    (qvx : Hx G.toGeo v x)
    (lwx : Sup G.toGeo a x w)
    (rwx : Sup G.toGeo w b x)
    (qwx : Hx G.toGeo w x)
    (ta : Tri G.toGeo y a)
    (tb : Tri G.toGeo y b)
    (tu : Tri G.toGeo y u)
    (tv : Tri G.toGeo y v)
    (tw : Tri G.toGeo y w)
    (tx : Tri G.toGeo y x) : False := by
  have f0 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f2 : G.Pos a v G.O := G.gpq cv.c1 (G.c na) (G.c hab.o1) cv.c2 hab.t1
  have f3 : G.Pos a w G.O := G.gpq cw.c1 (G.c na) (G.c hab.o1) cw.c2 hab.t1
  have f4 : G.Pos a x G.O := G.gpq cx.c1 (G.c na) (G.c hab.o1) cx.c2 hab.t1
  have f5 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f6 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f7 : G.Pos G.O (G.R u) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl nu
  have f8 : G.Pos G.O (G.R v) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl nv
  have f9 : G.Pos v (G.R v) a := G.gpq quv.t2 (G.c f2) (G.c luv.u1) (G.c nv) (G.c quv.o2)
  have f10 : G.Pos v (G.R v) u := G.gpq quv.t2 (G.d quv.o1) (G.c quv.t1) (G.c nv) (G.c quv.o2)
  have f11 : G.Pos G.O (G.R w) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl nw
  have f12 : G.Pos w (G.R w) a := G.gpq quw.t2 (G.c f3) (G.c luw.u1) (G.c nw) (G.c quw.o2)
  have f14 : G.Pos w (G.R w) u := G.gpq quw.t2 (G.d quw.o1) (G.c quw.t1) (G.c nw) (G.c quw.o2)
  have f15 : G.Pos G.O (G.R x) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl nx
  have f16 : G.Pos x (G.R x) a := G.gpq qux.t2 (G.c f4) (G.c lux.u1) (G.c nx) (G.c qux.o2)
  have f21 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f22 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f23 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f21) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f24 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f25 : G.Pos a u (G.R b) := G.gpq cu.c1 (G.d f23) (G.d f6) cu.c2 hab.t1
  have f26 : G.Pos a v (G.R b) := G.gpq cv.c1 (G.d f23) (G.d f6) cv.c2 hab.t1
  have f27 : G.Pos a w (G.R b) := G.gpq cw.c1 (G.d f23) (G.d f6) cw.c2 hab.t1
  have f28 : G.Pos a x (G.R b) := G.gpq cx.c1 (G.d f23) (G.d f6) cx.c2 hab.t1
  have f29 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f30 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f24 (G.d hab.o2) (G.c hab.t2) (G.c f0) (G.c f21)
  have f31 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f22) (G.d hab.t2) (G.c f24) (G.d nb) (G.d f21)
  have f32 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f33 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f34 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f35 : G.Pos (G.R a) (G.R b) (G.R v) := G.rotP rfl rfl rfl cv.c1
  have f36 : G.Pos v b (G.R a) := G.gpn (G.c cv.c2) (G.d ruv.v0) luv.v1 (G.d cv.c1) (G.c luv.u1)
  have f37 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f38 : G.Pos (G.R a) (G.R b) v := G.gpp f23 (G.d f36) (G.c hab.t2) (G.d cv.c2) (G.d hab.t1)
  have f39 : G.Pos (G.R a) u b := G.gpq (G.d cu.c2) (G.d f36) (G.d hab.t1) (G.c luv.v0) (G.d cv.c2)
  have f40 : G.Pos (G.R a) G.O v := G.gpp (G.d na) (G.d f36) (G.d hab.o2) (G.d cv.c2) (G.d hab.t1)
  have f41 : G.Pos (G.R a) (G.R b) u := G.gpp f23 (G.c luv.v0) f38 (G.d cu.c2) (G.d cv.c2)
  have f42 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c luv.v0) f40 (G.d cu.c2) (G.d cv.c2)
  have f43 : G.Pos v (G.R a) (G.R v) := G.gpp luv.v1 f9 (G.c cv.c2) quv.t2 (G.c luv.u1)
  have f44 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f45 : G.Pos (G.R a) (G.R b) (G.R w) := G.rotP rfl rfl rfl cw.c1
  have f46 : G.Pos w b (G.R a) := G.gpn (G.c cw.c2) (G.d ruw.v0) luw.v1 (G.d cw.c1) (G.c luw.u1)
  have f47 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f48 : G.Pos (G.R a) (G.R b) w := G.gpp f23 (G.d f46) (G.c hab.t2) (G.d cw.c2) (G.d hab.t1)
  have f49 : G.Pos (G.R a) G.O w := G.gpp (G.d na) (G.d f46) (G.d hab.o2) (G.d cw.c2) (G.d hab.t1)
  have f50 : G.Pos w (G.R a) (G.R w) := G.gpp luw.v1 f12 (G.c cw.c2) quw.t2 (G.c luw.u1)
  have f51 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f52 : G.Pos (G.R a) (G.R b) (G.R x) := G.rotP rfl rfl rfl cx.c1
  have f53 : G.Pos x b (G.R a) := G.gpn (G.c cx.c2) (G.d rux.v0) lux.v1 (G.d cx.c1) (G.c lux.u1)
  have f54 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl cx.c2
  have f55 : G.Pos (G.R a) (G.R b) x := G.gpp f23 (G.d f53) (G.c hab.t2) (G.d cx.c2) (G.d hab.t1)
  have f56 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.d f53) (G.d hab.o2) (G.d cx.c2) (G.d hab.t1)
  have f57 : G.Pos x (G.R a) (G.R x) := G.gpp lux.v1 f16 (G.c cx.c2) qux.t2 (G.c lux.u1)
  have f58 : G.Pos (G.R b) b (G.R x) := G.rotP rfl (G.cube b).symm rfl cx.c3
  have f59 : G.Pos (G.R a) (G.R v) (G.R u) := G.rotP rfl rfl rfl luv.u0
  have f60 : G.Pos (G.R v) (G.R (G.R a)) (G.R u) := G.rotP rfl rfl rfl luv.v0
  have f61 : G.Pos (G.R a) (G.R v) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.u1
  have f62 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.v1
  have f63 : G.Pos (G.R a) (G.R u) b := G.gpq f32 (G.d f36) (G.c hab.t2) (G.c luv.v1) f38
  have f64 : G.Pos (G.R u) (G.R b) v := G.gpn (G.d luv.v1) (G.d f34) (G.c ruv.v0) (G.d f32) (G.c f63)
  have f65 : G.Pos (G.R a) (G.R v) u := G.rotP rfl rfl (G.cube u).symm luv.u2
  have f66 : G.Pos (G.R v) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luv.v2
  have f67 : G.Pos (G.R a) (G.R b) (G.R (G.R u)) := G.gpp f35 (G.c luv.v2) f38 f61 (G.c f43)
  have f68 : G.Pos (G.R u) (G.R b) (G.R v) := G.rotP rfl rfl rfl ruv.u0
  have f69 : G.Pos b (G.R u) u := G.gpq (G.d f63) (G.c ruv.u0) (G.d f39) ruv.v0 (G.c f36)
  have f70 : G.Pos b (G.R v) v := G.gpp rvw.v0 (G.c ruv.u0) (G.c ruv.u1) (G.c rvw.u0) (G.c ruw.u0)
  have f71 : G.Pos (G.R b) (G.R (G.R u)) (G.R v) := G.rotP rfl rfl rfl ruv.v0
  have f72 : G.Pos b (G.R u) a := G.gpq (G.d f63) (G.c cv.c1) (G.c hab.t1) ruv.v0 (G.c f36)
  have f73 : G.Pos b (G.R v) a := G.gpq ruv.v1 (G.c cv.c1) f72 f70 ruv.v0
  have f74 : G.Pos b (G.R w) a := G.gpq ruw.v1 (G.c cv.c1) f72 (G.c rvw.u1) ruv.v0
  have f75 : G.Pos b (G.R (G.R w)) a := G.gpq ruw.v2 (G.c cv.c1) f72 (G.c rvw.u2) ruv.v0
  have f76 : G.Pos b (G.R x) a := G.gpq rux.v1 (G.c cv.c1) f72 (G.c rvx.u1) ruv.v0
  have f77 : G.Pos b (G.R (G.R x)) a := G.gpq rux.v2 (G.c cv.c1) f72 (G.c rvx.u2) ruv.v0
  have f78 : G.Pos b (G.R a) (G.R v) := G.gpp (G.d f63) f70 (G.c f36) ruv.v1 ruv.v0
  have f79 : G.Pos b (G.R a) (G.R w) := G.gpp (G.d f63) (G.c rvw.u1) (G.c f36) ruw.v1 ruv.v0
  have f80 : G.Pos b (G.R a) (G.R (G.R w)) := G.gpp (G.d f63) (G.c rvw.u2) (G.c f36) ruw.v2 ruv.v0
  have f81 : G.Pos b (G.R a) (G.R x) := G.gpp (G.d f63) (G.c rvx.u1) (G.c f36) rux.v1 ruv.v0
  have f82 : G.Pos b (G.R a) (G.R (G.R x)) := G.gpp (G.d f63) (G.c rvx.u2) (G.c f36) rux.v2 ruv.v0
  have f83 : G.Pos (G.R u) (G.R b) w := G.gpp f64 (G.c ruw.v0) (G.d f34) (G.c buvw.v0) (G.c ruv.v0)
  have f86 : G.Pos u (G.R v) a := G.gpm (G.c cu.c2) ruv.u1 (G.d f65) (G.d cu.c1) (G.c f39)
  have f87 : G.Pos (G.R v) (G.R (G.R a)) b := G.gpp f66 (G.d f78) (G.c f37) (G.d ruv.u1) (G.c f65)
  have f88 : G.Pos (G.R v) (G.R b) u := G.gpn (G.c f65) (G.d f44) (G.d ruv.u1) (G.d f35) (G.d f78)
  have f89 : G.Pos (G.R v) u (G.R u) := G.gpp (G.d ruv.u1) (G.c f59) (G.c f65) (G.d ruv.v1) (G.d f78)
  have f90 : G.Pos (G.R v) (G.R (G.R a)) v := G.gpp f66 (G.c f70) f87 (G.c f10) (G.d ruv.u1)
  have f91 : G.Pos (G.R v) (G.R (G.R a)) w := G.gpp f66 (G.c rvw.v0) f87 (G.d buvw.u1) (G.d ruv.u1)
  have f93 : G.Pos (G.R v) (G.R b) v := G.gpp f88 (G.c f70) (G.d f44) (G.c f10) (G.d ruv.u1)
  have f95 : G.Pos (G.R v) (G.R b) x := G.gpp f88 (G.c rvx.v0) (G.d f44) (G.d buvx.u1) (G.d ruv.u1)
  have f96 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.v1
  have f97 : G.Pos b (G.R u) (G.R (G.R a)) := G.gpq (G.d f63) (G.d f87) (G.d f30) ruv.v1 f78
  have f98 : G.Pos (G.R u) (G.R b) (G.R (G.R a)) := G.gpp f68 (G.c f97) (G.d f34) (G.d f60) (G.c ruv.v1)
  have f99 : G.Pos (G.R u) (G.R b) u := G.gpp f68 (G.c f69) (G.d f34) (G.d f89) (G.c ruv.v1)
  have f100 : G.Pos (G.R v) (G.R b) (G.R (G.R a)) := G.gpn f60 (G.d f44) f87 (G.d f68) (G.d ruv.v1)
  have f101 : G.Pos b (G.R (G.R v)) a := G.gpq ruv.v2 (G.c cu.c1) f72 (G.c ruv.u2) f69
  have f103 : G.Pos (G.R b) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm ruv.v2
  have f104 : G.Pos G.O (G.R u) (G.R v) := G.rotP G.RO.symm rfl rfl quv.o1
  have f105 : G.Pos G.O (G.R v) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quv.o2
  have f107 : G.Pos (G.R u) (G.R b) G.O := G.gpp f68 (G.d quv.o2) f64 (G.c f104) (G.c quv.t2)
  have f108 : G.Pos (G.R u) (G.R v) (G.R (G.R u)) := G.rotP rfl rfl rfl quv.t1
  have f109 : G.Pos (G.R v) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl quv.t2
  have f110 : G.Pos (G.R u) (G.R (G.R u)) v := G.gpq f108 (G.d quv.o2) (G.c quv.t2) (G.c f7) (G.c f104)
  have f111 : G.Pos v (G.R v) (G.R (G.R u)) := G.gpq quv.t2 (G.d f103) (G.d f110) (G.d f93) (G.d f64)
  have f112 : G.Pos (G.R v) (G.R (G.R u)) b := G.gpp (G.c f111) (G.d ruv.v1) (G.c f108) (G.c f70) (G.d quv.t2)
  have f115 : G.Pos (G.R v) (G.R (G.R u)) w := G.gpp (G.c f111) (G.d buvw.v1) (G.c f108) (G.d qvw.t1) (G.d quv.t2)
  have f117 : G.Pos (G.R u) (G.R w) (G.R v) := G.rotP rfl rfl rfl buvw.u0
  have f119 : G.Pos (G.R u) (G.R (G.R u)) w := G.gpq f108 (G.c buvw.v0) (G.c buvw.v1) f110 (G.c quv.t2)
  have f120 : G.Pos (G.R u) (G.R w) v := G.gpp f117 (G.c buvw.v0) (G.c quw.t2) (G.c quv.t2) (G.c buvw.v1)
  have f125 : G.Pos (G.R v) (G.R w) u := G.gpn f89 (G.c qvw.t2) (G.d buvw.u1) (G.d f117) (G.d buvw.v1)
  have f128 : G.Pos (G.R u) (G.R a) (G.R w) := G.gpn (G.c quw.t2) (G.d f59) f117 (G.d luw.v1) (G.c buvw.v1)
  have f129 : G.Pos (G.R u) (G.R (G.R u)) b := G.gpq f108 (G.c ruw.v0) (G.c ruv.v1) f119 (G.c buvw.v1)
  have f130 : G.Pos (G.R u) (G.R b) (G.R (G.R u)) := G.gpp f68 f119 f83 f108 (G.c buvw.v1)
  have f132 : G.Pos (G.R u) (G.R w) (G.R (G.R u)) := G.gpp f117 f119 (G.c quw.t2) f108 (G.c buvw.v1)
  have f133 : G.Pos (G.R u) (G.R (G.R u)) x := G.gpq f108 (G.c buwx.v0) (G.c buvx.v1) f119 (G.c buvw.v1)
  have f135 : G.Pos (G.R v) (G.R a) (G.R w) := G.gpm (G.d f117) (G.d lvw.v1) (G.c f59) (G.c qvw.t2) (G.d buvw.v1)
  have f138 : G.Pos (G.R w) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvw.v2
  have f139 : G.Pos (G.R u) (G.R x) (G.R v) := G.rotP rfl rfl rfl buvx.u0
  have f141 : G.Pos (G.R u) (G.R x) v := G.gpp f139 (G.c buvx.v0) (G.c qux.t2) (G.c quv.t2) (G.c buvx.v1)
  have f148 : G.Pos u (G.R w) a := G.gpm f86 buwx.u1 (G.d f125) (G.d lux.u0) buvx.u1
  have f149 : G.Pos u (G.R a) (G.R w) := G.gpq (G.d lux.v0) (G.d f125) buwx.u1 (G.d f65) buvx.u1
  have f154 : G.Pos (G.R u) (G.R a) (G.R x) := G.gpn (G.c qux.t2) (G.d f59) f139 (G.d lux.v1) (G.c buvx.v1)
  have f156 : G.Pos (G.R u) (G.R x) (G.R (G.R u)) := G.gpp f139 f133 (G.c qux.t2) f108 (G.c buvx.v1)
  have f158 : G.Pos (G.R v) (G.R a) (G.R x) := G.gpm (G.d f139) (G.d lvx.v1) (G.c f59) (G.c qvx.t2) (G.d buvx.v1)
  have f161 : G.Pos (G.R x) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvx.v2
  have f162 : G.Pos (G.R w) (G.R (G.R a)) (G.R u) := G.rotP rfl rfl rfl luw.v0
  have f163 : G.Pos (G.R a) (G.R w) (G.R (G.R u)) := G.rotP rfl rfl rfl luw.u1
  have f165 : G.Pos (G.R w) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl luw.v1
  have f166 : G.Pos (G.R a) (G.R x) w := G.gpp (G.c f154) (G.d f46) (G.c f81) (G.c luw.v1) f63
  have f167 : G.Pos (G.R w) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luw.v2
  have f168 : G.Pos (G.R a) (G.R (G.R u)) b := G.gpq f67 (G.d f46) (G.c hab.t2) (G.c luw.v2) f48
  have f169 : G.Pos (G.R a) (G.R x) (G.R (G.R u)) := G.gpp (G.c f158) (G.c luw.v2) f166 f61 (G.c lvw.v1)
  have f170 : G.Pos (G.R u) (G.R b) (G.R w) := G.rotP rfl rfl rfl ruw.u0
  have f171 : G.Pos b (G.R w) w := G.gpp rwx.v0 (G.c ruw.u0) (G.c ruw.u1) (G.c rwx.u0) (G.c rux.u0)
  have f173 : G.Pos (G.R b) (G.R (G.R u)) (G.R w) := G.rotP rfl rfl rfl ruw.v0
  have f175 : G.Pos (G.R w) (G.R (G.R a)) b := G.gpp f167 (G.d f79) (G.c f47) (G.d ruw.u1) (G.d f149)
  have f176 : G.Pos (G.R w) (G.R b) u := G.gpn (G.d f149) (G.d f51) (G.d ruw.u1) (G.d f45) (G.d f79)
  have f179 : G.Pos (G.R w) (G.R (G.R a)) x := G.gpp f167 (G.c rwx.v0) f175 (G.d buwx.u1) (G.d ruw.u1)
  have f181 : G.Pos (G.R w) (G.R b) w := G.gpp f176 (G.c f171) (G.d f51) (G.c f14) (G.d ruw.u1)
  have f185 : G.Pos (G.R w) (G.R b) (G.R (G.R a)) := G.gpn f162 (G.d f51) f175 (G.d f170) (G.d ruw.v1)
  have f187 : G.Pos (G.R w) (G.R (G.R u)) b := G.gpp f138 (G.d ruw.v1) (G.c f132) (G.d rvw.u1) (G.c f120)
  have f188 : G.Pos (G.R b) (G.R (G.R u)) w := G.rotP rfl rfl (G.cube w).symm ruw.v2
  have f189 : G.Pos G.O (G.R w) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quw.o2
  have f191 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl quw.t2
  have f192 : G.Pos w (G.R w) (G.R (G.R u)) := G.gpq quw.t2 (G.d f188) (G.d f119) (G.d f181) (G.d f83)
  have f193 : G.Pos (G.R w) (G.R (G.R u)) x := G.gpp (G.c f192) (G.d buwx.v1) (G.c f132) (G.d qwx.t1) (G.d quw.t2)
  have f206 : G.Pos (G.R x) (G.R (G.R a)) (G.R u) := G.rotP rfl rfl rfl lux.v0
  have f207 : G.Pos (G.R a) (G.R x) u := G.gpp (G.c f158) (G.c lux.v0) (G.c f57) f65 (G.c lvx.v1)
  have f208 : G.Pos (G.R x) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl lux.v1
  have f209 : G.Pos (G.R x) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm lux.v2
  have f210 : G.Pos (G.R u) (G.R b) (G.R x) := G.rotP rfl rfl rfl rux.u0
  have f211 : G.Pos (G.R b) (G.R (G.R u)) (G.R x) := G.rotP rfl rfl rfl rux.v0
  have f213 : G.Pos (G.R x) (G.R (G.R a)) b := G.gpp f209 (G.d f81) (G.c f54) (G.d rux.u1) (G.c f207)
  have f221 : G.Pos (G.R x) (G.R b) (G.R (G.R a)) := G.gpn f206 (G.d f58) f213 (G.d f210) (G.d rux.v1)
  have f223 : G.Pos (G.R x) (G.R (G.R u)) b := G.gpp f161 (G.d rux.v1) (G.c f156) (G.d rvx.u1) (G.c f141)
  have f224 : G.Pos (G.R b) (G.R (G.R u)) x := G.rotP rfl rfl (G.cube x).symm rux.v2
  have f225 : G.Pos G.O (G.R x) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qux.o2
  have f226 : G.Pos (G.R x) (G.R (G.R u)) (G.R (G.R x)) := G.rotP rfl rfl rfl qux.t2
  have f231 : G.Pos (G.R v) G.O (G.R a) := G.gpq (G.c f105) (G.d lvw.v1) (G.c f61) (G.d qvw.o2) f115
  have f240 : G.Pos (G.R v) (G.R (G.R a)) G.O := G.gpp f62 (G.d qvw.o2) f91 (G.c f105) f115
  have f252 : G.Pos (G.R v) (G.R x) (G.R w) := G.rotP rfl rfl rfl bvwx.u0
  have f259 : G.Pos (G.R a) (G.R v) a := G.gpp (G.d f231) (G.d cx.c2) (G.c lvx.v1) (G.d na) f56
  have f260 : G.Pos (G.R a) (G.R (G.R a)) x := G.gpq f37 f56 (G.c lvx.v1) (G.c f0) (G.d f231)
  have f262 : G.Pos (G.R v) (G.R b) a := G.gpn (G.c f259) f95 (G.d lvx.u1) (G.d f35) (G.d lvx.v1)
  have f263 : G.Pos (G.R v) a (G.R u) := G.gpp (G.d lvx.u1) (G.c f59) (G.c f259) (G.d buvx.v1) (G.d lvx.v1)
  have f264 : G.Pos (G.R v) (G.R w) a := G.gpn (G.c f259) (G.c bvwx.v1) (G.d lvx.u1) f135 (G.d lvx.v1)
  have f265 : G.Pos (G.R v) (G.R x) a := G.gpn (G.c f259) (G.c qvx.t2) (G.d lvx.u1) f158 (G.d lvx.v1)
  have f268 : G.Pos (G.R v) (G.R b) (G.R x) := G.rotP rfl rfl rfl rvx.u0
  have f272 : G.Pos (G.R x) (G.R b) a := G.gpn (G.c f265) (G.d f58) (G.c f76) (G.d f268) (G.d rvx.v1)
  have f273 : G.Pos (G.R x) a (G.R w) := G.gpp (G.c f76) (G.c f252) (G.c f265) (G.d rwx.v1) (G.d rvx.v1)
  have f279 : G.Pos (G.R a) (G.R (G.R a)) w := G.gpp (G.c f0) (G.c lwx.v0) f260 f49 f56
  have f281 : G.Pos a (G.R a) (G.R w) := G.gpq cx.c2 (G.d f264) lwx.u1 (G.d f259) lvx.u1
  have f282 : G.Pos a (G.R a) (G.R x) := G.gpq cx.c2 (G.c f273) (G.d f16) f281 lwx.u1
  have f283 : G.Pos a (G.R w) (G.R b) := G.gpq lwx.u1 (G.d f272) f28 (G.c f273) (G.d f16)
  have f294 : G.Pos (G.R w) (G.R (G.R a)) G.O := G.gpp f165 (G.d qwx.o2) f179 (G.c f189) f193
  have f302 : G.Pos (G.R y) (G.R (G.R y)) (G.R a) := G.rotP rfl rfl rfl ta.t0
  have f303 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl ta.t1
  have f304 : G.Pos (G.R y) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm ta.t2
  have f305 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.rotP rfl rfl rfl tb.t0
  have f306 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl tb.t1
  have f307 : G.Pos (G.R y) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm tb.t2
  have f309 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl tu.t1
  have f310 : G.Pos (G.R y) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm tu.t2
  have f312 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl tv.t1
  have f313 : G.Pos (G.R y) (G.R (G.R y)) v := G.rotP rfl rfl (G.cube v).symm tv.t2
  have f315 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl tw.t1
  have f316 : G.Pos (G.R y) (G.R (G.R y)) w := G.rotP rfl rfl (G.cube w).symm tw.t2
  have f318 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R x)) := G.rotP rfl rfl rfl tx.t1
  have f319 : G.Pos (G.R y) (G.R (G.R y)) x := G.rotP rfl rfl (G.cube x).symm tx.t2
  have f321 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f0) (G.d hab.t1) f30 (G.d na) (G.d hab.o2)
  have f322 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp (G.c f0) f39 f30 f42 (G.d hab.o2)
  have f323 : G.Pos (G.R a) (G.R u) G.O := G.gpp f33 (G.d hab.o2) f63 (G.c f0) f30
  have f324 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp (G.c f0) (G.d f36) f30 f40 (G.d hab.o2)
  have f326 : G.Pos (G.R (G.R a)) G.O (G.R x) := G.gpp (G.d f0) (G.d f221) (G.d f22) (G.d f54) (G.d f24)
  have f328 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f29 (G.d f21) (G.c f24) (G.c f5) (G.c f22)
  have f329 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f5) (G.d hab.t2) f328 (G.d nb) (G.d f21)
  have f330 : G.Pos (G.R b) (G.R (G.R b)) (G.R u) := G.gpp (G.c f5) (G.c f32) f328 (G.c f107) (G.d f21)
  have f334 : G.Pos a (G.R u) (G.R b) := G.gpq (G.d f72) (G.d f262) (G.d f6) (G.c f263) (G.d f73)
  have f338 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f62 (G.c f8) f240 f109 (G.c f105)
  have f342 : G.Pos (G.R w) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f165 (G.c f11) f294 f191 (G.c f189)
  have f350 : G.Pos (G.R x) (G.R (G.R a)) (G.R (G.R x)) := G.gpp f208 (G.c f15) (G.d f326) f226 (G.c f225)
  have f355 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f21
  have f356 : G.Pos (G.R a) (G.R u) a := G.gpq f32 (G.d na) f23 f323 (G.c f21)
  have f357 : G.Pos (G.R a) (G.R u) u := G.gpq f32 f42 f41 f323 (G.c f21)
  have f358 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f22
  have f359 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f355) (G.d f24) (G.c f29) (G.d f0) (G.d f22)
  have f361 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R v) := G.gpp (G.c f355) (G.d f100) (G.c f29) (G.c f240) (G.d f22)
  have f364 : G.Pos a u (G.R u) := G.gpp cu.c2 f334 f25 (G.d f356) (G.d f23)
  have f365 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f24
  have f367 : G.Pos (G.R a) (G.R v) (G.R (G.R b)) := G.gpq f35 (G.d f359) (G.d f328) f37 f24
  have f370 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f365 (G.d f24) (G.c f29) (G.c f321) f359
  have f371 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f321) (G.d f98) f370 (G.d f33) (G.d f24)
  have f372 : G.Pos (G.R (G.R a)) a (G.R v) := G.gpp (G.c f321) (G.d f100) f370 (G.d f37) (G.d f24)
  have f373 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f321) (G.d f185) f370 (G.d f47) (G.d f24)
  have f374 : G.Pos (G.R (G.R a)) a (G.R x) := G.gpp (G.c f321) (G.d f221) f370 (G.d f54) (G.d f24)
  have f375 : G.Pos (G.R b) (G.R (G.R a)) u := G.gpp (G.d f370) (G.c f41) (G.c f24) (G.d f25) (G.c f23)
  have f376 : G.Pos (G.R b) (G.R (G.R a)) v := G.gpp (G.d f370) (G.c f38) (G.c f24) (G.d f26) (G.c f23)
  have f377 : G.Pos (G.R b) (G.R (G.R a)) w := G.gpp (G.d f370) (G.c f48) (G.c f24) (G.d f27) (G.c f23)
  have f378 : G.Pos (G.R b) (G.R (G.R a)) x := G.gpp (G.d f370) (G.c f55) (G.c f24) (G.d f28) (G.c f23)
  have f382 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f29
  have f383 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f358) (G.d f29) (G.c f365) (G.d f5) (G.d f355)
  have f384 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl f32
  have f389 : G.Pos (G.R (G.R a)) (G.R (G.R u)) a := G.rotP rfl rfl (G.cube a).symm f33
  have f390 : G.Pos (G.R (G.R a)) u (G.R u) := G.gpp (G.c f322) (G.d f98) (G.c f375) (G.d f33) (G.d f24)
  have f393 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R u)) := G.rotP rfl rfl rfl f34
  have f394 : G.Pos b (G.R u) (G.R (G.R b)) := G.gpp (G.c f34) (G.d f382) f72 (G.d f329) f6
  have f395 : G.Pos b (G.R b) u := G.gpq (G.c f34) cu.c3 f69 (G.d f329) f394
  have f396 : G.Pos b (G.R b) v := G.gpq (G.c f34) cv.c3 ruv.v0 (G.d f329) f394
  have f397 : G.Pos b (G.R v) (G.R (G.R b)) := G.gpq ruv.v1 (G.d f329) f394 (G.c f44) (G.c f34)
  have f398 : G.Pos b (G.R b) w := G.gpq (G.c f34) cw.c3 ruw.v0 (G.d f329) f394
  have f400 : G.Pos b (G.R b) x := G.gpq (G.c f34) cx.c3 rux.v0 (G.d f329) f394
  have f403 : G.Pos (G.R b) (G.R (G.R u)) b := G.gpp (G.c f393) f34 (G.c f130) f329 f330
  have f407 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl f35
  have f410 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp hab.t2 cv.c3 (G.c f36) (G.d f329) f396
  have f414 : G.Pos (G.R (G.R a)) (G.R (G.R v)) a := G.rotP rfl rfl (G.cube a).symm f37
  have f415 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R a) := G.gpp f389 (G.d f37) (G.c f62) (G.c f321) f372
  have f417 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R u) := G.gpp f415 (G.c f60) (G.c f62) (G.d f33) (G.d f37)
  have f419 : G.Pos (G.R b) (G.R (G.R b)) v := G.gpp (G.d f383) (G.c f38) f328 (G.d f26) (G.c f23)
  have f422 : G.Pos v (G.R a) (G.R (G.R b)) := G.gpq f36 (G.d f419) (G.d cv.c3) (G.d f38) (G.d f396)
  have f424 : G.Pos v (G.R v) (G.R (G.R b)) := G.gpq f43 (G.d f419) f422 (G.d f93) (G.d f38)
  have f427 : G.Pos (G.R b) (G.R (G.R b)) u := G.gpp (G.d f383) (G.c f41) f328 (G.d f25) (G.c f23)
  have f429 : G.Pos u (G.R a) (G.R (G.R b)) := G.gpq (G.c f39) (G.d f427) (G.d cu.c3) (G.d f41) (G.d f395)
  have f430 : G.Pos u (G.R u) (G.R (G.R b)) := G.gpq (G.d f357) (G.d f427) f429 (G.d f99) (G.d f41)
  have f431 : G.Pos u (G.R v) (G.R (G.R b)) := G.gpq (G.d f65) (G.d f427) f429 (G.d f88) (G.d f41)
  have f434 : G.Pos (G.R a) (G.R (G.R b)) w := G.gpq f367 (G.c lvw.v0) (G.c lvw.v1) (G.c f422) (G.c f43)
  have f435 : G.Pos (G.R a) (G.R (G.R b)) x := G.gpq f367 (G.c lvx.v0) (G.c lvx.v1) (G.c f422) (G.c f43)
  have f443 : G.Pos w (G.R (G.R b)) a := G.gpm (G.c cw.c2) (G.d cw.c3) (G.d f434) (G.d cw.c1) f46
  have f448 : G.Pos (G.R (G.R a)) (G.R (G.R w)) a := G.rotP rfl rfl (G.cube a).symm f47
  have f449 : G.Pos (G.R a) (G.R u) (G.R (G.R u)) := G.gpq (G.c f128) (G.d f415) f163 f33 f47
  have f451 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R a) := G.gpp f448 (G.d f47) (G.c f342) (G.c f321) f373
  have f461 : G.Pos x (G.R (G.R b)) a := G.gpm (G.c cx.c2) (G.d cx.c3) (G.d f435) (G.d cx.c1) f53
  have f464 : G.Pos (G.R (G.R a)) (G.R (G.R x)) a := G.rotP rfl rfl (G.cube a).symm f54
  have f467 : G.Pos (G.R (G.R a)) (G.R (G.R x)) (G.R a) := G.gpp f464 (G.d f54) (G.c f350) (G.c f321) f374
  have f477 : G.Pos (G.R (G.R v)) a (G.R (G.R u)) := G.rotP rfl (G.cube a).symm rfl f60
  have f480 : G.Pos (G.R (G.R a)) (G.R (G.R v)) u := G.rotP rfl rfl (G.cube u).symm f61
  have f485 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R b) := G.gpq f384 (G.d f100) (G.c f29) (G.c f62) f361
  have f487 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R v) := G.gpn (G.d f62) (G.d f393) (G.c f71) (G.d f384) (G.c f485)
  have f489 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R u) := G.gpn (G.c f417) f487 (G.d f108) (G.d f384) (G.d f62)
  have f492 : G.Pos (G.R v) (G.R (G.R u)) u := G.gpq f62 (G.c f431) f66 (G.d f487) (G.d f361)
  have f511 : G.Pos (G.R (G.R a)) (G.R (G.R b)) u := G.gpp f407 (G.c f66) f361 f480 (G.c f338)
  have f512 : G.Pos u b (G.R (G.R a)) := G.gpp ruv.u1 (G.d f511) (G.d cu.c3) (G.d f66) f431
  have f513 : G.Pos u v (G.R (G.R a)) := G.gpq ruv.u0 (G.d f66) f512 (G.d f10) ruv.u1
  have f515 : G.Pos u w (G.R (G.R a)) := G.gpq ruw.u0 (G.d f66) f512 buvw.u1 ruv.u1
  have f516 : G.Pos u x (G.R (G.R a)) := G.gpq rux.u0 (G.d f66) f512 buvx.u1 ruv.u1
  have f520 : G.Pos (G.R b) (G.R (G.R u)) a := G.gpp (G.c f393) (G.c f23) (G.c f67) (G.d f383) f328
  have f524 : G.Pos (G.R (G.R u)) a (G.R a) := G.gpp (G.d luv.u2) (G.d f67) (G.c f520) (G.d luv.v2) (G.c f103)
  have f525 : G.Pos (G.R (G.R u)) a (G.R v) := G.gpp f524 (G.c f71) (G.c f520) (G.d f61) (G.d f67)
  have f526 : G.Pos (G.R (G.R u)) a (G.R w) := G.gpp f524 (G.c f173) (G.c f520) (G.d f163) (G.d f67)
  have f527 : G.Pos (G.R (G.R u)) a (G.R x) := G.gpp f524 (G.c f211) (G.c f520) (G.d f169) (G.d f67)
  have f528 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R a) := G.gpn (G.c f415) (G.d f393) (G.d f67) (G.d f384) (G.c f485)
  have f531 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl f68
  have f533 : G.Pos b (G.R (G.R a)) a := G.gpq f97 (G.c cu.c1) f72 (G.c f512) f69
  have f534 : G.Pos u (G.R (G.R a)) a := G.gpm (G.c f364) f512 (G.c f390) (G.d cu.c1) (G.d f69)
  have f535 : G.Pos u (G.R (G.R b)) a := G.gpm (G.c f364) (G.d cu.c3) f430 (G.d cu.c1) (G.d f69)
  have f540 : G.Pos v (G.R (G.R b)) a := G.gpm f9 (G.d cv.c3) f424 (G.d cv.c1) (G.d f70)
  have f557 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f72) (G.d f365) (G.c f382) (G.c f371) (G.d f533)
  have f558 : G.Pos a v (G.R (G.R a)) := G.gpq cv.c1 (G.c f371) (G.d f533) luv.u1 (G.d f72)
  have f559 : G.Pos a w (G.R (G.R a)) := G.gpq cw.c1 (G.c f371) (G.d f533) luw.u1 (G.d f72)
  have f561 : G.Pos a x (G.R (G.R a)) := G.gpq cx.c1 (G.c f371) (G.d f533) lux.u1 (G.d f72)
  have f569 : G.Pos (G.R u) (G.R (G.R u)) a := G.gpp (G.d f489) (G.c f72) f129 (G.c f557) (G.c f394)
  have f575 : G.Pos a (G.R v) (G.R (G.R b)) := G.gpq (G.d f73) (G.d f365) (G.c f382) (G.c f372) (G.d f533)
  have f576 : G.Pos a (G.R v) (G.R (G.R v)) := G.gpq (G.d f73) (G.d f414) (G.d f101) (G.c f372) (G.d f533)
  have f579 : G.Pos a b (G.R (G.R u)) := G.gpp (G.d f73) (G.c f477) (G.d f101) (G.c f525) f576
  have f586 : G.Pos a u (G.R (G.R u)) := G.gpq cu.c1 (G.c f526) f579 (G.d f148) (G.d f74)
  have f592 : G.Pos a (G.R a) (G.R (G.R w)) := G.gpq hab.t1 (G.d f448) (G.d f75) (G.d f321) (G.d f533)
  have f596 : G.Pos (G.R (G.R w)) b (G.R (G.R a)) := G.gpq (G.c f75) (G.c f451) (G.c f448) (G.d f80) (G.d f592)
  have f609 : G.Pos a (G.R a) (G.R (G.R x)) := G.gpq hab.t1 (G.d f464) (G.d f77) (G.d f321) (G.d f533)
  have f612 : G.Pos (G.R (G.R x)) b (G.R (G.R a)) := G.gpq (G.c f77) (G.c f467) (G.c f464) (G.d f82) (G.d f609)
  have f620 : G.Pos b (G.R (G.R a)) v := G.gpq (G.d f30) (G.c rvw.u2) (G.c f36) (G.c f596) f80
  have f622 : G.Pos b (G.R (G.R a)) w := G.gpq (G.d f30) (G.c rwx.u2) (G.c f46) (G.c f612) f82
  have f630 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq cu.c2 f575 (G.d f535) (G.d f259) (G.d f86)
  have f631 : G.Pos u (G.R a) (G.R (G.R u)) := G.gpp (G.d f65) (G.c f586) (G.c cu.c2) (G.d f492) f86
  have f633 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f365 (G.c f87) f361 (G.c f533) f372
  have f634 : G.Pos (G.R (G.R a)) (G.R (G.R u)) b := G.gpp f389 (G.c f87) (G.c f62) (G.c f533) f372
  have f636 : G.Pos b (G.R (G.R a)) x := G.gpq (G.d f87) cx.c3 rvx.v0 (G.d f633) f397
  have f638 : G.Pos (G.R (G.R a)) (G.R (G.R u)) v := G.gpp f389 (G.c f90) (G.c f62) (G.d f558) f372
  have f640 : G.Pos v w (G.R (G.R a)) := G.gpq rvw.u0 (G.d f90) (G.d f620) qvw.t1 (G.d f70)
  have f641 : G.Pos v x (G.R (G.R a)) := G.gpq rvx.u0 (G.d f90) (G.d f620) qvx.t1 (G.d f70)
  have f643 : G.Pos (G.R (G.R a)) (G.R (G.R u)) w := G.gpp f389 (G.c f91) (G.c f62) (G.d f559) f372
  have f646 : G.Pos w x (G.R (G.R a)) := G.gpq rwx.u0 (G.d f91) (G.d f622) (G.d bvwx.v0) (G.d rvw.v0)
  have f652 : G.Pos (G.R (G.R u)) (G.R (G.R v)) b := G.gpp (G.d f477) (G.c f403) (G.c f96) (G.d f579) (G.c f520)
  have f653 : G.Pos (G.R (G.R u)) (G.R (G.R b)) a := G.gpp f531 (G.c f520) (G.d f393) (G.d f477) (G.c f96)
  have f658 : G.Pos (G.R (G.R u)) (G.R (G.R b)) b := G.gpp f531 (G.c f403) (G.d f393) f652 (G.c f96)
  have f673 : G.Pos b (G.R (G.R u)) u := G.gpp (G.d f652) (G.c cu.c1) (G.c f579) (G.c ruv.u2) f101
  have f739 : G.Pos (G.R (G.R a)) (G.R (G.R u)) u := G.gpp f389 (G.c f167) (G.c f165) (G.c f534) f373
  have f800 : G.Pos (G.R (G.R y)) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl f302
  have f801 : G.Pos (G.R (G.R y)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f303
  have f803 : G.Pos (G.R (G.R y)) y (G.R (G.R b)) := G.rotP rfl (G.cube y).symm rfl f305
  have f804 : G.Pos (G.R (G.R y)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f306
  have f807 : G.Pos (G.R (G.R y)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f309
  have f810 : G.Pos (G.R (G.R y)) y v := G.rotP rfl (G.cube y).symm (G.cube v).symm f312
  have f813 : G.Pos (G.R (G.R y)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f315
  have f816 : G.Pos (G.R (G.R y)) y x := G.rotP rfl (G.cube y).symm (G.cube x).symm f318
  rcases G.gp ma (G.memR ma) my (rne01 na) (Dis.n00 disay) (Dis.n10 disay) with h | h
  · have h820 := h
    have f821 : G.Pos (G.R a) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl h820
    have f822 : G.Pos (G.R (G.R a)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f821
    have g823 : G.Pos a (G.R b) y := by
      rcases G.gp ma (G.memR mb) my (Dis.n01 disab) (Dis.n00 disay) (Dis.n10 disby) with h | h
      · exact h
      · exfalso
        have f4398 : G.Pos (G.R a) (G.R y) (G.R (G.R b)) := G.rotP rfl rfl rfl h
        have f4399 : G.Pos a y (G.R (G.R a)) := G.gpq h820 (G.c f370) (G.d f321) h (G.d f23)
        have f4400 : G.Pos a b y := G.gpp hab.t1 h (G.d f6) h820 (G.d f23)
        have f4402 : G.Pos a u y := G.gpp cu.c2 h f25 h820 (G.d f23)
        have f4404 : G.Pos a v y := G.gpp cv.c2 h f26 h820 (G.d f23)
        have f4406 : G.Pos a w y := G.gpp cw.c2 h f27 h820 (G.d f23)
        have f4408 : G.Pos a x y := G.gpp cx.c2 h f28 h820 (G.d f23)
        have f4418 : G.Pos (G.R (G.R a)) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm f4398
        have f4441 : G.Pos y (G.R (G.R a)) b := G.gpq ta.t2 (G.d f4400) tb.t0 (G.c f4399) ta.t0
        have f4442 : G.Pos y (G.R (G.R a)) u := G.gpq ta.t2 (G.d f4402) tu.t0 (G.c f4399) ta.t0
        have f4443 : G.Pos y (G.R (G.R a)) v := G.gpq ta.t2 (G.d f4404) tv.t0 (G.c f4399) ta.t0
        have f4444 : G.Pos y (G.R (G.R a)) w := G.gpq ta.t2 (G.d f4406) tw.t0 (G.c f4399) ta.t0
        have f4447 : G.Pos b y u := G.gpp (G.d f4441) (G.c cu.c1) (G.c f4400) (G.c f512) f533
        have f4449 : G.Pos b y v := G.gpp (G.d f4441) (G.c cv.c1) (G.c f4400) f620 f533
        have f4451 : G.Pos b y w := G.gpp (G.d f4441) (G.c cw.c1) (G.c f4400) f622 f533
        have f4455 : G.Pos b a (G.R (G.R y)) := G.gpm (G.d f4418) (G.c f4400) f533 (G.d f804) (G.d f4441)
        have f4477 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f4455) f4402 (G.d f801) cu.c1 f4400
        have f4478 : G.Pos u v y := G.gpn (G.c f4402) f513 (G.d f4442) (G.d luv.u0) f534
        have f4479 : G.Pos u w y := G.gpn (G.c f4402) f515 (G.d f4442) (G.d luw.u0) f534
        have f4480 : G.Pos u x y := G.gpn (G.c f4402) f516 (G.d f4442) (G.d lux.u0) f534
        have f4482 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f4455) f4404 (G.d f801) cv.c1 f4400
        have f4483 : G.Pos v w y := G.gpn (G.c f4404) f640 (G.d f4443) (G.d lvw.u0) (G.c f558)
        have f4484 : G.Pos v x y := G.gpn (G.c f4404) f641 (G.d f4443) (G.d lvx.u0) (G.c f558)
        have f4486 : G.Pos a (G.R (G.R y)) w := G.gpp (G.c f4455) f4406 (G.d f801) cw.c1 f4400
        have f4487 : G.Pos w x y := G.gpn (G.c f4406) f646 (G.d f4444) (G.d lwx.u0) (G.c f559)
        have f4489 : G.Pos a (G.R (G.R y)) x := G.gpp (G.c f4455) f4408 (G.d f801) cx.c1 f4400
        have f4532 : G.Pos b u (G.R (G.R y)) := G.gpq (G.c f512) f4455 (G.d f4418) (G.c cu.c1) f533
        have f4534 : G.Pos b v (G.R (G.R y)) := G.gpq f620 f4455 (G.d f4418) (G.c cv.c1) f533
        have f4536 : G.Pos b w (G.R (G.R y)) := G.gpq f622 f4455 (G.d f4418) (G.c cw.c1) f533
        have f4538 : G.Pos b x (G.R (G.R y)) := G.gpq f636 f4455 (G.d f4418) (G.c cx.c1) f533
        have f4595 : G.Pos u (G.R (G.R y)) v := G.gpp (G.c f4532) f4478 (G.d f807) ruv.u0 (G.d f4447)
        have f4596 : G.Pos u (G.R (G.R y)) w := G.gpp (G.c f4532) f4479 (G.d f807) ruw.u0 (G.d f4447)
        have f4597 : G.Pos u (G.R (G.R y)) x := G.gpp (G.c f4532) f4480 (G.d f807) rux.u0 (G.d f4447)
        have f4598 : G.Pos v (G.R (G.R y)) w := G.gpp (G.c f4534) f4483 (G.d f810) rvw.u0 (G.d f4449)
        have f4599 : G.Pos v (G.R (G.R y)) x := G.gpp (G.c f4534) f4484 (G.d f810) rvx.u0 (G.d f4449)
        have f4600 : G.Pos w (G.R (G.R y)) x := G.gpp (G.c f4536) f4487 (G.d f813) rwx.u0 (G.d f4451)
        exact G.no7 ma (G.memR (G.memR my)) mb mx mw mv mu
          ⟨(G.c f4455), f4489, f4486, f4482, f4477, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f4538), (G.d f4536), (G.d f4534), (G.d f4532), (G.c f4600), (G.c f4599), (G.c f4597), (G.c f4598), (G.c f4596), (G.c f4595), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    have f824 : G.Pos (G.R a) (G.R (G.R b)) (G.R y) := G.rotP rfl rfl rfl g823
    have f828 : G.Pos a (G.R x) y := G.gpq f282 g823 h820 (G.d f272) (G.d f23)
    have f829 : G.Pos (G.R (G.R a)) b (G.R (G.R y)) := G.rotP rfl (G.cube b).symm rfl f824
    have f830 : G.Pos (G.R a) (G.R (G.R u)) (G.R y) := G.gpq (G.d f415) f824 f821 (G.d f528) (G.d f359)
    have f834 : G.Pos (G.R (G.R a)) u (G.R (G.R y)) := G.gpq (G.c f534) f829 f822 (G.d f512) (G.c f533)
    have f835 : G.Pos (G.R (G.R a)) v (G.R (G.R y)) := G.gpq (G.d f558) f829 f822 (G.c f620) (G.c f533)
    have f836 : G.Pos (G.R (G.R a)) w (G.R (G.R y)) := G.gpq (G.d f559) f829 f822 (G.c f622) (G.c f533)
    have f837 : G.Pos (G.R (G.R a)) x (G.R (G.R y)) := G.gpq (G.d f561) f829 f822 (G.c f636) (G.c f533)
    have g838 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := by
      rcases G.gp ma (G.memR (G.memR mb)) (G.memR (G.memR my)) (Dis.n02 disab) (Dis.n02 disay) (Dis.n22 disby) with h | h
      · exfalso
        have f4142 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f630 (G.c f822) (G.d f321) h (G.d f365)
        have f4143 : G.Pos a (G.R (G.R y)) b := G.gpn (G.c f382) f4142 hab.t1 h f630
        have f4144 : G.Pos a (G.R (G.R y)) u := G.gpn (G.d f535) f4142 cu.c2 h f630
        have f4145 : G.Pos a (G.R (G.R y)) v := G.gpn (G.d f540) f4142 cv.c2 h f630
        have f4146 : G.Pos a (G.R (G.R y)) w := G.gpn (G.d f443) f4142 cw.c2 h f630
        have f4147 : G.Pos a (G.R (G.R y)) x := G.gpn (G.d f461) f4142 cx.c2 h f630
        have f4157 : G.Pos (G.R (G.R y)) b (G.R (G.R b)) := G.gpq f804 (G.d h) f803 (G.c f4143) f801
        have f4205 : G.Pos b u (G.R (G.R y)) := G.gpq cu.c3 (G.d f4143) (G.c f4157) (G.c cu.c1) (G.d f382)
        have f4206 : G.Pos b v (G.R (G.R y)) := G.gpq cv.c3 (G.d f4143) (G.c f4157) (G.c cv.c1) (G.d f382)
        have f4207 : G.Pos b w (G.R (G.R y)) := G.gpq cw.c3 (G.d f4143) (G.c f4157) (G.c cw.c1) (G.d f382)
        have f4208 : G.Pos b x (G.R (G.R y)) := G.gpq cx.c3 (G.d f4143) (G.c f4157) (G.c cx.c1) (G.d f382)
        have f4237 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f4144) ruv.u0 (G.d luv.u0) (G.c f4205) (G.d cu.c1)
        have f4238 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f4144) ruw.u0 (G.d luw.u0) (G.c f4205) (G.d cu.c1)
        have f4239 : G.Pos u (G.R (G.R y)) x := G.gpq (G.d f4144) rux.u0 (G.d lux.u0) (G.c f4205) (G.d cu.c1)
        have f4244 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f4145) rvw.u0 (G.d lvw.u0) (G.c f4206) (G.d cv.c1)
        have f4245 : G.Pos v (G.R (G.R y)) x := G.gpq (G.d f4145) rvx.u0 (G.d lvx.u0) (G.c f4206) (G.d cv.c1)
        have f4249 : G.Pos w (G.R (G.R y)) x := G.gpq (G.d f4146) rwx.u0 (G.d lwx.u0) (G.c f4207) (G.d cw.c1)
        exact G.no7 ma (G.memR (G.memR my)) mb mx mw mv mu
          ⟨f4143, f4147, f4146, f4145, f4144, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f4208), (G.d f4207), (G.d f4206), (G.d f4205), (G.c f4249), (G.c f4245), (G.c f4239), (G.c f4244), (G.c f4238), (G.c f4237), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
      · exact h
    have f839 : G.Pos (G.R a) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm g838
    have f840 : G.Pos a (G.R (G.R y)) (G.R (G.R u)) := G.gpp (G.c f822) (G.d f653) g838 (G.d f389) (G.d f365)
    have f844 : G.Pos (G.R (G.R a)) (G.R y) (G.R b) := G.rotP rfl rfl rfl f839
    have f845 : G.Pos (G.R a) y u := G.gpp (G.c h820) f39 f839 (G.d cu.c2) (G.d hab.t1)
    have f846 : G.Pos (G.R a) y v := G.gpp (G.c h820) (G.d f36) f839 (G.d cv.c2) (G.d hab.t1)
    have f847 : G.Pos (G.R a) y w := G.gpp (G.c h820) (G.d f46) f839 (G.d cw.c2) (G.d hab.t1)
    have f848 : G.Pos (G.R a) y x := G.gpp (G.c h820) (G.d f53) f839 (G.d cx.c2) (G.d hab.t1)
    have g853 : G.Pos a u y := by
      rcases G.gp ma mu my (Dis.n00 disau) (Dis.n00 disay) (Dis.n00 disuy) with h | h
      · exact h
      · exfalso
        have f3853 : G.Pos a y b := G.gpn hab.t1 h cu.c1 h820 cu.c2
        have f3856 : G.Pos a y v := G.gpn cv.c2 h luv.u0 h820 cu.c2
        have f3858 : G.Pos a y w := G.gpn cw.c2 h luw.u0 h820 cu.c2
        have f3860 : G.Pos a y x := G.gpn cx.c2 h lux.u0 h820 cu.c2
        have f3865 : G.Pos u y b := G.gpm (G.d cu.c1) (G.d f845) (G.d h) (G.c f39) (G.c cu.c2)
        have f3870 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f845) (G.d h) (G.d luv.v0) (G.c cu.c2)
        have f3873 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f845) (G.d h) (G.d luw.v0) (G.c cu.c2)
        have f3876 : G.Pos u y x := G.gpm (G.d lux.u0) (G.d f845) (G.d h) (G.d lux.v0) (G.c cu.c2)
        have f3921 : G.Pos b v y := G.gpq (G.c f36) (G.d f3853) (G.d f839) (G.c cv.c1) (G.c hab.t1)
        have f3924 : G.Pos b w y := G.gpq (G.c f46) (G.d f3853) (G.d f839) (G.c cw.c1) (G.c hab.t1)
        have f3927 : G.Pos b x y := G.gpq (G.c f53) (G.d f3853) (G.d f839) (G.c cx.c1) (G.c hab.t1)
        have f3974 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f846) (G.d f3856) (G.d lvw.v0) (G.c cv.c2)
        have f3975 : G.Pos v y x := G.gpm (G.d lvx.u0) (G.d f846) (G.d f3856) (G.d lvx.v0) (G.c cv.c2)
        have f3981 : G.Pos w y x := G.gpm (G.d lwx.u0) (G.d f847) (G.d f3858) (G.d lwx.v0) (G.c cw.c2)
        exact G.no7 ma my mb mx mw mv mu
          ⟨f3853, f3860, f3858, f3856, h, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f3927), (G.d f3924), (G.d f3921), (G.c f3865), (G.c f3981), (G.c f3975), (G.c f3876), (G.c f3974), (G.c f3873), (G.c f3870), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    have f854 : G.Pos (G.R a) (G.R u) (G.R y) := G.rotP rfl rfl rfl g853
    have f855 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl f854
    have g856 : G.Pos b (G.R b) y := by
      rcases G.gp mb (G.memR mb) my (rne01 nb) (Dis.n00 disby) (Dis.n10 disby) with h | h
      · exact h
      · exfalso
        have f3627 : G.Pos (G.R b) (G.R y) (G.R (G.R b)) := G.rotP rfl rfl rfl h
        have f3628 : G.Pos b y a := G.gpq (G.d f839) f6 (G.c hab.t1) h hab.t2
        have f3630 : G.Pos b y (G.R (G.R b)) := G.gpp h (G.d f382) f3628 (G.d f329) f6
        have f3631 : G.Pos b y u := G.gpp h (G.c cu.c1) f3628 f395 f6
        have f3633 : G.Pos b y v := G.gpp h (G.c cv.c1) f3628 f396 f6
        have f3635 : G.Pos b y w := G.gpp h (G.c cw.c1) f3628 f398 f6
        have f3637 : G.Pos b y x := G.gpp h (G.c cx.c1) f3628 f400 f6
        have f3653 : G.Pos (G.R (G.R b)) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm f3627
        have f3677 : G.Pos a v y := G.gpq cv.c1 h820 (G.d f3628) cv.c2 hab.t1
        have f3678 : G.Pos a w y := G.gpq cw.c1 h820 (G.d f3628) cw.c2 hab.t1
        have f3679 : G.Pos a x y := G.gpq cx.c1 h820 (G.d f3628) cx.c2 hab.t1
        have f3680 : G.Pos b a (G.R (G.R y)) := G.gpm (G.d f3653) f3628 (G.d f382) (G.d f804) f3630
        have f3688 : G.Pos b u (G.R (G.R y)) := G.gpm (G.d f3653) f3631 cu.c3 (G.d f804) f3630
        have f3690 : G.Pos b v (G.R (G.R y)) := G.gpm (G.d f3653) f3633 cv.c3 (G.d f804) f3630
        have f3692 : G.Pos b w (G.R (G.R y)) := G.gpm (G.d f3653) f3635 cw.c3 (G.d f804) f3630
        have f3694 : G.Pos b x (G.R (G.R y)) := G.gpm (G.d f3653) f3637 cx.c3 (G.d f804) f3630
        have f3710 : G.Pos u v y := G.gpm (G.d f3631) (G.d luv.u0) ruv.u0 (G.c g853) (G.d cu.c1)
        have f3711 : G.Pos u w y := G.gpm (G.d f3631) (G.d luw.u0) ruw.u0 (G.c g853) (G.d cu.c1)
        have f3712 : G.Pos u x y := G.gpm (G.d f3631) (G.d lux.u0) rux.u0 (G.c g853) (G.d cu.c1)
        have f3713 : G.Pos u a (G.R (G.R y)) := G.gpn (G.d f807) (G.d cu.c1) (G.c f3688) (G.c g853) (G.d f3631)
        have f3715 : G.Pos u (G.R (G.R y)) v := G.gpp (G.c f3688) f3710 (G.d f807) ruv.u0 (G.d f3631)
        have f3716 : G.Pos u (G.R (G.R y)) w := G.gpp (G.c f3688) f3711 (G.d f807) ruw.u0 (G.d f3631)
        have f3717 : G.Pos u (G.R (G.R y)) x := G.gpp (G.c f3688) f3712 (G.d f807) rux.u0 (G.d f3631)
        have f3723 : G.Pos v w y := G.gpm (G.d f3633) (G.d lvw.u0) rvw.u0 (G.c f3677) (G.d cv.c1)
        have f3724 : G.Pos v x y := G.gpm (G.d f3633) (G.d lvx.u0) rvx.u0 (G.c f3677) (G.d cv.c1)
        have f3725 : G.Pos v a (G.R (G.R y)) := G.gpn (G.d f810) (G.d cv.c1) (G.c f3690) (G.c f3677) (G.d f3633)
        have f3727 : G.Pos v (G.R (G.R y)) w := G.gpp (G.c f3690) f3723 (G.d f810) rvw.u0 (G.d f3633)
        have f3728 : G.Pos v (G.R (G.R y)) x := G.gpp (G.c f3690) f3724 (G.d f810) rvx.u0 (G.d f3633)
        have f3734 : G.Pos w x y := G.gpm (G.d f3635) (G.d lwx.u0) rwx.u0 (G.c f3678) (G.d cw.c1)
        have f3735 : G.Pos w a (G.R (G.R y)) := G.gpn (G.d f813) (G.d cw.c1) (G.c f3692) (G.c f3678) (G.d f3635)
        have f3737 : G.Pos w (G.R (G.R y)) x := G.gpp (G.c f3692) f3734 (G.d f813) rwx.u0 (G.d f3635)
        have f3743 : G.Pos x a (G.R (G.R y)) := G.gpn (G.d f816) (G.d cx.c1) (G.c f3694) (G.c f3679) (G.d f3637)
        exact G.no7 ma (G.memR (G.memR my)) mb mx mw mv mu
          ⟨(G.c f3680), (G.c f3743), (G.c f3735), (G.c f3725), (G.c f3713), cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f3694), (G.d f3692), (G.d f3690), (G.d f3688), (G.c f3737), (G.c f3728), (G.c f3717), (G.c f3727), (G.c f3716), (G.c f3715), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    have f857 : G.Pos (G.R b) (G.R (G.R b)) (G.R y) := G.rotP rfl rfl rfl g856
    have f861 : G.Pos b (G.R x) y := G.gpq f81 g856 (G.d f839) (G.c f58) hab.t2
    have f863 : G.Pos (G.R b) y v := G.gpp (G.c g823) (G.c f396) (G.c g856) (G.d f26) (G.c f6)
    have f864 : G.Pos (G.R b) y w := G.gpp (G.c g823) (G.c f398) (G.c g856) (G.d f27) (G.c f6)
    have f865 : G.Pos (G.R b) y x := G.gpp (G.c g823) (G.c f400) (G.c g856) (G.d f28) (G.c f6)
    have f866 : G.Pos (G.R (G.R b)) b (G.R (G.R y)) := G.rotP rfl (G.cube b).symm rfl f857
    have f867 : G.Pos (G.R b) (G.R (G.R u)) (G.R y) := G.gpq (G.d f485) f857 (G.d f844) (G.c f393) f29
    have f891 : G.Pos b (G.R (G.R y)) (G.R (G.R u)) := G.gpp (G.c f829) (G.d f658) (G.c f866) (G.d f634) (G.d f633)
    have f902 : G.Pos (G.R (G.R u)) (G.R y) (G.R x) := G.gpp (G.c f830) (G.c f211) (G.c f867) (G.d f169) (G.d f67)
    have f915 : G.Pos (G.R (G.R u)) u (G.R (G.R y)) := G.gpq (G.d f586) (G.d f891) (G.d f840) (G.c f673) (G.d f579)
    have g931 : G.Pos b (G.R (G.R y)) x := by
      rcases G.gp mb mx (G.memR (G.memR my)) (Dis.n00 disbx) (Dis.n02 disby) (Dis.n02 disxy) with h | h
      · exfalso
        have f3416 : G.Pos b a (G.R (G.R y)) := G.gpm h f533 (G.c cx.c1) (G.c f829) f636
        have f3417 : G.Pos b u (G.R (G.R y)) := G.gpq (G.c rux.u0) f3416 h (G.c cu.c1) (G.c cx.c1)
        have f3418 : G.Pos b v (G.R (G.R y)) := G.gpq (G.c rvx.u0) f3416 h (G.c cv.c1) (G.c cx.c1)
        have f3419 : G.Pos b w (G.R (G.R y)) := G.gpq (G.c rwx.u0) f3416 h (G.c cw.c1) (G.c cx.c1)
        have f3428 : G.Pos x a (G.R (G.R y)) := G.gpn (G.c f837) (G.d cx.c1) (G.c h) (G.c f561) (G.d f636)
        have f3429 : G.Pos x u (G.R (G.R y)) := G.gpp (G.c lux.u0) (G.c h) (G.d rux.u0) f3428 (G.d cx.c1)
        have f3430 : G.Pos x v (G.R (G.R y)) := G.gpp (G.c lvx.u0) (G.c h) (G.d rvx.u0) f3428 (G.d cx.c1)
        have f3431 : G.Pos x w (G.R (G.R y)) := G.gpp (G.c lwx.u0) (G.c h) (G.d rwx.u0) f3428 (G.d cx.c1)
        have f3463 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f3416) (G.d f321) (G.c f822) hab.t1 (G.d f533)
        have f3464 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f3416) cu.c2 f3463 cu.c1 hab.t1
        have f3465 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f3416) cv.c2 f3463 cv.c1 hab.t1
        have f3466 : G.Pos a (G.R (G.R y)) w := G.gpp (G.c f3416) cw.c2 f3463 cw.c1 hab.t1
        have f3498 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f3464) ruv.u0 (G.d luv.u0) (G.c f3417) (G.d cu.c1)
        have f3499 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f3464) ruw.u0 (G.d luw.u0) (G.c f3417) (G.d cu.c1)
        have f3500 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f3465) rvw.u0 (G.d lvw.u0) (G.c f3418) (G.d cv.c1)
        exact G.no7 ma (G.memR (G.memR my)) mb mx mw mv mu
          ⟨(G.c f3416), (G.c f3428), f3466, f3465, f3464, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d h), (G.d f3419), (G.d f3418), (G.d f3417), (G.d f3431), (G.d f3430), (G.d f3429), (G.c f3500), (G.c f3499), (G.c f3498), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
      · exact h
    have f932 : G.Pos (G.R b) y (G.R x) := G.rotP rfl (G.cube y).symm rfl g931
    have g934 : G.Pos a (G.R y) u := by
      rcases G.gp ma mu (G.memR my) (Dis.n00 disau) (Dis.n01 disay) (Dis.n01 disuy) with h | h
      · exfalso
        have f3113 : G.Pos (G.R a) (G.R u) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f3120 : G.Pos a (G.R (G.R y)) u := G.gpn h (G.d f801) g853 (G.d f304) (G.d ta.t0)
        have f3127 : G.Pos u (G.R (G.R u)) (G.R y) := G.gpn (G.d f310) (G.c f586) (G.c h) (G.c f915) (G.d f3120)
        have f3136 : G.Pos (G.R y) a (G.R (G.R u)) := G.gpp (G.d h) (G.c tu.t2) (G.c ta.t0) (G.d f3127) (G.c tu.t0)
        have f3141 : G.Pos (G.R (G.R a)) (G.R (G.R u)) y := G.rotP rfl rfl (G.cube y).symm f3113
        have f3234 : G.Pos (G.R (G.R u)) (G.R y) b := G.gpp (G.c f3127) (G.c f168) (G.c f830) (G.c f673) (G.d f631)
        have f3251 : G.Pos (G.R (G.R a)) a y := G.gpq f389 (G.d f800) f3141 f822 f855
        have f3252 : G.Pos (G.R (G.R a)) b y := G.gpq f634 (G.d f800) f3141 f829 f855
        have f3257 : G.Pos (G.R (G.R a)) (G.R y) (G.R (G.R u)) := G.gpn f3141 (G.d f303) f855 (G.d ta.t2) (G.d f800)
        have f3259 : G.Pos (G.R (G.R u)) a y := G.gpn (G.d tu.t2) (G.c f389) (G.c f3141) (G.d f3136) (G.d f3257)
        have f3261 : G.Pos (G.R (G.R u)) b y := G.gpn (G.d tu.t2) (G.c f634) (G.c f3141) f3234 (G.d f3257)
        have f3262 : G.Pos (G.R (G.R u)) (G.R b) y := G.gpn (G.d tu.t2) (G.c f485) (G.c f3141) (G.c f867) (G.d f3257)
        have f3271 : G.Pos (G.R (G.R u)) (G.R x) y := G.gpn (G.d tu.t2) (G.d f208) (G.c f3141) f902 (G.d f3257)
        have f3273 : G.Pos y (G.R (G.R a)) (G.R b) := G.gpq ta.t2 (G.d f3262) tb.t1 (G.d f3141) tu.t2
        have f3277 : G.Pos y (G.R (G.R a)) (G.R x) := G.gpq ta.t2 (G.d f3271) tx.t1 (G.d f3141) tu.t2
        have f3390 : G.Pos a b y := G.gpp hab.t1 (G.c f3251) (G.d f533) h820 (G.d f321)
        exact G.no7 ma mb (G.memR mx) (G.memR mb) my (G.memR (G.memR ma)) (G.memR (G.memR mu))
          ⟨(G.d f76), (G.d f6), f3390, (G.d f533), f579, (G.d f272), f828, (G.c f374), (G.c f527), g823, (G.c f370), (G.d f520), (G.c f3251), (G.c f3259), (G.d f389), (G.c f58), f861, (G.d f213), (G.d f223), g856, (G.d f31), (G.d f403), (G.c f3252), (G.c f3261), (G.d f634), (G.d f932), f221, (G.d f211), (G.d f3277), (G.c f3271), f208, (G.d f3273), (G.c f3262), (G.d f485), (G.d f3141)⟩
      · exact h
    have f935 : G.Pos (G.R a) (G.R (G.R y)) (G.R u) := G.rotP rfl rfl rfl g934
    have f936 : G.Pos (G.R (G.R a)) y (G.R (G.R u)) := G.rotP rfl (G.cube y).symm rfl f935
    have g937 : G.Pos a u (G.R (G.R y)) := by
      rcases G.gp ma mu (G.memR (G.memR my)) (Dis.n00 disau) (Dis.n02 disay) (Dis.n02 disuy) with h | h
      · exact h
      · exfalso
        have f2943 : G.Pos (G.R a) y (G.R u) := G.rotP rfl (G.cube y).symm rfl h
        have f2958 : G.Pos (G.R (G.R a)) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl f2943
        have f3011 : G.Pos (G.R (G.R a)) (G.R y) a := G.gpp f2958 (G.c f321) (G.c f821) f389 f415
        have f3012 : G.Pos (G.R (G.R a)) (G.R y) b := G.gpp f2958 (G.c f30) (G.c f821) f634 f415
        have f3013 : G.Pos (G.R (G.R a)) (G.R y) u := G.gpp f2958 (G.c f322) (G.c f821) f739 f415
        have f3014 : G.Pos (G.R (G.R a)) (G.R y) v := G.gpp f2958 (G.c f324) (G.c f821) f638 f415
        have f3015 : G.Pos (G.R (G.R a)) (G.R y) w := G.gpp f2958 (G.c f279) (G.c f821) f643 f415
        have f3067 : G.Pos a (G.R y) b := G.gpn (G.d f533) g934 cu.c1 (G.d f3011) (G.d f534)
        have f3072 : G.Pos a (G.R y) v := G.gpn f558 g934 luv.u0 (G.d f3011) (G.d f534)
        have f3073 : G.Pos a (G.R y) w := G.gpn f559 g934 luw.u0 (G.d f3011) (G.d f534)
        have f3074 : G.Pos a (G.R y) x := G.gpn f561 g934 lux.u0 (G.d f3011) (G.d f534)
        have f3076 : G.Pos b u (G.R y) := G.gpq (G.c f512) (G.d f3067) (G.d f3012) (G.c cu.c1) f533
        have f3077 : G.Pos b v (G.R y) := G.gpq f620 (G.d f3067) (G.d f3012) (G.c cv.c1) f533
        have f3079 : G.Pos b w (G.R y) := G.gpq f622 (G.d f3067) (G.d f3012) (G.c cw.c1) f533
        have f3081 : G.Pos b x (G.R y) := G.gpq f636 (G.d f3067) (G.d f3012) (G.c cx.c1) f533
        have f3084 : G.Pos u (G.R y) v := G.gpm (G.d luv.u0) (G.d f3013) (G.d g934) f513 f534
        have f3086 : G.Pos u (G.R y) w := G.gpm (G.d luw.u0) (G.d f3013) (G.d g934) f515 f534
        have f3088 : G.Pos u (G.R y) x := G.gpm (G.d lux.u0) (G.d f3013) (G.d g934) f516 f534
        have f3092 : G.Pos v (G.R y) w := G.gpm (G.d lvw.u0) (G.d f3014) (G.d f3072) f640 (G.c f558)
        have f3094 : G.Pos v (G.R y) x := G.gpm (G.d lvx.u0) (G.d f3014) (G.d f3072) f641 (G.c f558)
        have f3099 : G.Pos w (G.R y) x := G.gpm (G.d lwx.u0) (G.d f3015) (G.d f3073) f646 (G.c f559)
        exact G.no7 ma (G.memR my) mb mx mw mv mu
          ⟨f3067, f3074, f3073, f3072, g934, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f3081), (G.d f3079), (G.d f3077), (G.d f3076), (G.c f3099), (G.c f3094), (G.c f3088), (G.c f3092), (G.c f3086), (G.c f3084), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    have f939 : G.Pos a b (G.R (G.R y)) := G.gpp cu.c1 (G.c f822) (G.d f533) g937 (G.d f534)
    have f940 : G.Pos a v (G.R (G.R y)) := G.gpp luv.u0 (G.c f822) f558 g937 (G.d f534)
    have f941 : G.Pos a w (G.R (G.R y)) := G.gpp luw.u0 (G.c f822) f559 g937 (G.d f534)
    have f942 : G.Pos a x (G.R (G.R y)) := G.gpp lux.u0 (G.c f822) f561 g937 (G.d f534)
    have f943 : G.Pos u b (G.R (G.R y)) := G.gpn (G.c g937) f512 (G.c f834) (G.d cu.c1) f534
    have f956 : G.Pos b (G.R (G.R y)) v := G.gpp (G.c f829) (G.c cv.c1) (G.c f939) f620 f533
    have f957 : G.Pos b (G.R (G.R y)) w := G.gpp (G.c f829) (G.c cw.c1) (G.c f939) f622 f533
    have g979 : G.Pos a (G.R y) (G.R u) := by
      rcases G.gp ma (G.memR mu) (G.memR my) (Dis.n01 disau) (Dis.n01 disay) (Dis.n11 disuy) with h | h
      · exfalso
        have f2630 : G.Pos a (G.R (G.R a)) (G.R y) := G.gpm h (G.d f534) (G.c f371) g934 f364
        have f2635 : G.Pos a (G.R y) b := G.gpn (G.d f72) g934 cu.c1 h f364
        have f2642 : G.Pos a (G.R y) v := G.gpn luv.u1 g934 luv.u0 h f364
        have f2643 : G.Pos a (G.R y) w := G.gpn luw.u1 g934 luw.u0 h f364
        have f2644 : G.Pos a (G.R y) x := G.gpn lux.u1 g934 lux.u0 h f364
        have f2683 : G.Pos (G.R (G.R a)) (G.R y) b := G.gpp (G.c f2630) (G.c f30) (G.c f821) (G.c f533) (G.c f321)
        have f2685 : G.Pos (G.R (G.R a)) (G.R y) v := G.gpp (G.c f2630) (G.c f324) (G.c f821) (G.d f558) (G.c f321)
        have f2686 : G.Pos (G.R (G.R a)) (G.R y) w := G.gpp (G.c f2630) (G.c f279) (G.c f821) (G.d f559) (G.c f321)
        have f2753 : G.Pos b u (G.R y) := G.gpq (G.c f512) (G.d f2635) (G.d f2683) (G.c cu.c1) f533
        have f2755 : G.Pos b v (G.R y) := G.gpq f620 (G.d f2635) (G.d f2683) (G.c cv.c1) f533
        have f2757 : G.Pos b w (G.R y) := G.gpq f622 (G.d f2635) (G.d f2683) (G.c cw.c1) f533
        have f2759 : G.Pos b x (G.R y) := G.gpq f636 (G.d f2635) (G.d f2683) (G.c cx.c1) f533
        have f2793 : G.Pos v u (G.R y) := G.gpq (G.c f513) (G.d f2642) (G.d f2685) (G.c luv.u0) (G.c f558)
        have f2794 : G.Pos v (G.R y) w := G.gpm (G.d lvw.u0) (G.d f2685) (G.d f2642) f640 (G.c f558)
        have f2795 : G.Pos v (G.R y) x := G.gpm (G.d lvx.u0) (G.d f2685) (G.d f2642) f641 (G.c f558)
        have f2802 : G.Pos (G.R y) w u := G.gpp (G.c f2794) (G.c g934) (G.c f2643) (G.d f2793) (G.c f2642)
        have f2803 : G.Pos (G.R y) x u := G.gpp (G.c f2795) (G.c g934) (G.c f2644) (G.d f2793) (G.c f2642)
        have f2804 : G.Pos w (G.R y) x := G.gpm (G.d lwx.u0) (G.d f2686) (G.d f2643) f646 (G.c f559)
        exact G.no7 ma (G.memR my) mb mx mw mv mu
          ⟨f2635, f2644, f2643, f2642, g934, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f2759), (G.d f2757), (G.d f2755), (G.d f2753), (G.c f2804), (G.c f2795), f2803, (G.c f2794), f2802, (G.d f2793), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
      · exact h
    have f980 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl g979
    have f981 : G.Pos a (G.R y) (G.R a) := G.gpp g934 (G.d f356) g979 cu.c2 f364
    have f982 : G.Pos (G.R (G.R a)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f980
    have f983 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R a)) := G.gpp f935 (G.d f415) f980 f33 f449
    have f985 : G.Pos (G.R (G.R a)) y a := G.gpp f936 (G.c f534) f982 f389 f739
    have g988 : G.Pos a (G.R u) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR mu) (G.memR (G.memR my)) (Dis.n01 disau) (Dis.n02 disay) (Dis.n12 disuy) with h | h
      · exact h
      · exfalso
        have f2483 : G.Pos (G.R a) y (G.R (G.R u)) := G.rotP rfl (G.cube y).symm rfl h
        have f2497 : G.Pos (G.R (G.R a)) (G.R y) u := G.rotP rfl rfl (G.cube u).symm f2483
        have f2546 : G.Pos (G.R (G.R a)) (G.R y) b := G.gpp f2497 (G.c f30) (G.c f821) (G.d f512) (G.c f322)
        have f2547 : G.Pos (G.R (G.R a)) (G.R y) v := G.gpp f2497 (G.c f324) (G.c f821) (G.d f513) (G.c f322)
        have f2548 : G.Pos (G.R (G.R a)) (G.R y) w := G.gpp f2497 (G.c f279) (G.c f821) (G.d f515) (G.c f322)
        have f2549 : G.Pos (G.R (G.R a)) (G.R y) x := G.gpp f2497 (G.c f260) (G.c f821) (G.d f516) (G.c f322)
        have f2550 : G.Pos u (G.R y) b := G.gpm (G.d cu.c1) (G.d f2497) (G.d g934) f512 f534
        have f2553 : G.Pos u (G.R y) v := G.gpm (G.d luv.u0) (G.d f2497) (G.d g934) f513 f534
        have f2555 : G.Pos u (G.R y) w := G.gpm (G.d luw.u0) (G.d f2497) (G.d g934) f515 f534
        have f2557 : G.Pos u (G.R y) x := G.gpm (G.d lux.u0) (G.d f2497) (G.d g934) f516 f534
        have f2594 : G.Pos b a (G.R y) := G.gpm (G.d f2546) (G.c f939) f533 (G.d f307) (G.c f829)
        have f2600 : G.Pos b v (G.R y) := G.gpq f620 (G.d f2550) (G.d f2546) (G.c ruv.u0) (G.c f512)
        have f2601 : G.Pos b w (G.R y) := G.gpq f622 (G.d f2550) (G.d f2546) (G.c ruw.u0) (G.c f512)
        have f2602 : G.Pos b x (G.R y) := G.gpq f636 (G.d f2550) (G.d f2546) (G.c rux.u0) (G.c f512)
        have f2618 : G.Pos v a (G.R y) := G.gpm (G.d f2547) (G.c f940) (G.c f558) (G.d f313) (G.c f835)
        have f2619 : G.Pos v (G.R y) w := G.gpm (G.d buvw.u0) (G.d f2547) (G.d f2553) f640 (G.c f513)
        have f2620 : G.Pos v (G.R y) x := G.gpm (G.d buvx.u0) (G.d f2547) (G.d f2553) f641 (G.c f513)
        have f2621 : G.Pos w a (G.R y) := G.gpm (G.d f2548) (G.c f941) (G.c f559) (G.d f316) (G.c f836)
        have f2622 : G.Pos w (G.R y) x := G.gpm (G.d buwx.u0) (G.d f2548) (G.d f2555) f646 (G.c f515)
        have f2623 : G.Pos x a (G.R y) := G.gpm (G.d f2549) (G.c f942) (G.c f561) (G.d f319) (G.c f837)
        exact G.no7 ma (G.memR my) mb mx mw mv mu
          ⟨(G.c f2594), (G.c f2623), (G.c f2621), (G.c f2618), g934, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f2602), (G.d f2601), (G.d f2600), (G.c f2550), (G.c f2622), (G.c f2620), (G.c f2557), (G.c f2619), (G.c f2555), (G.c f2553), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    have f989 : G.Pos (G.R a) (G.R (G.R u)) y := G.rotP rfl rfl (G.cube y).symm g988
    have f990 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f356) (G.c f822) (G.d f321) g988 (G.c f371)
    have f991 : G.Pos (G.R u) (G.R (G.R y)) (G.R (G.R a)) := G.gpn (G.c f33) (G.c g988) (G.d f371) (G.d f935) (G.c f356)
    have f993 : G.Pos (G.R u) (G.R (G.R y)) (G.R (G.R u)) := G.gpn (G.c f449) (G.c g988) f569 (G.d f935) (G.c f356)
    have f997 : G.Pos (G.R (G.R a)) u (G.R y) := G.rotP rfl (G.cube u).symm rfl f989
    have f998 : G.Pos (G.R a) (G.R (G.R a)) y := G.gpp (G.d f415) (G.c h820) f321 f989 (G.d f524)
    have f1011 : G.Pos (G.R (G.R a)) a (G.R y) := G.gpp (G.c f534) (G.c f821) (G.c f321) f997 (G.c f322)
    have f1018 : G.Pos (G.R (G.R a)) y b := G.gpp f985 (G.c f30) (G.c f998) (G.c f533) (G.c f321)
    have f1024 : G.Pos a (G.R y) (G.R b) := G.gpp f981 (G.c f370) (G.c f1011) (G.d f23) (G.d f321)
    have g1033 : G.Pos a (G.R y) v := by
      rcases G.gp ma mv (G.memR my) (Dis.n00 disav) (Dis.n01 disay) (Dis.n01 disvy) with h | h
      · exfalso
        have f2202 : G.Pos (G.R a) (G.R v) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f2210 : G.Pos a y v := G.gpn cv.c2 (G.d ta.t0) h h820 f981
        have f2211 : G.Pos v (G.R y) (G.R a) := G.gpn (G.d f846) (G.c h) (G.c cv.c2) (G.d tv.t0) (G.d f2210)
        have f2215 : G.Pos v (G.R y) (G.R b) := G.gpn (G.d f863) (G.c h) (G.c f26) (G.d tv.t0) (G.d f2210)
        have f2229 : G.Pos (G.R a) (G.R (G.R y)) b := G.gpq f2202 (G.d hab.t1) (G.c f78) (G.c f990) f259
        have f2230 : G.Pos (G.R a) (G.R b) (G.R (G.R y)) := G.gpp f35 (G.c f990) f23 f2202 f259
        have f2236 : G.Pos (G.R a) (G.R y) (G.R v) := G.gpn f259 (G.d f302) f2202 (G.d f981) (G.c f990)
        have f2336 : G.Pos (G.R a) (G.R y) (G.R b) := G.gpn f38 f2236 f35 (G.d f2211) (G.c f43)
        have f2355 : G.Pos (G.R b) (G.R (G.R y)) v := G.gpn (G.d f2215) (G.c f2230) (G.c f38) (G.d f305) (G.d f2336)
        have f2356 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R a)) := G.gpn (G.d f844) f2355 f376 (G.d f305) (G.d f2215)
        have f2359 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R u)) := G.gpn f867 f2355 f103 (G.d f305) (G.d f2215)
        have f2411 : G.Pos (G.R (G.R y)) b (G.R b) := G.gpq (G.d f829) (G.d f2230) (G.c f2356) (G.c f2229) (G.c f983)
        have f2417 : G.Pos (G.R b) (G.R (G.R y)) a := G.gpp f2356 (G.c f23) (G.c f2230) (G.d f370) (G.c f24)
        exact G.no7 ma mb (G.memR ma) (G.memR mb) (G.memR (G.memR my)) (G.memR (G.memR ma)) (G.memR (G.memR mu))
          ⟨hab.t1, (G.d f6), f939, (G.d f533), f579, (G.d f23), f990, (G.d f321), (G.c f524), (G.d f2417), (G.c f370), (G.d f520), (G.c f822), f840, (G.d f389), hab.t2, (G.d f2229), (G.d f30), (G.d f168), (G.c f2411), (G.d f31), (G.d f403), (G.c f829), f891, (G.d f634), f2230, f24, f67, f983, f980, (G.d f415), f2356, f2359, (G.d f485), (G.d f855)⟩
      · exact h
    have f1034 : G.Pos (G.R a) (G.R (G.R y)) (G.R v) := G.rotP rfl rfl rfl g1033
    have g1036 : G.Pos a (G.R v) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR mv) (G.memR (G.memR my)) (Dis.n01 disav) (Dis.n02 disay) (Dis.n12 disvy) with h | h
      · exact h
      · exfalso
        have f2080 : G.Pos (G.R a) y (G.R (G.R v)) := G.rotP rfl (G.cube y).symm rfl h
        have f2093 : G.Pos (G.R (G.R a)) (G.R y) v := G.rotP rfl rfl (G.cube v).symm f2080
        have f2134 : G.Pos (G.R (G.R a)) (G.R y) b := G.gpq f1011 (G.c f620) (G.c f533) f2093 (G.d f558)
        have f2135 : G.Pos (G.R (G.R a)) (G.R y) w := G.gpq f1011 (G.d f640) (G.d f559) f2093 (G.d f558)
        have f2136 : G.Pos (G.R (G.R a)) (G.R y) x := G.gpq f1011 (G.d f641) (G.d f561) f2093 (G.d f558)
        have f2137 : G.Pos v (G.R y) b := G.gpm (G.d cv.c1) (G.d f2093) (G.d g1033) (G.d f620) (G.c f558)
        have f2139 : G.Pos v u (G.R y) := G.gpq (G.c f513) (G.d g1033) (G.d f2093) (G.c luv.u0) (G.c f558)
        have f2142 : G.Pos v (G.R y) w := G.gpm (G.d lvw.u0) (G.d f2093) (G.d g1033) f640 (G.c f558)
        have f2144 : G.Pos v (G.R y) x := G.gpm (G.d lvx.u0) (G.d f2093) (G.d g1033) f641 (G.c f558)
        have f2174 : G.Pos b a (G.R y) := G.gpm (G.d f2134) (G.c f939) f533 (G.d f307) (G.c f829)
        have f2179 : G.Pos b u (G.R y) := G.gpm (G.d f2134) (G.c f943) (G.c f512) (G.d f307) (G.c f829)
        have f2181 : G.Pos b w (G.R y) := G.gpq f622 (G.d f2137) (G.d f2134) (G.c rvw.u0) f620
        have f2182 : G.Pos b x (G.R y) := G.gpq f636 (G.d f2137) (G.d f2134) (G.c rvx.u0) f620
        have f2183 : G.Pos (G.R y) w a := G.gpq (G.d f2181) (G.d f1011) (G.d f2174) (G.c f2135) (G.c f2134)
        have f2184 : G.Pos (G.R y) x a := G.gpq (G.d f2182) (G.d f1011) (G.d f2174) (G.c f2136) (G.c f2134)
        have f2187 : G.Pos (G.R y) w u := G.gpq (G.d f2181) (G.d f997) (G.d f2179) (G.c f2135) (G.c f2134)
        have f2188 : G.Pos (G.R y) x u := G.gpq (G.d f2182) (G.d f997) (G.d f2179) (G.c f2136) (G.c f2134)
        have f2197 : G.Pos w (G.R y) x := G.gpm (G.d lwx.u0) (G.d f2135) (G.c f2183) f646 (G.c f559)
        exact G.no7 ma (G.memR my) mb mx mw mv mu
          ⟨(G.c f2174), (G.d f2184), (G.d f2183), g1033, g934, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f2182), (G.d f2181), (G.c f2137), (G.d f2179), (G.c f2197), (G.c f2144), f2188, (G.c f2142), f2187, (G.d f2139), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    have f1037 : G.Pos (G.R a) (G.R (G.R v)) y := G.rotP rfl rfl (G.cube y).symm g1036
    have f1038 : G.Pos (G.R v) (G.R (G.R y)) (G.R (G.R a)) := G.gpn (G.c f37) (G.c g1036) (G.d f372) (G.d f1034) (G.c f259)
    have f1040 : G.Pos (G.R v) (G.R (G.R y)) (G.R (G.R u)) := G.gpn (G.c f61) (G.c g1036) (G.d f525) (G.d f1034) (G.c f259)
    have f1044 : G.Pos (G.R (G.R a)) v (G.R y) := G.rotP rfl (G.cube v).symm rfl f1037
    have g1063 : G.Pos a (G.R y) w := by
      rcases G.gp ma mw (G.memR my) (Dis.n00 disaw) (Dis.n01 disay) (Dis.n01 diswy) with h | h
      · exfalso
        have f1838 : G.Pos (G.R a) (G.R w) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f1844 : G.Pos a y w := G.gpn cw.c2 (G.d ta.t0) h h820 f981
        have f1845 : G.Pos w (G.R y) (G.R a) := G.gpn (G.d f847) (G.c h) (G.c cw.c2) (G.d tw.t0) (G.d f1844)
        have f1849 : G.Pos w (G.R y) (G.R b) := G.gpn (G.d f864) (G.c h) (G.c f27) (G.d tw.t0) (G.d f1844)
        have f1863 : G.Pos (G.R a) (G.R (G.R y)) b := G.gpq f1838 (G.d hab.t1) (G.c f79) (G.c f990) (G.c f281)
        have f1864 : G.Pos (G.R a) (G.R b) (G.R (G.R y)) := G.gpp f45 (G.c f990) f23 f1838 (G.c f281)
        have f1868 : G.Pos (G.R a) (G.R y) (G.R w) := G.gpn (G.c f281) (G.d f302) f1838 (G.d f981) (G.c f990)
        have f1952 : G.Pos (G.R a) (G.R y) (G.R b) := G.gpn f48 f1868 f45 (G.d f1845) (G.c f50)
        have f1969 : G.Pos (G.R b) (G.R (G.R y)) w := G.gpn (G.d f1849) (G.c f1864) (G.c f48) (G.d f305) (G.d f1952)
        have f1970 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R a)) := G.gpn (G.d f844) f1969 f377 (G.d f305) (G.d f1849)
        have f1973 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R u)) := G.gpn f867 f1969 f188 (G.d f305) (G.d f1849)
        have f2021 : G.Pos (G.R (G.R y)) b (G.R b) := G.gpq (G.d f829) (G.d f1864) (G.c f1970) (G.c f1863) (G.c f983)
        have f2028 : G.Pos (G.R b) (G.R (G.R y)) a := G.gpp f1970 (G.c f23) (G.c f1864) (G.d f370) (G.c f24)
        exact G.no7 ma mb (G.memR ma) (G.memR mb) (G.memR (G.memR my)) (G.memR (G.memR ma)) (G.memR (G.memR mu))
          ⟨hab.t1, (G.d f6), f939, (G.d f533), f579, (G.d f23), f990, (G.d f321), (G.c f524), (G.d f2028), (G.c f370), (G.d f520), (G.c f822), f840, (G.d f389), hab.t2, (G.d f1863), (G.d f30), (G.d f168), (G.c f2021), (G.d f31), (G.d f403), (G.c f829), f891, (G.d f634), f1864, f24, f67, f983, f980, (G.d f415), f1970, f1973, (G.d f485), (G.d f855)⟩
      · exact h
    have f1064 : G.Pos (G.R a) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl g1063
    have g1066 : G.Pos a (G.R w) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR mw) (G.memR (G.memR my)) (Dis.n01 disaw) (Dis.n02 disay) (Dis.n12 diswy) with h | h
      · exact h
      · exfalso
        have f1740 : G.Pos (G.R a) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl h
        have f1752 : G.Pos (G.R (G.R a)) (G.R y) w := G.rotP rfl rfl (G.cube w).symm f1740
        have f1785 : G.Pos (G.R (G.R a)) (G.R y) b := G.gpq f1011 (G.c f622) (G.c f533) f1752 (G.d f559)
        have f1786 : G.Pos (G.R (G.R a)) (G.R y) x := G.gpq f1011 (G.d f646) (G.d f561) f1752 (G.d f559)
        have f1787 : G.Pos w (G.R y) b := G.gpm (G.d cw.c1) (G.d f1752) (G.d g1063) (G.d f622) (G.c f559)
        have f1789 : G.Pos w u (G.R y) := G.gpq (G.c f515) (G.d g1063) (G.d f1752) (G.c luw.u0) (G.c f559)
        have f1791 : G.Pos w v (G.R y) := G.gpq (G.c f640) (G.d g1063) (G.d f1752) (G.c lvw.u0) (G.c f559)
        have f1794 : G.Pos w (G.R y) x := G.gpm (G.d lwx.u0) (G.d f1752) (G.d g1063) f646 (G.c f559)
        have f1817 : G.Pos b a (G.R y) := G.gpm (G.d f1785) (G.c f939) f533 (G.d f307) (G.c f829)
        have f1821 : G.Pos b u (G.R y) := G.gpm (G.d f1785) (G.c f943) (G.c f512) (G.d f307) (G.c f829)
        have f1823 : G.Pos b v (G.R y) := G.gpm (G.d f1785) f956 f620 (G.d f307) (G.c f829)
        have f1825 : G.Pos b x (G.R y) := G.gpq f636 (G.d f1787) (G.d f1785) (G.c rwx.u0) f622
        have f1826 : G.Pos (G.R y) x a := G.gpq (G.d f1825) (G.d f1011) (G.d f1817) (G.c f1786) (G.c f1785)
        have f1828 : G.Pos (G.R y) x u := G.gpq (G.d f1825) (G.d f997) (G.d f1821) (G.c f1786) (G.c f1785)
        have f1830 : G.Pos (G.R y) x v := G.gpq (G.d f1825) (G.d f1044) (G.d f1823) (G.c f1786) (G.c f1785)
        have f1835 : G.Pos u (G.R y) v := G.gpq (G.d g934) buvw.u0 (G.d luv.u0) (G.c f1789) (G.d luw.u0)
        exact G.no7 ma (G.memR my) mb mx mw mv mu
          ⟨(G.c f1817), (G.d f1826), g1063, g1033, g934, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f1825), (G.c f1787), (G.d f1823), (G.d f1821), (G.c f1794), f1830, f1828, (G.d f1791), (G.d f1789), (G.c f1835), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    have f1068 : G.Pos (G.R w) (G.R (G.R y)) (G.R (G.R a)) := G.gpn (G.c f47) (G.c g1066) (G.d f373) (G.d f1064) (G.d f281)
    have f1070 : G.Pos (G.R w) (G.R (G.R y)) (G.R (G.R u)) := G.gpn (G.c f163) (G.c g1066) (G.d f526) (G.d f1064) (G.d f281)
    have g1093 : G.Pos a (G.R y) x := by
      rcases G.gp ma mx (G.memR my) (Dis.n00 disax) (Dis.n01 disay) (Dis.n01 disxy) with h | h
      · exfalso
        have f1543 : G.Pos (G.R a) (G.R x) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f1547 : G.Pos a y x := G.gpn cx.c2 (G.d ta.t0) h h820 f981
        have f1548 : G.Pos x (G.R y) (G.R a) := G.gpn (G.d f848) (G.c h) (G.c cx.c2) (G.d tx.t0) (G.d f1547)
        have f1552 : G.Pos x (G.R y) (G.R b) := G.gpn (G.d f865) (G.c h) (G.c f28) (G.d tx.t0) (G.d f1547)
        have f1566 : G.Pos (G.R a) (G.R (G.R y)) b := G.gpq f1543 (G.d hab.t1) (G.c f81) (G.c f990) (G.c f282)
        have f1567 : G.Pos (G.R a) (G.R b) (G.R (G.R y)) := G.gpp f52 (G.c f990) f23 f1543 (G.c f282)
        have f1569 : G.Pos (G.R a) (G.R y) (G.R x) := G.gpn (G.c f282) (G.d f302) f1543 (G.d f981) (G.c f990)
        have f1636 : G.Pos (G.R a) (G.R y) (G.R b) := G.gpn f55 f1569 f52 (G.d f1548) (G.c f57)
        have f1651 : G.Pos (G.R b) (G.R (G.R y)) x := G.gpn (G.d f1552) (G.c f1567) (G.c f55) (G.d f305) (G.d f1636)
        have f1652 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R a)) := G.gpn (G.d f844) f1651 f378 (G.d f305) (G.d f1552)
        have f1655 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R u)) := G.gpn f867 f1651 f224 (G.d f305) (G.d f1552)
        have f1696 : G.Pos (G.R (G.R y)) b (G.R b) := G.gpq (G.d f829) (G.d f1567) (G.c f1652) (G.c f1566) (G.c f983)
        have f1700 : G.Pos (G.R b) (G.R (G.R y)) a := G.gpp f1652 (G.c f23) (G.c f1567) (G.d f370) (G.c f24)
        exact G.no7 ma mb (G.memR ma) (G.memR mb) (G.memR (G.memR my)) (G.memR (G.memR ma)) (G.memR (G.memR mu))
          ⟨hab.t1, (G.d f6), f939, (G.d f533), f579, (G.d f23), f990, (G.d f321), (G.c f524), (G.d f1700), (G.c f370), (G.d f520), (G.c f822), f840, (G.d f389), hab.t2, (G.d f1566), (G.d f30), (G.d f168), (G.c f1696), (G.d f31), (G.d f403), (G.c f829), f891, (G.d f634), f1567, f24, f67, f983, f980, (G.d f415), f1652, f1655, (G.d f485), (G.d f855)⟩
      · exact h
    have f1094 : G.Pos (G.R a) (G.R (G.R y)) (G.R x) := G.rotP rfl rfl rfl g1093
    have g1096 : G.Pos a (G.R x) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR mx) (G.memR (G.memR my)) (Dis.n01 disax) (Dis.n02 disay) (Dis.n12 disxy) with h | h
      · exact h
      · exfalso
        have f1469 : G.Pos (G.R a) y (G.R (G.R x)) := G.rotP rfl (G.cube y).symm rfl h
        have f1480 : G.Pos (G.R (G.R a)) (G.R y) x := G.rotP rfl rfl (G.cube x).symm f1469
        have f1505 : G.Pos (G.R (G.R a)) (G.R y) b := G.gpq f1011 (G.c f636) (G.c f533) f1480 (G.d f561)
        have f1506 : G.Pos x (G.R y) b := G.gpm (G.d cx.c1) (G.d f1480) (G.d g1093) (G.d f636) (G.c f561)
        have f1508 : G.Pos x u (G.R y) := G.gpq (G.c f516) (G.d g1093) (G.d f1480) (G.c lux.u0) (G.c f561)
        have f1510 : G.Pos x v (G.R y) := G.gpq (G.c f641) (G.d g1093) (G.d f1480) (G.c lvx.u0) (G.c f561)
        have f1512 : G.Pos x w (G.R y) := G.gpq (G.c f646) (G.d g1093) (G.d f1480) (G.c lwx.u0) (G.c f561)
        have f1529 : G.Pos b a (G.R y) := G.gpm (G.d f1505) (G.c f939) f533 (G.d f307) (G.c f829)
        have f1532 : G.Pos b u (G.R y) := G.gpm (G.d f1505) (G.c f943) (G.c f512) (G.d f307) (G.c f829)
        have f1534 : G.Pos b v (G.R y) := G.gpm (G.d f1505) f956 f620 (G.d f307) (G.c f829)
        have f1536 : G.Pos b w (G.R y) := G.gpm (G.d f1505) f957 f622 (G.d f307) (G.c f829)
        have f1539 : G.Pos u (G.R y) v := G.gpq (G.d g934) buvx.u0 (G.d luv.u0) (G.c f1508) (G.d lux.u0)
        have f1540 : G.Pos u (G.R y) w := G.gpq (G.d g934) buwx.u0 (G.d luw.u0) (G.c f1508) (G.d lux.u0)
        have f1541 : G.Pos v (G.R y) w := G.gpq (G.d g1033) bvwx.u0 (G.d lvw.u0) (G.c f1510) (G.d lvx.u0)
        exact G.no7 ma (G.memR my) mb mx mw mv mu
          ⟨(G.c f1529), g1093, g1063, g1033, g934, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.c f1506), (G.d f1536), (G.d f1534), (G.d f1532), (G.d f1512), (G.d f1510), (G.d f1508), (G.c f1541), (G.c f1540), (G.c f1539), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    have f1098 : G.Pos (G.R x) (G.R (G.R y)) (G.R (G.R a)) := G.gpn (G.c f54) (G.c g1096) (G.d f374) (G.d f1094) (G.d f282)
    have f1100 : G.Pos (G.R x) (G.R (G.R y)) (G.R (G.R u)) := G.gpn (G.c f169) (G.c g1096) (G.d f527) (G.d f1094) (G.d f282)
    have g1123 : G.Pos b (G.R y) (G.R b) := by
      rcases G.gp mb (G.memR mb) (G.memR my) (rne01 nb) (Dis.n01 disby) (Dis.n11 disby) with h | h
      · exfalso
        have f1369 : G.Pos b (G.R (G.R a)) (G.R y) := G.gpq (G.d f31) (G.d tb.t0) h (G.d f1018) g856
        have f1370 : G.Pos b (G.R (G.R y)) (G.R b) := G.gpn h (G.c f829) (G.d f31) (G.d f307) f1369
        have f1373 : G.Pos b u (G.R y) := G.gpm h (G.c f943) f395 (G.d f307) f1370
        have f1375 : G.Pos b v (G.R y) := G.gpm h f956 f396 (G.d f307) f1370
        have f1377 : G.Pos b w (G.R y) := G.gpm h f957 f398 (G.d f307) f1370
        have f1379 : G.Pos b x (G.R y) := G.gpm h g931 f400 (G.d f307) f1370
        have f1386 : G.Pos (G.R y) b a := G.gpp (G.d h) (G.c ta.t0) (G.c tb.t0) (G.c f1024) (G.c tb.t1)
        have f1424 : G.Pos u (G.R y) v := G.gpq (G.d g934) ruv.u0 (G.d luv.u0) (G.c f1373) (G.d cu.c1)
        have f1425 : G.Pos u (G.R y) w := G.gpq (G.d g934) ruw.u0 (G.d luw.u0) (G.c f1373) (G.d cu.c1)
        have f1426 : G.Pos u (G.R y) x := G.gpq (G.d g934) rux.u0 (G.d lux.u0) (G.c f1373) (G.d cu.c1)
        have f1430 : G.Pos v (G.R y) w := G.gpq (G.d g1033) rvw.u0 (G.d lvw.u0) (G.c f1375) (G.d cv.c1)
        have f1431 : G.Pos v (G.R y) x := G.gpq (G.d g1033) rvx.u0 (G.d lvx.u0) (G.c f1375) (G.d cv.c1)
        have f1435 : G.Pos w (G.R y) x := G.gpq (G.d g1063) rwx.u0 (G.d lwx.u0) (G.c f1377) (G.d cw.c1)
        exact G.no7 ma (G.memR my) mb mx mw mv mu
          ⟨(G.d f1386), g1093, g1063, g1033, g934, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f1379), (G.d f1377), (G.d f1375), (G.d f1373), (G.c f1435), (G.c f1431), (G.c f1426), (G.c f1430), (G.c f1425), (G.c f1424), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
      · exact h
    have f1124 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl g1123
    have f1125 : G.Pos b (G.R y) (G.R a) := G.gpn (G.d f839) g1123 hab.t2 (G.d tb.t0) g856
    have f1132 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R a)) := G.gpn (G.d f844) f1124 f29 (G.d f305) f857
    have f1133 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R u)) := G.gpn f867 f1124 (G.c f393) (G.d f305) f857
    have g1144 : G.Pos b (G.R b) (G.R (G.R y)) := by
      rcases G.gp mb (G.memR mb) (G.memR (G.memR my)) (rne01 nb) (Dis.n02 disby) (Dis.n12 disby) with h | h
      · exact h
      · exfalso
        have f1330 : G.Pos (G.R b) y (G.R (G.R b)) := G.rotP rfl (G.cube y).symm rfl h
        have f1337 : G.Pos (G.R (G.R b)) (G.R y) b := G.rotP rfl rfl (G.cube b).symm f1330
        have f1350 : G.Pos b a (G.R y) := G.gpm (G.d f1337) (G.c hab.t1) (G.d f382) f1125 f410
        have f1351 : G.Pos b u (G.R y) := G.gpq cu.c3 f1350 (G.d f1337) (G.c cu.c1) (G.d f382)
        have f1352 : G.Pos b v (G.R y) := G.gpq cv.c3 f1350 (G.d f1337) (G.c cv.c1) (G.d f382)
        have f1353 : G.Pos b w (G.R y) := G.gpq cw.c3 f1350 (G.d f1337) (G.c cw.c1) (G.d f382)
        have f1354 : G.Pos b x (G.R y) := G.gpq cx.c3 f1350 (G.d f1337) (G.c cx.c1) (G.d f382)
        have f1362 : G.Pos u (G.R y) v := G.gpq (G.d g934) ruv.u0 (G.d luv.u0) (G.c f1351) (G.d cu.c1)
        have f1363 : G.Pos u (G.R y) w := G.gpq (G.d g934) ruw.u0 (G.d luw.u0) (G.c f1351) (G.d cu.c1)
        have f1364 : G.Pos u (G.R y) x := G.gpq (G.d g934) rux.u0 (G.d lux.u0) (G.c f1351) (G.d cu.c1)
        have f1365 : G.Pos v (G.R y) w := G.gpq (G.d g1033) rvw.u0 (G.d lvw.u0) (G.c f1352) (G.d cv.c1)
        have f1366 : G.Pos v (G.R y) x := G.gpq (G.d g1033) rvx.u0 (G.d lvx.u0) (G.c f1352) (G.d cv.c1)
        have f1367 : G.Pos w (G.R y) x := G.gpq (G.d g1063) rwx.u0 (G.d lwx.u0) (G.c f1353) (G.d cw.c1)
        exact G.no7 ma (G.memR my) mb mx mw mv mu
          ⟨(G.c f1350), g1093, g1063, g1033, g934, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f1354), (G.d f1353), (G.d f1352), (G.d f1351), (G.c f1367), (G.c f1366), (G.c f1364), (G.c f1365), (G.c f1363), (G.c f1362), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    have f1147 : G.Pos b (G.R u) (G.R (G.R y)) := G.gpp (G.c f34) (G.c f939) f72 g1144 f6
    have f1148 : G.Pos b (G.R v) (G.R (G.R y)) := G.gpp (G.c f44) (G.c f939) f73 g1144 f6
    have f1149 : G.Pos b (G.R w) (G.R (G.R y)) := G.gpp (G.c f51) (G.c f939) f74 g1144 f6
    have f1150 : G.Pos b (G.R x) (G.R (G.R y)) := G.gpp (G.c f58) (G.c f939) f76 g1144 f6
    have f1151 : G.Pos (G.R b) (G.R (G.R y)) a := G.gpp f1132 (G.c f6) (G.c g1144) (G.d f370) f31
    have g1240 : G.Pos b u (G.R y) := by
      rcases G.gp mb mu (G.memR my) (Dis.n00 disbu) (Dis.n01 disby) (Dis.n01 disuy) with h | h
      · exact h
      · exfalso
        have f1307 : G.Pos (G.R b) (G.R (G.R y)) (G.R u) := G.rotP rfl rfl rfl h
        exact G.no7 ma mb (G.memR mu) (G.memR mb) (G.memR (G.memR my)) (G.memR (G.memR ma)) (G.memR (G.memR mu))
          ⟨(G.d f72), (G.d f6), f939, (G.d f533), f579, f334, g988, (G.c f371), (G.d f569), (G.d f1151), (G.c f370), (G.d f520), (G.c f822), f840, (G.d f389), (G.c f34), f1147, f97, (G.d f129), g1144, (G.d f31), (G.d f403), (G.c f829), f891, (G.d f634), (G.d f1307), f98, f130, f991, f993, (G.d f417), f1132, f1133, (G.d f485), (G.d f855)⟩
    have f1242 : G.Pos b a (G.R y) := G.gpm g1240 (G.c hab.t1) (G.c cu.c1) f1125 (G.d f39)
    have f1243 : G.Pos u (G.R y) v := G.gpq (G.d g934) ruv.u0 (G.d luv.u0) (G.c g1240) (G.d cu.c1)
    have f1244 : G.Pos u (G.R y) w := G.gpq (G.d g934) ruw.u0 (G.d luw.u0) (G.c g1240) (G.d cu.c1)
    have f1245 : G.Pos u (G.R y) x := G.gpq (G.d g934) rux.u0 (G.d lux.u0) (G.c g1240) (G.d cu.c1)
    have g1255 : G.Pos b v (G.R y) := by
      rcases G.gp mb mv (G.memR my) (Dis.n00 disbv) (Dis.n01 disby) (Dis.n01 disvy) with h | h
      · exact h
      · exfalso
        have f1290 : G.Pos (G.R b) (G.R (G.R y)) (G.R v) := G.rotP rfl rfl rfl h
        exact G.no7 ma mb (G.memR mv) (G.memR mb) (G.memR (G.memR my)) (G.memR (G.memR ma)) (G.memR (G.memR mu))
          ⟨(G.d f73), (G.d f6), f939, (G.d f533), f579, (G.d f262), g1036, (G.c f372), (G.c f525), (G.d f1151), (G.c f370), (G.d f520), (G.c f822), f840, (G.d f389), (G.c f44), f1148, (G.d f87), (G.d f112), g1144, (G.d f31), (G.d f403), (G.c f829), f891, (G.d f634), (G.d f1290), f100, (G.d f71), f1038, f1040, f62, f1132, f1133, (G.d f485), (G.d f855)⟩
    have f1257 : G.Pos v (G.R y) w := G.gpq (G.d g1033) rvw.u0 (G.d lvw.u0) (G.c g1255) (G.d cv.c1)
    have f1258 : G.Pos v (G.R y) x := G.gpq (G.d g1033) rvx.u0 (G.d lvx.u0) (G.c g1255) (G.d cv.c1)
    have g1264 : G.Pos b w (G.R y) := by
      rcases G.gp mb mw (G.memR my) (Dis.n00 disbw) (Dis.n01 disby) (Dis.n01 diswy) with h | h
      · exact h
      · exfalso
        have f1279 : G.Pos (G.R b) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl h
        exact G.no7 ma mb (G.memR mw) (G.memR mb) (G.memR (G.memR my)) (G.memR (G.memR ma)) (G.memR (G.memR mu))
          ⟨(G.d f74), (G.d f6), f939, (G.d f533), f579, f283, g1066, (G.c f373), (G.c f526), (G.d f1151), (G.c f370), (G.d f520), (G.c f822), f840, (G.d f389), (G.c f51), f1149, (G.d f175), (G.d f187), g1144, (G.d f31), (G.d f403), (G.c f829), f891, (G.d f634), (G.d f1279), f185, (G.d f173), f1068, f1070, f165, f1132, f1133, (G.d f485), (G.d f855)⟩
    have f1266 : G.Pos w (G.R y) x := G.gpq (G.d g1063) rwx.u0 (G.d lwx.u0) (G.c g1264) (G.d cw.c1)
    rcases G.gp mb mx (G.memR my) (Dis.n00 disbx) (Dis.n01 disby) (Dis.n01 disxy) with h | h
    · exact G.no7 ma (G.memR my) mb mx mw mv mu
        ⟨(G.c f1242), g1093, g1063, g1033, g934, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d h), (G.d g1264), (G.d g1255), (G.d g1240), (G.c f1266), (G.c f1258), (G.c f1245), (G.c f1257), (G.c f1244), (G.c f1243), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    · have f1277 : G.Pos (G.R b) (G.R (G.R y)) (G.R x) := G.rotP rfl rfl rfl h
      exact G.no7 ma mb (G.memR mx) (G.memR mb) (G.memR (G.memR my)) (G.memR (G.memR ma)) (G.memR (G.memR mu))
        ⟨(G.d f76), (G.d f6), f939, (G.d f533), f579, (G.d f272), g1096, (G.c f374), (G.c f527), (G.d f1151), (G.c f370), (G.d f520), (G.c f822), f840, (G.d f389), (G.c f58), f1150, (G.d f213), (G.d f223), g1144, (G.d f31), (G.d f403), (G.c f829), f891, (G.d f634), (G.d f1277), f221, (G.d f211), f1098, f1100, f208, f1132, f1133, (G.d f485), (G.d f855)⟩
  · have h4640 := h
    have f4641 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl h4640
    have f4642 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f4641
    have g4643 : G.Pos a (G.R a) (G.R y) := by
      rcases G.gp ma (G.memR ma) (G.memR my) (rne01 na) (Dis.n01 disay) (Dis.n11 disay) with h | h
      · exact h
      · exfalso
        have f6173 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl h
        have f6175 : G.Pos (G.R a) b (G.R y) := G.gpm (G.d h) f30 (G.d hab.t1) f4641 f321
        have f6177 : G.Pos (G.R a) u (G.R y) := G.gpm (G.d h) f322 (G.d cu.c2) f4641 f321
        have f6179 : G.Pos (G.R a) v (G.R y) := G.gpm (G.d h) f324 (G.d cv.c2) f4641 f321
        have f6181 : G.Pos (G.R a) w (G.R y) := G.gpm (G.d h) f279 (G.d cw.c2) f4641 f321
        have f6185 : G.Pos (G.R y) (G.R (G.R a)) a := G.gpp (G.c f4641) (G.c ta.t0) (G.c ta.t2) (G.c h) (G.c ta.t1)
        have f6191 : G.Pos (G.R (G.R a)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f6173
        have f6222 : G.Pos (G.R y) (G.R (G.R a)) b := G.gpp (G.c f4641) (G.c tb.t0) (G.c ta.t2) (G.d f6175) (G.c ta.t1)
        have f6252 : G.Pos (G.R y) (G.R (G.R a)) u := G.gpp (G.c f4641) (G.c tu.t0) (G.c ta.t2) (G.d f6177) (G.c ta.t1)
        have f6256 : G.Pos (G.R y) (G.R (G.R a)) v := G.gpp (G.c f4641) (G.c tv.t0) (G.c ta.t2) (G.d f6179) (G.c ta.t1)
        have f6259 : G.Pos (G.R y) (G.R (G.R a)) w := G.gpp (G.c f4641) (G.c tw.t0) (G.c ta.t2) (G.d f6181) (G.c ta.t1)
        have f6263 : G.Pos (G.R (G.R a)) y b := G.gpp f6191 (G.c f6222) (G.d ta.t2) (G.c f533) (G.c f6185)
        have f6264 : G.Pos (G.R (G.R a)) y u := G.gpp f6191 (G.c f6252) (G.d ta.t2) (G.c f534) (G.c f6185)
        have f6265 : G.Pos (G.R (G.R a)) y v := G.gpp f6191 (G.c f6256) (G.d ta.t2) (G.d f558) (G.c f6185)
        have f6266 : G.Pos (G.R (G.R a)) y w := G.gpp f6191 (G.c f6259) (G.d ta.t2) (G.d f559) (G.c f6185)
        have f6269 : G.Pos a y b := G.gpn (G.d f533) h4640 hab.t1 (G.d f6191) (G.d f321)
        have f6271 : G.Pos a y u := G.gpn (G.d f534) h4640 cu.c2 (G.d f6191) (G.d f321)
        have f6273 : G.Pos a y v := G.gpn f558 h4640 cv.c2 (G.d f6191) (G.d f321)
        have f6275 : G.Pos a y w := G.gpn f559 h4640 cw.c2 (G.d f6191) (G.d f321)
        have f6277 : G.Pos a y x := G.gpn f561 h4640 cx.c2 (G.d f6191) (G.d f321)
        have f6339 : G.Pos b u y := G.gpq (G.c f512) (G.d f6269) (G.d f6263) (G.c cu.c1) f533
        have f6340 : G.Pos b v y := G.gpq f620 (G.d f6269) (G.d f6263) (G.c cv.c1) f533
        have f6341 : G.Pos b w y := G.gpq f622 (G.d f6269) (G.d f6263) (G.c cw.c1) f533
        have f6342 : G.Pos b x y := G.gpq f636 (G.d f6269) (G.d f6263) (G.c cx.c1) f533
        have f6343 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f6264) (G.d f6271) f513 f534
        have f6344 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f6264) (G.d f6271) f515 f534
        have f6345 : G.Pos u y x := G.gpm (G.d lux.u0) (G.d f6264) (G.d f6271) f516 f534
        have f6346 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f6265) (G.d f6273) f640 (G.c f558)
        have f6347 : G.Pos v y x := G.gpm (G.d lvx.u0) (G.d f6265) (G.d f6273) f641 (G.c f558)
        have f6348 : G.Pos w y x := G.gpm (G.d lwx.u0) (G.d f6266) (G.d f6275) f646 (G.c f559)
        exact G.no7 ma my mb mx mw mv mu
          ⟨f6269, f6277, f6275, f6273, f6271, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f6342), (G.d f6341), (G.d f6340), (G.d f6339), (G.c f6348), (G.c f6347), (G.c f6345), (G.c f6346), (G.c f6344), (G.c f6343), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    have f4644 : G.Pos (G.R a) (G.R (G.R a)) (G.R (G.R y)) := G.rotP rfl rfl rfl g4643
    have f4646 : G.Pos (G.R a) (G.R y) (G.R (G.R u)) := G.gpp f4641 (G.d f524) (G.c g4643) (G.d f415) f321
    have f4651 : G.Pos (G.R (G.R a)) a y := G.rotP rfl (G.cube a).symm (G.cube y).symm f4644
    have f4652 : G.Pos (G.R (G.R a)) (G.R (G.R y)) b := G.gpp f4642 (G.c f30) (G.c f4644) (G.c f533) (G.c f321)
    have f4653 : G.Pos (G.R (G.R a)) (G.R (G.R y)) u := G.gpp f4642 (G.c f322) (G.c f4644) (G.c f534) (G.c f321)
    have f4654 : G.Pos (G.R (G.R a)) (G.R (G.R y)) v := G.gpp f4642 (G.c f324) (G.c f4644) (G.d f558) (G.c f321)
    have f4655 : G.Pos (G.R (G.R a)) (G.R (G.R y)) w := G.gpp f4642 (G.c f279) (G.c f4644) (G.d f559) (G.c f321)
    have f4658 : G.Pos a y (G.R b) := G.gpp h4640 (G.c f370) (G.c f4651) (G.d f23) (G.d f321)
    have f4659 : G.Pos a y (G.R u) := G.gpp h4640 (G.c f371) (G.c f4651) (G.d f356) (G.d f321)
    have f4660 : G.Pos a y (G.R v) := G.gpp h4640 (G.c f372) (G.c f4651) (G.d f259) (G.d f321)
    have f4661 : G.Pos a y (G.R w) := G.gpp h4640 (G.c f373) (G.c f4651) f281 (G.d f321)
    have f4662 : G.Pos a y (G.R x) := G.gpp h4640 (G.c f374) (G.c f4651) f282 (G.d f321)
    have g4664 : G.Pos a (G.R a) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR ma) (G.memR (G.memR my)) (rne01 na) (Dis.n02 disay) (Dis.n12 disay) with h | h
      · exact h
      · exfalso
        have f6019 : G.Pos a (G.R (G.R y)) b := G.gpn (G.d f533) h hab.t1 (G.d f4642) (G.d f321)
        have f6021 : G.Pos a (G.R (G.R y)) u := G.gpn (G.d f534) h cu.c2 (G.d f4642) (G.d f321)
        have f6023 : G.Pos a (G.R (G.R y)) v := G.gpn f558 h cv.c2 (G.d f4642) (G.d f321)
        have f6025 : G.Pos a (G.R (G.R y)) w := G.gpn f559 h cw.c2 (G.d f4642) (G.d f321)
        have f6027 : G.Pos a (G.R (G.R y)) x := G.gpn f561 h cx.c2 (G.d f4642) (G.d f321)
        have f6053 : G.Pos b u (G.R (G.R y)) := G.gpq (G.c f512) (G.d f6019) (G.d f4652) (G.c cu.c1) f533
        have f6055 : G.Pos b v (G.R (G.R y)) := G.gpq f620 (G.d f6019) (G.d f4652) (G.c cv.c1) f533
        have f6057 : G.Pos b w (G.R (G.R y)) := G.gpq f622 (G.d f6019) (G.d f4652) (G.c cw.c1) f533
        have f6059 : G.Pos b x (G.R (G.R y)) := G.gpq f636 (G.d f6019) (G.d f4652) (G.c cx.c1) f533
        have f6081 : G.Pos u (G.R (G.R y)) v := G.gpm (G.d luv.u0) (G.d f4653) (G.d f6021) f513 f534
        have f6082 : G.Pos u (G.R (G.R y)) w := G.gpm (G.d luw.u0) (G.d f4653) (G.d f6021) f515 f534
        have f6083 : G.Pos u (G.R (G.R y)) x := G.gpm (G.d lux.u0) (G.d f4653) (G.d f6021) f516 f534
        have f6084 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d lvw.u0) (G.d f4654) (G.d f6023) f640 (G.c f558)
        have f6085 : G.Pos v (G.R (G.R y)) x := G.gpm (G.d lvx.u0) (G.d f4654) (G.d f6023) f641 (G.c f558)
        have f6086 : G.Pos w (G.R (G.R y)) x := G.gpm (G.d lwx.u0) (G.d f4655) (G.d f6025) f646 (G.c f559)
        exact G.no7 ma (G.memR (G.memR my)) mb mx mw mv mu
          ⟨f6019, f6027, f6025, f6023, f6021, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f6059), (G.d f6057), (G.d f6055), (G.d f6053), (G.c f6086), (G.c f6085), (G.c f6083), (G.c f6084), (G.c f6082), (G.c f6081), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    have f4665 : G.Pos (G.R a) (G.R (G.R a)) y := G.rotP rfl rfl (G.cube y).symm g4664
    have f4672 : G.Pos (G.R a) (G.R (G.R y)) b := G.gpq f4644 (G.d hab.t1) f30 (G.c g4664) f321
    have f4674 : G.Pos (G.R a) (G.R (G.R y)) u := G.gpq f4644 (G.d cu.c2) f322 (G.c g4664) f321
    have f4676 : G.Pos (G.R a) (G.R (G.R y)) v := G.gpq f4644 (G.d cv.c2) f324 (G.c g4664) f321
    have f4678 : G.Pos (G.R a) (G.R (G.R y)) w := G.gpq f4644 (G.d cw.c2) f279 (G.c g4664) f321
    have f4682 : G.Pos (G.R (G.R a)) a (G.R y) := G.rotP rfl (G.cube a).symm rfl f4665
    have f4683 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpq (G.d f359) (G.d h4640) f4665 (G.c f630) f321
    have f4684 : G.Pos (G.R a) (G.R (G.R u)) y := G.gpq (G.d f415) (G.d h4640) f4665 (G.d f524) f321
    have f4689 : G.Pos (G.R (G.R a)) y (G.R b) := G.gpq f4651 (G.d f24) f370 (G.c f4665) (G.c f321)
    have f4691 : G.Pos (G.R (G.R a)) y (G.R u) := G.gpq f4651 (G.d f33) f371 (G.c f4665) (G.c f321)
    have f4692 : G.Pos (G.R (G.R a)) (G.R (G.R u)) y := G.gpp f389 (G.c f4665) f415 f4651 (G.c f321)
    have f4693 : G.Pos (G.R (G.R a)) y (G.R v) := G.gpq f4651 (G.d f37) f372 (G.c f4665) (G.c f321)
    have f4695 : G.Pos (G.R (G.R a)) y (G.R w) := G.gpq f4651 (G.d f47) f373 (G.c f4665) (G.c f321)
    have f4697 : G.Pos (G.R (G.R a)) y (G.R x) := G.gpq f4651 (G.d f54) f374 (G.c f4665) (G.c f321)
    have f4734 : G.Pos a b (G.R y) := G.gpp hab.t1 (G.c f4682) (G.d f533) g4643 (G.d f321)
    have f4737 : G.Pos a (G.R y) (G.R (G.R u)) := G.gpq g4643 (G.d f389) (G.c f524) (G.c f4682) (G.d f321)
    have f4744 : G.Pos (G.R (G.R a)) b (G.R y) := G.gpq (G.c f533) (G.d f4641) f4682 (G.c f30) (G.c f321)
    have f4759 : G.Pos (G.R (G.R u)) y (G.R b) := G.gpp (G.c f4684) (G.c f485) (G.c f4692) (G.d f67) (G.c f415)
    have f4760 : G.Pos (G.R (G.R u)) y (G.R u) := G.gpp (G.c f4684) (G.c f417) (G.c f4692) (G.d f449) (G.c f415)
    have f4761 : G.Pos (G.R (G.R u)) y (G.R v) := G.gpp (G.c f4684) (G.d f62) (G.c f4692) (G.d f61) (G.c f415)
    have f4763 : G.Pos (G.R (G.R u)) y (G.R w) := G.gpp (G.c f4684) (G.d f165) (G.c f4692) (G.d f163) (G.c f415)
    have f4765 : G.Pos (G.R (G.R u)) y (G.R x) := G.gpp (G.c f4684) (G.d f208) (G.c f4692) (G.d f169) (G.c f415)
    have f4786 : G.Pos b (G.R y) u := G.gpp (G.c f4744) (G.c cu.c1) (G.c f4734) (G.c f512) f533
    have f4787 : G.Pos b (G.R y) (G.R (G.R u)) := G.gpp (G.c f4744) (G.c f579) (G.c f4734) (G.d f634) f533
    have f4788 : G.Pos b (G.R y) v := G.gpp (G.c f4744) (G.c cv.c1) (G.c f4734) f620 f533
    have f4790 : G.Pos b (G.R y) w := G.gpp (G.c f4744) (G.c cw.c1) (G.c f4734) f622 f533
    have f4792 : G.Pos b (G.R y) x := G.gpp (G.c f4744) (G.c cx.c1) (G.c f4734) f636 f533
    have g4820 : G.Pos a (G.R b) (G.R y) := by
      rcases G.gp ma (G.memR mb) (G.memR my) (Dis.n01 disab) (Dis.n01 disay) (Dis.n11 disby) with h | h
      · exact h
      · exfalso
        have f5953 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl h
        have f5964 : G.Pos (G.R (G.R a)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f5953
        have f5986 : G.Pos b a y := G.gpm (G.d f5964) (G.c f4734) f533 (G.d tb.t0) (G.c f4744)
        have f5988 : G.Pos b u y := G.gpm (G.d f5964) f4786 (G.c f512) (G.d tb.t0) (G.c f4744)
        have f5990 : G.Pos b v y := G.gpm (G.d f5964) f4788 f620 (G.d tb.t0) (G.c f4744)
        have f5992 : G.Pos b w y := G.gpm (G.d f5964) f4790 f622 (G.d tb.t0) (G.c f4744)
        have f5994 : G.Pos b x y := G.gpm (G.d f5964) f4792 f636 (G.d tb.t0) (G.c f4744)
        have f6007 : G.Pos a y u := G.gpp (G.c f5986) cu.c2 h4640 cu.c1 hab.t1
        have f6008 : G.Pos a y v := G.gpp (G.c f5986) cv.c2 h4640 cv.c1 hab.t1
        have f6009 : G.Pos a y w := G.gpp (G.c f5986) cw.c2 h4640 cw.c1 hab.t1
        have f6010 : G.Pos a y x := G.gpp (G.c f5986) cx.c2 h4640 cx.c1 hab.t1
        have f6012 : G.Pos u y v := G.gpq (G.d f6007) ruv.u0 (G.d luv.u0) (G.c f5988) (G.d cu.c1)
        have f6013 : G.Pos u y w := G.gpq (G.d f6007) ruw.u0 (G.d luw.u0) (G.c f5988) (G.d cu.c1)
        have f6014 : G.Pos u y x := G.gpq (G.d f6007) rux.u0 (G.d lux.u0) (G.c f5988) (G.d cu.c1)
        have f6015 : G.Pos v y w := G.gpq (G.d f6008) rvw.u0 (G.d lvw.u0) (G.c f5990) (G.d cv.c1)
        have f6016 : G.Pos v y x := G.gpq (G.d f6008) rvx.u0 (G.d lvx.u0) (G.c f5990) (G.d cv.c1)
        have f6017 : G.Pos w y x := G.gpq (G.d f6009) rwx.u0 (G.d lwx.u0) (G.c f5992) (G.d cw.c1)
        exact G.no7 ma my mb mx mw mv mu
          ⟨(G.c f5986), f6010, f6009, f6008, f6007, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f5994), (G.d f5992), (G.d f5990), (G.d f5988), (G.c f6017), (G.c f6016), (G.c f6014), (G.c f6015), (G.c f6013), (G.c f6012), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    have f4821 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.rotP rfl rfl rfl g4820
    have f4822 : G.Pos a (G.R u) (G.R y) := G.gpq (G.d f356) g4820 g4643 f334 (G.d f23)
    have f4823 : G.Pos a (G.R v) (G.R y) := G.gpq (G.d f259) g4820 g4643 (G.d f262) (G.d f23)
    have f4824 : G.Pos a (G.R w) (G.R y) := G.gpq f281 g4820 g4643 f283 (G.d f23)
    have f4825 : G.Pos a (G.R x) (G.R y) := G.gpq f282 g4820 g4643 (G.d f272) (G.d f23)
    have f4826 : G.Pos (G.R b) (G.R y) (G.R (G.R a)) := G.gpn (G.d f4689) (G.c g4820) (G.d f370) (G.d tb.t1) (G.d f4658)
    have f4828 : G.Pos (G.R b) (G.R y) (G.R (G.R u)) := G.gpn (G.d f4759) (G.c g4820) f520 (G.d tb.t1) (G.d f4658)
    have f4832 : G.Pos (G.R (G.R a)) b y := G.rotP rfl (G.cube b).symm (G.cube y).symm f4821
    have f4843 : G.Pos (G.R u) (G.R y) (G.R (G.R a)) := G.gpn (G.d f4691) (G.c f4822) (G.d f371) (G.d tu.t1) (G.d f4659)
    have f4845 : G.Pos (G.R u) (G.R y) (G.R (G.R u)) := G.gpn (G.d f4760) (G.c f4822) f569 (G.d tu.t1) (G.d f4659)
    have f4849 : G.Pos (G.R v) (G.R y) (G.R (G.R a)) := G.gpn (G.d f4693) (G.c f4823) (G.d f372) (G.d tv.t1) (G.d f4660)
    have f4851 : G.Pos (G.R v) (G.R y) (G.R (G.R u)) := G.gpn (G.d f4761) (G.c f4823) (G.d f525) (G.d tv.t1) (G.d f4660)
    have f4855 : G.Pos (G.R w) (G.R y) (G.R (G.R a)) := G.gpn (G.d f4695) (G.c f4824) (G.d f373) (G.d tw.t1) (G.d f4661)
    have f4857 : G.Pos (G.R w) (G.R y) (G.R (G.R u)) := G.gpn (G.d f4763) (G.c f4824) (G.d f526) (G.d tw.t1) (G.d f4661)
    have f4861 : G.Pos (G.R x) (G.R y) (G.R (G.R a)) := G.gpn (G.d f4697) (G.c f4825) (G.d f374) (G.d tx.t1) (G.d f4662)
    have f4863 : G.Pos (G.R x) (G.R y) (G.R (G.R u)) := G.gpn (G.d f4765) (G.c f4825) (G.d f527) (G.d tx.t1) (G.d f4662)
    have f4876 : G.Pos b y (G.R a) := G.gpn (G.d f4672) (G.c f4832) (G.d f30) (G.d f804) (G.d f4652)
    have g4940 : G.Pos a y (G.R (G.R b)) := by
      rcases G.gp ma (G.memR (G.memR mb)) my (Dis.n02 disab) (Dis.n00 disay) (Dis.n20 disby) with h | h
      · exfalso
        have f5889 : G.Pos a y b := G.gpn (G.c f382) h4640 hab.t1 h f630
        have f5890 : G.Pos a y u := G.gpn (G.d f535) h4640 cu.c2 h f630
        have f5891 : G.Pos a y v := G.gpn (G.d f540) h4640 cv.c2 h f630
        have f5892 : G.Pos a y w := G.gpn (G.d f443) h4640 cw.c2 h f630
        have f5893 : G.Pos a y x := G.gpn (G.d f461) h4640 cx.c2 h f630
        have f5894 : G.Pos (G.R (G.R b)) y b := G.gpp (G.c h) (G.d f410) (G.c f4683) f382 (G.d f630)
        have f5912 : G.Pos b u y := G.gpq cu.c3 (G.d f5889) (G.d f5894) (G.c cu.c1) (G.d f382)
        have f5913 : G.Pos b v y := G.gpq cv.c3 (G.d f5889) (G.d f5894) (G.c cv.c1) (G.d f382)
        have f5914 : G.Pos b w y := G.gpq cw.c3 (G.d f5889) (G.d f5894) (G.c cw.c1) (G.d f382)
        have f5915 : G.Pos b x y := G.gpq cx.c3 (G.d f5889) (G.d f5894) (G.c cx.c1) (G.d f382)
        have f5916 : G.Pos u y v := G.gpq (G.d f5890) ruv.u0 (G.d luv.u0) (G.c f5912) (G.d cu.c1)
        have f5917 : G.Pos u y w := G.gpq (G.d f5890) ruw.u0 (G.d luw.u0) (G.c f5912) (G.d cu.c1)
        have f5918 : G.Pos u y x := G.gpq (G.d f5890) rux.u0 (G.d lux.u0) (G.c f5912) (G.d cu.c1)
        have f5919 : G.Pos v y w := G.gpq (G.d f5891) rvw.u0 (G.d lvw.u0) (G.c f5913) (G.d cv.c1)
        have f5920 : G.Pos v y x := G.gpq (G.d f5891) rvx.u0 (G.d lvx.u0) (G.c f5913) (G.d cv.c1)
        have f5921 : G.Pos w y x := G.gpq (G.d f5892) rwx.u0 (G.d lwx.u0) (G.c f5914) (G.d cw.c1)
        exact G.no7 ma my mb mx mw mv mu
          ⟨f5889, f5893, f5892, f5891, f5890, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f5915), (G.d f5914), (G.d f5913), (G.d f5912), (G.c f5921), (G.c f5920), (G.c f5918), (G.c f5919), (G.c f5917), (G.c f5916), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
      · exact h
    have f4941 : G.Pos (G.R a) (G.R y) b := G.rotP rfl rfl (G.cube b).symm g4940
    have g4955 : G.Pos a y u := by
      rcases G.gp ma mu my (Dis.n00 disau) (Dis.n00 disay) (Dis.n00 disuy) with h | h
      · exfalso
        have f5710 : G.Pos a b y := G.gpp cu.c1 h4640 hab.t1 h cu.c2
        have f5711 : G.Pos a v y := G.gpp luv.u0 h4640 cv.c2 h cu.c2
        have f5712 : G.Pos a w y := G.gpp luw.u0 h4640 cw.c2 h cu.c2
        have f5713 : G.Pos a x y := G.gpp lux.u0 h4640 cx.c2 h cu.c2
        have f5714 : G.Pos a (G.R (G.R y)) u := G.gpn cu.c2 (G.d f801) h g4664 h4640
        have f5741 : G.Pos a (G.R (G.R y)) b := G.gpn hab.t1 (G.d f801) f5710 g4664 h4640
        have f5742 : G.Pos a (G.R (G.R y)) v := G.gpp f5741 f5711 (G.d f801) cv.c1 f5710
        have f5743 : G.Pos a (G.R (G.R y)) w := G.gpp f5741 f5712 (G.d f801) cw.c1 f5710
        have f5744 : G.Pos a (G.R (G.R y)) x := G.gpp f5741 f5713 (G.d f801) cx.c1 f5710
        have f5775 : G.Pos u (G.R (G.R y)) b := G.gpm (G.d cu.c1) (G.d f4674) (G.d f5714) (G.c f39) (G.c cu.c2)
        have f5776 : G.Pos u (G.R (G.R y)) v := G.gpm (G.d luv.u0) (G.d f4674) (G.d f5714) (G.d luv.v0) (G.c cu.c2)
        have f5777 : G.Pos u (G.R (G.R y)) w := G.gpm (G.d luw.u0) (G.d f4674) (G.d f5714) (G.d luw.v0) (G.c cu.c2)
        have f5778 : G.Pos u (G.R (G.R y)) x := G.gpm (G.d lux.u0) (G.d f4674) (G.d f5714) (G.d lux.v0) (G.c cu.c2)
        have f5832 : G.Pos b v (G.R (G.R y)) := G.gpq (G.c f36) (G.d f5741) (G.d f4672) (G.c cv.c1) (G.c hab.t1)
        have f5833 : G.Pos b w (G.R (G.R y)) := G.gpq (G.c f46) (G.d f5741) (G.d f4672) (G.c cw.c1) (G.c hab.t1)
        have f5834 : G.Pos b x (G.R (G.R y)) := G.gpq (G.c f53) (G.d f5741) (G.d f4672) (G.c cx.c1) (G.c hab.t1)
        have f5835 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d lvw.u0) (G.d f4676) (G.d f5742) (G.d lvw.v0) (G.c cv.c2)
        have f5836 : G.Pos v (G.R (G.R y)) x := G.gpm (G.d lvx.u0) (G.d f4676) (G.d f5742) (G.d lvx.v0) (G.c cv.c2)
        have f5837 : G.Pos w (G.R (G.R y)) x := G.gpm (G.d lwx.u0) (G.d f4678) (G.d f5743) (G.d lwx.v0) (G.c cw.c2)
        exact G.no7 ma (G.memR (G.memR my)) mb mx mw mv mu
          ⟨f5741, f5744, f5743, f5742, f5714, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f5834), (G.d f5833), (G.d f5832), (G.c f5775), (G.c f5837), (G.c f5836), (G.c f5778), (G.c f5835), (G.c f5777), (G.c f5776), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
      · exact h
    have g4958 : G.Pos a u (G.R (G.R y)) := by
      rcases G.gp ma mu (G.memR (G.memR my)) (Dis.n00 disau) (Dis.n02 disay) (Dis.n02 disuy) with h | h
      · exact h
      · exfalso
        have f5666 : G.Pos a (G.R (G.R y)) b := G.gpn hab.t1 h cu.c1 g4664 cu.c2
        have f5667 : G.Pos a (G.R (G.R y)) v := G.gpn cv.c2 h luv.u0 g4664 cu.c2
        have f5668 : G.Pos a (G.R (G.R y)) w := G.gpn cw.c2 h luw.u0 g4664 cu.c2
        have f5669 : G.Pos a (G.R (G.R y)) x := G.gpn cx.c2 h lux.u0 g4664 cu.c2
        have f5670 : G.Pos u (G.R (G.R y)) b := G.gpm (G.d cu.c1) (G.d f4674) (G.d h) (G.c f39) (G.c cu.c2)
        have f5671 : G.Pos u (G.R (G.R y)) v := G.gpm (G.d luv.u0) (G.d f4674) (G.d h) (G.d luv.v0) (G.c cu.c2)
        have f5672 : G.Pos u (G.R (G.R y)) w := G.gpm (G.d luw.u0) (G.d f4674) (G.d h) (G.d luw.v0) (G.c cu.c2)
        have f5673 : G.Pos u (G.R (G.R y)) x := G.gpm (G.d lux.u0) (G.d f4674) (G.d h) (G.d lux.v0) (G.c cu.c2)
        have f5683 : G.Pos b v (G.R (G.R y)) := G.gpq (G.c f36) (G.d f5666) (G.d f4672) (G.c cv.c1) (G.c hab.t1)
        have f5684 : G.Pos b w (G.R (G.R y)) := G.gpq (G.c f46) (G.d f5666) (G.d f4672) (G.c cw.c1) (G.c hab.t1)
        have f5685 : G.Pos b x (G.R (G.R y)) := G.gpq (G.c f53) (G.d f5666) (G.d f4672) (G.c cx.c1) (G.c hab.t1)
        have f5686 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d lvw.u0) (G.d f4676) (G.d f5667) (G.d lvw.v0) (G.c cv.c2)
        have f5687 : G.Pos v (G.R (G.R y)) x := G.gpm (G.d lvx.u0) (G.d f4676) (G.d f5667) (G.d lvx.v0) (G.c cv.c2)
        have f5688 : G.Pos w (G.R (G.R y)) x := G.gpm (G.d lwx.u0) (G.d f4678) (G.d f5668) (G.d lwx.v0) (G.c cw.c2)
        exact G.no7 ma (G.memR (G.memR my)) mb mx mw mv mu
          ⟨f5666, f5669, f5668, f5667, h, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f5685), (G.d f5684), (G.d f5683), (G.c f5670), (G.c f5688), (G.c f5687), (G.c f5673), (G.c f5686), (G.c f5672), (G.c f5671), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    have f4959 : G.Pos (G.R a) (G.R u) y := G.rotP rfl rfl (G.cube y).symm g4958
    have f4960 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R y) := G.rotP rfl rfl rfl f4959
    have g4961 : G.Pos a y v := by
      rcases G.gp ma mv my (Dis.n00 disav) (Dis.n00 disay) (Dis.n00 disvy) with h | h
      · exfalso
        have f5492 : G.Pos (G.R a) (G.R v) (G.R y) := G.rotP rfl rfl rfl h
        have f5508 : G.Pos (G.R a) (G.R b) (G.R y) := G.gpp f35 (G.c g4643) f23 f5492 f259
        have f5579 : G.Pos (G.R b) (G.R y) b := G.gpp (G.c g4820) (G.d hab.t2) (G.c f5508) (G.c f6) (G.c f23)
        exact G.no7 ma mb (G.memR ma) (G.memR mb) (G.memR my) (G.memR (G.memR ma)) (G.memR (G.memR mu))
          ⟨hab.t1, (G.d f6), f4734, (G.d f533), f579, (G.d f23), g4643, (G.d f321), (G.c f524), g4820, (G.c f370), (G.d f520), (G.c f4682), f4737, (G.d f389), hab.t2, (G.d f4941), (G.d f30), (G.d f168), (G.d f5579), (G.d f31), (G.d f403), (G.c f4744), f4787, (G.d f634), f5508, f24, f67, f4641, f4646, (G.d f415), f4826, f4828, (G.d f485), (G.d f4960)⟩
      · exact h
    have g4964 : G.Pos a y w := by
      rcases G.gp ma mw my (Dis.n00 disaw) (Dis.n00 disay) (Dis.n00 diswy) with h | h
      · exfalso
        have f5331 : G.Pos (G.R a) (G.R w) (G.R y) := G.rotP rfl rfl rfl h
        have f5346 : G.Pos (G.R a) (G.R b) (G.R y) := G.gpp f45 (G.c g4643) f23 f5331 (G.c f281)
        have f5413 : G.Pos (G.R b) (G.R y) b := G.gpp (G.c g4820) (G.d hab.t2) (G.c f5346) (G.c f6) (G.c f23)
        exact G.no7 ma mb (G.memR ma) (G.memR mb) (G.memR my) (G.memR (G.memR ma)) (G.memR (G.memR mu))
          ⟨hab.t1, (G.d f6), f4734, (G.d f533), f579, (G.d f23), g4643, (G.d f321), (G.c f524), g4820, (G.c f370), (G.d f520), (G.c f4682), f4737, (G.d f389), hab.t2, (G.d f4941), (G.d f30), (G.d f168), (G.d f5413), (G.d f31), (G.d f403), (G.c f4744), f4787, (G.d f634), f5346, f24, f67, f4641, f4646, (G.d f415), f4826, f4828, (G.d f485), (G.d f4960)⟩
      · exact h
    have g4967 : G.Pos a y x := by
      rcases G.gp ma mx my (Dis.n00 disax) (Dis.n00 disay) (Dis.n00 disxy) with h | h
      · exfalso
        have f5188 : G.Pos (G.R a) (G.R x) (G.R y) := G.rotP rfl rfl rfl h
        have f5202 : G.Pos (G.R a) (G.R b) (G.R y) := G.gpp f52 (G.c g4643) f23 f5188 (G.c f282)
        have f5262 : G.Pos (G.R b) (G.R y) b := G.gpp (G.c g4820) (G.d hab.t2) (G.c f5202) (G.c f6) (G.c f23)
        exact G.no7 ma mb (G.memR ma) (G.memR mb) (G.memR my) (G.memR (G.memR ma)) (G.memR (G.memR mu))
          ⟨hab.t1, (G.d f6), f4734, (G.d f533), f579, (G.d f23), g4643, (G.d f321), (G.c f524), g4820, (G.c f370), (G.d f520), (G.c f4682), f4737, (G.d f389), hab.t2, (G.d f4941), (G.d f30), (G.d f168), (G.d f5262), (G.d f31), (G.d f403), (G.c f4744), f4787, (G.d f634), f5202, f24, f67, f4641, f4646, (G.d f415), f4826, f4828, (G.d f485), (G.d f4960)⟩
      · exact h
    have g4970 : G.Pos b (G.R b) (G.R y) := by
      rcases G.gp mb (G.memR mb) (G.memR my) (rne01 nb) (Dis.n01 disby) (Dis.n11 disby) with h | h
      · exact h
      · exfalso
        have f5150 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl h
        have f5157 : G.Pos (G.R (G.R b)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f5150
        have f5170 : G.Pos b a y := G.gpm (G.d f5157) (G.c hab.t1) (G.d f382) f4876 f410
        have f5171 : G.Pos b u y := G.gpq cu.c3 f5170 (G.d f5157) (G.c cu.c1) (G.d f382)
        have f5172 : G.Pos b v y := G.gpq cv.c3 f5170 (G.d f5157) (G.c cv.c1) (G.d f382)
        have f5173 : G.Pos b w y := G.gpq cw.c3 f5170 (G.d f5157) (G.c cw.c1) (G.d f382)
        have f5174 : G.Pos b x y := G.gpq cx.c3 f5170 (G.d f5157) (G.c cx.c1) (G.d f382)
        have f5182 : G.Pos u y v := G.gpq (G.d g4955) ruv.u0 (G.d luv.u0) (G.c f5171) (G.d cu.c1)
        have f5183 : G.Pos u y w := G.gpq (G.d g4955) ruw.u0 (G.d luw.u0) (G.c f5171) (G.d cu.c1)
        have f5184 : G.Pos u y x := G.gpq (G.d g4955) rux.u0 (G.d lux.u0) (G.c f5171) (G.d cu.c1)
        have f5185 : G.Pos v y w := G.gpq (G.d g4961) rvw.u0 (G.d lvw.u0) (G.c f5172) (G.d cv.c1)
        have f5186 : G.Pos v y x := G.gpq (G.d g4961) rvx.u0 (G.d lvx.u0) (G.c f5172) (G.d cv.c1)
        have f5187 : G.Pos w y x := G.gpq (G.d g4964) rwx.u0 (G.d lwx.u0) (G.c f5173) (G.d cw.c1)
        exact G.no7 ma my mb mx mw mv mu
          ⟨(G.c f5170), g4967, g4964, g4961, g4955, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d f5174), (G.d f5173), (G.d f5172), (G.d f5171), (G.c f5187), (G.c f5186), (G.c f5184), (G.c f5185), (G.c f5183), (G.c f5182), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    have f4972 : G.Pos b (G.R u) (G.R y) := G.gpp (G.c f34) (G.c f4734) f72 g4970 f6
    have f4973 : G.Pos b (G.R v) (G.R y) := G.gpp (G.c f44) (G.c f4734) f73 g4970 f6
    have f4974 : G.Pos b (G.R w) (G.R y) := G.gpp (G.c f51) (G.c f4734) f74 g4970 f6
    have f4975 : G.Pos b (G.R x) (G.R y) := G.gpp (G.c f58) (G.c f4734) f76 g4970 f6
    have g5060 : G.Pos b u y := by
      rcases G.gp mb mu my (Dis.n00 disbu) (Dis.n00 disby) (Dis.n00 disuy) with h | h
      · exact h
      · exfalso
        have f5127 : G.Pos (G.R b) (G.R y) (G.R u) := G.rotP rfl rfl rfl h
        exact G.no7 ma mb (G.memR mu) (G.memR mb) (G.memR my) (G.memR (G.memR ma)) (G.memR (G.memR mu))
          ⟨(G.d f72), (G.d f6), f4734, (G.d f533), f579, f334, f4822, (G.c f371), (G.d f569), g4820, (G.c f370), (G.d f520), (G.c f4682), f4737, (G.d f389), (G.c f34), f4972, f97, (G.d f129), g4970, (G.d f31), (G.d f403), (G.c f4744), f4787, (G.d f634), (G.d f5127), f98, f130, f4843, f4845, (G.d f417), f4826, f4828, (G.d f485), (G.d f4960)⟩
    have f5062 : G.Pos b a y := G.gpm g5060 (G.c hab.t1) (G.c cu.c1) f4876 (G.d f39)
    have f5063 : G.Pos u y v := G.gpq (G.d g4955) ruv.u0 (G.d luv.u0) (G.c g5060) (G.d cu.c1)
    have f5064 : G.Pos u y w := G.gpq (G.d g4955) ruw.u0 (G.d luw.u0) (G.c g5060) (G.d cu.c1)
    have f5065 : G.Pos u y x := G.gpq (G.d g4955) rux.u0 (G.d lux.u0) (G.c g5060) (G.d cu.c1)
    have g5075 : G.Pos b v y := by
      rcases G.gp mb mv my (Dis.n00 disbv) (Dis.n00 disby) (Dis.n00 disvy) with h | h
      · exact h
      · exfalso
        have f5110 : G.Pos (G.R b) (G.R y) (G.R v) := G.rotP rfl rfl rfl h
        exact G.no7 ma mb (G.memR mv) (G.memR mb) (G.memR my) (G.memR (G.memR ma)) (G.memR (G.memR mu))
          ⟨(G.d f73), (G.d f6), f4734, (G.d f533), f579, (G.d f262), f4823, (G.c f372), (G.c f525), g4820, (G.c f370), (G.d f520), (G.c f4682), f4737, (G.d f389), (G.c f44), f4973, (G.d f87), (G.d f112), g4970, (G.d f31), (G.d f403), (G.c f4744), f4787, (G.d f634), (G.d f5110), f100, (G.d f71), f4849, f4851, f62, f4826, f4828, (G.d f485), (G.d f4960)⟩
    have f5077 : G.Pos v y w := G.gpq (G.d g4961) rvw.u0 (G.d lvw.u0) (G.c g5075) (G.d cv.c1)
    have f5078 : G.Pos v y x := G.gpq (G.d g4961) rvx.u0 (G.d lvx.u0) (G.c g5075) (G.d cv.c1)
    have g5084 : G.Pos b w y := by
      rcases G.gp mb mw my (Dis.n00 disbw) (Dis.n00 disby) (Dis.n00 diswy) with h | h
      · exact h
      · exfalso
        have f5099 : G.Pos (G.R b) (G.R y) (G.R w) := G.rotP rfl rfl rfl h
        exact G.no7 ma mb (G.memR mw) (G.memR mb) (G.memR my) (G.memR (G.memR ma)) (G.memR (G.memR mu))
          ⟨(G.d f74), (G.d f6), f4734, (G.d f533), f579, f283, f4824, (G.c f373), (G.c f526), g4820, (G.c f370), (G.d f520), (G.c f4682), f4737, (G.d f389), (G.c f51), f4974, (G.d f175), (G.d f187), g4970, (G.d f31), (G.d f403), (G.c f4744), f4787, (G.d f634), (G.d f5099), f185, (G.d f173), f4855, f4857, f165, f4826, f4828, (G.d f485), (G.d f4960)⟩
    have f5086 : G.Pos w y x := G.gpq (G.d g4964) rwx.u0 (G.d lwx.u0) (G.c g5084) (G.d cw.c1)
    rcases G.gp mb mx my (Dis.n00 disbx) (Dis.n00 disby) (Dis.n00 disxy) with h | h
    · exact G.no7 ma my mb mx mw mv mu
        ⟨(G.c f5062), g4967, g4964, g4961, g4955, cx.c1, cw.c1, cv.c1, cu.c1, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.d h), (G.d g5084), (G.d g5075), (G.d g5060), (G.c f5086), (G.c f5078), (G.c f5065), (G.c f5077), (G.c f5064), (G.c f5063), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩
    · have f5094 : G.Pos (G.R b) (G.R y) (G.R x) := G.rotP rfl rfl rfl h
      exact G.no7 ma mb (G.memR mx) (G.memR mb) (G.memR my) (G.memR (G.memR ma)) (G.memR (G.memR mu))
        ⟨(G.d f76), (G.d f6), f4734, (G.d f533), f579, (G.d f272), f4825, (G.c f374), (G.c f527), g4820, (G.c f370), (G.d f520), (G.c f4682), f4737, (G.d f389), (G.c f58), f4975, (G.d f213), (G.d f223), g4970, (G.d f31), (G.d f403), (G.c f4744), f4787, (G.d f634), (G.d f5094), f221, (G.d f211), f4861, f4863, f208, f4826, f4828, (G.d f485), (G.d f4960)⟩

end ErdosSzekeres.CapOrbit
