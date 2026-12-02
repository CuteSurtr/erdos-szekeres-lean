import CapSignBase

/-!
# Sign derivations (generated)

Every lemma below is a chain of three-term Grassmann-Pluecker steps (`gpp`, `gpq`) and rotations (`rotP`)
written out as explicit terms. The generator only searches; the kernel checks every step.
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Two-end insertion. Heptagon: b2, a0, x0, d2, e2, f2, y2. -/
theorem sg_no_CDDDC (G : Geo Pt) {a b x y d e f : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (ny : G.Pos G.O y (G.R y))
    (nd : G.Pos G.O d (G.R d))
    (ne : G.Pos G.O e (G.R e))
    (hab : Hx G a b)
    (cx : Ccap G a b x)
    (cy : Ccap G a b y)
    (cd : Dcap G a b d)
    (ce : Dcap G a b e)
    (cf : Dcap G a b f)
    (lxd : Sup G a d x)
    (rxd : Sup G x b d)
    (qxd : Hx G x d)
    (bxde : Sup G x e d)
    (bxdf : Sup G x f d)
    (bxdy : Sup G x y d)
    (lxe : Sup G a e x)
    (rxe : Sup G x b e)
    (qxe : Hx G x e)
    (bxef : Sup G x f e)
    (bxey : Sup G x y e)
    (lxf : Sup G a f x)
    (rxf : Sup G x b f)
    (bxfy : Sup G x y f)
    (lxy : Sup G a y x)
    (rxy : Sup G x b y)
    (qxy : Hx G x y)
    (lde : Sup G a e d)
    (rde : Sup G b d e)
    (qde : Hx G e d)
    (bdef : Sup G f d e)
    (bdey : Sup G y d e)
    (ldf : Sup G a f d)
    (rdf : Sup G b d f)
    (qdf : Hx G f d)
    (bdfy : Sup G y d f)
    (ldy : Sup G a y d)
    (rdy : Sup G b d y)
    (qdy : Hx G y d)
    (lef : Sup G a f e)
    (ref : Sup G b e f)
    (qef : Hx G f e)
    (befy : Sup G y e f)
    (ley : Sup G a y e)
    (rey : Sup G b e y)
    (qey : Hx G y e)
    (lfy : Sup G a y f) :
    Hept G (G.R (G.R b)) a x (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := by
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
  have f20 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl cy.c2
  have f21 : G.Pos b (G.R a) (G.R y) := G.gpp cd.d1 f3 (G.c hab.t1) rdy.u1 (G.c f2)
  have f22 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f23 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f7 (G.d hab.o2) (G.c hab.t2) (G.c f22) (G.c f10)
  have f24 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f25 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f22) (G.c cd.d1) f23 f24 (G.d hab.o2)
  have f26 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f22) (G.d cd.d3) f25 (G.d na) f24
  have f27 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f26 (G.c ce.d1) f23 (G.d ce.d3) (G.d hab.t1)
  have f28 : G.Pos (G.R a) (G.R y) e := G.gpp f20 (G.c ce.d1) (G.c f21) f27 f23
  have f29 : G.Pos (G.R a) (G.R y) a := G.gpp f20 (G.d ce.d3) f28 f26 f27
  have f30 : G.Pos a f G.O := G.gpq lfy.u0 (G.c na) f0 cf.d3 cy.c2
  have f31 : G.Pos a b f := G.gpp cy.c1 f30 (G.c hab.o1) lfy.u0 f0
  have f32 : G.Pos a f (G.R y) := G.gpq f31 (G.d f29) (G.d f3) cf.d3 hab.t1
  have f33 : G.Pos a x (G.R y) := G.gpq lxf.u0 (G.d f29) f32 cx.c2 cf.d3
  have f34 : G.Pos a x (G.R (G.R b)) := G.gpq cx.c1 f19 (G.c f13) f33 (G.d f3)
  have f35 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f36 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f35
  have f37 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f38 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f37
  have f39 : G.Pos (G.R b) (G.R (G.R a)) (G.R f) := G.rotP rfl rfl rfl cf.d1
  have f40 : G.Pos (G.R (G.R b)) a (G.R (G.R f)) := G.rotP rfl (G.cube a).symm rfl f39
  have f41 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R y)) := G.rotP rfl rfl rfl rdy.v1
  have f42 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f43 : G.Pos (G.R (G.R a)) G.O (G.R d) := G.gpp (G.d f22) (G.c f35) (G.d f4) (G.d f42) (G.d f7)
  have f44 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R d) := G.gpp (G.c f11) (G.c f35) (G.c f6) f43 (G.d f4)
  have f45 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f46 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f12 (G.c f44) (G.c f8) (G.d f45) (G.d f6)
  have f47 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R y)) := G.rotP rfl rfl rfl f17
  have f48 : G.Pos (G.R (G.R b)) a (G.R (G.R y)) := G.gpp f12 (G.c f41) f46 f47 (G.d f45)
  have f49 : G.Pos (G.R b) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl rxd.v0
  have f50 : G.Pos (G.R (G.R b)) x (G.R (G.R d)) := G.rotP rfl (G.cube x).symm rfl f49
  have f51 : G.Pos (G.R b) (G.R (G.R x)) (G.R e) := G.rotP rfl rfl rfl rxe.v0
  have f52 : G.Pos (G.R (G.R b)) x (G.R (G.R e)) := G.rotP rfl (G.cube x).symm rfl f51
  have f53 : G.Pos (G.R b) (G.R (G.R x)) (G.R f) := G.rotP rfl rfl rfl rxf.v0
  have f54 : G.Pos (G.R (G.R b)) x (G.R (G.R f)) := G.rotP rfl (G.cube x).symm rfl f53
  have f55 : G.Pos a x (G.R b) := G.gpq cx.c1 (G.d f15) (G.d f14) cx.c2 hab.t1
  have f56 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f11) (G.d f7) (G.c f6) (G.d f22) (G.d f4)
  have f57 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f8 (G.d f7) (G.c f6) (G.c f26) f56
  have f58 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c lxd.v0) f24 (G.d cx.c2) (G.d cd.d3)
  have f59 : G.Pos (G.R a) x b := G.gpq f58 (G.c cd.d1) (G.d hab.o2) (G.c lxd.v0) f24
  have f60 : G.Pos (G.R a) (G.R b) x := G.gpp f15 f59 (G.c hab.t2) (G.d cx.c2) (G.d hab.t1)
  have f61 : G.Pos (G.R b) (G.R (G.R a)) x := G.gpp (G.d f57) (G.c f60) (G.c f7) (G.d f55) (G.c f15)
  have f62 : G.Pos (G.R b) (G.R d) a := G.gpq f35 (G.d f12) (G.d f57) f45 f6
  have f63 : G.Pos (G.R b) (G.R d) x := G.gpq f35 (G.d f55) f61 f62 (G.d f57)
  have f64 : G.Pos (G.R b) (G.R (G.R b)) x := G.gpq f45 (G.d f55) f63 (G.d f12) f62
  have f65 : G.Pos (G.R (G.R b)) x (G.R d) := G.gpq (G.d f34) (G.d f45) f46 (G.c f64) f12
  have f66 : G.Pos (G.R (G.R b)) x (G.R (G.R y)) := G.gpp (G.c f64) (G.c f41) f65 f47 (G.d f45)
  have f67 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f68 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f67
  have f69 : G.Pos (G.R b) (G.R d) (G.R f) := G.rotP rfl rfl rfl rdf.u0
  have f70 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f69
  have f71 : G.Pos (G.R d) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdy.t2
  have f72 : G.Pos d (G.R a) (G.R d) := G.gpp lxd.v1 (G.c nd) (G.d f24) qxd.t2 (G.c qxd.o2)
  have f73 : G.Pos b d G.O := G.gpq cd.d1 (G.c nb) (G.c hab.o2) cd.d2 hab.t2
  have f74 : G.Pos d (G.R d) b := G.gpq qdy.t2 (G.c f73) (G.c rdy.u1) (G.c nd) (G.c qdy.o2)
  have f75 : G.Pos d (G.R b) (G.R d) := G.gpp rdy.v1 f74 (G.c cd.d2) qdy.t2 (G.c rdy.u1)
  have f76 : G.Pos (G.R a) (G.R e) (G.R d) := G.rotP rfl rfl rfl lde.u0
  have f77 : G.Pos (G.R d) (G.R a) (G.R b) := G.gpq (G.d f72) (G.c f67) (G.d f75) (G.d f76) (G.d qde.t2)
  have f78 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f6 (G.d f10) (G.c f7) (G.c f9) (G.c f4)
  have f79 : G.Pos (G.R b) (G.R d) G.O := G.gpp f45 (G.d f10) (G.d f77) (G.c f9) f78
  have f80 : G.Pos (G.R b) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl rdy.u1
  have f81 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f82 : G.Pos G.O (G.R d) (G.R (G.R y)) := G.rotP G.RO.symm rfl rfl qdy.o2
  have f83 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f71 (G.c f79) (G.c f80) (G.c f81) (G.c f82)
  have f84 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R d)) := G.gpp f41 f83 (G.c f45) f71 (G.c f80)
  have f85 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f86 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f85
  have f87 : G.Pos (G.R d) (G.R (G.R b)) e := G.rotP rfl rfl (G.cube e).symm rde.v2
  have f88 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f89 : G.Pos d (G.R d) e := G.gpp (G.c nd) (G.c rde.u0) f74 (G.d qde.o1) (G.c f73)
  have f90 : G.Pos G.O (G.R e) (G.R d) := G.rotP G.RO.symm rfl rfl qde.o1
  have f91 : G.Pos (G.R e) (G.R d) e := G.gpp (G.c f90) (G.d qde.t1) (G.c qde.t2) (G.d ne) (G.d qde.o2)
  have f92 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f87 (G.d qde.t2) f88 (G.c f89) (G.c f91)
  have f93 : G.Pos (G.R a) (G.R f) (G.R d) := G.rotP rfl rfl rfl ldf.u0
  have f94 : G.Pos (G.R d) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl rdf.v0
  have f95 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f92 (G.d f93) f94 (G.d f72) (G.d qdf.t2)
  have f96 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f97 : G.Pos (G.R a) (G.R b) (G.R x) := G.rotP rfl rfl rfl cx.c1
  have f98 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f10) (G.c cd.d1) (G.c hab.t2) f24 (G.d hab.o2)
  have f99 : G.Pos (G.R a) (G.R x) b := G.gpq f97 (G.c cd.d1) (G.c hab.t2) (G.c lxd.v1) f98
  have f100 : G.Pos b (G.R x) a := G.gpq (G.d f99) (G.c f2) (G.c hab.t1) rxd.v0 cd.d1
  have f101 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f9) (G.d hab.t2) f78 (G.d nb) (G.d f10)
  have f102 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpp (G.c f17) (G.d f13) f3 (G.d f101) f14
  have f103 : G.Pos b (G.R x) (G.R (G.R b)) := G.gpp rxy.v1 (G.d f13) f100 f102 f3
  have f104 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp (G.d f99) (G.d f13) (G.c hab.t1) f103 f100
  have f105 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f4) (G.d hab.t2) (G.c f7) (G.d nb) (G.d f10)
  have f106 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f105) (G.d f23) cd.d2 hab.t2
  have f107 : G.Pos b (G.R x) (G.R (G.R a)) := G.gpq (G.d f99) f106 (G.d f23) rxd.v0 cd.d1
  have f108 : G.Pos (G.R x) (G.R b) (G.R d) := G.rotP rfl rfl rfl rxd.u0
  have f109 : G.Pos (G.R b) b (G.R x) := G.rotP rfl (G.cube b).symm rfl cx.c3
  have f110 : G.Pos (G.R d) (G.R (G.R a)) (G.R x) := G.rotP rfl rfl rfl lxd.v0
  have f111 : G.Pos (G.R x) (G.R b) (G.R (G.R a)) := G.gpp f108 (G.c f107) (G.d f109) (G.d f110) (G.c rxd.v1)
  have f112 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl cx.c2
  have f113 : G.Pos (G.R (G.R a)) G.O (G.R x) := G.gpp (G.d f22) (G.d f111) (G.d f4) (G.d f112) (G.d f7)
  have f114 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R x) := G.gpp (G.c f11) (G.d f111) (G.c f6) f113 (G.d f4)
  have f115 : G.Pos (G.R (G.R a)) a (G.R x) := G.gpp (G.c f26) (G.d f111) f57 (G.d f112) (G.d f7)
  have f116 : G.Pos (G.R x) (G.R y) (G.R d) := G.rotP rfl rfl rfl bxdy.u0
  have f117 : G.Pos b (G.R d) a := G.gpq (G.d f74) (G.c cx.c1) (G.c f2) (G.c rxd.u1) (G.c rxd.u0)
  have f118 : G.Pos (G.R a) (G.R d) (G.R x) := G.rotP rfl rfl rfl lxd.u0
  have f119 : G.Pos (G.R a) (G.R d) a := G.gpp f42 (G.d ce.d3) (G.c lde.v1) f26 f27
  have f120 : G.Pos b (G.R a) (G.R d) := G.gpp cd.d1 f117 (G.c hab.t1) (G.d f74) (G.c f2)
  have f121 : G.Pos (G.R d) a (G.R x) := G.gpp (G.c f117) (G.c f118) (G.c f119) (G.d rxd.v1) (G.d f120)
  have f122 : G.Pos (G.R x) (G.R y) a := G.gpp f116 (G.d lxy.u1) (G.c qxy.t2) (G.d f121) (G.c bxdy.v1)
  have f123 : G.Pos a (G.R x) (G.R (G.R b)) := G.gpq (G.d f100) f19 (G.c f13) (G.d f122) (G.d f3)
  have f124 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f100) (G.d f8) (G.c f13) (G.c f115) f123
  have f125 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f8 (G.d f107) f114 (G.d f124) f115
  have f126 : G.Pos (G.R d) (G.R (G.R a)) x := G.rotP rfl rfl (G.cube x).symm lxd.v2
  have f127 : G.Pos (G.R a) (G.R d) x := G.gpp f119 (G.c lxe.v0) (G.c lde.v1) (G.d cx.c2) (G.d ce.d3)
  have f128 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpp f126 (G.d f120) (G.c f42) (G.d rxd.u1) (G.c f127)
  have f129 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpq rxd.v1 (G.d f125) f103 (G.d f128) f107
  have f130 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R a) := G.gpp f86 (G.c f95) (G.c f96) (G.d f104) (G.d f129)
  have f131 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R y)) := G.gpp (G.c f78) (G.c f41) (G.c f95) f47 (G.d f45)
  have f132 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R y)) := G.gpp f130 (G.c f41) (G.c f96) f131 (G.c f95)
  have f133 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R y)) := G.gpp f68 (G.c f41) (G.c f84) f132 (G.c f96)
  have f134 : G.Pos (G.R b) (G.R e) (G.R f) := G.rotP rfl rfl rfl ref.u0
  have f135 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f134
  have f136 : G.Pos (G.R b) (G.R f) (G.R (G.R b)) := G.rotP rfl rfl rfl cf.d2
  have f137 : G.Pos (G.R (G.R b)) (G.R (G.R f)) b := G.rotP rfl rfl (G.cube b).symm f136
  have f138 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.v1
  have f139 : G.Pos a e G.O := G.gpq ley.u0 (G.c na) f0 ce.d3 cy.c2
  have f140 : G.Pos a b e := G.gpp cy.c1 f139 (G.c hab.o1) ley.u0 f0
  have f141 : G.Pos b e (G.R (G.R b)) := G.gpp rey.u1 (G.d f13) (G.c f140) f102 f3
  have f142 : G.Pos (G.R (G.R b)) (G.R (G.R f)) e := G.gpp f137 (G.c f87) (G.c f138) (G.d f141) (G.d f129)
  have f143 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f144 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f10) (G.c ce.d1) (G.c hab.t2) f143 (G.d hab.o2)
  have f145 : G.Pos b e G.O := G.gpq ce.d1 (G.c nb) (G.c hab.o2) ce.d2 hab.t2
  have f146 : G.Pos G.O e (G.R b) := G.gpq (G.d f145) f10 nb (G.c f143) hab.o2
  have f147 : G.Pos (G.R b) (G.R (G.R b)) e := G.gpp (G.c f9) (G.c f144) f78 (G.d f146) (G.d f10)
  have f148 : G.Pos (G.R (G.R b)) e (G.R (G.R y)) := G.gpp (G.c f147) (G.c f41) (G.c f87) f47 (G.d f45)
  have f149 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp f142 (G.c f41) (G.c f138) f148 (G.c f87)
  have f150 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f42
  have f151 : G.Pos b (G.R x) x := G.gpq (G.d f99) (G.c rxd.u0) (G.d f59) rxd.v0 cd.d1
  have f152 : G.Pos b (G.R (G.R d)) a := G.gpq rxd.v2 (G.c cx.c1) f100 (G.c rxd.u2) f151
  have f153 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpq hab.t1 (G.d f150) (G.d f152) (G.d f26) f124
  have f154 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f105 (G.c f98) (G.c f7) (G.d cd.d2) (G.d hab.t2)
  have f155 : G.Pos (G.R b) (G.R (G.R a)) (G.R y) := G.gpp f105 (G.c rdy.v1) f154 f17 (G.d cd.d2)
  have f156 : G.Pos (G.R (G.R a)) a (G.R y) := G.gpp (G.c f26) (G.c f155) f57 (G.d f20) (G.d f7)
  have f157 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpq (G.d f29) (G.d f150) f153 (G.c f156) (G.d f26)
  have f158 : G.Pos e (G.R e) a := G.gpq qxe.t2 (G.c f139) (G.c lxe.u1) (G.c ne) (G.c qxe.o2)
  have f159 : G.Pos e (G.R a) (G.R e) := G.gpp lxe.v1 (G.c ne) (G.d f143) qxe.t2 (G.c qxe.o2)
  have f160 : G.Pos e (G.R y) a := G.gpq (G.d f28) f158 (G.c ce.d3) qey.t2 f159
  have f161 : G.Pos a x (G.R (G.R d)) := G.gpq lxe.u0 f157 lde.u2 f33 (G.d f160)
  have f162 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f163 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f162
  have f164 : G.Pos a f (G.R (G.R a)) := G.gpq f31 (G.c f115) f124 lxf.u1 (G.d f100)
  have f165 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpq f32 (G.d f163) lef.u2 (G.c f156) f164
  have f166 : G.Pos a x (G.R (G.R e)) := G.gpq lxf.u0 f165 lef.u2 f33 f32
  have f167 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdf.t2
  have f168 : G.Pos (G.R d) (G.R (G.R f)) e := G.rotP rfl rfl (G.cube e).symm bdef.v2
  have f169 : G.Pos (G.R f) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl qdf.t1
  have f170 : G.Pos e (G.R f) (G.R d) := G.gpq (G.d bdef.v0) (G.d f91) (G.d f89) qef.t2 qde.t1
  have f171 : G.Pos (G.R d) (G.R (G.R f)) d := G.gpp f168 (G.d qdf.t2) (G.c f169) (G.c f89) (G.d f170)
  have f172 : G.Pos (G.R y) (G.R (G.R x)) (G.R e) := G.rotP rfl rfl rfl bxey.v0
  have f173 : G.Pos (G.R a) (G.R y) d := G.gpp f29 (G.c lde.v0) f28 (G.d cd.d3) (G.d ce.d3)
  have f174 : G.Pos (G.R a) (G.R y) (G.R (G.R x)) := G.rotP rfl rfl rfl lxy.u1
  have f175 : G.Pos (G.R y) (G.R (G.R x)) d := G.rotP rfl rfl (G.cube d).symm bxdy.v2
  have f176 : G.Pos (G.R y) (G.R e) (G.R a) := G.gpq f172 (G.c f173) (G.c f174) (G.c bdey.v1) f175
  have f177 : G.Pos (G.R a) (G.R y) f := G.gpp f28 (G.c cf.d1) (G.c f21) (G.c lef.v0) (G.c ce.d1)
  have f178 : G.Pos (G.R a) (G.R y) (G.R d) := G.gpp (G.d f176) (G.c ldf.v1) f177 f76 (G.c lef.v1)
  have f179 : G.Pos (G.R y) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfy.u1
  have f180 : G.Pos (G.R d) (G.R (G.R f)) (G.R a) := G.gpp f171 (G.d f178) (G.c f179) (G.d f72) (G.d qdy.t2)
  have f181 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f26) (G.c f35) f57 (G.d f42) (G.d f7)
  have f182 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f119) (G.d f150) f153 (G.c f181) (G.d f26)
  have f183 : G.Pos (G.R d) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl qxd.t2
  have f184 : G.Pos (G.R a) (G.R x) G.O := G.gpp f112 f24 (G.c lxd.v1) (G.c f22) f25
  have f185 : G.Pos (G.R a) (G.R d) G.O := G.gpp f118 f24 (G.c f72) f184 (G.c lxd.v1)
  have f186 : G.Pos (G.R a) (G.R d) (G.R (G.R x)) := G.rotP rfl rfl rfl lxd.u1
  have f187 : G.Pos G.O (G.R d) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qxd.o2
  have f188 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f183 (G.c f185) (G.c f186) (G.c f81) (G.c f187)
  have f189 : G.Pos (G.R d) (G.R (G.R f)) a := G.gpp f167 (G.c f119) f180 (G.c f182) f188
  have f190 : G.Pos b (G.R (G.R f)) a := G.gpq rdf.u2 (G.c cx.c1) (G.c f2) (G.c rxf.u2) (G.c rxd.u0)
  have f191 : G.Pos a x (G.R d) := G.gpq lxf.u0 (G.d f119) ldf.u1 cx.c2 cf.d3
  have f192 : G.Pos a x (G.R (G.R f)) := G.gpq cx.c1 (G.d f189) (G.d f190) f191 (G.d f117)
  have f193 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f20
  have f194 : G.Pos b (G.R (G.R y)) a := G.gpq rdy.u2 (G.c cx.c1) (G.c f2) (G.c rxy.u2) (G.c rxd.u0)
  have f195 : G.Pos a (G.R x) (G.R (G.R y)) := G.gpq (G.d f100) (G.d f193) (G.d f194) (G.c f115) f124
  have f196 : G.Pos (G.R a) (G.R x) a := G.gpp f112 (G.d ce.d3) (G.c lxe.v1) f26 f27
  have f197 : G.Pos a x (G.R x) := G.gpq lxf.u0 (G.d f196) lxf.u1 cx.c2 cf.d3
  have f198 : G.Pos a x (G.R (G.R y)) := G.gpq cx.c1 f195 (G.d f194) f197 (G.d f100)
  have f199 : G.Pos (G.R e) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl lde.v0
  have f200 : G.Pos (G.R (G.R e)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f199
  have f201 : G.Pos (G.R f) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldf.v0
  have f202 : G.Pos (G.R (G.R f)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f201
  have f203 : G.Pos (G.R y) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldy.v0
  have f204 : G.Pos (G.R (G.R y)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f203
  have f205 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.v1
  have f206 : G.Pos (G.R f) (G.R (G.R x)) (G.R e) := G.rotP rfl rfl rfl bxef.v0
  have f207 : G.Pos (G.R (G.R f)) x (G.R (G.R e)) := G.rotP rfl (G.cube x).symm rfl f206
  have f208 : G.Pos (G.R d) (G.R (G.R f)) x := G.gpp f189 (G.c f127) f180 (G.d f191) (G.c f119)
  have f209 : G.Pos (G.R (G.R f)) a (G.R (G.R e)) := G.gpp (G.d f192) (G.c f205) (G.c f189) f207 (G.c f208)
  have f210 : G.Pos (G.R d) (G.R (G.R y)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdey.v1
  have f211 : G.Pos b (G.R a) (G.R (G.R y)) := G.gpp cd.d1 f194 (G.c hab.t1) rdy.u2 (G.c f2)
  have f212 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R y)) := G.rotP rfl rfl rfl qxy.t2
  have f213 : G.Pos G.O (G.R y) (G.R (G.R y)) := G.rotP G.RO.symm rfl rfl ny
  have f214 : G.Pos G.O (G.R y) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qxy.o2
  have f215 : G.Pos (G.R y) (G.R (G.R y)) d := G.gpq f212 (G.d qdy.o2) f175 (G.c f213) (G.c f214)
  have f216 : G.Pos (G.R x) (G.R b) d := G.gpp f108 (G.c rxd.v0) (G.d f109) (G.c qxd.t2) (G.c rxd.v1)
  have f217 : G.Pos G.O d (G.R b) := G.gpq (G.d f73) f10 nb (G.c f24) hab.o2
  have f218 : G.Pos d (G.R x) (G.R y) := G.gpp (G.d f216) (G.c qdy.o2) (G.c qxd.o2) rdy.v1 (G.c f217)
  have f219 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpp f128 (G.d qxd.t2) f110 (G.c f74) (G.d rxd.v1)
  have f220 : G.Pos d (G.R x) (G.R (G.R a)) := G.gpq lxd.v1 (G.d f219) (G.d f25) qxd.t2 f72
  have f221 : G.Pos d (G.R y) (G.R (G.R a)) := G.gpq f218 (G.d f219) f220 qdy.t2 qxd.t2
  have f222 : G.Pos (G.R y) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl qdy.t1
  have f223 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R y)) := G.gpp f203 f215 (G.c f221) f222 (G.c qdy.t2)
  have f224 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R a) := G.gpp f193 (G.d f20) (G.c f223) (G.c f26) f156
  have f225 : G.Pos (G.R a) (G.R x) (G.R (G.R y)) := G.gpp f112 (G.c f211) f99 (G.d f224) f23
  have f226 : G.Pos (G.R (G.R y)) a (G.R a) := G.gpp (G.c f194) (G.d f225) (G.d f195) (G.d f211) (G.d rxy.v2)
  have f227 : G.Pos a (G.R d) (G.R (G.R y)) := G.gpq (G.d f119) (G.d f193) (G.c f226) (G.c f181) (G.d f26)
  have f228 : G.Pos (G.R (G.R y)) x (G.R (G.R e)) := G.rotP rfl (G.cube x).symm rfl f172
  have f229 : G.Pos (G.R a) (G.R (G.R a)) x := G.gpp f26 (G.c lxe.v0) f27 (G.d cx.c2) (G.d ce.d3)
  have f230 : G.Pos a x (G.R (G.R a)) := G.gpq cx.c1 (G.c f115) f124 f197 (G.d f100)
  have f231 : G.Pos (G.R (G.R a)) (G.R (G.R y)) x := G.gpp f193 (G.c f229) f224 (G.d f230) (G.c f26)
  have f232 : G.Pos (G.R x) (G.R (G.R y)) x := G.gpp (G.c f195) (G.c f151) (G.c rxy.v2) (G.d f197) (G.c f100)
  have f233 : G.Pos (G.R (G.R y)) x (G.R a) := G.gpp (G.d rxy.u2) (G.d f225) (G.c f232) (G.d f211) (G.d rxy.v2)
  have f234 : G.Pos x (G.R d) (G.R (G.R y)) := G.gpq (G.d f127) (G.d f231) (G.c f233) (G.d f126) (G.d f229)
  have f235 : G.Pos (G.R (G.R y)) a (G.R (G.R e)) := G.gpp (G.d f198) (G.c f210) (G.d f227) f228 (G.d f234)
  have f236 : G.Pos (G.R d) (G.R (G.R y)) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfy.v1
  have f237 : G.Pos (G.R y) (G.R (G.R x)) (G.R f) := G.rotP rfl rfl rfl bxfy.v0
  have f238 : G.Pos (G.R (G.R y)) x (G.R (G.R f)) := G.rotP rfl (G.cube x).symm rfl f237
  have f239 : G.Pos (G.R (G.R y)) a (G.R (G.R f)) := G.gpp (G.d f198) (G.c f236) (G.d f227) f238 (G.d f234)
  have f240 : G.Pos (G.R e) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl bxde.v0
  have f241 : G.Pos (G.R (G.R e)) x (G.R (G.R d)) := G.rotP rfl (G.cube x).symm rfl f240
  have f242 : G.Pos (G.R f) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl bxdf.v0
  have f243 : G.Pos (G.R (G.R f)) x (G.R (G.R d)) := G.rotP rfl (G.cube x).symm rfl f242
  have f244 : G.Pos (G.R y) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl bxdy.v0
  have f245 : G.Pos (G.R (G.R y)) x (G.R (G.R d)) := G.rotP rfl (G.cube x).symm rfl f244
  have f246 : G.Pos (G.R f) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdef.u0
  have f247 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f246
  have f248 : G.Pos (G.R y) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdey.u0
  have f249 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f248
  have f250 : G.Pos (G.R y) (G.R d) (G.R f) := G.rotP rfl rfl rfl bdfy.u0
  have f251 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f250
  have f252 : G.Pos (G.R y) (G.R e) (G.R f) := G.rotP rfl rfl rfl befy.u0
  have f253 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f252
  exact ⟨(G.d f34), f36, f38, f40, f48, f50, f52, f54, f66, f68, f70, f133, f135, f132, f149, f161, f166, f192, f198, (G.c f200), (G.c f202), (G.c f204), (G.c f209), (G.c f235), (G.c f239), (G.c f241), (G.c f243), (G.c f245), (G.c f207), (G.c f228), (G.c f238), (G.c f247), (G.c f249), (G.c f251), (G.c f253)⟩

