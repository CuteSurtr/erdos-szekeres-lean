import CapTreeBase

/-!
# Case trees (generated)

The tree was found by a search program; every step below is an explicit term checked by the kernel.
-/

set_option maxRecDepth 4000

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Two hull orbits, three orbits in each cap in hull order CDCCDD, and an orbit containing all eight force a convex heptagon. Case tree with 42 leaves. -/
theorem par33_CDCCDD (G : HullGeo Pt) {a b u v w d e f y : Pt}
    (ma : G.mem a) (mb : G.mem b) (mu : G.mem u) (mv : G.mem v) (mw : G.mem w) (md : G.mem d) (me : G.mem e) (mf : G.mem f) (my : G.mem y)
    (disab : Dis G.toGeo a b) (disau : Dis G.toGeo a u) (disav : Dis G.toGeo a v) (disaw : Dis G.toGeo a w) (disad : Dis G.toGeo a d) (disae : Dis G.toGeo a e) (disaf : Dis G.toGeo a f) (disay : Dis G.toGeo a y) (disbu : Dis G.toGeo b u) (disbv : Dis G.toGeo b v) (disbw : Dis G.toGeo b w) (disbd : Dis G.toGeo b d) (disbe : Dis G.toGeo b e) (disbf : Dis G.toGeo b f) (disby : Dis G.toGeo b y) (disuv : Dis G.toGeo u v) (disud : Dis G.toGeo u d) (disuy : Dis G.toGeo u y) (disvy : Dis G.toGeo v y) (diswy : Dis G.toGeo w y) (disdy : Dis G.toGeo d y) (disey : Dis G.toGeo e y) (disfy : Dis G.toGeo f y)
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
    (budw : Sup G.toGeo u w d)
    (bude : Sup G.toGeo u e d)
    (budf : Sup G.toGeo u f d)
    (luv : Sup G.toGeo a v u)
    (ruv : Sup G.toGeo u b v)
    (quv : Hx G.toGeo u v)
    (buvw : Sup G.toGeo u w v)
    (buve : Sup G.toGeo u e v)
    (buvf : Sup G.toGeo u f v)
    (luw : Sup G.toGeo a w u)
    (ruw : Sup G.toGeo u b w)
    (quw : Hx G.toGeo u w)
    (buwe : Sup G.toGeo u e w)
    (buwf : Sup G.toGeo u f w)
    (lue : Sup G.toGeo a e u)
    (rue : Sup G.toGeo u b e)
    (que : Hx G.toGeo u e)
    (buef : Sup G.toGeo u f e)
    (luf : Sup G.toGeo a f u)
    (ruf : Sup G.toGeo u b f)
    (quf : Hx G.toGeo u f)
    (ldv : Sup G.toGeo a v d)
    (rdv : Sup G.toGeo b d v)
    (qdv : Hx G.toGeo v d)
    (bdvw : Sup G.toGeo w d v)
    (bdve : Sup G.toGeo e d v)
    (bdvf : Sup G.toGeo f d v)
    (ldw : Sup G.toGeo a w d)
    (rdw : Sup G.toGeo b d w)
    (qdw : Hx G.toGeo w d)
    (bdwe : Sup G.toGeo e d w)
    (bdwf : Sup G.toGeo f d w)
    (lde : Sup G.toGeo a e d)
    (rde : Sup G.toGeo b d e)
    (qde : Hx G.toGeo e d)
    (bdef : Sup G.toGeo f d e)
    (ldf : Sup G.toGeo a f d)
    (rdf : Sup G.toGeo b d f)
    (qdf : Hx G.toGeo f d)
    (lvw : Sup G.toGeo a w v)
    (rvw : Sup G.toGeo v b w)
    (qvw : Hx G.toGeo v w)
    (bvwe : Sup G.toGeo v e w)
    (bvwf : Sup G.toGeo v f w)
    (lve : Sup G.toGeo a e v)
    (rve : Sup G.toGeo v b e)
    (qve : Hx G.toGeo v e)
    (bvef : Sup G.toGeo v f e)
    (lvf : Sup G.toGeo a f v)
    (rvf : Sup G.toGeo v b f)
    (qvf : Hx G.toGeo v f)
    (lwe : Sup G.toGeo a e w)
    (rwe : Sup G.toGeo w b e)
    (qwe : Hx G.toGeo w e)
    (lwf : Sup G.toGeo a f w)
    (rwf : Sup G.toGeo w b f)
    (qwf : Hx G.toGeo w f)
    (lef : Sup G.toGeo a f e)
    (ref : Sup G.toGeo b e f)
    (qef : Hx G.toGeo f e)
    (ta : Tri G.toGeo y a)
    (tb : Tri G.toGeo y b)
    (tu : Tri G.toGeo y u)
    (tv : Tri G.toGeo y v)
    (tw : Tri G.toGeo y w)
    (td : Tri G.toGeo y d)
    (te : Tri G.toGeo y e)
    (tf : Tri G.toGeo y f) : False := by
  have f0 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f1 : G.Pos a u G.O := G.gpq cu.c1 (G.c na) (G.c hab.o1) cu.c2 hab.t1
  have f2 : G.Pos a v G.O := G.gpq cv.c1 (G.c na) (G.c hab.o1) cv.c2 hab.t1
  have f3 : G.Pos a w G.O := G.gpq cw.c1 (G.c na) (G.c hab.o1) cw.c2 hab.t1
  have f4 : G.Pos a d G.O := G.gpq ldv.u0 (G.c na) f2 cd.d3 cv.c2
  have f5 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f6 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f7 : G.Pos (G.R a) G.O f := G.gpp (G.d na) (G.c cf.d1) (G.d hab.o2) (G.d cf.d3) (G.d hab.t1)
  have f8 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c lud.v0) f5 (G.d cu.c2) (G.d cd.d3)
  have f9 : G.Pos (G.R a) G.O v := G.gpp (G.d na) (G.c lve.v0) f6 (G.d cv.c2) (G.d ce.d3)
  have f10 : G.Pos (G.R a) G.O w := G.gpp (G.d na) (G.c lwe.v0) f6 (G.d cw.c2) (G.d ce.d3)
  have f11 : G.Pos G.O a e := G.gpp (G.d f1) (G.c f6) na que.o1 (G.c f8)
  have f13 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f14 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f15 : G.Pos b d G.O := G.gpq cd.d1 (G.c nb) (G.c hab.o2) cd.d2 hab.t2
  have f16 : G.Pos b e G.O := G.gpq ce.d1 (G.c nb) (G.c hab.o2) ce.d2 hab.t2
  have f17 : G.Pos b f G.O := G.gpq cf.d1 (G.c nb) (G.c hab.o2) cf.d2 hab.t2
  have f18 : G.Pos G.O (G.R u) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl nu
  have f19 : G.Pos G.O (G.R v) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl nv
  have f20 : G.Pos v (G.R v) a := G.gpq quv.t2 (G.c f2) (G.c luv.u1) (G.c nv) (G.c quv.o2)
  have f21 : G.Pos v (G.R a) (G.R v) := G.gpp luv.v1 (G.c nv) (G.d f9) quv.t2 (G.c quv.o2)
  have f22 : G.Pos v (G.R v) u := G.gpq quv.t2 (G.d quv.o1) (G.c quv.t1) (G.c nv) (G.c quv.o2)
  have f23 : G.Pos G.O (G.R w) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl nw
  have f24 : G.Pos w (G.R w) a := G.gpq quw.t2 (G.c f3) (G.c luw.u1) (G.c nw) (G.c quw.o2)
  have f25 : G.Pos w (G.R w) v := G.gpp (G.c nw) (G.c lvw.u0) f24 (G.d qvw.o1) (G.c f3)
  have f27 : G.Pos w (G.R w) u := G.gpq quw.t2 (G.d quw.o1) (G.c quw.t1) (G.c nw) (G.c quw.o2)
  have f28 : G.Pos (G.R w) G.O (G.R v) := G.gpp (G.d nw) (G.c bdvw.v1) (G.d qdw.o2) (G.d qvw.t2) (G.d qdw.t1)
  have f29 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f30 : G.Pos d (G.R d) a := G.gpq qud.t2 (G.c f4) (G.c lud.u1) (G.c nd) (G.c qud.o2)
  have f31 : G.Pos d (G.R a) (G.R d) := G.gpp lud.v1 (G.c nd) (G.d f5) qud.t2 (G.c qud.o2)
  have f32 : G.Pos d (G.R d) b := G.gpq qdv.t2 (G.c f15) (G.c rdv.u1) (G.c nd) (G.c qdv.o2)
  have f37 : G.Pos d (G.R d) v := G.gpq qdv.t2 (G.d qdv.o1) (G.c qdv.t1) (G.c nd) (G.c qdv.o2)
  have f38 : G.Pos G.O (G.R e) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl ne
  have f39 : G.Pos e (G.R e) a := G.gpq que.t2 (G.d f11) (G.c lue.u1) (G.c ne) (G.c que.o2)
  have f40 : G.Pos e (G.R e) v := G.gpp (G.c ne) (G.c lve.u0) f39 (G.d qve.o1) (G.d f11)
  have f41 : G.Pos e (G.R e) w := G.gpp (G.c ne) (G.c lwe.u0) f39 (G.d qwe.o1) (G.d f11)
  have f42 : G.Pos e (G.R a) (G.R e) := G.gpp lue.v1 (G.c ne) (G.d f6) que.t2 (G.c que.o2)
  have f43 : G.Pos e (G.R e) b := G.gpq qef.t2 (G.c f16) (G.c ref.u1) (G.c ne) (G.c qef.o2)
  have f45 : G.Pos e (G.R e) f := G.gpq qef.t2 (G.d qef.o1) (G.c qef.t1) (G.c ne) (G.c qef.o2)
  have f46 : G.Pos (G.R e) G.O (G.R v) := G.gpp (G.d ne) (G.c bdve.v1) (G.d qde.o2) (G.d qve.t2) (G.d qde.t1)
  have f48 : G.Pos G.O (G.R f) (G.R (G.R f)) := G.rotP G.RO.symm rfl rfl nf
  have f52 : G.Pos f (G.R a) (G.R f) := G.gpp luf.v1 (G.c nf) (G.d f7) quf.t2 (G.c quf.o2)
  have f53 : G.Pos f (G.R f) u := G.gpq quf.t2 (G.d quf.o1) (G.c quf.t1) (G.c nf) (G.c quf.o2)
  have f57 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f58 : G.Pos a b d := G.gpp cv.c1 f4 (G.c hab.o1) ldv.u0 f2
  have f59 : G.Pos b e a := G.gpq ce.d1 (G.d hab.o1) (G.c hab.t1) f16 (G.c hab.o2)
  have f60 : G.Pos b f a := G.gpq cf.d1 (G.d hab.o1) (G.c hab.t1) f17 (G.c hab.o2)
  have f61 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f62 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f57) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f63 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f57) (G.c cd.d1) (G.c hab.t2) f5 (G.d hab.o2)
  have f64 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f57) (G.c ce.d1) (G.c hab.t2) f6 (G.d hab.o2)
  have f65 : G.Pos (G.R a) (G.R b) f := G.gpp (G.c f57) (G.c cf.d1) (G.c hab.t2) f7 (G.d hab.o2)
  have f66 : G.Pos (G.R a) u b := G.gpq f8 (G.c cd.d1) (G.d hab.o2) (G.c lud.v0) f5
  have f67 : G.Pos (G.R a) v b := G.gpq f9 (G.c ce.d1) (G.d hab.o2) (G.c lve.v0) f6
  have f68 : G.Pos (G.R a) w b := G.gpq f10 (G.c ce.d1) (G.d hab.o2) (G.c lwe.v0) f6
  have f69 : G.Pos G.O d (G.R b) := G.gpq (G.d f15) f57 nb (G.c f5) hab.o2
  have f70 : G.Pos G.O e (G.R b) := G.gpq (G.d f16) f57 nb (G.c f6) hab.o2
  have f71 : G.Pos G.O f (G.R b) := G.gpq (G.d f17) f57 nb (G.c f7) hab.o2
  have f72 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f73 : G.Pos a u (G.R b) := G.gpq cu.c1 (G.d f62) (G.d f14) cu.c2 hab.t1
  have f74 : G.Pos a v (G.R b) := G.gpq cv.c1 (G.d f62) (G.d f14) cv.c2 hab.t1
  have f76 : G.Pos a d (G.R b) := G.gpq f58 (G.d f62) (G.d f14) cd.d3 hab.t1
  have f77 : G.Pos a e (G.R b) := G.gpq (G.d f59) (G.d f62) (G.d f14) ce.d3 hab.t1
  have f78 : G.Pos a f (G.R b) := G.gpq (G.d f60) (G.d f62) (G.d f14) cf.d3 hab.t1
  have f79 : G.Pos (G.R a) (G.R b) u := G.gpp f62 f66 (G.c hab.t2) (G.d cu.c2) (G.d hab.t1)
  have f80 : G.Pos (G.R a) (G.R b) v := G.gpp f62 f67 (G.c hab.t2) (G.d cv.c2) (G.d hab.t1)
  have f82 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f83 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f72 (G.d hab.o2) (G.c hab.t2) (G.c f0) (G.c f57)
  have f84 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f61) (G.d hab.t2) (G.c f72) (G.d nb) (G.d f57)
  have f85 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f86 : G.Pos b (G.R v) a := G.gpq rdv.u1 (G.c cu.c1) (G.c f58) (G.c ruv.u1) (G.c rud.u0)
  have f87 : G.Pos b (G.R e) a := G.gpq rve.v1 (G.c cu.c1) f86 (G.c rue.u1) (G.c ruv.u1)
  have f88 : G.Pos b (G.R (G.R e)) a := G.gpq rve.v2 (G.c cu.c1) f86 (G.c rue.u2) (G.c ruv.u1)
  have f89 : G.Pos b (G.R f) a := G.gpq rvf.v1 (G.c cu.c1) f86 (G.c ruf.u1) (G.c ruv.u1)
  have f90 : G.Pos b (G.R (G.R f)) a := G.gpq rvf.v2 (G.c cu.c1) f86 (G.c ruf.u2) (G.c ruv.u1)
  have f91 : G.Pos b (G.R (G.R v)) a := G.gpq rdv.u2 (G.c cu.c1) (G.c f58) (G.c ruv.u2) (G.c rud.u0)
  have f92 : G.Pos b (G.R w) a := G.gpq rdw.u1 (G.c cu.c1) (G.c f58) (G.c ruw.u1) (G.c rud.u0)
  have f93 : G.Pos b (G.R (G.R w)) a := G.gpq rdw.u2 (G.c cu.c1) (G.c f58) (G.c ruw.u2) (G.c rud.u0)
  have f94 : G.Pos b (G.R d) a := G.gpq (G.d f32) (G.c cu.c1) (G.c f58) (G.c rud.u1) (G.c rud.u0)
  have f95 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f96 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f97 : G.Pos (G.R a) (G.R b) (G.R v) := G.rotP rfl rfl rfl cv.c1
  have f98 : G.Pos b (G.R v) v := G.gpp rvw.v0 (G.c cv.c1) f86 (G.c rvw.u0) (G.c cw.c1)
  have f99 : G.Pos v (G.R w) a := G.gpm (G.c ldv.u0) rvw.u1 (G.d bdvw.v0) (G.d cv.c1) (G.d rdv.u0)
  have f100 : G.Pos v (G.R e) a := G.gpm (G.c ldv.u0) rve.u1 (G.d bdve.v0) (G.d cv.c1) (G.d rdv.u0)
  have f101 : G.Pos v (G.R f) a := G.gpm (G.c ldv.u0) rvf.u1 (G.d bdvf.v0) (G.d cv.c1) (G.d rdv.u0)
  have f102 : G.Pos v e (G.R f) := G.gpm rvf.u1 (G.d lve.u0) rve.u0 f101 (G.d cv.c1)
  have f103 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f104 : G.Pos v (G.R a) (G.R w) := G.gpp ldv.v0 f99 (G.c cv.c2) (G.d bdvw.v0) (G.c ldv.u0)
  have f105 : G.Pos v (G.R a) (G.R e) := G.gpp ldv.v0 f100 (G.c cv.c2) (G.d bdve.v0) (G.c ldv.u0)
  have f106 : G.Pos v (G.R a) (G.R f) := G.gpp ldv.v0 f101 (G.c cv.c2) (G.d bdvf.v0) (G.c ldv.u0)
  have f107 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f109 : G.Pos a w (G.R e) := G.gpq cw.c1 (G.d f100) (G.d f87) lvw.u0 cv.c1
  have f110 : G.Pos a w (G.R f) := G.gpq cw.c1 (G.d f101) (G.d f89) lvw.u0 cv.c1
  have f111 : G.Pos a e (G.R f) := G.gpq (G.d f59) f110 (G.d f89) lwe.u0 cw.c1
  have f112 : G.Pos b (G.R w) w := G.gpp rwe.v0 (G.c cw.c1) f92 (G.c rwe.u0) f59
  have f113 : G.Pos w (G.R e) u := G.gpn (G.d ruw.u0) (G.c f109) (G.c luw.u0) rwe.u1 (G.d cw.c1)
  have f114 : G.Pos w (G.R f) u := G.gpn (G.d ruw.u0) (G.c f110) (G.c luw.u0) rwf.u1 (G.d cw.c1)
  have f115 : G.Pos w (G.R e) v := G.gpn (G.d rvw.u0) (G.c f109) (G.c lvw.u0) rwe.u1 (G.d cw.c1)
  have f116 : G.Pos w (G.R f) v := G.gpn (G.d rvw.u0) (G.c f110) (G.c lvw.u0) rwf.u1 (G.d cw.c1)
  have f117 : G.Pos w e (G.R f) := G.gpm rwf.u1 (G.d lwe.u0) rwe.u0 (G.c f110) (G.d cw.c1)
  have f118 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f119 : G.Pos w (G.R a) (G.R e) := G.gpp ldw.v0 (G.c f109) (G.c cw.c2) (G.d bdwe.v0) (G.c ldw.u0)
  have f121 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f122 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f123 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f0) (G.c cd.d1) f83 f5 (G.d hab.o2)
  have f124 : G.Pos (G.R a) (G.R u) b := G.gpq f85 (G.c cd.d1) (G.c hab.t2) (G.c lud.v1) f63
  have f125 : G.Pos b (G.R u) a := G.gpq (G.d f124) (G.c f58) (G.c hab.t1) rud.v0 cd.d1
  have f126 : G.Pos b (G.R a) (G.R v) := G.gpp cd.d1 f86 (G.c hab.t1) rdv.u1 (G.c f58)
  have f127 : G.Pos b (G.R a) (G.R (G.R v)) := G.gpp cd.d1 f91 (G.c hab.t1) rdv.u2 (G.c f58)
  have f129 : G.Pos b (G.R a) (G.R (G.R w)) := G.gpp cd.d1 f93 (G.c hab.t1) rdw.u2 (G.c f58)
  have f130 : G.Pos b (G.R a) (G.R d) := G.gpp cd.d1 f94 (G.c hab.t1) (G.d f32) (G.c f58)
  have f131 : G.Pos b (G.R a) (G.R e) := G.gpp cd.d1 f87 (G.c hab.t1) rde.u1 (G.c f58)
  have f132 : G.Pos b (G.R a) (G.R (G.R e)) := G.gpp cd.d1 f88 (G.c hab.t1) rde.u2 (G.c f58)
  have f133 : G.Pos b (G.R a) (G.R f) := G.gpp cd.d1 f89 (G.c hab.t1) rdf.u1 (G.c f58)
  have f134 : G.Pos b (G.R a) (G.R (G.R f)) := G.gpp cd.d1 f90 (G.c hab.t1) rdf.u2 (G.c f58)
  have f135 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f84) (G.d f83) cd.d2 hab.t2
  have f136 : G.Pos b (G.R u) (G.R (G.R a)) := G.gpq (G.d f124) f135 (G.d f83) rud.v0 cd.d1
  have f137 : G.Pos b (G.R u) u := G.gpq (G.d f124) (G.c rud.u0) (G.d f66) rud.v0 cd.d1
  have f139 : G.Pos d (G.R u) (G.R (G.R a)) := G.gpm (G.d f123) (G.d rud.v0) lud.v1 (G.c f135) (G.d cd.d1)
  have f140 : G.Pos d (G.R (G.R a)) v := G.gpn (G.d ldv.v0) (G.c f135) (G.c rdv.u0) (G.d f123) (G.d cd.d1)
  have f142 : G.Pos d (G.R (G.R a)) e := G.gpn (G.d lde.v0) (G.c f135) (G.c rde.u0) (G.d f123) (G.d cd.d1)
  have f143 : G.Pos d (G.R (G.R a)) f := G.gpn (G.d ldf.v0) (G.c f135) (G.c rdf.u0) (G.d f123) (G.d cd.d1)
  have f144 : G.Pos d (G.R u) (G.R b) := G.gpm (G.d f63) (G.d rud.v0) lud.v1 (G.c cd.d2) (G.d cd.d1)
  have f145 : G.Pos d (G.R a) (G.R v) := G.gpn (G.c rdv.u1) f31 qdv.t2 (G.d cd.d1) f32
  have f146 : G.Pos d (G.R a) (G.R e) := G.gpn (G.c rde.u1) f145 bdve.v1 (G.d cd.d1) (G.c rdv.u1)
  have f147 : G.Pos d (G.R a) (G.R f) := G.gpn (G.c rdf.u1) f145 bdvf.v1 (G.d cd.d1) (G.c rdv.u1)
  have f148 : G.Pos d (G.R a) (G.R w) := G.gpn (G.c rdw.u1) f31 qdw.t2 (G.d cd.d1) f32
  have f149 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f150 : G.Pos b (G.R v) (G.R (G.R a)) := G.gpq rdv.u1 (G.d f84) f135 (G.c f107) cd.d2
  have f151 : G.Pos b (G.R w) (G.R (G.R a)) := G.gpq rdw.u1 (G.d f84) f135 (G.c f121) cd.d2
  have f152 : G.Pos b e (G.R (G.R a)) := G.gpq rde.u0 (G.d f84) f135 ce.d2 cd.d2
  have f153 : G.Pos b f (G.R (G.R a)) := G.gpq rdf.u0 (G.d f84) f135 cf.d2 cd.d2
  have f154 : G.Pos b (G.R v) G.O := G.gpq rdv.u1 (G.c nb) f15 (G.c f107) cd.d2
  have f155 : G.Pos b (G.R w) G.O := G.gpq rdw.u1 (G.c nb) f15 (G.c f121) cd.d2
  have f156 : G.Pos (G.R b) a (G.R v) := G.gpp (G.c f14) (G.c rdv.v1) (G.d f76) f107 (G.d cd.d2)
  have f157 : G.Pos (G.R b) a (G.R w) := G.gpp (G.c f14) (G.c rdw.v1) (G.d f76) f121 (G.d cd.d2)
  have f158 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f84 (G.c f63) (G.c f72) (G.d cd.d2) (G.d hab.t2)
  have f159 : G.Pos (G.R b) (G.R (G.R a)) (G.R v) := G.gpp f84 (G.c rdv.v1) f158 f107 (G.d cd.d2)
  have f160 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.gpp f84 (G.c rdw.v1) f158 f121 (G.d cd.d2)
  have f161 : G.Pos (G.R b) (G.R (G.R a)) e := G.gpp f84 (G.c rde.v0) f158 (G.d ce.d2) (G.d cd.d2)
  have f163 : G.Pos (G.R b) (G.R v) (G.R u) := G.gpq f107 (G.d f144) f96 (G.c rdv.v1) (G.d cd.d2)
  have f165 : G.Pos (G.R b) e (G.R u) := G.gpq (G.d ce.d2) (G.d f144) f96 (G.c rde.v0) (G.d cd.d2)
  have f166 : G.Pos (G.R b) f (G.R u) := G.gpq (G.d cf.d2) (G.d f144) f96 (G.c rdf.v0) (G.d cd.d2)
  have f167 : G.Pos (G.R b) G.O (G.R v) := G.gpp (G.d nb) (G.c rdv.v1) (G.d f69) f107 (G.d cd.d2)
  have f169 : G.Pos d (G.R b) u := G.gpp (G.c f69) (G.d rud.u0) (G.c cd.d2) (G.d qud.o1) (G.c f15)
  have f170 : G.Pos d (G.R b) (G.R d) := G.gpp rdv.v1 f32 (G.c cd.d2) qdv.t2 (G.c rdv.u1)
  have f171 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f172 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f0) (G.d cd.d3) f123 (G.d na) f5
  have f173 : G.Pos d (G.R v) a := G.gpq f145 f30 (G.c cd.d3) qdv.t2 f31
  have f174 : G.Pos d (G.R e) a := G.gpq f146 f173 (G.c cd.d3) bdve.v1 f145
  have f175 : G.Pos d (G.R f) a := G.gpq f147 f173 (G.c cd.d3) bdvf.v1 f145
  have f176 : G.Pos d (G.R w) a := G.gpq f148 f30 (G.c cd.d3) qdw.t2 f31
  have f177 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f178 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f172 (G.c ce.d1) f83 (G.d ce.d3) (G.d hab.t1)
  have f179 : G.Pos (G.R a) (G.R (G.R a)) f := G.gpp f178 (G.c cf.d1) f83 (G.c lef.v0) (G.c ce.d1)
  have f180 : G.Pos (G.R a) (G.R f) e := G.gpp (G.c f106) (G.c ce.d1) (G.c f133) (G.c lve.v0) f67
  have f181 : G.Pos e (G.R u) (G.R (G.R a)) := G.gpm (G.d f178) (G.d rue.v0) lue.v1 (G.c f152) (G.d ce.d1)
  have f184 : G.Pos e (G.R (G.R a)) f := G.gpn (G.d lef.v0) (G.c f152) (G.c ref.u0) (G.d f178) (G.d ce.d1)
  have f185 : G.Pos e (G.R v) (G.R b) := G.gpm (G.d f64) (G.d rve.v0) lve.v1 (G.c ce.d2) (G.d ce.d1)
  have f187 : G.Pos e (G.R u) (G.R f) := G.gpm (G.d f180) (G.d rue.v0) lue.v1 (G.c ref.u1) (G.d ce.d1)
  have f190 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f191 : G.Pos (G.R b) f (G.R v) := G.gpq (G.d cf.d2) (G.d f185) f107 (G.c ref.v0) (G.d ce.d2)
  have f193 : G.Pos e (G.R b) u := G.gpp (G.c f70) (G.d rue.u0) (G.c ce.d2) (G.d que.o1) (G.c f16)
  have f194 : G.Pos e (G.R b) v := G.gpp ref.v1 (G.d rve.u0) (G.c ce.d2) (G.c f102) (G.c ref.u1)
  have f195 : G.Pos e (G.R b) w := G.gpp ref.v1 (G.d rwe.u0) (G.c ce.d2) (G.c f117) (G.c ref.u1)
  have f196 : G.Pos e (G.R b) (G.R e) := G.gpp ref.v1 f43 (G.c ce.d2) qef.t2 (G.c ref.u1)
  have f197 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f198 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp f172 (G.c lue.v0) f178 (G.d cu.c2) (G.d ce.d3)
  have f199 : G.Pos (G.R a) (G.R u) a := G.gpp f95 (G.d ce.d3) (G.c lue.v1) f172 f178
  have f200 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp f172 (G.c lve.v0) f178 (G.d cv.c2) (G.d ce.d3)
  have f201 : G.Pos (G.R a) (G.R v) a := G.gpp f103 (G.d ce.d3) (G.c lve.v1) f172 f178
  have f202 : G.Pos (G.R a) (G.R (G.R a)) w := G.gpp f172 (G.c lwe.v0) f178 (G.d cw.c2) (G.d ce.d3)
  have f203 : G.Pos (G.R a) (G.R w) a := G.gpp f118 (G.d ce.d3) (G.c lwe.v1) f172 f178
  have f204 : G.Pos (G.R a) (G.R d) a := G.gpp f171 (G.d ce.d3) (G.c lde.v1) f172 f178
  have f205 : G.Pos (G.R a) (G.R e) a := G.gpp f197 (G.d ce.d3) (G.c f42) f172 f178
  have f206 : G.Pos (G.R a) (G.R u) u := G.gpp f199 (G.c lue.v0) (G.c lue.v1) (G.d cu.c2) (G.d ce.d3)
  have f209 : G.Pos (G.R a) (G.R d) u := G.gpp f204 (G.c lue.v0) (G.c lde.v1) (G.d cu.c2) (G.d ce.d3)
  have f210 : G.Pos (G.R a) (G.R e) u := G.gpp f205 (G.c lue.v0) (G.c f42) (G.d cu.c2) (G.d ce.d3)
  have f211 : G.Pos (G.R b) (G.R (G.R a)) (G.R f) := G.rotP rfl rfl rfl cf.d1
  have f212 : G.Pos f (G.R u) (G.R (G.R a)) := G.gpm (G.d f179) (G.d ruf.v0) luf.v1 (G.c f153) (G.d cf.d1)
  have f215 : G.Pos (G.R b) (G.R f) (G.R (G.R b)) := G.rotP rfl rfl rfl cf.d2
  have f216 : G.Pos f (G.R b) u := G.gpp (G.c f71) (G.d ruf.u0) (G.c cf.d2) (G.d quf.o1) (G.c f17)
  have f217 : G.Pos f (G.R b) v := G.gpp (G.c f71) (G.d rvf.u0) (G.c cf.d2) (G.d qvf.o1) (G.c f17)
  have f218 : G.Pos f (G.R b) w := G.gpp (G.c f71) (G.d rwf.u0) (G.c cf.d2) (G.d qwf.o1) (G.c f17)
  have f219 : G.Pos (G.R a) (G.R f) (G.R (G.R a)) := G.rotP rfl rfl rfl cf.d3
  have f220 : G.Pos a u (G.R u) := G.gpq luf.u0 (G.d f199) luf.u1 cu.c2 cf.d3
  have f221 : G.Pos a u (G.R v) := G.gpq luf.u0 (G.d f201) lvf.u1 cu.c2 cf.d3
  have f222 : G.Pos a u (G.R w) := G.gpq luf.u0 (G.d f203) lwf.u1 cu.c2 cf.d3
  have f223 : G.Pos a u (G.R d) := G.gpq luf.u0 (G.d f204) ldf.u1 cu.c2 cf.d3
  have f224 : G.Pos a u (G.R e) := G.gpq luf.u0 (G.d f205) lef.u1 cu.c2 cf.d3
  have f225 : G.Pos (G.R a) (G.R f) a := G.gpp f219 (G.d cf.d3) (G.c f52) f172 f179
  have f227 : G.Pos (G.R a) (G.R d) (G.R u) := G.rotP rfl rfl rfl lud.u0
  have f228 : G.Pos a u (G.R f) := G.gpq lud.u0 (G.d f225) (G.d f175) cu.c2 cd.d3
  have f229 : G.Pos u d (G.R v) := G.gpm ruv.u1 (G.d lud.u0) rud.u0 (G.c f221) (G.d cu.c1)
  have f230 : G.Pos u d (G.R w) := G.gpm ruw.u1 (G.d lud.u0) rud.u0 (G.c f222) (G.d cu.c1)
  have f231 : G.Pos u d (G.R e) := G.gpm rue.u1 (G.d lud.u0) rud.u0 (G.c f224) (G.d cu.c1)
  have f232 : G.Pos u d (G.R f) := G.gpm ruf.u1 (G.d lud.u0) rud.u0 (G.c f228) (G.d cu.c1)
  have f233 : G.Pos (G.R d) (G.R (G.R a)) (G.R u) := G.rotP rfl rfl rfl lud.v0
  have f234 : G.Pos (G.R a) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl lud.u1
  have f235 : G.Pos (G.R u) (G.R b) a := G.gpn (G.c f199) (G.c f144) (G.d lud.u1) (G.d f85) (G.d lud.v1)
  have f236 : G.Pos (G.R u) (G.R d) a := G.gpn (G.c f199) (G.c qud.t2) (G.d lud.u1) (G.d f227) (G.d lud.v1)
  have f237 : G.Pos (G.R u) (G.R b) u := G.gpp f235 (G.d qud.t1) (G.c f144) (G.d f220) (G.d lud.u1)
  have f238 : G.Pos (G.R u) (G.R d) u := G.gpp f236 (G.d qud.t1) (G.c qud.t2) (G.d f220) (G.d lud.u1)
  have f239 : G.Pos d (G.R u) (G.R v) := G.gpn (G.c rdv.u1) (G.c lud.u1) f173 (G.d rud.v0) (G.d f58)
  have f240 : G.Pos d (G.R u) (G.R w) := G.gpn (G.c rdw.u1) (G.c lud.u1) f176 (G.d rud.v0) (G.d f58)
  have f241 : G.Pos d (G.R u) (G.R e) := G.gpn (G.c rde.u1) (G.c lud.u1) f174 (G.d rud.v0) (G.d f58)
  have f242 : G.Pos d (G.R u) (G.R f) := G.gpn (G.c rdf.u1) (G.c lud.u1) f175 (G.d rud.v0) (G.d f58)
  have f243 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl lud.v1
  have f244 : G.Pos (G.R a) (G.R u) G.O := G.gpp f95 f5 (G.c lud.v1) (G.c f0) f123
  have f245 : G.Pos (G.R a) (G.R d) G.O := G.gpp f227 f5 (G.c f31) f244 (G.c lud.v1)
  have f246 : G.Pos (G.R u) (G.R b) (G.R (G.R a)) := G.gpn (G.c f95) (G.c f144) (G.c f139) (G.d f85) (G.d lud.v1)
  have f247 : G.Pos (G.R u) (G.R (G.R a)) v := G.gpp (G.c f139) (G.d luv.v1) (G.c f95) (G.c budv.v0) (G.d lud.v1)
  have f248 : G.Pos (G.R u) (G.R (G.R a)) w := G.gpp (G.c f139) (G.d luw.v1) (G.c f95) (G.c budw.v0) (G.d lud.v1)
  have f249 : G.Pos (G.R u) (G.R b) G.O := G.gpn (G.c f244) (G.c f144) (G.d qud.o2) (G.d f85) (G.d lud.v1)
  have f250 : G.Pos (G.R u) (G.R d) G.O := G.gpn (G.c f244) (G.c qud.t2) (G.d qud.o2) (G.d f227) (G.d lud.v1)
  have f251 : G.Pos (G.R d) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm lud.v2
  have f252 : G.Pos (G.R a) (G.R (G.R u)) b := G.gpq f234 (G.c cd.d1) (G.c f130) (G.c lud.v2) (G.c f31)
  have f253 : G.Pos (G.R u) (G.R b) (G.R d) := G.rotP rfl rfl rfl rud.u0
  have f254 : G.Pos u v (G.R w) := G.gpq ruv.u0 f230 ruw.u1 budv.u0 rud.u0
  have f255 : G.Pos u v (G.R e) := G.gpq ruv.u0 f231 rue.u1 budv.u0 rud.u0
  have f256 : G.Pos u v (G.R f) := G.gpq ruv.u0 f232 ruf.u1 budv.u0 rud.u0
  have f258 : G.Pos (G.R b) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl rud.v0
  have f259 : G.Pos (G.R u) (G.R b) v := G.gpp (G.c f144) (G.c ruv.v0) (G.d f96) (G.c budv.v0) (G.c rud.v0)
  have f261 : G.Pos (G.R u) (G.R w) v := G.gpp (G.c f240) (G.c ruv.v0) (G.c ruw.v1) (G.c budv.v0) (G.c rud.v0)
  have f263 : G.Pos (G.R u) (G.R f) v := G.gpp (G.c f242) (G.c ruv.v0) (G.c ruf.v1) (G.c budv.v0) (G.c rud.v0)
  have f267 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpp f251 (G.d f130) (G.c f171) (G.d rud.u1) (G.c f209)
  have f268 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl rud.v1
  have f269 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpp f267 (G.d qud.t2) f233 (G.c f32) (G.d rud.v1)
  have f270 : G.Pos b (G.R (G.R d)) a := G.gpq rud.v2 (G.c cu.c1) f125 (G.c rud.u2) f137
  have f271 : G.Pos b (G.R a) (G.R (G.R d)) := G.gpp (G.d f124) (G.c rud.u2) (G.d f66) rud.v2 f137
  have f272 : G.Pos (G.R b) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm rud.v2
  have f273 : G.Pos G.O (G.R d) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qud.o2
  have f274 : G.Pos (G.R u) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl qud.t1
  have f275 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl qud.t2
  have f276 : G.Pos (G.R u) (G.R (G.R u)) d := G.gpq f274 (G.d qud.o2) (G.c qud.t2) (G.c f18) f250
  have f277 : G.Pos d (G.R v) (G.R (G.R a)) := G.gpq f239 (G.d f269) f139 qdv.t2 qud.t2
  have f279 : G.Pos d (G.R e) (G.R (G.R a)) := G.gpq f241 (G.d f269) f139 qde.t2 qud.t2
  have f280 : G.Pos d (G.R f) (G.R (G.R a)) := G.gpq f242 (G.d f269) f139 qdf.t2 qud.t2
  have f281 : G.Pos (G.R d) (G.R (G.R u)) d := G.gpn (G.d f170) (G.c f274) (G.d qud.t2) (G.d f258) (G.d f253)
  have f282 : G.Pos (G.R u) (G.R v) (G.R d) := G.rotP rfl rfl rfl budv.u0
  have f283 : G.Pos u v (G.R b) := G.gpq buve.u0 (G.d f169) (G.d f193) budv.u0 bude.u0
  have f284 : G.Pos (G.R v) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl budv.v0
  have f285 : G.Pos (G.R u) (G.R (G.R u)) v := G.gpq f274 (G.c budv.v0) (G.c budv.v1) f276 (G.c qud.t2)
  have f287 : G.Pos (G.R u) (G.R v) (G.R (G.R d)) := G.rotP rfl rfl rfl budv.u1
  have f289 : G.Pos (G.R v) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl budv.v1
  have f290 : G.Pos (G.R u) (G.R v) a := G.gpp f282 (G.d luv.u1) (G.c quv.t2) f236 (G.c budv.v1)
  have f291 : G.Pos (G.R u) (G.R a) (G.R v) := G.gpn (G.c quv.t2) (G.d f227) f282 (G.d luv.v1) (G.c budv.v1)
  have f292 : G.Pos (G.R u) (G.R v) (G.R (G.R a)) := G.gpp f282 f247 (G.c quv.t2) (G.d f233) (G.c budv.v1)
  have f294 : G.Pos (G.R u) (G.R b) (G.R (G.R u)) := G.gpp f253 f285 f259 f274 (G.c budv.v1)
  have f295 : G.Pos (G.R u) (G.R v) u := G.gpp f282 (G.d quv.t1) (G.c quv.t2) f238 (G.c budv.v1)
  have f296 : G.Pos (G.R u) (G.R v) (G.R (G.R u)) := G.gpp f282 f285 (G.c quv.t2) f274 (G.c budv.v1)
  have f297 : G.Pos (G.R u) (G.R (G.R u)) w := G.gpq f274 (G.c buvw.v0) (G.c budw.v1) f285 (G.c budv.v1)
  have f301 : G.Pos (G.R v) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm budv.v2
  have f302 : G.Pos (G.R u) (G.R w) (G.R d) := G.rotP rfl rfl rfl budw.u0
  have f303 : G.Pos u w (G.R b) := G.gpq buwe.u0 (G.d f169) (G.d f193) budw.u0 bude.u0
  have f304 : G.Pos (G.R w) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl budw.v0
  have f309 : G.Pos (G.R u) (G.R w) a := G.gpp f302 (G.d luw.u1) (G.c quw.t2) f236 (G.c budw.v1)
  have f310 : G.Pos (G.R u) (G.R a) (G.R w) := G.gpn (G.c quw.t2) (G.d f227) f302 (G.d luw.v1) (G.c budw.v1)
  have f313 : G.Pos (G.R u) (G.R w) (G.R (G.R u)) := G.gpp f302 f297 (G.c quw.t2) f274 (G.c budw.v1)
  have f316 : G.Pos (G.R u) (G.R e) (G.R d) := G.rotP rfl rfl rfl bude.u0
  have f317 : G.Pos (G.R e) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl bude.v0
  have f321 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl bude.v1
  have f325 : G.Pos (G.R u) (G.R e) u := G.gpp f316 (G.d que.t1) (G.c que.t2) f238 (G.c bude.v1)
  have f328 : G.Pos (G.R e) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm bude.v2
  have f329 : G.Pos (G.R u) (G.R f) (G.R d) := G.rotP rfl rfl rfl budf.u0
  have f330 : G.Pos (G.R f) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl budf.v0
  have f332 : G.Pos (G.R u) (G.R f) (G.R (G.R d)) := G.rotP rfl rfl rfl budf.u1
  have f334 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl budf.v1
  have f336 : G.Pos (G.R u) (G.R a) (G.R f) := G.gpn (G.c quf.t2) (G.d f227) f329 (G.d luf.v1) (G.c budf.v1)
  have f341 : G.Pos (G.R f) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm budf.v2
  have f342 : G.Pos (G.R a) (G.R v) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.u1
  have f343 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.v1
  have f347 : G.Pos (G.R a) (G.R f) G.O := G.gpp (G.c f336) f9 (G.c f106) f244 (G.c luv.v1)
  have f348 : G.Pos (G.R v) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luv.v2
  have f349 : G.Pos (G.R a) (G.R b) (G.R (G.R u)) := G.gpp f97 (G.c luv.v2) f80 f342 (G.c f21)
  have f351 : G.Pos (G.R u) (G.R b) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.u1
  have f352 : G.Pos (G.R v) (G.R b) u := G.gpp (G.d f156) (G.d ruv.u1) (G.d f107) (G.d f221) (G.c f86)
  have f353 : G.Pos (G.R v) (G.R (G.R a)) v := G.gpp f348 (G.c f98) (G.c f150) (G.c f22) (G.d ruv.u1)
  have f355 : G.Pos (G.R v) (G.R b) v := G.gpp f352 (G.c f98) (G.d f107) (G.c f22) (G.d ruv.u1)
  have f358 : G.Pos (G.R v) (G.R e) u := G.gpn (G.d f229) (G.c rve.v1) (G.d ruv.u1) (G.d bdve.v1) (G.d rdv.u1)
  have f359 : G.Pos (G.R v) (G.R f) u := G.gpn (G.d f229) (G.c rvf.v1) (G.d ruv.u1) (G.d bdvf.v1) (G.d rdv.u1)
  have f360 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.v1
  have f361 : G.Pos (G.R v) (G.R u) (G.R w) := G.gpm (G.d bdvw.v1) (G.d ruv.v1) (G.d f239) (G.c rvw.v1) (G.d rdv.u1)
  have f362 : G.Pos (G.R v) (G.R u) (G.R e) := G.gpm (G.d bdve.v1) (G.d ruv.v1) (G.d f239) (G.c rve.v1) (G.d rdv.u1)
  have f363 : G.Pos (G.R v) (G.R u) (G.R f) := G.gpm (G.d bdvf.v1) (G.d ruv.v1) (G.d f239) (G.c rvf.v1) (G.d rdv.u1)
  have f364 : G.Pos (G.R b) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm ruv.v2
  have f365 : G.Pos G.O (G.R v) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quv.o2
  have f366 : G.Pos (G.R u) (G.R (G.R u)) u := G.gpp (G.c f18) (G.d quv.t1) f285 (G.d nu) (G.d quv.o2)
  have f367 : G.Pos (G.R v) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl quv.t2
  have f368 : G.Pos v (G.R v) (G.R (G.R u)) := G.gpq quv.t2 (G.d f364) (G.d f285) (G.d f355) (G.d f259)
  have f369 : G.Pos (G.R v) (G.R (G.R u)) b := G.gpp (G.c f368) (G.d ruv.v1) (G.c f296) (G.c f98) (G.d quv.t2)
  have f379 : G.Pos v w (G.R b) := G.gpm (G.d f194) (G.d buvw.u0) bvwe.u0 (G.c f283) (G.d buve.u0)
  have f380 : G.Pos (G.R u) (G.R w) (G.R (G.R v)) := G.rotP rfl rfl rfl buvw.u1
  have f381 : G.Pos (G.R v) (G.R e) w := G.gpp f358 (G.c rvw.v0) (G.c rve.v1) (G.d buvw.u1) (G.d ruv.u1)
  have f382 : G.Pos (G.R v) (G.R f) w := G.gpp f359 (G.c rvw.v0) (G.c rvf.v1) (G.d buvw.u1) (G.d ruv.u1)
  have f383 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buvw.v1
  have f387 : G.Pos (G.R v) (G.R a) (G.R w) := G.gpm f361 (G.d lvw.v1) (G.d f291) (G.c qvw.t2) (G.d buvw.v1)
  have f388 : G.Pos (G.R v) (G.R a) (G.R e) := G.gpm f362 (G.d lvw.v1) (G.d f291) f381 (G.d buvw.v1)
  have f389 : G.Pos (G.R v) (G.R a) (G.R f) := G.gpm f363 (G.d lvw.v1) (G.d f291) f382 (G.d buvw.v1)
  have f393 : G.Pos (G.R w) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvw.v2
  have f396 : G.Pos (G.R e) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buve.v2
  have f399 : G.Pos (G.R f) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvf.v2
  have f400 : G.Pos (G.R a) (G.R w) (G.R (G.R u)) := G.rotP rfl rfl rfl luw.u1
  have f402 : G.Pos (G.R w) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luw.v2
  have f403 : G.Pos (G.R a) (G.R e) (G.R (G.R u)) := G.gpp (G.c f388) (G.c luw.v2) (G.c f119) f342 (G.c lvw.v1)
  have f408 : G.Pos (G.R w) (G.R b) u := G.gpp (G.d f157) (G.d ruw.u1) (G.d f121) (G.d f222) (G.c f92)
  have f409 : G.Pos (G.R w) (G.R (G.R a)) v := G.gpp f402 (G.d rvw.u1) (G.c f151) (G.d f254) (G.d ruw.u1)
  have f410 : G.Pos (G.R w) (G.R (G.R a)) w := G.gpp f402 (G.c f112) (G.c f151) (G.c f27) (G.d ruw.u1)
  have f411 : G.Pos (G.R w) (G.R b) v := G.gpp f408 (G.d rvw.u1) (G.d f121) (G.d f254) (G.d ruw.u1)
  have f415 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl ruw.v1
  have f416 : G.Pos (G.R w) (G.R (G.R u)) b := G.gpp f393 (G.d ruw.v1) (G.c f313) (G.d rvw.u1) (G.c f261)
  have f417 : G.Pos (G.R w) (G.R u) (G.R e) := G.gpm (G.d bdwe.v1) (G.d ruw.v1) (G.d f240) (G.c rwe.v1) (G.d rdw.u1)
  have f418 : G.Pos (G.R w) (G.R u) (G.R f) := G.gpm (G.d bdwf.v1) (G.d ruw.v1) (G.d f240) (G.c rwf.v1) (G.d rdw.u1)
  have f424 : G.Pos (G.R w) (G.R f) w := G.gpn (G.d quw.t2) (G.c rwf.v1) (G.c f112) f418 (G.d ruw.v1)
  have f433 : G.Pos (G.R w) (G.R e) a := G.gpn (G.c f309) (G.c qwe.t2) (G.d lwe.u1) f417 (G.d buwe.v1)
  have f446 : G.Pos (G.R u) (G.R b) (G.R e) := G.rotP rfl rfl rfl rue.u0
  have f447 : G.Pos (G.R b) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl rue.v0
  have f458 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl que.t2
  have f463 : G.Pos (G.R e) (G.R v) (G.R b) := G.gpq (G.d qve.t2) (G.d f446) (G.d f196) (G.d f362) (G.d que.t2)
  have f466 : G.Pos (G.R f) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buef.v0
  have f469 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl buef.v1
  have f471 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl luf.v1
  have f474 : G.Pos (G.R u) (G.R b) (G.R f) := G.rotP rfl rfl rfl ruf.u0
  have f475 : G.Pos (G.R b) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl ruf.v0
  have f476 : G.Pos (G.R u) (G.R b) (G.R (G.R f)) := G.rotP rfl rfl rfl ruf.u1
  have f480 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl ruf.v1
  have f483 : G.Pos G.O (G.R f) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quf.o2
  have f484 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl quf.t2
  have f487 : G.Pos (G.R a) (G.R v) (G.R d) := G.rotP rfl rfl rfl ldv.u0
  have f488 : G.Pos (G.R v) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldv.v0
  have f489 : G.Pos (G.R a) (G.R v) (G.R (G.R d)) := G.rotP rfl rfl rfl ldv.u1
  have f491 : G.Pos (G.R a) (G.R b) (G.R d) := G.gpp f97 (G.c ldv.v1) f80 f487 (G.c f21)
  have f492 : G.Pos (G.R a) (G.R w) (G.R d) := G.gpp (G.c f387) (G.c ldv.v1) (G.c f104) f487 (G.c f21)
  have f493 : G.Pos (G.R a) (G.R e) (G.R d) := G.gpp (G.c f388) (G.c ldv.v1) (G.c f105) f487 (G.c f21)
  have f494 : G.Pos (G.R a) (G.R f) (G.R d) := G.gpp (G.c f389) (G.c ldv.v1) (G.c f106) f487 (G.c f21)
  have f495 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp f97 (G.c ldv.v2) f80 f489 (G.c f21)
  have f499 : G.Pos (G.R b) (G.R d) (G.R v) := G.rotP rfl rfl rfl rdv.u0
  have f501 : G.Pos (G.R d) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rdv.v0
  have f502 : G.Pos (G.R b) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.u1
  have f503 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.v1
  have f504 : G.Pos (G.R b) (G.R f) (G.R v) := G.gpp (G.c ref.v1) (G.c rdv.v1) (G.c rdf.v1) (G.d f185) (G.c rde.v0)
  have f505 : G.Pos (G.R b) (G.R (G.R f)) (G.R v) := G.gpp (G.c ref.v2) (G.c rdv.v1) (G.c rdf.v2) (G.d f185) (G.c rde.v0)
  have f506 : G.Pos (G.R v) (G.R e) (G.R d) := G.gpm (G.d f499) (G.d bdve.v1) (G.c f463) (G.c qdv.t2) (G.d rdv.v1)
  have f508 : G.Pos (G.R b) (G.R d) v := G.rotP rfl rfl (G.cube v).symm rdv.u2
  have f509 : G.Pos (G.R d) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rdv.v2
  have f510 : G.Pos (G.R b) (G.R (G.R v)) (G.R a) := G.gpq f360 (G.c f63) (G.c f349) (G.c rdv.v2) f272
  have f511 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f122 (G.c rdv.v2) f158 f502 (G.c f170)
  have f512 : G.Pos G.O (G.R v) (G.R d) := G.rotP G.RO.symm rfl rfl qdv.o1
  have f513 : G.Pos G.O (G.R d) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qdv.o2
  have f515 : G.Pos (G.R v) (G.R d) b := G.gpp (G.c f512) (G.d rdv.u1) (G.c qdv.t2) (G.c f154) (G.d qdv.o2)
  have f516 : G.Pos (G.R v) (G.R (G.R v)) d := G.gpq f367 (G.d qdv.o2) f301 (G.c f19) (G.c f365)
  have f517 : G.Pos (G.R v) (G.R (G.R v)) v := G.gpp (G.c f19) (G.d qdv.t1) f516 (G.d nv) (G.d qdv.o2)
  have f518 : G.Pos (G.R v) (G.R d) v := G.gpp (G.c f512) (G.d qdv.t1) (G.c qdv.t2) (G.d nv) (G.d qdv.o2)
  have f521 : G.Pos (G.R v) (G.R (G.R v)) e := G.gpp (G.c f19) (G.d bdve.u1) f516 (G.d qve.o2) (G.d qdv.o2)
  have f522 : G.Pos (G.R v) (G.R e) (G.R (G.R v)) := G.gpn f516 (G.d f46) (G.c f19) (G.d bdve.v1) (G.d qdv.o2)
  have f526 : G.Pos (G.R v) (G.R w) (G.R d) := G.gpn (G.c qdv.t2) (G.d f28) (G.c f512) (G.d bdvw.v1) (G.d qdv.o2)
  have f527 : G.Pos (G.R v) (G.R d) e := G.gpp (G.c f512) (G.d bdve.u1) (G.c qdv.t2) (G.d qve.o2) (G.d qdv.o2)
  have f528 : G.Pos (G.R v) (G.R d) f := G.gpp (G.c f512) (G.d bdvf.u1) (G.c qdv.t2) (G.d qvf.o2) (G.d qdv.o2)
  have f529 : G.Pos (G.R v) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl qdv.t1
  have f531 : G.Pos (G.R v) (G.R b) (G.R (G.R v)) := G.gpn f516 f355 f517 (G.d rdv.v1) (G.d qdv.t1)
  have f532 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdv.t2
  have f534 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f488 f516 (G.c f277) f529 (G.c qdv.t2)
  have f535 : G.Pos (G.R v) (G.R (G.R v)) (G.R u) := G.gpq f529 (G.d f239) (G.c f282) f516 (G.c qdv.t2)
  have f536 : G.Pos (G.R d) (G.R w) (G.R (G.R a)) := G.gpm (G.d f488) (G.d qdw.t2) (G.d f526) f269 (G.d qdv.t2)
  have f537 : G.Pos (G.R d) (G.R e) (G.R (G.R a)) := G.gpm (G.d f488) (G.d qde.t2) (G.d f506) f269 (G.d qdv.t2)
  have f539 : G.Pos (G.R d) (G.R (G.R a)) G.O := G.gpn (G.d f512) f269 (G.d nd) (G.d f488) (G.d qdv.t2)
  have f540 : G.Pos (G.R d) (G.R (G.R u)) b := G.gpn (G.c f515) f281 (G.c f32) (G.d f284) (G.d qdv.t2)
  have f541 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f509 (G.d qdv.t2) f501 (G.c f37) (G.c f518)
  have f542 : G.Pos (G.R d) (G.R (G.R u)) v := G.gpn (G.c f518) f281 (G.c f37) (G.d f284) (G.d qdv.t2)
  have f543 : G.Pos (G.R d) (G.R (G.R v)) d := G.gpp (G.c f513) (G.d qdv.t2) (G.c f529) (G.d nd) (G.d f512)
  have f544 : G.Pos (G.R d) (G.R (G.R w)) (G.R v) := G.rotP rfl rfl rfl bdvw.v0
  have f545 : G.Pos v (G.R w) (G.R d) := G.gpq (G.d bdvw.v0) (G.d f508) (G.d f37) (G.d f411) (G.d rdv.v0)
  have f546 : G.Pos (G.R w) (G.R d) b := G.gpp (G.c f545) (G.d rdw.u1) (G.c qdw.t2) (G.d rvw.u1) (G.c bdvw.v0)
  have f553 : G.Pos (G.R w) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvw.u1
  have f558 : G.Pos (G.R d) (G.R (G.R e)) (G.R v) := G.rotP rfl rfl rfl bdve.v0
  have f559 : G.Pos (G.R e) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl bdve.u1
  have f560 : G.Pos (G.R v) (G.R (G.R w)) d := G.gpq (G.d f544) (G.d bdve.u1) (G.c qdv.t2) (G.c bvwe.v2) f527
  have f563 : G.Pos d (G.R w) (G.R (G.R w)) := G.gpp bdvw.v1 (G.c bdwe.u2) (G.c bdwe.u1) (G.d f560) (G.c bdve.u1)
  have f564 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdve.v1
  have f566 : G.Pos (G.R e) (G.R d) v := G.rotP rfl rfl (G.cube v).symm bdve.u2
  have f567 : G.Pos (G.R d) (G.R (G.R e)) v := G.rotP rfl rfl (G.cube v).symm bdve.v2
  have f571 : G.Pos (G.R f) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvf.u1
  have f574 : G.Pos (G.R v) (G.R (G.R e)) d := G.gpq (G.d f558) (G.d bdvf.u1) (G.c qdv.t2) (G.c bvef.v2) f528
  have f578 : G.Pos d (G.R e) (G.R (G.R e)) := G.gpp bdve.v1 (G.c bdef.u2) (G.c bdef.u1) (G.d f574) (G.c bdvf.u1)
  have f579 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvf.v1
  have f580 : G.Pos (G.R f) (G.R d) v := G.rotP rfl rfl (G.cube v).symm bdvf.u2
  have f581 : G.Pos (G.R d) (G.R (G.R f)) v := G.rotP rfl rfl (G.cube v).symm bdvf.v2
  have f585 : G.Pos (G.R d) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rdw.v0
  have f586 : G.Pos (G.R b) (G.R d) w := G.gpp f508 (G.c rdw.v0) (G.c f170) (G.d f379) (G.c rdv.v0)
  have f587 : G.Pos (G.R b) (G.R d) e := G.gpp f586 (G.c rde.v0) (G.c f170) (G.c f195) (G.c rdw.v0)
  have f588 : G.Pos (G.R b) (G.R d) f := G.gpp f586 (G.c rdf.v0) (G.c f170) (G.c f218) (G.c rdw.v0)
  have f590 : G.Pos (G.R b) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.u1
  have f593 : G.Pos (G.R w) (G.R (G.R w)) b := G.gpp (G.c f23) (G.d rdw.u1) (G.c f563) (G.c f155) (G.d qdw.o2)
  have f599 : G.Pos (G.R w) (G.R b) (G.R (G.R w)) := G.gpn (G.c f563) (G.d f121) f593 (G.d rdw.v1) (G.d rdw.u1)
  have f603 : G.Pos (G.R b) (G.R (G.R w)) (G.R a) := G.gpq f415 (G.c f63) (G.c f349) (G.c rdw.v2) f272
  have f606 : G.Pos G.O (G.R d) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl qdw.o2
  have f611 : G.Pos (G.R w) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl qdw.t1
  have f616 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f541 (G.d f492) f585 (G.d f31) (G.d qdw.t2)
  have f617 : G.Pos (G.R d) (G.R (G.R v)) (G.R a) := G.gpp f543 (G.d f492) (G.c f553) (G.d f31) (G.d qdw.t2)
  have f618 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R b)) := G.gpn f585 f269 f541 f536 (G.d qdw.t2)
  have f621 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R b)) := G.gpn f585 f281 f541 (G.d f304) (G.d qdw.t2)
  have f622 : G.Pos (G.R d) (G.R (G.R v)) (G.R u) := G.gpp f543 (G.d f302) (G.c f553) (G.d qud.t2) (G.d qdw.t2)
  have f623 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R v)) := G.gpn (G.c f553) f281 f543 (G.d f304) (G.d qdw.t2)
  have f626 : G.Pos (G.R e) (G.R d) w := G.gpp f566 (G.c bdwe.v0) (G.c qde.t2) (G.c f115) (G.c bdve.v0)
  have f627 : G.Pos (G.R e) (G.R d) e := G.gpp f626 (G.d qde.t1) (G.c qde.t2) (G.c f41) (G.c bdwe.v0)
  have f636 : G.Pos (G.R f) (G.R d) w := G.gpp f580 (G.c bdwf.v0) (G.c qdf.t2) (G.c f116) (G.c bdvf.v0)
  have f637 : G.Pos (G.R f) (G.R d) e := G.gpp f636 (G.c bdef.v0) (G.c qdf.t2) (G.d f117) (G.c bdwf.v0)
  have f641 : G.Pos (G.R d) (G.R (G.R f)) w := G.rotP rfl rfl (G.cube w).symm bdwf.v2
  have f644 : G.Pos e (G.R d) b := G.gpq (G.d f587) (G.c f59) (G.c ce.d2) (G.c lde.u1) (G.c f77)
  have f647 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f648 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f649 : G.Pos (G.R b) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.u1
  have f651 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f652 : G.Pos (G.R b) (G.R e) (G.R a) := G.gpq f177 (G.c f63) (G.c f72) (G.c rde.v1) f158
  have f653 : G.Pos (G.R d) (G.R (G.R b)) e := G.rotP rfl rfl (G.cube e).symm rde.v2
  have f660 : G.Pos (G.R e) (G.R (G.R e)) e := G.gpp (G.c f38) (G.d qde.t1) (G.c f578) (G.d ne) (G.d qde.o2)
  have f661 : G.Pos (G.R e) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl qde.t1
  have f662 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl qde.t2
  have f667 : G.Pos (G.R d) (G.R (G.R e)) d := G.gpp f567 (G.d qde.t2) (G.c f661) (G.c f37) (G.c f566)
  have f668 : G.Pos (G.R e) (G.R (G.R e)) (G.R a) := G.gpq f661 (G.d f146) (G.c f493) (G.c f578) (G.c qde.t2)
  have f669 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R e)) := G.gpp (G.c f537) (G.c f578) (G.c f279) f661 (G.c qde.t2)
  have f671 : G.Pos (G.R f) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdef.u0
  have f673 : G.Pos (G.R f) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.u1
  have f674 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.v1
  have f675 : G.Pos (G.R e) (G.R a) (G.R f) := G.gpm (G.d bdef.v1) (G.c f403) (G.d f146) (G.d f466) f328
  have f677 : G.Pos (G.R d) (G.R (G.R f)) e := G.rotP rfl rfl (G.cube e).symm bdef.v2
  have f680 : G.Pos f (G.R d) b := G.gpq (G.d f588) (G.c f60) (G.c cf.d2) (G.c ldf.u1) (G.c f78)
  have f684 : G.Pos (G.R b) (G.R d) (G.R f) := G.rotP rfl rfl rfl rdf.u0
  have f685 : G.Pos (G.R d) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl rdf.v0
  have f686 : G.Pos (G.R b) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.u1
  have f688 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.v1
  have f689 : G.Pos (G.R b) (G.R f) (G.R a) := G.gpq f211 (G.c f63) (G.c f72) (G.c rdf.v1) f158
  have f690 : G.Pos (G.R d) (G.R (G.R b)) f := G.rotP rfl rfl (G.cube f).symm rdf.v2
  have f691 : G.Pos (G.R b) (G.R (G.R f)) (G.R a) := G.gpq f480 (G.c f63) (G.c f349) (G.c rdf.v2) f272
  have f692 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f122 (G.c rdf.v2) f158 f686 (G.c f170)
  have f695 : G.Pos (G.R f) (G.R (G.R a)) G.O := G.gpp f471 (G.d qdf.o2) (G.c f280) (G.c f483) f341
  have f696 : G.Pos (G.R f) (G.R (G.R f)) d := G.gpq f484 (G.d qdf.o2) f341 (G.c f48) (G.c f483)
  have f699 : G.Pos (G.R f) (G.R (G.R f)) e := G.gpp (G.c f48) (G.c bdef.v0) f696 (G.d qef.o2) (G.d qdf.o2)
  have f701 : G.Pos (G.R f) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl qdf.t1
  have f702 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdf.t2
  have f703 : G.Pos (G.R d) (G.R (G.R e)) (G.R a) := G.gpp f667 (G.d f494) (G.c f673) (G.d f31) (G.d qdf.t2)
  have f705 : G.Pos (G.R d) (G.R (G.R e)) (G.R u) := G.gpp f667 (G.d f329) (G.c f673) (G.d qud.t2) (G.d qdf.t2)
  have f707 : G.Pos (G.R d) (G.R (G.R f)) d := G.gpp f581 (G.d qdf.t2) (G.c f701) (G.c f37) (G.c f580)
  have f708 : G.Pos (G.R f) (G.R (G.R f)) (G.R a) := G.gpq f701 (G.d f147) (G.c f494) f696 (G.c qdf.t2)
  have f712 : G.Pos (G.R b) (G.R (G.R v)) (G.R w) := G.rotP rfl rfl rfl rvw.v0
  have f730 : G.Pos (G.R e) (G.R (G.R v)) w := G.rotP rfl rfl (G.cube w).symm bvwe.v2
  have f733 : G.Pos (G.R b) (G.R (G.R v)) (G.R e) := G.rotP rfl rfl rfl rve.v0
  have f734 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R e)) := G.rotP rfl rfl rfl rve.v1
  have f736 : G.Pos (G.R e) (G.R (G.R v)) b := G.gpp f730 (G.d rve.v1) (G.c f522) (G.d rwe.u1) (G.c f381)
  have f737 : G.Pos (G.R e) (G.R (G.R v)) e := G.gpp f736 (G.d qve.t2) (G.c f522) (G.c f43) (G.d rve.v1)
  have f739 : G.Pos (G.R v) (G.R (G.R e)) (G.R a) := G.gpq (G.d f558) (G.d f126) (G.c f487) (G.c rve.v2) f515
  have f747 : G.Pos e (G.R (G.R v)) b := G.gpm f43 (G.d f521) (G.d f737) (G.d rve.v0) qve.t2
  have f753 : G.Pos (G.R b) (G.R (G.R v)) (G.R f) := G.rotP rfl rfl rfl rvf.v0
  have f754 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R f)) := G.rotP rfl rfl rfl rvf.v1
  have f768 : G.Pos (G.R b) (G.R (G.R w)) (G.R e) := G.rotP rfl rfl rfl rwe.v0
  have f781 : G.Pos (G.R b) (G.R (G.R w)) (G.R f) := G.rotP rfl rfl rfl rwf.v0
  have f790 : G.Pos (G.R b) (G.R e) (G.R f) := G.rotP rfl rfl rfl ref.u0
  have f793 : G.Pos (G.R e) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl ref.v0
  have f794 : G.Pos (G.R b) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl ref.u1
  have f795 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl ref.v1
  have f797 : G.Pos e (G.R e) (G.R (G.R f)) := G.gpp (G.d f627) (G.c ref.u2) f43 (G.d f677) f644
  have f798 : G.Pos (G.R e) (G.R (G.R b)) f := G.rotP rfl rfl (G.cube f).symm ref.v2
  have f799 : G.Pos (G.R (G.R f)) e (G.R (G.R v)) := G.gpp (G.d ref.v2) (G.c f579) (G.c f677) (G.d f754) (G.d f686)
  have f801 : G.Pos G.O (G.R f) (G.R e) := G.rotP G.RO.symm rfl rfl qef.o1
  have f803 : G.Pos (G.R f) (G.R e) f := G.gpp (G.c f801) (G.d qef.t1) (G.c qef.t2) (G.d nf) (G.d qef.o2)
  have f804 : G.Pos (G.R f) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl qef.t1
  have f805 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl qef.t2
  have f806 : G.Pos (G.R e) (G.R (G.R f)) (G.R a) := G.gpp (G.c f797) f675 (G.c f804) (G.d f42) (G.d qef.t2)
  have f808 : G.Pos (G.R e) (G.R (G.R b)) e := G.gpp f798 (G.d qef.t2) f793 (G.c f45) (G.c f803)
  have f816 : G.Pos (G.R y) (G.R (G.R y)) (G.R a) := G.rotP rfl rfl rfl ta.t0
  have f817 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl ta.t1
  have f818 : G.Pos (G.R y) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm ta.t2
  have f819 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.rotP rfl rfl rfl tb.t0
  have f820 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl tb.t1
  have f821 : G.Pos (G.R y) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm tb.t2
  have f822 : G.Pos (G.R y) (G.R (G.R y)) (G.R u) := G.rotP rfl rfl rfl tu.t0
  have f823 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl tu.t1
  have f824 : G.Pos (G.R y) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm tu.t2
  have f826 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl tv.t1
  have f829 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl tw.t1
  have f831 : G.Pos (G.R y) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl td.t0
  have f832 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl td.t1
  have f833 : G.Pos (G.R y) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm td.t2
  have f834 : G.Pos (G.R y) (G.R (G.R y)) (G.R e) := G.rotP rfl rfl rfl te.t0
  have f835 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R e)) := G.rotP rfl rfl rfl te.t1
  have f836 : G.Pos (G.R y) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm te.t2
  have f837 : G.Pos (G.R y) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl tf.t0
  have f838 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R f)) := G.rotP rfl rfl rfl tf.t1
  have f839 : G.Pos (G.R y) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm tf.t2
  have f841 : G.Pos (G.R (G.R a)) G.O (G.R u) := G.gpp (G.d f0) (G.d f246) (G.d f61) (G.d f95) (G.d f72)
  have f843 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f82 (G.d f57) (G.c f72) (G.c f13) (G.c f61)
  have f844 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f13) (G.d hab.t2) f843 (G.d nb) (G.d f57)
  have f845 : G.Pos (G.R b) (G.R (G.R b)) (G.R u) := G.gpp (G.c f13) (G.c f85) f843 (G.c f249) (G.d f57)
  have f846 : G.Pos (G.R b) (G.R (G.R b)) (G.R v) := G.gpp (G.c f13) (G.c f97) f843 f167 (G.d f57)
  have f849 : G.Pos (G.R b) (G.R d) G.O := G.gpp f149 (G.d f57) (G.c f491) (G.c f13) f843
  have f853 : G.Pos (G.R b) (G.R f) G.O := G.gpp f215 (G.d f57) f689 (G.c f13) f843
  have f857 : G.Pos (G.R (G.R v)) G.O (G.R b) := G.gpp (G.d f19) (G.d f502) (G.d f513) (G.d f531) (G.d f529)
  have f859 : G.Pos (G.R (G.R w)) G.O (G.R b) := G.gpp (G.d f23) (G.d f590) (G.d f606) (G.d f599) (G.d f611)
  have f862 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f275 (G.c f245) (G.c f234) (G.c f29) (G.c f273)
  have f864 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f243 (G.c f29) f539 f275 (G.c f273)
  have f865 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f532 (G.c f849) (G.c f502) (G.c f29) (G.c f513)
  have f871 : G.Pos (G.R d) (G.R (G.R f)) (G.R a) := G.gpp f707 (G.d f491) (G.c f686) (G.d f31) (G.d f170)
  have f878 : G.Pos (G.R e) (G.R (G.R b)) (G.R a) := G.gpp f808 (G.c f652) (G.c f190) (G.d f42) (G.d f196)
  have f888 : G.Pos (G.R f) f (G.R b) := G.gpq (G.d nf) (G.c f689) (G.c f853) (G.d f52) (G.c f347)
  have f889 : G.Pos f (G.R f) b := G.gpq (G.c f888) (G.d ruf.u0) (G.c cf.d2) f53 f216
  have f891 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f57
  have f893 : G.Pos (G.R b) (G.R (G.R v)) b := G.gpp (G.d f857) (G.d hab.t2) f510 (G.d nb) (G.d f57)
  have f894 : G.Pos (G.R b) (G.R (G.R w)) b := G.gpp (G.d f859) (G.d hab.t2) f603 (G.d nb) (G.d f57)
  have f895 : G.Pos (G.R b) (G.R d) b := G.gpp f849 (G.d hab.t2) (G.c f491) (G.d nb) (G.d f57)
  have f897 : G.Pos (G.R b) (G.R f) b := G.gpp f853 (G.d hab.t2) f689 (G.d nb) (G.d f57)
  have f898 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f61
  have f899 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f891) (G.d f72) (G.c f82) (G.d f0) (G.d f61)
  have f900 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R u) := G.gpp (G.c f891) (G.d f246) (G.c f82) f841 (G.d f61)
  have f904 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R f) := G.gpp (G.c f891) (G.c f211) (G.c f82) (G.c f695) (G.d f61)
  have f907 : G.Pos b (G.R b) u := G.gpq hab.t2 (G.c ruv.u2) (G.d f66) (G.d f893) f127
  have f908 : G.Pos b (G.R b) v := G.gpq hab.t2 (G.c rvw.u2) (G.d f67) (G.d f894) f129
  have f910 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f72
  have f911 : G.Pos (G.R a) (G.R u) (G.R (G.R b)) := G.gpq f85 (G.d f899) (G.d f843) f95 f72
  have f914 : G.Pos (G.R a) (G.R f) (G.R (G.R b)) := G.gpq (G.d f689) (G.d f899) (G.d f843) f219 f72
  have f915 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f910 (G.d f72) (G.c f82) (G.c f172) f899
  have f916 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f172) (G.d f246) f915 (G.d f95) (G.d f72)
  have f917 : G.Pos (G.R (G.R a)) a (G.R v) := G.gpp (G.c f172) (G.c f159) f915 (G.d f103) (G.d f72)
  have f918 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f172) (G.c f160) f915 (G.d f118) (G.d f72)
  have f919 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f172) (G.c f122) f915 (G.d f171) (G.d f72)
  have f920 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f172) (G.c f177) f915 (G.d f197) (G.d f72)
  have f921 : G.Pos (G.R (G.R a)) a (G.R f) := G.gpp (G.c f172) (G.c f211) f915 (G.d f219) (G.d f72)
  have f922 : G.Pos (G.R b) (G.R (G.R a)) u := G.gpp (G.d f915) (G.c f79) (G.c f72) (G.d f73) (G.c f62)
  have f923 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f122 (G.c f495) (G.c f72) (G.d f865) (G.c f491)
  have f924 : G.Pos u (G.R u) (G.R (G.R a)) := G.gpq (G.d f206) (G.d f922) (G.d f198) (G.d f237) (G.d f79)
  have f925 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f82
  have f926 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R b)) := G.gpq f511 f190 f82 f733 f177
  have f928 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f898) (G.d f82) (G.c f910) (G.d f13) (G.d f891)
  have f929 : G.Pos (G.R (G.R b)) (G.R u) (G.R f) := G.gpp (G.c f845) (G.c f904) (G.c f900) (G.d f215) (G.d f82)
  have f931 : G.Pos (G.R (G.R b)) (G.R (G.R v)) (G.R (G.R a)) := G.gpq (G.d f926) (G.d f618) (G.d f82) (G.c f503) (G.d f149)
  have f936 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl f85
  have f937 : G.Pos (G.R u) (G.R v) (G.R (G.R b)) := G.gpm (G.d f845) f291 (G.d f163) (G.c f911) (G.d f85)
  have f939 : G.Pos a (G.R v) (G.R (G.R b)) := G.gpq (G.d f86) (G.c f928) (G.c f925) (G.c f156) (G.d f14)
  have f940 : G.Pos a u (G.R (G.R b)) := G.gpq cu.c1 f939 (G.c f925) f221 (G.d f86)
  have f941 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f125) f939 (G.c f925) (G.d f290) (G.d f86)
  have f942 : G.Pos a v (G.R (G.R b)) := G.gpq cv.c1 f939 (G.c f925) (G.d f20) (G.d f86)
  have f943 : G.Pos a w (G.R (G.R b)) := G.gpq cw.c1 f939 (G.c f925) lvw.u1 (G.d f86)
  have f944 : G.Pos a d (G.R (G.R b)) := G.gpq f58 f939 (G.c f925) (G.d f173) (G.d f86)
  have f945 : G.Pos a e (G.R (G.R b)) := G.gpq (G.d f59) f939 (G.c f925) lve.u1 (G.d f86)
  have f946 : G.Pos a f (G.R (G.R b)) := G.gpq (G.d f60) f939 (G.c f925) lvf.u1 (G.d f86)
  have f947 : G.Pos b (G.R v) (G.R (G.R b)) := G.gpp (G.c f107) (G.d f925) f86 (G.d f844) f14
  have f948 : G.Pos b (G.R u) (G.R (G.R b)) := G.gpp ruv.v1 (G.d f925) f125 f947 f86
  have f949 : G.Pos b d (G.R (G.R b)) := G.gpp rdv.u1 (G.d f925) (G.c f58) f947 f86
  have f951 : G.Pos (G.R v) (G.R (G.R b)) v := G.gpp (G.c f939) (G.c f98) (G.c f947) (G.c f20) (G.c f86)
  have f953 : G.Pos (G.R v) (G.R d) a := G.gpp (G.d f501) (G.c f86) f515 (G.c f939) (G.c f947)
  have f957 : G.Pos (G.R v) (G.R (G.R u)) a := G.gpp f284 (G.c f86) f369 f953 f515
  have f958 : G.Pos a (G.R w) (G.R (G.R b)) := G.gpq (G.d f92) (G.c f928) (G.c f925) (G.c f157) (G.d f14)
  have f959 : G.Pos b (G.R w) (G.R (G.R b)) := G.gpp (G.c f121) (G.d f925) f92 (G.d f844) f14
  have f962 : G.Pos (G.R w) (G.R (G.R b)) w := G.gpp (G.c f958) (G.c f112) (G.c f959) (G.c f24) (G.c f92)
  have f963 : G.Pos (G.R w) (G.R d) a := G.gpp (G.d f585) (G.c f92) f546 (G.c f958) (G.c f959)
  have f967 : G.Pos (G.R w) (G.R (G.R u)) a := G.gpp f304 (G.c f92) f416 f963 f546
  have f969 : G.Pos (G.R (G.R a)) (G.R (G.R u)) a := G.rotP rfl rfl (G.cube a).symm f95
  have f970 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R u)) := G.rotP rfl rfl rfl f96
  have f972 : G.Pos b f (G.R (G.R b)) := G.gpq ruf.v0 (G.d f844) f948 cf.d2 (G.c f96)
  have f975 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp f126 cv.c3 (G.d f67) f947 f98
  have f983 : G.Pos v b (G.R d) := G.gpp (G.d f98) (G.d f509) (G.d cv.c3) (G.d f518) (G.d f951)
  have f984 : G.Pos v e (G.R (G.R b)) := G.gpq rve.u0 (G.d f951) (G.d cv.c3) qve.t1 (G.d f98)
  have f988 : G.Pos v e (G.R d) := G.gpq rve.u0 (G.d f518) f983 qve.t1 (G.d f98)
  have f989 : G.Pos v (G.R v) (G.R (G.R e)) := G.gpq (G.d f98) (G.d f567) rve.u2 (G.d f518) f983
  have f991 : G.Pos v (G.R v) (G.R (G.R f)) := G.gpq (G.d f98) (G.d f581) rvf.u2 (G.d f518) f983
  have f992 : G.Pos v e (G.R (G.R e)) := G.gpq rve.u0 f989 rve.u2 qve.t1 (G.d f98)
  have f993 : G.Pos v e (G.R (G.R f)) := G.gpq rve.u0 f991 rvf.u2 qve.t1 (G.d f98)
  have f994 : G.Pos v f (G.R (G.R f)) := G.gpq rvf.u0 f991 rvf.u2 qvf.t1 (G.d f98)
  have f1001 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq cv.c2 f958 f942 (G.d f203) (G.d f99)
  have f1003 : G.Pos a v (G.R (G.R a)) := G.gpp (G.d f99) (G.d f910) f942 (G.c f918) f958
  have f1004 : G.Pos a u (G.R (G.R a)) := G.gpq luv.u0 (G.c f918) f1003 f222 (G.d f99)
  have f1005 : G.Pos a d (G.R (G.R a)) := G.gpq ldv.u0 (G.c f918) f1003 (G.d f176) (G.d f99)
  have f1006 : G.Pos a u (G.R (G.R u)) := G.gpq luv.u0 (G.d f967) luv.u2 f222 (G.d f99)
  have f1007 : G.Pos a (G.R u) (G.R (G.R u)) := G.gpq luv.u1 (G.d f967) luv.u2 (G.d f309) (G.d f99)
  have f1008 : G.Pos (G.R w) (G.R (G.R u)) u := G.gpp f967 (G.d f254) f393 (G.d f222) (G.c f99)
  have f1009 : G.Pos a (G.R e) (G.R (G.R b)) := G.gpq (G.d f100) (G.d f910) f942 (G.c f920) f1003
  have f1010 : G.Pos a (G.R e) (G.R (G.R u)) := G.gpq (G.d f100) (G.d f969) luv.u2 (G.c f920) f1003
  have f1011 : G.Pos v (G.R e) (G.R (G.R b)) := G.gpp (G.d f566) (G.c f942) f100 (G.d f509) (G.c ldv.u1)
  have f1012 : G.Pos (G.R e) (G.R (G.R b)) u := G.gpp (G.c f1009) (G.d f255) (G.c f1011) (G.d f224) (G.c f100)
  have f1013 : G.Pos (G.R e) (G.R d) a := G.gpp (G.d f648) (G.c f100) f566 (G.c f1009) (G.c f1011)
  have f1014 : G.Pos (G.R e) (G.R (G.R u)) u := G.gpp (G.c f1010) (G.d f255) f396 (G.d f224) (G.c f100)
  have f1015 : G.Pos (G.R e) (G.R d) u := G.gpp f1013 (G.d f255) f566 (G.d f224) (G.c f100)
  have f1016 : G.Pos a (G.R f) (G.R (G.R b)) := G.gpq (G.d f101) (G.d f910) f942 (G.c f921) f1003
  have f1017 : G.Pos a (G.R f) (G.R (G.R u)) := G.gpq (G.d f101) (G.d f969) luv.u2 (G.c f921) f1003
  have f1018 : G.Pos v (G.R f) (G.R (G.R b)) := G.gpp (G.d f580) (G.c f942) f101 (G.d f509) (G.c ldv.u1)
  have f1020 : G.Pos (G.R f) (G.R d) a := G.gpp (G.d f685) (G.c f101) f580 (G.c f1016) (G.c f1018)
  have f1021 : G.Pos (G.R f) (G.R (G.R u)) u := G.gpp (G.c f1017) (G.d f256) f399 (G.d f228) (G.c f101)
  have f1024 : G.Pos v (G.R f) (G.R (G.R e)) := G.gpq f102 (G.d f567) f992 (G.d f580) f988
  have f1025 : G.Pos v (G.R f) (G.R (G.R f)) := G.gpq f102 (G.d f581) f993 (G.d f580) f988
  have f1026 : G.Pos e (G.R (G.R f)) a := G.gpq (G.d f699) (G.c lve.u0) (G.c f111) (G.c f993) (G.c f102)
  have f1028 : G.Pos e (G.R f) (G.R (G.R b)) := G.gpp (G.d f637) (G.c f984) (G.c f102) (G.d f653) (G.c f988)
  have f1031 : G.Pos e (G.R u) (G.R (G.R f)) := G.gpp f187 (G.c f993) buve.v0 (G.d f699) (G.c f102)
  have f1034 : G.Pos e d (G.R (G.R f)) := G.gpp (G.d bdef.v0) (G.c f993) bdve.u0 (G.d f699) (G.c f102)
  have f1035 : G.Pos e (G.R f) (G.R (G.R e)) := G.gpp qef.t2 (G.c f992) (G.c f102) (G.d f660) f40
  have f1040 : G.Pos (G.R f) (G.R (G.R e)) b := G.gpp (G.c f1024) (G.d ref.u1) (G.c f1035) (G.d rvf.u1) (G.d f102)
  have f1041 : G.Pos (G.R f) (G.R (G.R f)) b := G.gpp (G.c f1025) (G.d ref.u1) f699 (G.d rvf.u1) (G.d f102)
  have f1042 : G.Pos (G.R f) v (G.R b) := G.gpq (G.c f1018) (G.d ref.v1) (G.c f215) (G.d f102) (G.c f1028)
  have f1044 : G.Pos (G.R f) w (G.R b) := G.gpq (G.c f116) (G.d ref.v1) f1042 (G.d f117) (G.d f102)
  have f1045 : G.Pos (G.R f) (G.R e) v := G.gpn f1042 (G.c qef.t2) (G.d f102) (G.d f790) (G.d ref.v1)
  have f1046 : G.Pos (G.R f) (G.R (G.R b)) w := G.gpp (G.c f1018) (G.d f117) (G.c f1028) (G.c f116) (G.d f102)
  have f1050 : G.Pos (G.R f) (G.R (G.R e)) w := G.gpp (G.c f1024) (G.d f117) (G.c f1035) (G.c f116) (G.d f102)
  have f1051 : G.Pos (G.R f) (G.R (G.R f)) w := G.gpp (G.c f1025) (G.d f117) f699 (G.c f116) (G.d f102)
  have f1053 : G.Pos (G.R (G.R a)) (G.R (G.R v)) a := G.rotP rfl rfl (G.cube a).symm f103
  have f1054 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R a) := G.gpp f969 (G.d f103) (G.c f343) (G.c f172) f917
  have f1055 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R a) := G.gpp f1053 (G.d f103) (G.c f534) (G.c f172) f917
  have f1056 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R u) := G.gpp f1054 (G.d f292) (G.c f343) (G.d f95) (G.d f103)
  have f1062 : G.Pos v (G.R b) (G.R e) := G.gpq (G.d f80) (G.d f1045) f105 (G.c f1042) f106
  have f1066 : G.Pos (G.R e) w (G.R b) := G.gpq (G.c f115) (G.c f652) (G.d f1062) (G.d f119) (G.d f105)
  have f1068 : G.Pos (G.R e) (G.R (G.R b)) w := G.gpp (G.c f1011) (G.d f119) f878 (G.c f115) (G.d f105)
  have f1071 : G.Pos v (G.R a) (G.R (G.R e)) := G.gpq (G.c f67) f1024 rve.u2 f106 rvf.u1
  have f1072 : G.Pos v (G.R a) (G.R (G.R f)) := G.gpq (G.c f67) f1025 rvf.u2 f106 rvf.u1
  have f1075 : G.Pos v (G.R b) (G.R (G.R e)) := G.gpq (G.d f80) f1024 f1071 (G.c f1042) f106
  have f1076 : G.Pos v (G.R b) (G.R (G.R f)) := G.gpq (G.d f80) f1025 f1072 (G.c f1042) f106
  have f1078 : G.Pos v (G.R u) (G.R (G.R e)) := G.gpq luv.v1 f1024 f1071 (G.d f263) f106
  have f1088 : G.Pos b (G.R b) (G.R (G.R e)) := G.gpq (G.c f107) (G.d f1040) rve.v2 (G.d f897) rvf.v1
  have f1089 : G.Pos b (G.R b) (G.R (G.R f)) := G.gpq (G.c f107) (G.d f1041) rvf.v2 (G.d f897) rvf.v1
  have f1092 : G.Pos (G.R b) (G.R (G.R f)) f := G.gpp (G.c f1089) f191 f505 (G.d cf.d2) f107
  have f1093 : G.Pos a w (G.R (G.R a)) := G.gpp f109 (G.d f910) f943 (G.c f920) f1009
  have f1094 : G.Pos a (G.R e) (G.R (G.R v)) := G.gpq f109 (G.d f1053) lvw.u2 (G.c f920) f1093
  have f1099 : G.Pos a (G.R w) (G.R (G.R v)) := G.gpq (G.d f24) f1094 lvw.u2 (G.d f433) f109
  have f1104 : G.Pos (G.R e) a (G.R b) := G.gpq (G.c f1009) f1066 (G.c f190) (G.d f109) f1068
  have f1105 : G.Pos (G.R e) u (G.R b) := G.gpq (G.d f224) f1066 f1104 (G.c f113) (G.d f109)
  have f1111 : G.Pos a (G.R f) (G.R (G.R v)) := G.gpq f110 (G.d f1053) lvw.u2 (G.c f921) f1093
  have f1112 : G.Pos w (G.R (G.R e)) a := G.gpm (G.c f110) rwe.u2 (G.d f1050) (G.d cw.c1) rwf.u1
  have f1113 : G.Pos w (G.R (G.R f)) a := G.gpm (G.c f110) rwf.u2 (G.d f1051) (G.d cw.c1) rwf.u1
  have f1118 : G.Pos w (G.R w) (G.R (G.R e)) := G.gpp (G.d f424) f1112 f24 (G.d f1050) (G.c f110)
  have f1119 : G.Pos w (G.R w) (G.R (G.R f)) := G.gpp (G.d f424) f1113 f24 (G.d f1051) (G.c f110)
  have f1122 : G.Pos (G.R f) a (G.R b) := G.gpq (G.c f1016) f1044 (G.c f215) (G.d f110) f1046
  have f1123 : G.Pos (G.R f) u (G.R b) := G.gpq (G.d f228) f1044 f1122 (G.c f114) (G.d f110)
  have f1127 : G.Pos a (G.R a) (G.R (G.R v)) := G.gpq ce.d3 f1111 lve.u2 (G.d f225) f111
  have f1129 : G.Pos a e (G.R (G.R a)) := G.gpp f111 (G.d f910) f945 (G.c f921) f1016
  have f1133 : G.Pos a (G.R b) (G.R d) := G.gpq f77 (G.d f1020) lde.u1 (G.c f1122) f111
  have f1143 : G.Pos e (G.R (G.R e)) a := G.gpq f1035 (G.c lve.u0) (G.c f111) (G.c f992) (G.c f102)
  have f1149 : G.Pos w (G.R (G.R b)) u := G.gpm f27 (G.d cw.c3) (G.d f962) (G.d ruw.u0) (G.d f112)
  have f1154 : G.Pos w (G.R (G.R f)) u := G.gpm f27 rwf.u2 f1119 (G.d ruw.u0) (G.d f112)
  have f1155 : G.Pos w (G.R (G.R e)) v := G.gpm f25 rwe.u2 f1118 (G.d rvw.u0) (G.d f112)
  have f1156 : G.Pos w (G.R (G.R f)) v := G.gpm f25 rwf.u2 f1119 (G.d rvw.u0) (G.d f112)
  have f1163 : G.Pos u (G.R a) (G.R (G.R b)) := G.gpq (G.d luw.v0) (G.d f1012) (G.d f1149) (G.d f210) (G.d f113)
  have f1166 : G.Pos u (G.R b) (G.R (G.R b)) := G.gpq f303 (G.d f1012) (G.d f1149) (G.c f1105) (G.d f113)
  have f1169 : G.Pos u (G.R b) (G.R d) := G.gpq f303 (G.d f1015) budw.u1 (G.c f1105) (G.d f113)
  have f1170 : G.Pos u (G.R u) (G.R (G.R b)) := G.gpq quw.t1 (G.d f1012) (G.d f1149) (G.d f325) (G.d f113)
  have f1171 : G.Pos u d (G.R (G.R b)) := G.gpq budw.u0 (G.d f1012) (G.d f1149) f231 (G.d f113)
  have f1187 : G.Pos w (G.R e) (G.R (G.R f)) := G.gpp (G.d f626) f1154 f113 (G.d f641) (G.c budw.u1)
  have f1193 : G.Pos v (G.R (G.R e)) a := G.gpm f101 (G.d f1155) f1024 (G.d lvw.u0) (G.d f116)
  have f1194 : G.Pos v (G.R (G.R f)) a := G.gpm f101 (G.d f1156) f1025 (G.d lvw.u0) (G.d f116)
  have f1209 : G.Pos (G.R a) (G.R u) (G.R (G.R u)) := G.gpq (G.c f310) (G.d f1054) f400 f95 f118
  have f1216 : G.Pos (G.R e) (G.R (G.R f)) b := G.gpp (G.c f1187) (G.d f131) f806 (G.d rwe.u1) (G.d f119)
  have f1219 : G.Pos b f (G.R (G.R e)) := G.gpq rwf.v0 f1088 rwe.v2 cf.d2 (G.c f121)
  have f1221 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f122
  have f1224 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R f)) := G.gpn (G.c f686) (G.c f171) f871 (G.d f122) (G.d f491)
  have f1225 : G.Pos (G.R d) (G.R (G.R u)) u := G.gpm f251 (G.d f258) f243 (G.d f1169) (G.d f122)
  have f1231 : G.Pos (G.R (G.R a)) (G.R (G.R b)) d := G.gpp f910 (G.c f123) f899 (G.d f1005) (G.c f172)
  have f1232 : G.Pos (G.R (G.R a)) (G.R (G.R u)) d := G.gpp f969 (G.c f123) f1054 (G.d f1005) (G.c f172)
  have f1240 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f125) (G.d f910) (G.c f925) (G.c f916) f941
  have f1241 : G.Pos a f (G.R (G.R a)) := G.gpq (G.d f60) (G.c f916) f1240 luf.u1 (G.d f125)
  have f1243 : G.Pos (G.R (G.R v)) b (G.R (G.R a)) := G.gpq (G.c f91) (G.c f1055) (G.c f1053) (G.d f127) (G.d f1127)
  have f1245 : G.Pos (G.R (G.R v)) e (G.R (G.R a)) := G.gpq (G.c f747) (G.c f1055) f1243 (G.d lve.v2) (G.d f127)
  have f1255 : G.Pos (G.R d) (G.R (G.R b)) b := G.gpp f509 (G.d f130) f616 (G.d f983) (G.d ldv.v1)
  have f1256 : G.Pos (G.R d) (G.R (G.R e)) b := G.gpp f567 (G.d f130) f703 (G.d f983) (G.d ldv.v1)
  have f1257 : G.Pos (G.R d) (G.R (G.R f)) b := G.gpp f581 (G.d f130) f871 (G.d f983) (G.d ldv.v1)
  have f1261 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f910 (G.d f135) f1231 (G.d f1240) (G.d f1005)
  have f1262 : G.Pos (G.R (G.R a)) (G.R (G.R u)) b := G.gpp f969 (G.d f135) f1232 (G.d f1240) (G.d f1005)
  have f1264 : G.Pos (G.R (G.R a)) (G.R (G.R b)) f := G.gpp f1261 (G.c f143) f1231 (G.d f153) (G.d f135)
  have f1267 : G.Pos b (G.R (G.R a)) u := G.gpq f135 cu.c3 (G.c rud.u0) (G.d f1261) f949
  have f1268 : G.Pos b (G.R (G.R a)) v := G.gpq f135 cv.c3 rdv.u0 (G.d f1261) f949
  have f1269 : G.Pos b (G.R (G.R a)) w := G.gpq f135 cw.c3 rdw.u0 (G.d f1261) f949
  have f1270 : G.Pos (G.R (G.R a)) u e := G.gpp (G.c f1267) (G.d f181) (G.d f924) (G.d f152) (G.d f136)
  have f1271 : G.Pos (G.R (G.R a)) u f := G.gpp (G.c f1267) (G.d f212) (G.d f924) (G.d f153) (G.d f136)
  have f1272 : G.Pos (G.R (G.R a)) v e := G.gpp (G.c f1268) (G.d f181) (G.c f247) (G.d f152) (G.d f136)
  have f1273 : G.Pos (G.R (G.R a)) v f := G.gpp (G.c f1268) (G.d f212) (G.c f247) (G.d f153) (G.d f136)
  have f1274 : G.Pos (G.R (G.R a)) w e := G.gpp (G.c f1269) (G.d f181) (G.c f248) (G.d f152) (G.d f136)
  have f1275 : G.Pos (G.R (G.R a)) w f := G.gpp (G.c f1269) (G.d f212) (G.c f248) (G.d f153) (G.d f136)
  have f1276 : G.Pos u v (G.R (G.R a)) := G.gpq ruv.u0 f924 (G.d f1267) quv.t1 (G.d f137)
  have f1277 : G.Pos u w (G.R (G.R a)) := G.gpq ruw.u0 f924 (G.d f1267) quw.t1 (G.d f137)
  have f1278 : G.Pos u f (G.R (G.R b)) := G.gpq ruf.u0 f1170 (G.d cu.c3) quf.t1 (G.d f137)
  have f1280 : G.Pos (G.R (G.R a)) (G.R (G.R u)) v := G.gpp f969 (G.c f140) f1232 (G.d f1003) (G.d f1005)
  have f1283 : G.Pos v w (G.R (G.R a)) := G.gpq rvw.u0 (G.d f140) (G.d f1268) (G.d bdvw.u0) (G.d rdv.u0)
  have f1291 : G.Pos e (G.R (G.R a)) (G.R (G.R f)) := G.gpq (G.d f142) (G.c f799) f1034 (G.c f1245) bdve.u2
  have f1292 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f149
  have f1293 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f928 (G.d f618) (G.c f910) (G.d f149) (G.d f82)
  have f1294 : G.Pos (G.R (G.R b)) u (G.R d) := G.gpq (G.d f940) (G.d f149) f1293 (G.d f1166) f928
  have f1299 : G.Pos (G.R (G.R b)) b (G.R (G.R v)) := G.gpp (G.c f844) (G.c f503) (G.c f1255) (G.d f926) (G.d f149)
  have f1308 : G.Pos (G.R (G.R b)) (G.R f) (G.R (G.R u)) := G.gpq (G.d f215) (G.d f621) f970 (G.c f685) (G.d f149)
  have f1311 : G.Pos (G.R (G.R b)) (G.R v) (G.R (G.R v)) := G.gpp (G.c f846) (G.c f503) (G.c f501) (G.d f926) (G.d f149)
  have f1327 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R u) := G.gpp (G.c f1291) (G.d f246) (G.c f692) (G.d f181) (G.c f161)
  have f1328 : G.Pos (G.R u) (G.R (G.R f)) f := G.gpq f476 (G.c buef.v0) (G.d f166) (G.c f1031) (G.d f165)
  have f1329 : G.Pos f d (G.R (G.R f)) := G.gpq budf.v0 (G.d f1092) (G.d f1328) (G.d rdf.v0) (G.c f166)
  have f1330 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f171
  have f1332 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f1330 (G.d f171) (G.c f864) (G.c f172) f919
  have f1334 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpq hab.t1 (G.d f1330) (G.d f270) (G.d f172) f1240
  have f1335 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq (G.d f62) (G.d f1330) f1334 (G.c f915) (G.d f172)
  have f1336 : G.Pos a (G.R u) (G.R (G.R d)) := G.gpq (G.d f199) (G.d f1330) f1334 (G.c f916) (G.d f172)
  have f1338 : G.Pos a (G.R v) (G.R (G.R d)) := G.gpq (G.d f201) (G.d f1330) f1334 (G.c f917) (G.d f172)
  have f1339 : G.Pos a (G.R d) (G.R (G.R v)) := G.gpq (G.d f204) (G.d f1053) f1127 (G.c f919) (G.d f172)
  have f1344 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f204) (G.d f1330) f1334 (G.c f919) (G.d f172)
  have f1345 : G.Pos a (G.R e) (G.R (G.R d)) := G.gpq (G.d f205) (G.d f1330) f1334 (G.c f920) (G.d f172)
  have f1346 : G.Pos a (G.R f) (G.R (G.R d)) := G.gpq (G.d f225) (G.d f1330) f1334 (G.c f921) (G.d f172)
  have f1349 : G.Pos (G.R a) (G.R (G.R d)) u := G.gpq (G.d f1332) (G.d cu.c2) f198 (G.c f1334) f172
  have f1352 : G.Pos (G.R (G.R a)) (G.R (G.R d)) b := G.gpp f1330 (G.c f83) f1332 (G.d f1240) (G.c f172)
  have f1353 : G.Pos (G.R (G.R a)) (G.R (G.R b)) u := G.gpp f910 (G.c f198) f899 (G.d f1004) (G.c f172)
  have f1354 : G.Pos (G.R (G.R a)) (G.R (G.R u)) u := G.gpp f969 (G.c f198) f1054 (G.d f1004) (G.c f172)
  have f1357 : G.Pos (G.R (G.R a)) (G.R (G.R d)) u := G.gpp f1330 (G.c f198) f1332 (G.d f1004) (G.c f172)
  have f1364 : G.Pos (G.R (G.R a)) (G.R (G.R d)) e := G.gpp f1330 (G.c f178) f1332 (G.d f1129) (G.c f172)
  have f1365 : G.Pos (G.R (G.R a)) (G.R (G.R d)) f := G.gpp f1330 (G.c f179) f1332 (G.d f1241) (G.c f172)
  have f1367 : G.Pos a d (G.R (G.R d)) := G.gpq f58 f1338 (G.d f270) (G.d f173) (G.d f86)
  have f1368 : G.Pos a u (G.R (G.R d)) := G.gpq lud.u0 f1338 f1367 f221 (G.d f173)
  have f1369 : G.Pos (G.R v) (G.R (G.R d)) d := G.gpp (G.c f1338) (G.d f145) (G.c f489) (G.c f173) (G.c f201)
  have f1370 : G.Pos (G.R v) (G.R (G.R d)) b := G.gpp (G.c f1338) (G.d rdv.u1) f1369 (G.c f86) (G.c f173)
  have f1371 : G.Pos (G.R v) (G.R b) (G.R (G.R d)) := G.gpn f1369 (G.d f156) (G.c f1338) (G.d rdv.v1) (G.c f173)
  have f1380 : G.Pos d (G.R (G.R d)) b := G.gpq (G.d f1369) (G.d f58) (G.c rdv.u1) (G.c f1367) f173
  have f1389 : G.Pos d (G.R f) (G.R (G.R d)) := G.gpp bdvf.v1 (G.c f1367) f175 (G.d f1369) f173
  have f1397 : G.Pos (G.R f) (G.R (G.R d)) b := G.gpp (G.c f1346) (G.d rdf.u1) (G.c f1389) (G.c f89) (G.c f175)
  have f1411 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f177
  have f1415 : G.Pos e (G.R b) (G.R (G.R d)) := G.gpq (G.d f64) (G.d f1364) lde.v2 (G.d f161) (G.d f178)
  have f1418 : G.Pos f (G.R (G.R d)) b := G.gpm (G.c f153) ldf.v2 (G.d f1365) (G.d cf.d1) (G.d f179)
  have f1421 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f190
  have f1425 : G.Pos (G.R b) (G.R (G.R d)) u := G.gpp (G.c f1335) (G.c f193) (G.c f1415) (G.d f73) (G.d f77)
  have f1426 : G.Pos (G.R b) (G.R (G.R d)) b := G.gpp f1425 (G.d ce.d2) (G.c f1415) (G.c f907) (G.c f193)
  have f1429 : G.Pos u (G.R u) (G.R (G.R d)) := G.gpq que.t1 (G.d f1425) bude.u2 (G.d f237) (G.d f193)
  have f1431 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f197
  have f1432 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R a) := G.gpp f1431 (G.d f197) (G.c f669) (G.c f172) f920
  have f1434 : G.Pos (G.R (G.R a)) (G.R (G.R e)) u := G.gpp f1431 (G.c f198) f1432 (G.d f1004) (G.c f172)
  have f1435 : G.Pos (G.R (G.R a)) (G.R (G.R e)) b := G.gpp f1434 (G.c f83) f1432 (G.c f1267) (G.c f198)
  have f1441 : G.Pos u (G.R a) (G.R (G.R e)) := G.gpq (G.c f66) (G.d f1434) rue.u2 (G.d f198) (G.d f1267)
  have f1442 : G.Pos u (G.R b) (G.R (G.R e)) := G.gpq (G.d f79) (G.d f1434) f1441 (G.d f922) (G.d f198)
  have f1449 : G.Pos u (G.R d) (G.R (G.R e)) := G.gpq (G.d f209) (G.d f1434) f1441 (G.d f251) (G.d f198)
  have f1452 : G.Pos (G.R a) (G.R u) (G.R (G.R e)) := G.gpp f95 (G.c f1071) (G.c luv.v1) (G.d f1432) f200
  have f1456 : G.Pos (G.R d) (G.R (G.R e)) a := G.gpp f564 (G.c f204) f703 (G.c f1339) f617
  have f1457 : G.Pos (G.R d) (G.R (G.R f)) a := G.gpp f579 (G.c f204) f871 (G.c f1339) f617
  have f1458 : G.Pos (G.R a) (G.R (G.R e)) d := G.gpq f1452 (G.c lud.v0) (G.c lud.v1) (G.c f1441) f206
  have f1460 : G.Pos (G.R d) (G.R (G.R f)) u := G.gpp f1457 (G.c f209) f871 (G.d f223) (G.c f204)
  have f1462 : G.Pos (G.R (G.R b)) a (G.R (G.R f)) := G.rotP rfl (G.cube a).symm rfl f211
  have f1463 : G.Pos (G.R (G.R b)) (G.R (G.R f)) b := G.rotP rfl rfl (G.cube b).symm f215
  have f1464 : G.Pos u (G.R (G.R e)) a := G.gpm (G.c f73) buef.u2 f1442 (G.d luf.u0) (G.d f216)
  have f1468 : G.Pos f (G.R (G.R f)) a := G.gpq (G.d f1092) (G.c lvf.u0) (G.c f78) (G.c f994) f217
  have f1471 : G.Pos (G.R (G.R a)) (G.R (G.R f)) a := G.rotP rfl rfl (G.cube a).symm f219
  have f1475 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpq cu.c2 (G.d f1456) (G.d f1464) (G.d f204) f223
  have f1476 : G.Pos a u (G.R (G.R f)) := G.gpq cu.c1 (G.d f1457) (G.d f90) f223 (G.d f94)
  have f1477 : G.Pos a (G.R b) (G.R (G.R e)) := G.gpq f73 (G.d f1456) (G.d f1464) f1133 f223
  have f1478 : G.Pos a (G.R b) (G.R (G.R f)) := G.gpq f73 (G.d f1457) f1476 f1133 f223
  have f1482 : G.Pos a (G.R e) (G.R (G.R e)) := G.gpq f224 (G.d f1456) (G.d f1464) (G.d f1013) f223
  have f1483 : G.Pos a (G.R e) (G.R (G.R f)) := G.gpq f224 (G.d f1457) f1476 (G.d f1013) f223
  have f1484 : G.Pos a (G.R f) (G.R (G.R e)) := G.gpq f228 (G.d f1456) (G.d f1464) (G.d f1020) f223
  have f1485 : G.Pos a (G.R f) (G.R (G.R f)) := G.gpq f228 (G.d f1457) f1476 (G.d f1020) f223
  have f1486 : G.Pos u (G.R a) (G.R (G.R f)) := G.gpp (G.d f209) (G.c f1476) (G.c cu.c2) (G.d f1460) (G.c f223)
  have f1487 : G.Pos u (G.R b) (G.R (G.R f)) := G.gpp f1169 (G.c f1476) (G.c f73) (G.d f1460) (G.c f223)
  have f1492 : G.Pos a (G.R a) (G.R (G.R f)) := G.gpq cu.c2 f1483 f1476 (G.d f205) f224
  have f1494 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R (G.R u)) := G.rotP rfl rfl rfl f227
  have f1499 : G.Pos (G.R (G.R d)) a (G.R (G.R u)) := G.rotP rfl (G.cube a).symm rfl f233
  have f1505 : G.Pos (G.R (G.R u)) (G.R (G.R b)) b := G.gpn (G.c f1262) (G.c f621) (G.c f540) (G.d f936) (G.d f243)
  have f1506 : G.Pos (G.R (G.R u)) (G.R (G.R d)) b := G.gpn (G.c f1262) (G.c f275) (G.c f540) (G.d f1494) (G.d f243)
  have f1507 : G.Pos (G.R (G.R u)) (G.R (G.R b)) u := G.gpn (G.c f1354) (G.c f621) (G.c f1225) (G.d f936) (G.d f243)
  have f1508 : G.Pos (G.R (G.R u)) (G.R (G.R b)) v := G.gpn (G.c f1280) (G.c f621) (G.c f542) (G.d f936) (G.d f243)
  have f1514 : G.Pos (G.R (G.R u)) (G.R (G.R d)) u := G.gpn (G.c f1354) (G.c f275) (G.c f1225) (G.d f1494) (G.d f243)
  have f1515 : G.Pos (G.R (G.R u)) (G.R (G.R d)) v := G.gpn (G.c f1280) (G.c f275) (G.c f542) (G.d f1494) (G.d f243)
  have f1521 : G.Pos (G.R (G.R a)) (G.R (G.R f)) v := G.gpp f1471 (G.c f247) f1327 (G.d f1003) f916
  have f1522 : G.Pos (G.R (G.R a)) (G.R (G.R f)) b := G.gpp f1521 (G.d f136) f1327 (G.c f1268) (G.c f247)
  have f1525 : G.Pos (G.R (G.R a)) (G.R (G.R f)) u := G.gpp f1471 (G.c f251) (G.c f1224) (G.d f1004) f919
  have f1527 : G.Pos b (G.R (G.R u)) u := G.gpq (G.d f252) cu.c3 (G.d f66) (G.d f1505) f975
  have f1530 : G.Pos b (G.R (G.R u)) (G.R (G.R e)) := G.gpq (G.d f252) (G.d f1421) f132 (G.d f1505) f975
  have f1531 : G.Pos b (G.R (G.R u)) (G.R (G.R f)) := G.gpq (G.d f252) (G.d f1463) f134 (G.d f1505) f975
  have f1547 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl f253
  have f1548 : G.Pos u v (G.R (G.R u)) := G.gpq ruv.u0 (G.d f1008) (G.d f1527) f254 ruw.u1
  have f1550 : G.Pos (G.R (G.R b)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f258
  have f1553 : G.Pos (G.R (G.R d)) (G.R b) (G.R (G.R b)) := G.gpq (G.c f1426) (G.d f1547) (G.c f1292) (G.d f268) (G.c f1506)
  have f1557 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R b)) := G.gpm (G.c f1292) (G.d f1334) (G.d f271) (G.d f1221) (G.c f270)
  have f1559 : G.Pos (G.R (G.R d)) (G.R u) (G.R (G.R b)) := G.gpm (G.c f1292) (G.d f1336) (G.d rud.v2) (G.d f1221) (G.c f270)
  have f1560 : G.Pos (G.R (G.R d)) (G.R v) (G.R (G.R b)) := G.gpm (G.c f1292) (G.d f1338) (G.c f1370) (G.d f1221) (G.c f270)
  have f1562 : G.Pos (G.R (G.R d)) d (G.R (G.R b)) := G.gpm (G.c f1292) (G.d f1367) (G.c f1380) (G.d f1221) (G.c f270)
  have f1565 : G.Pos (G.R (G.R d)) f (G.R (G.R b)) := G.gpm (G.c f1292) (G.d ldf.u2) (G.c f1418) (G.d f1221) (G.c f270)
  have f1566 : G.Pos (G.R (G.R d)) (G.R f) (G.R (G.R b)) := G.gpm (G.c f1292) (G.d f1346) (G.c f1397) (G.d f1221) (G.c f270)
  have f1579 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R d)) := G.rotP rfl rfl rfl f282
  have f1580 : G.Pos (G.R (G.R v)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f284
  have f1585 : G.Pos (G.R v) (G.R (G.R v)) (G.R (G.R d)) := G.gpp (G.c f1311) (G.c f287) f535 (G.c f1560) (G.c f937)
  have f1587 : G.Pos (G.R (G.R u)) (G.R (G.R v)) a := G.gpp f1579 (G.c f957) (G.c f367) (G.d f1499) (G.c f289)
  have f1598 : G.Pos (G.R (G.R d)) (G.R b) (G.R (G.R v)) := G.gpq (G.d f1371) (G.d f1579) (G.d f1585) (G.d f268) (G.d f289)
  have f1620 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl f316
  have f1621 : G.Pos (G.R (G.R e)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f317
  have f1626 : G.Pos (G.R (G.R u)) (G.R (G.R e)) u := G.gpp f1620 (G.c f1014) (G.c f458) f1514 (G.c f321)
  have f1627 : G.Pos (G.R (G.R u)) (G.R (G.R e)) v := G.gpp f1620 (G.c f396) (G.c f458) f1515 (G.c f321)
  have f1630 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl f329
  have f1631 : G.Pos (G.R (G.R f)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f330
  have f1632 : G.Pos (G.R f) (G.R (G.R d)) (G.R b) := G.gpq (G.c f1566) (G.d f474) (G.c f215) (G.c f332) (G.d f929)
  have f1635 : G.Pos (G.R (G.R u)) (G.R (G.R f)) u := G.gpp f1630 (G.c f1021) (G.c f484) f1514 (G.c f334)
  have f1636 : G.Pos (G.R (G.R u)) (G.R (G.R f)) v := G.gpp f1630 (G.c f399) (G.c f484) f1515 (G.c f334)
  have f1643 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R u) := G.gpn (G.c f622) (G.c f754) (G.d f351) (G.d f579) (G.d f502)
  have f1649 : G.Pos (G.R (G.R v)) (G.R (G.R u)) (G.R (G.R e)) := G.gpm (G.d f564) (G.d f360) (G.d f623) (G.c f734) (G.d f502)
  have f1650 : G.Pos (G.R (G.R v)) (G.R (G.R u)) (G.R (G.R f)) := G.gpm (G.d f579) (G.d f360) (G.d f623) (G.c f754) (G.d f502)
  have f1651 : G.Pos (G.R (G.R v)) (G.R (G.R e)) (G.R (G.R d)) := G.gpn (G.c f1579) (G.c f734) (G.d f1598) f1649 (G.d f360)
  have f1652 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R (G.R d)) := G.gpn (G.c f1579) (G.c f754) (G.d f1598) f1650 (G.d f360)
  have f1677 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R w) := G.gpp f1643 (G.c f712) (G.c f754) (G.d f380) (G.d f351)
  have f1680 : G.Pos (G.R (G.R v)) (G.R (G.R f)) a := G.gpn (G.c f1587) f1677 (G.d f1099) f1650 (G.d f383)
  have f1720 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl f446
  have f1721 : G.Pos (G.R (G.R b)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f447
  have f1726 : G.Pos (G.R (G.R f)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f466
  have f1727 : G.Pos (G.R (G.R e)) (G.R f) (G.R (G.R b)) := G.gpq (G.c f1040) (G.d f1720) (G.c f1421) (G.d f469) (G.d f1530)
  have f1728 : G.Pos (G.R f) (G.R (G.R e)) (G.R b) := G.gpm (G.c f215) f469 (G.c f1727) (G.d f475) (G.c f1308)
  have f1729 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl f474
  have f1730 : G.Pos (G.R (G.R b)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f475
  have f1731 : G.Pos (G.R (G.R f)) (G.R b) (G.R (G.R b)) := G.gpq (G.d f1089) (G.d f1729) (G.c f1463) (G.d f480) (G.d f1531)
  have f1735 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R (G.R d)) := G.rotP rfl rfl rfl f487
  have f1736 : G.Pos (G.R (G.R v)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f488
  have f1740 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R v) := G.gpp f1421 (G.c f501) (G.c f651) (G.d f947) (G.c f1255)
  have f1744 : G.Pos (G.R (G.R b)) (G.R (G.R d)) v := G.rotP rfl rfl (G.cube v).symm f502
  have f1745 : G.Pos (G.R (G.R d)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f503
  have f1746 : G.Pos (G.R b) (G.R f) (G.R (G.R f)) := G.gpp f215 f505 f504 (G.c f1731) f846
  have f1760 : G.Pos (G.R (G.R d)) (G.R (G.R e)) a := G.gpm (G.d f1736) (G.d f662) (G.d f1651) (G.d f1344) (G.d f532)
  have f1761 : G.Pos (G.R (G.R d)) (G.R (G.R f)) a := G.gpm (G.d f1736) (G.d f702) (G.d f1652) (G.d f1344) (G.d f532)
  have f1762 : G.Pos (G.R (G.R b)) (G.R (G.R e)) d := G.gpp f1421 (G.c f541) (G.c f651) (G.d f949) (G.c f1255)
  have f1763 : G.Pos (G.R (G.R b)) (G.R (G.R f)) d := G.gpp f1463 (G.c f541) (G.c f688) (G.d f949) (G.c f1255)
  have f1769 : G.Pos (G.R (G.R e)) (G.R (G.R d)) v := G.rotP rfl rfl (G.cube v).symm f559
  have f1774 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R a) := G.gpp f1769 (G.c f703) (G.c f662) (G.d f1071) (G.c f567)
  have f1775 : G.Pos (G.R (G.R e)) (G.R (G.R d)) b := G.gpp f1769 (G.c f1256) (G.c f662) (G.d rve.u2) (G.c f567)
  have f1776 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R b) := G.gpp f1769 (G.d f649) (G.c f662) (G.d f1075) (G.c f567)
  have f1777 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R u) := G.gpp f1769 (G.c f705) (G.c f662) (G.d f1078) (G.c f567)
  have f1786 : G.Pos (G.R (G.R f)) (G.R (G.R d)) v := G.rotP rfl rfl (G.cube v).symm f571
  have f1787 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R b)) := G.gpq (G.c f1458) (G.c f1740) (G.c f1762) (G.c f739) (G.c f574)
  have f1792 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R a) := G.gpp f1786 (G.c f871) (G.c f702) (G.d f1072) (G.c f581)
  have f1793 : G.Pos (G.R (G.R f)) (G.R (G.R d)) b := G.gpp f1786 (G.c f1257) (G.c f702) (G.d rvf.u2) (G.c f581)
  have f1794 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R b) := G.gpp f1786 (G.d f686) (G.c f702) (G.d f1076) (G.c f581)
  have f1809 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R a) := G.gpp f1463 (G.c f616) (G.c f688) (G.d f975) (G.c f1255)
  have f1815 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f647
  have f1817 : G.Pos (G.R (G.R b)) (G.R (G.R e)) f := G.gpp f1421 (G.c f690) (G.c f651) (G.d f972) (G.c f1255)
  have f1824 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f671
  have f1825 : G.Pos (G.R (G.R e)) (G.R (G.R f)) a := G.gpn (G.c f1456) (G.d f1726) (G.c f1464) (G.d f674) (G.d f1449)
  have f1826 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f684
  have f1827 : G.Pos (G.R (G.R b)) (G.R (G.R f)) f := G.gpp f1463 (G.c f690) (G.c f688) (G.d f972) (G.c f1255)
  have f1834 : G.Pos (G.R (G.R b)) v (G.R (G.R e)) := G.rotP rfl (G.cube v).symm rfl f733
  have f1836 : G.Pos (G.R (G.R b)) v (G.R (G.R f)) := G.rotP rfl (G.cube v).symm rfl f753
  have f1837 : G.Pos (G.R (G.R b)) w (G.R (G.R e)) := G.rotP rfl (G.cube w).symm rfl f768
  have f1839 : G.Pos (G.R (G.R b)) w (G.R (G.R f)) := G.rotP rfl (G.cube w).symm rfl f781
  have f1840 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f790
  have f1841 : G.Pos (G.R (G.R e)) b (G.R (G.R f)) := G.rotP rfl (G.cube b).symm rfl f793
  have f1842 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R b) := G.gpp (G.d f1841) (G.d f794) (G.c f805) (G.d f1089) (G.c f1216)
  have f1844 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R a) := G.gpn (G.c f1809) (G.c f805) (G.c f806) (G.d f1840) (G.d f795)
  have f1852 : G.Pos (G.R (G.R y)) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl f816
  have f1853 : G.Pos (G.R (G.R y)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f817
  have f1854 : G.Pos (G.R (G.R y)) y (G.R a) := G.rotP rfl (G.cube y).symm rfl f818
  have f1855 : G.Pos (G.R (G.R y)) y (G.R (G.R b)) := G.rotP rfl (G.cube y).symm rfl f819
  have f1856 : G.Pos (G.R (G.R y)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f820
  have f1857 : G.Pos (G.R (G.R y)) y (G.R b) := G.rotP rfl (G.cube y).symm rfl f821
  have f1858 : G.Pos (G.R (G.R y)) y (G.R (G.R u)) := G.rotP rfl (G.cube y).symm rfl f822
  have f1859 : G.Pos (G.R (G.R y)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f823
  have f1860 : G.Pos (G.R (G.R y)) y (G.R u) := G.rotP rfl (G.cube y).symm rfl f824
  have f1862 : G.Pos (G.R (G.R y)) y v := G.rotP rfl (G.cube y).symm (G.cube v).symm f826
  have f1865 : G.Pos (G.R (G.R y)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f829
  have f1867 : G.Pos (G.R (G.R y)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f831
  have f1868 : G.Pos (G.R (G.R y)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f832
  have f1869 : G.Pos (G.R (G.R y)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f833
  have f1870 : G.Pos (G.R (G.R y)) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl f834
  have f1871 : G.Pos (G.R (G.R y)) y e := G.rotP rfl (G.cube y).symm (G.cube e).symm f835
  have f1873 : G.Pos (G.R (G.R y)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f837
  have f1874 : G.Pos (G.R (G.R y)) y f := G.rotP rfl (G.cube y).symm (G.cube f).symm f838
  have f1875 : G.Pos (G.R (G.R y)) y (G.R f) := G.rotP rfl (G.cube y).symm rfl f839
  rcases G.gp ma (G.memR ma) my (rne01 na) (Dis.n00 disay) (Dis.n10 disay) with h | h
  · have h1876 := h
    have f1877 : G.Pos (G.R a) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl h1876
    have f1878 : G.Pos (G.R (G.R a)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f1877
    have g1879 : G.Pos a u y := by
      rcases G.gp ma mu my (Dis.n00 disau) (Dis.n00 disay) (Dis.n00 disuy) with h | h
      · exact h
      · exfalso
        have f11895 : G.Pos (G.R a) (G.R y) (G.R u) := G.rotP rfl rfl rfl h
        have f11896 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1004 (G.d f172) h cu.c2
        have f11897 : G.Pos a y b := G.gpn hab.t1 h cu.c1 h1876 cu.c2
        have f11900 : G.Pos a (G.R u) y := G.gpm h1876 f220 (G.d f199) h cu.c2
        have f11902 : G.Pos a y v := G.gpn cv.c2 h luv.u0 h1876 cu.c2
        have f11905 : G.Pos a y w := G.gpn cw.c2 h luw.u0 h1876 cu.c2
        have f11911 : G.Pos a y e := G.gpn ce.d3 h lue.u0 h1876 cu.c2
        have f11937 : G.Pos (G.R a) a (G.R y) := G.gpm f1877 f199 f172 f11895 f95
        have f11951 : G.Pos (G.R a) (G.R u) y := G.gpn (G.d ta.t1) f199 (G.c h1876) f11895 f11937
        have f11991 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f11896) ta.t2 (G.c f11897) ta.t0
        have f11998 : G.Pos b u y := G.gpq f1267 (G.d f11897) (G.c f11991) (G.c cu.c1) (G.c f1240)
        have f12000 : G.Pos b v y := G.gpq f1268 (G.d f11897) (G.c f11991) (G.c cv.c1) (G.c f1240)
        have f12002 : G.Pos b w y := G.gpq f1269 (G.d f11897) (G.c f11991) (G.c cw.c1) (G.c f1240)
        have f12049 : G.Pos (G.R u) y v := G.gpp (G.c f11900) (G.d luv.v1) (G.c f11951) (G.d luv.u1) (G.c f199)
        have f12051 : G.Pos (G.R u) y w := G.gpp (G.c f11900) (G.d luw.v1) (G.c f11951) (G.d luw.u1) (G.c f199)
        have f12055 : G.Pos (G.R u) y e := G.gpp (G.c f11900) (G.d lue.v1) (G.c f11951) (G.d lue.u1) (G.c f199)
        have f12060 : G.Pos y v (G.R a) := G.gpp (G.c f11902) (G.d f11951) (G.c f12049) (G.d h1876) (G.d f11900)
        have f12062 : G.Pos y w (G.R a) := G.gpp (G.c f11905) (G.d f11951) (G.c f12051) (G.d h1876) (G.d f11900)
        have f12066 : G.Pos y e (G.R a) := G.gpp (G.c f11911) (G.d f11951) (G.c f12055) (G.d h1876) (G.d f11900)
        have f12077 : G.Pos v u y := G.gpq luv.v0 (G.d f11902) (G.c f12060) (G.c luv.u0) (G.c cv.c2)
        have f12079 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.c f12060) (G.d f11902) (G.d lvw.v0) (G.c cv.c2)
        have f12083 : G.Pos v y e := G.gpm (G.d lve.u0) (G.c f12060) (G.d f11902) (G.d lve.v0) (G.c cv.c2)
        have f12089 : G.Pos y w u := G.gpp (G.c f12079) (G.c h) (G.c f11905) (G.d f12077) (G.c f11902)
        have f12090 : G.Pos y e u := G.gpp (G.c f12083) (G.c h) (G.c f11911) (G.d f12077) (G.c f11902)
        have f12129 : G.Pos w y e := G.gpm (G.d lwe.u0) (G.c f12062) (G.d f11905) (G.d lwe.v0) (G.c cw.c2)
        have f12166 : G.Pos e y b := G.gpm (G.c f59) (G.c f12066) (G.d f11911) (G.d ce.d1) (G.c ce.d3)
        exact G.no7 ma my mb me mw mv mu
          ⟨f11897, f11911, f11905, f11902, h, (G.d f59), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.c f12166), (G.d f12002), (G.d f12000), (G.d f11998), (G.c f12129), (G.c f12083), f12090, (G.c f12079), f12089, (G.d f12077), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
    have f1880 : G.Pos (G.R a) (G.R u) (G.R y) := G.rotP rfl rfl rfl g1879
    have f1881 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1880
    have g1882 : G.Pos a v y := by
      rcases G.gp ma mv my (Dis.n00 disav) (Dis.n00 disay) (Dis.n00 disvy) with h | h
      · exact h
      · exfalso
        have f11369 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1003 (G.d f172) h cv.c2
        have f11370 : G.Pos a y b := G.gpn hab.t1 h cv.c1 h1876 cv.c2
        have f11372 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f942 f1001 h cv.c2
        have f11381 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 ldv.u2 f1334 h cv.c2
        have f11384 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 (G.d f1193) f1475 h cv.c2
        have f11387 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1194) f1492 h cv.c2
        have f11463 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f11369) ta.t2 (G.c f11370) ta.t0
        have f11467 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1261) (G.d f11370) (G.c f11463) (G.d f925) (G.c f1240)
        have f11474 : G.Pos b (G.R (G.R d)) y := G.gpq (G.d f1352) (G.d f11370) (G.c f11463) f270 (G.c f1240)
        have f11475 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1435) (G.d f11370) (G.c f11463) f88 (G.c f1240)
        have f11498 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f11372) (G.c cu.c3) (G.c f11467) (G.d f940) f925
        have f11499 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f11372) f1292 (G.c f11467) f1221 f925
        have f11500 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f11372) f1421 (G.c f11467) f1411 f925
        have f11501 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f11372) f1463 (G.c f11467) f1462 f925
        have f11590 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f11381) (G.d rud.u2) (G.c f11474) (G.d f1368) (G.c f270)
        have f11591 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f11474) f1760 (G.c f11381) (G.c f1775) (G.c f270)
        have f11592 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f11474) f1761 (G.c f11381) (G.c f1793) (G.c f270)
        have f11603 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f11591) (G.d f11384) (G.c f11590) (G.d f11381)
        have f11604 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f11592) (G.d f11387) (G.c f11590) (G.d f11381)
        have f11616 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f11475) f1825 (G.c f11384) f1841 (G.c f88)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1368, (G.d f1464), f1476, f940, g1879, (G.d f1760), (G.d f1761), (G.c f1221), f11381, (G.d f1825), (G.c f1411), f11384, (G.c f1462), f11387, f11372, (G.c f1621), (G.c f1631), (G.c f1550), (G.d f11590), (G.c f1726), (G.c f1721), (G.c f11603), (G.c f1730), (G.c f11604), (G.d f11498), (G.c f1824), (G.c f1815), f11591, (G.c f1826), f11592, (G.d f11499), (G.c f1840), f11616, (G.d f11500), (G.d f11501)⟩
    have f1883 : G.Pos (G.R a) (G.R v) (G.R y) := G.rotP rfl rfl rfl g1882
    have f1884 : G.Pos a d y := G.gpq ldv.u0 h1876 g1882 cd.d3 cv.c2
    have f1885 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1883
    have f1886 : G.Pos (G.R a) (G.R d) (G.R y) := G.gpq f487 f1877 f1883 f171 f103
    have f1887 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f1735 f1878 f1885 f1330 f1053
    have g1888 : G.Pos a w y := by
      rcases G.gp ma mw my (Dis.n00 disaw) (Dis.n00 disay) (Dis.n00 diswy) with h | h
      · exact h
      · exfalso
        have f10854 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1093 (G.d f172) h cw.c2
        have f10855 : G.Pos a y b := G.gpn hab.t1 h cw.c1 h1876 cw.c2
        have f10857 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f943 f1001 h cw.c2
        have f10865 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 ldw.u2 f1334 h cw.c2
        have f10868 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 (G.d f1112) f1475 h cw.c2
        have f10871 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1113) f1492 h cw.c2
        have f10953 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f10854) ta.t2 (G.c f10855) ta.t0
        have f10956 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1261) (G.d f10855) (G.c f10953) (G.d f925) (G.c f1240)
        have f10963 : G.Pos b (G.R (G.R d)) y := G.gpq (G.d f1352) (G.d f10855) (G.c f10953) f270 (G.c f1240)
        have f10964 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1435) (G.d f10855) (G.c f10953) f88 (G.c f1240)
        have f10980 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f10857) (G.c cu.c3) (G.c f10956) (G.d f940) f925
        have f10982 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f10857) f1292 (G.c f10956) f1221 f925
        have f10983 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f10857) f1421 (G.c f10956) f1411 f925
        have f10984 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f10857) f1463 (G.c f10956) f1462 f925
        have f11076 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f10865) (G.d rud.u2) (G.c f10963) (G.d f1368) (G.c f270)
        have f11077 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f10963) f1760 (G.c f10865) (G.c f1775) (G.c f270)
        have f11078 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f10963) f1761 (G.c f10865) (G.c f1793) (G.c f270)
        have f11086 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f11077) (G.d f10868) (G.c f11076) (G.d f10865)
        have f11087 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f11078) (G.d f10871) (G.c f11076) (G.d f10865)
        have f11100 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f10964) f1825 (G.c f10868) f1841 (G.c f88)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1368, (G.d f1464), f1476, f940, g1879, (G.d f1760), (G.d f1761), (G.c f1221), f10865, (G.d f1825), (G.c f1411), f10868, (G.c f1462), f10871, f10857, (G.c f1621), (G.c f1631), (G.c f1550), (G.d f11076), (G.c f1726), (G.c f1721), (G.c f11086), (G.c f1730), (G.c f11087), (G.d f10980), (G.c f1824), (G.c f1815), f11077, (G.c f1826), f11078, (G.d f10982), (G.c f1840), f11100, (G.d f10983), (G.d f10984)⟩
    have g1891 : G.Pos a (G.R (G.R y)) (G.R d) := by
      rcases G.gp ma (G.memR md) (G.memR (G.memR my)) (Dis.n01 disad) (Dis.n02 disay) (Dis.n12 disdy) with h | h
      · exfalso
        have f10281 : G.Pos (G.R a) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm h
        have f10282 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f204) (G.c f1878) (G.d f172) h (G.c f919)
        have f10289 : G.Pos a (G.R d) y := G.gpq (G.d f204) (G.d f1853) h1876 h f10282
        have f10291 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f910) (G.c f1293) (G.c f1878) (G.c f919)
        have f10299 : G.Pos a (G.R (G.R y)) (G.R (G.R d)) := G.gpq h (G.d f1330) f1344 (G.c f1878) (G.c f919)
        have f10301 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := G.gpq h (G.d f1431) (G.d f1456) (G.c f1878) (G.c f919)
        have f10303 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1471) (G.d f1457) (G.c f1878) (G.c f919)
        have f10304 : G.Pos a (G.R y) (G.R d) := G.gpn f10289 (G.d f818) h (G.d ta.t0) (G.d f1853)
        have f10305 : G.Pos (G.R d) (G.R a) (G.R (G.R y)) := G.gpm (G.d f831) (G.c f204) (G.c f1886) (G.c h) (G.d f10304)
        have f10318 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.c f1557) (G.c h1876) (G.c f1001) f10281 (G.c f1334)
        have f10319 : G.Pos (G.R a) y u := G.gpq f10281 (G.d cu.c2) f1349 (G.c h1876) (G.c f1334)
        have f10329 : G.Pos (G.R a) (G.R d) y := G.gpp (G.d f862) (G.c h1876) f204 f10281 (G.c f1334)
        have f10332 : G.Pos (G.R a) (G.R (G.R e)) y := G.gpp (G.d f1774) (G.c h1876) (G.c f1475) f10281 (G.c f1334)
        have f10335 : G.Pos (G.R a) (G.R (G.R f)) y := G.gpp (G.d f1792) (G.c h1876) (G.c f1492) f10281 (G.c f1334)
        have f10337 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f10305) f10281 (G.d f1854) (G.d f862) f10329
        have f10338 : G.Pos (G.R (G.R d)) y a := G.gpn (G.d f10299) (G.c f10281) (G.d f1334) (G.d f1867) (G.d f10337)
        have f10340 : G.Pos y u (G.R (G.R d)) := G.gpq (G.d g1879) (G.d f10281) (G.c f10338) (G.c f10319) (G.d h1876)
        have f10358 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f10305) (G.c f1001) (G.c f10282) (G.d f616) f204
        have f10452 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f10291) (G.c f10318) (G.d f1001) (G.d f1855) (G.d f10358)
        have f10528 : G.Pos a (G.R (G.R e)) y := G.gpq f10301 (G.d f10452) (G.d f1853) (G.c f1411) f10291
        have f10532 : G.Pos a (G.R (G.R f)) y := G.gpq f10303 (G.d f10452) (G.d f1853) (G.c f1462) f10291
        have f10693 : G.Pos (G.R (G.R b)) y u := G.gpp f10452 (G.d f1163) (G.c f10318) (G.d f940) (G.d f1001)
        have f10694 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f10452 (G.d f1557) (G.c f10318) f1221 (G.d f1001)
        have f10695 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f10452 (G.d f1787) (G.c f10318) f1411 (G.d f1001)
        have f10696 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f10452 f1809 (G.c f10318) f1462 (G.d f1001)
        have f10697 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c f10319) (G.c f10695) (G.c f10693) (G.d f10332) (G.d f10318)
        have f10698 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c f10319) (G.c f10696) (G.c f10693) (G.d f10335) (G.d f10318)
        have f10731 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.c f10528) f1774 (G.c f10332) (G.c f1760) (G.d f1475)
        have f10732 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f10332) f1825 (G.c f10528) (G.c f1844) (G.d f1475)
        have f10733 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f10281) (G.d f10732) (G.d f10335) (G.c f10731) (G.d f10332)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1368, (G.d f1464), f1476, f940, g1879, (G.d f1760), (G.d f1761), (G.c f1221), (G.d f10338), (G.d f1825), (G.c f1411), f10528, (G.c f1462), f10532, (G.d f10452), (G.c f1621), (G.c f1631), (G.c f1550), (G.c f10340), (G.c f1726), (G.c f1721), (G.c f10697), (G.c f1730), (G.c f10698), (G.d f10693), (G.c f1824), (G.c f1815), (G.d f10731), (G.c f1826), (G.c f10733), (G.d f10694), (G.c f1840), f10732, (G.d f10695), (G.d f10696)⟩
      · exact h
    have f1892 : G.Pos (G.R a) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl g1891
    have f1893 : G.Pos (G.R (G.R a)) (G.R y) d := G.rotP rfl rfl (G.cube d).symm f1892
    have g1894 : G.Pos a e y := by
      rcases G.gp ma me my (Dis.n00 disae) (Dis.n00 disay) (Dis.n00 disey) with h | h
      · exact h
      · exfalso
        have f9764 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1129 (G.d f172) h ce.d3
        have f9765 : G.Pos a y b := G.gpn hab.t1 h (G.d f59) h1876 ce.d3
        have f9767 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f945 f1001 h ce.d3
        have f9775 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 lde.u2 f1334 h ce.d3
        have f9777 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 (G.d f1143) f1475 h ce.d3
        have f9780 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1026) f1492 h ce.d3
        have f9784 : G.Pos y e (G.R (G.R a)) := G.gpq te.t0 (G.d f9764) ta.t2 (G.c h) ta.t0
        have f9854 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f9764) (G.d f152) (G.d f9784) (G.d f1240) (G.d f1129)
        have f9865 : G.Pos (G.R (G.R a)) y (G.R (G.R d)) := G.gpn f1887 (G.c f9764) f1330 (G.d f1852) f1878
        have f9875 : G.Pos y b (G.R (G.R d)) := G.gpp (G.c f9765) (G.c f9865) (G.c f9854) (G.d f9775) (G.d f9764)
        have f9883 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1261) (G.d f9765) (G.d f9854) (G.d f925) (G.c f1240)
        have f9884 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1435) (G.d f9765) (G.d f9854) f88 (G.c f1240)
        have f9904 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f9767) (G.c cu.c3) (G.c f9883) (G.d f940) f925
        have f9907 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f9767) f1292 (G.c f9883) f1221 f925
        have f9908 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f9767) f1421 (G.c f9883) f1411 f925
        have f9909 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f9767) f1463 (G.c f9883) f1462 f925
        have f9998 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f9775) (G.d rud.u2) (G.d f9875) (G.d f1368) (G.c f270)
        have f9999 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f9875) f1760 (G.c f9775) (G.c f1775) (G.c f270)
        have f10000 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f9875) f1761 (G.c f9775) (G.c f1793) (G.c f270)
        have f10008 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f9999) (G.d f9777) (G.c f9998) (G.d f9775)
        have f10010 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f10000) (G.d f9780) (G.c f9998) (G.d f9775)
        have f10015 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f9884) f1825 (G.c f9777) f1841 (G.c f88)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1368, (G.d f1464), f1476, f940, g1879, (G.d f1760), (G.d f1761), (G.c f1221), f9775, (G.d f1825), (G.c f1411), f9777, (G.c f1462), f9780, f9767, (G.c f1621), (G.c f1631), (G.c f1550), (G.d f9998), (G.c f1726), (G.c f1721), (G.c f10008), (G.c f1730), (G.c f10010), (G.d f9904), (G.c f1824), (G.c f1815), f9999, (G.c f1826), f10000, (G.d f9907), (G.c f1840), f10015, (G.d f9908), (G.d f9909)⟩
    have f1895 : G.Pos (G.R a) (G.R e) (G.R y) := G.rotP rfl rfl rfl g1894
    have f1896 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1895
    have g1897 : G.Pos a (G.R (G.R y)) (G.R e) := by
      rcases G.gp ma (G.memR me) (G.memR (G.memR my)) (Dis.n01 disae) (Dis.n02 disay) (Dis.n12 disey) with h | h
      · exfalso
        have f9206 : G.Pos (G.R a) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm h
        have f9207 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f205) (G.c f1878) (G.d f172) h (G.c f920)
        have f9213 : G.Pos a (G.R e) y := G.gpq (G.d f205) (G.d f1853) h1876 h f9207
        have f9215 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f910) f1009 (G.c f1878) (G.c f920)
        have f9225 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := G.gpq h (G.d f1431) f1482 (G.c f1878) (G.c f920)
        have f9227 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1471) f1483 (G.c f1878) (G.c f920)
        have f9228 : G.Pos a (G.R y) (G.R e) := G.gpn f9213 (G.d f818) h (G.d ta.t0) (G.d f1853)
        have f9229 : G.Pos (G.R e) (G.R a) (G.R (G.R y)) := G.gpm (G.d f834) (G.c f205) (G.c f1895) (G.c h) (G.d f9228)
        have f9243 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.c f1787) (G.c h1876) (G.c f1001) f9206 (G.c f1475)
        have f9244 : G.Pos (G.R a) y u := G.gpq f9206 (G.d cu.c2) (G.c f1441) (G.c h1876) (G.c f1475)
        have f9256 : G.Pos (G.R a) (G.R e) y := G.gpp (G.d f668) (G.c h1876) f205 f9206 (G.c f1475)
        have f9259 : G.Pos (G.R a) (G.R (G.R f)) y := G.gpp (G.d f1844) (G.c h1876) (G.c f1492) f9206 (G.c f1475)
        have f9261 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f9229) f9206 (G.d f1854) (G.d f668) f9256
        have f9262 : G.Pos (G.R (G.R e)) y a := G.gpn (G.d f9225) (G.c f9206) (G.d f1475) (G.d f1870) (G.d f9261)
        have f9264 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f9206) (G.c f9262) (G.c f9244) (G.d h1876)
        have f9270 : G.Pos y (G.R (G.R d)) (G.R (G.R e)) := G.gpq td.t2 (G.d f9206) te.t2 (G.c f1892) ta.t1
        have f9281 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f9229) (G.c f1001) (G.c f9207) (G.d f878) f205
        have f9349 : G.Pos a (G.R (G.R d)) y := G.gpq f1345 (G.d f9262) f9213 (G.d f1760) f1482
        have f9380 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f9215) (G.c f9243) (G.d f1001) (G.d f1855) (G.d f9281)
        have f9459 : G.Pos a (G.R (G.R f)) y := G.gpq f9227 (G.d f9380) (G.d f1853) (G.c f1462) f9215
        have f9608 : G.Pos (G.R (G.R b)) y u := G.gpp f9380 (G.d f1163) (G.c f9243) (G.d f940) (G.d f1001)
        have f9611 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f9380 (G.d f1557) (G.c f9243) f1221 (G.d f1001)
        have f9612 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f9380 (G.d f1787) (G.c f9243) f1411 (G.d f1001)
        have f9613 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f9380 f1809 (G.c f9243) f1462 (G.d f1001)
        have f9614 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c f9244) (G.c f9613) (G.c f9608) (G.d f9259) (G.d f9243)
        have f9617 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpp (G.c f1892) (G.c f9613) (G.c f9611) (G.d f9259) (G.d f9243)
        have f9621 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1349) (G.d f9608) (G.d f9244) (G.c f1550) f1163
        have f9650 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpp (G.c f9459) f1844 (G.c f9259) (G.c f1825) (G.d f1492)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1368, (G.d f1464), f1476, f940, g1879, (G.d f1760), (G.d f1761), (G.c f1221), f9349, (G.d f1825), (G.c f1411), (G.d f9262), (G.c f1462), f9459, (G.d f9380), (G.c f1621), (G.c f1631), (G.c f1550), f9621, (G.c f1726), (G.c f1721), (G.c f9264), (G.c f1730), (G.c f9614), (G.d f9608), (G.c f1824), (G.c f1815), (G.c f9270), (G.c f1826), (G.c f9617), (G.d f9611), (G.c f1840), (G.d f9650), (G.d f9612), (G.d f9613)⟩
      · exact h
    have f1898 : G.Pos (G.R a) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl g1897
    have f1899 : G.Pos (G.R (G.R a)) (G.R y) e := G.rotP rfl rfl (G.cube e).symm f1898
    have g1900 : G.Pos a f y := by
      rcases G.gp ma mf my (Dis.n00 disaf) (Dis.n00 disay) (Dis.n00 disfy) with h | h
      · exact h
      · exfalso
        have f8701 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1241 (G.d f172) h cf.d3
        have f8702 : G.Pos a y b := G.gpn hab.t1 h (G.d f60) h1876 cf.d3
        have f8704 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f946 f1001 h cf.d3
        have f8712 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 ldf.u2 f1334 h cf.d3
        have f8714 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 lef.u2 f1475 h cf.d3
        have f8716 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1468) f1492 h cf.d3
        have f8720 : G.Pos y f (G.R (G.R a)) := G.gpq tf.t0 (G.d f8701) ta.t2 (G.c h) ta.t0
        have f8790 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f8701) (G.d f153) (G.d f8720) (G.d f1240) (G.d f1241)
        have f8801 : G.Pos (G.R (G.R a)) y (G.R (G.R d)) := G.gpn f1887 (G.c f8701) f1330 (G.d f1852) f1878
        have f8802 : G.Pos (G.R (G.R a)) y (G.R (G.R e)) := G.gpn f1896 (G.c f8701) f1431 (G.d f1852) f1878
        have f8810 : G.Pos y b (G.R (G.R d)) := G.gpp (G.c f8702) (G.c f8801) (G.c f8790) (G.d f8712) (G.d f8701)
        have f8811 : G.Pos y b (G.R (G.R e)) := G.gpp (G.c f8702) (G.c f8802) (G.c f8790) (G.d f8714) (G.d f8701)
        have f8812 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1261) (G.d f8702) (G.d f8790) (G.d f925) (G.c f1240)
        have f8832 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f8704) (G.c cu.c3) (G.c f8812) (G.d f940) f925
        have f8835 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f8704) f1292 (G.c f8812) f1221 f925
        have f8836 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f8704) f1421 (G.c f8812) f1411 f925
        have f8837 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f8704) f1463 (G.c f8812) f1462 f925
        have f8918 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f8712) (G.d rud.u2) (G.d f8810) (G.d f1368) (G.c f270)
        have f8919 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f8810) f1760 (G.c f8712) (G.c f1775) (G.c f270)
        have f8920 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f8810) f1761 (G.c f8712) (G.c f1793) (G.c f270)
        have f8928 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f8919) (G.d f8714) (G.c f8918) (G.d f8712)
        have f8929 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f8920) (G.d f8716) (G.c f8918) (G.d f8712)
        have f8948 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d f8811) f1825 (G.c f8714) f1841 (G.c f88)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1368, (G.d f1464), f1476, f940, g1879, (G.d f1760), (G.d f1761), (G.c f1221), f8712, (G.d f1825), (G.c f1411), f8714, (G.c f1462), f8716, f8704, (G.c f1621), (G.c f1631), (G.c f1550), (G.d f8918), (G.c f1726), (G.c f1721), (G.c f8928), (G.c f1730), (G.c f8929), (G.d f8832), (G.c f1824), (G.c f1815), f8919, (G.c f1826), f8920, (G.d f8835), (G.c f1840), f8948, (G.d f8836), (G.d f8837)⟩
    have f1901 : G.Pos (G.R a) (G.R f) (G.R y) := G.rotP rfl rfl rfl g1900
    have f1902 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1901
    have g1903 : G.Pos a (G.R (G.R y)) (G.R f) := by
      rcases G.gp ma (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disaf) (Dis.n02 disay) (Dis.n12 disfy) with h | h
      · exfalso
        have f8110 : G.Pos (G.R a) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm h
        have f8111 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f225) (G.c f1878) (G.d f172) h (G.c f921)
        have f8116 : G.Pos a (G.R f) y := G.gpq (G.d f225) (G.d f1853) h1876 h f8111
        have f8118 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f910) f1016 (G.c f1878) (G.c f921)
        have f8130 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1471) f1485 (G.c f1878) (G.c f921)
        have f8131 : G.Pos a (G.R y) (G.R f) := G.gpn f8116 (G.d f818) h (G.d ta.t0) (G.d f1853)
        have f8132 : G.Pos (G.R f) (G.R a) (G.R (G.R y)) := G.gpm (G.d f837) (G.c f225) (G.c f1901) (G.c h) (G.d f8131)
        have f8147 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.d f1809) (G.c h1876) (G.c f1001) f8110 (G.c f1492)
        have f8148 : G.Pos (G.R a) y u := G.gpq f8110 (G.d cu.c2) (G.c f1486) (G.c h1876) (G.c f1492)
        have f8162 : G.Pos (G.R a) (G.R f) y := G.gpp (G.d f708) (G.c h1876) f225 f8110 (G.c f1492)
        have f8164 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f8132) f8110 (G.d f1854) (G.d f708) f8162
        have f8165 : G.Pos (G.R (G.R f)) y a := G.gpn (G.d f8130) (G.c f8110) (G.d f1492) (G.d f1873) (G.d f8164)
        have f8167 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f8110) (G.c f8165) (G.c f8148) (G.d h1876)
        have f8174 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpq td.t2 (G.d f8110) tf.t2 (G.c f1892) ta.t1
        have f8175 : G.Pos y (G.R (G.R e)) (G.R (G.R f)) := G.gpq te.t2 (G.d f8110) tf.t2 (G.c f1898) ta.t1
        have f8183 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f8132) (G.c f1001) (G.c f8111) f914 f225
        have f8252 : G.Pos a (G.R (G.R d)) y := G.gpq f1346 (G.d f8165) f8116 (G.d f1761) f1485
        have f8255 : G.Pos a (G.R (G.R e)) y := G.gpq f1484 (G.d f8165) f8116 (G.d f1825) f1485
        have f8288 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f8118) (G.c f8147) (G.d f1001) (G.d f1855) (G.d f8183)
        have f8525 : G.Pos (G.R (G.R b)) y u := G.gpp f8288 (G.d f1163) (G.c f8147) (G.d f940) (G.d f1001)
        have f8528 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f8288 (G.d f1557) (G.c f8147) f1221 (G.d f1001)
        have f8529 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f8288 (G.d f1787) (G.c f8147) f1411 (G.d f1001)
        have f8530 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f8288 f1809 (G.c f8147) f1462 (G.d f1001)
        have f8534 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1349) (G.d f8525) (G.d f8148) (G.c f1550) f1163
        have f8535 : G.Pos u (G.R (G.R e)) y := G.gpq f1441 (G.d f8525) (G.d f8148) (G.c f1721) f1163
        have f8585 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.c f1824) (G.c f8252) f1760 (G.c f8174) f1761
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1368, (G.d f1464), f1476, f940, g1879, (G.d f1760), (G.d f1761), (G.c f1221), f8252, (G.d f1825), (G.c f1411), f8255, (G.c f1462), (G.d f8165), (G.d f8288), (G.c f1621), (G.c f1631), (G.c f1550), f8534, (G.c f1726), (G.c f1721), f8535, (G.c f1730), (G.c f8167), (G.d f8525), (G.c f1824), (G.c f1815), f8585, (G.c f1826), (G.c f8174), (G.d f8528), (G.c f1840), (G.c f8175), (G.d f8529), (G.d f8530)⟩
      · exact h
    have f1904 : G.Pos (G.R a) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl g1903
    have f1905 : G.Pos (G.R (G.R a)) (G.R y) f := G.rotP rfl rfl (G.cube f).symm f1904
    have g1906 : G.Pos b y u := by
      rcases G.gp mb mu my (Dis.n00 disbu) (Dis.n00 disby) (Dis.n00 disuy) with h | h
      · exfalso
        have f7644 : G.Pos u (G.R a) y := G.gpn (G.c h) (G.c cu.c2) (G.c g1879) (G.c f66) (G.d cu.c1)
        have f7647 : G.Pos u (G.R (G.R b)) y := G.gpn (G.c h) (G.c f940) (G.c g1879) (G.d cu.c3) (G.d cu.c1)
        have f7655 : G.Pos u (G.R (G.R d)) y := G.gpn (G.c h) (G.c f1368) (G.c g1879) rud.u2 (G.d cu.c1)
        have f7657 : G.Pos u (G.R (G.R e)) y := G.gpn (G.c h) f1464 (G.c g1879) rue.u2 (G.d cu.c1)
        have f7659 : G.Pos u (G.R (G.R f)) y := G.gpn (G.c h) (G.c f1476) (G.c g1879) ruf.u2 (G.d cu.c1)
        have f7664 : G.Pos y b (G.R (G.R b)) := G.gpq tb.t0 (G.d f7647) tb.t2 (G.d h) tu.t0
        have f7672 : G.Pos y b (G.R (G.R d)) := G.gpq tb.t0 (G.d f7655) td.t2 (G.d h) tu.t0
        have f7674 : G.Pos y b (G.R (G.R e)) := G.gpq tb.t0 (G.d f7657) te.t2 (G.d h) tu.t0
        have f7720 : G.Pos y a (G.R (G.R d)) := G.gpp (G.d g1879) (G.c f1892) (G.d h1876) (G.d f7655) (G.d f7644)
        have f7721 : G.Pos y a (G.R (G.R e)) := G.gpp (G.d g1879) (G.c f1898) (G.d h1876) (G.d f7657) (G.d f7644)
        have f7722 : G.Pos y a (G.R (G.R f)) := G.gpp (G.d g1879) (G.c f1904) (G.d h1876) (G.d f7659) (G.d f7644)
        have f7739 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f7647) f1292 (G.d f7664) f1550 (G.c cu.c3)
        have f7740 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f7647) f1421 (G.d f7664) f1721 (G.c cu.c3)
        have f7741 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f7647) f1463 (G.d f7664) f1730 (G.c cu.c3)
        have f7742 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f7647) tb.t2 (G.d g1879) tu.t0
        have f7783 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f7672) (G.d f1621) (G.c f7655) (G.c f1775) (G.d rud.u2)
        have f7784 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f7672) (G.d f1631) (G.c f7655) (G.c f1793) (G.d rud.u2)
        have f7813 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d f7674) (G.d f1726) (G.c f7657) f1841 (G.d rue.u2)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1368, (G.d f1464), f1476, f940, g1879, (G.d f1760), (G.d f1761), (G.c f1221), (G.c f7720), (G.d f1825), (G.c f1411), (G.c f7721), (G.c f1462), (G.c f7722), (G.c f7742), (G.c f1621), (G.c f1631), (G.c f1550), f7655, (G.c f1726), (G.c f1721), f7657, (G.c f1730), f7659, f7647, (G.c f1824), (G.c f1815), f7783, (G.c f1826), f7784, (G.d f7739), (G.c f1840), f7813, (G.d f7740), (G.d f7741)⟩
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
        have f7183 : G.Pos b (G.R a) y := G.gpp (G.d f67) (G.d f1913) (G.c hab.t1) h (G.c cv.c1)
        have f7186 : G.Pos b (G.R (G.R b)) y := G.gpp cv.c3 (G.d f1913) (G.d f925) h (G.c cv.c1)
        have f7198 : G.Pos b (G.R (G.R e)) y := G.gpp (G.c rve.u2) (G.d f1913) f88 h (G.c cv.c1)
        have f7201 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c rvf.u2) (G.d f1913) f90 h (G.c cv.c1)
        have f7206 : G.Pos v (G.R (G.R b)) y := G.gpn (G.c h) (G.c f942) (G.c g1882) (G.d cv.c3) (G.d cv.c1)
        have f7259 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f66 (G.c f7183) (G.d cu.c2) (G.d hab.t1)
        have f7266 : G.Pos y a (G.R (G.R e)) := G.gpp f1913 (G.c f1898) (G.d h1876) (G.d f7198) (G.d f7183)
        have f7267 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f7201) (G.d f7183)
        have f7268 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c g1906) (G.c f1898) (G.c f7259) (G.d f7198) (G.d f7183)
        have f7269 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f7259) (G.d f7201) (G.d f7183)
        have f7286 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f7206) f1421 (G.c f7186) f1834 (G.c cv.c3)
        have f7287 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f7206) f1463 (G.c f7186) f1836 (G.c cv.c3)
        have f7288 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f7186) tb.t2 f1913 tb.t0
        have f7289 : G.Pos y u (G.R (G.R b)) := G.gpq tu.t0 (G.d f7186) tb.t2 (G.c g1906) tb.t0
        have f7349 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.d f7266) f1775 (G.c f7198) (G.c f1760) (G.c f88)
        have f7350 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f7198) f1825 (G.d f7266) f1841 (G.c f88)
        have f7371 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp (G.d f7267) f1793 (G.c f7201) (G.c f1761) (G.c f90)
        have f7408 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.d f7288) f1744 (G.c f7206) f1221 (G.d f942)
        have f7599 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1349) (G.c f7289) (G.d f7259) (G.c f1550) f1163
        have f7600 : G.Pos y a (G.R (G.R d)) := G.gpp (G.d g1879) (G.c f1892) (G.d h1876) (G.d f7599) (G.c f7259)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1368, (G.d f1464), f1476, f940, g1879, (G.d f1760), (G.d f1761), (G.c f1221), (G.c f7600), (G.d f1825), (G.c f1411), (G.c f7266), (G.c f1462), (G.c f7267), (G.c f7288), (G.c f1621), (G.c f1631), (G.c f1550), f7599, (G.c f1726), (G.c f1721), (G.c f7268), (G.c f1730), (G.c f7269), (G.c f7289), (G.c f1824), (G.c f1815), (G.d f7349), (G.c f1826), (G.d f7371), (G.d f7408), (G.c f1840), f7350, (G.d f7286), (G.d f7287)⟩
      · exact h
    have f1928 : G.Pos (G.R b) (G.R y) (G.R v) := G.rotP rfl rfl rfl g1927
    have f1929 : G.Pos b y (G.R (G.R d)) := G.gpp g1927 f270 (G.d f1913) (G.c f1745) (G.c cv.c1)
    have f1932 : G.Pos v e y := G.gpm (G.d g1927) (G.d lve.u0) rve.u0 (G.c g1882) (G.d cv.c1)
    have f1933 : G.Pos v f y := G.gpm (G.d g1927) (G.d lvf.u0) rvf.u0 (G.c g1882) (G.d cv.c1)
    have f1934 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl f1928
    have f1935 : G.Pos (G.R b) (G.R y) d := G.gpp f1928 (G.c f63) (G.d f1920) (G.c rdv.v1) (G.c f97)
    have f1944 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R d) := G.gpp f1934 (G.d f618) (G.d f1926) (G.c f503) f931
    have f1955 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f651 (G.d g1891) (G.d f1944) f1456 (G.d f1293)
    have g1957 : G.Pos b y w := by
      rcases G.gp mb mw my (Dis.n00 disbw) (Dis.n00 disby) (Dis.n00 diswy) with h | h
      · exfalso
        have f6719 : G.Pos b (G.R a) y := G.gpp (G.d f68) (G.d f1913) (G.c hab.t1) h (G.c cw.c1)
        have f6722 : G.Pos b (G.R (G.R b)) y := G.gpp cw.c3 (G.d f1913) (G.d f925) h (G.c cw.c1)
        have f6733 : G.Pos b (G.R (G.R e)) y := G.gpp (G.c rwe.u2) (G.d f1913) f88 h (G.c cw.c1)
        have f6736 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c rwf.u2) (G.d f1913) f90 h (G.c cw.c1)
        have f6741 : G.Pos w (G.R (G.R b)) y := G.gpn (G.c h) (G.c f943) (G.c g1888) (G.d cw.c3) (G.d cw.c1)
        have f6793 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f66 (G.c f6719) (G.d cu.c2) (G.d hab.t1)
        have f6802 : G.Pos y a (G.R (G.R e)) := G.gpp f1913 (G.c f1898) (G.d h1876) (G.d f6733) (G.d f6719)
        have f6803 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f6736) (G.d f6719)
        have f6804 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c g1906) (G.c f1898) (G.c f6793) (G.d f6733) (G.d f6719)
        have f6805 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f6793) (G.d f6736) (G.d f6719)
        have f6809 : G.Pos y (G.R (G.R d)) (G.R (G.R e)) := G.gpp (G.c f1929) (G.c f1898) (G.c f1892) (G.d f6733) (G.d f6719)
        have f6810 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpp (G.c f1929) (G.c f1904) (G.c f1892) (G.d f6736) (G.d f6719)
        have f6827 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f6741) f1421 (G.c f6722) f1837 (G.c cw.c3)
        have f6828 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6741) f1463 (G.c f6722) f1839 (G.c cw.c3)
        have f6829 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f6722) tb.t2 f1913 tb.t0
        have f6830 : G.Pos y u (G.R (G.R b)) := G.gpq tu.t0 (G.d f6722) tb.t2 (G.c g1906) tb.t0
        have f6832 : G.Pos y (G.R (G.R d)) (G.R (G.R b)) := G.gpq td.t2 (G.d f6722) tb.t2 (G.c f1929) tb.t0
        have f6896 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f6733) f1825 (G.d f6802) f1841 (G.c f88)
        have f7138 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1349) (G.c f6830) (G.d f6793) (G.c f1550) f1163
        have f7139 : G.Pos y a (G.R (G.R d)) := G.gpp (G.d g1879) (G.c f1892) (G.d h1876) (G.d f7138) (G.c f6793)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1368, (G.d f1464), f1476, f940, g1879, (G.d f1760), (G.d f1761), (G.c f1221), (G.c f7139), (G.d f1825), (G.c f1411), (G.c f6802), (G.c f1462), (G.c f6803), (G.c f6829), (G.c f1621), (G.c f1631), (G.c f1550), f7138, (G.c f1726), (G.c f1721), (G.c f6804), (G.c f1730), (G.c f6805), (G.c f6830), (G.c f1824), (G.c f1815), (G.c f6809), (G.c f1826), (G.c f6810), (G.c f6832), (G.c f1840), f6896, (G.d f6827), (G.d f6828)⟩
      · exact h
    have f1960 : G.Pos w f y := G.gpm (G.d g1957) (G.d lwf.u0) rwf.u0 (G.c g1888) (G.d cw.c1)
    have g1966 : G.Pos b (G.R d) (G.R y) := by
      rcases G.gp mb (G.memR md) (G.memR my) (Dis.n01 disbd) (Dis.n01 disby) (Dis.n11 disdy) with h | h
      · exact h
      · exfalso
        have f6152 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl h
        have f6153 : G.Pos (G.R d) a (G.R y) := G.gpp (G.c f94) (G.c f1886) (G.c f204) (G.d h) (G.d f130)
        have f6157 : G.Pos (G.R d) b (G.R (G.R y)) := G.gpq (G.c f94) (G.d f831) (G.d g1891) (G.d h) f6153
        have f6171 : G.Pos (G.R d) y b := G.gpn f6157 (G.d td.t1) (G.d h) (G.d f1869) (G.d f831)
        have f6180 : G.Pos (G.R (G.R b)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f6152
        have f6181 : G.Pos (G.R (G.R d)) a (G.R (G.R y)) := G.gpp (G.d f1335) (G.c f1887) (G.c f1330) (G.d f6152) (G.d f923)
        have f6183 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R b)) := G.gpm f1553 f6181 (G.d f6152) (G.d f1221) (G.d f1335)
        have f6184 : G.Pos (G.R (G.R d)) u (G.R (G.R y)) := G.gpq (G.d f1368) (G.d f6152) f6181 (G.c f1425) (G.d f1335)
        have f6194 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R e)) := G.gpm (G.c f1776) f6181 (G.d f6152) f1760 (G.d f1335)
        have f6196 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R f)) := G.gpm (G.c f1794) f6181 (G.d f6152) f1761 (G.d f1335)
        have f6201 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R b) := G.gpq f1855 (G.c f6152) f1857 (G.c f6183) f1867
        have f6286 : G.Pos (G.R d) y (G.R (G.R b)) := G.gpn (G.d f1944) f6171 f1255 (G.d f1869) f6157
        have f6290 : G.Pos (G.R d) y (G.R (G.R e)) := G.gpn f1955 f6171 f1256 (G.d f1869) f6157
        have f6439 : G.Pos (G.R (G.R b)) y a := G.gpn f1293 f6180 (G.d f944) (G.d f6286) (G.c f541)
        have f6440 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f6439 (G.d f1562) f6180 f1221 (G.d f944)
        have f6442 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f6439 f1762 f6180 f1411 (G.d f944)
        have f6444 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f6439 f1763 f6180 f1462 (G.d f944)
        have f6448 : G.Pos (G.R (G.R b)) y u := G.gpn f1294 f6180 (G.d f1171) (G.d f6286) (G.c f541)
        have f6471 : G.Pos (G.R (G.R d)) y a := G.gpm (G.d f1221) (G.d f1867) (G.d f6440) f6181 f6183
        have f6473 : G.Pos (G.R (G.R y)) (G.R (G.R b)) a := G.gpq f1926 (G.d f6181) (G.d f1878) (G.c f6183) (G.d f1887)
        have f6476 : G.Pos (G.R (G.R y)) (G.R (G.R e)) a := G.gpq (G.d f1896) (G.d f6181) (G.d f1878) (G.c f6194) (G.d f1887)
        have f6477 : G.Pos (G.R (G.R y)) (G.R (G.R f)) a := G.gpq (G.d f1902) (G.d f6181) (G.d f1878) (G.c f6196) (G.d f1887)
        have f6491 : G.Pos (G.R (G.R b)) u (G.R (G.R y)) := G.gpq (G.d f940) (G.d f6183) (G.c f6473) f1550 f1221
        have f6492 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R y)) := G.gpq (G.d f1557) (G.c f6201) (G.d f6183) (G.c f843) (G.d f1553)
        have f6494 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f1815 f6492 (G.d f6183) (G.d f1787) (G.d f1557)
        have f6496 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f1826 f6492 (G.d f6183) f1809 (G.d f1557)
        have f6502 : G.Pos (G.R (G.R d)) y u := G.gpm (G.d f1550) (G.d f1867) (G.d f6440) f6184 f6183
        have f6505 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpq f6194 (G.d f6440) (G.d f1867) (G.c f1815) f6183
        have f6506 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpq f6196 (G.d f6440) (G.d f1867) (G.c f1826) f6183
        have f6509 : G.Pos (G.R (G.R y)) (G.R (G.R e)) u := G.gpq (G.d f6494) (G.d f6184) (G.d f6491) (G.c f6194) (G.c f6183)
        have f6510 : G.Pos (G.R (G.R y)) (G.R (G.R f)) u := G.gpq (G.d f6496) (G.d f6184) (G.d f6491) (G.c f6196) (G.c f6183)
        have f6572 : G.Pos (G.R (G.R e)) y a := G.gpn (G.c f6476) (G.c f6505) (G.c f1760) (G.d f1870) (G.d f6194)
        have f6575 : G.Pos (G.R (G.R e)) y u := G.gpn (G.c f6509) (G.c f6505) f1621 (G.d f1870) (G.d f6194)
        have f6578 : G.Pos (G.R (G.R f)) y a := G.gpn (G.c f6477) (G.c f6506) (G.c f1761) (G.d f1873) (G.d f6196)
        have f6580 : G.Pos (G.R (G.R f)) y u := G.gpn (G.c f6510) (G.c f6506) f1631 (G.d f1873) (G.d f6196)
        have f6694 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpq (G.d f674) (G.d f6442) (G.d f6290) (G.c f1840) (G.d f651)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1368, (G.d f1464), f1476, f940, g1879, (G.d f1760), (G.d f1761), (G.c f1221), (G.d f6471), (G.d f1825), (G.c f1411), (G.d f6572), (G.c f1462), (G.d f6578), (G.d f6439), (G.c f1621), (G.c f1631), (G.c f1550), (G.d f6502), (G.c f1726), (G.c f1721), (G.d f6575), (G.c f1730), (G.d f6580), (G.d f6448), (G.c f1824), (G.c f1815), f6505, (G.c f1826), f6506, (G.d f6440), (G.c f1840), f6694, (G.d f6442), (G.d f6444)⟩
    have f1967 : G.Pos (G.R b) (G.R (G.R d)) (G.R (G.R y)) := G.rotP rfl rfl rfl g1966
    have f1970 : G.Pos (G.R (G.R b)) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm f1967
    have g1984 : G.Pos b y (G.R (G.R e)) := by
      rcases G.gp mb (G.memR (G.memR me)) my (Dis.n02 disbe) (Dis.n00 disby) (Dis.n20 disey) with h | h
      · exfalso
        have f5665 : G.Pos b (G.R a) y := G.gpp f132 (G.d f1913) (G.c hab.t1) h f88
        have f5666 : G.Pos b (G.R (G.R a)) y := G.gpp (G.d f1435) (G.d f1913) (G.c f1240) h f88
        have f5668 : G.Pos b (G.R (G.R b)) y := G.gpp (G.d f1421) (G.d f1913) (G.d f925) h f88
        have f5675 : G.Pos b d y := G.gpp rde.u2 (G.d f1913) (G.c f58) h f88
        have f5681 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c f1841) (G.d f1913) f90 h f88
        have f5685 : G.Pos (G.R (G.R e)) y a := G.gpn (G.d f1475) (G.c h) (G.c f88) (G.d f1898) (G.d f132)
        have f5686 : G.Pos (G.R (G.R e)) (G.R (G.R b)) y := G.gpn (G.c h) (G.d f1411) f5685 (G.c f1421) (G.c f88)
        have f5687 : G.Pos (G.R (G.R e)) y u := G.gpp f5685 (G.d rue.u2) (G.c h) (G.c f1464) (G.c f88)
        have f5690 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp f5685 f1775 (G.c h) (G.c f1760) (G.c f88)
        have f5691 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c h) f1825 f5685 f1841 (G.c f88)
        have f5692 : G.Pos (G.R (G.R e)) (G.R (G.R a)) y := G.gpm (G.d f1898) (G.c f1435) (G.c f1432) (G.c h) (G.d f132)
        have f5744 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f66 (G.c f5665) (G.d cu.c2) (G.d hab.t1)
        have f5747 : G.Pos (G.R a) y d := G.gpp (G.c h1876) (G.c cd.d1) (G.c f5665) (G.d cd.d3) (G.d hab.t1)
        have f5755 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f5681) (G.d f5665)
        have f5756 : G.Pos y (G.R (G.R b)) (G.R a) := G.gpq (G.d f5668) (G.c f5747) (G.d f5665) (G.d f1970) (G.d f5675)
        have f5757 : G.Pos y (G.R (G.R d)) (G.R (G.R b)) := G.gpp (G.c f1929) f5756 (G.c f1892) (G.d f5668) (G.d f5665)
        have f5758 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f5744) (G.d f5681) (G.d f5665)
        have f5763 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpp (G.c f1929) (G.c f1904) (G.c f1892) (G.d f5681) (G.d f5665)
        have f5764 : G.Pos (G.R (G.R a)) y a := G.gpp (G.c f5692) (G.d f1240) (G.c f5666) f1431 f1435
        have f5765 : G.Pos (G.R (G.R a)) b (G.R (G.R y)) := G.gpm f1878 (G.c f5666) (G.d f1240) (G.d f1852) f5764
        have f5766 : G.Pos (G.R (G.R a)) y (G.R (G.R b)) := G.gpn (G.c f1926) (G.c f5666) f1261 (G.d f1852) f5765
        have f5767 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f5692) (G.c f1267) (G.c f5666) f1434 f1435
        have f5782 : G.Pos y a (G.R (G.R b)) := G.gpp f1913 (G.c f5766) (G.c f5764) (G.d f5668) (G.d f5666)
        have f5786 : G.Pos y u (G.R (G.R b)) := G.gpp (G.c g1906) (G.c f5766) (G.c f5767) (G.d f5668) (G.d f5666)
        have f5818 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.d f5782) f1463 (G.c f5668) f1462 f925
        have f5947 : G.Pos a (G.R (G.R d)) y := G.gpq f1334 (G.d f5685) h1876 (G.d f1760) f1475
        have f5951 : G.Pos u (G.R (G.R d)) y := G.gpp (G.c f1621) (G.c g1879) (G.c f1368) (G.d f5687) f1464
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1368, (G.d f1464), f1476, f940, g1879, (G.d f1760), (G.d f1761), (G.c f1221), f5947, (G.d f1825), (G.c f1411), (G.d f5685), (G.c f1462), (G.c f5755), (G.c f5782), (G.c f1621), (G.c f1631), (G.c f1550), f5951, (G.c f1726), (G.c f1721), (G.d f5687), (G.c f1730), (G.c f5758), (G.c f5786), (G.c f1824), (G.c f1815), (G.d f5690), (G.c f1826), (G.c f5763), (G.c f5757), (G.c f1840), f5691, f5686, (G.d f5818)⟩
      · exact h
    have g1990 : G.Pos b f (G.R y) := by
      rcases G.gp mb mf (G.memR my) (Dis.n00 disbf) (Dis.n01 disby) (Dis.n01 disfy) with h | h
      · exact h
      · exfalso
        have f5221 : G.Pos (G.R b) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl h
        have f5222 : G.Pos b a (G.R y) := G.gpm g1966 f60 f94 h (G.d f680)
        have f5225 : G.Pos b (G.R y) (G.R a) := G.gpn f130 h cf.d1 g1966 (G.d f680)
        have f5226 : G.Pos b (G.R (G.R a)) (G.R y) := G.gpm g1966 f153 (G.d f267) h (G.d f680)
        have f5227 : G.Pos b (G.R (G.R d)) (G.R y) := G.gpm f5226 (G.d f1418) (G.d f1352) h f153
        have f5228 : G.Pos b (G.R (G.R e)) (G.R y) := G.gpm f5226 f1219 (G.d f1435) h f153
        have f5231 : G.Pos b u (G.R y) := G.gpm g1966 (G.c ruf.u0) (G.c rud.u1) h (G.d f680)
        have f5232 : G.Pos b (G.R y) (G.R u) := G.gpn rud.v1 h ruf.v0 g1966 (G.d f680)
        have f5241 : G.Pos f a (G.R y) := G.gpq (G.c f1241) (G.d h) (G.d f1905) (G.c f60) (G.c f153)
        have f5258 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f5221
        have f5301 : G.Pos (G.R y) (G.R a) a := G.gpp (G.c f5225) (G.c ta.t0) (G.c ta.t1) (G.d f5222) (G.c tb.t0)
        have f5302 : G.Pos (G.R y) (G.R u) a := G.gpp (G.c f5232) (G.c ta.t0) (G.c tu.t1) (G.d f5222) (G.c tb.t0)
        have f5329 : G.Pos (G.R a) u (G.R y) := G.gpq (G.d cu.c2) (G.d f5225) (G.c f5301) f66 (G.d hab.t1)
        have f5337 : G.Pos (G.R a) (G.R (G.R d)) (G.R y) := G.gpq (G.d f1332) (G.d f5225) f1877 (G.c f271) f83
        have f5338 : G.Pos (G.R a) (G.R (G.R e)) (G.R y) := G.gpq (G.d f1432) (G.d f5225) f1877 (G.c f132) f83
        have f5348 : G.Pos (G.R y) (G.R u) u := G.gpq (G.d f1880) (G.d f5231) (G.d f5329) (G.c f5232) (G.c f5225)
        have f5357 : G.Pos (G.R y) (G.R u) (G.R (G.R d)) := G.gpq (G.d f1880) (G.d f5227) (G.d f5337) (G.c f5232) (G.c f5225)
        have f5358 : G.Pos (G.R y) (G.R u) (G.R (G.R e)) := G.gpq (G.d f1880) (G.d f5228) (G.d f5338) (G.c f5232) (G.c f5225)
        have f5389 : G.Pos (G.R (G.R d)) (G.R u) y := G.gpm (G.d f1929) (G.d f5357) (G.d rud.v2) (G.d td.t2) (G.c f5227)
        have f5392 : G.Pos (G.R (G.R e)) (G.R u) y := G.gpm (G.d g1984) (G.d f5358) (G.d rue.v2) (G.d te.t2) (G.c f5228)
        have f5399 : G.Pos u (G.R u) y := G.gpm (G.d g1906) (G.d f5348) (G.d f137) (G.d tu.t0) (G.c f5231)
        have f5421 : G.Pos a (G.R u) y := G.gpm g1900 (G.d f5302) luf.u1 (G.d ta.t0) (G.c f5241)
        have f5424 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f944) f5258 f1462 f1970 f1763
        have f5425 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f5424 f1826 f5258 f1221 f1462
        have f5426 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f5424 f1840 f5258 f1411 f1462
        have f5434 : G.Pos (G.R (G.R b)) y u := G.gpn (G.d f1171) f5258 f1730 f1970 f1763
        have f5443 : G.Pos (G.R (G.R f)) y a := G.gpm (G.d f1462) (G.d f1904) (G.d f5258) (G.d f1492) (G.c f1809)
        have f5444 : G.Pos (G.R (G.R f)) y u := G.gpq (G.d f5258) (G.d f1476) (G.d f1730) f5443 (G.d f1462)
        have f5447 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpq (G.d f5258) (G.c f1761) (G.d f1826) f5443 (G.d f1462)
        have f5448 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpq (G.d f5258) (G.c f1825) (G.d f1840) f5443 (G.d f1462)
        have f5578 : G.Pos (G.R (G.R d)) y a := G.gpm (G.d f1221) f5389 (G.d f5425) (G.d f1336) f1559
        have f5585 : G.Pos (G.R (G.R d)) y u := G.gpm (G.d f1550) f5389 (G.d f5425) (G.d f1429) f1559
        have f5588 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpq (G.c f1777) (G.d f5425) f5389 (G.c f1815) f1559
        have f5589 : G.Pos y a (G.R (G.R e)) := G.gpp (G.c f5578) (G.d f5392) (G.d f5421) (G.d f5588) (G.d f5389)
        have f5590 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c f5585) (G.d f5392) (G.d f5399) (G.d f5588) (G.d f5389)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1368, (G.d f1464), f1476, f940, g1879, (G.d f1760), (G.d f1761), (G.c f1221), (G.d f5578), (G.d f1825), (G.c f1411), (G.c f5589), (G.c f1462), (G.d f5443), (G.d f5424), (G.c f1621), (G.c f1631), (G.c f1550), (G.d f5585), (G.c f1726), (G.c f1721), (G.c f5590), (G.c f1730), (G.d f5444), (G.d f5434), (G.c f1824), (G.c f1815), f5588, (G.c f1826), (G.d f5447), (G.d f5425), (G.c f1840), (G.d f5448), (G.d f5426), (G.d f5258)⟩
    have f1991 : G.Pos (G.R b) (G.R f) (G.R (G.R y)) := G.rotP rfl rfl rfl g1990
    have f1992 : G.Pos b (G.R b) (G.R y) := G.gpq cf.d2 g1966 g1990 (G.d f895) (G.d f680)
    have f1996 : G.Pos (G.R y) b (G.R (G.R a)) := G.gpp (G.d g1990) (G.c ta.t2) (G.c tb.t0) (G.c f1905) (G.c tf.t0)
    have f1997 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm f1991
    have f2002 : G.Pos (G.R (G.R y)) (G.R b) a := G.gpq f1857 (G.c g1903) f1853 (G.d f1991) f1875
    have f2003 : G.Pos (G.R (G.R b)) b y := G.gpq f1463 f1970 f1997 (G.d f949) f1763
    have f2007 : G.Pos y (G.R (G.R b)) (G.R a) := G.gpq tb.t2 (G.c f1904) ta.t1 (G.d f1997) tf.t2
    have g2008 : G.Pos b (G.R (G.R y)) f := by
      rcases G.gp mb mf (G.memR (G.memR my)) (Dis.n00 disbf) (Dis.n02 disby) (Dis.n02 disfy) with h | h
      · exfalso
        have f4745 : G.Pos b y f := G.gpn h (G.d tb.t0) g1990 (G.d f1856) (G.d f821)
        have f4746 : G.Pos f a (G.R (G.R y)) := G.gpn (G.d f1874) (G.c f60) (G.c h) (G.c g1900) (G.d f4745)
        have f4751 : G.Pos f u (G.R (G.R y)) := G.gpn (G.d f1874) (G.d ruf.u0) (G.c h) (G.c f1912) (G.d f4745)
        have f4752 : G.Pos f v (G.R (G.R y)) := G.gpn (G.d f1874) (G.d rvf.u0) (G.c h) (G.c f1933) (G.d f4745)
        have f4753 : G.Pos f w (G.R (G.R y)) := G.gpn (G.d f1874) (G.d rwf.u0) (G.c h) (G.c f1960) (G.d f4745)
        have f4760 : G.Pos (G.R (G.R y)) b a := G.gpq f1856 (G.d f4746) f1853 (G.d h) f1874
        have f4762 : G.Pos (G.R (G.R y)) b u := G.gpq f1856 (G.d f4751) f1859 (G.d h) f1874
        have f4763 : G.Pos (G.R (G.R y)) b v := G.gpq f1856 (G.d f4752) f1862 (G.d h) f1874
        have f4764 : G.Pos (G.R (G.R y)) b w := G.gpq f1856 (G.d f4753) f1865 (G.d h) f1874
        have f4868 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f4746) (G.d f172) (G.c f1878) cf.d3 f1241
        have f4869 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f4746) cu.c2 f4868 luf.u0 cf.d3
        have f4870 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f4746) cv.c2 f4868 lvf.u0 cf.d3
        have f4871 : G.Pos a (G.R (G.R y)) w := G.gpp (G.c f4746) cw.c2 f4868 lwf.u0 cf.d3
        have f4890 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f4869) buvf.u0 (G.d luv.u0) (G.c f4751) (G.d luf.u0)
        have f4891 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f4869) buwf.u0 (G.d luw.u0) (G.c f4751) (G.d luf.u0)
        have f4894 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f4870) bvwf.u0 (G.d lvw.u0) (G.c f4752) (G.d lvf.u0)
        exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
          ⟨(G.d f4760), (G.c f4746), f4871, f4870, f4869, (G.d f60), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d h), f4764, f4763, f4762, (G.d f4753), (G.d f4752), (G.d f4751), (G.c f4894), (G.c f4891), (G.c f4890), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f2009 : G.Pos (G.R b) y (G.R f) := G.rotP rfl (G.cube y).symm rfl g2008
    have f2010 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl f2009
    have g2011 : G.Pos b (G.R (G.R y)) (G.R f) := by
      rcases G.gp mb (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disbf) (Dis.n02 disby) (Dis.n12 disfy) with h | h
      · exfalso
        have f4182 : G.Pos (G.R b) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm h
        have f4183 : G.Pos b a (G.R (G.R y)) := G.gpm h f60 f89 g2008 (G.d f889)
        have f4217 : G.Pos (G.R (G.R b)) f (G.R y) := G.rotP rfl (G.cube f).symm rfl f4182
        have f4218 : G.Pos (G.R b) a y := G.gpm f4182 (G.d f1122) (G.c f1478) f2009 f1746
        have f4219 : G.Pos (G.R b) (G.R a) y := G.gpm f4182 f689 f691 f2009 f1746
        have f4220 : G.Pos (G.R b) (G.R y) (G.R (G.R f)) := G.gpn f4182 (G.d f1920) f691 (G.d tb.t1) f4219
        have f4223 : G.Pos (G.R b) u y := G.gpm f4182 (G.d f1123) (G.c f1487) f2009 f1746
        have f4234 : G.Pos (G.R b) (G.R (G.R d)) y := G.gpm f4182 (G.d f1632) (G.d f1794) f2009 f1746
        have f4237 : G.Pos (G.R b) (G.R (G.R e)) y := G.gpm f4182 (G.d f1728) (G.d f1842) f2009 f1746
        have f4239 : G.Pos (G.R (G.R f)) a y := G.gpp (G.d f1492) (G.c f4182) (G.d f1478) (G.d f1904) (G.c f691)
        have f4247 : G.Pos (G.R (G.R f)) u y := G.gpp (G.d f1486) (G.c f4182) (G.d f1487) (G.d f1904) (G.c f691)
        have f4250 : G.Pos (G.R (G.R f)) (G.R (G.R d)) y := G.gpp f1792 (G.c f4182) f1794 (G.d f1904) (G.c f691)
        have f4252 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f4183) (G.d f172) (G.c f1878) hab.t1 f1240
        have f4253 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f4183) cu.c2 f4252 cu.c1 hab.t1
        have f4256 : G.Pos a (G.R (G.R y)) d := G.gpp (G.c f4183) cd.d3 f4252 f58 hab.t1
        have f4521 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpn (G.d f946) f2010 f1462 f4217 f1827
        have f4525 : G.Pos (G.R (G.R b)) (G.R y) u := G.gpn (G.d f1278) f2010 f1730 f4217 f1827
        have f4536 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn (G.d f1565) f2010 f1826 f4217 f1827
        have f4539 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn f1817 f2010 f1840 f4217 f1827
        have f4541 : G.Pos f (G.R y) a := G.gpq (G.d f1905) (G.c f946) (G.c f1241) (G.c f4217) (G.d f1264)
        have f4547 : G.Pos f (G.R y) (G.R (G.R f)) := G.gpp (G.c f4217) f1468 f4541 (G.d f1827) (G.c f946)
        have f4554 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f928) f1001 (G.c f4218) (G.d f62)
        have f4555 : G.Pos a y (G.R (G.R d)) := G.gpq h1876 f1335 f1334 (G.c f4218) (G.d f62)
        have f4556 : G.Pos a y (G.R (G.R e)) := G.gpq h1876 f1477 f1475 (G.c f4218) (G.d f62)
        have f4557 : G.Pos a (G.R b) (G.R y) := G.gpq (G.c f4218) (G.d f4521) (G.d ta.t0) (G.c f928) f4554
        have f4560 : G.Pos y (G.R (G.R d)) u := G.gpq (G.d f4234) (G.d g1879) (G.d f4223) (G.c f4555) (G.d f4218)
        have f4561 : G.Pos y (G.R (G.R e)) u := G.gpq (G.d f4237) (G.d g1879) (G.d f4223) (G.c f4556) (G.d f4218)
        have f4571 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpm (G.d f1462) (G.d f4220) (G.d f2010) (G.d f1478) f1731
        have f4579 : G.Pos (G.R (G.R f)) (G.R y) u := G.gpm (G.d f1730) (G.d f4220) (G.d f2010) (G.d f1487) f1731
        have f4582 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpm (G.d f1826) (G.d f4220) (G.d f2010) f1794 f1731
        have f4583 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpm (G.d f1840) (G.d f4220) (G.d f2010) f1842 f1731
        have f4587 : G.Pos (G.R (G.R f)) d (G.R y) := G.gpq (G.d f1329) (G.d f4220) (G.d f4547) (G.d rdf.v2) (G.c f1092)
        have f4593 : G.Pos (G.R y) a d := G.gpp (G.c f4571) (G.c f1935) (G.d f4557) (G.d f4587) (G.c f4220)
        have f4649 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpq (G.d f1892) (G.c f1776) (G.c f1774) (G.c f4234) (G.d f495)
        have f4659 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq f4555 (G.d f4571) (G.d ta.t0) (G.d f1761) (G.c f4239)
        have f4661 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq f4556 (G.d f4571) (G.d ta.t0) (G.d f1825) (G.c f4239)
        have f4668 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq (G.d f4560) (G.d f4579) (G.d tu.t0) (G.c f1631) (G.c f4247)
        have f4670 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq (G.d f4561) (G.d f4579) (G.d tu.t0) (G.c f1726) (G.c f4247)
        have f4691 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpq f4649 (G.d f4582) (G.d td.t2) (G.c f1824) (G.c f4250)
        have f4702 : G.Pos a u (G.R y) := G.gpm (G.c f4593) f4253 lud.u0 (G.d f818) f4256
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1368, (G.d f1464), f1476, f940, f4702, (G.d f1760), (G.d f1761), (G.c f1221), f4659, (G.d f1825), (G.c f1411), f4661, (G.c f1462), (G.d f4571), (G.d f4521), (G.c f1621), (G.c f1631), (G.c f1550), f4668, (G.c f1726), (G.c f1721), f4670, (G.c f1730), (G.d f4579), (G.d f4525), (G.c f1824), (G.c f1815), f4691, (G.c f1826), (G.d f4582), (G.d f4536), (G.c f1840), (G.d f4583), (G.d f4539), (G.d f2010)⟩
      · exact h
    have f2012 : G.Pos (G.R b) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl g2011
    have f2013 : G.Pos b (G.R (G.R y)) (G.R b) := G.gpp g2008 (G.d f897) g2011 cf.d2 (G.d f889)
    have f2017 : G.Pos (G.R (G.R b)) (G.R y) f := G.rotP rfl rfl (G.cube f).symm f2012
    have f2018 : G.Pos (G.R b) y (G.R (G.R b)) := G.gpp f2009 (G.c f1731) f2012 f215 f1746
    have f2022 : G.Pos (G.R b) u (G.R (G.R y)) := G.gpq (G.d f73) (G.d f2013) (G.c f2002) (G.c f907) (G.c f14)
    have f2023 : G.Pos (G.R b) v (G.R (G.R y)) := G.gpq (G.d f74) (G.d f2013) (G.c f2002) (G.c f908) (G.c f14)
    have f2026 : G.Pos (G.R (G.R b)) (G.R y) b := G.gpp f2010 (G.d f972) f2017 f1463 f1827
    have f2030 : G.Pos (G.R (G.R b)) (G.R u) y := G.gpq (G.d f911) (G.d f2018) (G.c f2007) (G.c f845) (G.c f843)
    have f2035 : G.Pos b (G.R (G.R v)) (G.R y) := G.gpq (G.c f1243) (G.d f2026) (G.c f1996) (G.c f1299) (G.d f1261)
    have g2038 : G.Pos b (G.R (G.R f)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR mf)) (G.memR my) (Dis.n02 disbf) (Dis.n01 disby) (Dis.n21 disfy) with h | h
      · exact h
      · exfalso
        have f3632 : G.Pos b (G.R y) a := G.gpq (G.c f1996) f90 (G.c f1240) h (G.d f1522)
        have f3633 : G.Pos b (G.R y) u := G.gpp h (G.c cu.c1) f3632 (G.c ruf.u2) f90
        have f3634 : G.Pos b (G.R y) v := G.gpp h (G.c cv.c1) f3632 (G.c rvf.u2) f90
        have f3636 : G.Pos b (G.R y) (G.R (G.R d)) := G.gpp h f270 f3632 (G.d f1793) f90
        have f3637 : G.Pos b (G.R y) (G.R (G.R e)) := G.gpp h f88 f3632 (G.c f1841) f90
        have f3645 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpm (G.d f1462) (G.d h) (G.d f2010) (G.c f90) (G.c f1463)
        have f3662 : G.Pos (G.R (G.R f)) (G.R y) u := G.gpm (G.d f1730) (G.d h) (G.d f2010) (G.d ruf.u2) (G.c f1463)
        have f3665 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpm (G.d f1826) (G.d h) (G.d f2010) f1793 (G.c f1463)
        have f3666 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpm (G.d f1840) (G.d h) (G.d f2010) (G.d f1841) (G.c f1463)
        have f3708 : G.Pos a u (G.R y) := G.gpq cu.c1 (G.d f3645) (G.d f3632) f1476 (G.d f90)
        have f3711 : G.Pos a v (G.R y) := G.gpq cv.c1 (G.d f3645) (G.d f3632) (G.d f1194) (G.d f90)
        have f3713 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpq (G.d f91) (G.d f3645) (G.d f3632) (G.d f1680) (G.d f90)
        have f3719 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq (G.d f270) (G.d f3645) (G.d f3632) (G.d f1761) (G.d f90)
        have f3722 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq (G.d f88) (G.d f3645) (G.d f3632) (G.d f1825) (G.d f90)
        have f3745 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.c f3632) (G.c tb.t2) (G.c ta.t0) (G.c f2026) (G.c tb.t0)
        have f3749 : G.Pos (G.R y) u (G.R (G.R v)) := G.gpq (G.d f3708) (G.d f2035) (G.d f3713) (G.c f3633) (G.c f3632)
        have f3811 : G.Pos u v (G.R y) := G.gpm (G.d f3633) (G.d luv.u0) ruv.u0 (G.c f3708) (G.d cu.c1)
        have f3813 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq rud.u2 (G.c f3749) (G.d f3633) (G.c f1580) ruv.u2
        have f3814 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq rue.u2 (G.d f3662) (G.d f3633) (G.c f1726) ruf.u2
        have f3815 : G.Pos (G.R y) u (G.R (G.R b)) := G.gpq (G.d f3708) (G.c f2026) f3745 (G.c f3633) (G.c f3632)
        have f3816 : G.Pos (G.R y) v (G.R (G.R b)) := G.gpq (G.d f3811) (G.c f2026) f3815 (G.c f3634) (G.c f3633)
        have f3818 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d f3813) (G.c f2026) f3815 (G.c f3636) (G.c f3633)
        have f3819 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R b)) := G.gpq (G.d f3814) (G.c f2026) f3815 (G.c f3637) (G.c f3633)
        have f3821 : G.Pos v (G.R y) (G.R (G.R d)) := G.gpn (G.d f1745) (G.c f3711) (G.c ldv.u2) (G.d f3634) (G.d cv.c1)
        have f3822 : G.Pos v (G.R (G.R e)) (G.R y) := G.gpq rve.u2 (G.c f3816) (G.d f3634) (G.c f1834) (G.d cv.c3)
        have f3824 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R e)) := G.gpp (G.c f3821) (G.c f3637) (G.c f3636) (G.d f3822) (G.c f3634)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1368, (G.d f1464), f1476, f940, f3708, (G.d f1760), (G.d f1761), (G.c f1221), f3719, (G.d f1825), (G.c f1411), f3722, (G.c f1462), (G.d f3645), (G.c f3745), (G.c f1621), (G.c f1631), (G.c f1550), f3813, (G.c f1726), (G.c f1721), f3814, (G.c f1730), (G.d f3662), (G.c f3815), (G.c f1824), (G.c f1815), (G.c f3824), (G.c f1826), (G.d f3665), (G.c f3818), (G.c f1840), (G.d f3666), (G.c f3819), (G.d f2010)⟩
    have f2039 : G.Pos (G.R b) f (G.R (G.R y)) := G.rotP rfl (G.cube f).symm rfl g2038
    have g2041 : G.Pos u (G.R u) y := by
      rcases G.gp mu (G.memR mu) my (rne01 nu) (Dis.n00 disuy) (Dis.n10 disuy) with h | h
      · exact h
      · exfalso
        have f3124 : G.Pos u y (G.R b) := G.gpp h (G.c f73) (G.c g1879) (G.d f237) (G.c f220)
        have f3127 : G.Pos u y (G.R v) := G.gpp h (G.c f221) (G.c g1879) (G.d f295) (G.c f220)
        have f3140 : G.Pos (G.R u) (G.R a) y := G.gpm (G.d h) (G.c f911) (G.c f206) (G.c f2030) (G.c f1170)
        have f3141 : G.Pos (G.R u) v y := G.gpq (G.d quv.t1) f3140 (G.d h) (G.d luv.v1) (G.c f206)
        have f3145 : G.Pos (G.R u) d y := G.gpq (G.d qud.t1) f3140 (G.d h) (G.d lud.v1) (G.c f206)
        have f3147 : G.Pos (G.R u) e y := G.gpq (G.d que.t1) f3140 (G.d h) (G.d lue.v1) (G.c f206)
        have f3149 : G.Pos (G.R u) f y := G.gpq (G.d quf.t1) f3140 (G.d h) (G.d luf.v1) (G.c f206)
        have f3152 : G.Pos (G.R u) b y := G.gpm (G.d h) (G.c f948) (G.c f137) (G.c f2030) (G.c f1170)
        have f3204 : G.Pos (G.R b) (G.R a) y := G.gpm (G.d f3124) f843 (G.c f79) f2018 (G.c f1166)
        have f3205 : G.Pos (G.R b) v y := G.gpq (G.d f283) f3204 (G.d f3124) (G.c f80) (G.c f79)
        have f3206 : G.Pos (G.R b) (G.R v) y := G.gpq (G.c f352) f3204 (G.d f3124) (G.c f97) (G.c f79)
        have f3210 : G.Pos (G.R b) e y := G.gpq (G.c f193) f3204 (G.d f3124) (G.c f64) (G.c f79)
        have f3211 : G.Pos (G.R b) f y := G.gpq (G.c f216) f3204 (G.d f3124) (G.c f65) (G.c f79)
        have f3213 : G.Pos (G.R b) b y := G.gpm (G.d f3124) f844 (G.c f907) f2018 (G.c f1166)
        have f3219 : G.Pos u (G.R (G.R y)) (G.R v) := G.gpp (G.d f1859) (G.d f352) (G.c f2022) f3127 f3124
        have f3223 : G.Pos y (G.R v) b := G.gpq (G.d f3206) (G.c g1906) (G.d f3213) (G.c f3127) (G.c f3124)
        have f3234 : G.Pos y (G.R v) e := G.gpq (G.d f3206) (G.d f1911) (G.d f3210) (G.c f3127) (G.c f3124)
        have f3470 : G.Pos v y d := G.gpp (G.c f3141) (G.c ldv.u0) (G.c g1882) budv.v0 (G.c luv.u1)
        have f3471 : G.Pos v (G.R (G.R y)) (G.R u) := G.gpp (G.d f1862) (G.d f259) (G.c f2023) (G.c f3141) (G.c f3205)
        have f3472 : G.Pos y d b := G.gpq (G.d f3145) (G.c g1927) (G.d f3152) (G.c f3470) (G.d f3141)
        have f3474 : G.Pos y d e := G.gpq (G.d f3145) (G.d f1932) (G.d f3147) (G.c f3470) (G.d f3141)
        have f3475 : G.Pos y d f := G.gpq (G.d f3145) (G.d f1933) (G.d f3149) (G.c f3470) (G.d f3141)
        have f3487 : G.Pos (G.R u) d (G.R (G.R y)) := G.gpp (G.c budv.v0) (G.d f1860) f3145 (G.d f3471) f3141
        have f3490 : G.Pos e b y := G.gpn (G.c g1894) (G.d rue.v0) (G.c f3147) (G.c f59) (G.c lue.u1)
        have f3491 : G.Pos e f y := G.gpn (G.c g1894) (G.d buef.v0) (G.c f3147) (G.d lef.u0) (G.c lue.u1)
        have f3494 : G.Pos f b y := G.gpn (G.c g1900) (G.d ruf.v0) (G.c f3149) (G.c f60) (G.c luf.u1)
        have f3495 : G.Pos f (G.R (G.R y)) (G.R u) := G.gpq (G.d g2008) (G.c f3149) (G.d ruf.v0) (G.d f1874) f3494
        have f3498 : G.Pos b (G.R (G.R y)) (G.R u) := G.gpp (G.d f1856) (G.c f96) f2013 (G.c f3152) (G.c f3213)
        have f3499 : G.Pos (G.R u) e (G.R (G.R y)) := G.gpp (G.c rue.v0) (G.d f1860) f3147 (G.d f3498) f3152
        have f3597 : G.Pos f (G.R (G.R y)) d := G.gpp (G.d f1874) (G.d rdf.v0) (G.c f2039) (G.d f3475) (G.c f3211)
        have f3598 : G.Pos f (G.R (G.R y)) e := G.gpp (G.d f1874) (G.d ref.v0) (G.c f2039) (G.c f3491) (G.c f3211)
        have f3599 : G.Pos b (G.R (G.R y)) (G.R v) := G.gpp (G.d f1856) (G.c f107) f2013 (G.d f3223) (G.c f3213)
        have f3601 : G.Pos b (G.R (G.R y)) d := G.gpp (G.d f1856) cd.d2 f2013 (G.d f3472) (G.c f3213)
        have f3602 : G.Pos b (G.R (G.R y)) e := G.gpp (G.d f1856) ce.d2 f2013 (G.c f3490) (G.c f3213)
        have f3603 : G.Pos (G.R v) e (G.R (G.R y)) := G.gpq (G.d buve.u1) (G.d f3599) (G.d f3219) (G.c rve.v0) (G.d ruv.u1)
        have f3611 : G.Pos e (G.R (G.R y)) d := G.gpp (G.d f1871) bdve.u1 (G.c f3603) (G.d f3474) (G.d f3234)
        exact G.no7 mb (G.memR (G.memR my)) my (G.memR mu) md me mf
          ⟨(G.d f1856), f3498, f3601, f3602, g2008, (G.c f3152), (G.d f3472), (G.c f3490), (G.c f3494), rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, f1860, f1868, f1871, f1874, (G.d f3487), (G.d f3499), (G.c f3495), (G.c f3611), (G.c f3597), (G.c f3598), (G.d f3145), (G.d f3147), (G.d f3149), f3474, f3475, (G.d f3491), (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
    have f2042 : G.Pos (G.R u) (G.R (G.R u)) (G.R y) := G.rotP rfl rfl rfl g2041
    have f2044 : G.Pos (G.R u) y a := G.gpp (G.c f2030) (G.d f220) (G.c g2041) (G.c f941) (G.c f1170)
    have f2048 : G.Pos (G.R u) (G.R (G.R a)) (G.R y) := G.gpp (G.d f1056) (G.c f1880) (G.c f95) f2042 (G.c f1209)
    have g2056 : G.Pos u (G.R u) (G.R y) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exact h
      · exfalso
        have f2944 : G.Pos u a (G.R y) := G.gpm (G.d tu.t0) (G.c f220) (G.c g1879) h g2041
        have f2946 : G.Pos u (G.R y) b := G.gpn (G.d g1906) h (G.d f137) (G.d tu.t0) g2041
        have f2947 : G.Pos u (G.R y) v := G.gpn f1908 h quv.t1 (G.d tu.t0) g2041
        have f2948 : G.Pos u (G.R y) w := G.gpn f1909 h quw.t1 (G.d tu.t0) g2041
        have f2951 : G.Pos u (G.R y) f := G.gpn f1912 h quf.t1 (G.d tu.t0) g2041
        have f2978 : G.Pos a (G.R y) b := G.gpn (G.c f1913) (G.c f2944) cu.c1 (G.d ta.t0) g1879
        have f2979 : G.Pos a (G.R y) v := G.gpn g1882 (G.c f2944) luv.u0 (G.d ta.t0) g1879
        have f2980 : G.Pos a (G.R y) w := G.gpn g1888 (G.c f2944) luw.u0 (G.d ta.t0) g1879
        have f2983 : G.Pos a (G.R y) f := G.gpn g1900 (G.c f2944) luf.u0 (G.d ta.t0) g1879
        have f2991 : G.Pos b v (G.R y) := G.gpq f1268 (G.d f2946) (G.c f1996) (G.c ruv.u0) f1267
        have f2992 : G.Pos b w (G.R y) := G.gpq f1269 (G.d f2946) (G.c f1996) (G.c ruw.u0) f1267
        have f2995 : G.Pos v (G.R y) w := G.gpq (G.d f2947) rvw.u0 (G.d buvw.u0) (G.c f2991) (G.d ruv.u0)
        have f2998 : G.Pos v (G.R y) f := G.gpq (G.d f2947) rvf.u0 (G.d buvf.u0) (G.c f2991) (G.d ruv.u0)
        have f3001 : G.Pos w (G.R y) f := G.gpq (G.d f2948) rwf.u0 (G.d buwf.u0) (G.c f2992) (G.d ruw.u0)
        exact G.no7 ma (G.memR my) mb mf mw mv mu
          ⟨f2978, f2983, f2980, f2979, (G.c f2944), (G.d f60), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g1990), (G.d f2992), (G.d f2991), (G.c f2946), (G.c f3001), (G.c f2998), (G.c f2951), (G.c f2995), (G.c f2948), (G.c f2947), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f2057 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl g2056
    have f2058 : G.Pos u (G.R (G.R y)) (G.R u) := G.gpn g2056 (G.d f1859) g2041 (G.d f824) (G.d tu.t0)
    have f2059 : G.Pos (G.R u) (G.R y) b := G.gpp (G.c g2056) (G.c f124) (G.c f1880) (G.c f137) (G.c f206)
    have f2060 : G.Pos (G.R u) (G.R y) v := G.gpp (G.c g2056) (G.d luv.v1) (G.c f1880) (G.d quv.t1) (G.c f206)
    have f2061 : G.Pos (G.R u) (G.R y) w := G.gpp (G.c g2056) (G.d luw.v1) (G.c f1880) (G.d quw.t1) (G.c f206)
    have f2062 : G.Pos (G.R u) (G.R y) d := G.gpp (G.c g2056) (G.d lud.v1) (G.c f1880) (G.d qud.t1) (G.c f206)
    have f2063 : G.Pos (G.R u) (G.R y) e := G.gpp (G.c g2056) (G.d lue.v1) (G.c f1880) (G.d que.t1) (G.c f206)
    have f2064 : G.Pos (G.R u) (G.R y) f := G.gpp (G.c g2056) (G.d luf.v1) (G.c f1880) (G.d quf.t1) (G.c f206)
    have f2065 : G.Pos (G.R y) u (G.R (G.R a)) := G.gpp (G.d g2056) (G.c ta.t2) (G.c tu.t0) (G.d f2048) (G.c tu.t1)
    have f2067 : G.Pos (G.R y) u (G.R (G.R u)) := G.gpp (G.d g2056) (G.c tu.t2) (G.c tu.t0) (G.d f2042) (G.c tu.t1)
    have f2073 : G.Pos (G.R (G.R u)) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm f2057
    have f2074 : G.Pos (G.R u) a (G.R (G.R y)) := G.gpq (G.c f1007) (G.d f2058) f2057 (G.d f220) f366
    have f2096 : G.Pos b (G.R v) (G.R y) := G.gpq ruv.v1 (G.c f1996) (G.d f2059) f150 f136
    have f2098 : G.Pos b d (G.R y) := G.gpq rud.v0 (G.c f1996) (G.d f2059) f135 f136
    have f2099 : G.Pos b e (G.R y) := G.gpq rue.v0 (G.c f1996) (G.d f2059) f152 f136
    have f2100 : G.Pos b (G.R (G.R y)) (G.R u) := G.gpn (G.d f2059) f2013 (G.c f96) (G.d f821) f1992
    have f2103 : G.Pos (G.R u) d (G.R (G.R y)) := G.gpq f2062 (G.d f2100) (G.d f822) (G.c rud.v0) f2059
    have f2104 : G.Pos (G.R u) e (G.R (G.R y)) := G.gpq f2063 (G.d f2100) (G.d f822) (G.c rue.v0) f2059
    have f2105 : G.Pos (G.R u) f (G.R (G.R y)) := G.gpq f2064 (G.d f2100) (G.d f822) (G.c ruf.v0) f2059
    have f2112 : G.Pos (G.R y) v (G.R (G.R a)) := G.gpp (G.c f2060) (G.c ta.t2) (G.c tv.t0) (G.d f2048) (G.c tu.t1)
    have f2115 : G.Pos (G.R y) v (G.R (G.R u)) := G.gpp (G.c f2060) (G.c tu.t2) (G.c tv.t0) (G.d f2042) (G.c tu.t1)
    have f2120 : G.Pos (G.R y) w (G.R (G.R a)) := G.gpp (G.c f2061) (G.c ta.t2) (G.c tw.t0) (G.d f2048) (G.c tu.t1)
    have f2128 : G.Pos d (G.R y) e := G.gpm f142 (G.d f2062) (G.d f1893) (G.d bude.v0) f139
    have f2129 : G.Pos d (G.R y) f := G.gpm f143 (G.d f2062) (G.d f1893) (G.d budf.v0) f139
    have f2130 : G.Pos e (G.R y) f := G.gpm f184 (G.d f2063) (G.d f1899) (G.d buef.v0) f181
    have f2134 : G.Pos (G.R (G.R u)) v y := G.gpm f2073 (G.d f2115) (G.d f1548) (G.d tu.t2) (G.d f2067)
    have f2140 : G.Pos u y (G.R (G.R b)) := G.gpp (G.c f2073) (G.c f940) (G.c g1879) (G.d f1507) (G.c f1006)
    have f2143 : G.Pos u y (G.R (G.R d)) := G.gpp (G.c f2073) (G.c f1368) (G.c g1879) (G.d f1514) (G.c f1006)
    have f2144 : G.Pos u y (G.R (G.R e)) := G.gpp (G.c f2073) f1464 (G.c g1879) (G.d f1626) (G.c f1006)
    have f2145 : G.Pos u y (G.R (G.R f)) := G.gpp (G.c f2073) (G.c f1476) (G.c g1879) (G.d f1635) (G.c f1006)
    have f2199 : G.Pos b (G.R (G.R y)) (G.R v) := G.gpn f2096 f2013 (G.c f107) (G.d f821) f1992
    have f2200 : G.Pos b (G.R (G.R y)) d := G.gpn f2098 f2199 rdv.u1 (G.d f821) f2096
    have f2212 : G.Pos d e (G.R (G.R y)) := G.gpq f2128 (G.d f2200) (G.d f833) (G.c rde.u0) (G.c f2098)
    have f2213 : G.Pos d f (G.R (G.R y)) := G.gpq f2129 (G.d f2200) (G.d f833) (G.c rdf.u0) (G.c f2098)
    have f2214 : G.Pos b (G.R (G.R y)) e := G.gpn f2099 f2013 ce.d2 (G.d f821) f1992
    have f2215 : G.Pos e f (G.R (G.R y)) := G.gpq f2130 (G.d f2214) (G.d f836) (G.c ref.u0) (G.c f2099)
    have f2216 : G.Pos v y (G.R (G.R b)) := G.gpp (G.c f2134) (G.c f942) (G.c g1882) (G.d f1508) (G.c luv.u2)
    have f2217 : G.Pos v y (G.R (G.R e)) := G.gpp (G.c f2134) f1193 (G.c g1882) (G.d f1627) (G.c luv.u2)
    have f2218 : G.Pos v y (G.R (G.R f)) := G.gpp (G.c f2134) f1194 (G.c g1882) (G.d f1636) (G.c luv.u2)
    have f2224 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.gpq f1550 (G.c f2007) (G.d f2140) (G.d f1557) (G.d f1163)
    have f2225 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1721 (G.c f2007) (G.d f2140) (G.d f1787) (G.d f1163)
    have f2226 : G.Pos (G.R (G.R b)) (G.R y) u := G.gpn (G.d f2140) f2026 (G.c cu.c3) (G.d tb.t2) f2003
    have f2229 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq f2143 (G.d f2226) (G.d tu.t0) (G.c f1550) f2140
    have f2230 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq f2144 (G.d f2226) (G.d tu.t0) (G.c f1721) f2140
    have f2231 : G.Pos u (G.R (G.R f)) (G.R y) := G.gpq f2145 (G.d f2226) (G.d tu.t0) (G.c f1730) f2140
    have f2232 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpm (G.c f1774) (G.d f2143) (G.d f1892) (G.d f1621) (G.c f1349)
    have f2233 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpm (G.c f1792) (G.d f2143) (G.d f1892) (G.d f1631) (G.c f1349)
    have f2234 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm (G.c f1844) (G.d f2144) (G.d f1898) (G.d f1726) (G.d f1441)
    have f2258 : G.Pos (G.R (G.R b)) (G.R y) v := G.gpn (G.d f2216) f2026 (G.c cv.c3) (G.d tb.t2) f2003
    have f2259 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn f2224 f2258 f1744 (G.d tb.t2) (G.d f2216)
    have f2260 : G.Pos v (G.R (G.R e)) (G.R y) := G.gpq f2217 (G.d f2258) (G.d tv.t0) (G.c f1834) f2216
    have f2261 : G.Pos v (G.R (G.R f)) (G.R y) := G.gpq f2218 (G.d f2258) (G.d tv.t0) (G.c f1836) f2216
    have f2262 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R d)) := G.gpn (G.d f2232) (G.c f2260) f1769 (G.d te.t2) (G.d f2217)
    have f2263 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpn (G.d f2233) (G.c f2261) f1786 (G.d tf.t2) (G.d f2218)
    have f2267 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn f2225 f2026 f1421 (G.d tb.t2) f2003
    have f2268 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpq f2234 (G.d f2267) (G.d te.t2) (G.c f1840) (G.c f2225)
    have g2269 : G.Pos u (G.R y) v := by
      rcases G.gp mu mv (G.memR my) (Dis.n00 disuv) (Dis.n01 disuy) (Dis.n01 disvy) with h | h
      · exfalso
        have f2840 : G.Pos u (G.R y) a := G.gpm (G.c f1004) h (G.c f2065) (G.d luv.u0) f1276
        have f2869 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.c f2840) (G.c tb.t2) (G.c ta.t0) (G.c f2226) (G.c tu.t0)
        have f2872 : G.Pos (G.R y) a (G.R (G.R d)) := G.gpp (G.c f2840) (G.c td.t2) (G.c ta.t0) (G.d f2229) (G.c tu.t0)
        have f2873 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.c f2840) (G.c te.t2) (G.c ta.t0) (G.d f2230) (G.c tu.t0)
        have f2874 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.c f2840) (G.c tf.t2) (G.c ta.t0) (G.d f2231) (G.c tu.t0)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1368, (G.d f1464), f1476, f940, (G.d f2840), (G.d f1760), (G.d f1761), (G.c f1221), (G.c f2872), (G.d f1825), (G.c f1411), (G.c f2873), (G.c f1462), (G.c f2874), (G.c f2869), (G.c f1621), (G.c f1631), (G.c f1550), f2229, (G.c f1726), (G.c f1721), f2230, (G.c f1730), f2231, (G.d f2226), (G.c f1824), (G.c f1815), (G.d f2262), (G.c f1826), (G.d f2263), (G.d f2259), (G.c f1840), f2268, (G.d f2267), (G.d f2010)⟩
      · exact h
    have f2271 : G.Pos u (G.R y) b := G.gpn (G.d f1267) g2269 ruv.u0 (G.c f2065) f1276
    have f2272 : G.Pos u (G.R y) w := G.gpn f1277 g2269 buvw.u0 (G.c f2065) f1276
    have f2273 : G.Pos u (G.R y) e := G.gpn (G.c f1270) g2269 buve.u0 (G.c f2065) f1276
    have f2275 : G.Pos v (G.R y) b := G.gpm (G.d ruv.u0) (G.c f2112) (G.d g2269) (G.d f1268) (G.c f1276)
    have f2276 : G.Pos v (G.R y) w := G.gpm (G.d buvw.u0) (G.c f2112) (G.d g2269) f1283 (G.c f1276)
    have f2278 : G.Pos v (G.R y) e := G.gpm (G.d buve.u0) (G.c f2112) (G.d g2269) (G.c f1272) (G.c f1276)
    have f2290 : G.Pos b w (G.R y) := G.gpq f1269 (G.d f2271) (G.c f1996) (G.c ruw.u0) f1267
    have f2305 : G.Pos w (G.R y) e := G.gpm (G.d buwe.u0) (G.c f2120) (G.d f2272) (G.c f1274) (G.c f1277)
    have g2374 : G.Pos u (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mu (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disud) (Dis.n02 disuy) (Dis.n22 disdy) with h | h
      · exfalso
        have f2567 : G.Pos (G.R u) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f2597 : G.Pos (G.R u) b y := G.gpm f2567 (G.c f125) (G.c rud.v0) f2044 (G.d lud.u1)
        have f2604 : G.Pos (G.R u) e y := G.gpm f2567 (G.d lue.u1) (G.c bude.v0) f2044 (G.d lud.u1)
        have f2606 : G.Pos (G.R u) f y := G.gpm f2567 (G.d luf.u1) (G.c budf.v0) f2044 (G.d lud.u1)
        have f2609 : G.Pos d b y := G.gpn (G.c f1884) (G.d rud.v0) (G.c f2567) (G.d f58) (G.c lud.u1)
        have f2616 : G.Pos d e y := G.gpn (G.c f1884) (G.d bude.v0) (G.c f2567) (G.d lde.u0) (G.c lud.u1)
        have f2618 : G.Pos d f y := G.gpn (G.c f1884) (G.d budf.v0) (G.c f2567) (G.d ldf.u0) (G.c lud.u1)
        have f2728 : G.Pos b y e := G.gpp (G.c f2597) f59 (G.d f1913) rue.v0 f125
        have f2730 : G.Pos b y f := G.gpp (G.c f2597) f60 (G.d f1913) ruf.v0 f125
        have f2774 : G.Pos e f y := G.gpn (G.c g1894) (G.d buef.v0) (G.c f2604) (G.d lef.u0) (G.c lue.u1)
        exact G.no7 mb (G.memR (G.memR my)) my (G.memR mu) md me mf
          ⟨(G.d f1856), f2100, f2200, f2214, g2008, (G.c f2597), (G.c f2609), f2728, f2730, rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, f1860, f1868, f1871, f1874, (G.d f2103), (G.d f2104), (G.d f2105), (G.d f2212), (G.d f2213), (G.d f2215), (G.d f2567), (G.d f2604), (G.d f2606), (G.d f2616), (G.d f2618), (G.d f2774), (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
      · exact h
    have f2376 : G.Pos (G.R (G.R d)) a (G.R (G.R y)) := G.gpp (G.d f1368) (G.c f1887) (G.c f1330) (G.d g2374) (G.c f1357)
    have g2380 : G.Pos a (G.R a) (G.R y) := by
      rcases G.gp ma (G.memR ma) (G.memR my) (rne01 na) (Dis.n01 disay) (Dis.n11 disay) with h | h
      · exact h
      · exfalso
        have f2524 : G.Pos a (G.R y) b := G.gpn (G.c f1913) h hab.t1 (G.d ta.t0) h1876
        have f2525 : G.Pos a (G.R y) u := G.gpn g1879 h cu.c2 (G.d ta.t0) h1876
        have f2526 : G.Pos a (G.R y) v := G.gpn g1882 h cv.c2 (G.d ta.t0) h1876
        have f2527 : G.Pos a (G.R y) w := G.gpn g1888 h cw.c2 (G.d ta.t0) h1876
        have f2529 : G.Pos a (G.R y) e := G.gpn g1894 h ce.d3 (G.d ta.t0) h1876
        exact G.no7 ma (G.memR my) mb me mw mv mu
          ⟨f2524, f2529, f2527, f2526, f2525, (G.d f59), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f2099), (G.d f2290), (G.c f2275), (G.c f2271), (G.c f2305), (G.c f2278), (G.c f2273), (G.c f2276), (G.c f2272), (G.c g2269), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
    have f2382 : G.Pos a (G.R u) (G.R y) := G.gpq (G.d f199) (G.d ta.t0) g2380 (G.d f2044) h1876
    have f2383 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn g2380 (G.c f2074) (G.d f199) (G.d f818) f2382
    have f2389 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm g2380 (G.c f2376) f1334 (G.d f818) f2383
    have f2425 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.d f2389) (G.c tb.t2) (G.c ta.t0) (G.c f2259) (G.c td.t2)
    have f2428 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.d f2389) (G.c te.t2) (G.c ta.t0) (G.c f2262) (G.c td.t2)
    have f2429 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.d f2389) (G.c tf.t2) (G.c ta.t0) (G.c f2263) (G.c td.t2)
    have g2455 : G.Pos a (G.R y) b := by
      rcases G.gp ma mb (G.memR my) (Dis.n00 disab) (Dis.n01 disay) (Dis.n01 disby) with h | h
      · exfalso
        have f2483 : G.Pos a u (G.R y) := G.gpq cu.c1 g2380 h cu.c2 hab.t1
        have f2484 : G.Pos a v (G.R y) := G.gpq cv.c1 g2380 h cv.c2 hab.t1
        have f2485 : G.Pos a w (G.R y) := G.gpq cw.c1 g2380 h cw.c2 hab.t1
        have f2487 : G.Pos a e (G.R y) := G.gpq (G.d f59) g2380 h ce.d3 hab.t1
        exact G.no7 ma mb me mw mv mu (G.memR my)
          ⟨(G.d f59), cw.c1, cv.c1, cu.c1, h, lwe.u0, lve.u0, lue.u0, f2487, lvw.u0, luw.u0, f2485, luv.u0, f2484, f2483, (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), f2099, (G.c rvw.u0), (G.c ruw.u0), f2290, (G.c ruv.u0), (G.d f2275), (G.d f2271), (G.c bvwe.u0), (G.c buwe.u0), (G.d f2305), (G.c buve.u0), (G.d f2278), (G.d f2273), (G.c buvw.u0), (G.d f2276), (G.d f2272), (G.d g2269)⟩
      · exact h
    rcases G.gp ma mu (G.memR my) (Dis.n00 disau) (Dis.n01 disay) (Dis.n01 disuy) with h | h
    · exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
        ⟨f1368, (G.d f1464), f1476, f940, h, (G.d f1760), (G.d f1761), (G.c f1221), f2389, (G.d f1825), (G.c f1411), (G.c f2428), (G.c f1462), (G.c f2429), (G.c f2425), (G.c f1621), (G.c f1631), (G.c f1550), f2229, (G.c f1726), (G.c f1721), f2230, (G.c f1730), f2231, (G.d f2226), (G.c f1824), (G.c f1815), (G.d f2262), (G.c f1826), (G.d f2263), (G.d f2259), (G.c f1840), f2268, (G.d f2267), (G.d f2010)⟩
    · have f2466 : G.Pos a (G.R y) v := G.gpn cv.c2 h luv.u0 g2380 cu.c2
      have f2467 : G.Pos a (G.R y) w := G.gpn cw.c2 h luw.u0 g2380 cu.c2
      have f2469 : G.Pos a (G.R y) e := G.gpn ce.d3 h lue.u0 g2380 cu.c2
      exact G.no7 ma (G.memR my) mb me mw mv mu
        ⟨g2455, f2469, f2467, f2466, h, (G.d f59), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f2099), (G.d f2290), (G.c f2275), (G.c f2271), (G.c f2305), (G.c f2278), (G.c f2273), (G.c f2276), (G.c f2272), (G.c g2269), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
  · have h12467 := h
    have f12468 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl h12467
    have f12469 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f12468
    have g12470 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR (G.memR mb)) (G.memR (G.memR my)) (Dis.n02 disab) (Dis.n02 disay) (Dis.n22 disby) with h | h
      · exact h
      · exfalso
        have f18366 : G.Pos (G.R a) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm h
        have f18367 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f172) h f1001 (G.d f12469) (G.d f910)
        have f18368 : G.Pos a b (G.R (G.R y)) := G.gpp hab.t1 h (G.c f925) f18367 f1001
        have f18369 : G.Pos a u (G.R (G.R y)) := G.gpp cu.c2 h f940 f18367 f1001
        have f18370 : G.Pos a v (G.R (G.R y)) := G.gpp cv.c2 h f942 f18367 f1001
        have f18371 : G.Pos a w (G.R (G.R y)) := G.gpp cw.c2 h f943 f18367 f1001
        have f18373 : G.Pos a e (G.R (G.R y)) := G.gpp ce.d3 h f945 f18367 f1001
        have f18386 : G.Pos (G.R (G.R y)) (G.R (G.R b)) b := G.gpq f1855 (G.d f18368) f1856 (G.c h) f1853
        have f18401 : G.Pos (G.R (G.R a)) (G.R y) (G.R b) := G.rotP rfl rfl rfl f18366
        have f18402 : G.Pos (G.R a) (G.R (G.R a)) y := G.gpp f172 f18366 f83 (G.d h12467) (G.d hab.t1)
        have f18418 : G.Pos (G.R a) b (G.R y) := G.gpm (G.d ta.t1) f83 f18366 f12468 f18402
        have f18419 : G.Pos y b a := G.gpq tb.t0 (G.c h12467) ta.t0 (G.c f18366) ta.t1
        have f18436 : G.Pos a y u := G.gpn f18369 h12467 cu.c2 (G.d f1853) f18367
        have f18437 : G.Pos a y v := G.gpn f18370 h12467 cv.c2 (G.d f1853) f18367
        have f18438 : G.Pos a y w := G.gpn f18371 h12467 cw.c2 (G.d f1853) f18367
        have f18440 : G.Pos a y e := G.gpn f18373 h12467 ce.d3 (G.d f1853) f18367
        have f18445 : G.Pos b (G.R (G.R y)) u := G.gpp (G.d f18386) (G.c cu.c1) (G.c f18368) cu.c3 (G.d f925)
        have f18446 : G.Pos b (G.R (G.R y)) v := G.gpp (G.d f18386) (G.c cv.c1) (G.c f18368) cv.c3 (G.d f925)
        have f18447 : G.Pos b (G.R (G.R y)) w := G.gpp (G.d f18386) (G.c cw.c1) (G.c f18368) cw.c3 (G.d f925)
        have f18451 : G.Pos b u y := G.gpq f18445 (G.c f18419) (G.d f1856) (G.c cu.c1) (G.c f18368)
        have f18452 : G.Pos b v y := G.gpq f18446 (G.c f18419) (G.d f1856) (G.c cv.c1) (G.c f18368)
        have f18453 : G.Pos b w y := G.gpq f18447 (G.c f18419) (G.d f1856) (G.c cw.c1) (G.c f18368)
        have f18454 : G.Pos u v (G.R (G.R y)) := G.gpm (G.d f18445) (G.d luv.u0) ruv.u0 (G.c f18369) (G.d cu.c1)
        have f18455 : G.Pos u w (G.R (G.R y)) := G.gpm (G.d f18445) (G.d luw.u0) ruw.u0 (G.c f18369) (G.d cu.c1)
        have f18457 : G.Pos u e (G.R (G.R y)) := G.gpm (G.d f18445) (G.d lue.u0) rue.u0 (G.c f18369) (G.d cu.c1)
        have f18460 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f1859) (G.d f18436) f18454 (G.c f18369)
        have f18461 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f1859) (G.d f18436) f18455 (G.c f18369)
        have f18463 : G.Pos u y e := G.gpm (G.d lue.u0) (G.d f1859) (G.d f18436) f18457 (G.c f18369)
        have f18465 : G.Pos v w (G.R (G.R y)) := G.gpm (G.d f18446) (G.d lvw.u0) rvw.u0 (G.c f18370) (G.d cv.c1)
        have f18467 : G.Pos v e (G.R (G.R y)) := G.gpm (G.d f18446) (G.d lve.u0) rve.u0 (G.c f18370) (G.d cv.c1)
        have f18470 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f1862) (G.d f18437) f18465 (G.c f18370)
        have f18472 : G.Pos v y e := G.gpm (G.d lve.u0) (G.d f1862) (G.d f18437) f18467 (G.c f18370)
        have f18475 : G.Pos w e (G.R (G.R y)) := G.gpm (G.d f18447) (G.d lwe.u0) rwe.u0 (G.c f18371) (G.d cw.c1)
        have f18479 : G.Pos w y e := G.gpm (G.d lwe.u0) (G.d f1865) (G.d f18438) f18475 (G.c f18371)
        have f18552 : G.Pos (G.R (G.R a)) b (G.R y) := G.gpp (G.c f83) f18401 (G.c f84) (G.d f12468) (G.d f72)
        have f18656 : G.Pos b (G.R y) e := G.gpp (G.c f18418) f152 (G.c f18552) ce.d1 (G.d f83)
        have f18659 : G.Pos b e y := G.gpm (G.d f18366) f18656 ce.d1 (G.d tb.t0) (G.c f18418)
        exact G.no7 ma my mb me mw mv mu
          ⟨(G.d f18419), f18440, f18438, f18437, f18436, (G.d f59), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f18659), (G.d f18453), (G.d f18452), (G.d f18451), (G.c f18479), (G.c f18472), (G.c f18463), (G.c f18470), (G.c f18461), (G.c f18460), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
    have f12471 : G.Pos (G.R a) b y := G.rotP rfl (G.cube b).symm (G.cube y).symm g12470
    have f12475 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1330) g12470 (G.d f12469) (G.c f1221) (G.d f910)
    have f12476 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1431) g12470 (G.d f12469) (G.c f1411) (G.d f910)
    have f12477 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpq (G.d f1471) g12470 (G.d f12469) (G.c f1462) (G.d f910)
    have f12478 : G.Pos (G.R (G.R a)) (G.R b) (G.R y) := G.rotP rfl rfl rfl f12471
    have f12482 : G.Pos (G.R a) d y := G.gpq (G.d cd.d3) f12471 (G.d h12467) (G.c cd.d1) (G.d hab.t1)
    have f12483 : G.Pos (G.R a) e y := G.gpq (G.d ce.d3) f12471 (G.d h12467) (G.c ce.d1) (G.d hab.t1)
    have f12484 : G.Pos (G.R a) f y := G.gpq (G.d cf.d3) f12471 (G.d h12467) (G.c cf.d1) (G.d hab.t1)
    have f12485 : G.Pos (G.R (G.R a)) (G.R u) (G.R y) := G.gpq (G.d f95) f12478 (G.d f12468) (G.d f246) (G.d f72)
    have f12486 : G.Pos (G.R (G.R a)) (G.R v) (G.R y) := G.gpq (G.d f103) f12478 (G.d f12468) (G.c f159) (G.d f72)
    have f12487 : G.Pos (G.R (G.R a)) (G.R w) (G.R y) := G.gpq (G.d f118) f12478 (G.d f12468) (G.c f160) (G.d f72)
    have g12491 : G.Pos a y (G.R u) := by
      rcases G.gp ma (G.memR mu) my (Dis.n01 disau) (Dis.n00 disay) (Dis.n10 disuy) with h | h
      · exfalso
        have f17768 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f172) (G.c f916) h12467 (G.d f199)
        have f17769 : G.Pos a y b := G.gpn (G.d f125) h12467 hab.t1 h (G.d f199)
        have f17772 : G.Pos a y u := G.gpn f220 h12467 cu.c2 h (G.d f199)
        have f17774 : G.Pos a y v := G.gpn luv.u1 h12467 cv.c2 h (G.d f199)
        have f17777 : G.Pos a y w := G.gpn luw.u1 h12467 cw.c2 h (G.d f199)
        have f17783 : G.Pos a y e := G.gpn lue.u1 h12467 ce.d3 h (G.d f199)
        have f17789 : G.Pos a (G.R u) (G.R (G.R y)) := G.gpp (G.c f916) (G.d f1853) h (G.d f12469) f17768
        have f17790 : G.Pos a (G.R y) (G.R u) := G.gpn h (G.d f818) f17789 (G.d ta.t0) (G.d f1853)
        have f17791 : G.Pos (G.R u) (G.R (G.R a)) y := G.gpn (G.d tu.t1) (G.d f916) (G.c h) (G.c f12485) (G.d f17790)
        have f17793 : G.Pos y b (G.R u) := G.gpq tb.t0 (G.d h) tu.t1 (G.c f17769) ta.t0
        have f17845 : G.Pos (G.R (G.R a)) y (G.R a) := G.gpp (G.c f17768) (G.d f95) (G.c f17791) (G.c f172) f916
        have f17846 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f17768) (G.c f200) f17845 (G.d f1003) (G.c f172)
        have f17847 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f17768) (G.c f202) f17845 (G.d f1093) (G.c f172)
        have f17852 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f17768) (G.d f136) (G.c f17791) (G.d f1240) f916
        have f17854 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f17768) (G.d f924) (G.c f17791) (G.d f1004) f916
        have f17909 : G.Pos b u y := G.gpq f1267 (G.d f17769) (G.d f17852) (G.c cu.c1) (G.c f1240)
        have f17911 : G.Pos b v y := G.gpq f1268 (G.d f17769) (G.d f17852) (G.c cv.c1) (G.c f1240)
        have f17913 : G.Pos b w y := G.gpq f1269 (G.d f17769) (G.d f17852) (G.c cw.c1) (G.c f1240)
        have f17920 : G.Pos b e y := G.gpq rue.v0 (G.d f17769) (G.c f17793) f59 f125
        have f17973 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f17854) (G.d f17772) f1276 (G.c f1004)
        have f17974 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f17854) (G.d f17772) f1277 (G.c f1004)
        have f17976 : G.Pos u y e := G.gpm (G.d lue.u0) (G.d f17854) (G.d f17772) (G.c f1270) (G.c f1004)
        have f17980 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f17846) (G.d f17774) f1283 (G.c f1003)
        have f17981 : G.Pos v y e := G.gpm (G.d lve.u0) (G.d f17846) (G.d f17774) (G.c f1272) (G.c f1003)
        have f17999 : G.Pos w y e := G.gpm (G.d lwe.u0) (G.d f17847) (G.d f17777) (G.c f1274) (G.c f1093)
        exact G.no7 ma my mb me mw mv mu
          ⟨f17769, f17783, f17777, f17774, f17772, (G.d f59), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f17920), (G.d f17913), (G.d f17911), (G.d f17909), (G.c f17999), (G.c f17981), (G.c f17976), (G.c f17980), (G.c f17974), (G.c f17973), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
      · exact h
    have f12492 : G.Pos (G.R a) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl g12491
    have f12493 : G.Pos (G.R (G.R a)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f12492
    have g12494 : G.Pos a y (G.R v) := by
      rcases G.gp ma (G.memR mv) my (Dis.n01 disav) (Dis.n00 disay) (Dis.n10 disvy) with h | h
      · exfalso
        have f17187 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f172) (G.c f917) h12467 (G.d f201)
        have f17188 : G.Pos a y b := G.gpn (G.d f86) h12467 hab.t1 h (G.d f201)
        have f17191 : G.Pos a y u := G.gpn f221 h12467 cu.c2 h (G.d f201)
        have f17193 : G.Pos a y v := G.gpn (G.d f20) h12467 cv.c2 h (G.d f201)
        have f17195 : G.Pos a y w := G.gpn lvw.u1 h12467 cw.c2 h (G.d f201)
        have f17201 : G.Pos a y e := G.gpn lve.u1 h12467 ce.d3 h (G.d f201)
        have f17207 : G.Pos a (G.R v) (G.R (G.R y)) := G.gpp (G.c f917) (G.d f1853) h (G.d f12469) f17187
        have f17208 : G.Pos a (G.R y) (G.R v) := G.gpn h (G.d f818) f17207 (G.d ta.t0) (G.d f1853)
        have f17209 : G.Pos (G.R v) (G.R (G.R a)) y := G.gpn (G.d tv.t1) (G.d f917) (G.c h) (G.c f12486) (G.d f17208)
        have f17211 : G.Pos y b (G.R v) := G.gpq tb.t0 (G.d h) tv.t1 (G.c f17188) ta.t0
        have f17262 : G.Pos (G.R (G.R a)) y (G.R a) := G.gpp (G.c f17187) (G.d f103) (G.c f17209) (G.c f172) f917
        have f17263 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f17187) (G.c f202) f17262 (G.d f1093) (G.c f172)
        have f17268 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f17187) (G.d f150) (G.c f17209) (G.d f1240) f917
        have f17270 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f17187) (G.c f348) (G.c f17209) (G.d f1004) f917
        have f17272 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f17187) (G.c f353) (G.c f17209) (G.d f1003) f917
        have f17323 : G.Pos b u y := G.gpq f1267 (G.d f17188) (G.d f17268) (G.c cu.c1) (G.c f1240)
        have f17325 : G.Pos b v y := G.gpq f1268 (G.d f17188) (G.d f17268) (G.c cv.c1) (G.c f1240)
        have f17327 : G.Pos b w y := G.gpq f1269 (G.d f17188) (G.d f17268) (G.c cw.c1) (G.c f1240)
        have f17333 : G.Pos b e y := G.gpq rve.v0 (G.d f17188) (G.c f17211) f59 f86
        have f17380 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f17270) (G.d f17191) f1276 (G.c f1004)
        have f17381 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f17270) (G.d f17191) f1277 (G.c f1004)
        have f17383 : G.Pos u y e := G.gpm (G.d lue.u0) (G.d f17270) (G.d f17191) (G.c f1270) (G.c f1004)
        have f17389 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f17272) (G.d f17193) f1283 (G.c f1003)
        have f17390 : G.Pos v y e := G.gpm (G.d lve.u0) (G.d f17272) (G.d f17193) (G.c f1272) (G.c f1003)
        have f17400 : G.Pos w y e := G.gpm (G.d lwe.u0) (G.d f17263) (G.d f17195) (G.c f1274) (G.c f1093)
        exact G.no7 ma my mb me mw mv mu
          ⟨f17188, f17201, f17195, f17193, f17191, (G.d f59), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f17333), (G.d f17327), (G.d f17325), (G.d f17323), (G.c f17400), (G.c f17390), (G.c f17383), (G.c f17389), (G.c f17381), (G.c f17380), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
      · exact h
    have f12495 : G.Pos (G.R a) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl g12494
    have f12496 : G.Pos (G.R (G.R a)) (G.R (G.R y)) v := G.rotP rfl rfl (G.cube v).symm f12495
    have g12497 : G.Pos a y (G.R w) := by
      rcases G.gp ma (G.memR mw) my (Dis.n01 disaw) (Dis.n00 disay) (Dis.n10 diswy) with h | h
      · exfalso
        have f16600 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f172) (G.c f918) h12467 (G.d f203)
        have f16601 : G.Pos a y b := G.gpn (G.d f92) h12467 hab.t1 h (G.d f203)
        have f16604 : G.Pos a y u := G.gpn f222 h12467 cu.c2 h (G.d f203)
        have f16606 : G.Pos a y v := G.gpn (G.d f99) h12467 cv.c2 h (G.d f203)
        have f16608 : G.Pos a y w := G.gpn (G.d f24) h12467 cw.c2 h (G.d f203)
        have f16613 : G.Pos a y e := G.gpn lwe.u1 h12467 ce.d3 h (G.d f203)
        have f16619 : G.Pos a (G.R w) (G.R (G.R y)) := G.gpp (G.c f918) (G.d f1853) h (G.d f12469) f16600
        have f16620 : G.Pos a (G.R y) (G.R w) := G.gpn h (G.d f818) f16619 (G.d ta.t0) (G.d f1853)
        have f16621 : G.Pos (G.R w) (G.R (G.R a)) y := G.gpn (G.d tw.t1) (G.d f918) (G.c h) (G.c f12487) (G.d f16620)
        have f16623 : G.Pos y b (G.R w) := G.gpq tb.t0 (G.d h) tw.t1 (G.c f16601) ta.t0
        have f16678 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f16600) (G.d f151) (G.c f16621) (G.d f1240) f918
        have f16680 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f16600) (G.c f402) (G.c f16621) (G.d f1004) f918
        have f16682 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f16600) (G.c f409) (G.c f16621) (G.d f1003) f918
        have f16685 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f16600) (G.c f410) (G.c f16621) (G.d f1093) f918
        have f16729 : G.Pos b u y := G.gpq f1267 (G.d f16601) (G.d f16678) (G.c cu.c1) (G.c f1240)
        have f16731 : G.Pos b v y := G.gpq f1268 (G.d f16601) (G.d f16678) (G.c cv.c1) (G.c f1240)
        have f16733 : G.Pos b w y := G.gpq f1269 (G.d f16601) (G.d f16678) (G.c cw.c1) (G.c f1240)
        have f16739 : G.Pos b e y := G.gpq rwe.v0 (G.d f16601) (G.c f16623) f59 f92
        have f16786 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f16680) (G.d f16604) f1276 (G.c f1004)
        have f16787 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f16680) (G.d f16604) f1277 (G.c f1004)
        have f16789 : G.Pos u y e := G.gpm (G.d lue.u0) (G.d f16680) (G.d f16604) (G.c f1270) (G.c f1004)
        have f16796 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f16682) (G.d f16606) f1283 (G.c f1003)
        have f16797 : G.Pos v y e := G.gpm (G.d lve.u0) (G.d f16682) (G.d f16606) (G.c f1272) (G.c f1003)
        have f16808 : G.Pos w y e := G.gpm (G.d lwe.u0) (G.d f16685) (G.d f16608) (G.c f1274) (G.c f1093)
        exact G.no7 ma my mb me mw mv mu
          ⟨f16601, f16613, f16608, f16606, f16604, (G.d f59), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f16739), (G.d f16733), (G.d f16731), (G.d f16729), (G.c f16808), (G.c f16797), (G.c f16789), (G.c f16796), (G.c f16787), (G.c f16786), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
      · exact h
    have f12498 : G.Pos (G.R a) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl g12497
    have f12499 : G.Pos (G.R (G.R a)) (G.R (G.R y)) w := G.rotP rfl rfl (G.cube w).symm f12498
    have g12500 : G.Pos b y (G.R u) := by
      rcases G.gp mb (G.memR mu) my (Dis.n01 disbu) (Dis.n00 disby) (Dis.n10 disuy) with h | h
      · exfalso
        have f16157 : G.Pos b a y := G.gpm h (G.c hab.t1) f125 (G.c f12471) (G.d f124)
        have f16161 : G.Pos b u y := G.gpq f137 f16157 h (G.c cu.c1) f125
        have f16163 : G.Pos b v y := G.gpq ruv.v0 f16157 h (G.c cv.c1) f125
        have f16166 : G.Pos b w y := G.gpq ruw.v0 f16157 h (G.c cw.c1) f125
        have f16172 : G.Pos b e y := G.gpq rue.v0 f16157 h f59 f125
        have f16234 : G.Pos a y u := G.gpp (G.c f16157) cu.c2 h12467 cu.c1 hab.t1
        have f16235 : G.Pos a y v := G.gpp (G.c f16157) cv.c2 h12467 cv.c1 hab.t1
        have f16236 : G.Pos a y w := G.gpp (G.c f16157) cw.c2 h12467 cw.c1 hab.t1
        have f16238 : G.Pos a y e := G.gpp (G.c f16157) ce.d3 h12467 (G.d f59) hab.t1
        have f16274 : G.Pos u y v := G.gpq (G.d f16234) ruv.u0 (G.d luv.u0) (G.c f16161) (G.d cu.c1)
        have f16275 : G.Pos u y w := G.gpq (G.d f16234) ruw.u0 (G.d luw.u0) (G.c f16161) (G.d cu.c1)
        have f16277 : G.Pos u y e := G.gpq (G.d f16234) rue.u0 (G.d lue.u0) (G.c f16161) (G.d cu.c1)
        have f16283 : G.Pos v y w := G.gpq (G.d f16235) rvw.u0 (G.d lvw.u0) (G.c f16163) (G.d cv.c1)
        have f16285 : G.Pos v y e := G.gpq (G.d f16235) rve.u0 (G.d lve.u0) (G.c f16163) (G.d cv.c1)
        have f16315 : G.Pos w y e := G.gpq (G.d f16236) rwe.u0 (G.d lwe.u0) (G.c f16166) (G.d cw.c1)
        exact G.no7 ma my mb me mw mv mu
          ⟨(G.c f16157), f16238, f16236, f16235, f16234, (G.d f59), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f16172), (G.d f16166), (G.d f16163), (G.d f16161), (G.c f16315), (G.c f16285), (G.c f16277), (G.c f16283), (G.c f16275), (G.c f16274), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
      · exact h
    have f12501 : G.Pos (G.R b) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl g12500
    have f12505 : G.Pos (G.R u) d y := G.gpq (G.d lud.u1) (G.d g12500) (G.d g12491) (G.c rud.v0) (G.c f125)
    have f12506 : G.Pos (G.R u) e y := G.gpq (G.d lue.u1) (G.d g12500) (G.d g12491) (G.c rue.v0) (G.c f125)
    have f12507 : G.Pos (G.R u) f y := G.gpq (G.d luf.u1) (G.d g12500) (G.d g12491) (G.c ruf.v0) (G.c f125)
    have f12508 : G.Pos (G.R (G.R b)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f12501
    have f12509 : G.Pos (G.R (G.R u)) (G.R u) (G.R y) := G.gpq (G.d f1209) (G.d f12501) (G.d f12492) (G.d f294) (G.d f349)
    have f12518 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1357) (G.d f12508) (G.d f12493) (G.c f1550) (G.d f1353)
    have f12519 : G.Pos u (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1434) (G.d f12508) (G.d f12493) (G.c f1721) (G.d f1353)
    have f12520 : G.Pos u (G.R (G.R f)) (G.R (G.R y)) := G.gpq (G.d f1525) (G.d f12508) (G.d f12493) (G.c f1730) (G.d f1353)
    have g12521 : G.Pos b y (G.R v) := by
      rcases G.gp mb (G.memR mv) my (Dis.n01 disbv) (Dis.n00 disby) (Dis.n10 disvy) with h | h
      · exfalso
        have f15714 : G.Pos b a y := G.gpm h (G.c hab.t1) f86 (G.c f12471) f126
        have f15718 : G.Pos b u y := G.gpq (G.c ruv.u1) f15714 h (G.c cu.c1) f86
        have f15720 : G.Pos b v y := G.gpq f98 f15714 h (G.c cv.c1) f86
        have f15722 : G.Pos b w y := G.gpq rvw.v0 f15714 h (G.c cw.c1) f86
        have f15727 : G.Pos b e y := G.gpq rve.v0 f15714 h f59 f86
        have f15789 : G.Pos a y u := G.gpp (G.c f15714) cu.c2 h12467 cu.c1 hab.t1
        have f15790 : G.Pos a y v := G.gpp (G.c f15714) cv.c2 h12467 cv.c1 hab.t1
        have f15791 : G.Pos a y w := G.gpp (G.c f15714) cw.c2 h12467 cw.c1 hab.t1
        have f15793 : G.Pos a y e := G.gpp (G.c f15714) ce.d3 h12467 (G.d f59) hab.t1
        have f15835 : G.Pos u y v := G.gpq (G.d f15789) ruv.u0 (G.d luv.u0) (G.c f15718) (G.d cu.c1)
        have f15836 : G.Pos u y w := G.gpq (G.d f15789) ruw.u0 (G.d luw.u0) (G.c f15718) (G.d cu.c1)
        have f15838 : G.Pos u y e := G.gpq (G.d f15789) rue.u0 (G.d lue.u0) (G.c f15718) (G.d cu.c1)
        have f15847 : G.Pos v y w := G.gpq (G.d f15790) rvw.u0 (G.d lvw.u0) (G.c f15720) (G.d cv.c1)
        have f15849 : G.Pos v y e := G.gpq (G.d f15790) rve.u0 (G.d lve.u0) (G.c f15720) (G.d cv.c1)
        have f15859 : G.Pos w y e := G.gpq (G.d f15791) rwe.u0 (G.d lwe.u0) (G.c f15722) (G.d cw.c1)
        exact G.no7 ma my mb me mw mv mu
          ⟨(G.c f15714), f15793, f15791, f15790, f15789, (G.d f59), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f15727), (G.d f15722), (G.d f15720), (G.d f15718), (G.c f15859), (G.c f15849), (G.c f15838), (G.c f15847), (G.c f15836), (G.c f15835), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
      · exact h
    have f12522 : G.Pos (G.R b) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl g12521
    have f12523 : G.Pos b y d := G.gpp (G.c f12471) rdv.u1 g12521 cd.d1 f126
    have f12529 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.rotP rfl rfl (G.cube v).symm f12522
    have f12538 : G.Pos d e y := G.gpp (G.c rde.u0) (G.c f12482) (G.d lde.v0) (G.d f12523) (G.d cd.d1)
    have f12539 : G.Pos d f y := G.gpp (G.c rdf.u0) (G.c f12482) (G.d ldf.v0) (G.d f12523) (G.d cd.d1)
    have f12540 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c g12470) f1744 f12529 f1221 (G.d f942)
    have f12552 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpp (G.c f1815) (G.c f12475) f1760 (G.d f12540) (G.d f1221)
    have f12553 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp (G.c f1826) (G.c f12475) f1761 (G.d f12540) (G.d f1221)
    have g12572 : G.Pos b y e := by
      rcases G.gp mb me my (Dis.n00 disbe) (Dis.n00 disby) (Dis.n00 disey) with h | h
      · exfalso
        have f15250 : G.Pos b a y := G.gpm h (G.c hab.t1) f59 (G.c f12471) ce.d1
        have f15254 : G.Pos b u y := G.gpq (G.c rue.u0) f15250 h (G.c cu.c1) f59
        have f15256 : G.Pos b v y := G.gpq (G.c rve.u0) f15250 h (G.c cv.c1) f59
        have f15258 : G.Pos b w y := G.gpq (G.c rwe.u0) f15250 h (G.c cw.c1) f59
        have f15268 : G.Pos e a y := G.gpn (G.c f12483) (G.c f59) (G.c h) (G.c ce.d3) (G.d ce.d1)
        have f15272 : G.Pos e u y := G.gpp (G.c lue.u0) (G.c h) (G.d rue.u0) f15268 (G.c f59)
        have f15274 : G.Pos e v y := G.gpp (G.c lve.u0) (G.c h) (G.d rve.u0) f15268 (G.c f59)
        have f15276 : G.Pos e w y := G.gpp (G.c lwe.u0) (G.c h) (G.d rwe.u0) f15268 (G.c f59)
        have f15321 : G.Pos a y u := G.gpp (G.c f15250) cu.c2 h12467 cu.c1 hab.t1
        have f15322 : G.Pos a y v := G.gpp (G.c f15250) cv.c2 h12467 cv.c1 hab.t1
        have f15323 : G.Pos a y w := G.gpp (G.c f15250) cw.c2 h12467 cw.c1 hab.t1
        have f15356 : G.Pos u y v := G.gpq (G.d f15321) ruv.u0 (G.d luv.u0) (G.c f15254) (G.d cu.c1)
        have f15357 : G.Pos u y w := G.gpq (G.d f15321) ruw.u0 (G.d luw.u0) (G.c f15254) (G.d cu.c1)
        have f15383 : G.Pos v y w := G.gpq (G.d f15322) rvw.u0 (G.d lvw.u0) (G.c f15256) (G.d cv.c1)
        exact G.no7 ma my mb me mw mv mu
          ⟨(G.c f15250), (G.c f15268), f15323, f15322, f15321, (G.d f59), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d h), (G.d f15258), (G.d f15256), (G.d f15254), (G.d f15276), (G.d f15274), (G.d f15272), (G.c f15383), (G.c f15357), (G.c f15356), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
      · exact h
    have f12573 : G.Pos (G.R b) (G.R y) (G.R e) := G.rotP rfl rfl rfl g12572
    have f12574 : G.Pos e f y := G.gpp (G.c ref.u0) (G.c f12483) (G.d lef.v0) (G.d g12572) (G.d ce.d1)
    have f12575 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.rotP rfl rfl rfl f12573
    have f12577 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp (G.c f1840) (G.c f12476) f1825 (G.d f12575) (G.d f1411)
    have g12578 : G.Pos b y f := by
      rcases G.gp mb mf my (Dis.n00 disbf) (Dis.n00 disby) (Dis.n00 disfy) with h | h
      · exfalso
        have f14786 : G.Pos b a y := G.gpm h (G.c hab.t1) f60 (G.c f12471) cf.d1
        have f14790 : G.Pos b u y := G.gpq (G.c ruf.u0) f14786 h (G.c cu.c1) f60
        have f14792 : G.Pos b v y := G.gpq (G.c rvf.u0) f14786 h (G.c cv.c1) f60
        have f14794 : G.Pos b w y := G.gpq (G.c rwf.u0) f14786 h (G.c cw.c1) f60
        have f14803 : G.Pos f a y := G.gpn (G.c f12484) (G.c f60) (G.c h) (G.c cf.d3) (G.d cf.d1)
        have f14807 : G.Pos f u y := G.gpp (G.c luf.u0) (G.c h) (G.d ruf.u0) f14803 (G.c f60)
        have f14809 : G.Pos f v y := G.gpp (G.c lvf.u0) (G.c h) (G.d rvf.u0) f14803 (G.c f60)
        have f14811 : G.Pos f w y := G.gpp (G.c lwf.u0) (G.c h) (G.d rwf.u0) f14803 (G.c f60)
        have f14855 : G.Pos a y u := G.gpp (G.c f14786) cu.c2 h12467 cu.c1 hab.t1
        have f14856 : G.Pos a y v := G.gpp (G.c f14786) cv.c2 h12467 cv.c1 hab.t1
        have f14857 : G.Pos a y w := G.gpp (G.c f14786) cw.c2 h12467 cw.c1 hab.t1
        have f14889 : G.Pos u y v := G.gpq (G.d f14855) ruv.u0 (G.d luv.u0) (G.c f14790) (G.d cu.c1)
        have f14890 : G.Pos u y w := G.gpq (G.d f14855) ruw.u0 (G.d luw.u0) (G.c f14790) (G.d cu.c1)
        have f14919 : G.Pos v y w := G.gpq (G.d f14856) rvw.u0 (G.d lvw.u0) (G.c f14792) (G.d cv.c1)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.c f14786), (G.c f14803), f14857, f14856, f14855, (G.d f60), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d h), (G.d f14794), (G.d f14792), (G.d f14790), (G.d f14811), (G.d f14809), (G.d f14807), (G.c f14919), (G.c f14890), (G.c f14889), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f12579 : G.Pos (G.R b) (G.R y) (G.R f) := G.rotP rfl rfl rfl g12578
    have f12580 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.rotP rfl rfl rfl f12579
    have g12581 : G.Pos b f (G.R (G.R y)) := by
      rcases G.gp mb mf (G.memR (G.memR my)) (Dis.n00 disbf) (Dis.n02 disby) (Dis.n02 disfy) with h | h
      · exact h
      · exfalso
        have f14324 : G.Pos (G.R b) y (G.R f) := G.rotP rfl (G.cube y).symm rfl h
        have f14325 : G.Pos b (G.R (G.R y)) (G.R a) := G.gpp (G.d f1856) cf.d1 h (G.c f12471) g12578
        have f14338 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl f14324
        have f14352 : G.Pos (G.R a) a (G.R (G.R y)) := G.gpp (G.d hab.t1) (G.d f1854) (G.d h12467) (G.d f14325) f12471
        have f14423 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpp (G.d f820) f1462 f14338 (G.c g12470) f12580
        have f14427 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f820) f1826 f14338 f12540 f12580
        have f14428 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f820) f1840 f14338 f12575 f12580
        have f14430 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpq (G.d f14338) (G.c f12477) (G.d f1462) (G.d f838) (G.d f12580)
        have f14434 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpq (G.d f14338) (G.c f12553) (G.d f1826) (G.d f838) (G.d f12580)
        have f14435 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpq (G.d f14338) (G.c f12577) (G.d f1840) (G.d f838) (G.d f12580)
        have f14518 : G.Pos a (G.R a) (G.R y) := G.gpm (G.d ta.t0) (G.c f14352) h12467 (G.d f818) (G.d f1853)
        have f14631 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq f1334 (G.d f14423) f14518 (G.c f1221) f1001
        have f14633 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq f1475 (G.d f14423) f14518 (G.c f1411) f1001
        have f14705 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1815) (G.c f14631) f1760 (G.d f14427) (G.d f1221)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my) (G.memR (G.memR my))
          ⟨(G.d f1760), (G.d f1761), (G.c f1221), f14631, f12475, (G.d f1825), (G.c f1411), f14633, f12476, (G.c f1462), (G.d f14430), f12477, (G.d f14423), g12470, (G.d f818), (G.c f1824), (G.c f1815), f14705, f12552, (G.c f1826), (G.d f14434), f12553, (G.d f14427), (G.d f12540), (G.d f832), (G.c f1840), (G.d f14435), f12577, (G.d f14428), (G.d f12575), (G.d f835), (G.d f14338), (G.d f12580), (G.d f838), (G.d f820)⟩
    have f12582 : G.Pos (G.R b) (G.R f) y := G.rotP rfl rfl (G.cube y).symm g12581
    have f12583 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R y) := G.rotP rfl rfl rfl f12582
    have g12584 : G.Pos b y (G.R f) := by
      rcases G.gp mb (G.memR mf) my (Dis.n01 disbf) (Dis.n00 disby) (Dis.n10 disfy) with h | h
      · exfalso
        have f13893 : G.Pos (G.R b) (G.R (G.R f)) (G.R y) := G.rotP rfl rfl rfl h
        have f13894 : G.Pos b a y := G.gpm h (G.c hab.t1) f89 (G.c f12471) f133
        have f13922 : G.Pos (G.R (G.R b)) f (G.R (G.R y)) := G.rotP rfl (G.cube f).symm rfl f13893
        have f13951 : G.Pos a y u := G.gpp (G.c f13894) cu.c2 h12467 cu.c1 hab.t1
        have f13956 : G.Pos a y f := G.gpp (G.c f13894) cf.d3 h12467 (G.d f60) hab.t1
        have f14124 : G.Pos f (G.R (G.R y)) a := G.gpp (G.c f13922) (G.c f60) (G.c g12581) (G.c f946) (G.c f972)
        have f14252 : G.Pos a u (G.R (G.R y)) := G.gpm (G.d f14124) f13951 luf.u0 (G.d f1853) f13956
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨f1368, (G.d f1464), f1476, f940, f14252, (G.d f1760), (G.d f1761), (G.c f1221), f12475, (G.d f1825), (G.c f1411), f12476, (G.c f1462), f12477, g12470, (G.c f1621), (G.c f1631), (G.c f1550), f12518, (G.c f1726), (G.c f1721), f12519, (G.c f1730), f12520, (G.d f12508), (G.c f1824), (G.c f1815), f12552, (G.c f1826), f12553, (G.d f12540), (G.c f1840), f12577, (G.d f12575), (G.d f12580)⟩
      · exact h
    have f12585 : G.Pos (G.R b) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl g12584
    have f12586 : G.Pos b y (G.R b) := G.gpp (G.c f12471) (G.d f897) g12584 hab.t2 f133
    have f12596 : G.Pos (G.R (G.R b)) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm f12585
    have f12597 : G.Pos (G.R b) (G.R y) (G.R (G.R b)) := G.gpp (G.c f12478) (G.c f1731) f12585 f82 f692
    have f12607 : G.Pos b (G.R b) (G.R (G.R y)) := G.gpm g12581 f12586 cf.d2 (G.d f1856) g12578
    have f12616 : G.Pos (G.R (G.R b)) (G.R (G.R y)) b := G.gpp (G.c g12470) (G.d f972) f12596 f925 (G.d f946)
    have f12627 : G.Pos (G.R (G.R b)) b (G.R y) := G.gpq f1463 (G.d f12597) f12583 (G.c f844) (G.d f1731)
    have f12634 : G.Pos b (G.R (G.R a)) (G.R (G.R y)) := G.gpq (G.d f84) (G.d f12616) f12607 (G.d f1261) (G.d f844)
    have g12644 : G.Pos u (G.R u) (G.R y) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exact h
      · exfalso
        have f13510 : G.Pos (G.R u) (G.R a) (G.R y) := G.gpm (G.d h) (G.c f95) (G.c f206) (G.c f12485) (G.c f924)
        have f13511 : G.Pos (G.R u) b (G.R y) := G.gpq (G.c f137) f13510 (G.d h) (G.c f124) (G.c f206)
        have f13517 : G.Pos (G.R u) d (G.R y) := G.gpq (G.d qud.t1) f13510 (G.d h) (G.d lud.v1) (G.c f206)
        have f13519 : G.Pos (G.R u) e (G.R y) := G.gpq (G.d que.t1) f13510 (G.d h) (G.d lue.v1) (G.c f206)
        have f13521 : G.Pos (G.R u) f (G.R y) := G.gpq (G.d quf.t1) f13510 (G.d h) (G.d luf.v1) (G.c f206)
        have f13614 : G.Pos b (G.R y) (G.R (G.R a)) := G.gpp (G.c f13511) (G.d f1261) (G.c f12627) f136 f948
        have f13615 : G.Pos b (G.R y) d := G.gpp (G.c f13511) f135 f13614 rud.v0 f136
        have f13617 : G.Pos b (G.R y) e := G.gpp (G.c f13511) f152 f13614 rue.v0 f136
        have f13619 : G.Pos b (G.R y) f := G.gpp (G.c f13511) f153 f13614 ruf.v0 f136
        have f13624 : G.Pos (G.R y) (G.R (G.R a)) d := G.gpp (G.d f12485) (G.c f13615) (G.c f13614) (G.d f13517) (G.d f13511)
        have f13625 : G.Pos (G.R y) (G.R (G.R a)) e := G.gpp (G.d f12485) (G.c f13617) (G.c f13614) (G.d f13519) (G.d f13511)
        have f13664 : G.Pos d e (G.R y) := G.gpn (G.d f13624) (G.d bude.v0) (G.c f13517) f142 f139
        have f13665 : G.Pos d f (G.R y) := G.gpn (G.d f13624) (G.d budf.v0) (G.c f13517) f143 f139
        have f13666 : G.Pos e f (G.R y) := G.gpn (G.d f13625) (G.d buef.v0) (G.c f13519) f184 f181
        exact G.no7 mb my (G.memR my) (G.memR mu) md me mf
          ⟨(G.d tb.t0), g12500, f12523, g12572, g12578, (G.c f13511), f13615, f13617, f13619, rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, tu.t1, td.t0, te.t0, tf.t0, (G.d f12505), (G.d f12506), (G.d f12507), (G.d f12538), (G.d f12539), (G.d f12574), (G.d f13517), (G.d f13519), (G.d f13521), (G.d f13664), (G.d f13665), (G.d f13666), (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
    have f12645 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl g12644
    have f12652 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R y)) := G.gpq (G.c f12485) f12645 (G.d f822) (G.d f1056) (G.c f12509)
    have g12674 : G.Pos u (G.R u) (G.R (G.R y)) := by
      rcases G.gp mu (G.memR mu) (G.memR (G.memR my)) (rne01 nu) (Dis.n02 disuy) (Dis.n12 disuy) with h | h
      · exact h
      · exfalso
        have f13236 : G.Pos u a (G.R (G.R y)) := G.gpm (G.d f12493) (G.c f220) (G.c f1004) h f924
        have f13238 : G.Pos u (G.R (G.R y)) b := G.gpn (G.d f1267) h (G.d f137) (G.d f12493) f924
        have f13239 : G.Pos u (G.R (G.R y)) v := G.gpn f1276 h quv.t1 (G.d f12493) f924
        have f13240 : G.Pos u (G.R (G.R y)) w := G.gpn f1277 h quw.t1 (G.d f12493) f924
        have f13243 : G.Pos u (G.R (G.R y)) f := G.gpn (G.c f1271) h quf.t1 (G.d f12493) f924
        have f13270 : G.Pos a (G.R (G.R y)) b := G.gpn f1240 (G.c f13236) cu.c1 (G.d f12469) f1004
        have f13271 : G.Pos a (G.R (G.R y)) v := G.gpn f1003 (G.c f13236) luv.u0 (G.d f12469) f1004
        have f13272 : G.Pos a (G.R (G.R y)) w := G.gpn f1093 (G.c f13236) luw.u0 (G.d f12469) f1004
        have f13275 : G.Pos a (G.R (G.R y)) f := G.gpn f1241 (G.c f13236) luf.u0 (G.d f12469) f1004
        have f13283 : G.Pos b v (G.R (G.R y)) := G.gpq f1268 (G.d f13238) f12634 (G.c ruv.u0) f1267
        have f13284 : G.Pos b w (G.R (G.R y)) := G.gpq f1269 (G.d f13238) f12634 (G.c ruw.u0) f1267
        have f13300 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d buvw.u0) (G.d f12496) (G.d f13239) f1283 (G.c f1276)
        have f13302 : G.Pos v (G.R (G.R y)) f := G.gpm (G.d buvf.u0) (G.d f12496) (G.d f13239) (G.c f1273) (G.c f1276)
        have f13305 : G.Pos w (G.R (G.R y)) f := G.gpm (G.d buwf.u0) (G.d f12499) (G.d f13240) (G.c f1275) (G.c f1277)
        exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
          ⟨f13270, f13275, f13272, f13271, (G.c f13236), (G.d f60), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g12581), (G.d f13284), (G.d f13283), (G.c f13238), (G.c f13305), (G.c f13302), (G.c f13243), (G.c f13300), (G.c f13240), (G.c f13239), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f12683 : G.Pos (G.R u) (G.R (G.R y)) (G.R a) := G.gpq f12652 (G.c f206) (G.c f95) (G.c g12674) (G.c f924)
    have f12684 : G.Pos (G.R u) (G.R (G.R y)) b := G.gpp (G.c g12674) (G.c f124) f12683 (G.c f137) (G.c f206)
    have f12761 : G.Pos b e (G.R (G.R y)) := G.gpq rue.v0 f12634 (G.d f12684) f152 f136
    have g12887 : G.Pos u (G.R (G.R y)) v := by
      rcases G.gp mu mv (G.memR (G.memR my)) (Dis.n00 disuv) (Dis.n02 disuy) (Dis.n02 disvy) with h | h
      · exfalso
        have f13159 : G.Pos u (G.R (G.R y)) a := G.gpm (G.c f1004) h (G.d f12493) (G.d luv.u0) f1276
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨f1368, (G.d f1464), f1476, f940, (G.d f13159), (G.d f1760), (G.d f1761), (G.c f1221), f12475, (G.d f1825), (G.c f1411), f12476, (G.c f1462), f12477, g12470, (G.c f1621), (G.c f1631), (G.c f1550), f12518, (G.c f1726), (G.c f1721), f12519, (G.c f1730), f12520, (G.d f12508), (G.c f1824), (G.c f1815), f12552, (G.c f1826), f12553, (G.d f12540), (G.c f1840), f12577, (G.d f12575), (G.d f12580)⟩
      · exact h
    have f12889 : G.Pos u (G.R (G.R y)) b := G.gpn (G.d f1267) g12887 ruv.u0 (G.d f12493) f1276
    have f12890 : G.Pos u (G.R (G.R y)) w := G.gpn f1277 g12887 buvw.u0 (G.d f12493) f1276
    have f12891 : G.Pos u (G.R (G.R y)) e := G.gpn (G.c f1270) g12887 buve.u0 (G.d f12493) f1276
    have f12893 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d ruv.u0) (G.d f12496) (G.d g12887) (G.d f1268) (G.c f1276)
    have f12894 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d buvw.u0) (G.d f12496) (G.d g12887) f1283 (G.c f1276)
    have f12896 : G.Pos v (G.R (G.R y)) e := G.gpm (G.d buve.u0) (G.d f12496) (G.d g12887) (G.c f1272) (G.c f1276)
    have f12908 : G.Pos b w (G.R (G.R y)) := G.gpq f1269 (G.d f12889) f12634 (G.c ruw.u0) f1267
    have f12923 : G.Pos w (G.R (G.R y)) e := G.gpm (G.d buwe.u0) (G.d f12499) (G.d f12890) (G.c f1274) (G.c f1277)
    have g12998 : G.Pos a (G.R a) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR ma) (G.memR (G.memR my)) (rne01 na) (Dis.n02 disay) (Dis.n12 disay) with h | h
      · exact h
      · exfalso
        have f13115 : G.Pos a (G.R (G.R y)) b := G.gpn f1240 h hab.t1 (G.d f12469) (G.d f172)
        have f13116 : G.Pos a (G.R (G.R y)) u := G.gpn f1004 h cu.c2 (G.d f12469) (G.d f172)
        have f13117 : G.Pos a (G.R (G.R y)) v := G.gpn f1003 h cv.c2 (G.d f12469) (G.d f172)
        have f13118 : G.Pos a (G.R (G.R y)) w := G.gpn f1093 h cw.c2 (G.d f12469) (G.d f172)
        have f13120 : G.Pos a (G.R (G.R y)) e := G.gpn f1129 h ce.d3 (G.d f12469) (G.d f172)
        exact G.no7 ma (G.memR (G.memR my)) mb me mw mv mu
          ⟨f13115, f13120, f13118, f13117, f13116, (G.d f59), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f12761), (G.d f12908), (G.c f12893), (G.c f12889), (G.c f12923), (G.c f12896), (G.c f12891), (G.c f12894), (G.c f12890), (G.c g12887), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
    have g13046 : G.Pos a (G.R (G.R y)) b := by
      rcases G.gp ma mb (G.memR (G.memR my)) (Dis.n00 disab) (Dis.n02 disay) (Dis.n02 disby) with h | h
      · exfalso
        have f13074 : G.Pos a u (G.R (G.R y)) := G.gpq cu.c1 g12998 h cu.c2 hab.t1
        have f13075 : G.Pos a v (G.R (G.R y)) := G.gpq cv.c1 g12998 h cv.c2 hab.t1
        have f13076 : G.Pos a w (G.R (G.R y)) := G.gpq cw.c1 g12998 h cw.c2 hab.t1
        have f13078 : G.Pos a e (G.R (G.R y)) := G.gpq (G.d f59) g12998 h ce.d3 hab.t1
        exact G.no7 ma mb me mw mv mu (G.memR (G.memR my))
          ⟨(G.d f59), cw.c1, cv.c1, cu.c1, h, lwe.u0, lve.u0, lue.u0, f13078, lvw.u0, luw.u0, f13076, luv.u0, f13075, f13074, (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), f12761, (G.c rvw.u0), (G.c ruw.u0), f12908, (G.c ruv.u0), (G.d f12893), (G.d f12889), (G.c bvwe.u0), (G.c buwe.u0), (G.d f12923), (G.c buve.u0), (G.d f12896), (G.d f12891), (G.c buvw.u0), (G.d f12894), (G.d f12890), (G.d g12887)⟩
      · exact h
    rcases G.gp ma mu (G.memR (G.memR my)) (Dis.n00 disau) (Dis.n02 disay) (Dis.n02 disuy) with h | h
    · exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
        ⟨f1368, (G.d f1464), f1476, f940, h, (G.d f1760), (G.d f1761), (G.c f1221), f12475, (G.d f1825), (G.c f1411), f12476, (G.c f1462), f12477, g12470, (G.c f1621), (G.c f1631), (G.c f1550), f12518, (G.c f1726), (G.c f1721), f12519, (G.c f1730), f12520, (G.d f12508), (G.c f1824), (G.c f1815), f12552, (G.c f1826), f12553, (G.d f12540), (G.c f1840), f12577, (G.d f12575), (G.d f12580)⟩
    · have f13057 : G.Pos a (G.R (G.R y)) v := G.gpn cv.c2 h luv.u0 g12998 cu.c2
      have f13058 : G.Pos a (G.R (G.R y)) w := G.gpn cw.c2 h luw.u0 g12998 cu.c2
      have f13060 : G.Pos a (G.R (G.R y)) e := G.gpn ce.d3 h lue.u0 g12998 cu.c2
      exact G.no7 ma (G.memR (G.memR my)) mb me mw mv mu
        ⟨g13046, f13060, f13058, f13057, h, (G.d f59), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f12761), (G.d f12908), (G.c f12893), (G.c f12889), (G.c f12923), (G.c f12896), (G.c f12891), (G.c f12894), (G.c f12890), (G.c g12887), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩

end ErdosSzekeres.CapOrbit
