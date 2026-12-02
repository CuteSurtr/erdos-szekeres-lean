import CapTreeBase

/-!
# Case trees (generated)

The tree was found by a search program; every step below is an explicit term checked by the kernel.
-/

set_option maxRecDepth 4000

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Two hull orbits, three orbits in each cap in hull order DDCCDC, and an orbit containing all eight force a convex heptagon. Case tree with 39 leaves. -/
theorem par33_DDCCDC (G : HullGeo Pt) {a b u v w d e f y : Pt}
    (ma : G.mem a) (mb : G.mem b) (mu : G.mem u) (mv : G.mem v) (mw : G.mem w) (md : G.mem d) (me : G.mem e) (mf : G.mem f) (my : G.mem y)
    (disab : Dis G.toGeo a b) (disau : Dis G.toGeo a u) (disad : Dis G.toGeo a d) (disae : Dis G.toGeo a e) (disaf : Dis G.toGeo a f) (disay : Dis G.toGeo a y) (disbu : Dis G.toGeo b u) (disbv : Dis G.toGeo b v) (disbw : Dis G.toGeo b w) (disbd : Dis G.toGeo b d) (disbe : Dis G.toGeo b e) (disbf : Dis G.toGeo b f) (disby : Dis G.toGeo b y) (disuv : Dis G.toGeo u v) (disud : Dis G.toGeo u d) (disuy : Dis G.toGeo u y) (disvy : Dis G.toGeo v y) (diswy : Dis G.toGeo w y) (disde : Dis G.toGeo d e) (disdy : Dis G.toGeo d y) (disey : Dis G.toGeo e y) (disfy : Dis G.toGeo f y)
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
    (bdev : Sup G.toGeo v d e)
    (bdef : Sup G.toGeo f d e)
    (bdew : Sup G.toGeo w d e)
    (ldu : Sup G.toGeo a u d)
    (rdu : Sup G.toGeo b d u)
    (qdu : Hx G.toGeo u d)
    (bduv : Sup G.toGeo v d u)
    (bduf : Sup G.toGeo f d u)
    (bduw : Sup G.toGeo w d u)
    (ldv : Sup G.toGeo a v d)
    (rdv : Sup G.toGeo b d v)
    (qdv : Hx G.toGeo v d)
    (bdvf : Sup G.toGeo f d v)
    (bdvw : Sup G.toGeo w d v)
    (ldf : Sup G.toGeo a f d)
    (rdf : Sup G.toGeo b d f)
    (qdf : Hx G.toGeo f d)
    (bdfw : Sup G.toGeo w d f)
    (ldw : Sup G.toGeo a w d)
    (rdw : Sup G.toGeo b d w)
    (qdw : Hx G.toGeo w d)
    (leu : Sup G.toGeo a u e)
    (reu : Sup G.toGeo b e u)
    (qeu : Hx G.toGeo u e)
    (beuv : Sup G.toGeo v e u)
    (beuf : Sup G.toGeo f e u)
    (beuw : Sup G.toGeo w e u)
    (lev : Sup G.toGeo a v e)
    (rev : Sup G.toGeo b e v)
    (qev : Hx G.toGeo v e)
    (lef : Sup G.toGeo a f e)
    (ref : Sup G.toGeo b e f)
    (qef : Hx G.toGeo f e)
    (befw : Sup G.toGeo w e f)
    (lew : Sup G.toGeo a w e)
    (rew : Sup G.toGeo b e w)
    (qew : Hx G.toGeo w e)
    (luv : Sup G.toGeo a v u)
    (ruv : Sup G.toGeo u b v)
    (quv : Hx G.toGeo u v)
    (buvf : Sup G.toGeo u f v)
    (buvw : Sup G.toGeo u w v)
    (luf : Sup G.toGeo a f u)
    (ruf : Sup G.toGeo u b f)
    (quf : Hx G.toGeo u f)
    (bufw : Sup G.toGeo u w f)
    (luw : Sup G.toGeo a w u)
    (ruw : Sup G.toGeo u b w)
    (quw : Hx G.toGeo u w)
    (lvf : Sup G.toGeo a f v)
    (rvf : Sup G.toGeo v b f)
    (qvf : Hx G.toGeo v f)
    (bvfw : Sup G.toGeo v w f)
    (lvw : Sup G.toGeo a w v)
    (rvw : Sup G.toGeo v b w)
    (qvw : Hx G.toGeo v w)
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
  have f5 : G.Pos a e G.O := G.gpq leu.u0 (G.c na) f1 ce.d3 cu.c2
  have f6 : G.Pos a f G.O := G.gpq lfw.u0 (G.c na) f3 cf.d3 cw.c2
  have f7 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f8 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f9 : G.Pos (G.R a) G.O f := G.gpp (G.d na) (G.c cf.d1) (G.d hab.o2) (G.d cf.d3) (G.d hab.t1)
  have f10 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c luf.v0) f9 (G.d cu.c2) (G.d cf.d3)
  have f11 : G.Pos (G.R a) G.O v := G.gpp (G.d na) (G.c lvf.v0) f9 (G.d cv.c2) (G.d cf.d3)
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
  have f23 : G.Pos v (G.R a) (G.R v) := G.gpp luv.v1 (G.c nv) (G.d f11) quv.t2 (G.c quv.o2)
  have f24 : G.Pos v (G.R v) u := G.gpq quv.t2 (G.d quv.o1) (G.c quv.t1) (G.c nv) (G.c quv.o2)
  have f25 : G.Pos (G.R v) G.O (G.R u) := G.gpp (G.d nv) (G.c bduv.v1) (G.d qdv.o2) (G.d quv.t2) (G.d qdv.t1)
  have f26 : G.Pos G.O (G.R w) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl nw
  have f33 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f34 : G.Pos d (G.R d) b := G.gpq qdu.t2 (G.c f15) (G.c rdu.u1) (G.c nd) (G.c qdu.o2)
  have f35 : G.Pos d (G.R d) v := G.gpp (G.c nd) (G.c rdv.u0) f34 (G.d qdv.o1) (G.c f15)
  have f36 : G.Pos d (G.R d) w := G.gpp (G.c nd) (G.c rdw.u0) f34 (G.d qdw.o1) (G.c f15)
  have f37 : G.Pos d (G.R d) e := G.gpp (G.c nd) (G.c rde.u0) f34 (G.d qde.o1) (G.c f15)
  have f39 : G.Pos d (G.R d) u := G.gpq qdu.t2 (G.d qdu.o1) (G.c qdu.t1) (G.c nd) (G.c qdu.o2)
  have f40 : G.Pos G.O (G.R e) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl ne
  have f41 : G.Pos e (G.R e) a := G.gpq qde.t1 (G.c f5) (G.c lde.u0) (G.c ne) (G.c qde.o1)
  have f42 : G.Pos e (G.R a) (G.R e) := G.gpp lde.v0 (G.c ne) (G.d f8) qde.t1 (G.c qde.o1)
  have f43 : G.Pos e (G.R e) b := G.gpq qeu.t2 (G.c f16) (G.c reu.u1) (G.c ne) (G.c qeu.o2)
  have f47 : G.Pos e (G.R e) u := G.gpq qeu.t2 (G.d qeu.o1) (G.c qeu.t1) (G.c ne) (G.c qeu.o2)
  have f49 : G.Pos f (G.R f) a := G.gpq quf.t2 (G.c f6) (G.c luf.u1) (G.c nf) (G.c quf.o2)
  have f50 : G.Pos f (G.R f) v := G.gpp (G.c nf) (G.c lvf.u0) f49 (G.d qvf.o1) (G.c f6)
  have f51 : G.Pos f (G.R a) (G.R f) := G.gpp luf.v1 (G.c nf) (G.d f9) quf.t2 (G.c quf.o2)
  have f52 : G.Pos f (G.R f) b := G.gpq qfw.t2 (G.c f17) (G.c rfw.u1) (G.c nf) (G.c qfw.o2)
  have f54 : G.Pos f (G.R f) w := G.gpq qfw.t2 (G.d qfw.o1) (G.c qfw.t1) (G.c nf) (G.c qfw.o2)
  have f58 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f59 : G.Pos a b d := G.gpp cu.c1 f4 (G.c hab.o1) ldu.u0 f1
  have f60 : G.Pos a b e := G.gpp cu.c1 f5 (G.c hab.o1) leu.u0 f1
  have f61 : G.Pos a b f := G.gpp cw.c1 f6 (G.c hab.o1) lfw.u0 f3
  have f62 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f63 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f58) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f64 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f58) (G.c cd.d1) (G.c hab.t2) f7 (G.d hab.o2)
  have f65 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f58) (G.c ce.d1) (G.c hab.t2) f8 (G.d hab.o2)
  have f66 : G.Pos (G.R a) (G.R b) f := G.gpp (G.c f58) (G.c cf.d1) (G.c hab.t2) f9 (G.d hab.o2)
  have f67 : G.Pos (G.R a) u b := G.gpq f10 (G.c cf.d1) (G.d hab.o2) (G.c luf.v0) f9
  have f68 : G.Pos (G.R a) v b := G.gpq f11 (G.c cf.d1) (G.d hab.o2) (G.c lvf.v0) f9
  have f69 : G.Pos G.O d (G.R b) := G.gpq (G.d f15) f58 nb (G.c f7) hab.o2
  have f70 : G.Pos G.O e (G.R b) := G.gpq (G.d f16) f58 nb (G.c f8) hab.o2
  have f72 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f73 : G.Pos a u (G.R b) := G.gpq cu.c1 (G.d f63) (G.d f14) cu.c2 hab.t1
  have f74 : G.Pos a v (G.R b) := G.gpq cv.c1 (G.d f63) (G.d f14) cv.c2 hab.t1
  have f75 : G.Pos a w (G.R b) := G.gpq cw.c1 (G.d f63) (G.d f14) cw.c2 hab.t1
  have f76 : G.Pos a d (G.R b) := G.gpq f59 (G.d f63) (G.d f14) cd.d3 hab.t1
  have f78 : G.Pos a f (G.R b) := G.gpq f61 (G.d f63) (G.d f14) cf.d3 hab.t1
  have f79 : G.Pos (G.R a) (G.R b) u := G.gpp f63 f67 (G.c hab.t2) (G.d cu.c2) (G.d hab.t1)
  have f81 : G.Pos b (G.R a) w := G.gpp cd.d1 (G.c cw.c1) (G.c hab.t1) rdw.u0 (G.c f59)
  have f82 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f83 : G.Pos (G.R a) (G.R b) w := G.gpp f63 (G.c f81) (G.c hab.t2) (G.d cw.c2) (G.d hab.t1)
  have f84 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f72 (G.d hab.o2) (G.c hab.t2) (G.c f0) (G.c f58)
  have f85 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f62) (G.d hab.t2) (G.c f72) (G.d nb) (G.d f58)
  have f86 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f87 : G.Pos b (G.R v) a := G.gpq rdv.u1 (G.c cu.c1) (G.c f59) (G.c ruv.u1) rdu.u0
  have f88 : G.Pos b (G.R f) a := G.gpq rvf.v1 (G.c cu.c1) f87 (G.c ruf.u1) (G.c ruv.u1)
  have f89 : G.Pos b (G.R (G.R f)) a := G.gpq rvf.v2 (G.c cu.c1) f87 (G.c ruf.u2) (G.c ruv.u1)
  have f90 : G.Pos b (G.R (G.R v)) a := G.gpq rdv.u2 (G.c cu.c1) (G.c f59) (G.c ruv.u2) rdu.u0
  have f91 : G.Pos b (G.R w) a := G.gpq rdw.u1 (G.c cu.c1) (G.c f59) (G.c ruw.u1) rdu.u0
  have f92 : G.Pos b (G.R (G.R w)) a := G.gpq rdw.u2 (G.c cu.c1) (G.c f59) (G.c ruw.u2) rdu.u0
  have f93 : G.Pos u (G.R v) a := G.gpm (G.c ldu.u0) ruv.u1 (G.d bduv.v0) (G.d cu.c1) (G.d rdu.u0)
  have f94 : G.Pos u (G.R w) a := G.gpm (G.c ldu.u0) ruw.u1 (G.d bduw.v0) (G.d cu.c1) (G.d rdu.u0)
  have f95 : G.Pos u f (G.R w) := G.gpm ruw.u1 (G.d luf.u0) ruf.u0 f94 (G.d cu.c1)
  have f96 : G.Pos u (G.R f) a := G.gpm (G.c ldu.u0) ruf.u1 (G.d bduf.v0) (G.d cu.c1) (G.d rdu.u0)
  have f97 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f98 : G.Pos u (G.R a) (G.R v) := G.gpp ldu.v0 f93 (G.c cu.c2) (G.d bduv.v0) (G.c ldu.u0)
  have f99 : G.Pos u (G.R a) (G.R w) := G.gpp ldu.v0 f94 (G.c cu.c2) (G.d bduw.v0) (G.c ldu.u0)
  have f100 : G.Pos u (G.R a) (G.R f) := G.gpp ldu.v0 f96 (G.c cu.c2) (G.d bduf.v0) (G.c ldu.u0)
  have f101 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f102 : G.Pos (G.R a) (G.R b) (G.R v) := G.rotP rfl rfl rfl cv.c1
  have f103 : G.Pos a v (G.R w) := G.gpq cv.c1 (G.d f94) (G.d f91) luv.u0 cu.c1
  have f104 : G.Pos a v (G.R f) := G.gpq cv.c1 (G.d f96) (G.d f88) luv.u0 cu.c1
  have f105 : G.Pos a f (G.R w) := G.gpq f61 f103 (G.d f91) lvf.u0 cv.c1
  have f106 : G.Pos b (G.R u) a := G.gpq rdu.u1 (G.c cv.c1) (G.c f59) ruv.v0 rdv.u0
  have f107 : G.Pos b (G.R v) v := G.gpp rvw.v0 (G.c cv.c1) f87 (G.c rvw.u0) (G.c cw.c1)
  have f108 : G.Pos v (G.R w) u := G.gpn (G.d ruv.u0) (G.c f103) (G.c luv.u0) rvw.u1 (G.d cv.c1)
  have f109 : G.Pos v (G.R f) u := G.gpn (G.d ruv.u0) (G.c f104) (G.c luv.u0) rvf.u1 (G.d cv.c1)
  have f110 : G.Pos v f (G.R w) := G.gpm rvw.u1 (G.d lvf.u0) rvf.u0 (G.c f103) (G.d cv.c1)
  have f111 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f112 : G.Pos v (G.R a) (G.R w) := G.gpp ldv.v0 (G.c f103) (G.c cv.c2) (G.d bdvw.v0) (G.c ldv.u0)
  have f113 : G.Pos v (G.R a) (G.R f) := G.gpp ldv.v0 (G.c f104) (G.c cv.c2) (G.d bdvf.v0) (G.c ldv.u0)
  have f114 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f115 : G.Pos (G.R a) (G.R b) (G.R w) := G.rotP rfl rfl rfl cw.c1
  have f116 : G.Pos b (G.R u) u := G.gpp ruw.v0 (G.c cu.c1) f106 (G.c ruw.u0) (G.c cw.c1)
  have f117 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f118 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f119 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f120 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f0) (G.c cd.d1) f84 f7 (G.d hab.o2)
  have f121 : G.Pos b (G.R a) (G.R u) := G.gpp cd.d1 f106 (G.c hab.t1) rdu.u1 (G.c f59)
  have f122 : G.Pos b (G.R a) (G.R v) := G.gpp cd.d1 f87 (G.c hab.t1) rdv.u1 (G.c f59)
  have f123 : G.Pos b (G.R a) (G.R (G.R v)) := G.gpp cd.d1 f90 (G.c hab.t1) rdv.u2 (G.c f59)
  have f124 : G.Pos b (G.R a) (G.R w) := G.gpp cd.d1 f91 (G.c hab.t1) rdw.u1 (G.c f59)
  have f125 : G.Pos b (G.R a) (G.R (G.R w)) := G.gpp cd.d1 f92 (G.c hab.t1) rdw.u2 (G.c f59)
  have f127 : G.Pos b (G.R a) (G.R (G.R f)) := G.gpp cd.d1 f89 (G.c hab.t1) rdf.u2 (G.c f59)
  have f128 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f85) (G.d f84) cd.d2 hab.t2
  have f129 : G.Pos d (G.R (G.R a)) u := G.gpn (G.d ldu.v0) (G.c f128) (G.c rdu.u0) (G.d f120) (G.d cd.d1)
  have f130 : G.Pos d (G.R (G.R a)) v := G.gpn (G.d ldv.v0) (G.c f128) (G.c rdv.u0) (G.d f120) (G.d cd.d1)
  have f131 : G.Pos d (G.R (G.R a)) w := G.gpn (G.d ldw.v0) (G.c f128) (G.c rdw.u0) (G.d f120) (G.d cd.d1)
  have f132 : G.Pos d (G.R (G.R a)) e := G.gpn (G.d lde.v0) (G.c f128) (G.c rde.u0) (G.d f120) (G.d cd.d1)
  have f134 : G.Pos d (G.R a) (G.R u) := G.gpn (G.c rdu.u1) (G.d f7) (G.c qdu.o2) (G.d cd.d1) (G.c f15)
  have f135 : G.Pos d (G.R a) (G.R v) := G.gpn (G.c rdv.u1) (G.d f7) (G.c qdv.o2) (G.d cd.d1) (G.c f15)
  have f136 : G.Pos d (G.R a) (G.R w) := G.gpn (G.c rdw.u1) (G.d f7) (G.c qdw.o2) (G.d cd.d1) (G.c f15)
  have f137 : G.Pos d (G.R a) (G.R d) := G.gpn f34 (G.d f7) (G.c nd) (G.d cd.d1) (G.c f15)
  have f138 : G.Pos d (G.R a) (G.R e) := G.gpn (G.c rde.u1) (G.d f7) (G.c qde.o2) (G.d cd.d1) (G.c f15)
  have f140 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f141 : G.Pos b (G.R u) (G.R (G.R a)) := G.gpq rdu.u1 (G.d f85) f128 (G.c f101) cd.d2
  have f142 : G.Pos b (G.R v) (G.R (G.R a)) := G.gpq rdv.u1 (G.d f85) f128 (G.c f114) cd.d2
  have f143 : G.Pos b (G.R w) (G.R (G.R a)) := G.gpq rdw.u1 (G.d f85) f128 (G.c f118) cd.d2
  have f144 : G.Pos b e (G.R (G.R a)) := G.gpq rde.u0 (G.d f85) f128 ce.d2 cd.d2
  have f145 : G.Pos b f (G.R (G.R a)) := G.gpq rdf.u0 (G.d f85) f128 cf.d2 cd.d2
  have f146 : G.Pos b (G.R u) G.O := G.gpq rdu.u1 (G.c nb) f15 (G.c f101) cd.d2
  have f147 : G.Pos b (G.R v) G.O := G.gpq rdv.u1 (G.c nb) f15 (G.c f114) cd.d2
  have f148 : G.Pos b (G.R w) G.O := G.gpq rdw.u1 (G.c nb) f15 (G.c f118) cd.d2
  have f149 : G.Pos (G.R b) a (G.R u) := G.gpp (G.c f14) (G.c rdu.v1) (G.d f76) f101 (G.d cd.d2)
  have f150 : G.Pos (G.R b) a (G.R v) := G.gpp (G.c f14) (G.c rdv.v1) (G.d f76) f114 (G.d cd.d2)
  have f151 : G.Pos (G.R b) a (G.R w) := G.gpp (G.c f14) (G.c rdw.v1) (G.d f76) f118 (G.d cd.d2)
  have f152 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f85 (G.c f64) (G.c f72) (G.d cd.d2) (G.d hab.t2)
  have f153 : G.Pos (G.R b) (G.R (G.R a)) (G.R u) := G.gpp f85 (G.c rdu.v1) f152 f101 (G.d cd.d2)
  have f154 : G.Pos (G.R b) (G.R (G.R a)) (G.R v) := G.gpp f85 (G.c rdv.v1) f152 f114 (G.d cd.d2)
  have f155 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.gpp f85 (G.c rdw.v1) f152 f118 (G.d cd.d2)
  have f156 : G.Pos (G.R b) (G.R (G.R a)) e := G.gpp f85 (G.c rde.v0) f152 (G.d ce.d2) (G.d cd.d2)
  have f157 : G.Pos (G.R b) (G.R (G.R a)) f := G.gpp f85 (G.c rdf.v0) f152 (G.d cf.d2) (G.d cd.d2)
  have f158 : G.Pos (G.R b) G.O (G.R u) := G.gpp (G.d nb) (G.c rdu.v1) (G.d f69) f101 (G.d cd.d2)
  have f160 : G.Pos (G.R b) G.O (G.R w) := G.gpp (G.d nb) (G.c rdw.v1) (G.d f69) f118 (G.d cd.d2)
  have f161 : G.Pos d (G.R b) (G.R d) := G.gpp rdu.v1 f34 (G.c cd.d2) qdu.t2 (G.c rdu.u1)
  have f162 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f163 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f0) (G.d cd.d3) f120 (G.d na) f7
  have f164 : G.Pos d (G.R u) a := G.gpq f134 (G.c f4) (G.c cd.d3) (G.c qdu.o2) (G.d f7)
  have f165 : G.Pos d (G.R v) a := G.gpq f135 (G.c f4) (G.c cd.d3) (G.c qdv.o2) (G.d f7)
  have f166 : G.Pos d (G.R w) a := G.gpq f136 (G.c f4) (G.c cd.d3) (G.c qdw.o2) (G.d f7)
  have f167 : G.Pos d (G.R d) a := G.gpq f137 (G.c f4) (G.c cd.d3) (G.c nd) (G.d f7)
  have f168 : G.Pos d (G.R e) a := G.gpq f138 (G.c f4) (G.c cd.d3) (G.c qde.o2) (G.d f7)
  have f170 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f171 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f163 (G.c ce.d1) f84 (G.d ce.d3) (G.d hab.t1)
  have f172 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp f171 f67 f84 (G.c leu.v0) (G.c ce.d1)
  have f173 : G.Pos (G.R a) (G.R u) e := G.gpp f97 (G.c ce.d1) (G.c f121) f171 f84
  have f175 : G.Pos (G.R a) (G.R v) e := G.gpp f111 (G.c ce.d1) (G.c f122) f171 f84
  have f177 : G.Pos (G.R a) (G.R w) e := G.gpp f117 (G.c ce.d1) (G.c f124) f171 f84
  have f178 : G.Pos (G.R a) (G.R (G.R a)) f := G.gpp f171 (G.c cf.d1) f84 (G.c lef.v0) (G.c ce.d1)
  have f179 : G.Pos (G.R a) (G.R w) f := G.gpp f177 (G.c cf.d1) (G.c f124) (G.c lef.v0) (G.c ce.d1)
  have f185 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f186 : G.Pos e (G.R b) (G.R e) := G.gpp reu.v1 f43 (G.c ce.d2) qeu.t2 (G.c reu.u1)
  have f187 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f188 : G.Pos (G.R a) (G.R u) a := G.gpp f97 (G.d ce.d3) f173 f163 f171
  have f189 : G.Pos (G.R a) (G.R v) a := G.gpp f111 (G.d ce.d3) f175 f163 f171
  have f190 : G.Pos (G.R a) (G.R w) a := G.gpp f117 (G.d ce.d3) f177 f163 f171
  have f191 : G.Pos (G.R a) (G.R d) a := G.gpp f162 (G.d ce.d3) (G.c lde.v1) f163 f171
  have f192 : G.Pos (G.R a) (G.R e) a := G.gpp f187 (G.d ce.d3) (G.c f42) f163 f171
  have f193 : G.Pos e (G.R u) a := G.gpq (G.d f173) f41 (G.c ce.d3) qeu.t2 f42
  have f196 : G.Pos e (G.R w) a := G.gpq (G.d f177) f41 (G.c ce.d3) qew.t2 f42
  have f197 : G.Pos (G.R b) (G.R (G.R a)) (G.R f) := G.rotP rfl rfl rfl cf.d1
  have f198 : G.Pos f (G.R u) (G.R (G.R a)) := G.gpm (G.d f178) (G.d ruf.v0) luf.v1 (G.c f145) (G.d cf.d1)
  have f201 : G.Pos f (G.R u) (G.R b) := G.gpm (G.d f66) (G.d ruf.v0) luf.v1 (G.c cf.d2) (G.d cf.d1)
  have f202 : G.Pos f (G.R v) (G.R b) := G.gpm (G.d f66) (G.d rvf.v0) lvf.v1 (G.c cf.d2) (G.d cf.d1)
  have f203 : G.Pos f (G.R u) (G.R w) := G.gpm (G.d f179) (G.d ruf.v0) luf.v1 (G.c rfw.u1) (G.d cf.d1)
  have f205 : G.Pos (G.R b) (G.R f) (G.R (G.R b)) := G.rotP rfl rfl rfl cf.d2
  have f208 : G.Pos f (G.R b) u := G.gpp rfw.v1 (G.d ruf.u0) (G.c cf.d2) (G.c f95) (G.c rfw.u1)
  have f209 : G.Pos f (G.R b) v := G.gpp rfw.v1 (G.d rvf.u0) (G.c cf.d2) (G.c f110) (G.c rfw.u1)
  have f210 : G.Pos f (G.R b) (G.R f) := G.gpp rfw.v1 f52 (G.c cf.d2) qfw.t2 (G.c rfw.u1)
  have f211 : G.Pos (G.R a) (G.R f) (G.R (G.R a)) := G.rotP rfl rfl rfl cf.d3
  have f212 : G.Pos (G.R a) (G.R f) a := G.gpp f211 (G.d cf.d3) (G.c f51) f163 f178
  have f213 : G.Pos (G.R a) (G.R e) (G.R d) := G.rotP rfl rfl rfl lde.u0
  have f214 : G.Pos (G.R e) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl lde.v0
  have f215 : G.Pos (G.R a) (G.R e) (G.R (G.R d)) := G.rotP rfl rfl rfl lde.u1
  have f217 : G.Pos (G.R a) (G.R d) G.O := G.gpp f162 f8 (G.c lde.v1) (G.c f0) f171
  have f219 : G.Pos (G.R e) (G.R (G.R a)) d := G.rotP rfl rfl (G.cube d).symm lde.v2
  have f220 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f221 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f222 : G.Pos (G.R b) (G.R d) e := G.gpp f220 (G.c rde.v0) (G.c f161) (G.c f186) (G.c rde.v1)
  have f223 : G.Pos e (G.R d) b := G.gpm (G.c ce.d2) (G.d f37) (G.d f222) (G.d rde.u0) (G.d rde.v0)
  have f228 : G.Pos (G.R b) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.u1
  have f229 : G.Pos d (G.R u) (G.R (G.R a)) := G.gpp bdeu.v1 (G.c f128) (G.c rdu.u1) (G.d f219) (G.c rde.u1)
  have f230 : G.Pos d (G.R v) (G.R (G.R a)) := G.gpp bdev.v1 (G.c f128) (G.c rdv.u1) (G.d f219) (G.c rde.u1)
  have f232 : G.Pos d (G.R f) (G.R (G.R a)) := G.gpp bdef.v1 (G.c f128) (G.c rdf.u1) (G.d f219) (G.c rde.u1)
  have f233 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f234 : G.Pos (G.R b) (G.R e) (G.R a) := G.gpq f170 (G.c f64) (G.c f72) (G.c rde.v1) f152
  have f235 : G.Pos (G.R e) (G.R (G.R a)) e := G.gpn (G.d f186) f219 (G.d qde.t1) (G.d f170) (G.d rde.v1)
  have f236 : G.Pos (G.R e) (G.R d) e := G.gpn (G.d f186) (G.c qde.t2) (G.d qde.t1) (G.d f220) (G.d rde.v1)
  have f237 : G.Pos (G.R d) (G.R (G.R b)) e := G.rotP rfl rfl (G.cube e).symm rde.v2
  have f238 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f119 (G.c rde.v2) f152 f228 (G.c f161)
  have f239 : G.Pos G.O (G.R e) (G.R d) := G.rotP G.RO.symm rfl rfl qde.o1
  have f240 : G.Pos G.O (G.R d) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl qde.o2
  have f241 : G.Pos (G.R e) (G.R (G.R a)) G.O := G.gpp f214 (G.d qde.o2) f219 (G.c f239) (G.c qde.t2)
  have f242 : G.Pos (G.R e) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl qde.t1
  have f243 : G.Pos e (G.R u) (G.R (G.R a)) := G.gpq (G.d bdeu.v0) (G.d f235) (G.d f132) qeu.t2 qde.t1
  have f245 : G.Pos e (G.R w) (G.R (G.R a)) := G.gpq (G.d bdew.v0) (G.d f235) (G.d f132) qew.t2 qde.t1
  have f247 : G.Pos e (G.R u) (G.R d) := G.gpq (G.d bdeu.v0) (G.d f236) (G.d f37) qeu.t2 qde.t1
  have f251 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl qde.t2
  have f252 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpn (G.d qde.t2) (G.c f162) (G.d f137) (G.d f214) (G.d f213)
  have f253 : G.Pos (G.R d) (G.R a) (G.R b) := G.gpq (G.d f137) (G.c f220) (G.d f161) (G.d f213) (G.d qde.t2)
  have f255 : G.Pos (G.R d) (G.R (G.R a)) G.O := G.gpn (G.d f239) f252 (G.d nd) (G.d f214) (G.d qde.t2)
  have f256 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f237 (G.d qde.t2) f221 (G.c f37) (G.c f236)
  have f257 : G.Pos (G.R d) (G.R (G.R e)) d := G.gpp (G.c f240) (G.d qde.t2) (G.c f242) (G.d nd) (G.d f239)
  have f259 : G.Pos (G.R u) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdeu.u0
  have f261 : G.Pos (G.R u) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdeu.u1
  have f262 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdeu.v1
  have f263 : G.Pos (G.R e) (G.R a) (G.R u) := G.gpm (G.d bdeu.v1) (G.c f213) (G.d f138) (G.d f259) (G.c qde.t2)
  have f264 : G.Pos (G.R e) (G.R u) (G.R (G.R a)) := G.gpn f219 (G.d f259) f214 (G.d bdeu.v1) (G.c qde.t2)
  have f265 : G.Pos (G.R d) (G.R (G.R u)) e := G.rotP rfl rfl (G.cube e).symm bdeu.v2
  have f266 : G.Pos (G.R v) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdev.u0
  have f269 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdev.v1
  have f270 : G.Pos (G.R e) (G.R a) (G.R v) := G.gpm (G.d bdev.v1) (G.c f213) (G.d f138) (G.d f266) (G.c qde.t2)
  have f272 : G.Pos (G.R d) (G.R (G.R v)) e := G.rotP rfl rfl (G.cube e).symm bdev.v2
  have f273 : G.Pos (G.R f) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdef.u0
  have f275 : G.Pos (G.R f) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.u1
  have f276 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.v1
  have f277 : G.Pos (G.R e) (G.R a) (G.R f) := G.gpm (G.d bdef.v1) (G.c f213) (G.d f138) (G.d f273) (G.c qde.t2)
  have f279 : G.Pos (G.R d) (G.R (G.R f)) e := G.rotP rfl rfl (G.cube e).symm bdef.v2
  have f280 : G.Pos (G.R w) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdew.u0
  have f283 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdew.v1
  have f284 : G.Pos (G.R e) (G.R a) (G.R w) := G.gpm (G.d bdew.v1) (G.c f213) (G.d f138) (G.d f280) (G.c qde.t2)
  have f285 : G.Pos (G.R e) (G.R w) (G.R (G.R a)) := G.gpn f219 (G.d f280) f214 (G.d bdew.v1) (G.c qde.t2)
  have f286 : G.Pos (G.R d) (G.R (G.R w)) e := G.rotP rfl rfl (G.cube e).symm bdew.v2
  have f287 : G.Pos (G.R a) (G.R u) (G.R d) := G.rotP rfl rfl rfl ldu.u0
  have f288 : G.Pos (G.R u) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldu.v0
  have f289 : G.Pos (G.R a) (G.R u) (G.R (G.R d)) := G.rotP rfl rfl rfl ldu.u1
  have f290 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R d)) := G.rotP rfl rfl rfl ldu.v1
  have f291 : G.Pos (G.R a) (G.R d) b := G.gpq (G.c f253) f67 (G.c hab.t2) (G.c ldu.v1) f79
  have f293 : G.Pos (G.R a) (G.R v) (G.R d) := G.gpp (G.c f270) (G.c ldu.v1) (G.c f98) f213 (G.c leu.v1)
  have f295 : G.Pos (G.R a) (G.R w) (G.R d) := G.gpp (G.c f284) (G.c ldu.v1) (G.c f99) f213 (G.c leu.v1)
  have f297 : G.Pos (G.R a) (G.R f) (G.R d) := G.gpp (G.c f277) (G.c ldu.v1) (G.c f100) f213 (G.c leu.v1)
  have f299 : G.Pos (G.R a) (G.R (G.R d)) b := G.gpq f289 f67 (G.c f121) (G.c ldu.v2) (G.c f20)
  have f300 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp f86 (G.c ldu.v2) f79 f289 (G.c f20)
  have f303 : G.Pos (G.R a) (G.R f) (G.R (G.R d)) := G.gpp (G.c f277) (G.c ldu.v2) (G.c f100) f215 (G.c leu.v1)
  have f304 : G.Pos (G.R b) (G.R d) (G.R u) := G.rotP rfl rfl rfl rdu.u0
  have f305 : G.Pos (G.R d) (G.R (G.R b)) (G.R u) := G.rotP rfl rfl rfl rdu.v0
  have f307 : G.Pos (G.R b) u (G.R v) := G.gpp (G.c f208) (G.c rdv.v1) (G.c rdu.v0) (G.d f202) (G.c rdf.v0)
  have f308 : G.Pos u v (G.R b) := G.gpq buvf.u0 (G.d rdu.v0) (G.d f208) (G.d bduv.u0) (G.d bduf.u0)
  have f309 : G.Pos (G.R b) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.u1
  have f310 : G.Pos (G.R u) (G.R v) a := G.gpn (G.c f164) (G.c ruv.v1) (G.c f106) (G.d bduv.v1) (G.d rdu.u1)
  have f311 : G.Pos (G.R u) (G.R w) a := G.gpn (G.c f164) (G.c ruw.v1) (G.c f106) (G.d bduw.v1) (G.d rdu.u1)
  have f313 : G.Pos (G.R u) (G.R a) (G.R v) := G.gpm (G.d bduv.v1) (G.d f121) (G.d f134) (G.c ruv.v1) (G.d rdu.u1)
  have f318 : G.Pos (G.R u) (G.R f) (G.R (G.R a)) := G.gpn (G.c f229) (G.c ruf.v1) (G.c f141) (G.d bduf.v1) (G.d rdu.u1)
  have f319 : G.Pos (G.R u) (G.R b) v := G.gpn (G.d bduv.u1) (G.d f101) (G.c ruv.v0) (G.d rdu.v1) (G.d rdu.u1)
  have f320 : G.Pos (G.R u) (G.R b) w := G.gpn (G.d bduw.u1) (G.d f101) (G.c ruw.v0) (G.d rdu.v1) (G.d rdu.u1)
  have f321 : G.Pos (G.R u) (G.R v) u := G.gpn (G.d qdu.t1) (G.c ruv.v1) (G.c f116) (G.d bduv.v1) (G.d rdu.u1)
  have f324 : G.Pos (G.R u) (G.R w) v := G.gpn (G.d bduv.u1) (G.c ruw.v1) (G.c ruv.v0) (G.d bduw.v1) (G.d rdu.u1)
  have f325 : G.Pos (G.R u) (G.R f) v := G.gpn (G.d bduv.u1) (G.c ruf.v1) (G.c ruv.v0) (G.d bduf.v1) (G.d rdu.u1)
  have f326 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.v1
  have f327 : G.Pos (G.R b) (G.R (G.R w)) (G.R u) := G.gpp (G.c rfw.v2) (G.c rdu.v1) (G.c rdw.v2) (G.d f201) (G.c rdf.v0)
  have f328 : G.Pos (G.R b) (G.R f) (G.R u) := G.gpp (G.c f210) (G.c rdu.v1) (G.c rdf.v1) (G.d f201) (G.c rdf.v0)
  have f330 : G.Pos (G.R u) (G.R f) (G.R d) := G.gpm (G.d f304) (G.d bduf.v1) (G.d f328) (G.c qdu.t2) (G.d rdu.v1)
  have f331 : G.Pos (G.R b) (G.R d) u := G.rotP rfl rfl (G.cube u).symm rdu.u2
  have f332 : G.Pos (G.R d) (G.R (G.R b)) u := G.rotP rfl rfl (G.cube u).symm rdu.v2
  have f333 : G.Pos (G.R b) (G.R (G.R u)) (G.R a) := G.gpq f309 (G.c f64) (G.d f253) (G.c rdu.v2) (G.c f161)
  have f334 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R u)) := G.gpp f119 (G.c rdu.v2) f152 f309 (G.c f161)
  have f335 : G.Pos G.O (G.R u) (G.R d) := G.rotP G.RO.symm rfl rfl qdu.o1
  have f336 : G.Pos G.O (G.R d) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qdu.o2
  have f337 : G.Pos (G.R u) (G.R (G.R a)) G.O := G.gpp f288 (G.d qdu.o2) (G.c f229) (G.c f335) (G.c qdu.t2)
  have f338 : G.Pos (G.R u) (G.R d) b := G.gpp (G.c f335) (G.d rdu.u1) (G.c qdu.t2) (G.c f146) (G.d qdu.o2)
  have f339 : G.Pos (G.R u) (G.R d) u := G.gpp (G.c f335) (G.d qdu.t1) (G.c qdu.t2) (G.d nu) (G.d qdu.o2)
  have f340 : G.Pos (G.R u) (G.R d) v := G.gpp (G.c f335) (G.d bduv.u1) (G.c qdu.t2) (G.d quv.o2) (G.d qdu.o2)
  have f341 : G.Pos (G.R u) (G.R v) (G.R d) := G.gpn (G.c qdu.t2) (G.d f25) (G.c f335) (G.d bduv.v1) (G.d qdu.o2)
  have f342 : G.Pos (G.R u) (G.R d) w := G.gpp (G.c f335) (G.d bduw.u1) (G.c qdu.t2) (G.d quw.o2) (G.d qdu.o2)
  have f343 : G.Pos (G.R u) (G.R d) f := G.gpp (G.c f335) (G.d bduf.u1) (G.c qdu.t2) (G.d quf.o2) (G.d qdu.o2)
  have f344 : G.Pos (G.R u) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl qdu.t1
  have f346 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdu.t2
  have f347 : G.Pos (G.R u) (G.R (G.R e)) (G.R a) := G.gpq f261 (G.d f134) (G.c f287) (G.c bdeu.v2) (G.c qdu.t2)
  have f350 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f288 (G.c bdeu.v2) (G.c f229) f261 (G.c qdu.t2)
  have f351 : G.Pos (G.R u) (G.R (G.R u)) d := G.gpq f344 (G.d qdu.o2) (G.c qdu.t2) (G.c f18) (G.c f335)
  have f352 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f256 (G.d f287) f305 (G.d f137) (G.d qdu.t2)
  have f353 : G.Pos (G.R d) (G.R (G.R e)) (G.R a) := G.gpp f257 (G.d f287) (G.c f261) (G.d f137) (G.d qdu.t2)
  have f354 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpn (G.c f338) f252 (G.c f34) (G.d f288) (G.d qdu.t2)
  have f355 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R b)) := G.gpn f305 f252 f256 (G.d f288) (G.d qdu.t2)
  have f356 : G.Pos (G.R d) (G.R (G.R a)) u := G.gpn (G.c f339) f252 (G.c f39) (G.d f288) (G.d qdu.t2)
  have f357 : G.Pos (G.R d) (G.R (G.R a)) v := G.gpn (G.c f340) f252 (G.c f35) (G.d f288) (G.d qdu.t2)
  have f358 : G.Pos (G.R d) (G.R v) (G.R (G.R a)) := G.gpm (G.d f288) (G.d qdv.t2) (G.d f341) f252 (G.d qdu.t2)
  have f359 : G.Pos (G.R d) (G.R (G.R a)) w := G.gpn (G.c f342) f252 (G.c f36) (G.d f288) (G.d qdu.t2)
  have f361 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R e)) := G.gpn (G.c f261) f252 f257 (G.d f288) (G.d qdu.t2)
  have f363 : G.Pos (G.R d) (G.R f) (G.R (G.R a)) := G.gpm (G.d f288) (G.d qdf.t2) (G.d f330) f252 (G.d qdu.t2)
  have f366 : G.Pos (G.R d) (G.R (G.R u)) d := G.gpp f265 (G.d qdu.t2) (G.c f344) (G.c f37) (G.d f247)
  have f370 : G.Pos (G.R d) (G.R (G.R v)) (G.R u) := G.rotP rfl rfl rfl bduv.v0
  have f371 : G.Pos u (G.R v) (G.R d) := G.gpq (G.d bduv.v0) (G.d f331) (G.d f39) (G.c f307) (G.d rdu.v0)
  have f372 : G.Pos (G.R v) (G.R (G.R a)) u := G.gpp (G.c f358) (G.c bduv.v0) (G.c f230) (G.c f371) (G.c qdv.t2)
  have f374 : G.Pos (G.R v) (G.R d) b := G.gpp (G.c f371) (G.d rdv.u1) (G.c qdv.t2) (G.d ruv.u1) (G.c bduv.v0)
  have f377 : G.Pos (G.R v) (G.R d) v := G.gpp (G.c f371) (G.d qdv.t1) (G.c qdv.t2) (G.c f24) (G.c bduv.v0)
  have f382 : G.Pos (G.R v) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bduv.u1
  have f383 : G.Pos (G.R u) (G.R (G.R u)) v := G.gpp (G.c f18) (G.d bduv.u1) f351 (G.d quv.o2) (G.d qdu.o2)
  have f384 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduv.v1
  have f385 : G.Pos (G.R u) (G.R v) (G.R (G.R u)) := G.gpn f351 (G.c quv.t2) f383 (G.d bduv.v1) (G.d bduv.u1)
  have f386 : G.Pos (G.R u) (G.R (G.R u)) e := G.gpn (G.d beuv.v1) f351 (G.c bdeu.v0) f385 (G.d bduv.v1)
  have f387 : G.Pos d (G.R e) (G.R (G.R u)) := G.gpp qde.t2 (G.c bduv.u2) (G.c bdev.u1) (G.d f366) f35
  have f388 : G.Pos (G.R d) (G.R (G.R v)) u := G.rotP rfl rfl (G.cube u).symm bduv.v2
  have f391 : G.Pos (G.R d) (G.R (G.R f)) (G.R u) := G.rotP rfl rfl rfl bduf.v0
  have f394 : G.Pos (G.R f) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bduf.u1
  have f395 : G.Pos (G.R u) (G.R (G.R u)) f := G.gpp f383 (G.d bduf.u1) f351 (G.c buvf.v0) (G.d bduv.u1)
  have f396 : G.Pos (G.R u) (G.R (G.R u)) w := G.gpp f395 (G.d bduw.u1) f351 (G.c bufw.v0) (G.d bduf.u1)
  have f397 : G.Pos (G.R u) (G.R w) (G.R (G.R u)) := G.gpn f351 (G.c f203) f395 (G.d bduw.v1) (G.d bduf.u1)
  have f398 : G.Pos (G.R u) (G.R f) (G.R (G.R u)) := G.gpn f351 (G.c quf.t2) f395 (G.d bduf.v1) (G.d bduf.u1)
  have f399 : G.Pos (G.R u) (G.R (G.R v)) d := G.gpq (G.d f370) (G.d bduf.u1) (G.c qdu.t2) (G.c buvf.v2) f343
  have f402 : G.Pos d (G.R v) (G.R (G.R v)) := G.gpp bduv.v1 (G.c bdvf.u2) (G.c bdvf.u1) (G.d f399) (G.c bduf.u1)
  have f403 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduf.v1
  have f405 : G.Pos (G.R f) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bduf.u2
  have f406 : G.Pos (G.R d) (G.R (G.R f)) u := G.rotP rfl rfl (G.cube u).symm bduf.v2
  have f408 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R u)) := G.gpp (G.c f363) (G.c bduf.v2) (G.c f232) f394 (G.c qdf.t2)
  have f409 : G.Pos (G.R d) (G.R (G.R w)) (G.R u) := G.rotP rfl rfl rfl bduw.v0
  have f412 : G.Pos (G.R w) (G.R b) u := G.gpn (G.c bduw.v0) (G.d f118) (G.d ruw.u1) (G.d rdw.v1) (G.d rdw.u1)
  have f413 : G.Pos (G.R w) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bduw.u1
  have f415 : G.Pos (G.R u) (G.R b) (G.R (G.R u)) := G.gpn f351 f320 f396 (G.d rdu.v1) (G.d bduw.u1)
  have f416 : G.Pos (G.R u) (G.R b) (G.R (G.R v)) := G.gpn f399 f320 (G.c buvw.v2) (G.d rdu.v1) (G.d bduw.u1)
  have f419 : G.Pos (G.R u) (G.R (G.R f)) d := G.gpq (G.d f391) (G.d bduw.u1) (G.c qdu.t2) (G.c bufw.v2) f342
  have f420 : G.Pos (G.R u) (G.R (G.R f)) e := G.gpp (G.c bufw.v2) (G.c bdeu.v0) f419 (G.d beuw.u1) (G.d bduw.u1)
  have f423 : G.Pos d (G.R f) (G.R (G.R f)) := G.gpp bduf.v1 (G.c bdfw.u2) (G.c bdfw.u1) (G.d f419) (G.c bduw.u1)
  have f424 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduw.v1
  have f426 : G.Pos (G.R w) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bduw.u2
  have f427 : G.Pos (G.R d) (G.R (G.R w)) u := G.rotP rfl rfl (G.cube u).symm bduw.v2
  have f428 : G.Pos (G.R w) (G.R (G.R u)) (G.R a) := G.gpq f413 (G.d f136) (G.c f295) (G.c bduw.v2) (G.c qdw.t2)
  have f431 : G.Pos (G.R a) (G.R (G.R e)) b := G.gpq (G.d f353) f68 f291 (G.c lev.v2) (G.c ldv.v1)
  have f435 : G.Pos (G.R a) (G.R e) (G.R (G.R e)) := G.gpp f213 (G.c lev.v2) (G.c lev.v1) (G.d f353) (G.c ldv.v1)
  have f436 : G.Pos (G.R a) (G.R f) (G.R (G.R e)) := G.gpp f297 (G.c lev.v2) (G.c f113) (G.d f353) (G.c ldv.v1)
  have f439 : G.Pos (G.R d) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rdv.v0
  have f440 : G.Pos (G.R b) (G.R d) v := G.gpp f331 (G.c rdv.v0) (G.c f161) (G.d f308) (G.c rdu.v0)
  have f441 : G.Pos (G.R b) v (G.R v) := G.gpp (G.c f209) (G.c rdv.v1) (G.c rdv.v0) (G.d f202) (G.c rdf.v0)
  have f442 : G.Pos (G.R b) (G.R d) f := G.gpp f440 (G.c rdf.v0) (G.c f161) (G.c f209) (G.c rdv.v0)
  have f443 : G.Pos v (G.R b) (G.R (G.R a)) := G.gpq (G.d rdv.v0) (G.d f357) (G.d f130) (G.d f440) (G.d f35)
  have f444 : G.Pos (G.R b) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.u1
  have f446 : G.Pos (G.R v) (G.R f) (G.R (G.R a)) := G.gpn (G.c f230) (G.c rvf.v1) (G.c f142) (G.d bdvf.v1) (G.d rdv.u1)
  have f452 : G.Pos (G.R v) (G.R (G.R v)) b := G.gpp (G.c f21) (G.d rdv.u1) (G.c f402) (G.c f147) (G.d qdv.o2)
  have f456 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.v1
  have f459 : G.Pos (G.R v) (G.R b) (G.R (G.R v)) := G.gpn (G.c f402) (G.d f114) f452 (G.d rdv.v1) (G.d rdv.u1)
  have f463 : G.Pos (G.R d) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rdv.v2
  have f464 : G.Pos (G.R b) (G.R (G.R v)) (G.R a) := G.gpq f444 (G.c f64) (G.d f253) (G.c rdv.v2) (G.c f161)
  have f465 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f119 (G.c rdv.v2) f152 f444 (G.c f161)
  have f467 : G.Pos G.O (G.R d) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qdv.o2
  have f471 : G.Pos (G.R v) (G.R (G.R v)) f := G.gpp (G.c f21) (G.d bdvf.u1) (G.c f402) (G.d qvf.o2) (G.d qdv.o2)
  have f472 : G.Pos (G.R v) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl qdv.t1
  have f476 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R v)) := G.gpp (G.c f358) (G.c f402) (G.c f230) f472 (G.c qdv.t2)
  have f478 : G.Pos (G.R d) (G.R (G.R u)) (G.R a) := G.gpp f366 (G.d f293) (G.c f382) (G.d f137) (G.d qdv.t2)
  have f479 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R u)) := G.gpn (G.c f382) f252 f366 f358 (G.d qdv.t2)
  have f480 : G.Pos (G.R d) (G.R (G.R v)) d := G.gpp f388 (G.d qdv.t2) (G.c f472) (G.c f39) (G.d f371)
  have f482 : G.Pos (G.R f) (G.R d) v := G.gpp f405 (G.c bdvf.v0) (G.c qdf.t2) (G.c f109) (G.c bduf.v0)
  have f484 : G.Pos (G.R f) (G.R d) f := G.gpp f482 (G.d qdf.t1) (G.c qdf.t2) (G.c f50) (G.c bdvf.v0)
  have f485 : G.Pos (G.R f) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvf.u1
  have f490 : G.Pos (G.R d) (G.R (G.R f)) v := G.rotP rfl rfl (G.cube v).symm bdvf.v2
  have f492 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R v)) := G.gpp (G.c f363) (G.c bdvf.v2) (G.c f232) f485 (G.c qdf.t2)
  have f495 : G.Pos (G.R w) (G.R d) v := G.gpp f426 (G.c bdvw.v0) (G.c qdw.t2) (G.c f108) (G.c bduw.v0)
  have f499 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvw.v1
  have f500 : G.Pos (G.R d) (G.R (G.R w)) v := G.rotP rfl rfl (G.cube v).symm bdvw.v2
  have f503 : G.Pos f (G.R d) b := G.gpq (G.d f442) (G.d f61) (G.c cf.d2) (G.c ldf.u1) (G.c f78)
  have f506 : G.Pos (G.R a) (G.R (G.R u)) b := G.gpq (G.d f478) (G.c cf.d1) f291 (G.c luf.v2) (G.c ldf.v1)
  have f508 : G.Pos (G.R a) (G.R e) (G.R (G.R u)) := G.gpp f213 (G.c luf.v2) (G.c lef.v1) (G.d f478) (G.c ldf.v1)
  have f512 : G.Pos (G.R b) (G.R d) (G.R f) := G.rotP rfl rfl rfl rdf.u0
  have f513 : G.Pos (G.R d) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl rdf.v0
  have f514 : G.Pos (G.R b) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.u1
  have f516 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.v1
  have f517 : G.Pos (G.R b) (G.R f) (G.R a) := G.gpq f197 (G.c f64) (G.c f72) (G.c rdf.v1) f152
  have f520 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f119 (G.c rdf.v2) f152 f514 (G.c f161)
  have f522 : G.Pos G.O (G.R f) (G.R d) := G.rotP G.RO.symm rfl rfl qdf.o1
  have f524 : G.Pos (G.R f) (G.R (G.R a)) G.O := G.gpp (G.c f363) (G.d qdf.o2) (G.c f232) (G.c f522) (G.c qdf.t2)
  have f526 : G.Pos (G.R f) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl qdf.t1
  have f527 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdf.t2
  have f528 : G.Pos (G.R d) (G.R (G.R v)) (G.R a) := G.gpp f480 (G.d f297) (G.c f485) (G.d f137) (G.d qdf.t2)
  have f529 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R v)) := G.gpn (G.c f485) f252 f480 f363 (G.d qdf.t2)
  have f530 : G.Pos (G.R d) (G.R (G.R f)) d := G.gpp f406 (G.d qdf.t2) (G.c f526) (G.c f39) (G.c f405)
  have f537 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R f)) := G.gpp (G.c f363) (G.c f423) (G.c f232) f526 (G.c qdf.t2)
  have f538 : G.Pos (G.R w) (G.R d) (G.R f) := G.rotP rfl rfl rfl bdfw.u0
  have f540 : G.Pos (G.R w) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfw.u1
  have f541 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfw.v1
  have f542 : G.Pos (G.R w) (G.R f) (G.R a) := G.gpq f538 (G.d f136) (G.c f295) (G.c bdfw.v1) (G.c qdw.t2)
  have f544 : G.Pos d (G.R e) (G.R (G.R f)) := G.gpp qde.t2 (G.c bdfw.u2) (G.c bdew.u1) (G.d f530) f36
  have f545 : G.Pos (G.R d) (G.R (G.R w)) f := G.rotP rfl rfl (G.cube f).symm bdfw.v2
  have f546 : G.Pos (G.R w) (G.R (G.R f)) (G.R a) := G.gpq f540 (G.d f136) (G.c f295) (G.c bdfw.v2) (G.c qdw.t2)
  have f555 : G.Pos (G.R b) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.u1
  have f557 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.v1
  have f558 : G.Pos (G.R b) (G.R d) w := G.rotP rfl rfl (G.cube w).symm rdw.u2
  have f559 : G.Pos (G.R d) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rdw.v2
  have f561 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f119 (G.c rdw.v2) f152 f555 (G.c f161)
  have f565 : G.Pos (G.R w) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl qdw.t1
  have f566 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdw.t2
  have f571 : G.Pos (G.R d) (G.R (G.R f)) (G.R a) := G.gpp f530 (G.d f295) (G.c f540) (G.d f137) (G.d qdw.t2)
  have f573 : G.Pos (G.R d) (G.R (G.R w)) d := G.gpp f427 (G.d qdw.t2) (G.c f565) (G.c f39) (G.c f426)
  have f577 : G.Pos (G.R e) (G.R (G.R b)) (G.R u) := G.rotP rfl rfl rfl reu.v0
  have f578 : G.Pos (G.R b) (G.R (G.R a)) u := G.gpp f119 (G.c reu.v0) f156 f331 f222
  have f579 : G.Pos (G.R b) (G.R e) (G.R (G.R u)) := G.rotP rfl rfl rfl reu.u1
  have f580 : G.Pos (G.R u) (G.R (G.R w)) e := G.gpq (G.d f409) (G.d reu.u1) (G.c f247) (G.c ruw.v2) f338
  have f583 : G.Pos e (G.R w) (G.R (G.R w)) := G.gpp beuw.v1 (G.c rew.u2) (G.c rew.u1) (G.d f580) (G.c reu.u1)
  have f585 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl reu.v1
  have f590 : G.Pos e (G.R e) (G.R (G.R u)) := G.gpp (G.d f236) (G.c reu.u2) f43 (G.d f265) f223
  have f591 : G.Pos (G.R e) (G.R (G.R b)) u := G.rotP rfl rfl (G.cube u).symm reu.v2
  have f592 : G.Pos (G.R (G.R u)) (G.R u) (G.R e) := G.gpq (G.c f386) (G.d f579) (G.d f590) (G.d f415) (G.d reu.v2)
  have f593 : G.Pos G.O (G.R u) (G.R e) := G.rotP G.RO.symm rfl rfl qeu.o1
  have f594 : G.Pos G.O (G.R e) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qeu.o2
  have f596 : G.Pos (G.R u) (G.R (G.R u)) u := G.gpp (G.c f18) (G.d qeu.t1) f386 (G.d nu) (G.d qeu.o2)
  have f597 : G.Pos (G.R u) (G.R e) u := G.gpp (G.c f593) (G.d qeu.t1) (G.c qeu.t2) (G.d nu) (G.d qeu.o2)
  have f602 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl qeu.t2
  have f603 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R u)) := G.gpp (G.c f264) f386 (G.c f243) (G.c f592) (G.c qeu.t2)
  have f605 : G.Pos e (G.R e) (G.R (G.R w)) := G.gpq qeu.t2 (G.d f286) (G.d f580) (G.d f236) f247
  have f606 : G.Pos e (G.R e) (G.R (G.R f)) := G.gpq qeu.t2 (G.d f279) (G.d f420) (G.d f236) f247
  have f608 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R u)) := G.gpn (G.d f592) f235 (G.c f590) f264 (G.d qeu.t2)
  have f609 : G.Pos (G.R e) (G.R (G.R b)) e := G.gpp f591 (G.d qeu.t2) f577 (G.c f47) (G.c f597)
  have f621 : G.Pos (G.R e) (G.R (G.R v)) (G.R (G.R u)) := G.rotP rfl rfl rfl beuv.v1
  have f622 : G.Pos (G.R u) (G.R v) (G.R (G.R w)) := G.gpn f580 (G.c ruv.v1) (G.c ruw.v2) (G.d beuv.v1) (G.d reu.u1)
  have f625 : G.Pos (G.R f) (G.R e) (G.R (G.R u)) := G.rotP rfl rfl rfl beuf.u1
  have f626 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R u)) := G.rotP rfl rfl rfl beuf.v1
  have f628 : G.Pos (G.R e) (G.R (G.R f)) u := G.rotP rfl rfl (G.cube u).symm beuf.v2
  have f637 : G.Pos (G.R e) (G.R (G.R w)) (G.R (G.R u)) := G.rotP rfl rfl rfl beuw.v1
  have f638 : G.Pos (G.R e) (G.R (G.R w)) u := G.rotP rfl rfl (G.cube u).symm beuw.v2
  have f639 : G.Pos (G.R e) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rev.v0
  have f651 : G.Pos (G.R e) (G.R (G.R b)) (G.R a) := G.gpp f609 f270 f639 (G.d f42) (G.d qev.t2)
  have f667 : G.Pos (G.R b) (G.R e) (G.R f) := G.rotP rfl rfl rfl ref.u0
  have f675 : G.Pos (G.R f) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl qef.t1
  have f676 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl qef.t2
  have f677 : G.Pos (G.R e) (G.R (G.R f)) (G.R a) := G.gpp (G.c f606) f277 (G.c f675) (G.d f42) (G.d qef.t2)
  have f679 : G.Pos (G.R w) (G.R e) (G.R f) := G.rotP rfl rfl rfl befw.u0
  have f681 : G.Pos (G.R w) (G.R (G.R w)) f := G.gpp (G.c f26) (G.c befw.v0) (G.c f583) (G.d qfw.o2) (G.d qew.o2)
  have f685 : G.Pos (G.R a) (G.R u) (G.R (G.R f)) := G.gpp (G.c f263) (G.c lfw.v2) (G.c luw.v1) (G.d f677) (G.c lew.v1)
  have f688 : G.Pos (G.R b) (G.R (G.R a)) w := G.gpp f119 (G.c rew.v0) f156 f558 f222
  have f689 : G.Pos (G.R b) (G.R e) (G.R (G.R w)) := G.rotP rfl rfl rfl rew.u1
  have f690 : G.Pos (G.R w) (G.R (G.R w)) b := G.gpp (G.c f26) (G.d rew.u1) (G.c f583) (G.c f148) (G.d qew.o2)
  have f691 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rew.v1
  have f692 : G.Pos (G.R w) (G.R b) (G.R (G.R w)) := G.gpn (G.c f583) (G.d f118) f690 (G.d rew.v1) (G.d rew.u1)
  have f695 : G.Pos (G.R (G.R w)) (G.R w) (G.R e) := G.gpq (G.d f583) (G.d f689) (G.d f605) (G.d f692) (G.d rew.v2)
  have f701 : G.Pos (G.R w) (G.R (G.R a)) (G.R (G.R w)) := G.gpp (G.c f285) (G.c f583) (G.c f245) (G.c f695) (G.c qew.t2)
  have f702 : G.Pos (G.R e) (G.R (G.R w)) (G.R a) := G.gpp (G.c f605) f284 (G.d f695) (G.d f42) (G.d qew.t2)
  have f705 : G.Pos (G.R u) (G.R b) (G.R v) := G.rotP rfl rfl rfl ruv.u0
  have f707 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.v1
  have f708 : G.Pos (G.R b) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm ruv.v2
  have f709 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f288 (G.c ruv.v2) (G.c f141) (G.d f370) f338
  have f712 : G.Pos v (G.R v) (G.R (G.R u)) := G.gpq quv.t2 (G.d f708) (G.d f383) (G.c f441) (G.d f319)
  have f713 : G.Pos (G.R v) (G.R (G.R u)) b := G.gpp (G.c f712) (G.d ruv.v1) (G.c f385) (G.c f107) (G.d quv.t2)
  have f716 : G.Pos (G.R u) (G.R f) (G.R v) := G.rotP rfl rfl rfl buvf.u0
  have f718 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buvf.v1
  have f721 : G.Pos (G.R f) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvf.v2
  have f723 : G.Pos (G.R w) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvw.v2
  have f724 : G.Pos (G.R b) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl ruf.v0
  have f725 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl ruf.v1
  have f726 : G.Pos (G.R f) (G.R (G.R u)) b := G.gpp f721 (G.d ruf.v1) (G.c f398) (G.d rvf.u1) (G.c f325)
  have f727 : G.Pos (G.R f) (G.R (G.R u)) f := G.gpp f726 (G.d quf.t2) (G.c f398) (G.c f52) (G.d ruf.v1)
  have f729 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f288 (G.c ruf.v2) (G.c f141) (G.d f391) f338
  have f731 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl quf.t2
  have f735 : G.Pos (G.R w) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl bufw.v0
  have f739 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl ruw.v1
  have f740 : G.Pos (G.R w) (G.R (G.R u)) b := G.gpp f723 (G.d ruw.v1) (G.c f397) (G.d rvw.u1) (G.c f324)
  have f742 : G.Pos (G.R u) (G.R (G.R w)) (G.R a) := G.gpq (G.d f409) (G.d f121) (G.c f287) (G.c ruw.v2) f338
  have f743 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f288 (G.c ruw.v2) (G.c f141) (G.d f409) f338
  have f744 : G.Pos (G.R u) (G.R (G.R w)) d := G.gpq (G.d f409) (G.d rdu.u1) (G.c qdu.t2) (G.c ruw.v2) f338
  have f750 : G.Pos (G.R b) (G.R (G.R v)) (G.R f) := G.rotP rfl rfl rfl rvf.v0
  have f752 : G.Pos (G.R b) (G.R (G.R v)) f := G.rotP rfl rfl (G.cube f).symm rvf.v2
  have f757 : G.Pos (G.R w) (G.R (G.R v)) (G.R f) := G.rotP rfl rfl rfl bvfw.v0
  have f758 : G.Pos f (G.R (G.R v)) w := G.gpm rfw.v0 (G.d f471) (G.d f752) (G.d bvfw.v0) f202
  have f760 : G.Pos (G.R w) (G.R (G.R v)) f := G.rotP rfl rfl (G.cube f).symm bvfw.v2
  have f762 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R w)) := G.rotP rfl rfl rfl rvw.v1
  have f763 : G.Pos (G.R b) (G.R (G.R v)) w := G.rotP rfl rfl (G.cube w).symm rvw.v2
  have f766 : G.Pos (G.R w) (G.R (G.R v)) (G.R (G.R w)) := G.rotP rfl rfl rfl qvw.t2
  have f770 : G.Pos (G.R f) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rfw.v0
  have f771 : G.Pos w (G.R b) u := G.gpq (G.d rfw.v0) (G.c buvw.u2) (G.c bufw.u0) (G.d f763) (G.d f758)
  have f772 : G.Pos (G.R b) (G.R f) (G.R (G.R w)) := G.rotP rfl rfl rfl rfw.u1
  have f773 : G.Pos (G.R w) (G.R (G.R v)) b := G.gpp f766 (G.d rfw.u1) f760 f690 f681
  have f774 : G.Pos (G.R f) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rfw.v1
  have f776 : G.Pos f (G.R f) (G.R (G.R w)) := G.gpp (G.d f484) (G.c rfw.u2) f52 (G.d f545) f503
  have f777 : G.Pos (G.R f) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rfw.v2
  have f780 : G.Pos (G.R (G.R w)) (G.R w) (G.R f) := G.gpq (G.c f681) (G.d f772) (G.d f776) (G.d f692) (G.d rfw.v2)
  have f781 : G.Pos G.O (G.R w) (G.R f) := G.rotP G.RO.symm rfl rfl qfw.o1
  have f783 : G.Pos (G.R w) (G.R f) b := G.gpp (G.c f781) (G.d rfw.u1) (G.c qfw.t2) (G.c f148) (G.d qfw.o2)
  have f784 : G.Pos (G.R w) (G.R f) w := G.gpp (G.c f781) (G.d qfw.t1) (G.c qfw.t2) (G.d nw) (G.d qfw.o2)
  have f786 : G.Pos (G.R f) (G.R (G.R w)) (G.R a) := G.gpp (G.c f776) (G.c f542) (G.d f780) (G.d f51) (G.d qfw.t2)
  have f789 : G.Pos (G.R f) (G.R (G.R b)) f := G.gpp f777 (G.d qfw.t2) f770 (G.c f54) (G.c f784)
  have f792 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R w)) := G.gpn (G.d f780) f727 (G.c f776) (G.d f735) (G.d qfw.t2)
  have f797 : G.Pos (G.R y) (G.R (G.R y)) (G.R a) := G.rotP rfl rfl rfl ta.t0
  have f798 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl ta.t1
  have f799 : G.Pos (G.R y) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm ta.t2
  have f800 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.rotP rfl rfl rfl tb.t0
  have f801 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl tb.t1
  have f802 : G.Pos (G.R y) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm tb.t2
  have f803 : G.Pos (G.R y) (G.R (G.R y)) (G.R u) := G.rotP rfl rfl rfl tu.t0
  have f804 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl tu.t1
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
  have f823 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f82 (G.d f58) (G.c f72) (G.c f13) (G.c f62)
  have f824 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f13) (G.d hab.t2) f823 (G.d nb) (G.d f58)
  have f825 : G.Pos (G.R b) (G.R (G.R b)) (G.R u) := G.gpp (G.c f13) (G.c f86) f823 f158 (G.d f58)
  have f827 : G.Pos (G.R b) (G.R (G.R b)) (G.R w) := G.gpp (G.c f13) (G.c f115) f823 f160 (G.d f58)
  have f828 : G.Pos (G.R b) (G.R (G.R b)) d := G.gpp (G.c f13) (G.c f64) f823 (G.d f69) (G.d f58)
  have f829 : G.Pos (G.R b) (G.R d) G.O := G.gpp f140 (G.d f58) (G.d f253) (G.c f13) f823
  have f830 : G.Pos (G.R b) (G.R (G.R b)) e := G.gpp (G.c f13) (G.c f65) f823 (G.d f70) (G.d f58)
  have f837 : G.Pos (G.R (G.R v)) G.O (G.R b) := G.gpp (G.d f21) (G.d f444) (G.d f467) (G.d f459) (G.d f472)
  have f844 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f346 (G.c f217) f478 (G.c f33) (G.c f336)
  have f845 : G.Pos (G.R d) (G.R (G.R d)) d := G.gpp (G.c f33) (G.d f137) f844 (G.d nd) (G.c f217)
  have f846 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f479 (G.c f33) f255 f346 (G.c f336)
  have f847 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f346 (G.c f829) (G.c f309) (G.c f33) (G.c f336)
  have f855 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f608 (G.c f40) f241 f602 (G.c f594)
  have f865 : G.Pos (G.R f) (G.R (G.R b)) (G.R a) := G.gpp f789 (G.c f517) (G.c f205) (G.d f51) (G.d f210)
  have f871 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f58
  have f873 : G.Pos (G.R b) (G.R (G.R v)) b := G.gpp (G.d f837) (G.d hab.t2) f464 (G.d nb) (G.d f58)
  have f878 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f62
  have f879 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f871) (G.d f72) (G.c f82) (G.d f0) (G.d f62)
  have f880 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R u) := G.gpp (G.c f871) (G.c f153) (G.c f82) (G.c f337) (G.d f62)
  have f883 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R f) := G.gpp (G.c f871) (G.c f197) (G.c f82) (G.c f524) (G.d f62)
  have f886 : G.Pos b (G.R b) u := G.gpq hab.t2 (G.c ruv.u2) (G.d f67) (G.d f873) f123
  have f888 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f72
  have f889 : G.Pos (G.R a) (G.R u) (G.R (G.R b)) := G.gpq f86 (G.d f879) (G.d f823) f97 f72
  have f890 : G.Pos (G.R a) (G.R v) (G.R (G.R b)) := G.gpq f102 (G.d f879) (G.d f823) f111 f72
  have f892 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f888 (G.d f72) (G.c f82) (G.c f163) f879
  have f893 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f163) (G.c f153) f892 (G.d f97) (G.d f72)
  have f894 : G.Pos (G.R (G.R a)) a (G.R v) := G.gpp (G.c f163) (G.c f154) f892 (G.d f111) (G.d f72)
  have f895 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f163) (G.c f155) f892 (G.d f117) (G.d f72)
  have f896 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f163) (G.c f119) f892 (G.d f162) (G.d f72)
  have f897 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f163) (G.c f170) f892 (G.d f187) (G.d f72)
  have f898 : G.Pos (G.R (G.R a)) a (G.R f) := G.gpp (G.c f163) (G.c f197) f892 (G.d f211) (G.d f72)
  have f899 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f119 (G.c f300) (G.c f72) (G.d f847) (G.d f253)
  have f900 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f82
  have f901 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R b)) := G.gpq f334 f205 f82 f724 f197
  have f902 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R b)) := G.gpq f465 f205 f82 f750 f197
  have f903 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f878) (G.d f82) (G.c f888) (G.d f13) (G.d f871)
  have f904 : G.Pos (G.R (G.R b)) (G.R (G.R u)) (G.R (G.R a)) := G.gpq (G.d f901) (G.d f355) (G.d f82) (G.c f326) (G.d f140)
  have f906 : G.Pos (G.R (G.R b)) (G.R (G.R v)) (G.R (G.R a)) := G.gpq (G.d f902) (G.d f355) (G.d f82) (G.c f456) (G.d f140)
  have f908 : G.Pos (G.R b) (G.R (G.R b)) w := G.gpp (G.d f903) (G.c f83) f823 (G.d f75) (G.c f63)
  have f909 : G.Pos (G.R u) (G.R v) (G.R (G.R b)) := G.gpm (G.d f825) f313 f705 (G.c f889) (G.d f86)
  have f911 : G.Pos (G.R u) (G.R (G.R b)) d := G.gpn (G.d rdu.v1) (G.c f889) (G.d f134) (G.d f825) (G.d f86)
  have f913 : G.Pos a (G.R v) (G.R (G.R b)) := G.gpq (G.d f87) (G.c f903) (G.c f900) (G.c f150) (G.d f14)
  have f914 : G.Pos a u (G.R (G.R b)) := G.gpq cu.c1 f913 (G.c f900) (G.d f93) (G.d f87)
  have f915 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f106) f913 (G.c f900) (G.d f310) (G.d f87)
  have f916 : G.Pos a v (G.R (G.R b)) := G.gpq cv.c1 f913 (G.c f900) (G.d f22) (G.d f87)
  have f917 : G.Pos a w (G.R (G.R b)) := G.gpq cw.c1 f913 (G.c f900) lvw.u1 (G.d f87)
  have f918 : G.Pos a d (G.R (G.R b)) := G.gpq f59 f913 (G.c f900) (G.d f165) (G.d f87)
  have f920 : G.Pos a f (G.R (G.R b)) := G.gpq f61 f913 (G.c f900) lvf.u1 (G.d f87)
  have f921 : G.Pos b (G.R v) (G.R (G.R b)) := G.gpp (G.c f114) (G.d f900) f87 (G.d f824) f14
  have f922 : G.Pos b (G.R u) (G.R (G.R b)) := G.gpp ruv.v1 (G.d f900) f106 f921 f87
  have f923 : G.Pos b d (G.R (G.R b)) := G.gpp rdv.u1 (G.d f900) (G.c f59) f921 f87
  have f924 : G.Pos b e (G.R (G.R b)) := G.gpp rev.u1 (G.d f900) (G.c f60) f921 f87
  have f925 : G.Pos (G.R v) (G.R (G.R b)) u := G.gpp (G.c f913) (G.d ruv.u1) (G.c f921) (G.c f93) (G.c f87)
  have f926 : G.Pos (G.R v) (G.R (G.R b)) v := G.gpp (G.c f913) (G.c f107) (G.c f921) (G.c f22) (G.c f87)
  have f928 : G.Pos (G.R v) (G.R d) a := G.gpp (G.d f439) (G.c f87) f374 (G.c f913) (G.c f921)
  have f931 : G.Pos a (G.R w) (G.R (G.R b)) := G.gpq (G.d f91) (G.c f903) (G.c f900) (G.c f151) (G.d f14)
  have f932 : G.Pos b (G.R w) (G.R (G.R b)) := G.gpp (G.c f118) (G.d f900) f91 (G.d f824) f14
  have f933 : G.Pos b (G.R w) w := G.gpp f932 (G.c cw.c1) f91 cw.c3 (G.d f900)
  have f936 : G.Pos (G.R w) (G.R (G.R b)) u := G.gpp (G.c f931) (G.d ruw.u1) (G.c f932) (G.c f94) (G.c f91)
  have f937 : G.Pos (G.R w) (G.R (G.R b)) v := G.gpp (G.c f931) (G.d rvw.u1) (G.c f932) (G.d f103) (G.c f91)
  have f941 : G.Pos (G.R w) (G.R f) a := G.gpp (G.d f770) (G.c f91) f783 (G.c f931) (G.c f932)
  have f942 : G.Pos (G.R w) (G.R f) u := G.gpp f941 (G.d ruw.u1) f783 (G.c f94) (G.c f91)
  have f943 : G.Pos (G.R w) (G.R (G.R u)) a := G.gpp f735 (G.c f91) f740 f941 f783
  have f945 : G.Pos (G.R w) (G.R (G.R v)) a := G.gpp f757 (G.c f91) f773 f941 f783
  have f946 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq cu.c2 f913 f914 (G.d f189) (G.d f93)
  have f947 : G.Pos a u (G.R (G.R a)) := G.gpp (G.d f93) (G.d f888) f914 (G.c f894) f913
  have f948 : G.Pos a d (G.R (G.R a)) := G.gpq ldu.u0 (G.c f894) f947 (G.d f165) (G.d f93)
  have f950 : G.Pos a (G.R u) (G.R d) := G.gpq (G.d f19) (G.d f928) ldu.u1 (G.d f310) (G.d f93)
  have f952 : G.Pos u (G.R a) (G.R (G.R b)) := G.gpp f98 (G.c f914) (G.c cu.c2) (G.d f925) f93
  have f953 : G.Pos u (G.R u) (G.R (G.R b)) := G.gpp (G.d f321) (G.c f914) f19 (G.d f925) f93
  have f956 : G.Pos a u (G.R (G.R v)) := G.gpq cu.c1 (G.d f945) (G.d f90) (G.d f94) (G.d f91)
  have f958 : G.Pos a u (G.R (G.R u)) := G.gpq luv.u0 (G.d f943) luv.u2 (G.d f94) f103
  have f960 : G.Pos a d (G.R (G.R u)) := G.gpq ldu.u0 (G.d f943) f958 (G.d f166) (G.d f94)
  have f961 : G.Pos a e (G.R (G.R u)) := G.gpq leu.u0 (G.d f943) f958 (G.d f196) (G.d f94)
  have f964 : G.Pos a e (G.R (G.R v)) := G.gpq leu.u0 (G.d f945) f956 (G.d f196) (G.d f94)
  have f967 : G.Pos (G.R w) (G.R (G.R u)) u := G.gpp f943 (G.d f99) f428 (G.c f94) (G.c f190)
  have f969 : G.Pos u f (G.R (G.R b)) := G.gpq ruf.u0 (G.d f936) (G.d cu.c3) f95 ruw.u1
  have f970 : G.Pos u v (G.R (G.R b)) := G.gpq buvf.u0 (G.d f936) f969 (G.d f108) f95
  have f986 : G.Pos a (G.R f) (G.R (G.R b)) := G.gpq (G.d f96) (G.d f888) f914 (G.c f898) f947
  have f987 : G.Pos u (G.R f) (G.R (G.R b)) := G.gpp (G.d f405) (G.c f914) f96 (G.d f332) (G.c ldu.u1)
  have f988 : G.Pos u (G.R f) (G.R (G.R v)) := G.gpp (G.d f405) (G.c f956) f96 (G.d f388) (G.c ldu.u1)
  have f989 : G.Pos (G.R f) (G.R d) a := G.gpp (G.d f513) (G.c f96) f405 (G.c f986) (G.c f987)
  have f991 : G.Pos (G.R f) (G.R (G.R v)) a := G.gpn (G.c f941) (G.c f988) (G.c f96) (G.d f757) (G.c f942)
  have f992 : G.Pos (G.R (G.R a)) (G.R (G.R u)) a := G.rotP rfl rfl (G.cube a).symm f97
  have f993 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R a) := G.gpp f992 (G.d f97) (G.c f603) (G.c f163) f893
  have f994 : G.Pos (G.R a) (G.R (G.R b)) b := G.gpq f890 f67 (G.c f122) (G.c f952) (G.c f98)
  have f995 : G.Pos (G.R a) (G.R (G.R b)) v := G.gpq f890 (G.c luv.v0) (G.c f23) (G.c f952) (G.c f98)
  have f996 : G.Pos (G.R a) (G.R (G.R b)) w := G.gpq f890 (G.c luw.v0) (G.c lvw.v1) (G.c f952) (G.c f98)
  have f1002 : G.Pos u (G.R a) (G.R (G.R u)) := G.gpp f99 (G.c f958) (G.c cu.c2) (G.d f967) f94
  have f1003 : G.Pos u d (G.R (G.R u)) := G.gpq ldu.v0 (G.d f967) f1002 (G.d bduw.v0) f99
  have f1004 : G.Pos u e (G.R (G.R u)) := G.gpq leu.v0 (G.d f967) f1002 (G.d beuw.v0) f99
  have f1008 : G.Pos (G.R f) u (G.R b) := G.gpq (G.c f987) (G.c f517) (G.c f205) (G.d f100) f865
  have f1010 : G.Pos (G.R f) v (G.R b) := G.gpq (G.c f109) (G.c f517) f1008 (G.d f113) (G.d f100)
  have f1011 : G.Pos (G.R f) (G.R (G.R b)) v := G.gpp (G.c f987) (G.d f113) f865 (G.c f109) (G.d f100)
  have f1013 : G.Pos b (G.R b) w := G.gpq (G.c f101) cw.c3 ruw.v0 (G.d f824) f922
  have f1014 : G.Pos a (G.R a) (G.R (G.R u)) := G.gpq cv.c2 (G.d f943) luv.u2 (G.d f190) f103
  have f1015 : G.Pos a v (G.R (G.R a)) := G.gpp f103 (G.d f888) f916 (G.c f895) f931
  have f1016 : G.Pos a v (G.R (G.R v)) := G.gpq cv.c1 (G.d f945) (G.d f90) f103 (G.d f91)
  have f1017 : G.Pos a (G.R u) (G.R (G.R u)) := G.gpq luv.u1 (G.d f943) luv.u2 (G.d f311) f103
  have f1018 : G.Pos v (G.R u) (G.R (G.R b)) := G.gpp (G.d f324) (G.c f916) (G.c luv.u1) (G.d f937) (G.c f103)
  have f1024 : G.Pos a (G.R a) (G.R (G.R v)) := G.gpq cv.c2 (G.d f991) f1016 (G.d f212) f104
  have f1026 : G.Pos v (G.R b) (G.R (G.R b)) := G.gpp (G.c f1010) (G.c f916) (G.c f74) (G.d f1011) (G.c f104)
  have f1029 : G.Pos a f (G.R (G.R a)) := G.gpp f105 (G.d f888) f920 (G.c f895) f931
  have f1030 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f106) (G.d f888) (G.c f900) (G.c f893) f915
  have f1031 : G.Pos a w (G.R (G.R a)) := G.gpq cw.c1 (G.c f893) f1030 luw.u1 (G.d f106)
  have f1032 : G.Pos a b (G.R d) := G.gpp (G.d f106) (G.c f896) f1030 f950 (G.c f893)
  have f1034 : G.Pos (G.R u) (G.R (G.R b)) w := G.gpp (G.c f915) (G.c ruw.v0) (G.c f922) (G.d luw.u1) (G.c f106)
  have f1037 : G.Pos v w (G.R (G.R b)) := G.gpq rvw.u0 (G.d f926) (G.d cv.c3) qvw.t1 (G.d f107)
  have f1038 : G.Pos v b (G.R d) := G.gpp (G.d f107) (G.d f463) (G.d cv.c3) (G.d f377) (G.d f926)
  have f1043 : G.Pos v (G.R v) (G.R (G.R w)) := G.gpq (G.d f107) (G.d f500) rvw.u2 (G.d f377) f1038
  have f1045 : G.Pos v f (G.R (G.R w)) := G.gpq rvf.u0 f1043 rvw.u2 qvf.t1 (G.d f107)
  have f1046 : G.Pos v f (G.R d) := G.gpq rvf.u0 (G.d f377) f1038 qvf.t1 (G.d f107)
  have f1047 : G.Pos v (G.R v) (G.R (G.R f)) := G.gpq (G.d f107) (G.d f490) rvf.u2 (G.d f377) f1038
  have f1050 : G.Pos v f (G.R (G.R f)) := G.gpq rvf.u0 f1047 rvf.u2 qvf.t1 (G.d f107)
  have f1054 : G.Pos u (G.R b) (G.R (G.R b)) := G.gpq f308 f987 f970 (G.c f1008) (G.d f109)
  have f1056 : G.Pos v (G.R w) (G.R (G.R w)) := G.gpq f110 (G.d f500) f1045 (G.d f495) f1046
  have f1057 : G.Pos v (G.R w) (G.R (G.R f)) := G.gpq f110 (G.d f490) f1050 (G.d f495) f1046
  have f1058 : G.Pos (G.R w) (G.R (G.R f)) f := G.gpp (G.c f1057) (G.c f179) f546 (G.d f110) (G.d f112)
  have f1067 : G.Pos f (G.R b) (G.R (G.R f)) := G.gpp rfw.v1 (G.c f1050) f209 (G.d f1058) (G.c f110)
  have f1068 : G.Pos f (G.R (G.R w)) u := G.gpq (G.d f681) (G.c buvf.u0) (G.c f95) (G.c f1045) (G.c f110)
  have f1069 : G.Pos f (G.R (G.R f)) u := G.gpq (G.d f1058) (G.c buvf.u0) (G.c f95) (G.c f1050) (G.c f110)
  have f1080 : G.Pos (G.R (G.R a)) (G.R (G.R v)) a := G.rotP rfl rfl (G.cube a).symm f111
  have f1081 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R a) := G.gpp f1080 (G.d f111) (G.c f476) (G.c f163) f894
  have f1082 : G.Pos v (G.R a) (G.R (G.R w)) := G.gpq (G.c f68) f1056 rvw.u2 f112 rvw.u1
  have f1086 : G.Pos v d (G.R (G.R w)) := G.gpq ldv.v0 f1056 f1082 (G.d bdvw.v0) f112
  have f1096 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl f115
  have f1097 : G.Pos b (G.R d) u := G.gpq (G.d f338) (G.c ruv.u0) f116 (G.c f1038) ruv.v0
  have f1099 : G.Pos u w (G.R (G.R b)) := G.gpq ruw.u0 f953 (G.d cu.c3) quw.t1 (G.d f116)
  have f1100 : G.Pos u w (G.R d) := G.gpq ruw.u0 (G.d f339) (G.d f1097) quw.t1 (G.d f116)
  have f1102 : G.Pos u (G.R u) (G.R (G.R w)) := G.gpq (G.d f116) (G.d f427) ruw.u2 (G.d f339) (G.d f1097)
  have f1104 : G.Pos u (G.R u) (G.R (G.R f)) := G.gpq (G.d f116) (G.d f406) ruf.u2 (G.d f339) (G.d f1097)
  have f1107 : G.Pos (G.R (G.R a)) (G.R (G.R w)) a := G.rotP rfl rfl (G.cube a).symm f117
  have f1108 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R a) := G.gpp f1107 (G.d f117) (G.c f701) (G.c f163) f895
  have f1110 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R w)) := G.rotP rfl rfl rfl f118
  have f1111 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f119
  have f1112 : G.Pos (G.R b) (G.R d) a := G.gpq f119 (G.d f903) (G.d f892) f140 f82
  have f1113 : G.Pos (G.R d) a (G.R e) := G.gpn (G.d f214) (G.c f1112) (G.c f220) (G.d f896) (G.d f119)
  have f1114 : G.Pos (G.R a) (G.R (G.R b)) d := G.gpq (G.d f879) (G.d cd.d3) f120 (G.c f946) f163
  have f1115 : G.Pos (G.R a) (G.R (G.R u)) d := G.gpq (G.d f993) (G.d cd.d3) f120 (G.c f1014) f163
  have f1116 : G.Pos (G.R a) (G.R (G.R v)) d := G.gpq (G.d f1081) (G.d cd.d3) f120 (G.c f1024) f163
  have f1119 : G.Pos (G.R a) (G.R (G.R v)) e := G.gpq (G.d f1081) (G.c lde.v0) f171 f1116 f120
  have f1120 : G.Pos (G.R (G.R a)) (G.R (G.R b)) d := G.gpp f888 (G.c f120) f879 (G.d f948) (G.c f163)
  have f1121 : G.Pos (G.R (G.R a)) (G.R (G.R u)) d := G.gpp f992 (G.c f120) f993 (G.d f948) (G.c f163)
  have f1123 : G.Pos (G.R (G.R a)) (G.R (G.R w)) d := G.gpp f1107 (G.c f120) f1108 (G.d f948) (G.c f163)
  have f1125 : G.Pos d (G.R (G.R b)) e := G.gpm f132 (G.d f1114) (G.d f1120) (G.d lde.v0) (G.d f120)
  have f1128 : G.Pos (G.R (G.R v)) b (G.R (G.R a)) := G.gpq (G.c f90) (G.c f1081) (G.c f1080) (G.d f123) (G.d f1024)
  have f1129 : G.Pos (G.R (G.R v)) b (G.R d) := G.gpp (G.d f123) (G.d f529) f1128 (G.c f528) (G.c f1081)
  have f1130 : G.Pos (G.R (G.R v)) e (G.R (G.R a)) := G.gpq (G.d rev.u2) (G.c f1081) f1128 (G.c f1119) (G.d f123)
  have f1135 : G.Pos (G.R a) (G.R d) (G.R (G.R w)) := G.gpp f162 (G.c f125) f291 (G.d f1108) f84
  have f1136 : G.Pos (G.R (G.R w)) u (G.R a) := G.gpp (G.d ruw.u2) (G.c f742) (G.d f1102) (G.d f125) (G.d ruw.v2)
  have f1137 : G.Pos (G.R (G.R w)) b (G.R d) := G.gpq (G.d ruw.u2) (G.d f1135) (G.c f427) (G.d f125) f1136
  have f1140 : G.Pos (G.R (G.R f)) u (G.R a) := G.gpp (G.d ruf.u2) (G.d f685) (G.d f1104) (G.d f127) (G.d ruf.v2)
  have f1141 : G.Pos (G.R (G.R f)) b (G.R d) := G.gpq (G.d ruf.u2) (G.c f571) (G.c f406) (G.d f127) f1140
  have f1142 : G.Pos (G.R (G.R f)) b (G.R e) := G.gpq (G.d ruf.u2) (G.c f677) (G.c f628) (G.d f127) f1140
  have f1145 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f888 (G.d f128) f1120 (G.d f1030) (G.d f948)
  have f1146 : G.Pos (G.R (G.R a)) (G.R (G.R u)) b := G.gpp f992 (G.d f128) f1121 (G.d f1030) (G.d f948)
  have f1147 : G.Pos (G.R (G.R a)) (G.R (G.R w)) b := G.gpp f1107 (G.d f128) f1123 (G.d f1030) (G.d f948)
  have f1150 : G.Pos (G.R (G.R a)) (G.R (G.R u)) e := G.gpp f1146 (G.c f132) f1121 (G.d f144) (G.d f128)
  have f1154 : G.Pos b (G.R (G.R a)) u := G.gpq f128 cu.c3 rdu.u0 (G.d f1145) f923
  have f1155 : G.Pos b (G.R (G.R a)) v := G.gpq f128 cv.c3 rdv.u0 (G.d f1145) f923
  have f1156 : G.Pos b (G.R (G.R a)) w := G.gpq f128 cw.c3 rdw.u0 (G.d f1145) f923
  have f1157 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpq (G.d f34) (G.d f1145) f923 (G.d f354) f128
  have f1159 : G.Pos b (G.R d) (G.R (G.R u)) := G.gpq (G.d f34) (G.d f1146) rdu.u2 (G.d f354) f128
  have f1161 : G.Pos b (G.R d) w := G.gpq (G.d f34) f1156 rdw.u0 (G.d f354) f128
  have f1163 : G.Pos (G.R (G.R a)) (G.R (G.R b)) u := G.gpp f888 (G.c f129) f1120 (G.d f947) (G.d f948)
  have f1164 : G.Pos (G.R (G.R a)) (G.R (G.R u)) u := G.gpp f992 (G.c f129) f1121 (G.d f947) (G.d f948)
  have f1166 : G.Pos (G.R (G.R a)) (G.R (G.R w)) u := G.gpp f1107 (G.c f129) f1123 (G.d f947) (G.d f948)
  have f1168 : G.Pos u d (G.R (G.R w)) := G.gpq ldu.v0 (G.d f1166) (G.c f1136) (G.d f129) (G.d f172)
  have f1171 : G.Pos u (G.R b) (G.R (G.R u)) := G.gpq (G.d rdu.v0) (G.d f1164) f1003 (G.d f578) (G.d f129)
  have f1172 : G.Pos u (G.R b) (G.R (G.R w)) := G.gpq (G.d rdu.v0) (G.d f1166) f1168 (G.d f578) (G.d f129)
  have f1173 : G.Pos u (G.R d) (G.R (G.R u)) := G.gpq (G.d f39) (G.d f1164) f1003 (G.d f356) (G.d f129)
  have f1178 : G.Pos d (G.R (G.R w)) w := G.gpq (G.d f1123) (G.c bduw.u0) f131 (G.c f1168) f129
  have f1179 : G.Pos (G.R (G.R a)) (G.R (G.R b)) v := G.gpp f888 (G.c f130) f1120 (G.d f1015) (G.d f948)
  have f1180 : G.Pos (G.R (G.R a)) (G.R (G.R u)) v := G.gpp f992 (G.c f130) f1121 (G.d f1015) (G.d f948)
  have f1182 : G.Pos (G.R (G.R a)) (G.R (G.R w)) v := G.gpp f1107 (G.c f130) f1123 (G.d f1015) (G.d f948)
  have f1185 : G.Pos v (G.R b) (G.R (G.R w)) := G.gpq (G.d rdv.v0) (G.d f1182) f1086 f443 (G.d f130)
  have f1186 : G.Pos v (G.R d) (G.R (G.R u)) := G.gpq (G.d f35) (G.d f1180) bduv.u2 (G.d f357) (G.d f130)
  have f1191 : G.Pos (G.R (G.R a)) (G.R (G.R u)) w := G.gpp f992 (G.c f131) f1121 (G.d f1031) (G.d f948)
  have f1193 : G.Pos (G.R (G.R a)) (G.R (G.R w)) w := G.gpp f1107 (G.c f131) f1123 (G.d f1031) (G.d f948)
  have f1194 : G.Pos w (G.R b) (G.R (G.R w)) := G.gpq (G.d rdw.v0) (G.d f1193) (G.d f1178) (G.d f688) (G.d f131)
  have f1196 : G.Pos w (G.R d) (G.R (G.R u)) := G.gpq (G.d f36) (G.d f1191) bduw.u2 (G.d f359) (G.d f131)
  have f1200 : G.Pos w (G.R d) (G.R (G.R w)) := G.gpq (G.d f36) (G.d f1193) (G.d f1178) (G.d f359) (G.d f131)
  have f1205 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f140
  have f1206 : G.Pos (G.R b) (G.R (G.R u)) a := G.gpq f309 (G.d f903) f1112 f901 f140
  have f1208 : G.Pos (G.R b) (G.R (G.R w)) a := G.gpq f555 (G.d f903) f1112 (G.c f1110) f140
  have f1209 : G.Pos (G.R b) (G.R e) a := G.gpq f220 (G.d f903) f1112 f185 f140
  have f1210 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f903 (G.d f355) (G.c f888) (G.d f140) (G.d f82)
  have f1211 : G.Pos (G.R (G.R b)) a (G.R (G.R u)) := G.gpp f903 (G.c f326) f1210 (G.d f901) (G.d f140)
  have f1212 : G.Pos (G.R (G.R b)) a (G.R (G.R v)) := G.gpp f903 (G.c f456) f1210 (G.d f902) (G.d f140)
  have f1213 : G.Pos (G.R (G.R b)) a (G.R (G.R w)) := G.gpp f903 (G.c f557) f1210 f1110 (G.d f140)
  have f1214 : G.Pos (G.R (G.R b)) a (G.R e) := G.gpp f903 (G.c f221) f1210 (G.d f185) (G.d f140)
  have f1215 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R u)) := G.gpp (G.c f823) (G.c f326) (G.c f352) (G.d f901) (G.d f140)
  have f1216 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R v)) := G.gpp (G.c f823) (G.c f456) (G.c f352) (G.d f902) (G.d f140)
  have f1217 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R w)) := G.gpp (G.c f823) (G.c f557) (G.c f352) f1110 (G.d f140)
  have f1218 : G.Pos (G.R (G.R b)) b (G.R (G.R u)) := G.gpp (G.c f824) (G.c f326) (G.d f1157) (G.d f901) (G.d f140)
  have f1220 : G.Pos (G.R (G.R b)) b (G.R (G.R w)) := G.gpp (G.c f824) (G.c f557) (G.d f1157) f1110 (G.d f140)
  have f1221 : G.Pos (G.R (G.R b)) u (G.R (G.R u)) := G.gpp (G.d f1054) (G.c f326) (G.c f332) (G.d f901) (G.d f140)
  have f1223 : G.Pos (G.R (G.R b)) u (G.R (G.R w)) := G.gpp (G.d f1054) (G.c f557) (G.c f332) f1110 (G.d f140)
  have f1225 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R v)) := G.gpp (G.c f825) (G.c f456) (G.c f305) (G.d f902) (G.d f140)
  have f1226 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R w)) := G.gpp (G.c f825) (G.c f557) (G.c f305) f1110 (G.d f140)
  have f1227 : G.Pos (G.R (G.R b)) v (G.R (G.R u)) := G.gpp (G.d f1026) (G.c f326) (G.c f463) (G.d f901) (G.d f140)
  have f1229 : G.Pos (G.R (G.R b)) w (G.R (G.R u)) := G.gpp (G.c f908) (G.c f326) (G.c f559) (G.d f901) (G.d f140)
  have f1232 : G.Pos (G.R (G.R b)) e (G.R (G.R u)) := G.gpp (G.c f830) (G.c f326) (G.c f237) (G.d f901) (G.d f140)
  have f1235 : G.Pos (G.R (G.R b)) v (G.R (G.R w)) := G.gpp (G.d f1026) (G.c f557) (G.c f463) f1110 (G.d f140)
  have f1243 : G.Pos (G.R (G.R b)) w (G.R (G.R w)) := G.gpp (G.c f908) (G.c f557) (G.c f559) f1110 (G.d f140)
  have f1245 : G.Pos (G.R (G.R b)) d (G.R (G.R w)) := G.gpp (G.c f828) (G.c f557) (G.c f256) f1110 (G.d f140)
  have f1246 : G.Pos (G.R (G.R b)) e (G.R (G.R w)) := G.gpp (G.c f830) (G.c f557) (G.c f237) f1110 (G.d f140)
  have f1249 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R d)) := G.gpp f326 f847 (G.c f140) f346 (G.c f309)
  have f1251 : G.Pos a (G.R u) (G.R (G.R w)) := G.gpq (G.d f106) (G.d f1208) (G.d f92) (G.c f149) (G.d f14)
  have f1254 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f162
  have f1255 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f1254 (G.d f162) (G.c f846) (G.c f163) f896
  have f1256 : G.Pos a (G.R a) (G.R (G.R w)) := G.gpq hab.t1 (G.d f1107) (G.d f92) (G.d f163) f1030
  have f1257 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpp (G.d f163) (G.c f1111) f946 (G.d f1254) (G.d f888)
  have f1258 : G.Pos a (G.R u) (G.R (G.R d)) := G.gpq (G.d f188) (G.d f1254) f1257 (G.c f893) (G.d f163)
  have f1259 : G.Pos a (G.R d) (G.R (G.R u)) := G.gpq (G.d f191) (G.d f992) f1014 (G.c f896) (G.d f163)
  have f1260 : G.Pos a (G.R e) (G.R (G.R u)) := G.gpq (G.d f192) (G.d f992) f1014 (G.c f897) (G.d f163)
  have f1262 : G.Pos a (G.R v) (G.R (G.R d)) := G.gpq (G.d f189) (G.d f1254) f1257 (G.c f894) (G.d f163)
  have f1263 : G.Pos a (G.R d) (G.R (G.R v)) := G.gpq (G.d f191) (G.d f1080) f1024 (G.c f896) (G.d f163)
  have f1267 : G.Pos a (G.R d) (G.R (G.R w)) := G.gpq (G.d f191) (G.d f1107) f1256 (G.c f896) (G.d f163)
  have f1268 : G.Pos a (G.R e) (G.R (G.R w)) := G.gpq (G.d f192) (G.d f1107) f1256 (G.c f897) (G.d f163)
  have f1269 : G.Pos a (G.R f) (G.R (G.R w)) := G.gpq (G.d f212) (G.d f1107) f1256 (G.c f898) (G.d f163)
  have f1271 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f191) (G.d f1254) f1257 (G.c f896) (G.d f163)
  have f1272 : G.Pos a (G.R e) (G.R (G.R d)) := G.gpq (G.d f192) (G.d f1254) f1257 (G.c f897) (G.d f163)
  have f1273 : G.Pos a (G.R f) (G.R (G.R d)) := G.gpq (G.d f212) (G.d f1254) f1257 (G.c f898) (G.d f163)
  have f1275 : G.Pos (G.R a) (G.R (G.R w)) d := G.gpq (G.d f1108) (G.d cd.d3) f120 (G.c f1256) f163
  have f1278 : G.Pos (G.R (G.R a)) (G.R (G.R d)) b := G.gpp f1254 (G.c f84) f1255 (G.d f1030) (G.c f163)
  have f1279 : G.Pos (G.R (G.R a)) (G.R (G.R d)) u := G.gpp f1254 (G.c f172) f1255 (G.d f947) (G.c f163)
  have f1287 : G.Pos (G.R (G.R a)) (G.R (G.R d)) f := G.gpp f1254 (G.c f178) f1255 (G.d f1029) (G.c f163)
  have f1289 : G.Pos a d (G.R (G.R w)) := G.gpq f59 f1251 (G.d f92) (G.d f164) (G.d f106)
  have f1290 : G.Pos a d (G.R (G.R d)) := G.gpp (G.d f164) (G.c f1111) f918 f1258 f915
  have f1291 : G.Pos (G.R u) (G.R (G.R d)) d := G.gpp (G.c f1258) (G.d f134) (G.c f289) (G.c f164) (G.c f188)
  have f1303 : G.Pos d (G.R b) (G.R (G.R d)) := G.gpp rdu.v1 (G.c f1290) (G.c f76) (G.d f1291) f164
  have f1306 : G.Pos d (G.R v) (G.R (G.R d)) := G.gpp bduv.v1 (G.c f1290) f165 (G.d f1291) f164
  have f1313 : G.Pos (G.R v) (G.R (G.R d)) b := G.gpp (G.c f1262) (G.d rdv.u1) (G.c f1306) (G.c f87) (G.c f165)
  have f1315 : G.Pos (G.R v) (G.R (G.R d)) u := G.gpp (G.c f1262) (G.c bduv.v0) (G.c f1306) (G.c f93) (G.c f165)
  have f1317 : G.Pos (G.R v) (G.R (G.R d)) w := G.gpp (G.c f1262) (G.d bdvw.u1) (G.c f1306) (G.d lvw.u1) (G.c f165)
  have f1329 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq f76 f1271 f1290 (G.d f1112) (G.d f167)
  have f1331 : G.Pos (G.R d) (G.R (G.R d)) b := G.gpp (G.c f1271) (G.c f34) f845 (G.d f1032) (G.c f167)
  have f1332 : G.Pos (G.R d) (G.R (G.R d)) u := G.gpp (G.c f1271) (G.c f39) f845 (G.d ldu.u1) (G.c f167)
  have f1333 : G.Pos (G.R d) (G.R (G.R f)) a := G.gpp f403 (G.c f167) f530 (G.c f1259) f366
  have f1338 : G.Pos (G.R d) (G.R (G.R e)) a := G.gpp f251 (G.c f167) f257 (G.c f1271) f845
  have f1344 : G.Pos (G.R e) (G.R (G.R f)) a := G.gpp f626 (G.c f168) (G.c f544) (G.c f1260) (G.c f387)
  have f1356 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f170
  have f1363 : G.Pos u (G.R b) (G.R (G.R d)) := G.gpq (G.d f79) (G.d f1279) ldu.v2 (G.d f578) (G.d f172)
  have f1368 : G.Pos f (G.R b) (G.R (G.R d)) := G.gpq (G.d f66) (G.d f1287) ldf.v2 (G.d f157) (G.d f178)
  have f1371 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f185
  have f1375 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f187
  have f1376 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R a) := G.gpp f1375 (G.d f187) (G.c f855) (G.c f163) f897
  have f1377 : G.Pos a (G.R a) (G.R (G.R f)) := G.gpq hab.t1 (G.d f1333) (G.d f89) (G.d f191) f1032
  have f1378 : G.Pos a (G.R b) (G.R (G.R f)) := G.gpq (G.d f63) (G.d f1333) f1377 (G.d f1112) (G.d f191)
  have f1379 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpp (G.d f191) (G.c f1356) f946 (G.d f1338) (G.c f1210)
  have f1380 : G.Pos a (G.R u) (G.R (G.R e)) := G.gpq (G.d f188) (G.d f1338) f1379 f950 (G.d f191)
  have f1383 : G.Pos a (G.R v) (G.R (G.R f)) := G.gpq (G.d f189) (G.d f1333) f1377 (G.d f928) (G.d f191)
  have f1386 : G.Pos a (G.R e) (G.R (G.R e)) := G.gpq (G.d f192) (G.d f1338) f1379 (G.c f1113) (G.d f191)
  have f1387 : G.Pos a (G.R f) (G.R (G.R e)) := G.gpq (G.d f212) (G.d f1338) f1379 (G.d f989) (G.d f191)
  have f1388 : G.Pos a (G.R f) (G.R (G.R f)) := G.gpq (G.d f212) (G.d f1333) f1377 (G.d f989) (G.d f191)
  have f1389 : G.Pos (G.R a) (G.R (G.R e)) d := G.gpq (G.d f353) (G.d cd.d3) (G.c f137) (G.c f1379) f191
  have f1390 : G.Pos (G.R a) (G.R (G.R f)) d := G.gpq (G.d f571) (G.d cd.d3) (G.c f137) (G.c f1377) f191
  have f1392 : G.Pos (G.R a) (G.R (G.R f)) e := G.gpq (G.d f571) (G.d ce.d3) (G.c lde.v1) (G.c f1377) f191
  have f1393 : G.Pos (G.R d) (G.R (G.R e)) b := G.gpp f1338 (G.c f291) f353 (G.d f1032) (G.c f191)
  have f1397 : G.Pos a (G.R b) (G.R (G.R e)) := G.gpq (G.d f63) f1386 f1379 (G.d f1209) (G.d f192)
  have f1399 : G.Pos (G.R e) (G.R (G.R e)) u := G.gpp (G.c f1386) (G.d leu.v1) (G.c f435) (G.d leu.u1) (G.c f192)
  have f1408 : G.Pos (G.R u) (G.R (G.R e)) e := G.gpp (G.c f1380) (G.c f173) f347 (G.c f193) (G.c f188)
  have f1416 : G.Pos (G.R u) (G.R (G.R e)) f := G.gpp (G.c f1380) (G.d beuf.u1) f1408 (G.d luf.u1) (G.c f193)
  have f1447 : G.Pos (G.R (G.R b)) a (G.R (G.R f)) := G.rotP rfl (G.cube a).symm rfl f197
  have f1448 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R b)) := G.gpm (G.d f883) (G.d f724) f408 (G.c f205) (G.d f197)
  have f1449 : G.Pos (G.R f) (G.R (G.R v)) (G.R (G.R b)) := G.gpm (G.d f883) (G.d f750) f492 (G.c f205) (G.d f197)
  have f1450 : G.Pos (G.R (G.R a)) (G.R (G.R e)) f := G.gpp f1375 (G.d f198) (G.c f350) (G.d f1029) f893
  have f1454 : G.Pos f (G.R b) (G.R (G.R e)) := G.gpq f201 (G.d f1450) (G.d f1416) (G.d f157) f198
  have f1459 : G.Pos (G.R (G.R b)) (G.R (G.R f)) b := G.rotP rfl rfl (G.cube b).symm f205
  have f1460 : G.Pos (G.R (G.R b)) (G.R (G.R w)) (G.R (G.R u)) := G.gpq f1110 (G.d f1448) (G.d f901) (G.c f774) (G.d f205)
  have f1461 : G.Pos (G.R (G.R b)) (G.R (G.R w)) (G.R (G.R v)) := G.gpq f1110 (G.d f1449) (G.d f902) (G.c f774) (G.d f205)
  have f1463 : G.Pos (G.R b) (G.R (G.R e)) u := G.gpp (G.c f1397) (G.c f208) (G.c f1454) (G.d f73) (G.d f78)
  have f1464 : G.Pos (G.R b) (G.R (G.R f)) u := G.gpp (G.c f1378) (G.c f208) (G.c f1067) (G.d f73) (G.d f78)
  have f1465 : G.Pos (G.R b) (G.R (G.R d)) b := G.gpp (G.c f1363) (G.d cf.d2) (G.c f1368) (G.c f886) (G.c f208)
  have f1466 : G.Pos (G.R b) (G.R (G.R e)) b := G.gpp f1463 (G.d cf.d2) (G.c f1454) (G.c f886) (G.c f208)
  have f1468 : G.Pos (G.R b) (G.R (G.R f)) v := G.gpp f1464 (G.c f209) (G.c f1067) (G.d f308) (G.c f208)
  have f1470 : G.Pos u (G.R (G.R w)) a := G.gpm (G.c f73) (G.d f1068) f1172 (G.d luf.u0) (G.d f208)
  have f1471 : G.Pos u (G.R (G.R f)) a := G.gpm (G.c f73) (G.d f1069) (G.d f1464) (G.d luf.u0) (G.d f208)
  have f1472 : G.Pos u f (G.R (G.R u)) := G.gpp (G.d f208) (G.c f1221) f969 f1171 f1054
  have f1473 : G.Pos u v (G.R (G.R u)) := G.gpq buvf.u0 f1171 f1472 f308 (G.d f208)
  have f1475 : G.Pos u v (G.R (G.R f)) := G.gpq buvf.u0 (G.d f1464) (G.d f1069) f308 (G.d f208)
  have f1477 : G.Pos v (G.R (G.R w)) a := G.gpm (G.c f74) f1045 f1185 (G.d lvf.u0) (G.d f209)
  have f1478 : G.Pos v (G.R (G.R f)) a := G.gpm (G.c f74) f1050 (G.d f1468) (G.d lvf.u0) (G.d f209)
  have f1479 : G.Pos (G.R (G.R a)) (G.R (G.R f)) a := G.rotP rfl rfl (G.cube a).symm f211
  have f1480 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R a) := G.gpp f1479 (G.d f211) (G.c f537) (G.c f163) f898
  have f1481 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl f213
  have f1482 : G.Pos (G.R (G.R e)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f214
  have f1487 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f220
  have f1488 : G.Pos (G.R (G.R d)) b (G.R (G.R e)) := G.rotP rfl (G.cube b).symm rfl f221
  have f1496 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R b)) := G.gpq (G.c f1466) (G.d f233) (G.c f1371) (G.d f228) (G.c f1393)
  have f1497 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R b) := G.gpp (G.d f1488) (G.d f228) (G.c f251) (G.c f1466) (G.c f1393)
  have f1499 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R a)) := G.gpq f1356 (G.d f355) (G.c f888) (G.c f233) f1210
  have f1500 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R a) := G.gpp f1371 (G.c f352) (G.c f233) (G.c f994) (G.d f1157)
  have f1502 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R u)) := G.gpp f1500 (G.c f326) (G.c f233) f1215 (G.c f352)
  have f1504 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R v)) := G.gpp f1500 (G.c f456) (G.c f233) f1216 (G.c f352)
  have f1506 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R w)) := G.gpp f1500 (G.c f557) (G.c f233) f1217 (G.c f352)
  have f1507 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R a) := G.gpp f1487 (G.c f352) (G.c f1249) f1500 (G.c f233)
  have f1509 : G.Pos (G.R (G.R b)) (G.R (G.R e)) d := G.gpp f1371 (G.c f256) (G.c f233) (G.d f923) (G.d f1157)
  have f1513 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R b) := G.gpp f1487 (G.d f140) (G.c f1249) (G.d f1496) (G.c f233)
  have f1515 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R u)) := G.gpp f1487 (G.c f326) (G.c f1249) f1502 (G.c f233)
  have f1517 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R v)) := G.gpp f1487 (G.c f456) (G.c f1249) f1504 (G.c f233)
  have f1519 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R w)) := G.gpp f1487 (G.c f557) (G.c f1249) f1506 (G.c f233)
  have f1520 : G.Pos (G.R (G.R b)) (G.R (G.R d)) d := G.gpp f1487 (G.c f256) (G.c f1249) f1509 (G.c f233)
  have f1524 : G.Pos (G.R (G.R e)) a b := G.gpn (G.c f1371) (G.c f1338) (G.c f1393) (G.d f1356) (G.d f233)
  have f1526 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R u)) := G.gpp (G.c f353) (G.c f1502) (G.c f1500) (G.d f262) (G.d f233)
  have f1528 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R w)) := G.gpp (G.c f353) (G.c f1506) (G.c f1500) (G.d f283) (G.d f233)
  have f1529 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R a) := G.gpn (G.c f1500) (G.c f251) (G.c f353) (G.d f1487) (G.d f233)
  have f1530 : G.Pos (G.R (G.R e)) b (G.R (G.R u)) := G.gpp (G.c f1393) (G.c f1502) (G.c f1371) (G.d f262) (G.d f233)
  have f1532 : G.Pos (G.R (G.R e)) b (G.R (G.R w)) := G.gpp (G.c f1393) (G.c f1506) (G.c f1371) (G.d f283) (G.d f233)
  have f1533 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R u)) := G.gpp (G.d f228) (G.c f1502) f1496 (G.d f262) (G.d f233)
  have f1534 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R v)) := G.gpp (G.d f228) (G.c f1504) f1496 (G.d f269) (G.d f233)
  have f1535 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R w)) := G.gpp (G.d f228) (G.c f1506) f1496 (G.d f283) (G.d f233)
  have f1542 : G.Pos (G.R (G.R e)) d (G.R (G.R u)) := G.gpp (G.c f257) (G.c f1502) (G.c f1509) (G.d f262) (G.d f233)
  have f1569 : G.Pos (G.R (G.R b)) (G.R (G.R f)) e := G.gpp f1459 (G.c f237) (G.c f516) (G.d f924) (G.d f1157)
  have f1576 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R w)) := G.gpp f1569 (G.c f557) (G.c f516) f1246 (G.c f237)
  have f1577 : G.Pos (G.R (G.R b)) (G.R (G.R f)) d := G.gpp f1569 (G.c f256) (G.c f516) (G.c f1125) (G.c f237)
  have f1579 : G.Pos e (G.R (G.R u)) (G.R (G.R f)) := G.gpq (G.d f265) (G.d f1569) (G.d f279) (G.c f1232) (G.d f237)
  have f1583 : G.Pos e (G.R (G.R w)) (G.R (G.R f)) := G.gpq (G.d f286) (G.d f1569) (G.d f279) (G.c f1246) (G.d f237)
  have f1584 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.d f1499) (G.c f899) (G.c f82) f1481 (G.c f238)
  have f1588 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R d)) := G.gpq f561 (G.d f1497) f899 (G.c f1535) f238
  have f1605 : G.Pos (G.R (G.R d)) a b := G.gpn f1488 (G.d f1271) (G.c f1331) (G.d f1482) (G.d f251)
  have f1606 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R a) := G.gpp f1577 (G.c f352) (G.c f516) (G.c f1114) (G.c f256)
  have f1612 : G.Pos d (G.R (G.R w)) (G.R (G.R f)) := G.gpq (G.d f573) (G.d f1577) (G.d f530) (G.c f1245) (G.d f256)
  have f1613 : G.Pos (G.R (G.R u)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f259
  have f1618 : G.Pos (G.R (G.R u)) (G.R (G.R d)) (G.R a) := G.gpp f1613 (G.c f478) (G.c f346) (G.d f1526) (G.c f262)
  have f1619 : G.Pos (G.R (G.R u)) (G.R (G.R d)) b := G.gpp f1613 (G.d f1159) (G.c f346) (G.d f1530) (G.c f262)
  have f1620 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R e)) := G.gpn (G.c f262) (G.c f707) (G.d f1533) (G.d f384) (G.d f309)
  have f1621 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R e)) := G.gpn (G.c f262) (G.c f739) (G.d f1533) (G.d f424) (G.d f309)
  have f1622 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R e)) := G.gpn (G.c f262) (G.c f725) (G.d f1533) (G.d f403) (G.d f309)
  have f1624 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R d)) := G.gpn (G.c f346) f1620 f1613 (G.d f384) (G.c f262)
  have f1626 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R d)) := G.gpn (G.c f346) f1621 f1613 (G.d f424) (G.c f262)
  have f1629 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R d)) := G.gpn (G.c f346) f1622 f1613 (G.d f403) (G.c f262)
  have f1630 : G.Pos (G.R (G.R e)) (G.R (G.R u)) a := G.gpn (G.c f1338) (G.d f1613) f1482 (G.d f262) (G.c f251)
  have f1631 : G.Pos (G.R (G.R e)) (G.R (G.R f)) a := G.gpm f1630 (G.d f276) (G.d f1622) (G.c f1338) (G.d f262)
  have f1632 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R u)) := G.gpm (G.d f262) (G.c f1481) (G.d f361) (G.d f1613) (G.c f251)
  have f1633 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R f)) := G.gpq (G.d f361) (G.d f1622) (G.d f276) f1632 (G.d f262)
  have f1635 : G.Pos (G.R (G.R e)) (G.R (G.R w)) (G.R (G.R d)) := G.gpm (G.d f1613) (G.d f283) (G.d f1621) (G.c f251) (G.d f262)
  have f1636 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R d)) := G.gpm (G.d f1613) (G.d f276) (G.d f1622) (G.c f251) (G.d f262)
  have f1637 : G.Pos (G.R (G.R u)) (G.R (G.R f)) a := G.gpn (G.d f1259) (G.c f1579) (G.d f961) (G.d f403) (G.c f265)
  have f1638 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R (G.R f)) := G.gpm (G.d f403) (G.c f1150) (G.d f479) (G.c f1579) (G.c f265)
  have f1639 : G.Pos (G.R (G.R u)) (G.R (G.R f)) b := G.gpn (G.d f1159) (G.c f1579) (G.d reu.u2) (G.d f403) (G.c f265)
  have f1640 : G.Pos (G.R (G.R u)) (G.R (G.R v)) e := G.gpn (G.c f265) (G.c f707) (G.d reu.v2) (G.d f384) (G.d f309)
  have f1641 : G.Pos (G.R (G.R u)) (G.R (G.R w)) e := G.gpn (G.c f265) (G.c f739) (G.d reu.v2) (G.d f424) (G.d f309)
  have f1643 : G.Pos (G.R (G.R u)) (G.R (G.R w)) u := G.gpn (G.d f1173) f1641 (G.d f1004) (G.d f424) (G.c f265)
  have f1646 : G.Pos (G.R (G.R u)) (G.R (G.R w)) v := G.gpn (G.d f1186) f1641 (G.d beuv.u2) (G.d f424) (G.c f265)
  have f1647 : G.Pos (G.R (G.R u)) (G.R (G.R f)) v := G.gpn (G.d f1186) (G.c f1579) (G.d beuv.u2) (G.d f403) (G.c f265)
  have f1651 : G.Pos (G.R (G.R u)) (G.R (G.R f)) w := G.gpn (G.d f1196) (G.c f1579) (G.d beuw.u2) (G.d f403) (G.c f265)
  have f1658 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R (G.R e)) := G.gpn (G.c f269) (G.c f762) (G.d f1534) (G.d f499) (G.d f444)
  have f1665 : G.Pos (G.R (G.R e)) (G.R (G.R v)) a := G.gpm f1630 (G.d f269) (G.d f1620) (G.c f1338) (G.d f262)
  have f1666 : G.Pos (G.R (G.R e)) (G.R (G.R w)) a := G.gpm f1665 (G.d f283) (G.d f1658) (G.c f1338) (G.d f269)
  have f1669 : G.Pos (G.R (G.R v)) a (G.R (G.R u)) := G.gpp (G.d f964) (G.c f384) (G.d f1263) (G.c f1640) (G.c f272)
  have f1671 : G.Pos (G.R (G.R v)) (G.R (G.R u)) (G.R (G.R a)) := G.gpq (G.c f1640) (G.d f529) f1130 (G.c f384) (G.c f272)
  have f1673 : G.Pos (G.R (G.R v)) b (G.R (G.R u)) := G.gpp (G.d rev.u2) (G.c f384) f1129 (G.c f1640) (G.c f272)
  have f1683 : G.Pos (G.R (G.R f)) (G.R (G.R d)) e := G.rotP rfl rfl (G.cube e).symm f275
  have f1686 : G.Pos (G.R (G.R f)) (G.R a) (G.R (G.R w)) := G.gpq (G.c f1392) (G.d f541) (G.d f1583) (G.c f571) (G.c f279)
  have f1687 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R a) := G.gpp f1683 (G.c f571) (G.c f527) (G.c f1392) (G.c f279)
  have f1689 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R b) := G.gpp f1683 (G.d f514) (G.c f527) (G.d ref.v2) (G.c f279)
  have f1692 : G.Pos (G.R (G.R f)) (G.R (G.R u)) (G.R (G.R w)) := G.gpq (G.d f1579) (G.d f541) (G.d f1583) (G.c f403) (G.c f279)
  have f1702 : G.Pos (G.R (G.R w)) a (G.R (G.R u)) := G.gpp (G.c f1666) (G.c f424) (G.d f1267) (G.c f1621) (G.c f283)
  have f1704 : G.Pos (G.R (G.R w)) (G.R (G.R d)) (G.R a) := G.gpp (G.c f1635) (G.d f1135) (G.c f566) (G.d f1528) (G.c f283)
  have f1707 : G.Pos (G.R (G.R w)) (G.R (G.R d)) b := G.gpp (G.c f1635) f1137 (G.c f566) (G.d f1532) (G.c f283)
  have f1709 : G.Pos (G.R (G.R w)) b (G.R (G.R u)) := G.gpp (G.d rew.u2) (G.c f424) f1137 (G.c f1641) (G.c f286)
  have f1711 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl f287
  have f1712 : G.Pos (G.R (G.R u)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f288
  have f1715 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R (G.R d)) := G.gpp (G.c f1638) (G.c f290) (G.c f729) f1711 (G.c f603)
  have f1719 : G.Pos b (G.R (G.R u)) a := G.gpq (G.d f506) (G.d f1605) (G.c hab.t1) (G.d f1619) (G.d f299)
  have f1723 : G.Pos (G.R (G.R b)) (G.R (G.R d)) u := G.rotP rfl rfl (G.cube u).symm f309
  have f1724 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R a) := G.gpn (G.c f478) (G.c f707) (G.c f333) (G.d f384) (G.d f309)
  have f1725 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R a) := G.gpn (G.c f478) (G.c f739) (G.c f333) (G.d f424) (G.d f309)
  have f1726 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R a) := G.gpn (G.c f478) (G.c f725) (G.c f333) (G.d f403) (G.d f309)
  have f1733 : G.Pos (G.R (G.R d)) b u := G.rotP rfl (G.cube b).symm (G.cube u).symm f326
  have f1737 : G.Pos (G.R (G.R b)) (G.R (G.R d)) v := G.gpp f1723 (G.c f463) (G.c f1249) (G.d f970) (G.c f332)
  have f1738 : G.Pos (G.R (G.R b)) (G.R (G.R d)) w := G.gpp f1723 (G.c f559) (G.c f1249) (G.d f1099) (G.c f332)
  have f1739 : G.Pos u b (G.R (G.R u)) := G.gpp (G.d f1097) (G.c f1221) (G.d cu.c3) f1173 (G.d f332)
  have f1740 : G.Pos u w (G.R (G.R u)) := G.gpp f1100 (G.c f1221) f1099 f1173 (G.d f332)
  have f1743 : G.Pos u w (G.R (G.R w)) := G.gpp f1100 (G.c f1223) f1099 (G.d f427) (G.d f332)
  have f1744 : G.Pos u (G.R (G.R w)) (G.R (G.R d)) := G.gpq (G.d f427) (G.d f1723) (G.d f1332) (G.c f1223) (G.d f332)
  have f1745 : G.Pos (G.R (G.R a)) (G.R (G.R f)) b := G.gpp (G.c f1638) (G.c f85) (G.c f520) f1146 (G.c f334)
  have f1746 : G.Pos (G.R (G.R a)) (G.R (G.R f)) u := G.gpp (G.c f1638) (G.c f578) (G.c f520) f1164 (G.c f334)
  have f1751 : G.Pos (G.R (G.R d)) (G.R (G.R w)) a := G.gpm (G.d f1712) (G.d f566) (G.d f1626) (G.d f1271) (G.d f346)
  have f1752 : G.Pos (G.R (G.R d)) (G.R (G.R f)) a := G.gpm (G.d f1712) (G.d f527) (G.d f1629) (G.d f1271) (G.d f346)
  have f1757 : G.Pos v b (G.R (G.R u)) := G.gpp (G.d ruv.v0) (G.c f1227) (G.d cv.c3) (G.d f383) f1018
  have f1759 : G.Pos (G.R (G.R d)) v u := G.rotP rfl (G.cube v).symm (G.cube u).symm f384
  have f1763 : G.Pos (G.R (G.R f)) (G.R (G.R d)) u := G.rotP rfl rfl (G.cube u).symm f394
  have f1764 : G.Pos w b (G.R (G.R u)) := G.gpp (G.d ruw.v0) (G.c f1229) (G.d cw.c3) (G.d f396) (G.d f1034)
  have f1767 : G.Pos (G.R (G.R f)) (G.R (G.R d)) b := G.gpp f1763 f1141 (G.c f527) (G.d ruf.u2) (G.c f406)
  have f1768 : G.Pos (G.R (G.R f)) (G.R (G.R d)) v := G.gpp f1763 (G.c f490) (G.c f527) (G.d f1475) (G.c f406)
  have f1772 : G.Pos (G.R (G.R d)) w u := G.rotP rfl (G.cube w).symm (G.cube u).symm f424
  have f1773 : G.Pos (G.R (G.R w)) a w := G.gpp (G.c f1470) (G.d f1200) (G.d f1267) (G.d f1743) (G.c f427)
  have f1779 : G.Pos (G.R (G.R d)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f456
  have f1789 : G.Pos (G.R (G.R d)) w v := G.rotP rfl (G.cube w).symm (G.cube v).symm f499
  have f1790 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f512
  have f1793 : G.Pos (G.R (G.R f)) b (G.R (G.R w)) := G.gpp f1141 (G.c f1576) (G.c f1459) (G.d f541) (G.d f516)
  have f1799 : G.Pos (G.R (G.R w)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f538
  have f1800 : G.Pos (G.R (G.R w)) a (G.R (G.R f)) := G.gpp (G.c f1751) (G.c f541) (G.d f1267) f1799 (G.c f566)
  have f1802 : G.Pos (G.R (G.R d)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f557
  have f1804 : G.Pos w b (G.R (G.R w)) := G.gpp (G.d f1161) (G.c f1243) (G.d cw.c3) f1200 (G.d f559)
  have f1806 : G.Pos (G.R (G.R b)) (G.R (G.R e)) u := G.rotP rfl rfl (G.cube u).symm f579
  have f1807 : G.Pos (G.R (G.R e)) b u := G.rotP rfl (G.cube b).symm (G.cube u).symm f585
  have f1812 : G.Pos u (G.R (G.R w)) (G.R (G.R e)) := G.gpq (G.d f638) (G.d f1806) (G.d f1399) (G.c f1223) (G.d f591)
  have f1818 : G.Pos (G.R (G.R f)) (G.R (G.R e)) u := G.rotP rfl rfl (G.cube u).symm f625
  have f1821 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R a) := G.gpp f1818 (G.c f677) (G.c f676) f1140 (G.c f628)
  have f1822 : G.Pos (G.R (G.R f)) (G.R (G.R e)) b := G.gpp f1818 f1142 (G.c f676) (G.d ruf.u2) (G.c f628)
  have f1839 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f667
  have f1840 : G.Pos (G.R (G.R w)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f679
  have f1843 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R v)) := G.rotP rfl rfl rfl f716
  have f1844 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R v)) := G.gpp (G.c f1692) (G.c f718) (G.c f792) f1843 (G.c f731)
  have f1845 : G.Pos (G.R (G.R b)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f724
  have f1846 : G.Pos (G.R (G.R w)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f735
  have f1847 : G.Pos (G.R (G.R b)) v (G.R (G.R f)) := G.rotP rfl (G.cube v).symm rfl f750
  have f1848 : G.Pos (G.R (G.R w)) v (G.R (G.R f)) := G.rotP rfl (G.cube v).symm rfl f757
  have f1849 : G.Pos (G.R (G.R b)) (G.R (G.R f)) w := G.rotP rfl rfl (G.cube w).symm f772
  have f1850 : G.Pos (G.R (G.R f)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f774
  have f1852 : G.Pos (G.R (G.R y)) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl f797
  have f1853 : G.Pos (G.R (G.R y)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f798
  have f1854 : G.Pos (G.R (G.R y)) y (G.R a) := G.rotP rfl (G.cube y).symm rfl f799
  have f1855 : G.Pos (G.R (G.R y)) y (G.R (G.R b)) := G.rotP rfl (G.cube y).symm rfl f800
  have f1856 : G.Pos (G.R (G.R y)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f801
  have f1857 : G.Pos (G.R (G.R y)) y (G.R b) := G.rotP rfl (G.cube y).symm rfl f802
  have f1858 : G.Pos (G.R (G.R y)) y (G.R (G.R u)) := G.rotP rfl (G.cube y).symm rfl f803
  have f1859 : G.Pos (G.R (G.R y)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f804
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
        have f9830 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1257 (G.c f1878) (G.d f163) h (G.d f1254)
        have f9832 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f946 (G.c f1111) f9830 f1257
        have f9838 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm h f1256 (G.d f1751) f9830 f1257
        have f9841 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm h f1379 (G.c f1482) f9830 f1257
        have f9843 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm h f1377 (G.d f1752) f9830 f1257
        have f9923 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f9832) f1855 (G.c f9830) f1853
        have f9926 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R w)) := G.gpq f1854 (G.d f9838) f1864 (G.c f9830) f1853
        have f9927 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R e)) := G.gpq f1854 (G.d f9841) f1870 (G.c f9830) f1853
        have f9940 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f9832) f1507 (G.d f9923) f1111 (G.d f946)
        have f9942 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f9832) f1500 (G.d f9923) f1356 (G.d f946)
        have f9944 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f9832) f1606 (G.d f9923) f1447 (G.d f946)
        have f9945 : G.Pos (G.R (G.R y)) (G.R (G.R a)) (G.R (G.R b)) := G.gpq f1852 (G.d f9832) f1855 (G.d f1878) f1853
        have f10039 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f9838) f1704 (G.d f9926) (G.c f1751) (G.d f1256)
        have f10041 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f9838) (G.d f1528) (G.d f9926) (G.c f1666) (G.d f1256)
        have f10043 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f9838) (G.d f1686) (G.d f9926) f1800 (G.d f1256)
        have f10060 : G.Pos (G.R (G.R e)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f9841) f1529 (G.d f9927) f1482 (G.d f1379)
        have f10061 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f9927) f1631 (G.c f9841) (G.c f1821) (G.d f1379)
        have f10071 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d h) (G.d f10061) (G.d f9843) (G.c f10060) (G.d f9841)
        have f10296 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.d f9923) (G.c f1096) (G.d f9945) f1217 (G.c f879)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), h, (G.d f1631), (G.d f1666), (G.c f1356), f9841, (G.c f1800), (G.c f1447), f9843, (G.c f1213), f9838, f9832, (G.d f1636), (G.d f1635), (G.c f1487), (G.d f10060), (G.c f1799), (G.c f1790), (G.c f10071), (G.c f1519), (G.d f10039), (G.d f9940), (G.c f1840), (G.c f1839), f10061, (G.c f1506), (G.d f10041), (G.d f9942), (G.c f1576), (G.d f10043), (G.d f9944), (G.d f10296)⟩
      · exact h
    have f1880 : G.Pos (G.R a) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g1879
    have f1881 : G.Pos (G.R (G.R a)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f1880
    have g1882 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := by
      rcases G.gp ma (G.memR (G.memR me)) (G.memR (G.memR my)) (Dis.n02 disae) (Dis.n02 disay) (Dis.n22 disey) with h | h
      · exfalso
        have f9261 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1379 (G.c f1878) (G.d f163) h (G.d f1375)
        have f9262 : G.Pos a (G.R (G.R y)) b := G.gpn (G.c f1524) f9261 hab.t1 h f1379
        have f9263 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f946 (G.c f1356) f9261 f1379
        have f9264 : G.Pos a (G.R (G.R y)) u := G.gpn leu.u2 f9261 cu.c2 h f1379
        have f9266 : G.Pos a (G.R (G.R y)) v := G.gpn lev.u2 f9261 cv.c2 h f1379
        have f9268 : G.Pos a (G.R (G.R y)) w := G.gpn lew.u2 f9261 cw.c2 h f1379
        have f9285 : G.Pos (G.R (G.R y)) b (G.R (G.R e)) := G.gpq f1856 (G.d h) f1870 (G.c f9262) f1853
        have f9355 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f9263) f1855 (G.c f9261) f1853
        have f9360 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1488) (G.d f9262) (G.c f9285) (G.d f1605) (G.d f1524)
        have f9368 : G.Pos (G.R (G.R b)) (G.R (G.R y)) u := G.gpp (G.c f9263) (G.d f952) (G.d f9355) (G.d f914) (G.d f946)
        have f9369 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.gpp (G.c f9263) (G.c f995) (G.d f9355) (G.d f916) (G.d f946)
        have f9370 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.gpp (G.c f9263) (G.c f996) (G.d f9355) (G.d f917) (G.d f946)
        have f9393 : G.Pos u (G.R (G.R y)) b := G.gpm (G.d cu.c1) (G.d f9368) (G.d f9264) (G.d cu.c3) (G.c f914)
        have f9394 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f9264) ruv.u0 (G.d luv.u0) f9393 (G.d cu.c1)
        have f9395 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f9264) ruw.u0 (G.d luw.u0) f9393 (G.d cu.c1)
        have f9396 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldu.u2) f9393 (G.d f1733) (G.d f9264) (G.d cu.c1)
        have f9411 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpp (G.c f9394) (G.c g1879) (G.c f9266) (G.d f9396) (G.c f9264)
        have f9413 : G.Pos (G.R (G.R y)) w (G.R (G.R d)) := G.gpp (G.c f9395) (G.c g1879) (G.c f9268) (G.d f9396) (G.c f9264)
        have f9431 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d cv.c1) (G.d f9369) (G.d f9266) (G.d cv.c3) (G.c f916)
        have f9432 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f9266) rvw.u0 (G.d lvw.u0) f9431 (G.d cv.c1)
        have f9460 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d cw.c1) (G.d f9370) (G.d f9268) (G.d cw.c3) (G.c f917)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨f9262, f9268, f9266, f9264, g1879, cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f9460), (G.c f9431), (G.c f9393), (G.d f9360), (G.c f9432), (G.c f9395), f9413, (G.c f9394), f9411, (G.d f9396), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩
      · exact h
    have g1885 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := by
      rcases G.gp ma (G.memR (G.memR mf)) (G.memR (G.memR my)) (Dis.n02 disaf) (Dis.n02 disay) (Dis.n22 disfy) with h | h
      · exfalso
        have f8803 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1377 (G.c f1878) (G.d f163) h (G.d f1479)
        have f8804 : G.Pos a (G.R (G.R y)) b := G.gpn (G.d f89) f8803 hab.t1 h f1377
        have f8805 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f946 (G.c f1447) f8803 f1377
        have f8806 : G.Pos a (G.R (G.R y)) u := G.gpn (G.d f1471) f8803 cu.c2 h f1377
        have f8807 : G.Pos a (G.R (G.R y)) v := G.gpn (G.d f1478) f8803 cv.c2 h f1377
        have f8808 : G.Pos a (G.R (G.R y)) w := G.gpn lfw.u2 f8803 cw.c2 h f1377
        have f8824 : G.Pos (G.R (G.R y)) b (G.R (G.R f)) := G.gpq f1856 (G.d h) f1873 (G.c f8804) f1853
        have f8892 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f8805) f1855 (G.c f8803) f1853
        have f8894 : G.Pos b u (G.R (G.R y)) := G.gpq (G.c ruf.u2) (G.d f8804) (G.c f8824) (G.c cu.c1) f89
        have f8896 : G.Pos b v (G.R (G.R y)) := G.gpq (G.c rvf.u2) (G.d f8804) (G.c f8824) (G.c cv.c1) f89
        have f8898 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1767) (G.d f8804) (G.c f8824) (G.d f1605) f89
        have f8907 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.gpp (G.c f8805) (G.c f996) (G.d f8892) (G.d f917) (G.d f946)
        have f8923 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f8806) ruv.u0 (G.d luv.u0) (G.c f8894) (G.d cu.c1)
        have f8924 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f8806) ruw.u0 (G.d luw.u0) (G.c f8894) (G.d cu.c1)
        have f8925 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldu.u2) (G.c f8894) (G.d f1733) (G.d f8806) (G.d cu.c1)
        have f8937 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpp (G.c f8923) (G.c g1879) (G.c f8807) (G.d f8925) (G.c f8806)
        have f8939 : G.Pos (G.R (G.R y)) w (G.R (G.R d)) := G.gpp (G.c f8924) (G.c g1879) (G.c f8808) (G.d f8925) (G.c f8806)
        have f8945 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f8807) rvw.u0 (G.d lvw.u0) (G.c f8896) (G.d cv.c1)
        have f8955 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d cw.c1) (G.d f8907) (G.d f8808) (G.d cw.c3) (G.c f917)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨f8804, f8808, f8807, f8806, g1879, cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f8955), (G.d f8896), (G.d f8894), (G.d f8898), (G.c f8945), (G.c f8924), f8939, (G.c f8923), f8937, (G.d f8925), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩
      · exact h
    have f1886 : G.Pos (G.R a) y f := G.rotP rfl (G.cube y).symm (G.cube f).symm g1885
    have f1887 : G.Pos a (G.R (G.R y)) (G.R (G.R u)) := G.gpp (G.c f1878) (G.d f1637) g1885 (G.d f992) (G.d f1479)
    have f1889 : G.Pos (G.R (G.R a)) (G.R y) (G.R f) := G.rotP rfl rfl rfl f1886
    have f1890 : G.Pos (G.R a) y u := G.gpp (G.c h1876) (G.c luf.v0) f1886 (G.d cu.c2) (G.d cf.d3)
    have f1892 : G.Pos (G.R (G.R a)) (G.R y) (G.R u) := G.gpp (G.c f1877) (G.d f318) f1889 (G.d f97) (G.d f211)
    have f1893 : G.Pos (G.R (G.R a)) (G.R y) (G.R v) := G.gpp (G.c f1877) (G.d f446) f1889 (G.d f111) (G.d f211)
    have g1894 : G.Pos b (G.R (G.R y)) (G.R (G.R u)) := by
      rcases G.gp mb (G.memR (G.memR mu)) (G.memR (G.memR my)) (Dis.n02 disbu) (Dis.n02 disby) (Dis.n22 disuy) with h | h
      · exfalso
        have f8380 : G.Pos (G.R b) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm h
        have f8381 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R a) := G.gpq (G.d f1887) (G.c f506) (G.d f1014) (G.c h) (G.c f1719)
        have f8384 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R y)) := G.gpp (G.d f1211) (G.c h) (G.d f1218) (G.d f1887) (G.c f1719)
        have f8396 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp f1637 (G.c h) f1639 (G.d f1887) (G.c f1719)
        have f8397 : G.Pos (G.R (G.R y)) b a := G.gpq f1856 (G.c f1887) f1853 (G.d h) f1858
        have f8398 : G.Pos (G.R (G.R y)) b (G.R (G.R b)) := G.gpq f1856 (G.d f8384) f1855 (G.d h) f1858
        have f8401 : G.Pos (G.R (G.R y)) b (G.R (G.R f)) := G.gpq f1856 (G.d f8396) f1873 (G.d h) f1858
        have f8403 : G.Pos u y a := G.gpq (G.d f1890) (G.c f73) (G.c cu.c2) (G.c f8380) (G.d f79)
        have f8405 : G.Pos u b y := G.gpn f8403 (G.d f886) (G.c f8380) (G.d cu.c1) (G.c f73)
        have f8408 : G.Pos u v y := G.gpn f8403 f308 (G.c f8380) (G.d luv.u0) (G.c f73)
        have f8410 : G.Pos u w y := G.gpn f8403 (G.d f771) (G.c f8380) (G.d luw.u0) (G.c f73)
        have f8413 : G.Pos u y (G.R (G.R d)) := G.gpp (G.c f8380) (G.c ldu.u2) f8403 f1363 (G.c f73)
        have f8424 : G.Pos (G.R (G.R y)) (G.R a) a := G.gpq f1854 (G.c f1887) f1853 (G.c f8381) f1858
        have f8511 : G.Pos (G.R (G.R f)) (G.R (G.R y)) w := G.gpp (G.d f8401) (G.c f1651) (G.c f8396) f1850 (G.c f1639)
        have f8515 : G.Pos a (G.R (G.R y)) u := G.gpp (G.d f8397) cu.c2 (G.d f8424) cu.c1 hab.t1
        have f8516 : G.Pos a (G.R (G.R y)) v := G.gpp (G.d f8397) cv.c2 (G.d f8424) cv.c1 hab.t1
        have f8517 : G.Pos a (G.R (G.R y)) w := G.gpp (G.d f8397) cw.c2 (G.d f8424) cw.c1 hab.t1
        have f8518 : G.Pos a b y := G.gpq (G.d f8397) h1876 (G.d f1853) hab.t1 (G.d f8424)
        have f8520 : G.Pos b u (G.R (G.R y)) := G.gpq cu.c3 (G.c f8397) (G.c f8398) (G.c cu.c1) (G.d f900)
        have f8521 : G.Pos b v (G.R (G.R y)) := G.gpq cv.c3 (G.c f8397) (G.c f8398) (G.c cv.c1) (G.d f900)
        have f8522 : G.Pos b w (G.R (G.R y)) := G.gpq cw.c3 (G.c f8397) (G.c f8398) (G.c cw.c1) (G.d f900)
        have f8523 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1205) (G.c f8397) (G.c f8398) (G.d f1605) (G.d f900)
        have f8527 : G.Pos b y v := G.gpn f8521 (G.c f8518) (G.c cv.c1) (G.d f1856) (G.c f8397)
        have f8529 : G.Pos b y w := G.gpn f8522 (G.c f8518) (G.c cw.c1) (G.d f1856) (G.c f8397)
        have f8531 : G.Pos b y (G.R (G.R d)) := G.gpn f8523 (G.c f8518) (G.d f1605) (G.d f1856) (G.c f8397)
        have f8572 : G.Pos u (G.R (G.R y)) v := G.gpp (G.c f8520) f8408 (G.d f1859) ruv.u0 f8405
        have f8573 : G.Pos u (G.R (G.R y)) w := G.gpp (G.c f8520) f8410 (G.d f1859) ruw.u0 f8405
        have f8574 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1733) (G.c f8520) f8413 f8405
        have f8584 : G.Pos y (G.R (G.R d)) v := G.gpp (G.c f8413) (G.c f8527) (G.c f8531) (G.d f8408) (G.d f8405)
        have f8592 : G.Pos y (G.R (G.R d)) w := G.gpp (G.c f8413) (G.c f8529) (G.c f8531) (G.d f8410) (G.d f8405)
        have f8605 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f8572) (G.d f8584) (G.c f1759) (G.d f1862) (G.c f8408)
        have f8609 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f8573) (G.d f8592) (G.c f1772) (G.d f1865) (G.c f8410)
        have f8745 : G.Pos w v (G.R (G.R y)) := G.gpq (G.c bvfw.u2) (G.d f8517) (G.d f8511) (G.c lvw.u0) (G.c lfw.u2)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.d f8397), f8517, f8516, f8515, g1879, cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f8522), (G.d f8521), (G.d f8520), (G.d f8523), (G.d f8745), (G.c f8573), (G.d f8609), (G.c f8572), (G.d f8605), (G.d f8574), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩
      · exact h
    have f1895 : G.Pos (G.R b) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm g1894
    have f1897 : G.Pos (G.R (G.R u)) v (G.R (G.R y)) := G.gpq (G.d luv.u2) (G.d g1894) (G.d f1887) (G.d f1757) (G.c f1719)
    have f1898 : G.Pos (G.R (G.R u)) w (G.R (G.R y)) := G.gpq (G.d luw.u2) (G.d g1894) (G.d f1887) (G.d f1764) (G.c f1719)
    have f1899 : G.Pos (G.R (G.R u)) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f1712 (G.d g1894) (G.d f1887) f1619 (G.c f1719)
    have f1901 : G.Pos (G.R (G.R b)) (G.R y) (G.R u) := G.rotP rfl rfl rfl f1895
    have f1903 : G.Pos u (G.R v) y := G.gpq f98 (G.d f1895) (G.d f1890) (G.c f307) (G.d f79)
    have f1907 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R e)) := G.gpn (G.d f1482) (G.c f1899) (G.c f1613) (G.d g1879) (G.d f1712)
    have f1909 : G.Pos (G.R u) (G.R (G.R v)) (G.R y) := G.gpq f709 (G.d f1901) (G.d f1892) (G.c f1225) (G.d f880)
    have f1910 : G.Pos (G.R u) (G.R (G.R w)) (G.R y) := G.gpq f743 (G.d f1901) (G.d f1892) (G.c f1226) (G.d f880)
    have g1915 : G.Pos b (G.R v) y := by
      rcases G.gp mb (G.memR mv) my (Dis.n01 disbv) (Dis.n00 disby) (Dis.n10 disvy) with h | h
      · exact h
      · exfalso
        have f7880 : G.Pos (G.R b) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl h
        have f7881 : G.Pos (G.R v) y a := G.gpn (G.c f87) (G.c f1903) (G.c f93) (G.d h) (G.d ruv.u1)
        have f7882 : G.Pos (G.R v) (G.R u) y := G.gpm (G.d h) (G.c f310) (G.d ruv.v1) f7881 (G.c f87)
        have f7889 : G.Pos (G.R v) y (G.R (G.R d)) := G.gpn f1313 f7881 (G.c f1262) (G.d h) (G.c f87)
        have f7894 : G.Pos (G.R v) y (G.R (G.R f)) := G.gpn (G.c rvf.v2) f7881 (G.c f1383) (G.d h) (G.c f87)
        have f7896 : G.Pos (G.R v) y (G.R (G.R a)) := G.gpn (G.c f142) (G.c f1903) f372 (G.d h) (G.d ruv.u1)
        have f7897 : G.Pos (G.R v) (G.R y) b := G.gpm (G.c f142) (G.d tv.t1) (G.d f1893) (G.d h) f7896
        have f7900 : G.Pos y a b := G.gpq ta.t0 (G.c h) tb.t0 (G.c f7881) tv.t1
        have f7901 : G.Pos y (G.R (G.R a)) b := G.gpq ta.t2 (G.c h) tb.t0 (G.c f7896) tv.t1
        have f7904 : G.Pos y u b := G.gpq tu.t0 (G.c h) tb.t0 (G.d f1903) tv.t1
        have f7910 : G.Pos y (G.R (G.R d)) b := G.gpq td.t2 (G.c h) tb.t0 (G.c f7889) tv.t1
        have f7914 : G.Pos y (G.R (G.R f)) b := G.gpq tf.t2 (G.c h) tb.t0 (G.c f7894) tv.t1
        have f7915 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.rotP rfl rfl (G.cube v).symm f7880
        have f7932 : G.Pos (G.R (G.R v)) (G.R y) b := G.gpn (G.c f873) (G.c f1909) (G.d ruv.v2) (G.d f7880) (G.d f416)
        have f7950 : G.Pos a (G.R u) y := G.gpq (G.d f188) (G.d f7881) h1876 (G.d f310) (G.d f189)
        have f7951 : G.Pos a u y := G.gpq cu.c1 (G.d f7881) (G.c f7900) (G.d f93) (G.d f87)
        have f7952 : G.Pos a v y := G.gpq cv.c1 (G.d f7881) (G.c f7900) (G.d f22) (G.d f87)
        have f7953 : G.Pos a w y := G.gpq cw.c1 (G.d f7881) (G.c f7900) lvw.u1 (G.d f87)
        have f7967 : G.Pos (G.R u) y (G.R (G.R b)) := G.gpp (G.c f7882) (G.c f915) (G.c f7950) f909 f310
        have f8046 : G.Pos (G.R (G.R d)) u y := G.gpq f1733 (G.d f7889) (G.c f7910) (G.c f1315) (G.c f1313)
        have f8048 : G.Pos (G.R (G.R d)) w y := G.gpq f1802 (G.d f7889) (G.c f7910) (G.c f1317) (G.c f1313)
        have f8068 : G.Pos (G.R (G.R f)) w y := G.gpq f1850 (G.d f7894) (G.c f7914) (G.d bvfw.v2) (G.d rvf.v2)
        have f8085 : G.Pos b (G.R (G.R u)) (G.R y) := G.gpq (G.d f713) (G.d f7932) (G.d f7897) (G.c f1673) (G.d f452)
        have f8086 : G.Pos b (G.R (G.R y)) (G.R v) := G.gpn (G.d f7897) g1894 (G.d f713) (G.d f802) f8085
        have f8099 : G.Pos b y v := G.gpp (G.d f7901) (G.c cv.c1) (G.d f7900) f1155 (G.c f1030)
        have f8112 : G.Pos u v y := G.gpm (G.c f7904) (G.d luv.u0) ruv.u0 (G.c f7951) (G.d cu.c1)
        have f8113 : G.Pos u w y := G.gpm (G.c f7904) (G.d luw.u0) ruw.u0 (G.c f7951) (G.d cu.c1)
        have f8115 : G.Pos v a (G.R (G.R y)) := G.gpm (G.d f7915) (G.c luv.u2) (G.c f916) (G.c f1897) (G.c f1227)
        have f8116 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d lvw.u0) (G.d f7915) f8115 f1037 (G.c f916)
        have f8117 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1737) f8115 (G.d f7915) (G.c ldv.u2) (G.c f916)
        have f8120 : G.Pos v y (G.R (G.R b)) := G.gpn (G.d f7915) (G.c f7952) (G.c f916) (G.d f1862) f8115
        have f8130 : G.Pos v (G.R (G.R y)) b := G.gpn (G.d cv.c3) (G.c f1897) f1757 (G.d f7915) (G.c f1227)
        have f8132 : G.Pos v u (G.R (G.R y)) := G.gpm (G.d f7915) (G.c f1473) (G.c f970) (G.c f1897) (G.c f1227)
        have f8136 : G.Pos (G.R (G.R y)) b (G.R (G.R b)) := G.gpq f1856 (G.c f7915) f1855 (G.c f8130) f1862
        have f8141 : G.Pos (G.R (G.R y)) w (G.R (G.R b)) := G.gpq f1865 (G.c f7915) f1855 (G.c f8116) f1862
        have f8283 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f8115) f7951 (G.d f1853) luv.u0 f7952
        have f8292 : G.Pos v w y := G.gpm (G.d f8099) (G.d lvw.u0) rvw.u0 (G.c f7952) (G.d cv.c1)
        have f8294 : G.Pos w a (G.R (G.R y)) := G.gpm (G.d f8116) (G.c f7953) (G.c lvw.u0) (G.d f1865) (G.c f8292)
        have f8301 : G.Pos (G.R (G.R b)) w y := G.gpq (G.d f1037) (G.d f7967) (G.d f8120) (G.c f1034) (G.d f1018)
        have f8323 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1759) (G.c f8132) (G.c f8046) f8112
        have f8324 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.c f8141) (G.c f8048) (G.d f1738) (G.d f1865) (G.c f8301)
        have f8333 : G.Pos w (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.c f8141) (G.c f8068) (G.d f1849) (G.d f1865) (G.c f8301)
        have f8334 : G.Pos w u (G.R (G.R y)) := G.gpm f8333 (G.c f8113) (G.c bufw.u2) (G.d f1865) (G.c f8068)
        have f8352 : G.Pos b a (G.R (G.R y)) := G.gpm (G.c f8136) f87 (G.d f900) f8086 f921
        have f8357 : G.Pos b u (G.R (G.R y)) := G.gpm (G.c f8136) (G.c ruv.u1) cu.c3 f8086 f921
        have f8358 : G.Pos b w (G.R (G.R y)) := G.gpm (G.c f8136) rvw.v0 cw.c3 f8086 f921
        have f8359 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.c f8136) (G.d f1313) (G.d f1205) f8086 f921
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f8352), (G.c f8294), (G.c f8115), f8283, g1879, cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f8358), (G.c f8130), (G.d f8357), (G.d f8359), (G.c f8116), (G.d f8334), (G.d f8324), (G.d f8132), (G.d f8117), (G.d f8323), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩
    have f1916 : G.Pos (G.R b) (G.R (G.R v)) (G.R y) := G.rotP rfl rfl rfl g1915
    have f1920 : G.Pos (G.R (G.R b)) v (G.R (G.R y)) := G.rotP rfl (G.cube v).symm rfl f1916
    have f1931 : G.Pos v (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f1897) (G.c f1235) (G.c f1920) (G.d f1646) (G.c f1227)
    have f1932 : G.Pos v (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f1897) (G.c f1847) (G.c f1920) (G.d f1647) (G.c f1227)
    have f1943 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1752) (G.d f1932) (G.d g1885) f1768 (G.c f1478)
    have g1951 : G.Pos b (G.R (G.R y)) w := by
      rcases G.gp mb mw (G.memR (G.memR my)) (Dis.n00 disbw) (Dis.n02 disby) (Dis.n02 diswy) with h | h
      · exfalso
        have f7405 : G.Pos b a (G.R (G.R y)) := G.gpm h f1719 (G.c cw.c1) g1894 (G.c f1764)
        have f7406 : G.Pos b v (G.R (G.R y)) := G.gpq (G.c rvw.u0) f7405 h (G.c cv.c1) (G.c cw.c1)
        have f7407 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1802) f7405 h (G.d f1605) (G.c cw.c1)
        have f7421 : G.Pos b u (G.R (G.R y)) := G.gpm h (G.c f1739) (G.c ruw.u0) g1894 (G.c f1764)
        have f7424 : G.Pos w a (G.R (G.R y)) := G.gpn (G.c f1898) (G.d cw.c1) (G.c h) (G.c luw.u2) f1764
        have f7425 : G.Pos w v (G.R (G.R y)) := G.gpp (G.c lvw.u0) (G.c h) (G.d rvw.u0) f7424 (G.d cw.c1)
        have f7426 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldw.u2) (G.c h) (G.d f1802) f7424 (G.d cw.c1)
        have f7440 : G.Pos w u (G.R (G.R y)) := G.gpn (G.c f1898) (G.d ruw.u0) (G.c h) (G.c f1740) f1764
        have f7480 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f7405) (G.d f163) (G.c f1878) hab.t1 f1030
        have f7481 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f7405) cu.c2 f7480 cu.c1 hab.t1
        have f7482 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f7405) cv.c2 f7480 cv.c1 hab.t1
        have f7562 : G.Pos v u (G.R (G.R y)) := G.gpp (G.c luv.u0) (G.c f7406) (G.d ruv.u0) (G.d f7482) (G.d cv.c1)
        have f7563 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldv.u2) (G.c f7406) (G.d f1779) (G.d f7482) (G.d cv.c1)
        have f7566 : G.Pos (G.R (G.R d)) (G.R (G.R y)) u := G.gpq (G.d g1879) f1733 (G.d ldu.u2) (G.c f7407) f1605
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f7405), (G.c f7424), f7482, f7481, g1879, cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d h), (G.d f7406), (G.d f7421), (G.d f7407), (G.d f7425), (G.d f7440), (G.d f7426), (G.d f7562), (G.d f7563), (G.c f7566), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩
      · exact h
    have f1952 : G.Pos (G.R b) y (G.R w) := G.rotP rfl (G.cube y).symm rfl g1951
    have f1953 : G.Pos b (G.R (G.R y)) (G.R (G.R b)) := G.gpp g1894 cw.c3 g1951 (G.c f1218) (G.c f1764)
    have f1954 : G.Pos b (G.R (G.R y)) (G.R (G.R w)) := G.gpp g1894 (G.c f1804) g1951 (G.c f1709) (G.c f1764)
    have f1957 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl f1952
    have f1958 : G.Pos (G.R b) y b := G.gpp f1895 f118 f1952 (G.c f886) (G.c f412)
    have f1962 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f1847 (G.d f1953) f1920 f1459 (G.c cv.c3)
    have f1963 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f1848 (G.d f1954) (G.d f1931) (G.d f1793) (G.d rvw.u2)
    have f1964 : G.Pos (G.R (G.R b)) (G.R y) (G.R b) := G.gpp f1901 f1110 f1957 (G.c f825) f1226
    have f1966 : G.Pos (G.R (G.R w)) (G.R y) (G.R b) := G.gpq (G.d f1957) (G.c f327) (G.d f1110) (G.c f1910) (G.d f1226)
    have f1968 : G.Pos b f y := G.gpq rvf.v0 (G.d f1958) g1915 cf.d2 (G.c f114)
    have f1970 : G.Pos (G.R (G.R y)) (G.R (G.R b)) a := G.gpq f1855 (G.c g1885) f1853 (G.d f1962) f1873
    have f1972 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R (G.R d)) := G.gpq f1855 (G.d f1943) f1867 (G.d f1962) f1873
    have f1974 : G.Pos (G.R (G.R y)) (G.R (G.R w)) a := G.gpq f1864 (G.c g1885) f1853 (G.d f1963) f1873
    have f1976 : G.Pos (G.R (G.R y)) (G.R (G.R w)) (G.R (G.R d)) := G.gpq f1864 (G.d f1943) f1867 (G.d f1963) f1873
    have f1978 : G.Pos (G.R b) (G.R f) (G.R y) := G.gpq f750 (G.d f1964) f1916 f205 f902
    have f1980 : G.Pos y b (G.R a) := G.gpq tb.t0 (G.c f1886) ta.t1 (G.d f1968) tf.t0
    have f1988 : G.Pos (G.R y) (G.R b) (G.R (G.R a)) := G.gpp (G.d f1978) (G.c ta.t2) (G.c tb.t1) (G.c f1889) (G.c tf.t1)
    have g1996 : G.Pos b (G.R d) y := by
      rcases G.gp mb (G.memR md) my (Dis.n01 disbd) (Dis.n00 disby) (Dis.n10 disdy) with h | h
      · exact h
      · exfalso
        have f7018 : G.Pos (G.R b) (G.R y) (G.R (G.R d)) := G.rotP rfl rfl rfl h
        have f7045 : G.Pos (G.R b) (G.R y) a := G.gpq (G.c f1988) (G.c f1329) (G.d f892) f7018 f899
        have f7046 : G.Pos (G.R b) (G.R y) (G.R a) := G.gpq (G.c f1988) (G.c f300) (G.c f72) f7018 f899
        have f7047 : G.Pos (G.R b) (G.R y) b := G.gpp f7018 (G.d hab.t2) f7046 f1465 (G.c f300)
        have f7057 : G.Pos (G.R b) y (G.R (G.R d)) := G.gpp (G.d tb.t1) f1465 f1958 f7018 f7047
        have f7058 : G.Pos (G.R b) (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f800) f7057 f7018 (G.d f1857) (G.d tb.t1)
        have f7059 : G.Pos (G.R (G.R d)) (G.R y) a := G.gpn (G.d f1329) (G.d f813) (G.d g1879) (G.d f7018) (G.c f7058)
        have f7060 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpm (G.d f7018) (G.d f1972) (G.c f1513) (G.d f813) (G.c f7058)
        have f7063 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpm (G.d f7018) (G.d f1976) (G.d f1588) (G.d f813) (G.c f7058)
        have f7064 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpm (G.d f7018) f1907 (G.c f1497) (G.d f813) (G.c f7058)
        have f7065 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f7018) (G.c f1943) (G.c f1689) (G.d f813) (G.c f7058)
        have f7227 : G.Pos a (G.R (G.R a)) (G.R y) := G.gpq (G.c f892) (G.d f7059) (G.d f7045) (G.d f1254) f1329
        have f7230 : G.Pos a (G.R (G.R y)) (G.R b) := G.gpn (G.d f7045) (G.c f1878) (G.c f892) (G.d f799) f7227
        have f7231 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f7045) (G.d f1970) (G.c f903) (G.d f799) f7230
        have f7234 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f7045) (G.d f1974) (G.d f1208) (G.d f799) f7230
        have f7235 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f7045) g1882 f1397 (G.d f799) f7230
        have f7236 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f7045) g1885 f1378 (G.d f799) f7230
        have f7242 : G.Pos (G.R y) (G.R a) (G.R (G.R b)) := G.gpp (G.c f7046) (G.c tb.t2) (G.c ta.t1) (G.c f1964) (G.c tb.t1)
        have f7247 : G.Pos (G.R y) (G.R a) (G.R (G.R w)) := G.gpp (G.c f7046) (G.c tw.t2) (G.c ta.t1) (G.c f1966) (G.c tb.t1)
        have f7314 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f7060) f1500 (G.d f7242) f1487 f1507
        have f7315 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f7060) f1606 (G.d f7242) f1790 f1507
        have f7321 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f7063) (G.d f1528) (G.d f7247) (G.c f1635) f1704
        have f7322 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f7063) (G.d f1686) (G.d f7247) f1799 f1704
        have f7324 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1839) (G.c f7064) f1636 (G.d f7314) (G.d f1487)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), (G.d f7059), (G.d f1631), (G.d f1666), (G.c f1356), f7235, (G.c f1800), (G.c f1447), f7236, (G.c f1213), f7234, f7231, (G.d f1636), (G.d f1635), (G.c f1487), f7064, (G.c f1799), (G.c f1790), f7065, (G.c f1519), f7063, f7060, (G.c f1840), (G.c f1839), f7324, (G.c f1506), (G.d f7321), (G.d f7314), (G.c f1576), (G.d f7322), (G.d f7315), (G.d f1957)⟩
    have f1997 : G.Pos (G.R b) (G.R (G.R d)) (G.R y) := G.rotP rfl rfl rfl g1996
    have f2000 : G.Pos (G.R (G.R b)) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl f1997
    have g2005 : G.Pos b (G.R (G.R d)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR my) (Dis.n02 disbd) (Dis.n01 disby) (Dis.n21 disdy) with h | h
      · exact h
      · exfalso
        have f6503 : G.Pos (G.R b) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm h
        have f6504 : G.Pos (G.R (G.R d)) a (G.R y) := G.gpp f1605 (G.c f1997) (G.d f1329) (G.d h) (G.c f1465)
        have f6505 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1205) f6504 (G.d h) (G.d f1111) f1605
        have f6508 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R w)) := G.gpm (G.c f1707) f6504 (G.d h) f1751 f1605
        have f6509 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpm f1488 f6504 (G.d h) (G.d f1482) f1605
        have f6510 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpm (G.c f1767) f6504 (G.d h) f1752 f1605
        have f6511 : G.Pos (G.R (G.R d)) b (G.R (G.R y)) := G.gpq f1605 (G.d f813) (G.d g1879) (G.d h) f6504
        have f6519 : G.Pos (G.R y) (G.R (G.R b)) b := G.gpp (G.c f6505) (G.c tb.t0) (G.c tb.t2) (G.c h) (G.c td.t2)
        have f6525 : G.Pos (G.R y) (G.R (G.R e)) b := G.gpp (G.c f6509) (G.c tb.t0) (G.c te.t2) (G.c h) (G.c td.t2)
        have f6528 : G.Pos (G.R (G.R b)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f6503
        have f6529 : G.Pos d (G.R (G.R y)) a := G.gpq (G.d f6503) (G.c f918) (G.c f76) (G.c f2000) (G.d f828)
        have f6537 : G.Pos d (G.R (G.R y)) b := G.gpq (G.d f6503) (G.c f923) (G.c cd.d2) (G.c f2000) (G.d f828)
        have f6538 : G.Pos d (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f6503) (G.d f1520) f1303 (G.c f2000) (G.d f828)
        have f6542 : G.Pos (G.R (G.R y)) a (G.R b) := G.gpq f1853 (G.c f6503) f1857 (G.c f6529) f1868
        have f6543 : G.Pos (G.R (G.R y)) b (G.R b) := G.gpq f1856 (G.c f6503) f1857 (G.c f6537) f1868
        have f6544 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R b) := G.gpq f1855 (G.c f6503) f1857 (G.d f2000) f1868
        have f6548 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R b) := G.gpq f1867 (G.c f6503) f1857 (G.c f6538) f1868
        have f6553 : G.Pos a (G.R y) (G.R (G.R a)) := G.gpp (G.d f799) (G.d f1254) (G.c f6504) (G.c f1878) g1879
        have f6554 : G.Pos a (G.R (G.R d)) y := G.gpm (G.d f1853) (G.c f6504) g1879 (G.d ta.t0) (G.d f799)
        have f6555 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpn (G.d td.t2) (G.d f1111) (G.c f6554) f6505 f6504
        have f6558 : G.Pos (G.R (G.R d)) (G.R (G.R w)) y := G.gpn (G.d td.t2) f1751 (G.c f6554) f6508 f6504
        have f6559 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d td.t2) (G.d f1482) (G.c f6554) f6509 f6504
        have f6560 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d td.t2) f1752 (G.c f6554) f6510 f6504
        have f6561 : G.Pos (G.R y) (G.R b) a := G.gpp (G.d f1997) (G.c ta.t0) (G.c tb.t1) (G.d f6504) (G.c td.t2)
        have f6565 : G.Pos (G.R y) (G.R (G.R w)) a := G.gpp (G.c f6508) (G.c ta.t0) (G.c tw.t2) (G.d f6504) (G.c td.t2)
        have f6568 : G.Pos (G.R y) (G.R (G.R e)) a := G.gpp (G.c f6509) (G.c ta.t0) (G.c te.t2) (G.d f6504) (G.c td.t2)
        have f6570 : G.Pos (G.R y) (G.R (G.R f)) a := G.gpp (G.c f6510) (G.c ta.t0) (G.c tf.t2) (G.d f6504) (G.c td.t2)
        have f6575 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R y) := G.gpq f1487 (G.c f6519) (G.d f6505) f1371 f1205
        have f6576 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R y) := G.gpq f1790 (G.c f6519) (G.d f6505) f1459 f1205
        have f6577 : G.Pos (G.R (G.R b)) y b := G.gpp (G.c f6555) (G.c f6519) (G.d tb.t2) f1205 (G.d f6505)
        have f6586 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f6555) f6575 (G.d tb.t2) f1487 (G.d f6505)
        have f6587 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6555) f6576 (G.d tb.t2) f1790 (G.d f6505)
        have f6597 : G.Pos (G.R y) (G.R (G.R w)) (G.R (G.R e)) := G.gpp (G.c f1957) (G.c f6509) (G.c f6508) (G.d f6575) (G.c f6505)
        have f6598 : G.Pos (G.R y) (G.R (G.R w)) (G.R (G.R f)) := G.gpp (G.c f1957) (G.c f6510) (G.c f6508) (G.d f6576) (G.c f6505)
        have f6647 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp (G.c f6558) (G.c f6597) (G.d tw.t2) (G.c f1635) (G.d f6508)
        have f6648 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f6558) (G.c f6598) (G.d tw.t2) f1799 (G.d f6508)
        have f6649 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpm (G.c f1822) (G.d f6509) (G.c f6525) f1636 (G.d f1488)
        have f6652 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) f1636 (G.c f6559) f6649 (G.d f6509)
        have f6659 : G.Pos b (G.R (G.R y)) a := G.gpq (G.c f6543) (G.d f1605) f14 (G.c f6511) (G.d f1465)
        have f6660 : G.Pos b (G.R a) (G.R (G.R y)) := G.gpp hab.t2 (G.c f6511) (G.d f299) (G.c f6543) (G.d f1465)
        have f6674 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R y)) := G.gpq (G.c f299) (G.c f6548) f6511 (G.d f300) (G.c f1465)
        have f6683 : G.Pos (G.R (G.R y)) a (G.R a) := G.gpq (G.c g1879) (G.d f6660) (G.d f6674) (G.c f6659) (G.d f6511)
        have f6774 : G.Pos (G.R (G.R b)) y (G.R a) := G.gpp f6577 (G.c f352) f6528 (G.c f994) (G.d f1157)
        have f6775 : G.Pos (G.R (G.R b)) y (G.R b) := G.gpp f6774 (G.d f140) f6528 (G.c f823) (G.c f352)
        have f6781 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.gpp f6774 (G.c f557) f6528 f1217 (G.c f352)
        have f6908 : G.Pos a (G.R b) y := G.gpq (G.d f63) (G.d f1853) h1876 (G.c f6542) (G.c f6683)
        have f6924 : G.Pos (G.R (G.R b)) y a := G.gpn (G.c f1970) f6775 f903 (G.d f1855) (G.c f6544)
        have f6931 : G.Pos a (G.R (G.R a)) y := G.gpm f6908 f6553 (G.c f892) (G.d ta.t0) (G.d f6561)
        have f6934 : G.Pos a (G.R (G.R w)) y := G.gpm f6931 (G.d f6565) (G.d f1107) (G.d ta.t0) f6553
        have f6935 : G.Pos a (G.R (G.R e)) y := G.gpm f6931 (G.d f6568) (G.d f1375) (G.d ta.t0) f6553
        have f6936 : G.Pos a (G.R (G.R f)) y := G.gpm f6931 (G.d f6570) (G.d f1479) (G.d ta.t0) f6553
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), f6554, (G.d f1631), (G.d f1666), (G.c f1356), f6935, (G.c f1800), (G.c f1447), f6936, (G.c f1213), f6934, (G.d f6924), (G.d f1636), (G.d f1635), (G.c f1487), f6559, (G.c f1799), (G.c f1790), f6560, (G.c f1519), f6558, f6555, (G.c f1840), (G.c f1839), f6652, (G.c f1506), (G.d f6647), (G.d f6586), (G.c f1576), (G.d f6648), (G.d f6587), (G.d f6781)⟩
    have f2006 : G.Pos (G.R b) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl g2005
    have f2007 : G.Pos (G.R (G.R d)) (G.R y) (G.R a) := G.gpp (G.c g2005) (G.d f300) (G.c f1997) (G.c f299) (G.c f1465)
    have f2008 : G.Pos (G.R (G.R d)) (G.R y) u := G.gpp (G.c g2005) (G.d ldu.v2) f2007 f1733 (G.c f299)
    have f2009 : G.Pos (G.R (G.R d)) (G.R y) v := G.gpp (G.c g2005) (G.d ldv.v2) f2007 f1779 (G.c f299)
    have f2010 : G.Pos (G.R (G.R d)) (G.R y) w := G.gpp (G.c g2005) (G.d ldw.v2) f2007 f1802 (G.c f299)
    have f2017 : G.Pos (G.R (G.R b)) (G.R d) y := G.rotP rfl rfl (G.cube y).symm f2006
    have f2018 : G.Pos d (G.R (G.R y)) (G.R (G.R a)) := G.gpp (G.c f2006) (G.d f1120) (G.c f2000) (G.d f152) (G.d f828)
    have f2028 : G.Pos (G.R a) (G.R (G.R b)) (G.R y) := G.gpq (G.d f879) (G.d f2007) f1877 (G.d f1507) (G.d f1255)
    have f2029 : G.Pos (G.R a) (G.R (G.R u)) (G.R y) := G.gpq (G.d f993) (G.d f2007) f1877 (G.d f1618) (G.d f1255)
    have f2031 : G.Pos (G.R a) (G.R (G.R w)) (G.R y) := G.gpq (G.d f1108) (G.d f2007) f1877 (G.d f1704) (G.d f1255)
    have f2032 : G.Pos (G.R a) (G.R (G.R e)) (G.R y) := G.gpq (G.d f1376) (G.d f2007) f1877 (G.d f1529) (G.d f1255)
    have f2033 : G.Pos (G.R a) (G.R (G.R f)) (G.R y) := G.gpq (G.d f1480) (G.d f2007) f1877 (G.d f1687) (G.d f1255)
    have f2040 : G.Pos (G.R d) y a := G.gpp (G.c f2017) (G.d f1032) (G.c g1996) (G.d f1210) (G.c f1157)
    have f2045 : G.Pos (G.R d) y (G.R (G.R e)) := G.gpp (G.c f2017) f1338 f2040 f233 (G.d f1210)
    have f2046 : G.Pos (G.R d) y (G.R (G.R f)) := G.gpp (G.c f2017) f1333 f2040 f516 (G.d f1210)
    have f2050 : G.Pos (G.R (G.R a)) b (G.R (G.R y)) := G.gpq (G.d f1030) (G.d f2018) f1878 (G.d f128) (G.d f948)
    have f2063 : G.Pos a (G.R u) y := G.gpq (G.d f188) (G.d f2040) h1876 f950 (G.d f191)
    have g2074 : G.Pos b (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disbd) (Dis.n02 disby) (Dis.n22 disdy) with h | h
      · exfalso
        have f6144 : G.Pos (G.R b) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f6145 : G.Pos b a (G.R (G.R y)) := G.gpm h (G.c f1030) (G.d f1605) (G.c f2050) (G.d f1278)
        have f6175 : G.Pos (G.R (G.R b)) (G.R d) (G.R y) := G.rotP rfl rfl rfl f6144
        have f6218 : G.Pos a (G.R (G.R y)) (G.R d) := G.gpp (G.c f6145) (G.c f896) (G.c f1878) f1032 f1030
        have f6299 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpn f1210 (G.c f2028) (G.d f946) f6175 (G.c f352)
        have f6307 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f1249) (G.c f2028) f1507 f6175 (G.c f352)
        have f6309 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn (G.c f233) (G.c f2028) f1500 f6175 (G.c f352)
        have f6311 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpn (G.c f516) (G.c f2028) f1606 f6175 (G.c f352)
        have f6313 : G.Pos (G.R d) (G.R y) a := G.gpq (G.d f1881) (G.d f1210) (G.d f896) (G.c f6175) f355
        have f6421 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f6313) (G.d f1974) f1267 (G.d f799) f6218
        have f6422 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f6313) g1879 f1271 (G.d f799) f6218
        have f6423 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f6313) g1882 (G.d f1338) (G.d f799) f6218
        have f6424 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f6313) g1885 (G.d f1333) (G.d f799) f6218
        have f6485 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1519) (G.c f6422) f1751 (G.d f6307) (G.d f1111)
        have f6486 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1487) (G.c f6422) (G.d f1482) (G.d f6307) (G.d f1111)
        have f6487 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1790) (G.c f6422) f1752 (G.d f6307) (G.d f1111)
        have f6492 : G.Pos (G.R (G.R e)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1506) (G.c f6423) f1666 (G.d f6309) (G.d f1356)
        have f6493 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1839) (G.c f6423) f1631 (G.d f6309) (G.d f1356)
        have f6495 : G.Pos (G.R (G.R f)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1576) (G.c f6424) (G.d f1800) (G.d f6311) (G.d f1447)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), f6422, (G.d f1631), (G.d f1666), (G.c f1356), f6423, (G.c f1800), (G.c f1447), f6424, (G.c f1213), f6421, (G.d f6299), (G.d f1636), (G.d f1635), (G.c f1487), f6486, (G.c f1799), (G.c f1790), f6487, (G.c f1519), f6485, (G.d f6307), (G.c f1840), (G.c f1839), f6493, (G.c f1506), f6492, (G.d f6309), (G.c f1576), f6495, (G.d f6311), (G.d f1957)⟩
      · exact h
    have f2075 : G.Pos (G.R b) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g2074
    have f2076 : G.Pos b (G.R (G.R y)) u := G.gpp (G.c f2050) (G.c f1733) g2074 f1154 (G.d f1278)
    have f2080 : G.Pos (G.R (G.R b)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f2075
    have f2085 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R u)) := G.gpp (G.c f2028) (G.c f326) f2080 f1215 (G.c f352)
    have g2089 : G.Pos b (G.R (G.R e)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR me)) (G.memR my) (Dis.n02 disbe) (Dis.n01 disby) (Dis.n21 disey) with h | h
      · exact h
      · exfalso
        have f5674 : G.Pos (G.R b) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm h
        have f5675 : G.Pos b a (G.R y) := G.gpm g2005 (G.d f1524) (G.d f1605) h (G.c f1488)
        have f5680 : G.Pos b (G.R y) (G.R (G.R f)) := G.gpn f89 h (G.d f1822) f5675 (G.d f1524)
        have f5682 : G.Pos b (G.R y) (G.R a) := G.gpn (G.d f299) h (G.d f431) g2005 (G.c f1488)
        have f5683 : G.Pos b (G.R (G.R e)) y := G.gpm (G.c f1980) h (G.d f431) (G.d tb.t0) f5682
        have f5686 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpn (G.d f1205) h (G.d f1371) g2005 (G.c f1488)
        have f5695 : G.Pos b (G.R y) (G.R (G.R w)) := G.gpn (G.d f1707) h (G.c f1532) g2005 (G.c f1488)
        have f5698 : G.Pos (G.R (G.R e)) a (G.R y) := G.gpp f1524 (G.c f2032) (G.d f1379) (G.d h) (G.c f431)
        have f5699 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1371) f5698 (G.d h) (G.d f1356) f1524
        have f5702 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R w)) := G.gpm f1532 f5698 (G.d h) f1666 f1524
        have f5703 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R y) := G.gpq f1482 (G.d h) f5698 (G.d f1488) f1524
        have f5709 : G.Pos (G.R (G.R b)) y (G.R e) := G.rotP rfl (G.cube y).symm rfl f5674
        have f5744 : G.Pos a (G.R y) (G.R a) := G.gpp (G.c f5675) f1379 (G.c f5698) hab.t1 (G.c f1524)
        have f5759 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f5675) (G.c f1482) (G.c f5698) (G.c f1605) (G.c f1524)
        have f5762 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpq (G.d f2028) (G.d f5675) (G.c f5744) (G.c f5686) (G.c f5682)
        have f5765 : G.Pos (G.R y) (G.R (G.R w)) a := G.gpq (G.d f2031) (G.d f5675) (G.c f5744) (G.c f5695) (G.c f5682)
        have f5766 : G.Pos (G.R y) (G.R (G.R f)) a := G.gpq (G.d f2033) (G.d f5675) (G.c f5744) (G.c f5680) (G.c f5682)
        have f5768 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.c f5686) (G.c f5759) f5762 (G.d g2005) (G.d f5675)
        have f5771 : G.Pos (G.R y) (G.R (G.R w)) (G.R (G.R d)) := G.gpp (G.c f5695) (G.c f5759) f5765 (G.d g2005) (G.d f5675)
        have f5775 : G.Pos (G.R y) (G.R (G.R f)) (G.R (G.R d)) := G.gpp (G.c f5680) (G.c f5759) f5766 (G.d g2005) (G.d f5675)
        have f5841 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1459) (G.c f5766) (G.d f5680) (G.d f1447) (G.c f89)
        have f5844 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R w)) := G.gpm f1793 (G.c f5766) (G.d f5680) (G.d f1800) (G.c f89)
        have f5880 : G.Pos (G.R (G.R e)) y a := G.gpn (G.c f1338) (G.c f5683) f1524 (G.d f2045) (G.c f1393)
        have f5881 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp f5880 (G.d f1488) (G.c f5683) f1482 f1524
        have f5882 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f5683) f1631 f5880 (G.c f1822) f1524
        have f5884 : G.Pos (G.R (G.R e)) (G.R (G.R b)) y := G.gpm (G.d f2045) (G.c f1371) (G.d f233) (G.c f5683) (G.c f1393)
        have f5887 : G.Pos (G.R (G.R e)) (G.R (G.R w)) y := G.gpm (G.d f2045) f1532 (G.d f283) (G.c f5683) (G.c f1393)
        have f5963 : G.Pos a (G.R (G.R b)) y := G.gpm (G.d f5880) (G.d f5762) (G.c f1356) (G.d ta.t0) (G.c f5698)
        have f5966 : G.Pos a (G.R (G.R w)) y := G.gpm (G.d f5880) (G.d f5765) (G.d f1666) (G.d ta.t0) (G.c f5698)
        have f5967 : G.Pos a (G.R (G.R f)) y := G.gpm (G.d f5880) (G.d f5766) (G.d f1631) (G.d ta.t0) (G.c f5698)
        have f5971 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f5884) (G.d f5841) (G.d tb.t2) f1839 (G.d f5699)
        have f5981 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f5887) (G.d f5844) (G.d tw.t2) f1840 (G.d f5702)
        have f5982 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpm (G.d f5881) (G.d f5768) (G.c f1487) (G.d td.t2) (G.c f5703)
        have f5985 : G.Pos (G.R (G.R d)) (G.R (G.R w)) y := G.gpm (G.d f5881) (G.d f5771) (G.d f1635) (G.d td.t2) (G.c f5703)
        have f5986 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f5881) (G.d f5775) (G.d f1636) (G.d td.t2) (G.c f5703)
        have f6001 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.gpp (G.c f5963) (G.c f691) f5709 f1213 f1214
        have f6115 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f5759 f1257 (G.d ta.t0) f5744
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), f6115, (G.d f1631), (G.d f1666), (G.c f1356), (G.d f5880), (G.c f1800), (G.c f1447), f5967, (G.c f1213), f5966, f5963, (G.d f1636), (G.d f1635), (G.c f1487), (G.d f5881), (G.c f1799), (G.c f1790), f5986, (G.c f1519), f5985, f5982, (G.c f1840), (G.c f1839), f5882, (G.c f1506), f5887, f5884, (G.c f1576), (G.d f5981), (G.d f5971), (G.d f6001)⟩
    have f2094 : G.Pos (G.R (G.R e)) (G.R y) d := G.gpp (G.c g2089) (G.c f1389) (G.c f2032) (G.d rde.u2) (G.c f431)
    have g2110 : G.Pos b (G.R (G.R f)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR mf)) (G.memR my) (Dis.n02 disbf) (Dis.n01 disby) (Dis.n21 disfy) with h | h
      · exact h
      · exfalso
        have f5219 : G.Pos (G.R b) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm h
        have f5220 : G.Pos b a (G.R y) := G.gpm g2005 f89 (G.d f1605) h (G.d f1767)
        have f5226 : G.Pos b (G.R y) (G.R a) := G.gpn (G.d f299) h f127 g2005 (G.d f1767)
        have f5227 : G.Pos b (G.R (G.R f)) y := G.gpm (G.c f1980) h f127 (G.d tb.t0) f5226
        have f5230 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpn (G.d f1205) h (G.d f1459) g2005 (G.d f1767)
        have f5237 : G.Pos b (G.R y) (G.R (G.R w)) := G.gpn (G.d f1707) h (G.c f1793) g2005 (G.d f1767)
        have f5240 : G.Pos (G.R (G.R f)) a (G.R y) := G.gpp (G.c f89) (G.c f2033) (G.d f1377) (G.d h) (G.d f127)
        have f5245 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R y) := G.gpq (G.c f1752) (G.d h) f5240 f1767 (G.c f89)
        have f5246 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R y) := G.gpq (G.c f1631) (G.d h) f5240 f1822 (G.c f89)
        have f5253 : G.Pos (G.R (G.R b)) y (G.R f) := G.rotP rfl (G.cube y).symm rfl f5219
        have f5287 : G.Pos a (G.R y) (G.R a) := G.gpp (G.c f5220) f1377 (G.c f5240) hab.t1 (G.d f89)
        have f5302 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f5220) (G.d f1752) (G.c f5240) (G.c f1605) (G.d f89)
        have f5305 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f5220) (G.d f1631) (G.c f5240) (G.c f1524) (G.d f89)
        have f5308 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpq (G.d f2028) (G.d f5220) (G.c f5287) (G.c f5230) (G.c f5226)
        have f5309 : G.Pos (G.R y) (G.R (G.R w)) a := G.gpq (G.d f2031) (G.d f5220) (G.c f5287) (G.c f5237) (G.c f5226)
        have f5312 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.c f5230) (G.c f5302) f5308 (G.d g2005) (G.d f5220)
        have f5313 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R e)) := G.gpp (G.c f5230) (G.c f5305) f5308 (G.d g2089) (G.d f5220)
        have f5318 : G.Pos (G.R y) (G.R (G.R w)) (G.R (G.R d)) := G.gpp (G.c f5237) (G.c f5302) f5309 (G.d g2005) (G.d f5220)
        have f5319 : G.Pos (G.R y) (G.R (G.R w)) (G.R (G.R e)) := G.gpp (G.c f5237) (G.c f5305) f5309 (G.d g2089) (G.d f5220)
        have f5396 : G.Pos (G.R (G.R f)) y a := G.gpn (G.c f1333) (G.c f5227) (G.c f89) (G.d f2046) f1141
        have f5397 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp f5396 f1767 (G.c f5227) (G.c f1752) (G.c f89)
        have f5398 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpp f5396 f1822 (G.c f5227) (G.c f1631) (G.c f89)
        have f5400 : G.Pos (G.R (G.R f)) (G.R (G.R b)) y := G.gpm (G.d f2046) (G.c f1459) (G.d f516) (G.c f5227) f1141
        have f5403 : G.Pos (G.R (G.R f)) (G.R (G.R w)) y := G.gpm (G.d f2046) f1793 (G.d f541) (G.c f5227) f1141
        have f5500 : G.Pos a (G.R (G.R b)) y := G.gpm (G.d f5396) (G.d f5308) (G.c f1447) (G.d ta.t0) (G.c f5240)
        have f5501 : G.Pos a (G.R (G.R w)) y := G.gpm (G.d f5396) (G.d f5309) (G.c f1800) (G.d ta.t0) (G.c f5240)
        have f5508 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpn (G.d f1482) (G.c f5245) (G.d f1636) (G.d f5302) f1752
        have f5509 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpm (G.d f5397) (G.d f5312) (G.c f1790) (G.d td.t2) (G.c f5245)
        have f5510 : G.Pos (G.R (G.R d)) (G.R (G.R w)) y := G.gpm (G.d f5397) (G.d f5318) (G.c f1799) (G.d td.t2) (G.c f5245)
        have f5511 : G.Pos (G.R (G.R e)) (G.R (G.R b)) y := G.gpm (G.d f5398) (G.d f5313) (G.c f1839) (G.d te.t2) (G.c f5246)
        have f5512 : G.Pos (G.R (G.R e)) (G.R (G.R w)) y := G.gpm (G.d f5398) (G.d f5319) (G.c f1840) (G.d te.t2) (G.c f5246)
        have f5526 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.gpp (G.c f5500) (G.c f774) f5253 f1213 (G.d f986)
        have f5649 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f5302 f1257 (G.d ta.t0) f5287
        have f5650 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 f5305 f1379 (G.d ta.t0) f5287
        have f5655 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d td.t2) (G.d f1482) (G.c f5649) f5508 (G.d f5302)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), f5649, (G.d f1631), (G.d f1666), (G.c f1356), f5650, (G.c f1800), (G.c f1447), (G.d f5396), (G.c f1213), f5501, f5500, (G.d f1636), (G.d f1635), (G.c f1487), f5655, (G.c f1799), (G.c f1790), (G.d f5397), (G.c f1519), f5510, f5509, (G.c f1840), (G.c f1839), (G.d f5398), (G.c f1506), f5512, f5511, (G.c f1576), f5403, f5400, (G.d f5526)⟩
    have f2111 : G.Pos (G.R b) f (G.R (G.R y)) := G.rotP rfl (G.cube f).symm rfl g2110
    have f2112 : G.Pos b u (G.R y) := G.gpq (G.c ruf.u2) g2005 g2110 (G.c f1733) (G.d f1767)
    have f2113 : G.Pos b v (G.R y) := G.gpq (G.c rvf.u2) g2005 g2110 (G.c f1779) (G.d f1767)
    have f2115 : G.Pos (G.R (G.R f)) (G.R y) d := G.gpp (G.c g2110) (G.c f1390) (G.c f2033) (G.d rdf.u2) (G.d f127)
    have f2118 : G.Pos (G.R (G.R b)) (G.R f) y := G.rotP rfl rfl (G.cube y).symm f2111
    have f2125 : G.Pos u (G.R y) v := G.gpq (G.d f2008) ruv.u0 (G.d f1759) (G.c f2112) (G.d f1733)
    have f2127 : G.Pos u (G.R y) w := G.gpq (G.d f2008) ruw.u0 (G.d f1772) (G.c f2112) (G.d f1733)
    have f2128 : G.Pos v (G.R y) w := G.gpq (G.d f2125) rvw.u0 (G.d buvw.u0) (G.c f2113) (G.d ruv.u0)
    have f2130 : G.Pos (G.R (G.R b)) (G.R (G.R u)) y := G.gpq (G.d f1448) f2017 f2118 (G.c f326) (G.c f513)
    have g2146 : G.Pos u v (G.R (G.R y)) := by
      rcases G.gp mu mv (G.memR (G.memR my)) (Dis.n00 disuv) (Dis.n02 disuy) (Dis.n02 disvy) with h | h
      · exact h
      · exfalso
        have f4902 : G.Pos (G.R u) y (G.R v) := G.rotP rfl (G.cube y).symm rfl h
        have f4932 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl f4902
        have f4933 : G.Pos (G.R u) (G.R a) y := G.gpn (G.c f2063) f313 f4902 (G.c f188) f310
        have f4935 : G.Pos (G.R u) y (G.R (G.R b)) := G.gpp f4902 (G.c f915) (G.c f2063) f909 f310
        have f4938 : G.Pos (G.R u) y (G.R (G.R w)) := G.gpp f4902 (G.c f1251) (G.c f2063) f622 f310
        have f4939 : G.Pos (G.R u) d y := G.gpn (G.c f2063) (G.d bduv.v1) f4902 (G.c f164) f310
        have f5046 : G.Pos (G.R (G.R u)) (G.R y) a := G.gpp f4932 (G.d f1014) (G.c f2029) (G.d f1669) f1724
        have f5047 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R y) := G.gpn f5046 (G.c f1671) f4932 (G.c f992) (G.d f1669)
        have f5051 : G.Pos (G.R (G.R u)) (G.R y) b := G.gpp f4932 (G.c f506) (G.c f2029) (G.d f1673) f1724
        have f5056 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp f4932 f1618 (G.c f2029) f1624 f1724
        have f5058 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp f4932 (G.d f1526) (G.c f2029) f1620 f1724
        have f5076 : G.Pos (G.R a) y (G.R (G.R b)) := G.gpp (G.c f4933) (G.c f946) (G.c h1876) f889 f188
        have f5079 : G.Pos (G.R a) y (G.R (G.R w)) := G.gpp (G.c f4933) (G.c f1256) (G.c h1876) (G.d f742) f188
        have f5090 : G.Pos y (G.R (G.R b)) d := G.gpp (G.c f4935) (G.c f1880) (G.c f5076) (G.d f4939) (G.d f4933)
        have f5096 : G.Pos y (G.R (G.R w)) d := G.gpp (G.c f4938) (G.c f1880) (G.c f5079) (G.d f4939) (G.d f4933)
        have f5118 : G.Pos (G.R (G.R b)) (G.R y) d := G.gpn (G.c f5090) f1901 (G.c f911) (G.d tb.t2) (G.d f4935)
        have f5128 : G.Pos (G.R (G.R w)) (G.R y) d := G.gpn (G.c f5096) (G.c f1910) (G.c f744) (G.d tw.t2) (G.d f4938)
        have f5157 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f5046) (G.d f1970) (G.c f1211) (G.d f799) f1887
        have f5158 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f5046) (G.d f1974) (G.c f1702) (G.d f799) f1887
        have f5159 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f5046) g1885 (G.d f1637) (G.d f799) f1887
        have f5163 : G.Pos (G.R y) a (G.R (G.R a)) := G.gpp (G.c f5046) (G.c ta.t2) (G.c ta.t0) (G.d f5047) (G.c tu.t2)
        have f5166 : G.Pos (G.R (G.R a)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f5047) f1254 (G.d f5163) f1711 f992
        have f5193 : G.Pos b (G.R (G.R b)) (G.R y) := G.gpq (G.c f1218) f2112 (G.d f5051) cu.c3 (G.c f1739)
        have f5199 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d g2005) (G.c f2085) (G.d f5193) (G.c f5056) (G.c f5051)
        have f5200 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R b)) := G.gpq (G.d g2089) (G.c f2085) (G.d f5193) (G.c f5058) (G.c f5051)
        have f5207 : G.Pos (G.R (G.R d)) (G.R y) a := G.gpm (G.d f1712) (G.d f5166) (G.d f5056) (G.c f1254) (G.d f1711)
        have f5208 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1613) f5207 (G.d f1482) (G.d f5056) (G.d f1712)
        have f5209 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpm (G.d f5056) (G.c f1704) (G.d f1626) f2007 (G.c f1618)
        have f5210 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f5056) (G.c f1687) (G.d f1629) f2007 (G.c f1618)
        have f5211 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.c f5207) (G.c f5058) (G.c f5046) (G.d f5208) (G.c f5056)
        have f5212 : G.Pos (G.R (G.R e)) (G.R (G.R w)) (G.R y) := G.gpm (G.d f5058) f1528 (G.d f1621) (G.c f2032) f1526
        have f5213 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f5058) (G.c f1821) (G.d f1622) (G.c f2032) f1526
        have f5217 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f5157) f1577 f5118 f1447 (G.d f918)
        have f5218 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f5158) (G.c f1612) f5128 f1800 (G.d f1289)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), (G.d f5207), (G.d f1631), (G.d f1666), (G.c f1356), (G.c f5211), (G.c f1800), (G.c f1447), f5159, (G.c f1213), f5158, f5157, (G.d f1636), (G.d f1635), (G.c f1487), f5208, (G.c f1799), (G.c f1790), f5210, (G.c f1519), f5209, (G.c f5199), (G.c f1840), (G.c f1839), f5213, (G.c f1506), f5212, (G.c f5200), (G.c f1576), (G.d f5218), (G.d f5217), (G.d f1957)⟩
    have f2147 : G.Pos (G.R u) (G.R v) y := G.rotP rfl rfl (G.cube y).symm g2146
    have f2152 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R y) := G.rotP rfl rfl rfl f2147
    have f2160 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R y) := G.gpp f1844 (G.c f2029) f1725 f2152 f1724
    have f2161 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R y) := G.gpp f1843 (G.c f2029) f1726 f2152 f1724
    have g2218 : G.Pos a (G.R y) (G.R a) := by
      rcases G.gp ma (G.memR ma) (G.memR my) (rne01 na) (Dis.n01 disay) (Dis.n11 disay) with h | h
      · exfalso
        have f4435 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.d h) (G.c tb.t2) (G.c ta.t0) (G.d f2028) (G.c ta.t1)
        have f4436 : G.Pos (G.R y) a (G.R (G.R u)) := G.gpp (G.d h) (G.c tu.t2) (G.c ta.t0) (G.d f2029) (G.c ta.t1)
        have f4438 : G.Pos (G.R y) a (G.R (G.R w)) := G.gpp (G.d h) (G.c tw.t2) (G.c ta.t0) (G.d f2031) (G.c ta.t1)
        have f4439 : G.Pos (G.R y) a (G.R (G.R d)) := G.gpp (G.d h) (G.c td.t2) (G.c ta.t0) (G.c f2007) (G.c ta.t1)
        have f4440 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.d h) (G.c te.t2) (G.c ta.t0) (G.d f2032) (G.c ta.t1)
        have f4441 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.d h) (G.c tf.t2) (G.c ta.t0) (G.d f2033) (G.c ta.t1)
        have f4628 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f4435) f1507 (G.c f2028) f1111 (G.d f946)
        have f4629 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f4435) f1500 (G.c f2028) f1356 (G.d f946)
        have f4630 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f4435) f1606 (G.c f2028) f1447 (G.d f946)
        have f4648 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f4436) f1618 (G.c f2029) f1712 (G.d f1014)
        have f4649 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f4436) (G.d f1526) (G.c f2029) (G.c f1630) (G.d f1014)
        have f4669 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R w)) := G.gpq f4439 (G.d f2160) f4438 (G.c f4648) f4436
        have f4670 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R w)) := G.gpq f4440 (G.d f2160) f4438 (G.c f4649) f4436
        have f4672 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R f)) := G.gpq f4439 (G.d f2161) f4441 (G.c f4648) f4436
        have f4673 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R f)) := G.gpq f4440 (G.d f2161) f4441 (G.c f4649) f4436
        have f4689 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f4438) (G.d f1686) (G.c f2031) f1800 (G.d f1256)
        have f4705 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2007 (G.d f1482) (G.d f4439) (G.c f1529) (G.d f1257)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), (G.c f4439), (G.d f1631), (G.d f1666), (G.c f1356), (G.c f4440), (G.c f1800), (G.c f1447), (G.c f4441), (G.c f1213), (G.c f4438), (G.c f4435), (G.d f1636), (G.d f1635), (G.c f1487), f4705, (G.c f1799), (G.c f1790), (G.c f4672), (G.c f1519), (G.c f4669), (G.d f4628), (G.c f1840), (G.c f1839), (G.c f4673), (G.c f1506), (G.c f4670), (G.d f4629), (G.c f1576), (G.d f4689), (G.d f4630), (G.d f1957)⟩
      · exact h
    have f2219 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl g2218
    have f2221 : G.Pos (G.R (G.R a)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f2219
    have g2224 : G.Pos a (G.R a) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR ma) (G.memR (G.memR my)) (rne01 na) (Dis.n02 disay) (Dis.n12 disay) with h | h
      · exact h
      · exfalso
        have f4199 : G.Pos (G.R a) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl h
        have f4222 : G.Pos (G.R (G.R a)) (G.R y) a := G.rotP rfl rfl (G.cube a).symm f4199
        have f4294 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f4222) f946 (G.d f888) g2218 (G.d f163)
        have f4296 : G.Pos a (G.R (G.R u)) (G.R y) := G.gpm (G.d f4222) f1014 (G.d f992) g2218 (G.d f163)
        have f4300 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f4222) f1256 (G.d f1107) g2218 (G.d f163)
        have f4302 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f4222) f1257 (G.d f1254) g2218 (G.d f163)
        have f4304 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f4222) f1379 (G.d f1375) g2218 (G.d f163)
        have f4306 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f4222) f1377 (G.d f1479) g2218 (G.d f163)
        have f4383 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f4294) f1507 (G.c f2028) f1111 (G.d f946)
        have f4385 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f4294) f1500 (G.c f2028) f1356 (G.d f946)
        have f4387 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f4294) f1606 (G.c f2028) f1447 (G.d f946)
        have f4398 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f4296) f1618 (G.c f2029) f1712 (G.d f1014)
        have f4399 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f4296) (G.d f1526) (G.c f2029) (G.c f1630) (G.d f1014)
        have f4403 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R w)) := G.gpq (G.d f4302) (G.d f2160) (G.d f4300) (G.c f4398) (G.d f4296)
        have f4404 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R w)) := G.gpq (G.d f4304) (G.d f2160) (G.d f4300) (G.c f4399) (G.d f4296)
        have f4405 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f4302) (G.d f2161) (G.d f4306) (G.c f4398) (G.d f4296)
        have f4406 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.d f4304) (G.d f2161) (G.d f4306) (G.c f4399) (G.d f4296)
        have f4408 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f4300) (G.d f1686) (G.c f2031) f1800 (G.d f1256)
        have f4410 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2007 (G.d f1482) (G.c f4302) (G.c f1529) (G.d f1257)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), f4302, (G.d f1631), (G.d f1666), (G.c f1356), f4304, (G.c f1800), (G.c f1447), f4306, (G.c f1213), f4300, f4294, (G.d f1636), (G.d f1635), (G.c f1487), f4410, (G.c f1799), (G.c f1790), (G.c f4405), (G.c f1519), (G.c f4403), (G.d f4383), (G.c f1840), (G.c f1839), (G.c f4406), (G.c f1506), (G.c f4404), (G.d f4385), (G.c f1576), (G.d f4408), (G.d f4387), (G.d f1957)⟩
    have f2225 : G.Pos (G.R a) (G.R (G.R a)) y := G.rotP rfl rfl (G.cube y).symm g2224
    have f2226 : G.Pos a b (G.R (G.R y)) := G.gpp hab.t1 (G.c f1878) f1030 g2224 (G.d f163)
    have f2227 : G.Pos a u (G.R (G.R y)) := G.gpp cu.c2 (G.c f1878) f947 g2224 (G.d f163)
    have f2228 : G.Pos a v (G.R (G.R y)) := G.gpp cv.c2 (G.c f1878) f1015 g2224 (G.d f163)
    have f2229 : G.Pos a w (G.R (G.R y)) := G.gpp cw.c2 (G.c f1878) f1031 g2224 (G.d f163)
    have f2230 : G.Pos a d (G.R (G.R y)) := G.gpp cd.d3 (G.c f1878) f948 g2224 (G.d f163)
    have f2241 : G.Pos (G.R (G.R a)) a (G.R y) := G.rotP rfl (G.cube a).symm rfl f2225
    have f2246 : G.Pos (G.R a) (G.R d) y := G.gpp f162 (G.c h1876) f191 f2225 f163
    have f2249 : G.Pos (G.R (G.R a)) y b := G.gpp f2221 (G.c f84) (G.c f2225) (G.d f1030) (G.c f163)
    have f2257 : G.Pos b a (G.R y) := G.gpm f2112 (G.c f2226) (G.c cu.c1) (G.d f802) f2076
    have f2258 : G.Pos a (G.R y) u := G.gpp (G.c f2257) f2227 (G.d f799) cu.c1 f2226
    have f2259 : G.Pos a (G.R y) d := G.gpp f2258 f2230 (G.d f799) ldu.u0 f2227
    have f2261 : G.Pos a (G.R y) v := G.gpp (G.c f2257) f2228 (G.d f799) cv.c1 f2226
    have f2262 : G.Pos a (G.R y) w := G.gpp (G.c f2257) f2229 (G.d f799) cw.c1 f2226
    have f2272 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R y) := G.gpp f888 (G.c f1877) f879 f2241 (G.c f163)
    have f2275 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R y) := G.gpp f1107 (G.c f1877) f1108 f2241 (G.c f163)
    have f2286 : G.Pos (G.R (G.R b)) (G.R (G.R a)) y := G.gpm f2130 (G.c f2272) f904 (G.d tb.t2) f2085
    have f2291 : G.Pos (G.R (G.R a)) y (G.R (G.R w)) := G.gpp (G.c f2286) f2275 (G.d ta.t2) f1096 f2272
    have g2293 : G.Pos a (G.R (G.R d)) y := by
      rcases G.gp ma (G.memR (G.memR md)) my (Dis.n02 disad) (Dis.n00 disay) (Dis.n20 disdy) with h | h
      · exact h
      · exfalso
        have f3741 : G.Pos (G.R a) (G.R y) d := G.rotP rfl rfl (G.cube d).symm h
        have f3742 : G.Pos a b y := G.gpp hab.t1 h (G.c f1605) h1876 f1257
        have f3743 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1111) f946 h f1257
        have f3745 : G.Pos a y (G.R (G.R u)) := G.gpq h1876 (G.c f1712) f1014 h f1257
        have f3749 : G.Pos a y (G.R (G.R w)) := G.gpq h1876 (G.d f1751) f1256 h f1257
        have f3752 : G.Pos a y (G.R (G.R e)) := G.gpq h1876 (G.c f1482) f1379 h f1257
        have f3754 : G.Pos a y (G.R (G.R f)) := G.gpq h1876 (G.d f1752) f1377 h f1257
        have f3755 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d ta.t0) f1257 h g2218 h1876
        have f3793 : G.Pos d (G.R (G.R b)) (G.R y) := G.gpq (G.d f1114) (G.d f2259) (G.d f3741) (G.c f918) (G.c cd.d3)
        have f3796 : G.Pos d (G.R (G.R u)) (G.R y) := G.gpq (G.d f1115) (G.d f2259) (G.d f3741) (G.c f960) (G.c cd.d3)
        have f3802 : G.Pos d (G.R (G.R w)) (G.R y) := G.gpq (G.d f1275) (G.d f2259) (G.d f3741) (G.c f1289) (G.c cd.d3)
        have f3809 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d ta.t0) (G.c f900) f3743 (G.c f2257) f3742
        have f3810 : G.Pos a (G.R (G.R u)) (G.R y) := G.gpm (G.d ta.t0) (G.d f1719) f3745 (G.c f2257) f3742
        have f3812 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d ta.t0) (G.d f92) f3749 (G.c f2257) f3742
        have f3813 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d ta.t0) (G.c f1524) f3752 (G.c f2257) f3742
        have f3814 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d ta.t0) (G.d f89) f3754 (G.c f2257) f3742
        have f3934 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpn f2007 (G.d f1111) (G.c f3755) (G.c f1507) (G.d f1257)
        have f3937 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpn f2007 f1751 (G.c f3755) (G.c f1704) (G.d f1257)
        have f3938 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2007 (G.d f1482) (G.c f3755) (G.c f1529) (G.d f1257)
        have f3939 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpn f2007 f1752 (G.c f3755) (G.c f1687) (G.d f1257)
        have f4093 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3809) f1509 (G.c f3793) f1356 (G.d f918)
        have f4094 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3809) f1577 (G.c f3793) f1447 (G.d f918)
        have f4095 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3810) (G.d f1542) (G.c f3796) (G.c f1630) (G.d f960)
        have f4097 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R w)) := G.gpq (G.c f2094) (G.d f2160) (G.d f3802) (G.c f4095) (G.d f3796)
        have f4098 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.c f2094) (G.d f2161) (G.c f2115) (G.c f4095) (G.d f3796)
        have f4099 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3812) (G.c f1612) (G.c f3802) f1800 (G.d f1289)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), f3755, (G.d f1631), (G.d f1666), (G.c f1356), f3813, (G.c f1800), (G.c f1447), f3814, (G.c f1213), f3812, f3809, (G.d f1636), (G.d f1635), (G.c f1487), f3938, (G.c f1799), (G.c f1790), f3939, (G.c f1519), f3937, f3934, (G.c f1840), (G.c f1839), (G.c f4098), (G.c f1506), (G.c f4097), (G.d f4093), (G.c f1576), (G.d f4099), (G.d f4094), (G.d f1957)⟩
    have g2296 : G.Pos a (G.R y) (G.R (G.R d)) := by
      rcases G.gp ma (G.memR (G.memR md)) (G.memR my) (Dis.n02 disad) (Dis.n01 disay) (Dis.n21 disdy) with h | h
      · exfalso
        have f3578 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm h f946 (G.c f1111) g2218 f1257
        have f3579 : G.Pos a (G.R (G.R u)) (G.R y) := G.gpm h f1014 (G.c f1712) g2218 f1257
        have f3581 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm h f1256 (G.d f1751) g2218 f1257
        have f3582 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm h f1379 (G.c f1482) g2218 f1257
        have f3583 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm h f1377 (G.d f1752) g2218 f1257
        have f3584 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpn f2007 (G.d f1111) (G.c h) (G.c f1507) (G.d f1257)
        have f3587 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpn f2007 f1751 (G.c h) (G.c f1704) (G.d f1257)
        have f3588 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2007 (G.d f1482) (G.c h) (G.c f1529) (G.d f1257)
        have f3589 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpn f2007 f1752 (G.c h) (G.c f1687) (G.d f1257)
        have f3609 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3578) f1500 (G.c f2028) f1356 (G.d f946)
        have f3611 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3578) f1606 (G.c f2028) f1447 (G.d f946)
        have f3639 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3579) (G.d f1526) (G.c f2029) (G.c f1630) (G.d f1014)
        have f3641 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R w)) := G.gpq (G.d f3582) (G.d f2160) (G.d f3581) (G.c f3639) (G.d f3579)
        have f3642 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.d f3582) (G.d f2161) (G.d f3583) (G.c f3639) (G.d f3579)
        have f3643 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3581) (G.d f1686) (G.c f2031) f1800 (G.d f1256)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), h, (G.d f1631), (G.d f1666), (G.c f1356), f3582, (G.c f1800), (G.c f1447), f3583, (G.c f1213), f3581, f3578, (G.d f1636), (G.d f1635), (G.c f1487), f3588, (G.c f1799), (G.c f1790), f3589, (G.c f1519), f3587, f3584, (G.c f1840), (G.c f1839), (G.c f3642), (G.c f1506), (G.c f3641), (G.d f3609), (G.c f1576), (G.d f3643), (G.d f3611), (G.d f1957)⟩
      · exact h
    have f2297 : G.Pos (G.R a) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm g2296
    have f2298 : G.Pos (G.R (G.R a)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f2297
    have g2299 : G.Pos a (G.R (G.R e)) y := by
      rcases G.gp ma (G.memR (G.memR me)) my (Dis.n02 disae) (Dis.n00 disay) (Dis.n20 disey) with h | h
      · exact h
      · exfalso
        have f3126 : G.Pos a b y := G.gpp hab.t1 h (G.c f1524) h1876 f1379
        have f3127 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1356) f946 h f1379
        have f3198 : G.Pos y (G.R (G.R b)) b := G.gpp (G.c f3127) (G.c f2249) (G.d f2286) (G.d f3126) (G.c f2221)
        have f3215 : G.Pos (G.R (G.R b)) (G.R a) y := G.gpq (G.d f946) f2286 (G.d f3127) (G.c f879) (G.c f888)
        exact G.no7 ma mb (G.memR ma) (G.memR md) (G.memR (G.memR ma)) my (G.memR (G.memR mb))
          ⟨hab.t1, f1032, f1030, f3126, (G.c f900), (G.d f191), (G.d f163), h1876, f946, (G.c f896), (G.d f2040), (G.c f1210), (G.d f2221), (G.d f888), f3127, (G.d f291), (G.d f84), (G.c f1980), (G.d f994), (G.d f354), g1996, f1157, (G.d f2249), (G.d f1145), (G.d f3198), f162, f2246, (G.d f352), f2225, (G.d f879), (G.c f3215), (G.d f2298), f355, (G.c f2017), (G.c f2286)⟩
    have g2305 : G.Pos a (G.R (G.R f)) y := by
      rcases G.gp ma (G.memR (G.memR mf)) my (Dis.n02 disaf) (Dis.n00 disay) (Dis.n20 disfy) with h | h
      · exact h
      · exfalso
        have f2794 : G.Pos a b y := G.gpp hab.t1 h (G.d f89) h1876 f1377
        have f2795 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1447) f946 h f1377
        have f2857 : G.Pos y (G.R (G.R b)) b := G.gpp (G.c f2795) (G.c f2249) (G.d f2286) (G.d f2794) (G.c f2221)
        have f2883 : G.Pos (G.R (G.R b)) (G.R a) y := G.gpq (G.d f946) f2286 (G.d f2795) (G.c f879) (G.c f888)
        exact G.no7 ma mb (G.memR ma) (G.memR md) (G.memR (G.memR ma)) my (G.memR (G.memR mb))
          ⟨hab.t1, f1032, f1030, f2794, (G.c f900), (G.d f191), (G.d f163), h1876, f946, (G.c f896), (G.d f2040), (G.c f1210), (G.d f2221), (G.d f888), f2795, (G.d f291), (G.d f84), (G.c f1980), (G.d f994), (G.d f354), g1996, f1157, (G.d f2249), (G.d f1145), (G.d f2857), f162, f2246, (G.d f352), f2225, (G.d f879), (G.c f2883), (G.d f2298), f355, (G.c f2017), (G.c f2286)⟩
    have g2323 : G.Pos b (G.R y) (G.R b) := by
      rcases G.gp mb (G.memR mb) (G.memR my) (rne01 nb) (Dis.n01 disby) (Dis.n11 disby) with h | h
      · exfalso
        have f2607 : G.Pos b w (G.R y) := G.gpq f1013 f2257 h (G.c cw.c1) f14
        exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f2257), f2262, f2261, f2258, g2296, cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f2607), (G.d f2113), (G.d f2112), (G.d g2005), (G.c f2128), (G.c f2127), (G.c f2010), (G.c f2125), (G.c f2009), (G.c f2008), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩
      · exact h
    have f2324 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl g2323
    have f2336 : G.Pos (G.R (G.R b)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f2324
    have f2375 : G.Pos b (G.R (G.R w)) y := G.gpq f125 (G.d f2336) (G.c f1980) (G.c f1220) (G.d f994)
    have f2377 : G.Pos (G.R (G.R b)) y a := G.gpn (G.c f888) f2336 f900 f2286 (G.c f1145)
    have f2381 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f2377 f1205 f2336 f1111 f900
    have f2382 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f2377 f1371 f2336 f1356 f900
    have f2383 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f2377 f1459 f2336 f1447 f900
    have f2419 : G.Pos (G.R (G.R w)) y a := G.gpn (G.c f1107) (G.c f2375) (G.c f92) (G.d f2291) (G.c f1147)
    have f2423 : G.Pos (G.R (G.R w)) y (G.R (G.R d)) := G.gpp f2419 f1707 (G.c f2375) (G.c f1751) (G.c f92)
    have f2424 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp f2419 (G.d f1532) (G.c f2375) (G.c f1666) (G.c f92)
    have f2425 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp f2419 (G.d f1793) (G.c f2375) f1800 (G.c f92)
    have f2431 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.c f1487) (G.c g2293) (G.d f1482) (G.d f2381) (G.d f1111)
    have f2432 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpp (G.c f1790) (G.c g2293) f1752 (G.d f2381) (G.d f1111)
    have f2433 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpp (G.c f1839) (G.c g2299) f1631 (G.d f2382) (G.d f1356)
    rcases G.gp mb mw (G.memR my) (Dis.n00 disbw) (Dis.n01 disby) (Dis.n01 diswy) with h | h
    · exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
        ⟨(G.c f2257), f2262, f2261, f2258, g2296, cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d h), (G.d f2113), (G.d f2112), (G.d g2005), (G.c f2128), (G.c f2127), (G.c f2010), (G.c f2125), (G.c f2009), (G.c f2008), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩
    · have f2600 : G.Pos (G.R b) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl h
      have f2601 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f2600
      exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
        ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), g2293, (G.d f1631), (G.d f1666), (G.c f1356), g2299, (G.c f1800), (G.c f1447), g2305, (G.c f1213), (G.d f2419), (G.d f2377), (G.d f1636), (G.d f1635), (G.c f1487), f2431, (G.c f1799), (G.c f1790), f2432, (G.c f1519), (G.d f2423), (G.d f2381), (G.c f1840), (G.c f1839), f2433, (G.c f1506), (G.d f2424), (G.d f2382), (G.c f1576), (G.d f2425), (G.d f2383), (G.d f2601)⟩
  · have h10401 := h
    have f10402 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl h10401
    have f10403 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f10402
    have g10404 : G.Pos a y b := by
      rcases G.gp ma mb my (Dis.n00 disab) (Dis.n00 disay) (Dis.n00 disby) with h | h
      · exfalso
        have f16065 : G.Pos (G.R a) (G.R b) (G.R y) := G.rotP rfl rfl rfl h
        have f16066 : G.Pos a y (G.R (G.R a)) := G.gpq h (G.d f163) f1030 h10401 hab.t1
        have f16068 : G.Pos a y (G.R (G.R b)) := G.gpq h f946 (G.c f900) h10401 hab.t1
        have f16074 : G.Pos a y (G.R (G.R w)) := G.gpq h f1256 (G.d f92) h10401 hab.t1
        have f16076 : G.Pos a y (G.R (G.R d)) := G.gpq h f1257 (G.c f1605) h10401 hab.t1
        have f16078 : G.Pos a y (G.R (G.R e)) := G.gpq h f1379 (G.c f1524) h10401 hab.t1
        have f16080 : G.Pos a y (G.R (G.R f)) := G.gpq h f1377 (G.d f89) h10401 hab.t1
        have f16086 : G.Pos y (G.R (G.R b)) b := G.gpq tb.t2 (G.d h) tb.t0 (G.c f16068) ta.t0
        have f16092 : G.Pos y (G.R (G.R w)) b := G.gpq tw.t2 (G.d h) tb.t0 (G.c f16074) ta.t0
        have f16094 : G.Pos y (G.R (G.R d)) b := G.gpq td.t2 (G.d h) tb.t0 (G.c f16076) ta.t0
        have f16096 : G.Pos y (G.R (G.R e)) b := G.gpq te.t2 (G.d h) tb.t0 (G.c f16078) ta.t0
        have f16100 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R y)) := G.rotP rfl rfl rfl f16065
        have f16135 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10403) f16068 (G.d f888) (G.d f1853) f16066
        have f16138 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f10403) f16074 (G.d f1107) (G.d f1853) f16066
        have f16139 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10403) f16076 (G.d f1254) (G.d f1853) f16066
        have f16140 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10403) f16078 (G.d f1375) (G.d f1853) f16066
        have f16141 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10403) f16080 (G.d f1479) (G.d f1853) f16066
        have f16164 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.gpq f1111 (G.c f16086) (G.d f16068) f1205 f900
        have f16165 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1356 (G.c f16086) (G.d f16068) f1371 f900
        have f16166 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f1447 (G.c f16086) (G.d f16068) f1459 f900
        have f16171 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f16135) f16164 (G.d f1855) f1111 (G.d f16068)
        have f16172 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f16135) f16165 (G.d f1855) f1356 (G.d f16068)
        have f16173 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f16135) f16166 (G.d f1855) f1447 (G.d f16068)
        have f16210 : G.Pos (G.R (G.R w)) (G.R (G.R d)) y := G.gpq (G.c f1751) (G.c f16092) (G.d f16074) f1707 (G.c f92)
        have f16211 : G.Pos (G.R (G.R w)) (G.R (G.R e)) y := G.gpq (G.c f1666) (G.c f16092) (G.d f16074) (G.d f1532) (G.c f92)
        have f16212 : G.Pos (G.R (G.R w)) (G.R (G.R f)) y := G.gpq f1800 (G.c f16092) (G.d f16074) (G.d f1793) (G.c f92)
        have f16217 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f16138) f16210 (G.d f1864) (G.c f1751) (G.d f16074)
        have f16218 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f16138) f16211 (G.d f1864) (G.c f1666) (G.d f16074)
        have f16219 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f16138) f16212 (G.d f1864) f1800 (G.d f16074)
        have f16223 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpm f1488 (G.d f16076) (G.c f16094) (G.d f1482) f1605
        have f16224 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpm (G.c f1767) (G.d f16076) (G.c f16094) f1752 f1605
        have f16226 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.d f1867) (G.d f1482) (G.c f16139) f16223 (G.d f16076)
        have f16227 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1867) f1752 (G.c f16139) f16224 (G.d f16076)
        have f16231 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm (G.c f1822) (G.d f16078) (G.c f16096) f1631 f1524
        have f16233 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1870) f1631 (G.c f16140) f16231 (G.d f16078)
        have f16297 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f16135) (G.c f1096) (G.c f16100) f1213 (G.c f888)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), f16139, (G.d f1631), (G.d f1666), (G.c f1356), f16140, (G.c f1800), (G.c f1447), f16141, (G.c f1213), f16138, f16135, (G.d f1636), (G.d f1635), (G.c f1487), f16226, (G.c f1799), (G.c f1790), f16227, (G.c f1519), (G.d f16217), (G.d f16171), (G.c f1840), (G.c f1839), f16233, (G.c f1506), (G.d f16218), (G.d f16172), (G.c f1576), (G.d f16219), (G.d f16173), (G.d f16297)⟩
      · exact h
    have f10405 : G.Pos (G.R a) (G.R y) (G.R b) := G.rotP rfl rfl rfl g10404
    have f10406 : G.Pos a y u := G.gpp g10404 cu.c2 h10401 cu.c1 hab.t1
    have f10407 : G.Pos a y v := G.gpp g10404 cv.c2 h10401 cv.c1 hab.t1
    have f10408 : G.Pos a y w := G.gpp g10404 cw.c2 h10401 cw.c1 hab.t1
    have f10412 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl f10405
    have f10416 : G.Pos (G.R a) (G.R y) (G.R d) := G.gpp f10405 f162 f10402 (G.c f253) f72
    have f10417 : G.Pos (G.R a) (G.R y) (G.R e) := G.gpp f10405 f187 f10402 (G.d f234) f72
    have f10418 : G.Pos (G.R a) (G.R y) (G.R f) := G.gpp f10405 f211 f10402 (G.d f517) f72
    have f10419 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R u)) := G.gpp f10412 f992 f10403 (G.d f904) f888
    have f10421 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp f10412 f1107 f10403 f1096 f888
    have f10422 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f10412 f1254 f10403 f1584 f888
    have f10423 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f10412 f1375 f10403 (G.d f1499) f888
    have g10425 : G.Pos a (G.R d) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR md) (G.memR (G.memR my)) (Dis.n01 disad) (Dis.n02 disay) (Dis.n12 disdy) with h | h
      · exact h
      · exfalso
        have f15466 : G.Pos (G.R a) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl h
        have f15467 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f163) h (G.d f191) (G.d f10403) (G.c f896)
        have f15474 : G.Pos a y (G.R d) := G.gpq (G.d f1853) (G.d f191) h h10401 f15467
        have f15476 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10403) (G.c f1210) (G.d f888) h (G.c f896)
        have f15478 : G.Pos a (G.R (G.R u)) (G.R (G.R y)) := G.gpm (G.d f10403) f1259 (G.d f992) h (G.c f896)
        have f15482 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f10403) f1267 (G.d f1107) h (G.c f896)
        have f15484 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10403) f1271 (G.d f1254) h (G.c f896)
        have f15486 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10403) (G.d f1338) (G.d f1375) h (G.c f896)
        have f15488 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10403) (G.d f1333) (G.d f1479) h (G.c f896)
        have f15489 : G.Pos a (G.R d) (G.R y) := G.gpm (G.d ta.t0) h f15474 (G.d f799) (G.d f1853)
        have f15490 : G.Pos (G.R d) (G.R (G.R y)) (G.R a) := G.gpm (G.c f191) (G.d f812) (G.d h) (G.d f10416) (G.c f15489)
        have f15492 : G.Pos (G.R (G.R y)) (G.R d) (G.R (G.R b)) := G.gpq f1869 (G.d f15476) f1855 (G.c h) f1853
        have f15493 : G.Pos (G.R (G.R y)) (G.R d) (G.R (G.R u)) := G.gpq f1869 (G.d f15478) f1858 (G.c h) f1853
        have f15514 : G.Pos (G.R a) y (G.R d) := G.gpn f191 f15466 (G.d f844) (G.d h10401) (G.c f1257)
        have f15522 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f15490) f15466 (G.d f844) (G.d f1854) f15514
        have f15544 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f352) (G.d f15467) (G.d f15490) (G.c f946) f191
        have f15546 : G.Pos (G.R a) (G.R (G.R u)) (G.R (G.R y)) := G.gpq (G.d f478) (G.d f15467) (G.d f15490) (G.c f1014) f191
        have f15550 : G.Pos (G.R a) (G.R (G.R w)) (G.R (G.R y)) := G.gpq f1135 (G.d f15467) (G.d f15490) (G.c f1256) f191
        have f15647 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15476) f1507 (G.c f15544) f1111 (G.d f946)
        have f15649 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15476) f1500 (G.c f15544) f1356 (G.d f946)
        have f15651 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15476) f1606 (G.c f15544) f1447 (G.d f946)
        have f15657 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f15476) (G.c f557) (G.d f15492) f1213 f1210
        have f15701 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15478) f1618 (G.c f15546) f1712 (G.d f1014)
        have f15702 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15478) (G.d f1526) (G.c f15546) (G.c f1630) (G.d f1014)
        have f15705 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R y)) := G.gpn (G.d f15493) (G.d f1669) (G.c f15478) (G.d f384) (G.d f1259)
        have f15706 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp f1843 (G.c f15478) f1637 f15705 (G.d f1669)
        have f15707 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R y)) := G.gpn (G.d f15493) (G.d f1702) (G.c f15478) (G.d f424) (G.d f1259)
        have f15710 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R w)) := G.gpq (G.d f15484) (G.d f15707) (G.d f15482) (G.c f15701) (G.d f15478)
        have f15711 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R (G.R w)) := G.gpq (G.d f15486) (G.d f15707) (G.d f15482) (G.c f15702) (G.d f15478)
        have f15712 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f15484) (G.d f15706) (G.d f15488) (G.c f15701) (G.d f15478)
        have f15713 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.d f15486) (G.d f15706) (G.d f15488) (G.c f15702) (G.d f15478)
        have f15727 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15482) (G.d f1686) (G.c f15550) f1800 (G.d f1256)
        have f15731 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.c f15522) (G.d f1482) (G.c f15484) (G.c f1529) (G.d f1257)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), f15484, (G.d f1631), (G.d f1666), (G.c f1356), f15486, (G.c f1800), (G.c f1447), f15488, (G.c f1213), f15482, f15476, (G.d f1636), (G.d f1635), (G.c f1487), f15731, (G.c f1799), (G.c f1790), (G.c f15712), (G.c f1519), (G.c f15710), (G.d f15647), (G.c f1840), (G.c f1839), (G.c f15713), (G.c f1506), (G.c f15711), (G.d f15649), (G.c f1576), (G.d f15727), (G.d f15651), (G.d f15657)⟩
    have f10426 : G.Pos (G.R a) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm g10425
    have g10428 : G.Pos a (G.R e) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR me) (G.memR (G.memR my)) (Dis.n01 disae) (Dis.n02 disay) (Dis.n12 disey) with h | h
      · exact h
      · exfalso
        have f14871 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f163) h (G.d f192) (G.d f10403) (G.c f897)
        have f14877 : G.Pos a y (G.R e) := G.gpq (G.d f1853) (G.d f192) h h10401 f14871
        have f14879 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10403) (G.c f1214) (G.d f888) h (G.c f897)
        have f14881 : G.Pos a (G.R (G.R u)) (G.R (G.R y)) := G.gpm (G.d f10403) f1260 (G.d f992) h (G.c f897)
        have f14885 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f10403) f1268 (G.d f1107) h (G.c f897)
        have f14887 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10403) f1272 (G.d f1254) h (G.c f897)
        have f14889 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10403) f1386 (G.d f1375) h (G.c f897)
        have f14891 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10403) (G.d f1344) (G.d f1479) h (G.c f897)
        have f14892 : G.Pos a (G.R e) (G.R y) := G.gpm (G.d ta.t0) h f14877 (G.d f799) (G.d f1853)
        have f14893 : G.Pos (G.R e) (G.R (G.R y)) (G.R a) := G.gpm (G.c f192) (G.d f815) (G.d h) (G.d f10417) (G.c f14892)
        have f14895 : G.Pos (G.R (G.R y)) (G.R e) (G.R (G.R b)) := G.gpq f1872 (G.d f14879) f1855 (G.c h) f1853
        have f14896 : G.Pos (G.R (G.R y)) (G.R e) (G.R (G.R u)) := G.gpq f1872 (G.d f14881) f1858 (G.c h) f1853
        have f14946 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f651) (G.d f14871) (G.d f14893) (G.c f946) f192
        have f14948 : G.Pos (G.R a) (G.R (G.R u)) (G.R (G.R y)) := G.gpq f508 (G.d f14871) (G.d f14893) (G.c f1014) f192
        have f14952 : G.Pos (G.R a) (G.R (G.R w)) (G.R (G.R y)) := G.gpq (G.d f702) (G.d f14871) (G.d f14893) (G.c f1256) f192
        have f14954 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f215 (G.d f14871) (G.d f14893) (G.c f1257) f192
        have f15044 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14879) f1507 (G.c f14946) f1111 (G.d f946)
        have f15046 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14879) f1500 (G.c f14946) f1356 (G.d f946)
        have f15048 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14879) f1606 (G.c f14946) f1447 (G.d f946)
        have f15054 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f14879) (G.c f691) (G.d f14895) f1213 f1214
        have f15098 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14881) f1618 (G.c f14948) f1712 (G.d f1014)
        have f15099 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14881) (G.d f1526) (G.c f14948) (G.c f1630) (G.d f1014)
        have f15102 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R y)) := G.gpn (G.d f14896) (G.d f1669) (G.c f14881) (G.d f621) (G.d f1260)
        have f15103 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp f1843 (G.c f14881) f1637 f15102 (G.d f1669)
        have f15104 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R y)) := G.gpn (G.d f14896) (G.d f1702) (G.c f14881) (G.d f637) (G.d f1260)
        have f15107 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R w)) := G.gpq (G.d f14887) (G.d f15104) (G.d f14885) (G.c f15098) (G.d f14881)
        have f15108 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R (G.R w)) := G.gpq (G.d f14889) (G.d f15104) (G.d f14885) (G.c f15099) (G.d f14881)
        have f15109 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f14887) (G.d f15103) (G.d f14891) (G.c f15098) (G.d f14881)
        have f15110 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.d f14889) (G.d f15103) (G.d f14891) (G.c f15099) (G.d f14881)
        have f15126 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14885) (G.d f1686) (G.c f14952) f1800 (G.d f1256)
        have f15131 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.c f14954) (G.d f1482) (G.c f14887) (G.c f1529) (G.d f1257)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), f14887, (G.d f1631), (G.d f1666), (G.c f1356), f14889, (G.c f1800), (G.c f1447), f14891, (G.c f1213), f14885, f14879, (G.d f1636), (G.d f1635), (G.c f1487), f15131, (G.c f1799), (G.c f1790), (G.c f15109), (G.c f1519), (G.c f15107), (G.d f15044), (G.c f1840), (G.c f1839), (G.c f15110), (G.c f1506), (G.c f15108), (G.d f15046), (G.c f1576), (G.d f15126), (G.d f15048), (G.d f15054)⟩
    have f10429 : G.Pos (G.R a) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm g10428
    have g10431 : G.Pos a (G.R f) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disaf) (Dis.n02 disay) (Dis.n12 disfy) with h | h
      · exact h
      · exfalso
        have f14299 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f163) h (G.d f212) (G.d f10403) (G.c f898)
        have f14304 : G.Pos a y (G.R f) := G.gpq (G.d f1853) (G.d f212) h h10401 f14299
        have f14306 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10403) f986 (G.d f888) h (G.c f898)
        have f14312 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f10403) f1269 (G.d f1107) h (G.c f898)
        have f14314 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10403) f1273 (G.d f1254) h (G.c f898)
        have f14316 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10403) f1387 (G.d f1375) h (G.c f898)
        have f14318 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10403) f1388 (G.d f1479) h (G.c f898)
        have f14319 : G.Pos a (G.R f) (G.R y) := G.gpm (G.d ta.t0) h f14304 (G.d f799) (G.d f1853)
        have f14320 : G.Pos (G.R f) (G.R (G.R y)) (G.R a) := G.gpm (G.c f212) (G.d f818) (G.d h) (G.d f10418) (G.c f14319)
        have f14322 : G.Pos (G.R (G.R y)) (G.R f) (G.R (G.R b)) := G.gpq f1875 (G.d f14306) f1855 (G.c h) f1853
        have f14372 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f865) (G.d f14299) (G.d f14320) (G.c f946) f212
        have f14378 : G.Pos (G.R a) (G.R (G.R w)) (G.R (G.R y)) := G.gpq (G.d f786) (G.d f14299) (G.d f14320) (G.c f1256) f212
        have f14380 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f303 (G.d f14299) (G.d f14320) (G.c f1257) f212
        have f14382 : G.Pos (G.R a) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f436 (G.d f14299) (G.d f14320) (G.c f1379) f212
        have f14468 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14306) f1507 (G.c f14372) f1111 (G.d f946)
        have f14470 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14306) f1500 (G.c f14372) f1356 (G.d f946)
        have f14472 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14306) f1606 (G.c f14372) f1447 (G.d f946)
        have f14476 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f14306) (G.c f774) (G.d f14322) f1213 (G.d f986)
        have f14539 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14312) f1704 (G.c f14378) (G.c f1751) (G.d f1256)
        have f14540 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14312) (G.d f1528) (G.c f14378) (G.c f1666) (G.d f1256)
        have f14541 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14312) (G.d f1686) (G.c f14378) f1800 (G.d f1256)
        have f14547 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.c f14380) (G.d f1482) (G.c f14314) (G.c f1529) (G.d f1257)
        have f14548 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f14380) f1752 (G.c f14314) (G.c f1687) (G.d f1257)
        have f14553 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f14382) f1631 (G.c f14316) (G.c f1821) (G.d f1379)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), f14314, (G.d f1631), (G.d f1666), (G.c f1356), f14316, (G.c f1800), (G.c f1447), f14318, (G.c f1213), f14312, f14306, (G.d f1636), (G.d f1635), (G.c f1487), f14547, (G.c f1799), (G.c f1790), f14548, (G.c f1519), (G.d f14539), (G.d f14468), (G.c f1840), (G.c f1839), f14553, (G.c f1506), (G.d f14540), (G.d f14470), (G.c f1576), (G.d f14541), (G.d f14472), (G.d f14476)⟩
    have f10432 : G.Pos (G.R a) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm g10431
    have g10434 : G.Pos b u y := by
      rcases G.gp mb mu my (Dis.n00 disbu) (Dis.n00 disby) (Dis.n00 disuy) with h | h
      · exact h
      · exfalso
        have f13855 : G.Pos (G.R b) (G.R y) (G.R u) := G.rotP rfl rfl rfl h
        have f13856 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h (G.d f67) (G.d g10404) (G.c cu.c1)
        have f13857 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1030) h f1154 (G.d g10404) (G.c cu.c1)
        have f13859 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f900) h cu.c3 (G.d g10404) (G.c cu.c1)
        have f13867 : G.Pos b y (G.R (G.R w)) := G.gpn f92 h (G.c ruw.u2) (G.d g10404) (G.c cu.c1)
        have f13874 : G.Pos b y (G.R (G.R f)) := G.gpn f89 h (G.c ruf.u2) (G.d g10404) (G.c cu.c1)
        have f13877 : G.Pos u y (G.R (G.R a)) := G.gpm (G.d f1154) (G.d f10406) (G.d h) (G.c f947) (G.d cu.c1)
        have f13879 : G.Pos u y (G.R (G.R b)) := G.gpm (G.d cu.c3) (G.d f10406) (G.d h) (G.c f914) (G.d cu.c1)
        have f13885 : G.Pos u y (G.R (G.R w)) := G.gpm ruw.u2 (G.d f10406) (G.d h) f1470 (G.d cu.c1)
        have f13893 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl f13855
        have f13938 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f10432) (G.c g10404) (G.c h10401) (G.c f13874) (G.c f13856)
        have f13941 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g10404) ta.t0 (G.c f13857) tb.t0
        have f13956 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f1845 (G.d f13859) (G.d f13879) f1459 (G.c cu.c3)
        have f13998 : G.Pos (G.R (G.R w)) (G.R (G.R f)) y := G.gpq f1846 (G.d f13867) (G.d f13885) (G.d f1793) (G.d ruw.u2)
        have f13999 : G.Pos y (G.R (G.R w)) a := G.gpq tw.t2 (G.c g10404) ta.t0 (G.c f13867) tb.t0
        have f14022 : G.Pos (G.R (G.R f)) (G.R (G.R d)) y := G.gpq (G.c f1752) (G.d f13874) (G.c f13938) f1767 (G.c f89)
        have f14023 : G.Pos (G.R (G.R f)) (G.R (G.R e)) y := G.gpq (G.c f1631) (G.d f13874) (G.c f13938) f1822 (G.c f89)
        have f14024 : G.Pos (G.R (G.R f)) y (G.R (G.R a)) := G.gpq (G.d f13874) (G.c f1480) (G.c f1745) (G.c f10432) (G.d f127)
        have f14041 : G.Pos (G.R (G.R a)) (G.R (G.R y)) u := G.gpp f10403 (G.d f13877) (G.d f1852) (G.d f947) (G.c f13941)
        have f14049 : G.Pos (G.R (G.R a)) (G.R (G.R d)) y := G.gpq f1715 (G.d f13877) (G.d f14024) f1279 f1746
        have f14052 : G.Pos u (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f14041) f13879 (G.d f1163) (G.d f1859) f13877
        have f14055 : G.Pos u (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f14041) f13885 (G.d f1166) (G.d f1859) f13877
        have f14064 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14052) f13956 (G.d f1855) f1845 (G.d f13879)
        have f14094 : G.Pos (G.R (G.R w)) (G.R (G.R d)) y := G.gpq (G.c f1751) (G.d f13885) (G.c f13999) (G.c f1744) (G.c f1470)
        have f14095 : G.Pos (G.R (G.R w)) (G.R (G.R e)) y := G.gpq (G.c f1666) (G.d f13885) (G.c f13999) (G.c f1812) (G.c f1470)
        have f14099 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14055) f13998 (G.d f1864) f1846 (G.d f13885)
        have f14119 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f888) f13893 f1211 (G.d f10412) f904
        have f14125 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp f14119 f1460 f13893 f1213 f1211
        have f14127 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f14119 f1515 f13893 f1111 f1211
        have f14129 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f14119 f1502 f13893 f1356 f1211
        have f14257 : G.Pos a y (G.R (G.R d)) := G.gpp h10401 (G.d f1752) (G.d f13938) f1257 f1377
        have f14258 : G.Pos a y (G.R (G.R e)) := G.gpp h10401 (G.d f1631) (G.d f13938) f1379 f1377
        have f14259 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10403) (G.d f13938) (G.d f1479) (G.d f1853) (G.d f13941)
        have f14260 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm f14259 (G.d f13999) (G.c f1800) (G.d f1853) (G.d f13938)
        have f14261 : G.Pos (G.R (G.R f)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14259) f14022 (G.d f1873) (G.c f1752) (G.c f13938)
        have f14262 : G.Pos (G.R (G.R f)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14259) f14023 (G.d f1873) (G.c f1631) (G.c f13938)
        have f14266 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10403) f14257 (G.d f1254) (G.d f1853) (G.d f13941)
        have f14267 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10403) f14258 (G.d f1375) (G.d f1853) (G.d f13941)
        have f14270 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14260) f14094 (G.d f1864) (G.c f1751) (G.c f13999)
        have f14271 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14260) f14095 (G.d f1864) (G.c f1666) (G.c f13999)
        have f14272 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpn (G.d f1482) (G.c f14022) (G.d f1636) (G.d f14257) f1752
        have f14276 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10422) f14272 (G.d f1481) (G.d f1867) (G.c f14049)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), f14266, (G.d f1631), (G.d f1666), (G.c f1356), f14267, (G.c f1800), (G.c f1447), f14259, (G.c f1213), f14260, (G.d f14119), (G.d f1636), (G.d f1635), (G.c f1487), f14276, (G.c f1799), (G.c f1790), (G.d f14261), (G.c f1519), (G.d f14270), (G.d f14127), (G.c f1840), (G.c f1839), (G.d f14262), (G.c f1506), (G.d f14271), (G.d f14129), (G.c f1576), (G.d f14099), (G.d f14064), (G.d f14125)⟩
    have f10436 : G.Pos b (G.R (G.R d)) y := G.gpq (G.c f1733) (G.d g10404) g10434 (G.d f1605) (G.c cu.c1)
    have f10437 : G.Pos b (G.R (G.R e)) y := G.gpq (G.c f1807) (G.d g10404) g10434 (G.d f1524) (G.c cu.c1)
    have f10438 : G.Pos u y v := G.gpq (G.d f10406) ruv.u0 (G.d luv.u0) (G.c g10434) (G.d cu.c1)
    have f10439 : G.Pos u y w := G.gpq (G.d f10406) ruw.u0 (G.d luw.u0) (G.c g10434) (G.d cu.c1)
    have f10440 : G.Pos u (G.R (G.R d)) y := G.gpp (G.c ldu.u2) (G.c g10434) (G.d f1733) (G.d f10406) (G.d cu.c1)
    have f10441 : G.Pos u (G.R (G.R e)) y := G.gpp (G.c leu.u2) (G.c g10434) (G.d f1807) (G.d f10406) (G.d cu.c1)
    have f10451 : G.Pos (G.R (G.R d)) y v := G.gpp (G.c f10436) (G.d ldv.v2) (G.c f10426) f1779 (G.c f299)
    have f10452 : G.Pos (G.R (G.R d)) y w := G.gpp (G.c f10436) (G.d ldw.v2) (G.c f10426) f1802 (G.c f299)
    have g10488 : G.Pos b v y := by
      rcases G.gp mb mv my (Dis.n00 disbv) (Dis.n00 disby) (Dis.n00 disvy) with h | h
      · exact h
      · exfalso
        have f13394 : G.Pos (G.R b) (G.R y) (G.R v) := G.rotP rfl rfl rfl h
        have f13395 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h (G.d f68) (G.d g10404) (G.c cv.c1)
        have f13396 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1030) h f1155 (G.d g10404) (G.c cv.c1)
        have f13398 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f900) h cv.c3 (G.d g10404) (G.c cv.c1)
        have f13405 : G.Pos b y (G.R (G.R w)) := G.gpn f92 h (G.c rvw.u2) (G.d g10404) (G.c cv.c1)
        have f13412 : G.Pos b y (G.R (G.R f)) := G.gpn f89 h (G.c rvf.u2) (G.d g10404) (G.c cv.c1)
        have f13415 : G.Pos v y (G.R (G.R a)) := G.gpm (G.d f1155) (G.d f10407) (G.d h) (G.c f1015) (G.d cv.c1)
        have f13417 : G.Pos v y (G.R (G.R b)) := G.gpm (G.d cv.c3) (G.d f10407) (G.d h) (G.c f916) (G.d cv.c1)
        have f13423 : G.Pos v y (G.R (G.R w)) := G.gpm rvw.u2 (G.d f10407) (G.d h) f1477 (G.d cv.c1)
        have f13431 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl f13394
        have f13478 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f10432) (G.c g10404) (G.c h10401) (G.c f13412) (G.c f13395)
        have f13482 : G.Pos y (G.R (G.R f)) (G.R (G.R d)) := G.gpq (G.d f10432) (G.d f10436) (G.d f10426) (G.c f13412) (G.c f13395)
        have f13483 : G.Pos y (G.R (G.R f)) (G.R (G.R e)) := G.gpq (G.d f10432) (G.d f10437) (G.d f10429) (G.c f13412) (G.c f13395)
        have f13485 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g10404) ta.t0 (G.c f13396) tb.t0
        have f13487 : G.Pos y (G.R (G.R a)) (G.R (G.R d)) := G.gpq ta.t2 (G.d f10436) td.t2 (G.c f13396) tb.t0
        have f13503 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f1847 (G.d f13398) (G.d f13417) f1459 (G.c cv.c3)
        have f13548 : G.Pos (G.R (G.R w)) (G.R (G.R f)) y := G.gpq f1848 (G.d f13405) (G.d f13423) (G.d f1793) (G.d rvw.u2)
        have f13549 : G.Pos y (G.R (G.R w)) a := G.gpq tw.t2 (G.c g10404) ta.t0 (G.c f13405) tb.t0
        have f13551 : G.Pos y (G.R (G.R w)) (G.R (G.R d)) := G.gpq tw.t2 (G.d f10436) td.t2 (G.c f13405) tb.t0
        have f13552 : G.Pos y (G.R (G.R w)) (G.R (G.R e)) := G.gpq tw.t2 (G.d f10437) te.t2 (G.c f13405) tb.t0
        have f13615 : G.Pos (G.R (G.R a)) (G.R (G.R y)) v := G.gpp f10403 (G.d f13415) (G.d f1852) (G.d f1015) (G.c f13485)
        have f13623 : G.Pos v (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f13615) f13417 (G.d f1179) (G.d f1862) f13415
        have f13626 : G.Pos v (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f13615) f13423 (G.d f1182) (G.d f1862) f13415
        have f13633 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f13623) f13503 (G.d f1855) f1847 (G.d f13417)
        have f13658 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f13626) f13548 (G.d f1864) f1848 (G.d f13423)
        have f13668 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f888) f13431 f1212 (G.d f10412) f906
        have f13674 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp f13668 f1461 f13431 f1213 f1212
        have f13676 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f13668 f1517 f13431 f1111 f1212
        have f13678 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f13668 f1504 f13431 f1356 f1212
        have f13814 : G.Pos a y (G.R (G.R d)) := G.gpp h10401 (G.d f1752) (G.d f13478) f1257 f1377
        have f13815 : G.Pos a y (G.R (G.R e)) := G.gpp h10401 (G.d f1631) (G.d f13478) f1379 f1377
        have f13816 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10403) (G.d f13478) (G.d f1479) (G.d f1853) (G.d f13485)
        have f13817 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm f13816 (G.d f13549) (G.c f1800) (G.d f1853) (G.d f13478)
        have f13819 : G.Pos (G.R (G.R f)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f13816) (G.c f13482) (G.d f1873) (G.c f1752) (G.c f13478)
        have f13820 : G.Pos (G.R (G.R f)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f13816) (G.c f13483) (G.d f1873) (G.c f1631) (G.c f13478)
        have f13822 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpn (G.d f1482) (G.d f13482) (G.d f1636) (G.d f13814) f1752
        have f13823 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f13819) (G.d f13551) (G.c f1799) (G.d f1867) (G.d f13482)
        have f13824 : G.Pos (G.R (G.R e)) (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f13820) (G.d f13552) (G.c f1840) (G.d f1870) (G.d f13483)
        have f13827 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10403) f13814 (G.d f1254) (G.d f1853) (G.d f13485)
        have f13828 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10403) f13815 (G.d f1375) (G.d f1853) (G.d f13485)
        have f13832 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10422) f13822 (G.d f1481) (G.d f1867) (G.d f13487)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), f13827, (G.d f1631), (G.d f1666), (G.c f1356), f13828, (G.c f1800), (G.c f1447), f13816, (G.c f1213), f13817, (G.d f13668), (G.d f1636), (G.d f1635), (G.c f1487), f13832, (G.c f1799), (G.c f1790), (G.d f13819), (G.c f1519), f13823, (G.d f13676), (G.c f1840), (G.c f1839), (G.d f13820), (G.c f1506), f13824, (G.d f13678), (G.c f1576), (G.d f13658), (G.d f13633), (G.d f13674)⟩
    have f10490 : G.Pos v y w := G.gpq (G.d f10407) rvw.u0 (G.d lvw.u0) (G.c g10488) (G.d cv.c1)
    have g10497 : G.Pos b w y := by
      rcases G.gp mb mw my (Dis.n00 disbw) (Dis.n00 disby) (Dis.n00 diswy) with h | h
      · exact h
      · exfalso
        have f12939 : G.Pos (G.R b) (G.R y) (G.R w) := G.rotP rfl rfl rfl h
        have f12940 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h f81 (G.d g10404) (G.c cw.c1)
        have f12941 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1030) h f1156 (G.d g10404) (G.c cw.c1)
        have f12943 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f900) h cw.c3 (G.d g10404) (G.c cw.c1)
        have f12974 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl f12939
        have f13010 : G.Pos (G.R a) u y := G.gpq (G.d cu.c2) (G.d f12940) (G.d h10401) f67 (G.d hab.t1)
        have f13024 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g10404) ta.t0 (G.c f12941) tb.t0
        have f13027 : G.Pos y (G.R (G.R a)) (G.R (G.R d)) := G.gpq ta.t2 (G.d f10436) td.t2 (G.c f12941) tb.t0
        have f13028 : G.Pos y (G.R (G.R a)) (G.R (G.R e)) := G.gpq ta.t2 (G.d f10437) te.t2 (G.c f12941) tb.t0
        have f13040 : G.Pos y (G.R (G.R b)) a := G.gpq tb.t2 (G.c g10404) ta.t0 (G.c f12943) tb.t0
        have f13041 : G.Pos y (G.R (G.R b)) u := G.gpq tb.t2 (G.d g10434) tu.t0 (G.c f12943) tb.t0
        have f13043 : G.Pos y (G.R (G.R b)) (G.R (G.R d)) := G.gpq tb.t2 (G.d f10436) td.t2 (G.c f12943) tb.t0
        have f13190 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f888) f12974 f1213 (G.d f10412) (G.c f1096)
        have f13198 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f13190 f1519 f12974 f1111 f1213
        have f13200 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f13190 f1506 f12974 f1356 f1213
        have f13202 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp f13190 f1576 f12974 f1447 f1213
        have f13206 : G.Pos (G.R (G.R w)) (G.R (G.R y)) a := G.gpm (G.d f1213) (G.d f10421) (G.d f12974) (G.c f1107) (G.d f1096)
        have f13214 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f12974) (G.c f1751) (G.d f1519) f13206 (G.d f1213)
        have f13216 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpq (G.d f12974) (G.c f1666) (G.d f1506) f13206 (G.d f1213)
        have f13218 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpq (G.d f12974) f1800 (G.d f1576) f13206 (G.d f1213)
        have f13334 : G.Pos u y (G.R (G.R f)) := G.gpp (G.c f13010) (G.c f1845) (G.d f13041) (G.c f1140) f952
        have f13335 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f10432) (G.c f10406) (G.c h10401) (G.c f13334) (G.d f13010)
        have f13336 : G.Pos y (G.R (G.R f)) (G.R (G.R d)) := G.gpq (G.d f10432) (G.d f10440) (G.d f10426) (G.c f13334) (G.d f13010)
        have f13337 : G.Pos y (G.R (G.R f)) (G.R (G.R e)) := G.gpq (G.d f10432) (G.d f10441) (G.d f10429) (G.c f13334) (G.d f13010)
        have f13339 : G.Pos a y (G.R (G.R d)) := G.gpp (G.d f13024) (G.c f1111) (G.d f13040) (G.d f1254) (G.d f888)
        have f13340 : G.Pos a y (G.R (G.R e)) := G.gpp (G.d f13024) (G.c f1356) (G.d f13040) (G.d f1375) (G.d f888)
        have f13343 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10403) f13339 (G.d f1254) (G.d f1853) (G.d f13024)
        have f13344 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10403) f13340 (G.d f1375) (G.d f1853) (G.d f13024)
        have f13345 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10403) (G.d f13335) (G.d f1479) (G.d f1853) (G.d f13024)
        have f13354 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpp (G.d f13027) (G.c f1487) (G.d f13043) (G.d f1481) (G.d f1584)
        have f13357 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10422) f13354 (G.d f1481) (G.d f1867) (G.d f13027)
        have f13358 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10422) (G.d f13336) (G.d f1715) (G.d f1867) (G.d f13027)
        have f13361 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10423) (G.d f13337) f1633 (G.d f1870) (G.d f13028)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), f13343, (G.d f1631), (G.d f1666), (G.c f1356), f13344, (G.c f1800), (G.c f1447), f13345, (G.c f1213), (G.d f13206), (G.d f13190), (G.d f1636), (G.d f1635), (G.c f1487), f13357, (G.c f1799), (G.c f1790), f13358, (G.c f1519), (G.d f13214), (G.d f13198), (G.c f1840), (G.c f1839), f13361, (G.c f1506), (G.d f13216), (G.d f13200), (G.c f1576), (G.d f13218), (G.d f13202), (G.d f12974)⟩
    have g10515 : G.Pos b (G.R y) w := by
      rcases G.gp mb mw (G.memR my) (Dis.n00 disbw) (Dis.n01 disby) (Dis.n01 diswy) with h | h
      · exfalso
        have f12479 : G.Pos b a (G.R y) := G.gpq (G.c cw.c1) (G.d tb.t0) h (G.d g10404) g10497
        have f12480 : G.Pos b u (G.R y) := G.gpq (G.c ruw.u0) (G.d tb.t0) h g10434 g10497
        have f12481 : G.Pos b v (G.R y) := G.gpq (G.c rvw.u0) (G.d tb.t0) h g10488 g10497
        have f12486 : G.Pos w a (G.R y) := G.gpp (G.d f10408) (G.c h) (G.d cw.c1) (G.d tw.t0) (G.c g10497)
        have f12487 : G.Pos w u (G.R y) := G.gpp (G.d f10439) (G.c h) (G.d ruw.u0) (G.d tw.t0) (G.c g10497)
        have f12488 : G.Pos w v (G.R y) := G.gpp (G.d f10490) (G.c h) (G.d rvw.u0) (G.d tw.t0) (G.c g10497)
        have f12507 : G.Pos a (G.R y) u := G.gpq (G.d ta.t0) cu.c1 f10406 (G.c f12479) g10404
        have f12508 : G.Pos a (G.R y) v := G.gpq (G.d ta.t0) cv.c1 f10407 (G.c f12479) g10404
        have f12518 : G.Pos u (G.R y) v := G.gpq (G.d f12507) ruv.u0 (G.d luv.u0) (G.c f12480) (G.d cu.c1)
        exact G.no7 ma my (G.memR my) mb mw mv mu
          ⟨(G.d ta.t0), g10404, f10408, f10407, f10406, (G.c f12479), (G.c f12486), f12508, f12507, cw.c1, cv.c1, cu.c1, lvw.u0, luw.u0, luv.u0, tb.t0, tw.t0, tv.t0, tu.t0, (G.d g10497), (G.d g10488), (G.d g10434), (G.c f10490), (G.c f10439), (G.c f10438), (G.d h), (G.d f12481), (G.d f12480), (G.d f12488), (G.d f12487), (G.c f12518), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c buvw.u0)⟩
      · exact h
    have f10516 : G.Pos (G.R b) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl g10515
    have f10517 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f10516
    have g10518 : G.Pos b (G.R y) (G.R w) := by
      rcases G.gp mb (G.memR mw) (G.memR my) (Dis.n01 disbw) (Dis.n01 disby) (Dis.n11 diswy) with h | h
      · exfalso
        have f12050 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f12080 : G.Pos (G.R (G.R b)) w y := G.rotP rfl (G.cube w).symm (G.cube y).symm f12050
        have f12094 : G.Pos (G.R (G.R w)) (G.R (G.R y)) a := G.gpn (G.c f1107) (G.c f12050) (G.c f1208) (G.d f10421) (G.d f561)
        have f12096 : G.Pos (G.R (G.R w)) (G.R (G.R y)) u := G.gpp f12094 (G.d f1172) (G.c f12050) (G.c f1470) (G.c f1208)
        have f12100 : G.Pos (G.R (G.R w)) (G.R (G.R y)) w := G.gpp f12094 (G.d f1194) (G.c f12050) f1773 (G.c f1208)
        have f12103 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f12094 (G.c f1588) (G.c f12050) (G.c f1751) (G.c f1208)
        have f12312 : G.Pos w y (G.R (G.R w)) := G.gpn (G.d f1773) (G.c f12080) (G.c f1243) (G.d f10408) (G.c f917)
        have f12381 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1254) (G.d f12094) (G.d f10403) (G.d f1751) (G.d f1107)
        have f12389 : G.Pos (G.R (G.R w)) u y := G.gpq f12096 (G.d f12312) (G.d f1864) (G.d f1743) f12100
        have f12390 : G.Pos (G.R (G.R w)) (G.R (G.R d)) y := G.gpq f12103 f12389 (G.d f1864) (G.c f1744) f12096
        have f12400 : G.Pos (G.R (G.R d)) a y := G.gpm (G.d f1867) f1751 (G.c f12381) (G.c f12390) (G.d f12103)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10404, f10408, f10407, f10406, (G.c f12400), cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10497), (G.d g10488), (G.d g10434), (G.d f10436), (G.c f10490), (G.c f10439), (G.c f10452), (G.c f10438), (G.c f10451), (G.d f10440), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩
      · exact h
    have f10519 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl g10518
    have f10520 : G.Pos b (G.R y) (G.R (G.R a)) := G.gpp g10518 f1156 g10515 f143 f933
    have f10525 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpp g10518 cw.c3 g10515 f932 f933
    have f10526 : G.Pos b (G.R y) (G.R (G.R w)) := G.gpp g10518 (G.c f1220) f10525 (G.d f690) f932
    have f10531 : G.Pos (G.R (G.R b)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f10519
    have f10532 : G.Pos (G.R b) (G.R (G.R y)) a := G.gpp f10519 f151 f10516 f1208 (G.c f692)
    have f10538 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R b)) := G.gpp f10519 f827 f10516 (G.c f1110) (G.c f692)
    have f10543 : G.Pos (G.R (G.R b)) y (G.R a) := G.gpp f10531 f1217 f10517 (G.c f996) f1243
    have f10547 : G.Pos (G.R (G.R b)) y b := G.gpp f10531 f1220 f10517 (G.c cw.c3) f1243
    have f10549 : G.Pos (G.R (G.R b)) y (G.R b) := G.gpp f10531 f1110 f10517 (G.c f908) f1243
    have g10578 : G.Pos b (G.R y) d := by
      rcases G.gp mb md (G.memR my) (Dis.n00 disbd) (Dis.n01 disby) (Dis.n01 disdy) with h | h
      · exfalso
        have f11802 : G.Pos (G.R b) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f11826 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm f11802
        have f11917 : G.Pos (G.R (G.R d)) a y := G.gpn (G.c f11826) (G.d f1257) (G.c f10426) (G.d f1111) (G.c f1507)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10404, f10408, f10407, f10406, (G.c f11917), cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10497), (G.d g10488), (G.d g10434), (G.d f10436), (G.c f10490), (G.c f10439), (G.c f10452), (G.c f10438), (G.c f10451), (G.d f10440), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩
      · exact h
    have f10579 : G.Pos (G.R b) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl g10578
    have f10585 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f10579
    have f10586 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R u)) := G.gpp f10579 f1206 f10532 f309 f1112
    have f10590 : G.Pos (G.R b) (G.R d) y := G.gpq f10579 (G.d f10549) (G.d f1857) f140 f10538
    have f10595 : G.Pos (G.R (G.R b)) y u := G.gpp f10585 (G.d f952) f10543 f1723 f1507
    have f10597 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f10585 f1500 f10543 f1487 f1507
    have f10598 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f10585 f1606 f10543 f1790 f1507
    have f10599 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R y) := G.gpq f10585 (G.d f10525) (G.d tb.t2) f1205 f10547
    have f10600 : G.Pos (G.R b) (G.R (G.R u)) y := G.gpq f10586 (G.d f10549) (G.d f1857) f901 f10538
    have f10604 : G.Pos (G.R (G.R b)) u (G.R y) := G.gpq f10595 (G.d f10525) (G.d tb.t2) (G.c cu.c3) f10547
    have f10605 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R y) := G.gpq f10597 f10604 (G.d tb.t2) f1806 f10595
    have g10644 : G.Pos b (G.R y) (G.R (G.R d)) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR my) (Dis.n02 disbd) (Dis.n01 disby) (Dis.n21 disdy) with h | h
      · exfalso
        have f11461 : G.Pos (G.R b) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl h
        have f11462 : G.Pos b a (G.R y) := G.gpm h (G.c f1030) (G.d f1605) f10520 (G.d f1278)
        have f11465 : G.Pos (G.R (G.R d)) a (G.R y) := G.gpn (G.c f10599) f1605 (G.c h) (G.d f1111) (G.c f1205)
        have f11484 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R w)) := G.gpp (G.c h) (G.c f1519) (G.c f10599) (G.c f1707) (G.c f1205)
        have f11485 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpp (G.c h) (G.c f1487) (G.c f10599) f1488 (G.c f1205)
        have f11486 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpp (G.c h) (G.c f1790) (G.c f10599) (G.c f1767) (G.c f1205)
        have f11487 : G.Pos (G.R (G.R b)) (G.R d) y := G.rotP rfl rfl (G.cube y).symm f11461
        have f11516 : G.Pos a (G.R y) (G.R (G.R a)) := G.gpp (G.c f11462) (G.d f1254) (G.c f11465) f1030 (G.c f1605)
        have f11529 : G.Pos a (G.R y) (G.R d) := G.gpp (G.c f11462) f1271 (G.c f11465) f1032 (G.c f1605)
        have f11530 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpp (G.c f10525) (G.c ta.t0) (G.c tb.t2) (G.d f11462) (G.c tb.t0)
        have f11533 : G.Pos (G.R y) (G.R (G.R w)) a := G.gpp (G.c f10526) (G.c ta.t0) (G.c tw.t2) (G.d f11462) (G.c tb.t0)
        have f11555 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f11465) (G.c f1356) (G.d f11530) (G.c f1482) (G.c f1111)
        have f11556 : G.Pos a (G.R y) (G.R (G.R f)) := G.gpp (G.c f11465) (G.c f1447) (G.d f11530) (G.d f1752) (G.c f1111)
        have f11598 : G.Pos (G.R (G.R w)) (G.R (G.R e)) (G.R y) := G.gpq (G.c f1635) (G.d f10526) (G.d f11484) (G.d f1532) f1707
        have f11599 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R y) := G.gpq f1799 (G.d f10526) (G.d f11484) (G.d f1793) f1707
        have f11600 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpn f1636 (G.c f10605) (G.c f1839) (G.d f11485) (G.d f1487)
        have f11601 : G.Pos (G.R (G.R b)) y a := G.gpn f1210 f10543 (G.d f946) f11487 (G.c f352)
        have f11604 : G.Pos (G.R d) y a := G.gpp (G.c f11487) (G.c f1112) (G.c f10590) (G.d f1210) (G.c f140)
        have f11714 : G.Pos a (G.R (G.R a)) y := G.gpm (G.d f11604) f11516 (G.c f896) (G.d ta.t0) f11529
        have f11715 : G.Pos a (G.R (G.R d)) y := G.gpm f11714 (G.c f11465) (G.d f1254) (G.d ta.t0) f11516
        have f11716 : G.Pos a (G.R (G.R e)) y := G.gpm f11714 f11555 (G.d f1375) (G.d ta.t0) f11516
        have f11717 : G.Pos a (G.R (G.R f)) y := G.gpm f11714 f11556 (G.d f1479) (G.d ta.t0) f11516
        have f11731 : G.Pos a (G.R (G.R w)) y := G.gpm (G.d f11604) (G.d f11533) f1267 (G.d ta.t0) f11529
        have f11759 : G.Pos (G.R (G.R w)) y (G.R (G.R d)) := G.gpp (G.c f11731) (G.d f11484) (G.d tw.t2) (G.c f1751) (G.c f11533)
        have f11760 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp (G.c f11731) f11598 (G.d tw.t2) (G.c f1666) (G.c f11533)
        have f11761 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f11731) f11599 (G.d tw.t2) f1800 (G.c f11533)
        have f11777 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.c f11716) (G.d f11485) (G.d te.t2) f1482 (G.d f11555)
        have f11778 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) f1631 (G.c f11716) f11600 (G.d f11555)
        have f11781 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp (G.c f11717) (G.d f11486) (G.d tf.t2) (G.c f1752) (G.d f11556)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
          ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), f11715, (G.d f1631), (G.d f1666), (G.c f1356), f11716, (G.c f1800), (G.c f1447), f11717, (G.c f1213), f11731, (G.d f11601), (G.d f1636), (G.d f1635), (G.c f1487), (G.d f11777), (G.c f1799), (G.c f1790), (G.d f11781), (G.c f1519), (G.d f11759), (G.d f10585), (G.c f1840), (G.c f1839), f11778, (G.c f1506), (G.d f11760), (G.d f10597), (G.c f1576), (G.d f11761), (G.d f10598), (G.d f10517)⟩
      · exact h
    have f10646 : G.Pos b (G.R y) u := G.gpp f10520 (G.c f1733) g10644 f1154 (G.d f1278)
    have g10659 : G.Pos u (G.R y) (G.R u) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exfalso
        have f11276 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f11299 : G.Pos (G.R (G.R u)) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm f11276
        have f11309 : G.Pos (G.R (G.R u)) (G.R (G.R y)) a := G.gpn (G.c f992) (G.c f11276) (G.d f1017) (G.d f10419) (G.d f603)
        have f11390 : G.Pos (G.R (G.R u)) a y := G.gpp (G.d f958) (G.c f10600) (G.c f1206) f11299 (G.d f1171)
        have f11419 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1254) (G.d f11309) (G.d f10403) (G.c f1712) (G.d f992)
        have f11425 : G.Pos a y (G.R (G.R d)) := G.gpn f11419 (G.c f11390) (G.c f1712) (G.d f1853) (G.d f11309)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10404, f10408, f10407, f10406, f11425, cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10497), (G.d g10488), (G.d g10434), (G.d f10436), (G.c f10490), (G.c f10439), (G.c f10452), (G.c f10438), (G.c f10451), (G.d f10440), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩
      · exact h
    have f10660 : G.Pos (G.R u) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl g10659
    have f10668 : G.Pos u (G.R y) (G.R (G.R u)) := G.gpq (G.d f10646) (G.d f596) f1739 g10659 (G.d f116)
    have f10670 : G.Pos u (G.R y) (G.R (G.R w)) := G.gpq (G.d f10646) f1102 ruw.u2 g10659 (G.d f116)
    have f10677 : G.Pos (G.R (G.R u)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f10660
    have f10705 : G.Pos u (G.R (G.R w)) y := G.gpm (G.d f10677) f10670 (G.d f1643) (G.d tu.t0) f10668
    have f10722 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R y) := G.gpq f1846 (G.d f10526) (G.d f10670) (G.d f1793) (G.d ruw.u2)
    have f10725 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f10705) f10722 (G.d tw.t2) f1846 (G.d f10670)
    have f10731 : G.Pos (G.R (G.R u)) y (G.R a) := G.gpp f10677 (G.c f333) (G.c f10600) (G.d f1002) (G.d f1171)
    have g10785 : G.Pos u (G.R y) d := by
      rcases G.gp mu md (G.memR my) (Dis.n00 disud) (Dis.n01 disuy) (Dis.n01 disdy) with h | h
      · exfalso
        have f11151 : G.Pos (G.R u) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f11164 : G.Pos (G.R (G.R u)) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm f11151
        have f11211 : G.Pos (G.R (G.R d)) a y := G.gpn (G.c f11164) (G.d f1257) (G.c f10426) (G.d f1712) (G.c f1618)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10404, f10408, f10407, f10406, (G.c f11211), cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10497), (G.d g10488), (G.d g10434), (G.d f10436), (G.c f10490), (G.c f10439), (G.c f10452), (G.c f10438), (G.c f10451), (G.d f10440), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩
      · exact h
    have f10786 : G.Pos (G.R u) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl g10785
    have f10792 : G.Pos (G.R (G.R u)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f10786
    have f10805 : G.Pos (G.R (G.R u)) y (G.R (G.R e)) := G.gpp f10792 (G.d f1526) f10731 f1613 f1618
    have f10808 : G.Pos (G.R (G.R d)) (G.R (G.R w)) y := G.gpm (G.d f10792) (G.c f1704) (G.d f1626) (G.c f10426) (G.c f1618)
    have f10809 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f10792) (G.c f1687) (G.d f1629) (G.c f10426) (G.c f1618)
    have f10822 : G.Pos (G.R (G.R e)) (G.R (G.R w)) y := G.gpm (G.d f10805) f1528 (G.d f1621) (G.c f10429) f1526
    have f10823 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpm (G.d f10805) (G.c f1821) (G.d f1622) (G.c f10429) f1526
    have g10950 : G.Pos d e (G.R y) := by
      rcases G.gp md me (G.memR my) (Dis.n00 disde) (Dis.n01 disdy) (Dis.n01 disey) with h | h
      · exact h
      · exfalso
        have f11086 : G.Pos (G.R d) (G.R (G.R y)) (G.R e) := G.rotP rfl rfl rfl h
        have f11092 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl f11086
        have f11114 : G.Pos (G.R (G.R d)) a y := G.gpn f11092 (G.d f1257) (G.c f10426) (G.d f1482) (G.c f1529)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10404, f10408, f10407, f10406, (G.c f11114), cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10497), (G.d g10488), (G.d g10434), (G.d f10436), (G.c f10490), (G.c f10439), (G.c f10452), (G.c f10438), (G.c f10451), (G.d f10440), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩
    have f10951 : G.Pos (G.R d) (G.R e) (G.R (G.R y)) := G.rotP rfl rfl rfl g10950
    have f10952 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm f10951
    have g11001 : G.Pos a (G.R (G.R b)) y := by
      rcases G.gp ma (G.memR (G.memR mb)) my (Dis.n02 disab) (Dis.n00 disay) (Dis.n20 disby) with h | h
      · exact h
      · exfalso
        have f11049 : G.Pos a y (G.R (G.R d)) := G.gpp h10401 (G.c f1111) h f1257 f946
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10404, f10408, f10407, f10406, f11049, cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10497), (G.d g10488), (G.d g10434), (G.d f10436), (G.c f10490), (G.c f10439), (G.c f10452), (G.c f10438), (G.c f10451), (G.d f10440), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩
    have g11004 : G.Pos a (G.R (G.R u)) y := by
      rcases G.gp ma (G.memR (G.memR mu)) my (Dis.n02 disau) (Dis.n00 disay) (Dis.n20 disuy) with h | h
      · exact h
      · exfalso
        have f11029 : G.Pos a y (G.R (G.R d)) := G.gpp h10401 (G.c f1712) h f1257 f1014
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10404, f10408, f10407, f10406, f11029, cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10497), (G.d g10488), (G.d g10434), (G.d f10436), (G.c f10490), (G.c f10439), (G.c f10452), (G.c f10438), (G.c f10451), (G.d f10440), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩
    have f11007 : G.Pos a (G.R (G.R w)) y := G.gpm g11004 f1256 (G.c f1702) h10401 f1014
    have f11008 : G.Pos a (G.R (G.R f)) y := G.gpm g11004 f1377 (G.d f1637) h10401 f1014
    rcases G.gp ma (G.memR (G.memR md)) my (Dis.n02 disad) (Dis.n00 disay) (Dis.n20 disdy) with h | h
    · have f11018 : G.Pos a (G.R (G.R e)) y := G.gpm h f1379 (G.c f1482) h10401 f1257
      exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
        ⟨(G.c f1482), (G.d f1752), (G.d f1751), (G.c f1111), h, (G.d f1631), (G.d f1666), (G.c f1356), f11018, (G.c f1800), (G.c f1447), f11008, (G.c f1213), f11007, g11001, (G.d f1636), (G.d f1635), (G.c f1487), f10952, (G.c f1799), (G.c f1790), f10809, (G.c f1519), f10808, (G.d f10585), (G.c f1840), (G.c f1839), f10823, (G.c f1506), f10822, (G.d f10597), (G.c f1576), (G.d f10725), (G.d f10598), (G.d f10517)⟩
    · exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
        ⟨g10404, f10408, f10407, f10406, h, cw.c1, cv.c1, cu.c1, (G.c f1605), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10497), (G.d g10488), (G.d g10434), (G.d f10436), (G.c f10490), (G.c f10439), (G.c f10452), (G.c f10438), (G.c f10451), (G.d f10440), (G.c rvw.u0), (G.c ruw.u0), (G.c f1802), (G.c ruv.u0), (G.c f1779), (G.c f1733), (G.c buvw.u0), (G.c f1789), (G.c f1772), (G.c f1759)⟩

end ErdosSzekeres.CapOrbit