/-- Two-end insertion. Cap families exchanged. Heptagon: a0, b0, x0, d0, e0, f0, y2. -/
theorem sg_no_DCCCD (G : Geo Pt) {a b x y d e f : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (ny : G.Pos G.O y (G.R y))
    (nd : G.Pos G.O d (G.R d))
    (ne : G.Pos G.O e (G.R e))
    (nf : G.Pos G.O f (G.R f))
    (hab : Hx G a b)
    (cx : Dcap G a b x)
    (cy : Dcap G a b y)
    (cd : Ccap G a b d)
    (ce : Ccap G a b e)
    (cf : Ccap G a b f)
    (lyf : Sup G a f y)
    (ryf : Sup G b y f)
    (qyf : Hx G f y)
    (byfe : Sup G e y f)
    (byfd : Sup G d y f)
    (byfx : Sup G x y f)
    (lye : Sup G a e y)
    (rye : Sup G b y e)
    (qye : Hx G e y)
    (byed : Sup G d y e)
    (byex : Sup G x y e)
    (lyd : Sup G a d y)
    (ryd : Sup G b y d)
    (qyd : Hx G d y)
    (bydx : Sup G x y d)
    (lyx : Sup G a x y)
    (ryx : Sup G b y x)
    (qyx : Hx G x y)
    (lfe : Sup G a e f)
    (rfe : Sup G f b e)
    (bfed : Sup G f d e)
    (bfex : Sup G f x e)
    (lfd : Sup G a d f)
    (rfd : Sup G f b d)
    (bfdx : Sup G f x d)
    (lfx : Sup G a x f)
    (rfx : Sup G f b x)
    (qfx : Hx G f x)
    (led : Sup G a d e)
    (red : Sup G e b d)
    (qed : Hx G e d)
    (bedx : Sup G e x d)
    (lex : Sup G a x e)
    (rex : Sup G e b x)
    (qex : Hx G e x)
    (ldx : Sup G a x d)
    (rdx : Sup G d b x)
    (qdx : Hx G d x) :
    Hept G a b x d e f (G.R (G.R y)) := by
  have f0 : G.Pos b x G.O := G.gpq cx.d1 (G.c nb) (G.c hab.o2) cx.d2 hab.t2
  have f1 : G.Pos b x a := G.gpq cx.d1 (G.d hab.o1) (G.c hab.t1) f0 (G.c hab.o2)
  have f2 : G.Pos (G.R b) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl cy.d1
  have f3 : G.Pos (G.R (G.R b)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f2
  have f4 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c cx.d1) (G.d hab.o2) (G.d cx.d3) (G.d hab.t1)
  have f5 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c lex.v0) f4 (G.d ce.c2) (G.d cx.d3)
  have f6 : G.Pos (G.R a) e b := G.gpq f5 (G.c cx.d1) (G.d hab.o2) (G.c lex.v0) f4
  have f7 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f8 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f9 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f10 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f11 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f12 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f8 (G.d f9) (G.c f10) (G.c f7) (G.c f11)
  have f13 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f7) (G.d hab.t2) f12 (G.d nb) (G.d f9)
  have f14 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c ldx.v0) f4 (G.d cd.c2) (G.d cx.d3)
  have f15 : G.Pos (G.R a) d b := G.gpq f14 (G.c cx.d1) (G.d hab.o2) (G.c ldx.v0) f4
  have f16 : G.Pos (G.R b) (G.R x) (G.R (G.R b)) := G.rotP rfl rfl rfl cx.d2
  have f17 : G.Pos (G.R b) (G.R (G.R a)) (G.R x) := G.rotP rfl rfl rfl cx.d1
  have f18 : G.Pos (G.R a) G.O y := G.gpp (G.d na) (G.c cy.d1) (G.d hab.o2) (G.d cy.d3) (G.d hab.t1)
  have f19 : G.Pos (G.R a) (G.R b) y := G.gpp (G.c f9) (G.c cy.d1) (G.c hab.t2) f18 (G.d hab.o2)
  have f20 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f11) (G.d hab.t2) (G.c f10) (G.d nb) (G.d f9)
  have f21 : G.Pos (G.R b) (G.R (G.R a)) y := G.gpp f20 (G.c f19) (G.c f10) (G.d cy.d2) (G.d hab.t2)
  have f22 : G.Pos (G.R b) (G.R x) (G.R a) := G.gpq f17 (G.c f19) (G.c f10) (G.c ryx.v1) f21
  have f23 : G.Pos (G.R b) (G.R x) G.O := G.gpp f16 (G.d f9) f22 (G.c f7) f12
  have f24 : G.Pos (G.R b) (G.R x) b := G.gpp f23 (G.d hab.t2) f22 (G.d nb) (G.d f9)
  have f25 : G.Pos b (G.R a) (G.R x) := G.gpp cy.d1 (G.c rdx.u1) (G.d f15) ryx.u1 ryd.u0
  have f26 : G.Pos b (G.R b) d := G.gpq hab.t2 (G.c rdx.u1) (G.d f15) (G.d f24) f25
  have f27 : G.Pos b (G.R b) e := G.gpq hab.t2 (G.c red.u0) (G.d f6) f26 (G.d f15)
  have f28 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp hab.t2 ce.c3 (G.d f6) (G.d f13) f27
  have f29 : G.Pos (G.R a) G.O f := G.gpp (G.d na) (G.c lfx.v0) f4 (G.d cf.c2) (G.d cx.d3)
  have f30 : G.Pos (G.R a) f b := G.gpq f29 (G.c cx.d1) (G.d hab.o2) (G.c lfx.v0) f4
  have f31 : G.Pos b (G.R (G.R b)) a := G.gpq f28 (G.c cf.c1) (G.c hab.t1) cf.c3 (G.d f30)
  have f32 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl cy.d3
  have f33 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f32
  have f34 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.c2
  have f35 : G.Pos d (G.R a) (G.R d) := G.gpp lyd.v0 (G.c nd) (G.d f14) qyd.t1 (G.c qyd.o1)
  have f36 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f37 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f10 (G.d hab.o2) (G.c hab.t2) (G.c f36) (G.c f9)
  have f38 : G.Pos (G.R a) (G.R (G.R a)) x := G.gpp (G.c f36) (G.c cx.d1) f37 f4 (G.d hab.o2)
  have f39 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f36) (G.d cx.d3) f38 (G.d na) f4
  have f40 : G.Pos (G.R a) (G.R (G.R a)) y := G.gpp f39 (G.c cy.d1) f37 (G.d cy.d3) (G.d hab.t1)
  have f41 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp f40 f15 f37 (G.c lyd.v0) (G.c cy.d1)
  have f42 : G.Pos (G.R a) (G.R d) a := G.gpp f34 (G.d cd.c2) (G.c f35) f39 f41
  have f43 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f44 : G.Pos a d G.O := G.gpq cd.c1 (G.c na) (G.c hab.o1) cd.c2 hab.t1
  have f45 : G.Pos a y G.O := G.gpq lyd.u0 (G.c na) f44 cy.d3 cd.c2
  have f46 : G.Pos a b y := G.gpp cd.c1 f45 (G.c hab.o1) lyd.u0 f44
  have f47 : G.Pos b (G.R a) (G.R d) := G.gpp cy.d1 rdx.v0 cx.d1 ryd.u1 ryx.u0
  have f48 : G.Pos b (G.R d) (G.R b) := G.gpq f47 cx.d2 hab.t2 rdx.v0 cx.d1
  have f49 : G.Pos b (G.R d) a := G.gpq ryd.u1 f43 (G.c f46) f48 cy.d2
  have f50 : G.Pos a e (G.R d) := G.gpq ce.c1 (G.d f42) (G.d f49) ce.c2 hab.t1
  have f51 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.gpp f20 (G.c ryd.v1) f21 (G.d f48) (G.d cy.d2)
  have f52 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f10
  have f53 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f9
  have f54 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f53) (G.d f10) (G.c f8) (G.d f36) (G.d f11)
  have f55 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f52 (G.d f10) (G.c f8) (G.c f39) f54
  have f56 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f39) (G.c f51) f55 (G.d f34) (G.d f10)
  have f57 : G.Pos b (G.R a) (G.R e) := G.gpp cy.d1 rex.v0 cx.d1 rye.u1 ryx.u0
  have f58 : G.Pos b (G.R e) (G.R b) := G.gpq f57 cx.d2 hab.t2 rex.v0 cx.d1
  have f59 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.gpp f20 (G.c rye.v1) f21 (G.d f58) (G.d cy.d2)
  have f60 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.c2
  have f61 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f39) (G.c f59) f55 (G.d f60) (G.d f10)
  have f62 : G.Pos b (G.R e) a := G.gpq rye.u1 f43 (G.c f46) f58 cy.d2
  have f63 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f11
  have f64 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f63) (G.d f8) (G.c f52) (G.d f7) (G.d f53)
  have f65 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f9) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f66 : G.Pos a y (G.R b) := G.gpq f46 (G.d f65) (G.d f43) cy.d3 hab.t1
  have f67 : G.Pos (G.R b) a (G.R d) := G.gpp (G.c f43) (G.c ryd.v1) (G.d f66) (G.d f48) (G.d cy.d2)
  have f68 : G.Pos a (G.R d) (G.R (G.R b)) := G.gpq (G.d f49) (G.c f64) (G.d f31) (G.c f67) (G.d f43)
  have f69 : G.Pos a y (G.R d) := G.gpq lye.u0 (G.d f42) f50 cy.d3 ce.c2
  have f70 : G.Pos (G.R d) G.O (G.R e) := G.gpp (G.d nd) (G.c byed.v1) (G.d qyd.o2) (G.d qed.t2) (G.d qyd.t1)
  have f71 : G.Pos (G.R e) (G.R d) e := G.gpp (G.d f70) (G.d qex.t1) (G.c bedx.v1) (G.d ne) (G.d qex.o2)
  have f72 : G.Pos (G.R d) a (G.R e) := G.gpp (G.d f50) (G.c byed.v1) (G.d f69) (G.c f71) (G.c byed.v0)
  have f73 : G.Pos a (G.R e) (G.R (G.R b)) := G.gpq (G.d f62) f68 (G.d f31) (G.c f72) (G.d f49)
  have f74 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f62) (G.d f52) (G.d f31) (G.c f61) f73
  have f75 : G.Pos a e G.O := G.gpq ce.c1 (G.c na) (G.c hab.o1) ce.c2 hab.t1
  have f76 : G.Pos e (G.R e) a := G.gpq qye.t1 (G.c f75) (G.c lye.u0) (G.c ne) (G.c qye.o1)
  have f77 : G.Pos a e (G.R (G.R a)) := G.gpq ce.c1 (G.c f61) f74 (G.d f76) (G.d f62)
  have f78 : G.Pos a (G.R d) (G.R (G.R y)) := G.gpq f50 (G.d f33) lye.u2 (G.c f56) f77
  have f79 : G.Pos a y (G.R (G.R y)) := G.gpq lye.u0 f78 lye.u2 f69 f50
  have f80 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpq cy.d3 f78 f79 (G.d f42) f69
  have f81 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f36
  have f82 : G.Pos a G.O (G.R (G.R y)) := G.gpq (G.c na) (G.d f33) f80 (G.d f81) (G.d f39)
  have f83 : G.Pos a b (G.R (G.R y)) := G.gpp (G.c hab.o1) (G.c f3) (G.d f31) f82 (G.d f63)
  have f84 : G.Pos (G.R a) (G.R y) a := G.gpp f32 (G.d cd.c2) (G.c lyd.v1) f39 f41
  have f85 : G.Pos a y (G.R y) := G.gpq lye.u0 (G.d f84) lye.u1 cy.d3 ce.c2
  have f86 : G.Pos (G.R (G.R a)) a (G.R y) := G.gpp (G.c f39) (G.c f2) f55 (G.d f32) (G.d f10)
  have f87 : G.Pos e (G.R a) (G.R e) := G.gpp lye.v0 (G.c ne) (G.d f5) qye.t1 (G.c qye.o1)
  have f88 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f40 f6 f37 (G.c lye.v0) (G.c cy.d1)
  have f89 : G.Pos (G.R a) (G.R e) a := G.gpp f60 (G.d ce.c2) (G.c f87) f39 f88
  have f90 : G.Pos a f (G.R e) := G.gpq cf.c1 (G.d f89) (G.d f62) cf.c2 hab.t1
  have f91 : G.Pos a y (G.R e) := G.gpq lyf.u0 (G.d f89) f90 cy.d3 cf.c2
  have f92 : G.Pos a y (G.R (G.R a)) := G.gpq f46 (G.c f61) f74 f91 (G.d f62)
  have f93 : G.Pos a (G.R y) (G.R (G.R y)) := G.gpq f85 (G.d f33) f79 (G.c f86) f92
  have f94 : G.Pos b y G.O := G.gpq cy.d1 (G.c nb) (G.c hab.o2) cy.d2 hab.t2
  have f95 : G.Pos y (G.R y) b := G.gpq qyx.t2 (G.c f94) (G.c ryx.u1) (G.c ny) (G.c qyx.o2)
  have f96 : G.Pos G.O (G.R y) (G.R (G.R y)) := G.rotP G.RO.symm rfl rfl ny
  have f97 : G.Pos y (G.R b) (G.R y) := G.gpp ryx.v1 f95 (G.c cy.d2) qyx.t2 (G.c ryx.u1)
  have f98 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R y)) := G.rotP rfl rfl rfl qyx.t2
  have f99 : G.Pos (G.R b) (G.R y) (G.R (G.R b)) := G.rotP rfl rfl rfl cy.d2
  have f100 : G.Pos b (G.R a) (G.R f) := G.gpp cy.d1 rfx.v0 cx.d1 ryf.u1 ryx.u0
  have f101 : G.Pos b (G.R f) (G.R b) := G.gpq f100 cx.d2 hab.t2 rfx.v0 cx.d1
  have f102 : G.Pos (G.R b) (G.R f) (G.R a) := G.gpq (G.d f101) (G.c f19) (G.d hab.t2) (G.c ryf.v1) (G.d cy.d2)
  have f103 : G.Pos (G.R a) (G.R b) f := G.gpp f65 f30 (G.c hab.t2) (G.d cf.c2) (G.d hab.t1)
  have f104 : G.Pos (G.R a) (G.R f) (G.R y) := G.rotP rfl rfl rfl lyf.u0
  have f105 : G.Pos f (G.R a) (G.R f) := G.gpp lyf.v0 (G.c nf) (G.d f29) qyf.t1 (G.c qyf.o1)
  have f106 : G.Pos (G.R a) (G.R b) (G.R y) := G.gpp (G.d f102) (G.c lyf.v1) f103 f104 (G.c f105)
  have f107 : G.Pos (G.R b) (G.R y) G.O := G.gpp f99 (G.d f9) (G.c f106) (G.c f7) f12
  have f108 : G.Pos (G.R b) (G.R y) (G.R (G.R x)) := G.rotP rfl rfl rfl ryx.u1
  have f109 : G.Pos G.O (G.R y) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qyx.o2
  have f110 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.gpq f98 (G.c f107) (G.c f108) (G.c f96) (G.c f109)
  have f111 : G.Pos (G.R y) (G.R (G.R y)) y := G.gpp (G.c f96) (G.d f97) f110 (G.d ny) (G.c f107)
  have f112 : G.Pos (G.R d) (G.R y) f := G.rotP rfl rfl (G.cube f).symm byfd.u2
  have f113 : G.Pos f e (G.R d) := G.gpq rfe.u0 (G.d byfd.v0) rfd.u1 (G.d byfe.u0) (G.d ryf.u0)
  have f114 : G.Pos (G.R d) (G.R y) e := G.gpp f112 (G.c byed.v0) (G.c qyd.t2) (G.d f113) (G.c byfd.v0)
  have f115 : G.Pos (G.R d) (G.R y) b := G.gpp f114 (G.d ryd.u1) (G.c qyd.t2) (G.d red.u1) (G.c byed.v0)
  have f116 : G.Pos (G.R (G.R a)) G.O (G.R y) := G.gpp (G.d f36) (G.c f2) (G.d f11) (G.d f32) (G.d f10)
  have f117 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R y) := G.gpp (G.c f53) (G.c f2) (G.c f8) f116 (G.d f11)
  have f118 : G.Pos (G.R (G.R b)) a (G.R y) := G.gpp f64 (G.c f117) (G.c f52) (G.d f99) (G.d f8)
  have f119 : G.Pos (G.R (G.R b)) b (G.R y) := G.gpq (G.c f31) (G.d f99) f118 (G.c f13) f64
  have f120 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpq f47 (G.d f13) f28 f48 hab.t2
  have f121 : G.Pos b (G.R y) a := G.gpq (G.d f115) f31 f49 (G.c f119) f120
  have f122 : G.Pos (G.R y) (G.R (G.R y)) b := G.gpp (G.c f93) (G.c f95) f111 (G.c f121) (G.d f85)
  have f123 : G.Pos (G.R a) (G.R f) (G.R (G.R y)) := G.rotP rfl rfl rfl lyf.u1
  have f124 : G.Pos (G.R a) (G.R (G.R y)) b := G.gpq f123 f30 (G.c f100) (G.c lyf.v2) (G.c f105)
  have f125 : G.Pos (G.R b) (G.R y) f := G.rotP rfl rfl (G.cube f).symm ryf.u2
  have f126 : G.Pos G.O x (G.R b) := G.gpq (G.d f0) f9 nb (G.c f4) hab.o2
  have f127 : G.Pos x (G.R b) f := G.gpp (G.c f126) (G.d rfx.u0) (G.c cx.d2) (G.d qfx.o1) (G.c f0)
  have f128 : G.Pos f e (G.R b) := G.gpq bfex.u0 (G.d ryf.v0) (G.d f127) (G.d byfe.u0) (G.d byfx.u0)
  have f129 : G.Pos (G.R b) (G.R y) e := G.gpp f125 (G.c rye.v0) (G.c f97) (G.d f128) (G.c ryf.v0)
  have f130 : G.Pos x (G.R b) e := G.gpp (G.c f126) (G.d rex.u0) (G.c cx.d2) (G.d qex.o1) (G.c f0)
  have f131 : G.Pos e d (G.R b) := G.gpq bedx.u0 (G.d rye.v0) (G.d f130) (G.d byed.u0) (G.d byex.u0)
  have f132 : G.Pos (G.R b) (G.R y) d := G.gpp f129 (G.c ryd.v0) (G.c f97) (G.d f131) (G.c rye.v0)
  have f133 : G.Pos x (G.R b) d := G.gpp (G.c f126) (G.d rdx.u0) (G.c cx.d2) (G.d qdx.o1) (G.c f0)
  have f134 : G.Pos (G.R b) (G.R y) x := G.gpp f132 (G.c ryx.v0) (G.c f97) (G.c f133) (G.c ryd.v0)
  have f135 : G.Pos a x (G.R b) := G.gpq (G.d f1) (G.d f65) (G.d f43) cx.d3 hab.t1
  have f136 : G.Pos x (G.R y) b := G.gpq (G.d f134) (G.c f1) (G.c cx.d2) (G.c lyx.u1) (G.c f135)
  have f137 : G.Pos (G.R a) (G.R y) b := G.gpq f104 f30 (G.c f100) (G.c lyf.v1) (G.c f105)
  have f138 : G.Pos b x (G.R (G.R y)) := G.gpq cx.d1 (G.d f122) (G.d f124) (G.d f136) (G.d f137)
  have f139 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl ryd.v1
  have f140 : G.Pos (G.R (G.R y)) b d := G.rotP rfl (G.cube b).symm (G.cube d).symm f139
  have f141 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rye.v1
  have f142 : G.Pos (G.R (G.R y)) b e := G.rotP rfl (G.cube b).symm (G.cube e).symm f141
  have f143 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl ryf.v1
  have f144 : G.Pos (G.R (G.R y)) b f := G.rotP rfl (G.cube b).symm (G.cube f).symm f143
  have f145 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl bydx.v1
  have f146 : G.Pos (G.R (G.R y)) x d := G.rotP rfl (G.cube x).symm (G.cube d).symm f145
  have f147 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R e)) := G.rotP rfl rfl rfl byex.v1
  have f148 : G.Pos (G.R (G.R y)) x e := G.rotP rfl (G.cube x).symm (G.cube e).symm f147
  have f149 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R f)) := G.rotP rfl rfl rfl byfx.v1
  have f150 : G.Pos (G.R (G.R y)) x f := G.rotP rfl (G.cube x).symm (G.cube f).symm f149
  have f151 : G.Pos e d (G.R x) := G.gpq red.u0 (G.d byex.v0) rex.u1 (G.d byed.u0) (G.d rye.u0)
  have f152 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl byfd.v1
  have f153 : G.Pos (G.R (G.R y)) d f := G.rotP rfl (G.cube d).symm (G.cube f).symm f152
  have f154 : G.Pos y (G.R y) f := G.gpp (G.c ny) (G.c ryf.u0) f95 (G.d qyf.o1) (G.c f94)
  have f155 : G.Pos y (G.R x) a := G.gpp qyx.t2 (G.d lyf.u0) byfx.v0 (G.c f85) f154
  have f156 : G.Pos (G.R b) (G.R y) (G.R x) := G.rotP rfl rfl rfl ryx.u0
  have f157 : G.Pos (G.R b) (G.R x) a := G.gpq f17 (G.d f64) (G.d f55) f16 f8
  have f158 : G.Pos (G.R b) (G.R y) a := G.gpq f2 f157 (G.d f55) f156 f17
  have f159 : G.Pos (G.R y) a (G.R x) := G.gpp (G.d f85) (G.c f156) (G.c f158) (G.d qyx.t2) (G.d f97)
  have f160 : G.Pos a (G.R x) (G.R (G.R y)) := G.gpq (G.d f155) f93 f79 (G.c f159) f85
  have f161 : G.Pos y (G.R x) (G.R (G.R y)) := G.gpp qyx.t2 (G.c f79) f155 (G.d f111) (G.c f85)
  have f162 : G.Pos f d (G.R x) := G.gpq rfd.u0 (G.d byfx.v0) rfx.u1 (G.d byfd.u0) (G.d ryf.u0)
  have f163 : G.Pos d (G.R x) a := G.gpq (G.d bydx.v0) (G.c lfd.u0) (G.c lyd.u0) (G.c f162) byfd.u0
  have f164 : G.Pos (G.R x) (G.R (G.R y)) d := G.gpp (G.c f160) (G.c bydx.v0) (G.c f161) (G.c f163) (G.c f155)
  have f165 : G.Pos d e (G.R (G.R y)) := G.gpq (G.c f151) (G.c f153) (G.d f164) (G.c bfed.u0) (G.c f162)
  have f166 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl byfe.v1
  have f167 : G.Pos (G.R (G.R y)) e f := G.rotP rfl (G.cube e).symm (G.cube f).symm f166
  exact ⟨(G.d f1), cd.c1, ce.c1, cf.c1, f83, ldx.u0, lex.u0, lfx.u0, lyx.u2, led.u0, lfd.u0, lyd.u2, lfe.u0, lye.u2, lyf.u2, (G.c rdx.u0), (G.c rex.u0), (G.c rfx.u0), f138, (G.c red.u0), (G.c rfd.u0), (G.c f140), (G.c rfe.u0), (G.c f142), (G.c f144), (G.c bedx.u0), (G.c bfdx.u0), (G.c f146), (G.c bfex.u0), (G.c f148), (G.c f150), (G.c bfed.u0), f165, (G.c f153), (G.c f167)⟩

