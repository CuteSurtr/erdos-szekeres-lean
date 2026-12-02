import CapSignBase

/-!
# Sign derivations (generated)

Every lemma below is a chain of three-term Grassmann-Pluecker steps (`gpp`, `gpq`) and rotations (`rotP`)
written out as explicit terms. The generator only searches; the kernel checks every step.
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Weighted end insertion. Heptagon: a0, b0, d0, e0, w0, v0, u0. -/
theorem sg_no_CCCDs (G : Geo Pt) {a b u v w d e : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nv : G.Pos G.O v (G.R v))
    (nd : G.Pos G.O d (G.R d))
    (ne : G.Pos G.O e (G.R e))
    (hab : Hx G a b)
    (cu : Ccap G a b u)
    (cv : Ccap G a b v)
    (cw : Ccap G a b w)
    (cd : Dcap G a b d)
    (ce : Dcap G a b e)
    (luv : Sup G a v u)
    (ruv : Sup G u b v)
    (quv : Hx G u v)
    (buvw : Sup G u w v)
    (buvd : Sup G u d v)
    (luw : Sup G a w u)
    (ruw : Sup G u b w)
    (quw : Hx G u w)
    (buwd : Sup G u d w)
    (lud : Sup G a d u)
    (rud : Sup G u b d)
    (qud : Hx G u d)
    (lvw : Sup G a w v)
    (rvw : Sup G v b w)
    (qvw : Hx G v w)
    (bvwd : Sup G v d w)
    (lvd : Sup G a d v)
    (rvd : Sup G v b d)
    (qvd : Hx G v d)
    (lwd : Sup G a d w)
    (rwd : Sup G w b d)
    (qwd : Hx G w d)
    (buve : Sup G u e v)
    (buwe : Sup G u e w)
    (lue : Sup G a e u)
    (rue : Sup G u b e)
    (que : Hx G u e)
    (bvwe : Sup G v e w)
    (lve : Sup G a e v)
    (rve : Sup G v b e)
    (lwe : Sup G a e w)
    (rwe : Sup G w b e)
    (tde : Tri G d e) :
    Hept G a b d e w v u := by
  have f0 : G.Pos b d G.O := G.gpq cd.d1 (G.c nb) (G.c hab.o2) cd.d2 hab.t2
  have f1 : G.Pos b d a := G.gpq cd.d1 (G.d hab.o1) (G.c hab.t1) f0 (G.c hab.o2)
  have f2 : G.Pos b e G.O := G.gpq ce.d1 (G.c nb) (G.c hab.o2) ce.d2 hab.t2
  have f3 : G.Pos b e a := G.gpq ce.d1 (G.d hab.o1) (G.c hab.t1) f2 (G.c hab.o2)
  have f4 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f5 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f6 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f7 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f5) (G.c cd.d1) (G.c hab.t2) f6 (G.d hab.o2)
  have f8 : G.Pos (G.R a) (G.R u) b := G.gpq f4 (G.c cd.d1) (G.c hab.t2) (G.c lud.v1) f7
  have f9 : G.Pos b (G.R u) a := G.gpq (G.d f8) f1 (G.c hab.t1) rud.v0 cd.d1
  have f10 : G.Pos b (G.R d) a := G.gpq rud.v1 (G.c cv.c1) f9 (G.c rvd.u1) ruv.v0
  have f11 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f12 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f11
  have f13 : G.Pos b (G.R (G.R d)) a := G.gpq rud.v2 (G.c cv.c1) f9 (G.c rvd.u2) ruv.v0
  have f14 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f15 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f16 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f15 (G.d hab.o2) (G.c hab.t2) (G.c f14) (G.c f5)
  have f17 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f14) (G.c cd.d1) f16 f6 (G.d hab.o2)
  have f18 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f14) (G.d cd.d3) f17 (G.d na) f6
  have f19 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f20 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f15
  have f21 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f22 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f5
  have f23 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f24 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f22) (G.d f15) (G.c f21) (G.d f14) (G.d f23)
  have f25 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f20 (G.d f15) (G.c f21) (G.c f18) f24
  have f26 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f18) (G.c f19) f25 (G.d f11) (G.d f15)
  have f27 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f28 : G.Pos (G.R (G.R a)) (G.R (G.R w)) a := G.rotP rfl rfl (G.cube a).symm f27
  have f29 : G.Pos b (G.R (G.R w)) a := G.gpq ruw.v2 (G.c cv.c1) f9 (G.c rvw.u2) ruv.v0
  have f30 : G.Pos (G.R a) (G.R b) (G.R w) := G.rotP rfl rfl rfl cw.c1
  have f31 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl f30
  have f32 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R w)) := G.rotP rfl rfl rfl lwd.v1
  have f33 : G.Pos (G.R (G.R a)) G.O (G.R d) := G.gpp (G.d f14) (G.c f19) (G.d f23) (G.d f11) (G.d f15)
  have f34 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R d) := G.gpp (G.c f22) (G.c f19) (G.c f21) f33 (G.d f23)
  have f35 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R b) := G.gpq f31 (G.c f19) (G.c f21) (G.c f32) f34
  have f36 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f23
  have f37 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f38 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f36) (G.d f21) (G.c f20) (G.d f37) (G.d f22)
  have f39 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f40 : G.Pos (G.R b) (G.R d) a := G.gpq f19 (G.d f38) (G.d f25) f39 f21
  have f41 : G.Pos (G.R b) (G.R (G.R w)) (G.R d) := G.rotP rfl rfl rfl rwd.v0
  have f42 : G.Pos (G.R b) (G.R (G.R w)) a := G.gpq (G.d f35) f40 (G.d f25) f41 f19
  have f43 : G.Pos (G.R u) (G.R b) (G.R v) := G.rotP rfl rfl rfl ruv.u0
  have f44 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f45 : G.Pos (G.R u) (G.R b) v := G.gpp f43 (G.c ruv.v0) (G.d f44) (G.c quv.t2) (G.c ruv.v1)
  have f46 : G.Pos (G.R a) (G.R b) (G.R v) := G.rotP rfl rfl rfl cv.c1
  have f47 : G.Pos (G.R a) (G.R v) b := G.gpq f46 (G.c cd.d1) (G.c hab.t2) (G.c lvd.v1) f7
  have f48 : G.Pos b (G.R v) a := G.gpq (G.d f47) f1 (G.c hab.t1) rvd.v0 cd.d1
  have f49 : G.Pos (G.R a) (G.R v) (G.R u) := G.rotP rfl rfl rfl luv.u0
  have f50 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f51 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f18 (G.c ce.d1) f16 (G.d ce.d3) (G.d hab.t1)
  have f52 : G.Pos (G.R a) (G.R v) a := G.gpp f50 (G.d ce.d3) (G.c lve.v1) f18 f51
  have f53 : G.Pos (G.R v) a (G.R u) := G.gpp (G.c f48) (G.c f49) (G.c f52) (G.d ruv.v1) (G.c f47)
  have f54 : G.Pos (G.R u) (G.R b) a := G.gpp f43 (G.d luv.u1) f45 (G.d f53) (G.c quv.t2)
  have f55 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f56 : G.Pos a (G.R u) (G.R (G.R w)) := G.gpq (G.d f9) (G.d f42) (G.d f29) (G.d f54) (G.d f55)
  have f57 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f58 : G.Pos (G.R a) (G.R u) a := G.gpp f57 (G.d ce.d3) (G.c lue.v1) f18 f51
  have f59 : G.Pos a (G.R a) (G.R (G.R w)) := G.gpq hab.t1 f56 (G.d f29) (G.d f58) (G.d f9)
  have f60 : G.Pos a b (G.R (G.R a)) := G.gpp hab.t1 (G.d f28) (G.d f29) (G.d f18) f59
  have f61 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f10) (G.d f12) (G.d f13) (G.c f26) f60
  have f62 : G.Pos a u G.O := G.gpq cu.c1 (G.c na) (G.c hab.o1) cu.c2 hab.t1
  have f63 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c lud.v0) f6 (G.d cu.c2) (G.d cd.d3)
  have f64 : G.Pos G.O a d := G.gpp (G.d f62) (G.c f6) na qud.o1 (G.c f63)
  have f65 : G.Pos d (G.R d) a := G.gpq qud.t2 (G.d f64) (G.c lud.u1) (G.c nd) (G.c qud.o2)
  have f66 : G.Pos a d (G.R (G.R d)) := G.gpq (G.d f1) f61 (G.d f13) (G.d f65) (G.d f10)
  have f67 : G.Pos (G.R d) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl tde.t1
  have f68 : G.Pos (G.R (G.R d)) d e := G.rotP rfl (G.cube d).symm (G.cube e).symm f67
  have f69 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f70 : G.Pos d (G.R a) (G.R d) := G.gpp lud.v1 (G.c nd) (G.d f6) qud.t2 (G.c qud.o2)
  have f71 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl qud.t2
  have f72 : G.Pos (G.R a) (G.R d) (G.R u) := G.rotP rfl rfl rfl lud.u0
  have f73 : G.Pos (G.R a) G.O v := G.gpp (G.d na) (G.c lvd.v0) f6 (G.d cv.c2) (G.d cd.d3)
  have f74 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp f18 (G.c lve.v0) f51 (G.d cv.c2) (G.d ce.d3)
  have f75 : G.Pos (G.R a) (G.R u) G.O := G.gpp f57 f73 (G.c luv.v1) (G.c f14) f74
  have f76 : G.Pos (G.R a) (G.R d) G.O := G.gpp f72 f6 (G.c f70) f75 (G.c lud.v1)
  have f77 : G.Pos (G.R a) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl lud.u1
  have f78 : G.Pos G.O (G.R d) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qud.o2
  have f79 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f71 (G.c f76) (G.c f77) (G.c f69) (G.c f78)
  have f80 : G.Pos (G.R d) (G.R (G.R d)) d := G.gpp (G.c f69) (G.d f70) f79 (G.d nd) (G.c f76)
  have f81 : G.Pos d e a := G.gpq tde.t0 (G.c f66) f65 (G.c f68) (G.d f80)
  have f82 : G.Pos (G.R b) (G.R d) G.O := G.gpq f19 (G.c f37) (G.c f23) f39 f21
  have f83 : G.Pos (G.R b) (G.R d) (G.R a) := G.gpq f19 (G.d f5) (G.c f15) f82 (G.c f23)
  have f84 : G.Pos (G.R b) (G.R d) b := G.gpp f82 (G.d hab.t2) f83 (G.d nb) (G.d f5)
  have f85 : G.Pos b d (G.R d) := G.gpp cd.d2 f10 f1 (G.d f84) f55
  have f86 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f21
  have f87 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f38 (G.c f34) (G.c f20) (G.d f39) (G.d f21)
  have f88 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f21 (G.d f5) (G.c f15) (G.c f37) (G.c f23)
  have f89 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f37) (G.d hab.t2) f88 (G.d nb) (G.d f5)
  have f90 : G.Pos (G.R (G.R b)) b (G.R d) := G.gpq f86 (G.d f39) f87 (G.c f89) f38
  have f91 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f39
  have f92 : G.Pos b (G.R d) (G.R (G.R d)) := G.gpp (G.c f90) f13 f10 (G.d f91) (G.d f86)
  have f93 : G.Pos b d (G.R (G.R d)) := G.gpp f85 f13 f1 f92 f10
  have f94 : G.Pos d e b := G.gpq tde.t0 (G.c f93) (G.c f85) (G.c f68) (G.d f80)
  have f95 : G.Pos (G.R u) (G.R d) (G.R v) := G.rotP rfl rfl rfl buvd.u0
  have f96 : G.Pos (G.R u) (G.R d) a := G.gpp f95 (G.d lud.u1) (G.c qud.t2) (G.d f53) (G.c buvd.v1)
  have f97 : G.Pos a w (G.R d) := G.gpq cw.c1 (G.d f96) (G.d f10) luw.u1 (G.d f9)
  have f98 : G.Pos a w (G.R (G.R d)) := G.gpq cw.c1 f61 (G.d f13) f97 (G.d f10)
  have f99 : G.Pos (G.R (G.R d)) w d := G.gpq (G.d f98) (G.d f93) (G.d f66) (G.d rwd.u2) (G.c f13)
  have f100 : G.Pos d (G.R d) w := G.gpp (G.c nd) (G.c lwd.u0) f65 (G.d qwd.o1) (G.d f64)
  have f101 : G.Pos d e w := G.gpq tde.t0 (G.d f99) f100 (G.c f68) (G.d f80)
  have f102 : G.Pos a v (G.R d) := G.gpq lvw.u0 (G.d f96) f97 luv.u1 luw.u1
  have f103 : G.Pos a v (G.R (G.R d)) := G.gpq cv.c1 f61 (G.d f13) f102 (G.d f10)
  have f104 : G.Pos (G.R (G.R d)) v d := G.gpq (G.d f103) (G.d f93) (G.d f66) (G.d rvd.u2) (G.c f13)
  have f105 : G.Pos d (G.R d) v := G.gpp (G.c nd) (G.c lvd.u0) f65 (G.d qvd.o1) (G.d f64)
  have f106 : G.Pos d e v := G.gpq tde.t0 (G.d f104) f105 (G.c f68) (G.d f80)
  have f107 : G.Pos (G.R u) (G.R e) (G.R v) := G.rotP rfl rfl rfl buve.u0
  have f108 : G.Pos (G.R a) (G.R v) u := G.gpp f52 (G.c lue.v0) (G.c lve.v1) (G.d cu.c2) (G.d ce.d3)
  have f109 : G.Pos (G.R v) u (G.R u) := G.gpp (G.d ruv.u1) (G.c f49) (G.c f108) (G.d ruv.v1) (G.c f47)
  have f110 : G.Pos (G.R u) (G.R e) u := G.gpp f107 (G.d que.t1) (G.c que.t2) (G.d f109) (G.c buve.v1)
  have f111 : G.Pos (G.R e) u (G.R v) := G.gpp (G.d rue.u1) (G.c f107) (G.c f110) (G.d rve.v1) (G.d rue.v1)
  have f112 : G.Pos (G.R v) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luv.v2
  have f113 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl lud.v1
  have f114 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f113 (G.c f69) (G.d f33) f71 (G.c f78)
  have f115 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f12 (G.d f11) (G.c f114) (G.c f18) f26
  have f116 : G.Pos (G.R d) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm lud.v2
  have f117 : G.Pos (G.R a) v b := G.gpq f73 (G.c cd.d1) (G.d hab.o2) (G.c lvd.v0) f6
  have f118 : G.Pos b (G.R a) (G.R d) := G.gpp (G.d f8) (G.c rvd.u1) (G.d f117) rud.v1 ruv.v0
  have f119 : G.Pos (G.R u) (G.R d) u := G.gpp f95 (G.d qud.t1) (G.c qud.t2) (G.d f109) (G.c buvd.v1)
  have f120 : G.Pos (G.R a) u b := G.gpq f63 (G.c cd.d1) (G.d hab.o2) (G.c lud.v0) f6
  have f121 : G.Pos b (G.R u) u := G.gpq (G.d f8) (G.c rud.u0) (G.d f120) rud.v0 cd.d1
  have f122 : G.Pos u w (G.R d) := G.gpq ruw.u0 (G.d f119) rud.u1 quw.t1 (G.d f121)
  have f123 : G.Pos (G.R a) (G.R u) u := G.gpp f58 (G.c lue.v0) (G.c lue.v1) (G.d cu.c2) (G.d ce.d3)
  have f124 : G.Pos u (G.R a) (G.R d) := G.gpq (G.d luw.v0) (G.d f119) f122 (G.d f123) quw.t1
  have f125 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpp f116 (G.d f118) (G.c f11) (G.d rud.u1) (G.d f124)
  have f126 : G.Pos (G.R v) (G.R (G.R a)) (G.R u) := G.rotP rfl rfl rfl luv.v0
  have f127 : G.Pos b (G.R v) v := G.gpq (G.d f47) (G.c rvd.u0) (G.d f117) rvd.v0 cd.d1
  have f128 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f23) (G.d hab.t2) (G.c f15) (G.d nb) (G.d f5)
  have f129 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f128) (G.d f16) cd.d2 hab.t2
  have f130 : G.Pos b (G.R v) (G.R (G.R a)) := G.gpq (G.d f47) f129 (G.d f16) rvd.v0 cd.d1
  have f131 : G.Pos v (G.R v) u := G.gpq quv.t2 (G.d quv.o1) (G.c quv.t1) (G.c nv) (G.c quv.o2)
  have f132 : G.Pos (G.R v) (G.R (G.R a)) v := G.gpp f112 (G.c f127) (G.c f130) (G.c f131) (G.d ruv.u1)
  have f133 : G.Pos v (G.R a) (G.R v) := G.gpp luv.v1 (G.c nv) (G.d f73) quv.t2 (G.c quv.o2)
  have f134 : G.Pos v (G.R u) (G.R (G.R a)) := G.gpq luv.v1 (G.d f132) (G.d f74) quv.t2 f133
  have f135 : G.Pos (G.R u) (G.R (G.R a)) w := G.gpp (G.c f134) (G.d luw.v1) (G.c f57) (G.c buvw.v0) (G.d luv.v1)
  have f136 : G.Pos (G.R u) (G.R (G.R a)) d := G.gpq (G.d f126) (G.c buwd.v0) (G.c buvd.v1) f135 (G.c buvw.v1)
  have f137 : G.Pos (G.R u) (G.R d) (G.R (G.R a)) := G.gpp f95 f136 (G.c qud.t2) (G.d f126) (G.c buvd.v1)
  have f138 : G.Pos (G.R d) (G.R (G.R a)) (G.R v) := G.gpp f125 (G.c f95) (G.c f137) (G.d rvd.v1) (G.d rud.v1)
  have f139 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R v) := G.gpp f115 (G.c f138) (G.c f114) (G.d f50) (G.d f11)
  have f140 : G.Pos a u (G.R u) := G.gpq luv.u0 (G.d f58) luv.u1 cu.c2 cv.c2
  have f141 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f9) (G.c f38) (G.c f86) (G.d f54) (G.d f55)
  have f142 : G.Pos a u (G.R (G.R b)) := G.gpq cu.c1 f141 (G.c f86) f140 (G.d f9)
  have f143 : G.Pos b (G.R u) (G.R (G.R a)) := G.gpq (G.d f8) f129 (G.d f16) rud.v0 cd.d1
  have f144 : G.Pos (G.R u) (G.R b) (G.R (G.R a)) := G.gpp f43 (G.c f143) (G.d f44) (G.d f126) (G.c ruv.v1)
  have f145 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f18) (G.d f144) f25 (G.d f57) (G.d f15)
  have f146 : G.Pos a u (G.R (G.R a)) := G.gpp f140 (G.d f20) f142 (G.c f145) f141
  have f147 : G.Pos (G.R v) (G.R b) (G.R w) := G.rotP rfl rfl rfl rvw.u0
  have f148 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f149 : G.Pos (G.R a) (G.R w) b := G.gpq f30 (G.c cd.d1) (G.c hab.t2) (G.c lwd.v1) f7
  have f150 : G.Pos b (G.R w) (G.R (G.R a)) := G.gpq (G.d f149) f129 (G.d f16) rwd.v0 cd.d1
  have f151 : G.Pos (G.R u) (G.R w) (G.R v) := G.rotP rfl rfl rfl buvw.u0
  have f152 : G.Pos (G.R u) (G.R w) (G.R (G.R a)) := G.gpp f151 f135 (G.c quw.t2) (G.d f126) (G.c buvw.v1)
  have f153 : G.Pos (G.R w) (G.R (G.R a)) (G.R v) := G.gpp (G.c f150) (G.c f151) (G.c f152) (G.d rvw.v1) (G.d ruw.v1)
  have f154 : G.Pos (G.R v) (G.R b) (G.R (G.R a)) := G.gpp f147 (G.c f130) (G.d f148) (G.d f153) (G.c rvw.v1)
  have f155 : G.Pos (G.R (G.R a)) a (G.R v) := G.gpp (G.c f18) (G.d f154) f25 (G.d f50) (G.d f15)
  have f156 : G.Pos (G.R (G.R a)) (G.R (G.R d)) u := G.gpp f12 (G.c f112) f139 (G.d f146) f155
  have f157 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl f4
  have f158 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.v1
  have f159 : G.Pos (G.R v) (G.R (G.R a)) w := G.gpp f112 (G.c rvw.v0) (G.c f130) (G.d buvw.u1) (G.d ruv.u1)
  have f160 : G.Pos G.O (G.R v) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quv.o2
  have f161 : G.Pos (G.R u) (G.R v) (G.R (G.R u)) := G.rotP rfl rfl rfl quv.t1
  have f162 : G.Pos b (G.R v) G.O := G.gpq (G.d f47) f0 (G.c hab.o2) rvd.v0 cd.d1
  have f163 : G.Pos (G.R a) (G.R v) G.O := G.gpp f49 f73 (G.c f133) f75 (G.c luv.v1)
  have f164 : G.Pos (G.R v) G.O (G.R u) := G.gpp (G.c f162) (G.c f49) (G.c f163) (G.d ruv.v1) (G.c f47)
  have f165 : G.Pos (G.R v) (G.R (G.R u)) v := G.gpp (G.c f160) (G.d quv.t2) (G.c f161) (G.d nv) f164
  have f166 : G.Pos (G.R v) (G.R (G.R u)) w := G.gpp f165 (G.d buvw.v1) (G.c f161) (G.d qvw.t1) (G.d quv.t2)
  have f167 : G.Pos (G.R v) (G.R (G.R a)) G.O := G.gpp f158 (G.d qvw.o2) f159 (G.c f160) f166
  have f168 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R v) := G.gpp (G.c f22) (G.d f154) (G.c f21) (G.c f167) (G.d f23)
  have f169 : G.Pos (G.R (G.R a)) (G.R (G.R u)) a := G.rotP rfl rfl (G.cube a).symm f57
  have f170 : G.Pos (G.R (G.R a)) (G.R (G.R u)) u := G.gpp f169 (G.c f112) (G.c f158) (G.d f146) f155
  have f171 : G.Pos (G.R (G.R a)) (G.R (G.R b)) u := G.gpp f157 (G.c f112) f168 f170 (G.c f158)
  have f172 : G.Pos b (G.R w) a := G.gpq (G.d f149) f1 (G.c hab.t1) rwd.v0 cd.d1
  have f173 : G.Pos (G.R u) (G.R w) a := G.gpp f151 (G.d luw.u1) (G.c quw.t2) (G.d f53) (G.c buvw.v1)
  have f174 : G.Pos (G.R w) a (G.R v) := G.gpp (G.c f172) (G.c f151) (G.c f173) (G.d rvw.v1) (G.d ruw.v1)
  have f175 : G.Pos (G.R v) (G.R b) a := G.gpp f147 (G.c f48) (G.d f148) (G.d f174) (G.c rvw.v1)
  have f176 : G.Pos a (G.R v) (G.R (G.R b)) := G.gpq (G.d f48) (G.c f38) (G.c f86) (G.d f175) (G.d f55)
  have f177 : G.Pos b (G.R u) (G.R (G.R b)) := G.gpp (G.c f44) (G.d f86) f9 (G.d f89) f55
  have f178 : G.Pos b (G.R v) (G.R (G.R b)) := G.gpq ruv.v1 (G.d f89) f177 (G.c f148) (G.c f44)
  have f179 : G.Pos a v G.O := G.gpq cv.c1 (G.c na) (G.c hab.o1) cv.c2 hab.t1
  have f180 : G.Pos v (G.R v) a := G.gpq quv.t2 (G.c f179) (G.c luv.u1) (G.c nv) (G.c quv.o2)
  have f181 : G.Pos a u (G.R v) := G.gpq luv.u0 (G.d f52) (G.d f180) cu.c2 cv.c2
  have f182 : G.Pos (G.R v) (G.R (G.R b)) u := G.gpp (G.c f176) (G.d ruv.u1) (G.c f178) (G.d f181) (G.c f48)
  have f183 : G.Pos u b (G.R (G.R a)) := G.gpp ruv.u1 (G.d f171) (G.d cu.c3) (G.d f112) (G.d f182)
  have f184 : G.Pos u (G.R v) (G.R (G.R d)) := G.gpq ruv.u1 (G.d f156) rud.u2 (G.d f112) f183
  have f185 : G.Pos (G.R e) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm lue.v2
  have f186 : G.Pos u (G.R e) (G.R (G.R d)) := G.gpq (G.c f111) (G.d f156) f184 (G.d f185) (G.d f112)
  have f187 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f188 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f189 : G.Pos e (G.R a) (G.R e) := G.gpp lue.v1 (G.c ne) (G.d f188) que.t2 (G.c que.o2)
  have f190 : G.Pos (G.R a) (G.R e) a := G.gpp f187 (G.d ce.d3) (G.c f189) f18 f51
  have f191 : G.Pos (G.R a) (G.R e) u := G.gpp f190 (G.c lue.v0) (G.c f189) (G.d cu.c2) (G.d ce.d3)
  have f192 : G.Pos u v (G.R e) := G.gpq ruv.u0 (G.d f191) rue.u1 (G.d luv.v0) (G.c f120)
  have f193 : G.Pos u d (G.R e) := G.gpq rud.u0 f192 rue.u1 buvd.u0 ruv.u0
  have f194 : G.Pos u d (G.R (G.R d)) := G.gpq rud.u0 f186 rud.u2 f193 rue.u1
  have f195 : G.Pos d (G.R d) u := G.gpq qud.t2 (G.d qud.o1) (G.c qud.t1) (G.c nd) (G.c qud.o2)
  have f196 : G.Pos d e u := G.gpq tde.t0 (G.c f194) f195 (G.c f68) (G.d f80)
  exact ⟨(G.d f1), (G.d f3), cw.c1, cv.c1, cu.c1, (G.d f81), lwd.u0, lvd.u0, lud.u0, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f94), (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), f101, f106, f196, (G.c bvwd.u0), (G.c buwd.u0), (G.c buvd.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩

/-- Weighted end insertion. Cap families exchanged. Heptagon: b0, a1, d1, e1, w0, v0, u0. -/
theorem sg_no_CsDDD (G : Geo Pt) {a b u v w d e : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nw : G.Pos G.O w (G.R w))
    (nd : G.Pos G.O d (G.R d))
    (hab : Hx G a b)
    (cu : Dcap G a b u)
    (cv : Dcap G a b v)
    (cw : Dcap G a b w)
    (cd : Ccap G a b d)
    (ce : Ccap G a b e)
    (ldw : Sup G a w d)
    (rdw : Sup G d b w)
    (qdw : Hx G d w)
    (bdwv : Sup G d v w)
    (bdwu : Sup G d u w)
    (ldv : Sup G a v d)
    (rdv : Sup G d b v)
    (qdv : Hx G d v)
    (bdvu : Sup G d u v)
    (ldu : Sup G a u d)
    (rdu : Sup G d b u)
    (qdu : Hx G d u)
    (lwv : Sup G a v w)
    (rwv : Sup G b w v)
    (bwvu : Sup G u w v)
    (lwu : Sup G a u w)
    (rwu : Sup G b w u)
    (qwu : Hx G u w)
    (lvu : Sup G a u v)
    (rvu : Sup G b v u)
    (lew : Sup G a w e)
    (rew : Sup G e b w)
    (bewv : Sup G e v w)
    (bewu : Sup G e u w)
    (lev : Sup G a v e)
    (rev : Sup G e b v)
    (bevu : Sup G e u v)
    (leu : Sup G a u e)
    (reu : Sup G e b u)
    (tde : Tri G d e) :
    Hept G b (G.R a) (G.R d) (G.R e) w v u := by
  have f0 : G.Pos (G.R a) (G.R b) (G.R d) := G.rotP rfl rfl rfl cd.c1
  have f1 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f2 : G.Pos (G.R a) G.O w := G.gpp (G.d na) (G.c cw.d1) (G.d hab.o2) (G.d cw.d3) (G.d hab.t1)
  have f3 : G.Pos (G.R a) (G.R b) w := G.gpp (G.c f1) (G.c cw.d1) (G.c hab.t2) f2 (G.d hab.o2)
  have f4 : G.Pos (G.R a) (G.R d) b := G.gpq f0 (G.c cw.d1) (G.c hab.t2) (G.c ldw.v1) f3
  have f5 : G.Pos (G.R a) (G.R b) (G.R e) := G.rotP rfl rfl rfl ce.c1
  have f6 : G.Pos (G.R a) (G.R e) b := G.gpq f5 (G.c cw.d1) (G.c hab.t2) (G.c lew.v1) f3
  have f7 : G.Pos (G.R d) (G.R (G.R d)) (G.R e) := G.rotP rfl rfl rfl tde.t0
  have f8 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.c2
  have f9 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f10 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f11 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f10 (G.d hab.o2) (G.c hab.t2) (G.c f9) (G.c f1)
  have f12 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c cu.d1) (G.d hab.o2) (G.d cu.d3) (G.d hab.t1)
  have f13 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp (G.c f9) (G.c cu.d1) f11 f12 (G.d hab.o2)
  have f14 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f9) (G.d cu.d3) f13 (G.d na) f12
  have f15 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp f14 (G.c cv.d1) f11 (G.d cv.d3) (G.d hab.t1)
  have f16 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp f14 (G.c ldv.v0) f15 (G.d cd.c2) (G.d cv.d3)
  have f17 : G.Pos (G.R a) (G.R (G.R a)) w := G.gpp f14 (G.c lwv.v0) f15 (G.d cw.d3) (G.d cv.d3)
  have f18 : G.Pos (G.R a) (G.R d) d := G.gpp f8 (G.c ldw.v0) (G.c ldw.v1) f16 f17
  have f19 : G.Pos (G.R d) d b := G.gpp (G.d qdw.t1) (G.c f4) (G.c f18) (G.c rdw.v0) (G.d ldw.v1)
  have f20 : G.Pos (G.R d) (G.R w) (G.R (G.R d)) := G.rotP rfl rfl rfl qdw.t1
  have f21 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f22 : G.Pos G.O (G.R d) (G.R w) := G.rotP G.RO.symm rfl rfl qdw.o1
  have f23 : G.Pos (G.R d) (G.R (G.R d)) w := G.gpq f20 (G.d qdw.o2) (G.c qdw.t2) (G.c f21) (G.c f22)
  have f24 : G.Pos (G.R d) (G.R (G.R d)) v := G.gpq f20 (G.c bdwv.v0) (G.c bdwv.v1) f23 (G.c qdw.t2)
  have f25 : G.Pos (G.R d) (G.R (G.R d)) b := G.gpq f20 (G.c rdv.v0) (G.c rdw.v1) f24 (G.c bdwv.v1)
  have f26 : G.Pos (G.R d) (G.R (G.R d)) d := G.gpp (G.c f21) (G.d qdv.t1) f24 (G.d nd) (G.d qdv.o2)
  have f27 : G.Pos (G.R d) (G.R e) b := G.gpq f7 f19 f25 (G.c tde.t1) f26
  have f28 : G.Pos (G.R w) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldw.v0
  have f29 : G.Pos (G.R a) (G.R w) (G.R d) := G.rotP rfl rfl rfl ldw.u0
  have f30 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.d3
  have f31 : G.Pos w (G.R a) (G.R w) := G.gpp ldw.v1 (G.c nw) (G.d f2) qdw.t2 (G.c qdw.o2)
  have f32 : G.Pos (G.R a) (G.R w) a := G.gpp f30 (G.d cw.d3) (G.c f31) f14 f17
  have f33 : G.Pos (G.R a) (G.R w) d := G.gpp f32 (G.c ldw.v0) (G.c f31) (G.d cd.c2) (G.d cw.d3)
  have f34 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c ldu.v0) f12 (G.d cd.c2) (G.d cu.d3)
  have f35 : G.Pos (G.R a) d b := G.gpq f34 (G.c cu.d1) (G.d hab.o2) (G.c ldu.v0) f12
  have f36 : G.Pos b w G.O := G.gpq cw.d1 (G.c nb) (G.c hab.o2) cw.d2 hab.t2
  have f37 : G.Pos w (G.R w) b := G.gpq qwu.t2 (G.c f36) (G.c rwu.u1) (G.c nw) (G.c qwu.o2)
  have f38 : G.Pos b (G.R a) (G.R w) := G.gpp cw.d1 (G.c rdw.u1) (G.d f35) (G.d f37) (G.c rdw.u0)
  have f39 : G.Pos (G.R w) d (G.R d) := G.gpp (G.d rdw.u1) (G.c f29) (G.c f33) (G.d rdw.v1) (G.d f38)
  have f40 : G.Pos (G.R d) (G.R w) (G.R e) := G.gpp f20 (G.c tde.t1) (G.d f39) f7 f26
  have f41 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f8
  have f42 : G.Pos (G.R w) (G.R (G.R a)) (G.R (G.R d)) := G.rotP rfl rfl rfl ldw.v1
  have f43 : G.Pos (G.R d) (G.R b) (G.R w) := G.rotP rfl rfl rfl rdw.u0
  have f44 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f45 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f44) (G.d hab.t2) (G.c f10) (G.d nb) (G.d f1)
  have f46 : G.Pos b u (G.R (G.R a)) := G.gpq cu.d1 (G.d f45) (G.d f11) cu.d2 hab.t2
  have f47 : G.Pos b w (G.R (G.R a)) := G.gpq cw.d1 f46 (G.d f11) rwu.u0 cu.d1
  have f48 : G.Pos b (G.R d) (G.R (G.R a)) := G.gpq (G.d f4) f47 (G.d f11) rdw.v0 cw.d1
  have f49 : G.Pos (G.R b) b (G.R d) := G.rotP rfl (G.cube b).symm rfl cd.c3
  have f50 : G.Pos (G.R d) (G.R b) (G.R (G.R a)) := G.gpp f43 (G.c f48) (G.d f49) (G.d f28) (G.c rdw.v1)
  have f51 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f10
  have f52 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f53 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f1
  have f54 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f53) (G.d f10) (G.c f52) (G.d f9) (G.d f44)
  have f55 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f51 (G.d f10) (G.c f52) (G.c f14) f54
  have f56 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f14) (G.d f50) f55 (G.d f8) (G.d f10)
  have f57 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.rotP rfl rfl rfl cw.d1
  have f58 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f14) (G.c f57) f55 (G.d f30) (G.d f10)
  have f59 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R d) := G.gpp f41 (G.c f28) (G.c f42) f56 f58
  have f60 : G.Pos (G.R d) (G.R (G.R a)) (G.R e) := G.gpq (G.d f28) f7 f40 (G.d f59) f20
  have f61 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f1) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f62 : G.Pos (G.R a) (G.R b) d := G.gpp f61 f35 (G.c hab.t2) (G.d cd.c2) (G.d hab.t1)
  have f63 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f64 : G.Pos a d (G.R b) := G.gpq cd.c1 (G.d f61) (G.d f63) cd.c2 hab.t1
  have f65 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp (G.d f55) (G.c f62) (G.c f10) (G.d f64) (G.c f61)
  have f66 : G.Pos (G.R d) (G.R b) d := G.gpp f43 f19 (G.d f49) (G.d f39) (G.c rdw.v1)
  have f67 : G.Pos d (G.R d) (G.R (G.R a)) := G.gpq (G.d f18) (G.d f65) (G.d f16) (G.d f66) (G.d f62)
  have f68 : G.Pos (G.R d) (G.R e) (G.R a) := G.gpq f60 (G.c f18) (G.c f8) (G.c tde.t1) (G.c f67)
  have f69 : G.Pos (G.R d) (G.R e) w := G.gpq f7 (G.d qdw.t1) f23 (G.c tde.t1) f26
  have f70 : G.Pos (G.R d) (G.R e) v := G.gpq f7 (G.d qdv.t1) f24 (G.c tde.t1) f26
  have f71 : G.Pos (G.R d) (G.R (G.R d)) u := G.gpq f20 (G.c bdvu.v0) (G.c bdwu.v1) f24 (G.c bdwv.v1)
  have f72 : G.Pos (G.R d) (G.R e) u := G.gpq f7 (G.d qdu.t1) f71 (G.c tde.t1) f26
  exact ⟨(G.d f4), (G.d f6), cw.d1, cv.d1, cu.d1, (G.d f27), rdw.v0, rdv.v0, rdu.v0, rew.v0, rev.v0, reu.v0, rwv.u0, rwu.u0, rvu.u0, (G.d f68), (G.c ldw.v1), (G.c ldv.v1), (G.c ldu.v1), (G.c lew.v1), (G.c lev.v1), (G.c leu.v1), (G.c lwv.v0), (G.c lwu.v0), (G.c lvu.v0), f69, f70, f72, (G.c bdwv.v0), (G.c bdwu.v0), (G.c bdvu.v0), (G.c bewv.v0), (G.c bewu.v0), (G.c bevu.v0), (G.c bwvu.u0)⟩

