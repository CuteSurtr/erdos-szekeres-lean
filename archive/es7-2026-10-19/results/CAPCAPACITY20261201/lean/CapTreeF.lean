import CapTreeBase

/-!
# Case trees (generated)

The tree was found by a search program; every step below is an explicit term checked by the kernel.
-/

set_option maxRecDepth 4000

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Two hull orbits, three orbits in each cap in hull order CDCDCD, and an orbit containing all eight force a convex heptagon. Case tree with 38 leaves. -/
theorem par33_CDCDCD (G : HullGeo Pt) {a b u v w d e f y : Pt}
    (ma : G.mem a) (mb : G.mem b) (mu : G.mem u) (mv : G.mem v) (mw : G.mem w) (md : G.mem d) (me : G.mem e) (mf : G.mem f) (my : G.mem y)
    (disab : Dis G.toGeo a b) (disau : Dis G.toGeo a u) (disav : Dis G.toGeo a v) (disaw : Dis G.toGeo a w) (disad : Dis G.toGeo a d) (disae : Dis G.toGeo a e) (disaf : Dis G.toGeo a f) (disay : Dis G.toGeo a y) (disbu : Dis G.toGeo b u) (disbv : Dis G.toGeo b v) (disbw : Dis G.toGeo b w) (disbd : Dis G.toGeo b d) (disbf : Dis G.toGeo b f) (disby : Dis G.toGeo b y) (disuv : Dis G.toGeo u v) (disud : Dis G.toGeo u d) (disuy : Dis G.toGeo u y) (disvy : Dis G.toGeo v y) (diswy : Dis G.toGeo w y) (disdy : Dis G.toGeo d y) (disey : Dis G.toGeo e y) (disfy : Dis G.toGeo f y)
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nu : G.Pos G.O u (G.R u))
    (nv : G.Pos G.O v (G.R v))
    (nw : G.Pos G.O w (G.R w))
    (nd : G.Pos G.O d (G.R d))
    (ne : G.Pos G.O e (G.R e))
    (nf : G.Pos G.O f (G.R f))
    (hab : Hx G.toGeo a b)
    (cu : Ccap G.toGeo a b u)
    (cv : Ccap G.toGeo a b v)
    (cw : Ccap G.toGeo a b w)
    (cd : Dcap G.toGeo a b d)
    (ce : Dcap G.toGeo a b e)
    (cf : Dcap G.toGeo a b f)
    (lud : Sup G.toGeo a d u)
    (rud : Sup G.toGeo u b d)
    (qud : Hx G.toGeo u d)
    (budv : Sup G.toGeo u v d)
    (bude : Sup G.toGeo u e d)
    (budw : Sup G.toGeo u w d)
    (budf : Sup G.toGeo u f d)
    (luv : Sup G.toGeo a v u)
    (ruv : Sup G.toGeo u b v)
    (quv : Hx G.toGeo u v)
    (buve : Sup G.toGeo u e v)
    (buvw : Sup G.toGeo u w v)
    (buvf : Sup G.toGeo u f v)
    (lue : Sup G.toGeo a e u)
    (rue : Sup G.toGeo u b e)
    (que : Hx G.toGeo u e)
    (buew : Sup G.toGeo u w e)
    (buef : Sup G.toGeo u f e)
    (luw : Sup G.toGeo a w u)
    (ruw : Sup G.toGeo u b w)
    (quw : Hx G.toGeo u w)
    (buwf : Sup G.toGeo u f w)
    (luf : Sup G.toGeo a f u)
    (ruf : Sup G.toGeo u b f)
    (quf : Hx G.toGeo u f)
    (ldv : Sup G.toGeo a v d)
    (rdv : Sup G.toGeo b d v)
    (qdv : Hx G.toGeo v d)
    (bdve : Sup G.toGeo e d v)
    (bdvw : Sup G.toGeo w d v)
    (bdvf : Sup G.toGeo f d v)
    (lde : Sup G.toGeo a e d)
    (rde : Sup G.toGeo b d e)
    (qde : Hx G.toGeo e d)
    (bdew : Sup G.toGeo w d e)
    (bdef : Sup G.toGeo f d e)
    (ldw : Sup G.toGeo a w d)
    (rdw : Sup G.toGeo b d w)
    (qdw : Hx G.toGeo w d)
    (bdwf : Sup G.toGeo f d w)
    (ldf : Sup G.toGeo a f d)
    (rdf : Sup G.toGeo b d f)
    (qdf : Hx G.toGeo f d)
    (lve : Sup G.toGeo a e v)
    (rve : Sup G.toGeo v b e)
    (qve : Hx G.toGeo v e)
    (bvew : Sup G.toGeo v w e)
    (bvef : Sup G.toGeo v f e)
    (lvw : Sup G.toGeo a w v)
    (rvw : Sup G.toGeo v b w)
    (qvw : Hx G.toGeo v w)
    (bvwf : Sup G.toGeo v f w)
    (lvf : Sup G.toGeo a f v)
    (rvf : Sup G.toGeo v b f)
    (qvf : Hx G.toGeo v f)
    (lew : Sup G.toGeo a w e)
    (rew : Sup G.toGeo b e w)
    (qew : Hx G.toGeo w e)
    (bewf : Sup G.toGeo f e w)
    (lef : Sup G.toGeo a f e)
    (ref : Sup G.toGeo b e f)
    (qef : Hx G.toGeo f e)
    (lwf : Sup G.toGeo a f w)
    (rwf : Sup G.toGeo w b f)
    (qwf : Hx G.toGeo w f)
    (ta : Tri G.toGeo y a)
    (tb : Tri G.toGeo y b)
    (tu : Tri G.toGeo y u)
    (tv : Tri G.toGeo y v)
    (tw : Tri G.toGeo y w)
    (td : Tri G.toGeo y d)
    (te : Tri G.toGeo y e)
    (tf : Tri G.toGeo y f) : False := by
  have f0 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f2 : G.Pos a v G.O := G.gpq cv.c1 (G.c na) (G.c hab.o1) cv.c2 hab.t1
  have f3 : G.Pos a w G.O := G.gpq cw.c1 (G.c na) (G.c hab.o1) cw.c2 hab.t1
  have f4 : G.Pos a d G.O := G.gpq ldv.u0 (G.c na) f2 cd.d3 cv.c2
  have f5 : G.Pos a e G.O := G.gpq lew.u0 (G.c na) f3 ce.d3 cw.c2
  have f6 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f7 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f8 : G.Pos (G.R a) G.O f := G.gpp (G.d na) (G.c cf.d1) (G.d hab.o2) (G.d cf.d3) (G.d hab.t1)
  have f9 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c lud.v0) f6 (G.d cu.c2) (G.d cd.d3)
  have f10 : G.Pos (G.R a) G.O v := G.gpp (G.d na) (G.c lve.v0) f7 (G.d cv.c2) (G.d ce.d3)
  have f11 : G.Pos (G.R a) G.O w := G.gpp (G.d na) (G.c lwf.v0) f8 (G.d cw.c2) (G.d cf.d3)
  have f13 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f14 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f15 : G.Pos b d G.O := G.gpq cd.d1 (G.c nb) (G.c hab.o2) cd.d2 hab.t2
  have f16 : G.Pos b e G.O := G.gpq ce.d1 (G.c nb) (G.c hab.o2) ce.d2 hab.t2
  have f17 : G.Pos b f G.O := G.gpq cf.d1 (G.c nb) (G.c hab.o2) cf.d2 hab.t2
  have f18 : G.Pos G.O (G.R u) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl nu
  have f19 : G.Pos G.O (G.R v) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl nv
  have f20 : G.Pos v (G.R v) a := G.gpq quv.t2 (G.c f2) (G.c luv.u1) (G.c nv) (G.c quv.o2)
  have f21 : G.Pos v (G.R a) (G.R v) := G.gpp luv.v1 (G.c nv) (G.d f10) quv.t2 (G.c quv.o2)
  have f22 : G.Pos v (G.R v) u := G.gpq quv.t2 (G.d quv.o1) (G.c quv.t1) (G.c nv) (G.c quv.o2)
  have f23 : G.Pos G.O (G.R w) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl nw
  have f24 : G.Pos w (G.R w) a := G.gpq quw.t2 (G.c f3) (G.c luw.u1) (G.c nw) (G.c quw.o2)
  have f25 : G.Pos w (G.R w) v := G.gpp (G.c nw) (G.c lvw.u0) f24 (G.d qvw.o1) (G.c f3)
  have f27 : G.Pos w (G.R w) u := G.gpq quw.t2 (G.d quw.o1) (G.c quw.t1) (G.c nw) (G.c quw.o2)
  have f28 : G.Pos (G.R w) G.O (G.R v) := G.gpp (G.d nw) (G.c bdvw.v1) (G.d qdw.o2) (G.d qvw.t2) (G.d qdw.t1)
  have f29 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f30 : G.Pos d (G.R d) a := G.gpq qud.t2 (G.c f4) (G.c lud.u1) (G.c nd) (G.c qud.o2)
  have f31 : G.Pos d (G.R a) (G.R d) := G.gpp lud.v1 (G.c nd) (G.d f6) qud.t2 (G.c qud.o2)
  have f32 : G.Pos d (G.R d) b := G.gpq qdv.t2 (G.c f15) (G.c rdv.u1) (G.c nd) (G.c qdv.o2)
  have f37 : G.Pos d (G.R d) v := G.gpq qdv.t2 (G.d qdv.o1) (G.c qdv.t1) (G.c nd) (G.c qdv.o2)
  have f41 : G.Pos e (G.R a) (G.R e) := G.gpp lue.v1 (G.c ne) (G.d f7) que.t2 (G.c que.o2)
  have f42 : G.Pos e (G.R e) b := G.gpq qew.t2 (G.c f16) (G.c rew.u1) (G.c ne) (G.c qew.o2)
  have f45 : G.Pos e (G.R e) w := G.gpq qew.t2 (G.d qew.o1) (G.c qew.t1) (G.c ne) (G.c qew.o2)
  have f46 : G.Pos (G.R e) G.O (G.R v) := G.gpp (G.d ne) (G.c bdve.v1) (G.d qde.o2) (G.d qve.t2) (G.d qde.t1)
  have f47 : G.Pos G.O (G.R f) (G.R (G.R f)) := G.rotP G.RO.symm rfl rfl nf
  have f51 : G.Pos f (G.R a) (G.R f) := G.gpp luf.v1 (G.c nf) (G.d f8) quf.t2 (G.c quf.o2)
  have f52 : G.Pos f (G.R f) u := G.gpq quf.t2 (G.d quf.o1) (G.c quf.t1) (G.c nf) (G.c quf.o2)
  have f56 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f57 : G.Pos a b d := G.gpp cv.c1 f4 (G.c hab.o1) ldv.u0 f2
  have f58 : G.Pos a b e := G.gpp cw.c1 f5 (G.c hab.o1) lew.u0 f3
  have f59 : G.Pos b f a := G.gpq cf.d1 (G.d hab.o1) (G.c hab.t1) f17 (G.c hab.o2)
  have f60 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f61 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f56) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f62 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f56) (G.c cd.d1) (G.c hab.t2) f6 (G.d hab.o2)
  have f63 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f56) (G.c ce.d1) (G.c hab.t2) f7 (G.d hab.o2)
  have f64 : G.Pos (G.R a) (G.R b) f := G.gpp (G.c f56) (G.c cf.d1) (G.c hab.t2) f8 (G.d hab.o2)
  have f65 : G.Pos (G.R a) u b := G.gpq f9 (G.c cd.d1) (G.d hab.o2) (G.c lud.v0) f6
  have f66 : G.Pos (G.R a) v b := G.gpq f10 (G.c ce.d1) (G.d hab.o2) (G.c lve.v0) f7
  have f67 : G.Pos (G.R a) w b := G.gpq f11 (G.c cf.d1) (G.d hab.o2) (G.c lwf.v0) f8
  have f68 : G.Pos G.O d (G.R b) := G.gpq (G.d f15) f56 nb (G.c f6) hab.o2
  have f69 : G.Pos G.O e (G.R b) := G.gpq (G.d f16) f56 nb (G.c f7) hab.o2
  have f70 : G.Pos G.O f (G.R b) := G.gpq (G.d f17) f56 nb (G.c f8) hab.o2
  have f71 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f72 : G.Pos a u (G.R b) := G.gpq cu.c1 (G.d f61) (G.d f14) cu.c2 hab.t1
  have f73 : G.Pos a v (G.R b) := G.gpq cv.c1 (G.d f61) (G.d f14) cv.c2 hab.t1
  have f74 : G.Pos a w (G.R b) := G.gpq cw.c1 (G.d f61) (G.d f14) cw.c2 hab.t1
  have f75 : G.Pos a d (G.R b) := G.gpq f57 (G.d f61) (G.d f14) cd.d3 hab.t1
  have f76 : G.Pos a e (G.R b) := G.gpq f58 (G.d f61) (G.d f14) ce.d3 hab.t1
  have f77 : G.Pos a f (G.R b) := G.gpq (G.d f59) (G.d f61) (G.d f14) cf.d3 hab.t1
  have f78 : G.Pos (G.R a) (G.R b) u := G.gpp f61 f65 (G.c hab.t2) (G.d cu.c2) (G.d hab.t1)
  have f79 : G.Pos (G.R a) (G.R b) v := G.gpp f61 f66 (G.c hab.t2) (G.d cv.c2) (G.d hab.t1)
  have f80 : G.Pos (G.R a) (G.R b) w := G.gpp f61 f67 (G.c hab.t2) (G.d cw.c2) (G.d hab.t1)
  have f81 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f82 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f71 (G.d hab.o2) (G.c hab.t2) (G.c f0) (G.c f56)
  have f83 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f60) (G.d hab.t2) (G.c f71) (G.d nb) (G.d f56)
  have f84 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f85 : G.Pos b (G.R v) a := G.gpq rdv.u1 (G.c cu.c1) (G.c f57) (G.c ruv.u1) (G.c rud.u0)
  have f86 : G.Pos b (G.R e) a := G.gpq rve.v1 (G.c cu.c1) f85 (G.c rue.u1) (G.c ruv.u1)
  have f87 : G.Pos b (G.R (G.R e)) a := G.gpq rve.v2 (G.c cu.c1) f85 (G.c rue.u2) (G.c ruv.u1)
  have f88 : G.Pos b (G.R f) a := G.gpq rvf.v1 (G.c cu.c1) f85 (G.c ruf.u1) (G.c ruv.u1)
  have f89 : G.Pos b (G.R (G.R f)) a := G.gpq rvf.v2 (G.c cu.c1) f85 (G.c ruf.u2) (G.c ruv.u1)
  have f90 : G.Pos b (G.R (G.R v)) a := G.gpq rdv.u2 (G.c cu.c1) (G.c f57) (G.c ruv.u2) (G.c rud.u0)
  have f91 : G.Pos b (G.R w) a := G.gpq rdw.u1 (G.c cu.c1) (G.c f57) (G.c ruw.u1) (G.c rud.u0)
  have f92 : G.Pos b (G.R (G.R w)) a := G.gpq rdw.u2 (G.c cu.c1) (G.c f57) (G.c ruw.u2) (G.c rud.u0)
  have f93 : G.Pos b (G.R d) a := G.gpq (G.d f32) (G.c cu.c1) (G.c f57) (G.c rud.u1) (G.c rud.u0)
  have f94 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f95 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f96 : G.Pos (G.R a) (G.R b) (G.R v) := G.rotP rfl rfl rfl cv.c1
  have f97 : G.Pos b (G.R v) v := G.gpp rvw.v0 (G.c cv.c1) f85 (G.c rvw.u0) (G.c cw.c1)
  have f98 : G.Pos v (G.R w) a := G.gpm (G.c ldv.u0) rvw.u1 (G.d bdvw.v0) (G.d cv.c1) (G.d rdv.u0)
  have f99 : G.Pos v e (G.R w) := G.gpm rvw.u1 (G.d lve.u0) rve.u0 f98 (G.d cv.c1)
  have f100 : G.Pos v (G.R e) a := G.gpm (G.c ldv.u0) rve.u1 (G.d bdve.v0) (G.d cv.c1) (G.d rdv.u0)
  have f101 : G.Pos v (G.R f) a := G.gpm (G.c ldv.u0) rvf.u1 (G.d bdvf.v0) (G.d cv.c1) (G.d rdv.u0)
  have f102 : G.Pos v e (G.R f) := G.gpm rvf.u1 (G.d lve.u0) rve.u0 f101 (G.d cv.c1)
  have f103 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f104 : G.Pos v (G.R a) (G.R w) := G.gpp ldv.v0 f98 (G.c cv.c2) (G.d bdvw.v0) (G.c ldv.u0)
  have f105 : G.Pos v (G.R a) (G.R e) := G.gpp ldv.v0 f100 (G.c cv.c2) (G.d bdve.v0) (G.c ldv.u0)
  have f106 : G.Pos v (G.R a) (G.R f) := G.gpp ldv.v0 f101 (G.c cv.c2) (G.d bdvf.v0) (G.c ldv.u0)
  have f107 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f108 : G.Pos (G.R a) (G.R b) (G.R w) := G.rotP rfl rfl rfl cw.c1
  have f109 : G.Pos a w (G.R f) := G.gpq cw.c1 (G.d f101) (G.d f88) lvw.u0 cv.c1
  have f110 : G.Pos b (G.R w) w := G.gpp rwf.v0 (G.c cw.c1) f91 (G.c rwf.u0) f59
  have f111 : G.Pos w (G.R f) u := G.gpn (G.d ruw.u0) (G.c f109) (G.c luw.u0) rwf.u1 (G.d cw.c1)
  have f112 : G.Pos w (G.R f) v := G.gpn (G.d rvw.u0) (G.c f109) (G.c lvw.u0) rwf.u1 (G.d cw.c1)
  have f113 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f115 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f116 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f117 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f0) (G.c cd.d1) f82 f6 (G.d hab.o2)
  have f118 : G.Pos (G.R a) (G.R u) b := G.gpq f84 (G.c cd.d1) (G.c hab.t2) (G.c lud.v1) f62
  have f119 : G.Pos b (G.R u) a := G.gpq (G.d f118) (G.c f57) (G.c hab.t1) rud.v0 cd.d1
  have f120 : G.Pos b (G.R a) (G.R v) := G.gpp cd.d1 f85 (G.c hab.t1) rdv.u1 (G.c f57)
  have f121 : G.Pos b (G.R a) (G.R (G.R v)) := G.gpp cd.d1 f90 (G.c hab.t1) rdv.u2 (G.c f57)
  have f122 : G.Pos b (G.R a) (G.R w) := G.gpp cd.d1 f91 (G.c hab.t1) rdw.u1 (G.c f57)
  have f123 : G.Pos b (G.R a) (G.R (G.R w)) := G.gpp cd.d1 f92 (G.c hab.t1) rdw.u2 (G.c f57)
  have f124 : G.Pos b (G.R a) (G.R d) := G.gpp cd.d1 f93 (G.c hab.t1) (G.d f32) (G.c f57)
  have f125 : G.Pos b (G.R a) (G.R e) := G.gpp cd.d1 f86 (G.c hab.t1) rde.u1 (G.c f57)
  have f126 : G.Pos b (G.R a) (G.R (G.R e)) := G.gpp cd.d1 f87 (G.c hab.t1) rde.u2 (G.c f57)
  have f127 : G.Pos b (G.R a) (G.R f) := G.gpp cd.d1 f88 (G.c hab.t1) rdf.u1 (G.c f57)
  have f128 : G.Pos b (G.R a) (G.R (G.R f)) := G.gpp cd.d1 f89 (G.c hab.t1) rdf.u2 (G.c f57)
  have f129 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f83) (G.d f82) cd.d2 hab.t2
  have f130 : G.Pos b (G.R u) (G.R (G.R a)) := G.gpq (G.d f118) f129 (G.d f82) rud.v0 cd.d1
  have f131 : G.Pos b (G.R u) u := G.gpq (G.d f118) (G.c rud.u0) (G.d f65) rud.v0 cd.d1
  have f133 : G.Pos d (G.R u) (G.R (G.R a)) := G.gpm (G.d f117) (G.d rud.v0) lud.v1 (G.c f129) (G.d cd.d1)
  have f134 : G.Pos d (G.R (G.R a)) v := G.gpn (G.d ldv.v0) (G.c f129) (G.c rdv.u0) (G.d f117) (G.d cd.d1)
  have f135 : G.Pos d (G.R (G.R a)) w := G.gpn (G.d ldw.v0) (G.c f129) (G.c rdw.u0) (G.d f117) (G.d cd.d1)
  have f136 : G.Pos d (G.R (G.R a)) e := G.gpn (G.d lde.v0) (G.c f129) (G.c rde.u0) (G.d f117) (G.d cd.d1)
  have f137 : G.Pos d (G.R (G.R a)) f := G.gpn (G.d ldf.v0) (G.c f129) (G.c rdf.u0) (G.d f117) (G.d cd.d1)
  have f138 : G.Pos d (G.R u) (G.R b) := G.gpm (G.d f62) (G.d rud.v0) lud.v1 (G.c cd.d2) (G.d cd.d1)
  have f139 : G.Pos d (G.R a) (G.R v) := G.gpn (G.c rdv.u1) f31 qdv.t2 (G.d cd.d1) f32
  have f140 : G.Pos d (G.R a) (G.R e) := G.gpn (G.c rde.u1) f139 bdve.v1 (G.d cd.d1) (G.c rdv.u1)
  have f141 : G.Pos d (G.R a) (G.R f) := G.gpn (G.c rdf.u1) f139 bdvf.v1 (G.d cd.d1) (G.c rdv.u1)
  have f142 : G.Pos d (G.R a) (G.R w) := G.gpn (G.c rdw.u1) f31 qdw.t2 (G.d cd.d1) f32
  have f143 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f144 : G.Pos b (G.R v) (G.R (G.R a)) := G.gpq rdv.u1 (G.d f83) f129 (G.c f107) cd.d2
  have f145 : G.Pos b (G.R w) (G.R (G.R a)) := G.gpq rdw.u1 (G.d f83) f129 (G.c f115) cd.d2
  have f146 : G.Pos b e (G.R (G.R a)) := G.gpq rde.u0 (G.d f83) f129 ce.d2 cd.d2
  have f147 : G.Pos b f (G.R (G.R a)) := G.gpq rdf.u0 (G.d f83) f129 cf.d2 cd.d2
  have f148 : G.Pos b (G.R v) G.O := G.gpq rdv.u1 (G.c nb) f15 (G.c f107) cd.d2
  have f149 : G.Pos b (G.R w) G.O := G.gpq rdw.u1 (G.c nb) f15 (G.c f115) cd.d2
  have f150 : G.Pos (G.R b) a (G.R v) := G.gpp (G.c f14) (G.c rdv.v1) (G.d f75) f107 (G.d cd.d2)
  have f151 : G.Pos (G.R b) a (G.R w) := G.gpp (G.c f14) (G.c rdw.v1) (G.d f75) f115 (G.d cd.d2)
  have f152 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f83 (G.c f62) (G.c f71) (G.d cd.d2) (G.d hab.t2)
  have f153 : G.Pos (G.R b) (G.R (G.R a)) (G.R v) := G.gpp f83 (G.c rdv.v1) f152 f107 (G.d cd.d2)
  have f154 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.gpp f83 (G.c rdw.v1) f152 f115 (G.d cd.d2)
  have f155 : G.Pos (G.R b) (G.R (G.R a)) e := G.gpp f83 (G.c rde.v0) f152 (G.d ce.d2) (G.d cd.d2)
  have f157 : G.Pos (G.R b) (G.R v) (G.R u) := G.gpq f107 (G.d f138) f95 (G.c rdv.v1) (G.d cd.d2)
  have f159 : G.Pos (G.R b) e (G.R u) := G.gpq (G.d ce.d2) (G.d f138) f95 (G.c rde.v0) (G.d cd.d2)
  have f160 : G.Pos (G.R b) f (G.R u) := G.gpq (G.d cf.d2) (G.d f138) f95 (G.c rdf.v0) (G.d cd.d2)
  have f161 : G.Pos (G.R b) G.O (G.R v) := G.gpp (G.d nb) (G.c rdv.v1) (G.d f68) f107 (G.d cd.d2)
  have f163 : G.Pos d (G.R b) u := G.gpp (G.c f68) (G.d rud.u0) (G.c cd.d2) (G.d qud.o1) (G.c f15)
  have f164 : G.Pos d (G.R b) (G.R d) := G.gpp rdv.v1 f32 (G.c cd.d2) qdv.t2 (G.c rdv.u1)
  have f165 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f166 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f0) (G.d cd.d3) f117 (G.d na) f6
  have f167 : G.Pos d (G.R v) a := G.gpq f139 f30 (G.c cd.d3) qdv.t2 f31
  have f168 : G.Pos d (G.R e) a := G.gpq f140 f167 (G.c cd.d3) bdve.v1 f139
  have f169 : G.Pos d (G.R f) a := G.gpq f141 f167 (G.c cd.d3) bdvf.v1 f139
  have f170 : G.Pos d (G.R w) a := G.gpq f142 f30 (G.c cd.d3) qdw.t2 f31
  have f171 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f172 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f166 (G.c ce.d1) f82 (G.d ce.d3) (G.d hab.t1)
  have f173 : G.Pos (G.R a) (G.R (G.R a)) w := G.gpp f172 f67 f82 (G.c lew.v0) (G.c ce.d1)
  have f174 : G.Pos (G.R a) (G.R w) e := G.gpp f113 (G.c ce.d1) (G.c f122) f172 f82
  have f175 : G.Pos (G.R a) (G.R (G.R a)) f := G.gpp f172 (G.c cf.d1) f82 (G.c lef.v0) (G.c ce.d1)
  have f176 : G.Pos (G.R a) (G.R f) e := G.gpp (G.c f106) (G.c ce.d1) (G.c f127) (G.c lve.v0) f66
  have f177 : G.Pos e (G.R u) (G.R (G.R a)) := G.gpm (G.d f172) (G.d rue.v0) lue.v1 (G.c f146) (G.d ce.d1)
  have f180 : G.Pos e (G.R (G.R a)) f := G.gpn (G.d lef.v0) (G.c f146) (G.c ref.u0) (G.d f172) (G.d ce.d1)
  have f181 : G.Pos e (G.R v) (G.R b) := G.gpm (G.d f63) (G.d rve.v0) lve.v1 (G.c ce.d2) (G.d ce.d1)
  have f182 : G.Pos e (G.R u) (G.R w) := G.gpm (G.d f174) (G.d rue.v0) lue.v1 (G.c rew.u1) (G.d ce.d1)
  have f184 : G.Pos e (G.R v) (G.R w) := G.gpm (G.d f174) (G.d rve.v0) lve.v1 (G.c rew.u1) (G.d ce.d1)
  have f185 : G.Pos e (G.R v) (G.R f) := G.gpm (G.d f176) (G.d rve.v0) lve.v1 (G.c ref.u1) (G.d ce.d1)
  have f186 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f187 : G.Pos (G.R b) (G.R w) (G.R v) := G.gpq f115 (G.d f181) f107 (G.c rew.v1) (G.d ce.d2)
  have f188 : G.Pos (G.R b) f (G.R v) := G.gpq (G.d cf.d2) (G.d f181) f107 (G.c ref.v0) (G.d ce.d2)
  have f189 : G.Pos e (G.R b) u := G.gpp (G.c f69) (G.d rue.u0) (G.c ce.d2) (G.d que.o1) (G.c f16)
  have f191 : G.Pos e (G.R b) (G.R e) := G.gpp rew.v1 f42 (G.c ce.d2) qew.t2 (G.c rew.u1)
  have f192 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f193 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp f166 (G.c lue.v0) f172 (G.d cu.c2) (G.d ce.d3)
  have f194 : G.Pos (G.R a) (G.R u) a := G.gpp f94 (G.d ce.d3) (G.c lue.v1) f166 f172
  have f195 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp f166 (G.c lve.v0) f172 (G.d cv.c2) (G.d ce.d3)
  have f196 : G.Pos (G.R a) (G.R v) a := G.gpp f103 (G.d ce.d3) (G.c lve.v1) f166 f172
  have f197 : G.Pos (G.R a) (G.R w) a := G.gpp f113 (G.d ce.d3) f174 f166 f172
  have f198 : G.Pos (G.R a) (G.R d) a := G.gpp f165 (G.d ce.d3) (G.c lde.v1) f166 f172
  have f199 : G.Pos (G.R a) (G.R e) a := G.gpp f192 (G.d ce.d3) (G.c f41) f166 f172
  have f200 : G.Pos (G.R a) (G.R u) u := G.gpp f194 (G.c lue.v0) (G.c lue.v1) (G.d cu.c2) (G.d ce.d3)
  have f203 : G.Pos (G.R a) (G.R d) u := G.gpp f198 (G.c lue.v0) (G.c lde.v1) (G.d cu.c2) (G.d ce.d3)
  have f204 : G.Pos (G.R a) (G.R e) u := G.gpp f199 (G.c lue.v0) (G.c f41) (G.d cu.c2) (G.d ce.d3)
  have f205 : G.Pos e (G.R w) a := G.gpq (G.d f174) (G.c lve.u0) (G.c ce.d3) (G.c f99) lve.v0
  have f206 : G.Pos e (G.R f) a := G.gpq (G.d f176) (G.c lve.u0) (G.c ce.d3) (G.c f102) lve.v0
  have f207 : G.Pos (G.R b) (G.R (G.R a)) (G.R f) := G.rotP rfl rfl rfl cf.d1
  have f208 : G.Pos f (G.R u) (G.R (G.R a)) := G.gpm (G.d f175) (G.d ruf.v0) luf.v1 (G.c f147) (G.d cf.d1)
  have f212 : G.Pos (G.R b) (G.R f) (G.R (G.R b)) := G.rotP rfl rfl rfl cf.d2
  have f213 : G.Pos f (G.R b) u := G.gpp (G.c f70) (G.d ruf.u0) (G.c cf.d2) (G.d quf.o1) (G.c f17)
  have f214 : G.Pos f (G.R b) v := G.gpp (G.c f70) (G.d rvf.u0) (G.c cf.d2) (G.d qvf.o1) (G.c f17)
  have f215 : G.Pos f (G.R b) w := G.gpp (G.c f70) (G.d rwf.u0) (G.c cf.d2) (G.d qwf.o1) (G.c f17)
  have f216 : G.Pos (G.R a) (G.R f) (G.R (G.R a)) := G.rotP rfl rfl rfl cf.d3
  have f217 : G.Pos a u (G.R u) := G.gpq luf.u0 (G.d f194) luf.u1 cu.c2 cf.d3
  have f218 : G.Pos a u (G.R v) := G.gpq luf.u0 (G.d f196) lvf.u1 cu.c2 cf.d3
  have f219 : G.Pos a u (G.R w) := G.gpq luf.u0 (G.d f197) lwf.u1 cu.c2 cf.d3
  have f220 : G.Pos a u (G.R d) := G.gpq luf.u0 (G.d f198) ldf.u1 cu.c2 cf.d3
  have f221 : G.Pos a u (G.R e) := G.gpq luf.u0 (G.d f199) lef.u1 cu.c2 cf.d3
  have f222 : G.Pos (G.R a) (G.R f) a := G.gpp f216 (G.d cf.d3) (G.c f51) f166 f175
  have f223 : G.Pos (G.R a) (G.R f) u := G.gpp f222 (G.c luf.v0) (G.c f51) (G.d cu.c2) (G.d cf.d3)
  have f224 : G.Pos (G.R a) (G.R d) (G.R u) := G.rotP rfl rfl rfl lud.u0
  have f225 : G.Pos a u (G.R f) := G.gpq lud.u0 (G.d f222) (G.d f169) cu.c2 cd.d3
  have f226 : G.Pos u d (G.R v) := G.gpm ruv.u1 (G.d lud.u0) rud.u0 (G.c f218) (G.d cu.c1)
  have f227 : G.Pos u d (G.R w) := G.gpm ruw.u1 (G.d lud.u0) rud.u0 (G.c f219) (G.d cu.c1)
  have f228 : G.Pos u d (G.R e) := G.gpm rue.u1 (G.d lud.u0) rud.u0 (G.c f221) (G.d cu.c1)
  have f229 : G.Pos u d (G.R f) := G.gpm ruf.u1 (G.d lud.u0) rud.u0 (G.c f225) (G.d cu.c1)
  have f230 : G.Pos (G.R d) (G.R (G.R a)) (G.R u) := G.rotP rfl rfl rfl lud.v0
  have f231 : G.Pos (G.R a) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl lud.u1
  have f232 : G.Pos (G.R u) (G.R b) a := G.gpn (G.c f194) (G.c f138) (G.d lud.u1) (G.d f84) (G.d lud.v1)
  have f233 : G.Pos (G.R u) (G.R d) a := G.gpn (G.c f194) (G.c qud.t2) (G.d lud.u1) (G.d f224) (G.d lud.v1)
  have f234 : G.Pos (G.R u) (G.R b) u := G.gpp f232 (G.d qud.t1) (G.c f138) (G.d f217) (G.d lud.u1)
  have f235 : G.Pos (G.R u) (G.R d) u := G.gpp f233 (G.d qud.t1) (G.c qud.t2) (G.d f217) (G.d lud.u1)
  have f236 : G.Pos d (G.R u) (G.R v) := G.gpn (G.c rdv.u1) (G.c lud.u1) f167 (G.d rud.v0) (G.d f57)
  have f237 : G.Pos d (G.R u) (G.R w) := G.gpn (G.c rdw.u1) (G.c lud.u1) f170 (G.d rud.v0) (G.d f57)
  have f238 : G.Pos d (G.R u) (G.R e) := G.gpn (G.c rde.u1) (G.c lud.u1) f168 (G.d rud.v0) (G.d f57)
  have f239 : G.Pos d (G.R u) (G.R f) := G.gpn (G.c rdf.u1) (G.c lud.u1) f169 (G.d rud.v0) (G.d f57)
  have f240 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl lud.v1
  have f241 : G.Pos (G.R a) (G.R u) G.O := G.gpp f94 f6 (G.c lud.v1) (G.c f0) f117
  have f242 : G.Pos (G.R a) (G.R d) G.O := G.gpp f224 f6 (G.c f31) f241 (G.c lud.v1)
  have f243 : G.Pos (G.R u) (G.R b) (G.R (G.R a)) := G.gpn (G.c f94) (G.c f138) (G.c f133) (G.d f84) (G.d lud.v1)
  have f244 : G.Pos (G.R u) (G.R (G.R a)) v := G.gpp (G.c f133) (G.d luv.v1) (G.c f94) (G.c budv.v0) (G.d lud.v1)
  have f245 : G.Pos (G.R u) (G.R (G.R a)) w := G.gpp (G.c f133) (G.d luw.v1) (G.c f94) (G.c budw.v0) (G.d lud.v1)
  have f246 : G.Pos (G.R u) (G.R b) G.O := G.gpn (G.c f241) (G.c f138) (G.d qud.o2) (G.d f84) (G.d lud.v1)
  have f247 : G.Pos (G.R u) (G.R d) G.O := G.gpn (G.c f241) (G.c qud.t2) (G.d qud.o2) (G.d f224) (G.d lud.v1)
  have f248 : G.Pos (G.R d) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm lud.v2
  have f249 : G.Pos (G.R a) (G.R (G.R u)) b := G.gpq f231 (G.c cd.d1) (G.c f124) (G.c lud.v2) (G.c f31)
  have f250 : G.Pos (G.R u) (G.R b) (G.R d) := G.rotP rfl rfl rfl rud.u0
  have f251 : G.Pos u v (G.R w) := G.gpq ruv.u0 f227 ruw.u1 budv.u0 rud.u0
  have f252 : G.Pos u v (G.R e) := G.gpq ruv.u0 f228 rue.u1 budv.u0 rud.u0
  have f253 : G.Pos u v (G.R f) := G.gpq ruv.u0 f229 ruf.u1 budv.u0 rud.u0
  have f256 : G.Pos (G.R b) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl rud.v0
  have f257 : G.Pos (G.R u) (G.R b) v := G.gpp (G.c f138) (G.c ruv.v0) (G.d f95) (G.c budv.v0) (G.c rud.v0)
  have f258 : G.Pos (G.R u) (G.R b) w := G.gpp (G.c f138) (G.c ruw.v0) (G.d f95) (G.c budw.v0) (G.c rud.v0)
  have f259 : G.Pos (G.R u) (G.R w) v := G.gpp (G.c f237) (G.c ruv.v0) (G.c ruw.v1) (G.c budv.v0) (G.c rud.v0)
  have f260 : G.Pos (G.R u) (G.R e) v := G.gpp (G.c f238) (G.c ruv.v0) (G.c rue.v1) (G.c budv.v0) (G.c rud.v0)
  have f264 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpp f248 (G.d f124) (G.c f165) (G.d rud.u1) (G.c f203)
  have f265 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl rud.v1
  have f266 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpp f264 (G.d qud.t2) f230 (G.c f32) (G.d rud.v1)
  have f267 : G.Pos b (G.R (G.R d)) a := G.gpq rud.v2 (G.c cu.c1) f119 (G.c rud.u2) f131
  have f268 : G.Pos b (G.R a) (G.R (G.R d)) := G.gpp (G.d f118) (G.c rud.u2) (G.d f65) rud.v2 f131
  have f269 : G.Pos (G.R b) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm rud.v2
  have f270 : G.Pos G.O (G.R d) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qud.o2
  have f271 : G.Pos (G.R u) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl qud.t1
  have f272 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl qud.t2
  have f273 : G.Pos (G.R u) (G.R (G.R u)) d := G.gpq f271 (G.d qud.o2) (G.c qud.t2) (G.c f18) f247
  have f274 : G.Pos d (G.R v) (G.R (G.R a)) := G.gpq f236 (G.d f266) f133 qdv.t2 qud.t2
  have f275 : G.Pos d (G.R w) (G.R (G.R a)) := G.gpq f237 (G.d f266) f133 qdw.t2 qud.t2
  have f276 : G.Pos d (G.R e) (G.R (G.R a)) := G.gpq f238 (G.d f266) f133 qde.t2 qud.t2
  have f277 : G.Pos d (G.R f) (G.R (G.R a)) := G.gpq f239 (G.d f266) f133 qdf.t2 qud.t2
  have f278 : G.Pos (G.R d) (G.R (G.R u)) d := G.gpn (G.d f164) (G.c f271) (G.d qud.t2) (G.d f256) (G.d f250)
  have f279 : G.Pos (G.R u) (G.R v) (G.R d) := G.rotP rfl rfl rfl budv.u0
  have f280 : G.Pos u v (G.R b) := G.gpq buve.u0 (G.d f163) (G.d f189) budv.u0 bude.u0
  have f281 : G.Pos (G.R v) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl budv.v0
  have f282 : G.Pos (G.R u) (G.R (G.R u)) v := G.gpq f271 (G.c budv.v0) (G.c budv.v1) f273 (G.c qud.t2)
  have f283 : G.Pos d (G.R (G.R u)) v := G.gpm rdv.v0 (G.d f273) (G.d f269) (G.d budv.v0) f138
  have f284 : G.Pos (G.R u) (G.R v) (G.R (G.R d)) := G.rotP rfl rfl rfl budv.u1
  have f286 : G.Pos (G.R v) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl budv.v1
  have f287 : G.Pos (G.R u) (G.R v) a := G.gpp f279 (G.d luv.u1) (G.c quv.t2) f233 (G.c budv.v1)
  have f288 : G.Pos (G.R u) (G.R a) (G.R v) := G.gpn (G.c quv.t2) (G.d f224) f279 (G.d luv.v1) (G.c budv.v1)
  have f289 : G.Pos (G.R u) (G.R v) (G.R (G.R a)) := G.gpp f279 f244 (G.c quv.t2) (G.d f230) (G.c budv.v1)
  have f292 : G.Pos (G.R u) (G.R v) u := G.gpp f279 (G.d quv.t1) (G.c quv.t2) f235 (G.c budv.v1)
  have f293 : G.Pos (G.R u) (G.R v) (G.R (G.R u)) := G.gpp f279 f282 (G.c quv.t2) f271 (G.c budv.v1)
  have f294 : G.Pos (G.R u) (G.R (G.R u)) w := G.gpq f271 (G.c buvw.v0) (G.c budw.v1) f282 (G.c budv.v1)
  have f295 : G.Pos (G.R u) (G.R (G.R u)) e := G.gpq f271 (G.c buve.v0) (G.c bude.v1) f282 (G.c budv.v1)
  have f298 : G.Pos (G.R v) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm budv.v2
  have f299 : G.Pos (G.R u) (G.R e) (G.R d) := G.rotP rfl rfl rfl bude.u0
  have f300 : G.Pos (G.R e) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl bude.v0
  have f301 : G.Pos d (G.R (G.R u)) e := G.gpm rde.v0 (G.d f273) (G.d f269) (G.d bude.v0) f138
  have f304 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl bude.v1
  have f309 : G.Pos (G.R u) (G.R e) (G.R (G.R u)) := G.gpp f299 f295 (G.c que.t2) f271 (G.c bude.v1)
  have f311 : G.Pos (G.R e) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm bude.v2
  have f312 : G.Pos (G.R u) (G.R w) (G.R d) := G.rotP rfl rfl rfl budw.u0
  have f313 : G.Pos u w (G.R b) := G.gpq buwf.u0 (G.d f163) (G.d f213) budw.u0 budf.u0
  have f314 : G.Pos (G.R w) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl budw.v0
  have f315 : G.Pos d (G.R (G.R u)) w := G.gpm rdw.v0 (G.d f273) (G.d f269) (G.d budw.v0) f138
  have f318 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl budw.v1
  have f319 : G.Pos (G.R u) (G.R w) a := G.gpp f312 (G.d luw.u1) (G.c quw.t2) f233 (G.c budw.v1)
  have f320 : G.Pos (G.R u) (G.R a) (G.R w) := G.gpn (G.c quw.t2) (G.d f224) f312 (G.d luw.v1) (G.c budw.v1)
  have f323 : G.Pos (G.R u) (G.R w) (G.R (G.R u)) := G.gpp f312 f294 (G.c quw.t2) f271 (G.c budw.v1)
  have f325 : G.Pos (G.R w) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm budw.v2
  have f326 : G.Pos (G.R u) (G.R f) (G.R d) := G.rotP rfl rfl rfl budf.u0
  have f327 : G.Pos (G.R f) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl budf.v0
  have f329 : G.Pos (G.R u) (G.R f) (G.R (G.R d)) := G.rotP rfl rfl rfl budf.u1
  have f331 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl budf.v1
  have f333 : G.Pos (G.R u) (G.R a) (G.R f) := G.gpn (G.c quf.t2) (G.d f224) f326 (G.d luf.v1) (G.c budf.v1)
  have f335 : G.Pos (G.R u) (G.R f) u := G.gpp f326 (G.d quf.t1) (G.c quf.t2) f235 (G.c budf.v1)
  have f338 : G.Pos (G.R f) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm budf.v2
  have f339 : G.Pos (G.R a) (G.R v) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.u1
  have f340 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.v1
  have f344 : G.Pos (G.R a) (G.R f) G.O := G.gpp (G.c f333) f10 (G.c f106) f241 (G.c luv.v1)
  have f345 : G.Pos (G.R v) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luv.v2
  have f346 : G.Pos (G.R a) (G.R b) (G.R (G.R u)) := G.gpp f96 (G.c luv.v2) f79 f339 (G.c f21)
  have f349 : G.Pos (G.R v) (G.R b) u := G.gpp (G.d f150) (G.d ruv.u1) (G.d f107) (G.d f218) (G.c f85)
  have f350 : G.Pos (G.R v) (G.R (G.R a)) v := G.gpp f345 (G.c f97) (G.c f144) (G.c f22) (G.d ruv.u1)
  have f352 : G.Pos (G.R v) (G.R b) v := G.gpp f349 (G.c f97) (G.d f107) (G.c f22) (G.d ruv.u1)
  have f353 : G.Pos (G.R v) (G.R b) w := G.gpp f349 (G.c rvw.v0) (G.d f107) (G.d buvw.u1) (G.d ruv.u1)
  have f356 : G.Pos (G.R v) (G.R f) u := G.gpn (G.d f226) (G.c rvf.v1) (G.d ruv.u1) (G.d bdvf.v1) (G.d rdv.u1)
  have f357 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.v1
  have f358 : G.Pos (G.R v) (G.R u) (G.R w) := G.gpm (G.d bdvw.v1) (G.d ruv.v1) (G.d f236) (G.c rvw.v1) (G.d rdv.u1)
  have f359 : G.Pos (G.R v) (G.R u) (G.R e) := G.gpm (G.d bdve.v1) (G.d ruv.v1) (G.d f236) (G.c rve.v1) (G.d rdv.u1)
  have f360 : G.Pos (G.R v) (G.R u) (G.R f) := G.gpm (G.d bdvf.v1) (G.d ruv.v1) (G.d f236) (G.c rvf.v1) (G.d rdv.u1)
  have f361 : G.Pos (G.R b) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm ruv.v2
  have f362 : G.Pos G.O (G.R v) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quv.o2
  have f363 : G.Pos (G.R u) (G.R (G.R u)) u := G.gpp (G.c f18) (G.d quv.t1) f282 (G.d nu) (G.d quv.o2)
  have f364 : G.Pos (G.R v) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl quv.t2
  have f365 : G.Pos v (G.R v) (G.R (G.R u)) := G.gpq quv.t2 (G.d f361) (G.d f282) (G.d f352) (G.d f257)
  have f366 : G.Pos (G.R v) (G.R (G.R u)) b := G.gpp (G.c f365) (G.d ruv.v1) (G.c f293) (G.c f97) (G.d quv.t2)
  have f370 : G.Pos (G.R v) (G.R (G.R u)) w := G.gpp (G.c f365) (G.d buvw.v1) (G.c f293) (G.d qvw.t1) (G.d quv.t2)
  have f372 : G.Pos (G.R v) (G.R (G.R u)) e := G.gpp (G.c f365) (G.d buve.v1) (G.c f293) (G.d qve.t1) (G.d quv.t2)
  have f377 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buve.v1
  have f381 : G.Pos (G.R v) (G.R a) (G.R w) := G.gpm f358 (G.d lve.v1) (G.d f288) (G.c f184) (G.d buve.v1)
  have f382 : G.Pos (G.R v) (G.R a) (G.R e) := G.gpm f359 (G.d lve.v1) (G.d f288) (G.c qve.t2) (G.d buve.v1)
  have f383 : G.Pos (G.R v) (G.R a) (G.R f) := G.gpm f360 (G.d lve.v1) (G.d f288) (G.c f185) (G.d buve.v1)
  have f387 : G.Pos (G.R e) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buve.v2
  have f388 : G.Pos v w (G.R b) := G.gpm (G.d f214) (G.d buvw.u0) bvwf.u0 (G.c f280) (G.d buvf.u0)
  have f390 : G.Pos (G.R v) (G.R f) w := G.gpp f356 (G.c rvw.v0) (G.c rvf.v1) (G.d buvw.u1) (G.d ruv.u1)
  have f392 : G.Pos (G.R w) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvw.v2
  have f395 : G.Pos (G.R f) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvf.v2
  have f396 : G.Pos (G.R a) (G.R e) (G.R (G.R u)) := G.rotP rfl rfl rfl lue.u1
  have f399 : G.Pos (G.R a) (G.R w) (G.R (G.R u)) := G.gpp (G.c f381) (G.c lue.v2) f174 f339 (G.c lve.v1)
  have f401 : G.Pos (G.R (G.R u)) e (G.R d) := G.gpp (G.d lue.v2) (G.c f281) (G.c f372) (G.d f231) (G.d f339)
  have f402 : G.Pos (G.R u) (G.R b) (G.R e) := G.rotP rfl rfl rfl rue.u0
  have f403 : G.Pos (G.R b) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl rue.v0
  have f404 : G.Pos (G.R u) (G.R b) (G.R (G.R e)) := G.rotP rfl rfl rfl rue.u1
  have f407 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl rue.v1
  have f409 : G.Pos (G.R e) (G.R (G.R u)) b := G.gpp f387 (G.d rue.v1) (G.c f309) (G.d rve.u1) (G.c f260)
  have f410 : G.Pos (G.R e) (G.R (G.R u)) e := G.gpp f409 (G.d que.t2) (G.c f309) (G.c f42) (G.d rue.v1)
  have f413 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl que.t2
  have f421 : G.Pos (G.R e) (G.R v) (G.R b) := G.gpq (G.d qve.t2) (G.d f402) (G.d f191) (G.d f359) (G.d que.t2)
  have f422 : G.Pos (G.R u) (G.R w) (G.R e) := G.rotP rfl rfl rfl buew.u0
  have f423 : G.Pos (G.R w) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buew.v0
  have f426 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl buew.v1
  have f429 : G.Pos (G.R f) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buef.v0
  have f430 : G.Pos (G.R u) (G.R f) (G.R (G.R e)) := G.rotP rfl rfl rfl buef.u1
  have f432 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl buef.v1
  have f435 : G.Pos (G.R w) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luw.v2
  have f436 : G.Pos (G.R (G.R u)) w (G.R d) := G.gpp (G.d luw.v2) (G.c f281) (G.c f370) (G.d f231) (G.d f339)
  have f438 : G.Pos (G.R u) (G.R b) (G.R (G.R w)) := G.rotP rfl rfl rfl ruw.u1
  have f439 : G.Pos (G.R w) (G.R b) u := G.gpp (G.d f151) (G.d ruw.u1) (G.d f115) (G.d f219) (G.c f91)
  have f440 : G.Pos (G.R w) (G.R (G.R a)) v := G.gpp f435 (G.d rvw.u1) (G.c f145) (G.d f251) (G.d ruw.u1)
  have f441 : G.Pos (G.R w) (G.R (G.R a)) w := G.gpp f435 (G.c f110) (G.c f145) (G.c f27) (G.d ruw.u1)
  have f442 : G.Pos (G.R w) (G.R b) v := G.gpp f439 (G.d rvw.u1) (G.d f115) (G.d f251) (G.d ruw.u1)
  have f443 : G.Pos (G.R w) (G.R b) w := G.gpp f439 (G.c f110) (G.d f115) (G.c f27) (G.d ruw.u1)
  have f445 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl ruw.v1
  have f446 : G.Pos (G.R w) (G.R (G.R u)) b := G.gpp f392 (G.d ruw.v1) (G.c f323) (G.d rvw.u1) (G.c f259)
  have f447 : G.Pos (G.R w) (G.R u) (G.R f) := G.gpm (G.d bdwf.v1) (G.d ruw.v1) (G.d f237) (G.c rwf.v1) (G.d rdw.u1)
  have f450 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl quw.t2
  have f452 : G.Pos (G.R w) (G.R f) w := G.gpn (G.d quw.t2) (G.c rwf.v1) (G.c f110) f447 (G.d ruw.v1)
  have f455 : G.Pos (G.R w) (G.R f) v := G.gpn (G.c f259) f452 (G.c f25) f447 (G.d quw.t2)
  have f457 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl buwf.v1
  have f461 : G.Pos (G.R f) (G.R (G.R u)) w := G.rotP rfl rfl (G.cube w).symm buwf.v2
  have f462 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl luf.v1
  have f465 : G.Pos (G.R u) (G.R b) (G.R f) := G.rotP rfl rfl rfl ruf.u0
  have f466 : G.Pos (G.R b) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl ruf.v0
  have f467 : G.Pos (G.R u) (G.R b) (G.R (G.R f)) := G.rotP rfl rfl rfl ruf.u1
  have f471 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl ruf.v1
  have f474 : G.Pos G.O (G.R f) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quf.o2
  have f475 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl quf.t2
  have f478 : G.Pos (G.R a) (G.R v) (G.R d) := G.rotP rfl rfl rfl ldv.u0
  have f479 : G.Pos (G.R v) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldv.v0
  have f480 : G.Pos (G.R a) (G.R v) (G.R (G.R d)) := G.rotP rfl rfl rfl ldv.u1
  have f482 : G.Pos (G.R a) (G.R b) (G.R d) := G.gpp f96 (G.c ldv.v1) f79 f478 (G.c f21)
  have f483 : G.Pos (G.R a) (G.R w) (G.R d) := G.gpp (G.c f381) (G.c ldv.v1) (G.c f104) f478 (G.c f21)
  have f484 : G.Pos (G.R a) (G.R e) (G.R d) := G.gpp (G.c f382) (G.c ldv.v1) (G.c f105) f478 (G.c f21)
  have f485 : G.Pos (G.R a) (G.R f) (G.R d) := G.gpp (G.c f383) (G.c ldv.v1) (G.c f106) f478 (G.c f21)
  have f486 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp f96 (G.c ldv.v2) f79 f480 (G.c f21)
  have f490 : G.Pos (G.R b) (G.R d) (G.R v) := G.rotP rfl rfl rfl rdv.u0
  have f491 : G.Pos d (G.R (G.R u)) b := G.gpq (G.d f269) (G.c rdv.u0) (G.c cd.d2) f283 rdv.v0
  have f492 : G.Pos (G.R d) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rdv.v0
  have f493 : G.Pos (G.R b) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.u1
  have f494 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.v1
  have f496 : G.Pos (G.R b) (G.R f) (G.R v) := G.gpp (G.c ref.v1) (G.c rdv.v1) (G.c rdf.v1) (G.d f181) (G.c rde.v0)
  have f497 : G.Pos (G.R b) (G.R (G.R f)) (G.R v) := G.gpp (G.c ref.v2) (G.c rdv.v1) (G.c rdf.v2) (G.d f181) (G.c rde.v0)
  have f498 : G.Pos (G.R v) (G.R w) (G.R d) := G.gpm (G.d f490) (G.d bdvw.v1) (G.d f187) (G.c qdv.t2) (G.d rdv.v1)
  have f499 : G.Pos (G.R v) (G.R e) (G.R d) := G.gpm (G.d f490) (G.d bdve.v1) (G.c f421) (G.c qdv.t2) (G.d rdv.v1)
  have f501 : G.Pos (G.R b) (G.R d) v := G.rotP rfl rfl (G.cube v).symm rdv.u2
  have f502 : G.Pos (G.R d) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rdv.v2
  have f503 : G.Pos (G.R b) (G.R (G.R v)) (G.R a) := G.gpq f357 (G.c f62) (G.c f346) (G.c rdv.v2) f269
  have f504 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f116 (G.c rdv.v2) f152 f493 (G.c f164)
  have f505 : G.Pos G.O (G.R v) (G.R d) := G.rotP G.RO.symm rfl rfl qdv.o1
  have f506 : G.Pos G.O (G.R d) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qdv.o2
  have f508 : G.Pos (G.R v) (G.R d) b := G.gpp (G.c f505) (G.d rdv.u1) (G.c qdv.t2) (G.c f148) (G.d qdv.o2)
  have f509 : G.Pos (G.R v) (G.R (G.R v)) d := G.gpq f364 (G.d qdv.o2) f298 (G.c f19) (G.c f362)
  have f510 : G.Pos (G.R v) (G.R (G.R v)) v := G.gpp (G.c f19) (G.d qdv.t1) f509 (G.d nv) (G.d qdv.o2)
  have f511 : G.Pos (G.R v) (G.R d) v := G.gpp (G.c f505) (G.d qdv.t1) (G.c qdv.t2) (G.d nv) (G.d qdv.o2)
  have f512 : G.Pos (G.R v) (G.R (G.R v)) w := G.gpp (G.c f19) (G.d bdvw.u1) f509 (G.d qvw.o2) (G.d qdv.o2)
  have f513 : G.Pos (G.R v) (G.R w) (G.R (G.R v)) := G.gpn f509 (G.d f28) (G.c f19) (G.d bdvw.v1) (G.d qdv.o2)
  have f514 : G.Pos (G.R v) (G.R (G.R v)) e := G.gpp (G.c f19) (G.d bdve.u1) f509 (G.d qve.o2) (G.d qdv.o2)
  have f515 : G.Pos (G.R v) (G.R e) (G.R (G.R v)) := G.gpn f509 (G.d f46) (G.c f19) (G.d bdve.v1) (G.d qdv.o2)
  have f518 : G.Pos (G.R v) (G.R d) w := G.gpp (G.c f505) (G.d bdvw.u1) (G.c qdv.t2) (G.d qvw.o2) (G.d qdv.o2)
  have f520 : G.Pos (G.R v) (G.R d) f := G.gpp (G.c f505) (G.d bdvf.u1) (G.c qdv.t2) (G.d qvf.o2) (G.d qdv.o2)
  have f521 : G.Pos (G.R v) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl qdv.t1
  have f523 : G.Pos (G.R v) (G.R b) (G.R (G.R v)) := G.gpn f509 f352 f510 (G.d rdv.v1) (G.d qdv.t1)
  have f524 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdv.t2
  have f526 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f479 f509 (G.c f274) f521 (G.c qdv.t2)
  have f527 : G.Pos (G.R v) (G.R (G.R v)) (G.R u) := G.gpq f521 (G.d f236) (G.c f279) f509 (G.c qdv.t2)
  have f528 : G.Pos (G.R d) (G.R w) (G.R (G.R a)) := G.gpm (G.d f479) (G.d qdw.t2) (G.d f498) f266 (G.d qdv.t2)
  have f529 : G.Pos (G.R d) (G.R e) (G.R (G.R a)) := G.gpm (G.d f479) (G.d qde.t2) (G.d f499) f266 (G.d qdv.t2)
  have f531 : G.Pos (G.R d) (G.R (G.R a)) G.O := G.gpn (G.d f505) f266 (G.d nd) (G.d f479) (G.d qdv.t2)
  have f532 : G.Pos (G.R d) (G.R (G.R u)) b := G.gpn (G.c f508) f278 (G.c f32) (G.d f281) (G.d qdv.t2)
  have f533 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f502 (G.d qdv.t2) f492 (G.c f37) (G.c f511)
  have f534 : G.Pos (G.R d) (G.R (G.R u)) v := G.gpn (G.c f511) f278 (G.c f37) (G.d f281) (G.d qdv.t2)
  have f535 : G.Pos (G.R d) (G.R (G.R v)) d := G.gpp (G.c f506) (G.d qdv.t2) (G.c f521) (G.d nd) (G.d f505)
  have f536 : G.Pos (G.R d) (G.R (G.R e)) (G.R v) := G.rotP rfl rfl rfl bdve.v0
  have f537 : G.Pos (G.R e) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl bdve.u1
  have f538 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdve.v1
  have f541 : G.Pos (G.R e) (G.R d) v := G.rotP rfl rfl (G.cube v).symm bdve.u2
  have f542 : G.Pos (G.R d) (G.R (G.R e)) v := G.rotP rfl rfl (G.cube v).symm bdve.v2
  have f545 : G.Pos (G.R d) (G.R (G.R w)) (G.R v) := G.rotP rfl rfl rfl bdvw.v0
  have f546 : G.Pos v (G.R w) (G.R d) := G.gpq (G.d bdvw.v0) (G.d f501) (G.d f37) (G.d f442) (G.d rdv.v0)
  have f547 : G.Pos (G.R w) (G.R d) b := G.gpp (G.c f546) (G.d rdw.u1) (G.c qdw.t2) (G.d rvw.u1) (G.c bdvw.v0)
  have f549 : G.Pos (G.R w) (G.R d) w := G.gpp (G.c f546) (G.d qdw.t1) (G.c qdw.t2) (G.c f25) (G.c bdvw.v0)
  have f550 : G.Pos (G.R w) (G.R d) e := G.gpp (G.c f546) (G.c bdew.v0) (G.c qdw.t2) (G.d f99) (G.c bdvw.v0)
  have f554 : G.Pos (G.R v) (G.R (G.R e)) d := G.gpq (G.d f536) (G.d bdvw.u1) (G.c qdv.t2) (G.c bvew.v2) f518
  have f556 : G.Pos (G.R v) (G.R f) (G.R (G.R e)) := G.gpn f554 f390 (G.c bvew.v2) (G.d bdvf.v1) (G.d bdvw.u1)
  have f557 : G.Pos d (G.R e) (G.R (G.R e)) := G.gpp bdve.v1 (G.c bdew.u2) (G.c bdew.u1) (G.d f554) (G.c bdvw.u1)
  have f558 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvw.v1
  have f561 : G.Pos (G.R d) (G.R (G.R w)) v := G.rotP rfl rfl (G.cube v).symm bdvw.v2
  have f564 : G.Pos (G.R d) (G.R (G.R f)) (G.R v) := G.rotP rfl rfl rfl bdvf.v0
  have f565 : G.Pos (G.R f) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvf.u1
  have f567 : G.Pos (G.R v) (G.R (G.R w)) d := G.gpq (G.d f545) (G.d bdvf.u1) (G.c qdv.t2) (G.c bvwf.v2) f520
  have f570 : G.Pos d (G.R w) (G.R (G.R w)) := G.gpp bdvw.v1 (G.c bdwf.u2) (G.c bdwf.u1) (G.d f567) (G.c bdvf.u1)
  have f571 : G.Pos d (G.R e) (G.R (G.R w)) := G.gpp bdve.v1 (G.c bdwf.u2) (G.c bdef.u1) (G.d f567) (G.c bdvf.u1)
  have f572 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvf.v1
  have f574 : G.Pos (G.R f) (G.R d) v := G.rotP rfl rfl (G.cube v).symm bdvf.u2
  have f575 : G.Pos (G.R d) (G.R (G.R f)) v := G.rotP rfl rfl (G.cube v).symm bdvf.v2
  have f578 : G.Pos e (G.R d) b := G.gpq (G.d f550) (G.d f58) (G.c rew.u1) (G.c lde.u1) f205
  have f584 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f585 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f586 : G.Pos (G.R b) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.u1
  have f587 : G.Pos (G.R e) (G.R d) b := G.gpp f541 (G.d rde.u1) (G.c qde.t2) (G.d rve.u1) (G.c bdve.v0)
  have f588 : G.Pos (G.R e) (G.R d) e := G.gpp f587 (G.d qde.t1) (G.c qde.t2) (G.c f42) (G.d rde.u1)
  have f589 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f590 : G.Pos (G.R b) (G.R e) (G.R a) := G.gpq f171 (G.c f62) (G.c f71) (G.c rde.v1) f152
  have f593 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f116 (G.c rde.v2) f152 f586 (G.c f164)
  have f598 : G.Pos (G.R e) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl qde.t1
  have f599 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl qde.t2
  have f600 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f533 (G.d f484) f585 (G.d f31) (G.d qde.t2)
  have f601 : G.Pos (G.R d) (G.R (G.R v)) (G.R a) := G.gpp f535 (G.d f484) (G.c f537) (G.d f31) (G.d qde.t2)
  have f602 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R b)) := G.gpn f585 f266 f533 f529 (G.d qde.t2)
  have f604 : G.Pos (G.R d) (G.R (G.R b)) (G.R u) := G.gpp f533 (G.d f299) f585 (G.d qud.t2) (G.d qde.t2)
  have f605 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R b)) := G.gpn f585 f278 f533 (G.d f300) (G.d qde.t2)
  have f607 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R v)) := G.gpn (G.c f537) f278 f535 (G.d f300) (G.d qde.t2)
  have f608 : G.Pos (G.R d) (G.R (G.R e)) d := G.gpp f542 (G.d qde.t2) (G.c f598) (G.c f37) (G.c f541)
  have f609 : G.Pos (G.R e) (G.R (G.R e)) (G.R a) := G.gpq f598 (G.d f140) (G.c f484) (G.c f557) (G.c qde.t2)
  have f610 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R e)) := G.gpp (G.c f529) (G.c f557) (G.c f276) f598 (G.c qde.t2)
  have f614 : G.Pos (G.R w) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdew.u0
  have f616 : G.Pos (G.R w) (G.R (G.R w)) e := G.gpp (G.c f23) (G.c bdew.v0) (G.c f570) (G.d qew.o2) (G.d qdw.o2)
  have f617 : G.Pos (G.R w) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdew.u1
  have f618 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdew.v1
  have f619 : G.Pos (G.R w) (G.R e) (G.R a) := G.gpq f423 (G.d f142) (G.c f399) (G.c bdew.v1) f325
  have f621 : G.Pos (G.R d) (G.R (G.R w)) e := G.rotP rfl rfl (G.cube e).symm bdew.v2
  have f622 : G.Pos (G.R w) (G.R (G.R e)) (G.R a) := G.gpq f426 (G.d f142) (G.c f399) (G.c bdew.v2) f325
  have f627 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.v1
  have f628 : G.Pos (G.R e) (G.R a) (G.R f) := G.gpm (G.d bdef.v1) (G.c f396) (G.d f140) (G.d f429) f311
  have f630 : G.Pos (G.R d) (G.R (G.R f)) e := G.rotP rfl rfl (G.cube e).symm bdef.v2
  have f634 : G.Pos (G.R d) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rdw.v0
  have f635 : G.Pos (G.R b) (G.R d) w := G.gpp f501 (G.c rdw.v0) (G.c f164) (G.d f388) (G.c rdv.v0)
  have f636 : G.Pos (G.R b) (G.R d) f := G.gpp f635 (G.c rdf.v0) (G.c f164) (G.c f215) (G.c rdw.v0)
  have f638 : G.Pos (G.R b) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.u1
  have f639 : G.Pos (G.R w) (G.R (G.R w)) b := G.gpp (G.c f23) (G.d rdw.u1) (G.c f570) (G.c f149) (G.d qdw.o2)
  have f640 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.v1
  have f641 : G.Pos (G.R w) (G.R b) (G.R (G.R w)) := G.gpn (G.c f570) (G.d f115) f639 (G.d rdw.v1) (G.d rdw.u1)
  have f642 : G.Pos (G.R d) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rdw.v2
  have f643 : G.Pos (G.R b) (G.R (G.R w)) (G.R a) := G.gpq f445 (G.c f62) (G.c f346) (G.c rdw.v2) f269
  have f644 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f116 (G.c rdw.v2) f152 f638 (G.c f164)
  have f646 : G.Pos G.O (G.R d) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl qdw.o2
  have f651 : G.Pos (G.R w) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl qdw.t1
  have f654 : G.Pos (G.R w) (G.R (G.R a)) (G.R (G.R w)) := G.gpp (G.c f528) (G.c f570) (G.c f275) f651 (G.c qdw.t2)
  have f656 : G.Pos (G.R d) (G.R (G.R e)) (G.R a) := G.gpp f608 (G.d f483) (G.c f617) (G.d f31) (G.d qdw.t2)
  have f658 : G.Pos (G.R d) (G.R (G.R e)) (G.R u) := G.gpp f608 (G.d f312) (G.c f617) (G.d qud.t2) (G.d qdw.t2)
  have f660 : G.Pos (G.R d) (G.R (G.R w)) d := G.gpp f561 (G.d qdw.t2) (G.c f651) (G.c f37) (G.d f546)
  have f664 : G.Pos (G.R f) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl bdwf.u1
  have f665 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R w)) := G.rotP rfl rfl rfl bdwf.v1
  have f666 : G.Pos (G.R d) (G.R (G.R f)) w := G.rotP rfl rfl (G.cube w).symm bdwf.v2
  have f669 : G.Pos f (G.R d) b := G.gpq (G.d f636) (G.c f59) (G.c cf.d2) (G.c ldf.u1) (G.c f77)
  have f672 : G.Pos (G.R a) (G.R v) (G.R (G.R e)) := G.gpp f478 (G.c lef.v2) (G.c lvf.v1) (G.d f656) (G.c ldf.v1)
  have f673 : G.Pos (G.R b) (G.R d) (G.R f) := G.rotP rfl rfl rfl rdf.u0
  have f674 : G.Pos (G.R d) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl rdf.v0
  have f675 : G.Pos (G.R b) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.u1
  have f677 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.v1
  have f678 : G.Pos (G.R b) (G.R f) (G.R a) := G.gpq f207 (G.c f62) (G.c f71) (G.c rdf.v1) f152
  have f679 : G.Pos (G.R d) (G.R (G.R b)) f := G.rotP rfl rfl (G.cube f).symm rdf.v2
  have f680 : G.Pos (G.R b) (G.R (G.R f)) (G.R a) := G.gpq f471 (G.c f62) (G.c f346) (G.c rdf.v2) f269
  have f681 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f116 (G.c rdf.v2) f152 f675 (G.c f164)
  have f684 : G.Pos (G.R f) (G.R (G.R a)) G.O := G.gpp f462 (G.d qdf.o2) (G.c f277) (G.c f474) f338
  have f685 : G.Pos (G.R f) (G.R (G.R f)) d := G.gpq f475 (G.d qdf.o2) f338 (G.c f47) (G.c f474)
  have f688 : G.Pos (G.R f) (G.R (G.R f)) e := G.gpp (G.c f47) (G.c bdef.v0) f685 (G.d qef.o2) (G.d qdf.o2)
  have f690 : G.Pos (G.R f) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl qdf.t1
  have f691 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdf.t2
  have f695 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R w)) := G.gpn (G.c f664) f278 f660 (G.d f327) (G.d qdf.t2)
  have f696 : G.Pos (G.R d) (G.R (G.R f)) d := G.gpp f575 (G.d qdf.t2) (G.c f690) (G.c f37) (G.c f574)
  have f697 : G.Pos (G.R f) (G.R (G.R f)) (G.R a) := G.gpq f690 (G.d f141) (G.c f485) f685 (G.c qdf.t2)
  have f700 : G.Pos (G.R b) (G.R (G.R v)) (G.R e) := G.rotP rfl rfl rfl rve.v0
  have f701 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R e)) := G.rotP rfl rfl rfl rve.v1
  have f703 : G.Pos (G.R b) (G.R (G.R v)) e := G.rotP rfl rfl (G.cube e).symm rve.v2
  have f704 : G.Pos (G.R v) (G.R (G.R e)) (G.R u) := G.gpp (G.c rve.v2) (G.d f288) (G.c f672) (G.d ruv.v1) (G.d f120)
  have f709 : G.Pos (G.R e) (G.R (G.R v)) e := G.gpn (G.d f191) (G.c f515) (G.d qve.t2) (G.d f700) f421
  have f710 : G.Pos (G.R w) (G.R (G.R v)) (G.R e) := G.rotP rfl rfl rfl bvew.v0
  have f711 : G.Pos e (G.R (G.R v)) w := G.gpm rew.v0 (G.d f514) (G.d f703) (G.d bvew.v0) f181
  have f714 : G.Pos (G.R f) (G.R (G.R v)) (G.R e) := G.rotP rfl rfl rfl bvef.v0
  have f719 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R w)) := G.rotP rfl rfl rfl rvw.v1
  have f720 : G.Pos (G.R v) (G.R w) (G.R (G.R f)) := G.gpp f498 (G.c rvf.v2) (G.c rvw.v1) (G.d f564) f508
  have f722 : G.Pos (G.R w) (G.R (G.R f)) e := G.gpp (G.c rwf.v2) (G.d f184) (G.c f720) (G.d rew.u1) (G.d rvw.v1)
  have f723 : G.Pos (G.R b) (G.R (G.R v)) w := G.rotP rfl rfl (G.cube w).symm rvw.v2
  have f726 : G.Pos (G.R v) (G.R (G.R w)) (G.R u) := G.gpq (G.d f545) (G.d ruv.v1) (G.c f279) (G.c rvw.v2) f508
  have f727 : G.Pos (G.R v) (G.R (G.R u)) (G.R (G.R w)) := G.gpp f281 (G.c rvw.v2) f366 (G.d f545) f508
  have f730 : G.Pos w (G.R w) (G.R (G.R v)) := G.gpq qvw.t2 (G.d f723) (G.d f512) (G.d f443) (G.d f353)
  have f731 : G.Pos (G.R w) (G.R (G.R v)) b := G.gpp (G.c f730) (G.d rvw.v1) (G.c f513) (G.c f110) (G.d qvw.t2)
  have f738 : G.Pos (G.R b) (G.R (G.R v)) (G.R f) := G.rotP rfl rfl rfl rvf.v0
  have f739 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R f)) := G.rotP rfl rfl rfl rvf.v1
  have f754 : G.Pos e (G.R (G.R v)) b := G.gpq (G.d f703) (G.c rew.u0) (G.c ce.d2) f711 rew.v0
  have f755 : G.Pos (G.R e) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rew.v0
  have f756 : G.Pos (G.R b) (G.R e) (G.R (G.R w)) := G.rotP rfl rfl rfl rew.u1
  have f757 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rew.v1
  have f759 : G.Pos e (G.R e) (G.R (G.R w)) := G.gpp (G.d f588) (G.c rew.u2) f42 (G.d f621) f578
  have f760 : G.Pos (G.R e) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rew.v2
  have f761 : G.Pos (G.R (G.R w)) e (G.R (G.R v)) := G.gpp (G.d rew.v2) (G.c f558) (G.c f621) (G.d f719) (G.d f638)
  have f762 : G.Pos (G.R (G.R w)) (G.R w) (G.R e) := G.gpq (G.c f616) (G.d f756) (G.d f759) (G.d f641) (G.d rew.v2)
  have f763 : G.Pos G.O (G.R w) (G.R e) := G.rotP G.RO.symm rfl rfl qew.o1
  have f765 : G.Pos (G.R w) (G.R e) b := G.gpp (G.c f763) (G.d rew.u1) (G.c qew.t2) (G.c f149) (G.d qew.o2)
  have f766 : G.Pos (G.R w) (G.R e) w := G.gpp (G.c f763) (G.d qew.t1) (G.c qew.t2) (G.d nw) (G.d qew.o2)
  have f770 : G.Pos e (G.R e) (G.R (G.R f)) := G.gpq qew.t2 (G.d f630) (G.d f722) (G.d f588) (G.d f550)
  have f773 : G.Pos (G.R e) (G.R (G.R b)) e := G.gpp f760 (G.d qew.t2) f755 (G.c f45) (G.c f766)
  have f776 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R w)) := G.gpn (G.d f762) f410 (G.c f759) (G.d f423) (G.d qew.t2)
  have f781 : G.Pos (G.R f) (G.R e) (G.R (G.R w)) := G.rotP rfl rfl rfl bewf.u1
  have f782 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R w)) := G.rotP rfl rfl rfl bewf.v1
  have f783 : G.Pos (G.R f) (G.R e) w := G.rotP rfl rfl (G.cube w).symm bewf.u2
  have f784 : G.Pos (G.R e) (G.R (G.R f)) w := G.rotP rfl rfl (G.cube w).symm bewf.v2
  have f785 : G.Pos (G.R b) (G.R e) (G.R f) := G.rotP rfl rfl rfl ref.u0
  have f787 : G.Pos (G.R e) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl ref.v0
  have f790 : G.Pos (G.R b) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl ref.u1
  have f794 : G.Pos (G.R (G.R f)) e (G.R (G.R v)) := G.gpp (G.d ref.v2) (G.c f572) (G.c f630) (G.d f739) (G.d f675)
  have f798 : G.Pos (G.R f) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl qef.t1
  have f799 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl qef.t2
  have f800 : G.Pos (G.R e) (G.R (G.R b)) (G.R a) := G.gpp f773 f628 f787 (G.d f41) (G.d qef.t2)
  have f801 : G.Pos (G.R e) (G.R (G.R f)) (G.R a) := G.gpp (G.c f770) f628 (G.c f798) (G.d f41) (G.d qef.t2)
  have f810 : G.Pos (G.R e) (G.R (G.R v)) (G.R (G.R f)) := G.gpn (G.c f798) f709 (G.c f770) (G.d f714) (G.d qef.t2)
  have f812 : G.Pos (G.R e) (G.R (G.R f)) d := G.gpp (G.c f770) (G.d bdef.v1) (G.c f798) (G.d qde.t1) (G.d qef.t2)
  have f814 : G.Pos (G.R b) (G.R (G.R w)) (G.R f) := G.rotP rfl rfl rfl rwf.v0
  have f815 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R f)) := G.rotP rfl rfl rfl rwf.v1
  have f821 : G.Pos (G.R f) (G.R (G.R w)) (G.R (G.R f)) := G.rotP rfl rfl rfl qwf.t2
  have f823 : G.Pos (G.R y) (G.R (G.R y)) (G.R a) := G.rotP rfl rfl rfl ta.t0
  have f824 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl ta.t1
  have f825 : G.Pos (G.R y) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm ta.t2
  have f826 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.rotP rfl rfl rfl tb.t0
  have f827 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl tb.t1
  have f828 : G.Pos (G.R y) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm tb.t2
  have f829 : G.Pos (G.R y) (G.R (G.R y)) (G.R u) := G.rotP rfl rfl rfl tu.t0
  have f830 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl tu.t1
  have f831 : G.Pos (G.R y) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm tu.t2
  have f833 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl tv.t1
  have f836 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl tw.t1
  have f838 : G.Pos (G.R y) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl td.t0
  have f839 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl td.t1
  have f840 : G.Pos (G.R y) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm td.t2
  have f841 : G.Pos (G.R y) (G.R (G.R y)) (G.R e) := G.rotP rfl rfl rfl te.t0
  have f842 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R e)) := G.rotP rfl rfl rfl te.t1
  have f843 : G.Pos (G.R y) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm te.t2
  have f844 : G.Pos (G.R y) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl tf.t0
  have f845 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R f)) := G.rotP rfl rfl rfl tf.t1
  have f846 : G.Pos (G.R y) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm tf.t2
  have f848 : G.Pos (G.R (G.R a)) G.O (G.R u) := G.gpp (G.d f0) (G.d f243) (G.d f60) (G.d f94) (G.d f71)
  have f850 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f81 (G.d f56) (G.c f71) (G.c f13) (G.c f60)
  have f851 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f13) (G.d hab.t2) f850 (G.d nb) (G.d f56)
  have f852 : G.Pos (G.R b) (G.R (G.R b)) (G.R u) := G.gpp (G.c f13) (G.c f84) f850 (G.c f246) (G.d f56)
  have f853 : G.Pos (G.R b) (G.R (G.R b)) (G.R v) := G.gpp (G.c f13) (G.c f96) f850 f161 (G.d f56)
  have f856 : G.Pos (G.R b) (G.R d) G.O := G.gpp f143 (G.d f56) (G.c f482) (G.c f13) f850
  have f858 : G.Pos (G.R b) (G.R e) G.O := G.gpp f186 (G.d f56) f590 (G.c f13) f850
  have f860 : G.Pos (G.R b) (G.R f) G.O := G.gpp f212 (G.d f56) f678 (G.c f13) f850
  have f864 : G.Pos (G.R (G.R v)) G.O (G.R b) := G.gpp (G.d f19) (G.d f493) (G.d f506) (G.d f523) (G.d f521)
  have f866 : G.Pos (G.R (G.R w)) G.O (G.R b) := G.gpp (G.d f23) (G.d f638) (G.d f646) (G.d f641) (G.d f651)
  have f869 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f272 (G.c f242) (G.c f231) (G.c f29) (G.c f270)
  have f871 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f240 (G.c f29) f531 f272 (G.c f270)
  have f872 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f524 (G.c f856) (G.c f493) (G.c f29) (G.c f506)
  have f878 : G.Pos (G.R d) (G.R (G.R f)) (G.R a) := G.gpp f696 (G.d f482) (G.c f675) (G.d f31) (G.d f164)
  have f888 : G.Pos (G.R f) f (G.R b) := G.gpq (G.d nf) (G.c f678) (G.c f860) (G.d f51) (G.c f344)
  have f889 : G.Pos f (G.R f) b := G.gpq (G.c f888) (G.d ruf.u0) (G.c cf.d2) f52 f213
  have f892 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f56
  have f894 : G.Pos (G.R b) (G.R (G.R v)) b := G.gpp (G.d f864) (G.d hab.t2) f503 (G.d nb) (G.d f56)
  have f895 : G.Pos (G.R b) (G.R (G.R w)) b := G.gpp (G.d f866) (G.d hab.t2) f643 (G.d nb) (G.d f56)
  have f896 : G.Pos (G.R b) (G.R d) b := G.gpp f856 (G.d hab.t2) (G.c f482) (G.d nb) (G.d f56)
  have f897 : G.Pos (G.R b) (G.R e) b := G.gpp f858 (G.d hab.t2) f590 (G.d nb) (G.d f56)
  have f898 : G.Pos (G.R b) (G.R f) b := G.gpp f860 (G.d hab.t2) f678 (G.d nb) (G.d f56)
  have f899 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f60
  have f900 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f892) (G.d f71) (G.c f81) (G.d f0) (G.d f60)
  have f901 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R u) := G.gpp (G.c f892) (G.d f243) (G.c f81) f848 (G.d f60)
  have f904 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R f) := G.gpp (G.c f892) (G.c f207) (G.c f81) (G.c f684) (G.d f60)
  have f907 : G.Pos b (G.R b) u := G.gpq hab.t2 (G.c ruv.u2) (G.d f65) (G.d f894) f121
  have f908 : G.Pos b (G.R b) v := G.gpq hab.t2 (G.c rvw.u2) (G.d f66) (G.d f895) f123
  have f909 : G.Pos b (G.R b) w := G.gpq hab.t2 (G.c rwf.u1) (G.d f67) (G.d f898) f127
  have f910 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f71
  have f911 : G.Pos (G.R a) (G.R u) (G.R (G.R b)) := G.gpq f84 (G.d f900) (G.d f850) f94 f71
  have f913 : G.Pos (G.R a) (G.R w) (G.R (G.R b)) := G.gpq f108 (G.d f900) (G.d f850) f113 f71
  have f914 : G.Pos (G.R a) (G.R f) (G.R (G.R b)) := G.gpq (G.d f678) (G.d f900) (G.d f850) f216 f71
  have f915 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f910 (G.d f71) (G.c f81) (G.c f166) f900
  have f916 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f166) (G.d f243) f915 (G.d f94) (G.d f71)
  have f917 : G.Pos (G.R (G.R a)) a (G.R v) := G.gpp (G.c f166) (G.c f153) f915 (G.d f103) (G.d f71)
  have f918 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f166) (G.c f154) f915 (G.d f113) (G.d f71)
  have f919 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f166) (G.c f116) f915 (G.d f165) (G.d f71)
  have f920 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f166) (G.c f171) f915 (G.d f192) (G.d f71)
  have f921 : G.Pos (G.R (G.R a)) a (G.R f) := G.gpp (G.c f166) (G.c f207) f915 (G.d f216) (G.d f71)
  have f922 : G.Pos (G.R b) (G.R (G.R a)) u := G.gpp (G.d f915) (G.c f78) (G.c f71) (G.d f72) (G.c f61)
  have f923 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f116 (G.c f486) (G.c f71) (G.d f872) (G.c f482)
  have f924 : G.Pos u (G.R u) (G.R (G.R a)) := G.gpq (G.d f200) (G.d f922) (G.d f193) (G.d f234) (G.d f78)
  have f925 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f81
  have f926 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R b)) := G.gpq f504 f186 f81 f700 f171
  have f927 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R b)) := G.gpq f644 f212 f81 f814 f207
  have f928 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f899) (G.d f81) (G.c f910) (G.d f13) (G.d f892)
  have f929 : G.Pos (G.R (G.R b)) (G.R u) (G.R f) := G.gpp (G.c f852) (G.c f904) (G.c f901) (G.d f212) (G.d f81)
  have f931 : G.Pos (G.R (G.R b)) (G.R (G.R v)) (G.R (G.R a)) := G.gpq (G.d f926) (G.d f602) (G.d f81) (G.c f494) (G.d f143)
  have f936 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl f84
  have f937 : G.Pos (G.R u) (G.R v) (G.R (G.R b)) := G.gpm (G.d f852) f288 (G.d f157) (G.c f911) (G.d f84)
  have f939 : G.Pos a (G.R v) (G.R (G.R b)) := G.gpq (G.d f85) (G.c f928) (G.c f925) (G.c f150) (G.d f14)
  have f940 : G.Pos a u (G.R (G.R b)) := G.gpq cu.c1 f939 (G.c f925) f218 (G.d f85)
  have f941 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f119) f939 (G.c f925) (G.d f287) (G.d f85)
  have f942 : G.Pos a v (G.R (G.R b)) := G.gpq cv.c1 f939 (G.c f925) (G.d f20) (G.d f85)
  have f943 : G.Pos a w (G.R (G.R b)) := G.gpq cw.c1 f939 (G.c f925) lvw.u1 (G.d f85)
  have f944 : G.Pos a d (G.R (G.R b)) := G.gpq f57 f939 (G.c f925) (G.d f167) (G.d f85)
  have f946 : G.Pos a f (G.R (G.R b)) := G.gpq (G.d f59) f939 (G.c f925) lvf.u1 (G.d f85)
  have f947 : G.Pos b (G.R v) (G.R (G.R b)) := G.gpp (G.c f107) (G.d f925) f85 (G.d f851) f14
  have f948 : G.Pos b (G.R u) (G.R (G.R b)) := G.gpp ruv.v1 (G.d f925) f119 f947 f85
  have f949 : G.Pos b d (G.R (G.R b)) := G.gpp rdv.u1 (G.d f925) (G.c f57) f947 f85
  have f951 : G.Pos (G.R v) (G.R (G.R b)) v := G.gpp (G.c f939) (G.c f97) (G.c f947) (G.c f20) (G.c f85)
  have f953 : G.Pos (G.R v) (G.R d) a := G.gpp (G.d f492) (G.c f85) f508 (G.c f939) (G.c f947)
  have f957 : G.Pos (G.R v) (G.R (G.R u)) a := G.gpp f281 (G.c f85) f366 f953 f508
  have f958 : G.Pos a (G.R w) (G.R (G.R b)) := G.gpq (G.d f91) (G.c f928) (G.c f925) (G.c f151) (G.d f14)
  have f959 : G.Pos b (G.R w) (G.R (G.R b)) := G.gpp (G.c f115) (G.d f925) f91 (G.d f851) f14
  have f962 : G.Pos (G.R w) (G.R (G.R b)) v := G.gpp (G.c f958) (G.d rvw.u1) (G.c f959) (G.c f98) (G.c f91)
  have f963 : G.Pos (G.R w) (G.R (G.R b)) w := G.gpp (G.c f958) (G.c f110) (G.c f959) (G.c f24) (G.c f91)
  have f964 : G.Pos (G.R w) (G.R d) a := G.gpp (G.d f634) (G.c f91) f547 (G.c f958) (G.c f959)
  have f965 : G.Pos (G.R w) (G.R e) a := G.gpp (G.d f755) (G.c f91) f765 (G.c f958) (G.c f959)
  have f969 : G.Pos (G.R w) (G.R (G.R u)) a := G.gpp f314 (G.c f91) f446 f964 f547
  have f971 : G.Pos (G.R w) (G.R (G.R v)) a := G.gpp f710 (G.c f91) f731 f965 f765
  have f973 : G.Pos (G.R d) a (G.R e) := G.gpp (G.c f93) (G.c f614) (G.c f964) (G.c f587) (G.c f547)
  have f974 : G.Pos (G.R (G.R a)) (G.R (G.R u)) a := G.rotP rfl rfl (G.cube a).symm f94
  have f976 : G.Pos b f (G.R (G.R b)) := G.gpq ruf.v0 (G.d f851) f948 cf.d2 (G.c f95)
  have f979 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp f120 cv.c3 (G.d f66) f947 f97
  have f982 : G.Pos v (G.R a) (G.R (G.R b)) := G.gpq (G.c f66) (G.d f951) (G.d cv.c3) f21 (G.d f97)
  have f987 : G.Pos v b (G.R d) := G.gpp (G.d f97) (G.d f502) (G.d cv.c3) (G.d f511) (G.d f951)
  have f988 : G.Pos v e (G.R (G.R b)) := G.gpq rve.u0 (G.d f951) (G.d cv.c3) qve.t1 (G.d f97)
  have f991 : G.Pos v (G.R v) (G.R (G.R w)) := G.gpq (G.d f97) (G.d f561) rvw.u2 (G.d f511) f987
  have f992 : G.Pos v e (G.R (G.R w)) := G.gpq rve.u0 f991 rvw.u2 qve.t1 (G.d f97)
  have f993 : G.Pos v e (G.R d) := G.gpq rve.u0 (G.d f511) f987 qve.t1 (G.d f97)
  have f994 : G.Pos v (G.R v) (G.R (G.R e)) := G.gpq (G.d f97) (G.d f542) rve.u2 (G.d f511) f987
  have f996 : G.Pos v (G.R v) (G.R (G.R f)) := G.gpq (G.d f97) (G.d f575) rvf.u2 (G.d f511) f987
  have f997 : G.Pos v e (G.R (G.R e)) := G.gpq rve.u0 f994 rve.u2 qve.t1 (G.d f97)
  have f998 : G.Pos v e (G.R (G.R f)) := G.gpq rve.u0 f996 rvf.u2 qve.t1 (G.d f97)
  have f1006 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq cv.c2 f958 f942 (G.d f197) (G.d f98)
  have f1007 : G.Pos a (G.R a) (G.R (G.R u)) := G.gpq cv.c2 (G.d f969) luv.u2 (G.d f197) (G.d f98)
  have f1008 : G.Pos a v (G.R (G.R a)) := G.gpp (G.d f98) (G.d f910) f942 (G.c f918) f958
  have f1009 : G.Pos a u (G.R (G.R a)) := G.gpq luv.u0 (G.c f918) f1008 f219 (G.d f98)
  have f1010 : G.Pos a d (G.R (G.R a)) := G.gpq ldv.u0 (G.c f918) f1008 (G.d f170) (G.d f98)
  have f1011 : G.Pos a v (G.R (G.R v)) := G.gpq cv.c1 (G.d f971) (G.d f90) (G.d f98) (G.d f91)
  have f1012 : G.Pos a u (G.R (G.R u)) := G.gpq luv.u0 (G.d f969) luv.u2 f219 (G.d f98)
  have f1014 : G.Pos a (G.R u) (G.R (G.R u)) := G.gpq luv.u1 (G.d f969) luv.u2 (G.d f319) (G.d f98)
  have f1015 : G.Pos a (G.R u) (G.R (G.R v)) := G.gpq luv.u1 (G.d f971) f1011 (G.d f319) (G.d f98)
  have f1019 : G.Pos (G.R w) (G.R (G.R u)) u := G.gpp f969 (G.d f251) f392 (G.d f219) (G.c f98)
  have f1022 : G.Pos v (G.R w) (G.R (G.R e)) := G.gpq f99 (G.d f542) f997 f546 f993
  have f1023 : G.Pos v (G.R w) (G.R (G.R f)) := G.gpq f99 (G.d f575) f998 f546 f993
  have f1024 : G.Pos (G.R w) (G.R (G.R b)) e := G.gpp f962 (G.c f174) (G.c f913) (G.d f99) (G.d f104)
  have f1025 : G.Pos (G.R w) (G.R (G.R e)) e := G.gpp (G.c f1022) (G.c f174) f622 (G.d f99) (G.d f104)
  have f1026 : G.Pos (G.R w) (G.R (G.R e)) b := G.gpp (G.c f1022) (G.d rew.u1) f1025 (G.d rvw.u1) (G.d f99)
  have f1029 : G.Pos (G.R w) (G.R (G.R f)) w := G.gpp (G.c f1023) (G.d qew.t1) f722 (G.c f25) (G.d f99)
  have f1031 : G.Pos (G.R w) (G.R f) (G.R (G.R e)) := G.gpn f1025 f455 (G.c f1022) (G.d bewf.v1) (G.d f99)
  have f1034 : G.Pos e (G.R (G.R e)) a := G.gpq (G.d f1025) (G.c lve.u0) f205 (G.c f997) (G.c f99)
  have f1035 : G.Pos e (G.R (G.R f)) a := G.gpq (G.d f722) (G.c lve.u0) f205 (G.c f998) (G.c f99)
  have f1047 : G.Pos e (G.R f) (G.R (G.R b)) := G.gpp bewf.v1 (G.c f988) (G.c f102) (G.d f1024) (G.c f99)
  have f1051 : G.Pos e (G.R u) (G.R (G.R w)) := G.gpp f182 (G.c f992) buve.v0 (G.d f616) (G.c f99)
  have f1053 : G.Pos e (G.R u) (G.R (G.R f)) := G.gpp f182 (G.c f998) buve.v0 (G.d f722) (G.c f99)
  have f1060 : G.Pos e d (G.R (G.R f)) := G.gpp (G.d bdew.v0) (G.c f998) bdve.u0 (G.d f722) (G.c f99)
  have f1062 : G.Pos e (G.R f) (G.R (G.R e)) := G.gpp bewf.v1 (G.c f997) (G.c f102) (G.d f1025) (G.c f99)
  have f1064 : G.Pos a (G.R e) (G.R (G.R b)) := G.gpq (G.d f100) (G.d f910) f942 (G.c f920) f1008
  have f1065 : G.Pos a (G.R e) (G.R (G.R u)) := G.gpq (G.d f100) (G.d f974) luv.u2 (G.c f920) f1008
  have f1068 : G.Pos (G.R e) (G.R (G.R u)) u := G.gpp (G.c f1065) (G.d f252) f387 (G.d f221) (G.c f100)
  have f1070 : G.Pos a (G.R f) (G.R (G.R b)) := G.gpq (G.d f101) (G.d f910) f942 (G.c f921) f1008
  have f1071 : G.Pos a (G.R f) (G.R (G.R u)) := G.gpq (G.d f101) (G.d f974) luv.u2 (G.c f921) f1008
  have f1072 : G.Pos v (G.R f) (G.R (G.R b)) := G.gpp (G.d f574) (G.c f942) f101 (G.d f502) (G.c ldv.u1)
  have f1073 : G.Pos (G.R f) (G.R (G.R b)) u := G.gpp (G.c f1070) (G.d f253) (G.c f1072) (G.d f225) (G.c f101)
  have f1074 : G.Pos (G.R f) (G.R d) a := G.gpp (G.d f674) (G.c f101) f574 (G.c f1070) (G.c f1072)
  have f1075 : G.Pos (G.R f) (G.R (G.R u)) u := G.gpp (G.c f1071) (G.d f253) f395 (G.d f225) (G.c f101)
  have f1076 : G.Pos (G.R f) (G.R d) u := G.gpp f1074 (G.d f253) f574 (G.d f225) (G.c f101)
  have f1077 : G.Pos v (G.R f) (G.R (G.R w)) := G.gpq f102 (G.d f561) f992 (G.d f574) f993
  have f1078 : G.Pos v (G.R f) (G.R (G.R e)) := G.gpq f102 (G.d f542) f997 (G.d f574) f993
  have f1079 : G.Pos v (G.R f) (G.R (G.R f)) := G.gpq f102 (G.d f575) f998 (G.d f574) f993
  have f1082 : G.Pos (G.R f) (G.R (G.R e)) b := G.gpp (G.c f1078) (G.d ref.u1) (G.c f1062) (G.d rvf.u1) (G.d f102)
  have f1084 : G.Pos (G.R f) v (G.R b) := G.gpq (G.c f1072) (G.d ref.v1) (G.c f212) (G.d f102) (G.c f1047)
  have f1086 : G.Pos (G.R f) w (G.R b) := G.gpq (G.c f112) (G.d ref.v1) f1084 (G.c bewf.v0) (G.d f102)
  have f1088 : G.Pos (G.R f) (G.R (G.R b)) w := G.gpp (G.c f1072) (G.c bewf.v0) (G.c f1047) (G.c f112) (G.d f102)
  have f1090 : G.Pos (G.R f) (G.R (G.R w)) w := G.gpp (G.c f1077) (G.c bewf.v0) (G.c bewf.v2) (G.c f112) (G.d f102)
  have f1092 : G.Pos (G.R f) (G.R (G.R f)) w := G.gpp (G.c f1079) (G.c bewf.v0) f688 (G.c f112) (G.d f102)
  have f1094 : G.Pos (G.R (G.R a)) (G.R (G.R v)) a := G.rotP rfl rfl (G.cube a).symm f103
  have f1095 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R a) := G.gpp f974 (G.d f103) (G.c f340) (G.c f166) f917
  have f1096 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R a) := G.gpp f1094 (G.d f103) (G.c f526) (G.c f166) f917
  have f1097 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R u) := G.gpp f1095 (G.d f289) (G.c f340) (G.d f94) (G.d f103)
  have f1103 : G.Pos v (G.R a) (G.R (G.R e)) := G.gpq (G.c f66) f1022 rve.u2 f104 rvw.u1
  have f1104 : G.Pos v (G.R a) (G.R (G.R f)) := G.gpq (G.c f66) f1023 rvf.u2 f104 rvw.u1
  have f1107 : G.Pos v (G.R u) (G.R (G.R e)) := G.gpq luv.v1 f1022 f1103 (G.d f259) f104
  have f1115 : G.Pos (G.R a) (G.R (G.R f)) w := G.gpq (G.d f801) (G.c lvw.v0) (G.c lew.v1) (G.c f1104) (G.c f105)
  have f1119 : G.Pos v (G.R e) (G.R (G.R e)) := G.gpq f105 (G.d f542) f1103 (G.d f541) ldv.v1
  have f1120 : G.Pos v (G.R e) (G.R (G.R f)) := G.gpq f105 (G.d f575) f1104 (G.d f541) ldv.v1
  have f1123 : G.Pos (G.R e) (G.R (G.R e)) b := G.gpp (G.c f1119) (G.d f125) f609 (G.d rve.u1) (G.d f105)
  have f1124 : G.Pos (G.R e) (G.R (G.R f)) b := G.gpp (G.c f1120) (G.d f125) f801 (G.d rve.u1) (G.d f105)
  have f1134 : G.Pos v (G.R b) (G.R (G.R e)) := G.gpq (G.d f79) f1078 f1103 (G.c f1084) f106
  have f1135 : G.Pos v (G.R b) (G.R (G.R f)) := G.gpq (G.d f79) f1079 f1104 (G.c f1084) f106
  have f1137 : G.Pos b (G.R b) (G.R (G.R e)) := G.gpq (G.c f107) (G.d f1123) rve.v2 (G.d f897) rve.v1
  have f1138 : G.Pos b (G.R b) (G.R (G.R f)) := G.gpq (G.c f107) (G.d f1124) rvf.v2 (G.d f897) rve.v1
  have f1139 : G.Pos b f (G.R (G.R e)) := G.gpq rvf.v0 f1137 rve.v2 cf.d2 (G.c f107)
  have f1142 : G.Pos (G.R b) (G.R (G.R f)) f := G.gpp (G.c f1138) f188 f497 (G.d cf.d2) f107
  have f1143 : G.Pos a w (G.R (G.R a)) := G.gpp f109 (G.d f910) f943 (G.c f921) f1070
  have f1145 : G.Pos a e (G.R (G.R a)) := G.gpq lew.u0 (G.c f921) f1143 (G.d f206) f109
  have f1146 : G.Pos w (G.R (G.R f)) a := G.gpm (G.c f109) rwf.u2 (G.d f1092) (G.d cw.c1) rwf.u1
  have f1149 : G.Pos w (G.R b) (G.R (G.R f)) := G.gpp (G.c f1086) f1146 (G.c f74) (G.d f1092) (G.c f109)
  have f1151 : G.Pos w d (G.R (G.R b)) := G.gpp (G.d bdwf.v0) (G.c f943) (G.c ldw.u0) (G.d f1088) (G.c f109)
  have f1154 : G.Pos (G.R f) a (G.R b) := G.gpq (G.c f1070) f1086 (G.c f212) (G.d f109) f1088
  have f1155 : G.Pos (G.R f) u (G.R b) := G.gpq (G.d f225) f1086 f1154 (G.c f111) (G.d f109)
  have f1156 : G.Pos (G.R f) (G.R (G.R w)) a := G.gpn f1154 f1090 (G.d f109) (G.d f814) f1086
  have f1157 : G.Pos (G.R f) (G.R e) a := G.gpn f1154 f783 (G.d f109) (G.d f785) f1086
  have f1159 : G.Pos (G.R f) (G.R (G.R w)) u := G.gpp f1156 (G.c f111) f1090 (G.d f225) (G.d f109)
  have f1160 : G.Pos (G.R f) (G.R e) u := G.gpp f1157 (G.c f111) f783 (G.d f225) (G.d f109)
  have f1163 : G.Pos w (G.R (G.R b)) u := G.gpm f27 (G.d cw.c3) (G.d f963) (G.d ruw.u0) (G.d f110)
  have f1164 : G.Pos w b (G.R d) := G.gpp (G.d f110) (G.d f642) (G.d cw.c3) (G.d f549) (G.d f963)
  have f1167 : G.Pos w (G.R (G.R f)) v := G.gpm f25 rwf.u2 (G.d f1029) (G.d rvw.u0) (G.d f110)
  have f1171 : G.Pos u (G.R a) (G.R (G.R b)) := G.gpq (G.d luw.v0) (G.d f1073) (G.d f1163) (G.d f223) (G.d f111)
  have f1173 : G.Pos u w (G.R (G.R w)) := G.gpq ruw.u0 (G.d f1159) ruw.u2 (G.d f111) ruf.u1
  have f1174 : G.Pos u (G.R b) (G.R (G.R b)) := G.gpq f313 (G.d f1073) (G.d f1163) (G.c f1155) (G.d f111)
  have f1176 : G.Pos u (G.R b) (G.R (G.R w)) := G.gpq f313 (G.d f1159) f1173 (G.c f1155) (G.d f111)
  have f1177 : G.Pos u (G.R b) (G.R d) := G.gpq f313 (G.d f1076) budw.u1 (G.c f1155) (G.d f111)
  have f1178 : G.Pos u (G.R b) (G.R e) := G.gpq f313 (G.d f1160) buew.u1 (G.c f1155) (G.d f111)
  have f1179 : G.Pos u (G.R u) (G.R (G.R b)) := G.gpq quw.t1 (G.d f1073) (G.d f1163) (G.d f335) (G.d f111)
  have f1180 : G.Pos u d (G.R (G.R b)) := G.gpq budw.u0 (G.d f1073) (G.d f1163) f229 (G.d f111)
  have f1182 : G.Pos u (G.R u) (G.R (G.R w)) := G.gpq quw.t1 (G.d f1159) f1173 (G.d f335) (G.d f111)
  have f1194 : G.Pos v (G.R (G.R e)) a := G.gpm f101 bvew.u2 f1078 (G.d lvw.u0) (G.d f112)
  have f1195 : G.Pos v (G.R (G.R f)) a := G.gpm f101 (G.d f1167) f1079 (G.d lvw.u0) (G.d f112)
  have f1199 : G.Pos (G.R (G.R a)) (G.R (G.R w)) a := G.rotP rfl rfl (G.cube a).symm f113
  have f1200 : G.Pos (G.R a) (G.R u) (G.R (G.R u)) := G.gpq (G.c f320) (G.d f1095) f399 f94 f113
  have f1202 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R a) := G.gpp f1199 (G.d f113) (G.c f654) (G.c f166) f918
  have f1204 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f116
  have f1206 : G.Pos (G.R b) (G.R d) a := G.gpq f116 (G.d f928) (G.d f915) f143 f81
  have f1209 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R f)) := G.gpn (G.c f675) (G.c f165) f878 (G.d f116) (G.d f482)
  have f1210 : G.Pos (G.R d) (G.R (G.R u)) u := G.gpm f248 (G.d f256) f240 (G.d f1177) (G.d f116)
  have f1214 : G.Pos (G.R (G.R a)) (G.R (G.R b)) d := G.gpp f910 (G.c f117) f900 (G.d f1010) (G.c f166)
  have f1215 : G.Pos (G.R (G.R a)) (G.R (G.R u)) d := G.gpp f974 (G.c f117) f1095 (G.d f1010) (G.c f166)
  have f1217 : G.Pos (G.R (G.R a)) (G.R (G.R w)) d := G.gpp f1199 (G.c f117) f1202 (G.d f1010) (G.c f166)
  have f1224 : G.Pos (G.R a) (G.R u) (G.R (G.R w)) := G.gpp f94 (G.c f123) f118 (G.d f1202) f82
  have f1225 : G.Pos a (G.R a) (G.R (G.R v)) := G.gpq hab.t1 f1015 (G.d f90) (G.d f194) (G.d f119)
  have f1226 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f119) (G.d f910) (G.c f925) (G.c f916) f941
  have f1227 : G.Pos a (G.R u) (G.R (G.R w)) := G.gpq (G.d f119) (G.d f1199) (G.d f92) (G.c f916) f1226
  have f1228 : G.Pos a f (G.R (G.R a)) := G.gpq (G.d f59) (G.c f916) f1226 luf.u1 (G.d f119)
  have f1229 : G.Pos a u (G.R (G.R w)) := G.gpq cu.c1 f1227 (G.d f92) f217 (G.d f119)
  have f1233 : G.Pos (G.R (G.R v)) b (G.R (G.R a)) := G.gpq (G.c f90) (G.c f1096) (G.c f1094) (G.d f121) (G.d f1225)
  have f1235 : G.Pos (G.R (G.R v)) e (G.R (G.R a)) := G.gpq (G.c f754) (G.c f1096) f1233 (G.d lve.v2) (G.d f121)
  have f1239 : G.Pos (G.R (G.R w)) a (G.R a) := G.gpp (G.c f92) (G.d f1224) (G.d f1227) (G.d f123) (G.d ruw.v2)
  have f1240 : G.Pos (G.R (G.R w)) u (G.R a) := G.gpp (G.d ruw.u2) (G.c f643) (G.d f1176) (G.d f123) (G.c f895)
  have f1243 : G.Pos (G.R d) (G.R (G.R b)) b := G.gpp f502 (G.d f124) f600 (G.d f987) (G.d ldv.v1)
  have f1244 : G.Pos (G.R d) (G.R (G.R e)) b := G.gpp f542 (G.d f124) f656 (G.d f987) (G.d ldv.v1)
  have f1245 : G.Pos (G.R d) (G.R (G.R f)) b := G.gpp f575 (G.d f124) f878 (G.d f987) (G.d ldv.v1)
  have f1249 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f910 (G.d f129) f1214 (G.d f1226) (G.d f1010)
  have f1250 : G.Pos (G.R (G.R a)) (G.R (G.R u)) b := G.gpp f974 (G.d f129) f1215 (G.d f1226) (G.d f1010)
  have f1251 : G.Pos (G.R (G.R a)) (G.R (G.R w)) b := G.gpp f1199 (G.d f129) f1217 (G.d f1226) (G.d f1010)
  have f1253 : G.Pos (G.R (G.R a)) (G.R (G.R b)) f := G.gpp f1249 (G.c f137) f1214 (G.d f147) (G.d f129)
  have f1254 : G.Pos (G.R (G.R a)) (G.R (G.R u)) e := G.gpp f1250 (G.c f136) f1215 (G.d f146) (G.d f129)
  have f1258 : G.Pos b (G.R (G.R a)) u := G.gpq f129 cu.c3 (G.c rud.u0) (G.d f1249) f949
  have f1259 : G.Pos b (G.R (G.R a)) v := G.gpq f129 cv.c3 rdv.u0 (G.d f1249) f949
  have f1260 : G.Pos b (G.R (G.R a)) w := G.gpq f129 cw.c3 rdw.u0 (G.d f1249) f949
  have f1262 : G.Pos (G.R (G.R a)) u f := G.gpp (G.c f1258) (G.d f208) (G.d f924) (G.d f147) (G.d f130)
  have f1264 : G.Pos (G.R (G.R a)) v f := G.gpp (G.c f1259) (G.d f208) (G.c f244) (G.d f147) (G.d f130)
  have f1265 : G.Pos (G.R (G.R a)) w f := G.gpp (G.c f1260) (G.d f208) (G.c f245) (G.d f147) (G.d f130)
  have f1266 : G.Pos u v (G.R (G.R a)) := G.gpq ruv.u0 f924 (G.d f1258) quv.t1 (G.d f131)
  have f1267 : G.Pos u w (G.R (G.R a)) := G.gpq ruw.u0 f924 (G.d f1258) quw.t1 (G.d f131)
  have f1268 : G.Pos u f (G.R (G.R b)) := G.gpq ruf.u0 f1179 (G.d cu.c3) quf.t1 (G.d f131)
  have f1270 : G.Pos (G.R (G.R a)) (G.R (G.R u)) v := G.gpp f974 (G.c f134) f1215 (G.d f1008) (G.d f1010)
  have f1273 : G.Pos v w (G.R (G.R a)) := G.gpq rvw.u0 (G.d f134) (G.d f1259) (G.d bdvw.u0) (G.d rdv.u0)
  have f1276 : G.Pos (G.R (G.R a)) (G.R (G.R u)) w := G.gpp f974 (G.c f135) f1215 (G.d f1143) (G.d f1010)
  have f1281 : G.Pos e (G.R (G.R a)) (G.R (G.R f)) := G.gpq (G.d f136) (G.c f794) f1060 (G.c f1235) bdve.u2
  have f1282 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f143
  have f1285 : G.Pos (G.R b) (G.R e) a := G.gpq f584 (G.d f928) f1206 f186 f143
  have f1286 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f928 (G.d f602) (G.c f910) (G.d f143) (G.d f81)
  have f1287 : G.Pos (G.R (G.R b)) u (G.R d) := G.gpq (G.d f940) (G.d f143) f1286 (G.d f1174) f928
  have f1289 : G.Pos (G.R (G.R b)) a (G.R (G.R w)) := G.gpp f928 (G.c f640) f1286 (G.d f927) (G.d f143)
  have f1292 : G.Pos (G.R (G.R b)) b (G.R (G.R v)) := G.gpp (G.c f851) (G.c f494) (G.c f1243) (G.d f926) (G.d f143)
  have f1293 : G.Pos (G.R (G.R b)) b (G.R (G.R w)) := G.gpp (G.c f851) (G.c f640) (G.c f1243) (G.d f927) (G.d f143)
  have f1297 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R w)) := G.gpp (G.c f852) (G.c f640) (G.c f604) (G.d f927) (G.d f143)
  have f1303 : G.Pos (G.R (G.R b)) (G.R v) (G.R (G.R v)) := G.gpp (G.c f853) (G.c f494) (G.c f492) (G.d f926) (G.d f143)
  have f1321 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R u) := G.gpp (G.c f1281) (G.d f243) (G.c f681) (G.d f177) (G.c f155)
  have f1322 : G.Pos (G.R u) (G.R (G.R f)) f := G.gpq f467 (G.c buef.v0) (G.d f160) (G.c f1053) (G.d f159)
  have f1323 : G.Pos f d (G.R (G.R f)) := G.gpq budf.v0 (G.d f1142) (G.d f1322) (G.d rdf.v0) (G.c f160)
  have f1324 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f165
  have f1326 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f1324 (G.d f165) (G.c f871) (G.c f166) f919
  have f1328 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpq hab.t1 (G.d f1324) (G.d f267) (G.d f166) f1226
  have f1329 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq (G.d f61) (G.d f1324) f1328 (G.c f915) (G.d f166)
  have f1330 : G.Pos a (G.R u) (G.R (G.R d)) := G.gpq (G.d f194) (G.d f1324) f1328 (G.c f916) (G.d f166)
  have f1332 : G.Pos a (G.R v) (G.R (G.R d)) := G.gpq (G.d f196) (G.d f1324) f1328 (G.c f917) (G.d f166)
  have f1333 : G.Pos a (G.R d) (G.R (G.R v)) := G.gpq (G.d f198) (G.d f1094) f1225 (G.c f919) (G.d f166)
  have f1334 : G.Pos a (G.R e) (G.R (G.R v)) := G.gpq (G.d f199) (G.d f1094) f1225 (G.c f920) (G.d f166)
  have f1337 : G.Pos a (G.R d) (G.R (G.R w)) := G.gpq (G.d f198) (G.d f1199) (G.c f1239) (G.c f919) (G.d f166)
  have f1338 : G.Pos a (G.R e) (G.R (G.R w)) := G.gpq (G.d f199) (G.d f1199) (G.c f1239) (G.c f920) (G.d f166)
  have f1340 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f198) (G.d f1324) f1328 (G.c f919) (G.d f166)
  have f1341 : G.Pos a (G.R e) (G.R (G.R d)) := G.gpq (G.d f199) (G.d f1324) f1328 (G.c f920) (G.d f166)
  have f1342 : G.Pos a (G.R f) (G.R (G.R d)) := G.gpq (G.d f222) (G.d f1324) f1328 (G.c f921) (G.d f166)
  have f1344 : G.Pos (G.R a) (G.R (G.R u)) u := G.gpq (G.d f1095) (G.d cu.c2) f193 (G.c f1007) f166
  have f1345 : G.Pos (G.R a) (G.R (G.R d)) u := G.gpq (G.d f1326) (G.d cu.c2) f193 (G.c f1328) f166
  have f1348 : G.Pos (G.R (G.R a)) (G.R (G.R d)) b := G.gpp f1324 (G.c f82) f1326 (G.d f1226) (G.c f166)
  have f1349 : G.Pos (G.R (G.R a)) (G.R (G.R b)) u := G.gpp f910 (G.c f193) f900 (G.d f1009) (G.c f166)
  have f1350 : G.Pos (G.R (G.R a)) (G.R (G.R u)) u := G.gpp f974 (G.c f193) f1095 (G.d f1009) (G.c f166)
  have f1352 : G.Pos (G.R (G.R a)) (G.R (G.R w)) u := G.gpp f1199 (G.c f193) f1202 (G.d f1009) (G.c f166)
  have f1353 : G.Pos (G.R (G.R a)) (G.R (G.R d)) u := G.gpp f1324 (G.c f193) f1326 (G.d f1009) (G.c f166)
  have f1360 : G.Pos (G.R (G.R a)) (G.R (G.R d)) e := G.gpp f1324 (G.c f172) f1326 (G.d f1145) (G.c f166)
  have f1361 : G.Pos (G.R (G.R a)) (G.R (G.R d)) f := G.gpp f1324 (G.c f175) f1326 (G.d f1228) (G.c f166)
  have f1363 : G.Pos a d (G.R (G.R d)) := G.gpq f57 f1332 (G.d f267) (G.d f167) (G.d f85)
  have f1364 : G.Pos a u (G.R (G.R d)) := G.gpq lud.u0 f1332 f1363 f218 (G.d f167)
  have f1365 : G.Pos (G.R v) (G.R (G.R d)) d := G.gpp (G.c f1332) (G.d f139) (G.c f480) (G.c f167) (G.c f196)
  have f1366 : G.Pos (G.R v) (G.R (G.R d)) b := G.gpp (G.c f1332) (G.d rdv.u1) f1365 (G.c f85) (G.c f167)
  have f1367 : G.Pos (G.R v) (G.R b) (G.R (G.R d)) := G.gpn f1365 (G.d f150) (G.c f1332) (G.d rdv.v1) (G.c f167)
  have f1376 : G.Pos d (G.R (G.R d)) b := G.gpq (G.d f1365) (G.d f57) (G.c rdv.u1) (G.c f1363) f167
  have f1385 : G.Pos d (G.R f) (G.R (G.R d)) := G.gpp bdvf.v1 (G.c f1363) f169 (G.d f1365) f167
  have f1392 : G.Pos (G.R e) (G.R (G.R f)) a := G.gpp f782 (G.c f168) f812 (G.c f1338) (G.c f571)
  have f1395 : G.Pos (G.R f) (G.R (G.R d)) b := G.gpp (G.c f1342) (G.d rdf.u1) (G.c f1385) (G.c f88) (G.c f169)
  have f1409 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f171
  have f1411 : G.Pos e (G.R b) (G.R (G.R d)) := G.gpq (G.d f63) (G.d f1360) lde.v2 (G.d f155) (G.d f172)
  have f1417 : G.Pos f (G.R (G.R d)) b := G.gpm (G.c f147) ldf.v2 (G.d f1361) (G.d cf.d1) (G.d f175)
  have f1420 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f186
  have f1424 : G.Pos (G.R b) (G.R (G.R d)) u := G.gpp (G.c f1329) (G.c f189) (G.c f1411) (G.d f72) (G.d f76)
  have f1425 : G.Pos (G.R b) (G.R (G.R d)) b := G.gpp f1424 (G.d ce.d2) (G.c f1411) (G.c f907) (G.c f189)
  have f1427 : G.Pos u (G.R u) (G.R (G.R d)) := G.gpq que.t1 (G.d f1424) bude.u2 (G.d f234) (G.d f189)
  have f1429 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f192
  have f1430 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R a) := G.gpp f1429 (G.d f192) (G.c f610) (G.c f166) f920
  have f1432 : G.Pos (G.R (G.R a)) (G.R (G.R e)) u := G.gpp f1429 (G.c f193) f1430 (G.d f1009) (G.c f166)
  have f1433 : G.Pos (G.R (G.R a)) (G.R (G.R e)) b := G.gpp f1432 (G.c f82) f1430 (G.c f1258) (G.c f193)
  have f1439 : G.Pos u (G.R a) (G.R (G.R e)) := G.gpq (G.c f65) (G.d f1432) rue.u2 (G.d f193) (G.d f1258)
  have f1440 : G.Pos u (G.R b) (G.R (G.R e)) := G.gpq (G.d f78) (G.d f1432) f1439 (G.d f922) (G.d f193)
  have f1445 : G.Pos u (G.R d) (G.R (G.R w)) := G.gpq (G.d f203) (G.d f1352) (G.c f1240) (G.d f248) (G.d f193)
  have f1450 : G.Pos (G.R a) (G.R u) (G.R (G.R e)) := G.gpp f94 (G.c f1103) (G.c luv.v1) (G.d f1430) f195
  have f1453 : G.Pos (G.R d) (G.R (G.R e)) a := G.gpp f538 (G.c f198) f656 (G.c f1333) f601
  have f1454 : G.Pos (G.R d) (G.R (G.R f)) a := G.gpp f572 (G.c f198) f878 (G.c f1333) f601
  have f1456 : G.Pos a (G.R a) (G.R (G.R f)) := G.gpq hab.t1 (G.d f1392) (G.d f89) (G.d f199) (G.d f86)
  have f1457 : G.Pos a (G.R b) (G.R (G.R f)) := G.gpq (G.d f61) (G.d f1392) f1456 (G.d f1285) (G.d f199)
  have f1460 : G.Pos a (G.R w) (G.R (G.R f)) := G.gpq (G.d f197) (G.d f1392) f1456 (G.d f965) (G.d f199)
  have f1461 : G.Pos a (G.R f) (G.R (G.R f)) := G.gpq (G.d f222) (G.d f1392) f1456 (G.d f1157) (G.d f199)
  have f1462 : G.Pos (G.R a) (G.R (G.R f)) u := G.gpq (G.d f801) (G.d cu.c2) f204 (G.c f1456) f199
  have f1464 : G.Pos (G.R e) (G.R (G.R f)) u := G.gpp f1392 (G.c f204) f801 (G.d f221) (G.c f199)
  have f1465 : G.Pos (G.R a) (G.R (G.R e)) d := G.gpq f1450 (G.c lud.v0) (G.c lud.v1) (G.c f1439) f200
  have f1472 : G.Pos u (G.R b) (G.R (G.R f)) := G.gpq (G.d f78) (G.d f1464) (G.d f1462) f1178 (G.d f204)
  have f1474 : G.Pos a (G.R w) (G.R (G.R e)) := G.gpq (G.d f205) (G.d f1429) (G.d f1034) (G.c f918) f1145
  have f1475 : G.Pos a u (G.R (G.R e)) := G.gpq lue.u0 f1474 (G.d f1034) f219 (G.d f205)
  have f1476 : G.Pos a u (G.R (G.R f)) := G.gpq lue.u0 f1460 (G.d f1035) f219 (G.d f205)
  have f1477 : G.Pos a (G.R u) (G.R (G.R e)) := G.gpq lue.u1 f1474 (G.d f1034) (G.d f319) (G.d f205)
  have f1481 : G.Pos a (G.R f) (G.R (G.R e)) := G.gpq (G.d f206) (G.d f1429) (G.d f1034) (G.c f921) f1145
  have f1482 : G.Pos a (G.R b) (G.R (G.R e)) := G.gpq f76 f1481 (G.d f1034) (G.c f1154) (G.d f206)
  have f1483 : G.Pos (G.R (G.R b)) a (G.R (G.R f)) := G.rotP rfl (G.cube a).symm rfl f207
  have f1485 : G.Pos (G.R (G.R b)) (G.R (G.R f)) b := G.rotP rfl rfl (G.cube b).symm f212
  have f1486 : G.Pos u f (G.R (G.R f)) := G.gpq ruf.u0 f1472 ruf.u2 (G.d f213) (G.d f907)
  have f1489 : G.Pos f (G.R (G.R f)) a := G.gpq (G.d f1142) (G.c luf.u0) (G.c f77) (G.c f1486) f213
  have f1494 : G.Pos (G.R (G.R a)) (G.R (G.R f)) a := G.rotP rfl rfl (G.cube a).symm f216
  have f1495 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpq cu.c2 f1477 f1475 (G.d f194) f217
  have f1496 : G.Pos a (G.R e) (G.R (G.R e)) := G.gpq f221 (G.d f1453) f1475 (G.c f973) f220
  have f1497 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R (G.R u)) := G.rotP rfl rfl rfl f224
  have f1498 : G.Pos (G.R (G.R d)) a (G.R (G.R u)) := G.rotP rfl (G.cube a).symm rfl f230
  have f1504 : G.Pos (G.R (G.R u)) (G.R (G.R b)) b := G.gpn (G.c f1250) (G.c f605) (G.c f532) (G.d f936) (G.d f240)
  have f1505 : G.Pos (G.R (G.R u)) (G.R (G.R d)) b := G.gpn (G.c f1250) (G.c f272) (G.c f532) (G.d f1497) (G.d f240)
  have f1506 : G.Pos (G.R (G.R u)) (G.R (G.R b)) u := G.gpn (G.c f1350) (G.c f605) (G.c f1210) (G.d f936) (G.d f240)
  have f1507 : G.Pos (G.R (G.R u)) (G.R (G.R b)) v := G.gpn (G.c f1270) (G.c f605) (G.c f534) (G.d f936) (G.d f240)
  have f1508 : G.Pos (G.R (G.R u)) (G.R (G.R b)) w := G.gpn (G.c f1276) (G.c f605) f436 (G.d f936) (G.d f240)
  have f1513 : G.Pos (G.R (G.R u)) (G.R (G.R d)) u := G.gpn (G.c f1350) (G.c f272) (G.c f1210) (G.d f1497) (G.d f240)
  have f1514 : G.Pos (G.R (G.R u)) (G.R (G.R d)) v := G.gpn (G.c f1270) (G.c f272) (G.c f534) (G.d f1497) (G.d f240)
  have f1515 : G.Pos (G.R (G.R u)) (G.R (G.R d)) w := G.gpn (G.c f1276) (G.c f272) f436 (G.d f1497) (G.d f240)
  have f1517 : G.Pos (G.R (G.R u)) (G.R (G.R d)) e := G.gpn (G.c f1254) (G.c f272) f401 (G.d f1497) (G.d f240)
  have f1520 : G.Pos (G.R (G.R a)) (G.R (G.R f)) v := G.gpp f1494 (G.c f244) f1321 (G.d f1008) f916
  have f1521 : G.Pos (G.R (G.R a)) (G.R (G.R f)) b := G.gpp f1520 (G.d f130) f1321 (G.c f1259) (G.c f244)
  have f1524 : G.Pos (G.R (G.R a)) (G.R (G.R f)) u := G.gpp f1494 (G.c f248) (G.c f1209) (G.d f1009) f919
  have f1526 : G.Pos b (G.R (G.R u)) u := G.gpq (G.d f249) cu.c3 (G.d f65) (G.d f1504) f979
  have f1527 : G.Pos b (G.R (G.R u)) v := G.gpq (G.d f249) cv.c3 (G.d f66) (G.d f1504) f979
  have f1529 : G.Pos b (G.R (G.R u)) (G.R (G.R e)) := G.gpq (G.d f249) (G.d f1420) f126 (G.d f1504) f979
  have f1530 : G.Pos b (G.R (G.R u)) (G.R (G.R f)) := G.gpq (G.d f249) (G.d f1485) f128 (G.d f1504) f979
  have f1533 : G.Pos (G.R (G.R u)) u d := G.gpp (G.c f1526) (G.d lud.v2) (G.c f1344) (G.c f491) (G.c f249)
  have f1545 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl f250
  have f1546 : G.Pos u v (G.R (G.R u)) := G.gpq ruv.u0 (G.d f1019) (G.d f1526) f251 ruw.u1
  have f1547 : G.Pos (G.R (G.R b)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f256
  have f1550 : G.Pos (G.R (G.R d)) (G.R b) (G.R (G.R b)) := G.gpq (G.c f1425) (G.d f1545) (G.c f1282) (G.d f265) (G.c f1505)
  have f1552 : G.Pos b (G.R (G.R w)) (G.R (G.R d)) := G.gpp (G.c f1293) f267 f92 (G.d f1282) (G.d f925)
  have f1554 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R b)) := G.gpm (G.c f1282) (G.d f1328) (G.d f268) (G.d f1204) (G.c f267)
  have f1556 : G.Pos (G.R (G.R d)) (G.R u) (G.R (G.R b)) := G.gpm (G.c f1282) (G.d f1330) (G.d rud.v2) (G.d f1204) (G.c f267)
  have f1557 : G.Pos (G.R (G.R d)) (G.R v) (G.R (G.R b)) := G.gpm (G.c f1282) (G.d f1332) (G.c f1366) (G.d f1204) (G.c f267)
  have f1559 : G.Pos (G.R (G.R d)) d (G.R (G.R b)) := G.gpm (G.c f1282) (G.d f1363) (G.c f1376) (G.d f1204) (G.c f267)
  have f1562 : G.Pos (G.R (G.R d)) f (G.R (G.R b)) := G.gpm (G.c f1282) (G.d ldf.u2) (G.c f1417) (G.d f1204) (G.c f267)
  have f1563 : G.Pos (G.R (G.R d)) (G.R f) (G.R (G.R b)) := G.gpm (G.c f1282) (G.d f1342) (G.c f1395) (G.d f1204) (G.c f267)
  have f1576 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R d)) := G.rotP rfl rfl rfl f279
  have f1577 : G.Pos (G.R (G.R v)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f281
  have f1578 : G.Pos v w (G.R (G.R u)) := G.gpq rvw.u0 (G.d f282) (G.d f1527) (G.d buvw.v0) (G.d ruv.v0)
  have f1579 : G.Pos (G.R (G.R u)) u w := G.gpp (G.d f1546) (G.c f315) f1533 (G.d f1578) (G.c f283)
  have f1582 : G.Pos (G.R u) (G.R (G.R w)) (G.R (G.R d)) := G.gpq (G.d f726) (G.c f1556) f284 (G.c f1297) f937
  have f1583 : G.Pos (G.R v) (G.R (G.R v)) (G.R (G.R d)) := G.gpp (G.c f1303) (G.c f284) f527 (G.c f1557) (G.c f937)
  have f1585 : G.Pos (G.R (G.R u)) (G.R (G.R v)) a := G.gpp f1576 (G.c f957) (G.c f364) (G.d f1498) (G.c f286)
  have f1593 : G.Pos (G.R (G.R u)) (G.R (G.R v)) e := G.gpp f1576 (G.c f372) (G.c f364) f1517 (G.c f286)
  have f1596 : G.Pos (G.R (G.R d)) (G.R b) (G.R (G.R v)) := G.gpq (G.d f1367) (G.d f1576) (G.d f1583) (G.d f265) (G.d f286)
  have f1600 : G.Pos e (G.R (G.R u)) (G.R (G.R w)) := G.gpq (G.d f295) (G.c f761) f1051 (G.d f1593) buve.v2
  have f1601 : G.Pos (G.R (G.R u)) (G.R (G.R w)) d := G.gpp (G.c f1600) (G.c f298) (G.c f727) (G.c f301) (G.c f372)
  have f1602 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl f299
  have f1603 : G.Pos (G.R (G.R e)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f300
  have f1611 : G.Pos (G.R (G.R u)) (G.R (G.R e)) u := G.gpp f1602 (G.c f1068) (G.c f413) f1513 (G.c f304)
  have f1615 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R u) := G.gpp f1601 (G.d f309) (G.c f776) (G.c f273) (G.c f311)
  have f1617 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R d)) := G.rotP rfl rfl rfl f312
  have f1618 : G.Pos (G.R (G.R w)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f314
  have f1622 : G.Pos (G.R (G.R u)) (G.R (G.R w)) a := G.gpp f1617 (G.c f969) (G.c f450) (G.d f1498) (G.c f318)
  have f1625 : G.Pos (G.R (G.R u)) (G.R (G.R w)) u := G.gpp f1617 (G.c f1019) (G.c f450) f1513 (G.c f318)
  have f1630 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl f326
  have f1631 : G.Pos (G.R (G.R f)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f327
  have f1632 : G.Pos (G.R f) (G.R (G.R d)) (G.R b) := G.gpq (G.c f1563) (G.d f465) (G.c f212) (G.c f329) (G.d f929)
  have f1635 : G.Pos (G.R (G.R u)) (G.R (G.R f)) u := G.gpp f1630 (G.c f1075) (G.c f475) f1513 (G.c f331)
  have f1636 : G.Pos (G.R (G.R u)) (G.R (G.R f)) v := G.gpp f1630 (G.c f395) (G.c f475) f1514 (G.c f331)
  have f1637 : G.Pos (G.R (G.R u)) (G.R (G.R f)) w := G.gpp f1630 (G.c f461) (G.c f475) f1515 (G.c f331)
  have f1648 : G.Pos (G.R (G.R v)) (G.R (G.R u)) (G.R (G.R e)) := G.gpm (G.d f538) (G.d f357) (G.d f607) (G.c f701) (G.d f493)
  have f1649 : G.Pos (G.R (G.R v)) (G.R (G.R u)) (G.R (G.R f)) := G.gpm (G.d f572) (G.d f357) (G.d f607) (G.c f739) (G.d f493)
  have f1650 : G.Pos (G.R (G.R v)) (G.R (G.R e)) (G.R (G.R d)) := G.gpn (G.c f1576) (G.c f701) (G.d f1596) f1648 (G.d f357)
  have f1651 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R (G.R d)) := G.gpn (G.c f1576) (G.c f739) (G.d f1596) f1649 (G.d f357)
  have f1677 : G.Pos (G.R (G.R v)) (G.R (G.R f)) a := G.gpn (G.c f1585) (G.c f810) (G.d f1334) f1649 (G.d f377)
  have f1687 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl f402
  have f1688 : G.Pos (G.R (G.R b)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f403
  have f1689 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R b)) := G.gpq (G.d f1137) (G.d f1687) (G.c f1420) (G.d f407) (G.d f1529)
  have f1691 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R e)) := G.rotP rfl rfl rfl f422
  have f1692 : G.Pos (G.R (G.R w)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f423
  have f1693 : G.Pos (G.R (G.R e)) (G.R w) (G.R (G.R b)) := G.gpq (G.c f1026) (G.d f1687) (G.c f1420) (G.d f426) (G.d f1529)
  have f1694 : G.Pos (G.R (G.R e)) (G.R f) (G.R (G.R b)) := G.gpq (G.d f1031) (G.d f1687) f1693 (G.d f432) (G.d f426)
  have f1696 : G.Pos (G.R (G.R f)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f429
  have f1697 : G.Pos (G.R (G.R e)) (G.R u) (G.R (G.R b)) := G.gpq (G.d rue.v2) f1694 (G.c f1420) (G.d f430) (G.c f1082)
  have f1698 : G.Pos (G.R (G.R e)) (G.R v) (G.R (G.R b)) := G.gpq (G.c f704) f1694 f1697 (G.d f556) (G.d f430)
  have f1699 : G.Pos (G.R f) (G.R (G.R e)) (G.R b) := G.gpq (G.c f1694) (G.d f465) (G.c f212) (G.c f430) (G.d f929)
  have f1702 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R e)) := G.gpp f927 (G.c f404) (G.c f438) (G.c f1689) f852
  have f1709 : G.Pos (G.R (G.R w)) (G.R (G.R u)) (G.R (G.R f)) := G.gpm (G.d f665) (G.d f445) (G.d f695) (G.c f815) (G.d f638)
  have f1712 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R (G.R e)) := G.gpn (G.c f1691) (G.c f815) (G.c f1702) f1709 (G.d f445)
  have f1720 : G.Pos (G.R (G.R w)) (G.R (G.R f)) a := G.gpn (G.c f1622) (G.c f821) (G.c f1156) f1709 (G.d f457)
  have f1724 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl f465
  have f1725 : G.Pos (G.R (G.R b)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f466
  have f1726 : G.Pos (G.R (G.R f)) (G.R b) (G.R (G.R b)) := G.gpq (G.d f1138) (G.d f1724) (G.c f1485) (G.d f471) (G.d f1530)
  have f1730 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R (G.R d)) := G.rotP rfl rfl rfl f478
  have f1731 : G.Pos (G.R (G.R v)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f479
  have f1737 : G.Pos (G.R (G.R b)) (G.R (G.R d)) v := G.rotP rfl rfl (G.cube v).symm f493
  have f1738 : G.Pos (G.R (G.R d)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f494
  have f1739 : G.Pos (G.R b) (G.R f) (G.R (G.R f)) := G.gpp f212 f497 f496 (G.c f1726) f853
  have f1753 : G.Pos (G.R (G.R d)) (G.R (G.R e)) a := G.gpm (G.d f1731) (G.d f599) (G.d f1650) (G.d f1340) (G.d f524)
  have f1754 : G.Pos (G.R (G.R d)) (G.R (G.R f)) a := G.gpm (G.d f1731) (G.d f691) (G.d f1651) (G.d f1340) (G.d f524)
  have f1755 : G.Pos (G.R (G.R b)) (G.R (G.R e)) d := G.gpp f1420 (G.c f533) (G.c f589) (G.d f949) (G.c f1243)
  have f1756 : G.Pos (G.R (G.R b)) (G.R (G.R f)) d := G.gpp f1485 (G.c f533) (G.c f677) (G.d f949) (G.c f1243)
  have f1759 : G.Pos (G.R (G.R e)) (G.R (G.R d)) v := G.rotP rfl rfl (G.cube v).symm f537
  have f1764 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R a) := G.gpp f1759 (G.c f656) (G.c f599) (G.d f1103) (G.c f542)
  have f1765 : G.Pos (G.R (G.R e)) (G.R (G.R d)) b := G.gpp f1759 (G.c f1244) (G.c f599) (G.d rve.u2) (G.c f542)
  have f1766 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R b) := G.gpp f1759 (G.d f586) (G.c f599) (G.d f1134) (G.c f542)
  have f1767 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R u) := G.gpp f1759 (G.c f658) (G.c f599) (G.d f1107) (G.c f542)
  have f1776 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R b)) := G.gpq (G.c f1465) f1698 (G.c f1755) (G.d f672) (G.c f554)
  have f1782 : G.Pos (G.R (G.R f)) (G.R (G.R d)) v := G.rotP rfl rfl (G.cube v).symm f565
  have f1786 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R a) := G.gpp f1782 (G.c f878) (G.c f691) (G.d f1104) (G.c f575)
  have f1787 : G.Pos (G.R (G.R f)) (G.R (G.R d)) b := G.gpp f1782 (G.c f1245) (G.c f691) (G.d rvf.u2) (G.c f575)
  have f1788 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R b) := G.gpp f1782 (G.d f675) (G.c f691) (G.d f1135) (G.c f575)
  have f1797 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f584
  have f1800 : G.Pos (G.R (G.R b)) (G.R (G.R e)) f := G.gpp f1420 (G.c f679) (G.c f589) (G.d f976) (G.c f1243)
  have f1807 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R w)) := G.gpm (G.d f1702) (G.c f1432) (G.d f593) (G.d f1692) (G.d f1440)
  have f1812 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R a) := G.gpp f1485 (G.c f600) (G.c f677) (G.d f979) (G.c f1243)
  have f1815 : G.Pos (G.R (G.R w)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f614
  have f1816 : G.Pos (G.R (G.R w)) a (G.R (G.R e)) := G.gpp (G.d f1229) (G.c f618) (G.d f1337) f1692 (G.d f1445)
  have f1817 : G.Pos (G.R (G.R e)) (G.R (G.R f)) a := G.gpm (G.d f1816) (G.d f627) (G.d f1712) (G.c f1453) (G.d f618)
  have f1818 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R d)) := G.gpm (G.d f1815) (G.d f627) (G.d f1712) (G.c f599) (G.d f618)
  have f1825 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f673
  have f1826 : G.Pos (G.R (G.R b)) (G.R (G.R f)) f := G.gpp f1485 (G.c f679) (G.c f677) (G.d f976) (G.c f1243)
  have f1830 : G.Pos (G.R (G.R b)) v (G.R (G.R e)) := G.rotP rfl (G.cube v).symm rfl f700
  have f1833 : G.Pos (G.R (G.R b)) v (G.R (G.R f)) := G.rotP rfl (G.cube v).symm rfl f738
  have f1834 : G.Pos (G.R (G.R b)) (G.R (G.R e)) w := G.rotP rfl rfl (G.cube w).symm f756
  have f1835 : G.Pos (G.R (G.R e)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f757
  have f1837 : G.Pos (G.R (G.R f)) (G.R (G.R e)) w := G.rotP rfl rfl (G.cube w).symm f781
  have f1840 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R a) := G.gpp f1837 (G.c f801) (G.c f799) (G.c f1115) (G.c f784)
  have f1841 : G.Pos (G.R (G.R f)) (G.R (G.R e)) b := G.gpp f1837 (G.c f1124) (G.c f799) (G.d rwf.u2) (G.c f784)
  have f1842 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R b) := G.gpp f1837 (G.d f790) (G.c f799) (G.d f1149) (G.c f784)
  have f1850 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f785
  have f1851 : G.Pos (G.R (G.R b)) w (G.R (G.R f)) := G.rotP rfl (G.cube w).symm rfl f814
  have f1852 : G.Pos (G.R (G.R y)) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl f823
  have f1853 : G.Pos (G.R (G.R y)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f824
  have f1854 : G.Pos (G.R (G.R y)) y (G.R a) := G.rotP rfl (G.cube y).symm rfl f825
  have f1855 : G.Pos (G.R (G.R y)) y (G.R (G.R b)) := G.rotP rfl (G.cube y).symm rfl f826
  have f1856 : G.Pos (G.R (G.R y)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f827
  have f1857 : G.Pos (G.R (G.R y)) y (G.R b) := G.rotP rfl (G.cube y).symm rfl f828
  have f1858 : G.Pos (G.R (G.R y)) y (G.R (G.R u)) := G.rotP rfl (G.cube y).symm rfl f829
  have f1859 : G.Pos (G.R (G.R y)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f830
  have f1860 : G.Pos (G.R (G.R y)) y (G.R u) := G.rotP rfl (G.cube y).symm rfl f831
  have f1862 : G.Pos (G.R (G.R y)) y v := G.rotP rfl (G.cube y).symm (G.cube v).symm f833
  have f1865 : G.Pos (G.R (G.R y)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f836
  have f1867 : G.Pos (G.R (G.R y)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f838
  have f1868 : G.Pos (G.R (G.R y)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f839
  have f1869 : G.Pos (G.R (G.R y)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f840
  have f1870 : G.Pos (G.R (G.R y)) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl f841
  have f1871 : G.Pos (G.R (G.R y)) y e := G.rotP rfl (G.cube y).symm (G.cube e).symm f842
  have f1873 : G.Pos (G.R (G.R y)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f844
  have f1874 : G.Pos (G.R (G.R y)) y f := G.rotP rfl (G.cube y).symm (G.cube f).symm f845
  have f1875 : G.Pos (G.R (G.R y)) y (G.R f) := G.rotP rfl (G.cube y).symm rfl f846
  rcases G.gp ma (G.memR ma) my (rne01 na) (Dis.n00 disay) (Dis.n10 disay) with h | h
  · have h1876 := h
    have f1877 : G.Pos (G.R a) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl h1876
    have f1878 : G.Pos (G.R (G.R a)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f1877
    have g1879 : G.Pos a u y := by
      rcases G.gp ma mu my (Dis.n00 disau) (Dis.n00 disay) (Dis.n00 disuy) with h | h
      · exact h
      · exfalso
        have f10823 : G.Pos (G.R a) (G.R y) (G.R u) := G.rotP rfl rfl rfl h
        have f10824 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1009 (G.d f166) h cu.c2
        have f10825 : G.Pos a y b := G.gpn hab.t1 h cu.c1 h1876 cu.c2
        have f10828 : G.Pos a (G.R u) y := G.gpm h1876 f217 (G.d f194) h cu.c2
        have f10830 : G.Pos a y v := G.gpn cv.c2 h luv.u0 h1876 cu.c2
        have f10833 : G.Pos a y w := G.gpn cw.c2 h luw.u0 h1876 cu.c2
        have f10842 : G.Pos a y f := G.gpn cf.d3 h luf.u0 h1876 cu.c2
        have f10865 : G.Pos (G.R a) a (G.R y) := G.gpm f1877 f194 f166 f10823 f94
        have f10879 : G.Pos (G.R a) (G.R u) y := G.gpn (G.d ta.t1) f194 (G.c h1876) f10823 f10865
        have f10919 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f10824) ta.t2 (G.c f10825) ta.t0
        have f10926 : G.Pos b u y := G.gpq f1258 (G.d f10825) (G.c f10919) (G.c cu.c1) (G.c f1226)
        have f10928 : G.Pos b v y := G.gpq f1259 (G.d f10825) (G.c f10919) (G.c cv.c1) (G.c f1226)
        have f10930 : G.Pos b w y := G.gpq f1260 (G.d f10825) (G.c f10919) (G.c cw.c1) (G.c f1226)
        have f10977 : G.Pos (G.R u) y v := G.gpp (G.c f10828) (G.d luv.v1) (G.c f10879) (G.d luv.u1) (G.c f194)
        have f10979 : G.Pos (G.R u) y w := G.gpp (G.c f10828) (G.d luw.v1) (G.c f10879) (G.d luw.u1) (G.c f194)
        have f10985 : G.Pos (G.R u) y f := G.gpp (G.c f10828) (G.d luf.v1) (G.c f10879) (G.d luf.u1) (G.c f194)
        have f10988 : G.Pos y v (G.R a) := G.gpp (G.c f10830) (G.d f10879) (G.c f10977) (G.d h1876) (G.d f10828)
        have f10990 : G.Pos y w (G.R a) := G.gpp (G.c f10833) (G.d f10879) (G.c f10979) (G.d h1876) (G.d f10828)
        have f10996 : G.Pos y f (G.R a) := G.gpp (G.c f10842) (G.d f10879) (G.c f10985) (G.d h1876) (G.d f10828)
        have f11005 : G.Pos v u y := G.gpq luv.v0 (G.d f10830) (G.c f10988) (G.c luv.u0) (G.c cv.c2)
        have f11007 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.c f10988) (G.d f10830) (G.d lvw.v0) (G.c cv.c2)
        have f11013 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.c f10988) (G.d f10830) (G.d lvf.v0) (G.c cv.c2)
        have f11017 : G.Pos y w u := G.gpp (G.c f11007) (G.c h) (G.c f10833) (G.d f11005) (G.c f10830)
        have f11019 : G.Pos y f u := G.gpp (G.c f11013) (G.c h) (G.c f10842) (G.d f11005) (G.c f10830)
        have f11059 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.c f10990) (G.d f10833) (G.d lwf.v0) (G.c cw.c2)
        have f11115 : G.Pos f y b := G.gpm (G.c f59) (G.c f10996) (G.d f10842) (G.d cf.d1) (G.c cf.d3)
        exact G.no7 ma my mb mf mw mv mu
          ⟨f10825, f10842, f10833, f10830, h, (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.c f11115), (G.d f10930), (G.d f10928), (G.d f10926), (G.c f11059), (G.c f11013), f11019, (G.c f11007), f11017, (G.d f11005), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f1880 : G.Pos (G.R a) (G.R u) (G.R y) := G.rotP rfl rfl rfl g1879
    have f1881 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1880
    have g1882 : G.Pos a v y := by
      rcases G.gp ma mv my (Dis.n00 disav) (Dis.n00 disay) (Dis.n00 disvy) with h | h
      · exact h
      · exfalso
        have f10297 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1008 (G.d f166) h cv.c2
        have f10298 : G.Pos a y b := G.gpn hab.t1 h cv.c1 h1876 cv.c2
        have f10300 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f942 f1006 h cv.c2
        have f10309 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 ldv.u2 f1328 h cv.c2
        have f10312 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 (G.d f1194) f1495 h cv.c2
        have f10315 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1195) f1456 h cv.c2
        have f10391 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f10297) ta.t2 (G.c f10298) ta.t0
        have f10395 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1249) (G.d f10298) (G.c f10391) (G.d f925) (G.c f1226)
        have f10402 : G.Pos b (G.R (G.R d)) y := G.gpq (G.d f1348) (G.d f10298) (G.c f10391) f267 (G.c f1226)
        have f10403 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1433) (G.d f10298) (G.c f10391) f87 (G.c f1226)
        have f10426 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f10300) (G.c cu.c3) (G.c f10395) (G.d f940) f925
        have f10427 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f10300) f1282 (G.c f10395) f1204 f925
        have f10428 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f10300) f1420 (G.c f10395) f1409 f925
        have f10429 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f10300) f1485 (G.c f10395) f1483 f925
        have f10530 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f10309) (G.d rud.u2) (G.c f10402) (G.d f1364) (G.c f267)
        have f10531 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f10402) f1753 (G.c f10309) (G.c f1765) (G.c f267)
        have f10532 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f10402) f1754 (G.c f10309) (G.c f1787) (G.c f267)
        have f10541 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f10531) (G.d f10312) (G.c f10530) (G.d f10309)
        have f10542 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f10532) (G.d f10315) (G.c f10530) (G.d f10309)
        have f10548 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f10403) f1817 (G.c f10312) (G.c f1841) (G.c f87)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1364, f1475, f1476, f940, g1879, (G.d f1753), (G.d f1754), (G.c f1204), f10309, (G.d f1817), (G.c f1409), f10312, (G.c f1483), f10315, f10300, (G.c f1603), (G.c f1631), (G.c f1547), (G.d f10530), (G.c f1696), (G.c f1688), (G.c f10541), (G.c f1725), (G.c f10542), (G.d f10426), (G.d f1818), (G.c f1797), f10531, (G.c f1825), f10532, (G.d f10427), (G.c f1850), f10548, (G.d f10428), (G.d f10429)⟩
    have f1883 : G.Pos (G.R a) (G.R v) (G.R y) := G.rotP rfl rfl rfl g1882
    have f1884 : G.Pos a d y := G.gpq ldv.u0 h1876 g1882 cd.d3 cv.c2
    have f1885 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1883
    have f1886 : G.Pos (G.R a) (G.R d) (G.R y) := G.gpq f478 f1877 f1883 f165 f103
    have f1887 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f1730 f1878 f1885 f1324 f1094
    have g1888 : G.Pos a w y := by
      rcases G.gp ma mw my (Dis.n00 disaw) (Dis.n00 disay) (Dis.n00 diswy) with h | h
      · exact h
      · exfalso
        have f9836 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1143 (G.d f166) h cw.c2
        have f9837 : G.Pos a y b := G.gpn hab.t1 h cw.c1 h1876 cw.c2
        have f9839 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f943 f1006 h cw.c2
        have f9847 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 ldw.u2 f1328 h cw.c2
        have f9849 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 lew.u2 f1495 h cw.c2
        have f9852 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1146) f1456 h cw.c2
        have f9932 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f9836) ta.t2 (G.c f9837) ta.t0
        have f9934 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1249) (G.d f9837) (G.c f9932) (G.d f925) (G.c f1226)
        have f9941 : G.Pos b (G.R (G.R d)) y := G.gpq (G.d f1348) (G.d f9837) (G.c f9932) f267 (G.c f1226)
        have f9942 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1433) (G.d f9837) (G.c f9932) f87 (G.c f1226)
        have f9957 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f9839) (G.c cu.c3) (G.c f9934) (G.d f940) f925
        have f9959 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f9839) f1282 (G.c f9934) f1204 f925
        have f9960 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f9839) f1420 (G.c f9934) f1409 f925
        have f9961 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f9839) f1485 (G.c f9934) f1483 f925
        have f10038 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f9847) (G.d rud.u2) (G.c f9941) (G.d f1364) (G.c f267)
        have f10039 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f9941) f1753 (G.c f9847) (G.c f1765) (G.c f267)
        have f10040 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f9941) f1754 (G.c f9847) (G.c f1787) (G.c f267)
        have f10047 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f10039) (G.d f9849) (G.c f10038) (G.d f9847)
        have f10048 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f10040) (G.d f9852) (G.c f10038) (G.d f9847)
        have f10053 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f9942) f1817 (G.c f9849) (G.c f1841) (G.c f87)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1364, f1475, f1476, f940, g1879, (G.d f1753), (G.d f1754), (G.c f1204), f9847, (G.d f1817), (G.c f1409), f9849, (G.c f1483), f9852, f9839, (G.c f1603), (G.c f1631), (G.c f1547), (G.d f10038), (G.c f1696), (G.c f1688), (G.c f10047), (G.c f1725), (G.c f10048), (G.d f9957), (G.d f1818), (G.c f1797), f10039, (G.c f1825), f10040, (G.d f9959), (G.c f1850), f10053, (G.d f9960), (G.d f9961)⟩
    have f1889 : G.Pos (G.R a) (G.R w) (G.R y) := G.rotP rfl rfl rfl g1888
    have f1891 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1889
    have f1892 : G.Pos (G.R a) (G.R e) (G.R y) := G.gpq (G.d f619) f1877 f1889 f192 f113
    have f1893 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.c f1807) f1878 f1891 f1429 f1199
    have g1894 : G.Pos a (G.R (G.R y)) (G.R d) := by
      rcases G.gp ma (G.memR md) (G.memR (G.memR my)) (Dis.n01 disad) (Dis.n02 disay) (Dis.n12 disdy) with h | h
      · exfalso
        have f9260 : G.Pos (G.R a) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm h
        have f9261 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f198) (G.c f1878) (G.d f166) h (G.c f919)
        have f9268 : G.Pos a (G.R d) y := G.gpq (G.d f198) (G.d f1853) h1876 h f9261
        have f9270 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f910) (G.c f1286) (G.c f1878) (G.c f919)
        have f9276 : G.Pos a (G.R (G.R y)) (G.R (G.R w)) := G.gpq h (G.d f1199) f1337 (G.c f1878) (G.c f919)
        have f9278 : G.Pos a (G.R (G.R y)) (G.R (G.R d)) := G.gpq h (G.d f1324) f1340 (G.c f1878) (G.c f919)
        have f9280 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := G.gpq h (G.d f1429) (G.d f1453) (G.c f1878) (G.c f919)
        have f9282 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1494) (G.d f1454) (G.c f1878) (G.c f919)
        have f9283 : G.Pos a (G.R y) (G.R d) := G.gpn f9268 (G.d f825) h (G.d ta.t0) (G.d f1853)
        have f9284 : G.Pos (G.R d) (G.R a) (G.R (G.R y)) := G.gpm (G.d f838) (G.c f198) (G.c f1886) (G.c h) (G.d f9283)
        have f9294 : G.Pos (G.R a) (G.R (G.R a)) y := G.gpp (G.d f1326) (G.c h1876) f166 f9260 (G.c f1328)
        have f9297 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.c f1554) (G.c h1876) (G.c f1006) f9260 (G.c f1328)
        have f9298 : G.Pos (G.R a) y u := G.gpq f9260 (G.d cu.c2) f1345 (G.c h1876) (G.c f1328)
        have f9308 : G.Pos (G.R a) (G.R d) y := G.gpp (G.d f869) (G.c h1876) f198 f9260 (G.c f1328)
        have f9311 : G.Pos (G.R a) (G.R (G.R e)) y := G.gpp (G.d f1764) (G.c h1876) (G.c f1495) f9260 (G.c f1328)
        have f9314 : G.Pos (G.R a) (G.R (G.R f)) y := G.gpp (G.d f1786) (G.c h1876) (G.c f1456) f9260 (G.c f1328)
        have f9316 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f9284) f9260 (G.d f1854) (G.d f869) f9308
        have f9317 : G.Pos (G.R (G.R d)) y a := G.gpn (G.d f9278) (G.c f9260) (G.d f1328) (G.d f1867) (G.d f9316)
        have f9319 : G.Pos y u (G.R (G.R d)) := G.gpq (G.d g1879) (G.d f9260) (G.c f9317) (G.c f9298) (G.d h1876)
        have f9337 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f9284) (G.c f1006) (G.c f9261) (G.d f600) f198
        have f9408 : G.Pos a (G.R (G.R a)) y := G.gpq (G.c f919) (G.d f9317) f9268 (G.d f1324) f1340
        have f9440 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f9270) (G.c f9297) (G.d f1006) (G.d f1855) (G.d f9337)
        have f9507 : G.Pos a (G.R (G.R w)) y := G.gpq f9276 (G.d f9440) (G.d f1853) (G.c f1289) f9270
        have f9508 : G.Pos a (G.R (G.R e)) y := G.gpq f9280 f9507 (G.d f1853) (G.c f1816) f9276
        have f9517 : G.Pos (G.R (G.R e)) (G.R (G.R a)) y := G.gpm (G.d f1870) (G.c f1429) (G.c f1893) (G.c f9508) (G.d f9280)
        have f9520 : G.Pos a (G.R (G.R f)) y := G.gpq f9282 (G.d f9440) (G.d f1853) (G.c f1483) f9270
        have f9583 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f9408) (G.c f193) (G.c f9294) (G.d f1009) (G.c f166)
        have f9596 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c f9298) (G.d f9517) (G.c f9583) (G.d f9311) (G.d f9294)
        have f9679 : G.Pos (G.R (G.R b)) y u := G.gpp f9440 (G.d f1171) (G.c f9297) (G.d f940) (G.d f1006)
        have f9680 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f9440 (G.d f1554) (G.c f9297) f1204 (G.d f1006)
        have f9681 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f9440 (G.d f1776) (G.c f9297) f1409 (G.d f1006)
        have f9682 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f9440 f1812 (G.c f9297) f1483 (G.d f1006)
        have f9683 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c f9298) (G.c f9682) (G.c f9679) (G.d f9314) (G.d f9297)
        have f9716 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.c f9508) f1764 (G.c f9311) (G.c f1753) (G.d f1495)
        have f9717 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f9311) f1817 (G.c f9508) (G.c f1840) (G.d f1495)
        have f9718 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f9260) (G.d f9717) (G.d f9314) (G.c f9716) (G.d f9311)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1364, f1475, f1476, f940, g1879, (G.d f1753), (G.d f1754), (G.c f1204), (G.d f9317), (G.d f1817), (G.c f1409), f9508, (G.c f1483), f9520, (G.d f9440), (G.c f1603), (G.c f1631), (G.c f1547), (G.c f9319), (G.c f1696), (G.c f1688), (G.c f9596), (G.c f1725), (G.c f9683), (G.d f9679), (G.d f1818), (G.c f1797), (G.d f9716), (G.c f1825), (G.c f9718), (G.d f9680), (G.c f1850), f9717, (G.d f9681), (G.d f9682)⟩
      · exact h
    have f1895 : G.Pos (G.R a) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl g1894
    have f1896 : G.Pos (G.R (G.R a)) (G.R y) d := G.rotP rfl rfl (G.cube d).symm f1895
    have g1897 : G.Pos a (G.R (G.R y)) (G.R e) := by
      rcases G.gp ma (G.memR me) (G.memR (G.memR my)) (Dis.n01 disae) (Dis.n02 disay) (Dis.n12 disey) with h | h
      · exfalso
        have f8694 : G.Pos (G.R a) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm h
        have f8695 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f199) (G.c f1878) (G.d f166) h (G.c f920)
        have f8701 : G.Pos a (G.R e) y := G.gpq (G.d f199) (G.d f1853) h1876 h f8695
        have f8703 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f910) f1064 (G.c f1878) (G.c f920)
        have f8713 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := G.gpq h (G.d f1429) f1496 (G.c f1878) (G.c f920)
        have f8715 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1494) (G.d f1392) (G.c f1878) (G.c f920)
        have f8716 : G.Pos a (G.R y) (G.R e) := G.gpn f8701 (G.d f825) h (G.d ta.t0) (G.d f1853)
        have f8717 : G.Pos (G.R e) (G.R a) (G.R (G.R y)) := G.gpm (G.d f841) (G.c f199) (G.c f1892) (G.c h) (G.d f8716)
        have f8731 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.c f1776) (G.c h1876) (G.c f1006) f8694 (G.c f1495)
        have f8732 : G.Pos (G.R a) y u := G.gpq f8694 (G.d cu.c2) (G.c f1439) (G.c h1876) (G.c f1495)
        have f8744 : G.Pos (G.R a) (G.R e) y := G.gpp (G.d f609) (G.c h1876) f199 f8694 (G.c f1495)
        have f8747 : G.Pos (G.R a) (G.R (G.R f)) y := G.gpp (G.d f1840) (G.c h1876) (G.c f1456) f8694 (G.c f1495)
        have f8749 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f8717) f8694 (G.d f1854) (G.d f609) f8744
        have f8750 : G.Pos (G.R (G.R e)) y a := G.gpn (G.d f8713) (G.c f8694) (G.d f1495) (G.d f1870) (G.d f8749)
        have f8752 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f8694) (G.c f8750) (G.c f8732) (G.d h1876)
        have f8758 : G.Pos y (G.R (G.R d)) (G.R (G.R e)) := G.gpq td.t2 (G.d f8694) te.t2 (G.c f1895) ta.t1
        have f8769 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f8717) (G.c f1006) (G.c f8695) (G.d f800) f199
        have f8837 : G.Pos a (G.R (G.R d)) y := G.gpq f1341 (G.d f8750) f8701 (G.d f1753) f1496
        have f8867 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f8703) (G.c f8731) (G.d f1006) (G.d f1855) (G.d f8769)
        have f8949 : G.Pos a (G.R (G.R f)) y := G.gpq f8715 (G.d f8867) (G.d f1853) (G.c f1483) f8703
        have f9106 : G.Pos (G.R (G.R b)) y u := G.gpp f8867 (G.d f1171) (G.c f8731) (G.d f940) (G.d f1006)
        have f9108 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f8867 (G.d f1554) (G.c f8731) f1204 (G.d f1006)
        have f9109 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f8867 (G.d f1776) (G.c f8731) f1409 (G.d f1006)
        have f9110 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f8867 f1812 (G.c f8731) f1483 (G.d f1006)
        have f9111 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c f8732) (G.c f9110) (G.c f9106) (G.d f8747) (G.d f8731)
        have f9113 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpp (G.c f1895) (G.c f9110) (G.c f9108) (G.d f8747) (G.d f8731)
        have f9117 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1345) (G.d f9106) (G.d f8732) (G.c f1547) f1171
        have f9147 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpp (G.c f8949) f1840 (G.c f8747) (G.c f1817) (G.d f1456)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1364, f1475, f1476, f940, g1879, (G.d f1753), (G.d f1754), (G.c f1204), f8837, (G.d f1817), (G.c f1409), (G.d f8750), (G.c f1483), f8949, (G.d f8867), (G.c f1603), (G.c f1631), (G.c f1547), f9117, (G.c f1696), (G.c f1688), (G.c f8752), (G.c f1725), (G.c f9111), (G.d f9106), (G.d f1818), (G.c f1797), (G.c f8758), (G.c f1825), (G.c f9113), (G.d f9108), (G.c f1850), (G.d f9147), (G.d f9109), (G.d f9110)⟩
      · exact h
    have f1898 : G.Pos (G.R a) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl g1897
    have f1899 : G.Pos (G.R (G.R a)) (G.R y) e := G.rotP rfl rfl (G.cube e).symm f1898
    have g1900 : G.Pos a f y := by
      rcases G.gp ma mf my (Dis.n00 disaf) (Dis.n00 disay) (Dis.n00 disfy) with h | h
      · exact h
      · exfalso
        have f8201 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1228 (G.d f166) h cf.d3
        have f8202 : G.Pos a y b := G.gpn hab.t1 h (G.d f59) h1876 cf.d3
        have f8204 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f946 f1006 h cf.d3
        have f8212 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 ldf.u2 f1328 h cf.d3
        have f8214 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 lef.u2 f1495 h cf.d3
        have f8216 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1489) f1456 h cf.d3
        have f8220 : G.Pos y f (G.R (G.R a)) := G.gpq tf.t0 (G.d f8201) ta.t2 (G.c h) ta.t0
        have f8290 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f8201) (G.d f147) (G.d f8220) (G.d f1226) (G.d f1228)
        have f8301 : G.Pos (G.R (G.R a)) y (G.R (G.R d)) := G.gpn f1887 (G.c f8201) f1324 (G.d f1852) f1878
        have f8302 : G.Pos (G.R (G.R a)) y (G.R (G.R e)) := G.gpn f1893 (G.c f8201) f1429 (G.d f1852) f1878
        have f8310 : G.Pos y b (G.R (G.R d)) := G.gpp (G.c f8202) (G.c f8301) (G.c f8290) (G.d f8212) (G.d f8201)
        have f8311 : G.Pos y b (G.R (G.R e)) := G.gpp (G.c f8202) (G.c f8302) (G.c f8290) (G.d f8214) (G.d f8201)
        have f8312 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1249) (G.d f8202) (G.d f8290) (G.d f925) (G.c f1226)
        have f8332 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f8204) (G.c cu.c3) (G.c f8312) (G.d f940) f925
        have f8335 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f8204) f1282 (G.c f8312) f1204 f925
        have f8336 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f8204) f1420 (G.c f8312) f1409 f925
        have f8337 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f8204) f1485 (G.c f8312) f1483 f925
        have f8419 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f8212) (G.d rud.u2) (G.d f8310) (G.d f1364) (G.c f267)
        have f8420 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f8310) f1753 (G.c f8212) (G.c f1765) (G.c f267)
        have f8421 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f8310) f1754 (G.c f8212) (G.c f1787) (G.c f267)
        have f8429 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f8420) (G.d f8214) (G.c f8419) (G.d f8212)
        have f8430 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f8421) (G.d f8216) (G.c f8419) (G.d f8212)
        have f8447 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d f8311) f1817 (G.c f8214) (G.c f1841) (G.c f87)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1364, f1475, f1476, f940, g1879, (G.d f1753), (G.d f1754), (G.c f1204), f8212, (G.d f1817), (G.c f1409), f8214, (G.c f1483), f8216, f8204, (G.c f1603), (G.c f1631), (G.c f1547), (G.d f8419), (G.c f1696), (G.c f1688), (G.c f8429), (G.c f1725), (G.c f8430), (G.d f8332), (G.d f1818), (G.c f1797), f8420, (G.c f1825), f8421, (G.d f8335), (G.c f1850), f8447, (G.d f8336), (G.d f8337)⟩
    have f1901 : G.Pos (G.R a) (G.R f) (G.R y) := G.rotP rfl rfl rfl g1900
    have f1902 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1901
    have g1903 : G.Pos a (G.R (G.R y)) (G.R f) := by
      rcases G.gp ma (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disaf) (Dis.n02 disay) (Dis.n12 disfy) with h | h
      · exfalso
        have f7622 : G.Pos (G.R a) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm h
        have f7623 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f222) (G.c f1878) (G.d f166) h (G.c f921)
        have f7628 : G.Pos a (G.R f) y := G.gpq (G.d f222) (G.d f1853) h1876 h f7623
        have f7630 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f910) f1070 (G.c f1878) (G.c f921)
        have f7642 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1494) f1461 (G.c f1878) (G.c f921)
        have f7643 : G.Pos a (G.R y) (G.R f) := G.gpn f7628 (G.d f825) h (G.d ta.t0) (G.d f1853)
        have f7644 : G.Pos (G.R f) (G.R a) (G.R (G.R y)) := G.gpm (G.d f844) (G.c f222) (G.c f1901) (G.c h) (G.d f7643)
        have f7659 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.d f1812) (G.c h1876) (G.c f1006) f7622 (G.c f1456)
        have f7660 : G.Pos (G.R a) y u := G.gpq f7622 (G.d cu.c2) f1462 (G.c h1876) (G.c f1456)
        have f7674 : G.Pos (G.R a) (G.R f) y := G.gpp (G.d f697) (G.c h1876) f222 f7622 (G.c f1456)
        have f7676 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f7644) f7622 (G.d f1854) (G.d f697) f7674
        have f7677 : G.Pos (G.R (G.R f)) y a := G.gpn (G.d f7642) (G.c f7622) (G.d f1456) (G.d f1873) (G.d f7676)
        have f7679 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f7622) (G.c f7677) (G.c f7660) (G.d h1876)
        have f7686 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpq td.t2 (G.d f7622) tf.t2 (G.c f1895) ta.t1
        have f7687 : G.Pos y (G.R (G.R e)) (G.R (G.R f)) := G.gpq te.t2 (G.d f7622) tf.t2 (G.c f1898) ta.t1
        have f7695 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f7644) (G.c f1006) (G.c f7623) f914 f222
        have f7761 : G.Pos a (G.R (G.R d)) y := G.gpq f1342 (G.d f7677) f7628 (G.d f1754) f1461
        have f7764 : G.Pos a (G.R (G.R e)) y := G.gpq f1481 (G.d f7677) f7628 (G.d f1817) f1461
        have f7797 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f7630) (G.c f7659) (G.d f1006) (G.d f1855) (G.d f7695)
        have f8033 : G.Pos (G.R (G.R b)) y u := G.gpp f7797 (G.d f1171) (G.c f7659) (G.d f940) (G.d f1006)
        have f8036 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f7797 (G.d f1554) (G.c f7659) f1204 (G.d f1006)
        have f8037 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f7797 (G.d f1776) (G.c f7659) f1409 (G.d f1006)
        have f8038 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f7797 f1812 (G.c f7659) f1483 (G.d f1006)
        have f8042 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1345) (G.d f8033) (G.d f7660) (G.c f1547) f1171
        have f8043 : G.Pos u (G.R (G.R e)) y := G.gpq f1439 (G.d f8033) (G.d f7660) (G.c f1688) f1171
        have f8089 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.d f1818) (G.c f7761) f1753 (G.c f7686) f1754
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1364, f1475, f1476, f940, g1879, (G.d f1753), (G.d f1754), (G.c f1204), f7761, (G.d f1817), (G.c f1409), f7764, (G.c f1483), (G.d f7677), (G.d f7797), (G.c f1603), (G.c f1631), (G.c f1547), f8042, (G.c f1696), (G.c f1688), f8043, (G.c f1725), (G.c f7679), (G.d f8033), (G.d f1818), (G.c f1797), f8089, (G.c f1825), (G.c f7686), (G.d f8036), (G.c f1850), (G.c f7687), (G.d f8037), (G.d f8038)⟩
      · exact h
    have f1904 : G.Pos (G.R a) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl g1903
    have f1905 : G.Pos (G.R (G.R a)) (G.R y) f := G.rotP rfl rfl (G.cube f).symm f1904
    have g1906 : G.Pos b y u := by
      rcases G.gp mb mu my (Dis.n00 disbu) (Dis.n00 disby) (Dis.n00 disuy) with h | h
      · exfalso
        have f7156 : G.Pos u (G.R a) y := G.gpn (G.c h) (G.c cu.c2) (G.c g1879) (G.c f65) (G.d cu.c1)
        have f7159 : G.Pos u (G.R (G.R b)) y := G.gpn (G.c h) (G.c f940) (G.c g1879) (G.d cu.c3) (G.d cu.c1)
        have f7167 : G.Pos u (G.R (G.R d)) y := G.gpn (G.c h) (G.c f1364) (G.c g1879) rud.u2 (G.d cu.c1)
        have f7169 : G.Pos u (G.R (G.R e)) y := G.gpn (G.c h) (G.c f1475) (G.c g1879) rue.u2 (G.d cu.c1)
        have f7171 : G.Pos u (G.R (G.R f)) y := G.gpn (G.c h) (G.c f1476) (G.c g1879) ruf.u2 (G.d cu.c1)
        have f7176 : G.Pos y b (G.R (G.R b)) := G.gpq tb.t0 (G.d f7159) tb.t2 (G.d h) tu.t0
        have f7184 : G.Pos y b (G.R (G.R d)) := G.gpq tb.t0 (G.d f7167) td.t2 (G.d h) tu.t0
        have f7186 : G.Pos y b (G.R (G.R e)) := G.gpq tb.t0 (G.d f7169) te.t2 (G.d h) tu.t0
        have f7232 : G.Pos y a (G.R (G.R d)) := G.gpp (G.d g1879) (G.c f1895) (G.d h1876) (G.d f7167) (G.d f7156)
        have f7233 : G.Pos y a (G.R (G.R e)) := G.gpp (G.d g1879) (G.c f1898) (G.d h1876) (G.d f7169) (G.d f7156)
        have f7234 : G.Pos y a (G.R (G.R f)) := G.gpp (G.d g1879) (G.c f1904) (G.d h1876) (G.d f7171) (G.d f7156)
        have f7251 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f7159) f1282 (G.d f7176) f1547 (G.c cu.c3)
        have f7252 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f7159) f1420 (G.d f7176) f1688 (G.c cu.c3)
        have f7253 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f7159) f1485 (G.d f7176) f1725 (G.c cu.c3)
        have f7254 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f7159) tb.t2 (G.d g1879) tu.t0
        have f7295 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f7184) (G.d f1603) (G.c f7167) (G.c f1765) (G.d rud.u2)
        have f7296 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f7184) (G.d f1631) (G.c f7167) (G.c f1787) (G.d rud.u2)
        have f7323 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d f7186) (G.d f1696) (G.c f7169) (G.c f1841) (G.d rue.u2)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1364, f1475, f1476, f940, g1879, (G.d f1753), (G.d f1754), (G.c f1204), (G.c f7232), (G.d f1817), (G.c f1409), (G.c f7233), (G.c f1483), (G.c f7234), (G.c f7254), (G.c f1603), (G.c f1631), (G.c f1547), f7167, (G.c f1696), (G.c f1688), f7169, (G.c f1725), f7171, f7159, (G.d f1818), (G.c f1797), f7295, (G.c f1825), f7296, (G.d f7251), (G.c f1850), f7323, (G.d f7252), (G.d f7253)⟩
      · exact h
    have f1907 : G.Pos (G.R b) (G.R y) (G.R u) := G.rotP rfl rfl rfl g1906
    have f1908 : G.Pos u v y := G.gpm (G.d g1906) (G.d luv.u0) ruv.u0 (G.c g1879) (G.d cu.c1)
    have f1909 : G.Pos u w y := G.gpm (G.d g1906) (G.d luw.u0) ruw.u0 (G.c g1879) (G.d cu.c1)
    have f1911 : G.Pos u e y := G.gpm (G.d g1906) (G.d lue.u0) rue.u0 (G.c g1879) (G.d cu.c1)
    have f1912 : G.Pos u f y := G.gpm (G.d g1906) (G.d luf.u0) ruf.u0 (G.c g1879) (G.d cu.c1)
    have f1913 : G.Pos y a b := G.gpq ta.t0 (G.c g1906) tb.t0 (G.d g1879) tu.t0
    have f1914 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl f1907
    have f1920 : G.Pos (G.R y) (G.R a) (G.R b) := G.gpp (G.d f1880) (G.c tb.t1) (G.c ta.t1) (G.c f1907) (G.c tu.t1)
    have f1926 : G.Pos (G.R (G.R y)) (G.R (G.R a)) (G.R (G.R b)) := G.gpq f1852 (G.c f1914) f1855 (G.d f1881) f1858
    have g1927 : G.Pos b y v := by
      rcases G.gp mb mv my (Dis.n00 disbv) (Dis.n00 disby) (Dis.n00 disvy) with h | h
      · exfalso
        have f6695 : G.Pos b (G.R a) y := G.gpp (G.d f66) (G.d f1913) (G.c hab.t1) h (G.c cv.c1)
        have f6698 : G.Pos b (G.R (G.R b)) y := G.gpp cv.c3 (G.d f1913) (G.d f925) h (G.c cv.c1)
        have f6710 : G.Pos b (G.R (G.R e)) y := G.gpp (G.c rve.u2) (G.d f1913) f87 h (G.c cv.c1)
        have f6713 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c rvf.u2) (G.d f1913) f89 h (G.c cv.c1)
        have f6718 : G.Pos v (G.R (G.R b)) y := G.gpn (G.c h) (G.c f942) (G.c g1882) (G.d cv.c3) (G.d cv.c1)
        have f6771 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f65 (G.c f6695) (G.d cu.c2) (G.d hab.t1)
        have f6778 : G.Pos y a (G.R (G.R e)) := G.gpp f1913 (G.c f1898) (G.d h1876) (G.d f6710) (G.d f6695)
        have f6779 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f6713) (G.d f6695)
        have f6780 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c g1906) (G.c f1898) (G.c f6771) (G.d f6710) (G.d f6695)
        have f6781 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f6771) (G.d f6713) (G.d f6695)
        have f6798 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f6718) f1420 (G.c f6698) f1830 (G.c cv.c3)
        have f6799 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6718) f1485 (G.c f6698) f1833 (G.c cv.c3)
        have f6800 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f6698) tb.t2 f1913 tb.t0
        have f6801 : G.Pos y u (G.R (G.R b)) := G.gpq tu.t0 (G.d f6698) tb.t2 (G.c g1906) tb.t0
        have f6861 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.d f6778) f1765 (G.c f6710) (G.c f1753) (G.c f87)
        have f6862 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f6710) f1817 (G.d f6778) (G.c f1841) (G.c f87)
        have f6882 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp (G.d f6779) f1787 (G.c f6713) (G.c f1754) (G.c f89)
        have f6919 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.d f6800) f1737 (G.c f6718) f1204 (G.d f942)
        have f7111 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1345) (G.c f6801) (G.d f6771) (G.c f1547) f1171
        have f7112 : G.Pos y a (G.R (G.R d)) := G.gpp (G.d g1879) (G.c f1895) (G.d h1876) (G.d f7111) (G.c f6771)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1364, f1475, f1476, f940, g1879, (G.d f1753), (G.d f1754), (G.c f1204), (G.c f7112), (G.d f1817), (G.c f1409), (G.c f6778), (G.c f1483), (G.c f6779), (G.c f6800), (G.c f1603), (G.c f1631), (G.c f1547), f7111, (G.c f1696), (G.c f1688), (G.c f6780), (G.c f1725), (G.c f6781), (G.c f6801), (G.d f1818), (G.c f1797), (G.d f6861), (G.c f1825), (G.d f6882), (G.d f6919), (G.c f1850), f6862, (G.d f6798), (G.d f6799)⟩
      · exact h
    have f1928 : G.Pos (G.R b) (G.R y) (G.R v) := G.rotP rfl rfl rfl g1927
    have f1929 : G.Pos b y (G.R (G.R d)) := G.gpp g1927 f267 (G.d f1913) (G.c f1738) (G.c cv.c1)
    have f1931 : G.Pos v y (G.R (G.R d)) := G.gpn (G.d f1738) (G.c g1882) (G.c ldv.u2) (G.d g1927) (G.d cv.c1)
    have f1932 : G.Pos v e y := G.gpm (G.d g1927) (G.d lve.u0) rve.u0 (G.c g1882) (G.d cv.c1)
    have f1933 : G.Pos v f y := G.gpm (G.d g1927) (G.d lvf.u0) rvf.u0 (G.c g1882) (G.d cv.c1)
    have f1934 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl f1928
    have f1935 : G.Pos (G.R b) (G.R y) d := G.gpp f1928 (G.c f62) (G.d f1920) (G.c rdv.v1) (G.c f96)
    have f1944 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R d) := G.gpp f1934 (G.d f602) (G.d f1926) (G.c f494) f931
    have f1955 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f589 (G.d g1894) (G.d f1944) f1453 (G.d f1286)
    have f1956 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f677 (G.d g1894) (G.d f1944) f1454 (G.d f1286)
    have g1957 : G.Pos b y w := by
      rcases G.gp mb mw my (Dis.n00 disbw) (Dis.n00 disby) (Dis.n00 diswy) with h | h
      · exfalso
        have f6237 : G.Pos b (G.R a) y := G.gpp (G.d f67) (G.d f1913) (G.c hab.t1) h (G.c cw.c1)
        have f6240 : G.Pos b (G.R (G.R b)) y := G.gpp cw.c3 (G.d f1913) (G.d f925) h (G.c cw.c1)
        have f6253 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c rwf.u2) (G.d f1913) f89 h (G.c cw.c1)
        have f6258 : G.Pos w (G.R (G.R b)) y := G.gpn (G.c h) (G.c f943) (G.c g1888) (G.d cw.c3) (G.d cw.c1)
        have f6309 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f65 (G.c f6237) (G.d cu.c2) (G.d hab.t1)
        have f6310 : G.Pos (G.R a) y v := G.gpp (G.c h1876) f66 (G.c f6237) (G.d cv.c2) (G.d hab.t1)
        have f6318 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f6253) (G.d f6237)
        have f6319 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f6309) (G.d f6253) (G.d f6237)
        have f6322 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpp (G.c f1929) (G.c f1904) (G.c f1895) (G.d f6253) (G.d f6237)
        have f6338 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6258) f1485 (G.c f6240) f1851 (G.c cw.c3)
        have f6339 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f6240) tb.t2 f1913 tb.t0
        have f6340 : G.Pos y u (G.R (G.R b)) := G.gpq tu.t0 (G.d f6240) tb.t2 (G.c g1906) tb.t0
        have f6341 : G.Pos y v (G.R (G.R b)) := G.gpq tv.t0 (G.d f6240) tb.t2 (G.c g1927) tb.t0
        have f6342 : G.Pos y (G.R (G.R d)) (G.R (G.R b)) := G.gpq td.t2 (G.d f6240) tb.t2 (G.c f1929) tb.t0
        have f6415 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpp (G.d f6318) f1841 (G.c f6253) (G.c f1817) (G.c f89)
        have f6456 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.d f6339) f1834 (G.c f6258) f1409 (G.d f943)
        have f6645 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1345) (G.c f6340) (G.d f6309) (G.c f1547) f1171
        have f6646 : G.Pos u (G.R (G.R e)) y := G.gpq f1439 (G.c f6340) (G.d f6309) (G.c f1688) f1171
        have f6647 : G.Pos y a (G.R (G.R d)) := G.gpp (G.d g1879) (G.c f1895) (G.d h1876) (G.d f6645) (G.c f6309)
        have f6648 : G.Pos y a (G.R (G.R e)) := G.gpp (G.d g1879) (G.c f1898) (G.d h1876) (G.d f6646) (G.c f6309)
        have f6649 : G.Pos v (G.R (G.R e)) y := G.gpq f1103 (G.c f6341) (G.d f6310) (G.c f1830) f982
        have f6650 : G.Pos y (G.R (G.R d)) (G.R (G.R e)) := G.gpp (G.c f1931) (G.c f1898) (G.c f1895) (G.d f6649) (G.c f6310)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1364, f1475, f1476, f940, g1879, (G.d f1753), (G.d f1754), (G.c f1204), (G.c f6647), (G.d f1817), (G.c f1409), (G.c f6648), (G.c f1483), (G.c f6318), (G.c f6339), (G.c f1603), (G.c f1631), (G.c f1547), f6645, (G.c f1696), (G.c f1688), f6646, (G.c f1725), (G.c f6319), (G.c f6340), (G.d f1818), (G.c f1797), (G.c f6650), (G.c f1825), (G.c f6322), (G.c f6342), (G.c f1850), (G.d f6415), (G.d f6456), (G.d f6338)⟩
      · exact h
    have f1959 : G.Pos b y (G.R (G.R e)) := G.gpp g1957 f87 (G.d f1913) (G.c f1835) (G.c cw.c1)
    have f1960 : G.Pos w y (G.R (G.R e)) := G.gpn (G.d f1835) (G.c g1888) (G.c lew.u2) (G.d g1957) (G.d cw.c1)
    have f1961 : G.Pos w f y := G.gpm (G.d g1957) (G.d lwf.u0) rwf.u0 (G.c g1888) (G.d cw.c1)
    have g1978 : G.Pos b (G.R d) (G.R y) := by
      rcases G.gp mb (G.memR md) (G.memR my) (Dis.n01 disbd) (Dis.n01 disby) (Dis.n11 disdy) with h | h
      · exact h
      · exfalso
        have f5664 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl h
        have f5665 : G.Pos (G.R d) a (G.R y) := G.gpp (G.c f93) (G.c f1886) (G.c f198) (G.d h) (G.d f124)
        have f5668 : G.Pos (G.R d) w (G.R y) := G.gpq (G.d ldw.u1) (G.d h) f5665 (G.d f1164) (G.c f93)
        have f5669 : G.Pos (G.R d) b (G.R (G.R y)) := G.gpq (G.c f93) (G.d f838) (G.d g1894) (G.d h) f5665
        have f5683 : G.Pos (G.R d) y b := G.gpn f5669 (G.d td.t1) (G.d h) (G.d f1869) (G.d f838)
        have f5693 : G.Pos (G.R (G.R b)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f5664
        have f5694 : G.Pos (G.R (G.R d)) a (G.R (G.R y)) := G.gpp (G.d f1329) (G.c f1887) (G.c f1324) (G.d f5664) (G.d f923)
        have f5696 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R b)) := G.gpm f1550 f5694 (G.d f5664) (G.d f1204) (G.d f1329)
        have f5697 : G.Pos (G.R (G.R d)) u (G.R (G.R y)) := G.gpq (G.d f1364) (G.d f5664) f5694 (G.c f1424) (G.d f1329)
        have f5707 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R e)) := G.gpm (G.c f1766) f5694 (G.d f5664) f1753 (G.d f1329)
        have f5709 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R f)) := G.gpm (G.c f1788) f5694 (G.d f5664) f1754 (G.d f1329)
        have f5714 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R b) := G.gpq f1855 (G.c f5664) f1857 (G.c f5696) f1867
        have f5724 : G.Pos a (G.R d) y := G.gpm (G.d f1853) (G.c f5665) g1894 (G.d ta.t0) (G.d f825)
        have f5729 : G.Pos (G.R d) y w := G.gpp (G.c f5724) f5668 (G.d td.t1) (G.d ldw.u1) f5665
        have f5803 : G.Pos (G.R d) y (G.R (G.R b)) := G.gpn (G.d f1944) f5683 f1243 (G.d f1869) f5669
        have f5807 : G.Pos (G.R d) y (G.R (G.R e)) := G.gpn f1955 f5683 f1244 (G.d f1869) f5669
        have f5808 : G.Pos (G.R d) y (G.R (G.R f)) := G.gpn f1956 f5683 f1245 (G.d f1869) f5669
        have f5966 : G.Pos (G.R (G.R b)) y a := G.gpn f1286 f5693 (G.d f944) (G.d f5803) (G.c f533)
        have f5967 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f5966 (G.d f1559) f5693 f1204 (G.d f944)
        have f5969 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f5966 f1755 f5693 f1409 (G.d f944)
        have f5971 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f5966 f1756 f5693 f1483 (G.d f944)
        have f5975 : G.Pos (G.R (G.R b)) y u := G.gpn f1287 f5693 (G.d f1180) (G.d f5803) (G.c f533)
        have f5979 : G.Pos (G.R (G.R b)) y w := G.gpn (G.c f642) f5693 (G.d f1151) (G.d f5803) (G.c f533)
        have f5999 : G.Pos (G.R (G.R d)) y a := G.gpm (G.d f1204) (G.d f1867) (G.d f5967) f5694 f5696
        have f6002 : G.Pos (G.R (G.R y)) (G.R (G.R b)) a := G.gpq f1926 (G.d f5694) (G.d f1878) (G.c f5696) (G.d f1887)
        have f6005 : G.Pos (G.R (G.R y)) (G.R (G.R e)) a := G.gpq (G.d f1893) (G.d f5694) (G.d f1878) (G.c f5707) (G.d f1887)
        have f6006 : G.Pos (G.R (G.R y)) (G.R (G.R f)) a := G.gpq (G.d f1902) (G.d f5694) (G.d f1878) (G.c f5709) (G.d f1887)
        have f6022 : G.Pos (G.R (G.R b)) u (G.R (G.R y)) := G.gpq (G.d f940) (G.d f5696) (G.c f6002) f1547 f1204
        have f6023 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R y)) := G.gpq (G.d f1554) (G.c f5714) (G.d f5696) (G.c f850) (G.d f1550)
        have f6025 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f1797 f6023 (G.d f5696) (G.d f1776) (G.d f1554)
        have f6027 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f1825 f6023 (G.d f5696) f1812 (G.d f1554)
        have f6033 : G.Pos (G.R (G.R d)) y u := G.gpm (G.d f1547) (G.d f1867) (G.d f5967) f5697 f5696
        have f6036 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpq f5707 (G.d f5967) (G.d f1867) (G.c f1797) f5696
        have f6037 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpq f5709 (G.d f5967) (G.d f1867) (G.c f1825) f5696
        have f6040 : G.Pos (G.R (G.R y)) (G.R (G.R e)) u := G.gpq (G.d f6025) (G.d f5697) (G.d f6022) (G.c f5707) (G.c f5696)
        have f6041 : G.Pos (G.R (G.R y)) (G.R (G.R f)) u := G.gpq (G.d f6027) (G.d f5697) (G.d f6022) (G.c f5709) (G.c f5696)
        have f6106 : G.Pos (G.R (G.R e)) y a := G.gpn (G.c f6005) (G.c f6036) (G.c f1753) (G.d f1870) (G.d f5707)
        have f6109 : G.Pos (G.R (G.R e)) y u := G.gpn (G.c f6040) (G.c f6036) f1603 (G.d f1870) (G.d f5707)
        have f6113 : G.Pos (G.R (G.R f)) y a := G.gpn (G.c f6006) (G.c f6037) (G.c f1754) (G.d f1873) (G.d f5709)
        have f6115 : G.Pos (G.R (G.R f)) y u := G.gpn (G.c f6041) (G.c f6037) f1631 (G.d f1873) (G.d f5709)
        have f6178 : G.Pos w (G.R (G.R f)) y := G.gpq (G.d f666) (G.d f5979) (G.d f5729) (G.c f1851) (G.d f642)
        have f6180 : G.Pos y (G.R (G.R e)) (G.R (G.R f)) := G.gpp (G.c f1960) (G.c f5808) (G.c f5807) (G.d f6178) (G.c f5729)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1364, f1475, f1476, f940, g1879, (G.d f1753), (G.d f1754), (G.c f1204), (G.d f5999), (G.d f1817), (G.c f1409), (G.d f6106), (G.c f1483), (G.d f6113), (G.d f5966), (G.c f1603), (G.c f1631), (G.c f1547), (G.d f6033), (G.c f1696), (G.c f1688), (G.d f6109), (G.c f1725), (G.d f6115), (G.d f5975), (G.d f1818), (G.c f1797), f6036, (G.c f1825), f6037, (G.d f5967), (G.c f1850), (G.c f6180), (G.d f5969), (G.d f5971)⟩
    have f1979 : G.Pos (G.R b) (G.R (G.R d)) (G.R (G.R y)) := G.rotP rfl rfl rfl g1978
    have f1981 : G.Pos (G.R (G.R b)) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm f1979
    have g1990 : G.Pos b f (G.R y) := by
      rcases G.gp mb mf (G.memR my) (Dis.n00 disbf) (Dis.n01 disby) (Dis.n01 disfy) with h | h
      · exact h
      · exfalso
        have f5221 : G.Pos (G.R b) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl h
        have f5222 : G.Pos b a (G.R y) := G.gpm g1978 f59 f93 h (G.d f669)
        have f5225 : G.Pos b (G.R y) (G.R a) := G.gpn f124 h cf.d1 g1978 (G.d f669)
        have f5226 : G.Pos b (G.R (G.R a)) (G.R y) := G.gpm g1978 f147 (G.d f264) h (G.d f669)
        have f5227 : G.Pos b (G.R (G.R d)) (G.R y) := G.gpm f5226 (G.d f1417) (G.d f1348) h f147
        have f5228 : G.Pos b (G.R (G.R e)) (G.R y) := G.gpm f5226 f1139 (G.d f1433) h f147
        have f5231 : G.Pos b u (G.R y) := G.gpm g1978 (G.c ruf.u0) (G.c rud.u1) h (G.d f669)
        have f5232 : G.Pos b (G.R y) (G.R u) := G.gpn rud.v1 h ruf.v0 g1978 (G.d f669)
        have f5241 : G.Pos f a (G.R y) := G.gpq (G.c f1228) (G.d h) (G.d f1905) (G.c f59) (G.c f147)
        have f5258 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f5221
        have f5301 : G.Pos (G.R y) (G.R a) a := G.gpp (G.c f5225) (G.c ta.t0) (G.c ta.t1) (G.d f5222) (G.c tb.t0)
        have f5302 : G.Pos (G.R y) (G.R u) a := G.gpp (G.c f5232) (G.c ta.t0) (G.c tu.t1) (G.d f5222) (G.c tb.t0)
        have f5341 : G.Pos (G.R a) u (G.R y) := G.gpq (G.d cu.c2) (G.d f5225) (G.c f5301) f65 (G.d hab.t1)
        have f5349 : G.Pos (G.R a) (G.R (G.R d)) (G.R y) := G.gpq (G.d f1326) (G.d f5225) f1877 (G.c f268) f82
        have f5350 : G.Pos (G.R a) (G.R (G.R e)) (G.R y) := G.gpq (G.d f1430) (G.d f5225) f1877 (G.c f126) f82
        have f5358 : G.Pos (G.R y) (G.R u) u := G.gpq (G.d f1880) (G.d f5231) (G.d f5341) (G.c f5232) (G.c f5225)
        have f5366 : G.Pos (G.R y) (G.R u) (G.R (G.R d)) := G.gpq (G.d f1880) (G.d f5227) (G.d f5349) (G.c f5232) (G.c f5225)
        have f5367 : G.Pos (G.R y) (G.R u) (G.R (G.R e)) := G.gpq (G.d f1880) (G.d f5228) (G.d f5350) (G.c f5232) (G.c f5225)
        have f5390 : G.Pos (G.R (G.R d)) (G.R u) y := G.gpm (G.d f1929) (G.d f5366) (G.d rud.v2) (G.d td.t2) (G.c f5227)
        have f5394 : G.Pos (G.R (G.R e)) (G.R u) y := G.gpm (G.d f1959) (G.d f5367) (G.d rue.v2) (G.d te.t2) (G.c f5228)
        have f5401 : G.Pos u (G.R u) y := G.gpm (G.d g1906) (G.d f5358) (G.d f131) (G.d tu.t0) (G.c f5231)
        have f5426 : G.Pos a (G.R u) y := G.gpm g1900 (G.d f5302) luf.u1 (G.d ta.t0) (G.c f5241)
        have f5429 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f944) f5258 f1483 f1981 f1756
        have f5430 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f5429 f1825 f5258 f1204 f1483
        have f5431 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f5429 f1850 f5258 f1409 f1483
        have f5439 : G.Pos (G.R (G.R b)) y u := G.gpn (G.d f1180) f5258 f1725 f1981 f1756
        have f5448 : G.Pos (G.R (G.R f)) y a := G.gpm (G.d f1483) (G.d f1904) (G.d f5258) (G.d f1456) (G.c f1812)
        have f5449 : G.Pos (G.R (G.R f)) y u := G.gpq (G.d f5258) (G.d f1476) (G.d f1725) f5448 (G.d f1483)
        have f5452 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpq (G.d f5258) (G.c f1754) (G.d f1825) f5448 (G.d f1483)
        have f5453 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpq (G.d f5258) (G.c f1817) (G.d f1850) f5448 (G.d f1483)
        have f5582 : G.Pos (G.R (G.R d)) y a := G.gpm (G.d f1204) f5390 (G.d f5430) (G.d f1330) f1556
        have f5589 : G.Pos (G.R (G.R d)) y u := G.gpm (G.d f1547) f5390 (G.d f5430) (G.d f1427) f1556
        have f5592 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpq (G.c f1767) (G.d f5430) f5390 (G.c f1797) f1556
        have f5593 : G.Pos y a (G.R (G.R e)) := G.gpp (G.c f5582) (G.d f5394) (G.d f5426) (G.d f5592) (G.d f5390)
        have f5594 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c f5589) (G.d f5394) (G.d f5401) (G.d f5592) (G.d f5390)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1364, f1475, f1476, f940, g1879, (G.d f1753), (G.d f1754), (G.c f1204), (G.d f5582), (G.d f1817), (G.c f1409), (G.c f5593), (G.c f1483), (G.d f5448), (G.d f5429), (G.c f1603), (G.c f1631), (G.c f1547), (G.d f5589), (G.c f1696), (G.c f1688), (G.c f5594), (G.c f1725), (G.d f5449), (G.d f5439), (G.d f1818), (G.c f1797), f5592, (G.c f1825), (G.d f5452), (G.d f5430), (G.c f1850), (G.d f5453), (G.d f5431), (G.d f5258)⟩
    have f1991 : G.Pos (G.R b) (G.R f) (G.R (G.R y)) := G.rotP rfl rfl rfl g1990
    have f1992 : G.Pos b (G.R b) (G.R y) := G.gpq cf.d2 g1978 g1990 (G.d f896) (G.d f669)
    have f1996 : G.Pos (G.R y) b (G.R (G.R a)) := G.gpp (G.d g1990) (G.c ta.t2) (G.c tb.t0) (G.c f1905) (G.c tf.t0)
    have f1997 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm f1991
    have f2002 : G.Pos (G.R (G.R y)) (G.R b) a := G.gpq f1857 (G.c g1903) f1853 (G.d f1991) f1875
    have f2003 : G.Pos (G.R (G.R b)) b y := G.gpq f1485 f1981 f1997 (G.d f949) f1756
    have f2007 : G.Pos y (G.R (G.R b)) (G.R a) := G.gpq tb.t2 (G.c f1904) ta.t1 (G.d f1997) tf.t2
    have g2008 : G.Pos b (G.R (G.R y)) f := by
      rcases G.gp mb mf (G.memR (G.memR my)) (Dis.n00 disbf) (Dis.n02 disby) (Dis.n02 disfy) with h | h
      · exfalso
        have f4745 : G.Pos b y f := G.gpn h (G.d tb.t0) g1990 (G.d f1856) (G.d f828)
        have f4746 : G.Pos f a (G.R (G.R y)) := G.gpn (G.d f1874) (G.c f59) (G.c h) (G.c g1900) (G.d f4745)
        have f4751 : G.Pos f u (G.R (G.R y)) := G.gpn (G.d f1874) (G.d ruf.u0) (G.c h) (G.c f1912) (G.d f4745)
        have f4752 : G.Pos f v (G.R (G.R y)) := G.gpn (G.d f1874) (G.d rvf.u0) (G.c h) (G.c f1933) (G.d f4745)
        have f4753 : G.Pos f w (G.R (G.R y)) := G.gpn (G.d f1874) (G.d rwf.u0) (G.c h) (G.c f1961) (G.d f4745)
        have f4760 : G.Pos (G.R (G.R y)) b a := G.gpq f1856 (G.d f4746) f1853 (G.d h) f1874
        have f4762 : G.Pos (G.R (G.R y)) b u := G.gpq f1856 (G.d f4751) f1859 (G.d h) f1874
        have f4763 : G.Pos (G.R (G.R y)) b v := G.gpq f1856 (G.d f4752) f1862 (G.d h) f1874
        have f4764 : G.Pos (G.R (G.R y)) b w := G.gpq f1856 (G.d f4753) f1865 (G.d h) f1874
        have f4867 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f4746) (G.d f166) (G.c f1878) cf.d3 f1228
        have f4868 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f4746) cu.c2 f4867 luf.u0 cf.d3
        have f4869 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f4746) cv.c2 f4867 lvf.u0 cf.d3
        have f4870 : G.Pos a (G.R (G.R y)) w := G.gpp (G.c f4746) cw.c2 f4867 lwf.u0 cf.d3
        have f4889 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f4868) buvf.u0 (G.d luv.u0) (G.c f4751) (G.d luf.u0)
        have f4890 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f4868) buwf.u0 (G.d luw.u0) (G.c f4751) (G.d luf.u0)
        have f4893 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f4869) bvwf.u0 (G.d lvw.u0) (G.c f4752) (G.d lvf.u0)
        exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
          ⟨(G.d f4760), (G.c f4746), f4870, f4869, f4868, (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d h), f4764, f4763, f4762, (G.d f4753), (G.d f4752), (G.d f4751), (G.c f4893), (G.c f4890), (G.c f4889), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f2009 : G.Pos (G.R b) y (G.R f) := G.rotP rfl (G.cube y).symm rfl g2008
    have f2010 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl f2009
    have g2011 : G.Pos b (G.R (G.R y)) (G.R f) := by
      rcases G.gp mb (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disbf) (Dis.n02 disby) (Dis.n12 disfy) with h | h
      · exfalso
        have f4182 : G.Pos (G.R b) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm h
        have f4183 : G.Pos b a (G.R (G.R y)) := G.gpm h f59 f88 g2008 (G.d f889)
        have f4217 : G.Pos (G.R (G.R b)) f (G.R y) := G.rotP rfl (G.cube f).symm rfl f4182
        have f4218 : G.Pos (G.R b) a y := G.gpm f4182 (G.d f1154) (G.c f1457) f2009 f1739
        have f4219 : G.Pos (G.R b) (G.R a) y := G.gpm f4182 f678 f680 f2009 f1739
        have f4220 : G.Pos (G.R b) (G.R y) (G.R (G.R f)) := G.gpn f4182 (G.d f1920) f680 (G.d tb.t1) f4219
        have f4223 : G.Pos (G.R b) u y := G.gpm f4182 (G.d f1155) (G.c f1472) f2009 f1739
        have f4234 : G.Pos (G.R b) (G.R (G.R d)) y := G.gpm f4182 (G.d f1632) (G.d f1788) f2009 f1739
        have f4237 : G.Pos (G.R b) (G.R (G.R e)) y := G.gpm f4182 (G.d f1699) (G.d f1842) f2009 f1739
        have f4239 : G.Pos (G.R (G.R f)) a y := G.gpp (G.d f1456) (G.c f4182) (G.d f1457) (G.d f1904) (G.c f680)
        have f4247 : G.Pos (G.R (G.R f)) u y := G.gpp (G.c f1462) (G.c f4182) (G.d f1472) (G.d f1904) (G.c f680)
        have f4250 : G.Pos (G.R (G.R f)) (G.R (G.R d)) y := G.gpp f1786 (G.c f4182) f1788 (G.d f1904) (G.c f680)
        have f4252 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f4183) (G.d f166) (G.c f1878) hab.t1 f1226
        have f4253 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f4183) cu.c2 f4252 cu.c1 hab.t1
        have f4256 : G.Pos a (G.R (G.R y)) d := G.gpp (G.c f4183) cd.d3 f4252 f57 hab.t1
        have f4520 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpn (G.d f946) f2010 f1483 f4217 f1826
        have f4524 : G.Pos (G.R (G.R b)) (G.R y) u := G.gpn (G.d f1268) f2010 f1725 f4217 f1826
        have f4535 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn (G.d f1562) f2010 f1825 f4217 f1826
        have f4538 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn f1800 f2010 f1850 f4217 f1826
        have f4540 : G.Pos f (G.R y) a := G.gpq (G.d f1905) (G.c f946) (G.c f1228) (G.c f4217) (G.d f1253)
        have f4546 : G.Pos f (G.R y) (G.R (G.R f)) := G.gpp (G.c f4217) f1489 f4540 (G.d f1826) (G.c f946)
        have f4553 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f928) f1006 (G.c f4218) (G.d f61)
        have f4554 : G.Pos a y (G.R (G.R d)) := G.gpq h1876 f1329 f1328 (G.c f4218) (G.d f61)
        have f4555 : G.Pos a y (G.R (G.R e)) := G.gpq h1876 f1482 f1495 (G.c f4218) (G.d f61)
        have f4556 : G.Pos a (G.R b) (G.R y) := G.gpq (G.c f4218) (G.d f4520) (G.d ta.t0) (G.c f928) f4553
        have f4559 : G.Pos y (G.R (G.R d)) u := G.gpq (G.d f4234) (G.d g1879) (G.d f4223) (G.c f4554) (G.d f4218)
        have f4560 : G.Pos y (G.R (G.R e)) u := G.gpq (G.d f4237) (G.d g1879) (G.d f4223) (G.c f4555) (G.d f4218)
        have f4569 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpm (G.d f1483) (G.d f4220) (G.d f2010) (G.d f1457) f1726
        have f4577 : G.Pos (G.R (G.R f)) (G.R y) u := G.gpm (G.d f1725) (G.d f4220) (G.d f2010) (G.d f1472) f1726
        have f4580 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpm (G.d f1825) (G.d f4220) (G.d f2010) f1788 f1726
        have f4581 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpm (G.d f1850) (G.d f4220) (G.d f2010) f1842 f1726
        have f4585 : G.Pos (G.R (G.R f)) d (G.R y) := G.gpq (G.d f1323) (G.d f4220) (G.d f4546) (G.d rdf.v2) (G.c f1142)
        have f4591 : G.Pos (G.R y) a d := G.gpp (G.c f4569) (G.c f1935) (G.d f4556) (G.d f4585) (G.c f4220)
        have f4649 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpq (G.d f1895) (G.c f1766) (G.c f1764) (G.c f4234) (G.d f486)
        have f4659 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq f4554 (G.d f4569) (G.d ta.t0) (G.d f1754) (G.c f4239)
        have f4661 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq f4555 (G.d f4569) (G.d ta.t0) (G.d f1817) (G.c f4239)
        have f4668 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq (G.d f4559) (G.d f4577) (G.d tu.t0) (G.c f1631) (G.c f4247)
        have f4670 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq (G.d f4560) (G.d f4577) (G.d tu.t0) (G.c f1696) (G.c f4247)
        have f4690 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpq f4649 (G.d f4580) (G.d td.t2) (G.d f1818) (G.c f4250)
        have f4701 : G.Pos a u (G.R y) := G.gpm (G.c f4591) f4253 lud.u0 (G.d f825) f4256
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1364, f1475, f1476, f940, f4701, (G.d f1753), (G.d f1754), (G.c f1204), f4659, (G.d f1817), (G.c f1409), f4661, (G.c f1483), (G.d f4569), (G.d f4520), (G.c f1603), (G.c f1631), (G.c f1547), f4668, (G.c f1696), (G.c f1688), f4670, (G.c f1725), (G.d f4577), (G.d f4524), (G.d f1818), (G.c f1797), f4690, (G.c f1825), (G.d f4580), (G.d f4535), (G.c f1850), (G.d f4581), (G.d f4538), (G.d f2010)⟩
      · exact h
    have f2012 : G.Pos (G.R b) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl g2011
    have f2013 : G.Pos b (G.R (G.R y)) (G.R b) := G.gpp g2008 (G.d f898) g2011 cf.d2 (G.d f889)
    have f2017 : G.Pos (G.R (G.R b)) (G.R y) f := G.rotP rfl rfl (G.cube f).symm f2012
    have f2018 : G.Pos (G.R b) y (G.R (G.R b)) := G.gpp f2009 (G.c f1726) f2012 f212 f1739
    have f2022 : G.Pos (G.R b) u (G.R (G.R y)) := G.gpq (G.d f72) (G.d f2013) (G.c f2002) (G.c f907) (G.c f14)
    have f2023 : G.Pos (G.R b) v (G.R (G.R y)) := G.gpq (G.d f73) (G.d f2013) (G.c f2002) (G.c f908) (G.c f14)
    have f2024 : G.Pos (G.R b) w (G.R (G.R y)) := G.gpq (G.d f74) (G.d f2013) (G.c f2002) (G.c f909) (G.c f14)
    have f2026 : G.Pos (G.R (G.R b)) (G.R y) b := G.gpp f2010 (G.d f976) f2017 f1485 f1826
    have f2030 : G.Pos (G.R (G.R b)) (G.R u) y := G.gpq (G.d f911) (G.d f2018) (G.c f2007) (G.c f852) (G.c f850)
    have f2035 : G.Pos b (G.R (G.R v)) (G.R y) := G.gpq (G.c f1233) (G.d f2026) (G.c f1996) (G.c f1292) (G.d f1249)
    have f2036 : G.Pos b (G.R (G.R w)) (G.R y) := G.gpq (G.d f1251) (G.d f2026) (G.c f1996) (G.c f1293) (G.d f1249)
    have g2038 : G.Pos b (G.R (G.R f)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR mf)) (G.memR my) (Dis.n02 disbf) (Dis.n01 disby) (Dis.n21 disfy) with h | h
      · exact h
      · exfalso
        have f3632 : G.Pos b (G.R y) a := G.gpq (G.c f1996) f89 (G.c f1226) h (G.d f1521)
        have f3633 : G.Pos b (G.R y) u := G.gpp h (G.c cu.c1) f3632 (G.c ruf.u2) f89
        have f3634 : G.Pos b (G.R y) v := G.gpp h (G.c cv.c1) f3632 (G.c rvf.u2) f89
        have f3636 : G.Pos b (G.R y) (G.R (G.R d)) := G.gpp h f267 f3632 (G.d f1787) f89
        have f3637 : G.Pos b (G.R y) (G.R (G.R e)) := G.gpp h f87 f3632 (G.d f1841) f89
        have f3645 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpm (G.d f1483) (G.d h) (G.d f2010) (G.c f89) (G.c f1485)
        have f3662 : G.Pos (G.R (G.R f)) (G.R y) u := G.gpm (G.d f1725) (G.d h) (G.d f2010) (G.d ruf.u2) (G.c f1485)
        have f3665 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpm (G.d f1825) (G.d h) (G.d f2010) f1787 (G.c f1485)
        have f3666 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpm (G.d f1850) (G.d h) (G.d f2010) f1841 (G.c f1485)
        have f3708 : G.Pos a u (G.R y) := G.gpq cu.c1 (G.d f3645) (G.d f3632) f1476 (G.d f89)
        have f3711 : G.Pos a v (G.R y) := G.gpq cv.c1 (G.d f3645) (G.d f3632) (G.d f1195) (G.d f89)
        have f3713 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpq (G.d f90) (G.d f3645) (G.d f3632) (G.d f1677) (G.d f89)
        have f3716 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpq (G.d f92) (G.d f3645) (G.d f3632) (G.d f1720) (G.d f89)
        have f3719 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq (G.d f267) (G.d f3645) (G.d f3632) (G.d f1754) (G.d f89)
        have f3722 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq (G.d f87) (G.d f3645) (G.d f3632) (G.d f1817) (G.d f89)
        have f3745 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.c f3632) (G.c tb.t2) (G.c ta.t0) (G.c f2026) (G.c tb.t0)
        have f3749 : G.Pos (G.R y) u (G.R (G.R v)) := G.gpq (G.d f3708) (G.d f2035) (G.d f3713) (G.c f3633) (G.c f3632)
        have f3751 : G.Pos (G.R y) u (G.R (G.R w)) := G.gpq (G.d f3708) (G.d f2036) (G.d f3716) (G.c f3633) (G.c f3632)
        have f3811 : G.Pos u v (G.R y) := G.gpm (G.d f3633) (G.d luv.u0) ruv.u0 (G.c f3708) (G.d cu.c1)
        have f3813 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq rud.u2 (G.c f3749) (G.d f3633) (G.c f1577) ruv.u2
        have f3814 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq rue.u2 (G.c f3751) (G.d f3633) (G.c f1692) ruw.u2
        have f3815 : G.Pos (G.R y) u (G.R (G.R b)) := G.gpq (G.d f3708) (G.c f2026) f3745 (G.c f3633) (G.c f3632)
        have f3816 : G.Pos (G.R y) v (G.R (G.R b)) := G.gpq (G.d f3811) (G.c f2026) f3815 (G.c f3634) (G.c f3633)
        have f3818 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d f3813) (G.c f2026) f3815 (G.c f3636) (G.c f3633)
        have f3819 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R b)) := G.gpq (G.d f3814) (G.c f2026) f3815 (G.c f3637) (G.c f3633)
        have f3821 : G.Pos v (G.R y) (G.R (G.R d)) := G.gpn (G.d f1738) (G.c f3711) (G.c ldv.u2) (G.d f3634) (G.d cv.c1)
        have f3822 : G.Pos v (G.R (G.R e)) (G.R y) := G.gpq rve.u2 (G.c f3816) (G.d f3634) (G.c f1830) (G.d cv.c3)
        have f3824 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R e)) := G.gpp (G.c f3821) (G.c f3637) (G.c f3636) (G.d f3822) (G.c f3634)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1364, f1475, f1476, f940, f3708, (G.d f1753), (G.d f1754), (G.c f1204), f3719, (G.d f1817), (G.c f1409), f3722, (G.c f1483), (G.d f3645), (G.c f3745), (G.c f1603), (G.c f1631), (G.c f1547), f3813, (G.c f1696), (G.c f1688), f3814, (G.c f1725), (G.d f3662), (G.c f3815), (G.d f1818), (G.c f1797), (G.c f3824), (G.c f1825), (G.d f3665), (G.c f3818), (G.c f1850), (G.d f3666), (G.c f3819), (G.d f2010)⟩
    have f2039 : G.Pos (G.R b) f (G.R (G.R y)) := G.rotP rfl (G.cube f).symm rfl g2038
    have g2041 : G.Pos u (G.R u) y := by
      rcases G.gp mu (G.memR mu) my (rne01 nu) (Dis.n00 disuy) (Dis.n10 disuy) with h | h
      · exact h
      · exfalso
        have f3124 : G.Pos u y (G.R b) := G.gpp h (G.c f72) (G.c g1879) (G.d f234) (G.c f217)
        have f3127 : G.Pos u y (G.R v) := G.gpp h (G.c f218) (G.c g1879) (G.d f292) (G.c f217)
        have f3140 : G.Pos (G.R u) (G.R a) y := G.gpm (G.d h) (G.c f911) (G.c f200) (G.c f2030) (G.c f1179)
        have f3141 : G.Pos (G.R u) v y := G.gpq (G.d quv.t1) f3140 (G.d h) (G.d luv.v1) (G.c f200)
        have f3143 : G.Pos (G.R u) w y := G.gpq (G.d quw.t1) f3140 (G.d h) (G.d luw.v1) (G.c f200)
        have f3145 : G.Pos (G.R u) d y := G.gpq (G.d qud.t1) f3140 (G.d h) (G.d lud.v1) (G.c f200)
        have f3147 : G.Pos (G.R u) e y := G.gpq (G.d que.t1) f3140 (G.d h) (G.d lue.v1) (G.c f200)
        have f3149 : G.Pos (G.R u) f y := G.gpq (G.d quf.t1) f3140 (G.d h) (G.d luf.v1) (G.c f200)
        have f3152 : G.Pos (G.R u) b y := G.gpm (G.d h) (G.c f948) (G.c f131) (G.c f2030) (G.c f1179)
        have f3204 : G.Pos (G.R b) (G.R a) y := G.gpm (G.d f3124) f850 (G.c f78) f2018 (G.c f1174)
        have f3205 : G.Pos (G.R b) v y := G.gpq (G.d f280) f3204 (G.d f3124) (G.c f79) (G.c f78)
        have f3206 : G.Pos (G.R b) (G.R v) y := G.gpq (G.c f349) f3204 (G.d f3124) (G.c f96) (G.c f78)
        have f3207 : G.Pos (G.R b) w y := G.gpq (G.d f313) f3204 (G.d f3124) (G.c f80) (G.c f78)
        have f3210 : G.Pos (G.R b) e y := G.gpq (G.c f189) f3204 (G.d f3124) (G.c f63) (G.c f78)
        have f3211 : G.Pos (G.R b) f y := G.gpq (G.c f213) f3204 (G.d f3124) (G.c f64) (G.c f78)
        have f3213 : G.Pos (G.R b) b y := G.gpm (G.d f3124) f851 (G.c f907) f2018 (G.c f1174)
        have f3219 : G.Pos u (G.R (G.R y)) (G.R v) := G.gpp (G.d f1859) (G.d f349) (G.c f2022) f3127 f3124
        have f3223 : G.Pos y (G.R v) b := G.gpq (G.d f3206) (G.c g1906) (G.d f3213) (G.c f3127) (G.c f3124)
        have f3234 : G.Pos y (G.R v) e := G.gpq (G.d f3206) (G.d f1911) (G.d f3210) (G.c f3127) (G.c f3124)
        have f3469 : G.Pos v y d := G.gpp (G.c f3141) (G.c ldv.u0) (G.c g1882) budv.v0 (G.c luv.u1)
        have f3470 : G.Pos v (G.R (G.R y)) (G.R u) := G.gpp (G.d f1862) (G.d f257) (G.c f2023) (G.c f3141) (G.c f3205)
        have f3471 : G.Pos y d b := G.gpq (G.d f3145) (G.c g1927) (G.d f3152) (G.c f3469) (G.d f3141)
        have f3473 : G.Pos y d e := G.gpq (G.d f3145) (G.d f1932) (G.d f3147) (G.c f3469) (G.d f3141)
        have f3474 : G.Pos y d f := G.gpq (G.d f3145) (G.d f1933) (G.d f3149) (G.c f3469) (G.d f3141)
        have f3480 : G.Pos w y e := G.gpp (G.c f3143) (G.c lew.u0) (G.c g1888) buew.v0 (G.c luw.u1)
        have f3481 : G.Pos w (G.R (G.R y)) (G.R u) := G.gpp (G.d f1865) (G.d f258) (G.c f2024) (G.c f3143) (G.c f3207)
        have f3482 : G.Pos y e b := G.gpq (G.d f3147) (G.c g1957) (G.d f3152) (G.c f3480) (G.d f3143)
        have f3483 : G.Pos y e f := G.gpq (G.d f3147) (G.d f1961) (G.d f3149) (G.c f3480) (G.d f3143)
        have f3488 : G.Pos (G.R u) d (G.R (G.R y)) := G.gpp (G.c budv.v0) (G.d f1860) f3145 (G.d f3470) f3141
        have f3491 : G.Pos (G.R u) e (G.R (G.R y)) := G.gpp (G.c buew.v0) (G.d f1860) f3147 (G.d f3481) f3143
        have f3494 : G.Pos f b y := G.gpn (G.c g1900) (G.d ruf.v0) (G.c f3149) (G.c f59) (G.c luf.u1)
        have f3495 : G.Pos f (G.R (G.R y)) (G.R u) := G.gpq (G.d g2008) (G.c f3149) (G.d ruf.v0) (G.d f1874) f3494
        have f3498 : G.Pos b (G.R (G.R y)) (G.R u) := G.gpp (G.d f1856) (G.c f95) f2013 (G.c f3152) (G.c f3213)
        have f3599 : G.Pos f (G.R (G.R y)) d := G.gpp (G.d f1874) (G.d rdf.v0) (G.c f2039) (G.d f3474) (G.c f3211)
        have f3600 : G.Pos f (G.R (G.R y)) e := G.gpp (G.d f1874) (G.d ref.v0) (G.c f2039) (G.d f3483) (G.c f3211)
        have f3601 : G.Pos b (G.R (G.R y)) (G.R v) := G.gpp (G.d f1856) (G.c f107) f2013 (G.d f3223) (G.c f3213)
        have f3603 : G.Pos b (G.R (G.R y)) d := G.gpp (G.d f1856) cd.d2 f2013 (G.d f3471) (G.c f3213)
        have f3604 : G.Pos b (G.R (G.R y)) e := G.gpp (G.d f1856) ce.d2 f2013 (G.d f3482) (G.c f3213)
        have f3605 : G.Pos (G.R v) e (G.R (G.R y)) := G.gpq (G.d buve.u1) (G.d f3601) (G.d f3219) (G.c rve.v0) (G.d ruv.u1)
        have f3612 : G.Pos e (G.R (G.R y)) d := G.gpp (G.d f1871) bdve.u1 (G.c f3605) (G.d f3473) (G.d f3234)
        exact G.no7 mb (G.memR (G.memR my)) my (G.memR mu) md me mf
          ⟨(G.d f1856), f3498, f3603, f3604, g2008, (G.c f3152), (G.d f3471), (G.d f3482), (G.c f3494), rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, f1860, f1868, f1871, f1874, (G.d f3488), (G.d f3491), (G.c f3495), (G.c f3612), (G.c f3599), (G.c f3600), (G.d f3145), (G.d f3147), (G.d f3149), f3473, f3474, f3483, (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
    have f2042 : G.Pos (G.R u) (G.R (G.R u)) (G.R y) := G.rotP rfl rfl rfl g2041
    have f2044 : G.Pos (G.R u) y a := G.gpp (G.c f2030) (G.d f217) (G.c g2041) (G.c f941) (G.c f1179)
    have f2048 : G.Pos (G.R u) (G.R (G.R a)) (G.R y) := G.gpp (G.d f1097) (G.c f1880) (G.c f94) f2042 (G.c f1200)
    have g2056 : G.Pos u (G.R u) (G.R y) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exact h
      · exfalso
        have f2944 : G.Pos u a (G.R y) := G.gpm (G.d tu.t0) (G.c f217) (G.c g1879) h g2041
        have f2946 : G.Pos u (G.R y) b := G.gpn (G.d g1906) h (G.d f131) (G.d tu.t0) g2041
        have f2947 : G.Pos u (G.R y) v := G.gpn f1908 h quv.t1 (G.d tu.t0) g2041
        have f2948 : G.Pos u (G.R y) w := G.gpn f1909 h quw.t1 (G.d tu.t0) g2041
        have f2951 : G.Pos u (G.R y) f := G.gpn f1912 h quf.t1 (G.d tu.t0) g2041
        have f2978 : G.Pos a (G.R y) b := G.gpn (G.c f1913) (G.c f2944) cu.c1 (G.d ta.t0) g1879
        have f2979 : G.Pos a (G.R y) v := G.gpn g1882 (G.c f2944) luv.u0 (G.d ta.t0) g1879
        have f2980 : G.Pos a (G.R y) w := G.gpn g1888 (G.c f2944) luw.u0 (G.d ta.t0) g1879
        have f2983 : G.Pos a (G.R y) f := G.gpn g1900 (G.c f2944) luf.u0 (G.d ta.t0) g1879
        have f2991 : G.Pos b v (G.R y) := G.gpq f1259 (G.d f2946) (G.c f1996) (G.c ruv.u0) f1258
        have f2992 : G.Pos b w (G.R y) := G.gpq f1260 (G.d f2946) (G.c f1996) (G.c ruw.u0) f1258
        have f2995 : G.Pos v (G.R y) w := G.gpq (G.d f2947) rvw.u0 (G.d buvw.u0) (G.c f2991) (G.d ruv.u0)
        have f2998 : G.Pos v (G.R y) f := G.gpq (G.d f2947) rvf.u0 (G.d buvf.u0) (G.c f2991) (G.d ruv.u0)
        have f3001 : G.Pos w (G.R y) f := G.gpq (G.d f2948) rwf.u0 (G.d buwf.u0) (G.c f2992) (G.d ruw.u0)
        exact G.no7 ma (G.memR my) mb mf mw mv mu
          ⟨f2978, f2983, f2980, f2979, (G.c f2944), (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g1990), (G.d f2992), (G.d f2991), (G.c f2946), (G.c f3001), (G.c f2998), (G.c f2951), (G.c f2995), (G.c f2948), (G.c f2947), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f2057 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl g2056
    have f2058 : G.Pos u (G.R (G.R y)) (G.R u) := G.gpn g2056 (G.d f1859) g2041 (G.d f831) (G.d tu.t0)
    have f2059 : G.Pos (G.R u) (G.R y) b := G.gpp (G.c g2056) (G.c f118) (G.c f1880) (G.c f131) (G.c f200)
    have f2060 : G.Pos (G.R u) (G.R y) v := G.gpp (G.c g2056) (G.d luv.v1) (G.c f1880) (G.d quv.t1) (G.c f200)
    have f2061 : G.Pos (G.R u) (G.R y) w := G.gpp (G.c g2056) (G.d luw.v1) (G.c f1880) (G.d quw.t1) (G.c f200)
    have f2062 : G.Pos (G.R u) (G.R y) d := G.gpp (G.c g2056) (G.d lud.v1) (G.c f1880) (G.d qud.t1) (G.c f200)
    have f2063 : G.Pos (G.R u) (G.R y) e := G.gpp (G.c g2056) (G.d lue.v1) (G.c f1880) (G.d que.t1) (G.c f200)
    have f2064 : G.Pos (G.R u) (G.R y) f := G.gpp (G.c g2056) (G.d luf.v1) (G.c f1880) (G.d quf.t1) (G.c f200)
    have f2065 : G.Pos (G.R y) u (G.R (G.R a)) := G.gpp (G.d g2056) (G.c ta.t2) (G.c tu.t0) (G.d f2048) (G.c tu.t1)
    have f2067 : G.Pos (G.R y) u (G.R (G.R u)) := G.gpp (G.d g2056) (G.c tu.t2) (G.c tu.t0) (G.d f2042) (G.c tu.t1)
    have f2073 : G.Pos (G.R (G.R u)) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm f2057
    have f2074 : G.Pos (G.R u) a (G.R (G.R y)) := G.gpq (G.c f1014) (G.d f2058) f2057 (G.d f217) f363
    have f2076 : G.Pos (G.R u) (G.R (G.R w)) (G.R (G.R y)) := G.gpq (G.d f1615) f2074 f2057 (G.c f1227) (G.c f1014)
    have f2094 : G.Pos (G.R u) y (G.R (G.R w)) := G.gpn f2076 (G.c g2041) (G.c f1182) (G.d f1860) (G.d f2058)
    have f2096 : G.Pos b (G.R v) (G.R y) := G.gpq ruv.v1 (G.c f1996) (G.d f2059) f144 f130
    have f2097 : G.Pos b (G.R w) (G.R y) := G.gpq ruw.v1 (G.c f1996) (G.d f2059) f145 f130
    have f2098 : G.Pos b d (G.R y) := G.gpq rud.v0 (G.c f1996) (G.d f2059) f129 f130
    have f2099 : G.Pos b e (G.R y) := G.gpq rue.v0 (G.c f1996) (G.d f2059) f146 f130
    have f2100 : G.Pos b (G.R (G.R y)) (G.R u) := G.gpn (G.d f2059) f2013 (G.c f95) (G.d f828) f1992
    have f2103 : G.Pos (G.R u) d (G.R (G.R y)) := G.gpq f2062 (G.d f2100) (G.d f829) (G.c rud.v0) f2059
    have f2104 : G.Pos (G.R u) e (G.R (G.R y)) := G.gpq f2063 (G.d f2100) (G.d f829) (G.c rue.v0) f2059
    have f2105 : G.Pos (G.R u) f (G.R (G.R y)) := G.gpq f2064 (G.d f2100) (G.d f829) (G.c ruf.v0) f2059
    have f2111 : G.Pos (G.R y) v (G.R (G.R a)) := G.gpp (G.c f2060) (G.c ta.t2) (G.c tv.t0) (G.d f2048) (G.c tu.t1)
    have f2114 : G.Pos (G.R y) v (G.R (G.R u)) := G.gpp (G.c f2060) (G.c tu.t2) (G.c tv.t0) (G.d f2042) (G.c tu.t1)
    have f2119 : G.Pos (G.R y) w (G.R (G.R a)) := G.gpp (G.c f2061) (G.c ta.t2) (G.c tw.t0) (G.d f2048) (G.c tu.t1)
    have f2122 : G.Pos (G.R y) w (G.R (G.R u)) := G.gpp (G.c f2061) (G.c tu.t2) (G.c tw.t0) (G.d f2042) (G.c tu.t1)
    have f2127 : G.Pos d (G.R y) e := G.gpm f136 (G.d f2062) (G.d f1896) (G.d bude.v0) f133
    have f2128 : G.Pos d (G.R y) f := G.gpm f137 (G.d f2062) (G.d f1896) (G.d budf.v0) f133
    have f2130 : G.Pos e (G.R y) f := G.gpm f180 (G.d f2063) (G.d f1899) (G.d buef.v0) f177
    have f2134 : G.Pos (G.R (G.R u)) v y := G.gpm f2073 (G.d f2114) (G.d f1546) (G.d tu.t2) (G.d f2067)
    have f2135 : G.Pos (G.R (G.R u)) w y := G.gpm f2073 (G.d f2122) f1579 (G.d tu.t2) (G.d f2067)
    have f2140 : G.Pos u y (G.R (G.R b)) := G.gpp (G.c f2073) (G.c f940) (G.c g1879) (G.d f1506) (G.c f1012)
    have f2142 : G.Pos u y (G.R (G.R w)) := G.gpp (G.c f2073) (G.c f1229) (G.c g1879) (G.d f1625) (G.c f1012)
    have f2143 : G.Pos u y (G.R (G.R d)) := G.gpp (G.c f2073) (G.c f1364) (G.c g1879) (G.d f1513) (G.c f1012)
    have f2144 : G.Pos u y (G.R (G.R e)) := G.gpp (G.c f2073) (G.c f1475) (G.c g1879) (G.d f1611) (G.c f1012)
    have f2145 : G.Pos u y (G.R (G.R f)) := G.gpp (G.c f2073) (G.c f1476) (G.c g1879) (G.d f1635) (G.c f1012)
    have f2192 : G.Pos (G.R (G.R w)) b y := G.gpq (G.d ruw.u2) (G.d f2094) (G.d f2142) (G.d ruw.v2) (G.d f1182)
    have f2198 : G.Pos (G.R (G.R w)) (G.R (G.R d)) y := G.gpq f1618 (G.d f2094) (G.d f2142) (G.c f1582) (G.d f1182)
    have f2200 : G.Pos b (G.R (G.R y)) (G.R v) := G.gpn f2096 f2013 (G.c f107) (G.d f828) f1992
    have f2201 : G.Pos b (G.R (G.R y)) d := G.gpn f2098 f2200 rdv.u1 (G.d f828) f2096
    have f2206 : G.Pos b (G.R (G.R y)) (G.R w) := G.gpn f2097 f2013 (G.c f115) (G.d f828) f1992
    have f2207 : G.Pos b (G.R (G.R y)) e := G.gpn f2099 f2206 rew.u1 (G.d f828) f2097
    have f2213 : G.Pos d e (G.R (G.R y)) := G.gpq f2127 (G.d f2201) (G.d f840) (G.c rde.u0) (G.c f2098)
    have f2214 : G.Pos d f (G.R (G.R y)) := G.gpq f2128 (G.d f2201) (G.d f840) (G.c rdf.u0) (G.c f2098)
    have f2216 : G.Pos e f (G.R (G.R y)) := G.gpq f2130 (G.d f2207) (G.d f843) (G.c ref.u0) (G.c f2099)
    have f2217 : G.Pos v y (G.R (G.R b)) := G.gpp (G.c f2134) (G.c f942) (G.c g1882) (G.d f1507) (G.c luv.u2)
    have f2219 : G.Pos v y (G.R (G.R f)) := G.gpp (G.c f2134) f1195 (G.c g1882) (G.d f1636) (G.c luv.u2)
    have f2220 : G.Pos w y (G.R (G.R b)) := G.gpp (G.c f2135) (G.c f943) (G.c g1888) (G.d f1508) (G.c luw.u2)
    have f2221 : G.Pos w y (G.R (G.R f)) := G.gpp (G.c f2135) f1146 (G.c g1888) (G.d f1637) (G.c luw.u2)
    have f2224 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.gpq f1547 (G.c f2007) (G.d f2140) (G.d f1554) (G.d f1171)
    have f2225 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1688 (G.c f2007) (G.d f2140) (G.d f1776) (G.d f1171)
    have f2226 : G.Pos (G.R (G.R b)) (G.R y) u := G.gpn (G.d f2140) f2026 (G.c cu.c3) (G.d tb.t2) f2003
    have f2229 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq f2143 (G.d f2226) (G.d tu.t0) (G.c f1547) f2140
    have f2230 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq f2144 (G.d f2226) (G.d tu.t0) (G.c f1688) f2140
    have f2231 : G.Pos u (G.R (G.R f)) (G.R y) := G.gpq f2145 (G.d f2226) (G.d tu.t0) (G.c f1725) f2140
    have f2232 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpm (G.c f1764) (G.d f2143) (G.d f1895) (G.d f1603) (G.c f1345)
    have f2233 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpm (G.c f1786) (G.d f2143) (G.d f1895) (G.d f1631) (G.c f1345)
    have f2234 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm (G.c f1840) (G.d f2144) (G.d f1898) (G.d f1696) (G.d f1439)
    have f2257 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R d)) := G.gpn f2198 (G.c f2036) (G.c f1552) (G.d tw.t2) f2192
    have f2260 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpq f2232 (G.d f2257) (G.d td.t2) (G.c f1815) (G.c f2198)
    have f2261 : G.Pos (G.R (G.R b)) (G.R y) v := G.gpn (G.d f2217) f2026 (G.c cv.c3) (G.d tb.t2) f2003
    have f2262 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn f2224 f2261 f1737 (G.d tb.t2) (G.d f2217)
    have f2263 : G.Pos v (G.R (G.R f)) (G.R y) := G.gpq f2219 (G.d f2261) (G.d tv.t0) (G.c f1833) f2217
    have f2264 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpn (G.d f2233) (G.c f2263) f1782 (G.d tf.t2) (G.d f2219)
    have f2265 : G.Pos (G.R (G.R b)) (G.R y) w := G.gpn (G.d f2220) f2026 (G.c cw.c3) (G.d tb.t2) f2003
    have f2266 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn f2225 f2265 f1834 (G.d tb.t2) (G.d f2220)
    have f2267 : G.Pos w (G.R (G.R f)) (G.R y) := G.gpq f2221 (G.d f2265) (G.d tw.t0) (G.c f1851) f2220
    have f2268 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpn (G.d f2234) (G.c f2267) f1837 (G.d tf.t2) (G.d f2221)
    have g2269 : G.Pos u (G.R y) v := by
      rcases G.gp mu mv (G.memR my) (Dis.n00 disuv) (Dis.n01 disuy) (Dis.n01 disvy) with h | h
      · exfalso
        have f2840 : G.Pos u (G.R y) a := G.gpm (G.c f1009) h (G.c f2065) (G.d luv.u0) f1266
        have f2869 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.c f2840) (G.c tb.t2) (G.c ta.t0) (G.c f2226) (G.c tu.t0)
        have f2872 : G.Pos (G.R y) a (G.R (G.R d)) := G.gpp (G.c f2840) (G.c td.t2) (G.c ta.t0) (G.d f2229) (G.c tu.t0)
        have f2873 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.c f2840) (G.c te.t2) (G.c ta.t0) (G.d f2230) (G.c tu.t0)
        have f2874 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.c f2840) (G.c tf.t2) (G.c ta.t0) (G.d f2231) (G.c tu.t0)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1364, f1475, f1476, f940, (G.d f2840), (G.d f1753), (G.d f1754), (G.c f1204), (G.c f2872), (G.d f1817), (G.c f1409), (G.c f2873), (G.c f1483), (G.c f2874), (G.c f2869), (G.c f1603), (G.c f1631), (G.c f1547), f2229, (G.c f1696), (G.c f1688), f2230, (G.c f1725), f2231, (G.d f2226), (G.d f1818), (G.c f1797), f2260, (G.c f1825), (G.d f2264), (G.d f2262), (G.c f1850), (G.d f2268), (G.d f2266), (G.d f2010)⟩
      · exact h
    have f2271 : G.Pos u (G.R y) b := G.gpn (G.d f1258) g2269 ruv.u0 (G.c f2065) f1266
    have f2272 : G.Pos u (G.R y) w := G.gpn f1267 g2269 buvw.u0 (G.c f2065) f1266
    have f2274 : G.Pos u (G.R y) f := G.gpn (G.c f1262) g2269 buvf.u0 (G.c f2065) f1266
    have f2275 : G.Pos v (G.R y) b := G.gpm (G.d ruv.u0) (G.c f2111) (G.d g2269) (G.d f1259) (G.c f1266)
    have f2276 : G.Pos v (G.R y) w := G.gpm (G.d buvw.u0) (G.c f2111) (G.d g2269) f1273 (G.c f1266)
    have f2279 : G.Pos v (G.R y) f := G.gpm (G.d buvf.u0) (G.c f2111) (G.d g2269) (G.c f1264) (G.c f1266)
    have f2290 : G.Pos b w (G.R y) := G.gpq f1260 (G.d f2271) (G.c f1996) (G.c ruw.u0) f1258
    have f2306 : G.Pos w (G.R y) f := G.gpm (G.d buwf.u0) (G.c f2119) (G.d f2272) (G.c f1265) (G.c f1267)
    have g2374 : G.Pos u (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mu (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disud) (Dis.n02 disuy) (Dis.n22 disdy) with h | h
      · exfalso
        have f2567 : G.Pos (G.R u) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f2597 : G.Pos (G.R u) b y := G.gpm f2567 (G.c f119) (G.c rud.v0) f2044 (G.d lud.u1)
        have f2601 : G.Pos (G.R u) w y := G.gpm f2567 (G.d luw.u1) (G.c budw.v0) f2044 (G.d lud.u1)
        have f2604 : G.Pos (G.R u) e y := G.gpm f2567 (G.d lue.u1) (G.c bude.v0) f2044 (G.d lud.u1)
        have f2606 : G.Pos (G.R u) f y := G.gpm f2567 (G.d luf.u1) (G.c budf.v0) f2044 (G.d lud.u1)
        have f2609 : G.Pos d b y := G.gpn (G.c f1884) (G.d rud.v0) (G.c f2567) (G.d f57) (G.c lud.u1)
        have f2616 : G.Pos d e y := G.gpn (G.c f1884) (G.d bude.v0) (G.c f2567) (G.d lde.u0) (G.c lud.u1)
        have f2618 : G.Pos d f y := G.gpn (G.c f1884) (G.d budf.v0) (G.c f2567) (G.d ldf.u0) (G.c lud.u1)
        have f2728 : G.Pos b y e := G.gpp (G.c f2597) (G.c f58) (G.d f1913) rue.v0 f119
        have f2730 : G.Pos b y f := G.gpp (G.c f2597) f59 (G.d f1913) ruf.v0 f119
        have f2770 : G.Pos w y e := G.gpp (G.c f2601) (G.c lew.u0) (G.c g1888) buew.v0 (G.c luw.u1)
        have f2771 : G.Pos y e f := G.gpq (G.d f2604) (G.d f1961) (G.d f2606) (G.c f2770) (G.d f2601)
        exact G.no7 mb (G.memR (G.memR my)) my (G.memR mu) md me mf
          ⟨(G.d f1856), f2100, f2201, f2207, g2008, (G.c f2597), (G.c f2609), f2728, f2730, rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, f1860, f1868, f1871, f1874, (G.d f2103), (G.d f2104), (G.d f2105), (G.d f2213), (G.d f2214), (G.d f2216), (G.d f2567), (G.d f2604), (G.d f2606), (G.d f2616), (G.d f2618), f2771, (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
      · exact h
    have f2376 : G.Pos (G.R (G.R d)) a (G.R (G.R y)) := G.gpp (G.d f1364) (G.c f1887) (G.c f1324) (G.d g2374) (G.c f1353)
    have g2380 : G.Pos a (G.R a) (G.R y) := by
      rcases G.gp ma (G.memR ma) (G.memR my) (rne01 na) (Dis.n01 disay) (Dis.n11 disay) with h | h
      · exact h
      · exfalso
        have f2524 : G.Pos a (G.R y) b := G.gpn (G.c f1913) h hab.t1 (G.d ta.t0) h1876
        have f2525 : G.Pos a (G.R y) u := G.gpn g1879 h cu.c2 (G.d ta.t0) h1876
        have f2526 : G.Pos a (G.R y) v := G.gpn g1882 h cv.c2 (G.d ta.t0) h1876
        have f2527 : G.Pos a (G.R y) w := G.gpn g1888 h cw.c2 (G.d ta.t0) h1876
        have f2530 : G.Pos a (G.R y) f := G.gpn g1900 h cf.d3 (G.d ta.t0) h1876
        exact G.no7 ma (G.memR my) mb mf mw mv mu
          ⟨f2524, f2530, f2527, f2526, f2525, (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g1990), (G.d f2290), (G.c f2275), (G.c f2271), (G.c f2306), (G.c f2279), (G.c f2274), (G.c f2276), (G.c f2272), (G.c g2269), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f2382 : G.Pos a (G.R u) (G.R y) := G.gpq (G.d f194) (G.d ta.t0) g2380 (G.d f2044) h1876
    have f2383 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn g2380 (G.c f2074) (G.d f194) (G.d f825) f2382
    have f2389 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm g2380 (G.c f2376) f1328 (G.d f825) f2383
    have f2425 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.d f2389) (G.c tb.t2) (G.c ta.t0) (G.c f2262) (G.c td.t2)
    have f2428 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.d f2389) (G.c te.t2) (G.c ta.t0) (G.d f2260) (G.c td.t2)
    have f2429 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.d f2389) (G.c tf.t2) (G.c ta.t0) (G.c f2264) (G.c td.t2)
    have g2455 : G.Pos a (G.R y) b := by
      rcases G.gp ma mb (G.memR my) (Dis.n00 disab) (Dis.n01 disay) (Dis.n01 disby) with h | h
      · exfalso
        have f2483 : G.Pos a u (G.R y) := G.gpq cu.c1 g2380 h cu.c2 hab.t1
        have f2484 : G.Pos a v (G.R y) := G.gpq cv.c1 g2380 h cv.c2 hab.t1
        have f2485 : G.Pos a w (G.R y) := G.gpq cw.c1 g2380 h cw.c2 hab.t1
        have f2488 : G.Pos a f (G.R y) := G.gpq (G.d f59) g2380 h cf.d3 hab.t1
        exact G.no7 ma mb mf mw mv mu (G.memR my)
          ⟨(G.d f59), cw.c1, cv.c1, cu.c1, h, lwf.u0, lvf.u0, luf.u0, f2488, lvw.u0, luw.u0, f2485, luv.u0, f2484, f2483, (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), g1990, (G.c rvw.u0), (G.c ruw.u0), f2290, (G.c ruv.u0), (G.d f2275), (G.d f2271), (G.c bvwf.u0), (G.c buwf.u0), (G.d f2306), (G.c buvf.u0), (G.d f2279), (G.d f2274), (G.c buvw.u0), (G.d f2276), (G.d f2272), (G.d g2269)⟩
      · exact h
    rcases G.gp ma mu (G.memR my) (Dis.n00 disau) (Dis.n01 disay) (Dis.n01 disuy) with h | h
    · exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
        ⟨f1364, f1475, f1476, f940, h, (G.d f1753), (G.d f1754), (G.c f1204), f2389, (G.d f1817), (G.c f1409), (G.c f2428), (G.c f1483), (G.c f2429), (G.c f2425), (G.c f1603), (G.c f1631), (G.c f1547), f2229, (G.c f1696), (G.c f1688), f2230, (G.c f1725), f2231, (G.d f2226), (G.d f1818), (G.c f1797), f2260, (G.c f1825), (G.d f2264), (G.d f2262), (G.c f1850), (G.d f2268), (G.d f2266), (G.d f2010)⟩
    · have f2466 : G.Pos a (G.R y) v := G.gpn cv.c2 h luv.u0 g2380 cu.c2
      have f2467 : G.Pos a (G.R y) w := G.gpn cw.c2 h luw.u0 g2380 cu.c2
      have f2470 : G.Pos a (G.R y) f := G.gpn cf.d3 h luf.u0 g2380 cu.c2
      exact G.no7 ma (G.memR my) mb mf mw mv mu
        ⟨g2455, f2470, f2467, f2466, h, (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g1990), (G.d f2290), (G.c f2275), (G.c f2271), (G.c f2306), (G.c f2279), (G.c f2274), (G.c f2276), (G.c f2272), (G.c g2269), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
  · have h11395 := h
    have f11396 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl h11395
    have f11397 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f11396
    have g11398 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR (G.memR mb)) (G.memR (G.memR my)) (Dis.n02 disab) (Dis.n02 disay) (Dis.n22 disby) with h | h
      · exact h
      · exfalso
        have f16639 : G.Pos (G.R a) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm h
        have f16640 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f166) h f1006 (G.d f11397) (G.d f910)
        have f16641 : G.Pos a b (G.R (G.R y)) := G.gpp hab.t1 h (G.c f925) f16640 f1006
        have f16642 : G.Pos a u (G.R (G.R y)) := G.gpp cu.c2 h f940 f16640 f1006
        have f16643 : G.Pos a v (G.R (G.R y)) := G.gpp cv.c2 h f942 f16640 f1006
        have f16644 : G.Pos a w (G.R (G.R y)) := G.gpp cw.c2 h f943 f16640 f1006
        have f16647 : G.Pos a f (G.R (G.R y)) := G.gpp cf.d3 h f946 f16640 f1006
        have f16659 : G.Pos (G.R (G.R y)) (G.R (G.R b)) b := G.gpq f1855 (G.d f16641) f1856 (G.c h) f1853
        have f16674 : G.Pos (G.R (G.R a)) (G.R y) (G.R b) := G.rotP rfl rfl rfl f16639
        have f16675 : G.Pos (G.R a) (G.R (G.R a)) y := G.gpp f166 f16639 f82 (G.d h11395) (G.d hab.t1)
        have f16691 : G.Pos (G.R a) b (G.R y) := G.gpm (G.d ta.t1) f82 f16639 f11396 f16675
        have f16692 : G.Pos y b a := G.gpq tb.t0 (G.c h11395) ta.t0 (G.c f16639) ta.t1
        have f16709 : G.Pos a y u := G.gpn f16642 h11395 cu.c2 (G.d f1853) f16640
        have f16710 : G.Pos a y v := G.gpn f16643 h11395 cv.c2 (G.d f1853) f16640
        have f16711 : G.Pos a y w := G.gpn f16644 h11395 cw.c2 (G.d f1853) f16640
        have f16714 : G.Pos a y f := G.gpn f16647 h11395 cf.d3 (G.d f1853) f16640
        have f16718 : G.Pos b (G.R (G.R y)) u := G.gpp (G.d f16659) (G.c cu.c1) (G.c f16641) cu.c3 (G.d f925)
        have f16719 : G.Pos b (G.R (G.R y)) v := G.gpp (G.d f16659) (G.c cv.c1) (G.c f16641) cv.c3 (G.d f925)
        have f16720 : G.Pos b (G.R (G.R y)) w := G.gpp (G.d f16659) (G.c cw.c1) (G.c f16641) cw.c3 (G.d f925)
        have f16724 : G.Pos b u y := G.gpq f16718 (G.c f16692) (G.d f1856) (G.c cu.c1) (G.c f16641)
        have f16725 : G.Pos b v y := G.gpq f16719 (G.c f16692) (G.d f1856) (G.c cv.c1) (G.c f16641)
        have f16726 : G.Pos b w y := G.gpq f16720 (G.c f16692) (G.d f1856) (G.c cw.c1) (G.c f16641)
        have f16727 : G.Pos u v (G.R (G.R y)) := G.gpm (G.d f16718) (G.d luv.u0) ruv.u0 (G.c f16642) (G.d cu.c1)
        have f16728 : G.Pos u w (G.R (G.R y)) := G.gpm (G.d f16718) (G.d luw.u0) ruw.u0 (G.c f16642) (G.d cu.c1)
        have f16731 : G.Pos u f (G.R (G.R y)) := G.gpm (G.d f16718) (G.d luf.u0) ruf.u0 (G.c f16642) (G.d cu.c1)
        have f16733 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f1859) (G.d f16709) f16727 (G.c f16642)
        have f16734 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f1859) (G.d f16709) f16728 (G.c f16642)
        have f16737 : G.Pos u y f := G.gpm (G.d luf.u0) (G.d f1859) (G.d f16709) f16731 (G.c f16642)
        have f16738 : G.Pos v w (G.R (G.R y)) := G.gpm (G.d f16719) (G.d lvw.u0) rvw.u0 (G.c f16643) (G.d cv.c1)
        have f16741 : G.Pos v f (G.R (G.R y)) := G.gpm (G.d f16719) (G.d lvf.u0) rvf.u0 (G.c f16643) (G.d cv.c1)
        have f16743 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f1862) (G.d f16710) f16738 (G.c f16643)
        have f16746 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.d f1862) (G.d f16710) f16741 (G.c f16643)
        have f16749 : G.Pos w f (G.R (G.R y)) := G.gpm (G.d f16720) (G.d lwf.u0) rwf.u0 (G.c f16644) (G.d cw.c1)
        have f16753 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.d f1865) (G.d f16711) f16749 (G.c f16644)
        have f16826 : G.Pos (G.R (G.R a)) b (G.R y) := G.gpp (G.c f82) f16674 (G.c f83) (G.d f11396) (G.d f71)
        have f16931 : G.Pos b (G.R y) f := G.gpp (G.c f16691) f147 (G.c f16826) cf.d1 (G.d f82)
        have f16934 : G.Pos b f y := G.gpm (G.d f16639) f16931 cf.d1 (G.d tb.t0) (G.c f16691)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.d f16692), f16714, f16711, f16710, f16709, (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f16934), (G.d f16726), (G.d f16725), (G.d f16724), (G.c f16753), (G.c f16746), (G.c f16737), (G.c f16743), (G.c f16734), (G.c f16733), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f11399 : G.Pos (G.R a) b y := G.rotP rfl (G.cube b).symm (G.cube y).symm g11398
    have f11403 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1324) g11398 (G.d f11397) (G.c f1204) (G.d f910)
    have f11404 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1429) g11398 (G.d f11397) (G.c f1409) (G.d f910)
    have f11405 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpq (G.d f1494) g11398 (G.d f11397) (G.c f1483) (G.d f910)
    have f11406 : G.Pos (G.R (G.R a)) (G.R b) (G.R y) := G.rotP rfl rfl rfl f11399
    have f11412 : G.Pos (G.R a) f y := G.gpq (G.d cf.d3) f11399 (G.d h11395) (G.c cf.d1) (G.d hab.t1)
    have f11413 : G.Pos (G.R (G.R a)) (G.R u) (G.R y) := G.gpq (G.d f94) f11406 (G.d f11396) (G.d f243) (G.d f71)
    have f11414 : G.Pos (G.R (G.R a)) (G.R v) (G.R y) := G.gpq (G.d f103) f11406 (G.d f11396) (G.c f153) (G.d f71)
    have f11415 : G.Pos (G.R (G.R a)) (G.R w) (G.R y) := G.gpq (G.d f113) f11406 (G.d f11396) (G.c f154) (G.d f71)
    have g11419 : G.Pos a y (G.R u) := by
      rcases G.gp ma (G.memR mu) my (Dis.n01 disau) (Dis.n00 disay) (Dis.n10 disuy) with h | h
      · exfalso
        have f16041 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f166) (G.c f916) h11395 (G.d f194)
        have f16042 : G.Pos a y b := G.gpn (G.d f119) h11395 hab.t1 h (G.d f194)
        have f16045 : G.Pos a y u := G.gpn f217 h11395 cu.c2 h (G.d f194)
        have f16047 : G.Pos a y v := G.gpn luv.u1 h11395 cv.c2 h (G.d f194)
        have f16050 : G.Pos a y w := G.gpn luw.u1 h11395 cw.c2 h (G.d f194)
        have f16059 : G.Pos a y f := G.gpn luf.u1 h11395 cf.d3 h (G.d f194)
        have f16062 : G.Pos a (G.R u) (G.R (G.R y)) := G.gpp (G.c f916) (G.d f1853) h (G.d f11397) f16041
        have f16063 : G.Pos a (G.R y) (G.R u) := G.gpn h (G.d f825) f16062 (G.d ta.t0) (G.d f1853)
        have f16064 : G.Pos (G.R u) (G.R (G.R a)) y := G.gpn (G.d tu.t1) (G.d f916) (G.c h) (G.c f11413) (G.d f16063)
        have f16066 : G.Pos y b (G.R u) := G.gpq tb.t0 (G.d h) tu.t1 (G.c f16042) ta.t0
        have f16118 : G.Pos (G.R (G.R a)) y (G.R a) := G.gpp (G.c f16041) (G.d f94) (G.c f16064) (G.c f166) f916
        have f16119 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f16041) (G.c f195) f16118 (G.d f1008) (G.c f166)
        have f16120 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f16041) (G.c f173) f16118 (G.d f1143) (G.c f166)
        have f16125 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f16041) (G.d f130) (G.c f16064) (G.d f1226) f916
        have f16127 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f16041) (G.d f924) (G.c f16064) (G.d f1009) f916
        have f16182 : G.Pos b u y := G.gpq f1258 (G.d f16042) (G.d f16125) (G.c cu.c1) (G.c f1226)
        have f16184 : G.Pos b v y := G.gpq f1259 (G.d f16042) (G.d f16125) (G.c cv.c1) (G.c f1226)
        have f16186 : G.Pos b w y := G.gpq f1260 (G.d f16042) (G.d f16125) (G.c cw.c1) (G.c f1226)
        have f16194 : G.Pos b f y := G.gpq ruf.v0 (G.d f16042) (G.c f16066) f59 f119
        have f16246 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f16127) (G.d f16045) f1266 (G.c f1009)
        have f16247 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f16127) (G.d f16045) f1267 (G.c f1009)
        have f16250 : G.Pos u y f := G.gpm (G.d luf.u0) (G.d f16127) (G.d f16045) (G.c f1262) (G.c f1009)
        have f16253 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f16119) (G.d f16047) f1273 (G.c f1008)
        have f16255 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.d f16119) (G.d f16047) (G.c f1264) (G.c f1008)
        have f16272 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.d f16120) (G.d f16050) (G.c f1265) (G.c f1143)
        exact G.no7 ma my mb mf mw mv mu
          ⟨f16042, f16059, f16050, f16047, f16045, (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f16194), (G.d f16186), (G.d f16184), (G.d f16182), (G.c f16272), (G.c f16255), (G.c f16250), (G.c f16253), (G.c f16247), (G.c f16246), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11420 : G.Pos (G.R a) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl g11419
    have f11421 : G.Pos (G.R (G.R a)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f11420
    have g11422 : G.Pos a y (G.R v) := by
      rcases G.gp ma (G.memR mv) my (Dis.n01 disav) (Dis.n00 disay) (Dis.n10 disvy) with h | h
      · exfalso
        have f15460 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f166) (G.c f917) h11395 (G.d f196)
        have f15461 : G.Pos a y b := G.gpn (G.d f85) h11395 hab.t1 h (G.d f196)
        have f15464 : G.Pos a y u := G.gpn f218 h11395 cu.c2 h (G.d f196)
        have f15466 : G.Pos a y v := G.gpn (G.d f20) h11395 cv.c2 h (G.d f196)
        have f15468 : G.Pos a y w := G.gpn lvw.u1 h11395 cw.c2 h (G.d f196)
        have f15477 : G.Pos a y f := G.gpn lvf.u1 h11395 cf.d3 h (G.d f196)
        have f15480 : G.Pos a (G.R v) (G.R (G.R y)) := G.gpp (G.c f917) (G.d f1853) h (G.d f11397) f15460
        have f15481 : G.Pos a (G.R y) (G.R v) := G.gpn h (G.d f825) f15480 (G.d ta.t0) (G.d f1853)
        have f15482 : G.Pos (G.R v) (G.R (G.R a)) y := G.gpn (G.d tv.t1) (G.d f917) (G.c h) (G.c f11414) (G.d f15481)
        have f15484 : G.Pos y b (G.R v) := G.gpq tb.t0 (G.d h) tv.t1 (G.c f15461) ta.t0
        have f15535 : G.Pos (G.R (G.R a)) y (G.R a) := G.gpp (G.c f15460) (G.d f103) (G.c f15482) (G.c f166) f917
        have f15536 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f15460) (G.c f173) f15535 (G.d f1143) (G.c f166)
        have f15541 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f15460) (G.d f144) (G.c f15482) (G.d f1226) f917
        have f15543 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f15460) (G.c f345) (G.c f15482) (G.d f1009) f917
        have f15545 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f15460) (G.c f350) (G.c f15482) (G.d f1008) f917
        have f15596 : G.Pos b u y := G.gpq f1258 (G.d f15461) (G.d f15541) (G.c cu.c1) (G.c f1226)
        have f15598 : G.Pos b v y := G.gpq f1259 (G.d f15461) (G.d f15541) (G.c cv.c1) (G.c f1226)
        have f15600 : G.Pos b w y := G.gpq f1260 (G.d f15461) (G.d f15541) (G.c cw.c1) (G.c f1226)
        have f15607 : G.Pos b f y := G.gpq rvf.v0 (G.d f15461) (G.c f15484) f59 f85
        have f15653 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f15543) (G.d f15464) f1266 (G.c f1009)
        have f15654 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f15543) (G.d f15464) f1267 (G.c f1009)
        have f15657 : G.Pos u y f := G.gpm (G.d luf.u0) (G.d f15543) (G.d f15464) (G.c f1262) (G.c f1009)
        have f15662 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f15545) (G.d f15466) f1273 (G.c f1008)
        have f15664 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.d f15545) (G.d f15466) (G.c f1264) (G.c f1008)
        have f15673 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.d f15536) (G.d f15468) (G.c f1265) (G.c f1143)
        exact G.no7 ma my mb mf mw mv mu
          ⟨f15461, f15477, f15468, f15466, f15464, (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f15607), (G.d f15600), (G.d f15598), (G.d f15596), (G.c f15673), (G.c f15664), (G.c f15657), (G.c f15662), (G.c f15654), (G.c f15653), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11423 : G.Pos (G.R a) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl g11422
    have f11424 : G.Pos (G.R (G.R a)) (G.R (G.R y)) v := G.rotP rfl rfl (G.cube v).symm f11423
    have g11425 : G.Pos a y (G.R w) := by
      rcases G.gp ma (G.memR mw) my (Dis.n01 disaw) (Dis.n00 disay) (Dis.n10 diswy) with h | h
      · exfalso
        have f14882 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f166) (G.c f918) h11395 (G.d f197)
        have f14883 : G.Pos a y b := G.gpn (G.d f91) h11395 hab.t1 h (G.d f197)
        have f14886 : G.Pos a y u := G.gpn f219 h11395 cu.c2 h (G.d f197)
        have f14888 : G.Pos a y v := G.gpn (G.d f98) h11395 cv.c2 h (G.d f197)
        have f14890 : G.Pos a y w := G.gpn (G.d f24) h11395 cw.c2 h (G.d f197)
        have f14898 : G.Pos a y f := G.gpn lwf.u1 h11395 cf.d3 h (G.d f197)
        have f14901 : G.Pos a (G.R w) (G.R (G.R y)) := G.gpp (G.c f918) (G.d f1853) h (G.d f11397) f14882
        have f14902 : G.Pos a (G.R y) (G.R w) := G.gpn h (G.d f825) f14901 (G.d ta.t0) (G.d f1853)
        have f14903 : G.Pos (G.R w) (G.R (G.R a)) y := G.gpn (G.d tw.t1) (G.d f918) (G.c h) (G.c f11415) (G.d f14902)
        have f14905 : G.Pos y b (G.R w) := G.gpq tb.t0 (G.d h) tw.t1 (G.c f14883) ta.t0
        have f14960 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f14882) (G.d f145) (G.c f14903) (G.d f1226) f918
        have f14962 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f14882) (G.c f435) (G.c f14903) (G.d f1009) f918
        have f14964 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f14882) (G.c f440) (G.c f14903) (G.d f1008) f918
        have f14967 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f14882) (G.c f441) (G.c f14903) (G.d f1143) f918
        have f15011 : G.Pos b u y := G.gpq f1258 (G.d f14883) (G.d f14960) (G.c cu.c1) (G.c f1226)
        have f15013 : G.Pos b v y := G.gpq f1259 (G.d f14883) (G.d f14960) (G.c cv.c1) (G.c f1226)
        have f15015 : G.Pos b w y := G.gpq f1260 (G.d f14883) (G.d f14960) (G.c cw.c1) (G.c f1226)
        have f15021 : G.Pos b f y := G.gpq rwf.v0 (G.d f14883) (G.c f14905) f59 f91
        have f15061 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f14962) (G.d f14886) f1266 (G.c f1009)
        have f15062 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f14962) (G.d f14886) f1267 (G.c f1009)
        have f15065 : G.Pos u y f := G.gpm (G.d luf.u0) (G.d f14962) (G.d f14886) (G.c f1262) (G.c f1009)
        have f15072 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f14964) (G.d f14888) f1273 (G.c f1008)
        have f15074 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.d f14964) (G.d f14888) (G.c f1264) (G.c f1008)
        have f15086 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.d f14967) (G.d f14890) (G.c f1265) (G.c f1143)
        exact G.no7 ma my mb mf mw mv mu
          ⟨f14883, f14898, f14890, f14888, f14886, (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f15021), (G.d f15015), (G.d f15013), (G.d f15011), (G.c f15086), (G.c f15074), (G.c f15065), (G.c f15072), (G.c f15062), (G.c f15061), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11426 : G.Pos (G.R a) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl g11425
    have f11427 : G.Pos (G.R (G.R a)) (G.R (G.R y)) w := G.rotP rfl rfl (G.cube w).symm f11426
    have g11428 : G.Pos b y (G.R u) := by
      rcases G.gp mb (G.memR mu) my (Dis.n01 disbu) (Dis.n00 disby) (Dis.n10 disuy) with h | h
      · exfalso
        have f14427 : G.Pos b a y := G.gpm h (G.c hab.t1) f119 (G.c f11399) (G.d f118)
        have f14431 : G.Pos b u y := G.gpq f131 f14427 h (G.c cu.c1) f119
        have f14433 : G.Pos b v y := G.gpq ruv.v0 f14427 h (G.c cv.c1) f119
        have f14436 : G.Pos b w y := G.gpq ruw.v0 f14427 h (G.c cw.c1) f119
        have f14445 : G.Pos b f y := G.gpq ruf.v0 f14427 h f59 f119
        have f14504 : G.Pos a y u := G.gpp (G.c f14427) cu.c2 h11395 cu.c1 hab.t1
        have f14505 : G.Pos a y v := G.gpp (G.c f14427) cv.c2 h11395 cv.c1 hab.t1
        have f14506 : G.Pos a y w := G.gpp (G.c f14427) cw.c2 h11395 cw.c1 hab.t1
        have f14509 : G.Pos a y f := G.gpp (G.c f14427) cf.d3 h11395 (G.d f59) hab.t1
        have f14544 : G.Pos u y v := G.gpq (G.d f14504) ruv.u0 (G.d luv.u0) (G.c f14431) (G.d cu.c1)
        have f14545 : G.Pos u y w := G.gpq (G.d f14504) ruw.u0 (G.d luw.u0) (G.c f14431) (G.d cu.c1)
        have f14548 : G.Pos u y f := G.gpq (G.d f14504) ruf.u0 (G.d luf.u0) (G.c f14431) (G.d cu.c1)
        have f14553 : G.Pos v y w := G.gpq (G.d f14505) rvw.u0 (G.d lvw.u0) (G.c f14433) (G.d cv.c1)
        have f14556 : G.Pos v y f := G.gpq (G.d f14505) rvf.u0 (G.d lvf.u0) (G.c f14433) (G.d cv.c1)
        have f14586 : G.Pos w y f := G.gpq (G.d f14506) rwf.u0 (G.d lwf.u0) (G.c f14436) (G.d cw.c1)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.c f14427), f14509, f14506, f14505, f14504, (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f14445), (G.d f14436), (G.d f14433), (G.d f14431), (G.c f14586), (G.c f14556), (G.c f14548), (G.c f14553), (G.c f14545), (G.c f14544), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11429 : G.Pos (G.R b) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl g11428
    have f11436 : G.Pos (G.R (G.R b)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f11429
    have f11446 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1353) (G.d f11436) (G.d f11421) (G.c f1547) (G.d f1349)
    have f11447 : G.Pos u (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1432) (G.d f11436) (G.d f11421) (G.c f1688) (G.d f1349)
    have f11448 : G.Pos u (G.R (G.R f)) (G.R (G.R y)) := G.gpq (G.d f1524) (G.d f11436) (G.d f11421) (G.c f1725) (G.d f1349)
    have g11449 : G.Pos b y (G.R v) := by
      rcases G.gp mb (G.memR mv) my (Dis.n01 disbv) (Dis.n00 disby) (Dis.n10 disvy) with h | h
      · exfalso
        have f13975 : G.Pos b a y := G.gpm h (G.c hab.t1) f85 (G.c f11399) f120
        have f13979 : G.Pos b u y := G.gpq (G.c ruv.u1) f13975 h (G.c cu.c1) f85
        have f13981 : G.Pos b v y := G.gpq f97 f13975 h (G.c cv.c1) f85
        have f13983 : G.Pos b w y := G.gpq rvw.v0 f13975 h (G.c cw.c1) f85
        have f13991 : G.Pos b f y := G.gpq rvf.v0 f13975 h f59 f85
        have f14050 : G.Pos a y u := G.gpp (G.c f13975) cu.c2 h11395 cu.c1 hab.t1
        have f14051 : G.Pos a y v := G.gpp (G.c f13975) cv.c2 h11395 cv.c1 hab.t1
        have f14052 : G.Pos a y w := G.gpp (G.c f13975) cw.c2 h11395 cw.c1 hab.t1
        have f14055 : G.Pos a y f := G.gpp (G.c f13975) cf.d3 h11395 (G.d f59) hab.t1
        have f14096 : G.Pos u y v := G.gpq (G.d f14050) ruv.u0 (G.d luv.u0) (G.c f13979) (G.d cu.c1)
        have f14097 : G.Pos u y w := G.gpq (G.d f14050) ruw.u0 (G.d luw.u0) (G.c f13979) (G.d cu.c1)
        have f14100 : G.Pos u y f := G.gpq (G.d f14050) ruf.u0 (G.d luf.u0) (G.c f13979) (G.d cu.c1)
        have f14108 : G.Pos v y w := G.gpq (G.d f14051) rvw.u0 (G.d lvw.u0) (G.c f13981) (G.d cv.c1)
        have f14111 : G.Pos v y f := G.gpq (G.d f14051) rvf.u0 (G.d lvf.u0) (G.c f13981) (G.d cv.c1)
        have f14121 : G.Pos w y f := G.gpq (G.d f14052) rwf.u0 (G.d lwf.u0) (G.c f13983) (G.d cw.c1)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.c f13975), f14055, f14052, f14051, f14050, (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f13991), (G.d f13983), (G.d f13981), (G.d f13979), (G.c f14121), (G.c f14111), (G.c f14100), (G.c f14108), (G.c f14097), (G.c f14096), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11450 : G.Pos (G.R b) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl g11449
    have f11457 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.rotP rfl rfl (G.cube v).symm f11450
    have f11468 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c g11398) f1737 f11457 f1204 (G.d f942)
    have f11480 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpp (G.c f1797) (G.c f11403) f1753 (G.d f11468) (G.d f1204)
    have f11481 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp (G.c f1825) (G.c f11403) f1754 (G.d f11468) (G.d f1204)
    have g11482 : G.Pos b y (G.R w) := by
      rcases G.gp mb (G.memR mw) my (Dis.n01 disbw) (Dis.n00 disby) (Dis.n10 diswy) with h | h
      · exfalso
        have f13520 : G.Pos b a y := G.gpm h (G.c hab.t1) f91 (G.c f11399) f122
        have f13524 : G.Pos b u y := G.gpq (G.c ruw.u1) f13520 h (G.c cu.c1) f91
        have f13526 : G.Pos b v y := G.gpq (G.c rvw.u1) f13520 h (G.c cv.c1) f91
        have f13528 : G.Pos b w y := G.gpq f110 f13520 h (G.c cw.c1) f91
        have f13534 : G.Pos b f y := G.gpq rwf.v0 f13520 h f59 f91
        have f13593 : G.Pos a y u := G.gpp (G.c f13520) cu.c2 h11395 cu.c1 hab.t1
        have f13594 : G.Pos a y v := G.gpp (G.c f13520) cv.c2 h11395 cv.c1 hab.t1
        have f13595 : G.Pos a y w := G.gpp (G.c f13520) cw.c2 h11395 cw.c1 hab.t1
        have f13598 : G.Pos a y f := G.gpp (G.c f13520) cf.d3 h11395 (G.d f59) hab.t1
        have f13645 : G.Pos u y v := G.gpq (G.d f13593) ruv.u0 (G.d luv.u0) (G.c f13524) (G.d cu.c1)
        have f13646 : G.Pos u y w := G.gpq (G.d f13593) ruw.u0 (G.d luw.u0) (G.c f13524) (G.d cu.c1)
        have f13648 : G.Pos u y f := G.gpq (G.d f13593) ruf.u0 (G.d luf.u0) (G.c f13524) (G.d cu.c1)
        have f13658 : G.Pos v y w := G.gpq (G.d f13594) rvw.u0 (G.d lvw.u0) (G.c f13526) (G.d cv.c1)
        have f13661 : G.Pos v y f := G.gpq (G.d f13594) rvf.u0 (G.d lvf.u0) (G.c f13526) (G.d cv.c1)
        have f13673 : G.Pos w y f := G.gpq (G.d f13595) rwf.u0 (G.d lwf.u0) (G.c f13528) (G.d cw.c1)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.c f13520), f13598, f13595, f13594, f13593, (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f13534), (G.d f13528), (G.d f13526), (G.d f13524), (G.c f13673), (G.c f13661), (G.c f13648), (G.c f13658), (G.c f13646), (G.c f13645), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11483 : G.Pos (G.R b) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl g11482
    have f11489 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.rotP rfl rfl (G.cube w).symm f11483
    have f11497 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c g11398) f1834 f11489 f1409 (G.d f943)
    have f11505 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp (G.c f1850) (G.c f11404) f1817 (G.d f11497) (G.d f1409)
    have g11506 : G.Pos b y f := by
      rcases G.gp mb mf my (Dis.n00 disbf) (Dis.n00 disby) (Dis.n00 disfy) with h | h
      · exfalso
        have f13056 : G.Pos b a y := G.gpm h (G.c hab.t1) f59 (G.c f11399) cf.d1
        have f13060 : G.Pos b u y := G.gpq (G.c ruf.u0) f13056 h (G.c cu.c1) f59
        have f13062 : G.Pos b v y := G.gpq (G.c rvf.u0) f13056 h (G.c cv.c1) f59
        have f13064 : G.Pos b w y := G.gpq (G.c rwf.u0) f13056 h (G.c cw.c1) f59
        have f13073 : G.Pos f a y := G.gpn (G.c f11412) (G.c f59) (G.c h) (G.c cf.d3) (G.d cf.d1)
        have f13077 : G.Pos f u y := G.gpp (G.c luf.u0) (G.c h) (G.d ruf.u0) f13073 (G.c f59)
        have f13079 : G.Pos f v y := G.gpp (G.c lvf.u0) (G.c h) (G.d rvf.u0) f13073 (G.c f59)
        have f13081 : G.Pos f w y := G.gpp (G.c lwf.u0) (G.c h) (G.d rwf.u0) f13073 (G.c f59)
        have f13125 : G.Pos a y u := G.gpp (G.c f13056) cu.c2 h11395 cu.c1 hab.t1
        have f13126 : G.Pos a y v := G.gpp (G.c f13056) cv.c2 h11395 cv.c1 hab.t1
        have f13127 : G.Pos a y w := G.gpp (G.c f13056) cw.c2 h11395 cw.c1 hab.t1
        have f13158 : G.Pos u y v := G.gpq (G.d f13125) ruv.u0 (G.d luv.u0) (G.c f13060) (G.d cu.c1)
        have f13159 : G.Pos u y w := G.gpq (G.d f13125) ruw.u0 (G.d luw.u0) (G.c f13060) (G.d cu.c1)
        have f13188 : G.Pos v y w := G.gpq (G.d f13126) rvw.u0 (G.d lvw.u0) (G.c f13062) (G.d cv.c1)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.c f13056), (G.c f13073), f13127, f13126, f13125, (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d h), (G.d f13064), (G.d f13062), (G.d f13060), (G.d f13081), (G.d f13079), (G.d f13077), (G.c f13188), (G.c f13159), (G.c f13158), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11507 : G.Pos (G.R b) (G.R y) (G.R f) := G.rotP rfl rfl rfl g11506
    have f11508 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.rotP rfl rfl rfl f11507
    have g11509 : G.Pos b f (G.R (G.R y)) := by
      rcases G.gp mb mf (G.memR (G.memR my)) (Dis.n00 disbf) (Dis.n02 disby) (Dis.n02 disfy) with h | h
      · exact h
      · exfalso
        have f12594 : G.Pos (G.R b) y (G.R f) := G.rotP rfl (G.cube y).symm rfl h
        have f12595 : G.Pos b (G.R (G.R y)) (G.R a) := G.gpp (G.d f1856) cf.d1 h (G.c f11399) g11506
        have f12608 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl f12594
        have f12622 : G.Pos (G.R a) a (G.R (G.R y)) := G.gpp (G.d hab.t1) (G.d f1854) (G.d h11395) (G.d f12595) f11399
        have f12694 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpp (G.d f827) f1483 f12608 (G.c g11398) f11508
        have f12698 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f827) f1825 f12608 f11468 f11508
        have f12699 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f827) f1850 f12608 f11497 f11508
        have f12701 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpq (G.d f12608) (G.c f11405) (G.d f1483) (G.d f845) (G.d f11508)
        have f12705 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpq (G.d f12608) (G.c f11481) (G.d f1825) (G.d f845) (G.d f11508)
        have f12706 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpq (G.d f12608) (G.c f11505) (G.d f1850) (G.d f845) (G.d f11508)
        have f12790 : G.Pos a (G.R a) (G.R y) := G.gpm (G.d ta.t0) (G.c f12622) h11395 (G.d f825) (G.d f1853)
        have f12902 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq f1328 (G.d f12694) f12790 (G.c f1204) f1006
        have f12904 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq f1495 (G.d f12694) f12790 (G.c f1409) f1006
        have f12975 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1797) (G.c f12902) f1753 (G.d f12698) (G.d f1204)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my) (G.memR (G.memR my))
          ⟨(G.d f1753), (G.d f1754), (G.c f1204), f12902, f11403, (G.d f1817), (G.c f1409), f12904, f11404, (G.c f1483), (G.d f12701), f11405, (G.d f12694), g11398, (G.d f825), (G.d f1818), (G.c f1797), f12975, f11480, (G.c f1825), (G.d f12705), f11481, (G.d f12698), (G.d f11468), (G.d f839), (G.c f1850), (G.d f12706), f11505, (G.d f12699), (G.d f11497), (G.d f842), (G.d f12608), (G.d f11508), (G.d f845), (G.d f827)⟩
    have g11512 : G.Pos b y (G.R f) := by
      rcases G.gp mb (G.memR mf) my (Dis.n01 disbf) (Dis.n00 disby) (Dis.n10 disfy) with h | h
      · exfalso
        have f12163 : G.Pos (G.R b) (G.R (G.R f)) (G.R y) := G.rotP rfl rfl rfl h
        have f12164 : G.Pos b a y := G.gpm h (G.c hab.t1) f88 (G.c f11399) f127
        have f12192 : G.Pos (G.R (G.R b)) f (G.R (G.R y)) := G.rotP rfl (G.cube f).symm rfl f12163
        have f12221 : G.Pos a y u := G.gpp (G.c f12164) cu.c2 h11395 cu.c1 hab.t1
        have f12226 : G.Pos a y f := G.gpp (G.c f12164) cf.d3 h11395 (G.d f59) hab.t1
        have f12393 : G.Pos f (G.R (G.R y)) a := G.gpp (G.c f12192) (G.c f59) (G.c g11509) (G.c f946) (G.c f976)
        have f12521 : G.Pos a u (G.R (G.R y)) := G.gpm (G.d f12393) f12221 luf.u0 (G.d f1853) f12226
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨f1364, f1475, f1476, f940, f12521, (G.d f1753), (G.d f1754), (G.c f1204), f11403, (G.d f1817), (G.c f1409), f11404, (G.c f1483), f11405, g11398, (G.c f1603), (G.c f1631), (G.c f1547), f11446, (G.c f1696), (G.c f1688), f11447, (G.c f1725), f11448, (G.d f11436), (G.d f1818), (G.c f1797), f11480, (G.c f1825), f11481, (G.d f11468), (G.c f1850), f11505, (G.d f11497), (G.d f11508)⟩
      · exact h
    have f11513 : G.Pos (G.R b) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl g11512
    have f11514 : G.Pos b y (G.R b) := G.gpp (G.c f11399) (G.d f898) g11512 hab.t2 f127
    have f11524 : G.Pos (G.R (G.R b)) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm f11513
    have f11535 : G.Pos b (G.R b) (G.R (G.R y)) := G.gpm g11509 f11514 cf.d2 (G.d f1856) g11506
    have f11544 : G.Pos (G.R (G.R b)) (G.R (G.R y)) b := G.gpp (G.c g11398) (G.d f976) f11524 f925 (G.d f946)
    have f11562 : G.Pos b (G.R (G.R a)) (G.R (G.R y)) := G.gpq (G.d f83) (G.d f11544) f11535 (G.d f1249) (G.d f851)
    have g11815 : G.Pos u (G.R (G.R y)) v := by
      rcases G.gp mu mv (G.memR (G.memR my)) (Dis.n00 disuv) (Dis.n02 disuy) (Dis.n02 disvy) with h | h
      · exfalso
        have f12087 : G.Pos u (G.R (G.R y)) a := G.gpm (G.c f1009) h (G.d f11421) (G.d luv.u0) f1266
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨f1364, f1475, f1476, f940, (G.d f12087), (G.d f1753), (G.d f1754), (G.c f1204), f11403, (G.d f1817), (G.c f1409), f11404, (G.c f1483), f11405, g11398, (G.c f1603), (G.c f1631), (G.c f1547), f11446, (G.c f1696), (G.c f1688), f11447, (G.c f1725), f11448, (G.d f11436), (G.d f1818), (G.c f1797), f11480, (G.c f1825), f11481, (G.d f11468), (G.c f1850), f11505, (G.d f11497), (G.d f11508)⟩
      · exact h
    have f11817 : G.Pos u (G.R (G.R y)) b := G.gpn (G.d f1258) g11815 ruv.u0 (G.d f11421) f1266
    have f11818 : G.Pos u (G.R (G.R y)) w := G.gpn f1267 g11815 buvw.u0 (G.d f11421) f1266
    have f11820 : G.Pos u (G.R (G.R y)) f := G.gpn (G.c f1262) g11815 buvf.u0 (G.d f11421) f1266
    have f11821 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d ruv.u0) (G.d f11424) (G.d g11815) (G.d f1259) (G.c f1266)
    have f11822 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d buvw.u0) (G.d f11424) (G.d g11815) f1273 (G.c f1266)
    have f11825 : G.Pos v (G.R (G.R y)) f := G.gpm (G.d buvf.u0) (G.d f11424) (G.d g11815) (G.c f1264) (G.c f1266)
    have f11836 : G.Pos b w (G.R (G.R y)) := G.gpq f1260 (G.d f11817) f11562 (G.c ruw.u0) f1258
    have f11852 : G.Pos w (G.R (G.R y)) f := G.gpm (G.d buwf.u0) (G.d f11427) (G.d f11818) (G.c f1265) (G.c f1267)
    have g11926 : G.Pos a (G.R a) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR ma) (G.memR (G.memR my)) (rne01 na) (Dis.n02 disay) (Dis.n12 disay) with h | h
      · exact h
      · exfalso
        have f12043 : G.Pos a (G.R (G.R y)) b := G.gpn f1226 h hab.t1 (G.d f11397) (G.d f166)
        have f12044 : G.Pos a (G.R (G.R y)) u := G.gpn f1009 h cu.c2 (G.d f11397) (G.d f166)
        have f12045 : G.Pos a (G.R (G.R y)) v := G.gpn f1008 h cv.c2 (G.d f11397) (G.d f166)
        have f12046 : G.Pos a (G.R (G.R y)) w := G.gpn f1143 h cw.c2 (G.d f11397) (G.d f166)
        have f12049 : G.Pos a (G.R (G.R y)) f := G.gpn f1228 h cf.d3 (G.d f11397) (G.d f166)
        exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
          ⟨f12043, f12049, f12046, f12045, f12044, (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g11509), (G.d f11836), (G.c f11821), (G.c f11817), (G.c f11852), (G.c f11825), (G.c f11820), (G.c f11822), (G.c f11818), (G.c g11815), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have g11974 : G.Pos a (G.R (G.R y)) b := by
      rcases G.gp ma mb (G.memR (G.memR my)) (Dis.n00 disab) (Dis.n02 disay) (Dis.n02 disby) with h | h
      · exfalso
        have f12002 : G.Pos a u (G.R (G.R y)) := G.gpq cu.c1 g11926 h cu.c2 hab.t1
        have f12003 : G.Pos a v (G.R (G.R y)) := G.gpq cv.c1 g11926 h cv.c2 hab.t1
        have f12004 : G.Pos a w (G.R (G.R y)) := G.gpq cw.c1 g11926 h cw.c2 hab.t1
        have f12007 : G.Pos a f (G.R (G.R y)) := G.gpq (G.d f59) g11926 h cf.d3 hab.t1
        exact G.no7 ma mb mf mw mv mu (G.memR (G.memR my))
          ⟨(G.d f59), cw.c1, cv.c1, cu.c1, h, lwf.u0, lvf.u0, luf.u0, f12007, lvw.u0, luw.u0, f12004, luv.u0, f12003, f12002, (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), g11509, (G.c rvw.u0), (G.c ruw.u0), f11836, (G.c ruv.u0), (G.d f11821), (G.d f11817), (G.c bvwf.u0), (G.c buwf.u0), (G.d f11852), (G.c buvf.u0), (G.d f11825), (G.d f11820), (G.c buvw.u0), (G.d f11822), (G.d f11818), (G.d g11815)⟩
      · exact h
    rcases G.gp ma mu (G.memR (G.memR my)) (Dis.n00 disau) (Dis.n02 disay) (Dis.n02 disuy) with h | h
    · exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
        ⟨f1364, f1475, f1476, f940, h, (G.d f1753), (G.d f1754), (G.c f1204), f11403, (G.d f1817), (G.c f1409), f11404, (G.c f1483), f11405, g11398, (G.c f1603), (G.c f1631), (G.c f1547), f11446, (G.c f1696), (G.c f1688), f11447, (G.c f1725), f11448, (G.d f11436), (G.d f1818), (G.c f1797), f11480, (G.c f1825), f11481, (G.d f11468), (G.c f1850), f11505, (G.d f11497), (G.d f11508)⟩
    · have f11985 : G.Pos a (G.R (G.R y)) v := G.gpn cv.c2 h luv.u0 g11926 cu.c2
      have f11986 : G.Pos a (G.R (G.R y)) w := G.gpn cw.c2 h luw.u0 g11926 cu.c2
      have f11989 : G.Pos a (G.R (G.R y)) f := G.gpn cf.d3 h luf.u0 g11926 cu.c2
      exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
        ⟨g11974, f11989, f11986, f11985, h, (G.d f59), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g11509), (G.d f11836), (G.c f11821), (G.c f11817), (G.c f11852), (G.c f11825), (G.c f11820), (G.c f11822), (G.c f11818), (G.c g11815), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩

end ErdosSzekeres.CapOrbit