/-- Two-end insertion with one child. Heptagon: b2, a0, x0, z0, d2, e2, y2. -/
theorem sg_no_CsDDC (G : Geo Pt) {a b x y z d e : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nx : G.Pos G.O x (G.R x))
    (ny : G.Pos G.O y (G.R y))
    (nd : G.Pos G.O d (G.R d))
    (ne : G.Pos G.O e (G.R e))
    (hab : Hx G a b)
    (cx : Ccap G a b x)
    (cy : Ccap G a b y)
    (cz : Ccap G a b z)
    (cd : Dcap G a b d)
    (ce : Dcap G a b e)
    (lxd : Sup G a d x)
    (rxd : Sup G x b d)
    (qxd : Hx G x d)
    (bxde : Sup G x e d)
    (bxdy : Sup G x y d)
    (lxe : Sup G a e x)
    (rxe : Sup G x b e)
    (qxe : Hx G x e)
    (bxey : Sup G x y e)
    (lxy : Sup G a y x)
    (rxy : Sup G x b y)
    (qxy : Hx G x y)
    (lde : Sup G a e d)
    (rde : Sup G b d e)
    (qde : Hx G e d)
    (bdey : Sup G y d e)
    (ldy : Sup G a y d)
    (rdy : Sup G b d y)
    (qdy : Hx G y d)
    (ley : Sup G a y e)
    (qey : Hx G y e)
    (lzd : Sup G a d z)
    (rzd : Sup G z b d)
    (qzd : Hx G z d)
    (bzde : Sup G z e d)
    (bzdy : Sup G z y d)
    (lze : Sup G a e z)
    (rze : Sup G z b e)
    (bzey : Sup G z y e)
    (txz : Tri G x z) :
    Hept G (G.R (G.R b)) a x z (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := by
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
  have f20 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl cy.c2
  have f21 : G.Pos b (G.R a) (G.R y) := G.gpp cd.d1 f3 (G.c hab.t1) rdy.u1 (G.c f2)
  have f22 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f23 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f7 (G.d hab.o2) (G.c hab.t2) (G.c f22) (G.c f10)
  have f24 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f25 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f22) (G.c cd.d1) f23 f24 (G.d hab.o2)
  have f26 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f22) (G.d cd.d3) f25 (G.d na) f24
  have f27 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f26 (G.c ce.d1) f23 (G.d ce.d3) (G.d hab.t1)
  have f28 : G.Pos (G.R a) (G.R y) e := G.gpp f20 (G.c ce.d1) (G.c f21) f27 f23
  have f29 : G.Pos (G.R a) (G.R y) a := G.gpp f20 (G.d ce.d3) f28 f26 f27
  have f30 : G.Pos a e G.O := G.gpq ley.u0 (G.c na) f0 ce.d3 cy.c2
  have f31 : G.Pos e (G.R e) a := G.gpq qxe.t2 (G.c f30) (G.c lxe.u1) (G.c ne) (G.c qxe.o2)
  have f32 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f33 : G.Pos e (G.R a) (G.R e) := G.gpp lxe.v1 (G.c ne) (G.d f32) qxe.t2 (G.c qxe.o2)
  have f34 : G.Pos e (G.R y) a := G.gpq (G.d f28) f31 (G.c ce.d3) qey.t2 f33
  have f35 : G.Pos a x (G.R y) := G.gpq lxe.u0 (G.d f29) (G.d f34) cx.c2 ce.d3
  have f36 : G.Pos a x (G.R (G.R b)) := G.gpq cx.c1 f19 (G.c f13) f35 (G.d f3)
  have f37 : G.Pos (G.R x) (G.R y) (G.R d) := G.rotP rfl rfl rfl bxdy.u0
  have f38 : G.Pos b d G.O := G.gpq cd.d1 (G.c nb) (G.c hab.o2) cd.d2 hab.t2
  have f39 : G.Pos d (G.R d) b := G.gpq qdy.t2 (G.c f38) (G.c rdy.u1) (G.c nd) (G.c qdy.o2)
  have f40 : G.Pos b (G.R d) a := G.gpq (G.d f39) (G.c cx.c1) (G.c f2) (G.c rxd.u1) (G.c rxd.u0)
  have f41 : G.Pos (G.R a) (G.R d) (G.R x) := G.rotP rfl rfl rfl lxd.u0
  have f42 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f43 : G.Pos (G.R a) (G.R d) a := G.gpp f42 (G.d ce.d3) (G.c lde.v1) f26 f27
  have f44 : G.Pos b (G.R a) (G.R d) := G.gpp cd.d1 f40 (G.c hab.t1) (G.d f39) (G.c f2)
  have f45 : G.Pos (G.R d) a (G.R x) := G.gpp (G.c f40) (G.c f41) (G.c f43) (G.d rxd.v1) (G.d f44)
  have f46 : G.Pos (G.R x) (G.R y) a := G.gpp f37 (G.d lxy.u1) (G.c qxy.t2) (G.d f45) (G.c bxdy.v1)
  have f47 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl cx.c2
  have f48 : G.Pos (G.R a) (G.R x) a := G.gpp f47 (G.d ce.d3) (G.c lxe.v1) f26 f27
  have f49 : G.Pos a z (G.R x) := G.gpq lzd.u0 (G.d f48) lxd.u1 cz.c2 cd.d3
  have f50 : G.Pos a z (G.R y) := G.gpq lze.u0 (G.d f46) (G.d f34) f49 lxe.u1
  have f51 : G.Pos a z (G.R (G.R b)) := G.gpq cz.c1 f19 (G.c f13) f50 (G.d f3)
  have f52 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f53 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f52
  have f54 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f55 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f54
  have f56 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R y)) := G.rotP rfl rfl rfl rdy.v1
  have f57 : G.Pos (G.R (G.R a)) G.O (G.R d) := G.gpp (G.d f22) (G.c f52) (G.d f4) (G.d f42) (G.d f7)
  have f58 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R d) := G.gpp (G.c f11) (G.c f52) (G.c f6) f57 (G.d f4)
  have f59 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f60 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f12 (G.c f58) (G.c f8) (G.d f59) (G.d f6)
  have f61 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R y)) := G.rotP rfl rfl rfl f17
  have f62 : G.Pos (G.R (G.R b)) a (G.R (G.R y)) := G.gpp f12 (G.c f56) f60 f61 (G.d f59)
  have f63 : G.Pos (G.R x) (G.R b) (G.R d) := G.rotP rfl rfl rfl rxd.u0
  have f64 : G.Pos (G.R (G.R x)) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl f63
  have f65 : G.Pos (G.R a) (G.R b) (G.R x) := G.rotP rfl rfl rfl cx.c1
  have f66 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R x)) := G.rotP rfl rfl rfl f65
  have f67 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R x)) := G.rotP rfl rfl rfl lxd.v1
  have f68 : G.Pos (G.R (G.R a)) (G.R (G.R x)) (G.R b) := G.gpq f66 (G.c f52) (G.c f6) (G.c f67) f58
  have f69 : G.Pos a x (G.R b) := G.gpq cx.c1 (G.d f15) (G.d f14) cx.c2 hab.t1
  have f70 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f11) (G.d f7) (G.c f6) (G.d f22) (G.d f4)
  have f71 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f8 (G.d f7) (G.c f6) (G.c f26) f70
  have f72 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c lxd.v0) f24 (G.d cx.c2) (G.d cd.d3)
  have f73 : G.Pos (G.R a) x b := G.gpq f72 (G.c cd.d1) (G.d hab.o2) (G.c lxd.v0) f24
  have f74 : G.Pos (G.R a) (G.R b) x := G.gpp f15 f73 (G.c hab.t2) (G.d cx.c2) (G.d hab.t1)
  have f75 : G.Pos (G.R b) (G.R (G.R a)) x := G.gpp (G.d f71) (G.c f74) (G.c f7) (G.d f69) (G.c f15)
  have f76 : G.Pos (G.R b) (G.R d) a := G.gpq f52 (G.d f12) (G.d f71) f59 f6
  have f77 : G.Pos (G.R b) (G.R d) x := G.gpq f52 (G.d f69) f75 f76 (G.d f71)
  have f78 : G.Pos (G.R b) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl rxd.v0
  have f79 : G.Pos (G.R b) (G.R (G.R x)) x := G.gpq (G.d f68) f77 f75 f78 f52
  have f80 : G.Pos (G.R b) b (G.R x) := G.rotP rfl (G.cube b).symm rfl cx.c3
  have f81 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R x)) := G.rotP rfl rfl rfl f80
  have f82 : G.Pos (G.R d) (G.R (G.R a)) (G.R x) := G.rotP rfl rfl rfl lxd.v0
  have f83 : G.Pos (G.R (G.R d)) a (G.R (G.R x)) := G.rotP rfl (G.cube a).symm rfl f82
  have f84 : G.Pos (G.R b) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl rxd.v1
  have f85 : G.Pos (G.R y) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl bxdy.v0
  have f86 : G.Pos G.O (G.R y) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qxy.o2
  have f87 : G.Pos (G.R y) (G.R (G.R x)) d := G.rotP rfl rfl (G.cube d).symm bxdy.v2
  have f88 : G.Pos b (G.R y) G.O := G.gpq rdy.u1 (G.c nb) f38 (G.c f17) cd.d2
  have f89 : G.Pos (G.R y) (G.R (G.R x)) b := G.gpp (G.c f86) (G.d rdy.u1) f87 (G.c f88) (G.d qdy.o2)
  have f90 : G.Pos (G.R d) (G.R (G.R b)) (G.R y) := G.rotP rfl rfl rfl rdy.v0
  have f91 : G.Pos G.O (G.R y) (G.R d) := G.rotP G.RO.symm rfl rfl qdy.o1
  have f92 : G.Pos (G.R y) (G.R d) b := G.gpp (G.c f91) (G.d rdy.u1) (G.c qdy.t2) (G.c f88) (G.d qdy.o2)
  have f93 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f6 (G.d f10) (G.c f7) (G.c f9) (G.c f4)
  have f94 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f9) (G.d hab.t2) f93 (G.d nb) (G.d f10)
  have f95 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpp (G.c f17) (G.d f13) f3 (G.d f94) f14
  have f96 : G.Pos (G.R y) (G.R d) a := G.gpp (G.d f90) (G.c f3) f92 (G.c f19) (G.c f95)
  have f97 : G.Pos (G.R y) (G.R (G.R x)) a := G.gpp f85 (G.c f3) f89 f96 f92
  have f98 : G.Pos a x (G.R (G.R x)) := G.gpq lxe.u0 (G.d f97) lxe.u2 f35 (G.d f34)
  have f99 : G.Pos (G.R b) (G.R (G.R x)) a := G.gpq (G.d f68) f76 (G.d f71) f78 f52
  have f100 : G.Pos (G.R (G.R x)) (G.R (G.R d)) x := G.gpp (G.d f83) (G.c f79) (G.c f84) (G.d f98) (G.c f99)
  have f101 : G.Pos (G.R (G.R x)) (G.R (G.R b)) x := G.gpp f64 (G.c f79) (G.d f81) f100 (G.c f84)
  have f102 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f10) (G.c cd.d1) (G.c hab.t2) f24 (G.d hab.o2)
  have f103 : G.Pos (G.R a) (G.R x) b := G.gpq f65 (G.c cd.d1) (G.c hab.t2) (G.c lxd.v1) f102
  have f104 : G.Pos b (G.R x) a := G.gpq (G.d f103) (G.c f2) (G.c hab.t1) rxd.v0 cd.d1
  have f105 : G.Pos a (G.R x) (G.R (G.R b)) := G.gpq (G.d f104) f19 (G.c f13) (G.d f46) (G.d f3)
  have f106 : G.Pos b (G.R x) x := G.gpq (G.d f103) (G.c rxd.u0) (G.d f73) rxd.v0 cd.d1
  have f107 : G.Pos b (G.R x) (G.R (G.R b)) := G.gpp rxy.v1 (G.d f13) f104 f95 f3
  have f108 : G.Pos a x (G.R x) := G.gpq lxd.u0 (G.d f48) lxd.u1 cx.c2 cd.d3
  have f109 : G.Pos (G.R x) (G.R (G.R b)) x := G.gpp (G.c f105) (G.c f106) (G.c f107) (G.d f108) (G.c f104)
  have f110 : G.Pos (G.R x) (G.R (G.R x)) (G.R (G.R z)) := G.rotP rfl rfl rfl txz.t1
  have f111 : G.Pos (G.R (G.R x)) x z := G.rotP rfl (G.cube x).symm (G.cube z).symm f110
  have f112 : G.Pos G.O (G.R x) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl nx
  have f113 : G.Pos (G.R x) (G.R d) (G.R (G.R x)) := G.rotP rfl rfl rfl qxd.t1
  have f114 : G.Pos G.O (G.R x) (G.R d) := G.rotP G.RO.symm rfl rfl qxd.o1
  have f115 : G.Pos (G.R x) (G.R (G.R x)) d := G.gpq f113 (G.d qxd.o2) (G.c qxd.t2) (G.c f112) (G.c f114)
  have f116 : G.Pos (G.R x) (G.R (G.R x)) e := G.gpq f113 (G.c bxde.v0) (G.c bxde.v1) f115 (G.c qxd.t2)
  have f117 : G.Pos (G.R x) (G.R (G.R x)) x := G.gpp (G.c f112) (G.d qxe.t1) f116 (G.d nx) (G.d qxe.o2)
  have f118 : G.Pos x z (G.R (G.R b)) := G.gpq txz.t0 (G.d f101) (G.d f109) (G.c f111) (G.d f117)
  have f119 : G.Pos (G.R (G.R b)) x (G.R (G.R d)) := G.rotP rfl (G.cube x).symm rfl f78
  have f120 : G.Pos (G.R b) (G.R (G.R x)) (G.R e) := G.rotP rfl rfl rfl rxe.v0
  have f121 : G.Pos (G.R (G.R b)) x (G.R (G.R e)) := G.rotP rfl (G.cube x).symm rfl f120
  have f122 : G.Pos (G.R b) (G.R (G.R b)) x := G.gpq f59 (G.d f69) f77 (G.d f12) f76
  have f123 : G.Pos (G.R (G.R b)) x (G.R d) := G.gpq (G.d f36) (G.d f59) f60 (G.c f122) f12
  have f124 : G.Pos (G.R (G.R b)) x (G.R (G.R y)) := G.gpp (G.c f122) (G.c f56) f123 f61 (G.d f59)
  have f125 : G.Pos (G.R b) (G.R (G.R z)) (G.R d) := G.rotP rfl rfl rfl rzd.v0
  have f126 : G.Pos (G.R (G.R b)) z (G.R (G.R d)) := G.rotP rfl (G.cube z).symm rfl f125
  have f127 : G.Pos (G.R b) (G.R (G.R z)) (G.R e) := G.rotP rfl rfl rfl rze.v0
  have f128 : G.Pos (G.R (G.R b)) z (G.R (G.R e)) := G.rotP rfl (G.cube z).symm rfl f127
  have f129 : G.Pos a z (G.R b) := G.gpq cz.c1 (G.d f15) (G.d f14) cz.c2 hab.t1
  have f130 : G.Pos (G.R a) G.O z := G.gpp (G.d na) (G.c lzd.v0) f24 (G.d cz.c2) (G.d cd.d3)
  have f131 : G.Pos (G.R a) z b := G.gpq f130 (G.c cd.d1) (G.d hab.o2) (G.c lzd.v0) f24
  have f132 : G.Pos (G.R a) (G.R b) z := G.gpp f15 f131 (G.c hab.t2) (G.d cz.c2) (G.d hab.t1)
  have f133 : G.Pos (G.R b) (G.R (G.R a)) z := G.gpp (G.d f71) (G.c f132) (G.c f7) (G.d f129) (G.c f15)
  have f134 : G.Pos (G.R b) (G.R d) z := G.gpq f52 (G.d f129) f133 f76 (G.d f71)
  have f135 : G.Pos (G.R b) (G.R (G.R b)) z := G.gpq f59 (G.d f129) f134 (G.d f12) f76
  have f136 : G.Pos (G.R (G.R b)) z (G.R d) := G.gpq (G.d f51) (G.d f59) f60 (G.c f135) f12
  have f137 : G.Pos (G.R (G.R b)) z (G.R (G.R y)) := G.gpp (G.c f135) (G.c f56) f136 f61 (G.d f59)
  have f138 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f139 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f138
  have f140 : G.Pos (G.R d) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdy.t2
  have f141 : G.Pos d (G.R a) (G.R d) := G.gpp lxd.v1 (G.c nd) (G.d f24) qxd.t2 (G.c qxd.o2)
  have f142 : G.Pos d (G.R b) (G.R d) := G.gpp rdy.v1 f39 (G.c cd.d2) qdy.t2 (G.c rdy.u1)
  have f143 : G.Pos (G.R a) (G.R e) (G.R d) := G.rotP rfl rfl rfl lde.u0
  have f144 : G.Pos (G.R d) (G.R a) (G.R b) := G.gpq (G.d f141) (G.c f138) (G.d f142) (G.d f143) (G.d qde.t2)
  have f145 : G.Pos (G.R b) (G.R d) G.O := G.gpp f59 (G.d f10) (G.d f144) (G.c f9) f93
  have f146 : G.Pos (G.R b) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl rdy.u1
  have f147 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f148 : G.Pos G.O (G.R d) (G.R (G.R y)) := G.rotP G.RO.symm rfl rfl qdy.o2
  have f149 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f140 (G.c f145) (G.c f146) (G.c f147) (G.c f148)
  have f150 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R d)) := G.gpp f56 f149 (G.c f59) f140 (G.c f146)
  have f151 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f152 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f151
  have f153 : G.Pos (G.R d) (G.R (G.R b)) e := G.rotP rfl rfl (G.cube e).symm rde.v2
  have f154 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f155 : G.Pos d (G.R d) e := G.gpp (G.c nd) (G.c rde.u0) f39 (G.d qde.o1) (G.c f38)
  have f156 : G.Pos G.O (G.R e) (G.R d) := G.rotP G.RO.symm rfl rfl qde.o1
  have f157 : G.Pos (G.R e) (G.R d) e := G.gpp (G.c f156) (G.d qde.t1) (G.c qde.t2) (G.d ne) (G.d qde.o2)
  have f158 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f153 (G.d qde.t2) f154 (G.c f155) (G.c f157)
  have f159 : G.Pos (G.R a) (G.R y) (G.R d) := G.rotP rfl rfl rfl ldy.u0
  have f160 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f158 (G.d f159) f90 (G.d f141) (G.d qdy.t2)
  have f161 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f162 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp (G.d f103) (G.d f13) (G.c hab.t1) f107 f104
  have f163 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f4) (G.d hab.t2) (G.c f7) (G.d nb) (G.d f10)
  have f164 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f163) (G.d f23) cd.d2 hab.t2
  have f165 : G.Pos b (G.R x) (G.R (G.R a)) := G.gpq (G.d f103) f164 (G.d f23) rxd.v0 cd.d1
  have f166 : G.Pos (G.R x) (G.R b) (G.R (G.R a)) := G.gpp f63 (G.c f165) (G.d f80) (G.d f82) (G.c rxd.v1)
  have f167 : G.Pos (G.R (G.R a)) G.O (G.R x) := G.gpp (G.d f22) (G.d f166) (G.d f4) (G.d f47) (G.d f7)
  have f168 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R x) := G.gpp (G.c f11) (G.d f166) (G.c f6) f167 (G.d f4)
  have f169 : G.Pos (G.R (G.R a)) a (G.R x) := G.gpp (G.c f26) (G.d f166) f71 (G.d f47) (G.d f7)
  have f170 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f104) (G.d f8) (G.c f13) (G.c f169) f105
  have f171 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f8 (G.d f165) f168 (G.d f170) f169
  have f172 : G.Pos (G.R d) (G.R (G.R a)) x := G.rotP rfl rfl (G.cube x).symm lxd.v2
  have f173 : G.Pos (G.R a) (G.R d) x := G.gpp f43 (G.c lxe.v0) (G.c lde.v1) (G.d cx.c2) (G.d ce.d3)
  have f174 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpp f172 (G.d f44) (G.c f42) (G.d rxd.u1) (G.c f173)
  have f175 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpq rxd.v1 (G.d f171) f107 (G.d f174) f165
  have f176 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R a) := G.gpp f152 (G.c f160) (G.c f161) (G.d f162) (G.d f175)
  have f177 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R y)) := G.gpp (G.c f93) (G.c f56) (G.c f160) f61 (G.d f59)
  have f178 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R y)) := G.gpp f176 (G.c f56) (G.c f161) f177 (G.c f160)
  have f179 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R y)) := G.gpp f139 (G.c f56) (G.c f150) f178 (G.c f161)
  have f180 : G.Pos (G.R a) (G.R x) x := G.gpp f48 (G.c lxe.v0) (G.c lxe.v1) (G.d cx.c2) (G.d ce.d3)
  have f181 : G.Pos (G.R (G.R x)) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl f37
  have f182 : G.Pos (G.R b) (G.R (G.R x)) (G.R y) := G.rotP rfl rfl rfl rxy.v0
  have f183 : G.Pos (G.R y) (G.R b) x := G.gpp (G.d f18) (G.d rxy.u1) (G.d f17) (G.d f35) (G.c f3)
  have f184 : G.Pos (G.R y) (G.R (G.R x)) x := G.gpq (G.d f182) (G.d f35) f183 f97 (G.d f18)
  have f185 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R y)) := G.rotP rfl rfl rfl qxy.t2
  have f186 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl bxdy.v1
  have f187 : G.Pos (G.R (G.R x)) (G.R (G.R y)) x := G.gpp f181 (G.c f184) (G.c f185) f100 (G.c f186)
  have f188 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f20
  have f189 : G.Pos b (G.R (G.R y)) a := G.gpq rdy.u2 (G.c cx.c1) (G.c f2) (G.c rxy.u2) (G.c rxd.u0)
  have f190 : G.Pos a (G.R x) (G.R (G.R y)) := G.gpq (G.d f104) (G.d f188) (G.d f189) (G.c f169) f170
  have f191 : G.Pos (G.R x) (G.R (G.R y)) x := G.gpp (G.c f190) (G.c f106) (G.c rxy.v2) (G.d f108) (G.c f104)
  have f192 : G.Pos x z (G.R (G.R y)) := G.gpq txz.t0 (G.d f187) (G.d f191) (G.c f111) (G.d f117)
  have f193 : G.Pos b (G.R a) (G.R (G.R y)) := G.gpp cd.d1 f189 (G.c hab.t1) rdy.u2 (G.c f2)
  have f194 : G.Pos (G.R y) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldy.v0
  have f195 : G.Pos G.O (G.R y) (G.R (G.R y)) := G.rotP G.RO.symm rfl rfl ny
  have f196 : G.Pos (G.R y) (G.R (G.R y)) d := G.gpq f185 (G.d qdy.o2) f87 (G.c f195) (G.c f86)
  have f197 : G.Pos (G.R x) (G.R b) d := G.gpp f63 (G.c rxd.v0) (G.d f80) (G.c qxd.t2) (G.c rxd.v1)
  have f198 : G.Pos G.O d (G.R b) := G.gpq (G.d f38) f10 nb (G.c f24) hab.o2
  have f199 : G.Pos d (G.R x) (G.R y) := G.gpp (G.d f197) (G.c qdy.o2) (G.c qxd.o2) rdy.v1 (G.c f198)
  have f200 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpp f174 (G.d qxd.t2) f82 (G.c f39) (G.d rxd.v1)
  have f201 : G.Pos d (G.R x) (G.R (G.R a)) := G.gpq lxd.v1 (G.d f200) (G.d f25) qxd.t2 f141
  have f202 : G.Pos d (G.R y) (G.R (G.R a)) := G.gpq f199 (G.d f200) f201 qdy.t2 qxd.t2
  have f203 : G.Pos (G.R y) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl qdy.t1
  have f204 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R y)) := G.gpp f194 f196 (G.c f202) f203 (G.c qdy.t2)
  have f205 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f163 (G.c f102) (G.c f7) (G.d cd.d2) (G.d hab.t2)
  have f206 : G.Pos (G.R b) (G.R (G.R a)) (G.R y) := G.gpp f163 (G.c rdy.v1) f205 f17 (G.d cd.d2)
  have f207 : G.Pos (G.R (G.R a)) a (G.R y) := G.gpp (G.c f26) (G.c f206) f71 (G.d f20) (G.d f7)
  have f208 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R a) := G.gpp f188 (G.d f20) (G.c f204) (G.c f26) f207
  have f209 : G.Pos (G.R a) (G.R x) (G.R (G.R y)) := G.gpp f47 (G.c f193) f103 (G.d f208) f23
  have f210 : G.Pos (G.R (G.R y)) x (G.R a) := G.gpp (G.d rxy.u2) (G.d f209) (G.c f191) (G.d f193) (G.d rxy.v2)
  have f211 : G.Pos x (G.R a) z := G.gpp (G.d f180) f192 (G.c f210) txz.t0 (G.d f191)
  have f212 : G.Pos x (G.R a) (G.R (G.R b)) := G.gpq (G.c f73) (G.d f109) (G.d cx.c3) (G.d f180) (G.d f106)
  have f213 : G.Pos x z a := G.gpq f211 (G.c f36) (G.c cx.c2) f118 f212
  have f214 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f42
  have f215 : G.Pos b (G.R (G.R d)) a := G.gpq rxd.v2 (G.c cx.c1) f104 (G.c rxd.u2) f106
  have f216 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpq hab.t1 (G.d f214) (G.d f215) (G.d f26) f170
  have f217 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpq (G.d f29) (G.d f214) f216 (G.c f207) (G.d f26)
  have f218 : G.Pos a x (G.R (G.R d)) := G.gpq lxe.u0 f217 lde.u2 f35 (G.d f34)
  have f219 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl qde.t2
  have f220 : G.Pos G.O (G.R d) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl qde.o2
  have f221 : G.Pos (G.R e) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl qde.t1
  have f222 : G.Pos (G.R d) (G.R (G.R e)) d := G.gpp (G.c f220) (G.d qde.t2) (G.c f221) (G.d nd) (G.d f156)
  have f223 : G.Pos (G.R y) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdey.u1
  have f224 : G.Pos (G.R d) (G.R (G.R e)) (G.R a) := G.gpp f222 (G.d f159) (G.c f223) (G.d f141) (G.d qdy.t2)
  have f225 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f26) (G.c f52) f71 (G.d f42) (G.d f7)
  have f226 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f43) (G.d f214) f216 (G.c f225) (G.d f26)
  have f227 : G.Pos (G.R d) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl qxd.t2
  have f228 : G.Pos (G.R a) (G.R x) G.O := G.gpp f47 f24 (G.c lxd.v1) (G.c f22) f25
  have f229 : G.Pos (G.R a) (G.R d) G.O := G.gpp f41 f24 (G.c f141) f228 (G.c lxd.v1)
  have f230 : G.Pos (G.R a) (G.R d) (G.R (G.R x)) := G.rotP rfl rfl rfl lxd.u1
  have f231 : G.Pos G.O (G.R d) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qxd.o2
  have f232 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f227 (G.c f229) (G.c f230) (G.c f147) (G.c f231)
  have f233 : G.Pos (G.R d) (G.R (G.R e)) a := G.gpp f219 (G.c f43) f224 (G.c f226) f232
  have f234 : G.Pos b (G.R (G.R e)) a := G.gpq rde.u2 (G.c cx.c1) (G.c f2) (G.c rxe.u2) (G.c rxd.u0)
  have f235 : G.Pos d (G.R d) a := G.gpq qxd.t2 (G.c f1) (G.c lxd.u1) (G.c nd) (G.c qxd.o2)
  have f236 : G.Pos a x (G.R d) := G.gpq lxd.u0 (G.d f43) (G.d f235) cx.c2 cd.d3
  have f237 : G.Pos a x (G.R (G.R e)) := G.gpq cx.c1 (G.d f233) (G.d f234) f236 (G.d f40)
  have f238 : G.Pos a x (G.R (G.R y)) := G.gpq cx.c1 f190 (G.d f189) f108 (G.d f104)
  have f239 : G.Pos a z (G.R (G.R d)) := G.gpq lze.u0 f217 lde.u2 f50 (G.d f34)
  have f240 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpq f35 (G.d f233) f237 (G.d f96) f236
  have f241 : G.Pos (G.R a) (G.R z) (G.R (G.R a)) := G.rotP rfl rfl rfl cz.c2
  have f242 : G.Pos (G.R a) (G.R z) a := G.gpp f241 (G.d ce.d3) (G.c lze.v1) f26 f27
  have f243 : G.Pos (G.R a) (G.R z) x := G.gpp f242 (G.c lxe.v0) (G.c lze.v1) (G.d cx.c2) (G.d ce.d3)
  have f244 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f245 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f244
  have f246 : G.Pos (G.R a) (G.R (G.R a)) x := G.gpp f26 (G.c lxe.v0) f27 (G.d cx.c2) (G.d ce.d3)
  have f247 : G.Pos (G.R e) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl lde.v0
  have f248 : G.Pos (G.R e) (G.R (G.R x)) (G.R (G.R e)) := G.rotP rfl rfl rfl qxe.t2
  have f249 : G.Pos (G.R e) (G.R (G.R x)) d := G.rotP rfl rfl (G.cube d).symm bxde.v2
  have f250 : G.Pos G.O (G.R e) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl ne
  have f251 : G.Pos G.O (G.R e) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qxe.o2
  have f252 : G.Pos (G.R e) (G.R (G.R e)) d := G.gpq f248 (G.d qde.o2) f249 (G.c f250) (G.c f251)
  have f253 : G.Pos d (G.R x) (G.R e) := G.gpp (G.d f197) (G.c qde.o2) (G.c qxd.o2) rde.v1 (G.c f198)
  have f254 : G.Pos d (G.R e) (G.R (G.R a)) := G.gpq f253 (G.d f200) f201 qde.t2 qxd.t2
  have f255 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f247 f252 (G.c f254) f221 (G.c qde.t2)
  have f256 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f26) (G.c f54) f71 (G.d f244) (G.d f7)
  have f257 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R a) := G.gpp f245 (G.d f244) (G.c f255) (G.c f26) f256
  have f258 : G.Pos a x (G.R (G.R a)) := G.gpq cx.c1 (G.c f169) f170 f108 (G.d f104)
  have f259 : G.Pos (G.R (G.R a)) (G.R (G.R e)) x := G.gpp f245 (G.c f246) f257 (G.d f258) (G.c f26)
  have f260 : G.Pos b (G.R (G.R a)) x := G.gpq f165 cx.c3 f106 (G.d f171) f107
  have f261 : G.Pos x (G.R a) (G.R (G.R e)) := G.gpq (G.c f73) (G.d f259) rxe.u2 (G.d f246) (G.d f260)
  have f262 : G.Pos (G.R z) (G.R b) (G.R d) := G.rotP rfl rfl rfl rzd.u0
  have f263 : G.Pos d (G.R d) x := G.gpq qxd.t2 (G.d qxd.o1) (G.c qxd.t1) (G.c nd) (G.c qxd.o2)
  have f264 : G.Pos d (G.R z) x := G.gpp qzd.t2 (G.c lxd.u0) (G.c lzd.u1) f263 f235
  have f265 : G.Pos (G.R b) b (G.R z) := G.rotP rfl (G.cube b).symm rfl cz.c3
  have f266 : G.Pos (G.R z) (G.R b) d := G.gpp f262 (G.c rzd.v0) (G.d f265) (G.c qzd.t2) (G.c rzd.v1)
  have f267 : G.Pos (G.R a) (G.R d) (G.R z) := G.rotP rfl rfl rfl lzd.u0
  have f268 : G.Pos (G.R d) a (G.R z) := G.gpp (G.c f40) (G.c f267) (G.c f43) (G.d rzd.v1) (G.d f44)
  have f269 : G.Pos (G.R d) x (G.R z) := G.gpq (G.d f236) (G.d rzd.v1) f268 (G.d rxd.u1) (G.c f40)
  have f270 : G.Pos (G.R z) (G.R b) x := G.gpp f262 (G.c f264) f266 (G.d f269) (G.c qzd.t2)
  have f271 : G.Pos x (G.R z) (G.R (G.R a)) := G.gpq (G.d f243) (G.d f75) (G.d f246) (G.d f270) (G.d f74)
  have f272 : G.Pos x (G.R z) (G.R (G.R e)) := G.gpq (G.d f243) (G.d f259) f261 f271 (G.d f246)
  have f273 : G.Pos (G.R a) (G.R z) (G.R (G.R e)) := G.gpp f241 (G.c f261) f243 (G.d f257) f246
  have f274 : G.Pos (G.R z) (G.R (G.R e)) d := G.gpp (G.c f272) (G.d lzd.v1) (G.c f273) (G.c f264) (G.c f243)
  have f275 : G.Pos (G.R a) (G.R b) (G.R z) := G.rotP rfl rfl rfl cz.c1
  have f276 : G.Pos (G.R a) (G.R z) b := G.gpq f275 (G.c cd.d1) (G.c hab.t2) (G.c lzd.v1) f102
  have f277 : G.Pos b (G.R z) x := G.gpq (G.d f276) (G.c rxd.u0) (G.d f73) rzd.v0 cd.d1
  have f278 : G.Pos x d (G.R (G.R e)) := G.gpq rxd.u0 f272 rxe.u2 (G.d f264) (G.d f277)
  have f279 : G.Pos d (G.R (G.R e)) a := G.gpq (G.d f274) (G.c lxd.u0) (G.c lzd.u1) (G.c f278) f264
  have f280 : G.Pos (G.R a) (G.R y) d := G.gpp f29 (G.c lde.v0) f28 (G.d cd.d3) (G.d ce.d3)
  have f281 : G.Pos (G.R a) (G.R y) x := G.gpp f29 (G.c lxe.v0) f28 (G.d cx.c2) (G.d ce.d3)
  have f282 : G.Pos x d (G.R y) := G.gpq rxd.u0 (G.d f281) rxy.u1 (G.d lxd.v0) (G.c f73)
  have f283 : G.Pos d (G.R y) a := G.gpq (G.d f280) (G.c lxd.u0) (G.c cd.d3) (G.c f282) lxd.v0
  have f284 : G.Pos a z (G.R (G.R e)) := G.gpq lzd.u0 f240 (G.d f279) f50 (G.d f283)
  have f285 : G.Pos a z (G.R (G.R y)) := G.gpq cz.c1 f190 (G.d f189) f49 (G.d f104)
  have f286 : G.Pos (G.R (G.R e)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f247
  have f287 : G.Pos (G.R (G.R y)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f194
  have f288 : G.Pos (G.R d) (G.R (G.R y)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdey.v1
  have f289 : G.Pos (G.R (G.R y)) a (G.R a) := G.gpp (G.c f189) (G.d f209) (G.d f190) (G.d f193) (G.d rxy.v2)
  have f290 : G.Pos a (G.R d) (G.R (G.R y)) := G.gpq (G.d f43) (G.d f188) (G.c f289) (G.c f225) (G.d f26)
  have f291 : G.Pos (G.R y) (G.R (G.R x)) (G.R e) := G.rotP rfl rfl rfl bxey.v0
  have f292 : G.Pos (G.R (G.R y)) x (G.R (G.R e)) := G.rotP rfl (G.cube x).symm rfl f291
  have f293 : G.Pos (G.R (G.R a)) (G.R (G.R y)) x := G.gpp f188 (G.c f246) f208 (G.d f258) (G.c f26)
  have f294 : G.Pos x (G.R d) (G.R (G.R y)) := G.gpq (G.d f173) (G.d f293) (G.c f210) (G.d f172) (G.d f246)
  have f295 : G.Pos (G.R (G.R y)) a (G.R (G.R e)) := G.gpp (G.d f238) (G.c f288) (G.d f290) f292 (G.d f294)
  have f296 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f67 (G.c f147) (G.d f57) f227 (G.c f231)
  have f297 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f214 (G.d f42) (G.c f296) (G.c f26) f225
  have f298 : G.Pos (G.R a) (G.R (G.R d)) x := G.gpq (G.d f297) (G.d cx.c2) f246 (G.c f216) f26
  have f299 : G.Pos (G.R (G.R a)) (G.R (G.R x)) a := G.rotP rfl rfl (G.cube a).symm f47
  have f300 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R x)) := G.rotP rfl rfl rfl lxy.v1
  have f301 : G.Pos (G.R (G.R a)) (G.R (G.R x)) (G.R a) := G.gpp f299 (G.d f20) (G.c f300) (G.c f26) f207
  have f302 : G.Pos a y (G.R (G.R a)) := G.gpq cy.c1 (G.c f169) f170 lxy.u1 (G.d f104)
  have f303 : G.Pos a (G.R a) (G.R (G.R x)) := G.gpq cy.c2 (G.d f299) lxy.u2 (G.d f26) f302
  have f304 : G.Pos (G.R a) (G.R (G.R x)) x := G.gpq (G.d f301) (G.d cx.c2) f246 (G.c f303) f26
  have f305 : G.Pos x z (G.R (G.R d)) := G.gpq f211 (G.d f100) (G.d f298) (G.c f111) (G.d f304)
  have f306 : G.Pos (G.R x) (G.R e) (G.R d) := G.rotP rfl rfl rfl bxde.u0
  have f307 : G.Pos (G.R (G.R x)) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl f306
  have f308 : G.Pos (G.R a) (G.R e) a := G.gpp f244 (G.d ce.d3) (G.c f33) f26 f27
  have f309 : G.Pos (G.R a) (G.R e) x := G.gpp f308 (G.c lxe.v0) (G.c f33) (G.d cx.c2) (G.d ce.d3)
  have f310 : G.Pos (G.R (G.R a)) (G.R (G.R x)) x := G.gpp f299 (G.c f246) f301 (G.d f258) (G.c f26)
  have f311 : G.Pos (G.R e) (G.R (G.R a)) x := G.rotP rfl rfl (G.cube x).symm lxe.v2
  have f312 : G.Pos x (G.R e) (G.R (G.R x)) := G.gpq (G.d f309) (G.d f310) (G.d f304) (G.d f311) (G.d f246)
  have f313 : G.Pos (G.R e) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl bxde.v1
  have f314 : G.Pos (G.R (G.R x)) (G.R (G.R e)) x := G.gpp f307 (G.d f312) (G.c f248) f100 (G.c f313)
  have f315 : G.Pos x z (G.R (G.R e)) := G.gpq f211 (G.d f314) f261 (G.c f111) (G.d f304)
  have f316 : G.Pos (G.R e) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl bxde.v0
  have f317 : G.Pos (G.R (G.R e)) x (G.R (G.R d)) := G.rotP rfl (G.cube x).symm rfl f316
  have f318 : G.Pos (G.R (G.R y)) x (G.R (G.R d)) := G.rotP rfl (G.cube x).symm rfl f85
  have f319 : G.Pos (G.R e) (G.R (G.R z)) (G.R d) := G.rotP rfl rfl rfl bzde.v0
  have f320 : G.Pos (G.R (G.R e)) z (G.R (G.R d)) := G.rotP rfl (G.cube z).symm rfl f319
  have f321 : G.Pos (G.R y) (G.R (G.R z)) (G.R d) := G.rotP rfl rfl rfl bzdy.v0
  have f322 : G.Pos (G.R (G.R y)) z (G.R (G.R d)) := G.rotP rfl (G.cube z).symm rfl f321
  have f323 : G.Pos (G.R y) (G.R (G.R z)) (G.R e) := G.rotP rfl rfl rfl bzey.v0
  have f324 : G.Pos (G.R (G.R y)) z (G.R (G.R e)) := G.rotP rfl (G.cube z).symm rfl f323
  have f325 : G.Pos (G.R y) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdey.u0
  have f326 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f325
  exact ⟨(G.d f36), (G.d f51), f53, f55, f62, (G.d f118), f119, f121, f124, f126, f128, f137, f139, f179, f178, (G.d f213), f218, f237, f238, f239, f284, f285, (G.c f286), (G.c f287), (G.c f295), f305, f315, f192, (G.c f317), (G.c f318), (G.c f292), (G.c f320), (G.c f322), (G.c f324), (G.c f326)⟩

/-- Two-end insertion with one child. Cap families exchanged. Heptagon: a0, b0, x0, z0, d0, e0, y2. -/
theorem sg_no_DCCDs (G : Geo Pt) {a b x y z d e : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nx : G.Pos G.O x (G.R x))
    (ny : G.Pos G.O y (G.R y))
    (nz : G.Pos G.O z (G.R z))
    (nd : G.Pos G.O d (G.R d))
    (ne : G.Pos G.O e (G.R e))
    (hab : Hx G a b)
    (cx : Dcap G a b x)
    (cy : Dcap G a b y)
    (cz : Dcap G a b z)
    (cd : Ccap G a b d)
    (ce : Ccap G a b e)
    (lye : Sup G a e y)
    (rye : Sup G b y e)
    (qye : Hx G e y)
    (byed : Sup G d y e)
    (byex : Sup G x y e)
    (lyd : Sup G a d y)
    (ryd : Sup G b y d)
    (qyd : Hx G d y)
    (bydx : Sup G x y d)
    (lyx : Sup G a x y)
    (ryx : Sup G b y x)
    (qyx : Hx G x y)
    (led : Sup G a d e)
    (red : Sup G e b d)
    (qed : Hx G e d)
    (bedx : Sup G e x d)
    (lex : Sup G a x e)
    (rex : Sup G e b x)
    (qex : Hx G e x)
    (ldx : Sup G a x d)
    (rdx : Sup G d b x)
    (byez : Sup G z y e)
    (bydz : Sup G z y d)
    (lyz : Sup G a z y)
    (ryz : Sup G b y z)
    (qyz : Hx G z y)
    (bedz : Sup G e z d)
    (lez : Sup G a z e)
    (rez : Sup G e b z)
    (ldz : Sup G a z d)
    (rdz : Sup G d b z)
    (txz : Tri G x z) :
    Hept G a b x z d e (G.R (G.R y)) := by
  have f0 : G.Pos b x G.O := G.gpq cx.d1 (G.c nb) (G.c hab.o2) cx.d2 hab.t2
  have f1 : G.Pos b x a := G.gpq cx.d1 (G.d hab.o1) (G.c hab.t1) f0 (G.c hab.o2)
  have f2 : G.Pos b z G.O := G.gpq cz.d1 (G.c nb) (G.c hab.o2) cz.d2 hab.t2
  have f3 : G.Pos b z a := G.gpq cz.d1 (G.d hab.o1) (G.c hab.t1) f2 (G.c hab.o2)
  have f4 : G.Pos (G.R b) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl cy.d1
  have f5 : G.Pos (G.R (G.R b)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f4
  have f6 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f7 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f6
  have f8 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl cy.d3
  have f9 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f8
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
  have f34 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f30) (G.d hab.t2) (G.c f16) (G.d nb) (G.d f17)
  have f35 : G.Pos (G.R a) G.O y := G.gpp (G.d na) (G.c cy.d1) (G.d hab.o2) (G.d cy.d3) (G.d hab.t1)
  have f36 : G.Pos (G.R a) (G.R b) y := G.gpp (G.c f17) (G.c cy.d1) (G.c hab.t2) f35 (G.d hab.o2)
  have f37 : G.Pos (G.R b) (G.R (G.R a)) y := G.gpp f34 (G.c f36) (G.c f16) (G.d cy.d2) (G.d hab.t2)
  have f38 : G.Pos b (G.R a) (G.R e) := G.gpp cy.d1 rex.v0 cx.d1 rye.u1 ryx.u0
  have f39 : G.Pos b (G.R e) (G.R b) := G.gpq f38 cx.d2 hab.t2 rex.v0 cx.d1
  have f40 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.gpp f34 (G.c rye.v1) f37 (G.d f39) (G.d cy.d2)
  have f41 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.c2
  have f42 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f20) (G.c f40) f32 (G.d f41) (G.d f16)
  have f43 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f44 : G.Pos a d G.O := G.gpq cd.c1 (G.c na) (G.c hab.o1) cd.c2 hab.t1
  have f45 : G.Pos a y G.O := G.gpq lyd.u0 (G.c na) f44 cy.d3 cd.c2
  have f46 : G.Pos a b y := G.gpp cd.c1 f45 (G.c hab.o1) lyd.u0 f44
  have f47 : G.Pos b (G.R e) a := G.gpq rye.u1 f43 (G.c f46) f39 cy.d2
  have f48 : G.Pos b (G.R a) (G.R d) := G.gpp cy.d1 rdx.v0 cx.d1 ryd.u1 ryx.u0
  have f49 : G.Pos b (G.R d) (G.R b) := G.gpq f48 cx.d2 hab.t2 rdx.v0 cx.d1
  have f50 : G.Pos b (G.R d) a := G.gpq ryd.u1 f43 (G.c f46) f49 cy.d2
  have f51 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f30
  have f52 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f53 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f51) (G.d f6) (G.c f28) (G.d f52) (G.d f29)
  have f54 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f17) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f55 : G.Pos a y (G.R b) := G.gpq f46 (G.d f54) (G.d f43) cy.d3 hab.t1
  have f56 : G.Pos (G.R b) a (G.R d) := G.gpp (G.c f43) (G.c ryd.v1) (G.d f55) (G.d f49) (G.d cy.d2)
  have f57 : G.Pos a (G.R d) (G.R (G.R b)) := G.gpq (G.d f50) (G.c f53) (G.c f7) (G.c f56) (G.d f43)
  have f58 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.c2
  have f59 : G.Pos d (G.R a) (G.R d) := G.gpp lyd.v0 (G.c nd) (G.d f12) qyd.t1 (G.c qyd.o1)
  have f60 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp f21 f13 f18 (G.c lyd.v0) (G.c cy.d1)
  have f61 : G.Pos (G.R a) (G.R d) a := G.gpp f58 (G.d cd.c2) (G.c f59) f20 f60
  have f62 : G.Pos a e (G.R d) := G.gpq ce.c1 (G.d f61) (G.d f50) ce.c2 hab.t1
  have f63 : G.Pos a y (G.R d) := G.gpq lye.u0 (G.d f61) f62 cy.d3 ce.c2
  have f64 : G.Pos (G.R d) G.O (G.R e) := G.gpp (G.d nd) (G.c byed.v1) (G.d qyd.o2) (G.d qed.t2) (G.d qyd.t1)
  have f65 : G.Pos (G.R e) (G.R d) e := G.gpp (G.d f64) (G.d qex.t1) (G.c bedx.v1) (G.d ne) (G.d qex.o2)
  have f66 : G.Pos (G.R d) a (G.R e) := G.gpp (G.d f62) (G.c byed.v1) (G.d f63) (G.c f65) (G.c byed.v0)
  have f67 : G.Pos a (G.R e) (G.R (G.R b)) := G.gpq (G.d f47) f57 (G.c f7) (G.c f66) (G.d f50)
  have f68 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f47) (G.d f28) (G.c f7) (G.c f42) f67
  have f69 : G.Pos a d (G.R (G.R a)) := G.gpq cd.c1 (G.c f42) f68 led.u1 (G.d f47)
  have f70 : G.Pos a (G.R x) (G.R (G.R y)) := G.gpq f26 (G.d f9) lyd.u2 (G.c f33) f69
  have f71 : G.Pos a y (G.R x) := G.gpq lyd.u0 (G.d f24) f26 cy.d3 cd.c2
  have f72 : G.Pos a y (G.R (G.R y)) := G.gpq lyd.u0 f70 lyd.u2 f71 f26
  have f73 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpq cy.d3 f70 f72 (G.d f24) f71
  have f74 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f15
  have f75 : G.Pos a G.O (G.R (G.R y)) := G.gpq (G.c na) (G.d f9) f73 (G.d f74) (G.d f20)
  have f76 : G.Pos a b (G.R (G.R y)) := G.gpp (G.c hab.o1) (G.c f5) (G.c f7) f75 (G.d f51)
  have f77 : G.Pos (G.R x) (G.R (G.R x)) (G.R (G.R z)) := G.rotP rfl rfl rfl txz.t1
  have f78 : G.Pos (G.R (G.R x)) x z := G.rotP rfl (G.cube x).symm (G.cube z).symm f77
  have f79 : G.Pos (G.R b) (G.R x) (G.R (G.R b)) := G.rotP rfl rfl rfl cx.d2
  have f80 : G.Pos (G.R (G.R b)) (G.R (G.R x)) b := G.rotP rfl rfl (G.cube b).symm f79
  have f81 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f6 (G.d f17) (G.c f16) (G.c f52) (G.c f30)
  have f82 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f52) (G.d hab.t2) f81 (G.d nb) (G.d f17)
  have f83 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c lex.v0) f11 (G.d ce.c2) (G.d cx.d3)
  have f84 : G.Pos (G.R a) e b := G.gpq f83 (G.c cx.d1) (G.d hab.o2) (G.c lex.v0) f11
  have f85 : G.Pos (G.R b) (G.R x) (G.R a) := G.gpq f27 (G.c f36) (G.c f16) (G.c ryx.v1) f37
  have f86 : G.Pos (G.R b) (G.R x) G.O := G.gpp f79 (G.d f17) f85 (G.c f52) f81
  have f87 : G.Pos (G.R b) (G.R x) b := G.gpp f86 (G.d hab.t2) f85 (G.d nb) (G.d f17)
  have f88 : G.Pos b (G.R b) d := G.gpq hab.t2 (G.c rdx.u1) (G.d f13) (G.d f87) f14
  have f89 : G.Pos b (G.R b) e := G.gpq hab.t2 (G.c red.u0) (G.d f84) f88 (G.d f13)
  have f90 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp hab.t2 ce.c3 (G.d f84) (G.d f82) f89
  have f91 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpq f48 (G.d f82) f90 f49 hab.t2
  have f92 : G.Pos b (G.R b) (G.R (G.R x)) := G.gpq f49 (G.d f80) rdx.v2 (G.d f82) f91
  have f93 : G.Pos b x (G.R (G.R x)) := G.gpq rdx.v0 f92 rdx.v2 cx.d2 f49
  have f94 : G.Pos b x (G.R x) := G.gpp cx.d2 f25 f1 (G.d f87) f43
  have f95 : G.Pos G.O (G.R x) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl nx
  have f96 : G.Pos (G.R x) (G.R y) (G.R e) := G.rotP rfl rfl rfl byex.u0
  have f97 : G.Pos (G.R y) (G.R (G.R x)) (G.R e) := G.rotP rfl rfl rfl byex.v0
  have f98 : G.Pos G.O (G.R e) (G.R y) := G.rotP G.RO.symm rfl rfl qye.o1
  have f99 : G.Pos b (G.R e) G.O := G.gpq f38 f0 (G.c hab.o2) rex.v0 cx.d1
  have f100 : G.Pos (G.R e) (G.R y) b := G.gpp (G.c f98) (G.d rye.u1) (G.c qye.t2) (G.c f99) (G.d qye.o2)
  have f101 : G.Pos (G.R e) (G.R x) (G.R (G.R x)) := G.gpp (G.d f96) (G.c rex.v2) (G.c rex.v1) (G.d f97) f100
  have f102 : G.Pos (G.R x) G.O (G.R e) := G.gpp (G.d nx) (G.c byex.v1) (G.d qyx.o2) (G.d qex.t2) (G.d qyx.t1)
  have f103 : G.Pos (G.R x) (G.R (G.R x)) x := G.gpp (G.c f95) (G.d qex.t2) (G.c f101) (G.d nx) f102
  have f104 : G.Pos x z b := G.gpq txz.t0 (G.c f93) (G.c f94) (G.c f78) (G.d f103)
  have f105 : G.Pos (G.R (G.R a)) (G.R (G.R x)) a := G.rotP rfl rfl (G.cube a).symm f10
  have f106 : G.Pos b (G.R a) (G.R (G.R x)) := G.gpp cy.d1 (G.c rdx.u2) (G.d f13) ryx.u2 ryd.u0
  have f107 : G.Pos b (G.R (G.R x)) a := G.gpq f106 (G.c cd.c1) (G.c hab.t1) (G.c rdx.u2) (G.d f13)
  have f108 : G.Pos a (G.R e) (G.R (G.R x)) := G.gpq (G.d f47) (G.d f105) (G.d f107) (G.c f42) f68
  have f109 : G.Pos a x (G.R (G.R x)) := G.gpq (G.d f1) f108 (G.d f107) lex.u1 (G.d f47)
  have f110 : G.Pos x z a := G.gpp (G.c f78) (G.c f1) f104 (G.c f109) (G.c f93)
  have f111 : G.Pos (G.R a) (G.R z) (G.R (G.R a)) := G.rotP rfl rfl rfl cz.d3
  have f112 : G.Pos (G.R a) G.O z := G.gpp (G.d na) (G.c cz.d1) (G.d hab.o2) (G.d cz.d3) (G.d hab.t1)
  have f113 : G.Pos z (G.R a) (G.R z) := G.gpp lyz.v0 (G.c nz) (G.d f112) qyz.t1 (G.c qyz.o1)
  have f114 : G.Pos (G.R a) (G.R z) a := G.gpp f111 (G.d cz.d3) (G.c f113) f20 f22
  have f115 : G.Pos b (G.R a) (G.R z) := G.gpp cy.d1 (G.c rdz.u1) (G.d f13) ryz.u1 ryd.u0
  have f116 : G.Pos b (G.R z) a := G.gpq f115 (G.c cd.c1) (G.c hab.t1) (G.c rdz.u1) (G.d f13)
  have f117 : G.Pos a d (G.R z) := G.gpq cd.c1 (G.d f114) (G.d f116) cd.c2 hab.t1
  have f118 : G.Pos (G.R b) (G.R (G.R a)) (G.R z) := G.rotP rfl rfl rfl cz.d1
  have f119 : G.Pos (G.R (G.R a)) a (G.R z) := G.gpp (G.c f20) (G.c f118) f32 (G.d f111) (G.d f16)
  have f120 : G.Pos a (G.R z) (G.R (G.R y)) := G.gpq f117 (G.d f9) lyd.u2 (G.c f119) f69
  have f121 : G.Pos y (G.R z) x := G.gpp byez.v0 (G.c ryx.u0) (G.c ryz.u1) (G.c byex.u0) (G.c rye.u0)
  have f122 : G.Pos a y (G.R z) := G.gpq lyd.u0 (G.d f114) f117 cy.d3 cd.c2
  have f123 : G.Pos G.O (G.R y) (G.R (G.R y)) := G.rotP G.RO.symm rfl rfl ny
  have f124 : G.Pos b y G.O := G.gpq cy.d1 (G.c nb) (G.c hab.o2) cy.d2 hab.t2
  have f125 : G.Pos y (G.R y) b := G.gpq qyx.t2 (G.c f124) (G.c ryx.u1) (G.c ny) (G.c qyx.o2)
  have f126 : G.Pos y (G.R b) (G.R y) := G.gpp ryx.v1 f125 (G.c cy.d2) qyx.t2 (G.c ryx.u1)
  have f127 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R y)) := G.rotP rfl rfl rfl qyx.t2
  have f128 : G.Pos (G.R b) (G.R y) (G.R (G.R b)) := G.rotP rfl rfl rfl cy.d2
  have f129 : G.Pos (G.R b) (G.R e) (G.R a) := G.gpq (G.d f39) (G.c f36) (G.d hab.t2) (G.c rye.v1) (G.d cy.d2)
  have f130 : G.Pos (G.R a) (G.R b) e := G.gpp f54 f84 (G.c hab.t2) (G.d ce.c2) (G.d hab.t1)
  have f131 : G.Pos (G.R a) (G.R e) (G.R y) := G.rotP rfl rfl rfl lye.u0
  have f132 : G.Pos e (G.R a) (G.R e) := G.gpp lye.v0 (G.c ne) (G.d f83) qye.t1 (G.c qye.o1)
  have f133 : G.Pos (G.R a) (G.R b) (G.R y) := G.gpp (G.d f129) (G.c lye.v1) f130 f131 (G.c f132)
  have f134 : G.Pos (G.R b) (G.R y) G.O := G.gpp f128 (G.d f17) (G.c f133) (G.c f52) f81
  have f135 : G.Pos (G.R b) (G.R y) (G.R (G.R x)) := G.rotP rfl rfl rfl ryx.u1
  have f136 : G.Pos G.O (G.R y) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qyx.o2
  have f137 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.gpq f127 (G.c f134) (G.c f135) (G.c f123) (G.c f136)
  have f138 : G.Pos (G.R y) (G.R (G.R y)) y := G.gpp (G.c f123) (G.d f126) f137 (G.d ny) (G.c f134)
  have f139 : G.Pos (G.R a) (G.R y) a := G.gpp f8 (G.d cz.d3) (G.c lyz.v1) f20 f22
  have f140 : G.Pos a y (G.R y) := G.gpq lyd.u0 (G.d f139) lyd.u1 cy.d3 cd.c2
  have f141 : G.Pos y (G.R z) (G.R (G.R y)) := G.gpp qyz.t2 (G.c f72) (G.c f122) (G.d f138) (G.c f140)
  have f142 : G.Pos a e (G.R z) := G.gpq led.u0 (G.d f114) f117 ce.c2 cd.c2
  have f143 : G.Pos a x (G.R z) := G.gpq (G.d f1) f142 (G.d f116) lex.u0 ce.c1
  have f144 : G.Pos (G.R z) (G.R (G.R y)) x := G.gpp (G.c f120) (G.c f121) (G.c f141) (G.d f143) (G.d f122)
  have f145 : G.Pos (G.R b) (G.R z) (G.R (G.R b)) := G.rotP rfl rfl rfl cz.d2
  have f146 : G.Pos (G.R b) (G.R z) (G.R a) := G.gpq f118 (G.c f36) (G.c f16) (G.c ryz.v1) f37
  have f147 : G.Pos (G.R b) (G.R z) G.O := G.gpp f145 (G.d f17) f146 (G.c f52) f81
  have f148 : G.Pos (G.R b) (G.R z) b := G.gpp f147 (G.d hab.t2) f146 (G.d nb) (G.d f17)
  have f149 : G.Pos b x (G.R z) := G.gpp cx.d2 f116 f1 (G.d f148) f43
  have f150 : G.Pos x (G.R (G.R y)) b := G.gpq (G.d f144) (G.c f1) (G.c f149) (G.c lyx.u2) (G.c f143)
  have f151 : G.Pos y (G.R x) z := G.gpp byex.v0 (G.c ryz.u0) (G.c ryx.u1) (G.c byez.u0) (G.c rye.u0)
  have f152 : G.Pos (G.R a) (G.R x) y := G.gpp f24 (G.c lyz.v0) f23 (G.d cy.d3) (G.d cz.d3)
  have f153 : G.Pos (G.R e) (G.R x) e := G.gpp (G.d f102) (G.d qex.t1) (G.c qex.t2) (G.d ne) (G.d qex.o2)
  have f154 : G.Pos (G.R a) (G.R x) e := G.gpp f24 (G.c lez.v0) f23 (G.d ce.c2) (G.d cz.d3)
  have f155 : G.Pos (G.R x) (G.R e) (G.R a) := G.gpq (G.c f153) (G.c f152) (G.c f154) (G.c byex.v1) (G.c byex.v0)
  have f156 : G.Pos (G.R a) (G.R x) d := G.gpp f24 (G.c ldz.v0) f23 (G.d cd.c2) (G.d cz.d3)
  have f157 : G.Pos (G.R a) (G.R e) (G.R (G.R y)) := G.rotP rfl rfl rfl lye.u1
  have f158 : G.Pos (G.R a) (G.R x) (G.R (G.R y)) := G.gpp (G.d f155) (G.c lyd.v2) f156 f157 (G.c led.v1)
  have f159 : G.Pos (G.R x) (G.R (G.R y)) y := G.gpp (G.c f70) (G.c f152) (G.c f158) (G.d f71) (G.c f24)
  have f160 : G.Pos a e (G.R x) := G.gpq led.u0 (G.d f24) f26 ce.c2 cd.c2
  have f161 : G.Pos a z (G.R x) := G.gpq (G.d f3) f160 (G.d f25) lez.u0 ce.c1
  have f162 : G.Pos (G.R x) (G.R (G.R y)) z := G.gpp (G.c f70) (G.c f151) f159 (G.d f161) (G.d f71)
  have f163 : G.Pos b z (G.R x) := G.gpp cz.d2 f25 f3 (G.d f87) f43
  have f164 : G.Pos z (G.R (G.R y)) b := G.gpq (G.d f162) (G.c f3) (G.c f163) (G.c lyz.u2) (G.c f161)
  have f165 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl ryd.v1
  have f166 : G.Pos (G.R (G.R y)) b d := G.rotP rfl (G.cube b).symm (G.cube d).symm f165
  have f167 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rye.v1
  have f168 : G.Pos (G.R (G.R y)) b e := G.rotP rfl (G.cube b).symm (G.cube e).symm f167
  have f169 : G.Pos a d (G.R (G.R x)) := G.gpq cd.c1 f108 (G.d f107) led.u1 (G.d f47)
  have f170 : G.Pos (G.R (G.R x)) d x := G.gpq (G.d f169) (G.d f93) (G.d f109) (G.d rdx.u2) (G.c f107)
  have f171 : G.Pos x z d := G.gpp (G.c f78) (G.d rdx.u0) f104 (G.d f170) (G.c f93)
  have f172 : G.Pos a e G.O := G.gpq ce.c1 (G.c na) (G.c hab.o1) ce.c2 hab.t1
  have f173 : G.Pos e (G.R e) a := G.gpq qye.t1 (G.c f172) (G.c lye.u0) (G.c ne) (G.c qye.o1)
  have f174 : G.Pos a e (G.R (G.R x)) := G.gpq ce.c1 f108 (G.d f107) (G.d f173) (G.d f47)
  have f175 : G.Pos (G.R (G.R x)) e x := G.gpq (G.d f174) (G.d f93) (G.d f109) (G.d rex.u2) (G.c f107)
  have f176 : G.Pos x z e := G.gpp (G.c f78) (G.d rex.u0) f104 (G.d f175) (G.c f93)
  have f177 : G.Pos (G.R x) (G.R y) (G.R (G.R e)) := G.rotP rfl rfl rfl byex.u1
  have f178 : G.Pos (G.R (G.R x)) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm f177
  have f179 : G.Pos (G.R d) (G.R y) e := G.rotP rfl rfl (G.cube e).symm byed.u2
  have f180 : G.Pos (G.R d) (G.R y) b := G.gpp f179 (G.d ryd.u1) (G.c qyd.t2) (G.d red.u1) (G.c byed.v0)
  have f181 : G.Pos (G.R (G.R a)) G.O (G.R y) := G.gpp (G.d f15) (G.c f4) (G.d f30) (G.d f8) (G.d f16)
  have f182 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R y) := G.gpp (G.c f29) (G.c f4) (G.c f6) f181 (G.d f30)
  have f183 : G.Pos (G.R (G.R b)) a (G.R y) := G.gpp f53 (G.c f182) (G.c f28) (G.d f128) (G.d f6)
  have f184 : G.Pos (G.R (G.R b)) b (G.R y) := G.gpq f7 (G.d f128) f183 (G.c f82) f53
  have f185 : G.Pos b (G.R y) a := G.gpq (G.d f180) (G.d f7) f50 (G.c f184) f91
  have f186 : G.Pos (G.R (G.R a)) a (G.R y) := G.gpp (G.c f20) (G.c f4) f32 (G.d f8) (G.d f16)
  have f187 : G.Pos a (G.R y) (G.R (G.R x)) := G.gpq (G.d f185) (G.d f105) (G.d f107) (G.c f186) f68
  have f188 : G.Pos y (G.R y) x := G.gpq qyx.t2 (G.d qyx.o1) (G.c qyx.t1) (G.c ny) (G.c qyx.o2)
  have f189 : G.Pos (G.R y) (G.R (G.R x)) d := G.rotP rfl rfl (G.cube d).symm bydx.v2
  have f190 : G.Pos (G.R x) (G.R y) (G.R (G.R x)) := G.rotP rfl rfl rfl qyx.t1
  have f191 : G.Pos y (G.R y) d := G.gpp (G.c ny) (G.c ryd.u0) f125 (G.d qyd.o1) (G.c f124)
  have f192 : G.Pos (G.R x) (G.R y) e := G.rotP rfl rfl (G.cube e).symm byex.u2
  have f193 : G.Pos e d (G.R x) := G.gpq red.u0 (G.d byex.v0) rex.u1 (G.d byed.u0) (G.d rye.u0)
  have f194 : G.Pos (G.R x) (G.R y) d := G.gpp f192 (G.c bydx.v0) (G.c qyx.t2) (G.d f193) (G.c byex.v0)
  have f195 : G.Pos (G.R y) (G.R (G.R x)) y := G.gpp f189 (G.d qyx.t2) (G.c f190) (G.c f191) (G.c f194)
  have f196 : G.Pos (G.R y) (G.R (G.R x)) x := G.gpp (G.c f187) (G.c f188) f195 (G.d lyx.u1) (G.d f140)
  have f197 : G.Pos (G.R y) (G.R (G.R x)) e := G.rotP rfl rfl (G.cube e).symm byex.v2
  have f198 : G.Pos (G.R (G.R x)) (G.R (G.R y)) x := G.gpp f178 (G.c f196) (G.c f127) f175 (G.c f197)
  have f199 : G.Pos x z (G.R (G.R y)) := G.gpp (G.c f78) f150 f104 (G.d f198) (G.c f93)
  have f200 : G.Pos d x (G.R z) := G.gpq rdx.u0 (G.d bydz.v0) rdz.u1 (G.d bydx.u0) (G.d ryd.u0)
  have f201 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R e)) := G.rotP rfl rfl rfl byex.v1
  have f202 : G.Pos (G.R (G.R y)) x e := G.rotP rfl (G.cube x).symm (G.cube e).symm f201
  have f203 : G.Pos e x (G.R z) := G.gpq rex.u0 (G.d byez.v0) rez.u1 (G.d byex.u0) (G.d rye.u0)
  have f204 : G.Pos x d (G.R (G.R y)) := G.gpq (G.c f200) (G.c f202) (G.d f144) (G.c bedx.u0) (G.c f203)
  have f205 : G.Pos (G.R y) (G.R (G.R z)) (G.R (G.R d)) := G.rotP rfl rfl rfl bydz.v1
  have f206 : G.Pos (G.R (G.R y)) z d := G.rotP rfl (G.cube z).symm (G.cube d).symm f205
  have f207 : G.Pos (G.R y) (G.R (G.R z)) (G.R (G.R e)) := G.rotP rfl rfl rfl byez.v1
  have f208 : G.Pos (G.R (G.R y)) z e := G.rotP rfl (G.cube z).symm (G.cube e).symm f207
  have f209 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl byed.v1
  have f210 : G.Pos (G.R (G.R y)) d e := G.rotP rfl (G.cube d).symm (G.cube e).symm f209
  exact ⟨(G.d f1), (G.d f3), cd.c1, ce.c1, f76, (G.d f110), ldx.u0, lex.u0, lyx.u2, ldz.u0, lez.u0, lyz.u2, led.u0, lyd.u2, lye.u2, (G.d f104), (G.c rdx.u0), (G.c rex.u0), (G.d f150), (G.c rdz.u0), (G.c rez.u0), (G.d f164), (G.c red.u0), (G.c f166), (G.c f168), f171, f176, f199, (G.c bedx.u0), f204, (G.c f202), (G.c bedz.u0), (G.c f206), (G.c f208), (G.c f210)⟩