/-- Weighted end insertion. Heptagon: a0, b0, w0, v0, u0, e2, d2. -/
theorem sg_no_DsCCC (G : Geo Pt) {a b u v w d e : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nu : G.Pos G.O u (G.R u))
    (nv : G.Pos G.O v (G.R v))
    (nd : G.Pos G.O d (G.R d))
    (hab : Hx G a b)
    (cu : Ccap G a b u)
    (cv : Ccap G a b v)
    (cw : Ccap G a b w)
    (cd : Dcap G a b d)
    (ce : Dcap G a b e)
    (ldu : Sup G a u d)
    (rdu : Sup G b d u)
    (qdu : Hx G u d)
    (bduv : Sup G v d u)
    (bduw : Sup G w d u)
    (ldv : Sup G a v d)
    (rdv : Sup G b d v)
    (qdv : Hx G v d)
    (bdvw : Sup G w d v)
    (ldw : Sup G a w d)
    (rdw : Sup G b d w)
    (luv : Sup G a v u)
    (ruv : Sup G u b v)
    (quv : Hx G u v)
    (buvw : Sup G u w v)
    (luw : Sup G a w u)
    (ruw : Sup G u b w)
    (lvw : Sup G a w v)
    (rvw : Sup G v b w)
    (leu : Sup G a u e)
    (reu : Sup G b e u)
    (qeu : Hx G u e)
    (beuv : Sup G v e u)
    (beuw : Sup G w e u)
    (lev : Sup G a v e)
    (rev : Sup G b e v)
    (bevw : Sup G w e v)
    (lew : Sup G a w e)
    (rew : Sup G b e w)
    (tde : Tri G d e) :
    Hept G a b w v u (G.R (G.R e)) (G.R (G.R d)) := by
  have f0 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f1 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f0
  have f2 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f3 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f2
  have f4 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f5 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f4
  have f6 : G.Pos a v G.O := G.gpq cv.c1 (G.c na) (G.c hab.o1) cv.c2 hab.t1
  have f7 : G.Pos v (G.R v) a := G.gpq quv.t2 (G.c f6) (G.c luv.u1) (G.c nv) (G.c quv.o2)
  have f8 : G.Pos u v (G.R w) := G.gpq ruv.u0 (G.d bduw.v0) ruw.u1 (G.d bduv.u0) (G.d rdu.u0)
  have f9 : G.Pos v (G.R w) a := G.gpq (G.d bdvw.v0) (G.c luv.u0) (G.c ldv.u0) (G.c f8) bduv.u0
  have f10 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f11 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f12 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f13 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f11 (G.d hab.o2) (G.c hab.t2) (G.c f10) (G.c f12)
  have f14 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f15 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f10) (G.c cd.d1) f13 f14 (G.d hab.o2)
  have f16 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f10) (G.d cd.d3) f15 (G.d na) f14
  have f17 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f18 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f17) (G.d hab.t2) (G.c f11) (G.d nb) (G.d f12)
  have f19 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f12) (G.c cd.d1) (G.c hab.t2) f14 (G.d hab.o2)
  have f20 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f18 (G.c f19) (G.c f11) (G.d cd.d2) (G.d hab.t2)
  have f21 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f22 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.gpp f18 (G.c rdw.v1) f20 f21 (G.d cd.d2)
  have f23 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f11
  have f24 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f12
  have f25 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f24) (G.d f11) (G.c f2) (G.d f10) (G.d f17)
  have f26 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f23 (G.d f11) (G.c f2) (G.c f16) f25
  have f27 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f28 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f16) (G.c f22) f26 (G.d f27) (G.d f11)
  have f29 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f30 : G.Pos (G.R b) (G.R (G.R a)) (G.R u) := G.gpp f18 (G.c rdu.v1) f20 f29 (G.d cd.d2)
  have f31 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f32 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f16) (G.c f30) f26 (G.d f31) (G.d f11)
  have f33 : G.Pos a u G.O := G.gpq cu.c1 (G.c na) (G.c hab.o1) cu.c2 hab.t1
  have f34 : G.Pos a d G.O := G.gpq ldu.u0 (G.c na) f33 cd.d3 cu.c2
  have f35 : G.Pos a b d := G.gpp cu.c1 f34 (G.c hab.o1) ldu.u0 f33
  have f36 : G.Pos b (G.R u) a := G.gpq rdu.u1 (G.c cv.c1) (G.c f35) ruv.v0 rdv.u0
  have f37 : G.Pos b (G.R v) a := G.gpq rdv.u1 (G.c cu.c1) (G.c f35) (G.c ruv.u1) rdu.u0
  have f38 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f17
  have f39 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f40 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f38) (G.d f2) (G.c f23) (G.d f39) (G.d f24)
  have f41 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f42 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f12) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f43 : G.Pos a d (G.R b) := G.gpq f35 (G.d f42) (G.d f41) cd.d3 hab.t1
  have f44 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f45 : G.Pos (G.R b) a (G.R v) := G.gpp (G.c f41) (G.c rdv.v1) (G.d f43) f44 (G.d cd.d2)
  have f46 : G.Pos a (G.R v) (G.R (G.R b)) := G.gpq (G.d f37) (G.c f40) (G.c f3) (G.c f45) (G.d f41)
  have f47 : G.Pos b (G.R a) (G.R u) := G.gpp cd.d1 f36 (G.c hab.t1) rdu.u1 (G.c f35)
  have f48 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f16 (G.c ce.d1) f13 (G.d ce.d3) (G.d hab.t1)
  have f49 : G.Pos (G.R a) (G.R u) e := G.gpp f31 (G.c ce.d1) (G.c f47) f48 f13
  have f50 : G.Pos (G.R a) (G.R u) a := G.gpp f31 (G.d ce.d3) f49 f16 f48
  have f51 : G.Pos u (G.R u) a := G.gpq qdu.t1 (G.c f33) (G.c ldu.u0) (G.c nu) (G.c qdu.o1)
  have f52 : G.Pos a d (G.R u) := G.gpq ldu.u0 (G.d f50) (G.d f51) cd.d3 cu.c2
  have f53 : G.Pos d (G.R v) a := G.gpp bduv.v1 (G.d ldu.u0) bduv.v0 (G.c f52) (G.c qdu.t1)
  have f54 : G.Pos (G.R v) a (G.R u) := G.gpp (G.c f37) (G.c bduv.v1) (G.c f53) (G.d ruv.v1) (G.d rdv.u1)
  have f55 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f36) f46 (G.c f3) (G.c f54) (G.d f37)
  have f56 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f36) (G.d f23) (G.c f3) (G.c f32) f55
  have f57 : G.Pos a v (G.R (G.R a)) := G.gpq cv.c1 (G.c f32) f56 luv.u1 (G.d f36)
  have f58 : G.Pos a (G.R w) (G.R (G.R e)) := G.gpq (G.d f9) (G.d f5) lev.u2 (G.c f28) f57
  have f59 : G.Pos b (G.R w) a := G.gpq rdw.u1 (G.c cu.c1) (G.c f35) (G.c ruw.u1) rdu.u0
  have f60 : G.Pos d (G.R w) a := G.gpp bduw.v1 (G.d ldu.u0) bduw.v0 (G.c f52) (G.c qdu.t1)
  have f61 : G.Pos (G.R w) a (G.R v) := G.gpp (G.c f59) (G.c bdvw.v1) (G.c f60) (G.d rvw.v1) (G.d rdw.u1)
  have f62 : G.Pos a (G.R v) (G.R (G.R e)) := G.gpq (G.d f7) f58 lev.u2 (G.c f61) (G.d f9)
  have f63 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f64 : G.Pos b (G.R a) (G.R v) := G.gpp cd.d1 f37 (G.c hab.t1) rdv.u1 (G.c f35)
  have f65 : G.Pos (G.R a) (G.R v) e := G.gpp f63 (G.c ce.d1) (G.c f64) f48 f13
  have f66 : G.Pos (G.R a) (G.R v) a := G.gpp f63 (G.d ce.d3) f65 f16 f48
  have f67 : G.Pos a u (G.R v) := G.gpq luv.u0 (G.d f53) (G.d f7) ldu.u0 ldv.u0
  have f68 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpq cu.c2 f62 leu.u2 (G.d f66) f67
  have f69 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f10
  have f70 : G.Pos a G.O (G.R (G.R e)) := G.gpq (G.c na) (G.d f5) f68 (G.d f69) (G.d f16)
  have f71 : G.Pos a b (G.R (G.R e)) := G.gpp (G.c hab.o1) (G.c f1) (G.c f3) f70 (G.d f38)
  have f72 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f73 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f72
  have f74 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f75 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f74
  have f76 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq hab.t1 f55 (G.c f3) (G.d f50) (G.d f36)
  have f77 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpp (G.d f16) (G.c f73) f76 (G.d f75) (G.d f23)
  have f78 : G.Pos a G.O (G.R (G.R d)) := G.gpq (G.c na) (G.d f75) f77 (G.d f69) (G.d f16)
  have f79 : G.Pos a b (G.R (G.R d)) := G.gpp (G.c hab.o1) (G.c f73) (G.c f3) f78 (G.d f38)
  have f80 : G.Pos a d (G.R (G.R b)) := G.gpq f35 f46 (G.c f3) (G.d f53) (G.d f37)
  have f81 : G.Pos a (G.R u) (G.R (G.R d)) := G.gpq (G.d f50) (G.d f75) f77 (G.c f32) (G.d f16)
  have f82 : G.Pos a d (G.R (G.R d)) := G.gpp f52 (G.c f73) f80 f81 f55
  have f83 : G.Pos (G.R d) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl tde.t1
  have f84 : G.Pos b (G.R a) u := G.gpp cd.d1 (G.c cu.c1) (G.c hab.t1) rdu.u0 (G.c f35)
  have f85 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp f48 (G.c f84) f13 (G.c leu.v0) (G.c ce.d1)
  have f86 : G.Pos (G.R a) (G.R d) a := G.gpp f74 (G.d cu.c2) (G.c ldu.v1) f16 f85
  have f87 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f16) (G.c f72) f26 (G.d f74) (G.d f11)
  have f88 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f86) (G.d f75) f77 (G.c f87) (G.d f16)
  have f89 : G.Pos (G.R d) (G.R (G.R d)) (G.R e) := G.rotP rfl rfl rfl tde.t0
  have f90 : G.Pos (G.R (G.R d)) d (G.R (G.R e)) := G.rotP rfl (G.cube d).symm rfl f89
  have f91 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f92 : G.Pos (G.R a) (G.R d) d := G.gpp f74 (G.c ldu.v0) (G.c ldu.v1) f15 f85
  have f93 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdu.t2
  have f94 : G.Pos G.O u (G.R a) := G.gpq (G.d f33) (G.c f14) na qdu.o1 (G.d f34)
  have f95 : G.Pos (G.R a) (G.R d) G.O := G.gpp f74 (G.d f94) (G.c ldu.v1) (G.c f10) f85
  have f96 : G.Pos G.O (G.R d) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qdu.o2
  have f97 : G.Pos (G.R u) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl qdu.t1
  have f98 : G.Pos G.O (G.R u) (G.R d) := G.rotP G.RO.symm rfl rfl qdu.o1
  have f99 : G.Pos (G.R d) (G.R (G.R u)) d := G.gpp (G.c f96) (G.d qdu.t2) (G.c f97) (G.d nd) (G.d f98)
  have f100 : G.Pos (G.R a) (G.R v) (G.R d) := G.rotP rfl rfl rfl ldv.u0
  have f101 : G.Pos (G.R v) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bduv.u1
  have f102 : G.Pos (G.R d) (G.R (G.R u)) (G.R a) := G.gpp f99 (G.d f100) (G.c f101) (G.c f92) (G.d qdv.t2)
  have f103 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f93 (G.c f95) f102 (G.c f91) (G.c f96)
  have f104 : G.Pos (G.R d) (G.R (G.R d)) d := G.gpp (G.c f91) (G.c f92) f103 (G.d nd) (G.c f95)
  have f105 : G.Pos (G.R (G.R d)) a (G.R (G.R e)) := G.gpp (G.d f82) (G.c f83) (G.d f88) f90 (G.c f104)
  have f106 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rew.v1
  have f107 : G.Pos (G.R (G.R e)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f106
  have f108 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.v1
  have f109 : G.Pos (G.R (G.R d)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f108
  have f110 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rev.v1
  have f111 : G.Pos (G.R (G.R e)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f110
  have f112 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.v1
  have f113 : G.Pos (G.R (G.R d)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f112
  have f114 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl reu.v1
  have f115 : G.Pos (G.R (G.R e)) b u := G.rotP rfl (G.cube b).symm (G.cube u).symm f114
  have f116 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.v1
  have f117 : G.Pos (G.R (G.R d)) b u := G.rotP rfl (G.cube b).symm (G.cube u).symm f116
  have f118 : G.Pos u (G.R a) (G.R u) := G.gpp ldu.v0 (G.c nu) (G.c f94) qdu.t1 (G.c qdu.o1)
  have f119 : G.Pos (G.R a) (G.R u) d := G.gpp f50 (G.c ldu.v0) (G.c f118) (G.d cd.d3) (G.d cu.c2)
  have f120 : G.Pos (G.R a) (G.R u) (G.R (G.R d)) := G.rotP rfl rfl rfl ldu.u1
  have f121 : G.Pos (G.R u) (G.R (G.R d)) d := G.gpp (G.c f81) (G.c f119) (G.c f120) (G.d f52) (G.c f50)
  have f122 : G.Pos d (G.R (G.R d)) b := G.gpq (G.d f121) (G.d f35) (G.c rdu.u1) (G.c f82) (G.c f52)
  have f123 : G.Pos (G.R u) (G.R d) v := G.gpp (G.c f98) (G.d bduv.u1) (G.c qdu.t2) (G.d quv.o2) (G.d qdu.o2)
  have f124 : G.Pos v e (G.R d) := G.gpp beuv.u1 (G.c ldv.u1) (G.c lev.u0) (G.d f123) (G.c luv.u1)
  have f125 : G.Pos (G.R a) (G.R u) (G.R d) := G.rotP rfl rfl rfl ldu.u0
  have f126 : G.Pos (G.R a) (G.R d) e := G.gpp f86 (G.c leu.v0) (G.c ldu.v1) (G.d ce.d3) (G.d cu.c2)
  have f127 : G.Pos (G.R d) e (G.R u) := G.gpq (G.d f124) (G.d f125) (G.c f123) (G.c f126) (G.d ldv.v1)
  have f128 : G.Pos (G.R b) (G.R d) u := G.rotP rfl rfl (G.cube u).symm rdu.u2
  have f129 : G.Pos a u (G.R b) := G.gpq cu.c1 (G.d f42) (G.d f41) cu.c2 hab.t1
  have f130 : G.Pos u e (G.R d) := G.gpp (G.d reu.v0) (G.c ldu.u1) (G.c leu.u0) (G.d f128) (G.c f129)
  have f131 : G.Pos e (G.R d) b := G.gpq (G.c f127) (G.c reu.u0) (G.c reu.u1) (G.c f130) (G.c qeu.t1)
  have f132 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f133 : G.Pos (G.R a) (G.R b) u := G.gpp f42 (G.c f84) (G.c hab.t2) (G.d cu.c2) (G.d hab.t1)
  have f134 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp f132 (G.c ldu.v2) f133 f120 (G.c f118)
  have f135 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f136 : G.Pos (G.R a) (G.R b) (G.R d) := G.gpp f132 (G.c ldu.v1) f133 f125 (G.c f118)
  have f137 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f2 (G.d f12) (G.c f11) (G.c f39) (G.c f17)
  have f138 : G.Pos (G.R b) (G.R d) G.O := G.gpp f135 (G.d f12) (G.c f136) (G.c f39) f137
  have f139 : G.Pos (G.R b) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.u1
  have f140 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f93 (G.c f138) (G.c f139) (G.c f91) (G.c f96)
  have f141 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f72 (G.c f134) (G.c f11) (G.d f140) (G.c f136)
  have f142 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f75 (G.d f11) (G.c f141) (G.c f16) f26
  have f143 : G.Pos a u (G.R (G.R a)) := G.gpq cu.c1 (G.c f32) f56 (G.d f51) (G.d f36)
  have f144 : G.Pos (G.R (G.R a)) (G.R (G.R d)) u := G.gpp f75 (G.c f85) f142 (G.d f143) (G.c f16)
  have f145 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f18) (G.d f13) cd.d2 hab.t2
  have f146 : G.Pos a d (G.R (G.R a)) := G.gpq f35 (G.c f32) f56 f52 (G.d f36)
  have f147 : G.Pos (G.R (G.R a)) (G.R (G.R b)) d := G.gpp f23 (G.c f15) f25 (G.d f146) (G.c f16)
  have f148 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f23 (G.d f145) f147 (G.d f56) (G.d f146)
  have f149 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f39) (G.d hab.t2) f137 (G.d nb) (G.d f12)
  have f150 : G.Pos b (G.R v) (G.R (G.R b)) := G.gpp (G.c f44) (G.d f3) f37 (G.d f149) f41
  have f151 : G.Pos b d (G.R (G.R b)) := G.gpp rdv.u1 (G.d f3) (G.c f35) f150 f37
  have f152 : G.Pos b (G.R (G.R a)) u := G.gpq f145 cu.c3 rdu.u0 (G.d f148) f151
  have f153 : G.Pos (G.R (G.R a)) (G.R (G.R d)) b := G.gpp f144 (G.c f13) f142 (G.c f152) (G.c f85)
  have f154 : G.Pos (G.R a) (G.R (G.R d)) b := G.gpq f120 (G.c f84) (G.c f47) (G.c ldu.v2) (G.c f118)
  have f155 : G.Pos b e (G.R (G.R a)) := G.gpq ce.d1 (G.d f18) (G.d f13) ce.d2 hab.t2
  have f156 : G.Pos b e (G.R (G.R d)) := G.gpq ce.d1 (G.d f153) (G.d f154) f155 (G.d f13)
  have f157 : G.Pos (G.R (G.R a)) b (G.R d) := G.gpp (G.c f13) (G.c f72) (G.c f18) (G.d f74) (G.d f11)
  have f158 : G.Pos b (G.R d) (G.R (G.R d)) := G.gpq (G.d f131) (G.d f153) f156 (G.c f157) f155
  have f159 : G.Pos (G.R (G.R d)) b (G.R (G.R e)) := G.gpp (G.c f122) (G.c f83) (G.d f158) f90 (G.c f104)
  have f160 : G.Pos (G.R e) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl bevw.v1
  have f161 : G.Pos (G.R (G.R e)) w v := G.rotP rfl (G.cube w).symm (G.cube v).symm f160
  have f162 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvw.v1
  have f163 : G.Pos (G.R (G.R d)) w v := G.rotP rfl (G.cube w).symm (G.cube v).symm f162
  have f164 : G.Pos (G.R e) (G.R (G.R w)) (G.R (G.R u)) := G.rotP rfl rfl rfl beuw.v1
  have f165 : G.Pos (G.R (G.R e)) w u := G.rotP rfl (G.cube w).symm (G.cube u).symm f164
  have f166 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduw.v1
  have f167 : G.Pos (G.R (G.R d)) w u := G.rotP rfl (G.cube w).symm (G.cube u).symm f166
  have f168 : G.Pos b (G.R a) w := G.gpp cd.d1 (G.c cw.c1) (G.c hab.t1) rdw.u0 (G.c f35)
  have f169 : G.Pos (G.R a) (G.R (G.R a)) w := G.gpp f48 (G.c f168) f13 (G.c lew.v0) (G.c ce.d1)
  have f170 : G.Pos a w (G.R (G.R a)) := G.gpq cw.c1 (G.c f32) f56 luw.u1 (G.d f36)
  have f171 : G.Pos (G.R (G.R a)) (G.R (G.R d)) w := G.gpp f75 (G.c f169) f142 (G.d f170) (G.c f16)
  have f172 : G.Pos (G.R u) (G.R (G.R a)) d := G.rotP rfl rfl (G.cube d).symm ldu.v2
  have f173 : G.Pos (G.R u) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldu.v0
  have f174 : G.Pos (G.R u) (G.R (G.R a)) v := G.gpp f173 (G.d bduv.u1) f172 f123 (G.c qdu.t2)
  have f175 : G.Pos b (G.R a) v := G.gpp cd.d1 (G.c cv.c1) (G.c hab.t1) rdv.u0 (G.c f35)
  have f176 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp f48 (G.c f175) f13 (G.c lev.v0) (G.c ce.d1)
  have f177 : G.Pos v d (G.R (G.R a)) := G.gpq ldv.v0 (G.d f174) (G.d f176) bduv.u1 luv.v1
  have f178 : G.Pos d (G.R (G.R a)) w := G.gpq (G.d f172) (G.c bdvw.u0) (G.c bduw.u1) (G.c f177) (G.c bduv.u1)
  have f179 : G.Pos w d (G.R (G.R d)) := G.gpq ldw.v0 (G.d f171) ldw.v2 (G.d f178) (G.d f169)
  have f180 : G.Pos b d G.O := G.gpq cd.d1 (G.c nb) (G.c hab.o2) cd.d2 hab.t2
  have f181 : G.Pos d (G.R d) b := G.gpq qdu.t2 (G.c f180) (G.c rdu.u1) (G.c nd) (G.c qdu.o2)
  have f182 : G.Pos d (G.R b) (G.R d) := G.gpp rdu.v1 f181 (G.c cd.d2) qdu.t2 (G.c rdu.u1)
  have f183 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R u)) := G.gpp f72 (G.c rdu.v2) f20 f139 (G.c f182)
  have f184 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f185 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f12) (G.c ce.d1) (G.c hab.t2) f184 (G.d hab.o2)
  have f186 : G.Pos (G.R b) (G.R (G.R a)) e := G.gpp f18 (G.c f185) (G.c f11) (G.d ce.d2) (G.d hab.t2)
  have f187 : G.Pos (G.R b) (G.R (G.R u)) w := G.rotP rfl rfl (G.cube w).symm ruw.v2
  have f188 : G.Pos (G.R b) (G.R (G.R a)) w := G.gpp f183 (G.c rew.v0) f186 f187 (G.c reu.v2)
  have f189 : G.Pos (G.R (G.R a)) w (G.R d) := G.gpp (G.c f169) (G.c f72) (G.c f188) (G.d f74) (G.d f11)
  have f190 : G.Pos w (G.R d) (G.R (G.R d)) := G.gpq ldw.v1 (G.d f171) ldw.v2 (G.c f189) (G.d f169)
  have f191 : G.Pos (G.R (G.R d)) w (G.R (G.R e)) := G.gpp (G.d f179) (G.c f83) (G.d f190) f90 (G.c f104)
  have f192 : G.Pos (G.R e) (G.R (G.R v)) (G.R (G.R u)) := G.rotP rfl rfl rfl beuv.v1
  have f193 : G.Pos (G.R (G.R e)) v u := G.rotP rfl (G.cube v).symm (G.cube u).symm f192
  have f194 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduv.v1
  have f195 : G.Pos (G.R (G.R d)) v u := G.rotP rfl (G.cube v).symm (G.cube u).symm f194
  have f196 : G.Pos (G.R (G.R a)) (G.R (G.R d)) v := G.gpp f75 (G.c f176) f142 (G.d f57) (G.c f16)
  have f197 : G.Pos v d (G.R (G.R d)) := G.gpq ldv.v0 (G.d f196) ldv.v2 f177 (G.d f176)
  have f198 : G.Pos (G.R b) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm ruv.v2
  have f199 : G.Pos (G.R b) (G.R (G.R a)) v := G.gpp f183 (G.c rev.v0) f186 f198 (G.c reu.v2)
  have f200 : G.Pos (G.R (G.R a)) v (G.R d) := G.gpp (G.c f176) (G.c f72) (G.c f199) (G.d f74) (G.d f11)
  have f201 : G.Pos v (G.R d) (G.R (G.R d)) := G.gpq ldv.v1 (G.d f196) ldv.v2 (G.c f200) (G.d f176)
  have f202 : G.Pos (G.R (G.R d)) v (G.R (G.R e)) := G.gpp (G.d f197) (G.c f83) (G.d f201) f90 (G.c f104)
  have f203 : G.Pos (G.R u) (G.R d) u := G.gpp (G.c f98) (G.d qdu.t1) (G.c qdu.t2) (G.d nu) (G.d qdu.o2)
  have f204 : G.Pos (G.R u) (G.R (G.R a)) u := G.gpp f173 (G.d qdu.t1) f172 f203 (G.c qdu.t2)
  have f205 : G.Pos u d (G.R (G.R a)) := G.gpq ldu.v0 (G.d f204) (G.d f85) qdu.t1 f118
  have f206 : G.Pos u d (G.R (G.R d)) := G.gpq ldu.v0 (G.d f144) ldu.v2 f205 (G.d f85)
  have f207 : G.Pos (G.R b) (G.R d) e := G.gpp f128 (G.c f185) (G.c f136) (G.c reu.v0) (G.c f133)
  have f208 : G.Pos (G.R b) (G.R (G.R a)) u := G.gpp f72 (G.c reu.v0) f186 f128 f207
  have f209 : G.Pos (G.R (G.R a)) u (G.R d) := G.gpp (G.c f85) (G.c f72) (G.c f208) (G.d f74) (G.d f11)
  have f210 : G.Pos u (G.R d) (G.R (G.R d)) := G.gpq ldu.v1 (G.d f144) ldu.v2 (G.c f209) (G.d f85)
  have f211 : G.Pos (G.R (G.R d)) u (G.R (G.R e)) := G.gpp (G.d f206) (G.c f83) (G.d f210) f90 (G.c f104)
  exact ⟨cw.c1, cv.c1, cu.c1, f71, f79, lvw.u0, luw.u0, lew.u2, ldw.u2, luv.u0, lev.u2, ldv.u2, leu.u2, ldu.u2, (G.c f105), (G.c rvw.u0), (G.c ruw.u0), (G.c f107), (G.c f109), (G.c ruv.u0), (G.c f111), (G.c f113), (G.c f115), (G.c f117), (G.c f159), (G.c buvw.u0), (G.c f161), (G.c f163), (G.c f165), (G.c f167), (G.c f191), (G.c f193), (G.c f195), (G.c f202), (G.c f211)⟩

