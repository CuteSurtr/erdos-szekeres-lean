import CapTreeBase

/-!
# Case trees (generated)

The tree was found by a search program; every step below is an explicit term checked by the kernel.
-/

set_option maxRecDepth 4000

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Two hull orbits, three orbits in each cap in hull order DDCDCC, and an orbit containing all eight force a convex heptagon. Case tree with 42 leaves. -/
theorem par33_DDCDCC (G : HullGeo Pt) {a b u v w d e f y : Pt}
    (ma : G.mem a) (mb : G.mem b) (mu : G.mem u) (mv : G.mem v) (mw : G.mem w) (md : G.mem d) (me : G.mem e) (mf : G.mem f) (my : G.mem y)
    (disab : Dis G.toGeo a b) (disau : Dis G.toGeo a u) (disad : Dis G.toGeo a d) (disae : Dis G.toGeo a e) (disaf : Dis G.toGeo a f) (disay : Dis G.toGeo a y) (disbu : Dis G.toGeo b u) (disbv : Dis G.toGeo b v) (disbw : Dis G.toGeo b w) (disbd : Dis G.toGeo b d) (disbe : Dis G.toGeo b e) (disbf : Dis G.toGeo b f) (disby : Dis G.toGeo b y) (disuv : Dis G.toGeo u v) (disud : Dis G.toGeo u d) (disuy : Dis G.toGeo u y) (disvw : Dis G.toGeo v w) (disvy : Dis G.toGeo v y) (diswy : Dis G.toGeo w y) (disde : Dis G.toGeo d e) (disdy : Dis G.toGeo d y) (disey : Dis G.toGeo e y) (disfy : Dis G.toGeo f y)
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
    (lde : Sup G.toGeo a e d)
    (rde : Sup G.toGeo b d e)
    (qde : Hx G.toGeo e d)
    (bdeu : Sup G.toGeo u d e)
    (bdef : Sup G.toGeo f d e)
    (bdev : Sup G.toGeo v d e)
    (bdew : Sup G.toGeo w d e)
    (ldu : Sup G.toGeo a u d)
    (rdu : Sup G.toGeo b d u)
    (qdu : Hx G.toGeo u d)
    (bduf : Sup G.toGeo f d u)
    (bduv : Sup G.toGeo v d u)
    (bduw : Sup G.toGeo w d u)
    (ldf : Sup G.toGeo a f d)
    (rdf : Sup G.toGeo b d f)
    (qdf : Hx G.toGeo f d)
    (bdfv : Sup G.toGeo v d f)
    (bdfw : Sup G.toGeo w d f)
    (ldv : Sup G.toGeo a v d)
    (rdv : Sup G.toGeo b d v)
    (qdv : Hx G.toGeo v d)
    (bdvw : Sup G.toGeo w d v)
    (ldw : Sup G.toGeo a w d)
    (rdw : Sup G.toGeo b d w)
    (qdw : Hx G.toGeo w d)
    (leu : Sup G.toGeo a u e)
    (reu : Sup G.toGeo b e u)
    (qeu : Hx G.toGeo u e)
    (beuf : Sup G.toGeo f e u)
    (beuv : Sup G.toGeo v e u)
    (beuw : Sup G.toGeo w e u)
    (lef : Sup G.toGeo a f e)
    (ref : Sup G.toGeo b e f)
    (qef : Hx G.toGeo f e)
    (befv : Sup G.toGeo v e f)
    (befw : Sup G.toGeo w e f)
    (lev : Sup G.toGeo a v e)
    (rev : Sup G.toGeo b e v)
    (qev : Hx G.toGeo v e)
    (lew : Sup G.toGeo a w e)
    (rew : Sup G.toGeo b e w)
    (qew : Hx G.toGeo w e)
    (luf : Sup G.toGeo a f u)
    (ruf : Sup G.toGeo u b f)
    (quf : Hx G.toGeo u f)
    (bufv : Sup G.toGeo u v f)
    (bufw : Sup G.toGeo u w f)
    (luv : Sup G.toGeo a v u)
    (ruv : Sup G.toGeo u b v)
    (quv : Hx G.toGeo u v)
    (buvw : Sup G.toGeo u w v)
    (luw : Sup G.toGeo a w u)
    (ruw : Sup G.toGeo u b w)
    (quw : Hx G.toGeo u w)
    (lfv : Sup G.toGeo a v f)
    (rfv : Sup G.toGeo b f v)
    (qfv : Hx G.toGeo v f)
    (bfvw : Sup G.toGeo w f v)
    (lfw : Sup G.toGeo a w f)
    (rfw : Sup G.toGeo b f w)
    (qfw : Hx G.toGeo w f)
    (lvw : Sup G.toGeo a w v)
    (rvw : Sup G.toGeo v b w)
    (qvw : Hx G.toGeo v w)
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
  have f4 : G.Pos a d G.O := G.gpq ldu.u0 (G.c na) f1 cd.d3 cu.c2
  have f5 : G.Pos a e G.O := G.gpq leu.u0 (G.c na) f1 ce.d3 cu.c2
  have f6 : G.Pos a f G.O := G.gpq lfv.u0 (G.c na) f2 cf.d3 cv.c2
  have f7 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f8 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f9 : G.Pos (G.R a) G.O f := G.gpp (G.d na) (G.c cf.d1) (G.d hab.o2) (G.d cf.d3) (G.d hab.t1)
  have f10 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c luf.v0) f9 (G.d cu.c2) (G.d cf.d3)
  have f11 : G.Pos G.O v (G.R a) := G.gpq (G.d f2) (G.c f7) na qdv.o1 (G.d f4)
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
  have f23 : G.Pos v (G.R a) (G.R v) := G.gpp luv.v1 (G.c nv) (G.c f11) quv.t2 (G.c quv.o2)
  have f24 : G.Pos v (G.R v) u := G.gpq quv.t2 (G.d quv.o1) (G.c quv.t1) (G.c nv) (G.c quv.o2)
  have f26 : G.Pos G.O (G.R w) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl nw
  have f31 : G.Pos (G.R w) G.O (G.R u) := G.gpp (G.d nw) (G.c bduw.v1) (G.d qdw.o2) (G.d quw.t2) (G.d qdw.t1)
  have f32 : G.Pos (G.R w) G.O (G.R v) := G.gpp (G.d nw) (G.c bdvw.v1) (G.d qdw.o2) (G.d qvw.t2) (G.d qdw.t1)
  have f33 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f34 : G.Pos d (G.R d) b := G.gpq qdu.t2 (G.c f15) (G.c rdu.u1) (G.c nd) (G.c qdu.o2)
  have f35 : G.Pos d (G.R d) v := G.gpp (G.c nd) (G.c rdv.u0) f34 (G.d qdv.o1) (G.c f15)
  have f36 : G.Pos d (G.R d) w := G.gpp (G.c nd) (G.c rdw.u0) f34 (G.d qdw.o1) (G.c f15)
  have f37 : G.Pos d (G.R d) e := G.gpp (G.c nd) (G.c rde.u0) f34 (G.d qde.o1) (G.c f15)
  have f38 : G.Pos d (G.R d) f := G.gpp (G.c nd) (G.c rdf.u0) f34 (G.d qdf.o1) (G.c f15)
  have f39 : G.Pos d (G.R d) u := G.gpq qdu.t2 (G.d qdu.o1) (G.c qdu.t1) (G.c nd) (G.c qdu.o2)
  have f40 : G.Pos G.O (G.R e) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl ne
  have f41 : G.Pos e (G.R e) a := G.gpq qde.t1 (G.c f5) (G.c lde.u0) (G.c ne) (G.c qde.o1)
  have f42 : G.Pos e (G.R a) (G.R e) := G.gpp lde.v0 (G.c ne) (G.d f8) qde.t1 (G.c qde.o1)
  have f43 : G.Pos e (G.R e) b := G.gpq qeu.t2 (G.c f16) (G.c reu.u1) (G.c ne) (G.c qeu.o2)
  have f47 : G.Pos e (G.R e) u := G.gpq qeu.t2 (G.d qeu.o1) (G.c qeu.t1) (G.c ne) (G.c qeu.o2)
  have f50 : G.Pos f (G.R a) (G.R f) := G.gpp luf.v1 (G.c nf) (G.d f9) quf.t2 (G.c quf.o2)
  have f51 : G.Pos f (G.R f) b := G.gpq qfv.t2 (G.c f17) (G.c rfv.u1) (G.c nf) (G.c qfv.o2)
  have f52 : G.Pos f (G.R f) w := G.gpp (G.c nf) (G.c rfw.u0) f51 (G.d qfw.o1) (G.c f17)
  have f54 : G.Pos f (G.R f) v := G.gpq qfv.t2 (G.d qfv.o1) (G.c qfv.t1) (G.c nf) (G.c qfv.o2)
  have f57 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f58 : G.Pos a b d := G.gpp cu.c1 f4 (G.c hab.o1) ldu.u0 f1
  have f59 : G.Pos a b e := G.gpp cu.c1 f5 (G.c hab.o1) leu.u0 f1
  have f60 : G.Pos a b f := G.gpp cv.c1 f6 (G.c hab.o1) lfv.u0 f2
  have f61 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f62 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f57) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f63 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f57) (G.c cd.d1) (G.c hab.t2) f7 (G.d hab.o2)
  have f64 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f57) (G.c ce.d1) (G.c hab.t2) f8 (G.d hab.o2)
  have f65 : G.Pos (G.R a) (G.R b) f := G.gpp (G.c f57) (G.c cf.d1) (G.c hab.t2) f9 (G.d hab.o2)
  have f66 : G.Pos (G.R a) u b := G.gpq f10 (G.c cf.d1) (G.d hab.o2) (G.c luf.v0) f9
  have f67 : G.Pos G.O d (G.R b) := G.gpq (G.d f15) f57 nb (G.c f7) hab.o2
  have f68 : G.Pos G.O e (G.R b) := G.gpq (G.d f16) f57 nb (G.c f8) hab.o2
  have f70 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f71 : G.Pos a u (G.R b) := G.gpq cu.c1 (G.d f62) (G.d f14) cu.c2 hab.t1
  have f72 : G.Pos a v (G.R b) := G.gpq cv.c1 (G.d f62) (G.d f14) cv.c2 hab.t1
  have f74 : G.Pos a d (G.R b) := G.gpq f58 (G.d f62) (G.d f14) cd.d3 hab.t1
  have f76 : G.Pos a f (G.R b) := G.gpq f60 (G.d f62) (G.d f14) cf.d3 hab.t1
  have f77 : G.Pos (G.R a) (G.R b) u := G.gpp f62 f66 (G.c hab.t2) (G.d cu.c2) (G.d hab.t1)
  have f78 : G.Pos b (G.R a) v := G.gpp cd.d1 (G.c cv.c1) (G.c hab.t1) rdv.u0 (G.c f58)
  have f79 : G.Pos b (G.R a) w := G.gpp cd.d1 (G.c cw.c1) (G.c hab.t1) rdw.u0 (G.c f58)
  have f80 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f81 : G.Pos (G.R a) (G.R b) v := G.gpp f62 (G.c f78) (G.c hab.t2) (G.d cv.c2) (G.d hab.t1)
  have f82 : G.Pos (G.R a) (G.R b) w := G.gpp f62 (G.c f79) (G.c hab.t2) (G.d cw.c2) (G.d hab.t1)
  have f83 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f70 (G.d hab.o2) (G.c hab.t2) (G.c f0) (G.c f57)
  have f84 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f61) (G.d hab.t2) (G.c f70) (G.d nb) (G.d f57)
  have f85 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f86 : G.Pos b (G.R v) a := G.gpq rdv.u1 (G.c cu.c1) (G.c f58) (G.c ruv.u1) rdu.u0
  have f87 : G.Pos b (G.R (G.R v)) a := G.gpq rdv.u2 (G.c cu.c1) (G.c f58) (G.c ruv.u2) rdu.u0
  have f88 : G.Pos b (G.R w) a := G.gpq rdw.u1 (G.c cu.c1) (G.c f58) (G.c ruw.u1) rdu.u0
  have f89 : G.Pos b (G.R (G.R w)) a := G.gpq rdw.u2 (G.c cu.c1) (G.c f58) (G.c ruw.u2) rdu.u0
  have f90 : G.Pos b (G.R f) a := G.gpq rdf.u1 (G.c cu.c1) (G.c f58) (G.c ruf.u1) rdu.u0
  have f91 : G.Pos b (G.R (G.R f)) a := G.gpq rdf.u2 (G.c cu.c1) (G.c f58) (G.c ruf.u2) rdu.u0
  have f92 : G.Pos u (G.R v) a := G.gpm (G.c ldu.u0) ruv.u1 (G.d bduv.v0) (G.d cu.c1) (G.d rdu.u0)
  have f93 : G.Pos u f (G.R v) := G.gpm ruv.u1 (G.d luf.u0) ruf.u0 f92 (G.d cu.c1)
  have f94 : G.Pos u (G.R w) a := G.gpm (G.c ldu.u0) ruw.u1 (G.d bduw.v0) (G.d cu.c1) (G.d rdu.u0)
  have f95 : G.Pos u f (G.R w) := G.gpm ruw.u1 (G.d luf.u0) ruf.u0 f94 (G.d cu.c1)
  have f96 : G.Pos u (G.R f) a := G.gpm (G.c ldu.u0) ruf.u1 (G.d bduf.v0) (G.d cu.c1) (G.d rdu.u0)
  have f97 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f98 : G.Pos u (G.R a) (G.R v) := G.gpp ldu.v0 f92 (G.c cu.c2) (G.d bduv.v0) (G.c ldu.u0)
  have f99 : G.Pos u (G.R a) (G.R w) := G.gpp ldu.v0 f94 (G.c cu.c2) (G.d bduw.v0) (G.c ldu.u0)
  have f100 : G.Pos u (G.R a) (G.R f) := G.gpp ldu.v0 f96 (G.c cu.c2) (G.d bduf.v0) (G.c ldu.u0)
  have f101 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f102 : G.Pos (G.R a) (G.R b) (G.R v) := G.rotP rfl rfl rfl cv.c1
  have f103 : G.Pos a v (G.R w) := G.gpq cv.c1 (G.d f94) (G.d f88) luv.u0 cu.c1
  have f104 : G.Pos b (G.R u) a := G.gpq rdu.u1 (G.c cv.c1) (G.c f58) ruv.v0 rdv.u0
  have f105 : G.Pos b (G.R v) v := G.gpp rvw.v0 (G.c cv.c1) f86 (G.c rvw.u0) (G.c cw.c1)
  have f106 : G.Pos v (G.R w) u := G.gpn (G.d ruv.u0) (G.c f103) (G.c luv.u0) rvw.u1 (G.d cv.c1)
  have f107 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f108 : G.Pos v (G.R a) (G.R w) := G.gpp ldv.v0 (G.c f103) (G.c cv.c2) (G.d bdvw.v0) (G.c ldv.u0)
  have f109 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f110 : G.Pos (G.R a) (G.R b) (G.R w) := G.rotP rfl rfl rfl cw.c1
  have f111 : G.Pos b (G.R u) u := G.gpp ruw.v0 (G.c cu.c1) f104 (G.c ruw.u0) (G.c cw.c1)
  have f112 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f113 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f114 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f115 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f0) (G.c cd.d1) f83 f7 (G.d hab.o2)
  have f116 : G.Pos b (G.R a) (G.R u) := G.gpp cd.d1 f104 (G.c hab.t1) rdu.u1 (G.c f58)
  have f117 : G.Pos b (G.R a) (G.R v) := G.gpp cd.d1 f86 (G.c hab.t1) rdv.u1 (G.c f58)
  have f118 : G.Pos b (G.R a) (G.R (G.R v)) := G.gpp cd.d1 f87 (G.c hab.t1) rdv.u2 (G.c f58)
  have f119 : G.Pos b (G.R a) (G.R w) := G.gpp cd.d1 f88 (G.c hab.t1) rdw.u1 (G.c f58)
  have f120 : G.Pos b (G.R a) (G.R (G.R w)) := G.gpp cd.d1 f89 (G.c hab.t1) rdw.u2 (G.c f58)
  have f122 : G.Pos b (G.R a) (G.R (G.R f)) := G.gpp cd.d1 f91 (G.c hab.t1) rdf.u2 (G.c f58)
  have f123 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f84) (G.d f83) cd.d2 hab.t2
  have f124 : G.Pos d (G.R (G.R a)) u := G.gpn (G.d ldu.v0) (G.c f123) (G.c rdu.u0) (G.d f115) (G.d cd.d1)
  have f125 : G.Pos d (G.R (G.R a)) v := G.gpn (G.d ldv.v0) (G.c f123) (G.c rdv.u0) (G.d f115) (G.d cd.d1)
  have f126 : G.Pos d (G.R (G.R a)) w := G.gpn (G.d ldw.v0) (G.c f123) (G.c rdw.u0) (G.d f115) (G.d cd.d1)
  have f127 : G.Pos d (G.R (G.R a)) e := G.gpn (G.d lde.v0) (G.c f123) (G.c rde.u0) (G.d f115) (G.d cd.d1)
  have f129 : G.Pos d (G.R a) (G.R u) := G.gpn (G.c rdu.u1) (G.d f7) (G.c qdu.o2) (G.d cd.d1) (G.c f15)
  have f130 : G.Pos d (G.R a) (G.R v) := G.gpn (G.c rdv.u1) (G.d f7) (G.c qdv.o2) (G.d cd.d1) (G.c f15)
  have f131 : G.Pos d (G.R a) (G.R w) := G.gpn (G.c rdw.u1) (G.d f7) (G.c qdw.o2) (G.d cd.d1) (G.c f15)
  have f132 : G.Pos d (G.R a) (G.R d) := G.gpn f34 (G.d f7) (G.c nd) (G.d cd.d1) (G.c f15)
  have f133 : G.Pos d (G.R a) (G.R e) := G.gpn (G.c rde.u1) (G.d f7) (G.c qde.o2) (G.d cd.d1) (G.c f15)
  have f135 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f136 : G.Pos b (G.R u) (G.R (G.R a)) := G.gpq rdu.u1 (G.d f84) f123 (G.c f101) cd.d2
  have f138 : G.Pos b (G.R w) (G.R (G.R a)) := G.gpq rdw.u1 (G.d f84) f123 (G.c f113) cd.d2
  have f139 : G.Pos b e (G.R (G.R a)) := G.gpq rde.u0 (G.d f84) f123 ce.d2 cd.d2
  have f140 : G.Pos b f (G.R (G.R a)) := G.gpq rdf.u0 (G.d f84) f123 cf.d2 cd.d2
  have f141 : G.Pos b (G.R u) G.O := G.gpq rdu.u1 (G.c nb) f15 (G.c f101) cd.d2
  have f142 : G.Pos b (G.R v) G.O := G.gpq rdv.u1 (G.c nb) f15 (G.c f109) cd.d2
  have f143 : G.Pos b (G.R w) G.O := G.gpq rdw.u1 (G.c nb) f15 (G.c f113) cd.d2
  have f144 : G.Pos (G.R b) a (G.R u) := G.gpp (G.c f14) (G.c rdu.v1) (G.d f74) f101 (G.d cd.d2)
  have f145 : G.Pos (G.R b) a (G.R v) := G.gpp (G.c f14) (G.c rdv.v1) (G.d f74) f109 (G.d cd.d2)
  have f146 : G.Pos (G.R b) a (G.R w) := G.gpp (G.c f14) (G.c rdw.v1) (G.d f74) f113 (G.d cd.d2)
  have f147 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f84 (G.c f63) (G.c f70) (G.d cd.d2) (G.d hab.t2)
  have f148 : G.Pos (G.R b) (G.R (G.R a)) (G.R u) := G.gpp f84 (G.c rdu.v1) f147 f101 (G.d cd.d2)
  have f149 : G.Pos (G.R b) (G.R (G.R a)) (G.R v) := G.gpp f84 (G.c rdv.v1) f147 f109 (G.d cd.d2)
  have f150 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.gpp f84 (G.c rdw.v1) f147 f113 (G.d cd.d2)
  have f151 : G.Pos (G.R b) (G.R (G.R a)) e := G.gpp f84 (G.c rde.v0) f147 (G.d ce.d2) (G.d cd.d2)
  have f152 : G.Pos (G.R b) (G.R (G.R a)) f := G.gpp f84 (G.c rdf.v0) f147 (G.d cf.d2) (G.d cd.d2)
  have f153 : G.Pos (G.R b) G.O (G.R u) := G.gpp (G.d nb) (G.c rdu.v1) (G.d f67) f101 (G.d cd.d2)
  have f154 : G.Pos (G.R b) G.O (G.R v) := G.gpp (G.d nb) (G.c rdv.v1) (G.d f67) f109 (G.d cd.d2)
  have f155 : G.Pos (G.R b) G.O (G.R w) := G.gpp (G.d nb) (G.c rdw.v1) (G.d f67) f113 (G.d cd.d2)
  have f156 : G.Pos d (G.R b) (G.R d) := G.gpp rdu.v1 f34 (G.c cd.d2) qdu.t2 (G.c rdu.u1)
  have f157 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f158 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f0) (G.d cd.d3) f115 (G.d na) f7
  have f159 : G.Pos d (G.R u) a := G.gpq f129 (G.c f4) (G.c cd.d3) (G.c qdu.o2) (G.d f7)
  have f160 : G.Pos d (G.R v) a := G.gpq f130 (G.c f4) (G.c cd.d3) (G.c qdv.o2) (G.d f7)
  have f162 : G.Pos d (G.R d) a := G.gpq f132 (G.c f4) (G.c cd.d3) (G.c nd) (G.d f7)
  have f163 : G.Pos d (G.R e) a := G.gpq f133 (G.c f4) (G.c cd.d3) (G.c qde.o2) (G.d f7)
  have f165 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f166 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f158 (G.c ce.d1) f83 (G.d ce.d3) (G.d hab.t1)
  have f167 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp f166 f66 f83 (G.c leu.v0) (G.c ce.d1)
  have f168 : G.Pos (G.R a) (G.R u) e := G.gpp f97 (G.c ce.d1) (G.c f116) f166 f83
  have f169 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp f166 (G.c f78) f83 (G.c lev.v0) (G.c ce.d1)
  have f170 : G.Pos (G.R a) (G.R v) e := G.gpp f107 (G.c ce.d1) (G.c f117) f166 f83
  have f172 : G.Pos (G.R a) (G.R w) e := G.gpp f112 (G.c ce.d1) (G.c f119) f166 f83
  have f173 : G.Pos (G.R a) (G.R (G.R a)) f := G.gpp f166 (G.c cf.d1) f83 (G.c lef.v0) (G.c ce.d1)
  have f174 : G.Pos (G.R a) (G.R v) f := G.gpp f170 (G.c cf.d1) (G.c f117) (G.c lef.v0) (G.c ce.d1)
  have f181 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f182 : G.Pos e (G.R b) (G.R e) := G.gpp reu.v1 f43 (G.c ce.d2) qeu.t2 (G.c reu.u1)
  have f183 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f184 : G.Pos (G.R a) (G.R u) a := G.gpp f97 (G.d ce.d3) f168 f158 f166
  have f185 : G.Pos (G.R a) (G.R v) a := G.gpp f107 (G.d ce.d3) f170 f158 f166
  have f186 : G.Pos (G.R a) (G.R w) a := G.gpp f112 (G.d ce.d3) f172 f158 f166
  have f187 : G.Pos (G.R a) (G.R d) a := G.gpp f157 (G.d ce.d3) (G.c lde.v1) f158 f166
  have f188 : G.Pos (G.R a) (G.R e) a := G.gpp f183 (G.d ce.d3) (G.c f42) f158 f166
  have f189 : G.Pos e (G.R u) a := G.gpq (G.d f168) f41 (G.c ce.d3) qeu.t2 f42
  have f191 : G.Pos e (G.R v) a := G.gpq (G.d f170) f41 (G.c ce.d3) qev.t2 f42
  have f193 : G.Pos (G.R b) (G.R (G.R a)) (G.R f) := G.rotP rfl rfl rfl cf.d1
  have f194 : G.Pos f (G.R u) (G.R (G.R a)) := G.gpm (G.d f173) (G.d ruf.v0) luf.v1 (G.c f140) (G.d cf.d1)
  have f195 : G.Pos f (G.R (G.R a)) v := G.gpn (G.d lfv.v0) (G.c f140) (G.c rfv.u0) (G.d f173) (G.d cf.d1)
  have f197 : G.Pos f (G.R u) (G.R b) := G.gpm (G.d f65) (G.d ruf.v0) luf.v1 (G.c cf.d2) (G.d cf.d1)
  have f198 : G.Pos f (G.R u) (G.R v) := G.gpm (G.d f174) (G.d ruf.v0) luf.v1 (G.c rfv.u1) (G.d cf.d1)
  have f200 : G.Pos (G.R b) (G.R f) (G.R (G.R b)) := G.rotP rfl rfl rfl cf.d2
  have f201 : G.Pos (G.R b) (G.R v) (G.R u) := G.gpq f109 (G.d f197) f101 (G.c rfv.v1) (G.d cf.d2)
  have f202 : G.Pos (G.R b) (G.R w) (G.R u) := G.gpq f113 (G.d f197) f101 (G.c rfw.v1) (G.d cf.d2)
  have f203 : G.Pos f (G.R b) u := G.gpp rfv.v1 (G.d ruf.u0) (G.c cf.d2) (G.c f93) (G.c rfv.u1)
  have f204 : G.Pos f (G.R b) (G.R f) := G.gpp rfv.v1 f51 (G.c cf.d2) qfv.t2 (G.c rfv.u1)
  have f205 : G.Pos (G.R a) (G.R f) (G.R (G.R a)) := G.rotP rfl rfl rfl cf.d3
  have f207 : G.Pos a f (G.R w) := G.gpq f60 (G.d f186) (G.d f88) cf.d3 hab.t1
  have f208 : G.Pos (G.R a) (G.R f) a := G.gpp f205 (G.d cf.d3) (G.c f50) f158 f173
  have f209 : G.Pos (G.R a) (G.R e) (G.R d) := G.rotP rfl rfl rfl lde.u0
  have f210 : G.Pos (G.R e) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl lde.v0
  have f211 : G.Pos (G.R a) (G.R e) (G.R (G.R d)) := G.rotP rfl rfl rfl lde.u1
  have f213 : G.Pos (G.R a) (G.R d) G.O := G.gpp f157 f8 (G.c lde.v1) (G.c f0) f166
  have f215 : G.Pos (G.R e) (G.R (G.R a)) d := G.rotP rfl rfl (G.cube d).symm lde.v2
  have f216 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f217 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f218 : G.Pos (G.R b) (G.R d) e := G.gpp f216 (G.c rde.v0) (G.c f156) (G.c f182) (G.c rde.v1)
  have f219 : G.Pos e (G.R d) b := G.gpm (G.c ce.d2) (G.d f37) (G.d f218) (G.d rde.u0) (G.d rde.v0)
  have f224 : G.Pos (G.R b) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.u1
  have f225 : G.Pos d (G.R u) (G.R (G.R a)) := G.gpp bdeu.v1 (G.c f123) (G.c rdu.u1) (G.d f215) (G.c rde.u1)
  have f226 : G.Pos d (G.R v) (G.R (G.R a)) := G.gpp bdev.v1 (G.c f123) (G.c rdv.u1) (G.d f215) (G.c rde.u1)
  have f228 : G.Pos d (G.R f) (G.R (G.R a)) := G.gpp bdef.v1 (G.c f123) (G.c rdf.u1) (G.d f215) (G.c rde.u1)
  have f229 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f230 : G.Pos (G.R b) (G.R e) (G.R a) := G.gpq f165 (G.c f63) (G.c f70) (G.c rde.v1) f147
  have f231 : G.Pos (G.R e) (G.R (G.R a)) e := G.gpn (G.d f182) f215 (G.d qde.t1) (G.d f165) (G.d rde.v1)
  have f232 : G.Pos (G.R e) (G.R d) e := G.gpn (G.d f182) (G.c qde.t2) (G.d qde.t1) (G.d f216) (G.d rde.v1)
  have f233 : G.Pos (G.R d) (G.R (G.R b)) e := G.rotP rfl rfl (G.cube e).symm rde.v2
  have f234 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f114 (G.c rde.v2) f147 f224 (G.c f156)
  have f235 : G.Pos G.O (G.R e) (G.R d) := G.rotP G.RO.symm rfl rfl qde.o1
  have f236 : G.Pos G.O (G.R d) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl qde.o2
  have f237 : G.Pos (G.R e) (G.R (G.R a)) G.O := G.gpp f210 (G.d qde.o2) f215 (G.c f235) (G.c qde.t2)
  have f238 : G.Pos (G.R e) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl qde.t1
  have f239 : G.Pos e (G.R u) (G.R (G.R a)) := G.gpq (G.d bdeu.v0) (G.d f231) (G.d f127) qeu.t2 qde.t1
  have f241 : G.Pos e (G.R w) (G.R (G.R a)) := G.gpq (G.d bdew.v0) (G.d f231) (G.d f127) qew.t2 qde.t1
  have f243 : G.Pos e (G.R u) (G.R d) := G.gpq (G.d bdeu.v0) (G.d f232) (G.d f37) qeu.t2 qde.t1
  have f247 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl qde.t2
  have f248 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpn (G.d qde.t2) (G.c f157) (G.d f132) (G.d f210) (G.d f209)
  have f249 : G.Pos (G.R d) (G.R a) (G.R b) := G.gpq (G.d f132) (G.c f216) (G.d f156) (G.d f209) (G.d qde.t2)
  have f251 : G.Pos (G.R d) (G.R (G.R a)) G.O := G.gpn (G.d f235) f248 (G.d nd) (G.d f210) (G.d qde.t2)
  have f252 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f233 (G.d qde.t2) f217 (G.c f37) (G.c f232)
  have f253 : G.Pos (G.R d) (G.R (G.R e)) d := G.gpp (G.c f236) (G.d qde.t2) (G.c f238) (G.d nd) (G.d f235)
  have f255 : G.Pos (G.R u) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdeu.u0
  have f257 : G.Pos (G.R u) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdeu.u1
  have f258 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdeu.v1
  have f259 : G.Pos (G.R e) (G.R a) (G.R u) := G.gpm (G.d bdeu.v1) (G.c f209) (G.d f133) (G.d f255) (G.c qde.t2)
  have f260 : G.Pos (G.R e) (G.R u) (G.R (G.R a)) := G.gpn f215 (G.d f255) f210 (G.d bdeu.v1) (G.c qde.t2)
  have f261 : G.Pos (G.R d) (G.R (G.R u)) e := G.rotP rfl rfl (G.cube e).symm bdeu.v2
  have f262 : G.Pos (G.R f) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdef.u0
  have f264 : G.Pos (G.R f) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.u1
  have f265 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.v1
  have f266 : G.Pos (G.R e) (G.R a) (G.R f) := G.gpm (G.d bdef.v1) (G.c f209) (G.d f133) (G.d f262) (G.c qde.t2)
  have f268 : G.Pos (G.R d) (G.R (G.R f)) e := G.rotP rfl rfl (G.cube e).symm bdef.v2
  have f269 : G.Pos (G.R v) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdev.u0
  have f272 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdev.v1
  have f273 : G.Pos (G.R e) (G.R a) (G.R v) := G.gpm (G.d bdev.v1) (G.c f209) (G.d f133) (G.d f269) (G.c qde.t2)
  have f275 : G.Pos (G.R d) (G.R (G.R v)) e := G.rotP rfl rfl (G.cube e).symm bdev.v2
  have f276 : G.Pos (G.R w) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdew.u0
  have f279 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdew.v1
  have f280 : G.Pos (G.R e) (G.R a) (G.R w) := G.gpm (G.d bdew.v1) (G.c f209) (G.d f133) (G.d f276) (G.c qde.t2)
  have f281 : G.Pos (G.R e) (G.R w) (G.R (G.R a)) := G.gpn f215 (G.d f276) f210 (G.d bdew.v1) (G.c qde.t2)
  have f282 : G.Pos (G.R d) (G.R (G.R w)) e := G.rotP rfl rfl (G.cube e).symm bdew.v2
  have f283 : G.Pos (G.R a) (G.R u) (G.R d) := G.rotP rfl rfl rfl ldu.u0
  have f284 : G.Pos (G.R u) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldu.v0
  have f285 : G.Pos (G.R a) (G.R u) (G.R (G.R d)) := G.rotP rfl rfl rfl ldu.u1
  have f286 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R d)) := G.rotP rfl rfl rfl ldu.v1
  have f287 : G.Pos (G.R a) (G.R d) b := G.gpq (G.c f249) f66 (G.c hab.t2) (G.c ldu.v1) f77
  have f289 : G.Pos (G.R a) (G.R v) (G.R d) := G.gpp (G.c f273) (G.c ldu.v1) (G.c f98) f209 (G.c leu.v1)
  have f291 : G.Pos (G.R a) (G.R w) (G.R d) := G.gpp (G.c f280) (G.c ldu.v1) (G.c f99) f209 (G.c leu.v1)
  have f293 : G.Pos (G.R a) (G.R f) (G.R d) := G.gpp (G.c f266) (G.c ldu.v1) (G.c f100) f209 (G.c leu.v1)
  have f295 : G.Pos (G.R a) (G.R (G.R d)) b := G.gpq f285 f66 (G.c f116) (G.c ldu.v2) (G.c f20)
  have f296 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp f85 (G.c ldu.v2) f77 f285 (G.c f20)
  have f299 : G.Pos (G.R a) (G.R f) (G.R (G.R d)) := G.gpp (G.c f266) (G.c ldu.v2) (G.c f100) f211 (G.c leu.v1)
  have f300 : G.Pos (G.R b) (G.R d) (G.R u) := G.rotP rfl rfl rfl rdu.u0
  have f301 : G.Pos (G.R d) (G.R (G.R b)) (G.R u) := G.rotP rfl rfl rfl rdu.v0
  have f302 : G.Pos (G.R b) u (G.R u) := G.gpp (G.c f203) (G.c rdu.v1) (G.c rdu.v0) (G.d f197) (G.c rdf.v0)
  have f303 : G.Pos (G.R b) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.u1
  have f304 : G.Pos (G.R u) (G.R v) a := G.gpn (G.c f159) (G.c ruv.v1) (G.c f104) (G.d bduv.v1) (G.d rdu.u1)
  have f305 : G.Pos (G.R u) (G.R w) a := G.gpn (G.c f159) (G.c ruw.v1) (G.c f104) (G.d bduw.v1) (G.d rdu.u1)
  have f307 : G.Pos (G.R u) (G.R a) (G.R v) := G.gpm (G.d bduv.v1) (G.d f116) (G.d f129) (G.c ruv.v1) (G.d rdu.u1)
  have f312 : G.Pos (G.R u) (G.R f) (G.R (G.R a)) := G.gpn (G.c f225) (G.c ruf.v1) (G.c f136) (G.d bduf.v1) (G.d rdu.u1)
  have f313 : G.Pos (G.R u) (G.R b) v := G.gpn (G.d bduv.u1) (G.d f101) (G.c ruv.v0) (G.d rdu.v1) (G.d rdu.u1)
  have f314 : G.Pos (G.R u) (G.R b) w := G.gpn (G.d bduw.u1) (G.d f101) (G.c ruw.v0) (G.d rdu.v1) (G.d rdu.u1)
  have f315 : G.Pos (G.R u) (G.R v) u := G.gpn (G.d qdu.t1) (G.c ruv.v1) (G.c f111) (G.d bduv.v1) (G.d rdu.u1)
  have f316 : G.Pos (G.R u) (G.R w) u := G.gpn (G.d qdu.t1) (G.c ruw.v1) (G.c f111) (G.d bduw.v1) (G.d rdu.u1)
  have f318 : G.Pos (G.R u) (G.R w) v := G.gpn (G.d bduv.u1) (G.c ruw.v1) (G.c ruv.v0) (G.d bduw.v1) (G.d rdu.u1)
  have f319 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.v1
  have f320 : G.Pos (G.R b) (G.R (G.R v)) (G.R u) := G.gpp (G.c rfv.v2) (G.c rdu.v1) (G.c rdv.v2) (G.d f197) (G.c rdf.v0)
  have f321 : G.Pos (G.R b) (G.R (G.R w)) (G.R u) := G.gpp (G.c rfw.v2) (G.c rdu.v1) (G.c rdw.v2) (G.d f197) (G.c rdf.v0)
  have f322 : G.Pos (G.R b) (G.R f) (G.R u) := G.gpp (G.c f204) (G.c rdu.v1) (G.c rdf.v1) (G.d f197) (G.c rdf.v0)
  have f323 : G.Pos (G.R u) (G.R v) (G.R d) := G.gpm (G.d f300) (G.d bduv.v1) (G.d f201) (G.c qdu.t2) (G.d rdu.v1)
  have f324 : G.Pos (G.R u) (G.R w) (G.R d) := G.gpm (G.d f300) (G.d bduw.v1) (G.d f202) (G.c qdu.t2) (G.d rdu.v1)
  have f325 : G.Pos (G.R u) (G.R f) (G.R d) := G.gpm (G.d f300) (G.d bduf.v1) (G.d f322) (G.c qdu.t2) (G.d rdu.v1)
  have f326 : G.Pos (G.R b) (G.R d) u := G.rotP rfl rfl (G.cube u).symm rdu.u2
  have f327 : G.Pos (G.R d) (G.R (G.R b)) u := G.rotP rfl rfl (G.cube u).symm rdu.v2
  have f328 : G.Pos (G.R b) (G.R (G.R u)) (G.R a) := G.gpq f303 (G.c f63) (G.d f249) (G.c rdu.v2) (G.c f156)
  have f329 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R u)) := G.gpp f114 (G.c rdu.v2) f147 f303 (G.c f156)
  have f330 : G.Pos G.O (G.R u) (G.R d) := G.rotP G.RO.symm rfl rfl qdu.o1
  have f331 : G.Pos G.O (G.R d) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qdu.o2
  have f332 : G.Pos (G.R u) (G.R (G.R a)) G.O := G.gpp f284 (G.d qdu.o2) (G.c f225) (G.c f330) (G.c qdu.t2)
  have f333 : G.Pos (G.R u) (G.R d) b := G.gpp (G.c f330) (G.d rdu.u1) (G.c qdu.t2) (G.c f141) (G.d qdu.o2)
  have f334 : G.Pos (G.R u) (G.R d) u := G.gpp (G.c f330) (G.d qdu.t1) (G.c qdu.t2) (G.d nu) (G.d qdu.o2)
  have f335 : G.Pos (G.R u) (G.R d) v := G.gpp (G.c f330) (G.d bduv.u1) (G.c qdu.t2) (G.d quv.o2) (G.d qdu.o2)
  have f336 : G.Pos (G.R u) (G.R d) w := G.gpp (G.c f330) (G.d bduw.u1) (G.c qdu.t2) (G.d quw.o2) (G.d qdu.o2)
  have f338 : G.Pos (G.R u) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl qdu.t1
  have f340 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdu.t2
  have f341 : G.Pos (G.R u) (G.R (G.R e)) (G.R a) := G.gpq f257 (G.d f129) (G.c f283) (G.c bdeu.v2) (G.c qdu.t2)
  have f342 : G.Pos (G.R u) (G.R (G.R a)) v := G.gpp f284 (G.d bduv.u1) (G.c f225) f335 (G.c qdu.t2)
  have f344 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f284 (G.c bdeu.v2) (G.c f225) f257 (G.c qdu.t2)
  have f345 : G.Pos (G.R u) (G.R (G.R u)) d := G.gpq f338 (G.d qdu.o2) (G.c qdu.t2) (G.c f18) (G.c f330)
  have f346 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f252 (G.d f283) f301 (G.d f132) (G.d qdu.t2)
  have f347 : G.Pos (G.R d) (G.R (G.R e)) (G.R a) := G.gpp f253 (G.d f283) (G.c f257) (G.d f132) (G.d qdu.t2)
  have f348 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpn (G.c f333) f248 (G.c f34) (G.d f284) (G.d qdu.t2)
  have f349 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R b)) := G.gpn f301 f248 f252 (G.d f284) (G.d qdu.t2)
  have f350 : G.Pos (G.R d) (G.R (G.R a)) u := G.gpn (G.c f334) f248 (G.c f39) (G.d f284) (G.d qdu.t2)
  have f351 : G.Pos (G.R d) (G.R (G.R a)) v := G.gpn (G.c f335) f248 (G.c f35) (G.d f284) (G.d qdu.t2)
  have f352 : G.Pos (G.R d) (G.R v) (G.R (G.R a)) := G.gpm (G.d f284) (G.d qdv.t2) (G.d f323) f248 (G.d qdu.t2)
  have f353 : G.Pos (G.R d) (G.R (G.R a)) w := G.gpn (G.c f336) f248 (G.c f36) (G.d f284) (G.d qdu.t2)
  have f354 : G.Pos (G.R d) (G.R w) (G.R (G.R a)) := G.gpm (G.d f284) (G.d qdw.t2) (G.d f324) f248 (G.d qdu.t2)
  have f355 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R e)) := G.gpn (G.c f257) f248 f253 (G.d f284) (G.d qdu.t2)
  have f357 : G.Pos (G.R d) (G.R f) (G.R (G.R a)) := G.gpm (G.d f284) (G.d qdf.t2) (G.d f325) f248 (G.d qdu.t2)
  have f360 : G.Pos (G.R d) (G.R (G.R u)) d := G.gpp f261 (G.d qdu.t2) (G.c f338) (G.c f37) (G.d f243)
  have f364 : G.Pos (G.R d) (G.R (G.R f)) (G.R u) := G.rotP rfl rfl rfl bduf.v0
  have f365 : G.Pos (G.R f) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bduf.u1
  have f366 : G.Pos (G.R u) (G.R (G.R u)) f := G.gpp (G.c f18) (G.d bduf.u1) f345 (G.d quf.o2) (G.d qdu.o2)
  have f367 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduf.v1
  have f368 : G.Pos (G.R u) (G.R f) (G.R (G.R u)) := G.gpn f345 (G.c quf.t2) f366 (G.d bduf.v1) (G.d bduf.u1)
  have f371 : G.Pos (G.R f) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bduf.u2
  have f372 : G.Pos d (G.R e) (G.R (G.R u)) := G.gpp qde.t2 (G.c bduf.u2) (G.c bdef.u1) (G.d f360) f38
  have f373 : G.Pos (G.R d) (G.R (G.R f)) u := G.rotP rfl rfl (G.cube u).symm bduf.v2
  have f376 : G.Pos (G.R d) (G.R (G.R v)) (G.R u) := G.rotP rfl rfl rfl bduv.v0
  have f378 : G.Pos (G.R v) (G.R w) u := G.gpn (G.c bduv.v0) (G.c rvw.v1) (G.d ruv.u1) (G.d bdvw.v1) (G.d rdv.u1)
  have f379 : G.Pos (G.R v) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bduv.u1
  have f380 : G.Pos (G.R u) (G.R (G.R u)) v := G.gpp f366 (G.d bduv.u1) f345 (G.c bufv.v0) (G.d bduf.u1)
  have f381 : G.Pos (G.R u) (G.R (G.R f)) d := G.gpq (G.d f364) (G.d bduv.u1) (G.c qdu.t2) (G.c bufv.v2) f335
  have f382 : G.Pos (G.R u) (G.R (G.R f)) e := G.gpp (G.c bufv.v2) (G.c bdeu.v0) f381 (G.d beuv.u1) (G.d bduv.u1)
  have f384 : G.Pos d (G.R f) (G.R (G.R f)) := G.gpp bduf.v1 (G.c bdfv.u2) (G.c bdfv.u1) (G.d f381) (G.c bduv.u1)
  have f385 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduv.v1
  have f387 : G.Pos (G.R u) (G.R v) (G.R (G.R u)) := G.gpn f345 (G.c quv.t2) f380 (G.d bduv.v1) (G.d bduv.u1)
  have f388 : G.Pos (G.R u) (G.R (G.R u)) e := G.gpn (G.d beuv.v1) f345 (G.c bdeu.v0) f387 (G.d bduv.v1)
  have f389 : G.Pos (G.R v) (G.R u) (G.R w) := G.gpq (G.d f198) (G.d bdvw.v1) (G.d bfvw.v1) (G.c bduv.v1) (G.c bdfv.v0)
  have f390 : G.Pos (G.R v) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bduv.u2
  have f391 : G.Pos (G.R d) (G.R (G.R v)) u := G.rotP rfl rfl (G.cube u).symm bduv.v2
  have f392 : G.Pos (G.R v) (G.R (G.R u)) (G.R a) := G.gpq f379 (G.d f130) (G.c f289) (G.c bduv.v2) (G.c qdv.t2)
  have f394 : G.Pos (G.R d) (G.R (G.R w)) (G.R u) := G.rotP rfl rfl rfl bduw.v0
  have f396 : G.Pos (G.R w) (G.R v) (G.R a) := G.gpq (G.c f378) (G.d f131) (G.d f99) (G.c bdvw.v1) (G.c bduw.v0)
  have f397 : G.Pos (G.R w) (G.R b) u := G.gpn (G.c bduw.v0) (G.d f113) (G.d ruw.u1) (G.d rdw.v1) (G.d rdw.u1)
  have f400 : G.Pos (G.R u) (G.R (G.R u)) w := G.gpp f380 (G.d bduw.u1) f345 (G.c buvw.v0) (G.d bduv.u1)
  have f401 : G.Pos (G.R u) (G.R w) (G.R (G.R u)) := G.gpn f345 (G.c quw.t2) f400 (G.d bduw.v1) (G.d bduw.u1)
  have f402 : G.Pos (G.R u) (G.R (G.R v)) d := G.gpq (G.d f376) (G.d bduw.u1) (G.c qdu.t2) (G.c buvw.v2) f336
  have f403 : G.Pos (G.R u) (G.R (G.R v)) e := G.gpp (G.c buvw.v2) (G.c bdeu.v0) f402 (G.d beuw.u1) (G.d bduw.u1)
  have f406 : G.Pos d (G.R v) (G.R (G.R v)) := G.gpp bduv.v1 (G.c bdvw.u2) (G.c bdvw.u1) (G.d f402) (G.c bduw.u1)
  have f408 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduw.v1
  have f409 : G.Pos (G.R u) (G.R w) (G.R (G.R v)) := G.gpn f402 (G.c ruw.v1) (G.c ruv.v2) (G.d bduw.v1) (G.d rdu.u1)
  have f410 : G.Pos (G.R u) (G.R v) (G.R (G.R v)) := G.gpm f409 (G.d bduv.v1) (G.c f389) f402 (G.d bduw.v1)
  have f411 : G.Pos (G.R w) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bduw.u2
  have f412 : G.Pos (G.R d) (G.R (G.R w)) u := G.rotP rfl rfl (G.cube u).symm bduw.v2
  have f416 : G.Pos (G.R a) (G.R (G.R e)) b := G.gpq (G.d f347) (G.c cf.d1) f287 (G.c lef.v2) (G.c ldf.v1)
  have f420 : G.Pos (G.R a) (G.R e) (G.R (G.R e)) := G.gpp f209 (G.c lef.v2) (G.c lef.v1) (G.d f347) (G.c ldf.v1)
  have f421 : G.Pos (G.R a) (G.R f) (G.R (G.R e)) := G.gpp f293 (G.c lef.v2) (G.c f50) (G.d f347) (G.c ldf.v1)
  have f423 : G.Pos (G.R b) (G.R d) (G.R f) := G.rotP rfl rfl rfl rdf.u0
  have f424 : G.Pos (G.R d) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl rdf.v0
  have f425 : G.Pos (G.R b) (G.R d) f := G.gpp f326 (G.c rdf.v0) (G.c f156) (G.c f203) (G.c rdu.v0)
  have f426 : G.Pos f (G.R d) b := G.gpm (G.c cf.d2) (G.d f38) (G.d f425) (G.d rdf.u0) (G.d rdf.v0)
  have f429 : G.Pos (G.R b) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.u1
  have f430 : G.Pos (G.R f) (G.R d) b := G.gpp f371 (G.d rdf.u1) (G.c qdf.t2) (G.d ruf.u1) (G.c bduf.v0)
  have f431 : G.Pos (G.R f) (G.R d) f := G.gpp f430 (G.d qdf.t1) (G.c qdf.t2) (G.c f51) (G.d rdf.u1)
  have f432 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.v1
  have f433 : G.Pos (G.R b) (G.R f) (G.R a) := G.gpq f193 (G.c f63) (G.c f70) (G.c rdf.v1) f147
  have f436 : G.Pos (G.R b) (G.R (G.R f)) (G.R a) := G.gpq f429 (G.c f63) (G.d f249) (G.c rdf.v2) (G.c f156)
  have f437 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f114 (G.c rdf.v2) f147 f429 (G.c f156)
  have f443 : G.Pos (G.R f) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl qdf.t1
  have f448 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdf.t2
  have f449 : G.Pos (G.R d) (G.R (G.R u)) (G.R a) := G.gpp f360 (G.d f293) (G.c f365) (G.d f132) (G.d qdf.t2)
  have f450 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R u)) := G.gpn (G.c f365) f248 f360 f357 (G.d qdf.t2)
  have f451 : G.Pos (G.R d) (G.R (G.R f)) d := G.gpp f373 (G.d qdf.t2) (G.c f443) (G.c f39) (G.c f371)
  have f456 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R f)) := G.gpp (G.c f357) (G.c f384) (G.c f228) f443 (G.c qdf.t2)
  have f459 : G.Pos (G.R v) (G.R d) (G.R f) := G.rotP rfl rfl rfl bdfv.u0
  have f460 : G.Pos (G.R d) (G.R (G.R v)) (G.R f) := G.rotP rfl rfl rfl bdfv.v0
  have f461 : G.Pos (G.R v) (G.R (G.R v)) f := G.gpp (G.c f21) (G.c bdfv.v0) (G.c f406) (G.d qfv.o2) (G.d qdv.o2)
  have f462 : G.Pos (G.R v) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfv.u1
  have f464 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfv.v1
  have f467 : G.Pos d (G.R e) (G.R (G.R f)) := G.gpp qde.t2 (G.c bdfv.u2) (G.c bdev.u1) (G.d f451) f35
  have f468 : G.Pos (G.R d) (G.R (G.R v)) f := G.rotP rfl rfl (G.cube f).symm bdfv.v2
  have f471 : G.Pos (G.R w) (G.R d) (G.R f) := G.rotP rfl rfl rfl bdfw.u0
  have f473 : G.Pos (G.R w) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfw.u1
  have f475 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfw.v1
  have f476 : G.Pos (G.R w) (G.R f) (G.R a) := G.gpq f471 (G.d f131) (G.c f291) (G.c bdfw.v1) (G.c qdw.t2)
  have f479 : G.Pos (G.R w) (G.R (G.R f)) (G.R a) := G.gpq f473 (G.d f131) (G.c f291) (G.c bdfw.v2) (G.c qdw.t2)
  have f482 : G.Pos (G.R a) (G.R (G.R u)) b := G.gpq (G.d f449) (G.c f78) f287 (G.c luv.v2) (G.c ldv.v1)
  have f484 : G.Pos (G.R a) (G.R e) (G.R (G.R u)) := G.gpp f209 (G.c luv.v2) (G.c lev.v1) (G.d f449) (G.c ldv.v1)
  have f487 : G.Pos (G.R d) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rdv.v0
  have f488 : G.Pos (G.R b) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.u1
  have f490 : G.Pos (G.R v) (G.R b) v := G.gpn (G.d qdv.t1) (G.d f109) (G.c f105) (G.d rdv.v1) (G.d rdv.u1)
  have f492 : G.Pos (G.R v) (G.R d) b := G.gpp f390 (G.d rdv.u1) (G.c qdv.t2) (G.d ruv.u1) (G.c bduv.v0)
  have f494 : G.Pos (G.R v) (G.R (G.R v)) b := G.gpp (G.c f21) (G.d rdv.u1) (G.c f406) (G.c f142) (G.d qdv.o2)
  have f496 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.v1
  have f497 : G.Pos (G.R v) (G.R b) (G.R (G.R v)) := G.gpn (G.c f406) (G.d f109) f494 (G.d rdv.v1) (G.d rdv.u1)
  have f498 : G.Pos (G.R v) (G.R (G.R v)) e := G.gpn (G.d rev.v1) (G.c f406) (G.c bdev.v0) f497 (G.d rdv.v1)
  have f500 : G.Pos (G.R d) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rdv.v2
  have f501 : G.Pos (G.R b) (G.R (G.R v)) (G.R a) := G.gpq f488 (G.c f63) (G.d f249) (G.c rdv.v2) (G.c f156)
  have f503 : G.Pos G.O (G.R v) (G.R d) := G.rotP G.RO.symm rfl rfl qdv.o1
  have f504 : G.Pos G.O (G.R d) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qdv.o2
  have f507 : G.Pos (G.R v) (G.R d) v := G.gpp (G.c f503) (G.d qdv.t1) (G.c qdv.t2) (G.d nv) (G.d qdv.o2)
  have f509 : G.Pos (G.R v) (G.R w) (G.R (G.R v)) := G.gpn (G.c f406) (G.d f32) (G.c f21) (G.d bdvw.v1) (G.d qdv.o2)
  have f511 : G.Pos (G.R v) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl qdv.t1
  have f514 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdv.t2
  have f515 : G.Pos (G.R v) (G.R (G.R v)) (G.R a) := G.gpq f511 (G.d f130) (G.c f289) (G.c f406) (G.c qdv.t2)
  have f517 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R v)) := G.gpp (G.c f352) (G.c f406) (G.c f226) f511 (G.c qdv.t2)
  have f519 : G.Pos (G.R d) (G.R (G.R f)) (G.R a) := G.gpp f451 (G.d f289) (G.c f462) (G.d f132) (G.d qdv.t2)
  have f521 : G.Pos (G.R d) (G.R (G.R v)) d := G.gpp f391 (G.d qdv.t2) (G.c f511) (G.c f39) (G.c f390)
  have f523 : G.Pos (G.R w) (G.R b) v := G.gpn (G.c bdvw.v0) (G.d f113) (G.d rvw.u1) (G.d rdw.v1) (G.d rdw.u1)
  have f526 : G.Pos (G.R w) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvw.u1
  have f527 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvw.v1
  have f533 : G.Pos (G.R a) (G.R u) (G.R (G.R f)) := G.gpp f283 (G.c lfw.v2) (G.c luw.v1) (G.d f519) (G.c ldw.v1)
  have f534 : G.Pos (G.R a) (G.R e) (G.R (G.R f)) := G.gpp f209 (G.c lfw.v2) (G.c lew.v1) (G.d f519) (G.c ldw.v1)
  have f539 : G.Pos (G.R b) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.u1
  have f541 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.v1
  have f542 : G.Pos (G.R b) (G.R d) w := G.rotP rfl rfl (G.cube w).symm rdw.u2
  have f543 : G.Pos (G.R d) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rdw.v2
  have f544 : G.Pos (G.R b) (G.R (G.R w)) (G.R a) := G.gpq f539 (G.c f63) (G.d f249) (G.c rdw.v2) (G.c f156)
  have f545 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f114 (G.c rdw.v2) f147 f539 (G.c f156)
  have f547 : G.Pos G.O (G.R d) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl qdw.o2
  have f549 : G.Pos (G.R w) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl qdw.t1
  have f550 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdw.t2
  have f555 : G.Pos (G.R d) (G.R (G.R v)) (G.R a) := G.gpp f521 (G.d f291) (G.c f526) (G.d f132) (G.d qdw.t2)
  have f556 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R v)) := G.gpn (G.c f526) f248 f521 f354 (G.d qdw.t2)
  have f561 : G.Pos (G.R e) (G.R (G.R b)) (G.R u) := G.rotP rfl rfl rfl reu.v0
  have f562 : G.Pos (G.R b) (G.R (G.R a)) u := G.gpp f114 (G.c reu.v0) f151 f326 f218
  have f563 : G.Pos (G.R b) (G.R e) (G.R (G.R u)) := G.rotP rfl rfl rfl reu.u1
  have f564 : G.Pos (G.R u) (G.R (G.R u)) b := G.gpp f380 (G.d reu.u1) f388 (G.c ruv.v0) (G.d beuv.u1)
  have f565 : G.Pos (G.R u) (G.R (G.R w)) e := G.gpq (G.d f394) (G.d reu.u1) (G.c f243) (G.c ruw.v2) f333
  have f569 : G.Pos e (G.R w) (G.R (G.R w)) := G.gpp beuw.v1 (G.c rew.u2) (G.c rew.u1) (G.d f565) (G.c reu.u1)
  have f571 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl reu.v1
  have f572 : G.Pos (G.R u) (G.R b) (G.R (G.R u)) := G.gpn f388 (G.d f101) f564 (G.d reu.v1) (G.d reu.u1)
  have f579 : G.Pos e (G.R e) (G.R (G.R u)) := G.gpp (G.d f232) (G.c reu.u2) f43 (G.d f261) f219
  have f580 : G.Pos (G.R e) (G.R (G.R b)) u := G.rotP rfl rfl (G.cube u).symm reu.v2
  have f581 : G.Pos (G.R (G.R u)) (G.R u) (G.R e) := G.gpq (G.c f388) (G.d f563) (G.d f579) (G.d f572) (G.d reu.v2)
  have f582 : G.Pos G.O (G.R u) (G.R e) := G.rotP G.RO.symm rfl rfl qeu.o1
  have f583 : G.Pos G.O (G.R e) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qeu.o2
  have f585 : G.Pos (G.R u) (G.R (G.R u)) u := G.gpp (G.c f18) (G.d qeu.t1) f388 (G.d nu) (G.d qeu.o2)
  have f586 : G.Pos (G.R u) (G.R e) u := G.gpp (G.c f582) (G.d qeu.t1) (G.c qeu.t2) (G.d nu) (G.d qeu.o2)
  have f590 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl qeu.t2
  have f591 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R u)) := G.gpp (G.c f260) f388 (G.c f239) (G.c f581) (G.c qeu.t2)
  have f592 : G.Pos e (G.R e) (G.R (G.R v)) := G.gpq qeu.t2 (G.d f275) (G.d f403) (G.d f232) f243
  have f593 : G.Pos e (G.R e) (G.R (G.R w)) := G.gpq qeu.t2 (G.d f282) (G.d f565) (G.d f232) f243
  have f596 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R u)) := G.gpn (G.d f581) f231 (G.c f579) f260 (G.d qeu.t2)
  have f597 : G.Pos (G.R e) (G.R (G.R b)) e := G.gpp f580 (G.d qeu.t2) f561 (G.c f47) (G.c f586)
  have f600 : G.Pos (G.R f) (G.R e) (G.R (G.R u)) := G.rotP rfl rfl rfl beuf.u1
  have f601 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R u)) := G.rotP rfl rfl rfl beuf.v1
  have f603 : G.Pos (G.R e) (G.R (G.R f)) u := G.rotP rfl rfl (G.cube u).symm beuf.v2
  have f613 : G.Pos (G.R e) (G.R (G.R v)) (G.R (G.R u)) := G.rotP rfl rfl rfl beuv.v1
  have f614 : G.Pos (G.R e) (G.R (G.R v)) u := G.rotP rfl rfl (G.cube u).symm beuv.v2
  have f629 : G.Pos (G.R b) (G.R e) (G.R f) := G.rotP rfl rfl rfl ref.u0
  have f630 : G.Pos (G.R e) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl ref.v0
  have f639 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl qef.t2
  have f640 : G.Pos (G.R e) (G.R (G.R b)) (G.R a) := G.gpp f597 f266 f630 (G.d f42) (G.d qef.t2)
  have f645 : G.Pos (G.R v) (G.R e) (G.R f) := G.rotP rfl rfl rfl befv.u0
  have f649 : G.Pos (G.R e) (G.R (G.R v)) (G.R (G.R f)) := G.rotP rfl rfl rfl befv.v1
  have f655 : G.Pos (G.R e) (G.R (G.R w)) (G.R (G.R f)) := G.rotP rfl rfl rfl befw.v1
  have f659 : G.Pos (G.R b) (G.R e) (G.R (G.R v)) := G.rotP rfl rfl rfl rev.u1
  have f662 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rev.v1
  have f665 : G.Pos (G.R (G.R v)) (G.R v) (G.R e) := G.gpq (G.c f498) (G.d f659) (G.d f592) (G.d f497) (G.d rev.v2)
  have f669 : G.Pos (G.R e) (G.R (G.R v)) (G.R a) := G.gpp (G.c f592) f273 (G.d f665) (G.d f42) (G.d qev.t2)
  have f675 : G.Pos (G.R a) (G.R u) (G.R (G.R v)) := G.gpp (G.c f259) (G.c lvw.v2) (G.c luw.v1) (G.d f669) (G.c lew.v1)
  have f676 : G.Pos (G.R a) (G.R f) (G.R (G.R v)) := G.gpp (G.c f266) (G.c lvw.v2) (G.c lfw.v1) (G.d f669) (G.c lew.v1)
  have f678 : G.Pos (G.R b) (G.R (G.R a)) w := G.gpp f114 (G.c rew.v0) f151 f542 f218
  have f679 : G.Pos (G.R b) (G.R e) (G.R (G.R w)) := G.rotP rfl rfl rfl rew.u1
  have f680 : G.Pos (G.R w) (G.R (G.R w)) b := G.gpp (G.c f26) (G.d rew.u1) (G.c f569) (G.c f143) (G.d qew.o2)
  have f682 : G.Pos (G.R w) (G.R b) (G.R (G.R w)) := G.gpn (G.c f569) (G.d f113) f680 (G.d rew.v1) (G.d rew.u1)
  have f685 : G.Pos (G.R (G.R w)) (G.R w) (G.R e) := G.gpq (G.d f569) (G.d f679) (G.d f593) (G.d f682) (G.d rew.v2)
  have f691 : G.Pos (G.R w) (G.R (G.R a)) (G.R (G.R w)) := G.gpp (G.c f281) (G.c f569) (G.c f241) (G.c f685) (G.c qew.t2)
  have f695 : G.Pos (G.R b) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl ruf.v0
  have f696 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl ruf.v1
  have f698 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f284 (G.c ruf.v2) (G.c f136) (G.d f364) f333
  have f701 : G.Pos (G.R f) (G.R (G.R u)) f := G.gpn (G.d f204) (G.c f368) (G.d quf.t2) (G.d f695) (G.c f322)
  have f702 : G.Pos (G.R v) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl bufv.v0
  have f706 : G.Pos (G.R w) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl bufw.v0
  have f711 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.v1
  have f712 : G.Pos (G.R b) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm ruv.v2
  have f713 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f284 (G.c ruv.v2) (G.c f136) (G.d f376) f333
  have f716 : G.Pos v (G.R v) (G.R (G.R u)) := G.gpq quv.t2 (G.d f712) (G.d f380) (G.d f490) (G.d f313)
  have f717 : G.Pos (G.R v) (G.R (G.R u)) b := G.gpp (G.c f716) (G.d ruv.v1) (G.c f387) (G.c f105) (G.d quv.t2)
  have f721 : G.Pos (G.R w) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvw.v2
  have f724 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl ruw.v1
  have f725 : G.Pos (G.R w) (G.R (G.R u)) b := G.gpp f721 (G.d ruw.v1) (G.c f401) (G.d rvw.u1) (G.c f318)
  have f727 : G.Pos (G.R u) (G.R (G.R w)) (G.R a) := G.gpq (G.d f394) (G.d f116) (G.c f283) (G.c ruw.v2) f333
  have f728 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f284 (G.c ruw.v2) (G.c f136) (G.d f394) f333
  have f737 : G.Pos (G.R f) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rfv.v0
  have f738 : G.Pos (G.R b) (G.R f) (G.R (G.R v)) := G.rotP rfl rfl rfl rfv.u1
  have f739 : G.Pos (G.R f) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rfv.v1
  have f740 : G.Pos (G.R b) (G.R f) v := G.rotP rfl rfl (G.cube v).symm rfv.u2
  have f741 : G.Pos f (G.R f) (G.R (G.R v)) := G.gpp (G.d f431) (G.c rfv.u2) f51 (G.d f468) f426
  have f742 : G.Pos (G.R f) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rfv.v2
  have f744 : G.Pos (G.R (G.R v)) (G.R v) (G.R f) := G.gpq (G.c f461) (G.d f738) (G.d f741) (G.d f497) (G.d rfv.v2)
  have f745 : G.Pos G.O (G.R v) (G.R f) := G.rotP G.RO.symm rfl rfl qfv.o1
  have f747 : G.Pos (G.R v) (G.R f) b := G.gpp (G.c f745) (G.d rfv.u1) (G.c qfv.t2) (G.c f142) (G.d qfv.o2)
  have f748 : G.Pos (G.R v) (G.R f) v := G.gpp (G.c f745) (G.d qfv.t1) (G.c qfv.t2) (G.d nv) (G.d qfv.o2)
  have f754 : G.Pos (G.R f) (G.R (G.R u)) b := G.gpn (G.c f747) f701 (G.c f51) (G.d f702) (G.d qfv.t2)
  have f755 : G.Pos (G.R f) (G.R (G.R b)) f := G.gpp f742 (G.d qfv.t2) f737 (G.c f54) (G.c f748)
  have f759 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R v)) := G.gpn (G.d f744) f701 (G.c f741) (G.d f702) (G.d qfv.t2)
  have f762 : G.Pos v (G.R w) (G.R f) := G.gpq (G.d bfvw.v0) (G.d f740) (G.d f54) (G.d f523) (G.d rfv.v0)
  have f763 : G.Pos (G.R w) (G.R f) b := G.gpp (G.c f762) (G.d rfw.u1) (G.c qfw.t2) (G.d rvw.u1) (G.c bfvw.v0)
  have f767 : G.Pos (G.R f) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl bfvw.v1
  have f769 : G.Pos (G.R f) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rfw.v0
  have f772 : G.Pos (G.R b) (G.R f) w := G.rotP rfl rfl (G.cube w).symm rfw.u2
  have f779 : G.Pos (G.R f) (G.R (G.R b)) (G.R a) := G.gpp f755 (G.c f476) f769 (G.d f50) (G.d qfw.t2)
  have f784 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R b)) := G.gpn f769 f701 f755 (G.d f706) (G.d qfw.t2)
  have f788 : G.Pos (G.R v) (G.R b) (G.R w) := G.rotP rfl rfl rfl rvw.u0
  have f790 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R w)) := G.rotP rfl rfl rfl rvw.v1
  have f794 : G.Pos G.O (G.R w) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qvw.o2
  have f797 : G.Pos (G.R y) (G.R (G.R y)) (G.R a) := G.rotP rfl rfl rfl ta.t0
  have f798 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl ta.t1
  have f799 : G.Pos (G.R y) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm ta.t2
  have f800 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.rotP rfl rfl rfl tb.t0
  have f801 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl tb.t1
  have f802 : G.Pos (G.R y) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm tb.t2
  have f803 : G.Pos (G.R y) (G.R (G.R y)) (G.R u) := G.rotP rfl rfl rfl tu.t0
  have f804 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl tu.t1
  have f806 : G.Pos (G.R y) (G.R (G.R y)) (G.R v) := G.rotP rfl rfl rfl tv.t0
  have f807 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl tv.t1
  have f809 : G.Pos (G.R y) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl tw.t0
  have f810 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl tw.t1
  have f812 : G.Pos (G.R y) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl td.t0
  have f813 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl td.t1
  have f814 : G.Pos (G.R y) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm td.t2
  have f815 : G.Pos (G.R y) (G.R (G.R y)) (G.R e) := G.rotP rfl rfl rfl te.t0
  have f817 : G.Pos (G.R y) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm te.t2
  have f818 : G.Pos (G.R y) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl tf.t0
  have f820 : G.Pos (G.R y) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm tf.t2
  have f823 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f80 (G.d f57) (G.c f70) (G.c f13) (G.c f61)
  have f824 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f13) (G.d hab.t2) f823 (G.d nb) (G.d f57)
  have f825 : G.Pos (G.R b) (G.R (G.R b)) (G.R u) := G.gpp (G.c f13) (G.c f85) f823 f153 (G.d f57)
  have f826 : G.Pos (G.R b) (G.R (G.R b)) (G.R v) := G.gpp (G.c f13) (G.c f102) f823 f154 (G.d f57)
  have f827 : G.Pos (G.R b) (G.R (G.R b)) (G.R w) := G.gpp (G.c f13) (G.c f110) f823 f155 (G.d f57)
  have f828 : G.Pos (G.R b) (G.R (G.R b)) d := G.gpp (G.c f13) (G.c f63) f823 (G.d f67) (G.d f57)
  have f829 : G.Pos (G.R b) (G.R d) G.O := G.gpp f135 (G.d f57) (G.d f249) (G.c f13) f823
  have f830 : G.Pos (G.R b) (G.R (G.R b)) e := G.gpp (G.c f13) (G.c f64) f823 (G.d f68) (G.d f57)
  have f837 : G.Pos (G.R (G.R v)) G.O (G.R b) := G.gpp (G.d f21) (G.d f488) (G.d f504) (G.d f497) (G.d f511)
  have f839 : G.Pos v (G.R b) u := G.gpq (G.d f490) (G.c bufv.u1) f24 (G.d f740) (G.d f748)
  have f841 : G.Pos (G.R (G.R w)) G.O (G.R b) := G.gpp (G.d f26) (G.d f539) (G.d f547) (G.d f682) (G.d f549)
  have f844 : G.Pos (G.R w) (G.R (G.R v)) b := G.gpp (G.c f794) (G.d ruw.v1) (G.c f409) (G.c f143) f31
  have f846 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f340 (G.c f213) f449 (G.c f33) (G.c f331)
  have f847 : G.Pos (G.R d) (G.R (G.R d)) d := G.gpp (G.c f33) (G.d f132) f846 (G.d nd) (G.c f213)
  have f848 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f450 (G.c f33) f251 f340 (G.c f331)
  have f849 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f340 (G.c f829) (G.c f303) (G.c f33) (G.c f331)
  have f857 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f596 (G.c f40) f237 f590 (G.c f583)
  have f866 : G.Pos w (G.R b) u := G.gpq (G.d rfw.v0) (G.c bufw.u1) (G.c bufw.u0) (G.d f772) (G.d f52)
  have f869 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f57
  have f871 : G.Pos (G.R b) (G.R (G.R v)) b := G.gpp (G.d f837) (G.d hab.t2) f501 (G.d nb) (G.d f57)
  have f872 : G.Pos (G.R b) (G.R (G.R w)) b := G.gpp (G.d f841) (G.d hab.t2) f544 (G.d nb) (G.d f57)
  have f876 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f61
  have f877 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f869) (G.d f70) (G.c f80) (G.d f0) (G.d f61)
  have f878 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R u) := G.gpp (G.c f869) (G.c f148) (G.c f80) (G.c f332) (G.d f61)
  have f883 : G.Pos b (G.R b) u := G.gpq hab.t2 (G.c ruv.u2) (G.d f66) (G.d f871) f118
  have f884 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f70
  have f885 : G.Pos (G.R a) (G.R u) (G.R (G.R b)) := G.gpq f85 (G.d f877) (G.d f823) f97 f70
  have f886 : G.Pos (G.R a) (G.R v) (G.R (G.R b)) := G.gpq f102 (G.d f877) (G.d f823) f107 f70
  have f888 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f884 (G.d f70) (G.c f80) (G.c f158) f877
  have f889 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f158) (G.c f148) f888 (G.d f97) (G.d f70)
  have f890 : G.Pos (G.R (G.R a)) a (G.R v) := G.gpp (G.c f158) (G.c f149) f888 (G.d f107) (G.d f70)
  have f891 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f158) (G.c f150) f888 (G.d f112) (G.d f70)
  have f892 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f158) (G.c f114) f888 (G.d f157) (G.d f70)
  have f893 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f158) (G.c f165) f888 (G.d f183) (G.d f70)
  have f894 : G.Pos (G.R (G.R a)) a (G.R f) := G.gpp (G.c f158) (G.c f193) f888 (G.d f205) (G.d f70)
  have f895 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f114 (G.c f296) (G.c f70) (G.d f849) (G.d f249)
  have f896 : G.Pos b (G.R b) v := G.gpq hab.t2 (G.c rvw.u2) f78 (G.d f872) f120
  have f897 : G.Pos v w (G.R b) := G.gpq rvw.u0 (G.d f81) (G.d f896) (G.d lvw.v0) (G.d f78)
  have f898 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f80
  have f899 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R b)) := G.gpq f329 f200 f80 f695 f193
  have f900 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f876) (G.d f80) (G.c f884) (G.d f13) (G.d f869)
  have f901 : G.Pos (G.R (G.R b)) (G.R (G.R u)) (G.R (G.R a)) := G.gpq (G.d f899) (G.d f349) (G.d f80) (G.c f319) (G.d f135)
  have f903 : G.Pos (G.R b) (G.R (G.R b)) v := G.gpp (G.d f900) (G.c f81) f823 (G.d f72) (G.c f62)
  have f904 : G.Pos (G.R b) (G.R (G.R b)) w := G.gpp f903 (G.c f82) f823 (G.d f897) (G.c f81)
  have f905 : G.Pos v (G.R a) (G.R (G.R b)) := G.gpq (G.d f78) (G.d f903) (G.d cv.c3) (G.d f81) (G.d f896)
  have f907 : G.Pos v (G.R v) (G.R (G.R b)) := G.gpq f23 (G.d f903) f905 (G.d f490) (G.d f81)
  have f912 : G.Pos (G.R a) (G.R (G.R b)) w := G.gpq (G.d f823) (G.c lvw.v0) f82 (G.c f905) f81
  have f913 : G.Pos w b (G.R b) := G.gpp (G.d f79) (G.d f904) (G.d cw.c3) (G.d f82) (G.d f912)
  have f914 : G.Pos w (G.R u) (G.R (G.R b)) := G.gpq luw.v1 (G.d f904) (G.d f912) (G.d f314) (G.d f82)
  have f919 : G.Pos (G.R a) (G.R (G.R b)) b := G.gpq (G.d f877) (G.c f78) f83 (G.c f905) f169
  have f921 : G.Pos (G.R u) (G.R v) (G.R (G.R b)) := G.gpm (G.d f825) f307 (G.d f201) (G.c f885) (G.d f85)
  have f923 : G.Pos (G.R u) (G.R (G.R b)) d := G.gpn (G.d rdu.v1) (G.c f885) (G.d f129) (G.d f825) (G.d f85)
  have f925 : G.Pos a (G.R v) (G.R (G.R b)) := G.gpq (G.d f86) (G.c f900) (G.c f898) (G.c f145) (G.d f14)
  have f926 : G.Pos a u (G.R (G.R b)) := G.gpq cu.c1 f925 (G.c f898) (G.d f92) (G.d f86)
  have f927 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f104) f925 (G.c f898) (G.d f304) (G.d f86)
  have f928 : G.Pos a v (G.R (G.R b)) := G.gpq cv.c1 f925 (G.c f898) (G.d f22) (G.d f86)
  have f929 : G.Pos a w (G.R (G.R b)) := G.gpq cw.c1 f925 (G.c f898) lvw.u1 (G.d f86)
  have f930 : G.Pos a d (G.R (G.R b)) := G.gpq f58 f925 (G.c f898) (G.d f160) (G.d f86)
  have f933 : G.Pos b (G.R v) (G.R (G.R b)) := G.gpp (G.c f109) (G.d f898) f86 (G.d f824) f14
  have f935 : G.Pos b d (G.R (G.R b)) := G.gpp rdv.u1 (G.d f898) (G.c f58) f933 f86
  have f936 : G.Pos b e (G.R (G.R b)) := G.gpp rev.u1 (G.d f898) (G.c f59) f933 f86
  have f938 : G.Pos (G.R v) (G.R (G.R b)) u := G.gpp (G.c f925) (G.d ruv.u1) (G.c f933) (G.c f92) (G.c f86)
  have f939 : G.Pos (G.R v) (G.R d) a := G.gpp (G.d f487) (G.c f86) f492 (G.c f925) (G.c f933)
  have f941 : G.Pos (G.R v) (G.R f) a := G.gpp (G.d f737) (G.c f86) f747 (G.c f925) (G.c f933)
  have f943 : G.Pos (G.R v) (G.R (G.R u)) a := G.gpp f702 (G.c f86) f717 f941 f747
  have f944 : G.Pos a (G.R w) (G.R (G.R b)) := G.gpq (G.d f88) (G.c f900) (G.c f898) (G.c f146) (G.d f14)
  have f945 : G.Pos b (G.R w) (G.R (G.R b)) := G.gpp (G.c f113) (G.d f898) f88 (G.d f824) f14
  have f946 : G.Pos b (G.R w) w := G.gpp (G.c f113) (G.c cw.c1) f88 (G.c f913) f14
  have f951 : G.Pos (G.R w) (G.R f) a := G.gpp (G.d f769) (G.c f88) f763 (G.c f944) (G.c f945)
  have f953 : G.Pos (G.R w) (G.R (G.R u)) a := G.gpp f706 (G.c f88) f725 f951 f763
  have f954 : G.Pos (G.R f) (G.R (G.R u)) a := G.gpn (G.c f941) f754 (G.c f90) (G.d f702) (G.c f747)
  have f955 : G.Pos (G.R f) (G.R d) a := G.gpp f365 (G.c f90) f430 f954 f754
  have f957 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq cu.c2 f925 f926 (G.d f185) (G.d f92)
  have f958 : G.Pos a u (G.R (G.R a)) := G.gpp (G.d f92) (G.d f884) f926 (G.c f890) f925
  have f959 : G.Pos a d (G.R (G.R a)) := G.gpq ldu.u0 (G.c f890) f958 (G.d f160) (G.d f92)
  have f961 : G.Pos a (G.R u) (G.R d) := G.gpq (G.d f19) (G.d f939) ldu.u1 (G.d f304) (G.d f92)
  have f963 : G.Pos a u (G.R (G.R u)) := G.gpq luv.u0 (G.d f943) luv.u2 (G.d f92) (G.d f22)
  have f964 : G.Pos a d (G.R (G.R u)) := G.gpq ldu.u0 (G.d f943) f963 (G.d f160) (G.d f92)
  have f965 : G.Pos a e (G.R (G.R u)) := G.gpq leu.u0 (G.d f943) f963 (G.d f191) (G.d f92)
  have f966 : G.Pos u (G.R a) (G.R (G.R b)) := G.gpp f98 (G.c f926) (G.c cu.c2) (G.d f938) f92
  have f967 : G.Pos u (G.R u) (G.R (G.R b)) := G.gpp (G.d f315) (G.c f926) f19 (G.d f938) f92
  have f968 : G.Pos u d (G.R (G.R b)) := G.gpp (G.d bduv.v0) (G.c f926) (G.c ldu.u0) (G.d f938) f92
  have f970 : G.Pos (G.R v) (G.R (G.R u)) u := G.gpp f943 (G.d f98) f392 (G.c f92) (G.c f185)
  have f974 : G.Pos (G.R v) (G.R (G.R b)) f := G.gpp f938 (G.c f174) (G.c f886) (G.d f93) (G.d f98)
  have f975 : G.Pos (G.R v) (G.R w) (G.R (G.R b)) := G.gpn f974 f378 f938 (G.d bfvw.v1) (G.d f93)
  have f981 : G.Pos a (G.R a) (G.R (G.R u)) := G.gpq cu.c2 (G.d f953) f963 (G.d f186) (G.d f94)
  have f982 : G.Pos a (G.R u) (G.R (G.R u)) := G.gpq (G.d f19) (G.d f953) f963 (G.d f305) (G.d f94)
  have f984 : G.Pos a (G.R f) (G.R (G.R b)) := G.gpq (G.d f96) (G.d f884) f926 (G.c f894) f958
  have f987 : G.Pos (G.R (G.R a)) (G.R (G.R u)) a := G.rotP rfl rfl (G.cube a).symm f97
  have f988 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R a) := G.gpp f987 (G.d f97) (G.c f591) (G.c f158) f889
  have f989 : G.Pos (G.R a) (G.R (G.R u)) u := G.gpq (G.d f392) (G.d cu.c2) (G.c f98) (G.c f981) f185
  have f990 : G.Pos u d (G.R (G.R u)) := G.gpq ldu.v0 (G.d f970) (G.d f989) (G.d bduv.v0) f98
  have f991 : G.Pos u e (G.R (G.R u)) := G.gpq leu.v0 (G.d f970) (G.d f989) (G.d beuv.v0) f98
  have f993 : G.Pos (G.R v) (G.R (G.R b)) e := G.gpp f938 (G.c f170) (G.c f886) (G.c beuv.v0) (G.d f98)
  have f998 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl f102
  have f999 : G.Pos a v (G.R (G.R a)) := G.gpp f103 (G.d f884) f928 (G.c f891) f944
  have f1000 : G.Pos a f (G.R (G.R a)) := G.gpq lfv.u0 (G.c f891) f999 f207 f103
  have f1001 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f104) (G.d f884) (G.c f898) (G.c f889) f927
  have f1002 : G.Pos a w (G.R (G.R a)) := G.gpq cw.c1 (G.c f889) f1001 luw.u1 (G.d f104)
  have f1003 : G.Pos a b (G.R d) := G.gpp (G.d f104) (G.c f892) f1001 f961 (G.c f889)
  have f1008 : G.Pos v (G.R (G.R b)) u := G.gpm f24 (G.d cv.c3) f907 (G.d ruv.u0) (G.d f105)
  have f1009 : G.Pos v w (G.R (G.R b)) := G.gpq rvw.u0 f907 (G.d cv.c3) qvw.t1 (G.d f105)
  have f1010 : G.Pos v b (G.R d) := G.gpp (G.d f105) (G.d f500) (G.d cv.c3) (G.d f507) f907
  have f1012 : G.Pos v (G.R d) u := G.gpm f24 f1010 (G.d f507) (G.d ruv.u0) (G.d f105)
  have f1014 : G.Pos v w (G.R d) := G.gpq rvw.u0 (G.d f507) f1010 qvw.t1 (G.d f105)
  have f1021 : G.Pos u (G.R w) (G.R (G.R f)) := G.gpq (G.d f106) (G.d f373) bufv.u2 (G.d f411) (G.d f1012)
  have f1023 : G.Pos u f (G.R (G.R f)) := G.gpq bufv.u0 f1021 bufv.u2 f95 (G.d f106)
  have f1024 : G.Pos (G.R w) (G.R (G.R f)) v := G.gpp (G.c f1021) (G.d f108) f479 (G.c f106) (G.d f99)
  have f1025 : G.Pos (G.R (G.R a)) (G.R (G.R v)) a := G.rotP rfl rfl (G.cube a).symm f107
  have f1026 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R a) := G.gpp f1025 (G.d f107) (G.c f517) (G.c f158) f890
  have f1030 : G.Pos (G.R w) (G.R b) (G.R (G.R f)) := G.gpn f479 f523 f1024 (G.d f110) (G.d f108)
  have f1034 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R v)) := G.rotP rfl rfl rfl f109
  have f1035 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl f110
  have f1037 : G.Pos (G.R b) (G.R (G.R f)) f := G.gpp (G.c f1030) (G.c f65) f436 (G.c rfw.v1) (G.c f110)
  have f1038 : G.Pos b (G.R d) u := G.gpq (G.d f333) (G.c ruv.u0) f111 (G.c f1010) ruv.v0
  have f1040 : G.Pos u w (G.R (G.R b)) := G.gpq ruw.u0 f967 (G.d cu.c3) quw.t1 (G.d f111)
  have f1041 : G.Pos u (G.R u) (G.R (G.R v)) := G.gpq (G.d f111) (G.d f391) ruv.u2 (G.d f334) (G.d f1038)
  have f1043 : G.Pos u f (G.R (G.R v)) := G.gpq ruf.u0 f1041 ruv.u2 quf.t1 (G.d f111)
  have f1044 : G.Pos u w (G.R d) := G.gpq ruw.u0 (G.d f334) (G.d f1038) quw.t1 (G.d f111)
  have f1046 : G.Pos u (G.R u) (G.R (G.R f)) := G.gpq (G.d f111) f1021 ruf.u2 (G.d f316) ruw.u1
  have f1047 : G.Pos u (G.R u) (G.R (G.R w)) := G.gpq (G.d f111) (G.d f412) ruw.u2 (G.d f334) (G.d f1038)
  have f1049 : G.Pos u f (G.R (G.R w)) := G.gpq ruf.u0 f1047 ruw.u2 quf.t1 (G.d f111)
  have f1051 : G.Pos (G.R u) (G.R (G.R v)) v := G.gpp (G.c f1041) (G.c ruv.v0) (G.c ruv.v2) (G.d quv.t1) (G.c f111)
  have f1057 : G.Pos (G.R (G.R a)) (G.R (G.R w)) a := G.rotP rfl rfl (G.cube a).symm f112
  have f1058 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R a) := G.gpp f1057 (G.d f112) (G.c f691) (G.c f158) f891
  have f1059 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R d) := G.gpp f1058 (G.d f354) (G.c f691) (G.d f157) (G.d f112)
  have f1060 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R w)) := G.rotP rfl rfl rfl f113
  have f1061 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f114
  have f1062 : G.Pos (G.R b) (G.R d) a := G.gpq f114 (G.d f900) (G.d f888) f135 f80
  have f1063 : G.Pos (G.R d) a (G.R e) := G.gpn (G.d f210) (G.c f1062) (G.c f216) (G.d f892) (G.d f114)
  have f1064 : G.Pos (G.R a) (G.R (G.R b)) d := G.gpq (G.d f877) (G.d cd.d3) f115 (G.c f957) f158
  have f1065 : G.Pos (G.R a) (G.R (G.R u)) d := G.gpq (G.d f988) (G.d cd.d3) f115 (G.c f981) f158
  have f1068 : G.Pos (G.R (G.R a)) (G.R (G.R b)) d := G.gpp f884 (G.c f115) f877 (G.d f959) (G.c f158)
  have f1069 : G.Pos (G.R (G.R a)) (G.R (G.R u)) d := G.gpp f987 (G.c f115) f988 (G.d f959) (G.c f158)
  have f1070 : G.Pos (G.R (G.R a)) (G.R (G.R v)) d := G.gpp f1025 (G.c f115) f1026 (G.d f959) (G.c f158)
  have f1071 : G.Pos (G.R (G.R a)) (G.R (G.R w)) d := G.gpp f1057 (G.c f115) f1058 (G.d f959) (G.c f158)
  have f1072 : G.Pos d (G.R (G.R b)) e := G.gpm f127 (G.d f1064) (G.d f1068) (G.d lde.v0) (G.d f115)
  have f1077 : G.Pos (G.R (G.R v)) u (G.R a) := G.gpp (G.d ruv.u2) (G.d f675) (G.d f1041) (G.d f118) (G.d ruv.v2)
  have f1078 : G.Pos (G.R (G.R v)) b (G.R d) := G.gpq (G.d ruv.u2) (G.c f555) (G.c f391) (G.d f118) f1077
  have f1081 : G.Pos (G.R a) (G.R d) (G.R (G.R w)) := G.gpp f157 (G.c f120) f287 (G.d f1058) f83
  have f1082 : G.Pos (G.R (G.R w)) u (G.R a) := G.gpp (G.d ruw.u2) (G.c f727) (G.d f1047) (G.d f120) (G.d ruw.v2)
  have f1083 : G.Pos (G.R (G.R w)) b (G.R d) := G.gpq (G.d ruw.u2) (G.d f1081) (G.c f412) (G.d f120) f1082
  have f1088 : G.Pos (G.R (G.R f)) u (G.R a) := G.gpp (G.d ruf.u2) (G.d f533) (G.d f1046) (G.d f122) (G.d ruf.v2)
  have f1089 : G.Pos (G.R (G.R f)) b (G.R d) := G.gpq (G.d ruf.u2) (G.c f519) (G.c f373) (G.d f122) f1088
  have f1090 : G.Pos (G.R (G.R f)) b (G.R e) := G.gpq (G.d ruf.u2) (G.d f534) (G.c f603) (G.d f122) f1088
  have f1092 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f884 (G.d f123) f1068 (G.d f1001) (G.d f959)
  have f1093 : G.Pos (G.R (G.R a)) (G.R (G.R u)) b := G.gpp f987 (G.d f123) f1069 (G.d f1001) (G.d f959)
  have f1094 : G.Pos (G.R (G.R a)) (G.R (G.R v)) b := G.gpp f1025 (G.d f123) f1070 (G.d f1001) (G.d f959)
  have f1095 : G.Pos (G.R (G.R a)) (G.R (G.R w)) b := G.gpp f1057 (G.d f123) f1071 (G.d f1001) (G.d f959)
  have f1098 : G.Pos (G.R (G.R a)) (G.R (G.R u)) e := G.gpp f1093 (G.c f127) f1069 (G.d f139) (G.d f123)
  have f1100 : G.Pos (G.R (G.R a)) (G.R (G.R v)) e := G.gpp f1094 (G.c f127) f1070 (G.d f139) (G.d f123)
  have f1104 : G.Pos b (G.R (G.R a)) u := G.gpq f123 cu.c3 rdu.u0 (G.d f1092) f935
  have f1105 : G.Pos b (G.R (G.R a)) v := G.gpq f123 cv.c3 rdv.u0 (G.d f1092) f935
  have f1106 : G.Pos b (G.R (G.R a)) w := G.gpq f123 cw.c3 rdw.u0 (G.d f1092) f935
  have f1107 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpq (G.d f34) (G.d f1092) f935 (G.d f348) f123
  have f1109 : G.Pos b (G.R d) (G.R (G.R u)) := G.gpq (G.d f34) (G.d f1093) rdu.u2 (G.d f348) f123
  have f1113 : G.Pos (G.R (G.R a)) (G.R (G.R b)) u := G.gpp f884 (G.c f124) f1068 (G.d f958) (G.d f959)
  have f1114 : G.Pos (G.R (G.R a)) (G.R (G.R u)) u := G.gpp f987 (G.c f124) f1069 (G.d f958) (G.d f959)
  have f1115 : G.Pos (G.R (G.R a)) (G.R (G.R v)) u := G.gpp f1025 (G.c f124) f1070 (G.d f958) (G.d f959)
  have f1116 : G.Pos (G.R (G.R a)) (G.R (G.R w)) u := G.gpp f1057 (G.c f124) f1071 (G.d f958) (G.d f959)
  have f1118 : G.Pos u d (G.R (G.R v)) := G.gpq ldu.v0 (G.d f1115) (G.c f1077) (G.d f124) (G.d f167)
  have f1119 : G.Pos u d (G.R (G.R w)) := G.gpq ldu.v0 (G.d f1116) (G.c f1082) (G.d f124) (G.d f167)
  have f1120 : G.Pos u v (G.R (G.R a)) := G.gpq ruv.u0 (G.d f124) (G.d f1104) (G.d bduv.u0) (G.d rdu.u0)
  have f1122 : G.Pos u (G.R b) (G.R (G.R b)) := G.gpq (G.d rdu.v0) (G.d f1113) f968 (G.d f562) (G.d f124)
  have f1123 : G.Pos u (G.R b) (G.R (G.R u)) := G.gpq (G.d rdu.v0) (G.d f1114) f990 (G.d f562) (G.d f124)
  have f1124 : G.Pos u (G.R b) (G.R (G.R v)) := G.gpq (G.d rdu.v0) (G.d f1115) f1118 (G.d f562) (G.d f124)
  have f1125 : G.Pos u (G.R b) (G.R (G.R w)) := G.gpq (G.d rdu.v0) (G.d f1116) f1119 (G.d f562) (G.d f124)
  have f1126 : G.Pos u (G.R d) (G.R (G.R u)) := G.gpq (G.d f39) (G.d f1114) f990 (G.d f350) (G.d f124)
  have f1134 : G.Pos d (G.R (G.R v)) v := G.gpq (G.d f1070) (G.c bduv.u0) f125 (G.c f1118) f124
  have f1137 : G.Pos d (G.R (G.R w)) w := G.gpq (G.d f1071) (G.c bduw.u0) f126 (G.c f1119) f124
  have f1140 : G.Pos (G.R (G.R a)) (G.R (G.R u)) v := G.gpp f987 (G.c f125) f1069 (G.d f999) (G.d f959)
  have f1141 : G.Pos (G.R (G.R a)) (G.R (G.R v)) v := G.gpp f1025 (G.c f125) f1070 (G.d f999) (G.d f959)
  have f1143 : G.Pos v w (G.R (G.R a)) := G.gpq rvw.u0 (G.d f125) (G.d f1105) (G.d bdvw.u0) (G.d rdv.u0)
  have f1146 : G.Pos v (G.R d) (G.R (G.R u)) := G.gpq (G.d f35) (G.d f1140) bduv.u2 (G.d f351) (G.d f125)
  have f1149 : G.Pos v (G.R d) (G.R (G.R v)) := G.gpq (G.d f35) (G.d f1141) (G.d f1134) (G.d f351) (G.d f125)
  have f1158 : G.Pos (G.R (G.R a)) (G.R (G.R w)) w := G.gpp f1057 (G.c f126) f1071 (G.d f1002) (G.d f959)
  have f1159 : G.Pos w (G.R b) (G.R (G.R w)) := G.gpq (G.d rdw.v0) (G.d f1158) (G.d f1137) (G.d f678) (G.d f126)
  have f1165 : G.Pos w (G.R d) (G.R (G.R w)) := G.gpq (G.d f36) (G.d f1158) (G.d f1137) (G.d f353) (G.d f126)
  have f1174 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f135
  have f1175 : G.Pos (G.R b) (G.R (G.R u)) a := G.gpq f303 (G.d f900) f1062 f899 f135
  have f1176 : G.Pos (G.R b) (G.R (G.R v)) a := G.gpq f488 (G.d f900) f1062 (G.c f1034) f135
  have f1177 : G.Pos (G.R b) (G.R (G.R w)) a := G.gpq f539 (G.d f900) f1062 (G.c f1060) f135
  have f1178 : G.Pos (G.R b) (G.R e) a := G.gpq f216 (G.d f900) f1062 f181 f135
  have f1180 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f900 (G.d f349) (G.c f884) (G.d f135) (G.d f80)
  have f1181 : G.Pos (G.R (G.R b)) a (G.R (G.R u)) := G.gpp f900 (G.c f319) f1180 (G.d f899) (G.d f135)
  have f1182 : G.Pos (G.R (G.R b)) a (G.R (G.R v)) := G.gpp f900 (G.c f496) f1180 f1034 (G.d f135)
  have f1183 : G.Pos (G.R (G.R b)) a (G.R (G.R w)) := G.gpp f900 (G.c f541) f1180 f1060 (G.d f135)
  have f1184 : G.Pos (G.R (G.R b)) a (G.R e) := G.gpp f900 (G.c f217) f1180 (G.d f181) (G.d f135)
  have f1185 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R u)) := G.gpp (G.c f823) (G.c f319) (G.c f346) (G.d f899) (G.d f135)
  have f1186 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R v)) := G.gpp (G.c f823) (G.c f496) (G.c f346) f1034 (G.d f135)
  have f1187 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R w)) := G.gpp (G.c f823) (G.c f541) (G.c f346) f1060 (G.d f135)
  have f1188 : G.Pos (G.R (G.R b)) b (G.R (G.R u)) := G.gpp (G.c f824) (G.c f319) (G.d f1107) (G.d f899) (G.d f135)
  have f1189 : G.Pos (G.R (G.R b)) b (G.R (G.R v)) := G.gpp (G.c f824) (G.c f496) (G.d f1107) f1034 (G.d f135)
  have f1190 : G.Pos (G.R (G.R b)) b (G.R (G.R w)) := G.gpp (G.c f824) (G.c f541) (G.d f1107) f1060 (G.d f135)
  have f1191 : G.Pos (G.R (G.R b)) u (G.R (G.R u)) := G.gpp (G.d f1122) (G.c f319) (G.c f327) (G.d f899) (G.d f135)
  have f1192 : G.Pos (G.R (G.R b)) u (G.R (G.R v)) := G.gpp (G.d f1122) (G.c f496) (G.c f327) f1034 (G.d f135)
  have f1193 : G.Pos (G.R (G.R b)) u (G.R (G.R w)) := G.gpp (G.d f1122) (G.c f541) (G.c f327) f1060 (G.d f135)
  have f1195 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R v)) := G.gpp (G.c f825) (G.c f496) (G.c f301) f1034 (G.d f135)
  have f1196 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R w)) := G.gpp (G.c f825) (G.c f541) (G.c f301) f1060 (G.d f135)
  have f1199 : G.Pos (G.R (G.R b)) w (G.R (G.R u)) := G.gpp (G.c f904) (G.c f319) (G.c f543) (G.d f899) (G.d f135)
  have f1202 : G.Pos (G.R (G.R b)) e (G.R (G.R u)) := G.gpp (G.c f830) (G.c f319) (G.c f233) (G.d f899) (G.d f135)
  have f1204 : G.Pos (G.R (G.R b)) v (G.R (G.R v)) := G.gpp (G.c f903) (G.c f496) (G.c f500) f1034 (G.d f135)
  have f1206 : G.Pos (G.R (G.R b)) (G.R v) (G.R (G.R v)) := G.gpp (G.c f826) (G.c f496) (G.c f487) f1034 (G.d f135)
  have f1210 : G.Pos (G.R (G.R b)) d (G.R (G.R v)) := G.gpp (G.c f828) (G.c f496) (G.c f252) f1034 (G.d f135)
  have f1211 : G.Pos (G.R (G.R b)) e (G.R (G.R v)) := G.gpp (G.c f830) (G.c f496) (G.c f233) f1034 (G.d f135)
  have f1214 : G.Pos (G.R (G.R b)) w (G.R (G.R w)) := G.gpp (G.c f904) (G.c f541) (G.c f543) f1060 (G.d f135)
  have f1217 : G.Pos (G.R (G.R b)) e (G.R (G.R w)) := G.gpp (G.c f830) (G.c f541) (G.c f233) f1060 (G.d f135)
  have f1220 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R d)) := G.gpp f319 f849 (G.c f135) f340 (G.c f303)
  have f1222 : G.Pos a (G.R u) (G.R (G.R v)) := G.gpq (G.d f104) (G.d f1176) (G.d f87) (G.c f144) (G.d f14)
  have f1228 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f157
  have f1229 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f1228 (G.d f157) (G.c f848) (G.c f158) f892
  have f1230 : G.Pos a (G.R a) (G.R (G.R v)) := G.gpq hab.t1 (G.d f1025) (G.d f87) (G.d f158) f1001
  have f1231 : G.Pos a (G.R a) (G.R (G.R w)) := G.gpq hab.t1 (G.d f1057) (G.d f89) (G.d f158) f1001
  have f1232 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpp (G.d f158) (G.c f1061) f957 (G.d f1228) (G.d f884)
  have f1233 : G.Pos a (G.R u) (G.R (G.R d)) := G.gpq (G.d f184) (G.d f1228) f1232 (G.c f889) (G.d f158)
  have f1234 : G.Pos a (G.R d) (G.R (G.R u)) := G.gpq (G.d f187) (G.d f987) f981 (G.c f892) (G.d f158)
  have f1235 : G.Pos a (G.R e) (G.R (G.R u)) := G.gpq (G.d f188) (G.d f987) f981 (G.c f893) (G.d f158)
  have f1238 : G.Pos a (G.R d) (G.R (G.R v)) := G.gpq (G.d f187) (G.d f1025) f1230 (G.c f892) (G.d f158)
  have f1239 : G.Pos a (G.R e) (G.R (G.R v)) := G.gpq (G.d f188) (G.d f1025) f1230 (G.c f893) (G.d f158)
  have f1240 : G.Pos a (G.R f) (G.R (G.R v)) := G.gpq (G.d f208) (G.d f1025) f1230 (G.c f894) (G.d f158)
  have f1243 : G.Pos a (G.R d) (G.R (G.R w)) := G.gpq (G.d f187) (G.d f1057) f1231 (G.c f892) (G.d f158)
  have f1247 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f187) (G.d f1228) f1232 (G.c f892) (G.d f158)
  have f1248 : G.Pos a (G.R e) (G.R (G.R d)) := G.gpq (G.d f188) (G.d f1228) f1232 (G.c f893) (G.d f158)
  have f1249 : G.Pos a (G.R f) (G.R (G.R d)) := G.gpq (G.d f208) (G.d f1228) f1232 (G.c f894) (G.d f158)
  have f1252 : G.Pos (G.R a) (G.R (G.R v)) d := G.gpq (G.d f1026) (G.d cd.d3) f115 (G.c f1230) f158
  have f1260 : G.Pos (G.R (G.R a)) (G.R (G.R d)) b := G.gpp f1228 (G.c f83) f1229 (G.d f1001) (G.c f158)
  have f1261 : G.Pos (G.R (G.R a)) (G.R (G.R d)) u := G.gpp f1228 (G.c f167) f1229 (G.d f958) (G.c f158)
  have f1263 : G.Pos (G.R (G.R a)) (G.R (G.R d)) v := G.gpp f1228 (G.c f169) f1229 (G.d f999) (G.c f158)
  have f1269 : G.Pos (G.R (G.R a)) (G.R (G.R d)) f := G.gpp f1228 (G.c f173) f1229 (G.d f1000) (G.c f158)
  have f1271 : G.Pos a d (G.R (G.R v)) := G.gpq f58 f1222 (G.d f87) (G.d f159) (G.d f104)
  have f1273 : G.Pos a d (G.R (G.R d)) := G.gpp (G.d f159) (G.c f1061) f930 f1233 f927
  have f1274 : G.Pos (G.R u) (G.R (G.R d)) d := G.gpp (G.c f1233) (G.d f129) (G.c f285) (G.c f159) (G.c f184)
  have f1275 : G.Pos (G.R u) (G.R (G.R d)) b := G.gpp (G.c f1233) (G.d rdu.u1) f1274 (G.c f104) (G.c f159)
  have f1276 : G.Pos (G.R u) (G.R b) (G.R (G.R d)) := G.gpn f1274 (G.d f144) (G.c f1233) (G.d rdu.v1) (G.c f159)
  have f1286 : G.Pos d (G.R b) (G.R (G.R d)) := G.gpp rdu.v1 (G.c f1273) (G.c f74) (G.d f1274) f159
  have f1312 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq f74 f1247 f1273 (G.d f1062) (G.d f162)
  have f1314 : G.Pos (G.R d) (G.R (G.R d)) b := G.gpp (G.c f1247) (G.c f34) f847 (G.d f1003) (G.c f162)
  have f1315 : G.Pos (G.R d) (G.R (G.R d)) u := G.gpp (G.c f1247) (G.c f39) f847 (G.d ldu.u1) (G.c f162)
  have f1316 : G.Pos (G.R d) (G.R (G.R f)) a := G.gpp f367 (G.c f162) f451 (G.c f1234) f360
  have f1322 : G.Pos (G.R d) (G.R (G.R e)) a := G.gpp f247 (G.c f162) f253 (G.c f1247) f847
  have f1329 : G.Pos (G.R e) (G.R (G.R f)) a := G.gpp f601 (G.c f163) (G.c f467) (G.c f1235) (G.c f372)
  have f1343 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f165
  have f1350 : G.Pos u (G.R b) (G.R (G.R d)) := G.gpq (G.d f77) (G.d f1261) ldu.v2 (G.d f562) (G.d f167)
  have f1356 : G.Pos f (G.R b) (G.R (G.R d)) := G.gpq (G.d f65) (G.d f1269) ldf.v2 (G.d f152) (G.d f173)
  have f1365 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f181
  have f1369 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f183
  have f1370 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R a) := G.gpp f1369 (G.d f183) (G.c f857) (G.c f158) f893
  have f1371 : G.Pos a (G.R a) (G.R (G.R f)) := G.gpq hab.t1 (G.d f1316) (G.d f91) (G.d f187) f1003
  have f1372 : G.Pos a (G.R b) (G.R (G.R f)) := G.gpq (G.d f62) (G.d f1316) f1371 (G.d f1062) (G.d f187)
  have f1373 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpp (G.d f187) (G.c f1343) f957 (G.d f1322) (G.c f1180)
  have f1374 : G.Pos a (G.R u) (G.R (G.R e)) := G.gpq (G.d f184) (G.d f1322) f1373 f961 (G.d f187)
  have f1380 : G.Pos a (G.R e) (G.R (G.R e)) := G.gpq (G.d f188) (G.d f1322) f1373 (G.c f1063) (G.d f187)
  have f1381 : G.Pos a (G.R f) (G.R (G.R e)) := G.gpq (G.d f208) (G.d f1322) f1373 (G.d f955) (G.d f187)
  have f1382 : G.Pos a (G.R f) (G.R (G.R f)) := G.gpq (G.d f208) (G.d f1316) f1371 (G.d f955) (G.d f187)
  have f1383 : G.Pos (G.R a) (G.R (G.R e)) d := G.gpq (G.d f347) (G.d cd.d3) (G.c f132) (G.c f1373) f187
  have f1384 : G.Pos (G.R a) (G.R (G.R f)) d := G.gpq (G.d f519) (G.d cd.d3) (G.c f132) (G.c f1371) f187
  have f1386 : G.Pos (G.R a) (G.R (G.R f)) e := G.gpq (G.d f519) (G.d ce.d3) (G.c lde.v1) (G.c f1371) f187
  have f1387 : G.Pos (G.R d) (G.R (G.R e)) b := G.gpp f1322 (G.c f287) f347 (G.d f1003) (G.c f187)
  have f1391 : G.Pos a (G.R b) (G.R (G.R e)) := G.gpq (G.d f62) f1380 f1373 (G.d f1178) (G.d f188)
  have f1393 : G.Pos (G.R e) (G.R (G.R e)) u := G.gpp (G.c f1380) (G.d leu.v1) (G.c f420) (G.d leu.u1) (G.c f188)
  have f1397 : G.Pos a e (G.R (G.R v)) := G.gpq f59 f1222 (G.d f87) (G.d f189) (G.d f104)
  have f1403 : G.Pos (G.R u) (G.R (G.R e)) e := G.gpp (G.c f1374) (G.c f168) f341 (G.c f189) (G.c f184)
  have f1411 : G.Pos (G.R u) (G.R (G.R e)) f := G.gpp (G.c f1374) (G.d beuf.u1) f1403 (G.d luf.u1) (G.c f189)
  have f1442 : G.Pos (G.R (G.R b)) a (G.R (G.R f)) := G.rotP rfl (G.cube a).symm rfl f193
  have f1443 : G.Pos (G.R (G.R a)) (G.R (G.R e)) f := G.gpp f1369 (G.d f194) (G.c f344) (G.d f1000) f889
  have f1447 : G.Pos f (G.R b) (G.R (G.R e)) := G.gpq f197 (G.d f1443) (G.d f1411) (G.d f152) f194
  have f1449 : G.Pos (G.R (G.R a)) (G.R (G.R e)) v := G.gpp f1369 (G.c f195) f1443 (G.d f999) (G.d f1000)
  have f1454 : G.Pos (G.R (G.R b)) (G.R (G.R f)) b := G.rotP rfl rfl (G.cube b).symm f200
  have f1455 : G.Pos (G.R (G.R b)) (G.R (G.R v)) (G.R (G.R u)) := G.gpq f1034 (G.d f784) (G.d f899) (G.c f739) (G.d f200)
  have f1458 : G.Pos (G.R b) (G.R (G.R e)) u := G.gpp (G.c f1391) (G.c f203) (G.c f1447) (G.d f71) (G.d f76)
  have f1459 : G.Pos (G.R b) (G.R (G.R f)) u := G.gpp (G.c f1372) (G.c f203) f1037 (G.d f71) (G.d f76)
  have f1460 : G.Pos (G.R b) (G.R (G.R d)) b := G.gpp (G.c f1350) (G.d cf.d2) (G.c f1356) (G.c f883) (G.c f203)
  have f1461 : G.Pos (G.R b) (G.R (G.R e)) b := G.gpp f1458 (G.d cf.d2) (G.c f1447) (G.c f883) (G.c f203)
  have f1465 : G.Pos u (G.R (G.R v)) a := G.gpm (G.c f71) f1043 f1124 (G.d luf.u0) (G.d f203)
  have f1466 : G.Pos u (G.R (G.R w)) a := G.gpm (G.c f71) f1049 f1125 (G.d luf.u0) (G.d f203)
  have f1467 : G.Pos u (G.R (G.R f)) a := G.gpm (G.c f71) f1023 (G.d f1459) (G.d luf.u0) (G.d f203)
  have f1472 : G.Pos (G.R (G.R a)) (G.R (G.R f)) a := G.rotP rfl rfl (G.cube a).symm f205
  have f1473 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R a) := G.gpp f1472 (G.d f205) (G.c f456) (G.c f158) f894
  have f1474 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl f209
  have f1475 : G.Pos (G.R (G.R e)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f210
  have f1479 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f216
  have f1480 : G.Pos (G.R (G.R d)) b (G.R (G.R e)) := G.rotP rfl (G.cube b).symm rfl f217
  have f1488 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R b)) := G.gpq (G.c f1461) (G.d f229) (G.c f1365) (G.d f224) (G.c f1387)
  have f1489 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R b) := G.gpp (G.d f1480) (G.d f224) (G.c f247) (G.c f1461) (G.c f1387)
  have f1491 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R a)) := G.gpq f1343 (G.d f349) (G.c f884) (G.c f229) f1180
  have f1492 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R a) := G.gpp f1365 (G.c f346) (G.c f229) (G.c f919) (G.d f1107)
  have f1493 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R u) := G.gpp f1492 (G.c f301) (G.c f229) (G.d f885) (G.c f346)
  have f1494 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R u)) := G.gpp f1492 (G.c f319) (G.c f229) f1185 (G.c f346)
  have f1495 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R v) := G.gpp f1492 (G.c f487) (G.c f229) (G.d f886) (G.c f346)
  have f1496 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R v)) := G.gpp f1492 (G.c f496) (G.c f229) f1186 (G.c f346)
  have f1498 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R w)) := G.gpp f1492 (G.c f541) (G.c f229) f1187 (G.c f346)
  have f1499 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R a) := G.gpp f1479 (G.c f346) (G.c f1220) f1492 (G.c f229)
  have f1501 : G.Pos (G.R (G.R b)) (G.R (G.R e)) d := G.gpp f1365 (G.c f252) (G.c f229) (G.d f935) (G.d f1107)
  have f1505 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R b) := G.gpp f1479 (G.d f135) (G.c f1220) (G.d f1488) (G.c f229)
  have f1507 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R u)) := G.gpp f1479 (G.c f319) (G.c f1220) f1494 (G.c f229)
  have f1508 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R v) := G.gpp f1479 (G.c f487) (G.c f1220) f1495 (G.c f229)
  have f1509 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R v)) := G.gpp f1479 (G.c f496) (G.c f1220) f1496 (G.c f229)
  have f1511 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R w)) := G.gpp f1479 (G.c f541) (G.c f1220) f1498 (G.c f229)
  have f1512 : G.Pos (G.R (G.R b)) (G.R (G.R d)) d := G.gpp f1479 (G.c f252) (G.c f1220) f1501 (G.c f229)
  have f1516 : G.Pos (G.R (G.R e)) a b := G.gpn (G.c f1365) (G.c f1322) (G.c f1387) (G.d f1343) (G.d f229)
  have f1518 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R u)) := G.gpp (G.c f347) (G.c f1494) (G.c f1492) (G.d f258) (G.d f229)
  have f1519 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R v)) := G.gpp (G.c f347) (G.c f1496) (G.c f1492) (G.d f272) (G.d f229)
  have f1520 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R w)) := G.gpp (G.c f347) (G.c f1498) (G.c f1492) (G.d f279) (G.d f229)
  have f1521 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R a) := G.gpn (G.c f1492) (G.c f247) (G.c f347) (G.d f1479) (G.d f229)
  have f1522 : G.Pos (G.R (G.R e)) b (G.R (G.R u)) := G.gpp (G.c f1387) (G.c f1494) (G.c f1365) (G.d f258) (G.d f229)
  have f1523 : G.Pos (G.R (G.R e)) b (G.R (G.R v)) := G.gpp (G.c f1387) (G.c f1496) (G.c f1365) (G.d f272) (G.d f229)
  have f1524 : G.Pos (G.R (G.R e)) b (G.R (G.R w)) := G.gpp (G.c f1387) (G.c f1498) (G.c f1365) (G.d f279) (G.d f229)
  have f1525 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R u)) := G.gpp (G.d f224) (G.c f1494) f1488 (G.d f258) (G.d f229)
  have f1526 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R v)) := G.gpp (G.d f224) (G.c f1496) f1488 (G.d f272) (G.d f229)
  have f1527 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R w)) := G.gpp (G.d f224) (G.c f1498) f1488 (G.d f279) (G.d f229)
  have f1531 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R u) := G.gpn (G.c f1493) (G.c f247) (G.d f257) (G.d f1479) (G.d f229)
  have f1534 : G.Pos (G.R (G.R e)) d (G.R (G.R u)) := G.gpp (G.c f253) (G.c f1494) (G.c f1501) (G.d f258) (G.d f229)
  have f1561 : G.Pos (G.R (G.R b)) (G.R (G.R f)) e := G.gpp f1454 (G.c f233) (G.c f432) (G.d f936) (G.d f1107)
  have f1565 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R v) := G.gpp f1561 (G.c f487) (G.c f432) (G.c f993) (G.c f233)
  have f1566 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R v)) := G.gpp f1561 (G.c f496) (G.c f432) f1211 (G.c f233)
  have f1568 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R w)) := G.gpp f1561 (G.c f541) (G.c f432) f1217 (G.c f233)
  have f1569 : G.Pos (G.R (G.R b)) (G.R (G.R f)) d := G.gpp f1561 (G.c f252) (G.c f432) (G.c f1072) (G.c f233)
  have f1571 : G.Pos e (G.R (G.R u)) (G.R (G.R f)) := G.gpq (G.d f261) (G.d f1561) (G.d f268) (G.c f1202) (G.d f233)
  have f1573 : G.Pos e (G.R (G.R v)) (G.R (G.R f)) := G.gpq (G.d f275) (G.d f1561) (G.d f268) (G.c f1211) (G.d f233)
  have f1575 : G.Pos e (G.R (G.R w)) (G.R (G.R f)) := G.gpq (G.d f282) (G.d f1561) (G.d f268) (G.c f1217) (G.d f233)
  have f1576 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.d f1491) (G.c f895) (G.c f80) f1474 (G.c f234)
  have f1580 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R d)) := G.gpq f545 (G.d f1489) f895 (G.c f1527) f234
  have f1598 : G.Pos (G.R (G.R d)) a b := G.gpn f1480 (G.d f1247) (G.c f1314) (G.d f1475) (G.d f247)
  have f1599 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R a) := G.gpp f1569 (G.c f346) (G.c f432) (G.c f1064) (G.c f252)
  have f1603 : G.Pos d (G.R (G.R v)) (G.R (G.R f)) := G.gpq (G.d f521) (G.d f1569) (G.d f451) (G.c f1210) (G.d f252)
  have f1606 : G.Pos (G.R (G.R u)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f255
  have f1611 : G.Pos (G.R (G.R u)) (G.R (G.R d)) (G.R a) := G.gpp f1606 (G.c f449) (G.c f340) (G.d f1518) (G.c f258)
  have f1612 : G.Pos (G.R (G.R u)) (G.R (G.R d)) b := G.gpp f1606 (G.d f1109) (G.c f340) (G.d f1522) (G.c f258)
  have f1613 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R e)) := G.gpn (G.c f258) (G.c f711) (G.d f1525) (G.d f385) (G.d f303)
  have f1614 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R e)) := G.gpn (G.c f258) (G.c f724) (G.d f1525) (G.d f408) (G.d f303)
  have f1615 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R e)) := G.gpn (G.c f258) (G.c f696) (G.d f1525) (G.d f367) (G.d f303)
  have f1617 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R d)) := G.gpn (G.c f340) f1613 f1606 (G.d f385) (G.c f258)
  have f1619 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R d)) := G.gpn (G.c f340) f1614 f1606 (G.d f408) (G.c f258)
  have f1622 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R d)) := G.gpn (G.c f340) f1615 f1606 (G.d f367) (G.c f258)
  have f1623 : G.Pos (G.R (G.R e)) (G.R (G.R u)) a := G.gpn (G.c f1322) (G.d f1606) f1475 (G.d f258) (G.c f247)
  have f1624 : G.Pos (G.R (G.R e)) (G.R (G.R f)) a := G.gpm f1623 (G.d f265) (G.d f1615) (G.c f1322) (G.d f258)
  have f1625 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R u)) := G.gpm (G.d f258) (G.c f1474) (G.d f355) (G.d f1606) (G.c f247)
  have f1626 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R f)) := G.gpq (G.d f355) (G.d f1615) (G.d f265) f1625 (G.d f258)
  have f1627 : G.Pos (G.R (G.R e)) (G.R (G.R v)) (G.R (G.R d)) := G.gpm (G.d f1606) (G.d f272) (G.d f1613) (G.c f247) (G.d f258)
  have f1628 : G.Pos (G.R (G.R e)) (G.R (G.R w)) (G.R (G.R d)) := G.gpm (G.d f1606) (G.d f279) (G.d f1614) (G.c f247) (G.d f258)
  have f1629 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R d)) := G.gpm (G.d f1606) (G.d f265) (G.d f1615) (G.c f247) (G.d f258)
  have f1630 : G.Pos (G.R (G.R u)) (G.R (G.R f)) a := G.gpn (G.d f1234) (G.c f1571) (G.d f965) (G.d f367) (G.c f261)
  have f1631 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R (G.R f)) := G.gpm (G.d f367) (G.c f1098) (G.d f450) (G.c f1571) (G.c f261)
  have f1632 : G.Pos (G.R (G.R u)) (G.R (G.R f)) b := G.gpn (G.d f1109) (G.c f1571) (G.d reu.u2) (G.d f367) (G.c f261)
  have f1633 : G.Pos (G.R (G.R u)) (G.R (G.R v)) e := G.gpn (G.c f261) (G.c f711) (G.d reu.v2) (G.d f385) (G.d f303)
  have f1635 : G.Pos (G.R (G.R u)) (G.R (G.R v)) u := G.gpn (G.d f1126) f1633 (G.d f991) (G.d f385) (G.c f261)
  have f1640 : G.Pos (G.R (G.R u)) (G.R (G.R f)) v := G.gpn (G.d f1146) (G.c f1571) (G.d beuv.u2) (G.d f367) (G.c f261)
  have f1645 : G.Pos (G.R (G.R f)) (G.R (G.R d)) e := G.rotP rfl rfl (G.cube e).symm f264
  have f1650 : G.Pos (G.R (G.R f)) (G.R a) (G.R (G.R v)) := G.gpq (G.c f1386) (G.d f464) (G.d f1573) (G.c f519) (G.c f268)
  have f1651 : G.Pos (G.R (G.R f)) (G.R a) (G.R (G.R w)) := G.gpq (G.c f1386) (G.d f475) (G.d f1575) (G.c f519) (G.c f268)
  have f1652 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R a) := G.gpp f1645 (G.c f519) (G.c f448) (G.c f1386) (G.c f268)
  have f1655 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R b) := G.gpp f1645 (G.d f429) (G.c f448) (G.d ref.v2) (G.c f268)
  have f1658 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R u) := G.gpp f1645 (G.c f364) (G.c f448) (G.c f382) (G.c f268)
  have f1659 : G.Pos (G.R (G.R f)) (G.R (G.R u)) (G.R (G.R v)) := G.gpq (G.d f1571) (G.d f464) (G.d f1573) (G.c f367) (G.c f268)
  have f1672 : G.Pos (G.R (G.R v)) (G.R (G.R d)) (G.R a) := G.gpp (G.c f1627) (G.c f555) (G.c f514) (G.d f1519) (G.c f272)
  have f1673 : G.Pos (G.R (G.R v)) (G.R (G.R d)) b := G.gpp (G.c f1627) f1078 (G.c f514) (G.d f1523) (G.c f272)
  have f1674 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R (G.R e)) := G.gpn (G.c f272) (G.c f790) (G.d f1526) (G.d f527) (G.d f488)
  have f1676 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R (G.R d)) := G.gpn (G.c f514) f1674 (G.c f1627) (G.d f527) (G.c f272)
  have f1678 : G.Pos (G.R (G.R e)) (G.R (G.R v)) a := G.gpm f1623 (G.d f272) (G.d f1613) (G.c f1322) (G.d f258)
  have f1679 : G.Pos (G.R (G.R e)) (G.R (G.R w)) a := G.gpm f1678 (G.d f279) (G.d f1674) (G.c f1322) (G.d f272)
  have f1680 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R v)) := G.gpq (G.d f355) (G.d f1613) (G.d f272) f1625 (G.d f258)
  have f1681 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R w)) := G.gpq (G.d f355) (G.d f1674) (G.d f279) f1680 (G.d f272)
  have f1682 : G.Pos (G.R (G.R v)) a (G.R (G.R u)) := G.gpp (G.d f1397) (G.c f385) (G.d f1238) (G.c f1633) (G.c f275)
  have f1683 : G.Pos (G.R (G.R v)) (G.R (G.R u)) (G.R (G.R a)) := G.gpq (G.c f1633) (G.d f556) (G.c f1100) (G.c f385) (G.c f275)
  have f1684 : G.Pos (G.R (G.R v)) b (G.R (G.R u)) := G.gpp (G.d rev.u2) (G.c f385) f1078 (G.c f1633) (G.c f275)
  have f1685 : G.Pos (G.R (G.R v)) (G.R (G.R w)) e := G.gpn (G.c f275) (G.c f790) (G.d rev.v2) (G.d f527) (G.d f488)
  have f1690 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R (G.R f)) := G.gpn (G.c f464) f1685 (G.c f1573) (G.d f527) (G.c f275)
  have f1694 : G.Pos (G.R (G.R w)) a (G.R (G.R v)) := G.gpp (G.c f1679) (G.c f527) (G.d f1243) (G.c f1674) (G.c f279)
  have f1695 : G.Pos (G.R (G.R w)) (G.R (G.R d)) (G.R a) := G.gpp (G.c f1628) (G.d f1081) (G.c f550) (G.d f1520) (G.c f279)
  have f1697 : G.Pos (G.R (G.R w)) (G.R (G.R v)) (G.R (G.R a)) := G.gpq (G.c f1674) (G.c f1059) (G.d f1681) (G.c f527) (G.c f279)
  have f1698 : G.Pos (G.R (G.R w)) (G.R (G.R d)) b := G.gpp (G.c f1628) f1083 (G.c f550) (G.d f1524) (G.c f279)
  have f1701 : G.Pos (G.R (G.R w)) b (G.R (G.R v)) := G.gpp (G.d rew.u2) (G.c f527) f1083 (G.c f1685) (G.c f282)
  have f1702 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl f283
  have f1703 : G.Pos (G.R (G.R u)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f284
  have f1706 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R (G.R d)) := G.gpp (G.c f1631) (G.c f286) (G.c f698) f1702 (G.c f591)
  have f1710 : G.Pos b (G.R (G.R u)) a := G.gpq (G.d f482) (G.d f1598) (G.c hab.t1) (G.d f1612) (G.d f295)
  have f1713 : G.Pos (G.R (G.R b)) (G.R (G.R d)) u := G.rotP rfl rfl (G.cube u).symm f303
  have f1714 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R a) := G.gpn (G.c f449) (G.c f711) (G.c f328) (G.d f385) (G.d f303)
  have f1716 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R a) := G.gpn (G.c f449) (G.c f696) (G.c f328) (G.d f367) (G.d f303)
  have f1721 : G.Pos (G.R (G.R d)) b u := G.rotP rfl (G.cube b).symm (G.cube u).symm f319
  have f1722 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R u) := G.gpp (G.d f1694) (G.c f320) (G.c f790) (G.d f1222) (G.c f1176)
  have f1723 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R v) := G.gpp f1722 (G.d f497) (G.c f790) (G.d f410) (G.c f320)
  have f1727 : G.Pos u b (G.R (G.R u)) := G.gpp (G.d f1038) (G.c f1191) (G.d cu.c3) f1126 (G.d f327)
  have f1729 : G.Pos u w (G.R (G.R u)) := G.gpp f1044 (G.c f1191) f1040 f1126 (G.d f327)
  have f1731 : G.Pos u v (G.R (G.R v)) := G.gpp (G.d f1012) (G.c f1192) (G.d f1008) (G.d f391) (G.d f327)
  have f1733 : G.Pos u (G.R (G.R v)) (G.R (G.R d)) := G.gpq (G.d f391) (G.d f1713) (G.d f1315) (G.c f1192) (G.d f327)
  have f1734 : G.Pos u w (G.R (G.R w)) := G.gpp f1044 (G.c f1193) f1040 (G.d f412) (G.d f327)
  have f1735 : G.Pos u (G.R (G.R w)) (G.R (G.R d)) := G.gpq (G.d f412) (G.d f1713) (G.d f1315) (G.c f1193) (G.d f327)
  have f1736 : G.Pos (G.R (G.R a)) (G.R (G.R f)) b := G.gpp (G.c f1631) (G.c f84) (G.c f437) f1093 (G.c f329)
  have f1737 : G.Pos (G.R (G.R a)) (G.R (G.R f)) u := G.gpp (G.c f1631) (G.c f562) (G.c f437) f1114 (G.c f329)
  have f1741 : G.Pos (G.R (G.R d)) (G.R (G.R v)) a := G.gpm (G.d f1703) (G.d f514) (G.d f1617) (G.d f1247) (G.d f340)
  have f1742 : G.Pos (G.R (G.R d)) (G.R (G.R w)) a := G.gpm (G.d f1703) (G.d f550) (G.d f1619) (G.d f1247) (G.d f340)
  have f1743 : G.Pos (G.R (G.R d)) (G.R (G.R f)) a := G.gpm (G.d f1703) (G.d f448) (G.d f1622) (G.d f1247) (G.d f340)
  have f1745 : G.Pos (G.R (G.R f)) (G.R (G.R d)) u := G.rotP rfl rfl (G.cube u).symm f365
  have f1747 : G.Pos (G.R (G.R f)) (G.R (G.R d)) b := G.gpp f1745 f1089 (G.c f448) (G.d ruf.u2) (G.c f373)
  have f1752 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R a) := G.gpn (G.c f555) f1722 (G.d f675) (G.d f527) (G.c f376)
  have f1756 : G.Pos (G.R (G.R d)) v u := G.rotP rfl (G.cube v).symm (G.cube u).symm f385
  have f1757 : G.Pos (G.R (G.R v)) (G.R (G.R u)) (G.R (G.R w)) := G.gpq (G.d f759) (G.d f527) (G.d f767) (G.c f385) (G.c f460)
  have f1758 : G.Pos (G.R (G.R v)) a v := G.gpp (G.c f1465) (G.d f1149) (G.d f1238) (G.d f1731) (G.c f391)
  have f1762 : G.Pos w b (G.R (G.R u)) := G.gpp (G.d ruw.v0) (G.c f1199) (G.d cw.c3) (G.d f400) f914
  have f1763 : G.Pos (G.R (G.R d)) w u := G.rotP rfl (G.cube w).symm (G.cube u).symm f408
  have f1765 : G.Pos (G.R (G.R w)) a w := G.gpp (G.c f1466) (G.d f1165) (G.d f1243) (G.d f1734) (G.c f412)
  have f1769 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f423
  have f1773 : G.Pos (G.R (G.R f)) b (G.R (G.R v)) := G.gpp f1089 (G.c f1566) (G.c f1454) (G.d f464) (G.d f432)
  have f1774 : G.Pos (G.R (G.R f)) b (G.R (G.R w)) := G.gpp f1089 (G.c f1568) (G.c f1454) (G.d f475) (G.d f432)
  have f1784 : G.Pos (G.R (G.R v)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f459
  have f1785 : G.Pos (G.R (G.R v)) a (G.R (G.R f)) := G.gpp (G.c f1741) (G.c f464) (G.d f1238) f1784 (G.c f514)
  have f1787 : G.Pos (G.R (G.R f)) (G.R (G.R w)) a := G.gpm (G.d f1785) (G.d f475) (G.d f1690) (G.c f1316) (G.d f464)
  have f1789 : G.Pos (G.R (G.R f)) (G.R (G.R w)) (G.R (G.R d)) := G.gpm (G.d f1784) (G.d f475) (G.d f1690) (G.c f448) (G.d f464)
  have f1790 : G.Pos b (G.R (G.R v)) v := G.gpq (G.d f494) cv.c3 f105 (G.c f1189) f933
  have f1791 : G.Pos b (G.R (G.R v)) w := G.gpq (G.d f494) cw.c3 rvw.v0 (G.c f1189) f933
  have f1792 : G.Pos (G.R (G.R d)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f496
  have f1794 : G.Pos v w (G.R (G.R v)) := G.gpp f1014 (G.c f1204) f1009 f1149 (G.d f500)
  have f1798 : G.Pos (G.R (G.R d)) w v := G.rotP rfl (G.cube w).symm (G.cube v).symm f527
  have f1799 : G.Pos (G.R (G.R d)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f541
  have f1803 : G.Pos (G.R (G.R b)) (G.R (G.R e)) u := G.rotP rfl rfl (G.cube u).symm f563
  have f1804 : G.Pos (G.R (G.R e)) b u := G.rotP rfl (G.cube b).symm (G.cube u).symm f571
  have f1808 : G.Pos u (G.R (G.R v)) (G.R (G.R e)) := G.gpq (G.d f614) (G.d f1803) (G.d f1393) (G.c f1192) (G.d f580)
  have f1812 : G.Pos (G.R (G.R f)) (G.R (G.R e)) u := G.rotP rfl rfl (G.cube u).symm f600
  have f1815 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R a) := G.gpp f1812 (G.d f534) (G.c f639) f1088 (G.c f603)
  have f1816 : G.Pos (G.R (G.R f)) (G.R (G.R e)) b := G.gpp f1812 f1090 (G.c f639) (G.d ruf.u2) (G.c f603)
  have f1833 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f629
  have f1834 : G.Pos (G.R (G.R v)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f645
  have f1835 : G.Pos (G.R (G.R f)) (G.R (G.R w)) (G.R (G.R e)) := G.gpm (G.d f1834) (G.d f655) (G.d f1690) (G.c f639) (G.d f649)
  have f1836 : G.Pos (G.R (G.R e)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f662
  have f1839 : G.Pos (G.R (G.R b)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f695
  have f1840 : G.Pos (G.R (G.R v)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f702
  have f1843 : G.Pos (G.R (G.R f)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f739
  have f1848 : G.Pos (G.R (G.R f)) w v := G.rotP rfl (G.cube w).symm (G.cube v).symm f767
  have f1851 : G.Pos (G.R (G.R v)) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl f788
  have f1852 : G.Pos (G.R (G.R y)) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl f797
  have f1853 : G.Pos (G.R (G.R y)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f798
  have f1854 : G.Pos (G.R (G.R y)) y (G.R a) := G.rotP rfl (G.cube y).symm rfl f799
  have f1855 : G.Pos (G.R (G.R y)) y (G.R (G.R b)) := G.rotP rfl (G.cube y).symm rfl f800
  have f1856 : G.Pos (G.R (G.R y)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f801
  have f1857 : G.Pos (G.R (G.R y)) y (G.R b) := G.rotP rfl (G.cube y).symm rfl f802
  have f1858 : G.Pos (G.R (G.R y)) y (G.R (G.R u)) := G.rotP rfl (G.cube y).symm rfl f803
  have f1859 : G.Pos (G.R (G.R y)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f804
  have f1861 : G.Pos (G.R (G.R y)) y (G.R (G.R v)) := G.rotP rfl (G.cube y).symm rfl f806
  have f1862 : G.Pos (G.R (G.R y)) y v := G.rotP rfl (G.cube y).symm (G.cube v).symm f807
  have f1864 : G.Pos (G.R (G.R y)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f809
  have f1865 : G.Pos (G.R (G.R y)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f810
  have f1867 : G.Pos (G.R (G.R y)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f812
  have f1868 : G.Pos (G.R (G.R y)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f813
  have f1869 : G.Pos (G.R (G.R y)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f814
  have f1870 : G.Pos (G.R (G.R y)) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl f815
  have f1872 : G.Pos (G.R (G.R y)) y (G.R e) := G.rotP rfl (G.cube y).symm rfl f817
  have f1873 : G.Pos (G.R (G.R y)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f818
  have f1875 : G.Pos (G.R (G.R y)) y (G.R f) := G.rotP rfl (G.cube y).symm rfl f820
  rcases G.gp ma (G.memR ma) my (rne01 na) (Dis.n00 disay) (Dis.n10 disay) with h | h
  · have h1876 := h
    have f1877 : G.Pos (G.R a) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl h1876
    have f1878 : G.Pos (G.R (G.R a)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f1877
    have g1879 : G.Pos a (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp ma (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disad) (Dis.n02 disay) (Dis.n22 disdy) with h | h
      · exfalso
        have f10268 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1232 (G.c f1878) (G.d f158) h (G.d f1228)
        have f10270 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f957 (G.c f1061) f10268 f1232
        have f10274 : G.Pos a (G.R (G.R v)) (G.R (G.R y)) := G.gpm h f1230 (G.d f1741) f10268 f1232
        have f10279 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm h f1373 (G.c f1475) f10268 f1232
        have f10281 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm h f1371 (G.d f1743) f10268 f1232
        have f10361 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f10270) f1855 (G.c f10268) f1853
        have f10363 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R v)) := G.gpq f1854 (G.d f10274) f1861 (G.c f10268) f1853
        have f10365 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R e)) := G.gpq f1854 (G.d f10279) f1870 (G.c f10268) f1853
        have f10378 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f10270) f1499 (G.d f10361) f1061 (G.d f957)
        have f10380 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f10270) f1492 (G.d f10361) f1343 (G.d f957)
        have f10382 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f10270) f1599 (G.d f10361) f1442 (G.d f957)
        have f10383 : G.Pos (G.R (G.R y)) (G.R (G.R a)) (G.R (G.R b)) := G.gpq f1852 (G.d f10270) f1855 (G.d f1878) f1853
        have f10452 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f10274) f1672 (G.d f10363) (G.c f1741) (G.d f1230)
        have f10454 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f10274) (G.d f1519) (G.d f10363) (G.c f1678) (G.d f1230)
        have f10456 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f10274) (G.d f1650) (G.d f10363) f1785 (G.d f1230)
        have f10498 : G.Pos (G.R (G.R e)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f10279) f1521 (G.d f10365) f1475 (G.d f1373)
        have f10499 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f10365) f1624 (G.c f10279) (G.c f1815) (G.d f1373)
        have f10509 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d h) (G.d f10499) (G.d f10281) (G.c f10498) (G.d f10279)
        have f10733 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp (G.d f10361) (G.c f998) (G.d f10383) f1186 (G.c f877)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), h, (G.d f1624), (G.d f1678), (G.c f1343), f10279, (G.c f1785), (G.c f1442), f10281, (G.c f1182), f10274, f10270, (G.d f1629), (G.d f1627), (G.c f1479), (G.d f10498), (G.c f1784), (G.c f1769), (G.c f10509), (G.c f1509), (G.d f10452), (G.d f10378), (G.c f1834), (G.c f1833), f10499, (G.c f1496), (G.d f10454), (G.d f10380), (G.c f1566), (G.d f10456), (G.d f10382), (G.d f10733)⟩
      · exact h
    have f1880 : G.Pos (G.R a) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g1879
    have f1881 : G.Pos (G.R (G.R a)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f1880
    have g1882 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := by
      rcases G.gp ma (G.memR (G.memR me)) (G.memR (G.memR my)) (Dis.n02 disae) (Dis.n02 disay) (Dis.n22 disey) with h | h
      · exfalso
        have f9699 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1373 (G.c f1878) (G.d f158) h (G.d f1369)
        have f9700 : G.Pos a (G.R (G.R y)) b := G.gpn (G.c f1516) f9699 hab.t1 h f1373
        have f9701 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f957 (G.c f1343) f9699 f1373
        have f9702 : G.Pos a (G.R (G.R y)) u := G.gpn leu.u2 f9699 cu.c2 h f1373
        have f9704 : G.Pos a (G.R (G.R y)) v := G.gpn lev.u2 f9699 cv.c2 h f1373
        have f9706 : G.Pos a (G.R (G.R y)) w := G.gpn lew.u2 f9699 cw.c2 h f1373
        have f9723 : G.Pos (G.R (G.R y)) b (G.R (G.R e)) := G.gpq f1856 (G.d h) f1870 (G.c f9700) f1853
        have f9793 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f9701) f1855 (G.c f9699) f1853
        have f9798 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1480) (G.d f9700) (G.c f9723) (G.d f1598) (G.d f1516)
        have f9806 : G.Pos (G.R (G.R b)) (G.R (G.R y)) u := G.gpp (G.c f9701) (G.d f966) (G.d f9793) (G.d f926) (G.d f957)
        have f9807 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.gpp (G.c f9701) (G.d f905) (G.d f9793) (G.d f928) (G.d f957)
        have f9808 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.gpp (G.c f9701) (G.c f912) (G.d f9793) (G.d f929) (G.d f957)
        have f9831 : G.Pos u (G.R (G.R y)) b := G.gpm (G.d cu.c1) (G.d f9806) (G.d f9702) (G.d cu.c3) (G.c f926)
        have f9832 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f9702) ruv.u0 (G.d luv.u0) f9831 (G.d cu.c1)
        have f9833 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f9702) ruw.u0 (G.d luw.u0) f9831 (G.d cu.c1)
        have f9834 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldu.u2) f9831 (G.d f1721) (G.d f9702) (G.d cu.c1)
        have f9850 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpp (G.c f9832) (G.c g1879) (G.c f9704) (G.d f9834) (G.c f9702)
        have f9852 : G.Pos (G.R (G.R y)) w (G.R (G.R d)) := G.gpp (G.c f9833) (G.c g1879) (G.c f9706) (G.d f9834) (G.c f9702)
        have f9870 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d cv.c1) (G.d f9807) (G.d f9704) (G.d cv.c3) (G.c f928)
        have f9871 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f9704) rvw.u0 (G.d lvw.u0) f9870 (G.d cv.c1)
        have f9898 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d cw.c1) (G.d f9808) (G.d f9706) (G.d cw.c3) (G.c f929)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨f9700, f9706, f9704, f9702, g1879, cw.c1, cv.c1, cu.c1, (G.c f1598), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f9898), (G.c f9870), (G.c f9831), (G.d f9798), (G.c f9871), (G.c f9833), f9852, (G.c f9832), f9850, (G.d f9834), (G.c rvw.u0), (G.c ruw.u0), (G.c f1799), (G.c ruv.u0), (G.c f1792), (G.c f1721), (G.c buvw.u0), (G.c f1798), (G.c f1763), (G.c f1756)⟩
      · exact h
    have g1885 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := by
      rcases G.gp ma (G.memR (G.memR mf)) (G.memR (G.memR my)) (Dis.n02 disaf) (Dis.n02 disay) (Dis.n22 disfy) with h | h
      · exfalso
        have f9187 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1371 (G.c f1878) (G.d f158) h (G.d f1472)
        have f9188 : G.Pos a (G.R (G.R y)) b := G.gpn (G.d f91) f9187 hab.t1 h f1371
        have f9189 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f957 (G.c f1442) f9187 f1371
        have f9190 : G.Pos a (G.R (G.R y)) u := G.gpn (G.d f1467) f9187 cu.c2 h f1371
        have f9191 : G.Pos a (G.R (G.R y)) v := G.gpn lfv.u2 f9187 cv.c2 h f1371
        have f9193 : G.Pos a (G.R (G.R y)) w := G.gpn lfw.u2 f9187 cw.c2 h f1371
        have f9209 : G.Pos (G.R (G.R y)) b (G.R (G.R f)) := G.gpq f1856 (G.d h) f1873 (G.c f9188) f1853
        have f9279 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f9189) f1855 (G.c f9187) f1853
        have f9282 : G.Pos b u (G.R (G.R y)) := G.gpq (G.c ruf.u2) (G.d f9188) (G.c f9209) (G.c cu.c1) f91
        have f9284 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1747) (G.d f9188) (G.c f9209) (G.d f1598) f91
        have f9293 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.gpp (G.c f9189) (G.d f905) (G.d f9279) (G.d f928) (G.d f957)
        have f9294 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.gpp (G.c f9189) (G.c f912) (G.d f9279) (G.d f929) (G.d f957)
        have f9310 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f9190) ruv.u0 (G.d luv.u0) (G.c f9282) (G.d cu.c1)
        have f9311 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f9190) ruw.u0 (G.d luw.u0) (G.c f9282) (G.d cu.c1)
        have f9312 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldu.u2) (G.c f9282) (G.d f1721) (G.d f9190) (G.d cu.c1)
        have f9326 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpp (G.c f9310) (G.c g1879) (G.c f9191) (G.d f9312) (G.c f9190)
        have f9330 : G.Pos (G.R (G.R y)) w (G.R (G.R d)) := G.gpp (G.c f9311) (G.c g1879) (G.c f9193) (G.d f9312) (G.c f9190)
        have f9336 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d cv.c1) (G.d f9293) (G.d f9191) (G.d cv.c3) (G.c f928)
        have f9337 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f9191) rvw.u0 (G.d lvw.u0) f9336 (G.d cv.c1)
        have f9360 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d cw.c1) (G.d f9294) (G.d f9193) (G.d cw.c3) (G.c f929)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨f9188, f9193, f9191, f9190, g1879, cw.c1, cv.c1, cu.c1, (G.c f1598), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f9360), (G.c f9336), (G.d f9282), (G.d f9284), (G.c f9337), (G.c f9311), f9330, (G.c f9310), f9326, (G.d f9312), (G.c rvw.u0), (G.c ruw.u0), (G.c f1799), (G.c ruv.u0), (G.c f1792), (G.c f1721), (G.c buvw.u0), (G.c f1798), (G.c f1763), (G.c f1756)⟩
      · exact h
    have f1886 : G.Pos (G.R a) y f := G.rotP rfl (G.cube y).symm (G.cube f).symm g1885
    have f1887 : G.Pos a (G.R (G.R y)) (G.R (G.R u)) := G.gpp (G.c f1878) (G.d f1630) g1885 (G.d f987) (G.d f1472)
    have f1888 : G.Pos (G.R (G.R a)) (G.R y) (G.R f) := G.rotP rfl rfl rfl f1886
    have f1889 : G.Pos (G.R a) y u := G.gpp (G.c h1876) (G.c luf.v0) f1886 (G.d cu.c2) (G.d cf.d3)
    have f1890 : G.Pos (G.R (G.R a)) (G.R y) (G.R u) := G.gpp (G.c f1877) (G.d f312) f1888 (G.d f97) (G.d f205)
    have g1891 : G.Pos b (G.R (G.R y)) (G.R (G.R u)) := by
      rcases G.gp mb (G.memR (G.memR mu)) (G.memR (G.memR my)) (Dis.n02 disbu) (Dis.n02 disby) (Dis.n22 disuy) with h | h
      · exfalso
        have f8767 : G.Pos (G.R b) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm h
        have f8768 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R a) := G.gpq (G.d f1887) (G.c f482) (G.d f981) (G.c h) (G.c f1710)
        have f8771 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R y)) := G.gpp (G.d f1181) (G.c h) (G.d f1188) (G.d f1887) (G.c f1710)
        have f8783 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp f1630 (G.c h) f1632 (G.d f1887) (G.c f1710)
        have f8784 : G.Pos (G.R (G.R y)) b a := G.gpq f1856 (G.c f1887) f1853 (G.d h) f1858
        have f8785 : G.Pos (G.R (G.R y)) b (G.R (G.R b)) := G.gpq f1856 (G.d f8771) f1855 (G.d h) f1858
        have f8788 : G.Pos (G.R (G.R y)) b (G.R (G.R f)) := G.gpq f1856 (G.d f8783) f1873 (G.d h) f1858
        have f8790 : G.Pos u y a := G.gpq (G.d f1889) (G.c f71) (G.c cu.c2) (G.c f8767) (G.d f77)
        have f8792 : G.Pos u b y := G.gpn f8790 (G.d f883) (G.c f8767) (G.d cu.c1) (G.c f71)
        have f8795 : G.Pos u v y := G.gpn f8790 (G.d f839) (G.c f8767) (G.d luv.u0) (G.c f71)
        have f8797 : G.Pos u w y := G.gpn f8790 (G.d f866) (G.c f8767) (G.d luw.u0) (G.c f71)
        have f8800 : G.Pos u y (G.R (G.R d)) := G.gpp (G.c f8767) (G.c ldu.u2) f8790 f1350 (G.c f71)
        have f8811 : G.Pos (G.R (G.R y)) (G.R a) a := G.gpq f1854 (G.c f1887) f1853 (G.c f8768) f1858
        have f8897 : G.Pos (G.R (G.R f)) (G.R (G.R y)) v := G.gpp (G.d f8788) (G.c f1640) (G.c f8783) f1843 (G.c f1632)
        have f8902 : G.Pos a (G.R (G.R y)) u := G.gpp (G.d f8784) cu.c2 (G.d f8811) cu.c1 hab.t1
        have f8903 : G.Pos a (G.R (G.R y)) v := G.gpp (G.d f8784) cv.c2 (G.d f8811) cv.c1 hab.t1
        have f8904 : G.Pos a (G.R (G.R y)) w := G.gpp (G.d f8784) cw.c2 (G.d f8811) cw.c1 hab.t1
        have f8905 : G.Pos a b y := G.gpq (G.d f8784) h1876 (G.d f1853) hab.t1 (G.d f8811)
        have f8907 : G.Pos b u (G.R (G.R y)) := G.gpq cu.c3 (G.c f8784) (G.c f8785) (G.c cu.c1) (G.d f898)
        have f8908 : G.Pos b v (G.R (G.R y)) := G.gpq cv.c3 (G.c f8784) (G.c f8785) (G.c cv.c1) (G.d f898)
        have f8909 : G.Pos b w (G.R (G.R y)) := G.gpq cw.c3 (G.c f8784) (G.c f8785) (G.c cw.c1) (G.d f898)
        have f8910 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1174) (G.c f8784) (G.c f8785) (G.d f1598) (G.d f898)
        have f8914 : G.Pos b y v := G.gpn f8908 (G.c f8905) (G.c cv.c1) (G.d f1856) (G.c f8784)
        have f8916 : G.Pos b y w := G.gpn f8909 (G.c f8905) (G.c cw.c1) (G.d f1856) (G.c f8784)
        have f8918 : G.Pos b y (G.R (G.R d)) := G.gpn f8910 (G.c f8905) (G.d f1598) (G.d f1856) (G.c f8784)
        have f8959 : G.Pos u (G.R (G.R y)) v := G.gpp (G.c f8907) f8795 (G.d f1859) ruv.u0 f8792
        have f8960 : G.Pos u (G.R (G.R y)) w := G.gpp (G.c f8907) f8797 (G.d f1859) ruw.u0 f8792
        have f8961 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1721) (G.c f8907) f8800 f8792
        have f8971 : G.Pos y (G.R (G.R d)) v := G.gpp (G.c f8800) (G.c f8914) (G.c f8918) (G.d f8795) (G.d f8792)
        have f8979 : G.Pos y (G.R (G.R d)) w := G.gpp (G.c f8800) (G.c f8916) (G.c f8918) (G.d f8797) (G.d f8792)
        have f8990 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f8959) (G.d f8971) (G.c f1756) (G.d f1862) (G.c f8795)
        have f8995 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f8960) (G.d f8979) (G.c f1763) (G.d f1865) (G.c f8797)
        have f9131 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f8897) rvw.u0 (G.d f1848) (G.c f8908) (G.d f1843)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.d f8784), f8904, f8903, f8902, g1879, cw.c1, cv.c1, cu.c1, (G.c f1598), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f8909), (G.d f8908), (G.d f8907), (G.d f8910), (G.c f9131), (G.c f8960), (G.d f8995), (G.c f8959), (G.d f8990), (G.d f8961), (G.c rvw.u0), (G.c ruw.u0), (G.c f1799), (G.c ruv.u0), (G.c f1792), (G.c f1721), (G.c buvw.u0), (G.c f1798), (G.c f1763), (G.c f1756)⟩
      · exact h
    have f1892 : G.Pos (G.R b) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm g1891
    have f1895 : G.Pos (G.R (G.R u)) w (G.R (G.R y)) := G.gpq (G.d luw.u2) (G.d g1891) (G.d f1887) (G.d f1762) (G.c f1710)
    have f1896 : G.Pos (G.R (G.R u)) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f1703 (G.d g1891) (G.d f1887) f1612 (G.c f1710)
    have f1898 : G.Pos (G.R (G.R b)) (G.R y) (G.R u) := G.rotP rfl rfl rfl f1892
    have f1899 : G.Pos u (G.R u) y := G.gpq f20 (G.d f1892) (G.d f1889) (G.c f302) (G.d f77)
    have f1904 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R e)) := G.gpn (G.d f1475) (G.c f1896) (G.c f1606) (G.d g1879) (G.d f1703)
    have f1906 : G.Pos (G.R u) (G.R (G.R v)) (G.R y) := G.gpq f713 (G.d f1898) (G.d f1890) (G.c f1195) (G.d f878)
    have f1907 : G.Pos (G.R u) (G.R (G.R w)) (G.R y) := G.gpq f728 (G.d f1898) (G.d f1890) (G.c f1196) (G.d f878)
    have g1927 : G.Pos b (G.R (G.R y)) w := by
      rcases G.gp mb mw (G.memR (G.memR my)) (Dis.n00 disbw) (Dis.n02 disby) (Dis.n02 diswy) with h | h
      · exfalso
        have f8262 : G.Pos b a (G.R (G.R y)) := G.gpm h f1710 (G.c cw.c1) g1891 (G.c f1762)
        have f8263 : G.Pos b v (G.R (G.R y)) := G.gpq (G.c rvw.u0) f8262 h (G.c cv.c1) (G.c cw.c1)
        have f8264 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1799) f8262 h (G.d f1598) (G.c cw.c1)
        have f8278 : G.Pos b u (G.R (G.R y)) := G.gpm h (G.c f1727) (G.c ruw.u0) g1891 (G.c f1762)
        have f8281 : G.Pos w a (G.R (G.R y)) := G.gpn (G.c f1895) (G.d cw.c1) (G.c h) (G.c luw.u2) f1762
        have f8282 : G.Pos w v (G.R (G.R y)) := G.gpp (G.c lvw.u0) (G.c h) (G.d rvw.u0) f8281 (G.d cw.c1)
        have f8283 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldw.u2) (G.c h) (G.d f1799) f8281 (G.d cw.c1)
        have f8297 : G.Pos w u (G.R (G.R y)) := G.gpn (G.c f1895) (G.d ruw.u0) (G.c h) (G.c f1729) f1762
        have f8337 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f8262) (G.d f158) (G.c f1878) hab.t1 f1001
        have f8338 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f8262) cu.c2 f8337 cu.c1 hab.t1
        have f8339 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f8262) cv.c2 f8337 cv.c1 hab.t1
        have f8419 : G.Pos v u (G.R (G.R y)) := G.gpp (G.c luv.u0) (G.c f8263) (G.d ruv.u0) (G.d f8339) (G.d cv.c1)
        have f8420 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldv.u2) (G.c f8263) (G.d f1792) (G.d f8339) (G.d cv.c1)
        have f8424 : G.Pos (G.R (G.R d)) (G.R (G.R y)) u := G.gpq (G.d g1879) f1721 (G.d ldu.u2) (G.c f8264) f1598
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f8262), (G.c f8281), f8339, f8338, g1879, cw.c1, cv.c1, cu.c1, (G.c f1598), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d h), (G.d f8263), (G.d f8278), (G.d f8264), (G.d f8282), (G.d f8297), (G.d f8283), (G.d f8419), (G.d f8420), (G.c f8424), (G.c rvw.u0), (G.c ruw.u0), (G.c f1799), (G.c ruv.u0), (G.c f1792), (G.c f1721), (G.c buvw.u0), (G.c f1798), (G.c f1763), (G.c f1756)⟩
      · exact h
    have f1928 : G.Pos (G.R b) y (G.R w) := G.rotP rfl (G.cube y).symm rfl g1927
    have f1929 : G.Pos b (G.R (G.R y)) (G.R (G.R b)) := G.gpp g1891 cw.c3 g1927 (G.c f1188) (G.c f1762)
    have f1933 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl f1928
    have f1934 : G.Pos (G.R b) y b := G.gpp f1892 f113 f1928 (G.c f883) (G.c f397)
    have f1938 : G.Pos (G.R (G.R b)) (G.R y) (G.R b) := G.gpp f1898 f1060 f1933 (G.c f825) f1196
    have f1940 : G.Pos (G.R (G.R w)) (G.R y) (G.R b) := G.gpq (G.d f1933) (G.c f321) (G.d f1060) (G.c f1907) (G.d f1196)
    have g1942 : G.Pos b d y := by
      rcases G.gp mb md my (Dis.n00 disbd) (Dis.n00 disby) (Dis.n00 disdy) with h | h
      · exact h
      · exfalso
        have f8206 : G.Pos b a y := G.gpm (G.d f1934) (G.c f58) f14 h cd.d2
        have f8224 : G.Pos d y a := G.gpm (G.c cd.d3) (G.d h) (G.d f1880) (G.d f58) (G.d cd.d1)
        have fx : G.Pos y a b := G.gpq ta.t0 (G.c h) tb.t0 (G.c f8224) td.t0
        exact G.absurd fx (G.d f8206)
    have f1943 : G.Pos (G.R b) (G.R d) (G.R y) := G.rotP rfl rfl rfl g1942
    have f1944 : G.Pos b (G.R u) y := G.gpq rdu.u1 (G.d f1934) g1942 (G.c f101) cd.d2
    have f1950 : G.Pos y b (G.R a) := G.gpq tb.t0 (G.c f1880) ta.t1 (G.d g1942) td.t0
    have f1951 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1943
    have f1958 : G.Pos (G.R y) (G.R b) (G.R (G.R a)) := G.gpp (G.d f1943) (G.c ta.t2) (G.c tb.t1) (G.c f1881) (G.c td.t1)
    have f1959 : G.Pos (G.R u) y v := G.gpp (G.c f1899) (G.c ruv.v0) (G.c f1944) (G.d quv.t1) (G.c f111)
    have f1970 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f1479 (G.d f1929) f1951 f1365 f1174
    have f1971 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f1769 (G.d f1929) f1951 f1454 f1174
    have f1972 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R v)) := G.gpn f1741 (G.c f1951) (G.c f1509) (G.d g1879) (G.d f1061)
    have f1973 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R w)) := G.gpn f1742 (G.c f1951) (G.c f1511) (G.d g1879) (G.d f1061)
    have f1974 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R f)) := G.gpn f1743 (G.c f1951) (G.c f1769) (G.d g1879) (G.d f1061)
    have f1975 : G.Pos (G.R (G.R y)) (G.R (G.R b)) a := G.gpq f1855 (G.c g1879) f1853 (G.d f1951) f1867
    have f1994 : G.Pos (G.R (G.R y)) (G.R (G.R v)) a := G.gpq f1861 (G.c g1879) f1853 (G.c f1972) f1867
    have f1995 : G.Pos (G.R (G.R y)) (G.R (G.R w)) a := G.gpq f1864 (G.c g1879) f1853 (G.c f1973) f1867
    have g1996 : G.Pos b (G.R d) y := by
      rcases G.gp mb (G.memR md) my (Dis.n01 disbd) (Dis.n00 disby) (Dis.n10 disdy) with h | h
      · exact h
      · exfalso
        have f7819 : G.Pos (G.R b) (G.R y) (G.R (G.R d)) := G.rotP rfl rfl rfl h
        have f7846 : G.Pos (G.R b) (G.R y) a := G.gpq (G.c f1958) (G.c f1312) (G.d f888) f7819 f895
        have f7847 : G.Pos (G.R b) (G.R y) (G.R a) := G.gpq (G.c f1958) (G.c f296) (G.c f70) f7819 f895
        have f7848 : G.Pos (G.R b) (G.R y) b := G.gpp f7819 (G.d hab.t2) f7847 f1460 (G.c f296)
        have f7858 : G.Pos (G.R b) y (G.R (G.R d)) := G.gpp (G.d tb.t1) f1460 f1934 f7819 f7848
        have f7859 : G.Pos (G.R b) (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f800) f7858 f7819 (G.d f1857) (G.d tb.t1)
        have f7860 : G.Pos (G.R (G.R d)) (G.R y) a := G.gpn (G.d f1312) (G.d f813) (G.d g1879) (G.d f7819) (G.c f7859)
        have f7861 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpm (G.d f7819) (G.c f1951) (G.c f1505) (G.d f813) (G.c f7859)
        have f7864 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpm (G.d f7819) f1973 (G.d f1580) (G.d f813) (G.c f7859)
        have f7865 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpm (G.d f7819) f1904 (G.c f1489) (G.d f813) (G.c f7859)
        have f7866 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f7819) f1974 (G.c f1655) (G.d f813) (G.c f7859)
        have f8028 : G.Pos a (G.R (G.R a)) (G.R y) := G.gpq (G.c f888) (G.d f7860) (G.d f7846) (G.d f1228) f1312
        have f8031 : G.Pos a (G.R (G.R y)) (G.R b) := G.gpn (G.d f7846) (G.c f1878) (G.c f888) (G.d f799) f8028
        have f8032 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f7846) (G.d f1975) (G.c f900) (G.d f799) f8031
        have f8035 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f7846) (G.d f1995) (G.d f1177) (G.d f799) f8031
        have f8036 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f7846) g1882 f1391 (G.d f799) f8031
        have f8037 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f7846) g1885 f1372 (G.d f799) f8031
        have f8043 : G.Pos (G.R y) (G.R a) (G.R (G.R b)) := G.gpp (G.c f7847) (G.c tb.t2) (G.c ta.t1) (G.c f1938) (G.c tb.t1)
        have f8047 : G.Pos (G.R y) (G.R a) (G.R (G.R w)) := G.gpp (G.c f7847) (G.c tw.t2) (G.c ta.t1) (G.c f1940) (G.c tb.t1)
        have f8114 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f7861) f1492 (G.d f8043) f1479 f1499
        have f8115 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f7861) f1599 (G.d f8043) f1769 f1499
        have f8122 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f7864) (G.d f1520) (G.d f8047) (G.c f1628) f1695
        have f8123 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f7864) (G.d f1651) (G.d f8047) (G.c f1789) f1695
        have f8125 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1833) (G.c f7865) f1629 (G.d f8114) (G.d f1479)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1475), (G.d f1743), (G.d f1742), (G.c f1061), (G.d f7860), (G.d f1624), (G.d f1679), (G.c f1343), f8036, (G.d f1787), (G.c f1442), f8037, (G.c f1183), f8035, f8032, (G.d f1629), (G.d f1628), (G.c f1479), f7865, (G.d f1789), (G.c f1769), f7866, (G.c f1511), f7864, f7861, (G.d f1835), (G.c f1833), f8125, (G.c f1498), (G.d f8122), (G.d f8114), (G.c f1568), (G.d f8123), (G.d f8115), (G.d f1933)⟩
    have f1997 : G.Pos (G.R b) (G.R (G.R d)) (G.R y) := G.rotP rfl rfl rfl g1996
    have f2000 : G.Pos (G.R (G.R b)) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl f1997
    have g2005 : G.Pos b (G.R (G.R d)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR my) (Dis.n02 disbd) (Dis.n01 disby) (Dis.n21 disdy) with h | h
      · exact h
      · exfalso
        have f7304 : G.Pos (G.R b) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm h
        have f7305 : G.Pos (G.R (G.R d)) a (G.R y) := G.gpp f1598 (G.c f1997) (G.d f1312) (G.d h) (G.c f1460)
        have f7306 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1174) f7305 (G.d h) (G.d f1061) f1598
        have f7308 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R v)) := G.gpm (G.c f1673) f7305 (G.d h) f1741 f1598
        have f7310 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpm f1480 f7305 (G.d h) (G.d f1475) f1598
        have f7311 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpm (G.c f1747) f7305 (G.d h) f1743 f1598
        have f7312 : G.Pos (G.R (G.R d)) b (G.R (G.R y)) := G.gpq f1598 (G.d f813) (G.d g1879) (G.d h) f7305
        have f7320 : G.Pos (G.R y) (G.R (G.R b)) b := G.gpp (G.c f7306) (G.c tb.t0) (G.c tb.t2) (G.c h) (G.c td.t2)
        have f7326 : G.Pos (G.R y) (G.R (G.R e)) b := G.gpp (G.c f7310) (G.c tb.t0) (G.c te.t2) (G.c h) (G.c td.t2)
        have f7329 : G.Pos (G.R (G.R b)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f7304
        have f7330 : G.Pos d (G.R (G.R y)) a := G.gpq (G.d f7304) (G.c f930) (G.c f74) (G.c f2000) (G.d f828)
        have f7338 : G.Pos d (G.R (G.R y)) b := G.gpq (G.d f7304) (G.c f935) (G.c cd.d2) (G.c f2000) (G.d f828)
        have f7339 : G.Pos d (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f7304) (G.d f1512) f1286 (G.c f2000) (G.d f828)
        have f7343 : G.Pos (G.R (G.R y)) a (G.R b) := G.gpq f1853 (G.c f7304) f1857 (G.c f7330) f1868
        have f7344 : G.Pos (G.R (G.R y)) b (G.R b) := G.gpq f1856 (G.c f7304) f1857 (G.c f7338) f1868
        have f7345 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R b) := G.gpq f1855 (G.c f7304) f1857 (G.d f2000) f1868
        have f7349 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R b) := G.gpq f1867 (G.c f7304) f1857 (G.c f7339) f1868
        have f7354 : G.Pos a (G.R y) (G.R (G.R a)) := G.gpp (G.d f799) (G.d f1228) (G.c f7305) (G.c f1878) g1879
        have f7355 : G.Pos a (G.R (G.R d)) y := G.gpm (G.d f1853) (G.c f7305) g1879 (G.d ta.t0) (G.d f799)
        have f7356 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpn (G.d td.t2) (G.d f1061) (G.c f7355) f7306 f7305
        have f7358 : G.Pos (G.R (G.R d)) (G.R (G.R v)) y := G.gpn (G.d td.t2) f1741 (G.c f7355) f7308 f7305
        have f7360 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d td.t2) (G.d f1475) (G.c f7355) f7310 f7305
        have f7361 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d td.t2) f1743 (G.c f7355) f7311 f7305
        have f7362 : G.Pos (G.R y) (G.R b) a := G.gpp (G.d f1997) (G.c ta.t0) (G.c tb.t1) (G.d f7305) (G.c td.t2)
        have f7365 : G.Pos (G.R y) (G.R (G.R v)) a := G.gpp (G.c f7308) (G.c ta.t0) (G.c tv.t2) (G.d f7305) (G.c td.t2)
        have f7369 : G.Pos (G.R y) (G.R (G.R e)) a := G.gpp (G.c f7310) (G.c ta.t0) (G.c te.t2) (G.d f7305) (G.c td.t2)
        have f7371 : G.Pos (G.R y) (G.R (G.R f)) a := G.gpp (G.c f7311) (G.c ta.t0) (G.c tf.t2) (G.d f7305) (G.c td.t2)
        have f7376 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R y) := G.gpq f1479 (G.c f7320) (G.d f7306) f1365 f1174
        have f7377 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R y) := G.gpq f1769 (G.c f7320) (G.d f7306) f1454 f1174
        have f7378 : G.Pos (G.R (G.R b)) y b := G.gpp (G.c f7356) (G.c f7320) (G.d tb.t2) f1174 (G.d f7306)
        have f7380 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R v)) := G.gpq (G.d f7306) f1034 f1509 f1938 f1505
        have f7387 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f7356) f7376 (G.d tb.t2) f1479 (G.d f7306)
        have f7388 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f7356) f7377 (G.d tb.t2) f1769 (G.d f7306)
        have f7395 : G.Pos (G.R y) (G.R (G.R v)) (G.R (G.R e)) := G.gpp (G.c f7380) (G.c f7310) (G.c f7308) (G.d f7376) (G.c f7306)
        have f7396 : G.Pos (G.R y) (G.R (G.R v)) (G.R (G.R f)) := G.gpp (G.c f7380) (G.c f7311) (G.c f7308) (G.d f7377) (G.c f7306)
        have f7441 : G.Pos (G.R (G.R v)) y (G.R (G.R e)) := G.gpp (G.c f7358) (G.c f7395) (G.d tv.t2) (G.c f1627) (G.d f7308)
        have f7442 : G.Pos (G.R (G.R v)) y (G.R (G.R f)) := G.gpp (G.c f7358) (G.c f7396) (G.d tv.t2) f1784 (G.d f7308)
        have f7452 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpm (G.c f1816) (G.d f7310) (G.c f7326) f1629 (G.d f1480)
        have f7455 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) f1629 (G.c f7360) f7452 (G.d f7310)
        have f7460 : G.Pos b (G.R (G.R y)) a := G.gpq (G.c f7344) (G.d f1598) f14 (G.c f7312) (G.d f1460)
        have f7461 : G.Pos b (G.R a) (G.R (G.R y)) := G.gpp hab.t2 (G.c f7312) (G.d f295) (G.c f7344) (G.d f1460)
        have f7475 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R y)) := G.gpq (G.c f295) (G.c f7349) f7312 (G.d f296) (G.c f1460)
        have f7484 : G.Pos (G.R (G.R y)) a (G.R a) := G.gpq (G.c g1879) (G.d f7461) (G.d f7475) (G.c f7460) (G.d f7312)
        have f7576 : G.Pos (G.R (G.R b)) y (G.R a) := G.gpp f7378 (G.c f346) f7329 (G.c f919) (G.d f1107)
        have f7577 : G.Pos (G.R (G.R b)) y (G.R b) := G.gpp f7576 (G.d f135) f7329 (G.c f823) (G.c f346)
        have f7581 : G.Pos (G.R (G.R b)) y (G.R (G.R v)) := G.gpp f7576 (G.c f496) f7329 f1186 (G.c f346)
        have f7710 : G.Pos a (G.R b) y := G.gpq (G.d f62) (G.d f1853) h1876 (G.c f7343) (G.c f7484)
        have f7726 : G.Pos (G.R (G.R b)) y a := G.gpn (G.c f1975) f7577 f900 (G.d f1855) (G.c f7345)
        have f7733 : G.Pos a (G.R (G.R a)) y := G.gpm f7710 f7354 (G.c f888) (G.d ta.t0) (G.d f7362)
        have f7735 : G.Pos a (G.R (G.R v)) y := G.gpm f7733 (G.d f7365) (G.d f1025) (G.d ta.t0) f7354
        have f7737 : G.Pos a (G.R (G.R e)) y := G.gpm f7733 (G.d f7369) (G.d f1369) (G.d ta.t0) f7354
        have f7738 : G.Pos a (G.R (G.R f)) y := G.gpm f7733 (G.d f7371) (G.d f1472) (G.d ta.t0) f7354
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) my
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), f7355, (G.d f1624), (G.d f1678), (G.c f1343), f7737, (G.c f1785), (G.c f1442), f7738, (G.c f1182), f7735, (G.d f7726), (G.d f1629), (G.d f1627), (G.c f1479), f7360, (G.c f1784), (G.c f1769), f7361, (G.c f1509), f7358, f7356, (G.c f1834), (G.c f1833), f7455, (G.c f1496), (G.d f7441), (G.d f7387), (G.c f1566), (G.d f7442), (G.d f7388), (G.d f7581)⟩
    have f2006 : G.Pos (G.R b) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl g2005
    have f2007 : G.Pos (G.R (G.R d)) (G.R y) (G.R a) := G.gpp (G.c g2005) (G.d f296) (G.c f1997) (G.c f295) (G.c f1460)
    have f2008 : G.Pos (G.R (G.R d)) (G.R y) u := G.gpp (G.c g2005) (G.d ldu.v2) f2007 f1721 (G.c f295)
    have f2009 : G.Pos (G.R (G.R d)) (G.R y) v := G.gpp (G.c g2005) (G.d ldv.v2) f2007 f1792 (G.c f295)
    have f2010 : G.Pos (G.R (G.R d)) (G.R y) w := G.gpp (G.c g2005) (G.d ldw.v2) f2007 f1799 (G.c f295)
    have f2014 : G.Pos (G.R (G.R d)) (G.R y) (G.R u) := G.gpp (G.c g2005) (G.d f1276) (G.c f1997) (G.c f1275) (G.c f1460)
    have f2017 : G.Pos (G.R (G.R b)) (G.R d) y := G.rotP rfl rfl (G.cube y).symm f2006
    have f2018 : G.Pos d (G.R (G.R y)) (G.R (G.R a)) := G.gpp (G.c f2006) (G.d f1068) (G.c f2000) (G.d f147) (G.d f828)
    have f2019 : G.Pos d (G.R (G.R y)) (G.R u) := G.gpp (G.c f2006) f225 f2018 rdu.v1 (G.d f147)
    have f2028 : G.Pos (G.R a) (G.R (G.R b)) (G.R y) := G.gpq (G.d f877) (G.d f2007) f1877 (G.d f1499) (G.d f1229)
    have f2029 : G.Pos (G.R a) (G.R (G.R u)) (G.R y) := G.gpq (G.d f988) (G.d f2007) f1877 (G.d f1611) (G.d f1229)
    have f2030 : G.Pos (G.R a) (G.R (G.R v)) (G.R y) := G.gpq (G.d f1026) (G.d f2007) f1877 (G.d f1672) (G.d f1229)
    have f2032 : G.Pos (G.R a) (G.R (G.R e)) (G.R y) := G.gpq (G.d f1370) (G.d f2007) f1877 (G.d f1521) (G.d f1229)
    have f2033 : G.Pos (G.R a) (G.R (G.R f)) (G.R y) := G.gpq (G.d f1473) (G.d f2007) f1877 (G.d f1652) (G.d f1229)
    have f2034 : G.Pos (G.R u) (G.R (G.R e)) (G.R y) := G.gpq f344 (G.d f2014) (G.d f1890) (G.d f1531) f286
    have f2035 : G.Pos (G.R u) (G.R (G.R f)) (G.R y) := G.gpq f698 (G.d f2014) (G.d f1890) (G.d f1658) f286
    have f2040 : G.Pos (G.R d) y a := G.gpp (G.c f2017) (G.d f1003) (G.c g1996) (G.d f1180) (G.c f1107)
    have f2041 : G.Pos (G.R d) y (G.R (G.R u)) := G.gpp (G.c f2017) (G.c f1234) f2040 f319 (G.d f1180)
    have f2045 : G.Pos (G.R d) y (G.R (G.R e)) := G.gpp (G.c f2017) f1322 f2040 f229 (G.d f1180)
    have f2046 : G.Pos (G.R d) y (G.R (G.R f)) := G.gpp (G.c f2017) f1316 f2040 f432 (G.d f1180)
    have f2050 : G.Pos (G.R (G.R a)) b (G.R (G.R y)) := G.gpq (G.d f1001) (G.d f2018) f1878 (G.d f123) (G.d f959)
    have f2051 : G.Pos (G.R (G.R a)) u (G.R (G.R y)) := G.gpq (G.d f958) (G.d f2018) f1878 (G.c f124) (G.d f959)
    have f2063 : G.Pos a (G.R u) y := G.gpq (G.d f184) (G.d f2040) h1876 f961 (G.d f187)
    have g2074 : G.Pos b (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disbd) (Dis.n02 disby) (Dis.n22 disdy) with h | h
      · exfalso
        have f6945 : G.Pos (G.R b) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f6946 : G.Pos b a (G.R (G.R y)) := G.gpm h (G.c f1001) (G.d f1598) (G.c f2050) (G.d f1260)
        have f6976 : G.Pos (G.R (G.R b)) (G.R d) (G.R y) := G.rotP rfl rfl rfl f6945
        have f7019 : G.Pos a (G.R (G.R y)) (G.R d) := G.gpp (G.c f6946) (G.c f892) (G.c f1878) f1003 f1001
        have f7100 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpn f1180 (G.c f2028) (G.d f957) f6976 (G.c f346)
        have f7108 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f1220) (G.c f2028) f1499 f6976 (G.c f346)
        have f7110 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn (G.c f229) (G.c f2028) f1492 f6976 (G.c f346)
        have f7112 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpn (G.c f432) (G.c f2028) f1599 f6976 (G.c f346)
        have f7114 : G.Pos (G.R d) (G.R y) a := G.gpq (G.d f1881) (G.d f1180) (G.d f892) (G.c f6976) f349
        have f7222 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f7114) (G.d f1995) f1243 (G.d f799) f7019
        have f7223 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f7114) g1879 f1247 (G.d f799) f7019
        have f7224 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f7114) g1882 (G.d f1322) (G.d f799) f7019
        have f7225 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f7114) g1885 (G.d f1316) (G.d f799) f7019
        have f7285 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1511) (G.c f7223) f1742 (G.d f7108) (G.d f1061)
        have f7286 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1479) (G.c f7223) (G.d f1475) (G.d f7108) (G.d f1061)
        have f7287 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1769) (G.c f7223) f1743 (G.d f7108) (G.d f1061)
        have f7292 : G.Pos (G.R (G.R e)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1498) (G.c f7224) f1679 (G.d f7110) (G.d f1343)
        have f7293 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1833) (G.c f7224) f1624 (G.d f7110) (G.d f1343)
        have f7296 : G.Pos (G.R (G.R f)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1568) (G.c f7225) f1787 (G.d f7112) (G.d f1442)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1475), (G.d f1743), (G.d f1742), (G.c f1061), f7223, (G.d f1624), (G.d f1679), (G.c f1343), f7224, (G.d f1787), (G.c f1442), f7225, (G.c f1183), f7222, (G.d f7100), (G.d f1629), (G.d f1628), (G.c f1479), f7286, (G.d f1789), (G.c f1769), f7287, (G.c f1511), f7285, (G.d f7108), (G.d f1835), (G.c f1833), f7293, (G.c f1498), f7292, (G.d f7110), (G.c f1568), f7296, (G.d f7112), (G.d f1933)⟩
      · exact h
    have f2075 : G.Pos (G.R b) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g2074
    have f2076 : G.Pos b (G.R (G.R y)) u := G.gpp (G.c f2050) (G.c f1721) g2074 f1104 (G.d f1260)
    have f2080 : G.Pos (G.R (G.R b)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f2075
    have f2085 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R u)) := G.gpp (G.c f2028) (G.c f319) f2080 f1185 (G.c f346)
    have f2086 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R v)) := G.gpp (G.c f2028) (G.c f496) f2080 f1186 (G.c f346)
    have g2089 : G.Pos b (G.R (G.R e)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR me)) (G.memR my) (Dis.n02 disbe) (Dis.n01 disby) (Dis.n21 disey) with h | h
      · exact h
      · exfalso
        have f6475 : G.Pos (G.R b) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm h
        have f6476 : G.Pos b a (G.R y) := G.gpm g2005 (G.d f1516) (G.d f1598) h (G.c f1480)
        have f6481 : G.Pos b (G.R y) (G.R (G.R f)) := G.gpn f91 h (G.d f1816) f6476 (G.d f1516)
        have f6483 : G.Pos b (G.R y) (G.R a) := G.gpn (G.d f295) h (G.d f416) g2005 (G.c f1480)
        have f6484 : G.Pos b (G.R (G.R e)) y := G.gpm (G.c f1950) h (G.d f416) (G.d tb.t0) f6483
        have f6487 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpn (G.d f1174) h (G.d f1365) g2005 (G.c f1480)
        have f6493 : G.Pos b (G.R y) (G.R (G.R v)) := G.gpn (G.d f1673) h (G.c f1523) g2005 (G.c f1480)
        have f6499 : G.Pos (G.R (G.R e)) a (G.R y) := G.gpp f1516 (G.c f2032) (G.d f1373) (G.d h) (G.c f416)
        have f6500 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1365) f6499 (G.d h) (G.d f1343) f1516
        have f6502 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R v)) := G.gpm f1523 f6499 (G.d h) f1678 f1516
        have f6504 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R y) := G.gpq f1475 (G.d h) f6499 (G.d f1480) f1516
        have f6510 : G.Pos (G.R (G.R b)) y (G.R e) := G.rotP rfl (G.cube y).symm rfl f6475
        have f6545 : G.Pos a (G.R y) (G.R a) := G.gpp (G.c f6476) f1373 (G.c f6499) hab.t1 (G.c f1516)
        have f6560 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f6476) (G.c f1475) (G.c f6499) (G.c f1598) (G.c f1516)
        have f6563 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpq (G.d f2028) (G.d f6476) (G.c f6545) (G.c f6487) (G.c f6483)
        have f6565 : G.Pos (G.R y) (G.R (G.R v)) a := G.gpq (G.d f2030) (G.d f6476) (G.c f6545) (G.c f6493) (G.c f6483)
        have f6567 : G.Pos (G.R y) (G.R (G.R f)) a := G.gpq (G.d f2033) (G.d f6476) (G.c f6545) (G.c f6481) (G.c f6483)
        have f6569 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.c f6487) (G.c f6560) f6563 (G.d g2005) (G.d f6476)
        have f6571 : G.Pos (G.R y) (G.R (G.R v)) (G.R (G.R d)) := G.gpp (G.c f6493) (G.c f6560) f6565 (G.d g2005) (G.d f6476)
        have f6576 : G.Pos (G.R y) (G.R (G.R f)) (G.R (G.R d)) := G.gpp (G.c f6481) (G.c f6560) f6567 (G.d g2005) (G.d f6476)
        have f6642 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1454) (G.c f6567) (G.d f6481) (G.d f1442) (G.c f91)
        have f6644 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R v)) := G.gpm f1773 (G.c f6567) (G.d f6481) (G.d f1785) (G.c f91)
        have f6674 : G.Pos (G.R (G.R e)) y a := G.gpn (G.c f1322) (G.c f6484) f1516 (G.d f2045) (G.c f1387)
        have f6675 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp f6674 (G.d f1480) (G.c f6484) f1475 f1516
        have f6676 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f6484) f1624 f6674 (G.c f1816) f1516
        have f6678 : G.Pos (G.R (G.R e)) (G.R (G.R b)) y := G.gpm (G.d f2045) (G.c f1365) (G.d f229) (G.c f6484) (G.c f1387)
        have f6680 : G.Pos (G.R (G.R e)) (G.R (G.R v)) y := G.gpm (G.d f2045) f1523 (G.d f272) (G.c f6484) (G.c f1387)
        have f6765 : G.Pos a (G.R (G.R b)) y := G.gpm (G.d f6674) (G.d f6563) (G.c f1343) (G.d ta.t0) (G.c f6499)
        have f6767 : G.Pos a (G.R (G.R v)) y := G.gpm (G.d f6674) (G.d f6565) (G.d f1678) (G.d ta.t0) (G.c f6499)
        have f6769 : G.Pos a (G.R (G.R f)) y := G.gpm (G.d f6674) (G.d f6567) (G.d f1624) (G.d ta.t0) (G.c f6499)
        have f6773 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6678) (G.d f6642) (G.d tb.t2) f1833 (G.d f6500)
        have f6780 : G.Pos (G.R (G.R v)) y (G.R (G.R f)) := G.gpp (G.c f6680) (G.d f6644) (G.d tv.t2) f1834 (G.d f6502)
        have f6785 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpm (G.d f6675) (G.d f6569) (G.c f1479) (G.d td.t2) (G.c f6504)
        have f6787 : G.Pos (G.R (G.R d)) (G.R (G.R v)) y := G.gpm (G.d f6675) (G.d f6571) (G.d f1627) (G.d td.t2) (G.c f6504)
        have f6789 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f6675) (G.d f6576) (G.d f1629) (G.d td.t2) (G.c f6504)
        have f6801 : G.Pos (G.R (G.R b)) y (G.R (G.R v)) := G.gpp (G.c f6765) (G.c f662) f6510 f1182 f1184
        have f6916 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f6560 f1232 (G.d ta.t0) f6545
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) my
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), f6916, (G.d f1624), (G.d f1678), (G.c f1343), (G.d f6674), (G.c f1785), (G.c f1442), f6769, (G.c f1182), f6767, f6765, (G.d f1629), (G.d f1627), (G.c f1479), (G.d f6675), (G.c f1784), (G.c f1769), f6789, (G.c f1509), f6787, f6785, (G.c f1834), (G.c f1833), f6676, (G.c f1496), f6680, f6678, (G.c f1566), (G.d f6780), (G.d f6773), (G.d f6801)⟩
    have f2091 : G.Pos (G.R (G.R e)) (G.R y) u := G.gpp (G.c g2089) (G.d leu.v2) (G.c f2032) f1804 (G.c f416)
    have f2092 : G.Pos (G.R (G.R e)) (G.R y) v := G.gpp (G.c g2089) (G.d lev.v2) (G.c f2032) f1836 (G.c f416)
    have f2094 : G.Pos (G.R (G.R e)) (G.R y) d := G.gpp (G.c g2089) (G.c f1383) (G.c f2032) (G.d rde.u2) (G.c f416)
    have g2110 : G.Pos b (G.R (G.R f)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR mf)) (G.memR my) (Dis.n02 disbf) (Dis.n01 disby) (Dis.n21 disfy) with h | h
      · exact h
      · exfalso
        have f6014 : G.Pos (G.R b) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm h
        have f6015 : G.Pos b a (G.R y) := G.gpm g2005 f91 (G.d f1598) h (G.d f1747)
        have f6021 : G.Pos b (G.R y) (G.R a) := G.gpn (G.d f295) h f122 g2005 (G.d f1747)
        have f6022 : G.Pos b (G.R (G.R f)) y := G.gpm (G.c f1950) h f122 (G.d tb.t0) f6021
        have f6025 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpn (G.d f1174) h (G.d f1454) g2005 (G.d f1747)
        have f6030 : G.Pos b (G.R y) (G.R (G.R v)) := G.gpn (G.d f1673) h (G.c f1773) g2005 (G.d f1747)
        have f6036 : G.Pos (G.R (G.R f)) a (G.R y) := G.gpp (G.c f91) (G.c f2033) (G.d f1371) (G.d h) (G.d f122)
        have f6041 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R y) := G.gpq (G.c f1743) (G.d h) f6036 f1747 (G.c f91)
        have f6042 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R y) := G.gpq (G.c f1624) (G.d h) f6036 f1816 (G.c f91)
        have f6048 : G.Pos (G.R (G.R b)) y (G.R f) := G.rotP rfl (G.cube y).symm rfl f6014
        have f6082 : G.Pos a (G.R y) (G.R a) := G.gpp (G.c f6015) f1371 (G.c f6036) hab.t1 (G.d f91)
        have f6096 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f6015) (G.d f1743) (G.c f6036) (G.c f1598) (G.d f91)
        have f6099 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f6015) (G.d f1624) (G.c f6036) (G.c f1516) (G.d f91)
        have f6102 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpq (G.d f2028) (G.d f6015) (G.c f6082) (G.c f6025) (G.c f6021)
        have f6103 : G.Pos (G.R y) (G.R (G.R v)) a := G.gpq (G.d f2030) (G.d f6015) (G.c f6082) (G.c f6030) (G.c f6021)
        have f6107 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.c f6025) (G.c f6096) f6102 (G.d g2005) (G.d f6015)
        have f6108 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R e)) := G.gpp (G.c f6025) (G.c f6099) f6102 (G.d g2089) (G.d f6015)
        have f6111 : G.Pos (G.R y) (G.R (G.R v)) (G.R (G.R d)) := G.gpp (G.c f6030) (G.c f6096) f6103 (G.d g2005) (G.d f6015)
        have f6112 : G.Pos (G.R y) (G.R (G.R v)) (G.R (G.R e)) := G.gpp (G.c f6030) (G.c f6099) f6103 (G.d g2089) (G.d f6015)
        have f6197 : G.Pos (G.R (G.R f)) y a := G.gpn (G.c f1316) (G.c f6022) (G.c f91) (G.d f2046) f1089
        have f6198 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp f6197 f1747 (G.c f6022) (G.c f1743) (G.c f91)
        have f6199 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpp f6197 f1816 (G.c f6022) (G.c f1624) (G.c f91)
        have f6201 : G.Pos (G.R (G.R f)) (G.R (G.R b)) y := G.gpm (G.d f2046) (G.c f1454) (G.d f432) (G.c f6022) f1089
        have f6203 : G.Pos (G.R (G.R f)) (G.R (G.R v)) y := G.gpm (G.d f2046) f1773 (G.d f464) (G.c f6022) f1089
        have f6299 : G.Pos a (G.R (G.R b)) y := G.gpm (G.d f6197) (G.d f6102) (G.c f1442) (G.d ta.t0) (G.c f6036)
        have f6300 : G.Pos a (G.R (G.R v)) y := G.gpm (G.d f6197) (G.d f6103) (G.c f1785) (G.d ta.t0) (G.c f6036)
        have f6311 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpn (G.d f1475) (G.c f6041) (G.d f1629) (G.d f6096) f1743
        have f6312 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpm (G.d f6198) (G.d f6107) (G.c f1769) (G.d td.t2) (G.c f6041)
        have f6313 : G.Pos (G.R (G.R d)) (G.R (G.R v)) y := G.gpm (G.d f6198) (G.d f6111) (G.c f1784) (G.d td.t2) (G.c f6041)
        have f6315 : G.Pos (G.R (G.R e)) (G.R (G.R b)) y := G.gpm (G.d f6199) (G.d f6108) (G.c f1833) (G.d te.t2) (G.c f6042)
        have f6316 : G.Pos (G.R (G.R e)) (G.R (G.R v)) y := G.gpm (G.d f6199) (G.d f6112) (G.c f1834) (G.d te.t2) (G.c f6042)
        have f6329 : G.Pos (G.R (G.R b)) y (G.R (G.R v)) := G.gpp (G.c f6299) (G.c f739) f6048 f1182 (G.d f984)
        have f6448 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f6096 f1232 (G.d ta.t0) f6082
        have f6449 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 f6099 f1373 (G.d ta.t0) f6082
        have f6454 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d td.t2) (G.d f1475) (G.c f6448) f6311 (G.d f6096)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) my
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), f6448, (G.d f1624), (G.d f1678), (G.c f1343), f6449, (G.c f1785), (G.c f1442), (G.d f6197), (G.c f1182), f6300, f6299, (G.d f1629), (G.d f1627), (G.c f1479), f6454, (G.c f1784), (G.c f1769), (G.d f6198), (G.c f1509), f6313, f6312, (G.c f1834), (G.c f1833), (G.d f6199), (G.c f1496), f6316, f6315, (G.c f1566), f6203, f6201, (G.d f6329)⟩
    have f2111 : G.Pos (G.R b) f (G.R (G.R y)) := G.rotP rfl (G.cube f).symm rfl g2110
    have f2112 : G.Pos b u (G.R y) := G.gpq (G.c ruf.u2) g2005 g2110 (G.c f1721) (G.d f1747)
    have f2115 : G.Pos (G.R (G.R f)) (G.R y) d := G.gpp (G.c g2110) (G.c f1384) (G.c f2033) (G.d rdf.u2) (G.d f122)
    have f2118 : G.Pos (G.R (G.R b)) (G.R f) y := G.rotP rfl rfl (G.cube y).symm f2111
    have f2119 : G.Pos (G.R b) (G.R u) (G.R (G.R y)) := G.gpq (G.d f197) f2006 f2111 (G.c rdu.v1) (G.c rdf.v0)
    have f2125 : G.Pos u (G.R y) v := G.gpq (G.d f2008) ruv.u0 (G.d f1756) (G.c f2112) (G.d f1721)
    have f2126 : G.Pos u (G.R y) w := G.gpq (G.d f2008) ruw.u0 (G.d f1763) (G.c f2112) (G.d f1721)
    have f2128 : G.Pos (G.R (G.R b)) (G.R (G.R u)) y := G.gpq (G.d f784) f2017 f2118 (G.c f319) (G.c f424)
    have f2134 : G.Pos (G.R u) (G.R (G.R y)) (G.R v) := G.gpq (G.d f2019) (G.d f201) (G.d bduv.v1) (G.c f2119) (G.d rdu.v1)
    have f2137 : G.Pos (G.R (G.R u)) y (G.R (G.R v)) := G.gpq (G.d f2041) (G.d f1455) (G.d f385) (G.c f2128) (G.d f319)
    have g2140 : G.Pos u v (G.R (G.R y)) := by
      rcases G.gp mu mv (G.memR (G.memR my)) (Dis.n00 disuv) (Dis.n02 disuy) (Dis.n02 disvy) with h | h
      · exact h
      · exfalso
        have f5667 : G.Pos (G.R u) y (G.R v) := G.rotP rfl (G.cube y).symm rfl h
        have f5699 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl f5667
        have f5825 : G.Pos (G.R (G.R u)) (G.R y) a := G.gpp f5699 (G.d f981) (G.c f2029) (G.d f1682) f1714
        have f5826 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R y) := G.gpn f5825 (G.c f1683) f5699 (G.c f987) (G.d f1682)
        have f5829 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R f)) := G.gpp f5699 f1630 f5825 (G.c f1659) (G.d f1682)
        have f5831 : G.Pos (G.R (G.R u)) (G.R y) b := G.gpp f5699 (G.c f482) (G.c f2029) (G.d f1684) f1714
        have f5836 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp f5699 f1611 (G.c f2029) f1617 f1714
        have f5838 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp f5699 (G.d f1518) (G.c f2029) f1613 f1714
        have f5841 : G.Pos (G.R (G.R v)) (G.R y) a := G.gpn f1682 (G.c f2030) (G.d f1230) (G.d f5699) (G.c f1714)
        have f5850 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f1617) (G.c f2030) f1672 (G.d f5699) (G.c f1714)
        have f5852 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R e)) := G.gpn (G.c f1613) (G.c f2030) (G.d f1519) (G.d f5699) (G.c f1714)
        have f5854 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R f)) := G.gpn (G.d f1659) (G.c f2030) (G.d f1650) (G.d f5699) (G.c f1714)
        have f5944 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f5825) (G.d f1975) (G.c f1181) (G.d f799) f1887
        have f5945 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpq (G.d f1630) (G.d f5841) (G.d f5825) (G.c f1785) (G.c f1682)
        have f5951 : G.Pos (G.R y) a (G.R (G.R a)) := G.gpp (G.c f5825) (G.c ta.t2) (G.c ta.t0) (G.d f5826) (G.c tu.t2)
        have f5954 : G.Pos (G.R y) (G.R (G.R f)) (G.R (G.R b)) := G.gpq (G.d f5945) (G.c f2085) (G.d f5944) (G.c f5829) (G.c f5825)
        have f5957 : G.Pos (G.R (G.R a)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f5826) f1228 (G.d f5951) f1702 f987
        have f5990 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f1622) (G.c f2033) f1652 (G.d f5829) (G.c f1716)
        have f5991 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpn (G.c f1615) (G.c f2033) f1815 (G.d f5829) (G.c f1716)
        have f5992 : G.Pos b (G.R (G.R b)) (G.R y) := G.gpq (G.c f1188) f2112 (G.d f5831) cu.c3 (G.c f1727)
        have f5999 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d g2005) (G.c f2085) (G.d f5992) (G.c f5836) (G.c f5831)
        have f6000 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R b)) := G.gpq (G.d g2089) (G.c f2085) (G.d f5992) (G.c f5838) (G.c f5831)
        have f6006 : G.Pos (G.R (G.R d)) (G.R y) a := G.gpm (G.d f1703) (G.d f5957) (G.d f5836) (G.c f1228) (G.d f1702)
        have f6007 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1606) f6006 (G.d f1475) (G.d f5836) (G.d f1703)
        have f6009 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.c f6006) (G.c f5838) (G.c f5825) (G.d f6007) (G.c f5836)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), (G.d f6006), (G.d f1624), (G.d f1678), (G.c f1343), (G.c f6009), (G.c f1785), (G.c f1442), f5945, (G.c f1182), (G.d f5841), f5944, (G.d f1629), (G.d f1627), (G.c f1479), f6007, (G.c f1784), (G.c f1769), (G.d f5990), (G.c f1509), (G.d f5850), (G.c f5999), (G.c f1834), (G.c f1833), (G.d f5991), (G.c f1496), (G.d f5852), (G.c f6000), (G.c f1566), (G.d f5854), (G.c f5954), (G.d f2086)⟩
    have f2141 : G.Pos (G.R u) (G.R v) y := G.rotP rfl rfl (G.cube y).symm g2140
    have f2145 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R y) := G.rotP rfl rfl rfl f2141
    have g2155 : G.Pos u (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mu (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disud) (Dis.n02 disuy) (Dis.n22 disdy) with h | h
      · exfalso
        have f5407 : G.Pos (G.R u) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f5408 : G.Pos u a (G.R (G.R y)) := G.gpm h (G.c f958) (G.c ldu.u2) (G.c f2051) (G.d f1261)
        have f5433 : G.Pos (G.R (G.R u)) (G.R d) (G.R y) := G.rotP rfl rfl rfl f5407
        have f5436 : G.Pos (G.R u) y (G.R (G.R b)) := G.gpn f923 (G.c f2063) (G.c f927) f5407 (G.c f159)
        have f5438 : G.Pos (G.R u) y (G.R (G.R v)) := G.gpn f402 (G.c f2063) (G.c f1222) f5407 (G.c f159)
        have f5447 : G.Pos d y a := G.gpq (G.d f1880) f159 (G.c cd.d3) (G.c f5407) f129
        have f5449 : G.Pos d y (G.R (G.R b)) := G.gpp (G.c f5407) (G.c f930) f5447 (G.d f923) f159
        have f5451 : G.Pos d y (G.R (G.R v)) := G.gpp (G.c f5407) (G.c f1271) f5447 (G.d f402) f159
        have f5467 : G.Pos a (G.R (G.R y)) (G.R d) := G.gpp (G.c f5408) (G.c f892) (G.c f1878) ldu.u1 f958
        have f5522 : G.Pos (G.R (G.R u)) (G.R y) a := G.gpn (G.d f1234) (G.c f2029) (G.d f981) f5433 (G.c f449)
        have f5530 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f340) (G.c f2029) f1611 f5433 (G.c f449)
        have f5532 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpn (G.c f258) (G.c f2029) (G.d f1518) f5433 (G.c f449)
        have f5535 : G.Pos (G.R d) (G.R y) a := G.gpq (G.d f1881) (G.c f1234) (G.d f892) (G.c f5433) f450
        have f5576 : G.Pos (G.R (G.R b)) (G.R y) d := G.gpn (G.d f5449) f1898 (G.c f923) (G.d tb.t2) (G.d f5436)
        have f5588 : G.Pos (G.R (G.R v)) (G.R y) d := G.gpn (G.d f5451) (G.c f1906) (G.c f402) (G.d tv.t2) (G.d f5438)
        have f5606 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f5535) (G.d f1975) (G.c f1180) (G.d f799) f5467
        have f5607 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpm (G.d f5535) (G.d f1994) f1238 (G.d f799) f5467
        have f5609 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f5535) g1879 f1247 (G.d f799) f5467
        have f5610 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f5535) g1882 (G.d f1322) (G.d f799) f5467
        have f5611 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f5535) g1885 (G.d f1316) (G.d f799) f5467
        have f5637 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d f5609) (G.c f2085) (G.d f5606) (G.c f5530) (G.c f5522)
        have f5638 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R b)) := G.gpq (G.d f5610) (G.c f2085) (G.d f5606) (G.c f5532) (G.c f5522)
        have f5639 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R v)) := G.gpq (G.d f5609) (G.d f2145) (G.d f5607) (G.c f5530) (G.c f5522)
        have f5640 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R v)) := G.gpq (G.d f5610) (G.d f2145) (G.d f5607) (G.c f5532) (G.c f5522)
        have f5654 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1606) (G.c f5609) (G.d f1475) (G.d f5530) (G.d f1703)
        have f5655 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f5530) (G.c f1652) (G.d f1622) f2007 (G.c f1611)
        have f5659 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f5532) (G.c f1815) (G.d f1615) (G.c f2032) f1518
        have f5664 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f5606) f1569 f5576 f1442 (G.d f930)
        have f5665 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f5607) (G.c f1603) f5588 f1785 (G.d f1271)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), f5609, (G.d f1624), (G.d f1678), (G.c f1343), f5610, (G.c f1785), (G.c f1442), f5611, (G.c f1182), f5607, f5606, (G.d f1629), (G.d f1627), (G.c f1479), f5654, (G.c f1784), (G.c f1769), f5655, (G.c f1509), (G.c f5639), (G.c f5637), (G.c f1834), (G.c f1833), f5659, (G.c f1496), (G.c f5640), (G.c f5638), (G.c f1566), (G.d f5665), (G.d f5664), (G.d f2086)⟩
      · exact h
    have f2156 : G.Pos (G.R u) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g2155
    have f2162 : G.Pos (G.R (G.R u)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f2156
    have f2174 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R y) := G.gpn f2162 f1716 (G.c f2029) (G.d f367) (G.c f449)
    have g2188 : G.Pos v (G.R y) w := by
      rcases G.gp mv mw (G.memR my) (Dis.n00 disvw) (Dis.n01 disvy) (Dis.n01 diswy) with h | h
      · exfalso
        have f4991 : G.Pos (G.R v) (G.R w) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f4992 : G.Pos v a (G.R y) := G.gpq (G.c luv.u0) h (G.d f2125) (G.d lvw.u0) (G.d buvw.u0)
        have f4993 : G.Pos v (G.R y) (G.R u) := G.gpm (G.d buvw.v0) f4992 h (G.c luv.u1) (G.d lvw.u0)
        have f4996 : G.Pos v (G.R y) (G.R (G.R v)) := G.gpm f1794 f4992 h (G.d f1758) (G.d lvw.u0)
        have f5006 : G.Pos v (G.R y) (G.R a) := G.gpm (G.d lvw.v0) (G.d f2125) h luv.v0 (G.d buvw.u0)
        have f5008 : G.Pos v (G.R y) (G.R (G.R a)) := G.gpm f1143 (G.d f2125) h (G.c f1120) (G.d buvw.u0)
        have f5009 : G.Pos v b (G.R y) := G.gpq (G.d ruv.u0) h (G.d f2125) rvw.u0 (G.d buvw.u0)
        have f5011 : G.Pos v (G.R y) (G.R (G.R b)) := G.gpm f1009 (G.d f2125) h f1008 (G.d buvw.u0)
        have f5012 : G.Pos w a (G.R y) := G.gpm (G.d f2126) (G.c lvw.u0) (G.c luw.u0) (G.c h) (G.c buvw.u0)
        have f5031 : G.Pos (G.R (G.R v)) (G.R (G.R w)) y := G.rotP rfl rfl (G.cube y).symm f4991
        have f5035 : G.Pos (G.R v) (G.R a) (G.R (G.R y)) := G.gpq (G.d f307) f4991 (G.d f2134) (G.c f396) f389
        have f5037 : G.Pos (G.R v) (G.R (G.R y)) (G.R (G.R v)) := G.gpm f509 f5035 f4991 f515 (G.c f396)
        have f5050 : G.Pos (G.R v) (G.R (G.R y)) (G.R (G.R b)) := G.gpm f975 (G.d f2134) f4991 (G.c f921) f389
        have f5072 : G.Pos (G.R y) (G.R a) a := G.gpp (G.c f5006) (G.c ta.t0) (G.c ta.t1) (G.d f4992) (G.c tv.t0)
        have f5075 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpp (G.c f5011) (G.c ta.t0) (G.c tb.t2) (G.d f4992) (G.c tv.t0)
        have f5076 : G.Pos (G.R y) (G.R u) a := G.gpp (G.c f4993) (G.c ta.t0) (G.c tu.t1) (G.d f4992) (G.c tv.t0)
        have f5089 : G.Pos (G.R u) u (G.R y) := G.gpq (G.c f19) (G.d f4993) (G.c f5076) (G.d quv.t1) (G.d luv.u1)
        have f5092 : G.Pos v (G.R (G.R a)) y := G.gpm (G.d f1959) f5008 (G.d f342) (G.d tv.t0) f4993
        have f5097 : G.Pos v (G.R (G.R v)) y := G.gpm (G.d f1959) f4996 (G.d f1051) (G.d tv.t0) f4993
        have f5103 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R d)) := G.gpq (G.c f1890) (G.c f2009) (G.c f2014) (G.c f5008) (G.c f4993)
        have f5104 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R e)) := G.gpq (G.c f1890) (G.c f2092) (G.d f2034) (G.c f5008) (G.c f4993)
        have f5106 : G.Pos (G.R y) (G.R u) b := G.gpp (G.c f4993) (G.d f2112) (G.d f5089) (G.d f5009) (G.c f2125)
        have f5108 : G.Pos (G.R y) (G.R (G.R v)) b := G.gpq (G.d f1906) (G.d f5009) f5106 (G.c f4996) (G.c f4993)
        have f5114 : G.Pos (G.R y) (G.R (G.R b)) u := G.gpq (G.c f1898) (G.c f2125) (G.d f5089) (G.c f5011) (G.c f4993)
        have f5115 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.gpq (G.c f1898) (G.c f2009) (G.c f2014) (G.c f5011) (G.c f4993)
        have f5158 : G.Pos (G.R (G.R v)) y b := G.gpp (G.c f5097) (G.c f5108) (G.d tv.t2) (G.c f1790) (G.d f4996)
        have f5229 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f5012) (G.c f1061) (G.d f5075) ldw.u2 f929
        have f5230 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f5012) (G.c f1343) (G.d f5075) lew.u2 f929
        have f5231 : G.Pos a (G.R y) (G.R (G.R f)) := G.gpp (G.c f5012) (G.c f1442) (G.d f5075) lfw.u2 f929
        have f5238 : G.Pos (G.R (G.R v)) y a := G.gpm (G.d f1694) (G.d f2137) f5031 f1682 f1757
        have f5242 : G.Pos (G.R (G.R v)) y (G.R (G.R d)) := G.gpq f5031 (G.c f1741) f1676 f5238 (G.d f1694)
        have f5244 : G.Pos (G.R (G.R v)) y (G.R (G.R e)) := G.gpq f5031 (G.c f1678) f1674 f5238 (G.d f1694)
        have f5246 : G.Pos (G.R (G.R v)) y (G.R (G.R f)) := G.gpq f5031 f1785 f1690 f5238 (G.d f1694)
        have f5247 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R w)) := G.gpn (G.d f1694) (G.d f1861) f5031 (G.c f1994) f5238
        have f5249 : G.Pos (G.R (G.R v)) y (G.R a) := G.gpq f5031 (G.d f118) f1752 f5158 (G.d f1701)
        have f5251 : G.Pos (G.R (G.R v)) (G.R (G.R b)) y := G.gpp f1851 f5249 (G.d f1186) f5031 f1752
        have f5253 : G.Pos (G.R (G.R v)) (G.R (G.R a)) y := G.gpq f1683 f5031 (G.d f2137) (G.c f1697) f1757
        have f5312 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R b)) := G.gpn (G.d f1206) f5247 f1851 (G.d f5037) f1723
        have f5351 : G.Pos (G.R (G.R b)) y (G.R v) := G.gpn (G.d f5050) (G.c f5251) f1206 (G.d f1855) (G.d f5312)
        have f5353 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpn f1951 f5351 f1508 (G.d f1855) (G.d f5050)
        have f5355 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpn f1970 f5351 f1495 (G.d f1855) (G.d f5050)
        have f5357 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpn f1971 f5351 f1565 (G.d f1855) (G.d f5050)
        have f5365 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 (G.d f5075) f957 (G.d ta.t0) (G.d f5072)
        have f5367 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f5229 f1232 (G.d ta.t0) (G.d f5072)
        have f5368 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 f5230 f1373 (G.d ta.t0) (G.d f5072)
        have f5369 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 f5231 f1371 (G.d ta.t0) (G.d f5072)
        have f5376 : G.Pos u (G.R y) (G.R (G.R f)) := G.gpp (G.c f5089) (G.c f1839) (G.d f5114) f1046 f967
        have f5378 : G.Pos (G.R y) (G.R (G.R f)) (G.R (G.R d)) := G.gpq (G.d f2035) (G.c f2008) (G.c f2014) (G.c f5376) (G.d f5089)
        have f5379 : G.Pos (G.R y) (G.R (G.R f)) (G.R (G.R e)) := G.gpq (G.d f2035) (G.c f2091) (G.d f2034) (G.c f5376) (G.d f5089)
        have f5380 : G.Pos (G.R (G.R a)) y (G.R (G.R u)) := G.gpp (G.c f5253) f1140 (G.c f5092) (G.d f1683) f1141
        have f5381 : G.Pos (G.R (G.R a)) y (G.R (G.R d)) := G.gpp f5380 f1263 (G.c f5092) f1702 f1140
        have f5382 : G.Pos (G.R (G.R a)) y (G.R (G.R e)) := G.gpp f5380 f1449 (G.c f5092) (G.c f1625) f1140
        have f5402 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f5103) (G.c f1479) (G.d f5115) (G.d f1474) (G.d f1576)
        have f5403 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpm (G.d f5381) f5402 (G.d f1474) (G.d td.t2) (G.d f5103)
        have f5404 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f5381) (G.d f5378) (G.d f1706) (G.d td.t2) (G.d f5103)
        have f5405 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpm (G.d f5382) (G.d f5379) f1626 (G.d te.t2) (G.d f5104)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) my
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), f5367, (G.d f1624), (G.d f1678), (G.c f1343), f5368, (G.c f1785), (G.c f1442), f5369, (G.c f1182), (G.d f5238), f5365, (G.d f1629), (G.d f1627), (G.c f1479), f5403, (G.c f1784), (G.c f1769), f5404, (G.c f1509), (G.d f5242), (G.d f5353), (G.c f1834), (G.c f1833), f5405, (G.c f1496), (G.d f5244), (G.d f5355), (G.c f1566), (G.d f5246), (G.d f5357), f5251⟩
      · exact h
    have g2215 : G.Pos a (G.R y) (G.R a) := by
      rcases G.gp ma (G.memR ma) (G.memR my) (rne01 na) (Dis.n01 disay) (Dis.n11 disay) with h | h
      · exfalso
        have f4521 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.d h) (G.c tb.t2) (G.c ta.t0) (G.d f2028) (G.c ta.t1)
        have f4522 : G.Pos (G.R y) a (G.R (G.R u)) := G.gpp (G.d h) (G.c tu.t2) (G.c ta.t0) (G.d f2029) (G.c ta.t1)
        have f4523 : G.Pos (G.R y) a (G.R (G.R v)) := G.gpp (G.d h) (G.c tv.t2) (G.c ta.t0) (G.d f2030) (G.c ta.t1)
        have f4525 : G.Pos (G.R y) a (G.R (G.R d)) := G.gpp (G.d h) (G.c td.t2) (G.c ta.t0) (G.c f2007) (G.c ta.t1)
        have f4526 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.d h) (G.c te.t2) (G.c ta.t0) (G.d f2032) (G.c ta.t1)
        have f4527 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.d h) (G.c tf.t2) (G.c ta.t0) (G.d f2033) (G.c ta.t1)
        have f4714 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f4521) f1499 (G.c f2028) f1061 (G.d f957)
        have f4715 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f4521) f1492 (G.c f2028) f1343 (G.d f957)
        have f4716 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f4521) f1599 (G.c f2028) f1442 (G.d f957)
        have f4735 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f4522) f1611 (G.c f2029) f1703 (G.d f981)
        have f4736 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f4522) (G.d f1518) (G.c f2029) (G.c f1623) (G.d f981)
        have f4753 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R v)) := G.gpq f4525 (G.d f2145) f4523 (G.c f4735) f4522
        have f4754 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R v)) := G.gpq f4526 (G.d f2145) f4523 (G.c f4736) f4522
        have f4759 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R f)) := G.gpq f4525 (G.d f2174) f4527 (G.c f4735) f4522
        have f4760 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R f)) := G.gpq f4526 (G.d f2174) f4527 (G.c f4736) f4522
        have f4761 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f4523) (G.d f1650) (G.c f2030) f1785 (G.d f1230)
        have f4793 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2007 (G.d f1475) (G.d f4525) (G.c f1521) (G.d f1232)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), (G.c f4525), (G.d f1624), (G.d f1678), (G.c f1343), (G.c f4526), (G.c f1785), (G.c f1442), (G.c f4527), (G.c f1182), (G.c f4523), (G.c f4521), (G.d f1629), (G.d f1627), (G.c f1479), f4793, (G.c f1784), (G.c f1769), (G.c f4759), (G.c f1509), (G.c f4753), (G.d f4714), (G.c f1834), (G.c f1833), (G.c f4760), (G.c f1496), (G.c f4754), (G.d f4715), (G.c f1566), (G.d f4761), (G.d f4716), (G.d f2086)⟩
      · exact h
    have f2216 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl g2215
    have f2218 : G.Pos (G.R (G.R a)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f2216
    have g2221 : G.Pos a (G.R a) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR ma) (G.memR (G.memR my)) (rne01 na) (Dis.n02 disay) (Dis.n12 disay) with h | h
      · exact h
      · exfalso
        have f4282 : G.Pos (G.R a) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl h
        have f4305 : G.Pos (G.R (G.R a)) (G.R y) a := G.rotP rfl rfl (G.cube a).symm f4282
        have f4378 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f4305) f957 (G.d f884) g2215 (G.d f158)
        have f4380 : G.Pos a (G.R (G.R u)) (G.R y) := G.gpm (G.d f4305) f981 (G.d f987) g2215 (G.d f158)
        have f4382 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpm (G.d f4305) f1230 (G.d f1025) g2215 (G.d f158)
        have f4386 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f4305) f1232 (G.d f1228) g2215 (G.d f158)
        have f4388 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f4305) f1373 (G.d f1369) g2215 (G.d f158)
        have f4390 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f4305) f1371 (G.d f1472) g2215 (G.d f158)
        have f4468 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f4378) f1499 (G.c f2028) f1061 (G.d f957)
        have f4470 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f4378) f1492 (G.c f2028) f1343 (G.d f957)
        have f4472 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f4378) f1599 (G.c f2028) f1442 (G.d f957)
        have f4483 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f4380) f1611 (G.c f2029) f1703 (G.d f981)
        have f4484 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f4380) (G.d f1518) (G.c f2029) (G.c f1623) (G.d f981)
        have f4486 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R v)) := G.gpq (G.d f4386) (G.d f2145) (G.d f4382) (G.c f4483) (G.d f4380)
        have f4487 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R v)) := G.gpq (G.d f4388) (G.d f2145) (G.d f4382) (G.c f4484) (G.d f4380)
        have f4490 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f4386) (G.d f2174) (G.d f4390) (G.c f4483) (G.d f4380)
        have f4491 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.d f4388) (G.d f2174) (G.d f4390) (G.c f4484) (G.d f4380)
        have f4492 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f4382) (G.d f1650) (G.c f2030) f1785 (G.d f1230)
        have f4496 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2007 (G.d f1475) (G.c f4386) (G.c f1521) (G.d f1232)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), f4386, (G.d f1624), (G.d f1678), (G.c f1343), f4388, (G.c f1785), (G.c f1442), f4390, (G.c f1182), f4382, f4378, (G.d f1629), (G.d f1627), (G.c f1479), f4496, (G.c f1784), (G.c f1769), (G.c f4490), (G.c f1509), (G.c f4486), (G.d f4468), (G.c f1834), (G.c f1833), (G.c f4491), (G.c f1496), (G.c f4487), (G.d f4470), (G.c f1566), (G.d f4492), (G.d f4472), (G.d f2086)⟩
    have f2222 : G.Pos (G.R a) (G.R (G.R a)) y := G.rotP rfl rfl (G.cube y).symm g2221
    have f2223 : G.Pos a b (G.R (G.R y)) := G.gpp hab.t1 (G.c f1878) f1001 g2221 (G.d f158)
    have f2224 : G.Pos a u (G.R (G.R y)) := G.gpp cu.c2 (G.c f1878) f958 g2221 (G.d f158)
    have f2225 : G.Pos a v (G.R (G.R y)) := G.gpp cv.c2 (G.c f1878) f999 g2221 (G.d f158)
    have f2226 : G.Pos a w (G.R (G.R y)) := G.gpp cw.c2 (G.c f1878) f1002 g2221 (G.d f158)
    have f2227 : G.Pos a d (G.R (G.R y)) := G.gpp cd.d3 (G.c f1878) f959 g2221 (G.d f158)
    have f2238 : G.Pos (G.R (G.R a)) a (G.R y) := G.rotP rfl (G.cube a).symm rfl f2222
    have f2243 : G.Pos (G.R a) (G.R d) y := G.gpp f157 (G.c h1876) f187 f2222 f158
    have f2246 : G.Pos (G.R (G.R a)) y b := G.gpp f2218 (G.c f83) (G.c f2222) (G.d f1001) (G.c f158)
    have f2254 : G.Pos b a (G.R y) := G.gpm f2112 (G.c f2223) (G.c cu.c1) (G.d f802) f2076
    have f2255 : G.Pos a (G.R y) u := G.gpp (G.c f2254) f2224 (G.d f799) cu.c1 f2223
    have f2256 : G.Pos a (G.R y) d := G.gpp f2255 f2227 (G.d f799) ldu.u0 f2224
    have f2258 : G.Pos a (G.R y) v := G.gpp (G.c f2254) f2225 (G.d f799) cv.c1 f2223
    have f2260 : G.Pos a (G.R y) w := G.gpp (G.c f2254) f2226 (G.d f799) cw.c1 f2223
    have f2269 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R y) := G.gpp f884 (G.c f1877) f877 f2238 (G.c f158)
    have f2271 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R y) := G.gpp f1025 (G.c f1877) f1026 f2238 (G.c f158)
    have f2272 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R y) := G.gpp f1057 (G.c f1877) f1058 f2238 (G.c f158)
    have f2283 : G.Pos (G.R (G.R b)) (G.R (G.R a)) y := G.gpm f2128 (G.c f2269) f901 (G.d tb.t2) f2085
    have f2287 : G.Pos (G.R (G.R a)) y (G.R (G.R v)) := G.gpp (G.c f2283) f2271 (G.d ta.t2) f998 f2269
    have f2289 : G.Pos (G.R (G.R a)) y (G.R (G.R w)) := G.gpp (G.c f2283) f2272 (G.d ta.t2) f1035 f2269
    have g2290 : G.Pos a (G.R (G.R d)) y := by
      rcases G.gp ma (G.memR (G.memR md)) my (Dis.n02 disad) (Dis.n00 disay) (Dis.n20 disdy) with h | h
      · exact h
      · exfalso
        have f3821 : G.Pos (G.R a) (G.R y) d := G.rotP rfl rfl (G.cube d).symm h
        have f3822 : G.Pos a b y := G.gpp hab.t1 h (G.c f1598) h1876 f1232
        have f3823 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1061) f957 h f1232
        have f3825 : G.Pos a y (G.R (G.R u)) := G.gpq h1876 (G.c f1703) f981 h f1232
        have f3827 : G.Pos a y (G.R (G.R v)) := G.gpq h1876 (G.d f1741) f1230 h f1232
        have f3832 : G.Pos a y (G.R (G.R e)) := G.gpq h1876 (G.c f1475) f1373 h f1232
        have f3834 : G.Pos a y (G.R (G.R f)) := G.gpq h1876 (G.d f1743) f1371 h f1232
        have f3835 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d ta.t0) f1232 h g2215 h1876
        have f3873 : G.Pos d (G.R (G.R b)) (G.R y) := G.gpq (G.d f1064) (G.d f2256) (G.d f3821) (G.c f930) (G.c cd.d3)
        have f3876 : G.Pos d (G.R (G.R u)) (G.R y) := G.gpq (G.d f1065) (G.d f2256) (G.d f3821) (G.c f964) (G.c cd.d3)
        have f3879 : G.Pos d (G.R (G.R v)) (G.R y) := G.gpq (G.d f1252) (G.d f2256) (G.d f3821) (G.c f1271) (G.c cd.d3)
        have f3889 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d ta.t0) (G.c f898) f3823 (G.c f2254) f3822
        have f3890 : G.Pos a (G.R (G.R u)) (G.R y) := G.gpm (G.d ta.t0) (G.d f1710) f3825 (G.c f2254) f3822
        have f3891 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpm (G.d ta.t0) (G.d f87) f3827 (G.c f2254) f3822
        have f3893 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d ta.t0) (G.c f1516) f3832 (G.c f2254) f3822
        have f3894 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d ta.t0) (G.d f91) f3834 (G.c f2254) f3822
        have f4014 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpn f2007 (G.d f1061) (G.c f3835) (G.c f1499) (G.d f1232)
        have f4016 : G.Pos (G.R (G.R d)) (G.R (G.R v)) (G.R y) := G.gpn f2007 f1741 (G.c f3835) (G.c f1672) (G.d f1232)
        have f4018 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2007 (G.d f1475) (G.c f3835) (G.c f1521) (G.d f1232)
        have f4019 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpn f2007 f1743 (G.c f3835) (G.c f1652) (G.d f1232)
        have f4175 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3889) f1501 (G.c f3873) f1343 (G.d f930)
        have f4176 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3889) f1569 (G.c f3873) f1442 (G.d f930)
        have f4177 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3890) (G.d f1534) (G.c f3876) (G.c f1623) (G.d f964)
        have f4178 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R v)) := G.gpq (G.c f2094) (G.d f2145) (G.d f3879) (G.c f4177) (G.d f3876)
        have f4180 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.c f2094) (G.d f2174) (G.c f2115) (G.c f4177) (G.d f3876)
        have f4181 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3891) (G.c f1603) (G.c f3879) f1785 (G.d f1271)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), f3835, (G.d f1624), (G.d f1678), (G.c f1343), f3893, (G.c f1785), (G.c f1442), f3894, (G.c f1182), f3891, f3889, (G.d f1629), (G.d f1627), (G.c f1479), f4018, (G.c f1784), (G.c f1769), f4019, (G.c f1509), f4016, f4014, (G.c f1834), (G.c f1833), (G.c f4180), (G.c f1496), (G.c f4178), (G.d f4175), (G.c f1566), (G.d f4181), (G.d f4176), (G.d f2086)⟩
    have g2293 : G.Pos a (G.R y) (G.R (G.R d)) := by
      rcases G.gp ma (G.memR (G.memR md)) (G.memR my) (Dis.n02 disad) (Dis.n01 disay) (Dis.n21 disdy) with h | h
      · exfalso
        have f3655 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm h f957 (G.c f1061) g2215 f1232
        have f3656 : G.Pos a (G.R (G.R u)) (G.R y) := G.gpm h f981 (G.c f1703) g2215 f1232
        have f3657 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpm h f1230 (G.d f1741) g2215 f1232
        have f3659 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm h f1373 (G.c f1475) g2215 f1232
        have f3660 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm h f1371 (G.d f1743) g2215 f1232
        have f3661 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpn f2007 (G.d f1061) (G.c h) (G.c f1499) (G.d f1232)
        have f3663 : G.Pos (G.R (G.R d)) (G.R (G.R v)) (G.R y) := G.gpn f2007 f1741 (G.c h) (G.c f1672) (G.d f1232)
        have f3665 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2007 (G.d f1475) (G.c h) (G.c f1521) (G.d f1232)
        have f3666 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpn f2007 f1743 (G.c h) (G.c f1652) (G.d f1232)
        have f3686 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3655) f1492 (G.c f2028) f1343 (G.d f957)
        have f3688 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3655) f1599 (G.c f2028) f1442 (G.d f957)
        have f3715 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3656) (G.d f1518) (G.c f2029) (G.c f1623) (G.d f981)
        have f3716 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R v)) := G.gpq (G.d f3659) (G.d f2145) (G.d f3657) (G.c f3715) (G.d f3656)
        have f3718 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.d f3659) (G.d f2174) (G.d f3660) (G.c f3715) (G.d f3656)
        have f3719 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3657) (G.d f1650) (G.c f2030) f1785 (G.d f1230)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), h, (G.d f1624), (G.d f1678), (G.c f1343), f3659, (G.c f1785), (G.c f1442), f3660, (G.c f1182), f3657, f3655, (G.d f1629), (G.d f1627), (G.c f1479), f3665, (G.c f1784), (G.c f1769), f3666, (G.c f1509), f3663, f3661, (G.c f1834), (G.c f1833), (G.c f3718), (G.c f1496), (G.c f3716), (G.d f3686), (G.c f1566), (G.d f3719), (G.d f3688), (G.d f2086)⟩
      · exact h
    have f2294 : G.Pos (G.R a) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm g2293
    have f2295 : G.Pos (G.R (G.R a)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f2294
    have g2296 : G.Pos a (G.R (G.R e)) y := by
      rcases G.gp ma (G.memR (G.memR me)) my (Dis.n02 disae) (Dis.n00 disay) (Dis.n20 disey) with h | h
      · exact h
      · exfalso
        have f3200 : G.Pos a b y := G.gpp hab.t1 h (G.c f1516) h1876 f1373
        have f3201 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1343) f957 h f1373
        have f3272 : G.Pos y (G.R (G.R b)) b := G.gpp (G.c f3201) (G.c f2246) (G.d f2283) (G.d f3200) (G.c f2218)
        have f3289 : G.Pos (G.R (G.R b)) (G.R a) y := G.gpq (G.d f957) f2283 (G.d f3201) (G.c f877) (G.c f884)
        exact G.no7 ma mb (G.memR ma) (G.memR md) (G.memR (G.memR ma)) my (G.memR (G.memR mb))
          ⟨hab.t1, f1003, f1001, f3200, (G.c f898), (G.d f187), (G.d f158), h1876, f957, (G.c f892), (G.d f2040), (G.c f1180), (G.d f2218), (G.d f884), f3201, (G.d f287), (G.d f83), (G.c f1950), (G.d f919), (G.d f348), g1996, f1107, (G.d f2246), (G.d f1092), (G.d f3272), f157, f2243, (G.d f346), f2222, (G.d f877), (G.c f3289), (G.d f2295), f349, (G.c f2017), (G.c f2283)⟩
    have g2302 : G.Pos a (G.R (G.R f)) y := by
      rcases G.gp ma (G.memR (G.memR mf)) my (Dis.n02 disaf) (Dis.n00 disay) (Dis.n20 disfy) with h | h
      · exact h
      · exfalso
        have f2808 : G.Pos a b y := G.gpp hab.t1 h (G.d f91) h1876 f1371
        have f2809 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1442) f957 h f1371
        have f2875 : G.Pos y (G.R (G.R b)) b := G.gpp (G.c f2809) (G.c f2246) (G.d f2283) (G.d f2808) (G.c f2218)
        have f2902 : G.Pos (G.R (G.R b)) (G.R a) y := G.gpq (G.d f957) f2283 (G.d f2809) (G.c f877) (G.c f884)
        exact G.no7 ma mb (G.memR ma) (G.memR md) (G.memR (G.memR ma)) my (G.memR (G.memR mb))
          ⟨hab.t1, f1003, f1001, f2808, (G.c f898), (G.d f187), (G.d f158), h1876, f957, (G.c f892), (G.d f2040), (G.c f1180), (G.d f2218), (G.d f884), f2809, (G.d f287), (G.d f83), (G.c f1950), (G.d f919), (G.d f348), g1996, f1107, (G.d f2246), (G.d f1092), (G.d f2875), f157, f2243, (G.d f346), f2222, (G.d f877), (G.c f2902), (G.d f2295), f349, (G.c f2017), (G.c f2283)⟩
    have g2314 : G.Pos b (G.R y) (G.R b) := by
      rcases G.gp mb (G.memR mb) (G.memR my) (rne01 nb) (Dis.n01 disby) (Dis.n11 disby) with h | h
      · exfalso
        have f2617 : G.Pos b v (G.R y) := G.gpq f896 f2254 h (G.c cv.c1) f14
        have f2619 : G.Pos b w (G.R y) := G.gpq (G.c f913) f2254 h (G.c cw.c1) f14
        exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f2254), f2260, f2258, f2255, g2293, cw.c1, cv.c1, cu.c1, (G.c f1598), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f2619), (G.d f2617), (G.d f2112), (G.d g2005), (G.c g2188), (G.c f2126), (G.c f2010), (G.c f2125), (G.c f2009), (G.c f2008), (G.c rvw.u0), (G.c ruw.u0), (G.c f1799), (G.c ruv.u0), (G.c f1792), (G.c f1721), (G.c buvw.u0), (G.c f1798), (G.c f1763), (G.c f1756)⟩
      · exact h
    have f2315 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl g2314
    have f2327 : G.Pos (G.R (G.R b)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f2315
    have f2366 : G.Pos b (G.R (G.R v)) y := G.gpq f118 (G.d f2327) (G.c f1950) (G.c f1189) (G.d f919)
    have f2367 : G.Pos b (G.R (G.R w)) y := G.gpq f120 (G.d f2327) (G.c f1950) (G.c f1190) (G.d f919)
    have f2369 : G.Pos (G.R (G.R b)) y a := G.gpn (G.c f884) f2327 f898 f2283 (G.c f1092)
    have f2373 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f2369 f1174 f2327 f1061 f898
    have f2374 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f2369 f1365 f2327 f1343 f898
    have f2375 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f2369 f1454 f2327 f1442 f898
    have f2407 : G.Pos (G.R (G.R v)) y a := G.gpn (G.c f1025) (G.c f2366) (G.c f87) (G.d f2287) (G.c f1094)
    have f2411 : G.Pos (G.R (G.R v)) y (G.R (G.R d)) := G.gpp f2407 f1673 (G.c f2366) (G.c f1741) (G.c f87)
    have f2412 : G.Pos (G.R (G.R v)) y (G.R (G.R e)) := G.gpp f2407 (G.d f1523) (G.c f2366) (G.c f1678) (G.c f87)
    have f2413 : G.Pos (G.R (G.R v)) y (G.R (G.R f)) := G.gpp f2407 (G.d f1773) (G.c f2366) f1785 (G.c f87)
    have f2414 : G.Pos (G.R (G.R w)) y a := G.gpn (G.c f1057) (G.c f2367) (G.c f89) (G.d f2289) (G.c f1095)
    have f2418 : G.Pos (G.R (G.R w)) y (G.R (G.R d)) := G.gpp f2414 f1698 (G.c f2367) (G.c f1742) (G.c f89)
    have f2419 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp f2414 (G.d f1524) (G.c f2367) (G.c f1679) (G.c f89)
    have f2420 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp f2414 (G.d f1774) (G.c f2367) (G.c f1787) (G.c f89)
    have f2425 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.c f1479) (G.c g2290) (G.d f1475) (G.d f2373) (G.d f1061)
    have f2426 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpp (G.c f1769) (G.c g2290) f1743 (G.d f2373) (G.d f1061)
    have f2427 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpp (G.c f1833) (G.c g2296) f1624 (G.d f2374) (G.d f1343)
    have g2590 : G.Pos b v (G.R y) := by
      rcases G.gp mb mv (G.memR my) (Dis.n00 disbv) (Dis.n01 disby) (Dis.n01 disvy) with h | h
      · exact h
      · exfalso
        have f2602 : G.Pos (G.R b) (G.R (G.R y)) (G.R v) := G.rotP rfl rfl rfl h
        have f2605 : G.Pos (G.R (G.R b)) y (G.R (G.R v)) := G.rotP rfl (G.cube y).symm rfl f2602
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) my
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), g2290, (G.d f1624), (G.d f1678), (G.c f1343), g2296, (G.c f1785), (G.c f1442), g2302, (G.c f1182), (G.d f2407), (G.d f2369), (G.d f1629), (G.d f1627), (G.c f1479), f2425, (G.c f1784), (G.c f1769), f2426, (G.c f1509), (G.d f2411), (G.d f2373), (G.c f1834), (G.c f1833), f2427, (G.c f1496), (G.d f2412), (G.d f2374), (G.c f1566), (G.d f2413), (G.d f2375), (G.d f2605)⟩
    rcases G.gp mb mw (G.memR my) (Dis.n00 disbw) (Dis.n01 disby) (Dis.n01 diswy) with h | h
    · exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
        ⟨(G.c f2254), f2260, f2258, f2255, g2293, cw.c1, cv.c1, cu.c1, (G.c f1598), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d h), (G.d g2590), (G.d f2112), (G.d g2005), (G.c g2188), (G.c f2126), (G.c f2010), (G.c f2125), (G.c f2009), (G.c f2008), (G.c rvw.u0), (G.c ruw.u0), (G.c f1799), (G.c ruv.u0), (G.c f1792), (G.c f1721), (G.c buvw.u0), (G.c f1798), (G.c f1763), (G.c f1756)⟩
    · have f2600 : G.Pos (G.R b) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl h
      have f2601 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f2600
      exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
        ⟨(G.c f1475), (G.d f1743), (G.d f1742), (G.c f1061), g2290, (G.d f1624), (G.d f1679), (G.c f1343), g2296, (G.d f1787), (G.c f1442), g2302, (G.c f1183), (G.d f2414), (G.d f2369), (G.d f1629), (G.d f1628), (G.c f1479), f2425, (G.d f1789), (G.c f1769), f2426, (G.c f1511), (G.d f2418), (G.d f2373), (G.d f1835), (G.c f1833), f2427, (G.c f1498), (G.d f2419), (G.d f2374), (G.c f1568), (G.d f2420), (G.d f2375), (G.d f2601)⟩
  · have h10839 := h
    have f10840 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl h10839
    have f10841 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f10840
    have g10842 : G.Pos a y b := by
      rcases G.gp ma mb my (Dis.n00 disab) (Dis.n00 disay) (Dis.n00 disby) with h | h
      · exfalso
        have f16509 : G.Pos (G.R a) (G.R b) (G.R y) := G.rotP rfl rfl rfl h
        have f16510 : G.Pos a y (G.R (G.R a)) := G.gpq h (G.d f158) f1001 h10839 hab.t1
        have f16512 : G.Pos a y (G.R (G.R b)) := G.gpq h f957 (G.c f898) h10839 hab.t1
        have f16516 : G.Pos a y (G.R (G.R v)) := G.gpq h f1230 (G.d f87) h10839 hab.t1
        have f16520 : G.Pos a y (G.R (G.R d)) := G.gpq h f1232 (G.c f1598) h10839 hab.t1
        have f16522 : G.Pos a y (G.R (G.R e)) := G.gpq h f1373 (G.c f1516) h10839 hab.t1
        have f16524 : G.Pos a y (G.R (G.R f)) := G.gpq h f1371 (G.d f91) h10839 hab.t1
        have f16530 : G.Pos y (G.R (G.R b)) b := G.gpq tb.t2 (G.d h) tb.t0 (G.c f16512) ta.t0
        have f16534 : G.Pos y (G.R (G.R v)) b := G.gpq tv.t2 (G.d h) tb.t0 (G.c f16516) ta.t0
        have f16538 : G.Pos y (G.R (G.R d)) b := G.gpq td.t2 (G.d h) tb.t0 (G.c f16520) ta.t0
        have f16540 : G.Pos y (G.R (G.R e)) b := G.gpq te.t2 (G.d h) tb.t0 (G.c f16522) ta.t0
        have f16544 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R y)) := G.rotP rfl rfl rfl f16509
        have f16579 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10841) f16512 (G.d f884) (G.d f1853) f16510
        have f16581 : G.Pos a (G.R (G.R v)) (G.R (G.R y)) := G.gpm (G.d f10841) f16516 (G.d f1025) (G.d f1853) f16510
        have f16583 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10841) f16520 (G.d f1228) (G.d f1853) f16510
        have f16584 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10841) f16522 (G.d f1369) (G.d f1853) f16510
        have f16585 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10841) f16524 (G.d f1472) (G.d f1853) f16510
        have f16608 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.gpq f1061 (G.c f16530) (G.d f16512) f1174 f898
        have f16609 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1343 (G.c f16530) (G.d f16512) f1365 f898
        have f16610 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f1442 (G.c f16530) (G.d f16512) f1454 f898
        have f16615 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f16579) f16608 (G.d f1855) f1061 (G.d f16512)
        have f16616 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f16579) f16609 (G.d f1855) f1343 (G.d f16512)
        have f16617 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f16579) f16610 (G.d f1855) f1442 (G.d f16512)
        have f16639 : G.Pos (G.R (G.R v)) (G.R (G.R d)) y := G.gpq (G.c f1741) (G.c f16534) (G.d f16516) f1673 (G.c f87)
        have f16640 : G.Pos (G.R (G.R v)) (G.R (G.R e)) y := G.gpq (G.c f1678) (G.c f16534) (G.d f16516) (G.d f1523) (G.c f87)
        have f16641 : G.Pos (G.R (G.R v)) (G.R (G.R f)) y := G.gpq f1785 (G.c f16534) (G.d f16516) (G.d f1773) (G.c f87)
        have f16646 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f16581) f16639 (G.d f1861) (G.c f1741) (G.d f16516)
        have f16647 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f16581) f16640 (G.d f1861) (G.c f1678) (G.d f16516)
        have f16648 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f16581) f16641 (G.d f1861) f1785 (G.d f16516)
        have f16668 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpm f1480 (G.d f16520) (G.c f16538) (G.d f1475) f1598
        have f16669 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpm (G.c f1747) (G.d f16520) (G.c f16538) f1743 f1598
        have f16671 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.d f1867) (G.d f1475) (G.c f16583) f16668 (G.d f16520)
        have f16672 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1867) f1743 (G.c f16583) f16669 (G.d f16520)
        have f16676 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm (G.c f1816) (G.d f16522) (G.c f16540) f1624 f1516
        have f16678 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1870) f1624 (G.c f16584) f16676 (G.d f16522)
        have f16737 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp (G.c f16579) (G.c f998) (G.c f16544) f1182 (G.c f884)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), f16583, (G.d f1624), (G.d f1678), (G.c f1343), f16584, (G.c f1785), (G.c f1442), f16585, (G.c f1182), f16581, f16579, (G.d f1629), (G.d f1627), (G.c f1479), f16671, (G.c f1784), (G.c f1769), f16672, (G.c f1509), (G.d f16646), (G.d f16615), (G.c f1834), (G.c f1833), f16678, (G.c f1496), (G.d f16647), (G.d f16616), (G.c f1566), (G.d f16648), (G.d f16617), (G.d f16737)⟩
      · exact h
    have f10843 : G.Pos (G.R a) (G.R y) (G.R b) := G.rotP rfl rfl rfl g10842
    have f10844 : G.Pos a y u := G.gpp g10842 cu.c2 h10839 cu.c1 hab.t1
    have f10845 : G.Pos a y v := G.gpp g10842 cv.c2 h10839 cv.c1 hab.t1
    have f10846 : G.Pos a y w := G.gpp g10842 cw.c2 h10839 cw.c1 hab.t1
    have f10850 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl f10843
    have f10854 : G.Pos (G.R a) (G.R y) (G.R d) := G.gpp f10843 f157 f10840 (G.c f249) f70
    have f10855 : G.Pos (G.R a) (G.R y) (G.R e) := G.gpp f10843 f183 f10840 (G.d f230) f70
    have f10856 : G.Pos (G.R a) (G.R y) (G.R f) := G.gpp f10843 f205 f10840 (G.d f433) f70
    have f10857 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R u)) := G.gpp f10850 f987 f10841 (G.d f901) f884
    have f10858 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp f10850 f1025 f10841 f998 f884
    have f10859 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp f10850 f1057 f10841 f1035 f884
    have f10860 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f10850 f1228 f10841 f1576 f884
    have f10861 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f10850 f1369 f10841 (G.d f1491) f884
    have g10863 : G.Pos a (G.R d) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR md) (G.memR (G.memR my)) (Dis.n01 disad) (Dis.n02 disay) (Dis.n12 disdy) with h | h
      · exact h
      · exfalso
        have f15910 : G.Pos (G.R a) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl h
        have f15911 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f158) h (G.d f187) (G.d f10841) (G.c f892)
        have f15918 : G.Pos a y (G.R d) := G.gpq (G.d f1853) (G.d f187) h h10839 f15911
        have f15920 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10841) (G.c f1180) (G.d f884) h (G.c f892)
        have f15922 : G.Pos a (G.R (G.R u)) (G.R (G.R y)) := G.gpm (G.d f10841) f1234 (G.d f987) h (G.c f892)
        have f15924 : G.Pos a (G.R (G.R v)) (G.R (G.R y)) := G.gpm (G.d f10841) f1238 (G.d f1025) h (G.c f892)
        have f15928 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10841) f1247 (G.d f1228) h (G.c f892)
        have f15930 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10841) (G.d f1322) (G.d f1369) h (G.c f892)
        have f15932 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10841) (G.d f1316) (G.d f1472) h (G.c f892)
        have f15933 : G.Pos a (G.R d) (G.R y) := G.gpm (G.d ta.t0) h f15918 (G.d f799) (G.d f1853)
        have f15934 : G.Pos (G.R d) (G.R (G.R y)) (G.R a) := G.gpm (G.c f187) (G.d f812) (G.d h) (G.d f10854) (G.c f15933)
        have f15936 : G.Pos (G.R (G.R y)) (G.R d) (G.R (G.R b)) := G.gpq f1869 (G.d f15920) f1855 (G.c h) f1853
        have f15937 : G.Pos (G.R (G.R y)) (G.R d) (G.R (G.R u)) := G.gpq f1869 (G.d f15922) f1858 (G.c h) f1853
        have f15958 : G.Pos (G.R a) y (G.R d) := G.gpn f187 f15910 (G.d f846) (G.d h10839) (G.c f1232)
        have f15966 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f15934) f15910 (G.d f846) (G.d f1854) f15958
        have f15988 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f346) (G.d f15911) (G.d f15934) (G.c f957) f187
        have f15990 : G.Pos (G.R a) (G.R (G.R u)) (G.R (G.R y)) := G.gpq (G.d f449) (G.d f15911) (G.d f15934) (G.c f981) f187
        have f15992 : G.Pos (G.R a) (G.R (G.R v)) (G.R (G.R y)) := G.gpq (G.d f555) (G.d f15911) (G.d f15934) (G.c f1230) f187
        have f16092 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15920) f1499 (G.c f15988) f1061 (G.d f957)
        have f16094 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15920) f1492 (G.c f15988) f1343 (G.d f957)
        have f16096 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15920) f1599 (G.c f15988) f1442 (G.d f957)
        have f16101 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp (G.c f15920) (G.c f496) (G.d f15936) f1182 f1180
        have f16146 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15922) f1611 (G.c f15990) f1703 (G.d f981)
        have f16147 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15922) (G.d f1518) (G.c f15990) (G.c f1623) (G.d f981)
        have f16150 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R y)) := G.gpn (G.d f15937) (G.d f1682) (G.c f15922) (G.d f385) (G.d f1234)
        have f16152 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f15937) f1630 (G.c f15922) (G.d f367) (G.d f1234)
        have f16153 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R v)) := G.gpq (G.d f15928) (G.d f16150) (G.d f15924) (G.c f16146) (G.d f15922)
        have f16154 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R (G.R v)) := G.gpq (G.d f15930) (G.d f16150) (G.d f15924) (G.c f16147) (G.d f15922)
        have f16157 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f15928) (G.d f16152) (G.d f15932) (G.c f16146) (G.d f15922)
        have f16158 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.d f15930) (G.d f16152) (G.d f15932) (G.c f16147) (G.d f15922)
        have f16164 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15924) (G.d f1650) (G.c f15992) f1785 (G.d f1230)
        have f16175 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.c f15966) (G.d f1475) (G.c f15928) (G.c f1521) (G.d f1232)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), f15928, (G.d f1624), (G.d f1678), (G.c f1343), f15930, (G.c f1785), (G.c f1442), f15932, (G.c f1182), f15924, f15920, (G.d f1629), (G.d f1627), (G.c f1479), f16175, (G.c f1784), (G.c f1769), (G.c f16157), (G.c f1509), (G.c f16153), (G.d f16092), (G.c f1834), (G.c f1833), (G.c f16158), (G.c f1496), (G.c f16154), (G.d f16094), (G.c f1566), (G.d f16164), (G.d f16096), (G.d f16101)⟩
    have f10864 : G.Pos (G.R a) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm g10863
    have g10866 : G.Pos a (G.R e) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR me) (G.memR (G.memR my)) (Dis.n01 disae) (Dis.n02 disay) (Dis.n12 disey) with h | h
      · exact h
      · exfalso
        have f15315 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f158) h (G.d f188) (G.d f10841) (G.c f893)
        have f15321 : G.Pos a y (G.R e) := G.gpq (G.d f1853) (G.d f188) h h10839 f15315
        have f15323 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10841) (G.c f1184) (G.d f884) h (G.c f893)
        have f15325 : G.Pos a (G.R (G.R u)) (G.R (G.R y)) := G.gpm (G.d f10841) f1235 (G.d f987) h (G.c f893)
        have f15327 : G.Pos a (G.R (G.R v)) (G.R (G.R y)) := G.gpm (G.d f10841) f1239 (G.d f1025) h (G.c f893)
        have f15331 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10841) f1248 (G.d f1228) h (G.c f893)
        have f15333 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10841) f1380 (G.d f1369) h (G.c f893)
        have f15335 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10841) (G.d f1329) (G.d f1472) h (G.c f893)
        have f15336 : G.Pos a (G.R e) (G.R y) := G.gpm (G.d ta.t0) h f15321 (G.d f799) (G.d f1853)
        have f15337 : G.Pos (G.R e) (G.R (G.R y)) (G.R a) := G.gpm (G.c f188) (G.d f815) (G.d h) (G.d f10855) (G.c f15336)
        have f15339 : G.Pos (G.R (G.R y)) (G.R e) (G.R (G.R b)) := G.gpq f1872 (G.d f15323) f1855 (G.c h) f1853
        have f15340 : G.Pos (G.R (G.R y)) (G.R e) (G.R (G.R u)) := G.gpq f1872 (G.d f15325) f1858 (G.c h) f1853
        have f15390 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f640) (G.d f15315) (G.d f15337) (G.c f957) f188
        have f15392 : G.Pos (G.R a) (G.R (G.R u)) (G.R (G.R y)) := G.gpq f484 (G.d f15315) (G.d f15337) (G.c f981) f188
        have f15394 : G.Pos (G.R a) (G.R (G.R v)) (G.R (G.R y)) := G.gpq (G.d f669) (G.d f15315) (G.d f15337) (G.c f1230) f188
        have f15398 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f211 (G.d f15315) (G.d f15337) (G.c f1232) f188
        have f15489 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15323) f1499 (G.c f15390) f1061 (G.d f957)
        have f15491 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15323) f1492 (G.c f15390) f1343 (G.d f957)
        have f15493 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15323) f1599 (G.c f15390) f1442 (G.d f957)
        have f15498 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp (G.c f15323) (G.c f662) (G.d f15339) f1182 f1184
        have f15543 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15325) f1611 (G.c f15392) f1703 (G.d f981)
        have f15544 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15325) (G.d f1518) (G.c f15392) (G.c f1623) (G.d f981)
        have f15547 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R y)) := G.gpn (G.d f15340) (G.d f1682) (G.c f15325) (G.d f613) (G.d f1235)
        have f15549 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f15340) f1630 (G.c f15325) (G.d f601) (G.d f1235)
        have f15550 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R v)) := G.gpq (G.d f15331) (G.d f15547) (G.d f15327) (G.c f15543) (G.d f15325)
        have f15551 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R (G.R v)) := G.gpq (G.d f15333) (G.d f15547) (G.d f15327) (G.c f15544) (G.d f15325)
        have f15554 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f15331) (G.d f15549) (G.d f15335) (G.c f15543) (G.d f15325)
        have f15555 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.d f15333) (G.d f15549) (G.d f15335) (G.c f15544) (G.d f15325)
        have f15562 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15327) (G.d f1650) (G.c f15394) f1785 (G.d f1230)
        have f15575 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.c f15398) (G.d f1475) (G.c f15331) (G.c f1521) (G.d f1232)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), f15331, (G.d f1624), (G.d f1678), (G.c f1343), f15333, (G.c f1785), (G.c f1442), f15335, (G.c f1182), f15327, f15323, (G.d f1629), (G.d f1627), (G.c f1479), f15575, (G.c f1784), (G.c f1769), (G.c f15554), (G.c f1509), (G.c f15550), (G.d f15489), (G.c f1834), (G.c f1833), (G.c f15555), (G.c f1496), (G.c f15551), (G.d f15491), (G.c f1566), (G.d f15562), (G.d f15493), (G.d f15498)⟩
    have f10867 : G.Pos (G.R a) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm g10866
    have g10869 : G.Pos a (G.R f) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disaf) (Dis.n02 disay) (Dis.n12 disfy) with h | h
      · exact h
      · exfalso
        have f14734 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f158) h (G.d f208) (G.d f10841) (G.c f894)
        have f14739 : G.Pos a y (G.R f) := G.gpq (G.d f1853) (G.d f208) h h10839 f14734
        have f14741 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10841) f984 (G.d f884) h (G.c f894)
        have f14745 : G.Pos a (G.R (G.R v)) (G.R (G.R y)) := G.gpm (G.d f10841) f1240 (G.d f1025) h (G.c f894)
        have f14749 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10841) f1249 (G.d f1228) h (G.c f894)
        have f14751 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10841) f1381 (G.d f1369) h (G.c f894)
        have f14753 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10841) f1382 (G.d f1472) h (G.c f894)
        have f14754 : G.Pos a (G.R f) (G.R y) := G.gpm (G.d ta.t0) h f14739 (G.d f799) (G.d f1853)
        have f14755 : G.Pos (G.R f) (G.R (G.R y)) (G.R a) := G.gpm (G.c f208) (G.d f818) (G.d h) (G.d f10856) (G.c f14754)
        have f14757 : G.Pos (G.R (G.R y)) (G.R f) (G.R (G.R b)) := G.gpq f1875 (G.d f14741) f1855 (G.c h) f1853
        have f14807 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f779) (G.d f14734) (G.d f14755) (G.c f957) f208
        have f14811 : G.Pos (G.R a) (G.R (G.R v)) (G.R (G.R y)) := G.gpq f676 (G.d f14734) (G.d f14755) (G.c f1230) f208
        have f14815 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f299 (G.d f14734) (G.d f14755) (G.c f1232) f208
        have f14817 : G.Pos (G.R a) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f421 (G.d f14734) (G.d f14755) (G.c f1373) f208
        have f14902 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14741) f1499 (G.c f14807) f1061 (G.d f957)
        have f14904 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14741) f1492 (G.c f14807) f1343 (G.d f957)
        have f14906 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14741) f1599 (G.c f14807) f1442 (G.d f957)
        have f14910 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp (G.c f14741) (G.c f739) (G.d f14757) f1182 (G.d f984)
        have f14965 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14745) f1672 (G.c f14811) (G.c f1741) (G.d f1230)
        have f14966 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14745) (G.d f1519) (G.c f14811) (G.c f1678) (G.d f1230)
        have f14967 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14745) (G.d f1650) (G.c f14811) f1785 (G.d f1230)
        have f14984 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.c f14815) (G.d f1475) (G.c f14749) (G.c f1521) (G.d f1232)
        have f14985 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f14815) f1743 (G.c f14749) (G.c f1652) (G.d f1232)
        have f14990 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f14817) f1624 (G.c f14751) (G.c f1815) (G.d f1373)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), f14749, (G.d f1624), (G.d f1678), (G.c f1343), f14751, (G.c f1785), (G.c f1442), f14753, (G.c f1182), f14745, f14741, (G.d f1629), (G.d f1627), (G.c f1479), f14984, (G.c f1784), (G.c f1769), f14985, (G.c f1509), (G.d f14965), (G.d f14902), (G.c f1834), (G.c f1833), f14990, (G.c f1496), (G.d f14966), (G.d f14904), (G.c f1566), (G.d f14967), (G.d f14906), (G.d f14910)⟩
    have f10870 : G.Pos (G.R a) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm g10869
    have g10872 : G.Pos b u y := by
      rcases G.gp mb mu my (Dis.n00 disbu) (Dis.n00 disby) (Dis.n00 disuy) with h | h
      · exact h
      · exfalso
        have f14302 : G.Pos (G.R b) (G.R y) (G.R u) := G.rotP rfl rfl rfl h
        have f14303 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h (G.d f66) (G.d g10842) (G.c cu.c1)
        have f14304 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1001) h f1104 (G.d g10842) (G.c cu.c1)
        have f14306 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f898) h cu.c3 (G.d g10842) (G.c cu.c1)
        have f14311 : G.Pos b y (G.R (G.R v)) := G.gpn f87 h (G.c ruv.u2) (G.d g10842) (G.c cu.c1)
        have f14321 : G.Pos b y (G.R (G.R f)) := G.gpn f91 h (G.c ruf.u2) (G.d g10842) (G.c cu.c1)
        have f14324 : G.Pos u y (G.R (G.R a)) := G.gpm (G.d f1104) (G.d f10844) (G.d h) (G.c f958) (G.d cu.c1)
        have f14326 : G.Pos u y (G.R (G.R b)) := G.gpm (G.d cu.c3) (G.d f10844) (G.d h) (G.c f926) (G.d cu.c1)
        have f14330 : G.Pos u y (G.R (G.R v)) := G.gpm ruv.u2 (G.d f10844) (G.d h) f1465 (G.d cu.c1)
        have f14340 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl f14302
        have f14385 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f10870) (G.c g10842) (G.c h10839) (G.c f14321) (G.c f14303)
        have f14388 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g10842) ta.t0 (G.c f14304) tb.t0
        have f14403 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f1839 (G.d f14306) (G.d f14326) f1454 (G.c cu.c3)
        have f14429 : G.Pos (G.R (G.R v)) (G.R (G.R f)) y := G.gpq f1840 (G.d f14311) (G.d f14330) (G.d f1773) (G.d ruv.u2)
        have f14430 : G.Pos y (G.R (G.R v)) a := G.gpq tv.t2 (G.c g10842) ta.t0 (G.c f14311) tb.t0
        have f14469 : G.Pos (G.R (G.R f)) (G.R (G.R d)) y := G.gpq (G.c f1743) (G.d f14321) (G.c f14385) f1747 (G.c f91)
        have f14470 : G.Pos (G.R (G.R f)) (G.R (G.R e)) y := G.gpq (G.c f1624) (G.d f14321) (G.c f14385) f1816 (G.c f91)
        have f14471 : G.Pos (G.R (G.R f)) y (G.R (G.R a)) := G.gpq (G.d f14321) (G.c f1473) (G.c f1736) (G.c f10870) (G.d f122)
        have f14487 : G.Pos (G.R (G.R a)) (G.R (G.R y)) u := G.gpp f10841 (G.d f14324) (G.d f1852) (G.d f958) (G.c f14388)
        have f14495 : G.Pos (G.R (G.R a)) (G.R (G.R d)) y := G.gpq f1706 (G.d f14324) (G.d f14471) f1261 f1737
        have f14498 : G.Pos u (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f14487) f14326 (G.d f1113) (G.d f1859) f14324
        have f14500 : G.Pos u (G.R (G.R v)) (G.R (G.R y)) := G.gpm (G.d f14487) f14330 (G.d f1115) (G.d f1859) f14324
        have f14510 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14498) f14403 (G.d f1855) f1839 (G.d f14326)
        have f14526 : G.Pos (G.R (G.R v)) (G.R (G.R d)) y := G.gpq (G.c f1741) (G.d f14330) (G.c f14430) (G.c f1733) (G.c f1465)
        have f14527 : G.Pos (G.R (G.R v)) (G.R (G.R e)) y := G.gpq (G.c f1678) (G.d f14330) (G.c f14430) (G.c f1808) (G.c f1465)
        have f14531 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14500) f14429 (G.d f1861) f1840 (G.d f14330)
        have f14562 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f884) f14340 f1181 (G.d f10850) f901
        have f14566 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp f14562 f1455 f14340 f1182 f1181
        have f14570 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f14562 f1507 f14340 f1061 f1181
        have f14572 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f14562 f1494 f14340 f1343 f1181
        have f14696 : G.Pos a y (G.R (G.R d)) := G.gpp h10839 (G.d f1743) (G.d f14385) f1232 f1371
        have f14697 : G.Pos a y (G.R (G.R e)) := G.gpp h10839 (G.d f1624) (G.d f14385) f1373 f1371
        have f14698 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10841) (G.d f14385) (G.d f1472) (G.d f1853) (G.d f14388)
        have f14699 : G.Pos a (G.R (G.R v)) (G.R (G.R y)) := G.gpm f14698 (G.d f14430) (G.c f1785) (G.d f1853) (G.d f14385)
        have f14701 : G.Pos (G.R (G.R f)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14698) f14469 (G.d f1873) (G.c f1743) (G.c f14385)
        have f14702 : G.Pos (G.R (G.R f)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14698) f14470 (G.d f1873) (G.c f1624) (G.c f14385)
        have f14705 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10841) f14696 (G.d f1228) (G.d f1853) (G.d f14388)
        have f14706 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10841) f14697 (G.d f1369) (G.d f1853) (G.d f14388)
        have f14707 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14699) f14526 (G.d f1861) (G.c f1741) (G.c f14430)
        have f14708 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14699) f14527 (G.d f1861) (G.c f1678) (G.c f14430)
        have f14711 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpn (G.d f1475) (G.c f14469) (G.d f1629) (G.d f14696) f1743
        have f14715 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10860) f14711 (G.d f1474) (G.d f1867) (G.c f14495)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), f14705, (G.d f1624), (G.d f1678), (G.c f1343), f14706, (G.c f1785), (G.c f1442), f14698, (G.c f1182), f14699, (G.d f14562), (G.d f1629), (G.d f1627), (G.c f1479), f14715, (G.c f1784), (G.c f1769), (G.d f14701), (G.c f1509), (G.d f14707), (G.d f14570), (G.c f1834), (G.c f1833), (G.d f14702), (G.c f1496), (G.d f14708), (G.d f14572), (G.c f1566), (G.d f14531), (G.d f14510), (G.d f14566)⟩
    have f10874 : G.Pos b (G.R (G.R d)) y := G.gpq (G.c f1721) (G.d g10842) g10872 (G.d f1598) (G.c cu.c1)
    have f10875 : G.Pos b (G.R (G.R e)) y := G.gpq (G.c f1804) (G.d g10842) g10872 (G.d f1516) (G.c cu.c1)
    have f10876 : G.Pos u y v := G.gpq (G.d f10844) ruv.u0 (G.d luv.u0) (G.c g10872) (G.d cu.c1)
    have f10877 : G.Pos u y w := G.gpq (G.d f10844) ruw.u0 (G.d luw.u0) (G.c g10872) (G.d cu.c1)
    have f10878 : G.Pos u (G.R (G.R d)) y := G.gpp (G.c ldu.u2) (G.c g10872) (G.d f1721) (G.d f10844) (G.d cu.c1)
    have f10879 : G.Pos u (G.R (G.R e)) y := G.gpp (G.c leu.u2) (G.c g10872) (G.d f1804) (G.d f10844) (G.d cu.c1)
    have f10889 : G.Pos (G.R (G.R d)) y v := G.gpp (G.c f10874) (G.d ldv.v2) (G.c f10864) f1792 (G.c f295)
    have f10890 : G.Pos (G.R (G.R d)) y w := G.gpp (G.c f10874) (G.d ldw.v2) (G.c f10864) f1799 (G.c f295)
    have g10926 : G.Pos b v y := by
      rcases G.gp mb mv my (Dis.n00 disbv) (Dis.n00 disby) (Dis.n00 disvy) with h | h
      · exact h
      · exfalso
        have f13850 : G.Pos (G.R b) (G.R y) (G.R v) := G.rotP rfl rfl rfl h
        have f13851 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h f78 (G.d g10842) (G.c cv.c1)
        have f13852 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1001) h f1105 (G.d g10842) (G.c cv.c1)
        have f13854 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f898) h cv.c3 (G.d g10842) (G.c cv.c1)
        have f13886 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl f13850
        have f13923 : G.Pos (G.R a) u y := G.gpq (G.d cu.c2) (G.d f13851) (G.d h10839) f66 (G.d hab.t1)
        have f13935 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g10842) ta.t0 (G.c f13852) tb.t0
        have f13937 : G.Pos y (G.R (G.R a)) (G.R (G.R d)) := G.gpq ta.t2 (G.d f10874) td.t2 (G.c f13852) tb.t0
        have f13938 : G.Pos y (G.R (G.R a)) (G.R (G.R e)) := G.gpq ta.t2 (G.d f10875) te.t2 (G.c f13852) tb.t0
        have f13952 : G.Pos y (G.R (G.R b)) a := G.gpq tb.t2 (G.c g10842) ta.t0 (G.c f13854) tb.t0
        have f13953 : G.Pos y (G.R (G.R b)) u := G.gpq tb.t2 (G.d g10872) tu.t0 (G.c f13854) tb.t0
        have f13954 : G.Pos y (G.R (G.R b)) (G.R (G.R d)) := G.gpq tb.t2 (G.d f10874) td.t2 (G.c f13854) tb.t0
        have f14106 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f884) f13886 f1182 (G.d f10850) (G.c f998)
        have f14114 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f14106 f1509 f13886 f1061 f1182
        have f14116 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f14106 f1496 f13886 f1343 f1182
        have f14118 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp f14106 f1566 f13886 f1442 f1182
        have f14122 : G.Pos (G.R (G.R v)) (G.R (G.R y)) a := G.gpm (G.d f1182) (G.d f10858) (G.d f13886) (G.c f1025) (G.d f998)
        have f14129 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f13886) (G.c f1741) (G.d f1509) f14122 (G.d f1182)
        have f14131 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpq (G.d f13886) (G.c f1678) (G.d f1496) f14122 (G.d f1182)
        have f14133 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpq (G.d f13886) f1785 (G.d f1566) f14122 (G.d f1182)
        have f14248 : G.Pos u y (G.R (G.R f)) := G.gpp (G.c f13923) (G.c f1839) (G.d f13953) (G.c f1088) f966
        have f14249 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f10870) (G.c f10844) (G.c h10839) (G.c f14248) (G.d f13923)
        have f14250 : G.Pos y (G.R (G.R f)) (G.R (G.R d)) := G.gpq (G.d f10870) (G.d f10878) (G.d f10864) (G.c f14248) (G.d f13923)
        have f14251 : G.Pos y (G.R (G.R f)) (G.R (G.R e)) := G.gpq (G.d f10870) (G.d f10879) (G.d f10867) (G.c f14248) (G.d f13923)
        have f14253 : G.Pos a y (G.R (G.R d)) := G.gpp (G.d f13935) (G.c f1061) (G.d f13952) (G.d f1228) (G.d f884)
        have f14254 : G.Pos a y (G.R (G.R e)) := G.gpp (G.d f13935) (G.c f1343) (G.d f13952) (G.d f1369) (G.d f884)
        have f14257 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10841) f14253 (G.d f1228) (G.d f1853) (G.d f13935)
        have f14258 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10841) f14254 (G.d f1369) (G.d f1853) (G.d f13935)
        have f14259 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10841) (G.d f14249) (G.d f1472) (G.d f1853) (G.d f13935)
        have f14264 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpp (G.d f13937) (G.c f1479) (G.d f13954) (G.d f1474) (G.d f1576)
        have f14267 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10860) f14264 (G.d f1474) (G.d f1867) (G.d f13937)
        have f14268 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10860) (G.d f14250) (G.d f1706) (G.d f1867) (G.d f13937)
        have f14271 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10861) (G.d f14251) f1626 (G.d f1870) (G.d f13938)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), f14257, (G.d f1624), (G.d f1678), (G.c f1343), f14258, (G.c f1785), (G.c f1442), f14259, (G.c f1182), (G.d f14122), (G.d f14106), (G.d f1629), (G.d f1627), (G.c f1479), f14267, (G.c f1784), (G.c f1769), f14268, (G.c f1509), (G.d f14129), (G.d f14114), (G.c f1834), (G.c f1833), f14271, (G.c f1496), (G.d f14131), (G.d f14116), (G.c f1566), (G.d f14133), (G.d f14118), (G.d f13886)⟩
    have f10929 : G.Pos v y w := G.gpq (G.d f10845) rvw.u0 (G.d lvw.u0) (G.c g10926) (G.d cv.c1)
    have g10950 : G.Pos b w y := by
      rcases G.gp mb mw my (Dis.n00 disbw) (Dis.n00 disby) (Dis.n00 diswy) with h | h
      · exact h
      · exfalso
        have f13386 : G.Pos (G.R b) (G.R y) (G.R w) := G.rotP rfl rfl rfl h
        have f13387 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h f79 (G.d g10842) (G.c cw.c1)
        have f13388 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1001) h f1106 (G.d g10842) (G.c cw.c1)
        have f13390 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f898) h cw.c3 (G.d g10842) (G.c cw.c1)
        have f13421 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl f13386
        have f13457 : G.Pos (G.R a) u y := G.gpq (G.d cu.c2) (G.d f13387) (G.d h10839) f66 (G.d hab.t1)
        have f13473 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g10842) ta.t0 (G.c f13388) tb.t0
        have f13476 : G.Pos y (G.R (G.R a)) (G.R (G.R d)) := G.gpq ta.t2 (G.d f10874) td.t2 (G.c f13388) tb.t0
        have f13477 : G.Pos y (G.R (G.R a)) (G.R (G.R e)) := G.gpq ta.t2 (G.d f10875) te.t2 (G.c f13388) tb.t0
        have f13491 : G.Pos y (G.R (G.R b)) a := G.gpq tb.t2 (G.c g10842) ta.t0 (G.c f13390) tb.t0
        have f13492 : G.Pos y (G.R (G.R b)) u := G.gpq tb.t2 (G.d g10872) tu.t0 (G.c f13390) tb.t0
        have f13494 : G.Pos y (G.R (G.R b)) (G.R (G.R d)) := G.gpq tb.t2 (G.d f10874) td.t2 (G.c f13390) tb.t0
        have f13652 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f884) f13421 f1183 (G.d f10850) (G.c f1035)
        have f13660 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f13652 f1511 f13421 f1061 f1183
        have f13662 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f13652 f1498 f13421 f1343 f1183
        have f13664 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp f13652 f1568 f13421 f1442 f1183
        have f13668 : G.Pos (G.R (G.R w)) (G.R (G.R y)) a := G.gpm (G.d f1183) (G.d f10859) (G.d f13421) (G.c f1057) (G.d f1035)
        have f13676 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f13421) (G.c f1742) (G.d f1511) f13668 (G.d f1183)
        have f13678 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpq (G.d f13421) (G.c f1679) (G.d f1498) f13668 (G.d f1183)
        have f13680 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpq (G.d f13421) (G.c f1787) (G.d f1568) f13668 (G.d f1183)
        have f13802 : G.Pos u y (G.R (G.R f)) := G.gpp (G.c f13457) (G.c f1839) (G.d f13492) (G.c f1088) f966
        have f13803 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f10870) (G.c f10844) (G.c h10839) (G.c f13802) (G.d f13457)
        have f13804 : G.Pos y (G.R (G.R f)) (G.R (G.R d)) := G.gpq (G.d f10870) (G.d f10878) (G.d f10864) (G.c f13802) (G.d f13457)
        have f13805 : G.Pos y (G.R (G.R f)) (G.R (G.R e)) := G.gpq (G.d f10870) (G.d f10879) (G.d f10867) (G.c f13802) (G.d f13457)
        have f13806 : G.Pos a y (G.R (G.R d)) := G.gpp (G.d f13473) (G.c f1061) (G.d f13491) (G.d f1228) (G.d f884)
        have f13807 : G.Pos a y (G.R (G.R e)) := G.gpp (G.d f13473) (G.c f1343) (G.d f13491) (G.d f1369) (G.d f884)
        have f13810 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10841) f13806 (G.d f1228) (G.d f1853) (G.d f13473)
        have f13811 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10841) f13807 (G.d f1369) (G.d f1853) (G.d f13473)
        have f13812 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10841) (G.d f13803) (G.d f1472) (G.d f1853) (G.d f13473)
        have f13820 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpp (G.d f13476) (G.c f1479) (G.d f13494) (G.d f1474) (G.d f1576)
        have f13823 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10860) f13820 (G.d f1474) (G.d f1867) (G.d f13476)
        have f13824 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10860) (G.d f13804) (G.d f1706) (G.d f1867) (G.d f13476)
        have f13827 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10861) (G.d f13805) f1626 (G.d f1870) (G.d f13477)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1475), (G.d f1743), (G.d f1742), (G.c f1061), f13810, (G.d f1624), (G.d f1679), (G.c f1343), f13811, (G.d f1787), (G.c f1442), f13812, (G.c f1183), (G.d f13668), (G.d f13652), (G.d f1629), (G.d f1628), (G.c f1479), f13823, (G.d f1789), (G.c f1769), f13824, (G.c f1511), (G.d f13676), (G.d f13660), (G.d f1835), (G.c f1833), f13827, (G.c f1498), (G.d f13678), (G.d f13662), (G.c f1568), (G.d f13680), (G.d f13664), (G.d f13421)⟩
    have g10953 : G.Pos b (G.R y) w := by
      rcases G.gp mb mw (G.memR my) (Dis.n00 disbw) (Dis.n01 disby) (Dis.n01 diswy) with h | h
      · exfalso
        have f12926 : G.Pos b a (G.R y) := G.gpq (G.c cw.c1) (G.d tb.t0) h (G.d g10842) g10950
        have f12927 : G.Pos b u (G.R y) := G.gpq (G.c ruw.u0) (G.d tb.t0) h g10872 g10950
        have f12928 : G.Pos b v (G.R y) := G.gpq (G.c rvw.u0) (G.d tb.t0) h g10926 g10950
        have f12933 : G.Pos w a (G.R y) := G.gpp (G.d f10846) (G.c h) (G.d cw.c1) (G.d tw.t0) (G.c g10950)
        have f12934 : G.Pos w u (G.R y) := G.gpp (G.d f10877) (G.c h) (G.d ruw.u0) (G.d tw.t0) (G.c g10950)
        have f12935 : G.Pos w v (G.R y) := G.gpp (G.d f10929) (G.c h) (G.d rvw.u0) (G.d tw.t0) (G.c g10950)
        have f12954 : G.Pos a (G.R y) u := G.gpq (G.d ta.t0) cu.c1 f10844 (G.c f12926) g10842
        have f12955 : G.Pos a (G.R y) v := G.gpq (G.d ta.t0) cv.c1 f10845 (G.c f12926) g10842
        have f12965 : G.Pos u (G.R y) v := G.gpq (G.d f12954) ruv.u0 (G.d luv.u0) (G.c f12927) (G.d cu.c1)
        exact G.no7 ma my (G.memR my) mb mw mv mu
          ⟨(G.d ta.t0), g10842, f10846, f10845, f10844, (G.c f12926), (G.c f12933), f12955, f12954, cw.c1, cv.c1, cu.c1, lvw.u0, luw.u0, luv.u0, tb.t0, tw.t0, tv.t0, tu.t0, (G.d g10950), (G.d g10926), (G.d g10872), (G.c f10929), (G.c f10877), (G.c f10876), (G.d h), (G.d f12928), (G.d f12927), (G.d f12935), (G.d f12934), (G.c f12965), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c buvw.u0)⟩
      · exact h
    have f10954 : G.Pos (G.R b) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl g10953
    have f10955 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f10954
    have g10956 : G.Pos b (G.R y) (G.R w) := by
      rcases G.gp mb (G.memR mw) (G.memR my) (Dis.n01 disbw) (Dis.n01 disby) (Dis.n11 diswy) with h | h
      · exfalso
        have f12497 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f12527 : G.Pos (G.R (G.R b)) w y := G.rotP rfl (G.cube w).symm (G.cube y).symm f12497
        have f12541 : G.Pos (G.R (G.R w)) (G.R (G.R y)) a := G.gpn (G.c f1057) (G.c f12497) (G.c f1177) (G.d f10859) (G.d f545)
        have f12543 : G.Pos (G.R (G.R w)) (G.R (G.R y)) u := G.gpp f12541 (G.d f1125) (G.c f12497) (G.c f1466) (G.c f1177)
        have f12547 : G.Pos (G.R (G.R w)) (G.R (G.R y)) w := G.gpp f12541 (G.d f1159) (G.c f12497) f1765 (G.c f1177)
        have f12550 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f12541 (G.c f1580) (G.c f12497) (G.c f1742) (G.c f1177)
        have f12758 : G.Pos w y (G.R (G.R w)) := G.gpn (G.d f1765) (G.c f12527) (G.c f1214) (G.d f10846) (G.c f929)
        have f12830 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1228) (G.d f12541) (G.d f10841) (G.d f1742) (G.d f1057)
        have f12838 : G.Pos (G.R (G.R w)) u y := G.gpq f12543 (G.d f12758) (G.d f1864) (G.d f1734) f12547
        have f12839 : G.Pos (G.R (G.R w)) (G.R (G.R d)) y := G.gpq f12550 f12838 (G.d f1864) (G.c f1735) f12543
        have f12848 : G.Pos (G.R (G.R d)) a y := G.gpm (G.d f1867) f1742 (G.c f12830) (G.c f12839) (G.d f12550)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10842, f10846, f10845, f10844, (G.c f12848), cw.c1, cv.c1, cu.c1, (G.c f1598), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10950), (G.d g10926), (G.d g10872), (G.d f10874), (G.c f10929), (G.c f10877), (G.c f10890), (G.c f10876), (G.c f10889), (G.d f10878), (G.c rvw.u0), (G.c ruw.u0), (G.c f1799), (G.c ruv.u0), (G.c f1792), (G.c f1721), (G.c buvw.u0), (G.c f1798), (G.c f1763), (G.c f1756)⟩
      · exact h
    have f10957 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl g10956
    have f10958 : G.Pos b (G.R y) (G.R (G.R a)) := G.gpp g10956 f1106 g10953 f138 f946
    have f10963 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpp g10956 cw.c3 g10953 f945 f946
    have f10964 : G.Pos b (G.R y) (G.R (G.R w)) := G.gpp g10956 (G.c f1190) f10963 (G.d f680) f945
    have f10967 : G.Pos b (G.R y) (G.R (G.R v)) := G.gpp g10956 f1791 g10953 (G.d f844) f946
    have f10969 : G.Pos (G.R (G.R b)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f10957
    have f10970 : G.Pos (G.R b) (G.R (G.R y)) a := G.gpp f10957 f146 f10954 f1177 (G.c f682)
    have f10976 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R b)) := G.gpp f10957 f827 f10954 (G.c f1060) (G.c f682)
    have f10981 : G.Pos (G.R (G.R b)) y (G.R a) := G.gpp f10969 f1187 f10955 (G.c f912) f1214
    have f10985 : G.Pos (G.R (G.R b)) y b := G.gpp f10969 f1190 f10955 (G.c cw.c3) f1214
    have f10987 : G.Pos (G.R (G.R b)) y (G.R b) := G.gpp f10969 f1060 f10955 (G.c f904) f1214
    have g11016 : G.Pos b (G.R y) d := by
      rcases G.gp mb md (G.memR my) (Dis.n00 disbd) (Dis.n01 disby) (Dis.n01 disdy) with h | h
      · exfalso
        have f12249 : G.Pos (G.R b) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f12273 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm f12249
        have f12364 : G.Pos (G.R (G.R d)) a y := G.gpn (G.c f12273) (G.d f1232) (G.c f10864) (G.d f1061) (G.c f1499)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10842, f10846, f10845, f10844, (G.c f12364), cw.c1, cv.c1, cu.c1, (G.c f1598), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10950), (G.d g10926), (G.d g10872), (G.d f10874), (G.c f10929), (G.c f10877), (G.c f10890), (G.c f10876), (G.c f10889), (G.d f10878), (G.c rvw.u0), (G.c ruw.u0), (G.c f1799), (G.c ruv.u0), (G.c f1792), (G.c f1721), (G.c buvw.u0), (G.c f1798), (G.c f1763), (G.c f1756)⟩
      · exact h
    have f11017 : G.Pos (G.R b) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl g11016
    have f11023 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f11017
    have f11024 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R u)) := G.gpp f11017 f1175 f10970 f303 f1062
    have f11028 : G.Pos (G.R b) (G.R d) y := G.gpq f11017 (G.d f10987) (G.d f1857) f135 f10976
    have f11033 : G.Pos (G.R (G.R b)) y u := G.gpp f11023 (G.d f966) f10981 f1713 f1499
    have f11035 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f11023 f1492 f10981 f1479 f1499
    have f11036 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f11023 f1599 f10981 f1769 f1499
    have f11037 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R y) := G.gpq f11023 (G.d f10963) (G.d tb.t2) f1174 f10985
    have f11038 : G.Pos (G.R b) (G.R (G.R u)) y := G.gpq f11024 (G.d f10987) (G.d f1857) f899 f10976
    have f11042 : G.Pos (G.R (G.R b)) u (G.R y) := G.gpq f11033 (G.d f10963) (G.d tb.t2) (G.c cu.c3) f10985
    have f11043 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R y) := G.gpq f11035 f11042 (G.d tb.t2) f1803 f11033
    have g11082 : G.Pos b (G.R y) (G.R (G.R d)) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR my) (Dis.n02 disbd) (Dis.n01 disby) (Dis.n21 disdy) with h | h
      · exfalso
        have f11908 : G.Pos (G.R b) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl h
        have f11909 : G.Pos b a (G.R y) := G.gpm h (G.c f1001) (G.d f1598) f10958 (G.d f1260)
        have f11912 : G.Pos (G.R (G.R d)) a (G.R y) := G.gpn (G.c f11037) f1598 (G.c h) (G.d f1061) (G.c f1174)
        have f11931 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R w)) := G.gpp (G.c h) (G.c f1511) (G.c f11037) (G.c f1698) (G.c f1174)
        have f11932 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpp (G.c h) (G.c f1479) (G.c f11037) f1480 (G.c f1174)
        have f11933 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpp (G.c h) (G.c f1769) (G.c f11037) (G.c f1747) (G.c f1174)
        have f11934 : G.Pos (G.R (G.R b)) (G.R d) y := G.rotP rfl rfl (G.cube y).symm f11908
        have f11963 : G.Pos a (G.R y) (G.R (G.R a)) := G.gpp (G.c f11909) (G.d f1228) (G.c f11912) f1001 (G.c f1598)
        have f11976 : G.Pos a (G.R y) (G.R d) := G.gpp (G.c f11909) f1247 (G.c f11912) f1003 (G.c f1598)
        have f11977 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpp (G.c f10963) (G.c ta.t0) (G.c tb.t2) (G.d f11909) (G.c tb.t0)
        have f11980 : G.Pos (G.R y) (G.R (G.R w)) a := G.gpp (G.c f10964) (G.c ta.t0) (G.c tw.t2) (G.d f11909) (G.c tb.t0)
        have f12001 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f11912) (G.c f1343) (G.d f11977) (G.c f1475) (G.c f1061)
        have f12002 : G.Pos a (G.R y) (G.R (G.R f)) := G.gpp (G.c f11912) (G.c f1442) (G.d f11977) (G.d f1743) (G.c f1061)
        have f12045 : G.Pos (G.R (G.R w)) (G.R (G.R e)) (G.R y) := G.gpq (G.c f1628) (G.d f10964) (G.d f11931) (G.d f1524) f1698
        have f12046 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R y) := G.gpq (G.c f1789) (G.d f10964) (G.d f11931) (G.d f1774) f1698
        have f12047 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpn f1629 (G.c f11043) (G.c f1833) (G.d f11932) (G.d f1479)
        have f12048 : G.Pos (G.R (G.R b)) y a := G.gpn f1180 f10981 (G.d f957) f11934 (G.c f346)
        have f12051 : G.Pos (G.R d) y a := G.gpp (G.c f11934) (G.c f1062) (G.c f11028) (G.d f1180) (G.c f135)
        have f12161 : G.Pos a (G.R (G.R a)) y := G.gpm (G.d f12051) f11963 (G.c f892) (G.d ta.t0) f11976
        have f12162 : G.Pos a (G.R (G.R d)) y := G.gpm f12161 (G.c f11912) (G.d f1228) (G.d ta.t0) f11963
        have f12163 : G.Pos a (G.R (G.R e)) y := G.gpm f12161 f12001 (G.d f1369) (G.d ta.t0) f11963
        have f12164 : G.Pos a (G.R (G.R f)) y := G.gpm f12161 f12002 (G.d f1472) (G.d ta.t0) f11963
        have f12178 : G.Pos a (G.R (G.R w)) y := G.gpm (G.d f12051) (G.d f11980) f1243 (G.d ta.t0) f11976
        have f12207 : G.Pos (G.R (G.R w)) y (G.R (G.R d)) := G.gpp (G.c f12178) (G.d f11931) (G.d tw.t2) (G.c f1742) (G.c f11980)
        have f12208 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp (G.c f12178) f12045 (G.d tw.t2) (G.c f1679) (G.c f11980)
        have f12209 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f12178) f12046 (G.d tw.t2) (G.c f1787) (G.c f11980)
        have f12226 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.c f12163) (G.d f11932) (G.d te.t2) f1475 (G.d f12001)
        have f12227 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) f1624 (G.c f12163) f12047 (G.d f12001)
        have f12229 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp (G.c f12164) (G.d f11933) (G.d tf.t2) (G.c f1743) (G.d f12002)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
          ⟨(G.c f1475), (G.d f1743), (G.d f1742), (G.c f1061), f12162, (G.d f1624), (G.d f1679), (G.c f1343), f12163, (G.d f1787), (G.c f1442), f12164, (G.c f1183), f12178, (G.d f12048), (G.d f1629), (G.d f1628), (G.c f1479), (G.d f12226), (G.d f1789), (G.c f1769), (G.d f12229), (G.c f1511), (G.d f12207), (G.d f11023), (G.d f1835), (G.c f1833), f12227, (G.c f1498), (G.d f12208), (G.d f11035), (G.c f1568), (G.d f12209), (G.d f11036), (G.d f10955)⟩
      · exact h
    have f11083 : G.Pos (G.R b) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm g11082
    have f11084 : G.Pos b (G.R y) u := G.gpp f10958 (G.c f1721) g11082 f1104 (G.d f1260)
    have f11088 : G.Pos (G.R (G.R b)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f11083
    have f11094 : G.Pos (G.R (G.R b)) y (G.R (G.R v)) := G.gpp f10981 (G.c f496) f11088 f1186 (G.c f346)
    have g11097 : G.Pos u (G.R y) (G.R u) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exfalso
        have f11723 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f11746 : G.Pos (G.R (G.R u)) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm f11723
        have f11756 : G.Pos (G.R (G.R u)) (G.R (G.R y)) a := G.gpn (G.c f987) (G.c f11723) (G.d f982) (G.d f10857) (G.d f591)
        have f11837 : G.Pos (G.R (G.R u)) a y := G.gpp (G.d f963) (G.c f11038) (G.c f1175) f11746 (G.d f1123)
        have f11866 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1228) (G.d f11756) (G.d f10841) (G.c f1703) (G.d f987)
        have f11872 : G.Pos a y (G.R (G.R d)) := G.gpn f11866 (G.c f11837) (G.c f1703) (G.d f1853) (G.d f11756)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10842, f10846, f10845, f10844, f11872, cw.c1, cv.c1, cu.c1, (G.c f1598), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10950), (G.d g10926), (G.d g10872), (G.d f10874), (G.c f10929), (G.c f10877), (G.c f10890), (G.c f10876), (G.c f10889), (G.d f10878), (G.c rvw.u0), (G.c ruw.u0), (G.c f1799), (G.c ruv.u0), (G.c f1792), (G.c f1721), (G.c buvw.u0), (G.c f1798), (G.c f1763), (G.c f1756)⟩
      · exact h
    have f11098 : G.Pos (G.R u) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl g11097
    have f11106 : G.Pos u (G.R y) (G.R (G.R u)) := G.gpq (G.d f11084) (G.d f585) f1727 g11097 (G.d f111)
    have f11107 : G.Pos u (G.R y) (G.R (G.R v)) := G.gpq (G.d f11084) f1041 ruv.u2 g11097 (G.d f111)
    have f11115 : G.Pos (G.R (G.R u)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f11098
    have f11141 : G.Pos u (G.R (G.R v)) y := G.gpm (G.d f11115) f11107 (G.d f1635) (G.d tu.t0) f11106
    have f11152 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R y) := G.gpq f1840 (G.d f10967) (G.d f11107) (G.d f1773) (G.d ruv.u2)
    have f11159 : G.Pos (G.R (G.R v)) y (G.R (G.R f)) := G.gpp (G.c f11141) f11152 (G.d tv.t2) f1840 (G.d f11107)
    have f11169 : G.Pos (G.R (G.R u)) y (G.R a) := G.gpp f11115 (G.c f328) (G.c f11038) (G.c f989) (G.d f1123)
    have g11214 : G.Pos u (G.R y) d := by
      rcases G.gp mu md (G.memR my) (Dis.n00 disud) (Dis.n01 disuy) (Dis.n01 disdy) with h | h
      · exfalso
        have f11589 : G.Pos (G.R u) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f11603 : G.Pos (G.R (G.R u)) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm f11589
        have f11654 : G.Pos (G.R (G.R d)) a y := G.gpn (G.c f11603) (G.d f1232) (G.c f10864) (G.d f1703) (G.c f1611)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10842, f10846, f10845, f10844, (G.c f11654), cw.c1, cv.c1, cu.c1, (G.c f1598), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10950), (G.d g10926), (G.d g10872), (G.d f10874), (G.c f10929), (G.c f10877), (G.c f10890), (G.c f10876), (G.c f10889), (G.d f10878), (G.c rvw.u0), (G.c ruw.u0), (G.c f1799), (G.c ruv.u0), (G.c f1792), (G.c f1721), (G.c buvw.u0), (G.c f1798), (G.c f1763), (G.c f1756)⟩
      · exact h
    have f11215 : G.Pos (G.R u) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl g11214
    have f11221 : G.Pos (G.R (G.R u)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f11215
    have f11234 : G.Pos (G.R (G.R u)) y (G.R (G.R e)) := G.gpp f11221 (G.d f1518) f11169 f1606 f1611
    have f11236 : G.Pos (G.R (G.R d)) (G.R (G.R v)) y := G.gpm (G.d f11221) (G.c f1672) (G.d f1617) (G.c f10864) (G.c f1611)
    have f11238 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f11221) (G.c f1652) (G.d f1622) (G.c f10864) (G.c f1611)
    have f11250 : G.Pos (G.R (G.R e)) (G.R (G.R v)) y := G.gpm (G.d f11234) f1519 (G.d f1613) (G.c f10867) f1518
    have f11252 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpm (G.d f11234) (G.c f1815) (G.d f1615) (G.c f10867) f1518
    have g11388 : G.Pos d e (G.R y) := by
      rcases G.gp md me (G.memR my) (Dis.n00 disde) (Dis.n01 disdy) (Dis.n01 disey) with h | h
      · exact h
      · exfalso
        have f11524 : G.Pos (G.R d) (G.R (G.R y)) (G.R e) := G.rotP rfl rfl rfl h
        have f11530 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl f11524
        have f11552 : G.Pos (G.R (G.R d)) a y := G.gpn f11530 (G.d f1232) (G.c f10864) (G.d f1475) (G.c f1521)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10842, f10846, f10845, f10844, (G.c f11552), cw.c1, cv.c1, cu.c1, (G.c f1598), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10950), (G.d g10926), (G.d g10872), (G.d f10874), (G.c f10929), (G.c f10877), (G.c f10890), (G.c f10876), (G.c f10889), (G.d f10878), (G.c rvw.u0), (G.c ruw.u0), (G.c f1799), (G.c ruv.u0), (G.c f1792), (G.c f1721), (G.c buvw.u0), (G.c f1798), (G.c f1763), (G.c f1756)⟩
    have f11389 : G.Pos (G.R d) (G.R e) (G.R (G.R y)) := G.rotP rfl rfl rfl g11388
    have f11390 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm f11389
    have g11439 : G.Pos a (G.R (G.R b)) y := by
      rcases G.gp ma (G.memR (G.memR mb)) my (Dis.n02 disab) (Dis.n00 disay) (Dis.n20 disby) with h | h
      · exact h
      · exfalso
        have f11487 : G.Pos a y (G.R (G.R d)) := G.gpp h10839 (G.c f1061) h f1232 f957
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10842, f10846, f10845, f10844, f11487, cw.c1, cv.c1, cu.c1, (G.c f1598), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10950), (G.d g10926), (G.d g10872), (G.d f10874), (G.c f10929), (G.c f10877), (G.c f10890), (G.c f10876), (G.c f10889), (G.d f10878), (G.c rvw.u0), (G.c ruw.u0), (G.c f1799), (G.c ruv.u0), (G.c f1792), (G.c f1721), (G.c buvw.u0), (G.c f1798), (G.c f1763), (G.c f1756)⟩
    have g11442 : G.Pos a (G.R (G.R u)) y := by
      rcases G.gp ma (G.memR (G.memR mu)) my (Dis.n02 disau) (Dis.n00 disay) (Dis.n20 disuy) with h | h
      · exact h
      · exfalso
        have f11467 : G.Pos a y (G.R (G.R d)) := G.gpp h10839 (G.c f1703) h f1232 f981
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10842, f10846, f10845, f10844, f11467, cw.c1, cv.c1, cu.c1, (G.c f1598), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10950), (G.d g10926), (G.d g10872), (G.d f10874), (G.c f10929), (G.c f10877), (G.c f10890), (G.c f10876), (G.c f10889), (G.d f10878), (G.c rvw.u0), (G.c ruw.u0), (G.c f1799), (G.c ruv.u0), (G.c f1792), (G.c f1721), (G.c buvw.u0), (G.c f1798), (G.c f1763), (G.c f1756)⟩
    have f11444 : G.Pos a (G.R (G.R v)) y := G.gpm g11442 f1230 (G.c f1682) h10839 f981
    have f11446 : G.Pos a (G.R (G.R f)) y := G.gpm g11442 f1371 (G.d f1630) h10839 f981
    rcases G.gp ma (G.memR (G.memR md)) my (Dis.n02 disad) (Dis.n00 disay) (Dis.n20 disdy) with h | h
    · have f11456 : G.Pos a (G.R (G.R e)) y := G.gpm h f1373 (G.c f1475) h10839 f1232
      exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) my
        ⟨(G.c f1475), (G.d f1743), (G.d f1741), (G.c f1061), h, (G.d f1624), (G.d f1678), (G.c f1343), f11456, (G.c f1785), (G.c f1442), f11446, (G.c f1182), f11444, g11439, (G.d f1629), (G.d f1627), (G.c f1479), f11390, (G.c f1784), (G.c f1769), f11238, (G.c f1509), f11236, (G.d f11023), (G.c f1834), (G.c f1833), f11252, (G.c f1496), f11250, (G.d f11035), (G.c f1566), (G.d f11159), (G.d f11036), (G.d f11094)⟩
    · exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
        ⟨g10842, f10846, f10845, f10844, h, cw.c1, cv.c1, cu.c1, (G.c f1598), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10950), (G.d g10926), (G.d g10872), (G.d f10874), (G.c f10929), (G.c f10877), (G.c f10890), (G.c f10876), (G.c f10889), (G.d f10878), (G.c rvw.u0), (G.c ruw.u0), (G.c f1799), (G.c ruv.u0), (G.c f1792), (G.c f1721), (G.c buvw.u0), (G.c f1798), (G.c f1763), (G.c f1756)⟩

end ErdosSzekeres.CapOrbit