/-- Two-end insertion with one child. Heptagon: b2, a0, x0, d2, e2, z2, y2. -/
theorem sg_no_CDDCs (G : Geo Pt) {a b x y z d e : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nx : G.Pos G.O x (G.R x))
    (ny : G.Pos G.O y (G.R y))
    (nz : G.Pos G.O z (G.R z))
    (nd : G.Pos G.O d (G.R d))
    (ne : G.Pos G.O e (G.R e))
    (hab : Hx G a b)
    (cx : Ccap G a b x)
    (cy : Ccap G a b y)
    (cz : Ccap G a b z)
    (cd : Dcap G a b d)
    (ce : Dcap G a b e)
    (lxd : Sup G a d x)
    (rxd : Sup G x b d)
    (qxd : Hx G x d)
    (bxde : Sup G x e d)
    (bxdy : Sup G x y d)
    (lxe : Sup G a e x)
    (rxe : Sup G x b e)
    (qxe : Hx G x e)
    (bxey : Sup G x y e)
    (lxy : Sup G a y x)
    (rxy : Sup G x b y)
    (qxy : Hx G x y)
    (lde : Sup G a e d)
    (rde : Sup G b d e)
    (qde : Hx G e d)
    (bdey : Sup G y d e)
    (ldy : Sup G a y d)
    (rdy : Sup G b d y)
    (qdy : Hx G y d)
    (ley : Sup G a y e)
    (rey : Sup G b e y)
    (qey : Hx G y e)
    (bxdz : Sup G x z d)
    (bxez : Sup G x z e)
    (lxz : Sup G a z x)
    (rxz : Sup G x b z)
    (qxz : Hx G x z)
    (bdez : Sup G z d e)
    (ldz : Sup G a z d)
    (rdz : Sup G b d z)
    (qdz : Hx G z d)
    (tyz : Tri G y z) :
    Hept G (G.R (G.R b)) a x (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R z)) (G.R (G.R y)) := by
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
  have f20 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl cy.c2
  have f21 : G.Pos b (G.R a) (G.R y) := G.gpp cd.d1 f3 (G.c hab.t1) rdy.u1 (G.c f2)
  have f22 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f23 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f7 (G.d hab.o2) (G.c hab.t2) (G.c f22) (G.c f10)
  have f24 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f25 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f22) (G.c cd.d1) f23 f24 (G.d hab.o2)
  have f26 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f22) (G.d cd.d3) f25 (G.d na) f24
  have f27 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f26 (G.c ce.d1) f23 (G.d ce.d3) (G.d hab.t1)
  have f28 : G.Pos (G.R a) (G.R y) e := G.gpp f20 (G.c ce.d1) (G.c f21) f27 f23
  have f29 : G.Pos (G.R a) (G.R y) a := G.gpp f20 (G.d ce.d3) f28 f26 f27
  have f30 : G.Pos a e G.O := G.gpq ley.u0 (G.c na) f0 ce.d3 cy.c2
  have f31 : G.Pos e (G.R e) a := G.gpq qxe.t2 (G.c f30) (G.c lxe.u1) (G.c ne) (G.c qxe.o2)
  have f32 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f33 : G.Pos e (G.R a) (G.R e) := G.gpp lxe.v1 (G.c ne) (G.d f32) qxe.t2 (G.c qxe.o2)
  have f34 : G.Pos e (G.R y) a := G.gpq (G.d f28) f31 (G.c ce.d3) qey.t2 f33
  have f35 : G.Pos a x (G.R y) := G.gpq lxe.u0 (G.d f29) (G.d f34) cx.c2 ce.d3
  have f36 : G.Pos a x (G.R (G.R b)) := G.gpq cx.c1 f19 (G.c f13) f35 (G.d f3)
  have f37 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f38 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f37
  have f39 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f40 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f39
  have f41 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R z)) := G.rotP rfl rfl rfl rdz.v1
  have f42 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f43 : G.Pos (G.R (G.R a)) G.O (G.R d) := G.gpp (G.d f22) (G.c f37) (G.d f4) (G.d f42) (G.d f7)
  have f44 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R d) := G.gpp (G.c f11) (G.c f37) (G.c f6) f43 (G.d f4)
  have f45 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f46 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f12 (G.c f44) (G.c f8) (G.d f45) (G.d f6)
  have f47 : G.Pos (G.R b) b (G.R z) := G.rotP rfl (G.cube b).symm rfl cz.c3
  have f48 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R z)) := G.rotP rfl rfl rfl f47
  have f49 : G.Pos (G.R (G.R b)) a (G.R (G.R z)) := G.gpp f12 (G.c f41) f46 f48 (G.d f45)
  have f50 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R y)) := G.rotP rfl rfl rfl rdy.v1
  have f51 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R y)) := G.rotP rfl rfl rfl f17
  have f52 : G.Pos (G.R (G.R b)) a (G.R (G.R y)) := G.gpp f12 (G.c f50) f46 f51 (G.d f45)
  have f53 : G.Pos (G.R b) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl rxd.v0
  have f54 : G.Pos (G.R (G.R b)) x (G.R (G.R d)) := G.rotP rfl (G.cube x).symm rfl f53
  have f55 : G.Pos (G.R b) (G.R (G.R x)) (G.R e) := G.rotP rfl rfl rfl rxe.v0
  have f56 : G.Pos (G.R (G.R b)) x (G.R (G.R e)) := G.rotP rfl (G.cube x).symm rfl f55
  have f57 : G.Pos a x (G.R b) := G.gpq cx.c1 (G.d f15) (G.d f14) cx.c2 hab.t1
  have f58 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f11) (G.d f7) (G.c f6) (G.d f22) (G.d f4)
  have f59 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f8 (G.d f7) (G.c f6) (G.c f26) f58
  have f60 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c lxd.v0) f24 (G.d cx.c2) (G.d cd.d3)
  have f61 : G.Pos (G.R a) x b := G.gpq f60 (G.c cd.d1) (G.d hab.o2) (G.c lxd.v0) f24
  have f62 : G.Pos (G.R a) (G.R b) x := G.gpp f15 f61 (G.c hab.t2) (G.d cx.c2) (G.d hab.t1)
  have f63 : G.Pos (G.R b) (G.R (G.R a)) x := G.gpp (G.d f59) (G.c f62) (G.c f7) (G.d f57) (G.c f15)
  have f64 : G.Pos (G.R b) (G.R d) a := G.gpq f37 (G.d f12) (G.d f59) f45 f6
  have f65 : G.Pos (G.R b) (G.R d) x := G.gpq f37 (G.d f57) f63 f64 (G.d f59)
  have f66 : G.Pos (G.R b) (G.R (G.R b)) x := G.gpq f45 (G.d f57) f65 (G.d f12) f64
  have f67 : G.Pos (G.R (G.R b)) x (G.R d) := G.gpq (G.d f36) (G.d f45) f46 (G.c f66) f12
  have f68 : G.Pos (G.R (G.R b)) x (G.R (G.R z)) := G.gpp (G.c f66) (G.c f41) f67 f48 (G.d f45)
  have f69 : G.Pos (G.R (G.R b)) x (G.R (G.R y)) := G.gpp (G.c f66) (G.c f50) f67 f51 (G.d f45)
  have f70 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f71 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f70
  have f72 : G.Pos (G.R d) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdy.t2
  have f73 : G.Pos d (G.R a) (G.R d) := G.gpp lxd.v1 (G.c nd) (G.d f24) qxd.t2 (G.c qxd.o2)
  have f74 : G.Pos b d G.O := G.gpq cd.d1 (G.c nb) (G.c hab.o2) cd.d2 hab.t2
  have f75 : G.Pos d (G.R d) b := G.gpq qdy.t2 (G.c f74) (G.c rdy.u1) (G.c nd) (G.c qdy.o2)
  have f76 : G.Pos d (G.R b) (G.R d) := G.gpp rdy.v1 f75 (G.c cd.d2) qdy.t2 (G.c rdy.u1)
  have f77 : G.Pos (G.R a) (G.R e) (G.R d) := G.rotP rfl rfl rfl lde.u0
  have f78 : G.Pos (G.R d) (G.R a) (G.R b) := G.gpq (G.d f73) (G.c f70) (G.d f76) (G.d f77) (G.d qde.t2)
  have f79 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f6 (G.d f10) (G.c f7) (G.c f9) (G.c f4)
  have f80 : G.Pos (G.R b) (G.R d) G.O := G.gpp f45 (G.d f10) (G.d f78) (G.c f9) f79
  have f81 : G.Pos (G.R b) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl rdy.u1
  have f82 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f83 : G.Pos G.O (G.R d) (G.R (G.R y)) := G.rotP G.RO.symm rfl rfl qdy.o2
  have f84 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f72 (G.c f80) (G.c f81) (G.c f82) (G.c f83)
  have f85 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R d)) := G.gpp f50 f84 (G.c f45) f72 (G.c f81)
  have f86 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f87 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f86
  have f88 : G.Pos (G.R d) (G.R (G.R b)) e := G.rotP rfl rfl (G.cube e).symm rde.v2
  have f89 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f90 : G.Pos d (G.R d) e := G.gpp (G.c nd) (G.c rde.u0) f75 (G.d qde.o1) (G.c f74)
  have f91 : G.Pos G.O (G.R e) (G.R d) := G.rotP G.RO.symm rfl rfl qde.o1
  have f92 : G.Pos (G.R e) (G.R d) e := G.gpp (G.c f91) (G.d qde.t1) (G.c qde.t2) (G.d ne) (G.d qde.o2)
  have f93 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f88 (G.d qde.t2) f89 (G.c f90) (G.c f92)
  have f94 : G.Pos (G.R a) (G.R y) (G.R d) := G.rotP rfl rfl rfl ldy.u0
  have f95 : G.Pos (G.R d) (G.R (G.R b)) (G.R y) := G.rotP rfl rfl rfl rdy.v0
  have f96 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f93 (G.d f94) f95 (G.d f73) (G.d qdy.t2)
  have f97 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f98 : G.Pos (G.R a) (G.R b) (G.R x) := G.rotP rfl rfl rfl cx.c1
  have f99 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f10) (G.c cd.d1) (G.c hab.t2) f24 (G.d hab.o2)
  have f100 : G.Pos (G.R a) (G.R x) b := G.gpq f98 (G.c cd.d1) (G.c hab.t2) (G.c lxd.v1) f99
  have f101 : G.Pos b (G.R x) a := G.gpq (G.d f100) (G.c f2) (G.c hab.t1) rxd.v0 cd.d1
  have f102 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f9) (G.d hab.t2) f79 (G.d nb) (G.d f10)
  have f103 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpp (G.c f17) (G.d f13) f3 (G.d f102) f14
  have f104 : G.Pos b (G.R x) (G.R (G.R b)) := G.gpp rxy.v1 (G.d f13) f101 f103 f3
  have f105 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp (G.d f100) (G.d f13) (G.c hab.t1) f104 f101
  have f106 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f4) (G.d hab.t2) (G.c f7) (G.d nb) (G.d f10)
  have f107 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f106) (G.d f23) cd.d2 hab.t2
  have f108 : G.Pos b (G.R x) (G.R (G.R a)) := G.gpq (G.d f100) f107 (G.d f23) rxd.v0 cd.d1
  have f109 : G.Pos (G.R x) (G.R b) (G.R d) := G.rotP rfl rfl rfl rxd.u0
  have f110 : G.Pos (G.R b) b (G.R x) := G.rotP rfl (G.cube b).symm rfl cx.c3
  have f111 : G.Pos (G.R d) (G.R (G.R a)) (G.R x) := G.rotP rfl rfl rfl lxd.v0
  have f112 : G.Pos (G.R x) (G.R b) (G.R (G.R a)) := G.gpp f109 (G.c f108) (G.d f110) (G.d f111) (G.c rxd.v1)
  have f113 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl cx.c2
  have f114 : G.Pos (G.R (G.R a)) G.O (G.R x) := G.gpp (G.d f22) (G.d f112) (G.d f4) (G.d f113) (G.d f7)
  have f115 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R x) := G.gpp (G.c f11) (G.d f112) (G.c f6) f114 (G.d f4)
  have f116 : G.Pos (G.R (G.R a)) a (G.R x) := G.gpp (G.c f26) (G.d f112) f59 (G.d f113) (G.d f7)
  have f117 : G.Pos (G.R x) (G.R y) (G.R d) := G.rotP rfl rfl rfl bxdy.u0
  have f118 : G.Pos b (G.R d) a := G.gpq (G.d f75) (G.c cx.c1) (G.c f2) (G.c rxd.u1) (G.c rxd.u0)
  have f119 : G.Pos (G.R a) (G.R d) (G.R x) := G.rotP rfl rfl rfl lxd.u0
  have f120 : G.Pos (G.R a) (G.R d) a := G.gpp f42 (G.d ce.d3) (G.c lde.v1) f26 f27
  have f121 : G.Pos b (G.R a) (G.R d) := G.gpp cd.d1 f118 (G.c hab.t1) (G.d f75) (G.c f2)
  have f122 : G.Pos (G.R d) a (G.R x) := G.gpp (G.c f118) (G.c f119) (G.c f120) (G.d rxd.v1) (G.d f121)
  have f123 : G.Pos (G.R x) (G.R y) a := G.gpp f117 (G.d lxy.u1) (G.c qxy.t2) (G.d f122) (G.c bxdy.v1)
  have f124 : G.Pos a (G.R x) (G.R (G.R b)) := G.gpq (G.d f101) f19 (G.c f13) (G.d f123) (G.d f3)
  have f125 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f101) (G.d f8) (G.c f13) (G.c f116) f124
  have f126 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f8 (G.d f108) f115 (G.d f125) f116
  have f127 : G.Pos (G.R d) (G.R (G.R a)) x := G.rotP rfl rfl (G.cube x).symm lxd.v2
  have f128 : G.Pos (G.R a) (G.R d) x := G.gpp f120 (G.c lxe.v0) (G.c lde.v1) (G.d cx.c2) (G.d ce.d3)
  have f129 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpp f127 (G.d f121) (G.c f42) (G.d rxd.u1) (G.c f128)
  have f130 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpq rxd.v1 (G.d f126) f104 (G.d f129) f108
  have f131 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R a) := G.gpp f87 (G.c f96) (G.c f97) (G.d f105) (G.d f130)
  have f132 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R z)) := G.gpp (G.c f79) (G.c f41) (G.c f96) f48 (G.d f45)
  have f133 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R z)) := G.gpp f131 (G.c f41) (G.c f97) f132 (G.c f96)
  have f134 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R z)) := G.gpp f71 (G.c f41) (G.c f85) f133 (G.c f97)
  have f135 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R y)) := G.gpp (G.c f79) (G.c f50) (G.c f96) f51 (G.d f45)
  have f136 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R y)) := G.gpp f131 (G.c f50) (G.c f97) f135 (G.c f96)
  have f137 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R y)) := G.gpp f71 (G.c f50) (G.c f85) f136 (G.c f97)
  have f138 : G.Pos b (G.R a) y := G.gpp cd.d1 (G.c cy.c1) (G.c hab.t1) rdy.u0 (G.c f2)
  have f139 : G.Pos (G.R a) (G.R b) y := G.gpp f15 (G.c f138) (G.c hab.t2) (G.d cy.c2) (G.d hab.t1)
  have f140 : G.Pos a y (G.R b) := G.gpq cy.c1 (G.d f15) (G.d f14) cy.c2 hab.t1
  have f141 : G.Pos (G.R b) (G.R (G.R b)) y := G.gpp (G.d f12) (G.c f139) f79 (G.d f140) (G.c f15)
  have f142 : G.Pos (G.R d) (G.R (G.R b)) y := G.rotP rfl rfl (G.cube y).symm rdy.v2
  have f143 : G.Pos (G.R (G.R b)) y (G.R (G.R y)) := G.gpp (G.c f141) (G.c f50) (G.c f142) f51 (G.d f45)
  have f144 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R z)) := G.rotP rfl rfl rfl tyz.t1
  have f145 : G.Pos (G.R a) (G.R b) (G.R y) := G.rotP rfl rfl rfl cy.c1
  have f146 : G.Pos G.O d (G.R b) := G.gpq (G.d f74) f10 nb (G.c f24) hab.o2
  have f147 : G.Pos (G.R b) G.O (G.R y) := G.gpp (G.d nb) (G.c rdy.v1) (G.d f146) f17 (G.d cd.d2)
  have f148 : G.Pos (G.R b) (G.R (G.R b)) (G.R y) := G.gpp (G.c f9) (G.c f145) f79 f147 (G.d f10)
  have f149 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R y)) := G.gpp (G.c f148) (G.c f50) (G.c f95) f51 (G.d f45)
  have f150 : G.Pos (G.R y) (G.R (G.R y)) (G.R z) := G.rotP rfl rfl rfl tyz.t0
  have f151 : G.Pos (G.R (G.R y)) y (G.R (G.R z)) := G.rotP rfl (G.cube y).symm rfl f150
  have f152 : G.Pos G.O (G.R y) (G.R (G.R y)) := G.rotP G.RO.symm rfl rfl ny
  have f153 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R y)) := G.rotP rfl rfl rfl qxy.t2
  have f154 : G.Pos (G.R y) (G.R (G.R x)) d := G.rotP rfl rfl (G.cube d).symm bxdy.v2
  have f155 : G.Pos G.O (G.R y) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qxy.o2
  have f156 : G.Pos (G.R y) (G.R (G.R y)) d := G.gpq f153 (G.d qdy.o2) f154 (G.c f152) (G.c f155)
  have f157 : G.Pos (G.R y) (G.R (G.R y)) y := G.gpp (G.c f152) (G.d qdy.t1) f156 (G.d ny) (G.d qdy.o2)
  have f158 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R (G.R z)) := G.gpp (G.d f143) (G.c f144) (G.d f149) f151 (G.c f157)
  have f159 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f42
  have f160 : G.Pos b (G.R x) x := G.gpq (G.d f100) (G.c rxd.u0) (G.d f61) rxd.v0 cd.d1
  have f161 : G.Pos b (G.R (G.R d)) a := G.gpq rxd.v2 (G.c cx.c1) f101 (G.c rxd.u2) f160
  have f162 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpq hab.t1 (G.d f159) (G.d f161) (G.d f26) f125
  have f163 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f106 (G.c f99) (G.c f7) (G.d cd.d2) (G.d hab.t2)
  have f164 : G.Pos (G.R b) (G.R (G.R a)) (G.R y) := G.gpp f106 (G.c rdy.v1) f163 f17 (G.d cd.d2)
  have f165 : G.Pos (G.R (G.R a)) a (G.R y) := G.gpp (G.c f26) (G.c f164) f59 (G.d f20) (G.d f7)
  have f166 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpq (G.d f29) (G.d f159) f162 (G.c f165) (G.d f26)
  have f167 : G.Pos a x (G.R (G.R d)) := G.gpq lxe.u0 f166 lde.u2 f35 (G.d f34)
  have f168 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl qde.t2
  have f169 : G.Pos G.O (G.R d) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl qde.o2
  have f170 : G.Pos (G.R e) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl qde.t1
  have f171 : G.Pos (G.R d) (G.R (G.R e)) d := G.gpp (G.c f169) (G.d qde.t2) (G.c f170) (G.d nd) (G.d f91)
  have f172 : G.Pos (G.R y) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdey.u1
  have f173 : G.Pos (G.R d) (G.R (G.R e)) (G.R a) := G.gpp f171 (G.d f94) (G.c f172) (G.d f73) (G.d qdy.t2)
  have f174 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f26) (G.c f37) f59 (G.d f42) (G.d f7)
  have f175 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f120) (G.d f159) f162 (G.c f174) (G.d f26)
  have f176 : G.Pos (G.R d) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl qxd.t2
  have f177 : G.Pos (G.R a) (G.R x) G.O := G.gpp f113 f24 (G.c lxd.v1) (G.c f22) f25
  have f178 : G.Pos (G.R a) (G.R d) G.O := G.gpp f119 f24 (G.c f73) f177 (G.c lxd.v1)
  have f179 : G.Pos (G.R a) (G.R d) (G.R (G.R x)) := G.rotP rfl rfl rfl lxd.u1
  have f180 : G.Pos G.O (G.R d) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qxd.o2
  have f181 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f176 (G.c f178) (G.c f179) (G.c f82) (G.c f180)
  have f182 : G.Pos (G.R d) (G.R (G.R e)) a := G.gpp f168 (G.c f120) f173 (G.c f175) f181
  have f183 : G.Pos b (G.R (G.R e)) a := G.gpq rde.u2 (G.c cx.c1) (G.c f2) (G.c rxe.u2) (G.c rxd.u0)
  have f184 : G.Pos d (G.R d) a := G.gpq qxd.t2 (G.c f1) (G.c lxd.u1) (G.c nd) (G.c qxd.o2)
  have f185 : G.Pos a x (G.R d) := G.gpq lxd.u0 (G.d f120) (G.d f184) cx.c2 cd.d3
  have f186 : G.Pos a x (G.R (G.R e)) := G.gpq cx.c1 (G.d f182) (G.d f183) f185 (G.d f118)
  have f187 : G.Pos (G.R a) (G.R z) (G.R (G.R a)) := G.rotP rfl rfl rfl cz.c2
  have f188 : G.Pos (G.R (G.R a)) (G.R (G.R z)) a := G.rotP rfl rfl (G.cube a).symm f187
  have f189 : G.Pos b (G.R (G.R z)) a := G.gpq rdz.u2 (G.c cx.c1) (G.c f2) (G.c rxz.u2) (G.c rxd.u0)
  have f190 : G.Pos a (G.R x) (G.R (G.R z)) := G.gpq (G.d f101) (G.d f188) (G.d f189) (G.c f116) f125
  have f191 : G.Pos (G.R a) (G.R x) a := G.gpp f113 (G.d ce.d3) (G.c lxe.v1) f26 f27
  have f192 : G.Pos a x (G.R x) := G.gpq lxd.u0 (G.d f191) lxd.u1 cx.c2 cd.d3
  have f193 : G.Pos a x (G.R (G.R z)) := G.gpq cx.c1 f190 (G.d f189) f192 (G.d f101)
  have f194 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f20
  have f195 : G.Pos b (G.R (G.R y)) a := G.gpq rdy.u2 (G.c cx.c1) (G.c f2) (G.c rxy.u2) (G.c rxd.u0)
  have f196 : G.Pos a (G.R x) (G.R (G.R y)) := G.gpq (G.d f101) (G.d f194) (G.d f195) (G.c f116) f125
  have f197 : G.Pos a x (G.R (G.R y)) := G.gpq cx.c1 f196 (G.d f195) f192 (G.d f101)
  have f198 : G.Pos (G.R e) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl lde.v0
  have f199 : G.Pos (G.R (G.R e)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f198
  have f200 : G.Pos (G.R z) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldz.v0
  have f201 : G.Pos (G.R (G.R z)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f200
  have f202 : G.Pos (G.R y) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldy.v0
  have f203 : G.Pos (G.R (G.R y)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f202
  have f204 : G.Pos (G.R d) (G.R (G.R z)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdez.v1
  have f205 : G.Pos b (G.R a) (G.R (G.R z)) := G.gpp cd.d1 f189 (G.c hab.t1) rdz.u2 (G.c f2)
  have f206 : G.Pos (G.R z) (G.R (G.R x)) (G.R (G.R z)) := G.rotP rfl rfl rfl qxz.t2
  have f207 : G.Pos (G.R b) (G.R (G.R x)) d := G.rotP rfl rfl (G.cube d).symm rxd.v2
  have f208 : G.Pos d (G.R (G.R x)) e := G.gpq (G.d f207) (G.d lde.u0) rde.v0 (G.c lxd.u2) (G.c f16)
  have f209 : G.Pos d (G.R (G.R x)) b := G.gpq (G.d f207) (G.c rde.u0) (G.c cd.d2) f208 rde.v0
  have f210 : G.Pos (G.R e) (G.R (G.R x)) d := G.rotP rfl rfl (G.cube d).symm bxde.v2
  have f211 : G.Pos d (G.R z) (G.R (G.R x)) := G.gpp bdez.v1 f209 (G.c rdz.u1) (G.d f210) (G.c rde.u1)
  have f212 : G.Pos G.O (G.R z) (G.R (G.R z)) := G.rotP G.RO.symm rfl rfl nz
  have f213 : G.Pos G.O (G.R z) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qxz.o2
  have f214 : G.Pos (G.R z) (G.R (G.R z)) d := G.gpq f206 (G.d qdz.o2) (G.c f211) (G.c f212) (G.c f213)
  have f215 : G.Pos (G.R x) (G.R b) d := G.gpp f109 (G.c rxd.v0) (G.d f110) (G.c qxd.t2) (G.c rxd.v1)
  have f216 : G.Pos d (G.R x) (G.R z) := G.gpp (G.d f215) (G.c qdz.o2) (G.c qxd.o2) rdz.v1 (G.c f146)
  have f217 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpp f129 (G.d qxd.t2) f111 (G.c f75) (G.d rxd.v1)
  have f218 : G.Pos d (G.R x) (G.R (G.R a)) := G.gpq lxd.v1 (G.d f217) (G.d f25) qxd.t2 f73
  have f219 : G.Pos d (G.R z) (G.R (G.R a)) := G.gpq f216 (G.d f217) f218 qdz.t2 qxd.t2
  have f220 : G.Pos (G.R z) (G.R d) (G.R (G.R z)) := G.rotP rfl rfl rfl qdz.t1
  have f221 : G.Pos (G.R z) (G.R (G.R a)) (G.R (G.R z)) := G.gpp f200 f214 (G.c f219) f220 (G.c qdz.t2)
  have f222 : G.Pos (G.R b) (G.R (G.R a)) (G.R z) := G.gpp f106 (G.c rdz.v1) f163 f47 (G.d cd.d2)
  have f223 : G.Pos (G.R (G.R a)) a (G.R z) := G.gpp (G.c f26) (G.c f222) f59 (G.d f187) (G.d f7)
  have f224 : G.Pos (G.R (G.R a)) (G.R (G.R z)) (G.R a) := G.gpp f188 (G.d f187) (G.c f221) (G.c f26) f223
  have f225 : G.Pos (G.R a) (G.R x) (G.R (G.R z)) := G.gpp f113 (G.c f205) f100 (G.d f224) f23
  have f226 : G.Pos (G.R (G.R z)) a (G.R a) := G.gpp (G.c f189) (G.d f225) (G.d f190) (G.d f205) (G.d rxz.v2)
  have f227 : G.Pos a (G.R d) (G.R (G.R z)) := G.gpq (G.d f120) (G.d f188) (G.c f226) (G.c f174) (G.d f26)
  have f228 : G.Pos (G.R z) (G.R (G.R x)) (G.R e) := G.rotP rfl rfl rfl bxez.v0
  have f229 : G.Pos (G.R (G.R z)) x (G.R (G.R e)) := G.rotP rfl (G.cube x).symm rfl f228
  have f230 : G.Pos (G.R a) (G.R (G.R a)) x := G.gpp f26 (G.c lxe.v0) f27 (G.d cx.c2) (G.d ce.d3)
  have f231 : G.Pos a x (G.R (G.R a)) := G.gpq cx.c1 (G.c f116) f125 f192 (G.d f101)
  have f232 : G.Pos (G.R (G.R a)) (G.R (G.R z)) x := G.gpp f188 (G.c f230) f224 (G.d f231) (G.c f26)
  have f233 : G.Pos (G.R x) (G.R (G.R z)) x := G.gpp (G.c f190) (G.c f160) (G.c rxz.v2) (G.d f192) (G.c f101)
  have f234 : G.Pos (G.R (G.R z)) x (G.R a) := G.gpp (G.d rxz.u2) (G.d f225) (G.c f233) (G.d f205) (G.d rxz.v2)
  have f235 : G.Pos x (G.R d) (G.R (G.R z)) := G.gpq (G.d f128) (G.d f232) (G.c f234) (G.d f127) (G.d f230)
  have f236 : G.Pos (G.R (G.R z)) a (G.R (G.R e)) := G.gpp (G.d f193) (G.c f204) (G.d f227) f229 (G.d f235)
  have f237 : G.Pos (G.R d) (G.R (G.R y)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdey.v1
  have f238 : G.Pos (G.R a) (G.R z) (G.R x) := G.rotP rfl rfl rfl lxz.u0
  have f239 : G.Pos d (G.R x) (G.R y) := G.gpp (G.d f215) (G.c qdy.o2) (G.c qxd.o2) rdy.v1 (G.c f146)
  have f240 : G.Pos d (G.R y) (G.R (G.R a)) := G.gpq f239 (G.d f217) f218 qdy.t2 qxd.t2
  have f241 : G.Pos (G.R y) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl qdy.t1
  have f242 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R y)) := G.gpp f202 f156 (G.c f240) f241 (G.c qdy.t2)
  have f243 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R a) := G.gpp f194 (G.d f20) (G.c f242) (G.c f26) f165
  have f244 : G.Pos (G.R a) (G.R b) (G.R z) := G.rotP rfl rfl rfl cz.c1
  have f245 : G.Pos (G.R b) (G.R (G.R x)) (G.R (G.R y)) := G.rotP rfl rfl rfl rxy.v1
  have f246 : G.Pos (G.R a) (G.R y) (G.R (G.R x)) := G.rotP rfl rfl rfl lxy.u1
  have f247 : G.Pos G.O y (G.R a) := G.gpq (G.d f0) (G.c f24) na qdy.o1 (G.d f1)
  have f248 : G.Pos y (G.R a) (G.R y) := G.gpp lxy.v1 (G.c ny) (G.c f247) qxy.t2 (G.c qxy.o2)
  have f249 : G.Pos (G.R a) (G.R b) (G.R (G.R x)) := G.gpp f145 (G.c lxy.v2) f139 f246 (G.c f248)
  have f250 : G.Pos (G.R b) (G.R (G.R y)) (G.R a) := G.gpq f245 (G.c f99) (G.c f249) (G.c rdy.v2) f207
  have f251 : G.Pos (G.R a) (G.R z) (G.R (G.R y)) := G.gpq f244 (G.d f243) (G.d f250) f187 f7
  have f252 : G.Pos (G.R a) (G.R x) (G.R (G.R y)) := G.gpq f238 (G.d f243) f251 f113 f187
  have f253 : G.Pos b (G.R a) (G.R (G.R y)) := G.gpp cd.d1 f195 (G.c hab.t1) rdy.u2 (G.c f2)
  have f254 : G.Pos (G.R (G.R y)) a (G.R a) := G.gpp (G.c f195) (G.d f252) (G.d f196) (G.d f253) (G.d rxy.v2)
  have f255 : G.Pos a (G.R d) (G.R (G.R y)) := G.gpq (G.d f120) (G.d f194) (G.c f254) (G.c f174) (G.d f26)
  have f256 : G.Pos (G.R y) (G.R (G.R x)) (G.R e) := G.rotP rfl rfl rfl bxey.v0
  have f257 : G.Pos (G.R (G.R y)) x (G.R (G.R e)) := G.rotP rfl (G.cube x).symm rfl f256
  have f258 : G.Pos (G.R (G.R a)) (G.R (G.R y)) x := G.gpp f194 (G.c f230) f243 (G.d f231) (G.c f26)
  have f259 : G.Pos (G.R x) (G.R (G.R y)) x := G.gpp (G.c f196) (G.c f160) (G.c rxy.v2) (G.d f192) (G.c f101)
  have f260 : G.Pos (G.R (G.R y)) x (G.R a) := G.gpp (G.d rxy.u2) (G.d f252) (G.c f259) (G.d f253) (G.d rxy.v2)
  have f261 : G.Pos x (G.R d) (G.R (G.R y)) := G.gpq (G.d f128) (G.d f258) (G.c f260) (G.d f127) (G.d f230)
  have f262 : G.Pos (G.R (G.R y)) a (G.R (G.R e)) := G.gpp (G.d f197) (G.c f237) (G.d f255) f257 (G.d f261)
  have f263 : G.Pos a y (G.R (G.R y)) := G.gpq cy.c1 f196 (G.d f195) lxy.u1 (G.d f101)
  have f264 : G.Pos (G.R b) (G.R (G.R y)) a := G.gpq f81 (G.d f12) f64 (G.c f51) f45
  have f265 : G.Pos a (G.R y) (G.R (G.R y)) := G.gpq (G.d f29) (G.d f264) (G.c f254) (G.c f18) (G.d f15)
  have f266 : G.Pos (G.R (G.R y)) a (G.R (G.R z)) := G.gpp (G.d f263) (G.c f144) (G.d f265) f151 (G.c f157)
  have f267 : G.Pos (G.R e) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl bxde.v0
  have f268 : G.Pos (G.R (G.R e)) x (G.R (G.R d)) := G.rotP rfl (G.cube x).symm rfl f267
  have f269 : G.Pos (G.R z) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl bxdz.v0
  have f270 : G.Pos (G.R (G.R z)) x (G.R (G.R d)) := G.rotP rfl (G.cube x).symm rfl f269
  have f271 : G.Pos (G.R y) (G.R (G.R x)) (G.R d) := G.rotP rfl rfl rfl bxdy.v0
  have f272 : G.Pos (G.R (G.R y)) x (G.R (G.R d)) := G.rotP rfl (G.cube x).symm rfl f271
  have f273 : G.Pos x y (G.R (G.R y)) := G.gpq rxy.u0 (G.d f259) rxy.u2 qxy.t1 (G.d f160)
  have f274 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R x)) := G.rotP rfl rfl rfl lxy.v1
  have f275 : G.Pos (G.R y) (G.R (G.R a)) G.O := G.gpp f274 (G.d qdy.o2) (G.c f240) (G.c f155) f154
  have f276 : G.Pos (G.R y) (G.R b) (G.R (G.R y)) := G.gpp (G.d f164) (G.c f152) (G.d f147) f242 f275
  have f277 : G.Pos (G.R y) (G.R b) x := G.gpp (G.d f18) (G.d rxy.u1) (G.d f17) (G.d f35) (G.c f3)
  have f278 : G.Pos (G.R y) (G.R (G.R y)) x := G.gpq f276 (G.d f35) f277 (G.c f265) (G.d f18)
  have f279 : G.Pos (G.R (G.R y)) x (G.R (G.R z)) := G.gpp (G.d f273) (G.c f144) (G.c f278) f151 (G.c f157)
  have f280 : G.Pos (G.R z) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdez.u0
  have f281 : G.Pos (G.R (G.R z)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f280
  have f282 : G.Pos (G.R y) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdey.u0
  have f283 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f282
  have f284 : G.Pos (G.R a) (G.R (G.R a)) y := G.gpp f27 (G.c f138) f23 (G.c ley.v0) (G.c ce.d1)
  have f285 : G.Pos a y (G.R (G.R a)) := G.gpq cy.c1 (G.c f116) f125 lxy.u1 (G.d f101)
  have f286 : G.Pos (G.R (G.R a)) (G.R (G.R y)) y := G.gpp f194 (G.c f284) f243 (G.d f285) (G.c f26)
  have f287 : G.Pos (G.R a) (G.R (G.R y)) y := G.gpq (G.d f243) (G.d cy.c2) f284 (G.d f254) f26
  have f288 : G.Pos (G.R d) (G.R (G.R a)) y := G.gpp f127 (G.d ldy.v1) (G.c f42) (G.d bxdy.u1) (G.c f128)
  have f289 : G.Pos y (G.R d) (G.R (G.R y)) := G.gpq ldy.v1 (G.d f286) (G.d f287) (G.d f288) (G.d f284)
  have f290 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm f81
  have f291 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R x)) := G.rotP rfl rfl rfl lxd.v1
  have f292 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f291 (G.c f82) (G.d f43) f176 (G.c f180)
  have f293 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f159 (G.d f42) (G.c f292) (G.c f26) f174
  have f294 : G.Pos (G.R (G.R a)) (G.R (G.R d)) y := G.gpp f159 (G.c f284) f293 (G.d f285) (G.c f26)
  have f295 : G.Pos y (G.R d) (G.R (G.R d)) := G.gpq ldy.v1 (G.d f294) ldy.v2 (G.d f288) (G.d f284)
  have f296 : G.Pos y (G.R (G.R y)) (G.R (G.R d)) := G.gpq f289 (G.d f290) f295 (G.c f143) (G.d f142)
  have f297 : G.Pos (G.R a) (G.R y) (G.R (G.R d)) := G.rotP rfl rfl rfl ldy.u1
  have f298 : G.Pos (G.R (G.R x)) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl f117
  have f299 : G.Pos b (G.R a) (G.R (G.R d)) := G.gpp (G.d f100) (G.c rxd.u2) (G.d f61) rxd.v2 f160
  have f300 : G.Pos (G.R (G.R b)) b (G.R (G.R y)) := G.gpp (G.c f102) (G.c f50) (G.d f130) f51 (G.d f45)
  have f301 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f45
  have f302 : G.Pos b (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f300) f161 f195 (G.d f301) (G.d f13)
  have f303 : G.Pos (G.R d) (G.R (G.R d)) b := G.gpp (G.c f175) (G.d f121) f181 (G.c f118) (G.c f120)
  have f304 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R y)) := G.gpq (G.d f299) (G.d f72) (G.d f302) (G.c f181) (G.c f303)
  have f305 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl bxdy.v1
  have f306 : G.Pos (G.R (G.R d)) a (G.R (G.R x)) := G.rotP rfl (G.cube a).symm rfl f111
  have f307 : G.Pos (G.R (G.R a)) (G.R (G.R x)) a := G.rotP rfl rfl (G.cube a).symm f113
  have f308 : G.Pos a (G.R a) (G.R (G.R x)) := G.gpq cy.c2 (G.d f307) lxy.u2 (G.d f26) f285
  have f309 : G.Pos a (G.R d) (G.R (G.R x)) := G.gpq (G.d f120) (G.d f307) f308 (G.c f174) (G.d f26)
  have f310 : G.Pos (G.R (G.R x)) (G.R (G.R d)) (G.R a) := G.gpp (G.d f306) (G.d f179) (G.c f176) (G.d f308) (G.d f309)
  have f311 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R y)) := G.gpq (G.d f297) (G.d f298) f304 (G.d f305) (G.c f310)
  have f312 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R z)) := G.gpp (G.c f296) (G.c f144) (G.d f311) f151 (G.c f157)
  have f313 : G.Pos (G.R e) (G.R (G.R a)) x := G.rotP rfl rfl (G.cube x).symm lxe.v2
  have f314 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f315 : G.Pos (G.R a) (G.R e) a := G.gpp f314 (G.d ce.d3) (G.c f33) f26 f27
  have f316 : G.Pos (G.R a) (G.R e) x := G.gpp f315 (G.c lxe.v0) (G.c f33) (G.d cx.c2) (G.d ce.d3)
  have f317 : G.Pos (G.R e) (G.R (G.R a)) y := G.gpp f313 (G.d ley.v1) (G.c f314) (G.d bxey.u1) (G.c f316)
  have f318 : G.Pos y (G.R e) (G.R (G.R y)) := G.gpq ley.v1 (G.d f286) (G.d f287) (G.d f317) (G.d f284)
  have f319 : G.Pos (G.R b) (G.R e) (G.R (G.R y)) := G.rotP rfl rfl rfl rey.u1
  have f320 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm f319
  have f321 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f314
  have f322 : G.Pos (G.R e) (G.R (G.R x)) (G.R (G.R e)) := G.rotP rfl rfl rfl qxe.t2
  have f323 : G.Pos G.O (G.R e) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl ne
  have f324 : G.Pos G.O (G.R e) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qxe.o2
  have f325 : G.Pos (G.R e) (G.R (G.R e)) d := G.gpq f322 (G.d qde.o2) f210 (G.c f323) (G.c f324)
  have f326 : G.Pos d (G.R x) (G.R e) := G.gpp (G.d f215) (G.c qde.o2) (G.c qxd.o2) rde.v1 (G.c f146)
  have f327 : G.Pos d (G.R e) (G.R (G.R a)) := G.gpq f326 (G.d f217) f218 qde.t2 qxd.t2
  have f328 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f198 f325 (G.c f327) f170 (G.c qde.t2)
  have f329 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f26) (G.c f39) f59 (G.d f314) (G.d f7)
  have f330 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R a) := G.gpp f321 (G.d f314) (G.c f328) (G.c f26) f329
  have f331 : G.Pos (G.R (G.R a)) (G.R (G.R e)) x := G.gpp f321 (G.c f230) f330 (G.d f231) (G.c f26)
  have f332 : G.Pos b (G.R (G.R a)) x := G.gpq f108 cx.c3 f160 (G.d f126) f104
  have f333 : G.Pos x (G.R a) (G.R (G.R e)) := G.gpq (G.c f61) (G.d f331) rxe.u2 (G.d f230) (G.d f332)
  have f334 : G.Pos x (G.R e) (G.R (G.R e)) := G.gpq (G.d f316) (G.d f331) f333 (G.d f313) (G.d f230)
  have f335 : G.Pos (G.R a) (G.R e) d := G.gpp f315 (G.c lde.v0) (G.c f33) (G.d cd.d3) (G.d ce.d3)
  have f336 : G.Pos (G.R e) (G.R (G.R e)) (G.R a) := G.gpq f170 (G.c f335) (G.c f77) f325 (G.c qde.t2)
  have f337 : G.Pos (G.R e) (G.R (G.R e)) y := G.gpp (G.c f334) (G.d ley.v1) f336 (G.d bxey.u1) (G.c f316)
  have f338 : G.Pos (G.R e) (G.R (G.R b)) y := G.rotP rfl rfl (G.cube y).symm rey.v2
  have f339 : G.Pos y (G.R (G.R y)) (G.R (G.R e)) := G.gpq f318 (G.d f320) (G.d f337) (G.c f143) (G.d f338)
  have f340 : G.Pos (G.R a) (G.R y) x := G.gpp f29 (G.c lxe.v0) f28 (G.d cx.c2) (G.d ce.d3)
  have f341 : G.Pos (G.R y) (G.R (G.R a)) x := G.rotP rfl rfl (G.cube x).symm lxy.v2
  have f342 : G.Pos x (G.R y) (G.R (G.R e)) := G.gpq (G.d f340) (G.d f331) f333 (G.d f341) (G.d f230)
  have f343 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R e)) := G.rotP rfl rfl rfl bxey.v1
  have f344 : G.Pos (G.R a) (G.R y) d := G.gpp f29 (G.c lde.v0) f28 (G.d cd.d3) (G.d ce.d3)
  have f345 : G.Pos (G.R y) (G.R (G.R e)) (G.R a) := G.gpq f343 (G.c f344) (G.c f246) (G.c bdey.v2) f154
  have f346 : G.Pos (G.R y) (G.R (G.R e)) b := G.gpp (G.c f342) (G.d f21) f345 (G.d rxy.u1) (G.c f340)
  have f347 : G.Pos (G.R x) (G.R b) (G.R e) := G.rotP rfl rfl rfl rxe.u0
  have f348 : G.Pos (G.R (G.R x)) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl f347
  have f349 : G.Pos (G.R x) (G.R e) (G.R d) := G.rotP rfl rfl rfl bxde.u0
  have f350 : G.Pos (G.R (G.R x)) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl f349
  have f351 : G.Pos b e G.O := G.gpq ce.d1 (G.c nb) (G.c hab.o2) ce.d2 hab.t2
  have f352 : G.Pos e (G.R e) b := G.gpq qey.t2 (G.c f351) (G.c rey.u1) (G.c ne) (G.c qey.o2)
  have f353 : G.Pos (G.R x) (G.R d) (G.R (G.R x)) := G.rotP rfl rfl rfl qxd.t1
  have f354 : G.Pos G.O (G.R x) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl nx
  have f355 : G.Pos G.O (G.R x) (G.R d) := G.rotP G.RO.symm rfl rfl qxd.o1
  have f356 : G.Pos (G.R x) (G.R (G.R x)) d := G.gpq f353 (G.d qxd.o2) (G.c qxd.t2) (G.c f354) (G.c f355)
  have f357 : G.Pos (G.R x) (G.R (G.R x)) e := G.gpq f353 (G.c bxde.v0) (G.c bxde.v1) f356 (G.c qxd.t2)
  have f358 : G.Pos (G.R x) (G.R e) (G.R (G.R x)) := G.gpp f349 f357 (G.c qxe.t2) f353 (G.c bxde.v1)
  have f359 : G.Pos (G.R x) (G.R e) G.O := G.gpp f349 (G.d qxe.o2) (G.c qxe.t2) (G.c f355) (G.c bxde.v1)
  have f360 : G.Pos (G.R e) (G.R (G.R x)) e := G.gpp (G.c f324) (G.d qxe.t2) (G.c f358) (G.d ne) (G.c f359)
  have f361 : G.Pos G.O (G.R y) (G.R d) := G.rotP G.RO.symm rfl rfl qdy.o1
  have f362 : G.Pos b (G.R y) G.O := G.gpq rdy.u1 (G.c nb) f74 (G.c f17) cd.d2
  have f363 : G.Pos (G.R y) (G.R d) b := G.gpp (G.c f361) (G.d rdy.u1) (G.c qdy.t2) (G.c f362) (G.d qdy.o2)
  have f364 : G.Pos (G.R d) b (G.R e) := G.gpp (G.c f75) (G.c f282) (G.c f363) (G.d qde.t2) (G.d qdy.t2)
  have f365 : G.Pos (G.R e) (G.R (G.R x)) b := G.gpp f267 (G.c f352) f360 (G.d f364) f92
  have f366 : G.Pos (G.R b) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl rxd.v1
  have f367 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq (G.d f15) (G.d f159) f162 (G.c f59) (G.d f26)
  have f368 : G.Pos G.O e (G.R b) := G.gpq (G.d f351) f10 nb (G.c f32) hab.o2
  have f369 : G.Pos e (G.R b) x := G.gpp (G.c f368) (G.d rxe.u0) (G.c ce.d2) (G.d qxe.o1) (G.c f351)
  have f370 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f10) (G.c ce.d1) (G.c hab.t2) f32 (G.d hab.o2)
  have f371 : G.Pos a b e := G.gpp cy.c1 f30 (G.c hab.o1) ley.u0 f0
  have f372 : G.Pos a e (G.R (G.R a)) := G.gpq f371 (G.c f116) f125 lxe.u1 (G.d f101)
  have f373 : G.Pos (G.R (G.R a)) (G.R (G.R d)) e := G.gpp f159 (G.c f27) f293 (G.d f372) (G.c f26)
  have f374 : G.Pos (G.R b) (G.R (G.R a)) e := G.gpp f106 (G.c rde.v0) f163 (G.d ce.d2) (G.d cd.d2)
  have f375 : G.Pos e (G.R b) (G.R (G.R d)) := G.gpq (G.d f370) (G.d f373) lde.v2 (G.d f374) (G.d f27)
  have f376 : G.Pos a e (G.R b) := G.gpq f371 (G.d f15) (G.d f14) ce.d3 hab.t1
  have f377 : G.Pos (G.R b) (G.R (G.R d)) x := G.gpp (G.c f367) (G.c f369) (G.c f375) (G.d f57) (G.d f376)
  have f378 : G.Pos (G.R (G.R y)) G.O (G.R b) := G.gpp (G.d f152) (G.d f81) (G.d f83) (G.d f276) (G.d f241)
  have f379 : G.Pos (G.R b) (G.R (G.R y)) b := G.gpp (G.d f378) (G.d hab.t2) f250 (G.d nb) (G.d f10)
  have f380 : G.Pos b (G.R b) x := G.gpq hab.t2 (G.c rxy.u2) (G.d f61) (G.d f379) f253
  have f381 : G.Pos (G.R b) (G.R (G.R d)) b := G.gpp f377 (G.d ce.d2) (G.c f375) (G.c f380) (G.c f369)
  have f382 : G.Pos (G.R (G.R d)) b (G.R (G.R x)) := G.gpq (G.c f161) (G.d f366) f306 (G.c f381) (G.d f367)
  have f383 : G.Pos (G.R e) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl bxde.v1
  have f384 : G.Pos (G.R (G.R x)) (G.R (G.R e)) b := G.gpp f350 (G.c f365) (G.c f322) (G.d f382) (G.c f383)
  have f385 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R b)) := G.gpq (G.c f346) (G.d f348) (G.c f87) (G.d f343) (G.c f384)
  have f386 : G.Pos (G.R (G.R x)) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl f109
  have f387 : G.Pos (G.R b) (G.R (G.R x)) (G.R y) := G.rotP rfl rfl rfl rxy.v0
  have f388 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R x)) := G.rotP rfl rfl rfl f110
  have f389 : G.Pos (G.R (G.R x)) (G.R (G.R b)) (G.R y) := G.gpp f386 (G.c f387) (G.d f388) (G.c f305) (G.c f366)
  have f390 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R e)) := G.gpq f153 (G.c f385) f343 (G.c f149) (G.d f389)
  have f391 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R (G.R z)) := G.gpp (G.c f339) (G.c f144) (G.c f390) f151 (G.c f157)
  exact ⟨(G.d f36), f38, f40, f49, f52, f54, f56, f68, f69, f71, f134, f137, f133, f136, (G.c f158), f167, f186, f193, f197, (G.c f199), (G.c f201), (G.c f203), (G.c f236), (G.c f262), (G.c f266), (G.c f268), (G.c f270), (G.c f272), (G.c f229), (G.c f257), (G.c f279), (G.c f281), (G.c f283), (G.c f312), (G.c f391)⟩