/-- Weighted end insertion. Cap families exchanged. Heptagon: b0, a1, w0, v0, u0, e0, d0. -/
theorem sg_no_DDDCs (G : Geo Pt) {a b u v w d e : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nu : G.Pos G.O u (G.R u))
    (nv : G.Pos G.O v (G.R v))
    (nw : G.Pos G.O w (G.R w))
    (nd : G.Pos G.O d (G.R d))
    (hab : Hx G a b)
    (cu : Dcap G a b u)
    (cv : Dcap G a b v)
    (cw : Dcap G a b w)
    (cd : Ccap G a b d)
    (ce : Ccap G a b e)
    (lwv : Sup G a v w)
    (rwv : Sup G b w v)
    (qwv : Hx G v w)
    (bwvu : Sup G u w v)
    (bwvd : Sup G d w v)
    (lwu : Sup G a u w)
    (rwu : Sup G b w u)
    (qwu : Hx G u w)
    (bwud : Sup G d w u)
    (lwd : Sup G a d w)
    (rwd : Sup G b w d)
    (qwd : Hx G d w)
    (lvu : Sup G a u v)
    (rvu : Sup G b v u)
    (qvu : Hx G u v)
    (bvud : Sup G d v u)
    (lvd : Sup G a d v)
    (rvd : Sup G b v d)
    (qvd : Hx G d v)
    (lud : Sup G a d u)
    (rud : Sup G b u d)
    (qud : Hx G d u)
    (bwve : Sup G e w v)
    (bwue : Sup G e w u)
    (lwe : Sup G a e w)
    (rwe : Sup G b w e)
    (qwe : Hx G e w)
    (bvue : Sup G e v u)
    (lve : Sup G a e v)
    (rve : Sup G b v e)
    (lue : Sup G a e u)
    (rue : Sup G b u e)
    (tde : Tri G d e) :
    Hept G b (G.R a) w v u e d := by
  have f0 : G.Pos a d G.O := G.gpq cd.c1 (G.c na) (G.c hab.o1) cd.c2 hab.t1
  have f1 : G.Pos a u G.O := G.gpq lud.u0 (G.c na) f0 cu.d3 cd.c2
  have f2 : G.Pos a b u := G.gpp cd.c1 f1 (G.c hab.o1) lud.u0 f0
  have f3 : G.Pos b (G.R a) e := G.gpp cu.d1 (G.c ce.c1) (G.c hab.t1) rue.u0 (G.c f2)
  have f4 : G.Pos b (G.R a) d := G.gpp cu.d1 (G.c cd.c1) (G.c hab.t1) rud.u0 (G.c f2)
  have f5 : G.Pos (G.R v) (G.R (G.R b)) u := G.rotP rfl rfl (G.cube u).symm rvu.v2
  have f6 : G.Pos (G.R v) (G.R (G.R b)) (G.R u) := G.rotP rfl rfl rfl rvu.v0
  have f7 : G.Pos v (G.R v) u := G.gpq qvu.t2 (G.d qvu.o1) (G.c qvu.t1) (G.c nv) (G.c qvu.o2)
  have f8 : G.Pos G.O (G.R u) (G.R v) := G.rotP G.RO.symm rfl rfl qvu.o1
  have f9 : G.Pos (G.R u) (G.R v) u := G.gpp (G.c f8) (G.d qvu.t1) (G.c qvu.t2) (G.d nu) (G.d qvu.o2)
  have f10 : G.Pos (G.R v) (G.R (G.R b)) v := G.gpp f5 (G.d qvu.t2) f6 (G.c f7) (G.c f9)
  have f11 : G.Pos (G.R v) (G.R (G.R b)) w := G.gpp f10 (G.d bwvu.v1) f6 (G.d qwv.t1) (G.d qvu.t2)
  have f12 : G.Pos (G.R v) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl rvu.v1
  have f13 : G.Pos (G.R v) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl qvu.t2
  have f14 : G.Pos (G.R b) (G.R v) (G.R (G.R b)) := G.rotP rfl rfl rfl cv.d2
  have f15 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f16 : G.Pos (G.R b) (G.R (G.R a)) (G.R v) := G.rotP rfl rfl rfl cv.d1
  have f17 : G.Pos (G.R a) G.O w := G.gpp (G.d na) (G.c cw.d1) (G.d hab.o2) (G.d cw.d3) (G.d hab.t1)
  have f18 : G.Pos (G.R a) (G.R b) w := G.gpp (G.c f15) (G.c cw.d1) (G.c hab.t2) f17 (G.d hab.o2)
  have f19 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f20 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f21 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f20) (G.d hab.t2) (G.c f19) (G.d nb) (G.d f15)
  have f22 : G.Pos (G.R b) (G.R (G.R a)) w := G.gpp f21 (G.c f18) (G.c f19) (G.d cw.d2) (G.d hab.t2)
  have f23 : G.Pos (G.R b) (G.R v) (G.R a) := G.gpq f16 (G.c f18) (G.c f19) (G.c rwv.v1) f22
  have f24 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f25 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f26 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f25 (G.d f15) (G.c f19) (G.c f24) (G.c f20)
  have f27 : G.Pos (G.R b) (G.R v) G.O := G.gpp f14 (G.d f15) f23 (G.c f24) f26
  have f28 : G.Pos (G.R b) (G.R v) (G.R (G.R u)) := G.rotP rfl rfl rfl rvu.u1
  have f29 : G.Pos G.O (G.R v) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl nv
  have f30 : G.Pos G.O (G.R v) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qvu.o2
  have f31 : G.Pos (G.R v) (G.R (G.R v)) (G.R b) := G.gpq f13 (G.c f27) (G.c f28) (G.c f29) (G.c f30)
  have f32 : G.Pos (G.R v) (G.R (G.R b)) (G.R (G.R v)) := G.gpp f12 f31 (G.c f14) f13 (G.c f28)
  have f33 : G.Pos (G.R (G.R b)) (G.R (G.R v)) b := G.rotP rfl rfl (G.cube b).symm f14
  have f34 : G.Pos (G.R v) (G.R w) (G.R (G.R v)) := G.rotP rfl rfl rfl qwv.t1
  have f35 : G.Pos G.O (G.R v) (G.R w) := G.rotP G.RO.symm rfl rfl qwv.o1
  have f36 : G.Pos (G.R v) (G.R (G.R v)) w := G.gpq f34 (G.d qwv.o2) (G.c qwv.t2) (G.c f29) (G.c f35)
  have f37 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.rotP rfl rfl rfl cw.d1
  have f38 : G.Pos (G.R b) (G.R w) (G.R (G.R v)) := G.rotP rfl rfl rfl rwv.u1
  have f39 : G.Pos b w G.O := G.gpq cw.d1 (G.c nb) (G.c hab.o2) cw.d2 hab.t2
  have f40 : G.Pos w (G.R w) b := G.gpq qwu.t2 (G.c f39) (G.c rwu.u1) (G.c nw) (G.c qwu.o2)
  have f41 : G.Pos w (G.R b) (G.R w) := G.gpp rwu.v1 f40 (G.c cw.d2) qwu.t2 (G.c rwu.u1)
  have f42 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f37 (G.c rwv.v2) f22 f38 (G.c f41)
  have f43 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f44 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R w)) := G.rotP rfl rfl rfl lwv.v1
  have f45 : G.Pos (G.R (G.R v)) a w := G.rotP rfl (G.cube a).symm (G.cube w).symm f44
  have f46 : G.Pos (G.R v) (G.R (G.R a)) w := G.rotP rfl rfl (G.cube w).symm lwv.v2
  have f47 : G.Pos (G.R (G.R v)) a (G.R w) := G.rotP rfl (G.cube a).symm rfl f46
  have f48 : G.Pos G.O (G.R w) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qwv.o2
  have f49 : G.Pos (G.R w) (G.R (G.R v)) w := G.gpp (G.c f48) (G.d qwv.t2) (G.c f34) (G.d nw) (G.d f35)
  have f50 : G.Pos (G.R (G.R v)) a (G.R b) := G.gpp f45 (G.d f38) f47 (G.d rwv.v2) (G.c f49)
  have f51 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f19
  have f52 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f53 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f19 (G.d hab.o2) (G.c hab.t2) (G.c f52) (G.c f15)
  have f54 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c cu.d1) (G.d hab.o2) (G.d cu.d3) (G.d hab.t1)
  have f55 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp (G.c f52) (G.c cu.d1) f53 f54 (G.d hab.o2)
  have f56 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f52) (G.d cu.d3) f55 (G.d na) f54
  have f57 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f15
  have f58 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f57) (G.d f19) (G.c f25) (G.d f52) (G.d f20)
  have f59 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f51 (G.d f19) (G.c f25) (G.c f56) f58
  have f60 : G.Pos (G.R b) (G.R (G.R v)) b := G.gpq f42 (G.c f43) f21 (G.d f50) (G.d f59)
  have f61 : G.Pos (G.R v) (G.R (G.R a)) (G.R w) := G.rotP rfl rfl rfl lwv.v0
  have f62 : G.Pos (G.R v) (G.R (G.R a)) G.O := G.gpp f61 (G.d qwv.o2) f46 (G.c f35) (G.c qwv.t2)
  have f63 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f61 (G.c f29) f62 f34 (G.c f35)
  have f64 : G.Pos (G.R (G.R b)) a (G.R (G.R v)) := G.rotP rfl (G.cube a).symm rfl f16
  have f65 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.d3
  have f66 : G.Pos (G.R (G.R a)) G.O (G.R w) := G.gpp (G.d f52) (G.c f37) (G.d f20) (G.d f65) (G.d f19)
  have f67 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R w) := G.gpp (G.c f57) (G.c f37) (G.c f25) f66 (G.d f20)
  have f68 : G.Pos (G.R w) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rwv.v1
  have f69 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f20
  have f70 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f69) (G.d f25) (G.c f51) (G.d f24) (G.d f57)
  have f71 : G.Pos (G.R b) (G.R w) (G.R (G.R b)) := G.rotP rfl rfl rfl cw.d2
  have f72 : G.Pos (G.R (G.R b)) a (G.R w) := G.gpp f70 (G.c f67) (G.c f51) (G.d f71) (G.d f25)
  have f73 : G.Pos (G.R (G.R b)) (G.R (G.R v)) (G.R (G.R a)) := G.gpq f64 (G.c f67) (G.c f51) (G.c f68) f72
  have f74 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f24) (G.d hab.t2) f26 (G.d nb) (G.d f15)
  have f75 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f25
  have f76 : G.Pos (G.R (G.R b)) b (G.R w) := G.gpq f75 (G.d f71) f72 (G.c f74) f70
  have f77 : G.Pos (G.R (G.R b)) (G.R (G.R v)) (G.R b) := G.gpp f33 (G.d f71) (G.c f68) (G.c f74) f76
  have f78 : G.Pos (G.R (G.R v)) b (G.R (G.R a)) := G.gpp (G.c f60) (G.c f73) (G.c f33) (G.d f42) (G.c f77)
  have f79 : G.Pos (G.R (G.R v)) b (G.R v) := G.gpp (G.c f60) (G.d f63) f78 (G.c f31) (G.d f42)
  have f80 : G.Pos (G.R (G.R v)) w (G.R (G.R b)) := G.gpq (G.d rwv.u2) (G.d f32) (G.c f33) (G.c f36) f79
  have f81 : G.Pos w (G.R (G.R b)) d := G.gpq (G.d f11) (G.c bwvd.u2) (G.c bwvd.u1) (G.c f80) (G.d f36)
  have f82 : G.Pos (G.R w) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rwe.v0
  have f83 : G.Pos (G.R w) (G.R (G.R b)) d := G.rotP rfl rfl (G.cube d).symm rwd.v2
  have f84 : G.Pos (G.R w) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rwv.v2
  have f85 : G.Pos (G.R w) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rwv.v0
  have f86 : G.Pos w (G.R w) v := G.gpp (G.c nw) (G.c rwv.u0) f40 (G.d qwv.o1) (G.c f39)
  have f87 : G.Pos (G.R v) (G.R w) v := G.gpp (G.c f35) (G.d qwv.t1) (G.c qwv.t2) (G.d nv) (G.d qwv.o2)
  have f88 : G.Pos (G.R w) (G.R (G.R b)) w := G.gpp f84 (G.d qwv.t2) f85 (G.c f86) (G.c f87)
  have f89 : G.Pos G.O w (G.R b) := G.gpq (G.d f39) f15 nb (G.c f17) hab.o2
  have f90 : G.Pos (G.R b) (G.R (G.R b)) w := G.gpp (G.c f24) (G.c f18) f26 (G.d f89) (G.d f15)
  have f91 : G.Pos w (G.R e) (G.R (G.R b)) := G.gpq rwe.v1 (G.d f88) (G.d f90) qwe.t2 f41
  have f92 : G.Pos (G.R (G.R b)) d (G.R e) := G.gpp (G.c f81) (G.c f82) (G.c f83) (G.d f91) (G.c f88)
  have f93 : G.Pos w (G.R e) d := G.gpp bwve.v0 (G.c rwd.u0) (G.c rwe.u1) (G.c bwvd.u0) (G.c rwv.u0)
  have f94 : G.Pos d v (G.R e) := G.gpq bwvd.u0 tde.t1 (G.d f93) qvd.t1 qwd.t1
  have f95 : G.Pos G.O (G.R d) (G.R w) := G.rotP G.RO.symm rfl rfl qwd.o1
  have f96 : G.Pos (G.R d) (G.R w) d := G.gpp (G.c f95) (G.d qwd.t1) (G.c qwd.t2) (G.d nd) (G.d qwd.o2)
  have f97 : G.Pos w (G.R w) d := G.gpp (G.c nw) (G.c rwd.u0) f40 (G.d qwd.o1) (G.c f39)
  have f98 : G.Pos d v (G.R w) := G.gpq bwvd.u0 (G.d f96) (G.d f97) qvd.t1 qwd.t1
  have f99 : G.Pos (G.R (G.R b)) a (G.R (G.R w)) := G.rotP rfl (G.cube a).symm rfl f37
  have f100 : G.Pos (G.R (G.R b)) (G.R (G.R w)) v := G.rotP rfl rfl (G.cube v).symm f38
  have f101 : G.Pos (G.R w) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl rwu.v1
  have f102 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl qwu.t2
  have f103 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp f56 (G.c cv.d1) f53 (G.d cv.d3) (G.d hab.t1)
  have f104 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp f103 (G.c f4) f53 (G.c lvd.v0) (G.c cv.d1)
  have f105 : G.Pos (G.R a) (G.R w) a := G.gpp f65 (G.d cd.c2) (G.c lwd.v1) f56 f104
  have f106 : G.Pos (G.R a) (G.R w) w := G.gpp f105 (G.c lwd.v0) (G.c lwd.v1) (G.d cw.d3) (G.d cd.c2)
  have f107 : G.Pos (G.R b) (G.R w) (G.R v) := G.rotP rfl rfl rfl rwv.u0
  have f108 : G.Pos (G.R a) (G.R v) (G.R w) := G.rotP rfl rfl rfl lwv.u0
  have f109 : G.Pos (G.R w) (G.R a) (G.R b) := G.gpq (G.c f106) (G.c f107) (G.d f41) (G.d f108) (G.d qwv.t2)
  have f110 : G.Pos (G.R b) (G.R w) G.O := G.gpp f71 (G.d f15) (G.d f109) (G.c f24) f26
  have f111 : G.Pos (G.R b) (G.R w) (G.R (G.R u)) := G.rotP rfl rfl rfl rwu.u1
  have f112 : G.Pos G.O (G.R w) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl nw
  have f113 : G.Pos G.O (G.R w) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qwu.o2
  have f114 : G.Pos (G.R w) (G.R (G.R w)) (G.R b) := G.gpq f102 (G.c f110) (G.c f111) (G.c f112) (G.c f113)
  have f115 : G.Pos (G.R w) (G.R (G.R b)) (G.R (G.R w)) := G.gpp f101 f114 (G.c f71) f102 (G.c f111)
  have f116 : G.Pos (G.R (G.R b)) a v := G.gpp f99 (G.c f84) f72 f100 (G.c f115)
  have f117 : G.Pos v (G.R (G.R b)) d := G.gpq (G.d f84) (G.d lvd.u0) (G.c f98) (G.d f116) (G.c lwv.u1)
  have f118 : G.Pos d b (G.R e) := G.gpp (G.d rvd.u0) (G.c f92) (G.d cd.c3) f94 (G.d f117)
  have f119 : G.Pos d b (G.R d) := G.gpp (G.d rvd.u0) tde.t1 f118 qvd.t1 f94
  have f120 : G.Pos (G.R w) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl rwd.v1
  have f121 : G.Pos (G.R b) b (G.R d) := G.rotP rfl (G.cube b).symm rfl cd.c3
  have f122 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R d)) := G.rotP rfl rfl rfl f121
  have f123 : G.Pos (G.R (G.R b)) w (G.R (G.R d)) := G.gpp (G.c f90) (G.c f120) (G.c f88) f122 (G.d f71)
  have f124 : G.Pos (G.R (G.R b)) d (G.R (G.R d)) := G.gpp (G.c f81) (G.c f120) (G.c f83) f123 (G.c f88)
  have f125 : G.Pos (G.R w) (G.R (G.R b)) (G.R d) := G.rotP rfl rfl rfl rwd.v0
  have f126 : G.Pos w (G.R d) (G.R (G.R b)) := G.gpq rwd.v1 (G.d f88) (G.d f90) qwd.t2 f41
  have f127 : G.Pos (G.R (G.R b)) d (G.R d) := G.gpp (G.c f81) (G.c f125) (G.c f83) (G.d f126) (G.c f88)
  have f128 : G.Pos (G.R d) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl tde.t1
  have f129 : G.Pos (G.R (G.R d)) d e := G.rotP rfl (G.cube d).symm (G.cube e).symm f128
  have f130 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f131 : G.Pos v (G.R u) (G.R w) := G.gpq (G.d bwvu.v0) (G.d f87) (G.d f86) qvu.t2 qwv.t1
  have f132 : G.Pos (G.R w) (G.R (G.R d)) v := G.rotP rfl rfl (G.cube v).symm bwvd.v2
  have f133 : G.Pos b v G.O := G.gpq cv.d1 (G.c nb) (G.c hab.o2) cv.d2 hab.t2
  have f134 : G.Pos v (G.R v) b := G.gpq qvu.t2 (G.c f133) (G.c rvu.u1) (G.c nv) (G.c qvu.o2)
  have f135 : G.Pos v (G.R b) (G.R v) := G.gpp rvu.v1 f134 (G.c cv.d2) qvu.t2 (G.c rvu.u1)
  have f136 : G.Pos (G.R b) (G.R w) v := G.gpp f107 (G.c rwv.v0) (G.c f41) (G.c f135) (G.c rwv.v1)
  have f137 : G.Pos (G.R b) (G.R w) (G.R u) := G.rotP rfl rfl rfl rwu.u0
  have f138 : G.Pos b u G.O := G.gpq cu.d1 (G.c nb) (G.c hab.o2) cu.d2 hab.t2
  have f139 : G.Pos u (G.R u) b := G.gpq qud.t2 (G.c f138) (G.c rud.u1) (G.c nu) (G.c qud.o2)
  have f140 : G.Pos u (G.R b) (G.R u) := G.gpp rud.v1 f139 (G.c cu.d2) qud.t2 (G.c rud.u1)
  have f141 : G.Pos (G.R b) (G.R w) u := G.gpp f137 (G.c rwu.v0) (G.c f41) (G.c f140) (G.c rwu.v1)
  have f142 : G.Pos w (G.R w) u := G.gpq qwu.t2 (G.d qwu.o1) (G.c qwu.t1) (G.c nw) (G.c qwu.o2)
  have f143 : G.Pos u v (G.R w) := G.gpq bwvu.u0 (G.d f141) (G.d f142) (G.d rvu.v0) (G.d rwu.v0)
  have f144 : G.Pos v (G.R w) b := G.gpq (G.d f136) (G.c rvu.u0) (G.c cv.d2) (G.c f143) rvu.v0
  have f145 : G.Pos v (G.R u) (G.R (G.R d)) := G.gpp f131 (G.c rvd.u2) (G.c rvu.u1) (G.d f132) f144
  have f146 : G.Pos v (G.R d) (G.R (G.R d)) := G.gpp bvud.v1 (G.c rvd.u2) (G.c rvd.u1) f145 (G.c rvu.u1)
  have f147 : G.Pos (G.R d) (G.R (G.R d)) d := G.gpp (G.c f130) (G.d qvd.t1) (G.c f146) (G.d nd) (G.d qvd.o2)
  have f148 : G.Pos d e (G.R (G.R b)) := G.gpq tde.t0 (G.c f124) (G.c f127) (G.c f129) (G.d f147)
  have f149 : G.Pos d b e := G.gpp f119 f148 (G.d cd.c3) tde.t0 (G.c f127)
  have f150 : G.Pos (G.R w) (G.R (G.R d)) (G.R v) := G.rotP rfl rfl rfl bwvd.v0
  have f151 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f15) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f152 : G.Pos a d (G.R b) := G.gpq cd.c1 (G.d f151) (G.d f43) cd.c2 hab.t1
  have f153 : G.Pos (G.R a) G.O v := G.gpp (G.d na) (G.c cv.d1) (G.d hab.o2) (G.d cv.d3) (G.d hab.t1)
  have f154 : G.Pos (G.R a) (G.R b) v := G.gpp (G.c f15) (G.c cv.d1) (G.c hab.t2) f153 (G.d hab.o2)
  have f155 : G.Pos (G.R b) (G.R (G.R a)) v := G.gpp f21 (G.c f154) (G.c f19) (G.d cv.d2) (G.d hab.t2)
  have f156 : G.Pos (G.R b) (G.R w) d := G.rotP rfl rfl (G.cube d).symm rwd.u2
  have f157 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f37 (G.c rvd.v0) f155 f156 f136
  have f158 : G.Pos (G.R b) (G.R (G.R v)) d := G.gpq f42 (G.d f152) f157 (G.d f50) (G.d f59)
  have f159 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.d3
  have f160 : G.Pos (G.R (G.R a)) (G.R (G.R v)) a := G.rotP rfl rfl (G.cube a).symm f159
  have f161 : G.Pos (G.R (G.R v)) d (G.R (G.R a)) := G.gpq (G.d lvd.u2) (G.d f42) (G.c f160) (G.c f158) f50
  have f162 : G.Pos (G.R (G.R v)) d (G.R v) := G.gpp (G.c f158) (G.d f63) f161 (G.c f31) (G.d f42)
  have f163 : G.Pos (G.R d) (G.R w) (G.R v) := G.rotP rfl rfl rfl bwvd.u0
  have f164 : G.Pos (G.R w) d (G.R v) := G.gpp (G.c f97) (G.c f163) (G.c f96) (G.d qwv.t2) (G.d qwd.t2)
  have f165 : G.Pos (G.R v) (G.R (G.R d)) (G.R (G.R v)) := G.rotP rfl rfl rfl qvd.t2
  have f166 : G.Pos (G.R v) (G.R (G.R d)) d := G.gpq (G.d f150) (G.d f162) (G.d f164) f165 f34
  have f167 : G.Pos (G.R b) (G.R v) (G.R (G.R d)) := G.rotP rfl rfl rfl rvd.u1
  have f168 : G.Pos (G.R (G.R b)) (G.R (G.R v)) d := G.rotP rfl rfl (G.cube d).symm f167
  have f169 : G.Pos (G.R v) (G.R (G.R b)) d := G.rotP rfl rfl (G.cube d).symm rvd.v2
  have f170 : G.Pos d (G.R (G.R d)) (G.R (G.R v)) := G.gpq (G.d f166) (G.d f168) (G.c f162) (G.c f124) (G.d f169)
  have f171 : G.Pos (G.R b) (G.R v) (G.R d) := G.rotP rfl rfl rfl rvd.u0
  have f172 : G.Pos G.O (G.R d) (G.R v) := G.rotP G.RO.symm rfl rfl qvd.o1
  have f173 : G.Pos (G.R v) (G.R (G.R v)) (G.R d) := G.gpp (G.c f29) (G.c f171) f31 (G.d f172) (G.c f27)
  have f174 : G.Pos (G.R (G.R v)) d (G.R d) := G.gpp (G.d bwvd.u2) (G.c f173) f162 (G.d bwvd.v2) (G.c f36)
  have f175 : G.Pos d e (G.R (G.R v)) := G.gpq tde.t0 f170 (G.c f174) (G.c f129) (G.d f147)
  have f176 : G.Pos G.O v (G.R b) := G.gpq (G.d f133) f15 nb (G.c f153) hab.o2
  have f177 : G.Pos (G.R b) (G.R (G.R b)) v := G.gpp (G.c f24) (G.c f154) f26 (G.d f176) (G.d f15)
  have f178 : G.Pos (G.R (G.R b)) v (G.R (G.R d)) := G.gpp (G.c f177) (G.c f120) (G.c f84) f122 (G.d f71)
  have f179 : G.Pos v (G.R (G.R d)) d := G.gpq (G.d f132) f117 (G.c f98) (G.c f178) (G.d f84)
  have f180 : G.Pos d v e := G.gpp qvd.t1 (G.c f129) (G.d f179) tde.t0 (G.d f147)
  have f181 : G.Pos (G.R v) (G.R (G.R a)) v := G.gpp f61 (G.d qwv.t1) f46 f87 (G.c qwv.t2)
  have f182 : G.Pos b u (G.R (G.R a)) := G.gpq cu.d1 (G.d f21) (G.d f53) cu.d2 hab.t2
  have f183 : G.Pos b v (G.R (G.R a)) := G.gpq cv.d1 f182 (G.d f53) rvu.u0 cu.d1
  have f184 : G.Pos b (G.R d) G.O := G.gpq rwd.u1 (G.c nb) f39 (G.c f121) cw.d2
  have f185 : G.Pos (G.R d) (G.R w) b := G.gpp (G.c f95) (G.d rwd.u1) (G.c qwd.t2) (G.c f184) (G.d qwd.o2)
  have f186 : G.Pos (G.R w) b (G.R v) := G.gpp (G.c f40) (G.c f163) (G.c f185) (G.d qwv.t2) (G.d qwd.t2)
  have f187 : G.Pos (G.R v) (G.R (G.R a)) b := G.gpp f61 (G.c f134) f181 (G.d f186) f87
  have f188 : G.Pos (G.R (G.R a)) (G.R (G.R v)) v := G.gpp (G.d f78) (G.c f181) (G.c f63) (G.d f183) (G.c f187)
  have f189 : G.Pos (G.R d) (G.R (G.R a)) (G.R w) := G.rotP rfl rfl rfl lwd.v0
  have f190 : G.Pos b w (G.R (G.R a)) := G.gpq cw.d1 f182 (G.d f53) rwu.u0 cu.d1
  have f191 : G.Pos w (G.R d) (G.R (G.R a)) := G.gpp bwvd.v1 (G.c f190) (G.c rwd.u1) (G.d f46) (G.c rwv.u1)
  have f192 : G.Pos (G.R d) (G.R (G.R a)) G.O := G.gpp f189 (G.d qwd.o2) (G.c f191) (G.c f95) (G.c qwd.t2)
  have f193 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpp f192 (G.d qwd.t1) (G.c f191) (G.d nd) (G.d qwd.o2)
  have f194 : G.Pos v w (G.R (G.R a)) := G.gpq lwv.v0 (G.d f155) (G.d f103) (G.d rwv.v0) (G.d f154)
  have f195 : G.Pos w (G.R (G.R a)) d := G.gpp (G.c f194) (G.c rwd.u0) (G.c f190) (G.c bwvd.u0) (G.c rwv.u0)
  have f196 : G.Pos d v (G.R (G.R a)) := G.gpq bwvd.u0 (G.d f193) (G.d f195) qvd.t1 qwd.t1
  have f197 : G.Pos a u (G.R b) := G.gpq f2 (G.d f151) (G.d f43) cu.d3 hab.t1
  have f198 : G.Pos (G.R a) (G.R b) u := G.gpp (G.c f15) (G.c cu.d1) (G.c hab.t2) f54 (G.d hab.o2)
  have f199 : G.Pos (G.R b) (G.R (G.R a)) u := G.gpp f21 (G.c f198) (G.c f19) (G.d cu.d2) (G.d hab.t2)
  have f200 : G.Pos (G.R b) (G.R (G.R v)) u := G.gpq f42 (G.d f197) f199 (G.d f50) (G.d f59)
  have f201 : G.Pos (G.R (G.R v)) u (G.R (G.R a)) := G.gpq (G.d lvu.u2) (G.d f42) (G.c f160) (G.c f200) f50
  have f202 : G.Pos w (G.R (G.R a)) u := G.gpp (G.c f194) (G.c rwu.u0) (G.c f190) (G.c bwvu.u0) (G.c rwv.u0)
  have f203 : G.Pos u v (G.R (G.R a)) := G.gpq bwvu.u0 (G.d f199) (G.d f202) (G.d rvu.v0) (G.d rwu.v0)
  have f204 : G.Pos u v (G.R (G.R v)) := G.gpq lvu.v0 (G.c f201) lvu.v2 f203 (G.d f55)
  have f205 : G.Pos v (G.R (G.R v)) d := G.gpq (G.d f188) (G.c bvud.u0) (G.c f196) (G.c f204) (G.c f203)
  have f206 : G.Pos d (G.R a) e := G.gpp lvd.v0 f175 lvd.v2 f180 (G.d f205)
  have f207 : G.Pos v (G.R v) (G.R (G.R d)) := G.gpq qvu.t2 (G.d f132) f145 (G.d f87) f131
  have f208 : G.Pos (G.R d) (G.R v) (G.R (G.R d)) := G.rotP rfl rfl rfl qvd.t1
  have f209 : G.Pos (G.R v) (G.R (G.R d)) w := G.gpp (G.c f207) (G.d bwvd.v1) (G.c f208) (G.d qwv.t1) (G.d qvd.t2)
  have f210 : G.Pos (G.R (G.R b)) (G.R (G.R v)) (G.R (G.R d)) := G.gpp f77 (G.c f120) (G.c f68) f122 (G.d f71)
  have f211 : G.Pos (G.R (G.R v)) w (G.R (G.R d)) := G.gpp (G.c f36) (G.c f210) f80 (G.d f165) (G.d f32)
  have f212 : G.Pos w (G.R (G.R d)) d := G.gpq (G.d f209) (G.c bwvd.u2) (G.c bwvd.u1) (G.c f211) (G.d f36)
  have f213 : G.Pos d w e := G.gpp bwvd.u0 (G.c f129) (G.d f212) f180 (G.d f179)
  have f214 : G.Pos (G.R b) (G.R u) (G.R (G.R d)) := G.rotP rfl rfl rfl rud.u1
  have f215 : G.Pos (G.R (G.R b)) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm f214
  have f216 : G.Pos (G.R d) (G.R w) (G.R (G.R u)) := G.rotP rfl rfl rfl bwud.u1
  have f217 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl bwvu.v1
  have f218 : G.Pos (G.R b) (G.R (G.R a)) (G.R u) := G.rotP rfl rfl rfl cu.d1
  have f219 : G.Pos (G.R b) (G.R u) (G.R (G.R b)) := G.rotP rfl rfl rfl cu.d2
  have f220 : G.Pos (G.R b) (G.R u) a := G.gpq f218 (G.d f70) (G.d f59) f219 f25
  have f221 : G.Pos (G.R b) (G.R w) a := G.gpq f37 f220 (G.d f59) f137 f218
  have f222 : G.Pos (G.R w) (G.R (G.R v)) d := G.gpp (G.d f47) (G.c f156) (G.c f38) (G.d lwd.u1) (G.c f221)
  have f223 : G.Pos (G.R w) (G.R (G.R u)) d := G.gpp f217 (G.c f156) (G.c f111) f222 (G.c f38)
  have f224 : G.Pos (G.R w) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm bwvu.v2
  have f225 : G.Pos (G.R (G.R u)) d (G.R d) := G.gpp (G.d bvud.u2) (G.d f216) (G.c f223) (G.d bvud.v2) (G.c f224)
  have f226 : G.Pos d e (G.R (G.R u)) := G.gpq tde.t0 (G.d f215) (G.c f225) f148 (G.c f127)
  have f227 : G.Pos (G.R e) (G.R w) (G.R (G.R u)) := G.rotP rfl rfl rfl bwue.u1
  have f228 : G.Pos (G.R (G.R u)) d (G.R e) := G.gpp (G.d bvud.u2) (G.d f227) (G.c f223) (G.d bvue.v2) (G.c f224)
  have f229 : G.Pos d u (G.R e) := G.gpq bwud.u0 tde.t1 (G.d f93) qud.t1 qwd.t1
  have f230 : G.Pos d u (G.R (G.R u)) := G.gpq bvud.u0 (G.c f228) bvud.u2 f229 f94
  have f231 : G.Pos d u e := G.gpp qud.t1 f226 f230 tde.t0 (G.c f225)
  exact ⟨cw.d1, cv.d1, cu.d1, f3, f4, rwv.u0, rwu.u0, rwe.u0, rwd.u0, rvu.u0, rve.u0, rvd.u0, rue.u0, rud.u0, (G.c f149), (G.c lwv.v0), (G.c lwu.v0), (G.c lwe.v0), (G.c lwd.v0), (G.c lvu.v0), (G.c lve.v0), (G.c lvd.v0), (G.c lue.v0), (G.c lud.v0), (G.c f206), (G.c bwvu.u0), (G.c bwve.u0), (G.c bwvd.u0), (G.c bwue.u0), (G.c bwud.u0), (G.c f213), (G.c bvue.u0), (G.c bvud.u0), (G.c f180), (G.c f231)⟩

