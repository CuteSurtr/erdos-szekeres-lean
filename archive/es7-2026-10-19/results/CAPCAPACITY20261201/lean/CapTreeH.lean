import CapTreeBase

/-!
# Case trees (generated)

The tree was found by a search program; every step below is an explicit term checked by the kernel.
-/

set_option maxRecDepth 4000

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Two hull orbits, three orbits in each cap in hull order DCCDDC, and an orbit containing all eight force a convex heptagon. Case tree with 38 leaves. -/
theorem par33_DCCDDC (G : HullGeo Pt) {a b u v w d e f y : Pt}
    (ma : G.mem a) (mb : G.mem b) (mu : G.mem u) (mv : G.mem v) (mw : G.mem w) (md : G.mem d) (me : G.mem e) (mf : G.mem f) (my : G.mem y)
    (disab : Dis G.toGeo a b) (disau : Dis G.toGeo a u) (disad : Dis G.toGeo a d) (disae : Dis G.toGeo a e) (disaf : Dis G.toGeo a f) (disay : Dis G.toGeo a y) (disbu : Dis G.toGeo b u) (disbv : Dis G.toGeo b v) (disbw : Dis G.toGeo b w) (disbd : Dis G.toGeo b d) (disbe : Dis G.toGeo b e) (disby : Dis G.toGeo b y) (disuv : Dis G.toGeo u v) (disud : Dis G.toGeo u d) (disuy : Dis G.toGeo u y) (disvy : Dis G.toGeo v y) (diswy : Dis G.toGeo w y) (disdy : Dis G.toGeo d y) (disey : Dis G.toGeo e y) (disfy : Dis G.toGeo f y)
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
    (ldu : Sup G.toGeo a u d)
    (rdu : Sup G.toGeo b d u)
    (qdu : Hx G.toGeo u d)
    (bduv : Sup G.toGeo v d u)
    (bdue : Sup G.toGeo e d u)
    (bduf : Sup G.toGeo f d u)
    (bduw : Sup G.toGeo w d u)
    (ldv : Sup G.toGeo a v d)
    (rdv : Sup G.toGeo b d v)
    (qdv : Hx G.toGeo v d)
    (bdve : Sup G.toGeo e d v)
    (bdvf : Sup G.toGeo f d v)
    (bdvw : Sup G.toGeo w d v)
    (lde : Sup G.toGeo a e d)
    (rde : Sup G.toGeo b d e)
    (qde : Hx G.toGeo e d)
    (bdef : Sup G.toGeo f d e)
    (bdew : Sup G.toGeo w d e)
    (ldf : Sup G.toGeo a f d)
    (rdf : Sup G.toGeo b d f)
    (qdf : Hx G.toGeo f d)
    (bdfw : Sup G.toGeo w d f)
    (ldw : Sup G.toGeo a w d)
    (rdw : Sup G.toGeo b d w)
    (qdw : Hx G.toGeo w d)
    (luv : Sup G.toGeo a v u)
    (ruv : Sup G.toGeo u b v)
    (quv : Hx G.toGeo u v)
    (buve : Sup G.toGeo u e v)
    (buvf : Sup G.toGeo u f v)
    (buvw : Sup G.toGeo u w v)
    (lue : Sup G.toGeo a e u)
    (rue : Sup G.toGeo u b e)
    (que : Hx G.toGeo u e)
    (buef : Sup G.toGeo u f e)
    (buew : Sup G.toGeo u w e)
    (luf : Sup G.toGeo a f u)
    (ruf : Sup G.toGeo u b f)
    (quf : Hx G.toGeo u f)
    (bufw : Sup G.toGeo u w f)
    (luw : Sup G.toGeo a w u)
    (ruw : Sup G.toGeo u b w)
    (quw : Hx G.toGeo u w)
    (lve : Sup G.toGeo a e v)
    (rve : Sup G.toGeo v b e)
    (qve : Hx G.toGeo v e)
    (bvef : Sup G.toGeo v f e)
    (bvew : Sup G.toGeo v w e)
    (lvf : Sup G.toGeo a f v)
    (rvf : Sup G.toGeo v b f)
    (qvf : Hx G.toGeo v f)
    (bvfw : Sup G.toGeo v w f)
    (lvw : Sup G.toGeo a w v)
    (rvw : Sup G.toGeo v b w)
    (qvw : Hx G.toGeo v w)
    (lef : Sup G.toGeo a f e)
    (ref : Sup G.toGeo b e f)
    (qef : Hx G.toGeo f e)
    (befw : Sup G.toGeo w e f)
    (lew : Sup G.toGeo a w e)
    (rew : Sup G.toGeo b e w)
    (qew : Hx G.toGeo w e)
    (lfw : Sup G.toGeo a w f)
    (rfw : Sup G.toGeo b f w)
    (qfw : Hx G.toGeo w f)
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
  have f4 : G.Pos a d G.O := G.gpq ldu.u0 (G.c na) f1 cd.d3 cu.c2
  have f5 : G.Pos a e G.O := G.gpq lew.u0 (G.c na) f3 ce.d3 cw.c2
  have f6 : G.Pos a f G.O := G.gpq lfw.u0 (G.c na) f3 cf.d3 cw.c2
  have f7 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f8 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f9 : G.Pos (G.R a) G.O f := G.gpp (G.d na) (G.c cf.d1) (G.d hab.o2) (G.d cf.d3) (G.d hab.t1)
  have f10 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c lue.v0) f8 (G.d cu.c2) (G.d ce.d3)
  have f11 : G.Pos (G.R a) G.O v := G.gpp (G.d na) (G.c lve.v0) f8 (G.d cv.c2) (G.d ce.d3)
  have f13 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f14 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f15 : G.Pos b d G.O := G.gpq cd.d1 (G.c nb) (G.c hab.o2) cd.d2 hab.t2
  have f16 : G.Pos b e G.O := G.gpq ce.d1 (G.c nb) (G.c hab.o2) ce.d2 hab.t2
  have f17 : G.Pos b f G.O := G.gpq cf.d1 (G.c nb) (G.c hab.o2) cf.d2 hab.t2
  have f18 : G.Pos G.O (G.R u) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl nu
  have f19 : G.Pos u (G.R u) a := G.gpq qdu.t1 (G.c f1) (G.c ldu.u0) (G.c nu) (G.c qdu.o1)
  have f20 : G.Pos u (G.R a) (G.R u) := G.gpp ldu.v0 (G.c nu) (G.d f10) qdu.t1 (G.c qdu.o1)
  have f21 : G.Pos G.O (G.R v) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl nv
  have f22 : G.Pos v (G.R v) a := G.gpq quv.t2 (G.c f2) (G.c luv.u1) (G.c nv) (G.c quv.o2)
  have f24 : G.Pos v (G.R v) u := G.gpq quv.t2 (G.d quv.o1) (G.c quv.t1) (G.c nv) (G.c quv.o2)
  have f25 : G.Pos (G.R v) G.O (G.R u) := G.gpp (G.d nv) (G.c bduv.v1) (G.d qdv.o2) (G.d quv.t2) (G.d qdv.t1)
  have f26 : G.Pos G.O (G.R w) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl nw
  have f31 : G.Pos (G.R w) G.O (G.R u) := G.gpp (G.d nw) (G.c bduw.v1) (G.d qdw.o2) (G.d quw.t2) (G.d qdw.t1)
  have f33 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f34 : G.Pos d (G.R d) b := G.gpq qdu.t2 (G.c f15) (G.c rdu.u1) (G.c nd) (G.c qdu.o2)
  have f35 : G.Pos d (G.R d) v := G.gpp (G.c nd) (G.c rdv.u0) f34 (G.d qdv.o1) (G.c f15)
  have f36 : G.Pos d (G.R d) w := G.gpp (G.c nd) (G.c rdw.u0) f34 (G.d qdw.o1) (G.c f15)
  have f37 : G.Pos d (G.R d) e := G.gpp (G.c nd) (G.c rde.u0) f34 (G.d qde.o1) (G.c f15)
  have f39 : G.Pos d (G.R d) u := G.gpq qdu.t2 (G.d qdu.o1) (G.c qdu.t1) (G.c nd) (G.c qdu.o2)
  have f41 : G.Pos e (G.R e) a := G.gpq que.t2 (G.c f5) (G.c lue.u1) (G.c ne) (G.c que.o2)
  have f42 : G.Pos e (G.R e) v := G.gpp (G.c ne) (G.c lve.u0) f41 (G.d qve.o1) (G.c f5)
  have f43 : G.Pos e (G.R a) (G.R e) := G.gpp lue.v1 (G.c ne) (G.d f8) que.t2 (G.c que.o2)
  have f44 : G.Pos e (G.R e) b := G.gpq qew.t2 (G.c f16) (G.c rew.u1) (G.c ne) (G.c qew.o2)
  have f45 : G.Pos e (G.R e) f := G.gpp (G.c ne) (G.c ref.u0) f44 (G.d qef.o1) (G.c f16)
  have f51 : G.Pos f (G.R f) a := G.gpq quf.t2 (G.c f6) (G.c luf.u1) (G.c nf) (G.c quf.o2)
  have f52 : G.Pos f (G.R f) v := G.gpp (G.c nf) (G.c lvf.u0) f51 (G.d qvf.o1) (G.c f6)
  have f53 : G.Pos f (G.R a) (G.R f) := G.gpp luf.v1 (G.c nf) (G.d f9) quf.t2 (G.c quf.o2)
  have f54 : G.Pos f (G.R f) b := G.gpq qfw.t2 (G.c f17) (G.c rfw.u1) (G.c nf) (G.c qfw.o2)
  have f56 : G.Pos f (G.R f) w := G.gpq qfw.t2 (G.d qfw.o1) (G.c qfw.t1) (G.c nf) (G.c qfw.o2)
  have f60 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f61 : G.Pos a b d := G.gpp cu.c1 f4 (G.c hab.o1) ldu.u0 f1
  have f62 : G.Pos a b e := G.gpp cw.c1 f5 (G.c hab.o1) lew.u0 f3
  have f63 : G.Pos a b f := G.gpp cw.c1 f6 (G.c hab.o1) lfw.u0 f3
  have f64 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f65 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f60) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f66 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f60) (G.c cd.d1) (G.c hab.t2) f7 (G.d hab.o2)
  have f67 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f60) (G.c ce.d1) (G.c hab.t2) f8 (G.d hab.o2)
  have f69 : G.Pos (G.R a) u b := G.gpq f10 (G.c ce.d1) (G.d hab.o2) (G.c lue.v0) f8
  have f70 : G.Pos (G.R a) v b := G.gpq f11 (G.c ce.d1) (G.d hab.o2) (G.c lve.v0) f8
  have f71 : G.Pos G.O d (G.R b) := G.gpq (G.d f15) f60 nb (G.c f7) hab.o2
  have f74 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f75 : G.Pos a u (G.R b) := G.gpq cu.c1 (G.d f65) (G.d f14) cu.c2 hab.t1
  have f76 : G.Pos a v (G.R b) := G.gpq cv.c1 (G.d f65) (G.d f14) cv.c2 hab.t1
  have f77 : G.Pos a w (G.R b) := G.gpq cw.c1 (G.d f65) (G.d f14) cw.c2 hab.t1
  have f78 : G.Pos a d (G.R b) := G.gpq f61 (G.d f65) (G.d f14) cd.d3 hab.t1
  have f79 : G.Pos a e (G.R b) := G.gpq f62 (G.d f65) (G.d f14) ce.d3 hab.t1
  have f80 : G.Pos a f (G.R b) := G.gpq f63 (G.d f65) (G.d f14) cf.d3 hab.t1
  have f81 : G.Pos (G.R a) (G.R b) u := G.gpp f65 f69 (G.c hab.t2) (G.d cu.c2) (G.d hab.t1)
  have f83 : G.Pos b (G.R a) w := G.gpp cd.d1 (G.c cw.c1) (G.c hab.t1) rdw.u0 (G.c f61)
  have f84 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f85 : G.Pos (G.R a) (G.R b) w := G.gpp f65 (G.c f83) (G.c hab.t2) (G.d cw.c2) (G.d hab.t1)
  have f86 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f74 (G.d hab.o2) (G.c hab.t2) (G.c f0) (G.c f60)
  have f87 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f64) (G.d hab.t2) (G.c f74) (G.d nb) (G.d f60)
  have f88 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f89 : G.Pos b (G.R v) a := G.gpq rdv.u1 (G.c cu.c1) (G.c f61) (G.c ruv.u1) rdu.u0
  have f90 : G.Pos b (G.R e) a := G.gpq rve.v1 (G.c cu.c1) f89 (G.c rue.u1) (G.c ruv.u1)
  have f91 : G.Pos b (G.R (G.R e)) a := G.gpq rve.v2 (G.c cu.c1) f89 (G.c rue.u2) (G.c ruv.u1)
  have f92 : G.Pos b (G.R f) a := G.gpq rvf.v1 (G.c cu.c1) f89 (G.c ruf.u1) (G.c ruv.u1)
  have f93 : G.Pos b (G.R (G.R f)) a := G.gpq rvf.v2 (G.c cu.c1) f89 (G.c ruf.u2) (G.c ruv.u1)
  have f94 : G.Pos b (G.R (G.R v)) a := G.gpq rdv.u2 (G.c cu.c1) (G.c f61) (G.c ruv.u2) rdu.u0
  have f95 : G.Pos b (G.R w) a := G.gpq rdw.u1 (G.c cu.c1) (G.c f61) (G.c ruw.u1) rdu.u0
  have f96 : G.Pos b (G.R (G.R w)) a := G.gpq rdw.u2 (G.c cu.c1) (G.c f61) (G.c ruw.u2) rdu.u0
  have f97 : G.Pos u (G.R v) a := G.gpm (G.c ldu.u0) ruv.u1 (G.d bduv.v0) (G.d cu.c1) (G.d rdu.u0)
  have f98 : G.Pos u (G.R w) a := G.gpm (G.c ldu.u0) ruw.u1 (G.d bduw.v0) (G.d cu.c1) (G.d rdu.u0)
  have f99 : G.Pos u e (G.R w) := G.gpm ruw.u1 (G.d lue.u0) rue.u0 f98 (G.d cu.c1)
  have f100 : G.Pos u f (G.R w) := G.gpm ruw.u1 (G.d luf.u0) ruf.u0 f98 (G.d cu.c1)
  have f101 : G.Pos u (G.R e) a := G.gpm (G.c ldu.u0) rue.u1 (G.d bdue.v0) (G.d cu.c1) (G.d rdu.u0)
  have f102 : G.Pos u (G.R f) a := G.gpm (G.c ldu.u0) ruf.u1 (G.d bduf.v0) (G.d cu.c1) (G.d rdu.u0)
  have f103 : G.Pos u e (G.R f) := G.gpm ruf.u1 (G.d lue.u0) rue.u0 f102 (G.d cu.c1)
  have f104 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f105 : G.Pos u (G.R a) (G.R v) := G.gpp ldu.v0 f97 (G.c cu.c2) (G.d bduv.v0) (G.c ldu.u0)
  have f106 : G.Pos u (G.R a) (G.R w) := G.gpp ldu.v0 f98 (G.c cu.c2) (G.d bduw.v0) (G.c ldu.u0)
  have f107 : G.Pos u (G.R a) (G.R e) := G.gpp ldu.v0 f101 (G.c cu.c2) (G.d bdue.v0) (G.c ldu.u0)
  have f108 : G.Pos u (G.R a) (G.R f) := G.gpp ldu.v0 f102 (G.c cu.c2) (G.d bduf.v0) (G.c ldu.u0)
  have f109 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f110 : G.Pos (G.R a) (G.R b) (G.R v) := G.rotP rfl rfl rfl cv.c1
  have f111 : G.Pos a v (G.R w) := G.gpq cv.c1 (G.d f98) (G.d f95) luv.u0 cu.c1
  have f112 : G.Pos a v (G.R e) := G.gpq cv.c1 (G.d f101) (G.d f90) luv.u0 cu.c1
  have f113 : G.Pos a v (G.R f) := G.gpq cv.c1 (G.d f102) (G.d f92) luv.u0 cu.c1
  have f114 : G.Pos a e (G.R w) := G.gpq f62 f111 (G.d f95) lve.u0 cv.c1
  have f116 : G.Pos a e (G.R f) := G.gpq f62 f113 (G.d f92) lve.u0 cv.c1
  have f117 : G.Pos b (G.R u) a := G.gpq rdu.u1 (G.c cv.c1) (G.c f61) ruv.v0 rdv.u0
  have f118 : G.Pos b (G.R v) v := G.gpp rvw.v0 (G.c cv.c1) f89 (G.c rvw.u0) (G.c cw.c1)
  have f119 : G.Pos v (G.R w) u := G.gpn (G.d ruv.u0) (G.c f111) (G.c luv.u0) rvw.u1 (G.d cv.c1)
  have f120 : G.Pos v (G.R e) u := G.gpn (G.d ruv.u0) (G.c f112) (G.c luv.u0) rve.u1 (G.d cv.c1)
  have f121 : G.Pos v (G.R f) u := G.gpn (G.d ruv.u0) (G.c f113) (G.c luv.u0) rvf.u1 (G.d cv.c1)
  have f122 : G.Pos v e (G.R w) := G.gpm rvw.u1 (G.d lve.u0) rve.u0 (G.c f111) (G.d cv.c1)
  have f123 : G.Pos v f (G.R w) := G.gpm rvw.u1 (G.d lvf.u0) rvf.u0 (G.c f111) (G.d cv.c1)
  have f124 : G.Pos v e (G.R f) := G.gpm rvf.u1 (G.d lve.u0) rve.u0 (G.c f113) (G.d cv.c1)
  have f125 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f127 : G.Pos v (G.R a) (G.R e) := G.gpp ldv.v0 (G.c f112) (G.c cv.c2) (G.d bdve.v0) (G.c ldv.u0)
  have f128 : G.Pos v (G.R a) (G.R f) := G.gpp ldv.v0 (G.c f113) (G.c cv.c2) (G.d bdvf.v0) (G.c ldv.u0)
  have f129 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f130 : G.Pos (G.R a) (G.R b) (G.R w) := G.rotP rfl rfl rfl cw.c1
  have f131 : G.Pos b (G.R u) u := G.gpp ruw.v0 (G.c cu.c1) f117 (G.c ruw.u0) (G.c cw.c1)
  have f132 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f133 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f134 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f135 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f0) (G.c cd.d1) f86 f7 (G.d hab.o2)
  have f136 : G.Pos b (G.R a) (G.R u) := G.gpp cd.d1 f117 (G.c hab.t1) rdu.u1 (G.c f61)
  have f137 : G.Pos b (G.R a) (G.R v) := G.gpp cd.d1 f89 (G.c hab.t1) rdv.u1 (G.c f61)
  have f138 : G.Pos b (G.R a) (G.R (G.R v)) := G.gpp cd.d1 f94 (G.c hab.t1) rdv.u2 (G.c f61)
  have f139 : G.Pos b (G.R a) (G.R w) := G.gpp cd.d1 f95 (G.c hab.t1) rdw.u1 (G.c f61)
  have f140 : G.Pos b (G.R a) (G.R (G.R w)) := G.gpp cd.d1 f96 (G.c hab.t1) rdw.u2 (G.c f61)
  have f142 : G.Pos b (G.R a) (G.R (G.R e)) := G.gpp cd.d1 f91 (G.c hab.t1) rde.u2 (G.c f61)
  have f143 : G.Pos b (G.R a) (G.R f) := G.gpp cd.d1 f92 (G.c hab.t1) rdf.u1 (G.c f61)
  have f144 : G.Pos b (G.R a) (G.R (G.R f)) := G.gpp cd.d1 f93 (G.c hab.t1) rdf.u2 (G.c f61)
  have f145 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f87) (G.d f86) cd.d2 hab.t2
  have f146 : G.Pos d (G.R (G.R a)) u := G.gpn (G.d ldu.v0) (G.c f145) (G.c rdu.u0) (G.d f135) (G.d cd.d1)
  have f147 : G.Pos d (G.R (G.R a)) v := G.gpn (G.d ldv.v0) (G.c f145) (G.c rdv.u0) (G.d f135) (G.d cd.d1)
  have f148 : G.Pos d (G.R (G.R a)) w := G.gpn (G.d ldw.v0) (G.c f145) (G.c rdw.u0) (G.d f135) (G.d cd.d1)
  have f149 : G.Pos d (G.R (G.R a)) e := G.gpn (G.d lde.v0) (G.c f145) (G.c rde.u0) (G.d f135) (G.d cd.d1)
  have f151 : G.Pos d (G.R a) (G.R u) := G.gpn (G.c rdu.u1) (G.d f7) (G.c qdu.o2) (G.d cd.d1) (G.c f15)
  have f152 : G.Pos d (G.R a) (G.R v) := G.gpn (G.c rdv.u1) (G.d f7) (G.c qdv.o2) (G.d cd.d1) (G.c f15)
  have f153 : G.Pos d (G.R a) (G.R w) := G.gpn (G.c rdw.u1) (G.d f7) (G.c qdw.o2) (G.d cd.d1) (G.c f15)
  have f154 : G.Pos d (G.R a) (G.R d) := G.gpn f34 (G.d f7) (G.c nd) (G.d cd.d1) (G.c f15)
  have f155 : G.Pos d (G.R a) (G.R e) := G.gpn (G.c rde.u1) (G.d f7) (G.c qde.o2) (G.d cd.d1) (G.c f15)
  have f156 : G.Pos d (G.R a) (G.R f) := G.gpn (G.c rdf.u1) (G.d f7) (G.c qdf.o2) (G.d cd.d1) (G.c f15)
  have f157 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f158 : G.Pos b (G.R u) (G.R (G.R a)) := G.gpq rdu.u1 (G.d f87) f145 (G.c f109) cd.d2
  have f159 : G.Pos b (G.R v) (G.R (G.R a)) := G.gpq rdv.u1 (G.d f87) f145 (G.c f129) cd.d2
  have f160 : G.Pos b (G.R w) (G.R (G.R a)) := G.gpq rdw.u1 (G.d f87) f145 (G.c f133) cd.d2
  have f161 : G.Pos b e (G.R (G.R a)) := G.gpq rde.u0 (G.d f87) f145 ce.d2 cd.d2
  have f163 : G.Pos b (G.R u) G.O := G.gpq rdu.u1 (G.c nb) f15 (G.c f109) cd.d2
  have f164 : G.Pos b (G.R v) G.O := G.gpq rdv.u1 (G.c nb) f15 (G.c f129) cd.d2
  have f165 : G.Pos b (G.R w) G.O := G.gpq rdw.u1 (G.c nb) f15 (G.c f133) cd.d2
  have f166 : G.Pos (G.R b) a (G.R u) := G.gpp (G.c f14) (G.c rdu.v1) (G.d f78) f109 (G.d cd.d2)
  have f167 : G.Pos (G.R b) a (G.R v) := G.gpp (G.c f14) (G.c rdv.v1) (G.d f78) f129 (G.d cd.d2)
  have f168 : G.Pos (G.R b) a (G.R w) := G.gpp (G.c f14) (G.c rdw.v1) (G.d f78) f133 (G.d cd.d2)
  have f169 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f87 (G.c f66) (G.c f74) (G.d cd.d2) (G.d hab.t2)
  have f170 : G.Pos (G.R b) (G.R (G.R a)) (G.R u) := G.gpp f87 (G.c rdu.v1) f169 f109 (G.d cd.d2)
  have f171 : G.Pos (G.R b) (G.R (G.R a)) (G.R v) := G.gpp f87 (G.c rdv.v1) f169 f129 (G.d cd.d2)
  have f172 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.gpp f87 (G.c rdw.v1) f169 f133 (G.d cd.d2)
  have f173 : G.Pos (G.R b) (G.R (G.R a)) e := G.gpp f87 (G.c rde.v0) f169 (G.d ce.d2) (G.d cd.d2)
  have f175 : G.Pos (G.R b) G.O (G.R u) := G.gpp (G.d nb) (G.c rdu.v1) (G.d f71) f109 (G.d cd.d2)
  have f177 : G.Pos (G.R b) G.O (G.R w) := G.gpp (G.d nb) (G.c rdw.v1) (G.d f71) f133 (G.d cd.d2)
  have f178 : G.Pos d (G.R b) (G.R d) := G.gpp rdu.v1 f34 (G.c cd.d2) qdu.t2 (G.c rdu.u1)
  have f179 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f180 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f0) (G.d cd.d3) f135 (G.d na) f7
  have f181 : G.Pos d (G.R u) a := G.gpq f151 (G.c f4) (G.c cd.d3) (G.c qdu.o2) (G.d f7)
  have f182 : G.Pos d (G.R v) a := G.gpq f152 (G.c f4) (G.c cd.d3) (G.c qdv.o2) (G.d f7)
  have f184 : G.Pos d (G.R d) a := G.gpq f154 (G.c f4) (G.c cd.d3) (G.c nd) (G.d f7)
  have f187 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f188 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f180 (G.c ce.d1) f86 (G.d ce.d3) (G.d hab.t1)
  have f189 : G.Pos (G.R a) (G.R (G.R a)) w := G.gpp f188 (G.c f83) f86 (G.c lew.v0) (G.c ce.d1)
  have f190 : G.Pos (G.R a) (G.R w) e := G.gpp f132 (G.c ce.d1) (G.c f139) f188 f86
  have f191 : G.Pos (G.R a) (G.R (G.R a)) f := G.gpp f188 (G.c cf.d1) f86 (G.c lef.v0) (G.c ce.d1)
  have f192 : G.Pos (G.R a) (G.R f) e := G.gpp (G.c f108) (G.c ce.d1) (G.c f143) (G.c lue.v0) f69
  have f193 : G.Pos (G.R a) (G.R w) f := G.gpp f190 (G.c cf.d1) (G.c f139) (G.c lef.v0) (G.c ce.d1)
  have f198 : G.Pos e (G.R u) (G.R b) := G.gpm (G.d f67) (G.d rue.v0) lue.v1 (G.c ce.d2) (G.d ce.d1)
  have f199 : G.Pos e (G.R v) (G.R b) := G.gpm (G.d f67) (G.d rve.v0) lve.v1 (G.c ce.d2) (G.d ce.d1)
  have f200 : G.Pos e (G.R u) (G.R w) := G.gpm (G.d f190) (G.d rue.v0) lue.v1 (G.c rew.u1) (G.d ce.d1)
  have f201 : G.Pos e (G.R u) (G.R f) := G.gpm (G.d f192) (G.d rue.v0) lue.v1 (G.c ref.u1) (G.d ce.d1)
  have f202 : G.Pos e (G.R v) (G.R w) := G.gpm (G.d f190) (G.d rve.v0) lve.v1 (G.c rew.u1) (G.d ce.d1)
  have f204 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f205 : G.Pos (G.R b) (G.R w) (G.R u) := G.gpq f133 (G.d f198) f109 (G.c rew.v1) (G.d ce.d2)
  have f206 : G.Pos (G.R b) f (G.R u) := G.gpq (G.d cf.d2) (G.d f198) f109 (G.c ref.v0) (G.d ce.d2)
  have f207 : G.Pos (G.R b) (G.R w) (G.R v) := G.gpq f133 (G.d f199) f129 (G.c rew.v1) (G.d ce.d2)
  have f209 : G.Pos e (G.R b) u := G.gpp rew.v1 (G.d rue.u0) (G.c ce.d2) (G.c f99) (G.c rew.u1)
  have f210 : G.Pos e (G.R b) v := G.gpp rew.v1 (G.d rve.u0) (G.c ce.d2) (G.c f122) (G.c rew.u1)
  have f211 : G.Pos e (G.R b) (G.R e) := G.gpp rew.v1 f44 (G.c ce.d2) qew.t2 (G.c rew.u1)
  have f212 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f213 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp f180 (G.c lue.v0) f188 (G.d cu.c2) (G.d ce.d3)
  have f214 : G.Pos (G.R a) (G.R u) a := G.gpp f104 (G.d ce.d3) (G.c lue.v1) f180 f188
  have f215 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp f180 (G.c lve.v0) f188 (G.d cv.c2) (G.d ce.d3)
  have f216 : G.Pos (G.R a) (G.R v) a := G.gpp f125 (G.d ce.d3) (G.c lve.v1) f180 f188
  have f217 : G.Pos (G.R a) (G.R w) a := G.gpp f132 (G.d ce.d3) f190 f180 f188
  have f218 : G.Pos (G.R a) (G.R d) a := G.gpp f179 (G.d ce.d3) (G.c lde.v1) f180 f188
  have f219 : G.Pos (G.R a) (G.R e) a := G.gpp f212 (G.d ce.d3) (G.c f43) f180 f188
  have f220 : G.Pos (G.R b) (G.R (G.R a)) (G.R f) := G.rotP rfl rfl rfl cf.d1
  have f225 : G.Pos f (G.R v) (G.R w) := G.gpm (G.d f193) (G.d rvf.v0) lvf.v1 (G.c rfw.u1) (G.d cf.d1)
  have f226 : G.Pos (G.R b) (G.R f) (G.R (G.R b)) := G.rotP rfl rfl rfl cf.d2
  have f228 : G.Pos f (G.R b) v := G.gpp rfw.v1 (G.d rvf.u0) (G.c cf.d2) (G.c f123) (G.c rfw.u1)
  have f229 : G.Pos f (G.R b) (G.R f) := G.gpp rfw.v1 f54 (G.c cf.d2) qfw.t2 (G.c rfw.u1)
  have f230 : G.Pos (G.R a) (G.R f) (G.R (G.R a)) := G.rotP rfl rfl rfl cf.d3
  have f231 : G.Pos (G.R a) (G.R f) a := G.gpp f230 (G.d cf.d3) (G.c f53) f180 f191
  have f232 : G.Pos (G.R a) (G.R u) (G.R d) := G.rotP rfl rfl rfl ldu.u0
  have f233 : G.Pos (G.R u) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldu.v0
  have f234 : G.Pos (G.R a) (G.R u) (G.R (G.R d)) := G.rotP rfl rfl rfl ldu.u1
  have f235 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R d)) := G.rotP rfl rfl rfl ldu.v1
  have f236 : G.Pos (G.R a) (G.R d) G.O := G.gpp f179 f10 (G.c ldu.v1) (G.c f0) f213
  have f237 : G.Pos (G.R a) (G.R d) b := G.gpq f232 f69 (G.c f136) (G.c ldu.v1) (G.c f20)
  have f238 : G.Pos (G.R a) (G.R b) (G.R d) := G.gpp f88 (G.c ldu.v1) f81 f232 (G.c f20)
  have f240 : G.Pos (G.R u) (G.R (G.R a)) d := G.rotP rfl rfl (G.cube d).symm ldu.v2
  have f241 : G.Pos (G.R a) (G.R (G.R d)) b := G.gpq f234 f69 (G.c f136) (G.c ldu.v2) (G.c f20)
  have f242 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp f88 (G.c ldu.v2) f81 f234 (G.c f20)
  have f243 : G.Pos (G.R b) (G.R d) (G.R u) := G.rotP rfl rfl rfl rdu.u0
  have f244 : G.Pos (G.R d) (G.R (G.R b)) (G.R u) := G.rotP rfl rfl rfl rdu.v0
  have f246 : G.Pos (G.R b) u (G.R v) := G.gpp (G.c f209) (G.c rdv.v1) (G.c rdu.v0) (G.d f199) (G.c rde.v0)
  have f247 : G.Pos u v (G.R b) := G.gpq buve.u0 (G.d rdu.v0) (G.d f209) (G.d bduv.u0) (G.d bdue.u0)
  have f248 : G.Pos (G.R b) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.u1
  have f249 : G.Pos (G.R u) (G.R v) a := G.gpn (G.c f181) (G.c ruv.v1) (G.c f117) (G.d bduv.v1) (G.d rdu.u1)
  have f250 : G.Pos (G.R u) (G.R w) a := G.gpn (G.c f181) (G.c ruw.v1) (G.c f117) (G.d bduw.v1) (G.d rdu.u1)
  have f253 : G.Pos (G.R u) (G.R a) (G.R v) := G.gpm (G.d bduv.v1) (G.d f136) (G.d f151) (G.c ruv.v1) (G.d rdu.u1)
  have f255 : G.Pos (G.R u) (G.R a) (G.R e) := G.gpm (G.d bdue.v1) (G.d f136) (G.d f151) (G.c rue.v1) (G.d rdu.u1)
  have f256 : G.Pos (G.R u) (G.R a) (G.R f) := G.gpm (G.d bduf.v1) (G.d f136) (G.d f151) (G.c ruf.v1) (G.d rdu.u1)
  have f259 : G.Pos (G.R u) (G.R e) (G.R (G.R a)) := G.gpn f240 (G.c rue.v1) (G.c f158) (G.d bdue.v1) (G.d rdu.u1)
  have f261 : G.Pos (G.R u) (G.R b) v := G.gpn (G.d bduv.u1) (G.d f109) (G.c ruv.v0) (G.d rdu.v1) (G.d rdu.u1)
  have f263 : G.Pos (G.R u) (G.R v) u := G.gpn (G.d qdu.t1) (G.c ruv.v1) (G.c f131) (G.d bduv.v1) (G.d rdu.u1)
  have f264 : G.Pos (G.R u) (G.R w) u := G.gpn (G.d qdu.t1) (G.c ruw.v1) (G.c f131) (G.d bduw.v1) (G.d rdu.u1)
  have f265 : G.Pos (G.R u) (G.R e) u := G.gpn (G.d qdu.t1) (G.c rue.v1) (G.c f131) (G.d bdue.v1) (G.d rdu.u1)
  have f267 : G.Pos (G.R u) (G.R w) v := G.gpn (G.d bduv.u1) (G.c ruw.v1) (G.c ruv.v0) (G.d bduw.v1) (G.d rdu.u1)
  have f268 : G.Pos (G.R u) (G.R e) v := G.gpn (G.d bduv.u1) (G.c rue.v1) (G.c ruv.v0) (G.d bdue.v1) (G.d rdu.u1)
  have f270 : G.Pos d (G.R v) (G.R (G.R a)) := G.gpp bduv.v1 (G.c f145) (G.c rdv.u1) (G.d f240) (G.c rdu.u1)
  have f271 : G.Pos d (G.R w) (G.R (G.R a)) := G.gpp bduw.v1 (G.c f145) (G.c rdw.u1) (G.d f240) (G.c rdu.u1)
  have f272 : G.Pos d (G.R e) (G.R (G.R a)) := G.gpp bdue.v1 (G.c f145) (G.c rde.u1) (G.d f240) (G.c rdu.u1)
  have f274 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.v1
  have f275 : G.Pos (G.R b) (G.R (G.R w)) (G.R u) := G.gpp (G.c rew.v2) (G.c rdu.v1) (G.c rdw.v2) (G.d f198) (G.c rde.v0)
  have f276 : G.Pos (G.R b) (G.R e) (G.R u) := G.gpp (G.c f211) (G.c rdu.v1) (G.c rde.v1) (G.d f198) (G.c rde.v0)
  have f277 : G.Pos (G.R b) (G.R f) (G.R u) := G.gpp (G.c ref.v1) (G.c rdu.v1) (G.c rdf.v1) (G.d f198) (G.c rde.v0)
  have f279 : G.Pos (G.R u) (G.R w) (G.R d) := G.gpm (G.d f243) (G.d bduw.v1) (G.d f205) (G.c qdu.t2) (G.d rdu.v1)
  have f280 : G.Pos (G.R u) (G.R e) (G.R d) := G.gpm (G.d f243) (G.d bdue.v1) (G.d f276) (G.c qdu.t2) (G.d rdu.v1)
  have f281 : G.Pos (G.R u) (G.R f) (G.R d) := G.gpm (G.d f243) (G.d bduf.v1) (G.d f277) (G.c qdu.t2) (G.d rdu.v1)
  have f282 : G.Pos (G.R b) (G.R d) u := G.rotP rfl rfl (G.cube u).symm rdu.u2
  have f283 : G.Pos (G.R d) (G.R (G.R b)) u := G.rotP rfl rfl (G.cube u).symm rdu.v2
  have f284 : G.Pos (G.R b) (G.R (G.R u)) (G.R a) := G.gpq f248 (G.c f66) (G.c f238) (G.c rdu.v2) (G.c f178)
  have f285 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R u)) := G.gpp f134 (G.c rdu.v2) f169 f248 (G.c f178)
  have f286 : G.Pos G.O (G.R u) (G.R d) := G.rotP G.RO.symm rfl rfl qdu.o1
  have f287 : G.Pos G.O (G.R d) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qdu.o2
  have f288 : G.Pos (G.R u) (G.R (G.R a)) G.O := G.gpp f233 (G.d qdu.o2) f240 (G.c f286) (G.c qdu.t2)
  have f289 : G.Pos (G.R u) (G.R d) b := G.gpp (G.c f286) (G.d rdu.u1) (G.c qdu.t2) (G.c f163) (G.d qdu.o2)
  have f290 : G.Pos (G.R u) (G.R d) u := G.gpp (G.c f286) (G.d qdu.t1) (G.c qdu.t2) (G.d nu) (G.d qdu.o2)
  have f291 : G.Pos (G.R u) (G.R d) v := G.gpp (G.c f286) (G.d bduv.u1) (G.c qdu.t2) (G.d quv.o2) (G.d qdu.o2)
  have f292 : G.Pos (G.R u) (G.R v) (G.R d) := G.gpn (G.c qdu.t2) (G.d f25) (G.c f286) (G.d bduv.v1) (G.d qdu.o2)
  have f293 : G.Pos (G.R u) (G.R d) w := G.gpp (G.c f286) (G.d bduw.u1) (G.c qdu.t2) (G.d quw.o2) (G.d qdu.o2)
  have f294 : G.Pos (G.R u) (G.R d) e := G.gpp (G.c f286) (G.d bdue.u1) (G.c qdu.t2) (G.d que.o2) (G.d qdu.o2)
  have f295 : G.Pos (G.R u) (G.R d) f := G.gpp (G.c f286) (G.d bduf.u1) (G.c qdu.t2) (G.d quf.o2) (G.d qdu.o2)
  have f300 : G.Pos (G.R u) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl qdu.t1
  have f302 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdu.t2
  have f305 : G.Pos (G.R u) (G.R (G.R u)) d := G.gpq f300 (G.d qdu.o2) (G.c qdu.t2) (G.c f18) (G.c f286)
  have f306 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpn (G.d qdu.t2) (G.c f179) (G.d f154) (G.d f233) (G.d f232)
  have f307 : G.Pos (G.R d) (G.R a) (G.R v) := G.gpq (G.d f154) (G.d f292) (G.d qdv.t2) (G.d f232) (G.d qdu.t2)
  have f308 : G.Pos (G.R d) (G.R a) (G.R w) := G.gpq (G.d f154) (G.d f279) (G.d qdw.t2) (G.d f232) (G.d qdu.t2)
  have f309 : G.Pos (G.R d) (G.R a) (G.R e) := G.gpq (G.d f154) (G.d f280) (G.d qde.t2) (G.d f232) (G.d qdu.t2)
  have f310 : G.Pos (G.R d) (G.R a) (G.R f) := G.gpq (G.d f154) (G.d f281) (G.d qdf.t2) (G.d f232) (G.d qdu.t2)
  have f311 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpn (G.c f289) f306 (G.c f34) (G.d f233) (G.d qdu.t2)
  have f312 : G.Pos (G.R d) (G.R (G.R a)) u := G.gpn (G.c f290) f306 (G.c f39) (G.d f233) (G.d qdu.t2)
  have f313 : G.Pos (G.R d) (G.R (G.R a)) v := G.gpn (G.c f291) f306 (G.c f35) (G.d f233) (G.d qdu.t2)
  have f314 : G.Pos (G.R d) (G.R v) (G.R (G.R a)) := G.gpm (G.d f233) (G.d qdv.t2) (G.d f292) f306 (G.d qdu.t2)
  have f315 : G.Pos (G.R d) (G.R (G.R a)) w := G.gpn (G.c f293) f306 (G.c f36) (G.d f233) (G.d qdu.t2)
  have f316 : G.Pos (G.R d) (G.R w) (G.R (G.R a)) := G.gpm (G.d f233) (G.d qdw.t2) (G.d f279) f306 (G.d qdu.t2)
  have f317 : G.Pos (G.R d) (G.R (G.R a)) e := G.gpn (G.c f294) f306 (G.c f37) (G.d f233) (G.d qdu.t2)
  have f318 : G.Pos (G.R d) (G.R e) (G.R (G.R a)) := G.gpm (G.d f233) (G.d qde.t2) (G.d f280) f306 (G.d qdu.t2)
  have f320 : G.Pos (G.R d) (G.R f) (G.R (G.R a)) := G.gpm (G.d f233) (G.d qdf.t2) (G.d f281) f306 (G.d qdu.t2)
  have f321 : G.Pos (G.R d) (G.R (G.R a)) G.O := G.gpn (G.d f286) f306 (G.d nd) (G.d f233) (G.d qdu.t2)
  have f322 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f283 (G.d qdu.t2) f244 (G.c f39) (G.c f290)
  have f323 : G.Pos (G.R d) (G.R (G.R u)) d := G.gpp (G.c f287) (G.d qdu.t2) (G.c f300) (G.d nd) (G.d f286)
  have f324 : G.Pos (G.R d) (G.R (G.R v)) (G.R u) := G.rotP rfl rfl rfl bduv.v0
  have f325 : G.Pos u (G.R v) (G.R d) := G.gpq (G.d bduv.v0) (G.d f282) (G.d f39) (G.c f246) (G.d rdu.v0)
  have f326 : G.Pos (G.R v) (G.R (G.R a)) u := G.gpp (G.c f314) (G.c bduv.v0) (G.c f270) (G.c f325) (G.c qdv.t2)
  have f328 : G.Pos (G.R v) (G.R d) b := G.gpp (G.c f325) (G.d rdv.u1) (G.c qdv.t2) (G.d ruv.u1) (G.c bduv.v0)
  have f329 : G.Pos (G.R v) (G.R e) u := G.gpn (G.c bduv.v0) (G.c rve.v1) (G.d ruv.u1) (G.d bdve.v1) (G.d rdv.u1)
  have f332 : G.Pos (G.R v) (G.R d) v := G.gpp (G.c f325) (G.d qdv.t1) (G.c qdv.t2) (G.c f24) (G.c bduv.v0)
  have f339 : G.Pos (G.R v) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bduv.u1
  have f340 : G.Pos (G.R u) (G.R (G.R u)) v := G.gpp (G.c f18) (G.d bduv.u1) f305 (G.d quv.o2) (G.d qdu.o2)
  have f341 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduv.v1
  have f342 : G.Pos (G.R u) (G.R v) (G.R (G.R u)) := G.gpn f305 (G.c quv.t2) f340 (G.d bduv.v1) (G.d bduv.u1)
  have f346 : G.Pos (G.R d) (G.R (G.R e)) (G.R u) := G.rotP rfl rfl rfl bdue.v0
  have f348 : G.Pos (G.R e) (G.R v) (G.R a) := G.gpq (G.c f329) (G.d f155) (G.d f107) (G.c bdve.v1) (G.c bdue.v0)
  have f349 : G.Pos (G.R e) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bdue.u1
  have f350 : G.Pos (G.R u) (G.R (G.R u)) e := G.gpp f340 (G.d bdue.u1) f305 (G.c buve.v0) (G.d bduv.u1)
  have f351 : G.Pos (G.R u) (G.R (G.R u)) w := G.gpp f350 (G.d bduw.u1) f305 (G.c buew.v0) (G.d bdue.u1)
  have f352 : G.Pos (G.R u) (G.R w) (G.R (G.R u)) := G.gpn f305 (G.c f200) f350 (G.d bduw.v1) (G.d bdue.u1)
  have f353 : G.Pos (G.R u) (G.R e) (G.R (G.R u)) := G.gpn f305 (G.c que.t2) f350 (G.d bdue.v1) (G.d bdue.u1)
  have f354 : G.Pos (G.R u) (G.R (G.R u)) f := G.gpp f350 (G.d bduf.u1) f305 (G.c buef.v0) (G.d bdue.u1)
  have f356 : G.Pos (G.R u) (G.R (G.R v)) d := G.gpq (G.d f324) (G.d bdue.u1) (G.c qdu.t2) (G.c buve.v2) f294
  have f359 : G.Pos d (G.R v) (G.R (G.R v)) := G.gpp bduv.v1 (G.c bdve.u2) (G.c bdve.u1) (G.d f356) (G.c bdue.u1)
  have f360 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R u)) := G.rotP rfl rfl rfl bdue.v1
  have f361 : G.Pos (G.R e) (G.R u) (G.R w) := G.gpq (G.d que.t2) (G.d bdew.v1) (G.d qew.t2) (G.c bdue.v1) (G.d qde.t1)
  have f363 : G.Pos (G.R e) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bdue.u2
  have f364 : G.Pos (G.R d) (G.R (G.R e)) u := G.rotP rfl rfl (G.cube u).symm bdue.v2
  have f367 : G.Pos (G.R d) (G.R (G.R f)) (G.R u) := G.rotP rfl rfl rfl bduf.v0
  have f370 : G.Pos (G.R f) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bduf.u1
  have f372 : G.Pos (G.R u) (G.R b) (G.R (G.R u)) := G.gpn f305 (G.d f206) f354 (G.d rdu.v1) (G.d bduf.u1)
  have f373 : G.Pos (G.R u) (G.R b) (G.R (G.R v)) := G.gpn f356 (G.d f206) (G.c buvf.v2) (G.d rdu.v1) (G.d bduf.u1)
  have f376 : G.Pos (G.R u) (G.R (G.R e)) d := G.gpq (G.d f346) (G.d bduf.u1) (G.c qdu.t2) (G.c buef.v2) f295
  have f380 : G.Pos d (G.R e) (G.R (G.R e)) := G.gpp bdue.v1 (G.c bdef.u2) (G.c bdef.u1) (G.d f376) (G.c bduf.u1)
  have f381 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduf.v1
  have f383 : G.Pos (G.R f) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bduf.u2
  have f384 : G.Pos (G.R d) (G.R (G.R f)) u := G.rotP rfl rfl (G.cube u).symm bduf.v2
  have f387 : G.Pos (G.R d) (G.R (G.R w)) (G.R u) := G.rotP rfl rfl rfl bduw.v0
  have f390 : G.Pos (G.R w) (G.R b) u := G.gpn (G.c bduw.v0) (G.d f133) (G.d ruw.u1) (G.d rdw.v1) (G.d rdw.u1)
  have f391 : G.Pos (G.R w) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bduw.u1
  have f395 : G.Pos (G.R u) (G.R (G.R f)) d := G.gpq (G.d f367) (G.d bduw.u1) (G.c qdu.t2) (G.c bufw.v2) f293
  have f401 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduw.v1
  have f403 : G.Pos (G.R w) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bduw.u2
  have f404 : G.Pos (G.R d) (G.R (G.R w)) u := G.rotP rfl rfl (G.cube u).symm bduw.v2
  have f405 : G.Pos (G.R w) (G.R (G.R u)) (G.R a) := G.gpq f391 (G.d f153) (G.d f308) (G.c bduw.v2) (G.c qdw.t2)
  have f411 : G.Pos (G.R a) (G.R e) (G.R (G.R d)) := G.gpp (G.c f255) (G.c ldv.v2) (G.c f127) f234 (G.c luv.v1)
  have f412 : G.Pos (G.R a) (G.R f) (G.R (G.R d)) := G.gpp (G.c f256) (G.c ldv.v2) (G.c f128) f234 (G.c luv.v1)
  have f413 : G.Pos (G.R d) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rdv.v0
  have f414 : G.Pos (G.R b) (G.R d) v := G.gpp f282 (G.c rdv.v0) (G.c f178) (G.d f247) (G.c rdu.v0)
  have f415 : G.Pos (G.R b) v (G.R v) := G.gpp (G.c f210) (G.c rdv.v1) (G.c rdv.v0) (G.d f199) (G.c rde.v0)
  have f416 : G.Pos (G.R b) (G.R d) e := G.gpp f414 (G.c rde.v0) (G.c f178) (G.c f210) (G.c rdv.v0)
  have f417 : G.Pos (G.R b) (G.R d) f := G.gpp f414 (G.c rdf.v0) (G.c f178) (G.c f228) (G.c rdv.v0)
  have f419 : G.Pos (G.R b) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.u1
  have f421 : G.Pos (G.R v) (G.R e) (G.R (G.R a)) := G.gpn (G.c f270) (G.c rve.v1) (G.c f159) (G.d bdve.v1) (G.d rdv.u1)
  have f427 : G.Pos (G.R v) (G.R w) v := G.gpn (G.d qdv.t1) (G.c rvw.v1) (G.c f118) (G.d bdvw.v1) (G.d rdv.u1)
  have f430 : G.Pos (G.R v) (G.R (G.R v)) b := G.gpp (G.c f21) (G.d rdv.u1) (G.c f359) (G.c f164) (G.d qdv.o2)
  have f437 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.v1
  have f439 : G.Pos (G.R b) (G.R e) (G.R v) := G.gpp (G.c f211) (G.c rdv.v1) (G.c rde.v1) (G.d f199) (G.c rde.v0)
  have f441 : G.Pos (G.R v) (G.R b) (G.R (G.R v)) := G.gpn (G.c f359) (G.d f129) f430 (G.d rdv.v1) (G.d rdv.u1)
  have f443 : G.Pos (G.R v) (G.R e) (G.R (G.R v)) := G.gpm f441 (G.d bdve.v1) (G.d f439) (G.c f359) (G.d rdv.v1)
  have f445 : G.Pos (G.R d) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rdv.v2
  have f446 : G.Pos (G.R b) (G.R (G.R v)) (G.R a) := G.gpq f419 (G.c f66) (G.c f238) (G.c rdv.v2) (G.c f178)
  have f447 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f134 (G.c rdv.v2) f169 f419 (G.c f178)
  have f449 : G.Pos G.O (G.R d) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qdv.o2
  have f453 : G.Pos (G.R v) (G.R (G.R v)) e := G.gpp (G.c f21) (G.d bdve.u1) (G.c f359) (G.d qve.o2) (G.d qdv.o2)
  have f455 : G.Pos (G.R v) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl qdv.t1
  have f460 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f322 f307 f413 (G.d f154) (G.d qdv.t2)
  have f461 : G.Pos (G.R d) (G.R (G.R u)) (G.R a) := G.gpp f323 f307 (G.c f339) (G.d f154) (G.d qdv.t2)
  have f462 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R b)) := G.gpn f413 f306 f322 f314 (G.d qdv.t2)
  have f463 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R u)) := G.gpn (G.c f339) f306 f323 f314 (G.d qdv.t2)
  have f466 : G.Pos (G.R e) (G.R d) v := G.gpp f363 (G.c bdve.v0) (G.c qde.t2) (G.c f120) (G.c bdue.v0)
  have f468 : G.Pos (G.R e) (G.R d) e := G.gpp f466 (G.d qde.t1) (G.c qde.t2) (G.c f42) (G.c bdve.v0)
  have f472 : G.Pos (G.R e) (G.R v) (G.R w) := G.gpq (G.d qve.t2) (G.d bdew.v1) (G.d qew.t2) (G.c bdve.v1) (G.d qde.t1)
  have f474 : G.Pos (G.R d) (G.R (G.R e)) v := G.rotP rfl rfl (G.cube v).symm bdve.v2
  have f478 : G.Pos (G.R f) (G.R d) v := G.gpp f383 (G.c bdvf.v0) (G.c qdf.t2) (G.c f121) (G.c bduf.v0)
  have f480 : G.Pos (G.R f) (G.R d) e := G.gpp f478 (G.c bdef.v0) (G.c qdf.t2) (G.d f124) (G.c bdvf.v0)
  have f481 : G.Pos (G.R f) (G.R d) f := G.gpp f478 (G.d qdf.t1) (G.c qdf.t2) (G.c f52) (G.c bdvf.v0)
  have f485 : G.Pos (G.R d) (G.R (G.R f)) v := G.rotP rfl rfl (G.cube v).symm bdvf.v2
  have f490 : G.Pos (G.R w) (G.R d) v := G.gpp f403 (G.c bdvw.v0) (G.c qdw.t2) (G.c f119) (G.c bduw.v0)
  have f492 : G.Pos (G.R w) (G.R d) e := G.gpp f490 (G.c bdew.v0) (G.c qdw.t2) (G.d f122) (G.c bdvw.v0)
  have f495 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvw.v1
  have f496 : G.Pos (G.R d) (G.R (G.R w)) v := G.rotP rfl rfl (G.cube v).symm bdvw.v2
  have f499 : G.Pos e (G.R d) b := G.gpq (G.d f416) (G.d f62) (G.c ce.d2) (G.c lde.u1) (G.c f79)
  have f503 : G.Pos (G.R a) (G.R (G.R u)) b := G.gpq (G.d f461) (G.c ce.d1) f237 (G.c lue.v2) (G.c lde.v1)
  have f505 : G.Pos e (G.R w) (G.R (G.R a)) := G.gpq (G.d f190) (G.d f317) (G.d f188) (G.d f492) lde.v1
  have f508 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f509 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f510 : G.Pos (G.R b) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.u1
  have f512 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f513 : G.Pos (G.R b) (G.R e) (G.R a) := G.gpq f187 (G.c f66) (G.c f74) (G.c rde.v1) f169
  have f516 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f134 (G.c rde.v2) f169 f510 (G.c f178)
  have f521 : G.Pos (G.R e) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl qde.t1
  have f522 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl qde.t2
  have f525 : G.Pos (G.R d) (G.R (G.R e)) d := G.gpp f364 (G.d qde.t2) (G.c f521) (G.c f39) (G.c f363)
  have f526 : G.Pos (G.R e) (G.R (G.R e)) (G.R a) := G.gpq f521 (G.d f155) (G.d f309) (G.c f380) (G.c qde.t2)
  have f531 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R e)) := G.gpp (G.c f318) (G.c f380) (G.c f272) f521 (G.c qde.t2)
  have f533 : G.Pos (G.R f) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdef.u0
  have f536 : G.Pos (G.R f) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.u1
  have f537 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.v1
  have f540 : G.Pos (G.R d) (G.R (G.R f)) e := G.rotP rfl rfl (G.cube e).symm bdef.v2
  have f541 : G.Pos (G.R f) (G.R (G.R e)) (G.R a) := G.gpq f536 (G.d f156) (G.d f310) (G.c bdef.v2) (G.c qdf.t2)
  have f543 : G.Pos (G.R w) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdew.u0
  have f545 : G.Pos (G.R w) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdew.u1
  have f546 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdew.v1
  have f547 : G.Pos (G.R w) (G.R e) (G.R a) := G.gpq f543 (G.d f153) (G.d f308) (G.c bdew.v1) (G.c qdw.t2)
  have f548 : G.Pos (G.R w) (G.R (G.R a)) (G.R e) := G.gpp (G.c f316) (G.c bdew.v1) (G.c f271) f543 (G.c qdw.t2)
  have f549 : G.Pos (G.R d) (G.R (G.R w)) e := G.rotP rfl rfl (G.cube e).symm bdew.v2
  have f550 : G.Pos (G.R w) (G.R (G.R e)) (G.R a) := G.gpq f545 (G.d f153) (G.d f308) (G.c bdew.v2) (G.c qdw.t2)
  have f552 : G.Pos f (G.R d) b := G.gpq (G.d f417) (G.d f63) (G.c cf.d2) (G.c ldf.u1) (G.c f80)
  have f558 : G.Pos (G.R b) (G.R d) (G.R f) := G.rotP rfl rfl rfl rdf.u0
  have f559 : G.Pos (G.R d) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl rdf.v0
  have f560 : G.Pos (G.R b) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.u1
  have f562 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.v1
  have f563 : G.Pos (G.R b) (G.R f) (G.R a) := G.gpq f220 (G.c f66) (G.c f74) (G.c rdf.v1) f169
  have f566 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f134 (G.c rdf.v2) f169 f560 (G.c f178)
  have f571 : G.Pos (G.R f) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl qdf.t1
  have f572 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdf.t2
  have f573 : G.Pos (G.R d) (G.R (G.R e)) (G.R a) := G.gpp f525 f310 (G.c f536) (G.d f154) (G.d qdf.t2)
  have f574 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R e)) := G.gpn (G.c f536) f306 f525 f320 (G.d qdf.t2)
  have f575 : G.Pos (G.R d) (G.R (G.R f)) d := G.gpp f384 (G.d qdf.t2) (G.c f571) (G.c f39) (G.c f383)
  have f582 : G.Pos (G.R w) (G.R d) (G.R f) := G.rotP rfl rfl rfl bdfw.u0
  have f584 : G.Pos (G.R w) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfw.u1
  have f585 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfw.v1
  have f586 : G.Pos (G.R w) (G.R f) (G.R a) := G.gpq f582 (G.d f153) (G.d f308) (G.c bdfw.v1) (G.c qdw.t2)
  have f588 : G.Pos (G.R d) (G.R (G.R w)) f := G.rotP rfl rfl (G.cube f).symm bdfw.v2
  have f592 : G.Pos (G.R a) (G.R u) (G.R (G.R e)) := G.gpp f232 (G.c lew.v2) (G.c luw.v1) (G.d f573) (G.c ldw.v1)
  have f597 : G.Pos (G.R b) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.u1
  have f599 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.v1
  have f601 : G.Pos (G.R d) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rdw.v2
  have f602 : G.Pos (G.R b) (G.R (G.R w)) (G.R a) := G.gpq f597 (G.c f66) (G.c f238) (G.c rdw.v2) (G.c f178)
  have f603 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f134 (G.c rdw.v2) f169 f597 (G.c f178)
  have f607 : G.Pos (G.R w) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl qdw.t1
  have f608 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdw.t2
  have f612 : G.Pos (G.R d) (G.R (G.R f)) (G.R a) := G.gpp f575 f308 (G.c f584) (G.d f154) (G.d qdw.t2)
  have f614 : G.Pos (G.R d) (G.R (G.R w)) d := G.gpp f404 (G.d qdw.t2) (G.c f607) (G.c f39) (G.c f403)
  have f615 : G.Pos (G.R u) (G.R b) (G.R v) := G.rotP rfl rfl rfl ruv.u0
  have f617 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.v1
  have f618 : G.Pos (G.R u) (G.R v) (G.R (G.R w)) := G.gpp f292 (G.c ruw.v2) (G.c ruv.v1) (G.d f387) f289
  have f619 : G.Pos (G.R b) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm ruv.v2
  have f620 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f233 (G.c ruv.v2) (G.c f158) (G.d f324) f289
  have f622 : G.Pos (G.R u) (G.R (G.R u)) u := G.gpp (G.c f18) (G.d quv.t1) f340 (G.d nu) (G.d quv.o2)
  have f624 : G.Pos v (G.R v) (G.R (G.R u)) := G.gpq quv.t2 (G.d f619) (G.d f340) (G.c f415) (G.d f261)
  have f625 : G.Pos (G.R v) (G.R (G.R u)) b := G.gpp (G.c f624) (G.d ruv.v1) (G.c f342) (G.c f118) (G.d quv.t2)
  have f629 : G.Pos (G.R u) (G.R e) (G.R v) := G.rotP rfl rfl rfl buve.u0
  have f631 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buve.v1
  have f636 : G.Pos (G.R e) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buve.v2
  have f638 : G.Pos (G.R f) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvf.v2
  have f640 : G.Pos (G.R w) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvw.v2
  have f641 : G.Pos (G.R b) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl rue.v0
  have f642 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl rue.v1
  have f643 : G.Pos (G.R u) (G.R e) (G.R (G.R w)) := G.gpp f629 (G.c ruw.v2) (G.c rue.v1) f618 (G.c ruv.v1)
  have f644 : G.Pos (G.R u) (G.R w) (G.R (G.R w)) := G.gpp (G.c f361) (G.c ruw.v2) (G.c ruw.v1) f643 (G.c rue.v1)
  have f646 : G.Pos (G.R e) (G.R (G.R u)) b := G.gpp f636 (G.d rue.v1) (G.c f353) (G.d rve.u1) (G.c f268)
  have f647 : G.Pos (G.R e) (G.R (G.R u)) e := G.gpp f646 (G.d que.t2) (G.c f353) (G.c f44) (G.d rue.v1)
  have f648 : G.Pos (G.R b) (G.R (G.R u)) e := G.rotP rfl rfl (G.cube e).symm rue.v2
  have f651 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl que.t2
  have f654 : G.Pos e (G.R w) (G.R (G.R u)) := G.gpq f200 (G.d f647) (G.d f350) qew.t2 que.t2
  have f656 : G.Pos e (G.R f) (G.R (G.R u)) := G.gpq f201 (G.d f647) (G.d f350) qef.t2 que.t2
  have f657 : G.Pos (G.R f) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buef.v0
  have f660 : G.Pos (G.R w) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buew.v0
  have f663 : G.Pos (G.R b) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl ruf.v0
  have f664 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl ruf.v1
  have f668 : G.Pos (G.R u) (G.R (G.R f)) (G.R a) := G.gpq (G.d f367) (G.d f136) (G.c f232) (G.c ruf.v2) f289
  have f676 : G.Pos (G.R w) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl bufw.v0
  have f679 : G.Pos (G.R a) (G.R e) (G.R (G.R f)) := G.gpp (G.c f255) (G.c lfw.v2) (G.c lew.v1) (G.d f668) (G.c luw.v1)
  have f681 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl ruw.v1
  have f682 : G.Pos (G.R w) (G.R (G.R u)) b := G.gpp f640 (G.d ruw.v1) (G.c f352) (G.d rvw.u1) (G.c f267)
  have f683 : G.Pos (G.R w) (G.R (G.R w)) b := G.gpp (G.c f26) (G.d ruw.v1) (G.c f644) (G.c f165) f31
  have f684 : G.Pos (G.R b) (G.R (G.R u)) w := G.rotP rfl rfl (G.cube w).symm ruw.v2
  have f685 : G.Pos (G.R u) (G.R (G.R w)) (G.R a) := G.gpq (G.d f387) (G.d f136) (G.c f232) (G.c ruw.v2) f289
  have f686 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f233 (G.c ruw.v2) (G.c f158) (G.d f387) f289
  have f687 : G.Pos (G.R u) (G.R (G.R w)) d := G.gpq (G.d f387) (G.d rdu.u1) (G.c qdu.t2) (G.c ruw.v2) f289
  have f688 : G.Pos (G.R (G.R w)) (G.R a) (G.R v) := G.gpq (G.d f140) (G.d f618) (G.d rvw.v2) (G.c f685) (G.d ruw.v2)
  have f695 : G.Pos (G.R b) (G.R (G.R v)) (G.R e) := G.rotP rfl rfl rfl rve.v0
  have f697 : G.Pos (G.R v) (G.R e) (G.R (G.R w)) := G.gpn (G.d f688) (G.c rve.v1) (G.c rvw.v2) (G.c f348) (G.d f137)
  have f698 : G.Pos (G.R v) (G.R w) (G.R (G.R w)) := G.gpp (G.c f472) (G.c rvw.v2) (G.c rvw.v1) f697 (G.c rve.v1)
  have f700 : G.Pos (G.R b) (G.R (G.R v)) e := G.rotP rfl rfl (G.cube e).symm rve.v2
  have f704 : G.Pos (G.R e) (G.R (G.R v)) e := G.gpn (G.d f211) (G.c f443) (G.d qve.t2) (G.d f695) (G.c f439)
  have f705 : G.Pos (G.R f) (G.R (G.R v)) (G.R e) := G.rotP rfl rfl rfl bvef.v0
  have f709 : G.Pos (G.R w) (G.R (G.R v)) (G.R e) := G.rotP rfl rfl rfl bvew.v0
  have f710 : G.Pos e (G.R (G.R v)) w := G.gpm rew.v0 (G.d f453) (G.d f700) (G.d bvew.v0) f199
  have f713 : G.Pos (G.R b) (G.R (G.R v)) (G.R f) := G.rotP rfl rfl rfl rvf.v0
  have f720 : G.Pos (G.R w) (G.R (G.R v)) (G.R f) := G.rotP rfl rfl rfl bvfw.v0
  have f726 : G.Pos (G.R w) (G.R b) (G.R (G.R w)) := G.gpn (G.c f698) (G.d f133) f683 (G.c f207) (G.d rvw.v1)
  have f727 : G.Pos (G.R w) (G.R (G.R w)) e := G.gpp f683 (G.d f202) (G.c f698) (G.d rew.u1) (G.d rvw.v1)
  have f728 : G.Pos (G.R w) (G.R (G.R w)) f := G.gpp f683 (G.d f225) (G.c f698) (G.d rfw.u1) (G.d rvw.v1)
  have f729 : G.Pos (G.R b) (G.R (G.R v)) w := G.rotP rfl rfl (G.cube w).symm rvw.v2
  have f734 : G.Pos (G.R b) (G.R e) (G.R f) := G.rotP rfl rfl rfl ref.u0
  have f737 : G.Pos (G.R e) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl ref.v0
  have f742 : G.Pos e (G.R f) (G.R (G.R w)) := G.gpp (G.d f480) (G.c rew.u2) (G.c ref.u1) (G.d f549) f499
  have f743 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl ref.v1
  have f744 : G.Pos (G.R f) (G.R e) f := G.gpn (G.d f229) (G.c qef.t2) (G.d qef.t1) (G.d f734) (G.d ref.v1)
  have f745 : G.Pos e (G.R e) (G.R (G.R f)) := G.gpp (G.d f468) (G.c ref.u2) f44 (G.d f540) f499
  have f746 : G.Pos (G.R e) (G.R (G.R b)) f := G.rotP rfl rfl (G.cube f).symm ref.v2
  have f747 : G.Pos (G.R (G.R f)) e (G.R (G.R u)) := G.gpp (G.d ref.v2) (G.c f381) (G.c f540) (G.d f664) (G.d f560)
  have f751 : G.Pos (G.R f) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl qef.t1
  have f753 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl qef.t2
  have f754 : G.Pos e (G.R e) (G.R (G.R w)) := G.gpq qef.t2 (G.d f549) f742 (G.d f468) (G.d f480)
  have f756 : G.Pos (G.R e) (G.R (G.R b)) e := G.gpp f746 (G.d qef.t2) f737 (G.c f45) (G.c f744)
  have f757 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R f)) := G.gpn (G.c f751) f647 (G.c f745) (G.d f657) (G.d qef.t2)
  have f761 : G.Pos (G.R w) (G.R e) (G.R f) := G.rotP rfl rfl rfl befw.u0
  have f767 : G.Pos (G.R e) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rew.v0
  have f768 : G.Pos (G.R b) (G.R (G.R a)) w := G.gpp f285 (G.c rew.v0) f173 f684 f648
  have f769 : G.Pos w (G.R b) u := G.gpq (G.d rew.v0) (G.c buvw.u2) (G.c buew.u0) (G.d f729) (G.d f710)
  have f770 : G.Pos (G.R b) (G.R e) (G.R (G.R w)) := G.rotP rfl rfl rfl rew.u1
  have f772 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rew.v1
  have f775 : G.Pos (G.R (G.R w)) e (G.R (G.R u)) := G.gpp (G.d rew.v2) (G.c f401) (G.c f549) (G.d f681) (G.d f597)
  have f777 : G.Pos (G.R (G.R w)) (G.R w) (G.R e) := G.gpq (G.c f727) (G.d f770) (G.d f754) (G.d f726) (G.d rew.v2)
  have f778 : G.Pos G.O (G.R w) (G.R e) := G.rotP G.RO.symm rfl rfl qew.o1
  have f780 : G.Pos (G.R w) (G.R e) b := G.gpp (G.c f778) (G.d rew.u1) (G.c qew.t2) (G.c f165) (G.d qew.o2)
  have f782 : G.Pos (G.R e) (G.R (G.R w)) (G.R (G.R e)) := G.rotP rfl rfl rfl qew.t2
  have f783 : G.Pos (G.R w) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f548 f727 (G.c f505) (G.c f777) (G.c qew.t2)
  have f784 : G.Pos (G.R e) (G.R (G.R b)) (G.R a) := G.gpp f756 (G.c f547) f767 (G.d f43) (G.d qew.t2)
  have f785 : G.Pos (G.R e) (G.R (G.R w)) (G.R a) := G.gpp (G.c f754) (G.c f547) (G.d f777) (G.d f43) (G.d qew.t2)
  have f791 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R b)) := G.gpn f767 f647 f756 (G.d f660) (G.d qew.t2)
  have f793 : G.Pos (G.R e) (G.R (G.R v)) (G.R (G.R b)) := G.gpn f767 f704 f756 (G.d f709) (G.d qew.t2)
  have f795 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R w)) := G.gpn (G.d f777) f647 (G.c f754) (G.d f660) (G.d qew.t2)
  have f803 : G.Pos (G.R f) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rfw.v0
  have f805 : G.Pos (G.R b) (G.R f) (G.R (G.R w)) := G.rotP rfl rfl rfl rfw.u1
  have f806 : G.Pos (G.R f) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rfw.v1
  have f808 : G.Pos f (G.R f) (G.R (G.R w)) := G.gpp (G.d f481) (G.c rfw.u2) f54 (G.d f588) f552
  have f809 : G.Pos (G.R f) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rfw.v2
  have f812 : G.Pos (G.R (G.R w)) (G.R w) (G.R f) := G.gpq (G.c f728) (G.d f805) (G.d f808) (G.d f726) (G.d rfw.v2)
  have f813 : G.Pos G.O (G.R w) (G.R f) := G.rotP G.RO.symm rfl rfl qfw.o1
  have f816 : G.Pos (G.R w) (G.R f) w := G.gpp (G.c f813) (G.d qfw.t1) (G.c qfw.t2) (G.d nw) (G.d qfw.o2)
  have f818 : G.Pos (G.R f) (G.R (G.R w)) (G.R a) := G.gpp (G.c f808) (G.c f586) (G.d f812) (G.d f53) (G.d qfw.t2)
  have f821 : G.Pos (G.R f) (G.R (G.R b)) f := G.gpp f809 (G.d qfw.t2) f803 (G.c f56) (G.c f816)
  have f823 : G.Pos (G.R f) (G.R (G.R b)) e := G.gpp f821 (G.d befw.v1) f803 (G.d qef.t1) (G.d qfw.t2)
  have f828 : G.Pos (G.R y) (G.R (G.R y)) (G.R a) := G.rotP rfl rfl rfl ta.t0
  have f829 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl ta.t1
  have f830 : G.Pos (G.R y) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm ta.t2
  have f831 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.rotP rfl rfl rfl tb.t0
  have f832 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl tb.t1
  have f833 : G.Pos (G.R y) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm tb.t2
  have f834 : G.Pos (G.R y) (G.R (G.R y)) (G.R u) := G.rotP rfl rfl rfl tu.t0
  have f835 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl tu.t1
  have f838 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl tv.t1
  have f840 : G.Pos (G.R y) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl tw.t0
  have f841 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl tw.t1
  have f843 : G.Pos (G.R y) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl td.t0
  have f844 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl td.t1
  have f845 : G.Pos (G.R y) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm td.t2
  have f846 : G.Pos (G.R y) (G.R (G.R y)) (G.R e) := G.rotP rfl rfl rfl te.t0
  have f848 : G.Pos (G.R y) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm te.t2
  have f849 : G.Pos (G.R y) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl tf.t0
  have f851 : G.Pos (G.R y) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm tf.t2
  have f854 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f84 (G.d f60) (G.c f74) (G.c f13) (G.c f64)
  have f855 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f13) (G.d hab.t2) f854 (G.d nb) (G.d f60)
  have f856 : G.Pos (G.R b) (G.R (G.R b)) (G.R u) := G.gpp (G.c f13) (G.c f88) f854 f175 (G.d f60)
  have f858 : G.Pos (G.R b) (G.R (G.R b)) (G.R w) := G.gpp (G.c f13) (G.c f130) f854 f177 (G.d f60)
  have f859 : G.Pos (G.R b) (G.R (G.R b)) d := G.gpp (G.c f13) (G.c f66) f854 (G.d f71) (G.d f60)
  have f860 : G.Pos (G.R b) (G.R d) G.O := G.gpp f157 (G.d f60) (G.c f238) (G.c f13) f854
  have f866 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R u)) := G.gpp f233 (G.c f18) f288 f300 (G.c f286)
  have f867 : G.Pos (G.R (G.R u)) G.O (G.R b) := G.gpp (G.d f18) (G.d f248) (G.d f287) (G.d f372) (G.d f300)
  have f869 : G.Pos (G.R (G.R v)) G.O (G.R b) := G.gpp (G.d f21) (G.d f419) (G.d f449) (G.d f441) (G.d f455)
  have f876 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f302 (G.c f236) f461 (G.c f33) (G.c f287)
  have f877 : G.Pos (G.R d) (G.R (G.R d)) d := G.gpp (G.c f33) (G.d f154) f876 (G.d nd) (G.c f236)
  have f878 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f463 (G.c f33) f321 f302 (G.c f287)
  have f879 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f302 (G.c f860) (G.c f248) (G.c f33) (G.c f287)
  have f895 : G.Pos (G.R f) (G.R (G.R b)) (G.R a) := G.gpp f821 (G.c f563) (G.c f226) (G.d f53) (G.d f229)
  have f900 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f60
  have f901 : G.Pos (G.R b) (G.R (G.R u)) b := G.gpp (G.d f867) (G.d hab.t2) f284 (G.d nb) (G.d f60)
  have f902 : G.Pos (G.R b) (G.R (G.R v)) b := G.gpp (G.d f869) (G.d hab.t2) f446 (G.d nb) (G.d f60)
  have f907 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f64
  have f908 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f900) (G.d f74) (G.c f84) (G.d f0) (G.d f64)
  have f909 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R u) := G.gpp (G.c f900) (G.c f170) (G.c f84) (G.c f288) (G.d f64)
  have f914 : G.Pos b (G.R b) u := G.gpq hab.t2 (G.c ruv.u2) (G.d f69) (G.d f902) f138
  have f916 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f74
  have f917 : G.Pos (G.R a) (G.R u) (G.R (G.R b)) := G.gpq f88 (G.d f908) (G.d f854) f104 f74
  have f918 : G.Pos (G.R a) (G.R v) (G.R (G.R b)) := G.gpq f110 (G.d f908) (G.d f854) f125 f74
  have f920 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f916 (G.d f74) (G.c f84) (G.c f180) f908
  have f921 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f180) (G.c f170) f920 (G.d f104) (G.d f74)
  have f922 : G.Pos (G.R (G.R a)) a (G.R v) := G.gpp (G.c f180) (G.c f171) f920 (G.d f125) (G.d f74)
  have f923 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f180) (G.c f172) f920 (G.d f132) (G.d f74)
  have f924 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f180) (G.c f134) f920 (G.d f179) (G.d f74)
  have f925 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f180) (G.c f187) f920 (G.d f212) (G.d f74)
  have f926 : G.Pos (G.R (G.R a)) a (G.R f) := G.gpp (G.c f180) (G.c f220) f920 (G.d f230) (G.d f74)
  have f927 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f134 (G.c f242) (G.c f74) (G.d f879) (G.c f238)
  have f928 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f84
  have f929 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R b)) := G.gpq f285 f204 f84 f641 f187
  have f930 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R b)) := G.gpq f447 f204 f84 f695 f187
  have f931 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f907) (G.d f84) (G.c f916) (G.d f13) (G.d f900)
  have f932 : G.Pos (G.R (G.R b)) (G.R (G.R u)) (G.R (G.R a)) := G.gpq (G.d f929) (G.d f462) (G.d f84) (G.c f274) (G.d f157)
  have f934 : G.Pos (G.R (G.R b)) (G.R (G.R v)) (G.R (G.R a)) := G.gpq (G.d f930) (G.d f462) (G.d f84) (G.c f437) (G.d f157)
  have f936 : G.Pos (G.R b) (G.R (G.R b)) w := G.gpp (G.d f931) (G.c f85) f854 (G.d f77) (G.c f65)
  have f937 : G.Pos (G.R u) (G.R v) (G.R (G.R b)) := G.gpm (G.d f856) f253 f615 (G.c f917) (G.d f88)
  have f939 : G.Pos (G.R u) (G.R (G.R b)) d := G.gpn (G.d rdu.v1) (G.c f917) (G.d f151) (G.d f856) (G.d f88)
  have f940 : G.Pos a (G.R v) (G.R (G.R b)) := G.gpq (G.d f89) (G.c f931) (G.c f928) (G.c f167) (G.d f14)
  have f941 : G.Pos a u (G.R (G.R b)) := G.gpq cu.c1 f940 (G.c f928) (G.d f97) (G.d f89)
  have f942 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f117) f940 (G.c f928) (G.d f249) (G.d f89)
  have f943 : G.Pos a v (G.R (G.R b)) := G.gpq cv.c1 f940 (G.c f928) (G.d f22) (G.d f89)
  have f944 : G.Pos a w (G.R (G.R b)) := G.gpq cw.c1 f940 (G.c f928) lvw.u1 (G.d f89)
  have f945 : G.Pos a d (G.R (G.R b)) := G.gpq f61 f940 (G.c f928) (G.d f182) (G.d f89)
  have f946 : G.Pos a e (G.R (G.R b)) := G.gpq f62 f940 (G.c f928) lve.u1 (G.d f89)
  have f948 : G.Pos b (G.R v) (G.R (G.R b)) := G.gpp (G.c f129) (G.d f928) f89 (G.d f855) f14
  have f949 : G.Pos b (G.R u) (G.R (G.R b)) := G.gpp ruv.v1 (G.d f928) f117 f948 f89
  have f950 : G.Pos b d (G.R (G.R b)) := G.gpp rdv.u1 (G.d f928) (G.c f61) f948 f89
  have f951 : G.Pos (G.R v) (G.R (G.R b)) u := G.gpp (G.c f940) (G.d ruv.u1) (G.c f948) (G.c f97) (G.c f89)
  have f952 : G.Pos (G.R v) (G.R (G.R b)) v := G.gpp (G.c f940) (G.c f118) (G.c f948) (G.c f22) (G.c f89)
  have f954 : G.Pos (G.R v) (G.R d) a := G.gpp (G.d f413) (G.c f89) f328 (G.c f940) (G.c f948)
  have f957 : G.Pos a (G.R w) (G.R (G.R b)) := G.gpq (G.d f95) (G.c f931) (G.c f928) (G.c f168) (G.d f14)
  have f958 : G.Pos b (G.R w) (G.R (G.R b)) := G.gpp (G.c f133) (G.d f928) f95 (G.d f855) f14
  have f959 : G.Pos b (G.R w) w := G.gpp f958 (G.c cw.c1) f95 cw.c3 (G.d f928)
  have f963 : G.Pos (G.R w) (G.R (G.R b)) u := G.gpp (G.c f957) (G.d ruw.u1) (G.c f958) (G.c f98) (G.c f95)
  have f964 : G.Pos (G.R w) (G.R (G.R b)) v := G.gpp (G.c f957) (G.d rvw.u1) (G.c f958) (G.d f111) (G.c f95)
  have f967 : G.Pos (G.R w) (G.R e) a := G.gpp (G.d f767) (G.c f95) f780 (G.c f957) (G.c f958)
  have f971 : G.Pos (G.R w) (G.R (G.R u)) a := G.gpp f660 (G.c f95) f682 f967 f780
  have f975 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq cu.c2 f940 f941 (G.d f216) (G.d f97)
  have f976 : G.Pos a u (G.R (G.R a)) := G.gpp (G.d f97) (G.d f916) f941 (G.c f922) f940
  have f977 : G.Pos a d (G.R (G.R a)) := G.gpq ldu.u0 (G.c f922) f976 (G.d f182) (G.d f97)
  have f978 : G.Pos a (G.R u) (G.R d) := G.gpq (G.d f19) (G.d f954) ldu.u1 (G.d f249) (G.d f97)
  have f979 : G.Pos u (G.R a) (G.R (G.R b)) := G.gpp f105 (G.c f941) (G.c cu.c2) (G.d f951) f97
  have f980 : G.Pos u (G.R u) (G.R (G.R b)) := G.gpp (G.d f263) (G.c f941) f19 (G.d f951) f97
  have f984 : G.Pos a u (G.R (G.R u)) := G.gpq luv.u0 (G.d f971) luv.u2 (G.d f98) f111
  have f990 : G.Pos (G.R w) (G.R (G.R u)) u := G.gpp f971 (G.d f106) f405 (G.c f98) (G.c f217)
  have f992 : G.Pos u e (G.R (G.R b)) := G.gpq rue.u0 (G.d f963) (G.d cu.c3) f99 ruw.u1
  have f993 : G.Pos u v (G.R (G.R b)) := G.gpq buve.u0 (G.d f963) f992 (G.d f119) f99
  have f994 : G.Pos u e (G.R d) := G.gpp f99 (G.d f283) f992 (G.d f403) (G.d f963)
  have f997 : G.Pos u v (G.R d) := G.gpq buve.u0 (G.d f403) f994 (G.d f119) f99
  have f1008 : G.Pos u f (G.R (G.R b)) := G.gpq ruf.u0 (G.d f963) (G.d cu.c3) f100 ruw.u1
  have f1009 : G.Pos u f (G.R d) := G.gpp f100 (G.d f283) f1008 (G.d f403) (G.d f963)
  have f1010 : G.Pos u (G.R w) (G.R (G.R e)) := G.gpq f100 (G.d f364) buef.u2 (G.d f403) f1009
  have f1011 : G.Pos u e (G.R (G.R e)) := G.gpq buef.u0 f1010 buef.u2 f99 f100
  have f1012 : G.Pos (G.R w) (G.R (G.R e)) f := G.gpp (G.c f1010) (G.c f193) f550 (G.d f100) (G.d f106)
  have f1015 : G.Pos (G.R w) (G.R (G.R e)) v := G.gpp (G.c f1010) (G.d f123) f1012 (G.c f119) (G.d f100)
  have f1025 : G.Pos a (G.R e) (G.R (G.R b)) := G.gpq (G.d f101) (G.d f916) f941 (G.c f925) f976
  have f1026 : G.Pos u (G.R e) (G.R (G.R b)) := G.gpp (G.d f363) (G.c f941) f101 (G.d f283) (G.c ldu.u1)
  have f1029 : G.Pos (G.R e) (G.R d) a := G.gpp (G.d f509) (G.c f101) f363 (G.c f1025) (G.c f1026)
  have f1030 : G.Pos a (G.R f) (G.R (G.R b)) := G.gpq (G.d f102) (G.d f916) f941 (G.c f926) f976
  have f1031 : G.Pos u (G.R f) (G.R (G.R b)) := G.gpp (G.d f383) (G.c f941) f102 (G.d f283) (G.c ldu.u1)
  have f1033 : G.Pos (G.R f) (G.R d) a := G.gpp (G.d f559) (G.c f102) f383 (G.c f1030) (G.c f1031)
  have f1035 : G.Pos u (G.R f) (G.R (G.R e)) := G.gpq f103 (G.d f364) f1011 (G.d f383) f994
  have f1039 : G.Pos (G.R f) u (G.R b) := G.gpq (G.c f1031) (G.d ref.v1) (G.c f226) (G.d f103) f823
  have f1040 : G.Pos (G.R f) (G.R (G.R u)) u := G.gpn f1039 (G.c f656) (G.d f103) (G.d f663) (G.d ref.v1)
  have f1041 : G.Pos (G.R f) v (G.R b) := G.gpq (G.c f121) (G.d ref.v1) f1039 (G.d f124) (G.d f103)
  have f1042 : G.Pos (G.R f) (G.R e) u := G.gpn f1039 (G.c qef.t2) (G.d f103) (G.d f734) (G.d ref.v1)
  have f1043 : G.Pos (G.R f) (G.R (G.R b)) v := G.gpp (G.c f1031) (G.d f124) f823 (G.c f121) (G.d f103)
  have f1045 : G.Pos (G.R f) (G.R e) v := G.gpp f1042 (G.d f124) (G.c qef.t2) (G.c f121) (G.d f103)
  have f1049 : G.Pos (G.R (G.R a)) (G.R (G.R u)) a := G.rotP rfl rfl (G.cube a).symm f104
  have f1050 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R a) := G.gpp f1049 (G.d f104) (G.c f866) (G.c f180) f921
  have f1051 : G.Pos (G.R a) (G.R (G.R b)) b := G.gpq f918 f69 (G.c f137) (G.c f979) (G.c f105)
  have f1053 : G.Pos (G.R a) (G.R (G.R b)) w := G.gpq f918 (G.c luw.v0) (G.c lvw.v1) (G.c f979) (G.c f105)
  have f1058 : G.Pos u (G.R a) (G.R (G.R u)) := G.gpp f106 (G.c f984) (G.c cu.c2) (G.d f990) f98
  have f1059 : G.Pos u (G.R a) (G.R (G.R e)) := G.gpq (G.c f69) f1010 rue.u2 f106 ruw.u1
  have f1060 : G.Pos u (G.R u) (G.R (G.R e)) := G.gpq f20 f1010 f1059 (G.d f264) f106
  have f1061 : G.Pos u d (G.R (G.R u)) := G.gpq ldu.v0 (G.d f990) f1058 (G.d bduw.v0) f106
  have f1068 : G.Pos u (G.R b) (G.R e) := G.gpq (G.d f81) (G.d f1042) f107 (G.c f1039) f108
  have f1069 : G.Pos u (G.R e) (G.R (G.R e)) := G.gpq f107 (G.d f364) f1059 (G.d f363) ldu.v1
  have f1073 : G.Pos (G.R e) v (G.R b) := G.gpq (G.c f120) (G.c f513) (G.d f1068) (G.d f127) (G.d f107)
  have f1074 : G.Pos (G.R e) (G.R (G.R b)) v := G.gpp (G.c f1026) (G.d f127) f784 (G.c f120) (G.d f107)
  have f1078 : G.Pos (G.R e) (G.R (G.R w)) u := G.gpp f782 (G.d f107) f785 (G.c f1069) f526
  have f1080 : G.Pos (G.R e) (G.R (G.R f)) u := G.gpp f753 (G.d f107) (G.c f679) (G.c f1069) f526
  have f1082 : G.Pos u (G.R b) (G.R (G.R b)) := G.gpq (G.d f81) f1031 f979 (G.c f1039) f108
  have f1083 : G.Pos u (G.R b) (G.R (G.R u)) := G.gpq (G.d f81) (G.d f1040) f1058 (G.c f1039) f108
  have f1085 : G.Pos u (G.R b) (G.R (G.R e)) := G.gpq (G.d f81) f1035 f1059 (G.c f1039) f108
  have f1086 : G.Pos b (G.R b) w := G.gpq (G.c f109) cw.c3 ruw.v0 (G.d f855) f949
  have f1089 : G.Pos a (G.R a) (G.R (G.R u)) := G.gpq cv.c2 (G.d f971) luv.u2 (G.d f217) f111
  have f1090 : G.Pos a v (G.R (G.R a)) := G.gpp f111 (G.d f916) f943 (G.c f923) f957
  have f1092 : G.Pos a (G.R u) (G.R (G.R u)) := G.gpq luv.u1 (G.d f971) luv.u2 (G.d f250) f111
  have f1093 : G.Pos v (G.R (G.R e)) a := G.gpm (G.c f111) rve.u2 (G.d f1015) (G.d cv.c1) rvw.u1
  have f1094 : G.Pos v (G.R u) (G.R (G.R b)) := G.gpp (G.d f267) (G.c f943) (G.c luv.u1) (G.d f964) (G.c f111)
  have f1098 : G.Pos v (G.R v) (G.R (G.R e)) := G.gpp (G.d f427) f1093 f22 (G.d f1015) (G.c f111)
  have f1103 : G.Pos v (G.R b) (G.R (G.R b)) := G.gpp (G.c f1073) (G.c f943) (G.c f76) (G.d f1074) (G.c f112)
  have f1108 : G.Pos a (G.R f) (G.R (G.R u)) := G.gpq f113 (G.d f1049) luv.u2 (G.c f926) f1090
  have f1109 : G.Pos (G.R f) a (G.R b) := G.gpq (G.c f1030) f1041 (G.c f226) (G.d f113) f1043
  have f1110 : G.Pos a e (G.R (G.R a)) := G.gpp f114 (G.d f916) f946 (G.c f923) f957
  have f1117 : G.Pos a (G.R b) (G.R (G.R u)) := G.gpq f79 f1108 lue.u2 (G.c f1109) f116
  have f1119 : G.Pos a (G.R b) (G.R d) := G.gpq f79 (G.d f1033) lde.u1 (G.c f1109) f116
  have f1121 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f117) (G.d f916) (G.c f928) (G.c f921) f942
  have f1122 : G.Pos a w (G.R (G.R a)) := G.gpq cw.c1 (G.c f921) f1121 luw.u1 (G.d f117)
  have f1123 : G.Pos a b (G.R d) := G.gpp (G.d f117) (G.c f924) f1121 f978 (G.c f921)
  have f1124 : G.Pos (G.R u) (G.R (G.R b)) w := G.gpp (G.c f942) (G.c ruw.v0) (G.c f949) (G.d luw.u1) (G.c f117)
  have f1127 : G.Pos v w (G.R (G.R b)) := G.gpq rvw.u0 (G.d f952) (G.d cv.c3) qvw.t1 (G.d f118)
  have f1128 : G.Pos v b (G.R d) := G.gpp (G.d f118) (G.d f445) (G.d cv.c3) (G.d f332) (G.d f952)
  have f1131 : G.Pos v (G.R (G.R e)) u := G.gpm f24 rve.u2 f1098 (G.d ruv.u0) (G.d f118)
  have f1133 : G.Pos v (G.R v) (G.R (G.R w)) := G.gpq (G.d f118) (G.d f496) rvw.u2 (G.d f332) f1128
  have f1134 : G.Pos v e (G.R (G.R w)) := G.gpq rve.u0 f1133 rvw.u2 qve.t1 (G.d f118)
  have f1138 : G.Pos v (G.R v) (G.R (G.R f)) := G.gpq (G.d f118) (G.d f485) rvf.u2 (G.d f332) f1128
  have f1140 : G.Pos v e (G.R (G.R f)) := G.gpq rve.u0 f1138 rvf.u2 qve.t1 (G.d f118)
  have f1147 : G.Pos u (G.R (G.R e)) a := G.gpm f98 (G.d f1131) f1010 (G.d luv.u0) (G.d f119)
  have f1148 : G.Pos u v (G.R (G.R w)) := G.gpq ruv.u0 (G.d f1078) ruw.u2 (G.d f120) rue.u1
  have f1149 : G.Pos u v (G.R (G.R f)) := G.gpq ruv.u0 (G.d f1080) ruf.u2 (G.d f120) rue.u1
  have f1150 : G.Pos u (G.R b) (G.R (G.R w)) := G.gpq f247 (G.d f1078) f1148 f1068 (G.d f120)
  have f1151 : G.Pos u (G.R b) (G.R (G.R f)) := G.gpq f247 (G.d f1080) f1149 f1068 (G.d f120)
  have f1152 : G.Pos u (G.R u) (G.R (G.R w)) := G.gpq quv.t1 (G.d f1078) f1148 (G.d f265) (G.d f120)
  have f1158 : G.Pos u d (G.R (G.R w)) := G.gpq (G.d bduv.u0) (G.d f1078) f1148 (G.d bdue.v0) (G.d f120)
  have f1159 : G.Pos u (G.R f) (G.R (G.R w)) := G.gpq (G.d f121) (G.d f1078) f1148 (G.d f1042) (G.d f120)
  have f1161 : G.Pos u (G.R f) (G.R (G.R f)) := G.gpq (G.d f121) (G.d f1080) f1149 (G.d f1042) (G.d f120)
  have f1162 : G.Pos v (G.R e) (G.R (G.R w)) := G.gpp (G.d f466) (G.c f1148) f120 (G.d f496) (G.c f997)
  have f1163 : G.Pos v (G.R f) (G.R (G.R w)) := G.gpp (G.d f1045) (G.c f1148) f121 f1162 f120
  have f1164 : G.Pos v (G.R e) (G.R (G.R f)) := G.gpp (G.d f466) (G.c f1149) f120 (G.d f485) (G.c f997)
  have f1165 : G.Pos v (G.R f) (G.R (G.R f)) := G.gpp (G.d f1045) (G.c f1149) f121 f1164 f120
  have f1166 : G.Pos u (G.R (G.R w)) a := G.gpm f102 f1148 f1159 (G.d luv.u0) (G.d f121)
  have f1167 : G.Pos u (G.R (G.R f)) a := G.gpm f102 f1149 f1161 (G.d luv.u0) (G.d f121)
  have f1169 : G.Pos u (G.R a) (G.R (G.R f)) := G.gpq (G.d luv.v0) f1161 f1149 f108 (G.d f121)
  have f1170 : G.Pos v (G.R (G.R w)) a := G.gpq f1163 (G.c luv.u0) (G.c f113) (G.c f1148) f121
  have f1171 : G.Pos v (G.R (G.R f)) a := G.gpq f1165 (G.c luv.u0) (G.c f113) (G.c f1149) f121
  have f1194 : G.Pos e (G.R (G.R u)) v := G.gpq f654 (G.c f1134) (G.c f122) (G.c f775) (G.d f727)
  have f1199 : G.Pos e d (G.R (G.R f)) := G.gpp (G.d bdew.v0) (G.c f1140) bdve.u0 befw.v2 (G.c f122)
  have f1217 : G.Pos v (G.R (G.R u)) u := G.gpm f121 (G.d f1194) (G.d f638) (G.d buve.u0) f124
  have f1231 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl f130
  have f1232 : G.Pos b (G.R d) u := G.gpq (G.d f289) (G.c ruv.u0) f131 (G.c f1128) ruv.v0
  have f1233 : G.Pos u w (G.R (G.R b)) := G.gpq ruw.u0 f980 (G.d cu.c3) quw.t1 (G.d f131)
  have f1234 : G.Pos u w (G.R (G.R w)) := G.gpq ruw.u0 f1152 ruw.u2 quw.t1 (G.d f131)
  have f1235 : G.Pos u w (G.R d) := G.gpq ruw.u0 (G.d f290) (G.d f1232) quw.t1 (G.d f131)
  have f1237 : G.Pos (G.R (G.R a)) (G.R (G.R w)) a := G.rotP rfl rfl (G.cube a).symm f132
  have f1238 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R a) := G.gpp f1237 (G.d f132) (G.c f783) (G.c f180) f923
  have f1240 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R w)) := G.rotP rfl rfl rfl f133
  have f1241 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f134
  have f1242 : G.Pos (G.R a) (G.R (G.R b)) d := G.gpq (G.d f908) (G.d cd.d3) f135 (G.c f975) f180
  have f1245 : G.Pos (G.R (G.R a)) (G.R (G.R b)) d := G.gpp f916 (G.c f135) f908 (G.d f977) (G.c f180)
  have f1246 : G.Pos (G.R (G.R a)) (G.R (G.R u)) d := G.gpp f1049 (G.c f135) f1050 (G.d f977) (G.c f180)
  have f1248 : G.Pos (G.R (G.R a)) (G.R (G.R w)) d := G.gpp f1237 (G.c f135) f1238 (G.d f977) (G.c f180)
  have f1256 : G.Pos (G.R a) (G.R d) (G.R (G.R w)) := G.gpp f179 (G.c f140) f237 (G.d f1238) f86
  have f1260 : G.Pos (G.R (G.R e)) b (G.R d) := G.gpq (G.d rue.u2) (G.c f573) (G.c f364) (G.d f142) (G.d f1059)
  have f1263 : G.Pos (G.R (G.R f)) b (G.R d) := G.gpq (G.d ruf.u2) (G.c f612) (G.c f384) (G.d f144) (G.d f1169)
  have f1265 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f916 (G.d f145) f1245 (G.d f1121) (G.d f977)
  have f1266 : G.Pos (G.R (G.R a)) (G.R (G.R u)) b := G.gpp f1049 (G.d f145) f1246 (G.d f1121) (G.d f977)
  have f1267 : G.Pos (G.R (G.R a)) (G.R (G.R w)) b := G.gpp f1237 (G.d f145) f1248 (G.d f1121) (G.d f977)
  have f1270 : G.Pos (G.R (G.R a)) (G.R (G.R u)) e := G.gpp f1266 (G.c f149) f1246 (G.d f161) (G.d f145)
  have f1274 : G.Pos b (G.R (G.R a)) u := G.gpq f145 cu.c3 rdu.u0 (G.d f1265) f950
  have f1275 : G.Pos b (G.R (G.R a)) v := G.gpq f145 cv.c3 rdv.u0 (G.d f1265) f950
  have f1276 : G.Pos b (G.R (G.R a)) w := G.gpq f145 cw.c3 rdw.u0 (G.d f1265) f950
  have f1277 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpq (G.d f34) (G.d f1265) f950 (G.d f311) f145
  have f1278 : G.Pos b (G.R d) (G.R (G.R u)) := G.gpq (G.d f34) (G.d f1266) rdu.u2 (G.d f311) f145
  have f1279 : G.Pos b (G.R d) w := G.gpq (G.d f34) f1276 rdw.u0 (G.d f311) f145
  have f1280 : G.Pos (G.R (G.R a)) (G.R (G.R b)) u := G.gpp f916 (G.c f146) f1245 (G.d f976) (G.d f977)
  have f1281 : G.Pos (G.R (G.R a)) (G.R (G.R u)) u := G.gpp f1049 (G.c f146) f1246 (G.d f976) (G.d f977)
  have f1283 : G.Pos (G.R (G.R a)) (G.R (G.R w)) u := G.gpp f1237 (G.c f146) f1248 (G.d f976) (G.d f977)
  have f1286 : G.Pos u v (G.R (G.R a)) := G.gpq ruv.u0 (G.d f146) (G.d f1274) (G.d bduv.u0) (G.d rdu.u0)
  have f1287 : G.Pos u w (G.R (G.R a)) := G.gpq ruw.u0 (G.d f146) (G.d f1274) (G.d bduw.u0) (G.d rdu.u0)
  have f1288 : G.Pos u (G.R d) (G.R (G.R u)) := G.gpq (G.d f39) (G.d f1281) f1061 (G.d f312) (G.d f146)
  have f1289 : G.Pos d (G.R (G.R w)) w := G.gpq (G.d f1248) (G.c bduw.u0) f148 (G.c f1158) f146
  have f1290 : G.Pos (G.R (G.R a)) (G.R (G.R b)) v := G.gpp f916 (G.c f147) f1245 (G.d f1090) (G.d f977)
  have f1291 : G.Pos (G.R (G.R a)) (G.R (G.R u)) v := G.gpp f1049 (G.c f147) f1246 (G.d f1090) (G.d f977)
  have f1293 : G.Pos (G.R (G.R a)) (G.R (G.R w)) v := G.gpp f1237 (G.c f147) f1248 (G.d f1090) (G.d f977)
  have f1297 : G.Pos v (G.R d) (G.R (G.R u)) := G.gpq (G.d f35) (G.d f1291) bduv.u2 (G.d f313) (G.d f147)
  have f1300 : G.Pos (G.R (G.R a)) (G.R (G.R u)) w := G.gpp f1049 (G.c f148) f1246 (G.d f1122) (G.d f977)
  have f1302 : G.Pos (G.R (G.R a)) (G.R (G.R w)) w := G.gpp f1237 (G.c f148) f1248 (G.d f1122) (G.d f977)
  have f1303 : G.Pos w (G.R b) (G.R (G.R w)) := G.gpq (G.d rdw.v0) (G.d f1302) (G.d f1289) (G.d f768) (G.d f148)
  have f1304 : G.Pos w (G.R d) (G.R (G.R u)) := G.gpq (G.d f36) (G.d f1300) bduw.u2 (G.d f315) (G.d f148)
  have f1306 : G.Pos w (G.R d) (G.R (G.R w)) := G.gpq (G.d f36) (G.d f1302) (G.d f1289) (G.d f315) (G.d f148)
  have f1308 : G.Pos e (G.R (G.R a)) (G.R (G.R f)) := G.gpq (G.d f149) (G.c f747) f1199 (G.d f1270) bdue.u2
  have f1310 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f157
  have f1311 : G.Pos (G.R b) (G.R (G.R w)) a := G.gpq f597 (G.d f931) (G.c f1119) (G.c f1240) f157
  have f1312 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f931 (G.d f462) (G.c f916) (G.d f157) (G.d f84)
  have f1313 : G.Pos (G.R (G.R b)) a (G.R (G.R u)) := G.gpp f931 (G.c f274) f1312 (G.d f929) (G.d f157)
  have f1314 : G.Pos (G.R (G.R b)) a (G.R (G.R v)) := G.gpp f931 (G.c f437) f1312 (G.d f930) (G.d f157)
  have f1315 : G.Pos (G.R (G.R b)) a (G.R (G.R w)) := G.gpp f931 (G.c f599) f1312 f1240 (G.d f157)
  have f1316 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R u)) := G.gpp (G.c f854) (G.c f274) (G.c f460) (G.d f929) (G.d f157)
  have f1318 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R w)) := G.gpp (G.c f854) (G.c f599) (G.c f460) f1240 (G.d f157)
  have f1319 : G.Pos (G.R (G.R b)) b (G.R (G.R u)) := G.gpp (G.c f855) (G.c f274) (G.d f1277) (G.d f929) (G.d f157)
  have f1321 : G.Pos (G.R (G.R b)) b (G.R (G.R w)) := G.gpp (G.c f855) (G.c f599) (G.d f1277) f1240 (G.d f157)
  have f1322 : G.Pos (G.R (G.R b)) u (G.R (G.R u)) := G.gpp (G.d f1082) (G.c f274) (G.c f283) (G.d f929) (G.d f157)
  have f1324 : G.Pos (G.R (G.R b)) u (G.R (G.R w)) := G.gpp (G.d f1082) (G.c f599) (G.c f283) f1240 (G.d f157)
  have f1325 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R u)) := G.gpp (G.c f856) (G.c f274) (G.c f244) (G.d f929) (G.d f157)
  have f1326 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R v)) := G.gpp (G.c f856) (G.c f437) (G.c f244) (G.d f930) (G.d f157)
  have f1327 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R w)) := G.gpp (G.c f856) (G.c f599) (G.c f244) f1240 (G.d f157)
  have f1328 : G.Pos (G.R (G.R b)) v (G.R (G.R u)) := G.gpp (G.d f1103) (G.c f274) (G.c f445) (G.d f929) (G.d f157)
  have f1330 : G.Pos (G.R (G.R b)) w (G.R (G.R u)) := G.gpp (G.c f936) (G.c f274) (G.c f601) (G.d f929) (G.d f157)
  have f1336 : G.Pos (G.R (G.R b)) v (G.R (G.R w)) := G.gpp (G.d f1103) (G.c f599) (G.c f445) f1240 (G.d f157)
  have f1344 : G.Pos (G.R (G.R b)) w (G.R (G.R w)) := G.gpp (G.c f936) (G.c f599) (G.c f601) f1240 (G.d f157)
  have f1346 : G.Pos (G.R (G.R b)) d (G.R (G.R w)) := G.gpp (G.c f859) (G.c f599) (G.c f322) f1240 (G.d f157)
  have f1350 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R d)) := G.gpp f274 f879 (G.c f157) f302 (G.c f248)
  have f1352 : G.Pos a (G.R u) (G.R (G.R w)) := G.gpq (G.d f117) (G.d f1311) (G.d f96) (G.c f166) (G.d f14)
  have f1356 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R a) := G.gpp (G.c f1308) (G.d f74) (G.c f566) (G.c f188) (G.c f173)
  have f1357 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f179
  have f1358 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f1357 (G.d f179) (G.c f878) (G.c f180) f924
  have f1359 : G.Pos a (G.R a) (G.R (G.R w)) := G.gpq hab.t1 (G.d f1237) (G.d f96) (G.d f180) f1121
  have f1360 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpp (G.d f180) (G.c f1241) f975 (G.d f1357) (G.d f916)
  have f1361 : G.Pos a (G.R u) (G.R (G.R d)) := G.gpq (G.d f214) (G.d f1357) f1360 (G.c f921) (G.d f180)
  have f1362 : G.Pos a (G.R d) (G.R (G.R u)) := G.gpq (G.d f218) (G.d f1049) f1089 (G.c f924) (G.d f180)
  have f1364 : G.Pos a (G.R v) (G.R (G.R d)) := G.gpq (G.d f216) (G.d f1357) f1360 (G.c f922) (G.d f180)
  have f1368 : G.Pos a (G.R d) (G.R (G.R w)) := G.gpq (G.d f218) (G.d f1237) f1359 (G.c f924) (G.d f180)
  have f1369 : G.Pos a (G.R e) (G.R (G.R w)) := G.gpq (G.d f219) (G.d f1237) f1359 (G.c f925) (G.d f180)
  have f1370 : G.Pos a (G.R f) (G.R (G.R w)) := G.gpq (G.d f231) (G.d f1237) f1359 (G.c f926) (G.d f180)
  have f1372 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f218) (G.d f1357) f1360 (G.c f924) (G.d f180)
  have f1373 : G.Pos a (G.R e) (G.R (G.R d)) := G.gpq (G.d f219) (G.d f1357) f1360 (G.c f925) (G.d f180)
  have f1374 : G.Pos a (G.R f) (G.R (G.R d)) := G.gpq (G.d f231) (G.d f1357) f1360 (G.c f926) (G.d f180)
  have f1376 : G.Pos (G.R a) (G.R (G.R w)) d := G.gpq (G.d f1238) (G.d cd.d3) f135 (G.c f1359) f180
  have f1377 : G.Pos (G.R a) (G.R (G.R d)) d := G.gpq (G.d f1358) (G.d cd.d3) f135 (G.c f1360) f180
  have f1378 : G.Pos (G.R (G.R a)) (G.R (G.R d)) b := G.gpp f1357 (G.c f86) f1358 (G.d f1121) (G.c f180)
  have f1386 : G.Pos (G.R (G.R a)) (G.R (G.R d)) e := G.gpp f1357 (G.c f188) f1358 (G.d f1110) (G.c f180)
  have f1389 : G.Pos a d (G.R (G.R w)) := G.gpq f61 f1352 (G.d f96) (G.d f181) (G.d f117)
  have f1390 : G.Pos a d (G.R (G.R d)) := G.gpp (G.d f181) (G.c f1241) f945 f1361 f942
  have f1391 : G.Pos (G.R u) (G.R (G.R d)) d := G.gpp (G.c f1361) (G.d f151) (G.c f234) (G.c f181) (G.c f214)
  have f1392 : G.Pos (G.R u) (G.R (G.R d)) b := G.gpp (G.c f1361) (G.d rdu.u1) f1391 (G.c f117) (G.c f181)
  have f1393 : G.Pos (G.R u) (G.R b) (G.R (G.R d)) := G.gpn f1391 (G.d f166) (G.c f1361) (G.d rdu.v1) (G.c f181)
  have f1403 : G.Pos d (G.R (G.R d)) b := G.gpq (G.d f1391) (G.d f61) (G.c rdu.u1) (G.c f1390) f181
  have f1404 : G.Pos d (G.R b) (G.R (G.R d)) := G.gpp rdu.v1 (G.c f1390) (G.c f78) (G.d f1391) f181
  have f1407 : G.Pos d (G.R v) (G.R (G.R d)) := G.gpp bduv.v1 (G.c f1390) f182 (G.d f1391) f181
  have f1414 : G.Pos (G.R v) (G.R (G.R d)) b := G.gpp (G.c f1364) (G.d rdv.u1) (G.c f1407) (G.c f89) (G.c f182)
  have f1416 : G.Pos (G.R v) (G.R (G.R d)) u := G.gpp (G.c f1364) (G.c bduv.v0) (G.c f1407) (G.c f97) (G.c f182)
  have f1418 : G.Pos (G.R v) (G.R (G.R d)) w := G.gpp (G.c f1364) (G.d bdvw.u1) (G.c f1407) (G.d lvw.u1) (G.c f182)
  have f1431 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq f78 f1372 f1390 f1119 (G.d f184)
  have f1432 : G.Pos (G.R d) (G.R (G.R d)) b := G.gpp (G.c f1372) (G.c f34) f877 (G.d f1123) (G.c f184)
  have f1433 : G.Pos (G.R d) (G.R (G.R d)) u := G.gpp (G.c f1372) (G.c f39) f877 (G.d ldu.u1) (G.c f184)
  have f1434 : G.Pos (G.R d) (G.R (G.R e)) a := G.gpp f360 (G.c f184) f525 (G.c f1362) f323
  have f1435 : G.Pos (G.R d) (G.R (G.R f)) a := G.gpp f381 (G.c f184) f575 (G.c f1362) f323
  have f1454 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f187
  have f1456 : G.Pos e (G.R b) (G.R (G.R d)) := G.gpq (G.d f67) (G.d f1386) lde.v2 (G.d f173) (G.d f188)
  have f1463 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f204
  have f1464 : G.Pos (G.R (G.R b)) (G.R (G.R w)) (G.R (G.R u)) := G.gpq f1240 (G.d f791) (G.d f929) (G.c f772) (G.d f204)
  have f1466 : G.Pos (G.R (G.R b)) (G.R (G.R w)) (G.R (G.R v)) := G.gpq f1240 (G.d f793) (G.d f930) (G.c f772) (G.d f204)
  have f1469 : G.Pos (G.R b) (G.R (G.R d)) u := G.gpp (G.c f1431) (G.c f209) (G.c f1456) (G.d f75) (G.d f79)
  have f1470 : G.Pos (G.R b) (G.R (G.R d)) b := G.gpp f1469 (G.d ce.d2) (G.c f1456) (G.c f914) (G.c f209)
  have f1474 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f212
  have f1475 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R a) := G.gpp f1474 (G.d f212) (G.c f531) (G.c f180) f925
  have f1476 : G.Pos (G.R (G.R a)) (G.R (G.R e)) u := G.gpp f1474 (G.c f213) f1475 (G.d f976) (G.c f180)
  have f1477 : G.Pos (G.R (G.R a)) (G.R (G.R e)) b := G.gpp f1476 (G.c f86) f1475 (G.c f1274) (G.c f213)
  have f1478 : G.Pos (G.R (G.R a)) (G.R (G.R e)) v := G.gpp f1476 (G.c f215) f1475 (G.d f1286) (G.c f213)
  have f1479 : G.Pos (G.R (G.R a)) (G.R (G.R e)) w := G.gpp f1476 (G.c f189) f1475 (G.d f1287) (G.c f213)
  have f1483 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpq hab.t1 (G.d f1434) (G.d f91) (G.d f218) f1123
  have f1484 : G.Pos a (G.R a) (G.R (G.R f)) := G.gpq hab.t1 (G.d f1435) (G.d f93) (G.d f218) f1123
  have f1485 : G.Pos a (G.R b) (G.R (G.R e)) := G.gpq (G.d f65) (G.d f1434) f1483 f1119 (G.d f218)
  have f1486 : G.Pos a (G.R b) (G.R (G.R f)) := G.gpq (G.d f65) (G.d f1435) f1484 f1119 (G.d f218)
  have f1489 : G.Pos a (G.R v) (G.R (G.R e)) := G.gpq (G.d f216) (G.d f1434) f1483 (G.d f954) (G.d f218)
  have f1493 : G.Pos a (G.R e) (G.R (G.R e)) := G.gpq (G.d f219) (G.d f1434) f1483 (G.d f1029) (G.d f218)
  have f1494 : G.Pos a (G.R e) (G.R (G.R f)) := G.gpq (G.d f219) (G.d f1435) f1484 (G.d f1029) (G.d f218)
  have f1495 : G.Pos a (G.R f) (G.R (G.R e)) := G.gpq (G.d f231) (G.d f1434) f1483 (G.d f1033) (G.d f218)
  have f1496 : G.Pos a (G.R f) (G.R (G.R f)) := G.gpq (G.d f231) (G.d f1435) f1484 (G.d f1033) (G.d f218)
  have f1497 : G.Pos (G.R a) (G.R (G.R e)) d := G.gpq (G.d f573) (G.d cd.d3) (G.c f154) (G.c f1483) f218
  have f1498 : G.Pos (G.R a) (G.R (G.R f)) d := G.gpq (G.d f612) (G.d cd.d3) (G.c f154) (G.c f1484) f218
  have f1499 : G.Pos (G.R (G.R b)) a (G.R (G.R f)) := G.rotP rfl (G.cube a).symm rfl f220
  have f1500 : G.Pos (G.R (G.R b)) (G.R (G.R f)) b := G.rotP rfl rfl (G.cube b).symm f226
  have f1503 : G.Pos (G.R (G.R a)) (G.R (G.R f)) a := G.rotP rfl rfl (G.cube a).symm f230
  have f1504 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl f232
  have f1505 : G.Pos (G.R (G.R u)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f233
  have f1506 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.d f932) (G.c f235) f909 f1504 (G.c f866)
  have f1507 : G.Pos (G.R (G.R d)) (G.R u) (G.R (G.R b)) := G.gpq (G.c f1392) (G.d f1506) (G.c f1310) (G.d f235) (G.c f1378)
  have f1508 : G.Pos (G.R (G.R d)) (G.R b) (G.R (G.R b)) := G.gpq (G.d f1393) (G.d f1506) f1507 (G.d f927) (G.d f235)
  have f1513 : G.Pos b (G.R (G.R u)) (G.R (G.R d)) := G.gpq (G.d f503) (G.d f1310) (G.d f241) (G.c f1319) (G.d f1051)
  have f1515 : G.Pos b (G.R (G.R w)) (G.R (G.R d)) := G.gpq f140 (G.d f1310) (G.d f241) (G.c f1321) (G.d f1051)
  have f1517 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R b)) := G.gpq (G.c f241) (G.d f1506) (G.c f1310) (G.c f1358) (G.c f1378)
  have f1518 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R u)) := G.gpq (G.c f241) (G.d f1504) (G.d f1513) (G.c f1358) (G.c f1378)
  have f1519 : G.Pos (G.R (G.R d)) d (G.R (G.R b)) := G.gpq (G.c f1403) f1517 (G.c f1310) (G.c f1377) (G.c f241)
  have f1528 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R w)) := G.gpq (G.c f241) (G.d f608) (G.d f1515) (G.c f876) (G.c f1432)
  have f1531 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R d)) := G.gpp f929 (G.c f242) f284 (G.c f1508) f854
  have f1533 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R d)) := G.gpp (G.c f1240) (G.c f242) f602 (G.c f1508) f854
  have f1547 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R u)) := G.rotP rfl rfl rfl f243
  have f1548 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R u) := G.gpp f1463 (G.c f244) (G.c f512) (G.d f949) (G.d f1277)
  have f1549 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R u) := G.gpp f1500 (G.c f244) (G.c f562) (G.d f949) (G.d f1277)
  have f1556 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R v)) := G.gpp (G.d f1507) (G.c f437) (G.c f1350) f1326 (G.c f244)
  have f1561 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R w)) := G.gpp (G.d f1507) (G.c f599) (G.c f1350) f1327 (G.c f244)
  have f1562 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R w)) := G.gpp f1548 (G.c f599) (G.c f512) f1327 (G.c f244)
  have f1563 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R w)) := G.gpp f1549 (G.c f599) (G.c f562) f1327 (G.c f244)
  have f1565 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R e)) := G.gpq f300 (G.d f1548) (G.d f346) (G.c f1325) (G.d f244)
  have f1569 : G.Pos (G.R u) (G.R (G.R w)) (G.R (G.R e)) := G.gpq (G.d f387) (G.d f1548) (G.d f346) (G.c f1327) (G.d f244)
  have f1570 : G.Pos (G.R u) (G.R (G.R w)) (G.R (G.R f)) := G.gpq (G.d f387) (G.d f1549) (G.d f367) (G.c f1327) (G.d f244)
  have f1571 : G.Pos (G.R (G.R b)) (G.R (G.R d)) u := G.rotP rfl rfl (G.cube u).symm f248
  have f1572 : G.Pos (G.R (G.R u)) (G.R (G.R v)) a := G.gpn (G.d f1362) (G.c f617) (G.d f1117) (G.d f341) (G.d f248)
  have f1573 : G.Pos (G.R (G.R u)) (G.R (G.R w)) a := G.gpn (G.d f1362) (G.c f681) (G.d f1117) (G.d f401) (G.d f248)
  have f1574 : G.Pos (G.R (G.R u)) (G.R (G.R e)) a := G.gpn (G.d f1362) (G.c f642) (G.d f1117) (G.d f360) (G.d f248)
  have f1575 : G.Pos (G.R (G.R u)) (G.R (G.R f)) a := G.gpn (G.d f1362) (G.c f664) (G.d f1117) (G.d f381) (G.d f248)
  have f1576 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R a) := G.gpn (G.c f461) (G.c f617) (G.c f284) (G.d f341) (G.d f248)
  have f1577 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R a) := G.gpn (G.c f461) (G.c f681) (G.c f284) (G.d f401) (G.d f248)
  have f1578 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R a) := G.gpn (G.c f461) (G.c f642) (G.c f284) (G.d f360) (G.d f248)
  have f1579 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R a) := G.gpn (G.c f461) (G.c f664) (G.c f284) (G.d f381) (G.d f248)
  have f1580 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R (G.R v)) := G.gpm (G.d f341) (G.d f285) (G.d f463) (G.c f617) (G.d f248)
  have f1582 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R (G.R e)) := G.gpm (G.d f360) (G.d f285) (G.d f463) (G.c f642) (G.d f248)
  have f1583 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R (G.R f)) := G.gpm (G.d f381) (G.d f285) (G.d f463) (G.c f664) (G.d f248)
  have f1584 : G.Pos (G.R (G.R u)) (G.R (G.R v)) b := G.gpn (G.d f1278) (G.c f617) (G.c f901) (G.d f341) (G.d f248)
  have f1585 : G.Pos (G.R (G.R u)) (G.R (G.R w)) b := G.gpn (G.d f1278) (G.c f681) (G.c f901) (G.d f401) (G.d f248)
  have f1586 : G.Pos (G.R (G.R u)) (G.R (G.R e)) b := G.gpn (G.d f1278) (G.c f642) (G.c f901) (G.d f360) (G.d f248)
  have f1589 : G.Pos (G.R (G.R u)) (G.R (G.R w)) u := G.gpn (G.d f1288) (G.c f681) (G.d f1083) (G.d f401) (G.d f248)
  have f1590 : G.Pos (G.R (G.R u)) (G.R (G.R e)) u := G.gpn (G.d f1288) (G.c f642) (G.d f1083) (G.d f360) (G.d f248)
  have f1595 : G.Pos (G.R (G.R u)) (G.R (G.R w)) v := G.gpn (G.d f1297) (G.c f681) (G.c f619) (G.d f401) (G.d f248)
  have f1596 : G.Pos (G.R (G.R u)) (G.R (G.R e)) v := G.gpn (G.d f1297) (G.c f642) (G.c f619) (G.d f360) (G.d f248)
  have f1597 : G.Pos (G.R (G.R u)) (G.R (G.R f)) v := G.gpn (G.d f1297) (G.c f664) (G.c f619) (G.d f381) (G.d f248)
  have f1603 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R d)) := G.gpn (G.c f302) (G.c f617) (G.c f1531) (G.d f341) (G.d f248)
  have f1607 : G.Pos (G.R (G.R u)) (G.R (G.R e)) w := G.gpn (G.d f1304) (G.c f642) (G.c f684) (G.d f360) (G.d f248)
  have f1610 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R d)) := G.gpn (G.c f302) (G.c f681) (G.c f1531) (G.d f401) (G.d f248)
  have f1613 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R d)) := G.gpn (G.c f302) (G.c f642) (G.c f1531) (G.d f360) (G.d f248)
  have f1614 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R d)) := G.gpn (G.c f302) (G.c f664) (G.c f1531) (G.d f381) (G.d f248)
  have f1618 : G.Pos (G.R (G.R d)) b u := G.rotP rfl (G.cube b).symm (G.cube u).symm f274
  have f1635 : G.Pos (G.R (G.R b)) (G.R (G.R d)) v := G.gpp f1571 (G.c f445) (G.c f1350) (G.d f993) (G.c f283)
  have f1636 : G.Pos (G.R (G.R b)) (G.R (G.R d)) w := G.gpp f1571 (G.c f601) (G.c f1350) (G.d f1233) (G.c f283)
  have f1638 : G.Pos u b (G.R (G.R u)) := G.gpp (G.d f1232) (G.c f1322) (G.d cu.c3) f1288 (G.d f283)
  have f1639 : G.Pos u w (G.R (G.R u)) := G.gpp f1235 (G.c f1322) f1233 f1288 (G.d f283)
  have f1642 : G.Pos u (G.R (G.R w)) (G.R (G.R d)) := G.gpq (G.d f404) (G.d f1571) (G.d f1433) (G.c f1324) (G.d f283)
  have f1649 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R (G.R d)) := G.gpp (G.c f1582) (G.c f927) (G.c f516) f1504 (G.c f285)
  have f1650 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R (G.R d)) := G.gpp (G.c f1583) (G.c f927) (G.c f566) f1504 (G.c f285)
  have f1656 : G.Pos (G.R (G.R u)) a b := G.gpp f1505 (G.d f1278) (G.d f1362) (G.c f1513) (G.c f302)
  have f1659 : G.Pos (G.R (G.R d)) a b := G.gpn (G.d f1513) (G.d f1372) (G.c f1432) (G.d f1505) (G.d f302)
  have f1661 : G.Pos (G.R (G.R d)) (G.R (G.R w)) a := G.gpm (G.d f1505) (G.d f608) (G.d f1610) (G.d f1372) (G.d f302)
  have f1662 : G.Pos (G.R (G.R d)) (G.R (G.R e)) a := G.gpm (G.d f1505) (G.d f522) (G.d f1613) (G.d f1372) (G.d f302)
  have f1663 : G.Pos (G.R (G.R d)) (G.R (G.R f)) a := G.gpm (G.d f1505) (G.d f572) (G.d f1614) (G.d f1372) (G.d f302)
  have f1664 : G.Pos (G.R (G.R b)) (G.R (G.R e)) d := G.gpp f1463 (G.c f322) (G.c f512) (G.d f950) (G.d f1277)
  have f1665 : G.Pos (G.R (G.R b)) (G.R (G.R f)) d := G.gpp f1500 (G.c f322) (G.c f562) (G.d f950) (G.d f1277)
  have f1670 : G.Pos d (G.R (G.R w)) (G.R (G.R e)) := G.gpq (G.d f614) (G.d f1664) (G.d f525) (G.c f1346) (G.d f322)
  have f1671 : G.Pos d (G.R (G.R w)) (G.R (G.R f)) := G.gpq (G.d f614) (G.d f1665) (G.d f575) (G.c f1346) (G.d f322)
  have f1700 : G.Pos v b (G.R (G.R u)) := G.gpp (G.d ruv.v0) (G.c f1328) (G.d cv.c3) (G.d f340) f1094
  have f1702 : G.Pos (G.R (G.R d)) v u := G.rotP rfl (G.cube v).symm (G.cube u).symm f341
  have f1707 : G.Pos (G.R (G.R e)) (G.R (G.R u)) (G.R (G.R w)) := G.gpq (G.d f1565) (G.d f546) (G.d f1569) (G.c f360) (G.c f346)
  have f1710 : G.Pos (G.R (G.R e)) (G.R (G.R d)) u := G.rotP rfl rfl (G.cube u).symm f349
  have f1711 : G.Pos w b (G.R (G.R u)) := G.gpp (G.d ruw.v0) (G.c f1330) (G.d cw.c3) (G.d f351) (G.d f1124)
  have f1715 : G.Pos (G.R (G.R e)) (G.R (G.R u)) (G.R (G.R f)) := G.gpq (G.d f651) (G.d f537) (G.d f753) (G.c f360) (G.d f521)
  have f1718 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R a) := G.gpp f1710 (G.c f573) (G.c f522) (G.d f1059) (G.c f364)
  have f1719 : G.Pos (G.R (G.R e)) (G.R (G.R d)) b := G.gpp f1710 f1260 (G.c f522) (G.d rue.u2) (G.c f364)
  have f1720 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R b) := G.gpp f1710 (G.d f510) (G.c f522) (G.d f1085) (G.c f364)
  have f1721 : G.Pos (G.R (G.R e)) (G.R (G.R d)) v := G.gpp f1710 (G.c f474) (G.c f522) (G.c f1131) (G.c f364)
  have f1733 : G.Pos (G.R (G.R f)) (G.R (G.R d)) u := G.rotP rfl rfl (G.cube u).symm f370
  have f1734 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R b)) := G.gpq (G.c f1497) (G.c f1548) (G.c f1664) (G.d f592) (G.c f376)
  have f1735 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R w)) := G.gpq (G.c f1497) (G.d f1569) (G.d f1670) (G.d f592) (G.c f376)
  have f1742 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R a) := G.gpp f1733 (G.c f612) (G.c f572) (G.d f1169) (G.c f384)
  have f1743 : G.Pos (G.R (G.R f)) (G.R (G.R d)) b := G.gpp f1733 f1263 (G.c f572) (G.d ruf.u2) (G.c f384)
  have f1744 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R b) := G.gpp f1733 (G.d f560) (G.c f572) (G.d f1151) (G.c f384)
  have f1745 : G.Pos (G.R (G.R f)) (G.R (G.R d)) v := G.gpp f1733 (G.c f485) (G.c f572) (G.d f1149) (G.c f384)
  have f1754 : G.Pos (G.R (G.R f)) (G.R a) (G.R (G.R b)) := G.gpq (G.c f1498) (G.c f1549) (G.c f1665) (G.c f668) (G.c f395)
  have f1755 : G.Pos (G.R (G.R f)) (G.R a) (G.R (G.R w)) := G.gpq (G.c f1498) (G.d f1570) (G.d f1671) (G.c f668) (G.c f395)
  have f1756 : G.Pos (G.R (G.R d)) w u := G.rotP rfl (G.cube w).symm (G.cube u).symm f401
  have f1757 : G.Pos (G.R (G.R w)) a w := G.gpp (G.c f1166) (G.d f1306) (G.d f1368) (G.d f1234) (G.c f404)
  have f1764 : G.Pos (G.R (G.R d)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f437
  have f1772 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R a)) := G.gpq f1454 (G.d f462) (G.c f916) (G.c f512) f1312
  have f1781 : G.Pos (G.R (G.R d)) w v := G.rotP rfl (G.cube w).symm (G.cube v).symm f495
  have f1782 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f508
  have f1786 : G.Pos (G.R (G.R e)) b (G.R (G.R w)) := G.gpp f1260 (G.c f1562) (G.c f1463) (G.d f546) (G.d f512)
  have f1796 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f533
  have f1797 : G.Pos (G.R (G.R e)) (G.R (G.R f)) a := G.gpn (G.c f1434) (G.d f1796) (G.c f1662) (G.d f537) (G.c f522)
  have f1798 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R f)) := G.gpm (G.d f537) (G.c f1649) (G.d f574) (G.d f1796) (G.c f522)
  have f1799 : G.Pos (G.R (G.R w)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f543
  have f1800 : G.Pos (G.R (G.R w)) a (G.R (G.R e)) := G.gpp (G.c f1661) (G.c f546) (G.d f1368) f1799 (G.c f608)
  have f1802 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f558
  have f1805 : G.Pos (G.R (G.R f)) b (G.R (G.R w)) := G.gpp f1263 (G.c f1563) (G.c f1500) (G.d f585) (G.d f562)
  have f1811 : G.Pos (G.R (G.R w)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f582
  have f1812 : G.Pos (G.R (G.R w)) a (G.R (G.R f)) := G.gpp (G.c f1661) (G.c f585) (G.d f1368) f1811 (G.c f608)
  have f1814 : G.Pos (G.R (G.R d)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f599
  have f1816 : G.Pos w b (G.R (G.R w)) := G.gpp (G.d f1279) (G.c f1344) (G.d cw.c3) f1306 (G.d f601)
  have f1819 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R v)) := G.rotP rfl rfl rfl f629
  have f1820 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R v)) := G.gpp (G.c f1707) (G.c f631) (G.c f795) f1819 (G.c f651)
  have f1821 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R v)) := G.gpp (G.c f1715) (G.c f631) (G.c f757) f1819 (G.c f651)
  have f1822 : G.Pos (G.R (G.R b)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f641
  have f1823 : G.Pos (G.R (G.R f)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f657
  have f1824 : G.Pos (G.R (G.R w)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f660
  have f1825 : G.Pos (G.R (G.R b)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f663
  have f1826 : G.Pos (G.R (G.R w)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f676
  have f1827 : G.Pos (G.R (G.R b)) v (G.R (G.R e)) := G.rotP rfl (G.cube v).symm rfl f695
  have f1828 : G.Pos (G.R (G.R f)) v (G.R (G.R e)) := G.rotP rfl (G.cube v).symm rfl f705
  have f1829 : G.Pos (G.R (G.R w)) v (G.R (G.R e)) := G.rotP rfl (G.cube v).symm rfl f709
  have f1830 : G.Pos (G.R (G.R b)) v (G.R (G.R f)) := G.rotP rfl (G.cube v).symm rfl f713
  have f1831 : G.Pos (G.R (G.R w)) v (G.R (G.R f)) := G.rotP rfl (G.cube v).symm rfl f720
  have f1832 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f734
  have f1833 : G.Pos (G.R (G.R e)) b (G.R (G.R f)) := G.rotP rfl (G.cube b).symm rfl f737
  have f1836 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R a) := G.gpn f1754 (G.c f753) (G.d f679) (G.d f1832) (G.d f743)
  have f1844 : G.Pos (G.R (G.R w)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f761
  have f1846 : G.Pos (G.R (G.R b)) (G.R (G.R e)) w := G.rotP rfl rfl (G.cube w).symm f770
  have f1847 : G.Pos (G.R (G.R e)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f772
  have f1852 : G.Pos (G.R (G.R y)) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl f828
  have f1853 : G.Pos (G.R (G.R y)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f829
  have f1854 : G.Pos (G.R (G.R y)) y (G.R a) := G.rotP rfl (G.cube y).symm rfl f830
  have f1855 : G.Pos (G.R (G.R y)) y (G.R (G.R b)) := G.rotP rfl (G.cube y).symm rfl f831
  have f1856 : G.Pos (G.R (G.R y)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f832
  have f1857 : G.Pos (G.R (G.R y)) y (G.R b) := G.rotP rfl (G.cube y).symm rfl f833
  have f1858 : G.Pos (G.R (G.R y)) y (G.R (G.R u)) := G.rotP rfl (G.cube y).symm rfl f834
  have f1859 : G.Pos (G.R (G.R y)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f835
  have f1862 : G.Pos (G.R (G.R y)) y v := G.rotP rfl (G.cube y).symm (G.cube v).symm f838
  have f1864 : G.Pos (G.R (G.R y)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f840
  have f1865 : G.Pos (G.R (G.R y)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f841
  have f1867 : G.Pos (G.R (G.R y)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f843
  have f1868 : G.Pos (G.R (G.R y)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f844
  have f1869 : G.Pos (G.R (G.R y)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f845
  have f1870 : G.Pos (G.R (G.R y)) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl f846
  have f1872 : G.Pos (G.R (G.R y)) y (G.R e) := G.rotP rfl (G.cube y).symm rfl f848
  have f1873 : G.Pos (G.R (G.R y)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f849
  have f1875 : G.Pos (G.R (G.R y)) y (G.R f) := G.rotP rfl (G.cube y).symm rfl f851
  rcases G.gp ma (G.memR ma) my (rne01 na) (Dis.n00 disay) (Dis.n10 disay) with h | h
  · have h1876 := h
    have f1877 : G.Pos (G.R a) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl h1876
    have f1878 : G.Pos (G.R (G.R a)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f1877
    have g1879 : G.Pos a (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp ma (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disad) (Dis.n02 disay) (Dis.n22 disdy) with h | h
      · exfalso
        have f9242 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1360 (G.c f1878) (G.d f180) h (G.d f1357)
        have f9244 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f975 (G.c f1241) f9242 f1360
        have f9250 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm h f1359 (G.d f1661) f9242 f1360
        have f9253 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm h f1483 (G.d f1662) f9242 f1360
        have f9255 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm h f1484 (G.d f1663) f9242 f1360
        have f9335 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f9244) f1855 (G.c f9242) f1853
        have f9338 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R w)) := G.gpq f1854 (G.d f9250) f1864 (G.c f9242) f1853
        have f9339 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R e)) := G.gpq f1854 (G.d f9253) f1870 (G.c f9242) f1853
        have f9352 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f9244) (G.d f1517) (G.d f9335) f1241 (G.d f975)
        have f9354 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f9244) (G.d f1734) (G.d f9335) f1454 (G.d f975)
        have f9356 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f9244) (G.d f1754) (G.d f9335) f1499 (G.d f975)
        have f9357 : G.Pos (G.R (G.R y)) (G.R (G.R a)) (G.R (G.R b)) := G.gpq f1852 (G.d f9244) f1855 (G.d f1878) f1853
        have f9453 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f9250) (G.d f1528) (G.d f9338) (G.c f1661) (G.d f1359)
        have f9455 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f9250) (G.d f1735) (G.d f9338) f1800 (G.d f1359)
        have f9457 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f9250) (G.d f1755) (G.d f9338) f1812 (G.d f1359)
        have f9474 : G.Pos (G.R (G.R e)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f9253) f1718 (G.d f9339) (G.c f1662) (G.d f1483)
        have f9475 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f9339) f1797 (G.c f9253) (G.c f1836) (G.d f1483)
        have f9485 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d h) (G.d f9475) (G.d f9255) (G.c f9474) (G.d f9253)
        have f9713 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.d f9335) (G.c f1231) (G.d f9357) f1318 (G.c f908)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), h, (G.d f1797), (G.c f1800), (G.c f1454), f9253, (G.c f1812), (G.c f1499), f9255, (G.c f1315), f9250, f9244, (G.c f1796), (G.c f1799), (G.c f1782), (G.d f9474), (G.c f1811), (G.c f1802), (G.c f9485), (G.c f1561), (G.d f9453), (G.d f9352), (G.c f1844), (G.c f1832), f9475, (G.c f1562), (G.d f9455), (G.d f9354), (G.c f1563), (G.d f9457), (G.d f9356), (G.d f9713)⟩
      · exact h
    have f1880 : G.Pos (G.R a) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g1879
    have f1881 : G.Pos (G.R (G.R a)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f1880
    have g1882 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := by
      rcases G.gp ma (G.memR (G.memR me)) (G.memR (G.memR my)) (Dis.n02 disae) (Dis.n02 disay) (Dis.n22 disey) with h | h
      · exfalso
        have f8763 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1483 (G.c f1878) (G.d f180) h (G.d f1474)
        have f8764 : G.Pos a (G.R (G.R y)) b := G.gpn (G.d f91) f8763 hab.t1 h f1483
        have f8765 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f975 (G.c f1454) f8763 f1483
        have f8766 : G.Pos a (G.R (G.R y)) u := G.gpn (G.d f1147) f8763 cu.c2 h f1483
        have f8767 : G.Pos a (G.R (G.R y)) v := G.gpn (G.d f1093) f8763 cv.c2 h f1483
        have f8768 : G.Pos a (G.R (G.R y)) w := G.gpn lew.u2 f8763 cw.c2 h f1483
        have f8785 : G.Pos (G.R (G.R y)) b (G.R (G.R e)) := G.gpq f1856 (G.d h) f1870 (G.c f8764) f1853
        have f8851 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f8765) f1855 (G.c f8763) f1853
        have f8854 : G.Pos b u (G.R (G.R y)) := G.gpq (G.c rue.u2) (G.d f8764) (G.c f8785) (G.c cu.c1) f91
        have f8856 : G.Pos b v (G.R (G.R y)) := G.gpq (G.c rve.u2) (G.d f8764) (G.c f8785) (G.c cv.c1) f91
        have f8858 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1719) (G.d f8764) (G.c f8785) (G.d f1659) f91
        have f8866 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.gpp (G.c f8765) (G.c f1053) (G.d f8851) (G.d f944) (G.d f975)
        have f8889 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f8766) ruv.u0 (G.d luv.u0) (G.c f8854) (G.d cu.c1)
        have f8890 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f8766) ruw.u0 (G.d luw.u0) (G.c f8854) (G.d cu.c1)
        have f8891 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldu.u2) (G.c f8854) (G.d f1618) (G.d f8766) (G.d cu.c1)
        have f8904 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpp (G.c f8889) (G.c g1879) (G.c f8767) (G.d f8891) (G.c f8766)
        have f8905 : G.Pos (G.R (G.R y)) w (G.R (G.R d)) := G.gpp (G.c f8890) (G.c g1879) (G.c f8768) (G.d f8891) (G.c f8766)
        have f8909 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f8767) rvw.u0 (G.d lvw.u0) (G.c f8856) (G.d cv.c1)
        have f8921 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d cw.c1) (G.d f8866) (G.d f8768) (G.d cw.c3) (G.c f944)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨f8764, f8768, f8767, f8766, g1879, cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f8921), (G.d f8856), (G.d f8854), (G.d f8858), (G.c f8909), (G.c f8890), f8905, (G.c f8889), f8904, (G.d f8891), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩
      · exact h
    have f1883 : G.Pos (G.R a) y e := G.rotP rfl (G.cube y).symm (G.cube e).symm g1882
    have f1884 : G.Pos a (G.R (G.R y)) (G.R (G.R u)) := G.gpp (G.c f1878) (G.d f1574) g1882 (G.d f1049) (G.d f1474)
    have f1886 : G.Pos (G.R (G.R a)) (G.R y) (G.R e) := G.rotP rfl rfl rfl f1883
    have f1887 : G.Pos (G.R a) y u := G.gpp (G.c h1876) (G.c lue.v0) f1883 (G.d cu.c2) (G.d ce.d3)
    have f1889 : G.Pos (G.R (G.R a)) (G.R y) (G.R u) := G.gpp (G.c f1877) (G.d f259) f1886 (G.d f104) (G.d f212)
    have f1890 : G.Pos (G.R (G.R a)) (G.R y) (G.R v) := G.gpp (G.c f1877) (G.d f421) f1886 (G.d f125) (G.d f212)
    have g1891 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := by
      rcases G.gp ma (G.memR (G.memR mf)) (G.memR (G.memR my)) (Dis.n02 disaf) (Dis.n02 disay) (Dis.n22 disfy) with h | h
      · exfalso
        have f8299 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1484 (G.c f1878) (G.d f180) h (G.d f1503)
        have f8300 : G.Pos a (G.R (G.R y)) b := G.gpn (G.d f93) f8299 hab.t1 h f1484
        have f8301 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f975 (G.c f1499) f8299 f1484
        have f8302 : G.Pos a (G.R (G.R y)) u := G.gpn (G.d f1167) f8299 cu.c2 h f1484
        have f8303 : G.Pos a (G.R (G.R y)) v := G.gpn (G.d f1171) f8299 cv.c2 h f1484
        have f8304 : G.Pos a (G.R (G.R y)) w := G.gpn lfw.u2 f8299 cw.c2 h f1484
        have f8320 : G.Pos (G.R (G.R y)) b (G.R (G.R f)) := G.gpq f1856 (G.d h) f1873 (G.c f8300) f1853
        have f8394 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f8301) f1855 (G.c f8299) f1853
        have f8396 : G.Pos b u (G.R (G.R y)) := G.gpq (G.c ruf.u2) (G.d f8300) (G.c f8320) (G.c cu.c1) f93
        have f8398 : G.Pos b v (G.R (G.R y)) := G.gpq (G.c rvf.u2) (G.d f8300) (G.c f8320) (G.c cv.c1) f93
        have f8400 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1743) (G.d f8300) (G.c f8320) (G.d f1659) f93
        have f8409 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.gpp (G.c f8301) (G.c f1053) (G.d f8394) (G.d f944) (G.d f975)
        have f8427 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f8302) ruv.u0 (G.d luv.u0) (G.c f8396) (G.d cu.c1)
        have f8428 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f8302) ruw.u0 (G.d luw.u0) (G.c f8396) (G.d cu.c1)
        have f8429 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldu.u2) (G.c f8396) (G.d f1618) (G.d f8302) (G.d cu.c1)
        have f8440 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpp (G.c f8427) (G.c g1879) (G.c f8303) (G.d f8429) (G.c f8302)
        have f8441 : G.Pos (G.R (G.R y)) w (G.R (G.R d)) := G.gpp (G.c f8428) (G.c g1879) (G.c f8304) (G.d f8429) (G.c f8302)
        have f8445 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f8303) rvw.u0 (G.d lvw.u0) (G.c f8398) (G.d cv.c1)
        have f8455 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d cw.c1) (G.d f8409) (G.d f8304) (G.d cw.c3) (G.c f944)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨f8300, f8304, f8303, f8302, g1879, cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f8455), (G.d f8398), (G.d f8396), (G.d f8400), (G.c f8445), (G.c f8428), f8441, (G.c f8427), f8440, (G.d f8429), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩
      · exact h
    have g1894 : G.Pos b (G.R (G.R y)) (G.R (G.R u)) := by
      rcases G.gp mb (G.memR (G.memR mu)) (G.memR (G.memR my)) (Dis.n02 disbu) (Dis.n02 disby) (Dis.n22 disuy) with h | h
      · exfalso
        have f7861 : G.Pos (G.R b) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm h
        have f7862 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R a) := G.gpq (G.d f1884) (G.c f503) (G.d f1089) (G.c h) f1656
        have f7865 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R y)) := G.gpp (G.d f1313) (G.c h) (G.d f1319) (G.d f1884) f1656
        have f7875 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R y)) := G.gpp f1574 (G.c h) f1586 (G.d f1884) f1656
        have f7879 : G.Pos (G.R (G.R y)) b a := G.gpq f1856 (G.c f1884) f1853 (G.d h) f1858
        have f7880 : G.Pos (G.R (G.R y)) b (G.R (G.R b)) := G.gpq f1856 (G.d f7865) f1855 (G.d h) f1858
        have f7883 : G.Pos (G.R (G.R y)) b (G.R (G.R e)) := G.gpq f1856 (G.d f7875) f1870 (G.d h) f1858
        have f7886 : G.Pos u y a := G.gpq (G.d f1887) (G.c f75) (G.c cu.c2) (G.c f7861) (G.d f81)
        have f7888 : G.Pos u b y := G.gpn f7886 (G.d f914) (G.c f7861) (G.d cu.c1) (G.c f75)
        have f7891 : G.Pos u v y := G.gpn f7886 f247 (G.c f7861) (G.d luv.u0) (G.c f75)
        have f7893 : G.Pos u w y := G.gpn f7886 (G.d f769) (G.c f7861) (G.d luw.u0) (G.c f75)
        have f7896 : G.Pos u y (G.R (G.R d)) := G.gpp (G.c f7861) (G.c ldu.u2) f7886 (G.d f1469) (G.c f75)
        have f7909 : G.Pos (G.R (G.R y)) (G.R a) a := G.gpq f1854 (G.c f1884) f1853 (G.c f7862) f1858
        have f8002 : G.Pos (G.R (G.R e)) (G.R (G.R y)) w := G.gpp (G.d f7883) (G.c f1607) (G.c f7875) f1847 (G.c f1586)
        have f8016 : G.Pos a (G.R (G.R y)) u := G.gpp (G.d f7879) cu.c2 (G.d f7909) cu.c1 hab.t1
        have f8017 : G.Pos a (G.R (G.R y)) v := G.gpp (G.d f7879) cv.c2 (G.d f7909) cv.c1 hab.t1
        have f8018 : G.Pos a (G.R (G.R y)) w := G.gpp (G.d f7879) cw.c2 (G.d f7909) cw.c1 hab.t1
        have f8019 : G.Pos a b y := G.gpq (G.d f7879) h1876 (G.d f1853) hab.t1 (G.d f7909)
        have f8021 : G.Pos b u (G.R (G.R y)) := G.gpq cu.c3 (G.c f7879) (G.c f7880) (G.c cu.c1) (G.d f928)
        have f8022 : G.Pos b v (G.R (G.R y)) := G.gpq cv.c3 (G.c f7879) (G.c f7880) (G.c cv.c1) (G.d f928)
        have f8023 : G.Pos b w (G.R (G.R y)) := G.gpq cw.c3 (G.c f7879) (G.c f7880) (G.c cw.c1) (G.d f928)
        have f8024 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1310) (G.c f7879) (G.c f7880) (G.d f1659) (G.d f928)
        have f8027 : G.Pos b y v := G.gpn f8022 (G.c f8019) (G.c cv.c1) (G.d f1856) (G.c f7879)
        have f8029 : G.Pos b y w := G.gpn f8023 (G.c f8019) (G.c cw.c1) (G.d f1856) (G.c f7879)
        have f8031 : G.Pos b y (G.R (G.R d)) := G.gpn f8024 (G.c f8019) (G.d f1659) (G.d f1856) (G.c f7879)
        have f8075 : G.Pos u (G.R (G.R y)) v := G.gpp (G.c f8021) f7891 (G.d f1859) ruv.u0 f7888
        have f8076 : G.Pos u (G.R (G.R y)) w := G.gpp (G.c f8021) f7893 (G.d f1859) ruw.u0 f7888
        have f8077 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1618) (G.c f8021) f7896 f7888
        have f8087 : G.Pos y (G.R (G.R d)) v := G.gpp (G.c f7896) (G.c f8027) (G.c f8031) (G.d f7891) (G.d f7888)
        have f8095 : G.Pos y (G.R (G.R d)) w := G.gpp (G.c f7896) (G.c f8029) (G.c f8031) (G.d f7893) (G.d f7888)
        have f8112 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f8075) (G.d f8087) (G.c f1702) (G.d f1862) (G.c f7891)
        have f8116 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f8076) (G.d f8095) (G.c f1756) (G.d f1865) (G.c f7893)
        have f8234 : G.Pos w v (G.R (G.R y)) := G.gpq (G.c bvew.u2) (G.d f8018) (G.d f8002) (G.c lvw.u0) (G.c lew.u2)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.d f7879), f8018, f8017, f8016, g1879, cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f8023), (G.d f8022), (G.d f8021), (G.d f8024), (G.d f8234), (G.c f8076), (G.d f8116), (G.c f8075), (G.d f8112), (G.d f8077), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩
      · exact h
    have f1895 : G.Pos (G.R b) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm g1894
    have f1897 : G.Pos (G.R (G.R u)) v (G.R (G.R y)) := G.gpq (G.d luv.u2) (G.d g1894) (G.d f1884) (G.d f1700) f1656
    have f1898 : G.Pos (G.R (G.R u)) w (G.R (G.R y)) := G.gpq (G.d luw.u2) (G.d g1894) (G.d f1884) (G.d f1711) f1656
    have f1900 : G.Pos (G.R (G.R b)) (G.R y) (G.R u) := G.rotP rfl rfl rfl f1895
    have f1902 : G.Pos u (G.R v) y := G.gpq f105 (G.d f1895) (G.d f1887) (G.c f246) (G.d f81)
    have f1906 : G.Pos (G.R u) (G.R (G.R v)) (G.R y) := G.gpq f620 (G.d f1900) (G.d f1889) (G.c f1326) (G.d f909)
    have f1907 : G.Pos (G.R u) (G.R (G.R w)) (G.R y) := G.gpq f686 (G.d f1900) (G.d f1889) (G.c f1327) (G.d f909)
    have g1909 : G.Pos b (G.R v) y := by
      rcases G.gp mb (G.memR mv) my (Dis.n01 disbv) (Dis.n00 disby) (Dis.n10 disvy) with h | h
      · exact h
      · exfalso
        have f7355 : G.Pos (G.R b) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl h
        have f7356 : G.Pos (G.R v) y a := G.gpn (G.c f89) (G.c f1902) (G.c f97) (G.d h) (G.d ruv.u1)
        have f7357 : G.Pos (G.R v) (G.R u) y := G.gpm (G.d h) (G.c f249) (G.d ruv.v1) f7356 (G.c f89)
        have f7364 : G.Pos (G.R v) y (G.R (G.R d)) := G.gpn f1414 f7356 (G.c f1364) (G.d h) (G.c f89)
        have f7366 : G.Pos (G.R v) y (G.R (G.R e)) := G.gpn (G.c rve.v2) f7356 (G.c f1489) (G.d h) (G.c f89)
        have f7370 : G.Pos (G.R v) y (G.R (G.R a)) := G.gpn (G.c f159) (G.c f1902) f326 (G.d h) (G.d ruv.u1)
        have f7371 : G.Pos (G.R v) (G.R y) b := G.gpm (G.c f159) (G.d tv.t1) (G.d f1890) (G.d h) f7370
        have f7374 : G.Pos y a b := G.gpq ta.t0 (G.c h) tb.t0 (G.c f7356) tv.t1
        have f7375 : G.Pos y (G.R (G.R a)) b := G.gpq ta.t2 (G.c h) tb.t0 (G.c f7370) tv.t1
        have f7378 : G.Pos y u b := G.gpq tu.t0 (G.c h) tb.t0 (G.d f1902) tv.t1
        have f7384 : G.Pos y (G.R (G.R d)) b := G.gpq td.t2 (G.c h) tb.t0 (G.c f7364) tv.t1
        have f7386 : G.Pos y (G.R (G.R e)) b := G.gpq te.t2 (G.c h) tb.t0 (G.c f7366) tv.t1
        have f7389 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.rotP rfl rfl (G.cube v).symm f7355
        have f7405 : G.Pos (G.R (G.R v)) (G.R y) b := G.gpn (G.c f902) (G.c f1906) (G.d ruv.v2) (G.d f7355) (G.d f373)
        have f7423 : G.Pos a (G.R u) y := G.gpq (G.d f214) (G.d f7356) h1876 (G.d f249) (G.d f216)
        have f7424 : G.Pos a u y := G.gpq cu.c1 (G.d f7356) (G.c f7374) (G.d f97) (G.d f89)
        have f7425 : G.Pos a v y := G.gpq cv.c1 (G.d f7356) (G.c f7374) (G.d f22) (G.d f89)
        have f7426 : G.Pos a w y := G.gpq cw.c1 (G.d f7356) (G.c f7374) lvw.u1 (G.d f89)
        have f7438 : G.Pos (G.R u) y (G.R (G.R b)) := G.gpp (G.c f7357) (G.c f942) (G.c f7423) f937 f249
        have f7513 : G.Pos (G.R (G.R d)) u y := G.gpq f1618 (G.d f7364) (G.c f7384) (G.c f1416) (G.c f1414)
        have f7515 : G.Pos (G.R (G.R d)) w y := G.gpq f1814 (G.d f7364) (G.c f7384) (G.c f1418) (G.c f1414)
        have f7530 : G.Pos (G.R (G.R e)) w y := G.gpq f1847 (G.d f7366) (G.c f7386) (G.d bvew.v2) (G.d rve.v2)
        have f7559 : G.Pos b (G.R (G.R u)) (G.R y) := G.gpq (G.d f625) (G.d f7405) (G.d f7371) (G.d f1584) (G.d f430)
        have f7560 : G.Pos b (G.R (G.R y)) (G.R v) := G.gpn (G.d f7371) g1894 (G.d f625) (G.d f833) f7559
        have f7577 : G.Pos b y v := G.gpp (G.d f7375) (G.c cv.c1) (G.d f7374) f1275 (G.c f1121)
        have f7592 : G.Pos u v y := G.gpm (G.c f7378) (G.d luv.u0) ruv.u0 (G.c f7424) (G.d cu.c1)
        have f7593 : G.Pos u w y := G.gpm (G.c f7378) (G.d luw.u0) ruw.u0 (G.c f7424) (G.d cu.c1)
        have f7595 : G.Pos v a (G.R (G.R y)) := G.gpm (G.d f7389) (G.c luv.u2) (G.c f943) (G.c f1897) (G.c f1328)
        have f7596 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d lvw.u0) (G.d f7389) f7595 f1127 (G.c f943)
        have f7597 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1635) f7595 (G.d f7389) (G.c ldv.u2) (G.c f943)
        have f7600 : G.Pos v y (G.R (G.R b)) := G.gpn (G.d f7389) (G.c f7425) (G.c f943) (G.d f1862) f7595
        have f7609 : G.Pos v (G.R (G.R y)) b := G.gpn (G.d cv.c3) (G.c f1897) f1700 (G.d f7389) (G.c f1328)
        have f7611 : G.Pos v u (G.R (G.R y)) := G.gpm (G.d f7389) f1217 (G.c f993) (G.c f1897) (G.c f1328)
        have f7615 : G.Pos (G.R (G.R y)) b (G.R (G.R b)) := G.gpq f1856 (G.c f7389) f1855 (G.c f7609) f1862
        have f7620 : G.Pos (G.R (G.R y)) w (G.R (G.R b)) := G.gpq f1865 (G.c f7389) f1855 (G.c f7596) f1862
        have f7764 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f7595) f7424 (G.d f1853) luv.u0 f7425
        have f7771 : G.Pos v w y := G.gpm (G.d f7577) (G.d lvw.u0) rvw.u0 (G.c f7425) (G.d cv.c1)
        have f7774 : G.Pos w a (G.R (G.R y)) := G.gpm (G.d f7596) (G.c f7426) (G.c lvw.u0) (G.d f1865) (G.c f7771)
        have f7782 : G.Pos (G.R (G.R b)) w y := G.gpq (G.d f1127) (G.d f7438) (G.d f7600) (G.c f1124) (G.d f1094)
        have f7803 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1702) (G.c f7611) (G.c f7513) f7592
        have f7804 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.c f7620) (G.c f7515) (G.d f1636) (G.d f1865) (G.c f7782)
        have f7810 : G.Pos w (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.c f7620) (G.c f7530) (G.d f1846) (G.d f1865) (G.c f7782)
        have f7811 : G.Pos w u (G.R (G.R y)) := G.gpm f7810 (G.c f7593) (G.c buew.u2) (G.d f1865) (G.c f7530)
        have f7830 : G.Pos b a (G.R (G.R y)) := G.gpm (G.c f7615) f89 (G.d f928) f7560 f948
        have f7834 : G.Pos b u (G.R (G.R y)) := G.gpm (G.c f7615) (G.c ruv.u1) cu.c3 f7560 f948
        have f7835 : G.Pos b w (G.R (G.R y)) := G.gpm (G.c f7615) rvw.v0 cw.c3 f7560 f948
        have f7836 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.c f7615) (G.d f1414) (G.d f1310) f7560 f948
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f7830), (G.c f7774), (G.c f7595), f7764, g1879, cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f7835), (G.c f7609), (G.d f7834), (G.d f7836), (G.c f7596), (G.d f7811), (G.d f7804), (G.d f7611), (G.d f7597), (G.d f7803), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩
    have f1910 : G.Pos (G.R b) (G.R (G.R v)) (G.R y) := G.rotP rfl rfl rfl g1909
    have f1913 : G.Pos (G.R v) y e := G.gpp (G.c f1902) (G.c rve.v0) (G.c g1909) (G.d buve.u1) (G.d ruv.u1)
    have f1915 : G.Pos (G.R (G.R b)) v (G.R (G.R y)) := G.rotP rfl (G.cube v).symm rfl f1910
    have f1922 : G.Pos e (G.R u) y := G.gpq lue.v1 (G.d f1913) (G.d f1883) buve.v1 lve.v1
    have f1927 : G.Pos v (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f1897) (G.c f1336) (G.c f1915) (G.d f1595) (G.c f1328)
    have f1928 : G.Pos v (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f1897) (G.c f1827) (G.c f1915) (G.d f1596) (G.c f1328)
    have f1929 : G.Pos v (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f1897) (G.c f1830) (G.c f1915) (G.d f1597) (G.c f1328)
    have f1939 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1662) (G.d f1928) (G.d g1882) f1721 (G.c f1093)
    have f1941 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1663) (G.d f1929) (G.d g1891) f1745 (G.c f1171)
    have g1948 : G.Pos b (G.R (G.R y)) w := by
      rcases G.gp mb mw (G.memR (G.memR my)) (Dis.n00 disbw) (Dis.n02 disby) (Dis.n02 diswy) with h | h
      · exfalso
        have f6886 : G.Pos b a (G.R (G.R y)) := G.gpm h (G.d f1656) (G.c cw.c1) g1894 (G.c f1711)
        have f6887 : G.Pos b v (G.R (G.R y)) := G.gpq (G.c rvw.u0) f6886 h (G.c cv.c1) (G.c cw.c1)
        have f6888 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1814) f6886 h (G.d f1659) (G.c cw.c1)
        have f6902 : G.Pos b u (G.R (G.R y)) := G.gpm h (G.c f1638) (G.c ruw.u0) g1894 (G.c f1711)
        have f6905 : G.Pos w a (G.R (G.R y)) := G.gpn (G.c f1898) (G.d cw.c1) (G.c h) (G.c luw.u2) f1711
        have f6906 : G.Pos w v (G.R (G.R y)) := G.gpp (G.c lvw.u0) (G.c h) (G.d rvw.u0) f6905 (G.d cw.c1)
        have f6907 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldw.u2) (G.c h) (G.d f1814) f6905 (G.d cw.c1)
        have f6921 : G.Pos w u (G.R (G.R y)) := G.gpn (G.c f1898) (G.d ruw.u0) (G.c h) (G.c f1639) f1711
        have f6961 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f6886) (G.d f180) (G.c f1878) hab.t1 f1121
        have f6962 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f6886) cu.c2 f6961 cu.c1 hab.t1
        have f6963 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f6886) cv.c2 f6961 cv.c1 hab.t1
        have f7045 : G.Pos v u (G.R (G.R y)) := G.gpp (G.c luv.u0) (G.c f6887) (G.d ruv.u0) (G.d f6963) (G.d cv.c1)
        have f7046 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldv.u2) (G.c f6887) (G.d f1764) (G.d f6963) (G.d cv.c1)
        have f7048 : G.Pos (G.R (G.R d)) (G.R (G.R y)) u := G.gpq (G.d g1879) f1618 (G.d ldu.u2) (G.c f6888) f1659
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f6886), (G.c f6905), f6963, f6962, g1879, cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d h), (G.d f6887), (G.d f6902), (G.d f6888), (G.d f6906), (G.d f6921), (G.d f6907), (G.d f7045), (G.d f7046), (G.c f7048), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩
      · exact h
    have f1949 : G.Pos (G.R b) y (G.R w) := G.rotP rfl (G.cube y).symm rfl g1948
    have f1950 : G.Pos b (G.R (G.R y)) (G.R (G.R b)) := G.gpp g1894 cw.c3 g1948 (G.c f1319) (G.c f1711)
    have f1951 : G.Pos b (G.R (G.R y)) (G.R (G.R w)) := G.gpp g1894 (G.c f1816) g1948 (G.d f1585) (G.c f1711)
    have f1954 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl f1949
    have f1955 : G.Pos (G.R b) y b := G.gpp f1895 f133 f1949 (G.c f914) (G.c f390)
    have f1959 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f1827 (G.d f1950) f1915 f1463 (G.c cv.c3)
    have f1961 : G.Pos (G.R (G.R w)) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f1829 (G.d f1951) (G.d f1927) (G.d f1786) (G.d rvw.u2)
    have f1963 : G.Pos (G.R (G.R b)) (G.R y) (G.R b) := G.gpp f1900 f1240 f1954 (G.c f856) f1327
    have f1965 : G.Pos (G.R (G.R w)) (G.R y) (G.R b) := G.gpq (G.d f1954) (G.c f275) (G.d f1240) (G.c f1907) (G.d f1327)
    have f1967 : G.Pos b e y := G.gpq rve.v0 (G.d f1955) g1909 ce.d2 (G.c f129)
    have f1972 : G.Pos (G.R (G.R y)) (G.R (G.R b)) a := G.gpq f1855 (G.c g1882) f1853 (G.d f1959) f1870
    have f1974 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R (G.R d)) := G.gpq f1855 (G.d f1939) f1867 (G.d f1959) f1870
    have f1975 : G.Pos (G.R (G.R y)) (G.R (G.R w)) a := G.gpq f1864 (G.c g1882) f1853 (G.d f1961) f1870
    have f1977 : G.Pos (G.R (G.R y)) (G.R (G.R w)) (G.R (G.R d)) := G.gpq f1864 (G.d f1939) f1867 (G.d f1961) f1870
    have f1978 : G.Pos (G.R b) (G.R e) (G.R y) := G.gpq f695 (G.d f1963) f1910 f204 f930
    have f1983 : G.Pos y b (G.R a) := G.gpq tb.t0 (G.c f1883) ta.t1 (G.d f1967) te.t0
    have f1984 : G.Pos y b (G.R u) := G.gpq tb.t0 (G.d f1922) tu.t1 (G.d f1967) te.t0
    have f1990 : G.Pos (G.R y) (G.R b) (G.R (G.R a)) := G.gpp (G.d f1978) (G.c ta.t2) (G.c tb.t1) (G.c f1886) (G.c te.t1)
    have g1996 : G.Pos b (G.R d) y := by
      rcases G.gp mb (G.memR md) my (Dis.n01 disbd) (Dis.n00 disby) (Dis.n10 disdy) with h | h
      · exact h
      · exfalso
        have f6499 : G.Pos (G.R b) (G.R y) (G.R (G.R d)) := G.rotP rfl rfl rfl h
        have f6526 : G.Pos (G.R b) (G.R y) a := G.gpq (G.c f1990) (G.c f1431) (G.d f920) f6499 f927
        have f6527 : G.Pos (G.R b) (G.R y) (G.R a) := G.gpq (G.c f1990) (G.c f242) (G.c f74) f6499 f927
        have f6528 : G.Pos (G.R b) (G.R y) b := G.gpp f6499 (G.d hab.t2) f6527 f1470 (G.c f242)
        have f6538 : G.Pos (G.R b) y (G.R (G.R d)) := G.gpp (G.d tb.t1) f1470 f1955 f6499 f6528
        have f6539 : G.Pos (G.R b) (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f831) f6538 f6499 (G.d f1857) (G.d tb.t1)
        have f6540 : G.Pos (G.R (G.R d)) (G.R y) a := G.gpn (G.d f1431) (G.d f844) (G.d g1879) (G.d f6499) (G.c f6539)
        have f6541 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpm (G.d f6499) (G.d f1974) f1508 (G.d f844) (G.c f6539)
        have f6544 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpm (G.d f6499) (G.d f1977) (G.d f1533) (G.d f844) (G.c f6539)
        have f6545 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpm (G.d f6499) (G.c f1939) (G.c f1720) (G.d f844) (G.c f6539)
        have f6546 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f6499) (G.c f1941) (G.c f1744) (G.d f844) (G.c f6539)
        have f6708 : G.Pos a (G.R (G.R a)) (G.R y) := G.gpq (G.c f920) (G.d f6540) (G.d f6526) (G.d f1357) f1431
        have f6711 : G.Pos a (G.R (G.R y)) (G.R b) := G.gpn (G.d f6526) (G.c f1878) (G.c f920) (G.d f830) f6708
        have f6712 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f6526) (G.d f1972) (G.c f931) (G.d f830) f6711
        have f6715 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f6526) (G.d f1975) (G.d f1311) (G.d f830) f6711
        have f6716 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f6526) g1882 f1485 (G.d f830) f6711
        have f6717 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f6526) g1891 f1486 (G.d f830) f6711
        have f6723 : G.Pos (G.R y) (G.R a) (G.R (G.R b)) := G.gpp (G.c f6527) (G.c tb.t2) (G.c ta.t1) (G.c f1963) (G.c tb.t1)
        have f6730 : G.Pos (G.R y) (G.R a) (G.R (G.R w)) := G.gpp (G.c f6527) (G.c tw.t2) (G.c ta.t1) (G.c f1965) (G.c tb.t1)
        have f6797 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f6541) (G.d f1734) (G.d f6723) f1782 (G.d f1517)
        have f6798 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f6541) (G.d f1754) (G.d f6723) f1802 (G.d f1517)
        have f6802 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f6544) (G.d f1735) (G.d f6730) f1799 (G.d f1528)
        have f6803 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f6544) (G.d f1755) (G.d f6730) f1811 (G.d f1528)
        have f6805 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1832) (G.c f6545) (G.d f1796) (G.d f6797) (G.d f1782)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), (G.d f6540), (G.d f1797), (G.c f1800), (G.c f1454), f6716, (G.c f1812), (G.c f1499), f6717, (G.c f1315), f6715, f6712, (G.c f1796), (G.c f1799), (G.c f1782), f6545, (G.c f1811), (G.c f1802), f6546, (G.c f1561), f6544, f6541, (G.c f1844), (G.c f1832), f6805, (G.c f1562), (G.d f6802), (G.d f6797), (G.c f1563), (G.d f6803), (G.d f6798), (G.d f1954)⟩
    have f1997 : G.Pos (G.R b) (G.R (G.R d)) (G.R y) := G.rotP rfl rfl rfl g1996
    have f2000 : G.Pos (G.R (G.R b)) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl f1997
    have g2005 : G.Pos b (G.R (G.R d)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR my) (Dis.n02 disbd) (Dis.n01 disby) (Dis.n21 disdy) with h | h
      · exact h
      · exfalso
        have f5984 : G.Pos (G.R b) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm h
        have f5985 : G.Pos (G.R (G.R d)) a (G.R y) := G.gpp f1659 (G.c f1997) (G.d f1431) (G.d h) (G.c f1470)
        have f5986 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1310) f5985 (G.d h) (G.d f1241) f1659
        have f5989 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R w)) := G.gpm (G.d f1515) f5985 (G.d h) f1661 f1659
        have f5990 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpm (G.c f1719) f5985 (G.d h) f1662 f1659
        have f5991 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpm (G.c f1743) f5985 (G.d h) f1663 f1659
        have f5992 : G.Pos (G.R (G.R d)) b (G.R (G.R y)) := G.gpq f1659 (G.d f844) (G.d g1879) (G.d h) f5985
        have f6000 : G.Pos (G.R y) (G.R (G.R b)) b := G.gpp (G.c f5986) (G.c tb.t0) (G.c tb.t2) (G.c h) (G.c td.t2)
        have f6006 : G.Pos (G.R y) (G.R (G.R e)) b := G.gpp (G.c f5990) (G.c tb.t0) (G.c te.t2) (G.c h) (G.c td.t2)
        have f6009 : G.Pos (G.R (G.R b)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f5984
        have f6010 : G.Pos d (G.R (G.R y)) a := G.gpq (G.d f5984) (G.c f945) (G.c f78) (G.c f2000) (G.d f859)
        have f6018 : G.Pos d (G.R (G.R y)) b := G.gpq (G.d f5984) (G.c f950) (G.c cd.d2) (G.c f2000) (G.d f859)
        have f6019 : G.Pos d (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f5984) (G.c f1519) f1404 (G.c f2000) (G.d f859)
        have f6023 : G.Pos (G.R (G.R y)) a (G.R b) := G.gpq f1853 (G.c f5984) f1857 (G.c f6010) f1868
        have f6024 : G.Pos (G.R (G.R y)) b (G.R b) := G.gpq f1856 (G.c f5984) f1857 (G.c f6018) f1868
        have f6025 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R b) := G.gpq f1855 (G.c f5984) f1857 (G.d f2000) f1868
        have f6029 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R b) := G.gpq f1867 (G.c f5984) f1857 (G.c f6019) f1868
        have f6034 : G.Pos a (G.R y) (G.R (G.R a)) := G.gpp (G.d f830) (G.d f1357) (G.c f5985) (G.c f1878) g1879
        have f6035 : G.Pos a (G.R (G.R d)) y := G.gpm (G.d f1853) (G.c f5985) g1879 (G.d ta.t0) (G.d f830)
        have f6036 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpn (G.d td.t2) (G.d f1241) (G.c f6035) f5986 f5985
        have f6039 : G.Pos (G.R (G.R d)) (G.R (G.R w)) y := G.gpn (G.d td.t2) f1661 (G.c f6035) f5989 f5985
        have f6040 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d td.t2) f1662 (G.c f6035) f5990 f5985
        have f6041 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d td.t2) f1663 (G.c f6035) f5991 f5985
        have f6042 : G.Pos (G.R y) (G.R b) a := G.gpp (G.d f1997) (G.c ta.t0) (G.c tb.t1) (G.d f5985) (G.c td.t2)
        have f6046 : G.Pos (G.R y) (G.R (G.R w)) a := G.gpp (G.c f5989) (G.c ta.t0) (G.c tw.t2) (G.d f5985) (G.c td.t2)
        have f6049 : G.Pos (G.R y) (G.R (G.R e)) a := G.gpp (G.c f5990) (G.c ta.t0) (G.c te.t2) (G.d f5985) (G.c td.t2)
        have f6051 : G.Pos (G.R y) (G.R (G.R f)) a := G.gpp (G.c f5991) (G.c ta.t0) (G.c tf.t2) (G.d f5985) (G.c td.t2)
        have f6056 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R y) := G.gpq f1782 (G.c f6000) (G.d f5986) f1463 f1310
        have f6057 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R y) := G.gpq f1802 (G.c f6000) (G.d f5986) f1500 f1310
        have f6058 : G.Pos (G.R (G.R b)) y b := G.gpp (G.c f6036) (G.c f6000) (G.d tb.t2) f1310 (G.d f5986)
        have f6067 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f6036) f6056 (G.d tb.t2) f1782 (G.d f5986)
        have f6068 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6036) f6057 (G.d tb.t2) f1802 (G.d f5986)
        have f6078 : G.Pos (G.R y) (G.R (G.R w)) (G.R (G.R e)) := G.gpp (G.c f1954) (G.c f5990) (G.c f5989) (G.d f6056) (G.c f5986)
        have f6079 : G.Pos (G.R y) (G.R (G.R w)) (G.R (G.R f)) := G.gpp (G.c f1954) (G.c f5991) (G.c f5989) (G.d f6057) (G.c f5986)
        have f6124 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp (G.c f6039) (G.c f6078) (G.d tw.t2) f1799 (G.d f5989)
        have f6125 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f6039) (G.c f6079) (G.d tw.t2) f1811 (G.d f5989)
        have f6128 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpm f1833 (G.d f5990) (G.c f6006) (G.d f1796) f1719
        have f6133 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) (G.d f1796) (G.c f6040) f6128 (G.d f5990)
        have f6140 : G.Pos b (G.R (G.R y)) a := G.gpq (G.c f6024) (G.d f1659) f14 (G.c f5992) (G.d f1470)
        have f6141 : G.Pos b (G.R a) (G.R (G.R y)) := G.gpp hab.t2 (G.c f5992) (G.d f241) (G.c f6024) (G.d f1470)
        have f6155 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R y)) := G.gpq (G.c f241) (G.c f6029) f5992 (G.d f242) (G.c f1470)
        have f6164 : G.Pos (G.R (G.R y)) a (G.R a) := G.gpq (G.c g1879) (G.d f6141) (G.d f6155) (G.c f6140) (G.d f5992)
        have f6253 : G.Pos (G.R (G.R b)) y (G.R a) := G.gpp f6058 (G.c f460) f6009 (G.c f1051) (G.d f1277)
        have f6254 : G.Pos (G.R (G.R b)) y (G.R b) := G.gpp f6253 (G.d f157) f6009 (G.c f854) (G.c f460)
        have f6260 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.gpp f6253 (G.c f599) f6009 f1318 (G.c f460)
        have f6387 : G.Pos a (G.R b) y := G.gpq (G.d f65) (G.d f1853) h1876 (G.c f6023) (G.c f6164)
        have f6403 : G.Pos (G.R (G.R b)) y a := G.gpn (G.c f1972) f6254 f931 (G.d f1855) (G.c f6025)
        have f6410 : G.Pos a (G.R (G.R a)) y := G.gpm f6387 f6034 (G.c f920) (G.d ta.t0) (G.d f6042)
        have f6413 : G.Pos a (G.R (G.R w)) y := G.gpm f6410 (G.d f6046) (G.d f1237) (G.d ta.t0) f6034
        have f6414 : G.Pos a (G.R (G.R e)) y := G.gpm f6410 (G.d f6049) (G.d f1474) (G.d ta.t0) f6034
        have f6415 : G.Pos a (G.R (G.R f)) y := G.gpm f6410 (G.d f6051) (G.d f1503) (G.d ta.t0) f6034
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), f6035, (G.d f1797), (G.c f1800), (G.c f1454), f6414, (G.c f1812), (G.c f1499), f6415, (G.c f1315), f6413, (G.d f6403), (G.c f1796), (G.c f1799), (G.c f1782), f6040, (G.c f1811), (G.c f1802), f6041, (G.c f1561), f6039, f6036, (G.c f1844), (G.c f1832), f6133, (G.c f1562), (G.d f6124), (G.d f6067), (G.c f1563), (G.d f6125), (G.d f6068), (G.d f6260)⟩
    have f2006 : G.Pos (G.R b) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl g2005
    have f2007 : G.Pos (G.R (G.R d)) (G.R y) (G.R a) := G.gpp (G.c g2005) (G.d f242) (G.c f1997) (G.c f241) (G.c f1470)
    have f2008 : G.Pos (G.R (G.R d)) (G.R y) u := G.gpp (G.c g2005) (G.d ldu.v2) f2007 f1618 (G.c f241)
    have f2009 : G.Pos (G.R (G.R d)) (G.R y) v := G.gpp (G.c g2005) (G.d ldv.v2) f2007 f1764 (G.c f241)
    have f2010 : G.Pos (G.R (G.R d)) (G.R y) w := G.gpp (G.c g2005) (G.d ldw.v2) f2007 f1814 (G.c f241)
    have f2017 : G.Pos (G.R (G.R b)) (G.R d) y := G.rotP rfl rfl (G.cube y).symm f2006
    have f2018 : G.Pos d (G.R (G.R y)) (G.R (G.R a)) := G.gpp (G.c f2006) (G.d f1245) (G.c f2000) (G.d f169) (G.d f859)
    have f2028 : G.Pos (G.R a) (G.R (G.R b)) (G.R y) := G.gpq (G.d f908) (G.d f2007) f1877 (G.c f1517) (G.d f1358)
    have f2029 : G.Pos (G.R a) (G.R (G.R u)) (G.R y) := G.gpq (G.d f1050) (G.d f2007) f1877 (G.c f1518) (G.d f1358)
    have f2031 : G.Pos (G.R a) (G.R (G.R w)) (G.R y) := G.gpq (G.d f1238) (G.d f2007) f1877 (G.c f1528) (G.d f1358)
    have f2032 : G.Pos (G.R a) (G.R (G.R e)) (G.R y) := G.gpq (G.d f1475) (G.d f2007) f1877 (G.d f1718) (G.d f1358)
    have f2033 : G.Pos (G.R a) (G.R (G.R f)) (G.R y) := G.gpq (G.d f1356) (G.d f2007) f1877 (G.d f1742) (G.d f1358)
    have f2040 : G.Pos (G.R d) y a := G.gpp (G.c f2017) (G.d f1123) (G.c g1996) (G.d f1312) (G.c f1277)
    have f2045 : G.Pos (G.R d) y (G.R (G.R e)) := G.gpp (G.c f2017) f1434 f2040 f512 (G.d f1312)
    have f2050 : G.Pos (G.R (G.R a)) b (G.R (G.R y)) := G.gpq (G.d f1121) (G.d f2018) f1878 (G.d f145) (G.d f977)
    have f2063 : G.Pos a (G.R u) y := G.gpq (G.d f214) (G.d f2040) h1876 f978 (G.d f218)
    have g2074 : G.Pos b (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disbd) (Dis.n02 disby) (Dis.n22 disdy) with h | h
      · exfalso
        have f5625 : G.Pos (G.R b) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f5626 : G.Pos b a (G.R (G.R y)) := G.gpm h (G.c f1121) (G.d f1659) (G.c f2050) (G.d f1378)
        have f5656 : G.Pos (G.R (G.R b)) (G.R d) (G.R y) := G.rotP rfl rfl rfl f5625
        have f5699 : G.Pos a (G.R (G.R y)) (G.R d) := G.gpp (G.c f5626) (G.c f924) (G.c f1878) f1123 f1121
        have f5780 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpn f1312 (G.c f2028) (G.d f975) f5656 (G.c f460)
        have f5788 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f1350) (G.c f2028) (G.d f1517) f5656 (G.c f460)
        have f5790 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn (G.c f512) (G.c f2028) (G.d f1734) f5656 (G.c f460)
        have f5792 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpn (G.c f562) (G.c f2028) (G.d f1754) f5656 (G.c f460)
        have f5794 : G.Pos (G.R d) (G.R y) a := G.gpq (G.d f1881) (G.d f1312) (G.d f924) (G.c f5656) f462
        have f5902 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f5794) (G.d f1975) f1368 (G.d f830) f5699
        have f5903 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f5794) g1879 f1372 (G.d f830) f5699
        have f5904 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f5794) g1882 (G.d f1434) (G.d f830) f5699
        have f5905 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f5794) g1891 (G.d f1435) (G.d f830) f5699
        have f5970 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1561) (G.c f5903) f1661 (G.d f5788) (G.d f1241)
        have f5971 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1782) (G.c f5903) f1662 (G.d f5788) (G.d f1241)
        have f5972 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1802) (G.c f5903) f1663 (G.d f5788) (G.d f1241)
        have f5973 : G.Pos (G.R (G.R e)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1562) (G.c f5904) (G.d f1800) (G.d f5790) (G.d f1454)
        have f5974 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1832) (G.c f5904) f1797 (G.d f5790) (G.d f1454)
        have f5976 : G.Pos (G.R (G.R f)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1563) (G.c f5905) (G.d f1812) (G.d f5792) (G.d f1499)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), f5903, (G.d f1797), (G.c f1800), (G.c f1454), f5904, (G.c f1812), (G.c f1499), f5905, (G.c f1315), f5902, (G.d f5780), (G.c f1796), (G.c f1799), (G.c f1782), f5971, (G.c f1811), (G.c f1802), f5972, (G.c f1561), f5970, (G.d f5788), (G.c f1844), (G.c f1832), f5974, (G.c f1562), f5973, (G.d f5790), (G.c f1563), f5976, (G.d f5792), (G.d f1954)⟩
      · exact h
    have f2075 : G.Pos (G.R b) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g2074
    have f2076 : G.Pos b (G.R (G.R y)) u := G.gpp (G.c f2050) (G.c f1618) g2074 f1274 (G.d f1378)
    have f2080 : G.Pos (G.R (G.R b)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f2075
    have f2085 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R u)) := G.gpp (G.c f2028) (G.c f274) f2080 f1316 (G.c f460)
    have g2089 : G.Pos b (G.R (G.R e)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR me)) (G.memR my) (Dis.n02 disbe) (Dis.n01 disby) (Dis.n21 disey) with h | h
      · exact h
      · exfalso
        have f5167 : G.Pos (G.R b) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm h
        have f5168 : G.Pos b a (G.R y) := G.gpm g2005 f91 (G.d f1659) h (G.d f1719)
        have f5173 : G.Pos b (G.R y) (G.R (G.R f)) := G.gpn f93 h (G.c f1833) f5168 f91
        have f5175 : G.Pos b (G.R y) (G.R a) := G.gpn (G.d f241) h f142 g2005 (G.d f1719)
        have f5176 : G.Pos b (G.R (G.R e)) y := G.gpm (G.c f1983) h f142 (G.d tb.t0) f5175
        have f5179 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpn (G.d f1310) h (G.d f1463) g2005 (G.d f1719)
        have f5186 : G.Pos b (G.R y) (G.R (G.R w)) := G.gpn f1515 h (G.c f1786) g2005 (G.d f1719)
        have f5189 : G.Pos (G.R (G.R e)) a (G.R y) := G.gpp (G.c f91) (G.c f2032) (G.d f1483) (G.d h) (G.d f142)
        have f5190 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1463) f5189 (G.d h) (G.d f1454) (G.c f91)
        have f5193 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R w)) := G.gpm f1786 f5189 (G.d h) (G.d f1800) (G.c f91)
        have f5194 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R y) := G.gpq (G.c f1662) (G.d h) f5189 f1719 (G.c f91)
        have f5202 : G.Pos (G.R (G.R b)) y (G.R e) := G.rotP rfl (G.cube y).symm rfl f5167
        have f5237 : G.Pos a (G.R y) (G.R a) := G.gpp (G.c f5168) f1483 (G.c f5189) hab.t1 (G.d f91)
        have f5254 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f5168) (G.d f1662) (G.c f5189) (G.c f1659) (G.d f91)
        have f5257 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpq (G.d f2028) (G.d f5168) (G.c f5237) (G.c f5179) (G.c f5175)
        have f5258 : G.Pos (G.R y) (G.R (G.R w)) a := G.gpq (G.d f2031) (G.d f5168) (G.c f5237) (G.c f5186) (G.c f5175)
        have f5259 : G.Pos (G.R y) (G.R (G.R f)) a := G.gpq (G.d f2033) (G.d f5168) (G.c f5237) (G.c f5173) (G.c f5175)
        have f5261 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.c f5179) (G.c f5254) f5257 (G.d g2005) (G.d f5168)
        have f5264 : G.Pos (G.R y) (G.R (G.R w)) (G.R (G.R d)) := G.gpp (G.c f5186) (G.c f5254) f5258 (G.d g2005) (G.d f5168)
        have f5268 : G.Pos (G.R y) (G.R (G.R f)) (G.R (G.R d)) := G.gpp (G.c f5173) (G.c f5254) f5259 (G.d g2005) (G.d f5168)
        have f5318 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1500) (G.c f5259) (G.d f5173) (G.d f1499) (G.c f93)
        have f5321 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R w)) := G.gpm f1805 (G.c f5259) (G.d f5173) (G.d f1812) (G.c f93)
        have f5347 : G.Pos (G.R (G.R e)) y a := G.gpn (G.c f1434) (G.c f5176) (G.c f91) (G.d f2045) f1260
        have f5348 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp f5347 f1719 (G.c f5176) (G.c f1662) (G.c f91)
        have f5349 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f5176) f1797 f5347 f1833 (G.c f91)
        have f5351 : G.Pos (G.R (G.R e)) (G.R (G.R b)) y := G.gpm (G.d f2045) (G.c f1463) (G.d f512) (G.c f5176) f1260
        have f5354 : G.Pos (G.R (G.R e)) (G.R (G.R w)) y := G.gpm (G.d f2045) f1786 (G.d f546) (G.c f5176) f1260
        have f5448 : G.Pos a (G.R (G.R b)) y := G.gpm (G.d f5347) (G.d f5257) (G.c f1454) (G.d ta.t0) (G.c f5189)
        have f5449 : G.Pos a (G.R (G.R w)) y := G.gpm (G.d f5347) (G.d f5258) (G.c f1800) (G.d ta.t0) (G.c f5189)
        have f5450 : G.Pos a (G.R (G.R f)) y := G.gpm (G.d f5347) (G.d f5259) (G.d f1797) (G.d ta.t0) (G.c f5189)
        have f5452 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f5351) (G.d f5318) (G.d tb.t2) f1832 (G.d f5190)
        have f5460 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f5354) (G.d f5321) (G.d tw.t2) f1844 (G.d f5193)
        have f5461 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpm (G.d f5348) (G.d f5261) (G.c f1782) (G.d td.t2) (G.c f5194)
        have f5462 : G.Pos (G.R (G.R d)) (G.R (G.R w)) y := G.gpm (G.d f5348) (G.d f5264) (G.c f1799) (G.d td.t2) (G.c f5194)
        have f5463 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f5348) (G.d f5268) (G.c f1796) (G.d td.t2) (G.c f5194)
        have f5476 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.gpp (G.c f5448) (G.c f772) f5202 f1315 (G.d f1025)
        have f5600 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f5254 f1360 (G.d ta.t0) f5237
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), f5600, (G.d f1797), (G.c f1800), (G.c f1454), (G.d f5347), (G.c f1812), (G.c f1499), f5450, (G.c f1315), f5449, f5448, (G.c f1796), (G.c f1799), (G.c f1782), (G.d f5348), (G.c f1811), (G.c f1802), f5463, (G.c f1561), f5462, f5461, (G.c f1844), (G.c f1832), f5349, (G.c f1562), f5354, f5351, (G.c f1563), (G.d f5460), (G.d f5452), (G.d f5476)⟩
    have f2090 : G.Pos (G.R b) e (G.R (G.R y)) := G.rotP rfl (G.cube e).symm rfl g2089
    have f2091 : G.Pos b u (G.R y) := G.gpq (G.c rue.u2) g2005 g2089 (G.c f1618) (G.d f1719)
    have f2092 : G.Pos b v (G.R y) := G.gpq (G.c rve.u2) g2005 g2089 (G.c f1764) (G.d f1719)
    have f2097 : G.Pos (G.R (G.R b)) (G.R e) y := G.rotP rfl rfl (G.cube y).symm f2090
    have f2104 : G.Pos u (G.R y) v := G.gpq (G.d f2008) ruv.u0 (G.d f1702) (G.c f2091) (G.d f1618)
    have f2107 : G.Pos u (G.R y) w := G.gpq (G.d f2008) ruw.u0 (G.d f1756) (G.c f2091) (G.d f1618)
    have f2108 : G.Pos v (G.R y) w := G.gpq (G.d f2104) rvw.u0 (G.d buvw.u0) (G.c f2092) (G.d ruv.u0)
    have f2111 : G.Pos (G.R (G.R b)) (G.R (G.R u)) y := G.gpq (G.d f791) f2017 f2097 (G.c f274) (G.c f509)
    have g2146 : G.Pos u v (G.R (G.R y)) := by
      rcases G.gp mu mv (G.memR (G.memR my)) (Dis.n00 disuv) (Dis.n02 disuy) (Dis.n02 disvy) with h | h
      · exact h
      · exfalso
        have f4907 : G.Pos (G.R u) y (G.R v) := G.rotP rfl (G.cube y).symm rfl h
        have f4933 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl f4907
        have f4934 : G.Pos (G.R u) (G.R a) y := G.gpn (G.c f2063) f253 f4907 (G.c f214) f249
        have f4936 : G.Pos (G.R u) y (G.R (G.R b)) := G.gpp f4907 (G.c f942) (G.c f2063) f937 f249
        have f4939 : G.Pos (G.R u) y (G.R (G.R w)) := G.gpp f4907 (G.c f1352) (G.c f2063) f618 f249
        have f4940 : G.Pos (G.R u) d y := G.gpn (G.c f2063) (G.d bduv.v1) f4907 (G.c f181) f249
        have f5019 : G.Pos (G.R (G.R u)) (G.R y) a := G.gpp f4933 (G.d f1089) (G.c f2029) f1572 f1576
        have f5020 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R y) := G.gpn f5019 f1580 f4933 (G.c f1049) f1572
        have f5023 : G.Pos (G.R (G.R u)) (G.R y) b := G.gpp f4933 (G.c f503) (G.c f2029) f1584 f1576
        have f5028 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp f4933 (G.d f1518) (G.c f2029) f1603 f1576
        have f5045 : G.Pos (G.R a) y (G.R (G.R b)) := G.gpp (G.c f4934) (G.c f975) (G.c h1876) f917 f214
        have f5048 : G.Pos (G.R a) y (G.R (G.R w)) := G.gpp (G.c f4934) (G.c f1359) (G.c h1876) (G.d f685) f214
        have f5057 : G.Pos y (G.R (G.R b)) d := G.gpp (G.c f4936) (G.c f1880) (G.c f5045) (G.d f4940) (G.d f4934)
        have f5060 : G.Pos y (G.R (G.R w)) d := G.gpp (G.c f4939) (G.c f1880) (G.c f5048) (G.d f4940) (G.d f4934)
        have f5075 : G.Pos (G.R (G.R b)) (G.R y) d := G.gpn (G.c f5057) f1900 (G.c f939) (G.d tb.t2) (G.d f4936)
        have f5086 : G.Pos (G.R (G.R w)) (G.R y) d := G.gpn (G.c f5060) (G.c f1907) (G.c f687) (G.d tw.t2) (G.d f4939)
        have f5111 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f5019) (G.d f1972) (G.c f1313) (G.d f830) f1884
        have f5112 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f5019) (G.d f1975) (G.d f1573) (G.d f830) f1884
        have f5113 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f5019) g1882 (G.d f1574) (G.d f830) f1884
        have f5114 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f5019) g1891 (G.d f1575) (G.d f830) f1884
        have f5117 : G.Pos (G.R y) a (G.R (G.R a)) := G.gpp (G.c f5019) (G.c ta.t2) (G.c ta.t0) (G.d f5020) (G.c tu.t2)
        have f5119 : G.Pos (G.R (G.R a)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f5020) f1357 (G.d f5117) f1504 f1049
        have f5137 : G.Pos b (G.R (G.R b)) (G.R y) := G.gpq (G.c f1319) f2091 (G.d f5023) cu.c3 (G.c f1638)
        have f5143 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d g2005) (G.c f2085) (G.d f5137) (G.c f5028) (G.c f5023)
        have f5152 : G.Pos (G.R (G.R d)) (G.R y) a := G.gpm (G.d f1505) (G.d f5119) (G.d f5028) (G.c f1357) (G.d f1504)
        have f5153 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpm (G.d f5028) f1528 (G.d f1610) f2007 f1518
        have f5154 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpm (G.d f5028) (G.c f1718) (G.d f1613) f2007 f1518
        have f5155 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f5028) (G.c f1742) (G.d f1614) f2007 f1518
        have f5162 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f5111) f1664 f5075 f1454 (G.d f945)
        have f5163 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f5111) f1665 f5075 f1499 (G.d f945)
        have f5164 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f5112) (G.c f1670) f5086 f1800 (G.d f1389)
        have f5165 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f5112) (G.c f1671) f5086 f1812 (G.d f1389)
        have f5166 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2032) f1797 (G.c f5113) (G.c f1836) (G.d f1483)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), (G.d f5152), (G.d f1797), (G.c f1800), (G.c f1454), f5113, (G.c f1812), (G.c f1499), f5114, (G.c f1315), f5112, f5111, (G.c f1796), (G.c f1799), (G.c f1782), f5154, (G.c f1811), (G.c f1802), f5155, (G.c f1561), f5153, (G.c f5143), (G.c f1844), (G.c f1832), f5166, (G.c f1562), (G.d f5164), (G.d f5162), (G.c f1563), (G.d f5165), (G.d f5163), (G.d f1954)⟩
    have f2147 : G.Pos (G.R u) (G.R v) y := G.rotP rfl rfl (G.cube y).symm g2146
    have f2154 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R y) := G.rotP rfl rfl rfl f2147
    have f2169 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R y) := G.gpp f1820 (G.c f2029) f1577 f2154 f1576
    have f2170 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R y) := G.gpp f1819 (G.c f2029) f1578 f2154 f1576
    have f2171 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R y) := G.gpp f1821 (G.c f2029) f1579 f2154 f1576
    have g2218 : G.Pos a (G.R y) (G.R a) := by
      rcases G.gp ma (G.memR ma) (G.memR my) (rne01 na) (Dis.n01 disay) (Dis.n11 disay) with h | h
      · exfalso
        have f4440 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.d h) (G.c tb.t2) (G.c ta.t0) (G.d f2028) (G.c ta.t1)
        have f4441 : G.Pos (G.R y) a (G.R (G.R u)) := G.gpp (G.d h) (G.c tu.t2) (G.c ta.t0) (G.d f2029) (G.c ta.t1)
        have f4443 : G.Pos (G.R y) a (G.R (G.R w)) := G.gpp (G.d h) (G.c tw.t2) (G.c ta.t0) (G.d f2031) (G.c ta.t1)
        have f4444 : G.Pos (G.R y) a (G.R (G.R d)) := G.gpp (G.d h) (G.c td.t2) (G.c ta.t0) (G.c f2007) (G.c ta.t1)
        have f4445 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.d h) (G.c te.t2) (G.c ta.t0) (G.d f2032) (G.c ta.t1)
        have f4446 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.d h) (G.c tf.t2) (G.c ta.t0) (G.d f2033) (G.c ta.t1)
        have f4635 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f4440) (G.d f1517) (G.c f2028) f1241 (G.d f975)
        have f4636 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f4440) (G.d f1734) (G.c f2028) f1454 (G.d f975)
        have f4637 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f4440) (G.d f1754) (G.c f2028) f1499 (G.d f975)
        have f4655 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f4441) (G.d f1518) (G.c f2029) f1505 (G.d f1089)
        have f4674 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R w)) := G.gpq f4444 (G.d f2169) f4443 (G.c f4655) f4441
        have f4676 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R e)) := G.gpq f4444 (G.d f2170) f4445 (G.c f4655) f4441
        have f4677 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R f)) := G.gpq f4444 (G.d f2171) f4446 (G.c f4655) f4441
        have f4693 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f4443) (G.d f1735) (G.c f2031) f1800 (G.d f1359)
        have f4694 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f4443) (G.d f1755) (G.c f2031) f1812 (G.d f1359)
        have f4724 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2032) f1797 (G.d f4445) (G.c f1836) (G.d f1483)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), (G.c f4444), (G.d f1797), (G.c f1800), (G.c f1454), (G.c f4445), (G.c f1812), (G.c f1499), (G.c f4446), (G.c f1315), (G.c f4443), (G.c f4440), (G.c f1796), (G.c f1799), (G.c f1782), (G.c f4676), (G.c f1811), (G.c f1802), (G.c f4677), (G.c f1561), (G.c f4674), (G.d f4635), (G.c f1844), (G.c f1832), f4724, (G.c f1562), (G.d f4693), (G.d f4636), (G.c f1563), (G.d f4694), (G.d f4637), (G.d f1954)⟩
      · exact h
    have f2219 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl g2218
    have f2221 : G.Pos (G.R (G.R a)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f2219
    have g2224 : G.Pos a (G.R a) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR ma) (G.memR (G.memR my)) (rne01 na) (Dis.n02 disay) (Dis.n12 disay) with h | h
      · exact h
      · exfalso
        have f4204 : G.Pos (G.R a) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl h
        have f4227 : G.Pos (G.R (G.R a)) (G.R y) a := G.rotP rfl rfl (G.cube a).symm f4204
        have f4299 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f4227) f975 (G.d f916) g2218 (G.d f180)
        have f4301 : G.Pos a (G.R (G.R u)) (G.R y) := G.gpm (G.d f4227) f1089 (G.d f1049) g2218 (G.d f180)
        have f4305 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f4227) f1359 (G.d f1237) g2218 (G.d f180)
        have f4307 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f4227) f1360 (G.d f1357) g2218 (G.d f180)
        have f4309 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f4227) f1483 (G.d f1474) g2218 (G.d f180)
        have f4311 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f4227) f1484 (G.d f1503) g2218 (G.d f180)
        have f4390 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f4299) (G.d f1517) (G.c f2028) f1241 (G.d f975)
        have f4392 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f4299) (G.d f1734) (G.c f2028) f1454 (G.d f975)
        have f4394 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f4299) (G.d f1754) (G.c f2028) f1499 (G.d f975)
        have f4405 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f4301) (G.d f1518) (G.c f2029) f1505 (G.d f1089)
        have f4408 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R w)) := G.gpq (G.d f4307) (G.d f2169) (G.d f4305) (G.c f4405) (G.d f4301)
        have f4409 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R e)) := G.gpq (G.d f4307) (G.d f2170) (G.d f4309) (G.c f4405) (G.d f4301)
        have f4410 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f4307) (G.d f2171) (G.d f4311) (G.c f4405) (G.d f4301)
        have f4412 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f4305) (G.d f1735) (G.c f2031) f1800 (G.d f1359)
        have f4413 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f4305) (G.d f1755) (G.c f2031) f1812 (G.d f1359)
        have f4415 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2032) f1797 (G.c f4309) (G.c f1836) (G.d f1483)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), f4307, (G.d f1797), (G.c f1800), (G.c f1454), f4309, (G.c f1812), (G.c f1499), f4311, (G.c f1315), f4305, f4299, (G.c f1796), (G.c f1799), (G.c f1782), (G.c f4409), (G.c f1811), (G.c f1802), (G.c f4410), (G.c f1561), (G.c f4408), (G.d f4390), (G.c f1844), (G.c f1832), f4415, (G.c f1562), (G.d f4412), (G.d f4392), (G.c f1563), (G.d f4413), (G.d f4394), (G.d f1954)⟩
    have f2225 : G.Pos (G.R a) (G.R (G.R a)) y := G.rotP rfl rfl (G.cube y).symm g2224
    have f2226 : G.Pos a b (G.R (G.R y)) := G.gpp hab.t1 (G.c f1878) f1121 g2224 (G.d f180)
    have f2227 : G.Pos a u (G.R (G.R y)) := G.gpp cu.c2 (G.c f1878) f976 g2224 (G.d f180)
    have f2228 : G.Pos a v (G.R (G.R y)) := G.gpp cv.c2 (G.c f1878) f1090 g2224 (G.d f180)
    have f2229 : G.Pos a w (G.R (G.R y)) := G.gpp cw.c2 (G.c f1878) f1122 g2224 (G.d f180)
    have f2230 : G.Pos a d (G.R (G.R y)) := G.gpp cd.d3 (G.c f1878) f977 g2224 (G.d f180)
    have f2241 : G.Pos (G.R (G.R a)) a (G.R y) := G.rotP rfl (G.cube a).symm rfl f2225
    have f2243 : G.Pos (G.R a) (G.R u) y := G.gpp f104 (G.c h1876) f214 f2225 f180
    have f2246 : G.Pos (G.R a) (G.R d) y := G.gpp f179 (G.c h1876) f218 f2225 f180
    have f2249 : G.Pos (G.R (G.R a)) y b := G.gpp f2221 (G.c f86) (G.c f2225) (G.d f1121) (G.c f180)
    have f2257 : G.Pos b a (G.R y) := G.gpm f2091 (G.c f2226) (G.c cu.c1) (G.d f833) f2076
    have f2258 : G.Pos a (G.R y) u := G.gpp (G.c f2257) f2227 (G.d f830) cu.c1 f2226
    have f2259 : G.Pos a (G.R y) d := G.gpp f2258 f2230 (G.d f830) ldu.u0 f2227
    have f2260 : G.Pos a (G.R y) v := G.gpp (G.c f2257) f2228 (G.d f830) cv.c1 f2226
    have f2261 : G.Pos a (G.R y) w := G.gpp (G.c f2257) f2229 (G.d f830) cw.c1 f2226
    have f2272 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R y) := G.gpp f916 (G.c f1877) f908 f2241 (G.c f180)
    have f2275 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R y) := G.gpp f1237 (G.c f1877) f1238 f2241 (G.c f180)
    have f2286 : G.Pos (G.R (G.R b)) (G.R (G.R a)) y := G.gpm f2111 (G.c f2272) f932 (G.d tb.t2) f2085
    have f2290 : G.Pos (G.R (G.R a)) y (G.R (G.R w)) := G.gpp (G.c f2286) f2275 (G.d ta.t2) f1231 f2272
    have g2293 : G.Pos a (G.R (G.R d)) y := by
      rcases G.gp ma (G.memR (G.memR md)) my (Dis.n02 disad) (Dis.n00 disay) (Dis.n20 disdy) with h | h
      · exact h
      · exfalso
        have f3746 : G.Pos (G.R a) (G.R y) d := G.rotP rfl rfl (G.cube d).symm h
        have f3747 : G.Pos a b y := G.gpp hab.t1 h (G.c f1659) h1876 f1360
        have f3748 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1241) f975 h f1360
        have f3754 : G.Pos a y (G.R (G.R w)) := G.gpq h1876 (G.d f1661) f1359 h f1360
        have f3757 : G.Pos a y (G.R (G.R e)) := G.gpq h1876 (G.d f1662) f1483 h f1360
        have f3759 : G.Pos a y (G.R (G.R f)) := G.gpq h1876 (G.d f1663) f1484 h f1360
        have f3760 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d ta.t0) f1360 h g2218 h1876
        have f3798 : G.Pos d (G.R (G.R b)) (G.R y) := G.gpq (G.d f1242) (G.d f2259) (G.d f3746) (G.c f945) (G.c cd.d3)
        have f3807 : G.Pos d (G.R (G.R w)) (G.R y) := G.gpq (G.d f1376) (G.d f2259) (G.d f3746) (G.c f1389) (G.c cd.d3)
        have f3814 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d ta.t0) (G.c f928) f3748 (G.c f2257) f3747
        have f3817 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d ta.t0) (G.d f96) f3754 (G.c f2257) f3747
        have f3818 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d ta.t0) (G.d f91) f3757 (G.c f2257) f3747
        have f3819 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d ta.t0) (G.d f93) f3759 (G.c f2257) f3747
        have f3943 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpn f2007 (G.d f1241) (G.c f3760) f1517 (G.d f1360)
        have f3946 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpn f2007 f1661 (G.c f3760) f1528 (G.d f1360)
        have f3947 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2007 f1662 (G.c f3760) (G.c f1718) (G.d f1360)
        have f3948 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpn f2007 f1663 (G.c f3760) (G.c f1742) (G.d f1360)
        have f4106 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3814) f1664 (G.c f3798) f1454 (G.d f945)
        have f4107 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3814) f1665 (G.c f3798) f1499 (G.d f945)
        have f4108 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3817) (G.c f1670) (G.c f3807) f1800 (G.d f1389)
        have f4109 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3817) (G.c f1671) (G.c f3807) f1812 (G.d f1389)
        have f4114 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2032) f1797 (G.c f3818) (G.c f1836) (G.d f1483)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), f3760, (G.d f1797), (G.c f1800), (G.c f1454), f3818, (G.c f1812), (G.c f1499), f3819, (G.c f1315), f3817, f3814, (G.c f1796), (G.c f1799), (G.c f1782), f3947, (G.c f1811), (G.c f1802), f3948, (G.c f1561), f3946, f3943, (G.c f1844), (G.c f1832), f4114, (G.c f1562), (G.d f4108), (G.d f4106), (G.c f1563), (G.d f4109), (G.d f4107), (G.d f1954)⟩
    have g2296 : G.Pos a (G.R y) (G.R (G.R d)) := by
      rcases G.gp ma (G.memR (G.memR md)) (G.memR my) (Dis.n02 disad) (Dis.n01 disay) (Dis.n21 disdy) with h | h
      · exfalso
        have f3583 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm h f975 (G.c f1241) g2218 f1360
        have f3586 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm h f1359 (G.d f1661) g2218 f1360
        have f3587 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm h f1483 (G.d f1662) g2218 f1360
        have f3588 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm h f1484 (G.d f1663) g2218 f1360
        have f3589 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpn f2007 (G.d f1241) (G.c h) f1517 (G.d f1360)
        have f3592 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpn f2007 f1661 (G.c h) f1528 (G.d f1360)
        have f3593 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2007 f1662 (G.c h) (G.c f1718) (G.d f1360)
        have f3594 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpn f2007 f1663 (G.c h) (G.c f1742) (G.d f1360)
        have f3614 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3583) (G.d f1734) (G.c f2028) f1454 (G.d f975)
        have f3616 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3583) (G.d f1754) (G.c f2028) f1499 (G.d f975)
        have f3646 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3586) (G.d f1735) (G.c f2031) f1800 (G.d f1359)
        have f3647 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3586) (G.d f1755) (G.c f2031) f1812 (G.d f1359)
        have f3648 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2032) f1797 (G.c f3587) (G.c f1836) (G.d f1483)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), h, (G.d f1797), (G.c f1800), (G.c f1454), f3587, (G.c f1812), (G.c f1499), f3588, (G.c f1315), f3586, f3583, (G.c f1796), (G.c f1799), (G.c f1782), f3593, (G.c f1811), (G.c f1802), f3594, (G.c f1561), f3592, f3589, (G.c f1844), (G.c f1832), f3648, (G.c f1562), (G.d f3646), (G.d f3614), (G.c f1563), (G.d f3647), (G.d f3616), (G.d f1954)⟩
      · exact h
    have f2297 : G.Pos (G.R a) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm g2296
    have f2298 : G.Pos (G.R (G.R a)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f2297
    have g2299 : G.Pos a (G.R (G.R e)) y := by
      rcases G.gp ma (G.memR (G.memR me)) my (Dis.n02 disae) (Dis.n00 disay) (Dis.n20 disey) with h | h
      · exact h
      · exfalso
        have f3227 : G.Pos a b y := G.gpp hab.t1 h (G.d f91) h1876 f1483
        have f3228 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1454) f975 h f1483
        have f3291 : G.Pos y (G.R (G.R b)) b := G.gpp (G.c f3228) (G.c f2249) (G.d f2286) (G.d f3227) (G.c f2221)
        have f3314 : G.Pos (G.R (G.R b)) (G.R a) y := G.gpq (G.d f975) f2286 (G.d f3228) (G.c f908) (G.c f916)
        exact G.no7 ma mb (G.memR ma) (G.memR md) (G.memR (G.memR ma)) my (G.memR (G.memR mb))
          ⟨hab.t1, f1123, f1121, f3227, (G.c f928), (G.d f218), (G.d f180), h1876, f975, (G.c f924), (G.d f2040), (G.c f1312), (G.d f2221), (G.d f916), f3228, (G.d f237), (G.d f86), (G.c f1983), (G.d f1051), (G.d f311), g1996, f1277, (G.d f2249), (G.d f1265), (G.d f3291), f179, f2246, (G.d f460), f2225, (G.d f908), (G.c f3314), (G.d f2298), f462, (G.c f2017), (G.c f2286)⟩
    have g2308 : G.Pos a (G.R y) (G.R (G.R e)) := by
      rcases G.gp ma (G.memR (G.memR me)) (G.memR my) (Dis.n02 disae) (Dis.n01 disay) (Dis.n21 disey) with h | h
      · exfalso
        have f3126 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm h f975 (G.c f1454) g2218 f1483
        have f3145 : G.Pos (G.R (G.R b)) (G.R y) b := G.gpp (G.c f3126) (G.c f1051) (G.c f2028) f928 (G.d f975)
        have f3200 : G.Pos b w (G.R y) := G.gpq cw.c3 f2257 (G.d f3145) (G.c cw.c1) (G.d f928)
        exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f2257), f2261, f2260, f2258, g2296, cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f3200), (G.d f2092), (G.d f2091), (G.d g2005), (G.c f2108), (G.c f2107), (G.c f2010), (G.c f2104), (G.c f2009), (G.c f2008), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩
      · exact h
    have f2309 : G.Pos (G.R a) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm g2308
    have f2312 : G.Pos (G.R (G.R a)) y (G.R e) := G.rotP rfl (G.cube y).symm rfl f2309
    have f2315 : G.Pos (G.R (G.R a)) y (G.R u) := G.gpp f2221 (G.d f259) f2312 f921 f925
    have g2317 : G.Pos a (G.R (G.R f)) y := by
      rcases G.gp ma (G.memR (G.memR mf)) my (Dis.n02 disaf) (Dis.n00 disay) (Dis.n20 disfy) with h | h
      · exact h
      · exfalso
        have f2794 : G.Pos a b y := G.gpp hab.t1 h (G.d f93) h1876 f1484
        have f2795 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1499) f975 h f1484
        have f2857 : G.Pos y (G.R (G.R b)) b := G.gpp (G.c f2795) (G.c f2249) (G.d f2286) (G.d f2794) (G.c f2221)
        have f2885 : G.Pos (G.R (G.R b)) (G.R a) y := G.gpq (G.d f975) f2286 (G.d f2795) (G.c f908) (G.c f916)
        have f2891 : G.Pos (G.R (G.R b)) (G.R u) y := G.gpq (G.d f942) f2286 (G.d f2795) (G.c f909) (G.c f916)
        exact G.no7 ma mb (G.memR ma) (G.memR mu) (G.memR (G.memR ma)) my (G.memR (G.memR mb))
          ⟨hab.t1, (G.d f117), f1121, f2794, (G.c f928), (G.d f214), (G.d f180), h1876, f975, (G.c f921), f2063, f942, (G.d f2221), (G.d f916), f2795, f136, (G.d f86), (G.c f1983), (G.d f1051), f158, (G.c f1984), f949, (G.d f2249), (G.d f1265), (G.d f2857), f104, f2243, f917, f2225, (G.d f908), (G.c f2885), (G.d f2315), (G.d f909), (G.c f2891), (G.c f2286)⟩
    have g2323 : G.Pos b (G.R y) (G.R b) := by
      rcases G.gp mb (G.memR mb) (G.memR my) (rne01 nb) (Dis.n01 disby) (Dis.n11 disby) with h | h
      · exfalso
        have f2607 : G.Pos b w (G.R y) := G.gpq f1086 f2257 h (G.c cw.c1) f14
        exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f2257), f2261, f2260, f2258, g2296, cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f2607), (G.d f2092), (G.d f2091), (G.d g2005), (G.c f2108), (G.c f2107), (G.c f2010), (G.c f2104), (G.c f2009), (G.c f2008), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩
      · exact h
    have f2324 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl g2323
    have f2336 : G.Pos (G.R (G.R b)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f2324
    have f2375 : G.Pos b (G.R (G.R w)) y := G.gpq f140 (G.d f2336) (G.c f1983) (G.c f1321) (G.d f1051)
    have f2377 : G.Pos (G.R (G.R b)) y a := G.gpn (G.c f916) f2336 f928 f2286 (G.c f1265)
    have f2381 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f2377 f1310 f2336 f1241 f928
    have f2382 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f2377 f1463 f2336 f1454 f928
    have f2383 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f2377 f1500 f2336 f1499 f928
    have f2417 : G.Pos (G.R (G.R w)) y a := G.gpn (G.c f1237) (G.c f2375) (G.c f96) (G.d f2290) (G.c f1267)
    have f2421 : G.Pos (G.R (G.R w)) y (G.R (G.R d)) := G.gpp f2417 (G.c f1515) (G.c f2375) (G.c f1661) (G.c f96)
    have f2422 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp f2417 (G.d f1786) (G.c f2375) f1800 (G.c f96)
    have f2423 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp f2417 (G.d f1805) (G.c f2375) f1812 (G.c f96)
    have f2431 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.c f1782) (G.c g2293) f1662 (G.d f2381) (G.d f1241)
    have f2432 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpp (G.c f1802) (G.c g2293) f1663 (G.d f2381) (G.d f1241)
    have f2433 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpp (G.c f1832) (G.c g2299) f1797 (G.d f2382) (G.d f1454)
    rcases G.gp mb mw (G.memR my) (Dis.n00 disbw) (Dis.n01 disby) (Dis.n01 diswy) with h | h
    · exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
        ⟨(G.c f2257), f2261, f2260, f2258, g2296, cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d h), (G.d f2092), (G.d f2091), (G.d g2005), (G.c f2108), (G.c f2107), (G.c f2010), (G.c f2104), (G.c f2009), (G.c f2008), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩
    · have f2600 : G.Pos (G.R b) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl h
      have f2601 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f2600
      exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
        ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), g2293, (G.d f1797), (G.c f1800), (G.c f1454), g2299, (G.c f1812), (G.c f1499), g2317, (G.c f1315), (G.d f2417), (G.d f2377), (G.c f1796), (G.c f1799), (G.c f1782), f2431, (G.c f1811), (G.c f1802), f2432, (G.c f1561), (G.d f2421), (G.d f2381), (G.c f1844), (G.c f1832), f2433, (G.c f1562), (G.d f2422), (G.d f2382), (G.c f1563), (G.d f2423), (G.d f2383), (G.d f2601)⟩
  · have h9813 := h
    have f9814 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl h9813
    have f9815 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f9814
    have g9816 : G.Pos a y b := by
      rcases G.gp ma mb my (Dis.n00 disab) (Dis.n00 disay) (Dis.n00 disby) with h | h
      · exfalso
        have f15316 : G.Pos (G.R a) (G.R b) (G.R y) := G.rotP rfl rfl rfl h
        have f15317 : G.Pos a y (G.R (G.R a)) := G.gpq h (G.d f180) f1121 h9813 hab.t1
        have f15319 : G.Pos a y (G.R (G.R b)) := G.gpq h f975 (G.c f928) h9813 hab.t1
        have f15325 : G.Pos a y (G.R (G.R w)) := G.gpq h f1359 (G.d f96) h9813 hab.t1
        have f15327 : G.Pos a y (G.R (G.R d)) := G.gpq h f1360 (G.c f1659) h9813 hab.t1
        have f15329 : G.Pos a y (G.R (G.R e)) := G.gpq h f1483 (G.d f91) h9813 hab.t1
        have f15331 : G.Pos a y (G.R (G.R f)) := G.gpq h f1484 (G.d f93) h9813 hab.t1
        have f15337 : G.Pos y (G.R (G.R b)) b := G.gpq tb.t2 (G.d h) tb.t0 (G.c f15319) ta.t0
        have f15343 : G.Pos y (G.R (G.R w)) b := G.gpq tw.t2 (G.d h) tb.t0 (G.c f15325) ta.t0
        have f15345 : G.Pos y (G.R (G.R d)) b := G.gpq td.t2 (G.d h) tb.t0 (G.c f15327) ta.t0
        have f15347 : G.Pos y (G.R (G.R e)) b := G.gpq te.t2 (G.d h) tb.t0 (G.c f15329) ta.t0
        have f15351 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R y)) := G.rotP rfl rfl rfl f15316
        have f15386 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f9815) f15319 (G.d f916) (G.d f1853) f15317
        have f15389 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f9815) f15325 (G.d f1237) (G.d f1853) f15317
        have f15390 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f9815) f15327 (G.d f1357) (G.d f1853) f15317
        have f15391 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f9815) f15329 (G.d f1474) (G.d f1853) f15317
        have f15392 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f9815) f15331 (G.d f1503) (G.d f1853) f15317
        have f15415 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.gpq f1241 (G.c f15337) (G.d f15319) f1310 f928
        have f15416 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1454 (G.c f15337) (G.d f15319) f1463 f928
        have f15417 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f1499 (G.c f15337) (G.d f15319) f1500 f928
        have f15422 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15386) f15415 (G.d f1855) f1241 (G.d f15319)
        have f15423 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15386) f15416 (G.d f1855) f1454 (G.d f15319)
        have f15424 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15386) f15417 (G.d f1855) f1499 (G.d f15319)
        have f15459 : G.Pos (G.R (G.R w)) (G.R (G.R d)) y := G.gpq (G.c f1661) (G.c f15343) (G.d f15325) (G.c f1515) (G.c f96)
        have f15460 : G.Pos (G.R (G.R w)) (G.R (G.R e)) y := G.gpq f1800 (G.c f15343) (G.d f15325) (G.d f1786) (G.c f96)
        have f15461 : G.Pos (G.R (G.R w)) (G.R (G.R f)) y := G.gpq f1812 (G.c f15343) (G.d f15325) (G.d f1805) (G.c f96)
        have f15466 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15389) f15459 (G.d f1864) (G.c f1661) (G.d f15325)
        have f15467 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15389) f15460 (G.d f1864) f1800 (G.d f15325)
        have f15468 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15389) f15461 (G.d f1864) f1812 (G.d f15325)
        have f15472 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpm (G.c f1719) (G.d f15327) (G.c f15345) f1662 f1659
        have f15473 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpm (G.c f1743) (G.d f15327) (G.c f15345) f1663 f1659
        have f15475 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.d f1867) f1662 (G.c f15390) f15472 (G.d f15327)
        have f15476 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1867) f1663 (G.c f15390) f15473 (G.d f15327)
        have f15482 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm f1833 (G.d f15329) (G.c f15347) f1797 (G.c f91)
        have f15486 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1870) f1797 (G.c f15391) f15482 (G.d f15329)
        have f15552 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f15386) (G.c f1231) (G.c f15351) f1315 (G.c f916)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), f15390, (G.d f1797), (G.c f1800), (G.c f1454), f15391, (G.c f1812), (G.c f1499), f15392, (G.c f1315), f15389, f15386, (G.c f1796), (G.c f1799), (G.c f1782), f15475, (G.c f1811), (G.c f1802), f15476, (G.c f1561), (G.d f15466), (G.d f15422), (G.c f1844), (G.c f1832), f15486, (G.c f1562), (G.d f15467), (G.d f15423), (G.c f1563), (G.d f15468), (G.d f15424), (G.d f15552)⟩
      · exact h
    have f9817 : G.Pos (G.R a) (G.R y) (G.R b) := G.rotP rfl rfl rfl g9816
    have f9818 : G.Pos a y u := G.gpp g9816 cu.c2 h9813 cu.c1 hab.t1
    have f9819 : G.Pos a y v := G.gpp g9816 cv.c2 h9813 cv.c1 hab.t1
    have f9820 : G.Pos a y w := G.gpp g9816 cw.c2 h9813 cw.c1 hab.t1
    have f9824 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl f9817
    have f9828 : G.Pos (G.R a) (G.R y) (G.R d) := G.gpp f9817 f179 f9814 f238 f74
    have f9829 : G.Pos (G.R a) (G.R y) (G.R e) := G.gpp f9817 f212 f9814 (G.d f513) f74
    have f9830 : G.Pos (G.R a) (G.R y) (G.R f) := G.gpp f9817 f230 f9814 (G.d f563) f74
    have f9831 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R u)) := G.gpp f9824 f1049 f9815 (G.d f932) f916
    have f9833 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp f9824 f1237 f9815 f1231 f916
    have f9834 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f9824 f1357 f9815 f1506 f916
    have f9835 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f9824 f1474 f9815 (G.d f1772) f916
    have g9837 : G.Pos a (G.R d) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR md) (G.memR (G.memR my)) (Dis.n01 disad) (Dis.n02 disay) (Dis.n12 disdy) with h | h
      · exact h
      · exfalso
        have f14718 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f180) h (G.d f218) (G.d f9815) (G.c f924)
        have f14725 : G.Pos a y (G.R d) := G.gpq (G.d f1853) (G.d f218) h h9813 f14718
        have f14727 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f9815) (G.c f1312) (G.d f916) h (G.c f924)
        have f14729 : G.Pos a (G.R (G.R u)) (G.R (G.R y)) := G.gpm (G.d f9815) f1362 (G.d f1049) h (G.c f924)
        have f14733 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f9815) f1368 (G.d f1237) h (G.c f924)
        have f14735 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f9815) f1372 (G.d f1357) h (G.c f924)
        have f14737 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f9815) (G.d f1434) (G.d f1474) h (G.c f924)
        have f14739 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f9815) (G.d f1435) (G.d f1503) h (G.c f924)
        have f14740 : G.Pos a (G.R d) (G.R y) := G.gpm (G.d ta.t0) h f14725 (G.d f830) (G.d f1853)
        have f14741 : G.Pos (G.R d) (G.R (G.R y)) (G.R a) := G.gpm (G.c f218) (G.d f843) (G.d h) (G.d f9828) (G.c f14740)
        have f14743 : G.Pos (G.R (G.R y)) (G.R d) (G.R (G.R b)) := G.gpq f1869 (G.d f14727) f1855 (G.c h) f1853
        have f14744 : G.Pos (G.R (G.R y)) (G.R d) (G.R (G.R u)) := G.gpq f1869 (G.d f14729) f1858 (G.c h) f1853
        have f14790 : G.Pos (G.R a) (G.R (G.R a)) (G.R (G.R y)) := G.gpq f179 (G.d f14718) (G.d f14741) f180 f218
        have f14791 : G.Pos (G.R a) (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1475) (G.d f14718) f14790 (G.c f1483) f180
        have f14795 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f460) (G.d f14718) (G.d f14741) (G.c f975) f218
        have f14797 : G.Pos (G.R a) (G.R (G.R u)) (G.R (G.R y)) := G.gpq (G.d f461) (G.d f14718) (G.d f14741) (G.c f1089) f218
        have f14801 : G.Pos (G.R a) (G.R (G.R w)) (G.R (G.R y)) := G.gpq f1256 (G.d f14718) (G.d f14741) (G.c f1359) f218
        have f14896 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14727) (G.d f1517) (G.c f14795) f1241 (G.d f975)
        have f14898 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14727) (G.d f1734) (G.c f14795) f1454 (G.d f975)
        have f14900 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14727) (G.d f1754) (G.c f14795) f1499 (G.d f975)
        have f14906 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f14727) (G.c f599) (G.d f14743) f1315 f1312
        have f14950 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14729) (G.d f1518) (G.c f14797) f1505 (G.d f1089)
        have f14953 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R y)) := G.gpn (G.d f14744) f1572 (G.c f14729) (G.d f341) (G.d f1362)
        have f14954 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R y)) := G.gpp f1819 (G.c f14729) f1574 f14953 f1572
        have f14955 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp f1821 (G.c f14729) f1575 f14953 f1572
        have f14956 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R y)) := G.gpn (G.d f14744) f1573 (G.c f14729) (G.d f401) (G.d f1362)
        have f14958 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R w)) := G.gpq (G.d f14735) (G.d f14956) (G.d f14733) (G.c f14950) (G.d f14729)
        have f14959 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R e)) := G.gpq (G.d f14735) (G.d f14954) (G.d f14737) (G.c f14950) (G.d f14729)
        have f14960 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f14735) (G.d f14955) (G.d f14739) (G.c f14950) (G.d f14729)
        have f14977 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14733) (G.d f1735) (G.c f14801) f1800 (G.d f1359)
        have f14978 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14733) (G.d f1755) (G.c f14801) f1812 (G.d f1359)
        have f14984 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f14791) f1797 (G.c f14737) (G.c f1836) (G.d f1483)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), f14735, (G.d f1797), (G.c f1800), (G.c f1454), f14737, (G.c f1812), (G.c f1499), f14739, (G.c f1315), f14733, f14727, (G.c f1796), (G.c f1799), (G.c f1782), (G.c f14959), (G.c f1811), (G.c f1802), (G.c f14960), (G.c f1561), (G.c f14958), (G.d f14896), (G.c f1844), (G.c f1832), f14984, (G.c f1562), (G.d f14977), (G.d f14898), (G.c f1563), (G.d f14978), (G.d f14900), (G.d f14906)⟩
    have f9838 : G.Pos (G.R a) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm g9837
    have g9840 : G.Pos a (G.R e) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR me) (G.memR (G.memR my)) (Dis.n01 disae) (Dis.n02 disay) (Dis.n12 disey) with h | h
      · exact h
      · exfalso
        have f14148 : G.Pos (G.R a) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl h
        have f14149 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f180) h (G.d f219) (G.d f9815) (G.c f925)
        have f14155 : G.Pos a y (G.R e) := G.gpq (G.d f1853) (G.d f219) h h9813 f14149
        have f14157 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f9815) f1025 (G.d f916) h (G.c f925)
        have f14163 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f9815) f1369 (G.d f1237) h (G.c f925)
        have f14165 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f9815) f1373 (G.d f1357) h (G.c f925)
        have f14167 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f9815) f1493 (G.d f1474) h (G.c f925)
        have f14169 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f9815) f1494 (G.d f1503) h (G.c f925)
        have f14170 : G.Pos a (G.R e) (G.R y) := G.gpm (G.d ta.t0) h f14155 (G.d f830) (G.d f1853)
        have f14171 : G.Pos (G.R e) (G.R (G.R y)) (G.R a) := G.gpm (G.c f219) (G.d f846) (G.d h) (G.d f9829) (G.c f14170)
        have f14173 : G.Pos (G.R (G.R y)) (G.R e) (G.R (G.R b)) := G.gpq f1872 (G.d f14157) f1855 (G.c h) f1853
        have f14198 : G.Pos (G.R a) y (G.R e) := G.gpn f219 f14148 (G.d f526) (G.d h9813) (G.c f1483)
        have f14203 : G.Pos (G.R a) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f14171) f14148 (G.d f526) (G.d f1854) f14198
        have f14224 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f784) (G.d f14149) (G.d f14171) (G.c f975) f219
        have f14230 : G.Pos (G.R a) (G.R (G.R w)) (G.R (G.R y)) := G.gpq (G.d f785) (G.d f14149) (G.d f14171) (G.c f1359) f219
        have f14232 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f411 (G.d f14149) (G.d f14171) (G.c f1360) f219
        have f14324 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14157) (G.d f1517) (G.c f14224) f1241 (G.d f975)
        have f14326 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14157) (G.d f1734) (G.c f14224) f1454 (G.d f975)
        have f14328 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14157) (G.d f1754) (G.c f14224) f1499 (G.d f975)
        have f14332 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f14157) (G.c f772) (G.d f14173) f1315 (G.d f1025)
        have f14393 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14163) (G.d f1528) (G.c f14230) (G.c f1661) (G.d f1359)
        have f14394 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14163) (G.d f1735) (G.c f14230) f1800 (G.d f1359)
        have f14395 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14163) (G.d f1755) (G.c f14230) f1812 (G.d f1359)
        have f14400 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.c f14232) f1662 (G.c f14165) (G.c f1718) (G.d f1360)
        have f14401 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f14232) f1663 (G.c f14165) (G.c f1742) (G.d f1360)
        have f14405 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f14203) f1797 (G.c f14167) (G.c f1836) (G.d f1483)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), f14165, (G.d f1797), (G.c f1800), (G.c f1454), f14167, (G.c f1812), (G.c f1499), f14169, (G.c f1315), f14163, f14157, (G.c f1796), (G.c f1799), (G.c f1782), f14400, (G.c f1811), (G.c f1802), f14401, (G.c f1561), (G.d f14393), (G.d f14324), (G.c f1844), (G.c f1832), f14405, (G.c f1562), (G.d f14394), (G.d f14326), (G.c f1563), (G.d f14395), (G.d f14328), (G.d f14332)⟩
    have f9841 : G.Pos (G.R a) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm g9840
    have g9843 : G.Pos a (G.R f) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disaf) (Dis.n02 disay) (Dis.n12 disfy) with h | h
      · exact h
      · exfalso
        have f13562 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f180) h (G.d f231) (G.d f9815) (G.c f926)
        have f13567 : G.Pos a y (G.R f) := G.gpq (G.d f1853) (G.d f231) h h9813 f13562
        have f13569 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f9815) f1030 (G.d f916) h (G.c f926)
        have f13575 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f9815) f1370 (G.d f1237) h (G.c f926)
        have f13577 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f9815) f1374 (G.d f1357) h (G.c f926)
        have f13579 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f9815) f1495 (G.d f1474) h (G.c f926)
        have f13581 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f9815) f1496 (G.d f1503) h (G.c f926)
        have f13582 : G.Pos a (G.R f) (G.R y) := G.gpm (G.d ta.t0) h f13567 (G.d f830) (G.d f1853)
        have f13583 : G.Pos (G.R f) (G.R (G.R y)) (G.R a) := G.gpm (G.c f231) (G.d f849) (G.d h) (G.d f9830) (G.c f13582)
        have f13585 : G.Pos (G.R (G.R y)) (G.R f) (G.R (G.R b)) := G.gpq f1875 (G.d f13569) f1855 (G.c h) f1853
        have f13635 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f895) (G.d f13562) (G.d f13583) (G.c f975) f231
        have f13641 : G.Pos (G.R a) (G.R (G.R w)) (G.R (G.R y)) := G.gpq (G.d f818) (G.d f13562) (G.d f13583) (G.c f1359) f231
        have f13643 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f412 (G.d f13562) (G.d f13583) (G.c f1360) f231
        have f13645 : G.Pos (G.R a) (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f541) (G.d f13562) (G.d f13583) (G.c f1483) f231
        have f13734 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f13569) (G.d f1517) (G.c f13635) f1241 (G.d f975)
        have f13736 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f13569) (G.d f1734) (G.c f13635) f1454 (G.d f975)
        have f13738 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f13569) (G.d f1754) (G.c f13635) f1499 (G.d f975)
        have f13742 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f13569) (G.c f806) (G.d f13585) f1315 (G.d f1030)
        have f13811 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f13575) (G.d f1528) (G.c f13641) (G.c f1661) (G.d f1359)
        have f13812 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f13575) (G.d f1735) (G.c f13641) f1800 (G.d f1359)
        have f13813 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f13575) (G.d f1755) (G.c f13641) f1812 (G.d f1359)
        have f13819 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.c f13643) f1662 (G.c f13577) (G.c f1718) (G.d f1360)
        have f13820 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f13643) f1663 (G.c f13577) (G.c f1742) (G.d f1360)
        have f13825 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f13645) f1797 (G.c f13579) (G.c f1836) (G.d f1483)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), f13577, (G.d f1797), (G.c f1800), (G.c f1454), f13579, (G.c f1812), (G.c f1499), f13581, (G.c f1315), f13575, f13569, (G.c f1796), (G.c f1799), (G.c f1782), f13819, (G.c f1811), (G.c f1802), f13820, (G.c f1561), (G.d f13811), (G.d f13734), (G.c f1844), (G.c f1832), f13825, (G.c f1562), (G.d f13812), (G.d f13736), (G.c f1563), (G.d f13813), (G.d f13738), (G.d f13742)⟩
    have f9844 : G.Pos (G.R a) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm g9843
    have g9846 : G.Pos b u y := by
      rcases G.gp mb mu my (Dis.n00 disbu) (Dis.n00 disby) (Dis.n00 disuy) with h | h
      · exact h
      · exfalso
        have f13112 : G.Pos (G.R b) (G.R y) (G.R u) := G.rotP rfl rfl rfl h
        have f13113 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h (G.d f69) (G.d g9816) (G.c cu.c1)
        have f13114 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1121) h f1274 (G.d g9816) (G.c cu.c1)
        have f13116 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f928) h cu.c3 (G.d g9816) (G.c cu.c1)
        have f13124 : G.Pos b y (G.R (G.R w)) := G.gpn f96 h (G.c ruw.u2) (G.d g9816) (G.c cu.c1)
        have f13129 : G.Pos b y (G.R (G.R e)) := G.gpn f91 h (G.c rue.u2) (G.d g9816) (G.c cu.c1)
        have f13132 : G.Pos b y (G.R (G.R f)) := G.gpn f93 h (G.c ruf.u2) (G.d g9816) (G.c cu.c1)
        have f13135 : G.Pos u y (G.R (G.R a)) := G.gpm (G.d f1274) (G.d f9818) (G.d h) (G.c f976) (G.d cu.c1)
        have f13137 : G.Pos u y (G.R (G.R b)) := G.gpm (G.d cu.c3) (G.d f9818) (G.d h) (G.c f941) (G.d cu.c1)
        have f13143 : G.Pos u y (G.R (G.R w)) := G.gpm ruw.u2 (G.d f9818) (G.d h) f1166 (G.d cu.c1)
        have f13147 : G.Pos u y (G.R (G.R e)) := G.gpm rue.u2 (G.d f9818) (G.d h) f1147 (G.d cu.c1)
        have f13151 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl f13112
        have f13197 : G.Pos y (G.R (G.R e)) a := G.gpq (G.d f9841) (G.c g9816) (G.c h9813) (G.c f13129) (G.c f13113)
        have f13198 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f9844) (G.c g9816) (G.c h9813) (G.c f13132) (G.c f13113)
        have f13201 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g9816) ta.t0 (G.c f13114) tb.t0
        have f13217 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1822 (G.d f13116) (G.d f13137) f1463 (G.c cu.c3)
        have f13218 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f1825 (G.d f13116) (G.d f13137) f1500 (G.c cu.c3)
        have f13263 : G.Pos (G.R (G.R w)) (G.R (G.R e)) y := G.gpq f1824 (G.d f13124) (G.d f13143) (G.d f1786) (G.d ruw.u2)
        have f13264 : G.Pos (G.R (G.R w)) (G.R (G.R f)) y := G.gpq f1826 (G.d f13124) (G.d f13143) (G.d f1805) (G.d ruw.u2)
        have f13265 : G.Pos y (G.R (G.R w)) a := G.gpq tw.t2 (G.c g9816) ta.t0 (G.c f13124) tb.t0
        have f13282 : G.Pos (G.R (G.R e)) (G.R (G.R d)) y := G.gpq (G.c f1662) (G.d f13129) (G.c f13197) f1719 (G.c f91)
        have f13283 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm f1833 (G.c f13197) (G.d f13129) f1797 (G.c f91)
        have f13302 : G.Pos (G.R (G.R f)) (G.R (G.R d)) y := G.gpq (G.c f1663) (G.d f13132) (G.c f13198) f1743 (G.c f93)
        have f13319 : G.Pos (G.R (G.R a)) (G.R (G.R y)) u := G.gpp f9815 (G.d f13135) (G.d f1852) (G.d f976) (G.c f13201)
        have f13329 : G.Pos u (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f13319) f13137 (G.d f1280) (G.d f1859) f13135
        have f13332 : G.Pos u (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f13319) f13143 (G.d f1283) (G.d f1859) f13135
        have f13333 : G.Pos u (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f13319) f13147 (G.d f1476) (G.d f1859) f13135
        have f13340 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f13329) f13217 (G.d f1855) f1822 (G.d f13137)
        have f13341 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f13329) f13218 (G.d f1855) f1825 (G.d f13137)
        have f13364 : G.Pos (G.R (G.R w)) (G.R (G.R d)) y := G.gpq (G.c f1661) (G.d f13143) (G.c f13265) (G.c f1642) (G.c f1166)
        have f13368 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f13332) f13263 (G.d f1864) f1824 (G.d f13143)
        have f13369 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f13332) f13264 (G.d f1864) f1826 (G.d f13143)
        have f13381 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1870) (G.d f1823) (G.c f13333) f13283 (G.d f13147)
        have f13386 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f916) f13151 f1313 (G.d f9824) f932
        have f13392 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp f13386 f1464 f13151 f1315 f1313
        have f13394 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f13386 f1547 f13151 f1241 f1313
        have f13525 : G.Pos a y (G.R (G.R d)) := G.gpp h9813 (G.d f1662) (G.d f13197) f1360 f1483
        have f13526 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f9815) (G.d f13197) (G.d f1474) (G.d f1853) (G.d f13201)
        have f13527 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm f13526 (G.d f13265) (G.c f1800) (G.d f1853) (G.d f13197)
        have f13528 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm f13526 (G.d f13198) (G.d f1797) (G.d f1853) (G.d f13197)
        have f13529 : G.Pos (G.R (G.R e)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f13526) f13282 (G.d f1870) (G.c f1662) (G.c f13197)
        have f13530 : G.Pos (G.R (G.R f)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f13528) f13302 (G.d f1873) (G.c f1663) (G.c f13198)
        have f13534 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f9815) f13525 (G.d f1357) (G.d f1853) (G.d f13201)
        have f13536 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f13527) f13364 (G.d f1864) (G.c f1661) (G.c f13265)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), f13534, (G.d f1797), (G.c f1800), (G.c f1454), f13526, (G.c f1812), (G.c f1499), f13528, (G.c f1315), f13527, (G.d f13386), (G.c f1796), (G.c f1799), (G.c f1782), (G.d f13529), (G.c f1811), (G.c f1802), (G.d f13530), (G.c f1561), (G.d f13536), (G.d f13394), (G.c f1844), (G.c f1832), f13381, (G.c f1562), (G.d f13368), (G.d f13340), (G.c f1563), (G.d f13369), (G.d f13341), (G.d f13392)⟩
    have f9848 : G.Pos b (G.R (G.R d)) y := G.gpq (G.c f1618) (G.d g9816) g9846 (G.d f1659) (G.c cu.c1)
    have f9849 : G.Pos u y v := G.gpq (G.d f9818) ruv.u0 (G.d luv.u0) (G.c g9846) (G.d cu.c1)
    have f9850 : G.Pos u y w := G.gpq (G.d f9818) ruw.u0 (G.d luw.u0) (G.c g9846) (G.d cu.c1)
    have f9851 : G.Pos u (G.R (G.R d)) y := G.gpp (G.c ldu.u2) (G.c g9846) (G.d f1618) (G.d f9818) (G.d cu.c1)
    have f9861 : G.Pos (G.R (G.R d)) y v := G.gpp (G.c f9848) (G.d ldv.v2) (G.c f9838) f1764 (G.c f241)
    have f9862 : G.Pos (G.R (G.R d)) y w := G.gpp (G.c f9848) (G.d ldw.v2) (G.c f9838) f1814 (G.c f241)
    have g9882 : G.Pos b v y := by
      rcases G.gp mb mv my (Dis.n00 disbv) (Dis.n00 disby) (Dis.n00 disvy) with h | h
      · exact h
      · exfalso
        have f12654 : G.Pos (G.R b) (G.R y) (G.R v) := G.rotP rfl rfl rfl h
        have f12655 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h (G.d f70) (G.d g9816) (G.c cv.c1)
        have f12656 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1121) h f1275 (G.d g9816) (G.c cv.c1)
        have f12658 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f928) h cv.c3 (G.d g9816) (G.c cv.c1)
        have f12665 : G.Pos b y (G.R (G.R w)) := G.gpn f96 h (G.c rvw.u2) (G.d g9816) (G.c cv.c1)
        have f12670 : G.Pos b y (G.R (G.R e)) := G.gpn f91 h (G.c rve.u2) (G.d g9816) (G.c cv.c1)
        have f12673 : G.Pos b y (G.R (G.R f)) := G.gpn f93 h (G.c rvf.u2) (G.d g9816) (G.c cv.c1)
        have f12676 : G.Pos v y (G.R (G.R a)) := G.gpm (G.d f1275) (G.d f9819) (G.d h) (G.c f1090) (G.d cv.c1)
        have f12678 : G.Pos v y (G.R (G.R b)) := G.gpm (G.d cv.c3) (G.d f9819) (G.d h) (G.c f943) (G.d cv.c1)
        have f12684 : G.Pos v y (G.R (G.R w)) := G.gpm rvw.u2 (G.d f9819) (G.d h) f1170 (G.d cv.c1)
        have f12688 : G.Pos v y (G.R (G.R e)) := G.gpm rve.u2 (G.d f9819) (G.d h) f1093 (G.d cv.c1)
        have f12692 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl f12654
        have f12739 : G.Pos y (G.R (G.R e)) a := G.gpq (G.d f9841) (G.c g9816) (G.c h9813) (G.c f12670) (G.c f12655)
        have f12740 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f9844) (G.c g9816) (G.c h9813) (G.c f12673) (G.c f12655)
        have f12744 : G.Pos y (G.R (G.R e)) (G.R (G.R d)) := G.gpq (G.d f9841) (G.d f9848) (G.d f9838) (G.c f12670) (G.c f12655)
        have f12745 : G.Pos y (G.R (G.R f)) (G.R (G.R d)) := G.gpq (G.d f9844) (G.d f9848) (G.d f9838) (G.c f12673) (G.c f12655)
        have f12747 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g9816) ta.t0 (G.c f12656) tb.t0
        have f12764 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1827 (G.d f12658) (G.d f12678) f1463 (G.c cv.c3)
        have f12765 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f1830 (G.d f12658) (G.d f12678) f1500 (G.c cv.c3)
        have f12807 : G.Pos (G.R (G.R w)) (G.R (G.R e)) y := G.gpq f1829 (G.d f12665) (G.d f12684) (G.d f1786) (G.d rvw.u2)
        have f12808 : G.Pos (G.R (G.R w)) (G.R (G.R f)) y := G.gpq f1831 (G.d f12665) (G.d f12684) (G.d f1805) (G.d rvw.u2)
        have f12809 : G.Pos y (G.R (G.R w)) a := G.gpq tw.t2 (G.c g9816) ta.t0 (G.c f12665) tb.t0
        have f12811 : G.Pos y (G.R (G.R w)) (G.R (G.R d)) := G.gpq tw.t2 (G.d f9848) td.t2 (G.c f12665) tb.t0
        have f12835 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm f1833 (G.c f12739) (G.d f12670) f1797 (G.c f91)
        have f12878 : G.Pos (G.R (G.R a)) (G.R (G.R y)) v := G.gpp f9815 (G.d f12676) (G.d f1852) (G.d f1090) (G.c f12747)
        have f12886 : G.Pos v (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f12878) f12678 (G.d f1290) (G.d f1862) f12676
        have f12889 : G.Pos v (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f12878) f12684 (G.d f1293) (G.d f1862) f12676
        have f12890 : G.Pos v (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f12878) f12688 (G.d f1478) (G.d f1862) f12676
        have f12896 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f12886) f12764 (G.d f1855) f1827 (G.d f12678)
        have f12897 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f12886) f12765 (G.d f1855) f1830 (G.d f12678)
        have f12919 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f12889) f12807 (G.d f1864) f1829 (G.d f12684)
        have f12920 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f12889) f12808 (G.d f1864) f1831 (G.d f12684)
        have f12927 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1870) (G.d f1828) (G.c f12890) f12835 (G.d f12688)
        have f12930 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f916) f12692 f1314 (G.d f9824) f934
        have f12936 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp f12930 f1466 f12692 f1315 f1314
        have f12938 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f12930 f1556 f12692 f1241 f1314
        have f13074 : G.Pos a y (G.R (G.R d)) := G.gpp h9813 (G.d f1662) (G.d f12739) f1360 f1483
        have f13075 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f9815) (G.d f12739) (G.d f1474) (G.d f1853) (G.d f12747)
        have f13076 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm f13075 (G.d f12809) (G.c f1800) (G.d f1853) (G.d f12739)
        have f13077 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm f13075 (G.d f12740) (G.d f1797) (G.d f1853) (G.d f12739)
        have f13079 : G.Pos (G.R (G.R e)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f13075) (G.c f12744) (G.d f1870) (G.c f1662) (G.c f12739)
        have f13081 : G.Pos (G.R (G.R f)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f13077) (G.c f12745) (G.d f1873) (G.c f1663) (G.c f12740)
        have f13083 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f13079) (G.d f12811) (G.c f1799) (G.d f1867) (G.d f12744)
        have f13086 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f9815) f13074 (G.d f1357) (G.d f1853) (G.d f12747)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), f13086, (G.d f1797), (G.c f1800), (G.c f1454), f13075, (G.c f1812), (G.c f1499), f13077, (G.c f1315), f13076, (G.d f12930), (G.c f1796), (G.c f1799), (G.c f1782), (G.d f13079), (G.c f1811), (G.c f1802), (G.d f13081), (G.c f1561), f13083, (G.d f12938), (G.c f1844), (G.c f1832), f12927, (G.c f1562), (G.d f12919), (G.d f12896), (G.c f1563), (G.d f12920), (G.d f12897), (G.d f12936)⟩
    have f9884 : G.Pos v y w := G.gpq (G.d f9819) rvw.u0 (G.d lvw.u0) (G.c g9882) (G.d cv.c1)
    have g9894 : G.Pos b w y := by
      rcases G.gp mb mw my (Dis.n00 disbw) (Dis.n00 disby) (Dis.n00 diswy) with h | h
      · exact h
      · exfalso
        have f12208 : G.Pos (G.R b) (G.R y) (G.R w) := G.rotP rfl rfl rfl h
        have f12209 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h f83 (G.d g9816) (G.c cw.c1)
        have f12210 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1121) h f1276 (G.d g9816) (G.c cw.c1)
        have f12212 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f928) h cw.c3 (G.d g9816) (G.c cw.c1)
        have f12227 : G.Pos w y (G.R (G.R a)) := G.gpm (G.d f1276) (G.d f9820) (G.d h) (G.c f1122) (G.d cw.c1)
        have f12229 : G.Pos w y (G.R (G.R b)) := G.gpm (G.d cw.c3) (G.d f9820) (G.d h) (G.c f944) (G.d cw.c1)
        have f12243 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl f12208
        have f12279 : G.Pos (G.R a) u y := G.gpq (G.d cu.c2) (G.d f12209) (G.d h9813) f69 (G.d hab.t1)
        have f12290 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g9816) ta.t0 (G.c f12210) tb.t0
        have f12293 : G.Pos y (G.R (G.R a)) (G.R (G.R d)) := G.gpq ta.t2 (G.d f9848) td.t2 (G.c f12210) tb.t0
        have f12304 : G.Pos y (G.R (G.R b)) a := G.gpq tb.t2 (G.c g9816) ta.t0 (G.c f12212) tb.t0
        have f12305 : G.Pos y (G.R (G.R b)) u := G.gpq tb.t2 (G.d g9846) tu.t0 (G.c f12212) tb.t0
        have f12392 : G.Pos (G.R (G.R a)) (G.R (G.R y)) w := G.gpp f9815 (G.d f12227) (G.d f1852) (G.d f1122) (G.c f12290)
        have f12398 : G.Pos (G.R (G.R a)) (G.R (G.R e)) y := G.gpq f9835 (G.d f12227) (G.d f1852) f1479 f12392
        have f12405 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1454 (G.d f12229) (G.c f12304) f1846 (G.d f944)
        have f12442 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f916) f12243 f1315 (G.d f9824) (G.c f1231)
        have f12450 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f12442 f1561 f12243 f1241 f1315
        have f12452 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f12442 f1562 f12243 f1454 f1315
        have f12454 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp f12442 f1563 f12243 f1499 f1315
        have f12458 : G.Pos (G.R (G.R w)) (G.R (G.R y)) a := G.gpm (G.d f1315) (G.d f9833) (G.d f12243) (G.c f1237) (G.d f1231)
        have f12466 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f12243) (G.c f1661) (G.d f1561) f12458 (G.d f1315)
        have f12468 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpq (G.d f12243) f1800 (G.d f1562) f12458 (G.d f1315)
        have f12470 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpq (G.d f12243) f1812 (G.d f1563) f12458 (G.d f1315)
        have f12578 : G.Pos u y (G.R (G.R e)) := G.gpp (G.c f12279) (G.c f1822) (G.d f12305) f1059 f979
        have f12579 : G.Pos u y (G.R (G.R f)) := G.gpp (G.c f12279) (G.c f1825) (G.d f12305) f1169 f979
        have f12580 : G.Pos y (G.R (G.R e)) a := G.gpq (G.d f9841) (G.c f9818) (G.c h9813) (G.c f12578) (G.d f12279)
        have f12581 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f9844) (G.c f9818) (G.c h9813) (G.c f12579) (G.d f12279)
        have f12582 : G.Pos y (G.R (G.R e)) (G.R (G.R d)) := G.gpq (G.d f9841) (G.d f9851) (G.d f9838) (G.c f12578) (G.d f12279)
        have f12583 : G.Pos y (G.R (G.R f)) (G.R (G.R d)) := G.gpq (G.d f9844) (G.d f9851) (G.d f9838) (G.c f12579) (G.d f12279)
        have f12586 : G.Pos a y (G.R (G.R d)) := G.gpp (G.d f12290) (G.c f1241) (G.d f12304) (G.d f1357) (G.d f916)
        have f12589 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f9815) f12586 (G.d f1357) (G.d f1853) (G.d f12290)
        have f12590 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f9815) (G.d f12580) (G.d f1474) (G.d f1853) (G.d f12290)
        have f12591 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f9815) (G.d f12581) (G.d f1503) (G.d f1853) (G.d f12290)
        have f12604 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f9834) (G.d f12582) (G.d f1649) (G.d f1867) (G.d f12293)
        have f12605 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f9834) (G.d f12583) (G.d f1650) (G.d f1867) (G.d f12293)
        have f12631 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpp (G.c f12398) (G.c f1832) (G.c f12405) f1798 (G.c f1772)
        have f12632 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f9835) f12631 f1798 (G.d f1870) (G.c f12398)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), f12589, (G.d f1797), (G.c f1800), (G.c f1454), f12590, (G.c f1812), (G.c f1499), f12591, (G.c f1315), (G.d f12458), (G.d f12442), (G.c f1796), (G.c f1799), (G.c f1782), f12604, (G.c f1811), (G.c f1802), f12605, (G.c f1561), (G.d f12466), (G.d f12450), (G.c f1844), (G.c f1832), f12632, (G.c f1562), (G.d f12468), (G.d f12452), (G.c f1563), (G.d f12470), (G.d f12454), (G.d f12243)⟩
    have g9927 : G.Pos b (G.R y) w := by
      rcases G.gp mb mw (G.memR my) (Dis.n00 disbw) (Dis.n01 disby) (Dis.n01 diswy) with h | h
      · exfalso
        have f11748 : G.Pos b a (G.R y) := G.gpq (G.c cw.c1) (G.d tb.t0) h (G.d g9816) g9894
        have f11749 : G.Pos b u (G.R y) := G.gpq (G.c ruw.u0) (G.d tb.t0) h g9846 g9894
        have f11750 : G.Pos b v (G.R y) := G.gpq (G.c rvw.u0) (G.d tb.t0) h g9882 g9894
        have f11755 : G.Pos w a (G.R y) := G.gpp (G.d f9820) (G.c h) (G.d cw.c1) (G.d tw.t0) (G.c g9894)
        have f11756 : G.Pos w u (G.R y) := G.gpp (G.d f9850) (G.c h) (G.d ruw.u0) (G.d tw.t0) (G.c g9894)
        have f11757 : G.Pos w v (G.R y) := G.gpp (G.d f9884) (G.c h) (G.d rvw.u0) (G.d tw.t0) (G.c g9894)
        have f11776 : G.Pos a (G.R y) u := G.gpq (G.d ta.t0) cu.c1 f9818 (G.c f11748) g9816
        have f11777 : G.Pos a (G.R y) v := G.gpq (G.d ta.t0) cv.c1 f9819 (G.c f11748) g9816
        have f11787 : G.Pos u (G.R y) v := G.gpq (G.d f11776) ruv.u0 (G.d luv.u0) (G.c f11749) (G.d cu.c1)
        exact G.no7 ma my (G.memR my) mb mw mv mu
          ⟨(G.d ta.t0), g9816, f9820, f9819, f9818, (G.c f11748), (G.c f11755), f11777, f11776, cw.c1, cv.c1, cu.c1, lvw.u0, luw.u0, luv.u0, tb.t0, tw.t0, tv.t0, tu.t0, (G.d g9894), (G.d g9882), (G.d g9846), (G.c f9884), (G.c f9850), (G.c f9849), (G.d h), (G.d f11750), (G.d f11749), (G.d f11757), (G.d f11756), (G.c f11787), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c buvw.u0)⟩
      · exact h
    have f9928 : G.Pos (G.R b) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl g9927
    have f9929 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f9928
    have g9930 : G.Pos b (G.R y) (G.R w) := by
      rcases G.gp mb (G.memR mw) (G.memR my) (Dis.n01 disbw) (Dis.n01 disby) (Dis.n11 diswy) with h | h
      · exfalso
        have f11319 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f11349 : G.Pos (G.R (G.R b)) w y := G.rotP rfl (G.cube w).symm (G.cube y).symm f11319
        have f11363 : G.Pos (G.R (G.R w)) (G.R (G.R y)) a := G.gpn (G.c f1237) (G.c f11319) (G.c f1311) (G.d f9833) (G.d f603)
        have f11365 : G.Pos (G.R (G.R w)) (G.R (G.R y)) u := G.gpp f11363 (G.d f1150) (G.c f11319) (G.c f1166) (G.c f1311)
        have f11369 : G.Pos (G.R (G.R w)) (G.R (G.R y)) w := G.gpp f11363 (G.d f1303) (G.c f11319) f1757 (G.c f1311)
        have f11372 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f11363 (G.c f1533) (G.c f11319) (G.c f1661) (G.c f1311)
        have f11581 : G.Pos w y (G.R (G.R w)) := G.gpn (G.d f1757) (G.c f11349) (G.c f1344) (G.d f9820) (G.c f944)
        have f11646 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1357) (G.d f11363) (G.d f9815) (G.d f1661) (G.d f1237)
        have f11655 : G.Pos (G.R (G.R w)) u y := G.gpq f11365 (G.d f11581) (G.d f1864) (G.d f1234) f11369
        have f11656 : G.Pos (G.R (G.R w)) (G.R (G.R d)) y := G.gpq f11372 f11655 (G.d f1864) (G.c f1642) f11365
        have f11667 : G.Pos (G.R (G.R d)) a y := G.gpm (G.d f1867) f1661 (G.c f11646) (G.c f11656) (G.d f11372)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g9816, f9820, f9819, f9818, (G.c f11667), cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g9894), (G.d g9882), (G.d g9846), (G.d f9848), (G.c f9884), (G.c f9850), (G.c f9862), (G.c f9849), (G.c f9861), (G.d f9851), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩
      · exact h
    have f9931 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl g9930
    have f9932 : G.Pos b (G.R y) (G.R (G.R a)) := G.gpp g9930 f1276 g9927 f160 f959
    have f9937 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpp g9930 cw.c3 g9927 f958 f959
    have f9938 : G.Pos b (G.R y) (G.R (G.R w)) := G.gpp g9930 (G.c f1321) f9937 (G.d f683) f958
    have f9943 : G.Pos (G.R (G.R b)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f9931
    have f9944 : G.Pos (G.R b) (G.R (G.R y)) a := G.gpp f9931 f168 f9928 f1311 (G.c f726)
    have f9950 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R b)) := G.gpp f9931 f858 f9928 (G.c f1240) (G.c f726)
    have f9955 : G.Pos (G.R (G.R b)) y (G.R a) := G.gpp f9943 f1318 f9929 (G.c f1053) f1344
    have f9959 : G.Pos (G.R (G.R b)) y b := G.gpp f9943 f1321 f9929 (G.c cw.c3) f1344
    have f9961 : G.Pos (G.R (G.R b)) y (G.R b) := G.gpp f9943 f1240 f9929 (G.c f936) f1344
    have g9990 : G.Pos b (G.R y) d := by
      rcases G.gp mb md (G.memR my) (Dis.n00 disbd) (Dis.n01 disby) (Dis.n01 disdy) with h | h
      · exfalso
        have f11071 : G.Pos (G.R b) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f11095 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm f11071
        have f11186 : G.Pos (G.R (G.R d)) a y := G.gpn (G.c f11095) (G.d f1360) (G.c f9838) (G.d f1241) f1517
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g9816, f9820, f9819, f9818, (G.c f11186), cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g9894), (G.d g9882), (G.d g9846), (G.d f9848), (G.c f9884), (G.c f9850), (G.c f9862), (G.c f9849), (G.c f9861), (G.d f9851), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩
      · exact h
    have f9991 : G.Pos (G.R b) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl g9990
    have f9997 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f9991
    have f9998 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R u)) := G.gpp f9991 (G.c f1117) f9944 f248 (G.c f1119)
    have f10002 : G.Pos (G.R b) (G.R d) y := G.gpq f9991 (G.d f9961) (G.d f1857) f157 f9950
    have f10009 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f9997 (G.d f1734) f9955 f1782 (G.d f1517)
    have f10010 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f9997 (G.d f1754) f9955 f1802 (G.d f1517)
    have f10011 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R y) := G.gpq f9997 (G.d f9937) (G.d tb.t2) f1310 f9959
    have f10012 : G.Pos (G.R b) (G.R (G.R u)) y := G.gpq f9998 (G.d f9961) (G.d f1857) f929 f9950
    have f10018 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R y) := G.gpq f10009 (G.d f9937) (G.d tb.t2) f1463 f9959
    have g10056 : G.Pos b (G.R y) (G.R (G.R d)) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR my) (Dis.n02 disbd) (Dis.n01 disby) (Dis.n21 disdy) with h | h
      · exfalso
        have f10730 : G.Pos (G.R b) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl h
        have f10731 : G.Pos b a (G.R y) := G.gpm h (G.c f1121) (G.d f1659) f9932 (G.d f1378)
        have f10734 : G.Pos (G.R (G.R d)) a (G.R y) := G.gpn (G.c f10011) f1659 (G.c h) (G.d f1241) (G.c f1310)
        have f10753 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R w)) := G.gpp (G.c h) (G.c f1561) (G.c f10011) (G.d f1515) (G.c f1310)
        have f10754 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpp (G.c h) (G.c f1782) (G.c f10011) (G.c f1719) (G.c f1310)
        have f10755 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpp (G.c h) (G.c f1802) (G.c f10011) (G.c f1743) (G.c f1310)
        have f10756 : G.Pos (G.R (G.R b)) (G.R d) y := G.rotP rfl rfl (G.cube y).symm f10730
        have f10785 : G.Pos a (G.R y) (G.R (G.R a)) := G.gpp (G.c f10731) (G.d f1357) (G.c f10734) f1121 (G.c f1659)
        have f10798 : G.Pos a (G.R y) (G.R d) := G.gpp (G.c f10731) f1372 (G.c f10734) f1123 (G.c f1659)
        have f10799 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpp (G.c f9937) (G.c ta.t0) (G.c tb.t2) (G.d f10731) (G.c tb.t0)
        have f10802 : G.Pos (G.R y) (G.R (G.R w)) a := G.gpp (G.c f9938) (G.c ta.t0) (G.c tw.t2) (G.d f10731) (G.c tb.t0)
        have f10826 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f10734) (G.c f1454) (G.d f10799) (G.d f1662) (G.c f1241)
        have f10827 : G.Pos a (G.R y) (G.R (G.R f)) := G.gpp (G.c f10734) (G.c f1499) (G.d f10799) (G.d f1663) (G.c f1241)
        have f10867 : G.Pos (G.R (G.R w)) (G.R (G.R e)) (G.R y) := G.gpq f1799 (G.d f9938) (G.d f10753) (G.d f1786) (G.c f1515)
        have f10868 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R y) := G.gpq f1811 (G.d f9938) (G.d f10753) (G.d f1805) (G.c f1515)
        have f10869 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpn (G.d f1796) (G.c f10018) (G.c f1832) (G.d f10754) (G.d f1782)
        have f10870 : G.Pos (G.R (G.R b)) y a := G.gpn f1312 f9955 (G.d f975) f10756 (G.c f460)
        have f10873 : G.Pos (G.R d) y a := G.gpp (G.c f10756) (G.d f1119) (G.c f10002) (G.d f1312) (G.c f157)
        have f10983 : G.Pos a (G.R (G.R a)) y := G.gpm (G.d f10873) f10785 (G.c f924) (G.d ta.t0) f10798
        have f10984 : G.Pos a (G.R (G.R d)) y := G.gpm f10983 (G.c f10734) (G.d f1357) (G.d ta.t0) f10785
        have f10985 : G.Pos a (G.R (G.R e)) y := G.gpm f10983 f10826 (G.d f1474) (G.d ta.t0) f10785
        have f10986 : G.Pos a (G.R (G.R f)) y := G.gpm f10983 f10827 (G.d f1503) (G.d ta.t0) f10785
        have f11000 : G.Pos a (G.R (G.R w)) y := G.gpm (G.d f10873) (G.d f10802) f1368 (G.d ta.t0) f10798
        have f11026 : G.Pos (G.R (G.R w)) y (G.R (G.R d)) := G.gpp (G.c f11000) (G.d f10753) (G.d tw.t2) (G.c f1661) (G.c f10802)
        have f11027 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp (G.c f11000) f10867 (G.d tw.t2) f1800 (G.c f10802)
        have f11028 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f11000) f10868 (G.d tw.t2) f1812 (G.c f10802)
        have f11044 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.c f10985) (G.d f10754) (G.d te.t2) (G.c f1662) (G.d f10826)
        have f11045 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) f1797 (G.c f10985) f10869 (G.d f10826)
        have f11048 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp (G.c f10986) (G.d f10755) (G.d tf.t2) (G.c f1663) (G.d f10827)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
          ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), f10984, (G.d f1797), (G.c f1800), (G.c f1454), f10985, (G.c f1812), (G.c f1499), f10986, (G.c f1315), f11000, (G.d f10870), (G.c f1796), (G.c f1799), (G.c f1782), (G.d f11044), (G.c f1811), (G.c f1802), (G.d f11048), (G.c f1561), (G.d f11026), (G.d f9997), (G.c f1844), (G.c f1832), f11045, (G.c f1562), (G.d f11027), (G.d f10009), (G.c f1563), (G.d f11028), (G.d f10010), (G.d f9929)⟩
      · exact h
    have f10058 : G.Pos b (G.R y) u := G.gpp f9932 (G.c f1618) g10056 f1274 (G.d f1378)
    have f10060 : G.Pos b (G.R y) (G.R (G.R e)) := G.gpp f9932 (G.d f1719) g10056 (G.d f1477) (G.d f1378)
    have g10071 : G.Pos u (G.R y) (G.R u) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exfalso
        have f10563 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f10584 : G.Pos (G.R (G.R u)) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm f10563
        have f10593 : G.Pos (G.R (G.R u)) (G.R (G.R y)) a := G.gpn (G.c f1049) (G.c f10563) (G.d f1092) (G.d f9831) (G.d f866)
        have f10662 : G.Pos (G.R (G.R u)) a y := G.gpp (G.d f984) (G.c f10012) (G.d f1117) f10584 (G.d f1083)
        have f10694 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1357) (G.d f10593) (G.d f9815) (G.c f1505) (G.d f1049)
        have f10699 : G.Pos a y (G.R (G.R d)) := G.gpn f10694 (G.c f10662) (G.c f1505) (G.d f1853) (G.d f10593)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g9816, f9820, f9819, f9818, f10699, cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g9894), (G.d g9882), (G.d g9846), (G.d f9848), (G.c f9884), (G.c f9850), (G.c f9862), (G.c f9849), (G.c f9861), (G.d f9851), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩
      · exact h
    have f10072 : G.Pos (G.R u) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl g10071
    have f10080 : G.Pos u (G.R y) (G.R (G.R u)) := G.gpq (G.d f10058) (G.d f622) f1638 g10071 (G.d f131)
    have f10082 : G.Pos u (G.R y) (G.R (G.R w)) := G.gpq (G.d f10058) f1152 ruw.u2 g10071 (G.d f131)
    have f10083 : G.Pos u (G.R y) (G.R (G.R e)) := G.gpq (G.d f10058) f1060 rue.u2 g10071 (G.d f131)
    have f10091 : G.Pos (G.R (G.R u)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f10072
    have f10122 : G.Pos u (G.R (G.R w)) y := G.gpm (G.d f10091) f10082 (G.d f1589) (G.d tu.t0) f10080
    have f10123 : G.Pos u (G.R (G.R e)) y := G.gpm (G.d f10091) f10083 (G.d f1590) (G.d tu.t0) f10080
    have f10140 : G.Pos (G.R (G.R w)) (G.R (G.R e)) (G.R y) := G.gpq f1824 (G.d f9938) (G.d f10082) (G.d f1786) (G.d ruw.u2)
    have f10141 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R y) := G.gpq f1826 (G.d f9938) (G.d f10082) (G.d f1805) (G.d ruw.u2)
    have f10144 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp (G.c f10122) f10140 (G.d tw.t2) f1824 (G.d f10082)
    have f10145 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f10122) f10141 (G.d tw.t2) f1826 (G.d f10082)
    have f10147 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpm f1833 (G.d f10083) (G.d f10060) (G.d f1823) (G.d rue.u2)
    have f10149 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) (G.d f1823) (G.c f10123) f10147 (G.d f10083)
    have g10242 : G.Pos u (G.R y) d := by
      rcases G.gp mu md (G.memR my) (Dis.n00 disud) (Dis.n01 disuy) (Dis.n01 disdy) with h | h
      · exfalso
        have f10471 : G.Pos (G.R u) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f10482 : G.Pos (G.R (G.R u)) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm f10471
        have f10517 : G.Pos (G.R (G.R d)) a y := G.gpn (G.c f10482) (G.d f1360) (G.c f9838) (G.d f1505) f1518
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g9816, f9820, f9819, f9818, (G.c f10517), cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g9894), (G.d g9882), (G.d g9846), (G.d f9848), (G.c f9884), (G.c f9850), (G.c f9862), (G.c f9849), (G.c f9861), (G.d f9851), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩
      · exact h
    have f10243 : G.Pos (G.R u) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl g10242
    have f10249 : G.Pos (G.R (G.R u)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f10243
    have f10261 : G.Pos (G.R (G.R d)) (G.R (G.R w)) y := G.gpm (G.d f10249) f1528 (G.d f1610) (G.c f9838) f1518
    have f10262 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpm (G.d f10249) (G.c f1718) (G.d f1613) (G.c f9838) f1518
    have f10263 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f10249) (G.c f1742) (G.d f1614) (G.c f9838) f1518
    have g10392 : G.Pos a (G.R (G.R b)) y := by
      rcases G.gp ma (G.memR (G.memR mb)) my (Dis.n02 disab) (Dis.n00 disay) (Dis.n20 disby) with h | h
      · exact h
      · exfalso
        have f10434 : G.Pos a y (G.R (G.R d)) := G.gpp h9813 (G.c f1241) h f1360 f975
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g9816, f9820, f9819, f9818, f10434, cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g9894), (G.d g9882), (G.d g9846), (G.d f9848), (G.c f9884), (G.c f9850), (G.c f9862), (G.c f9849), (G.c f9861), (G.d f9851), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩
    have g10395 : G.Pos a (G.R (G.R u)) y := by
      rcases G.gp ma (G.memR (G.memR mu)) my (Dis.n02 disau) (Dis.n00 disay) (Dis.n20 disuy) with h | h
      · exact h
      · exfalso
        have f10420 : G.Pos a y (G.R (G.R d)) := G.gpp h9813 (G.c f1505) h f1360 f1089
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g9816, f9820, f9819, f9818, f10420, cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g9894), (G.d g9882), (G.d g9846), (G.d f9848), (G.c f9884), (G.c f9850), (G.c f9862), (G.c f9849), (G.c f9861), (G.d f9851), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩
    have f10398 : G.Pos a (G.R (G.R w)) y := G.gpm g10395 f1359 (G.d f1573) h9813 f1089
    have f10399 : G.Pos a (G.R (G.R e)) y := G.gpm g10395 f1483 (G.d f1574) h9813 f1089
    have f10400 : G.Pos a (G.R (G.R f)) y := G.gpm g10395 f1484 (G.d f1575) h9813 f1089
    rcases G.gp ma (G.memR (G.memR md)) my (Dis.n02 disad) (Dis.n00 disay) (Dis.n20 disdy) with h | h
    · exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
        ⟨(G.d f1662), (G.d f1663), (G.d f1661), (G.c f1241), h, (G.d f1797), (G.c f1800), (G.c f1454), f10399, (G.c f1812), (G.c f1499), f10400, (G.c f1315), f10398, g10392, (G.c f1796), (G.c f1799), (G.c f1782), f10262, (G.c f1811), (G.c f1802), f10263, (G.c f1561), f10261, (G.d f9997), (G.c f1844), (G.c f1832), f10149, (G.c f1562), (G.d f10144), (G.d f10009), (G.c f1563), (G.d f10145), (G.d f10010), (G.d f9929)⟩
    · exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
        ⟨g9816, f9820, f9819, f9818, h, cw.c1, cv.c1, cu.c1, (G.c f1659), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g9894), (G.d g9882), (G.d g9846), (G.d f9848), (G.c f9884), (G.c f9850), (G.c f9862), (G.c f9849), (G.c f9861), (G.d f9851), (G.c rvw.u0), (G.c ruw.u0), (G.c f1814), (G.c ruv.u0), (G.c f1764), (G.c f1618), (G.c buvw.u0), (G.c f1781), (G.c f1756), (G.c f1702)⟩

end ErdosSzekeres.CapOrbit