/-- Two-end insertion with one child. Cap families exchanged. Heptagon: a0, b0, x0, d0, e0, z2, y2. -/
theorem sg_no_DsCCD (G : Geo Pt) {a b x y z d e : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nx : G.Pos G.O x (G.R x))
    (ny : G.Pos G.O y (G.R y))
    (nd : G.Pos G.O d (G.R d))
    (ne : G.Pos G.O e (G.R e))
    (hab : Hx G a b)
    (cx : Dcap G a b x)
    (cy : Dcap G a b y)
    (cz : Dcap G a b z)
    (cd : Ccap G a b d)
    (ce : Ccap G a b e)
    (lye : Sup G a e y)
    (rye : Sup G b y e)
    (qye : Hx G e y)
    (byed : Sup G d y e)
    (byex : Sup G x y e)
    (lyd : Sup G a d y)
    (ryd : Sup G b y d)
    (qyd : Hx G d y)
    (bydx : Sup G x y d)
    (lyx : Sup G a x y)
    (ryx : Sup G b y x)
    (qyx : Hx G x y)
    (led : Sup G a d e)
    (red : Sup G e b d)
    (qed : Hx G e d)
    (bedx : Sup G e x d)
    (lex : Sup G a x e)
    (rex : Sup G e b x)
    (qex : Hx G e x)
    (ldx : Sup G a x d)
    (rdx : Sup G d b x)
    (qdx : Hx G d x)
    (lze : Sup G a e z)
    (rze : Sup G b z e)
    (bzed : Sup G d z e)
    (bzex : Sup G x z e)
    (lzd : Sup G a d z)
    (rzd : Sup G b z d)
    (bzdx : Sup G x z d)
    (lzx : Sup G a x z)
    (tyz : Tri G y z) :
    Hept G a b x d e (G.R (G.R z)) (G.R (G.R y)) := by
  have f0 : G.Pos b x G.O := G.gpq cx.d1 (G.c nb) (G.c hab.o2) cx.d2 hab.t2
  have f1 : G.Pos b x a := G.gpq cx.d1 (G.d hab.o1) (G.c hab.t1) f0 (G.c hab.o2)
  have f2 : G.Pos (G.R b) (G.R (G.R a)) (G.R z) := G.rotP rfl rfl rfl cz.d1
  have f3 : G.Pos (G.R (G.R b)) a (G.R (G.R z)) := G.rotP rfl (G.cube a).symm rfl f2
  have f4 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f5 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f4
  have f6 : G.Pos (G.R a) (G.R z) (G.R (G.R a)) := G.rotP rfl rfl rfl cz.d3
  have f7 : G.Pos (G.R (G.R a)) (G.R (G.R z)) a := G.rotP rfl rfl (G.cube a).symm f6
  have f8 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl cx.d3
  have f9 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c cx.d1) (G.d hab.o2) (G.d cx.d3) (G.d hab.t1)
  have f10 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c ldx.v0) f9 (G.d cd.c2) (G.d cx.d3)
  have f11 : G.Pos (G.R a) d b := G.gpq f10 (G.c cx.d1) (G.d hab.o2) (G.c ldx.v0) f9
  have f12 : G.Pos b (G.R a) (G.R x) := G.gpp cy.d1 (G.c rdx.u1) (G.d f11) ryx.u1 ryd.u0
  have f13 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f14 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f15 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f16 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f14 (G.d hab.o2) (G.c hab.t2) (G.c f13) (G.c f15)
  have f17 : G.Pos (G.R a) (G.R (G.R a)) x := G.gpp (G.c f13) (G.c cx.d1) f16 f9 (G.d hab.o2)
  have f18 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f13) (G.d cx.d3) f17 (G.d na) f9
  have f19 : G.Pos (G.R a) (G.R (G.R a)) z := G.gpp f18 (G.c cz.d1) f16 (G.d cz.d3) (G.d hab.t1)
  have f20 : G.Pos (G.R a) (G.R x) z := G.gpp f8 (G.c cz.d1) (G.c f12) f19 f16
  have f21 : G.Pos (G.R a) (G.R x) a := G.gpp f8 (G.d cz.d3) f20 f18 f19
  have f22 : G.Pos b (G.R x) a := G.gpq f12 (G.c cd.c1) (G.c hab.t1) (G.c rdx.u1) (G.d f11)
  have f23 : G.Pos a d (G.R x) := G.gpq cd.c1 (G.d f21) (G.d f22) cd.c2 hab.t1
  have f24 : G.Pos (G.R b) (G.R (G.R a)) (G.R x) := G.rotP rfl rfl rfl cx.d1
  have f25 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f14
  have f26 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f15
  have f27 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f28 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f26) (G.d f14) (G.c f4) (G.d f13) (G.d f27)
  have f29 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f25 (G.d f14) (G.c f4) (G.c f18) f28
  have f30 : G.Pos (G.R (G.R a)) a (G.R x) := G.gpp (G.c f18) (G.c f24) f29 (G.d f8) (G.d f14)
  have f31 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f27) (G.d hab.t2) (G.c f14) (G.d nb) (G.d f15)
  have f32 : G.Pos (G.R a) G.O y := G.gpp (G.d na) (G.c cy.d1) (G.d hab.o2) (G.d cy.d3) (G.d hab.t1)
  have f33 : G.Pos (G.R a) (G.R b) y := G.gpp (G.c f15) (G.c cy.d1) (G.c hab.t2) f32 (G.d hab.o2)
  have f34 : G.Pos (G.R b) (G.R (G.R a)) y := G.gpp f31 (G.c f33) (G.c f14) (G.d cy.d2) (G.d hab.t2)
  have f35 : G.Pos b (G.R a) (G.R e) := G.gpp cy.d1 rex.v0 cx.d1 rye.u1 ryx.u0
  have f36 : G.Pos b (G.R e) (G.R b) := G.gpq f35 cx.d2 hab.t2 rex.v0 cx.d1
  have f37 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.gpp f31 (G.c rye.v1) f34 (G.d f36) (G.d cy.d2)
  have f38 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.c2
  have f39 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f18) (G.c f37) f29 (G.d f38) (G.d f14)
  have f40 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f41 : G.Pos a d G.O := G.gpq cd.c1 (G.c na) (G.c hab.o1) cd.c2 hab.t1
  have f42 : G.Pos a y G.O := G.gpq lyd.u0 (G.c na) f41 cy.d3 cd.c2
  have f43 : G.Pos a b y := G.gpp cd.c1 f42 (G.c hab.o1) lyd.u0 f41
  have f44 : G.Pos b (G.R e) a := G.gpq rye.u1 f40 (G.c f43) f36 cy.d2
  have f45 : G.Pos b (G.R a) (G.R d) := G.gpp cy.d1 rdx.v0 cx.d1 ryd.u1 ryx.u0
  have f46 : G.Pos b (G.R d) (G.R b) := G.gpq f45 cx.d2 hab.t2 rdx.v0 cx.d1
  have f47 : G.Pos b (G.R d) a := G.gpq ryd.u1 f40 (G.c f43) f46 cy.d2
  have f48 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f27
  have f49 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f50 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f48) (G.d f4) (G.c f25) (G.d f49) (G.d f26)
  have f51 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f15) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f52 : G.Pos a y (G.R b) := G.gpq f43 (G.d f51) (G.d f40) cy.d3 hab.t1
  have f53 : G.Pos (G.R b) a (G.R d) := G.gpp (G.c f40) (G.c ryd.v1) (G.d f52) (G.d f46) (G.d cy.d2)
  have f54 : G.Pos a (G.R d) (G.R (G.R b)) := G.gpq (G.d f47) (G.c f50) (G.c f5) (G.c f53) (G.d f40)
  have f55 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.c2
  have f56 : G.Pos d (G.R a) (G.R d) := G.gpp lyd.v0 (G.c nd) (G.d f10) qyd.t1 (G.c qyd.o1)
  have f57 : G.Pos (G.R a) (G.R (G.R a)) y := G.gpp f18 (G.c cy.d1) f16 (G.d cy.d3) (G.d hab.t1)
  have f58 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp f57 f11 f16 (G.c lyd.v0) (G.c cy.d1)
  have f59 : G.Pos (G.R a) (G.R d) a := G.gpp f55 (G.d cd.c2) (G.c f56) f18 f58
  have f60 : G.Pos a e (G.R d) := G.gpq ce.c1 (G.d f59) (G.d f47) ce.c2 hab.t1
  have f61 : G.Pos a y (G.R d) := G.gpq lye.u0 (G.d f59) f60 cy.d3 ce.c2
  have f62 : G.Pos (G.R d) G.O (G.R e) := G.gpp (G.d nd) (G.c byed.v1) (G.d qyd.o2) (G.d qed.t2) (G.d qyd.t1)
  have f63 : G.Pos (G.R e) (G.R d) e := G.gpp (G.d f62) (G.d qex.t1) (G.c bedx.v1) (G.d ne) (G.d qex.o2)
  have f64 : G.Pos (G.R d) a (G.R e) := G.gpp (G.d f60) (G.c byed.v1) (G.d f61) (G.c f63) (G.c byed.v0)
  have f65 : G.Pos a (G.R e) (G.R (G.R b)) := G.gpq (G.d f44) f54 (G.c f5) (G.c f64) (G.d f47)
  have f66 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f44) (G.d f25) (G.c f5) (G.c f39) f65
  have f67 : G.Pos a d (G.R (G.R a)) := G.gpq cd.c1 (G.c f39) f66 led.u1 (G.d f44)
  have f68 : G.Pos a (G.R x) (G.R (G.R z)) := G.gpq f23 (G.d f7) lzd.u2 (G.c f30) f67
  have f69 : G.Pos a y (G.R x) := G.gpq lyd.u0 (G.d f21) f23 cy.d3 cd.c2
  have f70 : G.Pos a y (G.R (G.R z)) := G.gpq lyd.u0 f68 lzd.u2 f69 f23
  have f71 : G.Pos a (G.R a) (G.R (G.R z)) := G.gpq cy.d3 f68 f70 (G.d f21) f69
  have f72 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f13
  have f73 : G.Pos a G.O (G.R (G.R z)) := G.gpq (G.c na) (G.d f7) f71 (G.d f72) (G.d f18)
  have f74 : G.Pos a b (G.R (G.R z)) := G.gpp (G.c hab.o1) (G.c f3) (G.c f5) f73 (G.d f48)
  have f75 : G.Pos (G.R b) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl cy.d1
  have f76 : G.Pos (G.R (G.R b)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f75
  have f77 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl cy.d3
  have f78 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f77
  have f79 : G.Pos a (G.R x) (G.R (G.R y)) := G.gpq f23 (G.d f78) lyd.u2 (G.c f30) f67
  have f80 : G.Pos a y (G.R (G.R y)) := G.gpq lyd.u0 f79 lyd.u2 f69 f23
  have f81 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpq cy.d3 f79 f80 (G.d f21) f69
  have f82 : G.Pos a G.O (G.R (G.R y)) := G.gpq (G.c na) (G.d f78) f81 (G.d f72) (G.d f18)
  have f83 : G.Pos a b (G.R (G.R y)) := G.gpp (G.c hab.o1) (G.c f76) (G.c f5) f82 (G.d f48)
  have f84 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R z)) := G.rotP rfl rfl rfl tyz.t1
  have f85 : G.Pos (G.R a) (G.R y) a := G.gpp f77 (G.d cd.c2) (G.c lyd.v1) f18 f58
  have f86 : G.Pos (G.R (G.R a)) a (G.R y) := G.gpp (G.c f18) (G.c f75) f29 (G.d f77) (G.d f14)
  have f87 : G.Pos a (G.R y) (G.R (G.R y)) := G.gpq (G.d f85) (G.d f78) f81 (G.c f86) (G.d f18)
  have f88 : G.Pos (G.R y) (G.R (G.R y)) (G.R z) := G.rotP rfl rfl rfl tyz.t0
  have f89 : G.Pos (G.R (G.R y)) y (G.R (G.R z)) := G.rotP rfl (G.cube y).symm rfl f88
  have f90 : G.Pos G.O (G.R y) (G.R (G.R y)) := G.rotP G.RO.symm rfl rfl ny
  have f91 : G.Pos b y G.O := G.gpq cy.d1 (G.c nb) (G.c hab.o2) cy.d2 hab.t2
  have f92 : G.Pos y (G.R y) b := G.gpq qyx.t2 (G.c f91) (G.c ryx.u1) (G.c ny) (G.c qyx.o2)
  have f93 : G.Pos y (G.R b) (G.R y) := G.gpp ryx.v1 f92 (G.c cy.d2) qyx.t2 (G.c ryx.u1)
  have f94 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R y)) := G.rotP rfl rfl rfl qyx.t2
  have f95 : G.Pos (G.R b) (G.R y) (G.R (G.R b)) := G.rotP rfl rfl rfl cy.d2
  have f96 : G.Pos (G.R b) (G.R e) (G.R a) := G.gpq (G.d f36) (G.c f33) (G.d hab.t2) (G.c rye.v1) (G.d cy.d2)
  have f97 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c lex.v0) f9 (G.d ce.c2) (G.d cx.d3)
  have f98 : G.Pos (G.R a) e b := G.gpq f97 (G.c cx.d1) (G.d hab.o2) (G.c lex.v0) f9
  have f99 : G.Pos (G.R a) (G.R b) e := G.gpp f51 f98 (G.c hab.t2) (G.d ce.c2) (G.d hab.t1)
  have f100 : G.Pos (G.R a) (G.R e) (G.R y) := G.rotP rfl rfl rfl lye.u0
  have f101 : G.Pos e (G.R a) (G.R e) := G.gpp lye.v0 (G.c ne) (G.d f97) qye.t1 (G.c qye.o1)
  have f102 : G.Pos (G.R a) (G.R b) (G.R y) := G.gpp (G.d f96) (G.c lye.v1) f99 f100 (G.c f101)
  have f103 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f4 (G.d f15) (G.c f14) (G.c f49) (G.c f27)
  have f104 : G.Pos (G.R b) (G.R y) G.O := G.gpp f95 (G.d f15) (G.c f102) (G.c f49) f103
  have f105 : G.Pos (G.R b) (G.R y) (G.R (G.R x)) := G.rotP rfl rfl rfl ryx.u1
  have f106 : G.Pos G.O (G.R y) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl qyx.o2
  have f107 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.gpq f94 (G.c f104) (G.c f105) (G.c f90) (G.c f106)
  have f108 : G.Pos (G.R y) (G.R (G.R y)) y := G.gpp (G.c f90) (G.d f93) f107 (G.d ny) (G.c f104)
  have f109 : G.Pos (G.R (G.R y)) a (G.R (G.R z)) := G.gpp (G.d f80) (G.c f84) (G.d f87) f89 (G.c f108)
  have f110 : G.Pos a (G.R y) (G.R (G.R z)) := G.gpq (G.d f85) (G.d f7) f71 (G.c f86) (G.d f18)
  have f111 : G.Pos (G.R a) (G.R y) b := G.gpq f100 f98 (G.c f35) (G.c lye.v1) (G.c f101)
  have f112 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R z)) := G.rotP rfl rfl rfl lzd.v1
  have f113 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.gpp f31 (G.c ryd.v1) f34 (G.d f46) (G.d cy.d2)
  have f114 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f18) (G.c f113) f29 (G.d f55) (G.d f14)
  have f115 : G.Pos (G.R (G.R a)) (G.R (G.R z)) (G.R a) := G.gpp f7 (G.d f55) (G.c f112) (G.c f18) f114
  have f116 : G.Pos (G.R a) (G.R y) (G.R (G.R z)) := G.gpp f77 (G.c f71) f85 (G.d f115) f18
  have f117 : G.Pos (G.R d) (G.R y) e := G.rotP rfl rfl (G.cube e).symm byed.u2
  have f118 : G.Pos (G.R d) (G.R y) b := G.gpp f117 (G.d ryd.u1) (G.c qyd.t2) (G.d red.u1) (G.c byed.v0)
  have f119 : G.Pos (G.R (G.R a)) G.O (G.R y) := G.gpp (G.d f13) (G.c f75) (G.d f27) (G.d f77) (G.d f14)
  have f120 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R y) := G.gpp (G.c f26) (G.c f75) (G.c f4) f119 (G.d f27)
  have f121 : G.Pos (G.R (G.R b)) a (G.R y) := G.gpp f50 (G.c f120) (G.c f25) (G.d f95) (G.d f4)
  have f122 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f49) (G.d hab.t2) f103 (G.d nb) (G.d f15)
  have f123 : G.Pos (G.R (G.R b)) b (G.R y) := G.gpq f5 (G.d f95) f121 (G.c f122) f50
  have f124 : G.Pos (G.R b) (G.R x) (G.R (G.R b)) := G.rotP rfl rfl rfl cx.d2
  have f125 : G.Pos (G.R b) (G.R x) (G.R a) := G.gpq f24 (G.c f33) (G.c f14) (G.c ryx.v1) f34
  have f126 : G.Pos (G.R b) (G.R x) G.O := G.gpp f124 (G.d f15) f125 (G.c f49) f103
  have f127 : G.Pos (G.R b) (G.R x) b := G.gpp f126 (G.d hab.t2) f125 (G.d nb) (G.d f15)
  have f128 : G.Pos b (G.R b) d := G.gpq hab.t2 (G.c rdx.u1) (G.d f11) (G.d f127) f12
  have f129 : G.Pos b (G.R b) e := G.gpq hab.t2 (G.c red.u0) (G.d f98) f128 (G.d f11)
  have f130 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp hab.t2 ce.c3 (G.d f98) (G.d f122) f129
  have f131 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpq f45 (G.d f122) f130 f46 hab.t2
  have f132 : G.Pos b (G.R y) a := G.gpq (G.d f118) (G.d f5) f47 (G.c f123) f131
  have f133 : G.Pos (G.R y) (G.R (G.R z)) b := G.gpp (G.c f110) (G.c f111) (G.c f116) (G.c f132) (G.c f85)
  have f134 : G.Pos (G.R a) (G.R e) (G.R (G.R z)) := G.rotP rfl rfl rfl lze.u1
  have f135 : G.Pos (G.R a) (G.R (G.R z)) b := G.gpq f134 f98 (G.c f35) (G.c lze.v2) (G.c f101)
  have f136 : G.Pos (G.R b) (G.R y) e := G.rotP rfl rfl (G.cube e).symm rye.u2
  have f137 : G.Pos G.O x (G.R b) := G.gpq (G.d f0) f15 nb (G.c f9) hab.o2
  have f138 : G.Pos x (G.R b) e := G.gpp (G.c f137) (G.d rex.u0) (G.c cx.d2) (G.d qex.o1) (G.c f0)
  have f139 : G.Pos e d (G.R b) := G.gpq bedx.u0 (G.d rye.v0) (G.d f138) (G.d byed.u0) (G.d byex.u0)
  have f140 : G.Pos (G.R b) (G.R y) d := G.gpp f136 (G.c ryd.v0) (G.c f93) (G.d f139) (G.c rye.v0)
  have f141 : G.Pos x (G.R b) d := G.gpp (G.c f137) (G.d rdx.u0) (G.c cx.d2) (G.d qdx.o1) (G.c f0)
  have f142 : G.Pos (G.R b) (G.R y) x := G.gpp f140 (G.c ryx.v0) (G.c f93) (G.c f141) (G.c ryd.v0)
  have f143 : G.Pos a x (G.R b) := G.gpq (G.d f1) (G.d f51) (G.d f40) cx.d3 hab.t1
  have f144 : G.Pos x (G.R y) b := G.gpq (G.d f142) (G.c f1) (G.c cx.d2) (G.c lyx.u1) (G.c f143)
  have f145 : G.Pos b x (G.R (G.R z)) := G.gpq cx.d1 (G.d f133) (G.d f135) (G.d f144) (G.d f111)
  have f146 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R y)) := G.rotP rfl rfl rfl qyd.t2
  have f147 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f57 f98 f16 (G.c lye.v0) (G.c cy.d1)
  have f148 : G.Pos (G.R a) (G.R y) G.O := G.gpp f77 f97 (G.c lye.v1) (G.c f13) f147
  have f149 : G.Pos (G.R y) (G.R (G.R d)) e := G.rotP rfl rfl (G.cube e).symm byed.v2
  have f150 : G.Pos (G.R d) (G.R y) (G.R (G.R d)) := G.rotP rfl rfl rfl qyd.t1
  have f151 : G.Pos y (G.R y) e := G.gpp (G.c ny) (G.c rye.u0) f92 (G.d qye.o1) (G.c f91)
  have f152 : G.Pos (G.R y) (G.R (G.R d)) y := G.gpp f149 (G.d qyd.t2) (G.c f150) (G.c f151) (G.c f117)
  have f153 : G.Pos (G.R x) G.O (G.R e) := G.gpp (G.d nx) (G.c byex.v1) (G.d qyx.o2) (G.d qex.t2) (G.d qyx.t1)
  have f154 : G.Pos (G.R e) (G.R x) e := G.gpp (G.d f153) (G.d qex.t1) (G.c qex.t2) (G.d ne) (G.d qex.o2)
  have f155 : G.Pos (G.R a) (G.R x) d := G.gpp f20 f11 (G.c f12) (G.c lzd.v0) (G.c cz.d1)
  have f156 : G.Pos (G.R a) (G.R x) y := G.gpp f21 (G.c lyd.v0) f155 (G.d cy.d3) (G.d cd.c2)
  have f157 : G.Pos (G.R a) (G.R x) e := G.gpp f20 f98 (G.c f12) (G.c lze.v0) (G.c cz.d1)
  have f158 : G.Pos (G.R x) (G.R e) (G.R a) := G.gpq (G.c f154) (G.c f156) (G.c f157) (G.c byex.v1) (G.c byex.v0)
  have f159 : G.Pos (G.R a) (G.R x) (G.R y) := G.gpp (G.d f158) (G.c lyd.v1) f155 f100 (G.c led.v1)
  have f160 : G.Pos (G.R x) (G.R y) (G.R (G.R d)) := G.rotP rfl rfl rfl bydx.u1
  have f161 : G.Pos (G.R a) (G.R y) y := G.gpp f85 (G.c lyd.v0) (G.c lyd.v1) (G.d cy.d3) (G.d cd.c2)
  have f162 : G.Pos (G.R y) (G.R (G.R d)) (G.R a) := G.gpp f152 (G.d f159) (G.c f160) (G.c f161) (G.d qyx.t2)
  have f163 : G.Pos G.O (G.R y) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl qyd.o2
  have f164 : G.Pos (G.R y) (G.R (G.R y)) (G.R a) := G.gpq f146 (G.c f148) f162 (G.c f90) (G.c f163)
  have f165 : G.Pos (G.R y) (G.R (G.R y)) b := G.gpp (G.c f87) (G.c f111) f164 (G.c f132) (G.c f85)
  have f166 : G.Pos (G.R a) (G.R e) (G.R (G.R y)) := G.rotP rfl rfl rfl lye.u1
  have f167 : G.Pos (G.R a) (G.R (G.R y)) b := G.gpq f166 f98 (G.c f35) (G.c lye.v2) (G.c f101)
  have f168 : G.Pos b x (G.R (G.R y)) := G.gpq cx.d1 (G.d f165) (G.d f167) (G.d f144) (G.d f111)
  have f169 : G.Pos (G.R z) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl rzd.v1
  have f170 : G.Pos (G.R (G.R z)) b d := G.rotP rfl (G.cube b).symm (G.cube d).symm f169
  have f171 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl ryd.v1
  have f172 : G.Pos (G.R (G.R y)) b d := G.rotP rfl (G.cube b).symm (G.cube d).symm f171
  have f173 : G.Pos (G.R z) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rze.v1
  have f174 : G.Pos (G.R (G.R z)) b e := G.rotP rfl (G.cube b).symm (G.cube e).symm f173
  have f175 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rye.v1
  have f176 : G.Pos (G.R (G.R y)) b e := G.rotP rfl (G.cube b).symm (G.cube e).symm f175
  have f177 : G.Pos (G.R a) (G.R x) (G.R (G.R y)) := G.gpp (G.d f158) (G.c lyd.v2) f155 f166 (G.c led.v1)
  have f178 : G.Pos (G.R x) (G.R (G.R y)) y := G.gpp (G.c f79) (G.c f156) (G.c f177) (G.d f69) (G.c f21)
  have f179 : G.Pos y (G.R (G.R y)) b := G.gpq (G.d f178) (G.d f43) (G.c ryx.u1) (G.c f80) (G.c f69)
  have f180 : G.Pos (G.R (G.R y)) b (G.R (G.R z)) := G.gpp (G.c f179) (G.c f84) (G.c f165) f89 (G.c f108)
  have f181 : G.Pos (G.R z) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl bzdx.v1
  have f182 : G.Pos (G.R (G.R z)) x d := G.rotP rfl (G.cube x).symm (G.cube d).symm f181
  have f183 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R d)) := G.rotP rfl rfl rfl bydx.v1
  have f184 : G.Pos (G.R (G.R y)) x d := G.rotP rfl (G.cube x).symm (G.cube d).symm f183
  have f185 : G.Pos (G.R z) (G.R (G.R x)) (G.R (G.R e)) := G.rotP rfl rfl rfl bzex.v1
  have f186 : G.Pos (G.R (G.R z)) x e := G.rotP rfl (G.cube x).symm (G.cube e).symm f185
  have f187 : G.Pos (G.R y) (G.R (G.R x)) (G.R (G.R e)) := G.rotP rfl rfl rfl byex.v1
  have f188 : G.Pos (G.R (G.R y)) x e := G.rotP rfl (G.cube x).symm (G.cube e).symm f187
  have f189 : G.Pos y (G.R (G.R y)) x := G.gpq (G.d f178) (G.d lyx.u0) (G.c qyx.t1) (G.c f80) (G.c f69)
  have f190 : G.Pos (G.R y) (G.R (G.R y)) x := G.gpp (G.c f87) (G.d lyx.v1) f164 (G.d lyx.u1) (G.c f85)
  have f191 : G.Pos (G.R (G.R y)) x (G.R (G.R z)) := G.gpp (G.c f189) (G.c f84) (G.c f190) f89 (G.c f108)
  have f192 : G.Pos (G.R z) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl bzed.v1
  have f193 : G.Pos (G.R (G.R z)) d e := G.rotP rfl (G.cube d).symm (G.cube e).symm f192
  have f194 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl byed.v1
  have f195 : G.Pos (G.R (G.R y)) d e := G.rotP rfl (G.cube d).symm (G.cube e).symm f194
  have f196 : G.Pos (G.R x) (G.R (G.R y)) d := G.gpp (G.c f79) (G.c f155) (G.c f177) (G.d f23) (G.c f21)
  have f197 : G.Pos d y (G.R (G.R y)) := G.gpp (G.d bydx.v0) (G.c lyd.u2) (G.c lyd.u0) (G.d f196) (G.c f23)
  have f198 : G.Pos (G.R y) (G.R (G.R y)) d := G.gpp (G.c f87) (G.d lyd.v1) f164 (G.d lyd.u1) (G.c f85)
  have f199 : G.Pos (G.R (G.R y)) d (G.R (G.R z)) := G.gpp (G.d f197) (G.c f84) (G.c f198) f89 (G.c f108)
  have f200 : G.Pos y (G.R (G.R y)) e := G.gpq (G.d f178) (G.d lye.u0) byex.v0 (G.c f80) (G.c f69)
  have f201 : G.Pos (G.R y) (G.R (G.R y)) e := G.gpp (G.c f87) (G.d lye.v1) f164 (G.d lye.u1) (G.c f85)
  have f202 : G.Pos (G.R (G.R y)) e (G.R (G.R z)) := G.gpp (G.c f200) (G.c f84) (G.c f201) f89 (G.c f108)
  exact ⟨(G.d f1), cd.c1, ce.c1, f74, f83, ldx.u0, lex.u0, lzx.u2, lyx.u2, led.u0, lzd.u2, lyd.u2, lze.u2, lye.u2, (G.c f109), (G.c rdx.u0), (G.c rex.u0), f145, f168, (G.c red.u0), (G.c f170), (G.c f172), (G.c f174), (G.c f176), (G.c f180), (G.c bedx.u0), (G.c f182), (G.c f184), (G.c f186), (G.c f188), (G.c f191), (G.c f193), (G.c f195), (G.c f199), (G.c f202)⟩

end ErdosSzekeres.CapOrbit