/-- Nested pairs on both sides of an opposite orbit. Heptagon: b2, a0, x0, z0, d2, w2, y2. -/
theorem sg_no_CsDCs (G : Geo Pt) {a b x y z w d : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nx : G.Pos G.O x (G.R x))
    (ny : G.Pos G.O y (G.R y))
    (nw : G.Pos G.O w (G.R w))
    (nd : G.Pos G.O d (G.R d))
    (hab : Hx G a b)
    (cx : Ccap G a b x)
    (cy : Ccap G a b y)
    (cz : Ccap G a b z)
    (cw : Ccap G a b w)
    (cd : Dcap G a b d)
    (lxd : Sup G a d x)
    (rxd : Sup G x b d)
    (qxd : Hx G x d)
    (bxdy : Sup G x y d)
    (lxy : Sup G a y x)
    (rxy : Sup G x b y)
    (qxy : Hx G x y)
    (ldy : Sup G a y d)
    (rdy : Sup G b d y)
    (qdy : Hx G y d)
    (lzd : Sup G a d z)
    (rzd : Sup G z b d)
    (qzd : Hx G z d)
    (bzdy : Sup G z y d)
    (lzy : Sup G a y z)
    (rzy : Sup G z b y)
    (bxdw : Sup G x w d)
    (lxw : Sup G a w x)
    (rxw : Sup G x b w)
    (qxw : Hx G x w)
    (ldw : Sup G a w d)
    (rdw : Sup G b d w)
    (qdw : Hx G w d)
    (bzdw : Sup G z w d)
    (lzw : Sup G a w z)
    (txz : Tri G x z)
    (tyw : Tri G y w) :
    Hept G (G.R (G.R b)) a x z (G.R (G.R d)) (G.R (G.R w)) (G.R (G.R y)) := by
  have f0 : G.Pos a y G.O := G.gpq cy.c1 (G.c na) (G.c hab.o1) cy.c2 hab.t1
  have f1 : G.Pos a d G.O := G.gpq ldy.u0 (G.c na) f0 cd.d3 cy.c2
  have f2 : G.Pos a b d := G.gpp cy.c1 f1 (G.c hab.o1) ldy.u0 f0
  have f3 : G.Pos b (G.R y) a := G.gpq rdy.u1 (G.c cx.c1) (G.c f2) (G.c rxy.u1) (G.c rxd.u0)
  have f4 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f5 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f4
  have f6 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f7 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f8 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f7
  have f9 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f10 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f11 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f10
  have f12 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f5) (G.d f6) (G.c f8) (G.d f9) (G.d f11)
  have f13 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f6
  have f14 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f15 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f10) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f16 : G.Pos a d (G.R b) := G.gpq f2 (G.d f15) (G.d f14) cd.d3 hab.t1
  have f17 : G.Pos (G.R b) b (G.R y) := G.rotP rfl (G.cube b).symm rfl cy.c3
  have f18 : G.Pos (G.R b) a (G.R y) := G.gpp (G.c f14) (G.c rdy.v1) (G.d f16) f17 (G.d cd.d2)
  have f19 : G.Pos a (G.R y) (G.R (G.R b)) := G.gpq (G.d f3) (G.c f12) (G.c f13) (G.c f18) (G.d f14)
  have f20 : G.Pos (G.R x) (G.R y) (G.R d) := G.rotP rfl rfl rfl bxdy.u0
  have f21 : G.Pos b d G.O := G.gpq cd.d1 (G.c nb) (G.c hab.o2) cd.d2 hab.t2
  have f22 : G.Pos d (G.R d) b := G.gpq qdy.t2 (G.c f21) (G.c rdy.u1) (G.c nd) (G.c qdy.o2)
  have f23 : G.Pos b (G.R d) a := G.gpq (G.d f22) (G.c cx.c1) (G.c f2) (G.c rxd.u1) (G.c rxd.u0)
  have f24 : G.Pos (G.R a) (G.R d) (G.R x) := G.rotP rfl rfl rfl lxd.u0
  have f25 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f26 : G.Pos d (G.R a) (G.R d) := G.gpp lxd.v1 (G.c nd) (G.d f25) qxd.t2 (G.c qxd.o2)
  have f27 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl cx.c2
  have f28 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f29 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f7 (G.d hab.o2) (G.c hab.t2) (G.c f28) (G.c f10)
  have f30 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f28) (G.c cd.d1) f29 f25 (G.d hab.o2)
  have f31 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f28) (G.d cd.d3) f30 (G.d na) f25
  have f32 : G.Pos (G.R a) (G.R x) a := G.gpp f27 (G.d cd.d3) (G.c lxd.v1) f31 f30
  have f33 : G.Pos (G.R a) (G.R d) a := G.gpp f24 (G.d cd.d3) (G.c f26) f32 (G.c lxd.v1)
  have f34 : G.Pos b (G.R a) (G.R d) := G.gpp cd.d1 f23 (G.c hab.t1) (G.d f22) (G.c f2)
  have f35 : G.Pos (G.R d) a (G.R x) := G.gpp (G.c f23) (G.c f24) (G.c f33) (G.d rxd.v1) (G.d f34)
  have f36 : G.Pos (G.R x) (G.R y) a := G.gpp f20 (G.d lxy.u1) (G.c qxy.t2) (G.d f35) (G.c bxdy.v1)
  have f37 : G.Pos y (G.R y) a := G.gpq qxy.t2 (G.c f0) (G.c lxy.u1) (G.c ny) (G.c qxy.o2)
  have f38 : G.Pos a x (G.R x) := G.gpq lxy.u0 (G.d f32) lxy.u1 cx.c2 cy.c2
  have f39 : G.Pos a x (G.R y) := G.gpq lxy.u0 (G.d f36) (G.d f37) f38 lxy.u1
  have f40 : G.Pos a x (G.R (G.R b)) := G.gpq cx.c1 f19 (G.c f13) f39 (G.d f3)
  have f41 : G.Pos a z (G.R x) := G.gpq lzy.u0 (G.d f32) lxy.u1 cz.c2 cy.c2
  have f42 : G.Pos a z (G.R y) := G.gpq lzy.u0 (G.d f36) (G.d f37) f41 lxy.u1
  have f43 : G.Pos a z (G.R (G.R b)) := G.gpq cz.c1 f19 (G.c f13) f42 (G.d f3)
  have f44 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f45 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f44
  have f46 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.v1
  have f47 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f48 : G.Pos (G.R (G.R a)) G.O (G.R d) := G.gpp (G.d f28) (G.c f44) (G.d f4) (G.d f47) (G.d f7)
  have f49 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R d) := G.gpp (G.c f11) (G.c f44) (G.c f6) f48 (G.d f4)
  have f50 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f51 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f12 (G.c f49) (G.c f8) (G.d f50) (G.d f6)
  have f52 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f53 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R w)) := G.rotP rfl rfl rfl f52
  have f54 : G.Pos (G.R (G.R b)) a (G.R (G.R w)) := G.gpp f12 (G.c f46) f51 f53 (G.d f50)
  have f55 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R y)) := G.rotP rfl rfl rfl rdy.v1
  have f56 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R y)) := G.rotP rfl rfl rfl f17
  have f57 : G.Pos (G.R (G.R b)) a (G.R (G.R y)) := G.gpp f12 (G.c f55) f51 f56 (G.d f50)
  have f58 : G.Pos (G.R x) (G.R b) (G.R d) := G.rotP rfl rfl rfl rxd.u0
  have f59 : G.Pos (G.R (G.R x)) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl f58
  have f60 : G.Pos (G.R a) (G.R (G.R a)) x := G.gpp f31 (G.c lxd.v0) f30 (G.d cx.c2) (G.d cd.d3)
  have f61 : G.Pos (G.R a) (G.R d) x := G.gpp f47 (G.c lxd.v0) (G.c f26) f60 f30
  have f62 : G.Pos (G.R (G.R a)) (G.R (G.R x)) a := G.rotP rfl rfl (G.cube a).symm f27
  have f63 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl cy.c2
  have f64 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R x)) := G.rotP rfl rfl rfl lxy.v1
  have f65 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f4) (G.d hab.t2) (G.c f7) (G.d nb) (G.d f10)
  have f66 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f10) (G.c cd.d1) (G.c hab.t2) f25 (G.d hab.o2)
  have f67 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f65 (G.c f66) (G.c f7) (G.d cd.d2) (G.d hab.t2)
  have f68 : G.Pos (G.R b) (G.R (G.R a)) (G.R y) := G.gpp f65 (G.c rdy.v1) f67 f17 (G.d cd.d2)
  have f69 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f11) (G.d f7) (G.c f6) (G.d f28) (G.d f4)
  have f70 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f8 (G.d f7) (G.c f6) (G.c f31) f69
  have f71 : G.Pos (G.R (G.R a)) a (G.R y) := G.gpp (G.c f31) (G.c f68) f70 (G.d f63) (G.d f7)
  have f72 : G.Pos (G.R (G.R a)) (G.R (G.R x)) (G.R a) := G.gpp f62 (G.d f63) (G.c f64) (G.c f31) f71
  have f73 : G.Pos (G.R a) (G.R b) (G.R x) := G.rotP rfl rfl rfl cx.c1
  have f74 : G.Pos (G.R a) (G.R x) b := G.gpq f73 (G.c cd.d1) (G.c hab.t2) (G.c lxd.v1) f66
  have f75 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f65) (G.d f29) cd.d2 hab.t2
  have f76 : G.Pos b (G.R x) (G.R (G.R a)) := G.gpq (G.d f74) f75 (G.d f29) rxd.v0 cd.d1
  have f77 : G.Pos (G.R b) b (G.R x) := G.rotP rfl (G.cube b).symm rfl cx.c3
  have f78 : G.Pos (G.R d) (G.R (G.R a)) (G.R x) := G.rotP rfl rfl rfl lxd.v0
  have f79 : G.Pos (G.R x) (G.R b) (G.R (G.R a)) := G.gpp f58 (G.c f76) (G.d f77) (G.d f78) (G.c rxd.v1)
  have f80 : G.Pos (G.R (G.R a)) a (G.R x) := G.gpp (G.c f31) (G.d f79) f70 (G.d f27) (G.d f7)
  have f81 : G.Pos b (G.R x) a := G.gpq (G.d f74) (G.c f2) (G.c hab.t1) rxd.v0 cd.d1
  have f82 : G.Pos a (G.R x) (G.R (G.R b)) := G.gpq (G.d f81) f19 (G.c f13) (G.d f36) (G.d f3)
  have f83 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f81) (G.d f8) (G.c f13) (G.c f80) f82
  have f84 : G.Pos a x (G.R (G.R a)) := G.gpq cx.c1 (G.c f80) f83 f38 (G.d f81)
  have f85 : G.Pos (G.R (G.R a)) (G.R (G.R x)) x := G.gpp f62 (G.c f60) f72 (G.d f84) (G.c f31)
  have f86 : G.Pos a y (G.R (G.R a)) := G.gpq cy.c1 (G.c f80) f83 lxy.u1 (G.d f81)
  have f87 : G.Pos a (G.R a) (G.R (G.R x)) := G.gpq cy.c2 (G.d f62) lxy.u2 (G.d f31) f86
  have f88 : G.Pos (G.R a) (G.R (G.R x)) x := G.gpq (G.d f72) (G.d cx.c2) f60 (G.c f87) f31
  have f89 : G.Pos (G.R d) (G.R (G.R a)) x := G.rotP rfl rfl (G.cube x).symm lxd.v2
  have f90 : G.Pos x (G.R d) (G.R (G.R x)) := G.gpq (G.d f61) (G.d f85) (G.d f88) (G.d f89) (G.d f60)
  have f91 : G.Pos (G.R b) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl rxd.v0
  have f92 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R x)) := G.rotP rfl rfl rfl f77
  have f93 : G.Pos (G.R d) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl qxd.t2
  have f94 : G.Pos (G.R b) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl rxd.v1
  have f95 : G.Pos (G.R (G.R x)) (G.R (G.R b)) (G.R d) := G.gpp f59 (G.c f91) (G.d f92) (G.c f93) (G.c f94)
  have f96 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R x)) := G.rotP rfl rfl rfl lxd.v1
  have f97 : G.Pos (G.R (G.R d)) a x := G.rotP rfl (G.cube a).symm (G.cube x).symm f96
  have f98 : G.Pos (G.R (G.R d)) a (G.R (G.R x)) := G.rotP rfl (G.cube a).symm rfl f78
  have f99 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c lxd.v0) f25 (G.d cx.c2) (G.d cd.d3)
  have f100 : G.Pos (G.R a) x b := G.gpq f99 (G.c cd.d1) (G.d hab.o2) (G.c lxd.v0) f25
  have f101 : G.Pos (G.R a) (G.R b) x := G.gpp f15 f100 (G.c hab.t2) (G.d cx.c2) (G.d hab.t1)
  have f102 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f47
  have f103 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f104 : G.Pos G.O (G.R d) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qxd.o2
  have f105 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f96 (G.c f103) (G.d f48) f93 (G.c f104)
  have f106 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f31) (G.c f44) f70 (G.d f47) (G.d f7)
  have f107 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f102 (G.d f47) (G.c f105) (G.c f31) f106
  have f108 : G.Pos (G.R (G.R a)) (G.R (G.R d)) x := G.gpp f102 (G.c f60) f107 (G.d f84) (G.c f31)
  have f109 : G.Pos b (G.R x) x := G.gpq (G.d f74) (G.c rxd.u0) (G.d f100) rxd.v0 cd.d1
  have f110 : G.Pos b (G.R (G.R d)) a := G.gpq rxd.v2 (G.c cx.c1) f81 (G.c rxd.u2) f109
  have f111 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpq hab.t1 (G.d f102) (G.d f110) (G.d f31) f83
  have f112 : G.Pos (G.R a) (G.R (G.R d)) x := G.gpq (G.d f107) (G.d cx.c2) f60 (G.c f111) f31
  have f113 : G.Pos a x (G.R b) := G.gpq cx.c1 (G.d f15) (G.d f14) cx.c2 hab.t1
  have f114 : G.Pos (G.R b) (G.R (G.R a)) x := G.gpp (G.d f70) (G.c f101) (G.c f7) (G.d f113) (G.c f15)
  have f115 : G.Pos x (G.R b) (G.R (G.R d)) := G.gpq (G.d f101) (G.d f108) (G.d f112) (G.d f114) (G.d f60)
  have f116 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq (G.d f15) (G.d f102) f111 (G.c f70) (G.d f31)
  have f117 : G.Pos (G.R (G.R d)) x (G.R (G.R x)) := G.gpq f97 (G.d f94) f98 (G.d f115) (G.d f116)
  have f118 : G.Pos (G.R (G.R x)) (G.R (G.R b)) x := G.gpp f59 (G.d f90) f95 (G.d f117) (G.c f93)
  have f119 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f6 (G.d f10) (G.c f7) (G.c f9) (G.c f4)
  have f120 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f9) (G.d hab.t2) f119 (G.d nb) (G.d f10)
  have f121 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpp (G.c f17) (G.d f13) f3 (G.d f120) f14
  have f122 : G.Pos b (G.R x) (G.R (G.R b)) := G.gpp rxy.v1 (G.d f13) f81 f121 f3
  have f123 : G.Pos (G.R x) (G.R (G.R b)) x := G.gpp (G.c f82) (G.c f109) (G.c f122) (G.d f38) (G.c f81)
  have f124 : G.Pos (G.R x) (G.R (G.R x)) (G.R (G.R z)) := G.rotP rfl rfl rfl txz.t1
  have f125 : G.Pos (G.R (G.R x)) x z := G.rotP rfl (G.cube x).symm (G.cube z).symm f124
  have f126 : G.Pos G.O (G.R x) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl nx
  have f127 : G.Pos (G.R x) (G.R d) (G.R (G.R x)) := G.rotP rfl rfl rfl qxd.t1
  have f128 : G.Pos G.O (G.R x) (G.R d) := G.rotP G.RO.symm rfl rfl qxd.o1
  have f129 : G.Pos (G.R x) (G.R (G.R x)) d := G.gpq f127 (G.d qxd.o2) (G.c qxd.t2) (G.c f126) (G.c f128)
  have f130 : G.Pos (G.R x) (G.R (G.R x)) y := G.gpq f127 (G.c bxdy.v0) (G.c bxdy.v1) f129 (G.c qxd.t2)
  have f131 : G.Pos (G.R x) (G.R (G.R x)) x := G.gpp (G.c f126) (G.d qxy.t1) f130 (G.d nx) (G.d qxy.o2)
  have f132 : G.Pos x z (G.R (G.R b)) := G.gpq txz.t0 (G.d f118) (G.d f123) (G.c f125) (G.d f131)
  have f133 : G.Pos (G.R (G.R b)) x (G.R (G.R d)) := G.rotP rfl (G.cube x).symm rfl f91
  have f134 : G.Pos (G.R b) (G.R d) a := G.gpq f44 (G.d f12) (G.d f70) f50 f6
  have f135 : G.Pos (G.R b) (G.R d) x := G.gpq f44 (G.d f113) f114 f134 (G.d f70)
  have f136 : G.Pos (G.R b) (G.R (G.R b)) x := G.gpq f50 (G.d f113) f135 (G.d f12) f134
  have f137 : G.Pos (G.R (G.R b)) x (G.R d) := G.gpq (G.d f40) (G.d f50) f51 (G.c f136) f12
  have f138 : G.Pos (G.R (G.R b)) x (G.R (G.R w)) := G.gpp (G.c f136) (G.c f46) f137 f53 (G.d f50)
  have f139 : G.Pos (G.R (G.R b)) x (G.R (G.R y)) := G.gpp (G.c f136) (G.c f55) f137 f56 (G.d f50)
  have f140 : G.Pos (G.R b) (G.R (G.R z)) (G.R d) := G.rotP rfl rfl rfl rzd.v0
  have f141 : G.Pos (G.R (G.R b)) z (G.R (G.R d)) := G.rotP rfl (G.cube z).symm rfl f140
  have f142 : G.Pos a z (G.R b) := G.gpq cz.c1 (G.d f15) (G.d f14) cz.c2 hab.t1
  have f143 : G.Pos (G.R a) G.O z := G.gpp (G.d na) (G.c lzd.v0) f25 (G.d cz.c2) (G.d cd.d3)
  have f144 : G.Pos (G.R a) z b := G.gpq f143 (G.c cd.d1) (G.d hab.o2) (G.c lzd.v0) f25
  have f145 : G.Pos (G.R a) (G.R b) z := G.gpp f15 f144 (G.c hab.t2) (G.d cz.c2) (G.d hab.t1)
  have f146 : G.Pos (G.R b) (G.R (G.R a)) z := G.gpp (G.d f70) (G.c f145) (G.c f7) (G.d f142) (G.c f15)
  have f147 : G.Pos (G.R b) (G.R d) z := G.gpq f44 (G.d f142) f146 f134 (G.d f70)
  have f148 : G.Pos (G.R b) (G.R (G.R b)) z := G.gpq f50 (G.d f142) f147 (G.d f12) f134
  have f149 : G.Pos (G.R (G.R b)) z (G.R d) := G.gpq (G.d f43) (G.d f50) f51 (G.c f148) f12
  have f150 : G.Pos (G.R (G.R b)) z (G.R (G.R w)) := G.gpp (G.c f148) (G.c f46) f149 f53 (G.d f50)
  have f151 : G.Pos (G.R (G.R b)) z (G.R (G.R y)) := G.gpp (G.c f148) (G.c f55) f149 f56 (G.d f50)
  have f152 : G.Pos (G.R a) (G.R y) (G.R (G.R d)) := G.rotP rfl rfl rfl ldy.u1
  have f153 : G.Pos b (G.R a) (G.R (G.R d)) := G.gpp (G.d f74) (G.c rxd.u2) (G.d f100) rxd.v2 f109
  have f154 : G.Pos (G.R x) (G.R b) (G.R (G.R d)) := G.rotP rfl rfl rfl rxd.u1
  have f155 : G.Pos (G.R x) (G.R b) d := G.gpp f58 (G.c rxd.v0) (G.d f77) (G.c qxd.t2) (G.c rxd.v1)
  have f156 : G.Pos (G.R x) (G.R b) a := G.gpp f58 (G.d lxd.u1) f155 (G.d f35) (G.c qxd.t2)
  have f157 : G.Pos (G.R b) (G.R (G.R d)) b := G.gpp (G.c f116) f77 (G.c f154) (G.c f14) (G.c f156)
  have f158 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f50
  have f159 : G.Pos (G.R (G.R d)) b (G.R (G.R x)) := G.gpq (G.c f110) (G.d f94) f98 (G.c f157) (G.d f116)
  have f160 : G.Pos (G.R (G.R d)) (G.R b) (G.R (G.R b)) := G.gpq (G.c f157) (G.d f59) (G.c f158) (G.d f94) f159
  have f161 : G.Pos (G.R a) (G.R b) (G.R y) := G.rotP rfl rfl rfl cy.c1
  have f162 : G.Pos b (G.R a) y := G.gpp cd.d1 (G.c cy.c1) (G.c hab.t1) rdy.u0 (G.c f2)
  have f163 : G.Pos (G.R a) (G.R b) y := G.gpp f15 (G.c f162) (G.c hab.t2) (G.d cy.c2) (G.d hab.t1)
  have f164 : G.Pos G.O y (G.R a) := G.gpq (G.d f0) (G.c f25) na qdy.o1 (G.d f1)
  have f165 : G.Pos y (G.R a) (G.R y) := G.gpp lxy.v1 (G.c ny) (G.c f164) qxy.t2 (G.c qxy.o2)
  have f166 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp f161 (G.c ldy.v2) f163 f152 (G.c f165)
  have f167 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R b)) := G.gpq (G.d f153) f160 (G.c f158) (G.d f166) (G.c f157)
  have f168 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl bxdy.v1
  have f169 : G.Pos (G.R a) (G.R d) (G.R (G.R x)) := G.rotP rfl rfl rfl lxd.u1
  have f170 : G.Pos a (G.R d) (G.R (G.R x)) := G.gpq (G.d f33) (G.d f62) f87 (G.c f106) (G.d f31)
  have f171 : G.Pos (G.R (G.R x)) (G.R (G.R d)) (G.R a) := G.gpp (G.d f98) (G.d f169) (G.c f93) (G.d f87) (G.d f170)
  have f172 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R b)) := G.gpq (G.d f152) (G.d f59) f167 (G.d f168) (G.c f171)
  have f173 : G.Pos (G.R d) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdy.t2
  have f174 : G.Pos (G.R a) (G.R y) (G.R d) := G.rotP rfl rfl rfl ldy.u0
  have f175 : G.Pos (G.R a) (G.R b) (G.R d) := G.gpp f161 (G.c ldy.v1) f163 f174 (G.c f165)
  have f176 : G.Pos (G.R b) (G.R d) G.O := G.gpp f50 (G.d f10) (G.c f175) (G.c f9) f119
  have f177 : G.Pos (G.R b) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl rdy.u1
  have f178 : G.Pos G.O (G.R d) (G.R (G.R y)) := G.rotP G.RO.symm rfl rfl qdy.o2
  have f179 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f173 (G.c f176) (G.c f177) (G.c f103) (G.c f178)
  have f180 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R d)) := G.gpp f55 f179 (G.c f50) f173 (G.c f177)
  have f181 : G.Pos G.O d (G.R b) := G.gpq (G.d f21) f10 nb (G.c f25) hab.o2
  have f182 : G.Pos (G.R b) G.O (G.R y) := G.gpp (G.d nb) (G.c rdy.v1) (G.d f181) f17 (G.d cd.d2)
  have f183 : G.Pos (G.R b) (G.R (G.R b)) (G.R y) := G.gpp (G.c f9) (G.c f161) f119 f182 (G.d f10)
  have f184 : G.Pos (G.R d) (G.R (G.R b)) (G.R y) := G.rotP rfl rfl rfl rdy.v0
  have f185 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R w)) := G.gpp (G.c f183) (G.c f46) (G.c f184) f53 (G.d f50)
  have f186 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R w)) := G.gpp (G.d f172) (G.c f46) (G.c f180) f185 (G.c f184)
  have f187 : G.Pos (G.R b) (G.R d) (G.R y) := G.rotP rfl rfl rfl rdy.u0
  have f188 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R y)) := G.rotP rfl rfl rfl f187
  have f189 : G.Pos a y (G.R b) := G.gpq cy.c1 (G.d f15) (G.d f14) cy.c2 hab.t1
  have f190 : G.Pos (G.R b) (G.R (G.R b)) y := G.gpp (G.d f12) (G.c f163) f119 (G.d f189) (G.c f15)
  have f191 : G.Pos (G.R d) (G.R (G.R b)) y := G.rotP rfl rfl (G.cube y).symm rdy.v2
  have f192 : G.Pos (G.R (G.R b)) y (G.R (G.R y)) := G.gpp (G.c f190) (G.c f55) (G.c f191) f56 (G.d f50)
  have f193 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl tyw.t1
  have f194 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R y)) := G.gpp (G.c f183) (G.c f55) (G.c f184) f56 (G.d f50)
  have f195 : G.Pos (G.R y) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl tyw.t0
  have f196 : G.Pos (G.R (G.R y)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f195
  have f197 : G.Pos G.O (G.R y) (G.R (G.R y)) := G.rotP G.RO.symm rfl rfl ny
  have f198 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R y)) := G.rotP rfl rfl rfl qxy.t2
  have f199 : G.Pos (G.R y) (G.R (G.R x)) d := G.rotP rfl rfl (G.cube d).symm bxdy.v2
  have f200 : G.Pos G.O (G.R y) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qxy.o2
  have f201 : G.Pos (G.R y) (G.R (G.R y)) d := G.gpq f198 (G.d qdy.o2) f199 (G.c f197) (G.c f200)
  have f202 : G.Pos (G.R y) (G.R (G.R y)) y := G.gpp (G.c f197) (G.d qdy.t1) f201 (G.d ny) (G.d qdy.o2)
  have f203 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R (G.R w)) := G.gpp (G.d f192) (G.c f193) (G.d f194) f196 (G.c f202)
  have f204 : G.Pos (G.R a) (G.R x) x := G.gpp f27 (G.c lxd.v0) (G.c lxd.v1) f60 f30
  have f205 : G.Pos (G.R (G.R x)) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl f20
  have f206 : G.Pos (G.R b) (G.R (G.R x)) (G.R y) := G.rotP rfl rfl rfl rxy.v0
  have f207 : G.Pos (G.R y) (G.R b) x := G.gpp (G.d f18) (G.d rxy.u1) (G.d f17) (G.d f39) (G.c f3)
  have f208 : G.Pos (G.R y) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl bxdy.v0
  have f209 : G.Pos b (G.R y) G.O := G.gpq rdy.u1 (G.c nb) f21 (G.c f17) cd.d2
  have f210 : G.Pos (G.R y) (G.R (G.R x)) b := G.gpp (G.c f200) (G.d rdy.u1) f199 (G.c f209) (G.d qdy.o2)
  have f211 : G.Pos G.O (G.R y) (G.R d) := G.rotP G.RO.symm rfl rfl qdy.o1
  have f212 : G.Pos (G.R y) (G.R d) b := G.gpp (G.c f211) (G.d rdy.u1) (G.c qdy.t2) (G.c f209) (G.d qdy.o2)
  have f213 : G.Pos (G.R y) (G.R d) a := G.gpp (G.d f184) (G.c f3) f212 (G.c f19) (G.c f121)
  have f214 : G.Pos (G.R y) (G.R (G.R x)) a := G.gpp f208 (G.c f3) f210 f213 f212
  have f215 : G.Pos (G.R y) (G.R (G.R x)) x := G.gpq (G.d f206) (G.d f39) f207 f214 (G.d f18)
  have f216 : G.Pos (G.R (G.R x)) (G.R (G.R y)) x := G.gpp f205 (G.c f215) (G.c f198) (G.d f117) (G.c f168)
  have f217 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f63
  have f218 : G.Pos b (G.R (G.R y)) a := G.gpq rdy.u2 (G.c cx.c1) (G.c f2) (G.c rxy.u2) (G.c rxd.u0)
  have f219 : G.Pos a (G.R x) (G.R (G.R y)) := G.gpq (G.d f81) (G.d f217) (G.d f218) (G.c f80) f83
  have f220 : G.Pos (G.R x) (G.R (G.R y)) x := G.gpp (G.c f219) (G.c f109) (G.c rxy.v2) (G.d f38) (G.c f81)
  have f221 : G.Pos x z (G.R (G.R y)) := G.gpq txz.t0 (G.d f216) (G.d f220) (G.c f125) (G.d f131)
  have f222 : G.Pos (G.R a) (G.R w) (G.R x) := G.rotP rfl rfl rfl lxw.u0
  have f223 : G.Pos (G.R y) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldy.v0
  have f224 : G.Pos d (G.R x) (G.R y) := G.gpp (G.d f155) (G.c qdy.o2) (G.c qxd.o2) rdy.v1 (G.c f181)
  have f225 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpp f89 (G.d f34) (G.c f47) (G.d rxd.u1) (G.c f61)
  have f226 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpp f225 (G.d qxd.t2) f78 (G.c f22) (G.d rxd.v1)
  have f227 : G.Pos d (G.R x) (G.R (G.R a)) := G.gpq lxd.v1 (G.d f226) (G.d f30) qxd.t2 f26
  have f228 : G.Pos d (G.R y) (G.R (G.R a)) := G.gpq f224 (G.d f226) f227 qdy.t2 qxd.t2
  have f229 : G.Pos (G.R y) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl qdy.t1
  have f230 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R y)) := G.gpp f223 f201 (G.c f228) f229 (G.c qdy.t2)
  have f231 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R a) := G.gpp f217 (G.d f63) (G.c f230) (G.c f31) f71
  have f232 : G.Pos (G.R a) (G.R b) (G.R w) := G.rotP rfl rfl rfl cw.c1
  have f233 : G.Pos (G.R a) (G.R b) (G.R z) := G.rotP rfl rfl rfl cz.c1
  have f234 : G.Pos (G.R b) (G.R (G.R x)) (G.R (G.R y)) := G.rotP rfl rfl rfl rxy.v1
  have f235 : G.Pos (G.R a) (G.R y) (G.R (G.R x)) := G.rotP rfl rfl rfl lxy.u1
  have f236 : G.Pos (G.R a) (G.R b) (G.R (G.R x)) := G.gpp f161 (G.c lxy.v2) f163 f235 (G.c f165)
  have f237 : G.Pos (G.R b) (G.R (G.R x)) d := G.rotP rfl rfl (G.cube d).symm rxd.v2
  have f238 : G.Pos (G.R b) (G.R (G.R y)) (G.R a) := G.gpq f234 (G.c f66) (G.c f236) (G.c rdy.v2) f237
  have f239 : G.Pos (G.R a) (G.R z) (G.R (G.R a)) := G.rotP rfl rfl rfl cz.c2
  have f240 : G.Pos (G.R a) (G.R z) (G.R (G.R y)) := G.gpq f233 (G.d f231) (G.d f238) f239 f7
  have f241 : G.Pos (G.R a) (G.R w) (G.R d) := G.rotP rfl rfl rfl ldw.u0
  have f242 : G.Pos a w G.O := G.gpq cw.c1 (G.c na) (G.c hab.o1) cw.c2 hab.t1
  have f243 : G.Pos G.O w (G.R a) := G.gpq (G.d f242) (G.c f25) na qdw.o1 (G.d f1)
  have f244 : G.Pos w (G.R a) (G.R w) := G.gpp lxw.v1 (G.c nw) (G.c f243) qxw.t2 (G.c qxw.o2)
  have f245 : G.Pos (G.R a) (G.R d) (G.R z) := G.rotP rfl rfl rfl lzd.u0
  have f246 : G.Pos (G.R a) (G.R w) (G.R z) := G.gpp f241 (G.c lzw.v1) (G.c f244) f245 (G.c ldw.v1)
  have f247 : G.Pos (G.R a) (G.R w) (G.R (G.R y)) := G.gpq f232 f240 (G.d f238) f246 f233
  have f248 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f249 : G.Pos (G.R a) (G.R x) (G.R (G.R y)) := G.gpq f222 (G.d f231) f247 f27 f248
  have f250 : G.Pos b (G.R a) (G.R (G.R y)) := G.gpp cd.d1 f218 (G.c hab.t1) rdy.u2 (G.c f2)
  have f251 : G.Pos (G.R (G.R y)) x (G.R a) := G.gpp (G.d rxy.u2) (G.d f249) (G.c f220) (G.d f250) (G.d rxy.v2)
  have f252 : G.Pos x (G.R a) z := G.gpp (G.d f204) f221 (G.c f251) txz.t0 (G.d f220)
  have f253 : G.Pos (G.R (G.R a)) (G.R (G.R w)) a := G.rotP rfl rfl (G.cube a).symm f248
  have f254 : G.Pos b (G.R (G.R w)) a := G.gpq rdw.u2 (G.c cx.c1) (G.c f2) (G.c rxw.u2) (G.c rxd.u0)
  have f255 : G.Pos a (G.R x) (G.R (G.R w)) := G.gpq (G.d f81) (G.d f253) (G.d f254) (G.c f80) f83
  have f256 : G.Pos a x (G.R (G.R w)) := G.gpq cx.c1 f255 (G.d f254) f38 (G.d f81)
  have f257 : G.Pos (G.R x) (G.R w) (G.R d) := G.rotP rfl rfl rfl bxdw.u0
  have f258 : G.Pos (G.R (G.R x)) (G.R (G.R w)) (G.R (G.R d)) := G.rotP rfl rfl rfl f257
  have f259 : G.Pos (G.R b) (G.R (G.R x)) (G.R w) := G.rotP rfl rfl rfl rxw.v0
  have f260 : G.Pos (G.R x) (G.R w) a := G.gpp f257 (G.d lxw.u1) (G.c qxw.t2) (G.d f35) (G.c bxdw.v1)
  have f261 : G.Pos w (G.R w) a := G.gpq qxw.t2 (G.c f242) (G.c lxw.u1) (G.c nw) (G.c qxw.o2)
  have f262 : G.Pos a x (G.R w) := G.gpq lxw.u0 (G.d f260) (G.d f261) f38 lxw.u1
  have f263 : G.Pos (G.R b) a (G.R w) := G.gpp (G.c f14) (G.c rdw.v1) (G.d f16) f52 (G.d cd.d2)
  have f264 : G.Pos b (G.R w) a := G.gpq rdw.u1 (G.c cx.c1) (G.c f2) (G.c rxw.u1) (G.c rxd.u0)
  have f265 : G.Pos (G.R w) (G.R b) x := G.gpp (G.d f263) (G.d rxw.u1) (G.d f52) (G.d f262) (G.c f264)
  have f266 : G.Pos (G.R w) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl bxdw.v0
  have f267 : G.Pos G.O (G.R w) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qxw.o2
  have f268 : G.Pos (G.R z) (G.R b) (G.R d) := G.rotP rfl rfl rfl rzd.u0
  have f269 : G.Pos (G.R b) b (G.R z) := G.rotP rfl (G.cube b).symm rfl cz.c3
  have f270 : G.Pos (G.R z) (G.R b) d := G.gpp f268 (G.c rzd.v0) (G.d f269) (G.c qzd.t2) (G.c rzd.v1)
  have f271 : G.Pos d (G.R z) (G.R w) := G.gpp (G.d f270) (G.c qdw.o2) (G.c qzd.o2) rdw.v1 (G.c f181)
  have f272 : G.Pos (G.R d) (G.R (G.R x)) d := G.gpp (G.c f104) (G.d qxd.t2) (G.c f127) (G.d nd) (G.d f128)
  have f273 : G.Pos d (G.R d) a := G.gpq qxd.t2 (G.c f1) (G.c lxd.u1) (G.c nd) (G.c qxd.o2)
  have f274 : G.Pos d (G.R z) (G.R (G.R x)) := G.gpp qzd.t2 (G.c lxd.u2) (G.c lzd.u1) (G.d f272) f273
  have f275 : G.Pos d (G.R w) (G.R (G.R x)) := G.gpq f271 (G.d f272) f274 qdw.t2 qzd.t2
  have f276 : G.Pos b (G.R w) G.O := G.gpq rdw.u1 (G.c nb) f21 (G.c f52) cd.d2
  have f277 : G.Pos (G.R w) (G.R (G.R x)) b := G.gpp (G.c f267) (G.d rdw.u1) (G.c f275) (G.c f276) (G.d qdw.o2)
  have f278 : G.Pos (G.R d) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rdw.v0
  have f279 : G.Pos G.O (G.R w) (G.R d) := G.rotP G.RO.symm rfl rfl qdw.o1
  have f280 : G.Pos (G.R w) (G.R d) b := G.gpp (G.c f279) (G.d rdw.u1) (G.c qdw.t2) (G.c f276) (G.d qdw.o2)
  have f281 : G.Pos a (G.R w) (G.R (G.R b)) := G.gpq (G.d f264) (G.c f12) (G.c f13) (G.c f263) (G.d f14)
  have f282 : G.Pos b (G.R w) (G.R (G.R b)) := G.gpp (G.c f52) (G.d f13) f264 (G.d f120) f14
  have f283 : G.Pos (G.R w) (G.R d) a := G.gpp (G.d f278) (G.c f264) f280 (G.c f281) (G.c f282)
  have f284 : G.Pos (G.R w) (G.R (G.R x)) a := G.gpp f266 (G.c f264) f277 f283 f280
  have f285 : G.Pos (G.R w) (G.R (G.R x)) x := G.gpq (G.d f259) (G.d f262) f265 f284 (G.d f263)
  have f286 : G.Pos (G.R w) (G.R (G.R x)) (G.R (G.R w)) := G.rotP rfl rfl rfl qxw.t2
  have f287 : G.Pos (G.R w) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl bxdw.v1
  have f288 : G.Pos (G.R (G.R x)) (G.R (G.R w)) x := G.gpp f258 (G.c f285) (G.c f286) (G.d f117) (G.c f287)
  have f289 : G.Pos (G.R x) (G.R (G.R w)) x := G.gpp (G.c f255) (G.c f109) (G.c rxw.v2) (G.d f38) (G.c f81)
  have f290 : G.Pos x z (G.R (G.R w)) := G.gpq txz.t0 (G.d f288) (G.d f289) (G.c f125) (G.d f131)
  have f291 : G.Pos b (G.R a) (G.R (G.R w)) := G.gpp cd.d1 f254 (G.c hab.t1) rdw.u2 (G.c f2)
  have f292 : G.Pos (G.R w) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldw.v0
  have f293 : G.Pos G.O (G.R w) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl nw
  have f294 : G.Pos (G.R w) (G.R (G.R w)) d := G.gpq f286 (G.d qdw.o2) (G.c f275) (G.c f293) (G.c f267)
  have f295 : G.Pos d (G.R x) (G.R w) := G.gpp (G.d f155) (G.c qdw.o2) (G.c qxd.o2) rdw.v1 (G.c f181)
  have f296 : G.Pos d (G.R w) (G.R (G.R a)) := G.gpq f295 (G.d f226) f227 qdw.t2 qxd.t2
  have f297 : G.Pos (G.R w) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl qdw.t1
  have f298 : G.Pos (G.R w) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f292 f294 (G.c f296) f297 (G.c qdw.t2)
  have f299 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.gpp f65 (G.c rdw.v1) f67 f52 (G.d cd.d2)
  have f300 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f31) (G.c f299) f70 (G.d f248) (G.d f7)
  have f301 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R a) := G.gpp f253 (G.d f248) (G.c f298) (G.c f31) f300
  have f302 : G.Pos (G.R a) (G.R x) (G.R (G.R w)) := G.gpp f27 (G.c f291) f74 (G.d f301) f29
  have f303 : G.Pos (G.R (G.R w)) x (G.R a) := G.gpp (G.d rxw.u2) (G.d f302) (G.c f289) (G.d f291) (G.d rxw.v2)
  have f304 : G.Pos x z a := G.gpq f252 (G.c f256) (G.c cx.c2) f290 (G.c f303)
  have f305 : G.Pos a x (G.R (G.R y)) := G.gpq cx.c1 f219 (G.d f218) f38 (G.d f81)
  have f306 : G.Pos a z (G.R (G.R d)) := G.gpq cz.c1 f111 (G.d f110) cz.c2 hab.t1
  have f307 : G.Pos a z (G.R (G.R w)) := G.gpq cz.c1 f255 (G.d f254) f41 (G.d f81)
  have f308 : G.Pos a z (G.R (G.R y)) := G.gpq cz.c1 f219 (G.d f218) f41 (G.d f81)
  have f309 : G.Pos (G.R (G.R w)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f292
  have f310 : G.Pos (G.R (G.R y)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f223
  have f311 : G.Pos a y (G.R (G.R y)) := G.gpq cy.c1 f219 (G.d f218) lxy.u1 (G.d f81)
  have f312 : G.Pos a (G.R a) (G.R y) := G.gpq cy.c2 (G.d f36) (G.d f37) (G.d f32) lxy.u1
  have f313 : G.Pos (G.R b) (G.R (G.R y)) a := G.gpq f177 (G.d f12) f134 (G.c f56) f50
  have f314 : G.Pos (G.R (G.R y)) a (G.R a) := G.gpp (G.c f218) (G.d f249) (G.d f219) (G.d f250) (G.d rxy.v2)
  have f315 : G.Pos a (G.R y) (G.R (G.R y)) := G.gpq f312 (G.d f313) (G.c f314) (G.c f18) (G.d f15)
  have f316 : G.Pos (G.R (G.R y)) a (G.R (G.R w)) := G.gpp (G.d f311) (G.c f193) (G.d f315) f196 (G.c f202)
  have f317 : G.Pos x z (G.R (G.R d)) := G.gpq f252 (G.c f117) (G.d f112) (G.c f125) (G.d f88)
  have f318 : G.Pos (G.R (G.R w)) x (G.R (G.R d)) := G.rotP rfl (G.cube x).symm rfl f266
  have f319 : G.Pos (G.R (G.R y)) x (G.R (G.R d)) := G.rotP rfl (G.cube x).symm rfl f208
  have f320 : G.Pos x y (G.R (G.R y)) := G.gpq rxy.u0 (G.d f220) rxy.u2 qxy.t1 (G.d f109)
  have f321 : G.Pos (G.R y) (G.R (G.R a)) G.O := G.gpp f64 (G.d qdy.o2) (G.c f228) (G.c f200) f199
  have f322 : G.Pos (G.R y) (G.R b) (G.R (G.R y)) := G.gpp (G.d f68) (G.c f197) (G.d f182) f230 f321
  have f323 : G.Pos (G.R y) (G.R (G.R y)) x := G.gpq f322 (G.d f39) f207 (G.c f315) (G.d f18)
  have f324 : G.Pos (G.R (G.R y)) x (G.R (G.R w)) := G.gpp (G.d f320) (G.c f193) (G.c f323) f196 (G.c f202)
  have f325 : G.Pos (G.R w) (G.R (G.R z)) (G.R d) := G.rotP rfl rfl rfl bzdw.v0
  have f326 : G.Pos (G.R (G.R w)) z (G.R (G.R d)) := G.rotP rfl (G.cube z).symm rfl f325
  have f327 : G.Pos (G.R y) (G.R (G.R z)) (G.R d) := G.rotP rfl rfl rfl bzdy.v0
  have f328 : G.Pos (G.R (G.R y)) z (G.R (G.R d)) := G.rotP rfl (G.cube z).symm rfl f327
  have f329 : G.Pos b (G.R x) z := G.gpq (G.d f74) (G.c rzd.u0) (G.d f144) rxd.v0 cd.d1
  have f330 : G.Pos (G.R x) (G.R (G.R y)) z := G.gpp (G.c f219) (G.c f329) (G.c rxy.v2) (G.d f41) (G.c f81)
  have f331 : G.Pos d (G.R d) z := G.gpp (G.c nd) (G.c lzd.u0) f273 (G.d qzd.o1) (G.c f1)
  have f332 : G.Pos d (G.R x) z := G.gpp qxd.t2 (G.c lzd.u0) (G.c lxd.u1) f331 f273
  have f333 : G.Pos (G.R a) (G.R x) z := G.gpp f32 (G.c lzd.v0) (G.c lxd.v1) (G.d cz.c2) (G.d cd.d3)
  have f334 : G.Pos (G.R x) z y := G.gpp (G.c f332) (G.d lxy.v1) (G.c f333) (G.c bxdy.v0) (G.d lxd.v1)
  have f335 : G.Pos z y (G.R (G.R y)) := G.gpq rzy.u0 (G.d f330) rzy.u2 (G.c f334) (G.d f329)
  have f336 : G.Pos (G.R y) (G.R b) z := G.gpp (G.d f18) (G.d rzy.u1) (G.d f17) (G.d f42) (G.c f3)
  have f337 : G.Pos (G.R y) (G.R (G.R y)) z := G.gpq f322 (G.d f42) f336 (G.c f315) (G.d f18)
  have f338 : G.Pos (G.R (G.R y)) z (G.R (G.R w)) := G.gpp (G.d f335) (G.c f193) (G.c f337) f196 (G.c f202)
  have f339 : G.Pos (G.R (G.R a)) (G.R (G.R y)) x := G.gpp f217 (G.c f60) f231 (G.d f84) (G.c f31)
  have f340 : G.Pos x (G.R d) (G.R (G.R y)) := G.gpq (G.d f61) (G.d f339) (G.c f251) (G.d f89) (G.d f60)
  have f341 : G.Pos (G.R d) (G.R (G.R y)) d := G.gpp (G.c f178) (G.d qdy.t2) (G.c f229) (G.d nd) (G.d f211)
  have f342 : G.Pos d (G.R b) (G.R d) := G.gpp rdy.v1 f22 (G.c cd.d2) qdy.t2 (G.c rdy.u1)
  have f343 : G.Pos (G.R d) (G.R (G.R y)) (G.R a) := G.gpp f341 (G.d f175) (G.c f177) (G.d f26) (G.d f342)
  have f344 : G.Pos (G.R d) (G.R (G.R y)) y := G.gpp (G.c f340) (G.d ldy.v1) f343 (G.d bxdy.u1) (G.c f61)
  have f345 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm f177
  have f346 : G.Pos x (G.R d) (G.R (G.R d)) := G.gpq (G.d f61) (G.d f108) (G.d f112) (G.d f89) (G.d f60)
  have f347 : G.Pos (G.R a) (G.R x) G.O := G.gpp f27 f25 (G.c lxd.v1) (G.c f28) f30
  have f348 : G.Pos (G.R a) (G.R d) G.O := G.gpp f24 f25 (G.c f26) f347 (G.c lxd.v1)
  have f349 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f93 (G.c f348) (G.c f169) (G.c f103) (G.c f104)
  have f350 : G.Pos (G.R d) (G.R (G.R d)) y := G.gpp (G.c f346) (G.d ldy.v1) f349 (G.d bxdy.u1) (G.c f61)
  have f351 : G.Pos y (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f344) (G.d f345) (G.d f350) (G.c f192) (G.d f191)
  have f352 : G.Pos (G.R (G.R a)) G.O (G.R x) := G.gpp (G.d f28) (G.d f79) (G.d f4) (G.d f27) (G.d f7)
  have f353 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R x) := G.gpp (G.c f11) (G.d f79) (G.c f6) f352 (G.d f4)
  have f354 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f8 (G.d f76) f353 (G.d f83) f80
  have f355 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpq rxd.v1 (G.d f354) f122 (G.d f225) f76
  have f356 : G.Pos (G.R (G.R b)) b (G.R (G.R y)) := G.gpp (G.c f120) (G.c f55) (G.d f355) f56 (G.d f50)
  have f357 : G.Pos b (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f356) f110 f218 (G.d f158) (G.d f13)
  have f358 : G.Pos (G.R d) (G.R (G.R d)) b := G.gpp (G.c f346) (G.d f34) f349 (G.d rxd.u1) (G.c f61)
  have f359 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R y)) := G.gpq (G.d f153) (G.d f173) (G.d f357) (G.c f349) (G.c f358)
  have f360 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R y)) := G.gpq (G.d f152) (G.d f205) f359 (G.d f168) (G.c f171)
  have f361 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R w)) := G.gpp (G.c f351) (G.c f193) (G.d f360) f196 (G.c f202)
  exact ⟨(G.d f40), (G.d f43), f45, f54, f57, (G.d f132), f133, f138, f139, f141, f150, f151, f186, f188, (G.c f203), (G.d f304), (G.c f97), f256, f305, f306, f307, f308, (G.c f309), (G.c f310), (G.c f316), f317, f290, f221, (G.c f318), (G.c f319), (G.c f324), (G.c f326), (G.c f328), (G.c f338), (G.c f361)⟩

/-- Nested pairs on both sides of an opposite orbit. Cap families exchanged. Heptagon: a0, b0, x0, z0, d0, w2, y2. -/
theorem sg_no_DsCDs (G : Geo Pt) {a b x y z w d : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nx : G.Pos G.O x (G.R x))
    (ny : G.Pos G.O y (G.R y))
    (nw : G.Pos G.O w (G.R w))
    (nd : G.Pos G.O d (G.R d))
    (hab : Hx G a b)
    (cx : Dcap G a b x)
    (cy : Dcap G a b y)
    (cz : Dcap G a b z)
    (cw : Dcap G a b w)
    (cd : Ccap G a b d)
    (lyd : Sup G a d y)
    (ryd : Sup G b y d)
    (qyd : Hx G d y)
    (bydx : Sup G x y d)
    (lyx : Sup G a x y)
    (ryx : Sup G b y x)
    (qyx : Hx G x y)
    (ldx : Sup G a x d)
    (rdx : Sup G d b x)
    (qdx : Hx G d x)
    (bydz : Sup G z y d)
    (lyz : Sup G a z y)
    (ryz : Sup G b y z)
    (qyz : Hx G z y)
    (ldz : Sup G a z d)
    (rdz : Sup G d b z)
    (qdz : Hx G d z)
    (lwd : Sup G a d w)
    (rwd : Sup G b w d)
    (qwd : Hx G d w)
    (bwdx : Sup G x w d)
    (lwx : Sup G a x w)
    (rwx : Sup G b w x)
    (qwx : Hx G x w)
    (bwdz : Sup G z w d)
    (lwz : Sup G a z w)
    (txz : Tri G x z)
    (tyw : Tri G y w) :
    Hept G a b x z d (G.R (G.R w)) (G.R (G.R y)) := by
  have f0 : G.Pos b x G.O := G.gpq cx.d1 (G.c nb) (G.c hab.o2) cx.d2 hab.t2
  have f1 : G.Pos b x a := G.gpq cx.d1 (G.d hab.o1) (G.c hab.t1) f0 (G.c hab.o2)
  have f2 : G.Pos b z G.O := G.gpq cz.d1 (G.c nb) (G.c hab.o2) cz.d2 hab.t2
  have f3 : G.Pos b z a := G.gpq cz.d1 (G.d hab.o1) (G.c hab.t1) f2 (G.c hab.o2)
  have f4 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.rotP rfl rfl rfl cw.d1
  have f5 : G.Pos (G.R (G.R b)) a (G.R (G.R w)) := G.rotP rfl (G.cube a).symm rfl f4
  have f6 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f7 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f6
  have f8 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.d3
  have f9 : G.Pos (G.R (G.R a)) (G.R (G.R w)) a := G.rotP rfl rfl (G.cube a).symm f8
  have f10 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl cx.d3
  have f11 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c cx.d1) (G.d hab.o2) (G.d cx.d3) (G.d hab.t1)
  have f12 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c ldx.v0) f11 (G.d cd.c2) (G.d cx.d3)
  have f13 : G.Pos (G.R a) d b := G.gpq f12 (G.c cx.d1) (G.d hab.o2) (G.c ldx.v0) f11
  have f14 : G.Pos b (G.R a) (G.R x) := G.gpp cy.d1 (G.c rdx.u1) (G.d f13) ryx.u1 ryd.u0
  have f15 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f16 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f17 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f18 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f16 (G.d hab.o2) (G.c hab.t2) (G.c f15) (G.c f17)
  have f19 : G.Pos (G.R a) (G.R (G.R a)) x := G.gpp (G.c f15) (G.c cx.d1) f18 f11 (G.d hab.o2)
  have f20 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f15) (G.d cx.d3) f19 (G.d na) f11
  have f21 : G.Pos (G.R a) (G.R (G.R a)) y := G.gpp f20 (G.c cy.d1) f18 (G.d cy.d3) (G.d hab.t1)
  have f22 : G.Pos (G.R a) (G.R (G.R a)) z := G.gpp f21 (G.c cz.d1) f18 (G.c lyz.v0) (G.c cy.d1)
  have f23 : G.Pos (G.R a) (G.R x) z := G.gpp f10 (G.c cz.d1) (G.c f14) f22 f18
  have f24 : G.Pos (G.R a) (G.R x) a := G.gpp f10 (G.d cz.d3) f23 f20 f22
  have f25 : G.Pos b (G.R x) a := G.gpq f14 (G.c cd.c1) (G.c hab.t1) (G.c rdx.u1) (G.d f13)
  have f26 : G.Pos a d (G.R x) := G.gpq cd.c1 (G.d f24) (G.d f25) cd.c2 hab.t1
  have f27 : G.Pos (G.R b) (G.R (G.R a)) (G.R x) := G.rotP rfl rfl rfl cx.d1
  have f28 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f16
  have f29 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f17
  have f30 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f31 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f29) (G.d f16) (G.c f6) (G.d f15) (G.d f30)
  have f32 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f28 (G.d f16) (G.c f6) (G.c f20) f31
  have f33 : G.Pos (G.R (G.R a)) a (G.R x) := G.gpp (G.c f20) (G.c f27) f32 (G.d f10) (G.d f16)
  have f34 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f30
  have f35 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f36 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f34) (G.d f6) (G.c f28) (G.d f35) (G.d f29)
  have f37 : G.Pos (G.R x) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl lyx.v0
  have f38 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f30) (G.d hab.t2) (G.c f16) (G.d nb) (G.d f17)
  have f39 : G.Pos b x (G.R (G.R a)) := G.gpq cx.d1 (G.d f38) (G.d f18) cx.d2 hab.t2
  have f40 : G.Pos b y (G.R (G.R a)) := G.gpq cy.d1 f39 (G.d f18) ryx.u0 cx.d1
  have f41 : G.Pos (G.R d) (G.R (G.R a)) y := G.rotP rfl rfl (G.cube y).symm lyd.v2
  have f42 : G.Pos y (G.R x) (G.R (G.R a)) := G.gpp bydx.v1 (G.c f40) (G.c ryx.u1) (G.d f41) (G.c ryd.u1)
  have f43 : G.Pos G.O (G.R x) (G.R y) := G.rotP G.RO.symm rfl rfl qyx.o1
  have f44 : G.Pos (G.R x) (G.R (G.R a)) G.O := G.gpp f37 (G.d qyx.o2) (G.c f42) (G.c f43) (G.c qyx.t2)
  have f45 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R x) := G.gpp (G.c f29) (G.c f27) (G.c f6) (G.c f44) (G.d f30)
  have f46 : G.Pos (G.R b) (G.R x) (G.R (G.R b)) := G.rotP rfl rfl rfl cx.d2
  have f47 : G.Pos (G.R (G.R b)) a (G.R x) := G.gpp f36 (G.c f45) (G.c f28) (G.d f46) (G.d f6)
  have f48 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f25) (G.d f28) (G.c f7) (G.c f33) (G.c f47)
  have f49 : G.Pos a d (G.R (G.R a)) := G.gpq cd.c1 (G.c f33) f48 f26 (G.d f25)
  have f50 : G.Pos a (G.R x) (G.R (G.R w)) := G.gpq f26 (G.d f9) lwd.u2 (G.c f33) f49
  have f51 : G.Pos a y (G.R x) := G.gpq lyd.u0 (G.d f24) f26 cy.d3 cd.c2
  have f52 : G.Pos a y (G.R (G.R w)) := G.gpq lyd.u0 f50 lwd.u2 f51 f26
  have f53 : G.Pos a (G.R a) (G.R (G.R w)) := G.gpq cy.d3 f50 f52 (G.d f24) f51
  have f54 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f15
  have f55 : G.Pos a G.O (G.R (G.R w)) := G.gpq (G.c na) (G.d f9) f53 (G.d f54) (G.d f20)
  have f56 : G.Pos a b (G.R (G.R w)) := G.gpp (G.c hab.o1) (G.c f5) (G.c f7) f55 (G.d f34)
  have f57 : G.Pos (G.R b) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl cy.d1
  have f58 : G.Pos (G.R (G.R b)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f57
  have f59 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl cy.d3
  have f60 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f59
  have f61 : G.Pos a (G.R x) (G.R (G.R y)) := G.gpq f26 (G.d f60) lyd.u2 (G.c f33) f49
  have f62 : G.Pos a y (G.R (G.R y)) := G.gpq lyd.u0 f61 lyd.u2 f51 f26
  have f63 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpq cy.d3 f61 f62 (G.d f24) f51
  have f64 : G.Pos a G.O (G.R (G.R y)) := G.gpq (G.c na) (G.d f60) f63 (G.d f54) (G.d f20)
  have f65 : G.Pos a b (G.R (G.R y)) := G.gpp (G.c hab.o1) (G.c f58) (G.c f7) f64 (G.d f34)
  have f66 : G.Pos (G.R x) (G.R (G.R x)) (G.R (G.R z)) := G.rotP rfl rfl rfl txz.t1
  have f67 : G.Pos (G.R (G.R x)) x z := G.rotP rfl (G.cube x).symm (G.cube z).symm f66
  have f68 : G.Pos b (G.R a) (G.R d) := G.gpp cy.d1 rdx.v0 cx.d1 ryd.u1 ryx.u0
  have f69 : G.Pos b (G.R d) (G.R b) := G.gpq f68 cx.d2 hab.t2 rdx.v0 cx.d1
  have f70 : G.Pos (G.R (G.R b)) (G.R (G.R x)) b := G.rotP rfl rfl (G.cube b).symm f46
  have f71 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f6 (G.d f17) (G.c f16) (G.c f35) (G.c f30)
  have f72 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f35) (G.d hab.t2) f71 (G.d nb) (G.d f17)
  have f73 : G.Pos b (G.R d) d := G.gpq f68 (G.c rdx.u0) (G.d f13) rdx.v0 cx.d1
  have f74 : G.Pos (G.R a) G.O y := G.gpp (G.d na) (G.c cy.d1) (G.d hab.o2) (G.d cy.d3) (G.d hab.t1)
  have f75 : G.Pos (G.R a) (G.R b) y := G.gpp (G.c f17) (G.c cy.d1) (G.c hab.t2) f74 (G.d hab.o2)
  have f76 : G.Pos (G.R b) (G.R (G.R a)) y := G.gpp f38 (G.c f75) (G.c f16) (G.d cy.d2) (G.d hab.t2)
  have f77 : G.Pos (G.R b) (G.R x) (G.R a) := G.gpq f27 (G.c f75) (G.c f16) (G.c ryx.v1) f76
  have f78 : G.Pos (G.R b) (G.R x) G.O := G.gpp f46 (G.d f17) f77 (G.c f35) f71
  have f79 : G.Pos (G.R b) (G.R x) b := G.gpp f78 (G.d hab.t2) f77 (G.d nb) (G.d f17)
  have f80 : G.Pos b (G.R b) d := G.gpq hab.t2 (G.c rdx.u1) (G.d f13) (G.d f79) f14
  have f81 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpp f69 cd.c3 f73 (G.d f72) f80
  have f82 : G.Pos b (G.R b) (G.R (G.R x)) := G.gpq f69 (G.d f70) rdx.v2 (G.d f72) f81
  have f83 : G.Pos b x (G.R (G.R x)) := G.gpq rdx.v0 f82 rdx.v2 cx.d2 f69
  have f84 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f85 : G.Pos b x (G.R x) := G.gpp cx.d2 f25 f1 (G.d f79) f84
  have f86 : G.Pos G.O (G.R x) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl nx
  have f87 : G.Pos (G.R x) (G.R y) (G.R d) := G.rotP rfl rfl rfl bydx.u0
  have f88 : G.Pos (G.R y) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl bydx.v0
  have f89 : G.Pos G.O (G.R d) (G.R y) := G.rotP G.RO.symm rfl rfl qyd.o1
  have f90 : G.Pos b (G.R d) G.O := G.gpq f68 f0 (G.c hab.o2) rdx.v0 cx.d1
  have f91 : G.Pos (G.R d) (G.R y) b := G.gpp (G.c f89) (G.d ryd.u1) (G.c qyd.t2) (G.c f90) (G.d qyd.o2)
  have f92 : G.Pos (G.R d) (G.R x) (G.R (G.R x)) := G.gpp (G.d f87) (G.c rdx.v2) (G.c rdx.v1) (G.d f88) f91
  have f93 : G.Pos (G.R x) G.O (G.R d) := G.gpp (G.d nx) (G.c bydx.v1) (G.d qyx.o2) (G.d qdx.t2) (G.d qyx.t1)
  have f94 : G.Pos (G.R x) (G.R (G.R x)) x := G.gpp (G.c f86) (G.d qdx.t2) (G.c f92) (G.d nx) f93
  have f95 : G.Pos x z b := G.gpq txz.t0 (G.c f83) (G.c f85) (G.c f67) (G.d f94)
  have f96 : G.Pos (G.R (G.R a)) (G.R (G.R x)) a := G.rotP rfl rfl (G.cube a).symm f10
  have f97 : G.Pos b (G.R a) (G.R (G.R x)) := G.gpp cy.d1 (G.c rdx.u2) (G.d f13) ryx.u2 ryd.u0
  have f98 : G.Pos b (G.R (G.R x)) a := G.gpq f97 (G.c cd.c1) (G.c hab.t1) (G.c rdx.u2) (G.d f13)
  have f99 : G.Pos a (G.R x) (G.R (G.R x)) := G.gpq (G.d f25) (G.d f96) (G.d f98) (G.c f33) f48
  have f100 : G.Pos a d G.O := G.gpq cd.c1 (G.c na) (G.c hab.o1) cd.c2 hab.t1
  have f101 : G.Pos G.O a x := G.gpp (G.d f100) (G.c f11) na qdx.o1 (G.c f12)
  have f102 : G.Pos x (G.R x) a := G.gpq qyx.t1 (G.d f101) (G.c lyx.u0) (G.c nx) (G.c qyx.o1)
  have f103 : G.Pos a x (G.R (G.R x)) := G.gpq (G.d f1) f99 (G.d f98) (G.d f102) (G.d f25)
  have f104 : G.Pos x z a := G.gpp (G.c f67) (G.c f1) f95 (G.c f103) (G.c f83)
  have f105 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl tyw.t1
  have f106 : G.Pos (G.R a) (G.R y) a := G.gpp f59 (G.d cz.d3) (G.c lyz.v1) f20 f22
  have f107 : G.Pos a y (G.R y) := G.gpq lyd.u0 (G.d f106) lyd.u1 cy.d3 cd.c2
  have f108 : G.Pos (G.R (G.R a)) a (G.R y) := G.gpp (G.c f20) (G.c f57) f32 (G.d f59) (G.d f16)
  have f109 : G.Pos a y G.O := G.gpq lyd.u0 (G.c na) f100 cy.d3 cd.c2
  have f110 : G.Pos a b y := G.gpp cd.c1 f109 (G.c hab.o1) lyd.u0 f100
  have f111 : G.Pos a y (G.R (G.R a)) := G.gpq f110 (G.c f33) f48 f51 (G.d f25)
  have f112 : G.Pos a (G.R y) (G.R (G.R y)) := G.gpq f107 (G.d f60) f62 (G.c f108) f111
  have f113 : G.Pos (G.R y) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl tyw.t0
  have f114 : G.Pos (G.R (G.R y)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f113
  have f115 : G.Pos G.O (G.R y) (G.R (G.R y)) := G.rotP G.RO.symm rfl rfl ny
  have f116 : G.Pos b y G.O := G.gpq cy.d1 (G.c nb) (G.c hab.o2) cy.d2 hab.t2
  have f117 : G.Pos y (G.R y) b := G.gpq qyx.t2 (G.c f116) (G.c ryx.u1) (G.c ny) (G.c qyx.o2)
  have f118 : G.Pos y (G.R b) (G.R y) := G.gpp ryx.v1 f117 (G.c cy.d2) qyx.t2 (G.c ryx.u1)
  have f119 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R y)) := G.rotP rfl rfl rfl qyx.t2
  have f120 : G.Pos (G.R b) (G.R y) (G.R (G.R b)) := G.rotP rfl rfl rfl cy.d2
  have f121 : G.Pos (G.R b) (G.R d) (G.R a) := G.gpq (G.d f69) (G.c f75) (G.d hab.t2) (G.c ryd.v1) (G.d cy.d2)
  have f122 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f17) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f123 : G.Pos (G.R a) (G.R b) d := G.gpp f122 f13 (G.c hab.t2) (G.d cd.c2) (G.d hab.t1)
  have f124 : G.Pos (G.R a) (G.R d) (G.R y) := G.rotP rfl rfl rfl lyd.u0
  have f125 : G.Pos d (G.R a) (G.R d) := G.gpp lyd.v0 (G.c nd) (G.d f12) qyd.t1 (G.c qyd.o1)
  have f126 : G.Pos (G.R a) (G.R b) (G.R y) := G.gpp (G.d f121) (G.c lyd.v1) f123 f124 (G.c f125)
  have f127 : G.Pos (G.R b) (G.R y) G.O := G.gpp f120 (G.d f17) (G.c f126) (G.c f35) f71
  have f128 : G.Pos (G.R b) (G.R y) (G.R (G.R x)) := G.rotP rfl rfl rfl ryx.u1
  have f129 : G.Pos G.O (G.R y) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qyx.o2
  have f130 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.gpq f119 (G.c f127) (G.c f128) (G.c f115) (G.c f129)
  have f131 : G.Pos (G.R y) (G.R (G.R y)) y := G.gpp (G.c f115) (G.d f118) f130 (G.d ny) (G.c f127)
  have f132 : G.Pos (G.R (G.R y)) a (G.R (G.R w)) := G.gpp (G.d f62) (G.c f105) (G.d f112) f114 (G.c f131)
  have f133 : G.Pos a (G.R y) (G.R (G.R w)) := G.gpq f107 (G.d f9) f52 (G.c f108) f111
  have f134 : G.Pos b (G.R d) a := G.gpq ryd.u1 f84 (G.c f110) f69 cy.d2
  have f135 : G.Pos (G.R (G.R a)) G.O (G.R y) := G.gpp (G.d f15) (G.c f57) (G.d f30) (G.d f59) (G.d f16)
  have f136 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R y) := G.gpp (G.c f29) (G.c f57) (G.c f6) f135 (G.d f30)
  have f137 : G.Pos (G.R (G.R b)) a (G.R y) := G.gpp f36 (G.c f136) (G.c f28) (G.d f120) (G.d f6)
  have f138 : G.Pos (G.R (G.R b)) b (G.R y) := G.gpq f7 (G.d f120) f137 (G.c f72) f36
  have f139 : G.Pos b (G.R y) a := G.gpq (G.d f91) (G.d f7) f134 (G.c f138) f81
  have f140 : G.Pos (G.R y) (G.R (G.R w)) b := G.gpp (G.c f133) (G.c f117) (G.c tyw.t2) (G.c f139) (G.d f107)
  have f141 : G.Pos (G.R a) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl lwd.u1
  have f142 : G.Pos (G.R a) (G.R (G.R w)) b := G.gpq f141 f13 (G.c f68) (G.c lwd.v2) (G.c f125)
  have f143 : G.Pos (G.R b) (G.R y) d := G.rotP rfl rfl (G.cube d).symm ryd.u2
  have f144 : G.Pos G.O x (G.R b) := G.gpq (G.d f0) f17 nb (G.c f11) hab.o2
  have f145 : G.Pos x (G.R b) d := G.gpp (G.c f144) (G.d rdx.u0) (G.c cx.d2) (G.d qdx.o1) (G.c f0)
  have f146 : G.Pos (G.R b) (G.R y) x := G.gpp f143 (G.c ryx.v0) (G.c f118) (G.c f145) (G.c ryd.v0)
  have f147 : G.Pos a x (G.R b) := G.gpq (G.d f1) (G.d f122) (G.d f84) cx.d3 hab.t1
  have f148 : G.Pos x (G.R y) b := G.gpq (G.d f146) (G.c f1) (G.c cx.d2) (G.c lyx.u1) (G.c f147)
  have f149 : G.Pos (G.R a) (G.R y) b := G.gpq f124 f13 (G.c f68) (G.c lyd.v1) (G.c f125)
  have f150 : G.Pos b x (G.R (G.R w)) := G.gpq cx.d1 (G.d f140) (G.d f142) (G.d f148) (G.d f149)
  have f151 : G.Pos (G.R y) (G.R (G.R y)) b := G.gpp (G.c f112) (G.c f117) f131 (G.c f139) (G.d f107)
  have f152 : G.Pos (G.R a) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl lyd.u1
  have f153 : G.Pos (G.R a) (G.R (G.R y)) b := G.gpq f152 f13 (G.c f68) (G.c lyd.v2) (G.c f125)
  have f154 : G.Pos b x (G.R (G.R y)) := G.gpq cx.d1 (G.d f151) (G.d f153) (G.d f148) (G.d f149)
  have f155 : G.Pos (G.R a) G.O z := G.gpp (G.d na) (G.c cz.d1) (G.d hab.o2) (G.d cz.d3) (G.d hab.t1)
  have f156 : G.Pos G.O z (G.R b) := G.gpq (G.d f2) f17 nb (G.c f155) hab.o2
  have f157 : G.Pos z (G.R b) d := G.gpp (G.c f156) (G.d rdz.u0) (G.c cz.d2) (G.d qdz.o1) (G.c f2)
  have f158 : G.Pos (G.R b) (G.R y) z := G.gpp f143 (G.c ryz.v0) (G.c f118) (G.c f157) (G.c ryd.v0)
  have f159 : G.Pos a z (G.R b) := G.gpq (G.d f3) (G.d f122) (G.d f84) cz.d3 hab.t1
  have f160 : G.Pos z (G.R y) b := G.gpq (G.d f158) (G.c f3) (G.c cz.d2) (G.c lyz.u1) (G.c f159)
  have f161 : G.Pos b z (G.R (G.R w)) := G.gpq cz.d1 (G.d f140) (G.d f142) (G.d f160) (G.d f149)
  have f162 : G.Pos b z (G.R (G.R y)) := G.gpq cz.d1 (G.d f151) (G.d f153) (G.d f160) (G.d f149)
  have f163 : G.Pos (G.R w) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl rwd.v1
  have f164 : G.Pos (G.R (G.R w)) b d := G.rotP rfl (G.cube b).symm (G.cube d).symm f163
  have f165 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl ryd.v1
  have f166 : G.Pos (G.R (G.R y)) b d := G.rotP rfl (G.cube b).symm (G.cube d).symm f165
  have f167 : G.Pos (G.R a) (G.R x) y := G.gpp f24 (G.c lyz.v0) f23 (G.d cy.d3) (G.d cz.d3)
  have f168 : G.Pos (G.R a) (G.R x) (G.R (G.R y)) := G.rotP rfl rfl rfl lyx.u1
  have f169 : G.Pos (G.R x) (G.R (G.R y)) y := G.gpp (G.c f61) (G.c f167) (G.c f168) (G.d f51) (G.c f24)
  have f170 : G.Pos y (G.R (G.R y)) b := G.gpq (G.d f169) (G.d f110) (G.c ryx.u1) (G.c f62) (G.c f51)
  have f171 : G.Pos (G.R (G.R y)) b (G.R (G.R w)) := G.gpp (G.c f170) (G.c f105) (G.c f151) f114 (G.c f131)
  have f172 : G.Pos a d (G.R (G.R x)) := G.gpq cd.c1 f99 (G.d f98) f26 (G.d f25)
  have f173 : G.Pos (G.R (G.R x)) d x := G.gpq (G.d f172) (G.d f83) (G.d f103) (G.d rdx.u2) (G.c f98)
  have f174 : G.Pos x z d := G.gpp (G.c f67) (G.d rdx.u0) f95 (G.d f173) (G.c f83)
  have f175 : G.Pos (G.R w) (G.R (G.R x)) d := G.rotP rfl rfl (G.cube d).symm bwdx.v2
  have f176 : G.Pos (G.R b) (G.R w) (G.R (G.R d)) := G.rotP rfl rfl rfl rwd.u1
  have f177 : G.Pos (G.R (G.R b)) (G.R (G.R w)) d := G.rotP rfl rfl (G.cube d).symm f176
  have f178 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp f21 f13 f18 (G.c lyd.v0) (G.c cy.d1)
  have f179 : G.Pos (G.R a) (G.R w) a := G.gpp f8 (G.d cd.c2) (G.c lwd.v1) f20 f178
  have f180 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f20) (G.c f4) f32 (G.d f8) (G.d f16)
  have f181 : G.Pos a (G.R w) (G.R (G.R w)) := G.gpq (G.d f179) (G.d f9) f53 (G.c f180) (G.d f20)
  have f182 : G.Pos (G.R w) (G.R (G.R d)) (G.R (G.R w)) := G.rotP rfl rfl rfl qwd.t2
  have f183 : G.Pos (G.R a) (G.R w) G.O := G.gpp f8 f12 (G.c lwd.v1) (G.c f15) f178
  have f184 : G.Pos G.O (G.R w) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl qwd.o2
  have f185 : G.Pos (G.R d) (G.R w) (G.R (G.R d)) := G.rotP rfl rfl rfl qwd.t1
  have f186 : G.Pos G.O (G.R d) (G.R w) := G.rotP G.RO.symm rfl rfl qwd.o1
  have f187 : G.Pos (G.R w) (G.R (G.R d)) w := G.gpp (G.c f184) (G.d qwd.t2) (G.c f185) (G.d nw) (G.d f186)
  have f188 : G.Pos (G.R d) (G.R x) d := G.gpp (G.d f93) (G.d qdx.t1) (G.c qdx.t2) (G.d nd) (G.d qdx.o2)
  have f189 : G.Pos (G.R a) (G.R x) d := G.gpp f24 (G.c ldz.v0) f23 (G.d cd.c2) (G.d cz.d3)
  have f190 : G.Pos (G.R x) (G.R d) (G.R a) := G.gpq (G.c f188) (G.c f167) (G.c f189) (G.c bydx.v1) (G.c bydx.v0)
  have f191 : G.Pos (G.R a) (G.R d) (G.R w) := G.rotP rfl rfl rfl lwd.u0
  have f192 : G.Pos (G.R a) (G.R x) (G.R w) := G.gpp (G.d f190) (G.c lwd.v1) f189 f191 (G.c f125)
  have f193 : G.Pos (G.R x) (G.R w) (G.R (G.R d)) := G.rotP rfl rfl rfl bwdx.u1
  have f194 : G.Pos (G.R a) (G.R w) w := G.gpp f179 (G.c lwd.v0) (G.c lwd.v1) (G.d cw.d3) (G.d cd.c2)
  have f195 : G.Pos (G.R w) (G.R (G.R d)) (G.R a) := G.gpp f187 (G.d f192) (G.c f193) (G.c f194) (G.d qwx.t2)
  have f196 : G.Pos G.O (G.R w) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl nw
  have f197 : G.Pos (G.R w) (G.R (G.R w)) (G.R a) := G.gpq f182 (G.c f183) f195 (G.c f196) (G.c f184)
  have f198 : G.Pos (G.R w) (G.R (G.R w)) d := G.gpp (G.c f181) (G.d lwd.v1) f197 (G.d lwd.u1) (G.c f179)
  have f199 : G.Pos (G.R b) (G.R (G.R d)) (G.R x) := G.rotP rfl rfl rfl rdx.v0
  have f200 : G.Pos (G.R (G.R b)) d (G.R (G.R x)) := G.rotP rfl (G.cube d).symm rfl f199
  have f201 : G.Pos (G.R w) (G.R (G.R b)) d := G.rotP rfl rfl (G.cube d).symm rwd.v2
  have f202 : G.Pos d (G.R (G.R x)) (G.R (G.R w)) := G.gpq (G.d f175) (G.d f177) (G.d f198) (G.c f200) (G.d f201)
  have f203 : G.Pos (G.R w) (G.R (G.R b)) (G.R x) := G.rotP rfl rfl rfl rwx.v0
  have f204 : G.Pos (G.R a) (G.R x) (G.R (G.R b)) := G.gpq (G.d f77) (G.d f31) (G.d f71) f10 f16
  have f205 : G.Pos (G.R x) (G.R w) a := G.gpp (G.d f203) (G.c f24) (G.c f192) (G.d f47) (G.c f204)
  have f206 : G.Pos a b (G.R w) := G.gpp (G.d f25) (G.c f180) f48 (G.d f205) (G.c f33)
  have f207 : G.Pos a (G.R w) (G.R (G.R x)) := G.gpq f206 (G.d f96) (G.d f98) (G.c f180) f48
  have f208 : G.Pos (G.R a) (G.R w) b := G.gpq f191 f13 (G.c f68) (G.c lwd.v1) (G.c f125)
  have f209 : G.Pos (G.R x) (G.R y) (G.R (G.R d)) := G.rotP rfl rfl rfl bydx.u1
  have f210 : G.Pos (G.R x) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f37 (G.c bydx.v2) (G.c f42) f209 (G.c qyx.t2)
  have f211 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.c2
  have f212 : G.Pos (G.R a) (G.R d) a := G.gpp f211 (G.d cd.c2) (G.c f125) f20 f178
  have f213 : G.Pos (G.R a) (G.R d) w := G.gpp f212 (G.c lwd.v0) (G.c f125) (G.d cw.d3) (G.d cd.c2)
  have f214 : G.Pos (G.R d) (G.R (G.R x)) (G.R a) := G.gpq (G.d f88) (G.d f68) (G.c f124) (G.c rdx.v2) f91
  have f215 : G.Pos (G.R d) (G.R (G.R x)) w := G.gpp (G.c rdx.v2) (G.c f213) f214 (G.d rwd.u1) (G.d f68)
  have f216 : G.Pos w (G.R x) (G.R (G.R x)) := G.gpp bwdx.v1 (G.c rwx.u2) (G.c rwx.u1) (G.d f215) (G.c rwd.u1)
  have f217 : G.Pos b w (G.R (G.R a)) := G.gpq cw.d1 f39 (G.d f18) rwx.u0 cx.d1
  have f218 : G.Pos (G.R d) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl lyd.v0
  have f219 : G.Pos (G.R d) (G.R (G.R a)) G.O := G.gpp f218 (G.d qyd.o2) f41 (G.c f89) (G.c qyd.t2)
  have f220 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpp f219 (G.d qyd.t1) f41 (G.d nd) (G.d qyd.o2)
  have f221 : G.Pos (G.R d) (G.R (G.R a)) x := G.gpp f220 (G.d bydx.u1) f41 (G.d qdx.t1) (G.d qyd.t1)
  have f222 : G.Pos (G.R d) (G.R (G.R a)) w := G.gpp f221 (G.c f213) (G.c f211) (G.d bwdx.u1) (G.d ldx.v1)
  have f223 : G.Pos w (G.R x) (G.R (G.R a)) := G.gpp bwdx.v1 (G.c f217) (G.c rwx.u1) (G.d f222) (G.c rwd.u1)
  have f224 : G.Pos (G.R x) (G.R (G.R d)) (G.R (G.R x)) := G.rotP rfl rfl rfl qdx.t2
  have f225 : G.Pos (G.R x) (G.R (G.R a)) (G.R (G.R x)) := G.gpp f210 (G.c f216) (G.c f223) f224 (G.c bwdx.v2)
  have f226 : G.Pos (G.R (G.R a)) (G.R (G.R x)) (G.R a) := G.gpp f96 (G.d f10) (G.c f225) (G.c f20) f33
  have f227 : G.Pos (G.R a) (G.R w) (G.R (G.R x)) := G.gpp f8 (G.c f97) f208 (G.d f226) f18
  have f228 : G.Pos (G.R w) (G.R (G.R x)) x := G.gpp (G.c f207) (G.d lwx.v1) (G.c f227) (G.d lwx.u1) (G.c f179)
  have f229 : G.Pos (G.R w) (G.R (G.R x)) (G.R (G.R w)) := G.rotP rfl rfl rfl qwx.t2
  have f230 : G.Pos (G.R (G.R x)) (G.R (G.R w)) x := G.gpp (G.c f202) (G.c f228) (G.c f229) f173 (G.c f175)
  have f231 : G.Pos x z (G.R (G.R w)) := G.gpp (G.c f67) (G.c f150) f95 (G.d f230) (G.c f83)
  have f232 : G.Pos (G.R (G.R x)) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm f209
  have f233 : G.Pos a (G.R y) (G.R (G.R x)) := G.gpq (G.d f139) (G.d f96) (G.d f98) (G.c f108) f48
  have f234 : G.Pos y (G.R y) x := G.gpq qyx.t2 (G.d qyx.o1) (G.c qyx.t1) (G.c ny) (G.c qyx.o2)
  have f235 : G.Pos (G.R y) (G.R (G.R x)) d := G.rotP rfl rfl (G.cube d).symm bydx.v2
  have f236 : G.Pos (G.R x) (G.R y) (G.R (G.R x)) := G.rotP rfl rfl rfl qyx.t1
  have f237 : G.Pos y (G.R y) d := G.gpp (G.c ny) (G.c ryd.u0) f117 (G.d qyd.o1) (G.c f116)
  have f238 : G.Pos (G.R x) (G.R y) d := G.rotP rfl rfl (G.cube d).symm bydx.u2
  have f239 : G.Pos (G.R y) (G.R (G.R x)) y := G.gpp f235 (G.d qyx.t2) (G.c f236) (G.c f237) (G.c f238)
  have f240 : G.Pos (G.R y) (G.R (G.R x)) x := G.gpp (G.c f233) (G.c f234) f239 (G.d lyx.u1) (G.d f107)
  have f241 : G.Pos (G.R (G.R x)) (G.R (G.R y)) x := G.gpp f232 (G.c f240) (G.c f119) f173 (G.c f235)
  have f242 : G.Pos x z (G.R (G.R y)) := G.gpp (G.c f67) (G.c f154) f95 (G.d f241) (G.c f83)
  have f243 : G.Pos (G.R w) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl bwdx.v1
  have f244 : G.Pos (G.R (G.R w)) x d := G.rotP rfl (G.cube x).symm (G.cube d).symm f243
  have f245 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl bydx.v1
  have f246 : G.Pos (G.R (G.R y)) x d := G.rotP rfl (G.cube x).symm (G.cube d).symm f245
  have f247 : G.Pos y (G.R (G.R y)) x := G.gpq (G.d f169) (G.d lyx.u0) (G.c qyx.t1) (G.c f62) (G.c f51)
  have f248 : G.Pos (G.R y) (G.R (G.R y)) x := G.gpp (G.c f112) (G.c f234) f131 (G.d lyx.u1) (G.d f107)
  have f249 : G.Pos (G.R (G.R y)) x (G.R (G.R w)) := G.gpp (G.c f247) (G.c f105) (G.c f248) f114 (G.c f131)
  have f250 : G.Pos (G.R w) (G.R (G.R z)) (G.R (G.R d)) := G.rotP rfl rfl rfl bwdz.v1
  have f251 : G.Pos (G.R (G.R w)) z d := G.rotP rfl (G.cube z).symm (G.cube d).symm f250
  have f252 : G.Pos (G.R y) (G.R (G.R z)) (G.R (G.R d)) := G.rotP rfl rfl rfl bydz.v1
  have f253 : G.Pos (G.R (G.R y)) z d := G.rotP rfl (G.cube z).symm (G.cube d).symm f252
  have f254 : G.Pos y (G.R x) z := G.gpp bydx.v0 (G.c ryz.u0) (G.c ryx.u1) (G.c bydz.u0) (G.c ryd.u0)
  have f255 : G.Pos y (G.R (G.R y)) z := G.gpq (G.d f169) (G.d lyz.u0) f254 (G.c f62) (G.c f51)
  have f256 : G.Pos y (G.R y) z := G.gpp (G.c ny) (G.c ryz.u0) f117 (G.d qyz.o1) (G.c f116)
  have f257 : G.Pos (G.R y) (G.R (G.R y)) z := G.gpp (G.c f112) (G.c f256) f131 (G.d lyz.u1) (G.d f107)
  have f258 : G.Pos (G.R (G.R y)) z (G.R (G.R w)) := G.gpp (G.c f255) (G.c f105) (G.c f257) f114 (G.c f131)
  have f259 : G.Pos (G.R x) (G.R (G.R y)) d := G.gpp (G.c f61) (G.c f189) (G.c f168) (G.d f26) (G.c f24)
  have f260 : G.Pos d y (G.R (G.R y)) := G.gpp (G.d bydx.v0) (G.c lyd.u2) (G.c lyd.u0) (G.d f259) (G.c f26)
  have f261 : G.Pos (G.R y) (G.R (G.R y)) d := G.gpp (G.c f112) (G.c f237) f131 (G.d lyd.u1) (G.d f107)
  have f262 : G.Pos (G.R (G.R y)) d (G.R (G.R w)) := G.gpp (G.d f260) (G.c f105) (G.c f261) f114 (G.c f131)
  exact ⟨(G.d f1), (G.d f3), cd.c1, f56, f65, (G.d f104), ldx.u0, lwx.u2, lyx.u2, ldz.u0, lwz.u2, lyz.u2, lwd.u2, lyd.u2, (G.c f132), (G.d f95), (G.c rdx.u0), f150, f154, (G.c rdz.u0), f161, f162, (G.c f164), (G.c f166), (G.c f171), f174, f231, f242, (G.c f244), (G.c f246), (G.c f249), (G.c f251), (G.c f253), (G.c f258), (G.c f262)⟩

end ErdosSzekeres.CapOrbit
