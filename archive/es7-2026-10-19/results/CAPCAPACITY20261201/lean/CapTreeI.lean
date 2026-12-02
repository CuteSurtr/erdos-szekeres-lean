import CapTreeBase

/-!
# Case trees (generated)

The tree was found by a search program; every step below is an explicit term checked by the kernel.
-/

set_option maxRecDepth 4000

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Two hull orbits, three orbits in each cap in hull order DCDCDC, and an orbit containing all eight force a convex heptagon. Case tree with 40 leaves. -/
theorem par33_DCDCDC (G : HullGeo Pt) {a b u v w d e f y : Pt}
    (ma : G.mem a) (mb : G.mem b) (mu : G.mem u) (mv : G.mem v) (mw : G.mem w) (md : G.mem d) (me : G.mem e) (mf : G.mem f) (my : G.mem y)
    (disab : Dis G.toGeo a b) (disau : Dis G.toGeo a u) (disad : Dis G.toGeo a d) (disae : Dis G.toGeo a e) (disaf : Dis G.toGeo a f) (disay : Dis G.toGeo a y) (disbu : Dis G.toGeo b u) (disbv : Dis G.toGeo b v) (disbw : Dis G.toGeo b w) (disbd : Dis G.toGeo b d) (disbe : Dis G.toGeo b e) (disbf : Dis G.toGeo b f) (disby : Dis G.toGeo b y) (disuv : Dis G.toGeo u v) (disud : Dis G.toGeo u d) (disuy : Dis G.toGeo u y) (disvy : Dis G.toGeo v y) (diswy : Dis G.toGeo w y) (disdy : Dis G.toGeo d y) (disey : Dis G.toGeo e y) (disfy : Dis G.toGeo f y)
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
    (bdue : Sup G.toGeo e d u)
    (bduv : Sup G.toGeo v d u)
    (bduf : Sup G.toGeo f d u)
    (bduw : Sup G.toGeo w d u)
    (lde : Sup G.toGeo a e d)
    (rde : Sup G.toGeo b d e)
    (qde : Hx G.toGeo e d)
    (bdev : Sup G.toGeo v d e)
    (bdef : Sup G.toGeo f d e)
    (bdew : Sup G.toGeo w d e)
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
    (lue : Sup G.toGeo a e u)
    (rue : Sup G.toGeo u b e)
    (que : Hx G.toGeo u e)
    (buev : Sup G.toGeo u v e)
    (buef : Sup G.toGeo u f e)
    (buew : Sup G.toGeo u w e)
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
    (lev : Sup G.toGeo a v e)
    (rev : Sup G.toGeo b e v)
    (qev : Hx G.toGeo v e)
    (bevf : Sup G.toGeo f e v)
    (bevw : Sup G.toGeo w e v)
    (lef : Sup G.toGeo a f e)
    (ref : Sup G.toGeo b e f)
    (qef : Hx G.toGeo f e)
    (befw : Sup G.toGeo w e f)
    (lew : Sup G.toGeo a w e)
    (rew : Sup G.toGeo b e w)
    (qew : Hx G.toGeo w e)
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
  have f5 : G.Pos a e G.O := G.gpq lev.u0 (G.c na) f2 ce.d3 cv.c2
  have f6 : G.Pos a f G.O := G.gpq lfw.u0 (G.c na) f3 cf.d3 cw.c2
  have f7 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f8 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f9 : G.Pos (G.R a) G.O f := G.gpp (G.d na) (G.c cf.d1) (G.d hab.o2) (G.d cf.d3) (G.d hab.t1)
  have f10 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c lue.v0) f8 (G.d cu.c2) (G.d ce.d3)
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
  have f26 : G.Pos G.O (G.R w) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl nw
  have f31 : G.Pos (G.R w) G.O (G.R u) := G.gpp (G.d nw) (G.c bduw.v1) (G.d qdw.o2) (G.d quw.t2) (G.d qdw.t1)
  have f33 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f34 : G.Pos d (G.R d) b := G.gpq qdu.t2 (G.c f15) (G.c rdu.u1) (G.c nd) (G.c qdu.o2)
  have f35 : G.Pos d (G.R d) v := G.gpp (G.c nd) (G.c rdv.u0) f34 (G.d qdv.o1) (G.c f15)
  have f36 : G.Pos d (G.R d) w := G.gpp (G.c nd) (G.c rdw.u0) f34 (G.d qdw.o1) (G.c f15)
  have f37 : G.Pos d (G.R d) e := G.gpp (G.c nd) (G.c rde.u0) f34 (G.d qde.o1) (G.c f15)
  have f39 : G.Pos d (G.R d) u := G.gpq qdu.t2 (G.d qdu.o1) (G.c qdu.t1) (G.c nd) (G.c qdu.o2)
  have f40 : G.Pos G.O (G.R e) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl ne
  have f42 : G.Pos e (G.R a) (G.R e) := G.gpp lue.v1 (G.c ne) (G.d f8) que.t2 (G.c que.o2)
  have f43 : G.Pos e (G.R e) b := G.gpq qev.t2 (G.c f16) (G.c rev.u1) (G.c ne) (G.c qev.o2)
  have f47 : G.Pos e (G.R e) v := G.gpq qev.t2 (G.d qev.o1) (G.c qev.t1) (G.c ne) (G.c qev.o2)
  have f50 : G.Pos f (G.R f) a := G.gpq quf.t2 (G.c f6) (G.c luf.u1) (G.c nf) (G.c quf.o2)
  have f51 : G.Pos f (G.R f) v := G.gpp (G.c nf) (G.c lvf.u0) f50 (G.d qvf.o1) (G.c f6)
  have f52 : G.Pos f (G.R a) (G.R f) := G.gpp luf.v1 (G.c nf) (G.d f9) quf.t2 (G.c quf.o2)
  have f53 : G.Pos f (G.R f) b := G.gpq qfw.t2 (G.c f17) (G.c rfw.u1) (G.c nf) (G.c qfw.o2)
  have f55 : G.Pos f (G.R f) w := G.gpq qfw.t2 (G.d qfw.o1) (G.c qfw.t1) (G.c nf) (G.c qfw.o2)
  have f59 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f60 : G.Pos a b d := G.gpp cu.c1 f4 (G.c hab.o1) ldu.u0 f1
  have f61 : G.Pos a b e := G.gpp cv.c1 f5 (G.c hab.o1) lev.u0 f2
  have f62 : G.Pos a b f := G.gpp cw.c1 f6 (G.c hab.o1) lfw.u0 f3
  have f63 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f64 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f59) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f65 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f59) (G.c cd.d1) (G.c hab.t2) f7 (G.d hab.o2)
  have f66 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f59) (G.c ce.d1) (G.c hab.t2) f8 (G.d hab.o2)
  have f67 : G.Pos (G.R a) (G.R b) f := G.gpp (G.c f59) (G.c cf.d1) (G.c hab.t2) f9 (G.d hab.o2)
  have f68 : G.Pos (G.R a) u b := G.gpq f10 (G.c ce.d1) (G.d hab.o2) (G.c lue.v0) f8
  have f69 : G.Pos (G.R a) v b := G.gpq f11 (G.c cf.d1) (G.d hab.o2) (G.c lvf.v0) f9
  have f70 : G.Pos G.O d (G.R b) := G.gpq (G.d f15) f59 nb (G.c f7) hab.o2
  have f73 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f74 : G.Pos a u (G.R b) := G.gpq cu.c1 (G.d f64) (G.d f14) cu.c2 hab.t1
  have f75 : G.Pos a v (G.R b) := G.gpq cv.c1 (G.d f64) (G.d f14) cv.c2 hab.t1
  have f76 : G.Pos a w (G.R b) := G.gpq cw.c1 (G.d f64) (G.d f14) cw.c2 hab.t1
  have f77 : G.Pos a d (G.R b) := G.gpq f60 (G.d f64) (G.d f14) cd.d3 hab.t1
  have f78 : G.Pos a e (G.R b) := G.gpq f61 (G.d f64) (G.d f14) ce.d3 hab.t1
  have f79 : G.Pos a f (G.R b) := G.gpq f62 (G.d f64) (G.d f14) cf.d3 hab.t1
  have f80 : G.Pos (G.R a) (G.R b) u := G.gpp f64 f68 (G.c hab.t2) (G.d cu.c2) (G.d hab.t1)
  have f82 : G.Pos b (G.R a) w := G.gpp cd.d1 (G.c cw.c1) (G.c hab.t1) rdw.u0 (G.c f60)
  have f83 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f84 : G.Pos (G.R a) (G.R b) w := G.gpp f64 (G.c f82) (G.c hab.t2) (G.d cw.c2) (G.d hab.t1)
  have f85 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f73 (G.d hab.o2) (G.c hab.t2) (G.c f0) (G.c f59)
  have f86 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f63) (G.d hab.t2) (G.c f73) (G.d nb) (G.d f59)
  have f87 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f88 : G.Pos b (G.R v) a := G.gpq rdv.u1 (G.c cu.c1) (G.c f60) (G.c ruv.u1) rdu.u0
  have f89 : G.Pos b (G.R f) a := G.gpq rvf.v1 (G.c cu.c1) f88 (G.c ruf.u1) (G.c ruv.u1)
  have f90 : G.Pos b (G.R (G.R f)) a := G.gpq rvf.v2 (G.c cu.c1) f88 (G.c ruf.u2) (G.c ruv.u1)
  have f91 : G.Pos b (G.R (G.R v)) a := G.gpq rdv.u2 (G.c cu.c1) (G.c f60) (G.c ruv.u2) rdu.u0
  have f92 : G.Pos b (G.R w) a := G.gpq rdw.u1 (G.c cu.c1) (G.c f60) (G.c ruw.u1) rdu.u0
  have f93 : G.Pos b (G.R (G.R w)) a := G.gpq rdw.u2 (G.c cu.c1) (G.c f60) (G.c ruw.u2) rdu.u0
  have f94 : G.Pos b (G.R e) a := G.gpq rde.u1 (G.c cu.c1) (G.c f60) (G.c rue.u1) rdu.u0
  have f95 : G.Pos b (G.R (G.R e)) a := G.gpq rde.u2 (G.c cu.c1) (G.c f60) (G.c rue.u2) rdu.u0
  have f96 : G.Pos u (G.R v) a := G.gpm (G.c ldu.u0) ruv.u1 (G.d bduv.v0) (G.d cu.c1) (G.d rdu.u0)
  have f97 : G.Pos u e (G.R v) := G.gpm ruv.u1 (G.d lue.u0) rue.u0 f96 (G.d cu.c1)
  have f98 : G.Pos u (G.R w) a := G.gpm (G.c ldu.u0) ruw.u1 (G.d bduw.v0) (G.d cu.c1) (G.d rdu.u0)
  have f99 : G.Pos u e (G.R w) := G.gpm ruw.u1 (G.d lue.u0) rue.u0 f98 (G.d cu.c1)
  have f100 : G.Pos u f (G.R w) := G.gpm ruw.u1 (G.d luf.u0) ruf.u0 f98 (G.d cu.c1)
  have f101 : G.Pos u (G.R e) a := G.gpm (G.c ldu.u0) rue.u1 (G.d bdue.v0) (G.d cu.c1) (G.d rdu.u0)
  have f102 : G.Pos u (G.R f) a := G.gpm (G.c ldu.u0) ruf.u1 (G.d bduf.v0) (G.d cu.c1) (G.d rdu.u0)
  have f103 : G.Pos u e (G.R f) := G.gpm ruf.u1 (G.d lue.u0) rue.u0 f102 (G.d cu.c1)
  have f104 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f105 : G.Pos u (G.R a) (G.R v) := G.gpp ldu.v0 f96 (G.c cu.c2) (G.d bduv.v0) (G.c ldu.u0)
  have f106 : G.Pos u (G.R a) (G.R w) := G.gpp ldu.v0 f98 (G.c cu.c2) (G.d bduw.v0) (G.c ldu.u0)
  have f107 : G.Pos u (G.R a) (G.R e) := G.gpp ldu.v0 f101 (G.c cu.c2) (G.d bdue.v0) (G.c ldu.u0)
  have f108 : G.Pos u (G.R a) (G.R f) := G.gpp ldu.v0 f102 (G.c cu.c2) (G.d bduf.v0) (G.c ldu.u0)
  have f109 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f110 : G.Pos (G.R a) (G.R b) (G.R v) := G.rotP rfl rfl rfl cv.c1
  have f111 : G.Pos a v (G.R w) := G.gpq cv.c1 (G.d f98) (G.d f92) luv.u0 cu.c1
  have f112 : G.Pos a v (G.R f) := G.gpq cv.c1 (G.d f102) (G.d f89) luv.u0 cu.c1
  have f114 : G.Pos b (G.R u) a := G.gpq rdu.u1 (G.c cv.c1) (G.c f60) ruv.v0 rdv.u0
  have f115 : G.Pos b (G.R v) v := G.gpp rvw.v0 (G.c cv.c1) f88 (G.c rvw.u0) (G.c cw.c1)
  have f116 : G.Pos v (G.R w) u := G.gpn (G.d ruv.u0) (G.c f111) (G.c luv.u0) rvw.u1 (G.d cv.c1)
  have f117 : G.Pos v (G.R f) u := G.gpn (G.d ruv.u0) (G.c f112) (G.c luv.u0) rvf.u1 (G.d cv.c1)
  have f118 : G.Pos v f (G.R w) := G.gpm rvw.u1 (G.d lvf.u0) rvf.u0 (G.c f111) (G.d cv.c1)
  have f119 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f120 : G.Pos v (G.R a) (G.R w) := G.gpp ldv.v0 (G.c f111) (G.c cv.c2) (G.d bdvw.v0) (G.c ldv.u0)
  have f122 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f123 : G.Pos (G.R a) (G.R b) (G.R w) := G.rotP rfl rfl rfl cw.c1
  have f124 : G.Pos b (G.R u) u := G.gpp ruw.v0 (G.c cu.c1) f114 (G.c ruw.u0) (G.c cw.c1)
  have f125 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f126 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f127 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f128 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f0) (G.c cd.d1) f85 f7 (G.d hab.o2)
  have f129 : G.Pos b (G.R a) (G.R u) := G.gpp cd.d1 f114 (G.c hab.t1) rdu.u1 (G.c f60)
  have f130 : G.Pos b (G.R a) (G.R v) := G.gpp cd.d1 f88 (G.c hab.t1) rdv.u1 (G.c f60)
  have f131 : G.Pos b (G.R a) (G.R (G.R v)) := G.gpp cd.d1 f91 (G.c hab.t1) rdv.u2 (G.c f60)
  have f132 : G.Pos b (G.R a) (G.R w) := G.gpp cd.d1 f92 (G.c hab.t1) rdw.u1 (G.c f60)
  have f133 : G.Pos b (G.R a) (G.R (G.R w)) := G.gpp cd.d1 f93 (G.c hab.t1) rdw.u2 (G.c f60)
  have f134 : G.Pos b (G.R a) (G.R e) := G.gpp cd.d1 f94 (G.c hab.t1) rde.u1 (G.c f60)
  have f135 : G.Pos b (G.R a) (G.R (G.R e)) := G.gpp cd.d1 f95 (G.c hab.t1) rde.u2 (G.c f60)
  have f136 : G.Pos b (G.R a) (G.R f) := G.gpp cd.d1 f89 (G.c hab.t1) rdf.u1 (G.c f60)
  have f137 : G.Pos b (G.R a) (G.R (G.R f)) := G.gpp cd.d1 f90 (G.c hab.t1) rdf.u2 (G.c f60)
  have f138 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f86) (G.d f85) cd.d2 hab.t2
  have f139 : G.Pos d (G.R (G.R a)) u := G.gpn (G.d ldu.v0) (G.c f138) (G.c rdu.u0) (G.d f128) (G.d cd.d1)
  have f140 : G.Pos d (G.R (G.R a)) v := G.gpn (G.d ldv.v0) (G.c f138) (G.c rdv.u0) (G.d f128) (G.d cd.d1)
  have f141 : G.Pos d (G.R (G.R a)) w := G.gpn (G.d ldw.v0) (G.c f138) (G.c rdw.u0) (G.d f128) (G.d cd.d1)
  have f142 : G.Pos d (G.R (G.R a)) e := G.gpn (G.d lde.v0) (G.c f138) (G.c rde.u0) (G.d f128) (G.d cd.d1)
  have f144 : G.Pos d (G.R a) (G.R u) := G.gpn (G.c rdu.u1) (G.d f7) (G.c qdu.o2) (G.d cd.d1) (G.c f15)
  have f145 : G.Pos d (G.R a) (G.R v) := G.gpn (G.c rdv.u1) (G.d f7) (G.c qdv.o2) (G.d cd.d1) (G.c f15)
  have f146 : G.Pos d (G.R a) (G.R w) := G.gpn (G.c rdw.u1) (G.d f7) (G.c qdw.o2) (G.d cd.d1) (G.c f15)
  have f147 : G.Pos d (G.R a) (G.R d) := G.gpn f34 (G.d f7) (G.c nd) (G.d cd.d1) (G.c f15)
  have f148 : G.Pos d (G.R a) (G.R e) := G.gpn (G.c rde.u1) (G.d f7) (G.c qde.o2) (G.d cd.d1) (G.c f15)
  have f149 : G.Pos d (G.R a) (G.R f) := G.gpn (G.c rdf.u1) (G.d f7) (G.c qdf.o2) (G.d cd.d1) (G.c f15)
  have f150 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f151 : G.Pos b (G.R u) (G.R (G.R a)) := G.gpq rdu.u1 (G.d f86) f138 (G.c f109) cd.d2
  have f152 : G.Pos b (G.R v) (G.R (G.R a)) := G.gpq rdv.u1 (G.d f86) f138 (G.c f122) cd.d2
  have f153 : G.Pos b (G.R w) (G.R (G.R a)) := G.gpq rdw.u1 (G.d f86) f138 (G.c f126) cd.d2
  have f154 : G.Pos b e (G.R (G.R a)) := G.gpq rde.u0 (G.d f86) f138 ce.d2 cd.d2
  have f156 : G.Pos b (G.R u) G.O := G.gpq rdu.u1 (G.c nb) f15 (G.c f109) cd.d2
  have f157 : G.Pos b (G.R v) G.O := G.gpq rdv.u1 (G.c nb) f15 (G.c f122) cd.d2
  have f158 : G.Pos b (G.R w) G.O := G.gpq rdw.u1 (G.c nb) f15 (G.c f126) cd.d2
  have f159 : G.Pos (G.R b) a (G.R u) := G.gpp (G.c f14) (G.c rdu.v1) (G.d f77) f109 (G.d cd.d2)
  have f160 : G.Pos (G.R b) a (G.R v) := G.gpp (G.c f14) (G.c rdv.v1) (G.d f77) f122 (G.d cd.d2)
  have f161 : G.Pos (G.R b) a (G.R w) := G.gpp (G.c f14) (G.c rdw.v1) (G.d f77) f126 (G.d cd.d2)
  have f162 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f86 (G.c f65) (G.c f73) (G.d cd.d2) (G.d hab.t2)
  have f163 : G.Pos (G.R b) (G.R (G.R a)) (G.R u) := G.gpp f86 (G.c rdu.v1) f162 f109 (G.d cd.d2)
  have f164 : G.Pos (G.R b) (G.R (G.R a)) (G.R v) := G.gpp f86 (G.c rdv.v1) f162 f122 (G.d cd.d2)
  have f165 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.gpp f86 (G.c rdw.v1) f162 f126 (G.d cd.d2)
  have f166 : G.Pos (G.R b) (G.R (G.R a)) e := G.gpp f86 (G.c rde.v0) f162 (G.d ce.d2) (G.d cd.d2)
  have f168 : G.Pos (G.R b) G.O (G.R u) := G.gpp (G.d nb) (G.c rdu.v1) (G.d f70) f109 (G.d cd.d2)
  have f170 : G.Pos (G.R b) G.O (G.R w) := G.gpp (G.d nb) (G.c rdw.v1) (G.d f70) f126 (G.d cd.d2)
  have f171 : G.Pos d (G.R b) (G.R d) := G.gpp rdu.v1 f34 (G.c cd.d2) qdu.t2 (G.c rdu.u1)
  have f172 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f173 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f0) (G.d cd.d3) f128 (G.d na) f7
  have f174 : G.Pos d (G.R u) a := G.gpq f144 (G.c f4) (G.c cd.d3) (G.c qdu.o2) (G.d f7)
  have f175 : G.Pos d (G.R v) a := G.gpq f145 (G.c f4) (G.c cd.d3) (G.c qdv.o2) (G.d f7)
  have f176 : G.Pos d (G.R w) a := G.gpq f146 (G.c f4) (G.c cd.d3) (G.c qdw.o2) (G.d f7)
  have f177 : G.Pos d (G.R d) a := G.gpq f147 (G.c f4) (G.c cd.d3) (G.c nd) (G.d f7)
  have f178 : G.Pos d (G.R e) a := G.gpq f148 (G.c f4) (G.c cd.d3) (G.c qde.o2) (G.d f7)
  have f180 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f181 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f173 (G.c ce.d1) f85 (G.d ce.d3) (G.d hab.t1)
  have f183 : G.Pos (G.R a) (G.R v) e := G.gpp f119 (G.c ce.d1) (G.c f130) f181 f85
  have f185 : G.Pos (G.R a) (G.R w) e := G.gpp f125 (G.c ce.d1) (G.c f132) f181 f85
  have f186 : G.Pos (G.R a) (G.R (G.R a)) f := G.gpp f181 (G.c cf.d1) f85 (G.c lef.v0) (G.c ce.d1)
  have f187 : G.Pos (G.R a) (G.R f) e := G.gpp (G.c f108) (G.c ce.d1) (G.c f136) (G.c lue.v0) f68
  have f188 : G.Pos (G.R a) (G.R w) f := G.gpp f185 (G.c cf.d1) (G.c f132) (G.c lef.v0) (G.c ce.d1)
  have f193 : G.Pos e (G.R u) (G.R b) := G.gpm (G.d f66) (G.d rue.v0) lue.v1 (G.c ce.d2) (G.d ce.d1)
  have f194 : G.Pos e (G.R u) (G.R v) := G.gpm (G.d f183) (G.d rue.v0) lue.v1 (G.c rev.u1) (G.d ce.d1)
  have f196 : G.Pos e (G.R u) (G.R f) := G.gpm (G.d f187) (G.d rue.v0) lue.v1 (G.c ref.u1) (G.d ce.d1)
  have f197 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f198 : G.Pos (G.R b) (G.R v) (G.R u) := G.gpq f122 (G.d f193) f109 (G.c rev.v1) (G.d ce.d2)
  have f199 : G.Pos (G.R b) (G.R w) (G.R u) := G.gpq f126 (G.d f193) f109 (G.c rew.v1) (G.d ce.d2)
  have f200 : G.Pos (G.R b) f (G.R u) := G.gpq (G.d cf.d2) (G.d f193) f109 (G.c ref.v0) (G.d ce.d2)
  have f201 : G.Pos e (G.R b) u := G.gpp rev.v1 (G.d rue.u0) (G.c ce.d2) (G.c f97) (G.c rev.u1)
  have f202 : G.Pos e (G.R b) (G.R e) := G.gpp rev.v1 f43 (G.c ce.d2) qev.t2 (G.c rev.u1)
  have f203 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f204 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp f173 (G.c lue.v0) f181 (G.d cu.c2) (G.d ce.d3)
  have f205 : G.Pos (G.R a) (G.R u) a := G.gpp f104 (G.d ce.d3) (G.c lue.v1) f173 f181
  have f206 : G.Pos (G.R a) (G.R v) a := G.gpp f119 (G.d ce.d3) f183 f173 f181
  have f207 : G.Pos (G.R a) (G.R w) a := G.gpp f125 (G.d ce.d3) f185 f173 f181
  have f208 : G.Pos (G.R a) (G.R d) a := G.gpp f172 (G.d ce.d3) (G.c lde.v1) f173 f181
  have f209 : G.Pos (G.R a) (G.R e) a := G.gpp f203 (G.d ce.d3) (G.c f42) f173 f181
  have f210 : G.Pos e (G.R v) a := G.gpq (G.d f183) (G.c lue.u0) (G.c ce.d3) (G.c f97) lue.v0
  have f211 : G.Pos e (G.R w) a := G.gpq (G.d f185) (G.c lue.u0) (G.c ce.d3) (G.c f99) lue.v0
  have f213 : G.Pos (G.R b) (G.R (G.R a)) (G.R f) := G.rotP rfl rfl rfl cf.d1
  have f217 : G.Pos f (G.R v) (G.R b) := G.gpm (G.d f67) (G.d rvf.v0) lvf.v1 (G.c cf.d2) (G.d cf.d1)
  have f218 : G.Pos f (G.R u) (G.R w) := G.gpm (G.d f188) (G.d ruf.v0) luf.v1 (G.c rfw.u1) (G.d cf.d1)
  have f220 : G.Pos (G.R b) (G.R f) (G.R (G.R b)) := G.rotP rfl rfl rfl cf.d2
  have f222 : G.Pos f (G.R b) u := G.gpp rfw.v1 (G.d ruf.u0) (G.c cf.d2) (G.c f100) (G.c rfw.u1)
  have f223 : G.Pos f (G.R b) v := G.gpp rfw.v1 (G.d rvf.u0) (G.c cf.d2) (G.c f118) (G.c rfw.u1)
  have f224 : G.Pos f (G.R b) (G.R f) := G.gpp rfw.v1 f53 (G.c cf.d2) qfw.t2 (G.c rfw.u1)
  have f225 : G.Pos (G.R a) (G.R f) (G.R (G.R a)) := G.rotP rfl rfl rfl cf.d3
  have f226 : G.Pos (G.R a) (G.R f) a := G.gpp f225 (G.d cf.d3) (G.c f52) f173 f186
  have f227 : G.Pos (G.R a) (G.R u) (G.R d) := G.rotP rfl rfl rfl ldu.u0
  have f228 : G.Pos (G.R u) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldu.v0
  have f229 : G.Pos (G.R a) (G.R u) (G.R (G.R d)) := G.rotP rfl rfl rfl ldu.u1
  have f230 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R d)) := G.rotP rfl rfl rfl ldu.v1
  have f231 : G.Pos (G.R a) (G.R d) G.O := G.gpp f172 f10 (G.c ldu.v1) (G.c f0) f204
  have f232 : G.Pos (G.R a) (G.R d) b := G.gpq f227 f68 (G.c f129) (G.c ldu.v1) (G.c f20)
  have f233 : G.Pos (G.R a) (G.R b) (G.R d) := G.gpp f87 (G.c ldu.v1) f80 f227 (G.c f20)
  have f235 : G.Pos (G.R u) (G.R (G.R a)) d := G.rotP rfl rfl (G.cube d).symm ldu.v2
  have f236 : G.Pos (G.R a) (G.R (G.R d)) b := G.gpq f229 f68 (G.c f129) (G.c ldu.v2) (G.c f20)
  have f237 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp f87 (G.c ldu.v2) f80 f229 (G.c f20)
  have f238 : G.Pos (G.R b) (G.R d) (G.R u) := G.rotP rfl rfl rfl rdu.u0
  have f239 : G.Pos (G.R d) (G.R (G.R b)) (G.R u) := G.rotP rfl rfl rfl rdu.v0
  have f241 : G.Pos (G.R b) u (G.R v) := G.gpp (G.c f222) (G.c rdv.v1) (G.c rdu.v0) (G.d f217) (G.c rdf.v0)
  have f242 : G.Pos u v (G.R b) := G.gpq buvf.u0 (G.d rdu.v0) (G.d f222) (G.d bduv.u0) (G.d bduf.u0)
  have f243 : G.Pos (G.R b) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.u1
  have f244 : G.Pos (G.R u) (G.R v) a := G.gpn (G.c f174) (G.c ruv.v1) (G.c f114) (G.d bduv.v1) (G.d rdu.u1)
  have f245 : G.Pos (G.R u) (G.R w) a := G.gpn (G.c f174) (G.c ruw.v1) (G.c f114) (G.d bduw.v1) (G.d rdu.u1)
  have f248 : G.Pos (G.R u) (G.R a) (G.R v) := G.gpm (G.d bduv.v1) (G.d f129) (G.d f144) (G.c ruv.v1) (G.d rdu.u1)
  have f250 : G.Pos (G.R u) (G.R a) (G.R e) := G.gpm (G.d bdue.v1) (G.d f129) (G.d f144) (G.c rue.v1) (G.d rdu.u1)
  have f251 : G.Pos (G.R u) (G.R a) (G.R f) := G.gpm (G.d bduf.v1) (G.d f129) (G.d f144) (G.c ruf.v1) (G.d rdu.u1)
  have f254 : G.Pos (G.R u) (G.R e) (G.R (G.R a)) := G.gpn f235 (G.c rue.v1) (G.c f151) (G.d bdue.v1) (G.d rdu.u1)
  have f256 : G.Pos (G.R u) (G.R b) v := G.gpn (G.d bduv.u1) (G.d f109) (G.c ruv.v0) (G.d rdu.v1) (G.d rdu.u1)
  have f258 : G.Pos (G.R u) (G.R v) u := G.gpn (G.d qdu.t1) (G.c ruv.v1) (G.c f124) (G.d bduv.v1) (G.d rdu.u1)
  have f259 : G.Pos (G.R u) (G.R w) u := G.gpn (G.d qdu.t1) (G.c ruw.v1) (G.c f124) (G.d bduw.v1) (G.d rdu.u1)
  have f262 : G.Pos (G.R u) (G.R w) v := G.gpn (G.d bduv.u1) (G.c ruw.v1) (G.c ruv.v0) (G.d bduw.v1) (G.d rdu.u1)
  have f264 : G.Pos d (G.R v) (G.R (G.R a)) := G.gpp bduv.v1 (G.c f138) (G.c rdv.u1) (G.d f235) (G.c rdu.u1)
  have f265 : G.Pos d (G.R w) (G.R (G.R a)) := G.gpp bduw.v1 (G.c f138) (G.c rdw.u1) (G.d f235) (G.c rdu.u1)
  have f266 : G.Pos d (G.R e) (G.R (G.R a)) := G.gpp bdue.v1 (G.c f138) (G.c rde.u1) (G.d f235) (G.c rdu.u1)
  have f267 : G.Pos d (G.R f) (G.R (G.R a)) := G.gpp bduf.v1 (G.c f138) (G.c rdf.u1) (G.d f235) (G.c rdu.u1)
  have f268 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.v1
  have f269 : G.Pos (G.R b) (G.R (G.R v)) (G.R u) := G.gpp (G.c rev.v2) (G.c rdu.v1) (G.c rdv.v2) (G.d f193) (G.c rde.v0)
  have f270 : G.Pos (G.R b) (G.R (G.R w)) (G.R u) := G.gpp (G.c rew.v2) (G.c rdu.v1) (G.c rdw.v2) (G.d f193) (G.c rde.v0)
  have f271 : G.Pos (G.R b) (G.R e) (G.R u) := G.gpp (G.c f202) (G.c rdu.v1) (G.c rde.v1) (G.d f193) (G.c rde.v0)
  have f272 : G.Pos (G.R b) (G.R f) (G.R u) := G.gpp (G.c ref.v1) (G.c rdu.v1) (G.c rdf.v1) (G.d f193) (G.c rde.v0)
  have f274 : G.Pos (G.R u) (G.R v) (G.R d) := G.gpm (G.d f238) (G.d bduv.v1) (G.d f198) (G.c qdu.t2) (G.d rdu.v1)
  have f275 : G.Pos (G.R u) (G.R w) (G.R d) := G.gpm (G.d f238) (G.d bduw.v1) (G.d f199) (G.c qdu.t2) (G.d rdu.v1)
  have f276 : G.Pos (G.R u) (G.R e) (G.R d) := G.gpm (G.d f238) (G.d bdue.v1) (G.d f271) (G.c qdu.t2) (G.d rdu.v1)
  have f277 : G.Pos (G.R u) (G.R f) (G.R d) := G.gpm (G.d f238) (G.d bduf.v1) (G.d f272) (G.c qdu.t2) (G.d rdu.v1)
  have f278 : G.Pos (G.R b) (G.R d) u := G.rotP rfl rfl (G.cube u).symm rdu.u2
  have f279 : G.Pos (G.R d) (G.R (G.R b)) u := G.rotP rfl rfl (G.cube u).symm rdu.v2
  have f280 : G.Pos (G.R b) (G.R (G.R u)) (G.R a) := G.gpq f243 (G.c f65) (G.c f233) (G.c rdu.v2) (G.c f171)
  have f281 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R u)) := G.gpp f127 (G.c rdu.v2) f162 f243 (G.c f171)
  have f282 : G.Pos G.O (G.R u) (G.R d) := G.rotP G.RO.symm rfl rfl qdu.o1
  have f283 : G.Pos G.O (G.R d) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qdu.o2
  have f284 : G.Pos (G.R u) (G.R (G.R a)) G.O := G.gpp f228 (G.d qdu.o2) f235 (G.c f282) (G.c qdu.t2)
  have f285 : G.Pos (G.R u) (G.R d) b := G.gpp (G.c f282) (G.d rdu.u1) (G.c qdu.t2) (G.c f156) (G.d qdu.o2)
  have f286 : G.Pos (G.R u) (G.R d) u := G.gpp (G.c f282) (G.d qdu.t1) (G.c qdu.t2) (G.d nu) (G.d qdu.o2)
  have f287 : G.Pos (G.R u) (G.R d) v := G.gpp (G.c f282) (G.d bduv.u1) (G.c qdu.t2) (G.d quv.o2) (G.d qdu.o2)
  have f288 : G.Pos (G.R u) (G.R d) w := G.gpp (G.c f282) (G.d bduw.u1) (G.c qdu.t2) (G.d quw.o2) (G.d qdu.o2)
  have f289 : G.Pos (G.R u) (G.R d) e := G.gpp (G.c f282) (G.d bdue.u1) (G.c qdu.t2) (G.d que.o2) (G.d qdu.o2)
  have f290 : G.Pos (G.R u) (G.R d) f := G.gpp (G.c f282) (G.d bduf.u1) (G.c qdu.t2) (G.d quf.o2) (G.d qdu.o2)
  have f295 : G.Pos (G.R u) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl qdu.t1
  have f297 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdu.t2
  have f300 : G.Pos (G.R u) (G.R (G.R u)) d := G.gpq f295 (G.d qdu.o2) (G.c qdu.t2) (G.c f18) (G.c f282)
  have f301 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpn (G.d qdu.t2) (G.c f172) (G.d f147) (G.d f228) (G.d f227)
  have f302 : G.Pos (G.R d) (G.R a) (G.R v) := G.gpq (G.d f147) (G.d f274) (G.d qdv.t2) (G.d f227) (G.d qdu.t2)
  have f303 : G.Pos (G.R d) (G.R a) (G.R w) := G.gpq (G.d f147) (G.d f275) (G.d qdw.t2) (G.d f227) (G.d qdu.t2)
  have f304 : G.Pos (G.R d) (G.R a) (G.R e) := G.gpq (G.d f147) (G.d f276) (G.d qde.t2) (G.d f227) (G.d qdu.t2)
  have f305 : G.Pos (G.R d) (G.R a) (G.R f) := G.gpq (G.d f147) (G.d f277) (G.d qdf.t2) (G.d f227) (G.d qdu.t2)
  have f306 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpn (G.c f285) f301 (G.c f34) (G.d f228) (G.d qdu.t2)
  have f307 : G.Pos (G.R d) (G.R (G.R a)) u := G.gpn (G.c f286) f301 (G.c f39) (G.d f228) (G.d qdu.t2)
  have f308 : G.Pos (G.R d) (G.R (G.R a)) v := G.gpn (G.c f287) f301 (G.c f35) (G.d f228) (G.d qdu.t2)
  have f309 : G.Pos (G.R d) (G.R v) (G.R (G.R a)) := G.gpm (G.d f228) (G.d qdv.t2) (G.d f274) f301 (G.d qdu.t2)
  have f310 : G.Pos (G.R d) (G.R (G.R a)) w := G.gpn (G.c f288) f301 (G.c f36) (G.d f228) (G.d qdu.t2)
  have f311 : G.Pos (G.R d) (G.R w) (G.R (G.R a)) := G.gpm (G.d f228) (G.d qdw.t2) (G.d f275) f301 (G.d qdu.t2)
  have f312 : G.Pos (G.R d) (G.R (G.R a)) e := G.gpn (G.c f289) f301 (G.c f37) (G.d f228) (G.d qdu.t2)
  have f313 : G.Pos (G.R d) (G.R e) (G.R (G.R a)) := G.gpm (G.d f228) (G.d qde.t2) (G.d f276) f301 (G.d qdu.t2)
  have f315 : G.Pos (G.R d) (G.R f) (G.R (G.R a)) := G.gpm (G.d f228) (G.d qdf.t2) (G.d f277) f301 (G.d qdu.t2)
  have f316 : G.Pos (G.R d) (G.R (G.R a)) G.O := G.gpn (G.d f282) f301 (G.d nd) (G.d f228) (G.d qdu.t2)
  have f317 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f279 (G.d qdu.t2) f239 (G.c f39) (G.c f286)
  have f318 : G.Pos (G.R d) (G.R (G.R u)) d := G.gpp (G.c f283) (G.d qdu.t2) (G.c f295) (G.d nd) (G.d f282)
  have f319 : G.Pos (G.R d) (G.R (G.R e)) (G.R u) := G.rotP rfl rfl rfl bdue.v0
  have f320 : G.Pos (G.R e) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bdue.u1
  have f321 : G.Pos (G.R u) (G.R (G.R u)) e := G.gpp (G.c f18) (G.d bdue.u1) f300 (G.d que.o2) (G.d qdu.o2)
  have f322 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R u)) := G.rotP rfl rfl rfl bdue.v1
  have f323 : G.Pos (G.R u) (G.R e) (G.R (G.R u)) := G.gpn f300 (G.c que.t2) f321 (G.d bdue.v1) (G.d bdue.u1)
  have f326 : G.Pos (G.R e) (G.R u) (G.R f) := G.gpq (G.d que.t2) (G.d bdef.v1) (G.d qef.t2) (G.c bdue.v1) (G.d qde.t1)
  have f327 : G.Pos (G.R e) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bdue.u2
  have f328 : G.Pos (G.R d) (G.R (G.R e)) u := G.rotP rfl rfl (G.cube u).symm bdue.v2
  have f329 : G.Pos (G.R e) (G.R (G.R u)) (G.R a) := G.gpq f320 (G.d f148) (G.d f304) (G.c bdue.v2) (G.c qde.t2)
  have f331 : G.Pos (G.R d) (G.R (G.R v)) (G.R u) := G.rotP rfl rfl rfl bduv.v0
  have f332 : G.Pos u (G.R v) (G.R d) := G.gpq (G.d bduv.v0) (G.d f278) (G.d f39) (G.c f241) (G.d rdu.v0)
  have f333 : G.Pos (G.R v) (G.R (G.R a)) u := G.gpp (G.c f309) (G.c bduv.v0) (G.c f264) (G.c f332) (G.c qdv.t2)
  have f336 : G.Pos (G.R v) (G.R d) b := G.gpp (G.c f332) (G.d rdv.u1) (G.c qdv.t2) (G.d ruv.u1) (G.c bduv.v0)
  have f339 : G.Pos (G.R v) (G.R d) v := G.gpp (G.c f332) (G.d qdv.t1) (G.c qdv.t2) (G.c f24) (G.c bduv.v0)
  have f342 : G.Pos (G.R v) (G.R d) e := G.gpp (G.c f332) (G.c bdev.v0) (G.c qdv.t2) (G.d f97) (G.c bduv.v0)
  have f346 : G.Pos (G.R u) (G.R (G.R u)) v := G.gpp f321 (G.d bduv.u1) f300 (G.c buev.v0) (G.d bdue.u1)
  have f347 : G.Pos (G.R u) (G.R (G.R u)) f := G.gpp f346 (G.d bduf.u1) f300 (G.c buvf.v0) (G.d bduv.u1)
  have f349 : G.Pos (G.R u) (G.R (G.R e)) d := G.gpq (G.d f319) (G.d bduv.u1) (G.c qdu.t2) (G.c buev.v2) f287
  have f352 : G.Pos d (G.R e) (G.R (G.R e)) := G.gpp bdue.v1 (G.c bdev.u2) (G.c bdev.u1) (G.d f349) (G.c bduv.u1)
  have f353 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduv.v1
  have f355 : G.Pos (G.R u) (G.R v) (G.R (G.R u)) := G.gpn f300 (G.c quv.t2) f346 (G.d bduv.v1) (G.d bduv.u1)
  have f358 : G.Pos (G.R d) (G.R (G.R v)) u := G.rotP rfl rfl (G.cube u).symm bduv.v2
  have f361 : G.Pos (G.R d) (G.R (G.R f)) (G.R u) := G.rotP rfl rfl rfl bduf.v0
  have f364 : G.Pos (G.R f) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bduf.u1
  have f365 : G.Pos (G.R u) (G.R (G.R u)) b := G.gpp f347 (G.d rdu.u1) f300 (G.c ruf.v0) (G.d bduf.u1)
  have f366 : G.Pos (G.R u) (G.R b) (G.R (G.R u)) := G.gpn f300 (G.d f200) f347 (G.d rdu.v1) (G.d bduf.u1)
  have f369 : G.Pos (G.R u) (G.R w) (G.R (G.R u)) := G.gpn f300 (G.c f218) f347 (G.d bduw.v1) (G.d bduf.u1)
  have f370 : G.Pos (G.R u) (G.R (G.R v)) d := G.gpq (G.d f331) (G.d bduf.u1) (G.c qdu.t2) (G.c buvf.v2) f290
  have f374 : G.Pos d (G.R v) (G.R (G.R v)) := G.gpp bduv.v1 (G.c bdvf.u2) (G.c bdvf.u1) (G.d f370) (G.c bduf.u1)
  have f375 : G.Pos d (G.R e) (G.R (G.R v)) := G.gpp bdue.v1 (G.c bdvf.u2) (G.c bdef.u1) (G.d f370) (G.c bduf.u1)
  have f376 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduf.v1
  have f378 : G.Pos (G.R f) (G.R u) (G.R w) := G.gpq (G.d f196) (G.d bdfw.v1) (G.d befw.v1) (G.c bduf.v1) (G.c bdef.v0)
  have f379 : G.Pos (G.R f) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bduf.u2
  have f380 : G.Pos (G.R d) (G.R (G.R f)) u := G.rotP rfl rfl (G.cube u).symm bduf.v2
  have f383 : G.Pos (G.R d) (G.R (G.R w)) (G.R u) := G.rotP rfl rfl rfl bduw.v0
  have f386 : G.Pos (G.R w) (G.R b) u := G.gpn (G.c bduw.v0) (G.d f126) (G.d ruw.u1) (G.d rdw.v1) (G.d rdw.u1)
  have f389 : G.Pos (G.R u) (G.R (G.R f)) d := G.gpq (G.d f361) (G.d bduw.u1) (G.c qdu.t2) (G.c bufw.v2) f288
  have f393 : G.Pos d (G.R e) (G.R (G.R f)) := G.gpp bdue.v1 (G.c bdfw.u2) (G.c bdew.u1) (G.d f389) (G.c bduw.u1)
  have f395 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduw.v1
  have f398 : G.Pos (G.R w) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bduw.u2
  have f399 : G.Pos (G.R d) (G.R (G.R w)) u := G.rotP rfl rfl (G.cube u).symm bduw.v2
  have f402 : G.Pos (G.R a) (G.R e) (G.R (G.R d)) := G.rotP rfl rfl rfl lde.u1
  have f403 : G.Pos e (G.R d) b := G.gpq (G.d f342) (G.d f61) (G.c rev.u1) (G.c lde.u1) f210
  have f408 : G.Pos e (G.R w) (G.R d) := G.gpp bevw.v1 (G.c lde.u1) f211 (G.d f342) f210
  have f411 : G.Pos e (G.R w) (G.R (G.R a)) := G.gpq (G.d f185) (G.d f312) (G.d f181) f408 lde.v1
  have f415 : G.Pos (G.R a) (G.R f) (G.R (G.R d)) := G.gpp (G.c f251) (G.c lde.v2) f187 f229 (G.c lue.v1)
  have f416 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f417 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f418 : G.Pos (G.R b) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.u1
  have f419 : G.Pos (G.R e) (G.R d) b := G.gpp f327 (G.d rde.u1) (G.c qde.t2) (G.d rue.u1) (G.c bdue.v0)
  have f420 : G.Pos (G.R e) (G.R d) e := G.gpp f419 (G.d qde.t1) (G.c qde.t2) (G.c f43) (G.d rde.u1)
  have f421 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f422 : G.Pos (G.R b) (G.R e) (G.R a) := G.gpq f180 (G.c f65) (G.c f73) (G.c rde.v1) f162
  have f426 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f127 (G.c rde.v2) f162 f418 (G.c f171)
  have f431 : G.Pos (G.R e) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl qde.t1
  have f432 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl qde.t2
  have f433 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f317 f304 f417 (G.d f147) (G.d qde.t2)
  have f434 : G.Pos (G.R d) (G.R (G.R u)) (G.R a) := G.gpp f318 f304 (G.c f320) (G.d f147) (G.d qde.t2)
  have f435 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R b)) := G.gpn f417 f301 f317 f313 (G.d qde.t2)
  have f436 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R u)) := G.gpn (G.c f320) f301 f318 f313 (G.d qde.t2)
  have f437 : G.Pos (G.R d) (G.R (G.R e)) d := G.gpp f328 (G.d qde.t2) (G.c f431) (G.c f39) (G.c f327)
  have f438 : G.Pos (G.R e) (G.R (G.R e)) (G.R a) := G.gpq f431 (G.d f148) (G.d f304) (G.c f352) (G.c qde.t2)
  have f441 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R e)) := G.gpp (G.c f313) (G.c f352) (G.c f266) f431 (G.c qde.t2)
  have f445 : G.Pos (G.R v) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdev.u0
  have f446 : G.Pos (G.R d) (G.R (G.R v)) (G.R e) := G.rotP rfl rfl rfl bdev.v0
  have f448 : G.Pos (G.R v) (G.R (G.R v)) e := G.gpp (G.c f21) (G.c bdev.v0) (G.c f374) (G.d qev.o2) (G.d qdv.o2)
  have f449 : G.Pos (G.R v) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdev.u1
  have f451 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdev.v1
  have f454 : G.Pos (G.R d) (G.R (G.R v)) e := G.rotP rfl rfl (G.cube e).symm bdev.v2
  have f455 : G.Pos (G.R v) (G.R (G.R e)) (G.R a) := G.gpq f449 (G.d f145) (G.d f302) (G.c bdev.v2) (G.c qdv.t2)
  have f457 : G.Pos (G.R f) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdef.u0
  have f460 : G.Pos (G.R f) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.u1
  have f462 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.v1
  have f463 : G.Pos (G.R e) (G.R a) (G.R f) := G.gpm (G.d bdef.v1) (G.d f304) (G.d f148) (G.d f457) (G.c qde.t2)
  have f465 : G.Pos (G.R d) (G.R (G.R f)) e := G.rotP rfl rfl (G.cube e).symm bdef.v2
  have f466 : G.Pos (G.R f) (G.R (G.R e)) (G.R a) := G.gpq f460 (G.d f149) (G.d f305) (G.c bdef.v2) (G.c qdf.t2)
  have f468 : G.Pos (G.R w) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdew.u0
  have f470 : G.Pos (G.R w) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdew.u1
  have f472 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdew.v1
  have f473 : G.Pos (G.R w) (G.R e) (G.R a) := G.gpq f468 (G.d f146) (G.d f303) (G.c bdew.v1) (G.c qdw.t2)
  have f474 : G.Pos (G.R w) (G.R (G.R a)) (G.R e) := G.gpp (G.c f311) (G.c bdew.v1) (G.c f265) f468 (G.c qdw.t2)
  have f475 : G.Pos (G.R d) (G.R (G.R w)) e := G.rotP rfl rfl (G.cube e).symm bdew.v2
  have f476 : G.Pos (G.R w) (G.R (G.R e)) (G.R a) := G.gpq f470 (G.d f146) (G.d f303) (G.c bdew.v2) (G.c qdw.t2)
  have f479 : G.Pos (G.R a) (G.R (G.R u)) b := G.gpq (G.d f434) f69 f232 (G.c luv.v2) (G.c ldv.v1)
  have f482 : G.Pos (G.R d) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rdv.v0
  have f483 : G.Pos (G.R b) (G.R d) v := G.gpp f278 (G.c rdv.v0) (G.c f171) (G.d f242) (G.c rdu.v0)
  have f484 : G.Pos (G.R b) v (G.R v) := G.gpp (G.c f223) (G.c rdv.v1) (G.c rdv.v0) (G.d f217) (G.c rdf.v0)
  have f485 : G.Pos (G.R b) (G.R d) f := G.gpp f483 (G.c rdf.v0) (G.c f171) (G.c f223) (G.c rdv.v0)
  have f486 : G.Pos v (G.R b) (G.R (G.R a)) := G.gpq (G.d rdv.v0) (G.d f308) (G.d f140) (G.d f483) (G.d f35)
  have f487 : G.Pos (G.R b) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.u1
  have f489 : G.Pos (G.R v) (G.R f) (G.R (G.R a)) := G.gpn (G.c f264) (G.c rvf.v1) (G.c f152) (G.d bdvf.v1) (G.d rdv.u1)
  have f492 : G.Pos (G.R v) (G.R w) v := G.gpn (G.d qdv.t1) (G.c rvw.v1) (G.c f115) (G.d bdvw.v1) (G.d rdv.u1)
  have f494 : G.Pos (G.R v) (G.R (G.R v)) b := G.gpp (G.c f21) (G.d rdv.u1) (G.c f374) (G.c f157) (G.d qdv.o2)
  have f497 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.v1
  have f500 : G.Pos (G.R v) (G.R b) (G.R (G.R v)) := G.gpn (G.c f374) (G.d f122) f494 (G.d rdv.v1) (G.d rdv.u1)
  have f503 : G.Pos (G.R d) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rdv.v2
  have f504 : G.Pos (G.R b) (G.R (G.R v)) (G.R a) := G.gpq f487 (G.c f65) (G.c f233) (G.c rdv.v2) (G.c f171)
  have f505 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f127 (G.c rdv.v2) f162 f487 (G.c f171)
  have f507 : G.Pos G.O (G.R d) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qdv.o2
  have f511 : G.Pos (G.R v) (G.R (G.R v)) f := G.gpp (G.c f21) (G.d bdvf.u1) (G.c f374) (G.d qvf.o2) (G.d qdv.o2)
  have f512 : G.Pos (G.R v) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl qdv.t1
  have f514 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdv.t2
  have f516 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R v)) := G.gpp (G.c f309) (G.c f374) (G.c f264) f512 (G.c qdv.t2)
  have f517 : G.Pos (G.R d) (G.R (G.R e)) (G.R a) := G.gpp f437 f302 (G.c f449) (G.d f147) (G.d qdv.t2)
  have f518 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R e)) := G.gpn (G.c f449) f301 f437 f309 (G.d qdv.t2)
  have f519 : G.Pos (G.R d) (G.R (G.R v)) d := G.gpp f358 (G.d qdv.t2) (G.c f512) (G.c f39) (G.d f332)
  have f521 : G.Pos (G.R f) (G.R d) v := G.gpp f379 (G.c bdvf.v0) (G.c qdf.t2) (G.c f117) (G.c bduf.v0)
  have f523 : G.Pos (G.R f) (G.R d) f := G.gpp f521 (G.d qdf.t1) (G.c qdf.t2) (G.c f51) (G.c bdvf.v0)
  have f524 : G.Pos (G.R f) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvf.u1
  have f525 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvf.v1
  have f527 : G.Pos (G.R d) (G.R (G.R f)) v := G.rotP rfl rfl (G.cube v).symm bdvf.v2
  have f529 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R v)) := G.gpp (G.c f315) (G.c bdvf.v2) (G.c f267) f524 (G.c qdf.t2)
  have f531 : G.Pos (G.R w) (G.R b) v := G.gpn (G.c bdvw.v0) (G.d f126) (G.d rvw.u1) (G.d rdw.v1) (G.d rdw.u1)
  have f532 : G.Pos (G.R w) (G.R d) v := G.gpp f398 (G.c bdvw.v0) (G.c qdw.t2) (G.c f116) (G.c bduw.v0)
  have f536 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvw.v1
  have f537 : G.Pos (G.R d) (G.R (G.R w)) v := G.rotP rfl rfl (G.cube v).symm bdvw.v2
  have f540 : G.Pos f (G.R d) b := G.gpq (G.d f485) (G.d f62) (G.c cf.d2) (G.c ldf.u1) (G.c f79)
  have f543 : G.Pos (G.R a) (G.R u) (G.R (G.R e)) := G.gpp f227 (G.c lef.v2) (G.c luf.v1) (G.d f517) (G.c ldf.v1)
  have f546 : G.Pos (G.R b) (G.R d) (G.R f) := G.rotP rfl rfl rfl rdf.u0
  have f548 : G.Pos (G.R b) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.u1
  have f550 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.v1
  have f551 : G.Pos (G.R b) (G.R f) (G.R a) := G.gpq f213 (G.c f65) (G.c f73) (G.c rdf.v1) f162
  have f554 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f127 (G.c rdf.v2) f162 f548 (G.c f171)
  have f555 : G.Pos G.O (G.R f) (G.R d) := G.rotP G.RO.symm rfl rfl qdf.o1
  have f557 : G.Pos (G.R f) (G.R (G.R a)) G.O := G.gpp (G.c f315) (G.d qdf.o2) (G.c f267) (G.c f555) (G.c qdf.t2)
  have f559 : G.Pos (G.R f) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl qdf.t1
  have f560 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdf.t2
  have f561 : G.Pos (G.R d) (G.R (G.R v)) (G.R a) := G.gpp f519 f305 (G.c f524) (G.d f147) (G.d qdf.t2)
  have f562 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R v)) := G.gpn (G.c f524) f301 f519 f315 (G.d qdf.t2)
  have f563 : G.Pos (G.R d) (G.R (G.R f)) d := G.gpp f380 (G.d qdf.t2) (G.c f559) (G.c f39) (G.c f379)
  have f570 : G.Pos (G.R w) (G.R d) (G.R f) := G.rotP rfl rfl rfl bdfw.u0
  have f572 : G.Pos (G.R w) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfw.u1
  have f573 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfw.v1
  have f574 : G.Pos (G.R w) (G.R f) (G.R a) := G.gpq f570 (G.d f146) (G.d f303) (G.c bdfw.v1) (G.c qdw.t2)
  have f576 : G.Pos (G.R d) (G.R (G.R w)) f := G.rotP rfl rfl (G.cube f).symm bdfw.v2
  have f577 : G.Pos (G.R w) (G.R (G.R f)) (G.R a) := G.gpq f572 (G.d f146) (G.d f303) (G.c bdfw.v2) (G.c qdw.t2)
  have f580 : G.Pos (G.R a) (G.R u) (G.R (G.R v)) := G.gpp f227 (G.c lvw.v2) (G.c luw.v1) (G.d f561) (G.c ldw.v1)
  have f581 : G.Pos (G.R a) (G.R e) (G.R (G.R v)) := G.gpp (G.c f304) (G.c lvw.v2) (G.c lew.v1) (G.d f561) (G.c ldw.v1)
  have f585 : G.Pos (G.R b) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.u1
  have f587 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.v1
  have f589 : G.Pos (G.R d) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rdw.v2
  have f590 : G.Pos (G.R b) (G.R (G.R w)) (G.R a) := G.gpq f585 (G.c f65) (G.c f233) (G.c rdw.v2) (G.c f171)
  have f591 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f127 (G.c rdw.v2) f162 f585 (G.c f171)
  have f595 : G.Pos (G.R w) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl qdw.t1
  have f596 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdw.t2
  have f600 : G.Pos (G.R d) (G.R (G.R f)) (G.R a) := G.gpp f563 f303 (G.c f572) (G.d f147) (G.d qdw.t2)
  have f602 : G.Pos (G.R d) (G.R (G.R w)) d := G.gpp f399 (G.d qdw.t2) (G.c f595) (G.c f39) (G.c f398)
  have f603 : G.Pos (G.R b) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl rue.v0
  have f604 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl rue.v1
  have f605 : G.Pos (G.R u) (G.R e) (G.R (G.R w)) := G.gpp f276 (G.c ruw.v2) (G.c rue.v1) (G.d f383) f285
  have f606 : G.Pos (G.R u) (G.R f) (G.R (G.R w)) := G.gpp (G.c f326) (G.c ruw.v2) (G.c ruf.v1) f605 (G.c rue.v1)
  have f607 : G.Pos (G.R b) (G.R (G.R u)) e := G.rotP rfl rfl (G.cube e).symm rue.v2
  have f610 : G.Pos (G.R u) (G.R (G.R u)) u := G.gpp (G.c f18) (G.d que.t1) f321 (G.d nu) (G.d que.o2)
  have f611 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl que.t2
  have f612 : G.Pos (G.R e) (G.R (G.R u)) e := G.gpn (G.d f202) (G.c f323) (G.d que.t2) (G.d f603) (G.c f271)
  have f613 : G.Pos (G.R v) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buev.v0
  have f614 : G.Pos e (G.R (G.R u)) v := G.gpm rev.v0 (G.d f321) (G.d f607) (G.d buev.v0) f193
  have f617 : G.Pos (G.R f) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buef.v0
  have f621 : G.Pos (G.R w) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buew.v0
  have f624 : G.Pos (G.R w) (G.R (G.R u)) e := G.rotP rfl rfl (G.cube e).symm buew.v2
  have f626 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.v1
  have f627 : G.Pos (G.R u) (G.R v) (G.R (G.R w)) := G.gpp f274 (G.c ruw.v2) (G.c ruv.v1) (G.d f383) f285
  have f629 : G.Pos (G.R v) (G.R (G.R w)) e := G.gpp (G.c rvw.v2) (G.d f194) (G.c f627) (G.d rev.u1) (G.d ruv.v1)
  have f631 : G.Pos (G.R b) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm ruv.v2
  have f632 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f228 (G.c ruv.v2) (G.c f151) (G.d f331) f285
  have f635 : G.Pos v (G.R v) (G.R (G.R u)) := G.gpq quv.t2 (G.d f631) (G.d f346) (G.c f484) (G.d f256)
  have f636 : G.Pos (G.R v) (G.R (G.R u)) b := G.gpp (G.c f635) (G.d ruv.v1) (G.c f355) (G.c f115) (G.d quv.t2)
  have f644 : G.Pos (G.R w) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvw.v2
  have f646 : G.Pos (G.R b) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl ruf.v0
  have f647 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl ruf.v1
  have f648 : G.Pos (G.R u) (G.R w) (G.R (G.R w)) := G.gpp (G.c f378) (G.c ruw.v2) (G.c ruw.v1) f606 (G.c ruf.v1)
  have f652 : G.Pos (G.R u) (G.R (G.R f)) (G.R a) := G.gpq (G.d f361) (G.d f129) (G.c f227) (G.c ruf.v2) f285
  have f660 : G.Pos (G.R w) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl bufw.v0
  have f663 : G.Pos (G.R a) (G.R e) (G.R (G.R f)) := G.gpp (G.c f250) (G.c lfw.v2) (G.c lew.v1) (G.d f652) (G.c luw.v1)
  have f666 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl ruw.v1
  have f667 : G.Pos (G.R w) (G.R (G.R u)) b := G.gpp f644 (G.d ruw.v1) (G.c f369) (G.d rvw.u1) (G.c f262)
  have f668 : G.Pos (G.R w) (G.R (G.R w)) b := G.gpp (G.c f26) (G.d ruw.v1) (G.c f648) (G.c f158) f31
  have f669 : G.Pos (G.R b) (G.R (G.R u)) w := G.rotP rfl rfl (G.cube w).symm ruw.v2
  have f670 : G.Pos (G.R u) (G.R (G.R w)) (G.R a) := G.gpq (G.d f383) (G.d f129) (G.c f227) (G.c ruw.v2) f285
  have f671 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f228 (G.c ruw.v2) (G.c f151) (G.d f383) f285
  have f672 : G.Pos (G.R u) (G.R (G.R w)) d := G.gpq (G.d f383) (G.d rdu.u1) (G.c qdu.t2) (G.c ruw.v2) f285
  have f681 : G.Pos e (G.R (G.R u)) b := G.gpq (G.d f607) (G.c rev.u0) (G.c ce.d2) f614 rev.v0
  have f682 : G.Pos (G.R e) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rev.v0
  have f683 : G.Pos (G.R b) (G.R e) (G.R (G.R v)) := G.rotP rfl rfl rfl rev.u1
  have f684 : G.Pos e (G.R w) (G.R (G.R w)) := G.gpp bevw.v1 (G.c rew.u2) (G.c rew.u1) (G.d f629) (G.c rev.u1)
  have f686 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rev.v1
  have f689 : G.Pos (G.R b) (G.R e) v := G.rotP rfl rfl (G.cube v).symm rev.u2
  have f690 : G.Pos e (G.R e) (G.R (G.R v)) := G.gpp (G.d f420) (G.c rev.u2) f43 (G.d f454) f403
  have f691 : G.Pos (G.R e) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rev.v2
  have f692 : G.Pos (G.R (G.R v)) e (G.R (G.R u)) := G.gpp (G.d rev.v2) (G.c f353) (G.c f454) (G.d f626) (G.d f487)
  have f693 : G.Pos (G.R (G.R v)) (G.R v) (G.R e) := G.gpq (G.c f448) (G.d f683) (G.d f690) (G.d f500) (G.d rev.v2)
  have f694 : G.Pos G.O (G.R v) (G.R e) := G.rotP G.RO.symm rfl rfl qev.o1
  have f695 : G.Pos G.O (G.R e) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qev.o2
  have f696 : G.Pos (G.R v) (G.R e) b := G.gpp (G.c f694) (G.d rev.u1) (G.c qev.t2) (G.c f157) (G.d qev.o2)
  have f697 : G.Pos (G.R v) (G.R e) v := G.gpp (G.c f694) (G.d qev.t1) (G.c qev.t2) (G.d nv) (G.d qev.o2)
  have f700 : G.Pos (G.R e) (G.R (G.R v)) (G.R (G.R e)) := G.rotP rfl rfl rfl qev.t2
  have f701 : G.Pos e (G.R e) (G.R (G.R w)) := G.gpq qev.t2 (G.d f475) (G.d f629) (G.d f420) (G.d f342)
  have f704 : G.Pos (G.R e) (G.R (G.R u)) b := G.gpn (G.c f696) f612 (G.c f43) (G.d f613) (G.d qev.t2)
  have f705 : G.Pos (G.R e) (G.R (G.R b)) e := G.gpp f691 (G.d qev.t2) f682 (G.c f47) (G.c f697)
  have f708 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R v)) := G.gpn (G.d f693) f612 (G.c f690) (G.d f613) (G.d qev.t2)
  have f711 : G.Pos (G.R f) (G.R e) (G.R (G.R v)) := G.rotP rfl rfl rfl bevf.u1
  have f712 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R v)) := G.rotP rfl rfl rfl bevf.v1
  have f713 : G.Pos (G.R f) (G.R e) v := G.rotP rfl rfl (G.cube v).symm bevf.u2
  have f714 : G.Pos (G.R e) (G.R (G.R f)) v := G.rotP rfl rfl (G.cube v).symm bevf.v2
  have f716 : G.Pos v (G.R w) (G.R e) := G.gpq (G.d bevw.v0) (G.d f689) (G.d f47) (G.d f531) (G.d rev.v0)
  have f717 : G.Pos (G.R w) (G.R e) b := G.gpp (G.c f716) (G.d rew.u1) (G.c qew.t2) (G.d rvw.u1) (G.c bevw.v0)
  have f722 : G.Pos (G.R e) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl bevw.v1
  have f723 : G.Pos (G.R e) (G.R (G.R w)) v := G.rotP rfl rfl (G.cube v).symm bevw.v2
  have f727 : G.Pos (G.R b) (G.R e) (G.R f) := G.rotP rfl rfl rfl ref.u0
  have f728 : G.Pos (G.R e) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl ref.v0
  have f730 : G.Pos (G.R f) (G.R e) b := G.gpp f713 (G.d ref.u1) (G.c qef.t2) (G.d rvf.u1) (G.c bevf.v0)
  have f734 : G.Pos (G.R (G.R f)) e (G.R (G.R u)) := G.gpp (G.d ref.v2) (G.c f376) (G.c f465) (G.d f647) (G.d f548)
  have f738 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl qef.t2
  have f739 : G.Pos (G.R e) (G.R (G.R b)) (G.R a) := G.gpp f705 f463 f728 (G.d f42) (G.d qef.t2)
  have f743 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R b)) := G.gpn f728 f612 f705 (G.d f617) (G.d qef.t2)
  have f747 : G.Pos (G.R w) (G.R e) (G.R f) := G.rotP rfl rfl rfl befw.u0
  have f749 : G.Pos (G.R w) (G.R (G.R w)) f := G.gpp f668 (G.c befw.v0) (G.c f684) (G.d rfw.u1) (G.d rew.u1)
  have f754 : G.Pos (G.R e) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rew.v0
  have f755 : G.Pos (G.R b) (G.R (G.R a)) w := G.gpp f281 (G.c rew.v0) f166 f669 f607
  have f756 : G.Pos (G.R b) (G.R e) (G.R (G.R w)) := G.rotP rfl rfl rfl rew.u1
  have f757 : G.Pos (G.R w) (G.R b) (G.R (G.R w)) := G.gpn (G.c f684) (G.d f126) f668 (G.d rew.v1) (G.d rew.u1)
  have f758 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rew.v1
  have f760 : G.Pos (G.R e) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rew.v2
  have f762 : G.Pos (G.R (G.R w)) (G.R w) (G.R e) := G.gpq (G.d f684) (G.d f756) (G.d f701) (G.d f757) (G.d rew.v2)
  have f766 : G.Pos (G.R w) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f474 (G.c f684) (G.c f411) (G.c f762) (G.c qew.t2)
  have f767 : G.Pos (G.R e) (G.R (G.R w)) (G.R a) := G.gpp (G.c f701) (G.c f473) (G.d f762) (G.d f42) (G.d qew.t2)
  have f772 : G.Pos (G.R b) (G.R (G.R v)) (G.R f) := G.rotP rfl rfl rfl rvf.v0
  have f774 : G.Pos (G.R b) (G.R (G.R v)) f := G.rotP rfl rfl (G.cube f).symm rvf.v2
  have f779 : G.Pos (G.R w) (G.R (G.R v)) (G.R f) := G.rotP rfl rfl rfl bvfw.v0
  have f780 : G.Pos f (G.R (G.R v)) w := G.gpm rfw.v0 (G.d f511) (G.d f774) (G.d bvfw.v0) f217
  have f782 : G.Pos (G.R w) (G.R (G.R v)) f := G.rotP rfl rfl (G.cube f).symm bvfw.v2
  have f784 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R w)) := G.rotP rfl rfl rfl rvw.v1
  have f785 : G.Pos (G.R b) (G.R (G.R v)) w := G.rotP rfl rfl (G.cube w).symm rvw.v2
  have f789 : G.Pos (G.R w) (G.R (G.R v)) (G.R (G.R w)) := G.rotP rfl rfl rfl qvw.t2
  have f793 : G.Pos (G.R f) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rfw.v0
  have f794 : G.Pos w (G.R b) u := G.gpq (G.d rfw.v0) (G.c buvw.u2) (G.c bufw.u0) (G.d f785) (G.d f780)
  have f795 : G.Pos (G.R b) (G.R f) (G.R (G.R w)) := G.rotP rfl rfl rfl rfw.u1
  have f796 : G.Pos (G.R w) (G.R (G.R v)) b := G.gpp f789 (G.d rfw.u1) f782 f668 f749
  have f797 : G.Pos (G.R f) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rfw.v1
  have f799 : G.Pos f (G.R f) (G.R (G.R w)) := G.gpp (G.d f523) (G.c rfw.u2) f53 (G.d f576) f540
  have f800 : G.Pos (G.R f) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rfw.v2
  have f803 : G.Pos (G.R (G.R w)) (G.R w) (G.R f) := G.gpq (G.c f749) (G.d f795) (G.d f799) (G.d f757) (G.d rfw.v2)
  have f804 : G.Pos G.O (G.R w) (G.R f) := G.rotP G.RO.symm rfl rfl qfw.o1
  have f806 : G.Pos (G.R w) (G.R f) b := G.gpp (G.c f804) (G.d rfw.u1) (G.c qfw.t2) (G.c f158) (G.d qfw.o2)
  have f807 : G.Pos (G.R w) (G.R f) w := G.gpp (G.c f804) (G.d qfw.t1) (G.c qfw.t2) (G.d nw) (G.d qfw.o2)
  have f809 : G.Pos (G.R f) (G.R (G.R w)) (G.R a) := G.gpp (G.c f799) (G.c f574) (G.d f803) (G.d f52) (G.d qfw.t2)
  have f812 : G.Pos (G.R f) (G.R (G.R b)) f := G.gpp f800 (G.d qfw.t2) f793 (G.c f55) (G.c f807)
  have f814 : G.Pos (G.R f) (G.R (G.R b)) e := G.gpp f812 (G.d befw.v1) f793 (G.d qef.t1) (G.d qfw.t2)
  have f820 : G.Pos (G.R y) (G.R (G.R y)) (G.R a) := G.rotP rfl rfl rfl ta.t0
  have f821 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl ta.t1
  have f822 : G.Pos (G.R y) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm ta.t2
  have f823 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.rotP rfl rfl rfl tb.t0
  have f824 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl tb.t1
  have f825 : G.Pos (G.R y) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm tb.t2
  have f826 : G.Pos (G.R y) (G.R (G.R y)) (G.R u) := G.rotP rfl rfl rfl tu.t0
  have f827 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl tu.t1
  have f829 : G.Pos (G.R y) (G.R (G.R y)) (G.R v) := G.rotP rfl rfl rfl tv.t0
  have f830 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl tv.t1
  have f832 : G.Pos (G.R y) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl tw.t0
  have f833 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl tw.t1
  have f835 : G.Pos (G.R y) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl td.t0
  have f836 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl td.t1
  have f837 : G.Pos (G.R y) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm td.t2
  have f838 : G.Pos (G.R y) (G.R (G.R y)) (G.R e) := G.rotP rfl rfl rfl te.t0
  have f840 : G.Pos (G.R y) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm te.t2
  have f841 : G.Pos (G.R y) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl tf.t0
  have f843 : G.Pos (G.R y) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm tf.t2
  have f846 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f83 (G.d f59) (G.c f73) (G.c f13) (G.c f63)
  have f847 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f13) (G.d hab.t2) f846 (G.d nb) (G.d f59)
  have f848 : G.Pos (G.R b) (G.R (G.R b)) (G.R u) := G.gpp (G.c f13) (G.c f87) f846 f168 (G.d f59)
  have f850 : G.Pos (G.R b) (G.R (G.R b)) (G.R w) := G.gpp (G.c f13) (G.c f123) f846 f170 (G.d f59)
  have f851 : G.Pos (G.R b) (G.R (G.R b)) d := G.gpp (G.c f13) (G.c f65) f846 (G.d f70) (G.d f59)
  have f852 : G.Pos (G.R b) (G.R d) G.O := G.gpp f150 (G.d f59) (G.c f233) (G.c f13) f846
  have f854 : G.Pos (G.R b) (G.R e) G.O := G.gpp f197 (G.d f59) f422 (G.c f13) f846
  have f858 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R u)) := G.gpp f228 (G.c f18) f284 f295 (G.c f282)
  have f859 : G.Pos (G.R (G.R u)) G.O (G.R b) := G.gpp (G.d f18) (G.d f243) (G.d f283) (G.d f366) (G.d f295)
  have f861 : G.Pos (G.R (G.R v)) G.O (G.R b) := G.gpp (G.d f21) (G.d f487) (G.d f507) (G.d f500) (G.d f512)
  have f868 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f297 (G.c f231) f434 (G.c f33) (G.c f283)
  have f869 : G.Pos (G.R d) (G.R (G.R d)) d := G.gpp (G.c f33) (G.d f147) f868 (G.d nd) (G.c f231)
  have f870 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f436 (G.c f33) f316 f297 (G.c f283)
  have f871 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f297 (G.c f852) (G.c f243) (G.c f33) (G.c f283)
  have f877 : G.Pos u (G.R b) (G.R (G.R a)) := G.gpq (G.d rdu.v0) (G.d f307) (G.d f139) (G.d f278) (G.d f39)
  have f879 : G.Pos (G.R e) (G.R (G.R e)) (G.R b) := G.gpq f700 (G.c f854) (G.c f683) (G.c f40) (G.c f695)
  have f886 : G.Pos (G.R f) (G.R (G.R b)) (G.R a) := G.gpp f812 (G.c f551) (G.c f220) (G.d f52) (G.d f224)
  have f892 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f59
  have f893 : G.Pos (G.R b) (G.R (G.R u)) b := G.gpp (G.d f859) (G.d hab.t2) f280 (G.d nb) (G.d f59)
  have f894 : G.Pos (G.R b) (G.R (G.R v)) b := G.gpp (G.d f861) (G.d hab.t2) f504 (G.d nb) (G.d f59)
  have f899 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f63
  have f900 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f892) (G.d f73) (G.c f83) (G.d f0) (G.d f63)
  have f901 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R u) := G.gpp (G.c f892) (G.c f163) (G.c f83) (G.c f284) (G.d f63)
  have f904 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R f) := G.gpp (G.c f892) (G.c f213) (G.c f83) (G.c f557) (G.d f63)
  have f906 : G.Pos b (G.R b) u := G.gpq hab.t2 (G.c ruv.u2) (G.d f68) (G.d f894) f131
  have f908 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f73
  have f909 : G.Pos (G.R a) (G.R u) (G.R (G.R b)) := G.gpq f87 (G.d f900) (G.d f846) f104 f73
  have f910 : G.Pos (G.R a) (G.R v) (G.R (G.R b)) := G.gpq f110 (G.d f900) (G.d f846) f119 f73
  have f912 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f908 (G.d f73) (G.c f83) (G.c f173) f900
  have f913 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f173) (G.c f163) f912 (G.d f104) (G.d f73)
  have f914 : G.Pos (G.R (G.R a)) a (G.R v) := G.gpp (G.c f173) (G.c f164) f912 (G.d f119) (G.d f73)
  have f915 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f173) (G.c f165) f912 (G.d f125) (G.d f73)
  have f916 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f173) (G.c f127) f912 (G.d f172) (G.d f73)
  have f917 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f173) (G.c f180) f912 (G.d f203) (G.d f73)
  have f918 : G.Pos (G.R (G.R a)) a (G.R f) := G.gpp (G.c f173) (G.c f213) f912 (G.d f225) (G.d f73)
  have f919 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f127 (G.c f237) (G.c f73) (G.d f871) (G.c f233)
  have f920 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f83
  have f921 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R b)) := G.gpq f281 f197 f83 f603 f180
  have f922 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R b)) := G.gpq f505 f220 f83 f772 f213
  have f923 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f899) (G.d f83) (G.c f908) (G.d f13) (G.d f892)
  have f924 : G.Pos (G.R (G.R b)) (G.R (G.R u)) (G.R (G.R a)) := G.gpq (G.d f921) (G.d f435) (G.d f83) (G.c f268) (G.d f150)
  have f926 : G.Pos (G.R (G.R b)) (G.R (G.R v)) (G.R (G.R a)) := G.gpq (G.d f922) (G.d f435) (G.d f83) (G.c f497) (G.d f150)
  have f928 : G.Pos (G.R b) (G.R (G.R b)) w := G.gpp (G.d f923) (G.c f84) f846 (G.d f76) (G.c f64)
  have f929 : G.Pos (G.R u) (G.R v) (G.R (G.R b)) := G.gpm (G.d f848) f248 (G.d f198) (G.c f909) (G.d f87)
  have f931 : G.Pos (G.R u) (G.R (G.R b)) d := G.gpn (G.d rdu.v1) (G.c f909) (G.d f144) (G.d f848) (G.d f87)
  have f932 : G.Pos a (G.R v) (G.R (G.R b)) := G.gpq (G.d f88) (G.c f923) (G.c f920) (G.c f160) (G.d f14)
  have f933 : G.Pos a u (G.R (G.R b)) := G.gpq cu.c1 f932 (G.c f920) (G.d f96) (G.d f88)
  have f934 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f114) f932 (G.c f920) (G.d f244) (G.d f88)
  have f935 : G.Pos a v (G.R (G.R b)) := G.gpq cv.c1 f932 (G.c f920) (G.d f22) (G.d f88)
  have f936 : G.Pos a w (G.R (G.R b)) := G.gpq cw.c1 f932 (G.c f920) lvw.u1 (G.d f88)
  have f937 : G.Pos a d (G.R (G.R b)) := G.gpq f60 f932 (G.c f920) (G.d f175) (G.d f88)
  have f940 : G.Pos b (G.R v) (G.R (G.R b)) := G.gpp (G.c f122) (G.d f920) f88 (G.d f847) f14
  have f941 : G.Pos b (G.R u) (G.R (G.R b)) := G.gpp ruv.v1 (G.d f920) f114 f940 f88
  have f942 : G.Pos b d (G.R (G.R b)) := G.gpp rdv.u1 (G.d f920) (G.c f60) f940 f88
  have f944 : G.Pos (G.R v) (G.R (G.R b)) u := G.gpp (G.c f932) (G.d ruv.u1) (G.c f940) (G.c f96) (G.c f88)
  have f945 : G.Pos (G.R v) (G.R (G.R b)) v := G.gpp (G.c f932) (G.c f115) (G.c f940) (G.c f22) (G.c f88)
  have f947 : G.Pos (G.R v) (G.R d) a := G.gpp (G.d f482) (G.c f88) f336 (G.c f932) (G.c f940)
  have f948 : G.Pos (G.R v) (G.R e) a := G.gpp (G.d f682) (G.c f88) f696 (G.c f932) (G.c f940)
  have f951 : G.Pos (G.R v) (G.R (G.R u)) a := G.gpp f613 (G.c f88) f636 f948 f696
  have f952 : G.Pos a (G.R w) (G.R (G.R b)) := G.gpq (G.d f92) (G.c f923) (G.c f920) (G.c f161) (G.d f14)
  have f953 : G.Pos b (G.R w) (G.R (G.R b)) := G.gpp (G.c f126) (G.d f920) f92 (G.d f847) f14
  have f954 : G.Pos b (G.R w) w := G.gpp f953 (G.c cw.c1) f92 cw.c3 (G.d f920)
  have f957 : G.Pos (G.R w) (G.R (G.R b)) u := G.gpp (G.c f952) (G.d ruw.u1) (G.c f953) (G.c f98) (G.c f92)
  have f958 : G.Pos (G.R w) (G.R (G.R b)) v := G.gpp (G.c f952) (G.d rvw.u1) (G.c f953) (G.d f111) (G.c f92)
  have f961 : G.Pos (G.R w) (G.R e) a := G.gpp (G.d f754) (G.c f92) f717 (G.c f952) (G.c f953)
  have f962 : G.Pos (G.R w) (G.R f) a := G.gpp (G.d f793) (G.c f92) f806 (G.c f952) (G.c f953)
  have f964 : G.Pos (G.R w) (G.R f) u := G.gpp f962 (G.d ruw.u1) f806 (G.c f98) (G.c f92)
  have f965 : G.Pos (G.R w) (G.R (G.R u)) a := G.gpp f621 (G.c f92) f667 f961 f717
  have f967 : G.Pos (G.R w) (G.R (G.R v)) a := G.gpp f779 (G.c f92) f796 f962 f806
  have f968 : G.Pos (G.R e) (G.R (G.R u)) a := G.gpn (G.c f948) f704 (G.c f94) (G.d f613) (G.c f696)
  have f969 : G.Pos (G.R e) (G.R d) a := G.gpp f320 (G.c f94) f419 f968 f704
  have f970 : G.Pos (G.R e) a (G.R f) := G.gpp (G.c f94) (G.c f747) (G.c f961) (G.c f730) (G.c f717)
  have f971 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq cu.c2 f932 f933 (G.d f206) (G.d f96)
  have f972 : G.Pos a u (G.R (G.R a)) := G.gpp (G.d f96) (G.d f908) f933 (G.c f914) f932
  have f973 : G.Pos a d (G.R (G.R a)) := G.gpq ldu.u0 (G.c f914) f972 (G.d f175) (G.d f96)
  have f974 : G.Pos a (G.R u) (G.R d) := G.gpq (G.d f19) (G.d f947) ldu.u1 (G.d f244) (G.d f96)
  have f975 : G.Pos a u (G.R (G.R u)) := G.gpq luv.u0 (G.d f951) luv.u2 (G.d f96) (G.d f22)
  have f977 : G.Pos u (G.R a) (G.R (G.R b)) := G.gpp f105 (G.c f933) (G.c cu.c2) (G.d f944) f96
  have f978 : G.Pos u (G.R u) (G.R (G.R b)) := G.gpp (G.d f258) (G.c f933) f19 (G.d f944) f96
  have f981 : G.Pos u e (G.R (G.R b)) := G.gpq rue.u0 (G.d f944) (G.d cu.c3) f97 ruv.u1
  have f982 : G.Pos u e (G.R d) := G.gpp f97 (G.d f279) f981 f332 (G.d f944)
  have f992 : G.Pos a (G.R a) (G.R (G.R u)) := G.gpq cu.c2 (G.d f965) f975 (G.d f207) (G.d f98)
  have f993 : G.Pos a u (G.R (G.R v)) := G.gpq cu.c1 (G.d f967) (G.d f91) (G.d f98) (G.d f92)
  have f994 : G.Pos a (G.R u) (G.R (G.R u)) := G.gpq (G.d f19) (G.d f965) f975 (G.d f245) (G.d f98)
  have f995 : G.Pos a (G.R u) (G.R (G.R v)) := G.gpq (G.d f19) (G.d f967) f993 (G.d f245) (G.d f98)
  have f997 : G.Pos a d (G.R (G.R v)) := G.gpq ldu.u0 (G.d f967) f993 (G.d f176) (G.d f98)
  have f998 : G.Pos u (G.R w) (G.R (G.R v)) := G.gpp (G.d f398) (G.c f993) f98 (G.d f358) (G.c ldu.u1)
  have f1000 : G.Pos u e (G.R (G.R v)) := G.gpq rue.u0 f998 ruv.u2 f99 ruw.u1
  have f1005 : G.Pos (G.R w) (G.R (G.R v)) v := G.gpp (G.c f998) (G.c bevw.v0) (G.c bevw.v2) (G.c f116) (G.d f99)
  have f1009 : G.Pos e (G.R (G.R u)) u := G.gpq (G.d f624) (G.c f1000) (G.c f99) (G.c f692) bevw.v2
  have f1013 : G.Pos u f (G.R (G.R b)) := G.gpq ruf.u0 (G.d f957) (G.d cu.c3) f100 ruw.u1
  have f1014 : G.Pos u v (G.R (G.R b)) := G.gpq buvf.u0 (G.d f957) f1013 (G.d f116) f100
  have f1015 : G.Pos u f (G.R d) := G.gpp f100 (G.d f279) f1013 (G.d f398) (G.d f957)
  have f1016 : G.Pos u v (G.R (G.R v)) := G.gpq buvf.u0 f998 buvf.u2 (G.d f116) f100
  have f1018 : G.Pos u (G.R w) (G.R (G.R e)) := G.gpq f100 (G.d f328) buef.u2 (G.d f398) f1015
  have f1019 : G.Pos u e (G.R (G.R e)) := G.gpq buef.u0 f1018 buef.u2 f99 f100
  have f1020 : G.Pos (G.R w) (G.R (G.R e)) f := G.gpp (G.c f1018) (G.c f188) f476 (G.d f100) (G.d f106)
  have f1023 : G.Pos (G.R w) (G.R (G.R e)) v := G.gpp (G.c f1018) (G.d f118) f1020 (G.c f116) (G.d f100)
  have f1034 : G.Pos a (G.R e) (G.R (G.R b)) := G.gpq (G.d f101) (G.d f908) f933 (G.c f917) f972
  have f1035 : G.Pos a (G.R f) (G.R (G.R b)) := G.gpq (G.d f102) f1034 f933 (G.c f970) (G.d f101)
  have f1037 : G.Pos a (G.R f) (G.R d) := G.gpq (G.d f102) (G.d f969) ldu.u1 (G.c f970) (G.d f101)
  have f1039 : G.Pos u (G.R e) (G.R (G.R v)) := G.gpp (G.d f327) (G.c f993) f101 (G.d f358) (G.c ldu.u1)
  have f1040 : G.Pos (G.R e) (G.R (G.R u)) u := G.gpp f968 (G.d f107) f329 (G.c f101) (G.c f209)
  have f1041 : G.Pos (G.R e) u (G.R f) := G.gpq (G.c f101) f463 f970 (G.d f107) (G.c f209)
  have f1042 : G.Pos u (G.R f) (G.R (G.R b)) := G.gpp (G.d f379) (G.c f933) f102 (G.d f279) (G.c ldu.u1)
  have f1043 : G.Pos u (G.R f) (G.R (G.R u)) := G.gpp (G.c f1041) (G.c f975) f102 (G.d f1040) f101
  have f1044 : G.Pos u (G.R f) (G.R (G.R v)) := G.gpp (G.d f379) (G.c f993) f102 (G.d f358) (G.c ldu.u1)
  have f1045 : G.Pos (G.R f) (G.R (G.R v)) a := G.gpn (G.c f962) (G.c f1044) (G.c f102) (G.d f779) (G.c f964)
  have f1046 : G.Pos u (G.R a) (G.R (G.R u)) := G.gpq (G.d lue.v0) f1043 (G.d f1009) f108 f103
  have f1047 : G.Pos u d (G.R (G.R u)) := G.gpq (G.d bdue.u0) f1043 (G.d f1009) (G.d bduf.v0) f103
  have f1048 : G.Pos u (G.R f) (G.R (G.R e)) := G.gpq f103 (G.d f328) f1019 (G.d f379) f982
  have f1052 : G.Pos (G.R f) u (G.R b) := G.gpq (G.c f1042) (G.d ref.v1) (G.c f220) (G.d f103) f814
  have f1053 : G.Pos (G.R f) v (G.R b) := G.gpq (G.c f117) (G.d ref.v1) f1052 (G.c bevf.v0) (G.d f103)
  have f1054 : G.Pos (G.R f) (G.R (G.R b)) v := G.gpp (G.c f1042) (G.c bevf.v0) f814 (G.c f117) (G.d f103)
  have f1060 : G.Pos (G.R (G.R a)) (G.R (G.R u)) a := G.rotP rfl rfl (G.cube a).symm f104
  have f1061 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R a) := G.gpp f1060 (G.d f104) (G.c f858) (G.c f173) f913
  have f1062 : G.Pos (G.R a) (G.R (G.R b)) b := G.gpq f910 f68 (G.c f130) (G.c f977) (G.c f105)
  have f1063 : G.Pos (G.R a) (G.R (G.R b)) v := G.gpq f910 (G.c luv.v0) (G.c f23) (G.c f977) (G.c f105)
  have f1064 : G.Pos (G.R a) (G.R (G.R b)) w := G.gpq f910 (G.c luw.v0) (G.c lvw.v1) (G.c f977) (G.c f105)
  have f1067 : G.Pos u (G.R a) (G.R (G.R e)) := G.gpq (G.c f68) f1018 rue.u2 f106 ruw.u1
  have f1068 : G.Pos u (G.R u) (G.R (G.R e)) := G.gpq f20 f1018 f1067 (G.d f259) f106
  have f1076 : G.Pos u (G.R e) (G.R (G.R e)) := G.gpq f107 (G.d f328) f1067 (G.d f327) ldu.v1
  have f1081 : G.Pos (G.R e) (G.R (G.R e)) v := G.gpp (G.c f1076) (G.d lev.v1) f438 (G.d buev.u1) (G.d f107)
  have f1085 : G.Pos (G.R e) (G.R (G.R f)) u := G.gpp f712 (G.d f107) (G.c f663) (G.c f1039) (G.c f581)
  have f1091 : G.Pos u (G.R b) (G.R (G.R b)) := G.gpq (G.d f80) f1042 f977 (G.c f1052) f108
  have f1092 : G.Pos u (G.R b) (G.R (G.R u)) := G.gpq (G.d f80) f1043 f1046 (G.c f1052) f108
  have f1094 : G.Pos u (G.R b) (G.R (G.R e)) := G.gpq (G.d f80) f1048 f1067 (G.c f1052) f108
  have f1095 : G.Pos b (G.R b) w := G.gpq (G.c f109) cw.c3 ruw.v0 (G.d f847) f941
  have f1100 : G.Pos a v (G.R (G.R a)) := G.gpp f111 (G.d f908) f935 (G.c f915) f952
  have f1101 : G.Pos a e (G.R (G.R a)) := G.gpq lev.u0 (G.c f915) f1100 (G.d f211) f111
  have f1102 : G.Pos a v (G.R (G.R v)) := G.gpq cv.c1 (G.d f967) (G.d f91) f111 (G.d f92)
  have f1103 : G.Pos v (G.R u) (G.R (G.R b)) := G.gpp (G.d f262) (G.c f935) (G.c luv.u1) (G.d f958) (G.c f111)
  have f1106 : G.Pos v (G.R v) (G.R (G.R e)) := G.gpp (G.d f492) (G.c lev.u2) f22 (G.d f1023) (G.c f111)
  have f1107 : G.Pos v d (G.R (G.R v)) := G.gpp (G.d bdvw.v0) (G.c f1102) (G.c ldv.u0) (G.d f1005) (G.c f111)
  have f1109 : G.Pos a (G.R a) (G.R (G.R v)) := G.gpq cv.c2 (G.d f1045) f1102 (G.d f226) f112
  have f1110 : G.Pos v (G.R b) (G.R (G.R b)) := G.gpp (G.c f1053) (G.c f935) (G.c f75) (G.d f1054) (G.c f112)
  have f1115 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f114) (G.d f908) (G.c f920) (G.c f913) f934
  have f1116 : G.Pos a w (G.R (G.R a)) := G.gpq cw.c1 (G.c f913) f1115 luw.u1 (G.d f114)
  have f1117 : G.Pos a b (G.R d) := G.gpp (G.d f114) (G.c f916) f1115 f974 (G.c f913)
  have f1118 : G.Pos (G.R u) (G.R (G.R b)) w := G.gpp (G.c f934) (G.c ruw.v0) (G.c f941) (G.d luw.u1) (G.c f114)
  have f1122 : G.Pos v w (G.R (G.R b)) := G.gpq rvw.u0 (G.d f945) (G.d cv.c3) qvw.t1 (G.d f115)
  have f1123 : G.Pos v b (G.R d) := G.gpp (G.d f115) (G.d f503) (G.d cv.c3) (G.d f339) (G.d f945)
  have f1127 : G.Pos v (G.R v) (G.R (G.R w)) := G.gpq (G.d f115) (G.d f537) rvw.u2 (G.d f339) f1123
  have f1129 : G.Pos v f (G.R (G.R w)) := G.gpq rvf.u0 f1127 rvw.u2 qvf.t1 (G.d f115)
  have f1130 : G.Pos v f (G.R d) := G.gpq rvf.u0 (G.d f339) f1123 qvf.t1 (G.d f115)
  have f1131 : G.Pos v (G.R v) (G.R (G.R f)) := G.gpq (G.d f115) (G.d f527) rvf.u2 (G.d f339) f1123
  have f1134 : G.Pos v f (G.R (G.R f)) := G.gpq rvf.u0 f1131 rvf.u2 qvf.t1 (G.d f115)
  have f1135 : G.Pos (G.R v) (G.R (G.R e)) b := G.gpp (G.c f1106) (G.d f130) f455 (G.c f115) (G.d f23)
  have f1137 : G.Pos (G.R v) (G.R (G.R e)) w := G.gpp (G.c f1106) (G.c rvw.v0) f1135 (G.d qvw.t1) (G.c f115)
  have f1140 : G.Pos u (G.R (G.R e)) a := G.gpm f98 buev.u2 f1018 (G.d luv.u0) (G.d f116)
  have f1141 : G.Pos v (G.R w) (G.R (G.R w)) := G.gpq f118 (G.d f537) f1129 (G.d f532) f1130
  have f1142 : G.Pos v (G.R w) (G.R (G.R f)) := G.gpq f118 (G.d f527) f1134 (G.d f532) f1130
  have f1143 : G.Pos (G.R w) (G.R (G.R f)) f := G.gpp (G.c f1142) (G.c f188) f577 (G.d f118) (G.d f120)
  have f1152 : G.Pos f (G.R b) (G.R (G.R f)) := G.gpp rfw.v1 (G.c f1134) f223 (G.d f1143) (G.c f118)
  have f1154 : G.Pos f (G.R (G.R f)) u := G.gpq (G.d f1143) (G.c buvf.u0) (G.c f100) (G.c f1134) (G.c f118)
  have f1165 : G.Pos (G.R (G.R a)) (G.R (G.R v)) a := G.rotP rfl rfl (G.cube a).symm f119
  have f1166 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R a) := G.gpp f1165 (G.d f119) (G.c f516) (G.c f173) f914
  have f1167 : G.Pos v (G.R a) (G.R (G.R w)) := G.gpq (G.c f69) f1141 rvw.u2 f120 rvw.u1
  have f1168 : G.Pos v (G.R a) (G.R (G.R f)) := G.gpq (G.c f69) f1142 rvf.u2 f120 rvw.u1
  have f1171 : G.Pos v d (G.R (G.R w)) := G.gpq ldv.v0 f1141 f1167 (G.d bdvw.v0) f120
  have f1181 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl f123
  have f1182 : G.Pos b (G.R d) u := G.gpq (G.d f285) (G.c ruv.u0) f124 (G.c f1123) ruv.v0
  have f1183 : G.Pos u w (G.R (G.R b)) := G.gpq ruw.u0 f978 (G.d cu.c3) quw.t1 (G.d f124)
  have f1184 : G.Pos u w (G.R d) := G.gpq ruw.u0 (G.d f286) (G.d f1182) quw.t1 (G.d f124)
  have f1185 : G.Pos u (G.R u) (G.R (G.R w)) := G.gpq (G.d f124) (G.d f399) ruw.u2 (G.d f286) (G.d f1182)
  have f1186 : G.Pos u e (G.R (G.R w)) := G.gpq rue.u0 f1185 ruw.u2 que.t1 (G.d f124)
  have f1187 : G.Pos u (G.R u) (G.R (G.R f)) := G.gpq (G.d f124) (G.d f380) ruf.u2 (G.d f286) (G.d f1182)
  have f1188 : G.Pos u e (G.R (G.R f)) := G.gpq rue.u0 f1187 ruf.u2 que.t1 (G.d f124)
  have f1193 : G.Pos (G.R (G.R a)) (G.R (G.R w)) a := G.rotP rfl rfl (G.cube a).symm f125
  have f1194 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R a) := G.gpp f1193 (G.d f125) (G.c f766) (G.c f173) f915
  have f1196 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R w)) := G.rotP rfl rfl rfl f126
  have f1197 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f127
  have f1198 : G.Pos (G.R b) (G.R d) a := G.gpq f127 (G.d f923) (G.d f912) f150 f83
  have f1199 : G.Pos (G.R a) (G.R (G.R b)) d := G.gpq (G.d f900) (G.d cd.d3) f128 (G.c f971) f173
  have f1201 : G.Pos (G.R a) (G.R (G.R v)) d := G.gpq (G.d f1166) (G.d cd.d3) f128 (G.c f1109) f173
  have f1202 : G.Pos (G.R (G.R a)) (G.R (G.R b)) d := G.gpp f908 (G.c f128) f900 (G.d f973) (G.c f173)
  have f1203 : G.Pos (G.R (G.R a)) (G.R (G.R u)) d := G.gpp f1060 (G.c f128) f1061 (G.d f973) (G.c f173)
  have f1204 : G.Pos (G.R (G.R a)) (G.R (G.R v)) d := G.gpp f1165 (G.c f128) f1166 (G.d f973) (G.c f173)
  have f1205 : G.Pos (G.R (G.R a)) (G.R (G.R w)) d := G.gpp f1193 (G.c f128) f1194 (G.d f973) (G.c f173)
  have f1213 : G.Pos (G.R a) (G.R d) (G.R (G.R w)) := G.gpp f172 (G.c f133) f232 (G.d f1194) f85
  have f1214 : G.Pos (G.R (G.R w)) u (G.R a) := G.gpp (G.d ruw.u2) (G.c f670) (G.d f1185) (G.d f133) (G.d ruw.v2)
  have f1219 : G.Pos (G.R e) (G.R (G.R f)) b := G.gpp f1085 (G.d f134) (G.c f663) (G.d rue.u1) (G.d f107)
  have f1220 : G.Pos (G.R (G.R e)) b (G.R d) := G.gpq (G.d rue.u2) (G.c f517) (G.c f328) (G.d f135) (G.d f1067)
  have f1223 : G.Pos (G.R (G.R f)) u (G.R a) := G.gpp (G.d ruf.u2) (G.c f652) (G.d f1187) (G.d f137) (G.d ruf.v2)
  have f1224 : G.Pos (G.R (G.R f)) b (G.R d) := G.gpq (G.d ruf.u2) (G.c f600) (G.c f380) (G.d f137) f1223
  have f1226 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f908 (G.d f138) f1202 (G.d f1115) (G.d f973)
  have f1227 : G.Pos (G.R (G.R a)) (G.R (G.R u)) b := G.gpp f1060 (G.d f138) f1203 (G.d f1115) (G.d f973)
  have f1228 : G.Pos (G.R (G.R a)) (G.R (G.R w)) b := G.gpp f1193 (G.d f138) f1205 (G.d f1115) (G.d f973)
  have f1231 : G.Pos (G.R (G.R a)) (G.R (G.R u)) e := G.gpp f1227 (G.c f142) f1203 (G.d f154) (G.d f138)
  have f1235 : G.Pos b (G.R (G.R a)) u := G.gpq f138 cu.c3 rdu.u0 (G.d f1226) f942
  have f1236 : G.Pos b (G.R (G.R a)) v := G.gpq f138 cv.c3 rdv.u0 (G.d f1226) f942
  have f1237 : G.Pos b (G.R (G.R a)) w := G.gpq f138 cw.c3 rdw.u0 (G.d f1226) f942
  have f1238 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpq (G.d f34) (G.d f1226) f942 (G.d f306) f138
  have f1239 : G.Pos b (G.R d) (G.R (G.R u)) := G.gpq (G.d f34) (G.d f1227) rdu.u2 (G.d f306) f138
  have f1240 : G.Pos b (G.R d) w := G.gpq (G.d f34) f1237 rdw.u0 (G.d f306) f138
  have f1241 : G.Pos (G.R (G.R a)) (G.R (G.R b)) u := G.gpp f908 (G.c f139) f1202 (G.d f972) (G.d f973)
  have f1242 : G.Pos (G.R (G.R a)) (G.R (G.R u)) u := G.gpp f1060 (G.c f139) f1203 (G.d f972) (G.d f973)
  have f1244 : G.Pos (G.R (G.R a)) (G.R (G.R w)) u := G.gpp f1193 (G.c f139) f1205 (G.d f972) (G.d f973)
  have f1247 : G.Pos u d (G.R (G.R w)) := G.gpq ldu.v0 (G.d f1244) (G.c f1214) (G.d f139) (G.d f204)
  have f1250 : G.Pos u (G.R b) (G.R (G.R w)) := G.gpq (G.d rdu.v0) (G.d f1244) f1247 f877 (G.d f139)
  have f1251 : G.Pos u (G.R d) (G.R (G.R u)) := G.gpq (G.d f39) (G.d f1242) f1047 (G.d f307) (G.d f139)
  have f1255 : G.Pos d (G.R (G.R w)) w := G.gpq (G.d f1205) (G.c bduw.u0) f141 (G.c f1247) f139
  have f1257 : G.Pos (G.R (G.R a)) (G.R (G.R b)) v := G.gpp f908 (G.c f140) f1202 (G.d f1100) (G.d f973)
  have f1258 : G.Pos (G.R (G.R a)) (G.R (G.R u)) v := G.gpp f1060 (G.c f140) f1203 (G.d f1100) (G.d f973)
  have f1259 : G.Pos (G.R (G.R a)) (G.R (G.R v)) v := G.gpp f1165 (G.c f140) f1204 (G.d f1100) (G.d f973)
  have f1260 : G.Pos (G.R (G.R a)) (G.R (G.R w)) v := G.gpp f1193 (G.c f140) f1205 (G.d f1100) (G.d f973)
  have f1263 : G.Pos v (G.R b) (G.R (G.R w)) := G.gpq (G.d rdv.v0) (G.d f1260) f1171 f486 (G.d f140)
  have f1264 : G.Pos v (G.R d) (G.R (G.R u)) := G.gpq (G.d f35) (G.d f1258) bduv.u2 (G.d f308) (G.d f140)
  have f1265 : G.Pos v (G.R d) (G.R (G.R v)) := G.gpq (G.d f35) (G.d f1259) f1107 (G.d f308) (G.d f140)
  have f1269 : G.Pos (G.R (G.R a)) (G.R (G.R w)) w := G.gpp f1193 (G.c f141) f1205 (G.d f1116) (G.d f973)
  have f1270 : G.Pos w (G.R b) (G.R (G.R w)) := G.gpq (G.d rdw.v0) (G.d f1269) (G.d f1255) (G.d f755) (G.d f141)
  have f1273 : G.Pos w (G.R d) (G.R (G.R w)) := G.gpq (G.d f36) (G.d f1269) (G.d f1255) (G.d f310) (G.d f141)
  have f1277 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f150
  have f1278 : G.Pos (G.R b) (G.R (G.R u)) a := G.gpq f243 (G.d f923) f1198 f921 f150
  have f1280 : G.Pos (G.R b) (G.R (G.R w)) a := G.gpq f585 (G.d f923) f1198 (G.c f1196) f150
  have f1282 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f923 (G.d f435) (G.c f908) (G.d f150) (G.d f83)
  have f1283 : G.Pos (G.R (G.R b)) a (G.R (G.R u)) := G.gpp f923 (G.c f268) f1282 (G.d f921) (G.d f150)
  have f1284 : G.Pos (G.R (G.R b)) a (G.R (G.R v)) := G.gpp f923 (G.c f497) f1282 (G.d f922) (G.d f150)
  have f1285 : G.Pos (G.R (G.R b)) a (G.R (G.R w)) := G.gpp f923 (G.c f587) f1282 f1196 (G.d f150)
  have f1286 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R u)) := G.gpp (G.c f846) (G.c f268) (G.c f433) (G.d f921) (G.d f150)
  have f1288 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R w)) := G.gpp (G.c f846) (G.c f587) (G.c f433) f1196 (G.d f150)
  have f1289 : G.Pos (G.R (G.R b)) b (G.R (G.R u)) := G.gpp (G.c f847) (G.c f268) (G.d f1238) (G.d f921) (G.d f150)
  have f1290 : G.Pos (G.R (G.R b)) b (G.R (G.R v)) := G.gpp (G.c f847) (G.c f497) (G.d f1238) (G.d f922) (G.d f150)
  have f1291 : G.Pos (G.R (G.R b)) b (G.R (G.R w)) := G.gpp (G.c f847) (G.c f587) (G.d f1238) f1196 (G.d f150)
  have f1292 : G.Pos (G.R (G.R b)) u (G.R (G.R u)) := G.gpp (G.d f1091) (G.c f268) (G.c f279) (G.d f921) (G.d f150)
  have f1293 : G.Pos (G.R (G.R b)) u (G.R (G.R v)) := G.gpp (G.d f1091) (G.c f497) (G.c f279) (G.d f922) (G.d f150)
  have f1294 : G.Pos (G.R (G.R b)) u (G.R (G.R w)) := G.gpp (G.d f1091) (G.c f587) (G.c f279) f1196 (G.d f150)
  have f1295 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R u)) := G.gpp (G.c f848) (G.c f268) (G.c f239) (G.d f921) (G.d f150)
  have f1296 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R v)) := G.gpp (G.c f848) (G.c f497) (G.c f239) (G.d f922) (G.d f150)
  have f1297 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R w)) := G.gpp (G.c f848) (G.c f587) (G.c f239) f1196 (G.d f150)
  have f1298 : G.Pos (G.R (G.R b)) v (G.R (G.R u)) := G.gpp (G.d f1110) (G.c f268) (G.c f503) (G.d f921) (G.d f150)
  have f1305 : G.Pos (G.R (G.R b)) v (G.R (G.R v)) := G.gpp (G.d f1110) (G.c f497) (G.c f503) (G.d f922) (G.d f150)
  have f1306 : G.Pos (G.R (G.R b)) v (G.R (G.R w)) := G.gpp (G.d f1110) (G.c f587) (G.c f503) f1196 (G.d f150)
  have f1311 : G.Pos (G.R (G.R b)) d (G.R (G.R v)) := G.gpp (G.c f851) (G.c f497) (G.c f317) (G.d f922) (G.d f150)
  have f1314 : G.Pos (G.R (G.R b)) w (G.R (G.R w)) := G.gpp (G.c f928) (G.c f587) (G.c f589) f1196 (G.d f150)
  have f1316 : G.Pos (G.R (G.R b)) d (G.R (G.R w)) := G.gpp (G.c f851) (G.c f587) (G.c f317) f1196 (G.d f150)
  have f1320 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R d)) := G.gpp f268 f871 (G.c f150) f297 (G.c f243)
  have f1321 : G.Pos e (G.R (G.R a)) (G.R (G.R f)) := G.gpp (G.d f1231) (G.c ref.u2) (G.c f154) (G.c f734) f681
  have f1323 : G.Pos a (G.R u) (G.R (G.R w)) := G.gpq (G.d f114) (G.d f1280) (G.d f93) (G.c f159) (G.d f14)
  have f1327 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R a) := G.gpp (G.c f1321) (G.d f73) (G.c f554) (G.c f181) (G.c f166)
  have f1328 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f172
  have f1329 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f1328 (G.d f172) (G.c f870) (G.c f173) f916
  have f1330 : G.Pos a (G.R a) (G.R (G.R w)) := G.gpq hab.t1 (G.d f1193) (G.d f93) (G.d f173) f1115
  have f1331 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpp (G.d f173) (G.c f1197) f971 (G.d f1328) (G.d f908)
  have f1332 : G.Pos a (G.R u) (G.R (G.R d)) := G.gpq (G.d f205) (G.d f1328) f1331 (G.c f913) (G.d f173)
  have f1333 : G.Pos a (G.R d) (G.R (G.R u)) := G.gpq (G.d f208) (G.d f1060) f992 (G.c f916) (G.d f173)
  have f1335 : G.Pos a (G.R v) (G.R (G.R d)) := G.gpq (G.d f206) (G.d f1328) f1331 (G.c f914) (G.d f173)
  have f1336 : G.Pos a (G.R d) (G.R (G.R v)) := G.gpq (G.d f208) (G.d f1165) f1109 (G.c f916) (G.d f173)
  have f1337 : G.Pos a (G.R e) (G.R (G.R v)) := G.gpq (G.d f209) (G.d f1165) f1109 (G.c f917) (G.d f173)
  have f1340 : G.Pos a (G.R d) (G.R (G.R w)) := G.gpq (G.d f208) (G.d f1193) f1330 (G.c f916) (G.d f173)
  have f1341 : G.Pos a (G.R e) (G.R (G.R w)) := G.gpq (G.d f209) (G.d f1193) f1330 (G.c f917) (G.d f173)
  have f1342 : G.Pos a (G.R f) (G.R (G.R w)) := G.gpq (G.d f226) (G.d f1193) f1330 (G.c f918) (G.d f173)
  have f1344 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f208) (G.d f1328) f1331 (G.c f916) (G.d f173)
  have f1345 : G.Pos a (G.R e) (G.R (G.R d)) := G.gpq (G.d f209) (G.d f1328) f1331 (G.c f917) (G.d f173)
  have f1346 : G.Pos a (G.R f) (G.R (G.R d)) := G.gpq (G.d f226) (G.d f1328) f1331 (G.c f918) (G.d f173)
  have f1348 : G.Pos (G.R a) (G.R (G.R w)) d := G.gpq (G.d f1194) (G.d cd.d3) f128 (G.c f1330) f173
  have f1350 : G.Pos (G.R a) (G.R (G.R d)) d := G.gpq (G.d f1329) (G.d cd.d3) f128 (G.c f1331) f173
  have f1351 : G.Pos (G.R (G.R a)) (G.R (G.R d)) b := G.gpp f1328 (G.c f85) f1329 (G.d f1115) (G.c f173)
  have f1352 : G.Pos (G.R (G.R a)) (G.R (G.R d)) u := G.gpp f1328 (G.c f204) f1329 (G.d f972) (G.c f173)
  have f1359 : G.Pos (G.R (G.R a)) (G.R (G.R d)) e := G.gpp f1328 (G.c f181) f1329 (G.d f1101) (G.c f173)
  have f1362 : G.Pos a d (G.R (G.R w)) := G.gpq f60 f1323 (G.d f93) (G.d f174) (G.d f114)
  have f1363 : G.Pos a d (G.R (G.R d)) := G.gpp (G.d f174) (G.c f1197) f937 f1332 f934
  have f1364 : G.Pos (G.R u) (G.R (G.R d)) d := G.gpp (G.c f1332) (G.d f144) (G.c f229) (G.c f174) (G.c f205)
  have f1365 : G.Pos (G.R u) (G.R (G.R d)) b := G.gpp (G.c f1332) (G.d rdu.u1) f1364 (G.c f114) (G.c f174)
  have f1366 : G.Pos (G.R u) (G.R b) (G.R (G.R d)) := G.gpn f1364 (G.d f159) (G.c f1332) (G.d rdu.v1) (G.c f174)
  have f1376 : G.Pos d (G.R (G.R d)) b := G.gpq (G.d f1364) (G.d f60) (G.c rdu.u1) (G.c f1363) f174
  have f1377 : G.Pos d (G.R b) (G.R (G.R d)) := G.gpp rdu.v1 (G.c f1363) (G.c f77) (G.d f1364) f174
  have f1380 : G.Pos d (G.R v) (G.R (G.R d)) := G.gpp bduv.v1 (G.c f1363) f175 (G.d f1364) f174
  have f1387 : G.Pos (G.R v) (G.R (G.R d)) b := G.gpp (G.c f1335) (G.d rdv.u1) (G.c f1380) (G.c f88) (G.c f175)
  have f1389 : G.Pos (G.R v) (G.R (G.R d)) u := G.gpp (G.c f1335) (G.c bduv.v0) (G.c f1380) (G.c f96) (G.c f175)
  have f1391 : G.Pos (G.R v) (G.R (G.R d)) w := G.gpp (G.c f1335) (G.d bdvw.u1) (G.c f1380) (G.d lvw.u1) (G.c f175)
  have f1403 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq f77 f1344 f1363 (G.d f1198) (G.d f177)
  have f1404 : G.Pos (G.R d) (G.R (G.R d)) b := G.gpp (G.c f1344) (G.c f34) f869 (G.d f1117) (G.c f177)
  have f1405 : G.Pos (G.R d) (G.R (G.R d)) u := G.gpp (G.c f1344) (G.c f39) f869 (G.d ldu.u1) (G.c f177)
  have f1406 : G.Pos (G.R d) (G.R (G.R e)) a := G.gpp f322 (G.c f177) f437 (G.c f1333) f318
  have f1407 : G.Pos (G.R d) (G.R (G.R f)) a := G.gpp f376 (G.c f177) f563 (G.c f1333) f318
  have f1418 : G.Pos (G.R e) (G.R (G.R f)) a := G.gpp f712 (G.c f178) (G.c f393) (G.c f1337) (G.c f375)
  have f1428 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f180
  have f1431 : G.Pos e (G.R b) (G.R (G.R d)) := G.gpq (G.d f66) (G.d f1359) lde.v2 (G.d f166) (G.d f181)
  have f1443 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f197
  have f1444 : G.Pos (G.R (G.R b)) (G.R (G.R v)) (G.R (G.R u)) := G.gpq (G.d f922) (G.d f743) (G.d f921) (G.c f686) (G.d f197)
  have f1445 : G.Pos (G.R (G.R b)) (G.R (G.R w)) (G.R (G.R u)) := G.gpq f1196 (G.d f743) (G.d f921) (G.c f758) (G.d f197)
  have f1447 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R e)) := G.gpp f686 f879 (G.c f197) f700 (G.c f683)
  have f1448 : G.Pos (G.R b) (G.R (G.R d)) u := G.gpp (G.c f1403) (G.c f201) (G.c f1431) (G.d f74) (G.d f78)
  have f1449 : G.Pos (G.R b) (G.R (G.R d)) b := G.gpp f1448 (G.d ce.d2) (G.c f1431) (G.c f906) (G.c f201)
  have f1451 : G.Pos u (G.R (G.R w)) a := G.gpm (G.c f74) f1186 f1250 (G.d lue.u0) (G.d f201)
  have f1452 : G.Pos u (G.R b) (G.R (G.R f)) := G.gpq (G.d f201) (G.d f380) f1188 (G.d f278) f982
  have f1455 : G.Pos e (G.R (G.R f)) a := G.gpq ref.v2 (G.c lue.u0) (G.c f78) (G.c f1188) f201
  have f1456 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f203
  have f1457 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R a) := G.gpp f1456 (G.d f203) (G.c f441) (G.c f173) f917
  have f1458 : G.Pos (G.R (G.R a)) (G.R (G.R e)) u := G.gpp f1456 (G.c f204) f1457 (G.d f972) (G.c f173)
  have f1459 : G.Pos (G.R (G.R a)) (G.R (G.R e)) b := G.gpp f1458 (G.c f85) f1457 (G.c f1235) (G.c f204)
  have f1465 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpq hab.t1 (G.d f1406) (G.d f95) (G.d f208) f1117
  have f1466 : G.Pos a (G.R a) (G.R (G.R f)) := G.gpq hab.t1 (G.d f1407) (G.d f90) (G.d f208) f1117
  have f1467 : G.Pos a (G.R b) (G.R (G.R e)) := G.gpq (G.d f64) (G.d f1406) f1465 (G.d f1198) (G.d f208)
  have f1468 : G.Pos a (G.R b) (G.R (G.R f)) := G.gpq (G.d f64) (G.d f1407) f1466 (G.d f1198) (G.d f208)
  have f1471 : G.Pos a (G.R v) (G.R (G.R e)) := G.gpq (G.d f206) (G.d f1406) f1465 (G.d f947) (G.d f208)
  have f1472 : G.Pos a (G.R v) (G.R (G.R f)) := G.gpq (G.d f206) (G.d f1407) f1466 (G.d f947) (G.d f208)
  have f1475 : G.Pos a (G.R e) (G.R (G.R e)) := G.gpq (G.d f209) (G.d f1406) f1465 (G.d f969) (G.d f208)
  have f1476 : G.Pos a (G.R f) (G.R (G.R e)) := G.gpq (G.d f226) (G.d f1406) f1465 f1037 (G.d f208)
  have f1477 : G.Pos a (G.R f) (G.R (G.R f)) := G.gpq (G.d f226) (G.d f1407) f1466 f1037 (G.d f208)
  have f1478 : G.Pos (G.R a) (G.R (G.R e)) d := G.gpq (G.d f517) (G.d cd.d3) (G.c f147) (G.c f1465) f208
  have f1479 : G.Pos (G.R a) (G.R (G.R f)) d := G.gpq (G.d f600) (G.d cd.d3) (G.c f147) (G.c f1466) f208
  have f1480 : G.Pos a u (G.R (G.R f)) := G.gpq lue.u0 f1472 (G.d f1455) (G.d f96) (G.d f210)
  have f1486 : G.Pos (G.R (G.R b)) a (G.R (G.R f)) := G.rotP rfl (G.cube a).symm rfl f213
  have f1487 : G.Pos (G.R f) (G.R (G.R v)) (G.R (G.R b)) := G.gpm (G.d f904) (G.d f772) f529 (G.c f220) (G.d f213)
  have f1488 : G.Pos (G.R (G.R b)) (G.R (G.R f)) b := G.rotP rfl rfl (G.cube b).symm f220
  have f1489 : G.Pos (G.R (G.R b)) (G.R (G.R w)) (G.R (G.R v)) := G.gpq f1196 (G.d f1487) (G.d f922) (G.c f797) (G.d f220)
  have f1491 : G.Pos (G.R b) (G.R (G.R f)) v := G.gpp (G.c f1452) (G.c f223) (G.c f1152) (G.d f242) (G.c f222)
  have f1493 : G.Pos u f (G.R (G.R u)) := G.gpp (G.d f222) (G.c f1292) f1013 f1092 f1091
  have f1494 : G.Pos u v (G.R (G.R u)) := G.gpq buvf.u0 f1092 f1493 f242 (G.d f222)
  have f1496 : G.Pos u v (G.R (G.R f)) := G.gpq buvf.u0 f1452 (G.d f1154) f242 (G.d f222)
  have f1498 : G.Pos v (G.R (G.R w)) a := G.gpm (G.c f75) f1129 f1263 (G.d lvf.u0) (G.d f223)
  have f1499 : G.Pos v (G.R (G.R f)) a := G.gpm (G.c f75) f1134 (G.d f1491) (G.d lvf.u0) (G.d f223)
  have f1500 : G.Pos (G.R (G.R a)) (G.R (G.R f)) a := G.rotP rfl rfl (G.cube a).symm f225
  have f1501 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl f227
  have f1502 : G.Pos (G.R (G.R u)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f228
  have f1503 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.d f924) (G.c f230) f901 f1501 (G.c f858)
  have f1504 : G.Pos (G.R (G.R d)) (G.R u) (G.R (G.R b)) := G.gpq (G.c f1365) (G.d f1503) (G.c f1277) (G.d f230) (G.c f1351)
  have f1505 : G.Pos (G.R (G.R d)) (G.R b) (G.R (G.R b)) := G.gpq (G.d f1366) (G.d f1503) f1504 (G.d f919) (G.d f230)
  have f1510 : G.Pos b (G.R (G.R u)) (G.R (G.R d)) := G.gpq (G.d f479) (G.d f1277) (G.d f236) (G.c f1289) (G.d f1062)
  have f1511 : G.Pos b (G.R (G.R v)) (G.R (G.R d)) := G.gpq f131 (G.d f1277) (G.d f236) (G.c f1290) (G.d f1062)
  have f1512 : G.Pos b (G.R (G.R w)) (G.R (G.R d)) := G.gpq f133 (G.d f1277) (G.d f236) (G.c f1291) (G.d f1062)
  have f1514 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R b)) := G.gpq (G.c f236) (G.d f1503) (G.c f1277) (G.c f1329) (G.c f1351)
  have f1515 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R u)) := G.gpq (G.c f236) (G.d f1501) (G.d f1510) (G.c f1329) (G.c f1351)
  have f1516 : G.Pos (G.R (G.R d)) d (G.R (G.R b)) := G.gpq (G.c f1376) f1514 (G.c f1277) (G.c f1350) (G.c f236)
  have f1522 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R v)) := G.gpq (G.c f236) (G.d f514) (G.d f1511) (G.c f868) (G.c f1404)
  have f1525 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R w)) := G.gpq (G.c f236) (G.d f596) (G.d f1512) (G.c f868) (G.c f1404)
  have f1528 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R d)) := G.gpp f921 (G.c f237) f280 (G.c f1505) f846
  have f1530 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R d)) := G.gpp (G.c f1196) (G.c f237) f590 (G.c f1505) f846
  have f1545 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R u)) := G.rotP rfl rfl rfl f238
  have f1546 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R u) := G.gpp f1443 (G.c f239) (G.c f421) (G.d f941) (G.d f1238)
  have f1547 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R u) := G.gpp f1488 (G.c f239) (G.c f550) (G.d f941) (G.d f1238)
  have f1551 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R u)) := G.gpp f1547 (G.c f268) (G.c f550) f1295 (G.c f239)
  have f1554 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R v)) := G.gpp (G.d f1504) (G.c f497) (G.c f1320) f1296 (G.c f239)
  have f1555 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R v)) := G.gpp f1546 (G.c f497) (G.c f421) f1296 (G.c f239)
  have f1559 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R w)) := G.gpp (G.d f1504) (G.c f587) (G.c f1320) f1297 (G.c f239)
  have f1560 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R w)) := G.gpp f1546 (G.c f587) (G.c f421) f1297 (G.c f239)
  have f1561 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R w)) := G.gpp f1547 (G.c f587) (G.c f550) f1297 (G.c f239)
  have f1563 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R e)) := G.gpq f295 (G.d f1546) (G.d f319) (G.c f1295) (G.d f239)
  have f1565 : G.Pos (G.R u) (G.R (G.R v)) (G.R (G.R e)) := G.gpq (G.d f331) (G.d f1546) (G.d f319) (G.c f1296) (G.d f239)
  have f1566 : G.Pos (G.R u) (G.R (G.R v)) (G.R (G.R f)) := G.gpq (G.d f331) (G.d f1547) (G.d f361) (G.c f1296) (G.d f239)
  have f1567 : G.Pos (G.R u) (G.R (G.R w)) (G.R (G.R e)) := G.gpq (G.d f383) (G.d f1546) (G.d f319) (G.c f1297) (G.d f239)
  have f1568 : G.Pos (G.R u) (G.R (G.R w)) (G.R (G.R f)) := G.gpq (G.d f383) (G.d f1547) (G.d f361) (G.c f1297) (G.d f239)
  have f1569 : G.Pos (G.R (G.R b)) (G.R (G.R d)) u := G.rotP rfl rfl (G.cube u).symm f243
  have f1570 : G.Pos (G.R (G.R u)) (G.R (G.R v)) a := G.gpn (G.d f1333) (G.c f626) (G.c f1278) (G.d f353) (G.d f243)
  have f1571 : G.Pos (G.R (G.R u)) (G.R (G.R w)) a := G.gpn (G.d f1333) (G.c f666) (G.c f1278) (G.d f395) (G.d f243)
  have f1572 : G.Pos (G.R (G.R u)) (G.R (G.R e)) a := G.gpn (G.d f1333) (G.c f604) (G.c f1278) (G.d f322) (G.d f243)
  have f1573 : G.Pos (G.R (G.R u)) (G.R (G.R f)) a := G.gpn (G.d f1333) (G.c f647) (G.c f1278) (G.d f376) (G.d f243)
  have f1574 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R a) := G.gpn (G.c f434) (G.c f626) (G.c f280) (G.d f353) (G.d f243)
  have f1575 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R a) := G.gpn (G.c f434) (G.c f666) (G.c f280) (G.d f395) (G.d f243)
  have f1576 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R a) := G.gpn (G.c f434) (G.c f604) (G.c f280) (G.d f322) (G.d f243)
  have f1577 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R a) := G.gpn (G.c f434) (G.c f647) (G.c f280) (G.d f376) (G.d f243)
  have f1578 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R (G.R v)) := G.gpm (G.d f353) (G.d f281) (G.d f436) (G.c f626) (G.d f243)
  have f1580 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R (G.R e)) := G.gpm (G.d f322) (G.d f281) (G.d f436) (G.c f604) (G.d f243)
  have f1581 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R (G.R f)) := G.gpm (G.d f376) (G.d f281) (G.d f436) (G.c f647) (G.d f243)
  have f1582 : G.Pos (G.R (G.R u)) (G.R (G.R v)) b := G.gpn (G.d f1239) (G.c f626) (G.c f893) (G.d f353) (G.d f243)
  have f1583 : G.Pos (G.R (G.R u)) (G.R (G.R w)) b := G.gpn (G.d f1239) (G.c f666) (G.c f893) (G.d f395) (G.d f243)
  have f1584 : G.Pos (G.R (G.R u)) (G.R (G.R e)) b := G.gpn (G.d f1239) (G.c f604) (G.c f893) (G.d f322) (G.d f243)
  have f1585 : G.Pos (G.R (G.R u)) (G.R (G.R f)) b := G.gpn (G.d f1239) (G.c f647) (G.c f893) (G.d f376) (G.d f243)
  have f1587 : G.Pos (G.R (G.R u)) (G.R (G.R w)) u := G.gpn (G.d f1251) (G.c f666) (G.d f1092) (G.d f395) (G.d f243)
  have f1588 : G.Pos (G.R (G.R u)) (G.R (G.R e)) u := G.gpn (G.d f1251) (G.c f604) (G.d f1092) (G.d f322) (G.d f243)
  have f1592 : G.Pos (G.R (G.R u)) (G.R (G.R v)) v := G.gpn (G.d f1264) (G.c f626) (G.c f631) (G.d f353) (G.d f243)
  have f1593 : G.Pos (G.R (G.R u)) (G.R (G.R w)) v := G.gpn (G.d f1264) (G.c f666) (G.c f631) (G.d f395) (G.d f243)
  have f1594 : G.Pos (G.R (G.R u)) (G.R (G.R e)) v := G.gpn (G.d f1264) (G.c f604) (G.c f631) (G.d f322) (G.d f243)
  have f1595 : G.Pos (G.R (G.R u)) (G.R (G.R f)) v := G.gpn (G.d f1264) (G.c f647) (G.c f631) (G.d f376) (G.d f243)
  have f1598 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R d)) := G.gpn (G.c f297) (G.c f626) (G.c f1528) (G.d f353) (G.d f243)
  have f1604 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R d)) := G.gpn (G.c f297) (G.c f666) (G.c f1528) (G.d f395) (G.d f243)
  have f1607 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R d)) := G.gpn (G.c f297) (G.c f604) (G.c f1528) (G.d f322) (G.d f243)
  have f1608 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R d)) := G.gpn (G.c f297) (G.c f647) (G.c f1528) (G.d f376) (G.d f243)
  have f1612 : G.Pos (G.R (G.R d)) b u := G.rotP rfl (G.cube b).symm (G.cube u).symm f268
  have f1617 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R u) := G.gpn (G.c f331) (G.c f784) (G.c f269) (G.d f536) (G.d f487)
  have f1633 : G.Pos (G.R (G.R b)) (G.R (G.R d)) v := G.gpp f1569 (G.c f503) (G.c f1320) (G.d f1014) (G.c f279)
  have f1634 : G.Pos (G.R (G.R b)) (G.R (G.R d)) w := G.gpp f1569 (G.c f589) (G.c f1320) (G.d f1183) (G.c f279)
  have f1636 : G.Pos u b (G.R (G.R u)) := G.gpp (G.d f1182) (G.c f1292) (G.d cu.c3) f1251 (G.d f279)
  have f1637 : G.Pos u w (G.R (G.R u)) := G.gpp f1184 (G.c f1292) f1183 f1251 (G.d f279)
  have f1639 : G.Pos u (G.R (G.R v)) (G.R (G.R d)) := G.gpq (G.d f358) (G.d f1569) (G.d f1405) (G.c f1293) (G.d f279)
  have f1640 : G.Pos u w (G.R (G.R w)) := G.gpp f1184 (G.c f1294) f1183 (G.d f399) (G.d f279)
  have f1641 : G.Pos u (G.R (G.R w)) (G.R (G.R d)) := G.gpq (G.d f399) (G.d f1569) (G.d f1405) (G.c f1294) (G.d f279)
  have f1645 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R (G.R d)) := G.gpp (G.c f1578) (G.c f919) (G.c f505) f1501 (G.c f281)
  have f1648 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R (G.R d)) := G.gpp (G.c f1580) (G.c f919) (G.c f426) f1501 (G.c f281)
  have f1649 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R (G.R d)) := G.gpp (G.c f1581) (G.c f919) (G.c f554) f1501 (G.c f281)
  have f1655 : G.Pos (G.R (G.R u)) a b := G.gpp f1502 (G.d f1239) (G.d f1333) (G.c f1510) (G.c f297)
  have f1658 : G.Pos (G.R (G.R d)) a b := G.gpn (G.d f1510) (G.d f1344) (G.c f1404) (G.d f1502) (G.d f297)
  have f1659 : G.Pos (G.R (G.R d)) (G.R (G.R v)) a := G.gpm (G.d f1502) (G.d f514) (G.d f1598) (G.d f1344) (G.d f297)
  have f1660 : G.Pos (G.R (G.R d)) (G.R (G.R w)) a := G.gpm (G.d f1502) (G.d f596) (G.d f1604) (G.d f1344) (G.d f297)
  have f1661 : G.Pos (G.R (G.R d)) (G.R (G.R e)) a := G.gpm (G.d f1502) (G.d f432) (G.d f1607) (G.d f1344) (G.d f297)
  have f1662 : G.Pos (G.R (G.R d)) (G.R (G.R f)) a := G.gpm (G.d f1502) (G.d f560) (G.d f1608) (G.d f1344) (G.d f297)
  have f1663 : G.Pos (G.R (G.R b)) (G.R (G.R e)) d := G.gpp f1443 (G.c f317) (G.c f421) (G.d f942) (G.d f1238)
  have f1664 : G.Pos (G.R (G.R b)) (G.R (G.R f)) d := G.gpp f1488 (G.c f317) (G.c f550) (G.d f942) (G.d f1238)
  have f1666 : G.Pos d (G.R (G.R v)) (G.R (G.R e)) := G.gpq (G.d f519) (G.d f1663) (G.d f437) (G.c f1311) (G.d f317)
  have f1669 : G.Pos d (G.R (G.R w)) (G.R (G.R e)) := G.gpq (G.d f602) (G.d f1663) (G.d f437) (G.c f1316) (G.d f317)
  have f1670 : G.Pos d (G.R (G.R w)) (G.R (G.R f)) := G.gpq (G.d f602) (G.d f1664) (G.d f563) (G.c f1316) (G.d f317)
  have f1671 : G.Pos (G.R (G.R e)) (G.R (G.R u)) (G.R (G.R v)) := G.gpq (G.d f1563) (G.d f451) (G.d f1565) (G.c f322) (G.c f319)
  have f1672 : G.Pos (G.R (G.R e)) (G.R (G.R u)) (G.R (G.R w)) := G.gpq (G.d f1563) (G.d f472) (G.d f1567) (G.c f322) (G.c f319)
  have f1674 : G.Pos (G.R (G.R e)) (G.R (G.R d)) u := G.rotP rfl rfl (G.cube u).symm f320
  have f1675 : G.Pos (G.R (G.R d)) e u := G.rotP rfl (G.cube e).symm (G.cube u).symm f322
  have f1676 : G.Pos (G.R (G.R e)) (G.R (G.R u)) (G.R (G.R f)) := G.gpq (G.d f611) (G.d f462) (G.d f738) (G.c f322) (G.d f431)
  have f1678 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R a) := G.gpp f1674 (G.c f517) (G.c f432) (G.d f1067) (G.c f328)
  have f1679 : G.Pos (G.R (G.R e)) (G.R (G.R d)) b := G.gpp f1674 f1220 (G.c f432) (G.d rue.u2) (G.c f328)
  have f1680 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R b) := G.gpp f1674 (G.d f418) (G.c f432) (G.d f1094) (G.c f328)
  have f1691 : G.Pos (G.R (G.R v)) (G.R (G.R w)) a := G.gpn (G.d f1336) f1617 (G.d f995) (G.d f536) (G.c f331)
  have f1692 : G.Pos (G.R (G.R v)) (G.R (G.R f)) a := G.gpn (G.d f1336) (G.c f1566) (G.d f995) (G.d f525) (G.c f331)
  have f1693 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R a) := G.gpn (G.c f561) f1617 (G.d f580) (G.d f536) (G.c f331)
  have f1694 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R a) := G.gpn (G.c f561) (G.c f1566) (G.d f580) (G.d f525) (G.c f331)
  have f1708 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R (G.R e)) := G.gpn (G.c f451) f1617 (G.c f1565) (G.d f536) (G.c f331)
  have f1712 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R (G.R e)) := G.gpn (G.c f451) (G.c f1566) (G.c f1565) (G.d f525) (G.c f331)
  have f1714 : G.Pos v b (G.R (G.R u)) := G.gpp (G.d ruv.v0) (G.c f1298) (G.d cv.c3) (G.d f346) f1103
  have f1716 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R b)) := G.gpq (G.c f1478) (G.c f1546) (G.c f1663) (G.d f543) (G.c f349)
  have f1717 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R v)) := G.gpq (G.c f1478) (G.d f1565) (G.d f1666) (G.d f543) (G.c f349)
  have f1718 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R w)) := G.gpq (G.c f1478) (G.d f1567) (G.d f1669) (G.d f543) (G.c f349)
  have f1722 : G.Pos (G.R (G.R d)) v u := G.rotP rfl (G.cube v).symm (G.cube u).symm f353
  have f1723 : G.Pos (G.R (G.R v)) (G.R (G.R u)) (G.R (G.R w)) := G.gpq (G.d f708) (G.d f536) (G.d f722) (G.c f353) (G.c f446)
  have f1724 : G.Pos (G.R (G.R v)) (G.R (G.R u)) (G.R (G.R f)) := G.gpq (G.d f708) (G.d f525) (G.d f712) (G.c f353) (G.c f446)
  have f1725 : G.Pos (G.R (G.R v)) (G.R (G.R d)) v := G.gpp (G.c f1639) (G.d f1265) (G.c f514) (G.d f1016) (G.c f358)
  have f1731 : G.Pos (G.R (G.R f)) (G.R (G.R d)) u := G.rotP rfl rfl (G.cube u).symm f364
  have f1732 : G.Pos b (G.R (G.R u)) w := G.gpq (G.d f365) cw.c3 ruw.v0 (G.c f1289) f941
  have f1735 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R a) := G.gpp f1731 (G.c f600) (G.c f560) f1223 (G.c f380)
  have f1736 : G.Pos (G.R (G.R f)) (G.R (G.R d)) b := G.gpp f1731 f1224 (G.c f560) (G.d ruf.u2) (G.c f380)
  have f1737 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R b) := G.gpp f1731 (G.d f548) (G.c f560) (G.d f1452) (G.c f380)
  have f1738 : G.Pos (G.R (G.R f)) (G.R (G.R d)) v := G.gpp f1731 (G.c f527) (G.c f560) (G.d f1496) (G.c f380)
  have f1747 : G.Pos (G.R (G.R f)) (G.R a) (G.R (G.R b)) := G.gpq (G.c f1479) (G.c f1547) (G.c f1664) (G.c f652) (G.c f389)
  have f1748 : G.Pos (G.R (G.R f)) (G.R a) (G.R (G.R w)) := G.gpq (G.c f1479) (G.d f1568) (G.d f1670) (G.c f652) (G.c f389)
  have f1749 : G.Pos (G.R (G.R d)) w u := G.rotP rfl (G.cube w).symm (G.cube u).symm f395
  have f1750 : G.Pos (G.R (G.R w)) a w := G.gpp (G.c f1451) (G.d f1273) (G.d f1340) (G.d f1640) (G.c f399)
  have f1755 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f416
  have f1756 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R a)) := G.gpq f1428 (G.d f435) (G.c f908) (G.c f421) f1282
  have f1762 : G.Pos (G.R (G.R e)) b (G.R (G.R w)) := G.gpp f1220 (G.c f1560) (G.c f1443) (G.d f472) (G.d f421)
  have f1778 : G.Pos (G.R (G.R v)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f445
  have f1779 : G.Pos (G.R (G.R v)) a (G.R (G.R e)) := G.gpp (G.c f1659) (G.c f451) (G.d f1336) f1778 (G.c f514)
  have f1780 : G.Pos (G.R (G.R v)) (G.R (G.R e)) (G.R (G.R a)) := G.gpq f1778 (G.d f562) (G.c f1645) (G.c f451) (G.c f514)
  have f1781 : G.Pos (G.R (G.R e)) (G.R (G.R w)) a := G.gpm (G.d f1779) (G.d f472) (G.d f1708) (G.c f1406) (G.d f451)
  have f1782 : G.Pos (G.R (G.R e)) (G.R (G.R f)) a := G.gpm (G.d f1779) (G.d f462) (G.d f1712) (G.c f1406) (G.d f451)
  have f1784 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R f)) := G.gpq (G.d f518) (G.d f1712) (G.d f462) (G.c f1780) (G.d f451)
  have f1785 : G.Pos (G.R (G.R e)) (G.R (G.R w)) (G.R (G.R d)) := G.gpm (G.d f1778) (G.d f472) (G.d f1708) (G.c f432) (G.d f451)
  have f1786 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R d)) := G.gpm (G.d f1778) (G.d f462) (G.d f1712) (G.c f432) (G.d f451)
  have f1789 : G.Pos (G.R (G.R d)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f497
  have f1799 : G.Pos (G.R (G.R d)) w v := G.rotP rfl (G.cube w).symm (G.cube v).symm f536
  have f1800 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f546
  have f1803 : G.Pos (G.R (G.R f)) b (G.R (G.R w)) := G.gpp f1224 (G.c f1561) (G.c f1488) (G.d f573) (G.d f550)
  have f1809 : G.Pos (G.R (G.R w)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f570
  have f1810 : G.Pos (G.R (G.R w)) a (G.R (G.R f)) := G.gpp (G.c f1660) (G.c f573) (G.d f1340) f1809 (G.c f596)
  have f1812 : G.Pos (G.R (G.R d)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f587
  have f1814 : G.Pos w b (G.R (G.R w)) := G.gpp (G.d f1240) (G.c f1314) (G.d cw.c3) f1273 (G.d f589)
  have f1816 : G.Pos (G.R (G.R b)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f603
  have f1818 : G.Pos (G.R (G.R f)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f617
  have f1819 : G.Pos (G.R (G.R w)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f621
  have f1820 : G.Pos (G.R (G.R b)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f646
  have f1821 : G.Pos (G.R (G.R w)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f660
  have f1822 : G.Pos (G.R (G.R b)) (G.R (G.R e)) v := G.rotP rfl rfl (G.cube v).symm f683
  have f1823 : G.Pos (G.R (G.R e)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f686
  have f1824 : G.Pos (G.R (G.R b)) (G.R (G.R e)) w := G.gpp f1822 (G.c f760) (G.c f1447) (G.d f1122) (G.c f691)
  have f1826 : G.Pos v (G.R (G.R w)) (G.R (G.R e)) := G.gpq (G.d f723) (G.d f1822) (G.d f1081) (G.c f1306) (G.d f691)
  have f1828 : G.Pos (G.R (G.R f)) (G.R (G.R e)) v := G.rotP rfl rfl (G.cube v).symm f711
  have f1831 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R a) := G.gpp f1828 (G.d f663) (G.c f738) (G.d f1168) (G.c f714)
  have f1832 : G.Pos (G.R (G.R f)) (G.R (G.R e)) b := G.gpp f1828 (G.c f1219) (G.c f738) (G.d rvf.u2) (G.c f714)
  have f1842 : G.Pos (G.R (G.R e)) w v := G.rotP rfl (G.cube w).symm (G.cube v).symm f722
  have f1844 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f727
  have f1845 : G.Pos (G.R (G.R w)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f747
  have f1846 : G.Pos (G.R (G.R e)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f758
  have f1847 : G.Pos (G.R (G.R b)) v (G.R (G.R f)) := G.rotP rfl (G.cube v).symm rfl f772
  have f1848 : G.Pos (G.R (G.R w)) v (G.R (G.R f)) := G.rotP rfl (G.cube v).symm rfl f779
  have f1852 : G.Pos (G.R (G.R y)) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl f820
  have f1853 : G.Pos (G.R (G.R y)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f821
  have f1854 : G.Pos (G.R (G.R y)) y (G.R a) := G.rotP rfl (G.cube y).symm rfl f822
  have f1855 : G.Pos (G.R (G.R y)) y (G.R (G.R b)) := G.rotP rfl (G.cube y).symm rfl f823
  have f1856 : G.Pos (G.R (G.R y)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f824
  have f1857 : G.Pos (G.R (G.R y)) y (G.R b) := G.rotP rfl (G.cube y).symm rfl f825
  have f1858 : G.Pos (G.R (G.R y)) y (G.R (G.R u)) := G.rotP rfl (G.cube y).symm rfl f826
  have f1859 : G.Pos (G.R (G.R y)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f827
  have f1861 : G.Pos (G.R (G.R y)) y (G.R (G.R v)) := G.rotP rfl (G.cube y).symm rfl f829
  have f1862 : G.Pos (G.R (G.R y)) y v := G.rotP rfl (G.cube y).symm (G.cube v).symm f830
  have f1864 : G.Pos (G.R (G.R y)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f832
  have f1865 : G.Pos (G.R (G.R y)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f833
  have f1867 : G.Pos (G.R (G.R y)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f835
  have f1868 : G.Pos (G.R (G.R y)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f836
  have f1869 : G.Pos (G.R (G.R y)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f837
  have f1870 : G.Pos (G.R (G.R y)) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl f838
  have f1872 : G.Pos (G.R (G.R y)) y (G.R e) := G.rotP rfl (G.cube y).symm rfl f840
  have f1873 : G.Pos (G.R (G.R y)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f841
  have f1875 : G.Pos (G.R (G.R y)) y (G.R f) := G.rotP rfl (G.cube y).symm rfl f843
  rcases G.gp ma (G.memR ma) my (rne01 na) (Dis.n00 disay) (Dis.n10 disay) with h | h
  · have h1876 := h
    have f1877 : G.Pos (G.R a) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl h1876
    have f1878 : G.Pos (G.R (G.R a)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f1877
    have g1879 : G.Pos a (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp ma (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disad) (Dis.n02 disay) (Dis.n22 disdy) with h | h
      · exfalso
        have f10089 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1331 (G.c f1878) (G.d f173) h (G.d f1328)
        have f10091 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f971 (G.c f1197) f10089 f1331
        have f10097 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm h f1330 (G.d f1660) f10089 f1331
        have f10100 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm h f1465 (G.d f1661) f10089 f1331
        have f10102 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm h f1466 (G.d f1662) f10089 f1331
        have f10182 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f10091) f1855 (G.c f10089) f1853
        have f10185 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R w)) := G.gpq f1854 (G.d f10097) f1864 (G.c f10089) f1853
        have f10186 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R e)) := G.gpq f1854 (G.d f10100) f1870 (G.c f10089) f1853
        have f10199 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f10091) (G.d f1514) (G.d f10182) f1197 (G.d f971)
        have f10201 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f10091) (G.d f1716) (G.d f10182) f1428 (G.d f971)
        have f10203 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f10091) (G.d f1747) (G.d f10182) f1486 (G.d f971)
        have f10204 : G.Pos (G.R (G.R y)) (G.R (G.R a)) (G.R (G.R b)) := G.gpq f1852 (G.d f10091) f1855 (G.d f1878) f1853
        have f10300 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f10097) (G.d f1525) (G.d f10185) (G.c f1660) (G.d f1330)
        have f10302 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f10097) (G.d f1718) (G.d f10185) (G.c f1781) (G.d f1330)
        have f10304 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f10097) (G.d f1748) (G.d f10185) f1810 (G.d f1330)
        have f10321 : G.Pos (G.R (G.R e)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f10100) f1678 (G.d f10186) (G.c f1661) (G.d f1465)
        have f10322 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f10186) f1782 (G.c f10100) (G.c f1831) (G.d f1465)
        have f10332 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d h) (G.d f10322) (G.d f10102) (G.c f10321) (G.d f10100)
        have f10560 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.d f10182) (G.c f1181) (G.d f10204) f1288 (G.c f900)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), h, (G.d f1782), (G.d f1781), (G.c f1428), f10100, (G.c f1810), (G.c f1486), f10102, (G.c f1285), f10097, f10091, (G.d f1786), (G.d f1785), (G.c f1755), (G.d f10321), (G.c f1809), (G.c f1800), (G.c f10332), (G.c f1559), (G.d f10300), (G.d f10199), (G.c f1845), (G.c f1844), f10322, (G.c f1560), (G.d f10302), (G.d f10201), (G.c f1561), (G.d f10304), (G.d f10203), (G.d f10560)⟩
      · exact h
    have f1880 : G.Pos (G.R a) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g1879
    have f1881 : G.Pos (G.R (G.R a)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f1880
    have g1882 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := by
      rcases G.gp ma (G.memR (G.memR me)) (G.memR (G.memR my)) (Dis.n02 disae) (Dis.n02 disay) (Dis.n22 disey) with h | h
      · exfalso
        have f9562 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1465 (G.c f1878) (G.d f173) h (G.d f1456)
        have f9563 : G.Pos a (G.R (G.R y)) b := G.gpn (G.d f95) f9562 hab.t1 h f1465
        have f9564 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f971 (G.c f1428) f9562 f1465
        have f9565 : G.Pos a (G.R (G.R y)) u := G.gpn (G.d f1140) f9562 cu.c2 h f1465
        have f9566 : G.Pos a (G.R (G.R y)) v := G.gpn lev.u2 f9562 cv.c2 h f1465
        have f9568 : G.Pos a (G.R (G.R y)) w := G.gpn lew.u2 f9562 cw.c2 h f1465
        have f9585 : G.Pos (G.R (G.R y)) b (G.R (G.R e)) := G.gpq f1856 (G.d h) f1870 (G.c f9563) f1853
        have f9653 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f9564) f1855 (G.c f9562) f1853
        have f9657 : G.Pos b u (G.R (G.R y)) := G.gpq (G.c rue.u2) (G.d f9563) (G.c f9585) (G.c cu.c1) f95
        have f9659 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1679) (G.d f9563) (G.c f9585) (G.d f1658) f95
        have f9667 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.gpp (G.c f9564) (G.c f1063) (G.d f9653) (G.d f935) (G.d f971)
        have f9668 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.gpp (G.c f9564) (G.c f1064) (G.d f9653) (G.d f936) (G.d f971)
        have f9691 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f9565) ruv.u0 (G.d luv.u0) (G.c f9657) (G.d cu.c1)
        have f9692 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f9565) ruw.u0 (G.d luw.u0) (G.c f9657) (G.d cu.c1)
        have f9693 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldu.u2) (G.c f9657) (G.d f1612) (G.d f9565) (G.d cu.c1)
        have f9708 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpp (G.c f9691) (G.c g1879) (G.c f9566) (G.d f9693) (G.c f9565)
        have f9710 : G.Pos (G.R (G.R y)) w (G.R (G.R d)) := G.gpp (G.c f9692) (G.c g1879) (G.c f9568) (G.d f9693) (G.c f9565)
        have f9714 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d cv.c1) (G.d f9667) (G.d f9566) (G.d cv.c3) (G.c f935)
        have f9715 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f9566) rvw.u0 (G.d lvw.u0) f9714 (G.d cv.c1)
        have f9741 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d cw.c1) (G.d f9668) (G.d f9568) (G.d cw.c3) (G.c f936)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨f9563, f9568, f9566, f9565, g1879, cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f9741), (G.c f9714), (G.d f9657), (G.d f9659), (G.c f9715), (G.c f9692), f9710, (G.c f9691), f9708, (G.d f9693), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩
      · exact h
    have f1883 : G.Pos (G.R a) y e := G.rotP rfl (G.cube y).symm (G.cube e).symm g1882
    have f1884 : G.Pos a (G.R (G.R y)) (G.R (G.R u)) := G.gpp (G.c f1878) (G.d f1572) g1882 (G.d f1060) (G.d f1456)
    have f1885 : G.Pos (G.R (G.R a)) (G.R y) (G.R e) := G.rotP rfl rfl rfl f1883
    have f1886 : G.Pos (G.R a) y u := G.gpp (G.c h1876) (G.c lue.v0) f1883 (G.d cu.c2) (G.d ce.d3)
    have f1887 : G.Pos (G.R (G.R a)) (G.R y) (G.R u) := G.gpp (G.c f1877) (G.d f254) f1885 (G.d f104) (G.d f203)
    have g1888 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := by
      rcases G.gp ma (G.memR (G.memR mf)) (G.memR (G.memR my)) (Dis.n02 disaf) (Dis.n02 disay) (Dis.n22 disfy) with h | h
      · exfalso
        have f9101 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1466 (G.c f1878) (G.d f173) h (G.d f1500)
        have f9102 : G.Pos a (G.R (G.R y)) b := G.gpn (G.d f90) f9101 hab.t1 h f1466
        have f9103 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f971 (G.c f1486) f9101 f1466
        have f9104 : G.Pos a (G.R (G.R y)) u := G.gpn f1480 f9101 cu.c2 h f1466
        have f9105 : G.Pos a (G.R (G.R y)) v := G.gpn (G.d f1499) f9101 cv.c2 h f1466
        have f9106 : G.Pos a (G.R (G.R y)) w := G.gpn lfw.u2 f9101 cw.c2 h f1466
        have f9122 : G.Pos (G.R (G.R y)) b (G.R (G.R f)) := G.gpq f1856 (G.d h) f1873 (G.c f9102) f1853
        have f9193 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f9103) f1855 (G.c f9101) f1853
        have f9195 : G.Pos b u (G.R (G.R y)) := G.gpq (G.c ruf.u2) (G.d f9102) (G.c f9122) (G.c cu.c1) f90
        have f9197 : G.Pos b v (G.R (G.R y)) := G.gpq (G.c rvf.u2) (G.d f9102) (G.c f9122) (G.c cv.c1) f90
        have f9199 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1736) (G.d f9102) (G.c f9122) (G.d f1658) f90
        have f9208 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.gpp (G.c f9103) (G.c f1064) (G.d f9193) (G.d f936) (G.d f971)
        have f9225 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f9104) ruv.u0 (G.d luv.u0) (G.c f9195) (G.d cu.c1)
        have f9226 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f9104) ruw.u0 (G.d luw.u0) (G.c f9195) (G.d cu.c1)
        have f9227 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldu.u2) (G.c f9195) (G.d f1612) (G.d f9104) (G.d cu.c1)
        have f9238 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpp (G.c f9225) (G.c g1879) (G.c f9105) (G.d f9227) (G.c f9104)
        have f9239 : G.Pos (G.R (G.R y)) w (G.R (G.R d)) := G.gpp (G.c f9226) (G.c g1879) (G.c f9106) (G.d f9227) (G.c f9104)
        have f9243 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f9105) rvw.u0 (G.d lvw.u0) (G.c f9197) (G.d cv.c1)
        have f9257 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d cw.c1) (G.d f9208) (G.d f9106) (G.d cw.c3) (G.c f936)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨f9102, f9106, f9105, f9104, g1879, cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f9257), (G.d f9197), (G.d f9195), (G.d f9199), (G.c f9243), (G.c f9226), f9239, (G.c f9225), f9238, (G.d f9227), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩
      · exact h
    have f1889 : G.Pos (G.R a) y f := G.rotP rfl (G.cube y).symm (G.cube f).symm g1888
    have f1890 : G.Pos a (G.R (G.R y)) (G.R (G.R v)) := G.gpp (G.c f1878) (G.d f1692) g1888 (G.d f1165) (G.d f1500)
    have f1891 : G.Pos (G.R (G.R a)) (G.R y) (G.R f) := G.rotP rfl rfl rfl f1889
    have f1893 : G.Pos (G.R (G.R a)) (G.R y) (G.R v) := G.gpp (G.c f1877) (G.d f489) f1891 (G.d f119) (G.d f225)
    have g1894 : G.Pos b (G.R (G.R y)) (G.R (G.R u)) := by
      rcases G.gp mb (G.memR (G.memR mu)) (G.memR (G.memR my)) (Dis.n02 disbu) (Dis.n02 disby) (Dis.n22 disuy) with h | h
      · exfalso
        have f8663 : G.Pos (G.R b) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm h
        have f8664 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R a) := G.gpq (G.d f1884) (G.c f479) (G.d f992) (G.c h) f1655
        have f8667 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R y)) := G.gpp (G.d f1283) (G.c h) (G.d f1289) (G.d f1884) f1655
        have f8677 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R y)) := G.gpp f1572 (G.c h) f1584 (G.d f1884) f1655
        have f8681 : G.Pos (G.R (G.R y)) b a := G.gpq f1856 (G.c f1884) f1853 (G.d h) f1858
        have f8682 : G.Pos (G.R (G.R y)) b (G.R (G.R b)) := G.gpq f1856 (G.d f8667) f1855 (G.d h) f1858
        have f8685 : G.Pos (G.R (G.R y)) b (G.R (G.R e)) := G.gpq f1856 (G.d f8677) f1870 (G.d h) f1858
        have f8688 : G.Pos u y a := G.gpq (G.d f1886) (G.c f74) (G.c cu.c2) (G.c f8663) (G.d f80)
        have f8690 : G.Pos u b y := G.gpn f8688 (G.d f906) (G.c f8663) (G.d cu.c1) (G.c f74)
        have f8693 : G.Pos u v y := G.gpn f8688 f242 (G.c f8663) (G.d luv.u0) (G.c f74)
        have f8695 : G.Pos u w y := G.gpn f8688 (G.d f794) (G.c f8663) (G.d luw.u0) (G.c f74)
        have f8698 : G.Pos u y (G.R (G.R d)) := G.gpp (G.c f8663) (G.c ldu.u2) f8688 (G.d f1448) (G.c f74)
        have f8711 : G.Pos (G.R (G.R y)) (G.R a) a := G.gpq f1854 (G.c f1884) f1853 (G.c f8664) f1858
        have f8804 : G.Pos (G.R (G.R e)) (G.R (G.R y)) v := G.gpp (G.d f8685) (G.c f1594) (G.c f8677) f1823 (G.c f1584)
        have f8820 : G.Pos a (G.R (G.R y)) u := G.gpp (G.d f8681) cu.c2 (G.d f8711) cu.c1 hab.t1
        have f8821 : G.Pos a (G.R (G.R y)) v := G.gpp (G.d f8681) cv.c2 (G.d f8711) cv.c1 hab.t1
        have f8822 : G.Pos a (G.R (G.R y)) w := G.gpp (G.d f8681) cw.c2 (G.d f8711) cw.c1 hab.t1
        have f8823 : G.Pos a b y := G.gpq (G.d f8681) h1876 (G.d f1853) hab.t1 (G.d f8711)
        have f8825 : G.Pos b u (G.R (G.R y)) := G.gpq cu.c3 (G.c f8681) (G.c f8682) (G.c cu.c1) (G.d f920)
        have f8826 : G.Pos b v (G.R (G.R y)) := G.gpq cv.c3 (G.c f8681) (G.c f8682) (G.c cv.c1) (G.d f920)
        have f8827 : G.Pos b w (G.R (G.R y)) := G.gpq cw.c3 (G.c f8681) (G.c f8682) (G.c cw.c1) (G.d f920)
        have f8828 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1277) (G.c f8681) (G.c f8682) (G.d f1658) (G.d f920)
        have f8831 : G.Pos b y v := G.gpn f8826 (G.c f8823) (G.c cv.c1) (G.d f1856) (G.c f8681)
        have f8833 : G.Pos b y w := G.gpn f8827 (G.c f8823) (G.c cw.c1) (G.d f1856) (G.c f8681)
        have f8835 : G.Pos b y (G.R (G.R d)) := G.gpn f8828 (G.c f8823) (G.d f1658) (G.d f1856) (G.c f8681)
        have f8879 : G.Pos u (G.R (G.R y)) v := G.gpp (G.c f8825) f8693 (G.d f1859) ruv.u0 f8690
        have f8880 : G.Pos u (G.R (G.R y)) w := G.gpp (G.c f8825) f8695 (G.d f1859) ruw.u0 f8690
        have f8881 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1612) (G.c f8825) f8698 f8690
        have f8891 : G.Pos y (G.R (G.R d)) v := G.gpp (G.c f8698) (G.c f8831) (G.c f8835) (G.d f8693) (G.d f8690)
        have f8899 : G.Pos y (G.R (G.R d)) w := G.gpp (G.c f8698) (G.c f8833) (G.c f8835) (G.d f8695) (G.d f8690)
        have f8915 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f8879) (G.d f8891) (G.c f1722) (G.d f1862) (G.c f8693)
        have f8920 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f8880) (G.d f8899) (G.c f1749) (G.d f1865) (G.c f8695)
        have f9038 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f8804) rvw.u0 (G.d f1842) (G.c f8826) (G.d f1823)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.d f8681), f8822, f8821, f8820, g1879, cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f8827), (G.d f8826), (G.d f8825), (G.d f8828), (G.c f9038), (G.c f8880), (G.d f8920), (G.c f8879), (G.d f8915), (G.d f8881), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩
      · exact h
    have f1895 : G.Pos (G.R b) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm g1894
    have f1897 : G.Pos (G.R (G.R u)) v (G.R (G.R y)) := G.gpq (G.d luv.u2) (G.d g1894) (G.d f1884) (G.d f1714) f1655
    have f1898 : G.Pos (G.R (G.R u)) w (G.R (G.R y)) := G.gpq (G.d luw.u2) (G.d g1894) (G.d f1884) (G.c f1732) f1655
    have f1900 : G.Pos (G.R (G.R b)) (G.R y) (G.R u) := G.rotP rfl rfl rfl f1895
    have f1902 : G.Pos u (G.R v) y := G.gpq f105 (G.d f1895) (G.d f1886) (G.c f241) (G.d f80)
    have f1906 : G.Pos (G.R u) (G.R (G.R v)) (G.R y) := G.gpq f632 (G.d f1900) (G.d f1887) (G.c f1296) (G.d f901)
    have f1907 : G.Pos (G.R u) (G.R (G.R w)) (G.R y) := G.gpq f671 (G.d f1900) (G.d f1887) (G.c f1297) (G.d f901)
    have g1909 : G.Pos b (G.R v) y := by
      rcases G.gp mb (G.memR mv) my (Dis.n01 disbv) (Dis.n00 disby) (Dis.n10 disvy) with h | h
      · exact h
      · exfalso
        have f8163 : G.Pos (G.R b) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl h
        have f8164 : G.Pos (G.R v) y a := G.gpn (G.c f88) (G.c f1902) (G.c f96) (G.d h) (G.d ruv.u1)
        have f8165 : G.Pos (G.R v) (G.R u) y := G.gpm (G.d h) (G.c f244) (G.d ruv.v1) f8164 (G.c f88)
        have f8172 : G.Pos (G.R v) y (G.R (G.R d)) := G.gpn f1387 f8164 (G.c f1335) (G.d h) (G.c f88)
        have f8173 : G.Pos (G.R v) e y := G.gpm (G.d h) (G.c f210) (G.d rev.u1) f8164 (G.c f88)
        have f8175 : G.Pos (G.R v) y (G.R (G.R e)) := G.gpn f1135 f8164 (G.c f1471) (G.d h) (G.c f88)
        have f8179 : G.Pos (G.R v) y (G.R (G.R a)) := G.gpn (G.c f152) (G.c f1902) f333 (G.d h) (G.d ruv.u1)
        have f8180 : G.Pos (G.R v) (G.R y) b := G.gpm (G.c f152) (G.d tv.t1) (G.d f1893) (G.d h) f8179
        have f8183 : G.Pos y a b := G.gpq ta.t0 (G.c h) tb.t0 (G.c f8164) tv.t1
        have f8184 : G.Pos y (G.R (G.R a)) b := G.gpq ta.t2 (G.c h) tb.t0 (G.c f8179) tv.t1
        have f8187 : G.Pos y u b := G.gpq tu.t0 (G.c h) tb.t0 (G.d f1902) tv.t1
        have f8193 : G.Pos y (G.R (G.R d)) b := G.gpq td.t2 (G.c h) tb.t0 (G.c f8172) tv.t1
        have f8195 : G.Pos y (G.R (G.R e)) b := G.gpq te.t2 (G.c h) tb.t0 (G.c f8175) tv.t1
        have f8198 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.rotP rfl rfl (G.cube v).symm f8163
        have f8215 : G.Pos (G.R (G.R v)) (G.R y) b := G.gpn (G.c f894) (G.c f1906) (G.d ruv.v2) (G.d f8163) (G.c f269)
        have f8233 : G.Pos a (G.R u) y := G.gpq (G.d f205) (G.d f8164) h1876 (G.d f244) (G.d f206)
        have f8234 : G.Pos a u y := G.gpq cu.c1 (G.d f8164) (G.c f8183) (G.d f96) (G.d f88)
        have f8235 : G.Pos a v y := G.gpq cv.c1 (G.d f8164) (G.c f8183) (G.d f22) (G.d f88)
        have f8236 : G.Pos a w y := G.gpq cw.c1 (G.d f8164) (G.c f8183) lvw.u1 (G.d f88)
        have f8238 : G.Pos a e y := G.gpq f61 (G.d f8164) (G.c f8183) (G.d f210) (G.d f88)
        have f8245 : G.Pos y u e := G.gpq (G.d f8234) (G.d f8173) (G.d f8238) (G.d f1902) (G.c f8164)
        have f8251 : G.Pos (G.R u) y (G.R (G.R b)) := G.gpp (G.c f8165) (G.c f934) (G.c f8233) f929 f244
        have f8325 : G.Pos (G.R (G.R d)) u y := G.gpq f1612 (G.d f8172) (G.c f8193) (G.c f1389) (G.c f1387)
        have f8327 : G.Pos (G.R (G.R d)) w y := G.gpq f1812 (G.d f8172) (G.c f8193) (G.c f1391) (G.c f1387)
        have f8343 : G.Pos (G.R (G.R e)) w y := G.gpq f1846 (G.d f8175) (G.c f8195) (G.c f1137) (G.c f1135)
        have f8367 : G.Pos b (G.R (G.R u)) (G.R y) := G.gpq (G.d f636) (G.d f8215) (G.d f8180) (G.d f1582) (G.d f494)
        have f8368 : G.Pos b (G.R (G.R y)) (G.R v) := G.gpn (G.d f8180) g1894 (G.d f636) (G.d f825) f8367
        have f8382 : G.Pos b y v := G.gpp (G.d f8184) (G.c cv.c1) (G.d f8183) f1236 (G.c f1115)
        have f8395 : G.Pos u v y := G.gpm (G.c f8187) (G.d luv.u0) ruv.u0 (G.c f8234) (G.d cu.c1)
        have f8396 : G.Pos u w y := G.gpm (G.c f8187) (G.d luw.u0) ruw.u0 (G.c f8234) (G.d cu.c1)
        have f8398 : G.Pos v a (G.R (G.R y)) := G.gpm (G.d f8198) (G.c luv.u2) (G.c f935) (G.c f1897) (G.c f1298)
        have f8399 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d lvw.u0) (G.d f8198) f8398 f1122 (G.c f935)
        have f8400 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1633) f8398 (G.d f8198) (G.c ldv.u2) (G.c f935)
        have f8403 : G.Pos v y (G.R (G.R b)) := G.gpn (G.d f8198) (G.c f8235) (G.c f935) (G.d f1862) f8398
        have f8413 : G.Pos v (G.R (G.R y)) b := G.gpn (G.d cv.c3) (G.c f1897) f1714 (G.d f8198) (G.c f1298)
        have f8415 : G.Pos v u (G.R (G.R y)) := G.gpm (G.d f8198) (G.c f1494) (G.c f1014) (G.c f1897) (G.c f1298)
        have f8419 : G.Pos (G.R (G.R y)) b (G.R (G.R b)) := G.gpq f1856 (G.c f8198) f1855 (G.c f8413) f1862
        have f8424 : G.Pos (G.R (G.R y)) w (G.R (G.R b)) := G.gpq f1865 (G.c f8198) f1855 (G.c f8399) f1862
        have f8566 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f8398) f8234 (G.d f1853) luv.u0 f8235
        have f8574 : G.Pos v w y := G.gpm (G.d f8382) (G.d lvw.u0) rvw.u0 (G.c f8235) (G.d cv.c1)
        have f8576 : G.Pos w a (G.R (G.R y)) := G.gpm (G.d f8399) (G.c f8236) (G.c lvw.u0) (G.d f1865) (G.c f8574)
        have f8582 : G.Pos u (G.R (G.R y)) e := G.gpp (G.c f8415) (G.c f8245) (G.d f1859) buev.u0 f8395
        have f8583 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1675) f8582 (G.c f8325) (G.c f8245)
        have f8585 : G.Pos (G.R (G.R b)) w y := G.gpq (G.d f1122) (G.d f8251) (G.d f8403) (G.c f1118) (G.d f1103)
        have f8604 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.c f8424) (G.c f8327) (G.d f1634) (G.d f1865) (G.c f8585)
        have f8608 : G.Pos w (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.c f8424) (G.c f8343) (G.d f1824) (G.d f1865) (G.c f8585)
        have f8609 : G.Pos w u (G.R (G.R y)) := G.gpm f8608 (G.c f8396) (G.c buew.u2) (G.d f1865) (G.c f8343)
        have f8633 : G.Pos b a (G.R (G.R y)) := G.gpm (G.c f8419) f88 (G.d f920) f8368 f940
        have f8638 : G.Pos b u (G.R (G.R y)) := G.gpm (G.c f8419) (G.c ruv.u1) cu.c3 f8368 f940
        have f8639 : G.Pos b w (G.R (G.R y)) := G.gpm (G.c f8419) rvw.v0 cw.c3 f8368 f940
        have f8640 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.c f8419) (G.d f1387) (G.d f1277) f8368 f940
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f8633), (G.c f8576), (G.c f8398), f8566, g1879, cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f8639), (G.c f8413), (G.d f8638), (G.d f8640), (G.c f8399), (G.d f8609), (G.d f8604), (G.d f8415), (G.d f8400), (G.d f8583), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩
    have f1910 : G.Pos (G.R b) (G.R (G.R v)) (G.R y) := G.rotP rfl rfl rfl g1909
    have f1913 : G.Pos (G.R v) y f := G.gpp (G.c f1902) (G.c rvf.v0) (G.c g1909) (G.d buvf.u1) (G.d ruv.u1)
    have f1914 : G.Pos (G.R (G.R b)) v (G.R (G.R y)) := G.rotP rfl (G.cube v).symm rfl f1910
    have f1921 : G.Pos f (G.R u) y := G.gpq luf.v1 (G.d f1913) (G.d f1889) buvf.v1 lvf.v1
    have f1924 : G.Pos v (G.R (G.R y)) (G.R (G.R v)) := G.gpp (G.c f1897) (G.c f1305) (G.c f1914) (G.d f1592) (G.c f1298)
    have f1925 : G.Pos v (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f1897) (G.c f1306) (G.c f1914) (G.d f1593) (G.c f1298)
    have f1926 : G.Pos v (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f1897) (G.c f1847) (G.c f1914) (G.d f1595) (G.c f1298)
    have f1936 : G.Pos (G.R (G.R v)) (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1659) (G.d f1924) (G.d f1890) f1725 (G.d f1102)
    have f1939 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1662) (G.d f1926) (G.d g1888) f1738 (G.c f1499)
    have f1944 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R e)) := G.gpn f1661 (G.c f1936) (G.c f1778) (G.d g1879) f1659
    have g1951 : G.Pos b (G.R (G.R y)) w := by
      rcases G.gp mb mw (G.memR (G.memR my)) (Dis.n00 disbw) (Dis.n02 disby) (Dis.n02 diswy) with h | h
      · exfalso
        have f7688 : G.Pos b a (G.R (G.R y)) := G.gpm h (G.d f1655) (G.c cw.c1) g1894 f1732
        have f7689 : G.Pos b v (G.R (G.R y)) := G.gpq (G.c rvw.u0) f7688 h (G.c cv.c1) (G.c cw.c1)
        have f7690 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1812) f7688 h (G.d f1658) (G.c cw.c1)
        have f7704 : G.Pos b u (G.R (G.R y)) := G.gpm h (G.c f1636) (G.c ruw.u0) g1894 f1732
        have f7707 : G.Pos w a (G.R (G.R y)) := G.gpn (G.c f1898) (G.d cw.c1) (G.c h) (G.c luw.u2) (G.d f1732)
        have f7708 : G.Pos w v (G.R (G.R y)) := G.gpp (G.c lvw.u0) (G.c h) (G.d rvw.u0) f7707 (G.d cw.c1)
        have f7709 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldw.u2) (G.c h) (G.d f1812) f7707 (G.d cw.c1)
        have f7723 : G.Pos w u (G.R (G.R y)) := G.gpn (G.c f1898) (G.d ruw.u0) (G.c h) (G.c f1637) (G.d f1732)
        have f7763 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f7688) (G.d f173) (G.c f1878) hab.t1 f1115
        have f7764 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f7688) cu.c2 f7763 cu.c1 hab.t1
        have f7765 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f7688) cv.c2 f7763 cv.c1 hab.t1
        have f7846 : G.Pos v u (G.R (G.R y)) := G.gpp (G.c luv.u0) (G.c f7689) (G.d ruv.u0) (G.d f7765) (G.d cv.c1)
        have f7847 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldv.u2) (G.c f7689) (G.d f1789) (G.d f7765) (G.d cv.c1)
        have f7850 : G.Pos (G.R (G.R d)) (G.R (G.R y)) u := G.gpq (G.d g1879) f1612 (G.d ldu.u2) (G.c f7690) f1658
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f7688), (G.c f7707), f7765, f7764, g1879, cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d h), (G.d f7689), (G.d f7704), (G.d f7690), (G.d f7708), (G.d f7723), (G.d f7709), (G.d f7846), (G.d f7847), (G.c f7850), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩
      · exact h
    have f1952 : G.Pos (G.R b) y (G.R w) := G.rotP rfl (G.cube y).symm rfl g1951
    have f1953 : G.Pos b (G.R (G.R y)) (G.R (G.R b)) := G.gpp g1894 cw.c3 g1951 (G.c f1289) f1732
    have f1954 : G.Pos b (G.R (G.R y)) (G.R (G.R w)) := G.gpp g1894 (G.c f1814) g1951 (G.d f1583) f1732
    have f1957 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl f1952
    have f1958 : G.Pos (G.R b) y b := G.gpp f1895 f126 f1952 (G.c f906) (G.c f386)
    have f1962 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f1847 (G.d f1953) f1914 f1488 (G.c cv.c3)
    have f1963 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f1848 (G.d f1954) (G.d f1925) (G.d f1803) (G.d rvw.u2)
    have f1964 : G.Pos (G.R (G.R b)) (G.R y) (G.R b) := G.gpp f1900 f1196 f1957 (G.c f848) f1297
    have f1966 : G.Pos (G.R (G.R w)) (G.R y) (G.R b) := G.gpq (G.d f1957) (G.c f270) (G.d f1196) (G.c f1907) (G.d f1297)
    have f1968 : G.Pos b f y := G.gpq rvf.v0 (G.d f1958) g1909 cf.d2 (G.c f122)
    have f1970 : G.Pos (G.R (G.R y)) (G.R (G.R b)) a := G.gpq f1855 (G.c g1888) f1853 (G.d f1962) f1873
    have f1972 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R (G.R d)) := G.gpq f1855 (G.d f1939) f1867 (G.d f1962) f1873
    have f1974 : G.Pos (G.R (G.R y)) (G.R (G.R w)) a := G.gpq f1864 (G.c g1888) f1853 (G.d f1963) f1873
    have f1976 : G.Pos (G.R (G.R y)) (G.R (G.R w)) (G.R (G.R d)) := G.gpq f1864 (G.d f1939) f1867 (G.d f1963) f1873
    have f1978 : G.Pos (G.R b) (G.R f) (G.R y) := G.gpq f772 (G.d f1964) f1910 f220 f922
    have f1980 : G.Pos y b (G.R a) := G.gpq tb.t0 (G.c f1889) ta.t1 (G.d f1968) tf.t0
    have f1981 : G.Pos y b (G.R u) := G.gpq tb.t0 (G.d f1921) tu.t1 (G.d f1968) tf.t0
    have f1988 : G.Pos (G.R y) (G.R b) (G.R (G.R a)) := G.gpp (G.d f1978) (G.c ta.t2) (G.c tb.t1) (G.c f1891) (G.c tf.t1)
    have g1996 : G.Pos b (G.R d) y := by
      rcases G.gp mb (G.memR md) my (Dis.n01 disbd) (Dis.n00 disby) (Dis.n10 disdy) with h | h
      · exact h
      · exfalso
        have f7301 : G.Pos (G.R b) (G.R y) (G.R (G.R d)) := G.rotP rfl rfl rfl h
        have f7328 : G.Pos (G.R b) (G.R y) a := G.gpq (G.c f1988) (G.c f1403) (G.d f912) f7301 f919
        have f7329 : G.Pos (G.R b) (G.R y) (G.R a) := G.gpq (G.c f1988) (G.c f237) (G.c f73) f7301 f919
        have f7330 : G.Pos (G.R b) (G.R y) b := G.gpp f7301 (G.d hab.t2) f7329 f1449 (G.c f237)
        have f7340 : G.Pos (G.R b) y (G.R (G.R d)) := G.gpp (G.d tb.t1) f1449 f1958 f7301 f7330
        have f7341 : G.Pos (G.R b) (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f823) f7340 f7301 (G.d f1857) (G.d tb.t1)
        have f7342 : G.Pos (G.R (G.R d)) (G.R y) a := G.gpn (G.d f1403) (G.d f836) (G.d g1879) (G.d f7301) (G.c f7341)
        have f7343 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpm (G.d f7301) (G.d f1972) f1505 (G.d f836) (G.c f7341)
        have f7346 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpm (G.d f7301) (G.d f1976) (G.d f1530) (G.d f836) (G.c f7341)
        have f7347 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpm (G.d f7301) f1944 (G.c f1680) (G.d f836) (G.c f7341)
        have f7348 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f7301) (G.c f1939) (G.c f1737) (G.d f836) (G.c f7341)
        have f7510 : G.Pos a (G.R (G.R a)) (G.R y) := G.gpq (G.c f912) (G.d f7342) (G.d f7328) (G.d f1328) f1403
        have f7513 : G.Pos a (G.R (G.R y)) (G.R b) := G.gpn (G.d f7328) (G.c f1878) (G.c f912) (G.d f822) f7510
        have f7514 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f7328) (G.d f1970) (G.c f923) (G.d f822) f7513
        have f7517 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f7328) (G.d f1974) (G.d f1280) (G.d f822) f7513
        have f7518 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f7328) g1882 f1467 (G.d f822) f7513
        have f7519 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f7328) g1888 f1468 (G.d f822) f7513
        have f7525 : G.Pos (G.R y) (G.R a) (G.R (G.R b)) := G.gpp (G.c f7329) (G.c tb.t2) (G.c ta.t1) (G.c f1964) (G.c tb.t1)
        have f7531 : G.Pos (G.R y) (G.R a) (G.R (G.R w)) := G.gpp (G.c f7329) (G.c tw.t2) (G.c ta.t1) (G.c f1966) (G.c tb.t1)
        have f7598 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f7343) (G.d f1716) (G.d f7525) f1755 (G.d f1514)
        have f7599 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f7343) (G.d f1747) (G.d f7525) f1800 (G.d f1514)
        have f7604 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f7346) (G.d f1718) (G.d f7531) (G.c f1785) (G.d f1525)
        have f7605 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f7346) (G.d f1748) (G.d f7531) f1809 (G.d f1525)
        have f7607 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1844) (G.c f7347) f1786 (G.d f7598) (G.d f1755)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), (G.d f7342), (G.d f1782), (G.d f1781), (G.c f1428), f7518, (G.c f1810), (G.c f1486), f7519, (G.c f1285), f7517, f7514, (G.d f1786), (G.d f1785), (G.c f1755), f7347, (G.c f1809), (G.c f1800), f7348, (G.c f1559), f7346, f7343, (G.c f1845), (G.c f1844), f7607, (G.c f1560), (G.d f7604), (G.d f7598), (G.c f1561), (G.d f7605), (G.d f7599), (G.d f1957)⟩
    have f1997 : G.Pos (G.R b) (G.R (G.R d)) (G.R y) := G.rotP rfl rfl rfl g1996
    have f2000 : G.Pos (G.R (G.R b)) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl f1997
    have g2005 : G.Pos b (G.R (G.R d)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR my) (Dis.n02 disbd) (Dis.n01 disby) (Dis.n21 disdy) with h | h
      · exact h
      · exfalso
        have f6786 : G.Pos (G.R b) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm h
        have f6787 : G.Pos (G.R (G.R d)) a (G.R y) := G.gpp f1658 (G.c f1997) (G.d f1403) (G.d h) (G.c f1449)
        have f6788 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1277) f6787 (G.d h) (G.d f1197) f1658
        have f6791 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R w)) := G.gpm (G.d f1512) f6787 (G.d h) f1660 f1658
        have f6792 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpm (G.c f1679) f6787 (G.d h) f1661 f1658
        have f6793 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpm (G.c f1736) f6787 (G.d h) f1662 f1658
        have f6794 : G.Pos (G.R (G.R d)) b (G.R (G.R y)) := G.gpq f1658 (G.d f836) (G.d g1879) (G.d h) f6787
        have f6802 : G.Pos (G.R y) (G.R (G.R b)) b := G.gpp (G.c f6788) (G.c tb.t0) (G.c tb.t2) (G.c h) (G.c td.t2)
        have f6808 : G.Pos (G.R y) (G.R (G.R e)) b := G.gpp (G.c f6792) (G.c tb.t0) (G.c te.t2) (G.c h) (G.c td.t2)
        have f6811 : G.Pos (G.R (G.R b)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f6786
        have f6812 : G.Pos d (G.R (G.R y)) a := G.gpq (G.d f6786) (G.c f937) (G.c f77) (G.c f2000) (G.d f851)
        have f6820 : G.Pos d (G.R (G.R y)) b := G.gpq (G.d f6786) (G.c f942) (G.c cd.d2) (G.c f2000) (G.d f851)
        have f6821 : G.Pos d (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f6786) (G.c f1516) f1377 (G.c f2000) (G.d f851)
        have f6825 : G.Pos (G.R (G.R y)) a (G.R b) := G.gpq f1853 (G.c f6786) f1857 (G.c f6812) f1868
        have f6826 : G.Pos (G.R (G.R y)) b (G.R b) := G.gpq f1856 (G.c f6786) f1857 (G.c f6820) f1868
        have f6827 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R b) := G.gpq f1855 (G.c f6786) f1857 (G.d f2000) f1868
        have f6831 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R b) := G.gpq f1867 (G.c f6786) f1857 (G.c f6821) f1868
        have f6836 : G.Pos a (G.R y) (G.R (G.R a)) := G.gpp (G.d f822) (G.d f1328) (G.c f6787) (G.c f1878) g1879
        have f6837 : G.Pos a (G.R (G.R d)) y := G.gpm (G.d f1853) (G.c f6787) g1879 (G.d ta.t0) (G.d f822)
        have f6838 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpn (G.d td.t2) (G.d f1197) (G.c f6837) f6788 f6787
        have f6841 : G.Pos (G.R (G.R d)) (G.R (G.R w)) y := G.gpn (G.d td.t2) f1660 (G.c f6837) f6791 f6787
        have f6842 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d td.t2) f1661 (G.c f6837) f6792 f6787
        have f6843 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d td.t2) f1662 (G.c f6837) f6793 f6787
        have f6844 : G.Pos (G.R y) (G.R b) a := G.gpp (G.d f1997) (G.c ta.t0) (G.c tb.t1) (G.d f6787) (G.c td.t2)
        have f6848 : G.Pos (G.R y) (G.R (G.R w)) a := G.gpp (G.c f6791) (G.c ta.t0) (G.c tw.t2) (G.d f6787) (G.c td.t2)
        have f6851 : G.Pos (G.R y) (G.R (G.R e)) a := G.gpp (G.c f6792) (G.c ta.t0) (G.c te.t2) (G.d f6787) (G.c td.t2)
        have f6853 : G.Pos (G.R y) (G.R (G.R f)) a := G.gpp (G.c f6793) (G.c ta.t0) (G.c tf.t2) (G.d f6787) (G.c td.t2)
        have f6858 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R y) := G.gpq f1755 (G.c f6802) (G.d f6788) f1443 f1277
        have f6859 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R y) := G.gpq f1800 (G.c f6802) (G.d f6788) f1488 f1277
        have f6860 : G.Pos (G.R (G.R b)) y b := G.gpp (G.c f6838) (G.c f6802) (G.d tb.t2) f1277 (G.d f6788)
        have f6869 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f6838) f6858 (G.d tb.t2) f1755 (G.d f6788)
        have f6870 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6838) f6859 (G.d tb.t2) f1800 (G.d f6788)
        have f6880 : G.Pos (G.R y) (G.R (G.R w)) (G.R (G.R e)) := G.gpp (G.c f1957) (G.c f6792) (G.c f6791) (G.d f6858) (G.c f6788)
        have f6881 : G.Pos (G.R y) (G.R (G.R w)) (G.R (G.R f)) := G.gpp (G.c f1957) (G.c f6793) (G.c f6791) (G.d f6859) (G.c f6788)
        have f6928 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp (G.c f6841) (G.c f6880) (G.d tw.t2) (G.c f1785) (G.d f6791)
        have f6929 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f6841) (G.c f6881) (G.d tw.t2) f1809 (G.d f6791)
        have f6931 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpm (G.c f1832) (G.d f6792) (G.c f6808) f1786 f1679
        have f6935 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) f1786 (G.c f6842) f6931 (G.d f6792)
        have f6942 : G.Pos b (G.R (G.R y)) a := G.gpq (G.c f6826) (G.d f1658) f14 (G.c f6794) (G.d f1449)
        have f6943 : G.Pos b (G.R a) (G.R (G.R y)) := G.gpp hab.t2 (G.c f6794) (G.d f236) (G.c f6826) (G.d f1449)
        have f6957 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R y)) := G.gpq (G.c f236) (G.c f6831) f6794 (G.d f237) (G.c f1449)
        have f6966 : G.Pos (G.R (G.R y)) a (G.R a) := G.gpq (G.c g1879) (G.d f6943) (G.d f6957) (G.c f6942) (G.d f6794)
        have f7056 : G.Pos (G.R (G.R b)) y (G.R a) := G.gpp f6860 (G.c f433) f6811 (G.c f1062) (G.d f1238)
        have f7057 : G.Pos (G.R (G.R b)) y (G.R b) := G.gpp f7056 (G.d f150) f6811 (G.c f846) (G.c f433)
        have f7063 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.gpp f7056 (G.c f587) f6811 f1288 (G.c f433)
        have f7190 : G.Pos a (G.R b) y := G.gpq (G.d f64) (G.d f1853) h1876 (G.c f6825) (G.c f6966)
        have f7206 : G.Pos (G.R (G.R b)) y a := G.gpn (G.c f1970) f7057 f923 (G.d f1855) (G.c f6827)
        have f7213 : G.Pos a (G.R (G.R a)) y := G.gpm f7190 f6836 (G.c f912) (G.d ta.t0) (G.d f6844)
        have f7216 : G.Pos a (G.R (G.R w)) y := G.gpm f7213 (G.d f6848) (G.d f1193) (G.d ta.t0) f6836
        have f7217 : G.Pos a (G.R (G.R e)) y := G.gpm f7213 (G.d f6851) (G.d f1456) (G.d ta.t0) f6836
        have f7218 : G.Pos a (G.R (G.R f)) y := G.gpm f7213 (G.d f6853) (G.d f1500) (G.d ta.t0) f6836
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f6837, (G.d f1782), (G.d f1781), (G.c f1428), f7217, (G.c f1810), (G.c f1486), f7218, (G.c f1285), f7216, (G.d f7206), (G.d f1786), (G.d f1785), (G.c f1755), f6842, (G.c f1809), (G.c f1800), f6843, (G.c f1559), f6841, f6838, (G.c f1845), (G.c f1844), f6935, (G.c f1560), (G.d f6928), (G.d f6869), (G.c f1561), (G.d f6929), (G.d f6870), (G.d f7063)⟩
    have f2006 : G.Pos (G.R b) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl g2005
    have f2007 : G.Pos (G.R (G.R d)) (G.R y) (G.R a) := G.gpp (G.c g2005) (G.d f237) (G.c f1997) (G.c f236) (G.c f1449)
    have f2008 : G.Pos (G.R (G.R d)) (G.R y) u := G.gpp (G.c g2005) (G.d ldu.v2) f2007 f1612 (G.c f236)
    have f2009 : G.Pos (G.R (G.R d)) (G.R y) v := G.gpp (G.c g2005) (G.d ldv.v2) f2007 f1789 (G.c f236)
    have f2010 : G.Pos (G.R (G.R d)) (G.R y) w := G.gpp (G.c g2005) (G.d ldw.v2) f2007 f1812 (G.c f236)
    have f2017 : G.Pos (G.R (G.R b)) (G.R d) y := G.rotP rfl rfl (G.cube y).symm f2006
    have f2018 : G.Pos d (G.R (G.R y)) (G.R (G.R a)) := G.gpp (G.c f2006) (G.d f1202) (G.c f2000) (G.d f162) (G.d f851)
    have f2028 : G.Pos (G.R a) (G.R (G.R b)) (G.R y) := G.gpq (G.d f900) (G.d f2007) f1877 (G.c f1514) (G.d f1329)
    have f2029 : G.Pos (G.R a) (G.R (G.R u)) (G.R y) := G.gpq (G.d f1061) (G.d f2007) f1877 (G.c f1515) (G.d f1329)
    have f2030 : G.Pos (G.R a) (G.R (G.R v)) (G.R y) := G.gpq (G.d f1166) (G.d f2007) f1877 (G.c f1522) (G.d f1329)
    have f2031 : G.Pos (G.R a) (G.R (G.R w)) (G.R y) := G.gpq (G.d f1194) (G.d f2007) f1877 (G.c f1525) (G.d f1329)
    have f2032 : G.Pos (G.R a) (G.R (G.R e)) (G.R y) := G.gpq (G.d f1457) (G.d f2007) f1877 (G.d f1678) (G.d f1329)
    have f2033 : G.Pos (G.R a) (G.R (G.R f)) (G.R y) := G.gpq (G.d f1327) (G.d f2007) f1877 (G.d f1735) (G.d f1329)
    have f2040 : G.Pos (G.R d) y a := G.gpp (G.c f2017) (G.d f1117) (G.c g1996) (G.d f1282) (G.c f1238)
    have f2041 : G.Pos (G.R d) y (G.R (G.R u)) := G.gpp (G.c f2017) (G.c f1333) f2040 f268 (G.d f1282)
    have f2045 : G.Pos (G.R d) y (G.R (G.R e)) := G.gpp (G.c f2017) f1406 f2040 f421 (G.d f1282)
    have f2050 : G.Pos (G.R (G.R a)) b (G.R (G.R y)) := G.gpq (G.d f1115) (G.d f2018) f1878 (G.d f138) (G.d f973)
    have f2051 : G.Pos (G.R (G.R a)) u (G.R (G.R y)) := G.gpq (G.d f972) (G.d f2018) f1878 (G.c f139) (G.d f973)
    have f2063 : G.Pos a (G.R u) y := G.gpq (G.d f205) (G.d f2040) h1876 f974 (G.d f208)
    have g2074 : G.Pos b (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disbd) (Dis.n02 disby) (Dis.n22 disdy) with h | h
      · exfalso
        have f6427 : G.Pos (G.R b) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f6428 : G.Pos b a (G.R (G.R y)) := G.gpm h (G.c f1115) (G.d f1658) (G.c f2050) (G.d f1351)
        have f6458 : G.Pos (G.R (G.R b)) (G.R d) (G.R y) := G.rotP rfl rfl rfl f6427
        have f6501 : G.Pos a (G.R (G.R y)) (G.R d) := G.gpp (G.c f6428) (G.c f916) (G.c f1878) f1117 f1115
        have f6582 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpn f1282 (G.c f2028) (G.d f971) f6458 (G.c f433)
        have f6590 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f1320) (G.c f2028) (G.d f1514) f6458 (G.c f433)
        have f6592 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn (G.c f421) (G.c f2028) (G.d f1716) f6458 (G.c f433)
        have f6594 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpn (G.c f550) (G.c f2028) (G.d f1747) f6458 (G.c f433)
        have f6596 : G.Pos (G.R d) (G.R y) a := G.gpq (G.d f1881) (G.d f1282) (G.d f916) (G.c f6458) f435
        have f6704 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f6596) (G.d f1974) f1340 (G.d f822) f6501
        have f6705 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f6596) g1879 f1344 (G.d f822) f6501
        have f6706 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f6596) g1882 (G.d f1406) (G.d f822) f6501
        have f6707 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f6596) g1888 (G.d f1407) (G.d f822) f6501
        have f6771 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1559) (G.c f6705) f1660 (G.d f6590) (G.d f1197)
        have f6772 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1755) (G.c f6705) f1661 (G.d f6590) (G.d f1197)
        have f6773 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1800) (G.c f6705) f1662 (G.d f6590) (G.d f1197)
        have f6775 : G.Pos (G.R (G.R e)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1560) (G.c f6706) f1781 (G.d f6592) (G.d f1428)
        have f6776 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1844) (G.c f6706) f1782 (G.d f6592) (G.d f1428)
        have f6778 : G.Pos (G.R (G.R f)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1561) (G.c f6707) (G.d f1810) (G.d f6594) (G.d f1486)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f6705, (G.d f1782), (G.d f1781), (G.c f1428), f6706, (G.c f1810), (G.c f1486), f6707, (G.c f1285), f6704, (G.d f6582), (G.d f1786), (G.d f1785), (G.c f1755), f6772, (G.c f1809), (G.c f1800), f6773, (G.c f1559), f6771, (G.d f6590), (G.c f1845), (G.c f1844), f6776, (G.c f1560), f6775, (G.d f6592), (G.c f1561), f6778, (G.d f6594), (G.d f1957)⟩
      · exact h
    have f2075 : G.Pos (G.R b) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g2074
    have f2076 : G.Pos b (G.R (G.R y)) u := G.gpp (G.c f2050) (G.c f1612) g2074 f1235 (G.d f1351)
    have f2080 : G.Pos (G.R (G.R b)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f2075
    have f2085 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R u)) := G.gpp (G.c f2028) (G.c f268) f2080 f1286 (G.c f433)
    have g2089 : G.Pos b (G.R (G.R e)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR me)) (G.memR my) (Dis.n02 disbe) (Dis.n01 disby) (Dis.n21 disey) with h | h
      · exact h
      · exfalso
        have f5963 : G.Pos (G.R b) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm h
        have f5964 : G.Pos b a (G.R y) := G.gpm g2005 f95 (G.d f1658) h (G.d f1679)
        have f5969 : G.Pos b (G.R y) (G.R (G.R f)) := G.gpn f90 h (G.d f1832) f5964 f95
        have f5971 : G.Pos b (G.R y) (G.R a) := G.gpn (G.d f236) h f135 g2005 (G.d f1679)
        have f5972 : G.Pos b (G.R (G.R e)) y := G.gpm (G.c f1980) h f135 (G.d tb.t0) f5971
        have f5975 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpn (G.d f1277) h (G.d f1443) g2005 (G.d f1679)
        have f5983 : G.Pos b (G.R y) (G.R (G.R w)) := G.gpn f1512 h (G.c f1762) g2005 (G.d f1679)
        have f5986 : G.Pos (G.R (G.R e)) a (G.R y) := G.gpp (G.c f95) (G.c f2032) (G.d f1465) (G.d h) (G.d f135)
        have f5987 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1443) f5986 (G.d h) (G.d f1428) (G.c f95)
        have f5990 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R w)) := G.gpm f1762 f5986 (G.d h) f1781 (G.c f95)
        have f5991 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R y) := G.gpq (G.c f1661) (G.d h) f5986 f1679 (G.c f95)
        have f5998 : G.Pos (G.R (G.R b)) y (G.R e) := G.rotP rfl (G.cube y).symm rfl f5963
        have f6033 : G.Pos a (G.R y) (G.R a) := G.gpp (G.c f5964) f1465 (G.c f5986) hab.t1 (G.d f95)
        have f6049 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f5964) (G.d f1661) (G.c f5986) (G.c f1658) (G.d f95)
        have f6052 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpq (G.d f2028) (G.d f5964) (G.c f6033) (G.c f5975) (G.c f5971)
        have f6054 : G.Pos (G.R y) (G.R (G.R w)) a := G.gpq (G.d f2031) (G.d f5964) (G.c f6033) (G.c f5983) (G.c f5971)
        have f6055 : G.Pos (G.R y) (G.R (G.R f)) a := G.gpq (G.d f2033) (G.d f5964) (G.c f6033) (G.c f5969) (G.c f5971)
        have f6057 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.c f5975) (G.c f6049) f6052 (G.d g2005) (G.d f5964)
        have f6060 : G.Pos (G.R y) (G.R (G.R w)) (G.R (G.R d)) := G.gpp (G.c f5983) (G.c f6049) f6054 (G.d g2005) (G.d f5964)
        have f6064 : G.Pos (G.R y) (G.R (G.R f)) (G.R (G.R d)) := G.gpp (G.c f5969) (G.c f6049) f6055 (G.d g2005) (G.d f5964)
        have f6122 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1488) (G.c f6055) (G.d f5969) (G.d f1486) (G.c f90)
        have f6125 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R w)) := G.gpm f1803 (G.c f6055) (G.d f5969) (G.d f1810) (G.c f90)
        have f6156 : G.Pos (G.R (G.R e)) y a := G.gpn (G.c f1406) (G.c f5972) (G.c f95) (G.d f2045) f1220
        have f6157 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp f6156 f1679 (G.c f5972) (G.c f1661) (G.c f95)
        have f6158 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f5972) f1782 f6156 (G.c f1832) (G.c f95)
        have f6160 : G.Pos (G.R (G.R e)) (G.R (G.R b)) y := G.gpm (G.d f2045) (G.c f1443) (G.d f421) (G.c f5972) f1220
        have f6163 : G.Pos (G.R (G.R e)) (G.R (G.R w)) y := G.gpm (G.d f2045) f1762 (G.d f472) (G.c f5972) f1220
        have f6248 : G.Pos a (G.R (G.R b)) y := G.gpm (G.d f6156) (G.d f6052) (G.c f1428) (G.d ta.t0) (G.c f5986)
        have f6250 : G.Pos a (G.R (G.R w)) y := G.gpm (G.d f6156) (G.d f6054) (G.d f1781) (G.d ta.t0) (G.c f5986)
        have f6251 : G.Pos a (G.R (G.R f)) y := G.gpm (G.d f6156) (G.d f6055) (G.d f1782) (G.d ta.t0) (G.c f5986)
        have f6254 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6160) (G.d f6122) (G.d tb.t2) f1844 (G.d f5987)
        have f6263 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f6163) (G.d f6125) (G.d tw.t2) f1845 (G.d f5990)
        have f6264 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpm (G.d f6157) (G.d f6057) (G.c f1755) (G.d td.t2) (G.c f5991)
        have f6266 : G.Pos (G.R (G.R d)) (G.R (G.R w)) y := G.gpm (G.d f6157) (G.d f6060) (G.d f1785) (G.d td.t2) (G.c f5991)
        have f6267 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f6157) (G.d f6064) (G.d f1786) (G.d td.t2) (G.c f5991)
        have f6281 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.gpp (G.c f6248) (G.c f758) f5998 f1285 (G.d f1034)
        have f6400 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f6049 f1331 (G.d ta.t0) f6033
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f6400, (G.d f1782), (G.d f1781), (G.c f1428), (G.d f6156), (G.c f1810), (G.c f1486), f6251, (G.c f1285), f6250, f6248, (G.d f1786), (G.d f1785), (G.c f1755), (G.d f6157), (G.c f1809), (G.c f1800), f6267, (G.c f1559), f6266, f6264, (G.c f1845), (G.c f1844), f6158, (G.c f1560), f6163, f6160, (G.c f1561), (G.d f6263), (G.d f6254), (G.d f6281)⟩
    have f2090 : G.Pos (G.R b) e (G.R (G.R y)) := G.rotP rfl (G.cube e).symm rfl g2089
    have f2091 : G.Pos b u (G.R y) := G.gpq (G.c rue.u2) g2005 g2089 (G.c f1612) (G.d f1679)
    have f2094 : G.Pos (G.R (G.R e)) (G.R y) d := G.gpp (G.c g2089) (G.c f1478) (G.c f2032) (G.d rde.u2) (G.d f135)
    have f2097 : G.Pos (G.R (G.R b)) (G.R e) y := G.rotP rfl rfl (G.cube y).symm f2090
    have f2104 : G.Pos u (G.R y) v := G.gpq (G.d f2008) ruv.u0 (G.d f1722) (G.c f2091) (G.d f1612)
    have f2106 : G.Pos u (G.R y) w := G.gpq (G.d f2008) ruw.u0 (G.d f1749) (G.c f2091) (G.d f1612)
    have f2108 : G.Pos (G.R (G.R b)) (G.R (G.R u)) y := G.gpq (G.d f743) f2017 f2097 (G.c f268) (G.c f417)
    have f2118 : G.Pos (G.R (G.R u)) y (G.R (G.R v)) := G.gpq (G.d f2041) (G.d f1444) (G.d f353) (G.c f2108) (G.d f268)
    have f2119 : G.Pos (G.R (G.R u)) y (G.R (G.R f)) := G.gpp (G.c f2108) (G.c f1724) f2118 (G.d f1551) (G.d f1444)
    have g2122 : G.Pos b (G.R (G.R f)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR mf)) (G.memR my) (Dis.n02 disbf) (Dis.n01 disby) (Dis.n21 disfy) with h | h
      · exact h
      · exfalso
        have f5508 : G.Pos (G.R b) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm h
        have f5509 : G.Pos b a (G.R y) := G.gpm f2091 f90 (G.c cu.c1) h (G.c ruf.u2)
        have f5516 : G.Pos b (G.R y) (G.R (G.R w)) := G.gpn f93 h (G.c f1803) f5509 f90
        have f5524 : G.Pos b (G.R y) (G.R a) := G.gpn (G.d f68) h f137 f2091 (G.c ruf.u2)
        have f5525 : G.Pos b (G.R (G.R f)) y := G.gpm (G.c f1980) h f137 (G.d tb.t0) f5524
        have f5528 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpn cu.c3 h (G.d f1488) f2091 (G.c ruf.u2)
        have f5529 : G.Pos (G.R (G.R f)) a (G.R y) := G.gpp (G.c f90) (G.c f2033) (G.d f1466) (G.d h) (G.d f137)
        have f5531 : G.Pos (G.R (G.R f)) u (G.R y) := G.gpq (G.d f1480) (G.d h) f5529 (G.d ruf.u2) (G.c f90)
        have f5534 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R y) := G.gpq (G.c f1662) (G.d h) f5529 f1736 (G.c f90)
        have f5535 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R y) := G.gpq (G.c f1782) (G.d h) f5529 f1832 (G.c f90)
        have f5542 : G.Pos (G.R (G.R b)) y (G.R f) := G.rotP rfl (G.cube y).symm rfl f5508
        have f5576 : G.Pos a (G.R y) (G.R a) := G.gpp (G.c f5509) f1466 (G.c f5529) hab.t1 (G.d f90)
        have f5581 : G.Pos a (G.R y) u := G.gpp (G.c f5509) f1480 (G.c f5529) cu.c1 (G.d f90)
        have f5591 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f5509) (G.d f1662) (G.c f5529) (G.c f1658) (G.d f90)
        have f5594 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f5509) (G.d f1782) (G.c f5529) (G.d f95) (G.d f90)
        have f5597 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpq (G.d f2028) (G.d f5509) (G.c f5576) (G.c f5528) (G.c f5524)
        have f5599 : G.Pos (G.R y) (G.R (G.R w)) a := G.gpq (G.d f2031) (G.d f5509) (G.c f5576) (G.c f5516) (G.c f5524)
        have f5605 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.c f5528) (G.c f5591) f5597 (G.d g2005) (G.d f5509)
        have f5606 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R e)) := G.gpp (G.c f5528) (G.c f5594) f5597 (G.d g2089) (G.d f5509)
        have f5622 : G.Pos (G.R y) (G.R (G.R w)) (G.R (G.R d)) := G.gpp (G.c f5516) (G.c f5591) f5599 (G.d g2005) (G.d f5509)
        have f5623 : G.Pos (G.R y) (G.R (G.R w)) (G.R (G.R e)) := G.gpp (G.c f5516) (G.c f5594) f5599 (G.d g2089) (G.d f5509)
        have f5777 : G.Pos (G.R (G.R f)) y a := G.gpn (G.c f1573) (G.c f5525) (G.c f90) (G.d f2119) (G.c f1585)
        have f5779 : G.Pos (G.R (G.R f)) (G.R (G.R w)) y := G.gpn (G.c f5525) (G.d f1810) f5777 f1803 (G.c f90)
        have f5780 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp f5777 f1736 (G.c f5525) (G.c f1662) (G.c f90)
        have f5781 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpp f5777 f1832 (G.c f5525) (G.c f1782) (G.c f90)
        have f5783 : G.Pos (G.R (G.R f)) (G.R (G.R b)) y := G.gpm (G.d f2119) (G.c f1488) (G.c f1551) (G.c f5525) (G.c f1585)
        have f5788 : G.Pos a (G.R (G.R b)) y := G.gpm (G.d f5777) (G.d f5597) (G.c f1486) (G.d ta.t0) (G.c f5529)
        have f5789 : G.Pos a (G.R (G.R w)) y := G.gpm (G.d f5777) (G.d f5599) (G.c f1810) (G.d ta.t0) (G.c f5529)
        have f5791 : G.Pos u (G.R y) (G.R (G.R e)) := G.gpn f1140 (G.c f5531) (G.c f1818) (G.d f5581) (G.c f1480)
        have f5794 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R d)) := G.gpq (G.d f5535) (G.c f2008) (G.d f5534) (G.c f5791) (G.d f5531)
        have f5798 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpm (G.d f5780) (G.d f5605) (G.c f1800) (G.d td.t2) (G.c f5534)
        have f5799 : G.Pos (G.R (G.R d)) (G.R (G.R w)) y := G.gpm (G.d f5780) (G.d f5622) (G.c f1809) (G.d td.t2) (G.c f5534)
        have f5800 : G.Pos (G.R (G.R e)) (G.R (G.R b)) y := G.gpm (G.d f5781) (G.d f5606) (G.c f1844) (G.d te.t2) (G.c f5535)
        have f5801 : G.Pos (G.R (G.R e)) (G.R (G.R w)) y := G.gpm (G.d f5781) (G.d f5623) (G.c f1845) (G.d te.t2) (G.c f5535)
        have f5820 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.gpp (G.c f5788) (G.c f797) f5542 f1285 (G.d f1035)
        have f5938 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f5591 f1331 (G.d ta.t0) f5576
        have f5939 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 f5594 f1465 (G.d ta.t0) f5576
        have f5944 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d td.t2) f1661 (G.c f5938) (G.d f5794) (G.d f5591)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f5938, (G.d f1782), (G.d f1781), (G.c f1428), f5939, (G.c f1810), (G.c f1486), (G.d f5777), (G.c f1285), f5789, f5788, (G.d f1786), (G.d f1785), (G.c f1755), f5944, (G.c f1809), (G.c f1800), (G.d f5780), (G.c f1559), f5799, f5798, (G.c f1845), (G.c f1844), (G.d f5781), (G.c f1560), f5801, f5800, (G.c f1561), f5779, f5783, (G.d f5820)⟩
    have f2124 : G.Pos b v (G.R y) := G.gpq (G.c rvf.u2) f2091 g2122 (G.c ruv.u0) (G.c ruf.u2)
    have f2126 : G.Pos (G.R (G.R f)) (G.R y) d := G.gpp (G.c g2122) (G.c f1479) (G.c f2033) (G.d rdf.u2) (G.d f137)
    have f2135 : G.Pos v (G.R y) w := G.gpq (G.d f2104) rvw.u0 (G.d buvw.u0) (G.c f2124) (G.d ruv.u0)
    have g2146 : G.Pos u v (G.R (G.R y)) := by
      rcases G.gp mu mv (G.memR (G.memR my)) (Dis.n00 disuv) (Dis.n02 disuy) (Dis.n02 disvy) with h | h
      · exact h
      · exfalso
        have f5230 : G.Pos (G.R u) y (G.R v) := G.rotP rfl (G.cube y).symm rfl h
        have f5258 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl f5230
        have f5259 : G.Pos (G.R u) (G.R a) y := G.gpn (G.c f2063) f248 f5230 (G.c f205) f244
        have f5261 : G.Pos (G.R u) y (G.R (G.R b)) := G.gpp f5230 (G.c f934) (G.c f2063) f929 f244
        have f5264 : G.Pos (G.R u) y (G.R (G.R w)) := G.gpp f5230 (G.c f1323) (G.c f2063) f627 f244
        have f5265 : G.Pos (G.R u) d y := G.gpn (G.c f2063) (G.d bduv.v1) f5230 (G.c f174) f244
        have f5353 : G.Pos (G.R (G.R u)) (G.R y) a := G.gpp f5258 (G.d f992) (G.c f2029) f1570 f1574
        have f5354 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R y) := G.gpn f5353 f1578 f5258 (G.c f1060) f1570
        have f5356 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp f5258 f1572 f5353 (G.c f1671) f1570
        have f5358 : G.Pos (G.R (G.R u)) (G.R y) b := G.gpp f5258 (G.c f479) (G.c f2029) f1582 f1574
        have f5363 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp f5258 (G.d f1515) (G.c f2029) f1598 f1574
        have f5367 : G.Pos (G.R (G.R v)) (G.R y) a := G.gpn (G.c f1570) (G.c f2030) (G.d f1109) (G.d f5258) (G.c f1574)
        have f5381 : G.Pos (G.R a) y (G.R (G.R b)) := G.gpp (G.c f5259) (G.c f971) (G.c h1876) f909 f205
        have f5384 : G.Pos (G.R a) y (G.R (G.R w)) := G.gpp (G.c f5259) (G.c f1330) (G.c h1876) (G.d f670) f205
        have f5396 : G.Pos y (G.R (G.R b)) d := G.gpp (G.c f5261) (G.c f1880) (G.c f5381) (G.d f5265) (G.d f5259)
        have f5399 : G.Pos y (G.R (G.R w)) d := G.gpp (G.c f5264) (G.c f1880) (G.c f5384) (G.d f5265) (G.d f5259)
        have f5416 : G.Pos (G.R (G.R b)) (G.R y) d := G.gpn (G.c f5396) f1900 (G.c f931) (G.d tb.t2) (G.d f5261)
        have f5426 : G.Pos (G.R (G.R w)) (G.R y) d := G.gpn (G.c f5399) (G.c f1907) (G.c f672) (G.d tw.t2) (G.d f5264)
        have f5449 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f5353) (G.d f1970) (G.c f1283) (G.d f822) f1884
        have f5450 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq (G.d f1572) (G.d f5367) (G.d f5353) (G.c f1779) (G.d f1570)
        have f5451 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f5353) (G.d f1974) (G.d f1571) (G.d f822) f1884
        have f5452 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f5353) g1888 (G.d f1573) (G.d f822) f1884
        have f5456 : G.Pos (G.R y) a (G.R (G.R a)) := G.gpp (G.c f5353) (G.c ta.t2) (G.c ta.t0) (G.d f5354) (G.c tu.t2)
        have f5458 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R b)) := G.gpq (G.d f5450) (G.c f2085) (G.d f5449) (G.c f5356) (G.c f5353)
        have f5460 : G.Pos (G.R (G.R a)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f5354) f1328 (G.d f5456) f1501 f1060
        have f5482 : G.Pos (G.R (G.R e)) (G.R (G.R w)) (G.R y) := G.gpm (G.d f5356) f1718 f1672 (G.c f2032) (G.c f1576)
        have f5483 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f1607) (G.c f2032) f1678 (G.d f5356) (G.c f1576)
        have f5484 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f5356) (G.c f1831) f1676 (G.c f2032) (G.c f1576)
        have f5485 : G.Pos b (G.R (G.R b)) (G.R y) := G.gpq (G.c f1289) f2091 (G.d f5358) cu.c3 (G.c f1636)
        have f5491 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d g2005) (G.c f2085) (G.d f5485) (G.c f5363) (G.c f5358)
        have f5498 : G.Pos (G.R (G.R d)) (G.R y) a := G.gpm (G.d f1502) (G.d f5460) (G.d f5363) (G.c f1328) (G.d f1501)
        have f5499 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpm (G.d f5363) f1525 (G.d f1604) f2007 f1515
        have f5500 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f5363) (G.c f1735) (G.d f1608) f2007 f1515
        have f5506 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f5449) f1664 f5416 f1486 (G.d f937)
        have f5507 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f5451) (G.c f1670) f5426 f1810 (G.d f1362)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), (G.d f5498), (G.d f1782), (G.d f1781), (G.c f1428), f5450, (G.c f1810), (G.c f1486), f5452, (G.c f1285), f5451, f5449, (G.d f1786), (G.d f1785), (G.c f1755), (G.d f5483), (G.c f1809), (G.c f1800), f5500, (G.c f1559), f5499, (G.c f5491), (G.c f1845), (G.c f1844), f5484, (G.c f1560), f5482, (G.c f5458), (G.c f1561), (G.d f5507), (G.d f5506), (G.d f1957)⟩
    have f2147 : G.Pos (G.R u) (G.R v) y := G.rotP rfl rfl (G.cube y).symm g2146
    have f2153 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R y) := G.rotP rfl rfl rfl f2147
    have f2164 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1723) (G.c f2029) f1575 f2153 f1574
    have f2165 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1724) (G.c f2029) f1577 f2153 f1574
    have f2166 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R y) := G.gpn (G.c f2153) f1693 (G.c f2030) f1723 (G.c f1574)
    have f2168 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2153) f1694 (G.c f2030) f1724 (G.c f1574)
    have g2179 : G.Pos u (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mu (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disud) (Dis.n02 disuy) (Dis.n22 disdy) with h | h
      · exfalso
        have f4988 : G.Pos (G.R u) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f4989 : G.Pos u a (G.R (G.R y)) := G.gpm h (G.c f972) (G.c ldu.u2) (G.c f2051) (G.d f1352)
        have f5012 : G.Pos (G.R (G.R u)) (G.R d) (G.R y) := G.rotP rfl rfl rfl f4988
        have f5015 : G.Pos (G.R u) y (G.R (G.R b)) := G.gpn f931 (G.c f2063) (G.c f934) f4988 (G.c f174)
        have f5017 : G.Pos (G.R u) y (G.R (G.R v)) := G.gpn f370 (G.c f2063) (G.c f995) f4988 (G.c f174)
        have f5018 : G.Pos (G.R u) y (G.R (G.R w)) := G.gpn f672 (G.c f2063) (G.c f1323) f4988 (G.c f174)
        have f5025 : G.Pos d y a := G.gpq (G.d f1880) f174 (G.c cd.d3) (G.c f4988) f144
        have f5027 : G.Pos d y (G.R (G.R b)) := G.gpp (G.c f4988) (G.c f937) f5025 (G.d f931) f174
        have f5029 : G.Pos d y (G.R (G.R v)) := G.gpp (G.c f4988) (G.c f997) f5025 (G.d f370) f174
        have f5030 : G.Pos d y (G.R (G.R w)) := G.gpp (G.c f4988) (G.c f1362) f5025 (G.d f672) f174
        have f5043 : G.Pos a (G.R (G.R y)) (G.R d) := G.gpp (G.c f4989) (G.c f916) (G.c f1878) ldu.u1 f972
        have f5092 : G.Pos (G.R (G.R u)) (G.R y) a := G.gpn (G.d f1333) (G.c f2029) (G.d f992) f5012 (G.c f434)
        have f5100 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f297) (G.c f2029) (G.d f1515) f5012 (G.c f434)
        have f5104 : G.Pos (G.R d) (G.R y) a := G.gpq (G.d f1881) (G.c f1333) (G.d f916) (G.c f5012) f436
        have f5140 : G.Pos (G.R (G.R b)) (G.R y) d := G.gpn (G.d f5027) f1900 (G.c f931) (G.d tb.t2) (G.d f5015)
        have f5153 : G.Pos (G.R (G.R v)) (G.R y) d := G.gpn (G.d f5029) (G.c f1906) (G.c f370) (G.d tv.t2) (G.d f5017)
        have f5154 : G.Pos (G.R (G.R w)) (G.R y) d := G.gpn (G.d f5030) (G.c f1907) (G.c f672) (G.d tw.t2) (G.d f5018)
        have f5167 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f5104) (G.d f1970) (G.c f1282) (G.d f822) f5043
        have f5168 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpm (G.d f5104) f1890 f1336 (G.d f822) f5043
        have f5169 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f5104) (G.d f1974) f1340 (G.d f822) f5043
        have f5170 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f5104) g1879 f1344 (G.d f822) f5043
        have f5171 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f5104) g1882 (G.d f1406) (G.d f822) f5043
        have f5172 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f5104) g1888 (G.d f1407) (G.d f822) f5043
        have f5201 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d f5170) (G.c f2085) (G.d f5167) (G.c f5100) (G.c f5092)
        have f5203 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R w)) := G.gpq (G.d f5170) (G.d f2164) (G.d f5169) (G.c f5100) (G.c f5092)
        have f5204 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f5170) (G.d f2165) (G.d f5172) (G.c f5100) (G.c f5092)
        have f5217 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpm (G.d f5100) (G.c f1678) (G.d f1607) f2007 f1515
        have f5224 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f5167) f1663 f5140 f1428 (G.d f937)
        have f5225 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f5167) f1664 f5140 f1486 (G.d f937)
        have f5226 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f5168) (G.c f1666) f5153 f1779 (G.d f997)
        have f5227 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R w)) := G.gpq (G.c f2094) (G.d f2166) (G.c f5154) (G.c f5226) (G.c f5153)
        have f5228 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.c f2094) (G.d f2168) (G.c f2126) (G.c f5226) (G.c f5153)
        have f5229 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f5169) (G.c f1670) f5154 f1810 (G.d f1362)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f5170, (G.d f1782), (G.d f1781), (G.c f1428), f5171, (G.c f1810), (G.c f1486), f5172, (G.c f1285), f5169, f5167, (G.d f1786), (G.d f1785), (G.c f1755), f5217, (G.c f1809), (G.c f1800), (G.c f5204), (G.c f1559), (G.c f5203), (G.c f5201), (G.c f1845), (G.c f1844), (G.c f5228), (G.c f1560), (G.c f5227), (G.d f5224), (G.c f1561), (G.d f5229), (G.d f5225), (G.d f1957)⟩
      · exact h
    have f2180 : G.Pos (G.R u) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g2179
    have f2186 : G.Pos (G.R (G.R u)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f2180
    have f2195 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R y) := G.gpn f2186 f1576 (G.c f2029) (G.d f322) (G.c f434)
    have g2218 : G.Pos a (G.R y) (G.R a) := by
      rcases G.gp ma (G.memR ma) (G.memR my) (rne01 na) (Dis.n01 disay) (Dis.n11 disay) with h | h
      · exfalso
        have f4521 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.d h) (G.c tb.t2) (G.c ta.t0) (G.d f2028) (G.c ta.t1)
        have f4522 : G.Pos (G.R y) a (G.R (G.R u)) := G.gpp (G.d h) (G.c tu.t2) (G.c ta.t0) (G.d f2029) (G.c ta.t1)
        have f4523 : G.Pos (G.R y) a (G.R (G.R v)) := G.gpp (G.d h) (G.c tv.t2) (G.c ta.t0) (G.d f2030) (G.c ta.t1)
        have f4524 : G.Pos (G.R y) a (G.R (G.R w)) := G.gpp (G.d h) (G.c tw.t2) (G.c ta.t0) (G.d f2031) (G.c ta.t1)
        have f4525 : G.Pos (G.R y) a (G.R (G.R d)) := G.gpp (G.d h) (G.c td.t2) (G.c ta.t0) (G.c f2007) (G.c ta.t1)
        have f4526 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.d h) (G.c te.t2) (G.c ta.t0) (G.d f2032) (G.c ta.t1)
        have f4527 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.d h) (G.c tf.t2) (G.c ta.t0) (G.d f2033) (G.c ta.t1)
        have f4715 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f4521) (G.d f1514) (G.c f2028) f1197 (G.d f971)
        have f4716 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f4521) (G.d f1716) (G.c f2028) f1428 (G.d f971)
        have f4717 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f4521) (G.d f1747) (G.c f2028) f1486 (G.d f971)
        have f4735 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f4522) (G.d f1515) (G.c f2029) f1502 (G.d f992)
        have f4754 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R w)) := G.gpq f4525 (G.d f2164) f4524 (G.c f4735) f4522
        have f4756 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R e)) := G.gpq f4525 (G.d f2195) f4526 (G.c f4735) f4522
        have f4757 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R f)) := G.gpq f4525 (G.d f2165) f4527 (G.c f4735) f4522
        have f4758 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f4523) (G.d f1717) (G.c f2030) f1779 (G.d f1109)
        have f4774 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R w)) := G.gpq f4526 (G.d f2166) f4524 (G.c f4758) f4523
        have f4775 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R f)) := G.gpq f4526 (G.d f2168) f4527 (G.c f4758) f4523
        have f4776 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f4524) (G.d f1748) (G.c f2031) f1810 (G.d f1330)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), (G.c f4525), (G.d f1782), (G.d f1781), (G.c f1428), (G.c f4526), (G.c f1810), (G.c f1486), (G.c f4527), (G.c f1285), (G.c f4524), (G.c f4521), (G.d f1786), (G.d f1785), (G.c f1755), (G.c f4756), (G.c f1809), (G.c f1800), (G.c f4757), (G.c f1559), (G.c f4754), (G.d f4715), (G.c f1845), (G.c f1844), (G.c f4775), (G.c f1560), (G.c f4774), (G.d f4716), (G.c f1561), (G.d f4776), (G.d f4717), (G.d f1957)⟩
      · exact h
    have f2219 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl g2218
    have f2221 : G.Pos (G.R (G.R a)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f2219
    have g2224 : G.Pos a (G.R a) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR ma) (G.memR (G.memR my)) (rne01 na) (Dis.n02 disay) (Dis.n12 disay) with h | h
      · exact h
      · exfalso
        have f4285 : G.Pos (G.R a) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl h
        have f4308 : G.Pos (G.R (G.R a)) (G.R y) a := G.rotP rfl rfl (G.cube a).symm f4285
        have f4380 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f4308) f971 (G.d f908) g2218 (G.d f173)
        have f4382 : G.Pos a (G.R (G.R u)) (G.R y) := G.gpm (G.d f4308) f992 (G.d f1060) g2218 (G.d f173)
        have f4384 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpm (G.d f4308) f1109 (G.d f1165) g2218 (G.d f173)
        have f4386 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f4308) f1330 (G.d f1193) g2218 (G.d f173)
        have f4388 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f4308) f1331 (G.d f1328) g2218 (G.d f173)
        have f4390 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f4308) f1465 (G.d f1456) g2218 (G.d f173)
        have f4392 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f4308) f1466 (G.d f1500) g2218 (G.d f173)
        have f4470 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f4380) (G.d f1514) (G.c f2028) f1197 (G.d f971)
        have f4472 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f4380) (G.d f1716) (G.c f2028) f1428 (G.d f971)
        have f4474 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f4380) (G.d f1747) (G.c f2028) f1486 (G.d f971)
        have f4485 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f4382) (G.d f1515) (G.c f2029) f1502 (G.d f992)
        have f4488 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R w)) := G.gpq (G.d f4388) (G.d f2164) (G.d f4386) (G.c f4485) (G.d f4382)
        have f4489 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R e)) := G.gpq (G.d f4388) (G.d f2195) (G.d f4390) (G.c f4485) (G.d f4382)
        have f4490 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f4388) (G.d f2165) (G.d f4392) (G.c f4485) (G.d f4382)
        have f4491 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f4384) (G.d f1717) (G.c f2030) f1779 (G.d f1109)
        have f4493 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R w)) := G.gpq (G.d f4390) (G.d f2166) (G.d f4386) (G.c f4491) (G.d f4384)
        have f4494 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.d f4390) (G.d f2168) (G.d f4392) (G.c f4491) (G.d f4384)
        have f4495 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f4386) (G.d f1748) (G.c f2031) f1810 (G.d f1330)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f4388, (G.d f1782), (G.d f1781), (G.c f1428), f4390, (G.c f1810), (G.c f1486), f4392, (G.c f1285), f4386, f4380, (G.d f1786), (G.d f1785), (G.c f1755), (G.c f4489), (G.c f1809), (G.c f1800), (G.c f4490), (G.c f1559), (G.c f4488), (G.d f4470), (G.c f1845), (G.c f1844), (G.c f4494), (G.c f1560), (G.c f4493), (G.d f4472), (G.c f1561), (G.d f4495), (G.d f4474), (G.d f1957)⟩
    have f2225 : G.Pos (G.R a) (G.R (G.R a)) y := G.rotP rfl rfl (G.cube y).symm g2224
    have f2226 : G.Pos a b (G.R (G.R y)) := G.gpp hab.t1 (G.c f1878) f1115 g2224 (G.d f173)
    have f2227 : G.Pos a u (G.R (G.R y)) := G.gpp cu.c2 (G.c f1878) f972 g2224 (G.d f173)
    have f2228 : G.Pos a v (G.R (G.R y)) := G.gpp cv.c2 (G.c f1878) f1100 g2224 (G.d f173)
    have f2229 : G.Pos a w (G.R (G.R y)) := G.gpp cw.c2 (G.c f1878) f1116 g2224 (G.d f173)
    have f2230 : G.Pos a d (G.R (G.R y)) := G.gpp cd.d3 (G.c f1878) f973 g2224 (G.d f173)
    have f2241 : G.Pos (G.R (G.R a)) a (G.R y) := G.rotP rfl (G.cube a).symm rfl f2225
    have f2243 : G.Pos (G.R a) (G.R u) y := G.gpp f104 (G.c h1876) f205 f2225 f173
    have f2246 : G.Pos (G.R a) (G.R d) y := G.gpp f172 (G.c h1876) f208 f2225 f173
    have f2249 : G.Pos (G.R (G.R a)) y b := G.gpp f2221 (G.c f85) (G.c f2225) (G.d f1115) (G.c f173)
    have f2257 : G.Pos b a (G.R y) := G.gpm f2091 (G.c f2226) (G.c cu.c1) (G.d f825) f2076
    have f2258 : G.Pos a (G.R y) u := G.gpp (G.c f2257) f2227 (G.d f822) cu.c1 f2226
    have f2259 : G.Pos a (G.R y) d := G.gpp f2258 f2230 (G.d f822) ldu.u0 f2227
    have f2260 : G.Pos a (G.R y) v := G.gpp (G.c f2257) f2228 (G.d f822) cv.c1 f2226
    have f2262 : G.Pos a (G.R y) w := G.gpp (G.c f2257) f2229 (G.d f822) cw.c1 f2226
    have f2272 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R y) := G.gpp f908 (G.c f1877) f900 f2241 (G.c f173)
    have f2275 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R y) := G.gpp f1193 (G.c f1877) f1194 f2241 (G.c f173)
    have f2286 : G.Pos (G.R (G.R b)) (G.R (G.R a)) y := G.gpm f2108 (G.c f2272) f924 (G.d tb.t2) f2085
    have f2291 : G.Pos (G.R (G.R a)) y (G.R (G.R w)) := G.gpp (G.c f2286) f2275 (G.d ta.t2) f1181 f2272
    have g2293 : G.Pos a (G.R (G.R d)) y := by
      rcases G.gp ma (G.memR (G.memR md)) my (Dis.n02 disad) (Dis.n00 disay) (Dis.n20 disdy) with h | h
      · exact h
      · exfalso
        have f3827 : G.Pos (G.R a) (G.R y) d := G.rotP rfl rfl (G.cube d).symm h
        have f3828 : G.Pos a b y := G.gpp hab.t1 h (G.c f1658) h1876 f1331
        have f3829 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1197) f971 h f1331
        have f3833 : G.Pos a y (G.R (G.R v)) := G.gpq h1876 (G.d f1659) f1109 h f1331
        have f3835 : G.Pos a y (G.R (G.R w)) := G.gpq h1876 (G.d f1660) f1330 h f1331
        have f3838 : G.Pos a y (G.R (G.R e)) := G.gpq h1876 (G.d f1661) f1465 h f1331
        have f3840 : G.Pos a y (G.R (G.R f)) := G.gpq h1876 (G.d f1662) f1466 h f1331
        have f3841 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d ta.t0) f1331 h g2218 h1876
        have f3879 : G.Pos d (G.R (G.R b)) (G.R y) := G.gpq (G.d f1199) (G.d f2259) (G.d f3827) (G.c f937) (G.c cd.d3)
        have f3885 : G.Pos d (G.R (G.R v)) (G.R y) := G.gpq (G.d f1201) (G.d f2259) (G.d f3827) (G.c f997) (G.c cd.d3)
        have f3888 : G.Pos d (G.R (G.R w)) (G.R y) := G.gpq (G.d f1348) (G.d f2259) (G.d f3827) (G.c f1362) (G.c cd.d3)
        have f3895 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d ta.t0) (G.c f920) f3829 (G.c f2257) f3828
        have f3897 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpm (G.d ta.t0) (G.d f91) f3833 (G.c f2257) f3828
        have f3898 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d ta.t0) (G.d f93) f3835 (G.c f2257) f3828
        have f3899 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d ta.t0) (G.d f95) f3838 (G.c f2257) f3828
        have f3900 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d ta.t0) (G.d f90) f3840 (G.c f2257) f3828
        have f4022 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpn f2007 (G.d f1197) (G.c f3841) f1514 (G.d f1331)
        have f4025 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpn f2007 f1660 (G.c f3841) f1525 (G.d f1331)
        have f4026 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2007 f1661 (G.c f3841) (G.c f1678) (G.d f1331)
        have f4027 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpn f2007 f1662 (G.c f3841) (G.c f1735) (G.d f1331)
        have f4187 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3895) f1663 (G.c f3879) f1428 (G.d f937)
        have f4188 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3895) f1664 (G.c f3879) f1486 (G.d f937)
        have f4189 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3897) (G.c f1666) (G.c f3885) f1779 (G.d f997)
        have f4190 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R w)) := G.gpq (G.c f2094) (G.d f2166) (G.d f3888) (G.c f4189) (G.d f3885)
        have f4191 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.c f2094) (G.d f2168) (G.c f2126) (G.c f4189) (G.d f3885)
        have f4192 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3898) (G.c f1670) (G.c f3888) f1810 (G.d f1362)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f3841, (G.d f1782), (G.d f1781), (G.c f1428), f3899, (G.c f1810), (G.c f1486), f3900, (G.c f1285), f3898, f3895, (G.d f1786), (G.d f1785), (G.c f1755), f4026, (G.c f1809), (G.c f1800), f4027, (G.c f1559), f4025, f4022, (G.c f1845), (G.c f1844), (G.c f4191), (G.c f1560), (G.c f4190), (G.d f4187), (G.c f1561), (G.d f4192), (G.d f4188), (G.d f1957)⟩
    have g2296 : G.Pos a (G.R y) (G.R (G.R d)) := by
      rcases G.gp ma (G.memR (G.memR md)) (G.memR my) (Dis.n02 disad) (Dis.n01 disay) (Dis.n21 disdy) with h | h
      · exfalso
        have f3664 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm h f971 (G.c f1197) g2218 f1331
        have f3666 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpm h f1109 (G.d f1659) g2218 f1331
        have f3667 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm h f1330 (G.d f1660) g2218 f1331
        have f3668 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm h f1465 (G.d f1661) g2218 f1331
        have f3669 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm h f1466 (G.d f1662) g2218 f1331
        have f3670 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpn f2007 (G.d f1197) (G.c h) f1514 (G.d f1331)
        have f3673 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpn f2007 f1660 (G.c h) f1525 (G.d f1331)
        have f3674 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2007 f1661 (G.c h) (G.c f1678) (G.d f1331)
        have f3675 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpn f2007 f1662 (G.c h) (G.c f1735) (G.d f1331)
        have f3695 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3664) (G.d f1716) (G.c f2028) f1428 (G.d f971)
        have f3697 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3664) (G.d f1747) (G.c f2028) f1486 (G.d f971)
        have f3726 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3666) (G.d f1717) (G.c f2030) f1779 (G.d f1109)
        have f3727 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R w)) := G.gpq (G.d f3668) (G.d f2166) (G.d f3667) (G.c f3726) (G.d f3666)
        have f3728 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.d f3668) (G.d f2168) (G.d f3669) (G.c f3726) (G.d f3666)
        have f3729 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3667) (G.d f1748) (G.c f2031) f1810 (G.d f1330)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), h, (G.d f1782), (G.d f1781), (G.c f1428), f3668, (G.c f1810), (G.c f1486), f3669, (G.c f1285), f3667, f3664, (G.d f1786), (G.d f1785), (G.c f1755), f3674, (G.c f1809), (G.c f1800), f3675, (G.c f1559), f3673, f3670, (G.c f1845), (G.c f1844), (G.c f3728), (G.c f1560), (G.c f3727), (G.d f3695), (G.c f1561), (G.d f3729), (G.d f3697), (G.d f1957)⟩
      · exact h
    have f2297 : G.Pos (G.R a) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm g2296
    have f2298 : G.Pos (G.R (G.R a)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f2297
    have g2299 : G.Pos a (G.R (G.R e)) y := by
      rcases G.gp ma (G.memR (G.memR me)) my (Dis.n02 disae) (Dis.n00 disay) (Dis.n20 disey) with h | h
      · exact h
      · exfalso
        have f3257 : G.Pos a b y := G.gpp hab.t1 h (G.d f95) h1876 f1465
        have f3258 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1428) f971 h f1465
        have f3325 : G.Pos y (G.R (G.R b)) b := G.gpp (G.c f3258) (G.c f2249) (G.d f2286) (G.d f3257) (G.c f2221)
        have f3346 : G.Pos (G.R (G.R b)) (G.R a) y := G.gpq (G.d f971) f2286 (G.d f3258) (G.c f900) (G.c f908)
        exact G.no7 ma mb (G.memR ma) (G.memR md) (G.memR (G.memR ma)) my (G.memR (G.memR mb))
          ⟨hab.t1, f1117, f1115, f3257, (G.c f920), (G.d f208), (G.d f173), h1876, f971, (G.c f916), (G.d f2040), (G.c f1282), (G.d f2221), (G.d f908), f3258, (G.d f232), (G.d f85), (G.c f1980), (G.d f1062), (G.d f306), g1996, f1238, (G.d f2249), (G.d f1226), (G.d f3325), f172, f2246, (G.d f433), f2225, (G.d f900), (G.c f3346), (G.d f2298), f435, (G.c f2017), (G.c f2286)⟩
    have g2305 : G.Pos a (G.R y) (G.R (G.R e)) := by
      rcases G.gp ma (G.memR (G.memR me)) (G.memR my) (Dis.n02 disae) (Dis.n01 disay) (Dis.n21 disey) with h | h
      · exfalso
        have f3126 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm h f971 (G.c f1428) g2218 f1465
        have f3147 : G.Pos (G.R (G.R b)) (G.R y) b := G.gpp (G.c f3126) (G.c f1062) (G.c f2028) f920 (G.d f971)
        have f3221 : G.Pos b w (G.R y) := G.gpq cw.c3 f2257 (G.d f3147) (G.c cw.c1) (G.d f920)
        exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f2257), f2262, f2260, f2258, g2296, cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f3221), (G.d f2124), (G.d f2091), (G.d g2005), (G.c f2135), (G.c f2106), (G.c f2010), (G.c f2104), (G.c f2009), (G.c f2008), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩
      · exact h
    have f2306 : G.Pos (G.R a) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm g2305
    have f2308 : G.Pos (G.R (G.R a)) y (G.R e) := G.rotP rfl (G.cube y).symm rfl f2306
    have f2310 : G.Pos (G.R (G.R a)) y (G.R u) := G.gpp f2221 (G.d f254) f2308 f913 f917
    have g2311 : G.Pos a (G.R (G.R f)) y := by
      rcases G.gp ma (G.memR (G.memR mf)) my (Dis.n02 disaf) (Dis.n00 disay) (Dis.n20 disfy) with h | h
      · exact h
      · exfalso
        have f2794 : G.Pos a b y := G.gpp hab.t1 h (G.d f90) h1876 f1466
        have f2795 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1486) f971 h f1466
        have f2857 : G.Pos y (G.R (G.R b)) b := G.gpp (G.c f2795) (G.c f2249) (G.d f2286) (G.d f2794) (G.c f2221)
        have f2884 : G.Pos (G.R (G.R b)) (G.R a) y := G.gpq (G.d f971) f2286 (G.d f2795) (G.c f900) (G.c f908)
        have f2890 : G.Pos (G.R (G.R b)) (G.R u) y := G.gpq (G.d f934) f2286 (G.d f2795) (G.c f901) (G.c f908)
        exact G.no7 ma mb (G.memR ma) (G.memR mu) (G.memR (G.memR ma)) my (G.memR (G.memR mb))
          ⟨hab.t1, (G.d f114), f1115, f2794, (G.c f920), (G.d f205), (G.d f173), h1876, f971, (G.c f913), f2063, f934, (G.d f2221), (G.d f908), f2795, f129, (G.d f85), (G.c f1980), (G.d f1062), f151, (G.c f1981), f941, (G.d f2249), (G.d f1226), (G.d f2857), f104, f2243, f909, f2225, (G.d f900), (G.c f2884), (G.d f2310), (G.d f901), (G.c f2890), (G.c f2286)⟩
    have g2323 : G.Pos b (G.R y) (G.R b) := by
      rcases G.gp mb (G.memR mb) (G.memR my) (rne01 nb) (Dis.n01 disby) (Dis.n11 disby) with h | h
      · exfalso
        have f2607 : G.Pos b w (G.R y) := G.gpq f1095 f2257 h (G.c cw.c1) f14
        exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f2257), f2262, f2260, f2258, g2296, cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f2607), (G.d f2124), (G.d f2091), (G.d g2005), (G.c f2135), (G.c f2106), (G.c f2010), (G.c f2104), (G.c f2009), (G.c f2008), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩
      · exact h
    have f2324 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl g2323
    have f2336 : G.Pos (G.R (G.R b)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f2324
    have f2375 : G.Pos b (G.R (G.R w)) y := G.gpq f133 (G.d f2336) (G.c f1980) (G.c f1291) (G.d f1062)
    have f2377 : G.Pos (G.R (G.R b)) y a := G.gpn (G.c f908) f2336 f920 f2286 (G.c f1226)
    have f2381 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f2377 f1277 f2336 f1197 f920
    have f2382 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f2377 f1443 f2336 f1428 f920
    have f2383 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f2377 f1488 f2336 f1486 f920
    have f2418 : G.Pos (G.R (G.R w)) y a := G.gpn (G.c f1193) (G.c f2375) (G.c f93) (G.d f2291) (G.c f1228)
    have f2422 : G.Pos (G.R (G.R w)) y (G.R (G.R d)) := G.gpp f2418 (G.c f1512) (G.c f2375) (G.c f1660) (G.c f93)
    have f2423 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp f2418 (G.d f1762) (G.c f2375) (G.c f1781) (G.c f93)
    have f2424 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp f2418 (G.d f1803) (G.c f2375) f1810 (G.c f93)
    have f2431 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.c f1755) (G.c g2293) f1661 (G.d f2381) (G.d f1197)
    have f2432 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpp (G.c f1800) (G.c g2293) f1662 (G.d f2381) (G.d f1197)
    have f2433 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpp (G.c f1844) (G.c g2299) f1782 (G.d f2382) (G.d f1428)
    rcases G.gp mb mw (G.memR my) (Dis.n00 disbw) (Dis.n01 disby) (Dis.n01 diswy) with h | h
    · exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
        ⟨(G.c f2257), f2262, f2260, f2258, g2296, cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d h), (G.d f2124), (G.d f2091), (G.d g2005), (G.c f2135), (G.c f2106), (G.c f2010), (G.c f2104), (G.c f2009), (G.c f2008), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩
    · have f2600 : G.Pos (G.R b) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl h
      have f2601 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f2600
      exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
        ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), g2293, (G.d f1782), (G.d f1781), (G.c f1428), g2299, (G.c f1810), (G.c f1486), g2311, (G.c f1285), (G.d f2418), (G.d f2377), (G.d f1786), (G.d f1785), (G.c f1755), f2431, (G.c f1809), (G.c f1800), f2432, (G.c f1559), (G.d f2422), (G.d f2381), (G.c f1845), (G.c f1844), f2433, (G.c f1560), (G.d f2423), (G.d f2382), (G.c f1561), (G.d f2424), (G.d f2383), (G.d f2601)⟩
  · have h10660 := h
    have f10661 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl h10660
    have f10662 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f10661
    have g10663 : G.Pos a y b := by
      rcases G.gp ma mb my (Dis.n00 disab) (Dis.n00 disay) (Dis.n00 disby) with h | h
      · exfalso
        have f16181 : G.Pos (G.R a) (G.R b) (G.R y) := G.rotP rfl rfl rfl h
        have f16182 : G.Pos a y (G.R (G.R a)) := G.gpq h (G.d f173) f1115 h10660 hab.t1
        have f16184 : G.Pos a y (G.R (G.R b)) := G.gpq h f971 (G.c f920) h10660 hab.t1
        have f16190 : G.Pos a y (G.R (G.R w)) := G.gpq h f1330 (G.d f93) h10660 hab.t1
        have f16192 : G.Pos a y (G.R (G.R d)) := G.gpq h f1331 (G.c f1658) h10660 hab.t1
        have f16194 : G.Pos a y (G.R (G.R e)) := G.gpq h f1465 (G.d f95) h10660 hab.t1
        have f16196 : G.Pos a y (G.R (G.R f)) := G.gpq h f1466 (G.d f90) h10660 hab.t1
        have f16202 : G.Pos y (G.R (G.R b)) b := G.gpq tb.t2 (G.d h) tb.t0 (G.c f16184) ta.t0
        have f16208 : G.Pos y (G.R (G.R w)) b := G.gpq tw.t2 (G.d h) tb.t0 (G.c f16190) ta.t0
        have f16210 : G.Pos y (G.R (G.R d)) b := G.gpq td.t2 (G.d h) tb.t0 (G.c f16192) ta.t0
        have f16212 : G.Pos y (G.R (G.R e)) b := G.gpq te.t2 (G.d h) tb.t0 (G.c f16194) ta.t0
        have f16216 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R y)) := G.rotP rfl rfl rfl f16181
        have f16251 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10662) f16184 (G.d f908) (G.d f1853) f16182
        have f16254 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f10662) f16190 (G.d f1193) (G.d f1853) f16182
        have f16255 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10662) f16192 (G.d f1328) (G.d f1853) f16182
        have f16256 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10662) f16194 (G.d f1456) (G.d f1853) f16182
        have f16257 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10662) f16196 (G.d f1500) (G.d f1853) f16182
        have f16280 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.gpq f1197 (G.c f16202) (G.d f16184) f1277 f920
        have f16281 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1428 (G.c f16202) (G.d f16184) f1443 f920
        have f16282 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f1486 (G.c f16202) (G.d f16184) f1488 f920
        have f16287 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f16251) f16280 (G.d f1855) f1197 (G.d f16184)
        have f16288 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f16251) f16281 (G.d f1855) f1428 (G.d f16184)
        have f16289 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f16251) f16282 (G.d f1855) f1486 (G.d f16184)
        have f16325 : G.Pos (G.R (G.R w)) (G.R (G.R d)) y := G.gpq (G.c f1660) (G.c f16208) (G.d f16190) (G.c f1512) (G.c f93)
        have f16326 : G.Pos (G.R (G.R w)) (G.R (G.R e)) y := G.gpq (G.c f1781) (G.c f16208) (G.d f16190) (G.d f1762) (G.c f93)
        have f16327 : G.Pos (G.R (G.R w)) (G.R (G.R f)) y := G.gpq f1810 (G.c f16208) (G.d f16190) (G.d f1803) (G.c f93)
        have f16332 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f16254) f16325 (G.d f1864) (G.c f1660) (G.d f16190)
        have f16333 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f16254) f16326 (G.d f1864) (G.c f1781) (G.d f16190)
        have f16334 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f16254) f16327 (G.d f1864) f1810 (G.d f16190)
        have f16338 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpm (G.c f1679) (G.d f16192) (G.c f16210) f1661 f1658
        have f16339 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpm (G.c f1736) (G.d f16192) (G.c f16210) f1662 f1658
        have f16341 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.d f1867) f1661 (G.c f16255) f16338 (G.d f16192)
        have f16342 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1867) f1662 (G.c f16255) f16339 (G.d f16192)
        have f16347 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm (G.c f1832) (G.d f16194) (G.c f16212) f1782 (G.c f95)
        have f16350 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1870) f1782 (G.c f16256) f16347 (G.d f16194)
        have f16415 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f16251) (G.c f1181) (G.c f16216) f1285 (G.c f908)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f16255, (G.d f1782), (G.d f1781), (G.c f1428), f16256, (G.c f1810), (G.c f1486), f16257, (G.c f1285), f16254, f16251, (G.d f1786), (G.d f1785), (G.c f1755), f16341, (G.c f1809), (G.c f1800), f16342, (G.c f1559), (G.d f16332), (G.d f16287), (G.c f1845), (G.c f1844), f16350, (G.c f1560), (G.d f16333), (G.d f16288), (G.c f1561), (G.d f16334), (G.d f16289), (G.d f16415)⟩
      · exact h
    have f10664 : G.Pos (G.R a) (G.R y) (G.R b) := G.rotP rfl rfl rfl g10663
    have f10665 : G.Pos a y u := G.gpp g10663 cu.c2 h10660 cu.c1 hab.t1
    have f10666 : G.Pos a y v := G.gpp g10663 cv.c2 h10660 cv.c1 hab.t1
    have f10667 : G.Pos a y w := G.gpp g10663 cw.c2 h10660 cw.c1 hab.t1
    have f10671 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl f10664
    have f10675 : G.Pos (G.R a) (G.R y) (G.R d) := G.gpp f10664 f172 f10661 f233 f73
    have f10676 : G.Pos (G.R a) (G.R y) (G.R e) := G.gpp f10664 f203 f10661 (G.d f422) f73
    have f10677 : G.Pos (G.R a) (G.R y) (G.R f) := G.gpp f10664 f225 f10661 (G.d f551) f73
    have f10678 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R u)) := G.gpp f10671 f1060 f10662 (G.d f924) f908
    have f10680 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp f10671 f1193 f10662 f1181 f908
    have f10681 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f10671 f1328 f10662 f1503 f908
    have f10682 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f10671 f1456 f10662 (G.d f1756) f908
    have g10684 : G.Pos a (G.R d) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR md) (G.memR (G.memR my)) (Dis.n01 disad) (Dis.n02 disay) (Dis.n12 disdy) with h | h
      · exact h
      · exfalso
        have f15583 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f173) h (G.d f208) (G.d f10662) (G.c f916)
        have f15590 : G.Pos a y (G.R d) := G.gpq (G.d f1853) (G.d f208) h h10660 f15583
        have f15592 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10662) (G.c f1282) (G.d f908) h (G.c f916)
        have f15594 : G.Pos a (G.R (G.R u)) (G.R (G.R y)) := G.gpm (G.d f10662) f1333 (G.d f1060) h (G.c f916)
        have f15596 : G.Pos a (G.R (G.R v)) (G.R (G.R y)) := G.gpm (G.d f10662) f1336 (G.d f1165) h (G.c f916)
        have f15598 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f10662) f1340 (G.d f1193) h (G.c f916)
        have f15600 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10662) f1344 (G.d f1328) h (G.c f916)
        have f15602 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10662) (G.d f1406) (G.d f1456) h (G.c f916)
        have f15604 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10662) (G.d f1407) (G.d f1500) h (G.c f916)
        have f15605 : G.Pos a (G.R d) (G.R y) := G.gpm (G.d ta.t0) h f15590 (G.d f822) (G.d f1853)
        have f15606 : G.Pos (G.R d) (G.R (G.R y)) (G.R a) := G.gpm (G.c f208) (G.d f835) (G.d h) (G.d f10675) (G.c f15605)
        have f15608 : G.Pos (G.R (G.R y)) (G.R d) (G.R (G.R b)) := G.gpq f1869 (G.d f15592) f1855 (G.c h) f1853
        have f15609 : G.Pos (G.R (G.R y)) (G.R d) (G.R (G.R u)) := G.gpq f1869 (G.d f15594) f1858 (G.c h) f1853
        have f15660 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f433) (G.d f15583) (G.d f15606) (G.c f971) f208
        have f15662 : G.Pos (G.R a) (G.R (G.R u)) (G.R (G.R y)) := G.gpq (G.d f434) (G.d f15583) (G.d f15606) (G.c f992) f208
        have f15664 : G.Pos (G.R a) (G.R (G.R v)) (G.R (G.R y)) := G.gpq (G.d f561) (G.d f15583) (G.d f15606) (G.c f1109) f208
        have f15666 : G.Pos (G.R a) (G.R (G.R w)) (G.R (G.R y)) := G.gpq f1213 (G.d f15583) (G.d f15606) (G.c f1330) f208
        have f15762 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15592) (G.d f1514) (G.c f15660) f1197 (G.d f971)
        have f15764 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15592) (G.d f1716) (G.c f15660) f1428 (G.d f971)
        have f15766 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15592) (G.d f1747) (G.c f15660) f1486 (G.d f971)
        have f15772 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f15592) (G.c f587) (G.d f15608) f1285 f1282
        have f15816 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15594) (G.d f1515) (G.c f15662) f1502 (G.d f992)
        have f15819 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R y)) := G.gpn (G.d f15609) f1570 (G.c f15594) (G.d f353) (G.d f1333)
        have f15820 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp (G.c f1724) (G.c f15594) f1573 f15819 f1570
        have f15821 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R y)) := G.gpn (G.d f15609) f1571 (G.c f15594) (G.d f395) (G.d f1333)
        have f15822 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.d f15609) f1572 (G.c f15594) (G.d f322) (G.d f1333)
        have f15824 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R w)) := G.gpq (G.d f15600) (G.d f15821) (G.d f15598) (G.c f15816) (G.d f15594)
        have f15825 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R e)) := G.gpq (G.d f15600) (G.d f15822) (G.d f15602) (G.c f15816) (G.d f15594)
        have f15826 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f15600) (G.d f15820) (G.d f15604) (G.c f15816) (G.d f15594)
        have f15833 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15596) (G.d f1717) (G.c f15664) f1779 (G.d f1109)
        have f15836 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R (G.R y)) := G.gpn (G.c f15819) f1691 (G.c f15596) f1723 (G.c f1570)
        have f15837 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f15819) f1692 (G.c f15596) f1724 (G.c f1570)
        have f15838 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R (G.R w)) := G.gpq (G.d f15602) (G.d f15836) (G.d f15598) (G.c f15833) (G.d f15596)
        have f15839 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.d f15602) (G.d f15837) (G.d f15604) (G.c f15833) (G.d f15596)
        have f15844 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15598) (G.d f1748) (G.c f15666) f1810 (G.d f1330)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f15600, (G.d f1782), (G.d f1781), (G.c f1428), f15602, (G.c f1810), (G.c f1486), f15604, (G.c f1285), f15598, f15592, (G.d f1786), (G.d f1785), (G.c f1755), (G.c f15825), (G.c f1809), (G.c f1800), (G.c f15826), (G.c f1559), (G.c f15824), (G.d f15762), (G.c f1845), (G.c f1844), (G.c f15839), (G.c f1560), (G.c f15838), (G.d f15764), (G.c f1561), (G.d f15844), (G.d f15766), (G.d f15772)⟩
    have f10685 : G.Pos (G.R a) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm g10684
    have g10687 : G.Pos a (G.R e) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR me) (G.memR (G.memR my)) (Dis.n01 disae) (Dis.n02 disay) (Dis.n12 disey) with h | h
      · exact h
      · exfalso
        have f15002 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f173) h (G.d f209) (G.d f10662) (G.c f917)
        have f15008 : G.Pos a y (G.R e) := G.gpq (G.d f1853) (G.d f209) h h10660 f15002
        have f15010 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10662) f1034 (G.d f908) h (G.c f917)
        have f15014 : G.Pos a (G.R (G.R v)) (G.R (G.R y)) := G.gpm (G.d f10662) f1337 (G.d f1165) h (G.c f917)
        have f15016 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f10662) f1341 (G.d f1193) h (G.c f917)
        have f15018 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10662) f1345 (G.d f1328) h (G.c f917)
        have f15020 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10662) f1475 (G.d f1456) h (G.c f917)
        have f15022 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10662) (G.d f1418) (G.d f1500) h (G.c f917)
        have f15023 : G.Pos a (G.R e) (G.R y) := G.gpm (G.d ta.t0) h f15008 (G.d f822) (G.d f1853)
        have f15024 : G.Pos (G.R e) (G.R (G.R y)) (G.R a) := G.gpm (G.c f209) (G.d f838) (G.d h) (G.d f10676) (G.c f15023)
        have f15026 : G.Pos (G.R (G.R y)) (G.R e) (G.R (G.R b)) := G.gpq f1872 (G.d f15010) f1855 (G.c h) f1853
        have f15028 : G.Pos (G.R (G.R y)) (G.R e) (G.R (G.R v)) := G.gpq f1872 (G.d f15014) f1861 (G.c h) f1853
        have f15077 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f739) (G.d f15002) (G.d f15024) (G.c f971) f209
        have f15081 : G.Pos (G.R a) (G.R (G.R v)) (G.R (G.R y)) := G.gpq f581 (G.d f15002) (G.d f15024) (G.c f1109) f209
        have f15083 : G.Pos (G.R a) (G.R (G.R w)) (G.R (G.R y)) := G.gpq (G.d f767) (G.d f15002) (G.d f15024) (G.c f1330) f209
        have f15085 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f402 (G.d f15002) (G.d f15024) (G.c f1331) f209
        have f15176 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15010) (G.d f1514) (G.c f15077) f1197 (G.d f971)
        have f15178 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15010) (G.d f1716) (G.c f15077) f1428 (G.d f971)
        have f15180 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15010) (G.d f1747) (G.c f15077) f1486 (G.d f971)
        have f15185 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f15010) (G.c f758) (G.d f15026) f1285 (G.d f1034)
        have f15238 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15014) (G.d f1522) (G.c f15081) (G.c f1659) (G.d f1109)
        have f15239 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15014) (G.d f1717) (G.c f15081) f1779 (G.d f1109)
        have f15242 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R (G.R y)) := G.gpn (G.d f15028) f1691 (G.c f15014) (G.d f722) (G.d f1337)
        have f15243 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f15028) f1692 (G.c f15014) (G.d f712) (G.d f1337)
        have f15244 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R w)) := G.gpq (G.d f15018) (G.d f15242) (G.d f15016) (G.c f15238) (G.d f15014)
        have f15245 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R (G.R w)) := G.gpq (G.d f15020) (G.d f15242) (G.d f15016) (G.c f15239) (G.d f15014)
        have f15246 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f15018) (G.d f15243) (G.d f15022) (G.c f15238) (G.d f15014)
        have f15247 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R (G.R f)) := G.gpq (G.d f15020) (G.d f15243) (G.d f15022) (G.c f15239) (G.d f15014)
        have f15253 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15016) (G.d f1748) (G.c f15083) f1810 (G.d f1330)
        have f15258 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.c f15085) f1661 (G.c f15018) (G.c f1678) (G.d f1331)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f15018, (G.d f1782), (G.d f1781), (G.c f1428), f15020, (G.c f1810), (G.c f1486), f15022, (G.c f1285), f15016, f15010, (G.d f1786), (G.d f1785), (G.c f1755), f15258, (G.c f1809), (G.c f1800), (G.c f15246), (G.c f1559), (G.c f15244), (G.d f15176), (G.c f1845), (G.c f1844), (G.c f15247), (G.c f1560), (G.c f15245), (G.d f15178), (G.c f1561), (G.d f15253), (G.d f15180), (G.d f15185)⟩
    have f10688 : G.Pos (G.R a) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm g10687
    have g10690 : G.Pos a (G.R f) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disaf) (Dis.n02 disay) (Dis.n12 disfy) with h | h
      · exact h
      · exfalso
        have f14424 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f173) h (G.d f226) (G.d f10662) (G.c f918)
        have f14429 : G.Pos a y (G.R f) := G.gpq (G.d f1853) (G.d f226) h h10660 f14424
        have f14431 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10662) f1035 (G.d f908) h (G.c f918)
        have f14437 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f10662) f1342 (G.d f1193) h (G.c f918)
        have f14439 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10662) f1346 (G.d f1328) h (G.c f918)
        have f14441 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10662) f1476 (G.d f1456) h (G.c f918)
        have f14443 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10662) f1477 (G.d f1500) h (G.c f918)
        have f14444 : G.Pos a (G.R f) (G.R y) := G.gpm (G.d ta.t0) h f14429 (G.d f822) (G.d f1853)
        have f14445 : G.Pos (G.R f) (G.R (G.R y)) (G.R a) := G.gpm (G.c f226) (G.d f841) (G.d h) (G.d f10677) (G.c f14444)
        have f14447 : G.Pos (G.R (G.R y)) (G.R f) (G.R (G.R b)) := G.gpq f1875 (G.d f14431) f1855 (G.c h) f1853
        have f14497 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f886) (G.d f14424) (G.d f14445) (G.c f971) f226
        have f14503 : G.Pos (G.R a) (G.R (G.R w)) (G.R (G.R y)) := G.gpq (G.d f809) (G.d f14424) (G.d f14445) (G.c f1330) f226
        have f14505 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f415 (G.d f14424) (G.d f14445) (G.c f1331) f226
        have f14507 : G.Pos (G.R a) (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f466) (G.d f14424) (G.d f14445) (G.c f1465) f226
        have f14594 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14431) (G.d f1514) (G.c f14497) f1197 (G.d f971)
        have f14596 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14431) (G.d f1716) (G.c f14497) f1428 (G.d f971)
        have f14598 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14431) (G.d f1747) (G.c f14497) f1486 (G.d f971)
        have f14602 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp (G.c f14431) (G.c f797) (G.d f14447) f1285 (G.d f1035)
        have f14670 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14437) (G.d f1525) (G.c f14503) (G.c f1660) (G.d f1330)
        have f14671 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14437) (G.d f1718) (G.c f14503) (G.c f1781) (G.d f1330)
        have f14672 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14437) (G.d f1748) (G.c f14503) f1810 (G.d f1330)
        have f14678 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.c f14505) f1661 (G.c f14439) (G.c f1678) (G.d f1331)
        have f14679 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f14505) f1662 (G.c f14439) (G.c f1735) (G.d f1331)
        have f14684 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f14507) f1782 (G.c f14441) (G.c f1831) (G.d f1465)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f14439, (G.d f1782), (G.d f1781), (G.c f1428), f14441, (G.c f1810), (G.c f1486), f14443, (G.c f1285), f14437, f14431, (G.d f1786), (G.d f1785), (G.c f1755), f14678, (G.c f1809), (G.c f1800), f14679, (G.c f1559), (G.d f14670), (G.d f14594), (G.c f1845), (G.c f1844), f14684, (G.c f1560), (G.d f14671), (G.d f14596), (G.c f1561), (G.d f14672), (G.d f14598), (G.d f14602)⟩
    have f10691 : G.Pos (G.R a) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm g10690
    have g10693 : G.Pos b u y := by
      rcases G.gp mb mu my (Dis.n00 disbu) (Dis.n00 disby) (Dis.n00 disuy) with h | h
      · exact h
      · exfalso
        have f13974 : G.Pos (G.R b) (G.R y) (G.R u) := G.rotP rfl rfl rfl h
        have f13975 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h (G.d f68) (G.d g10663) (G.c cu.c1)
        have f13976 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1115) h f1235 (G.d g10663) (G.c cu.c1)
        have f13978 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f920) h cu.c3 (G.d g10663) (G.c cu.c1)
        have f13986 : G.Pos b y (G.R (G.R w)) := G.gpn f93 h (G.c ruw.u2) (G.d g10663) (G.c cu.c1)
        have f13991 : G.Pos b y (G.R (G.R e)) := G.gpn f95 h (G.c rue.u2) (G.d g10663) (G.c cu.c1)
        have f13994 : G.Pos b y (G.R (G.R f)) := G.gpn f90 h (G.c ruf.u2) (G.d g10663) (G.c cu.c1)
        have f13997 : G.Pos u y (G.R (G.R a)) := G.gpm (G.d f1235) (G.d f10665) (G.d h) (G.c f972) (G.d cu.c1)
        have f13999 : G.Pos u y (G.R (G.R b)) := G.gpm (G.d cu.c3) (G.d f10665) (G.d h) (G.c f933) (G.d cu.c1)
        have f14005 : G.Pos u y (G.R (G.R w)) := G.gpm ruw.u2 (G.d f10665) (G.d h) f1451 (G.d cu.c1)
        have f14009 : G.Pos u y (G.R (G.R e)) := G.gpm rue.u2 (G.d f10665) (G.d h) f1140 (G.d cu.c1)
        have f14013 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl f13974
        have f14059 : G.Pos y (G.R (G.R e)) a := G.gpq (G.d f10688) (G.c g10663) (G.c h10660) (G.c f13991) (G.c f13975)
        have f14060 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f10691) (G.c g10663) (G.c h10660) (G.c f13994) (G.c f13975)
        have f14063 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g10663) ta.t0 (G.c f13976) tb.t0
        have f14079 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1816 (G.d f13978) (G.d f13999) f1443 (G.c cu.c3)
        have f14080 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f1820 (G.d f13978) (G.d f13999) f1488 (G.c cu.c3)
        have f14124 : G.Pos (G.R (G.R w)) (G.R (G.R e)) y := G.gpq f1819 (G.d f13986) (G.d f14005) (G.d f1762) (G.d ruw.u2)
        have f14125 : G.Pos (G.R (G.R w)) (G.R (G.R f)) y := G.gpq f1821 (G.d f13986) (G.d f14005) (G.d f1803) (G.d ruw.u2)
        have f14126 : G.Pos y (G.R (G.R w)) a := G.gpq tw.t2 (G.c g10663) ta.t0 (G.c f13986) tb.t0
        have f14144 : G.Pos (G.R (G.R e)) (G.R (G.R d)) y := G.gpq (G.c f1661) (G.d f13991) (G.c f14059) f1679 (G.c f95)
        have f14145 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm (G.c f1832) (G.c f14059) (G.d f13991) f1782 (G.c f95)
        have f14163 : G.Pos (G.R (G.R f)) (G.R (G.R d)) y := G.gpq (G.c f1662) (G.d f13994) (G.c f14060) f1736 (G.c f90)
        have f14180 : G.Pos (G.R (G.R a)) (G.R (G.R y)) u := G.gpp f10662 (G.d f13997) (G.d f1852) (G.d f972) (G.c f14063)
        have f14190 : G.Pos u (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f14180) f13999 (G.d f1241) (G.d f1859) f13997
        have f14193 : G.Pos u (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f14180) f14005 (G.d f1244) (G.d f1859) f13997
        have f14194 : G.Pos u (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f14180) f14009 (G.d f1458) (G.d f1859) f13997
        have f14201 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14190) f14079 (G.d f1855) f1816 (G.d f13999)
        have f14202 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14190) f14080 (G.d f1855) f1820 (G.d f13999)
        have f14227 : G.Pos (G.R (G.R w)) (G.R (G.R d)) y := G.gpq (G.c f1660) (G.d f14005) (G.c f14126) (G.c f1641) (G.c f1451)
        have f14231 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14193) f14124 (G.d f1864) f1819 (G.d f14005)
        have f14232 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14193) f14125 (G.d f1864) f1821 (G.d f14005)
        have f14243 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1870) (G.d f1818) (G.c f14194) f14145 (G.d f14009)
        have f14248 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f908) f14013 f1283 (G.d f10671) f924
        have f14254 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp f14248 f1445 f14013 f1285 f1283
        have f14256 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f14248 f1545 f14013 f1197 f1283
        have f14387 : G.Pos a y (G.R (G.R d)) := G.gpp h10660 (G.d f1661) (G.d f14059) f1331 f1465
        have f14388 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10662) (G.d f14059) (G.d f1456) (G.d f1853) (G.d f14063)
        have f14390 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm f14388 (G.d f14126) (G.d f1781) (G.d f1853) (G.d f14059)
        have f14391 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm f14388 (G.d f14060) (G.d f1782) (G.d f1853) (G.d f14059)
        have f14392 : G.Pos (G.R (G.R e)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14388) f14144 (G.d f1870) (G.c f1661) (G.c f14059)
        have f14393 : G.Pos (G.R (G.R f)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14391) f14163 (G.d f1873) (G.c f1662) (G.c f14060)
        have f14396 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10662) f14387 (G.d f1328) (G.d f1853) (G.d f14063)
        have f14398 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14390) f14227 (G.d f1864) (G.c f1660) (G.c f14126)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f14396, (G.d f1782), (G.d f1781), (G.c f1428), f14388, (G.c f1810), (G.c f1486), f14391, (G.c f1285), f14390, (G.d f14248), (G.d f1786), (G.d f1785), (G.c f1755), (G.d f14392), (G.c f1809), (G.c f1800), (G.d f14393), (G.c f1559), (G.d f14398), (G.d f14256), (G.c f1845), (G.c f1844), f14243, (G.c f1560), (G.d f14231), (G.d f14201), (G.c f1561), (G.d f14232), (G.d f14202), (G.d f14254)⟩
    have f10695 : G.Pos b (G.R (G.R d)) y := G.gpq (G.c f1612) (G.d g10663) g10693 (G.d f1658) (G.c cu.c1)
    have f10696 : G.Pos u y v := G.gpq (G.d f10665) ruv.u0 (G.d luv.u0) (G.c g10693) (G.d cu.c1)
    have f10697 : G.Pos u y w := G.gpq (G.d f10665) ruw.u0 (G.d luw.u0) (G.c g10693) (G.d cu.c1)
    have f10698 : G.Pos u (G.R (G.R d)) y := G.gpp (G.c ldu.u2) (G.c g10693) (G.d f1612) (G.d f10665) (G.d cu.c1)
    have f10708 : G.Pos (G.R (G.R d)) y v := G.gpp (G.c f10695) (G.d ldv.v2) (G.c f10685) f1789 (G.c f236)
    have f10709 : G.Pos (G.R (G.R d)) y w := G.gpp (G.c f10695) (G.d ldw.v2) (G.c f10685) f1812 (G.c f236)
    have g10729 : G.Pos b v y := by
      rcases G.gp mb mv my (Dis.n00 disbv) (Dis.n00 disby) (Dis.n00 disvy) with h | h
      · exact h
      · exfalso
        have f13522 : G.Pos (G.R b) (G.R y) (G.R v) := G.rotP rfl rfl rfl h
        have f13523 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h (G.d f69) (G.d g10663) (G.c cv.c1)
        have f13524 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1115) h f1236 (G.d g10663) (G.c cv.c1)
        have f13526 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f920) h cv.c3 (G.d g10663) (G.c cv.c1)
        have f13533 : G.Pos b y (G.R (G.R w)) := G.gpn f93 h (G.c rvw.u2) (G.d g10663) (G.c cv.c1)
        have f13540 : G.Pos b y (G.R (G.R f)) := G.gpn f90 h (G.c rvf.u2) (G.d g10663) (G.c cv.c1)
        have f13543 : G.Pos v y (G.R (G.R a)) := G.gpm (G.d f1236) (G.d f10666) (G.d h) (G.c f1100) (G.d cv.c1)
        have f13545 : G.Pos v y (G.R (G.R b)) := G.gpm (G.d cv.c3) (G.d f10666) (G.d h) (G.c f935) (G.d cv.c1)
        have f13551 : G.Pos v y (G.R (G.R w)) := G.gpm rvw.u2 (G.d f10666) (G.d h) f1498 (G.d cv.c1)
        have f13559 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl f13522
        have f13597 : G.Pos (G.R a) u y := G.gpq (G.d cu.c2) (G.d f13523) (G.d h10660) f68 (G.d hab.t1)
        have f13605 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f10691) (G.c g10663) (G.c h10660) (G.c f13540) (G.c f13523)
        have f13608 : G.Pos y (G.R (G.R f)) (G.R (G.R d)) := G.gpq (G.d f10691) (G.d f10695) (G.d f10685) (G.c f13540) (G.c f13523)
        have f13610 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g10663) ta.t0 (G.c f13524) tb.t0
        have f13612 : G.Pos y (G.R (G.R a)) (G.R (G.R d)) := G.gpq ta.t2 (G.d f10695) td.t2 (G.c f13524) tb.t0
        have f13626 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f1847 (G.d f13526) (G.d f13545) f1488 (G.c cv.c3)
        have f13628 : G.Pos y (G.R (G.R b)) u := G.gpq tb.t2 (G.d g10693) tu.t0 (G.c f13526) tb.t0
        have f13665 : G.Pos (G.R (G.R w)) (G.R (G.R f)) y := G.gpq f1848 (G.d f13533) (G.d f13551) (G.d f1803) (G.d rvw.u2)
        have f13666 : G.Pos y (G.R (G.R w)) a := G.gpq tw.t2 (G.c g10663) ta.t0 (G.c f13533) tb.t0
        have f13668 : G.Pos y (G.R (G.R w)) (G.R (G.R d)) := G.gpq tw.t2 (G.d f10695) td.t2 (G.c f13533) tb.t0
        have f13703 : G.Pos (G.R (G.R f)) (G.R (G.R e)) y := G.gpq (G.c f1782) (G.d f13540) (G.c f13605) f1832 (G.c f90)
        have f13726 : G.Pos (G.R (G.R a)) (G.R (G.R y)) v := G.gpp f10662 (G.d f13543) (G.d f1852) (G.d f1100) (G.c f13610)
        have f13735 : G.Pos v (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f13726) f13545 (G.d f1257) (G.d f1862) f13543
        have f13738 : G.Pos v (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f13726) f13551 (G.d f1260) (G.d f1862) f13543
        have f13746 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f13735) f13626 (G.d f1855) f1847 (G.d f13545)
        have f13772 : G.Pos (G.R (G.R w)) (G.R (G.R e)) y := G.gpq (G.c f1781) (G.d f13551) (G.c f13666) (G.c f1826) (G.c f1498)
        have f13775 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f13738) f13665 (G.d f1864) f1848 (G.d f13551)
        have f13788 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f908) f13559 f1284 (G.d f10671) f926
        have f13794 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp f13788 f1489 f13559 f1285 f1284
        have f13796 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f13788 f1554 f13559 f1197 f1284
        have f13798 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f13788 f1555 f13559 f1428 f1284
        have f13931 : G.Pos u y (G.R (G.R e)) := G.gpp (G.c f13597) (G.c f1816) (G.d f13628) f1067 f977
        have f13932 : G.Pos y (G.R (G.R e)) a := G.gpq (G.d f10688) (G.c f10665) (G.c h10660) (G.c f13931) (G.d f13597)
        have f13933 : G.Pos y (G.R (G.R e)) (G.R (G.R d)) := G.gpq (G.d f10688) (G.d f10698) (G.d f10685) (G.c f13931) (G.d f13597)
        have f13934 : G.Pos a y (G.R (G.R d)) := G.gpp h10660 (G.d f1662) (G.d f13605) f1331 f1466
        have f13935 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10662) (G.d f13605) (G.d f1500) (G.d f1853) (G.d f13610)
        have f13936 : G.Pos a (G.R (G.R w)) (G.R (G.R y)) := G.gpm f13935 (G.d f13666) (G.c f1810) (G.d f1853) (G.d f13605)
        have f13938 : G.Pos (G.R (G.R f)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f13935) (G.c f13608) (G.d f1873) (G.c f1662) (G.c f13605)
        have f13939 : G.Pos (G.R (G.R f)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f13935) f13703 (G.d f1873) (G.c f1782) (G.c f13605)
        have f13941 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f13938) (G.d f13668) (G.c f1809) (G.d f1867) (G.d f13608)
        have f13944 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10662) f13934 (G.d f1328) (G.d f1853) (G.d f13610)
        have f13945 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10662) (G.d f13932) (G.d f1456) (G.d f1853) (G.d f13610)
        have f13950 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10681) (G.d f13933) (G.d f1648) (G.d f1867) (G.d f13612)
        have f13951 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f13936) f13772 (G.d f1864) (G.c f1781) (G.c f13666)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f13944, (G.d f1782), (G.d f1781), (G.c f1428), f13945, (G.c f1810), (G.c f1486), f13935, (G.c f1285), f13936, (G.d f13788), (G.d f1786), (G.d f1785), (G.c f1755), f13950, (G.c f1809), (G.c f1800), (G.d f13938), (G.c f1559), f13941, (G.d f13796), (G.c f1845), (G.c f1844), (G.d f13939), (G.c f1560), (G.d f13951), (G.d f13798), (G.c f1561), (G.d f13775), (G.d f13746), (G.d f13794)⟩
    have f10731 : G.Pos b (G.R (G.R e)) y := G.gpq (G.c f1823) (G.d g10663) g10729 f95 (G.c cv.c1)
    have f10732 : G.Pos v y w := G.gpq (G.d f10666) rvw.u0 (G.d lvw.u0) (G.c g10729) (G.d cv.c1)
    have f10733 : G.Pos v (G.R (G.R e)) y := G.gpp (G.c lev.u2) (G.c g10729) (G.d f1823) (G.d f10666) (G.d cv.c1)
    have g10756 : G.Pos b w y := by
      rcases G.gp mb mw my (Dis.n00 disbw) (Dis.n00 disby) (Dis.n00 diswy) with h | h
      · exact h
      · exfalso
        have f13067 : G.Pos (G.R b) (G.R y) (G.R w) := G.rotP rfl rfl rfl h
        have f13068 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h f82 (G.d g10663) (G.c cw.c1)
        have f13069 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1115) h f1237 (G.d g10663) (G.c cw.c1)
        have f13071 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f920) h cw.c3 (G.d g10663) (G.c cw.c1)
        have f13102 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl f13067
        have f13138 : G.Pos (G.R a) u y := G.gpq (G.d cu.c2) (G.d f13068) (G.d h10660) f68 (G.d hab.t1)
        have f13139 : G.Pos (G.R a) v y := G.gpq (G.d cv.c2) (G.d f13068) (G.d h10660) f69 (G.d hab.t1)
        have f13151 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g10663) ta.t0 (G.c f13069) tb.t0
        have f13154 : G.Pos y (G.R (G.R a)) (G.R (G.R d)) := G.gpq ta.t2 (G.d f10695) td.t2 (G.c f13069) tb.t0
        have f13155 : G.Pos y (G.R (G.R a)) (G.R (G.R e)) := G.gpq ta.t2 (G.d f10731) te.t2 (G.c f13069) tb.t0
        have f13167 : G.Pos y (G.R (G.R b)) a := G.gpq tb.t2 (G.c g10663) ta.t0 (G.c f13071) tb.t0
        have f13168 : G.Pos y (G.R (G.R b)) u := G.gpq tb.t2 (G.d g10693) tu.t0 (G.c f13071) tb.t0
        have f13169 : G.Pos y (G.R (G.R b)) v := G.gpq tb.t2 (G.d g10729) tv.t0 (G.c f13071) tb.t0
        have f13318 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f908) f13102 f1285 (G.d f10671) (G.c f1181)
        have f13326 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f13318 f1559 f13102 f1197 f1285
        have f13328 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f13318 f1560 f13102 f1428 f1285
        have f13330 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp f13318 f1561 f13102 f1486 f1285
        have f13334 : G.Pos (G.R (G.R w)) (G.R (G.R y)) a := G.gpm (G.d f1285) (G.d f10680) (G.d f13102) (G.c f1193) (G.d f1181)
        have f13342 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f13102) (G.c f1660) (G.d f1559) f13334 (G.d f1285)
        have f13344 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpq (G.d f13102) (G.c f1781) (G.d f1560) f13334 (G.d f1285)
        have f13346 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpq (G.d f13102) f1810 (G.d f1561) f13334 (G.d f1285)
        have f13462 : G.Pos u y (G.R (G.R e)) := G.gpp (G.c f13138) (G.c f1816) (G.d f13168) f1067 f977
        have f13463 : G.Pos u y (G.R (G.R f)) := G.gpp (G.c f13138) (G.c f1820) (G.d f13168) (G.c f1223) f977
        have f13464 : G.Pos y (G.R (G.R e)) a := G.gpq (G.d f10688) (G.c f10665) (G.c h10660) (G.c f13462) (G.d f13138)
        have f13465 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f10691) (G.c f10665) (G.c h10660) (G.c f13463) (G.d f13138)
        have f13466 : G.Pos y (G.R (G.R e)) (G.R (G.R d)) := G.gpq (G.d f10688) (G.d f10698) (G.d f10685) (G.c f13462) (G.d f13138)
        have f13467 : G.Pos y (G.R (G.R f)) (G.R (G.R d)) := G.gpq (G.d f10691) (G.d f10698) (G.d f10685) (G.c f13463) (G.d f13138)
        have f13468 : G.Pos v y (G.R (G.R f)) := G.gpp (G.c f13139) (G.c f1847) (G.d f13169) f1168 (G.d f1063)
        have f13469 : G.Pos y (G.R (G.R f)) (G.R (G.R e)) := G.gpq (G.d f10691) (G.d f10733) (G.d f10688) (G.c f13468) (G.d f13139)
        have f13470 : G.Pos a y (G.R (G.R d)) := G.gpp (G.d f13151) (G.c f1197) (G.d f13167) (G.d f1328) (G.d f908)
        have f13473 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10662) f13470 (G.d f1328) (G.d f1853) (G.d f13151)
        have f13474 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10662) (G.d f13464) (G.d f1456) (G.d f1853) (G.d f13151)
        have f13475 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10662) (G.d f13465) (G.d f1500) (G.d f1853) (G.d f13151)
        have f13487 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10681) (G.d f13466) (G.d f1648) (G.d f1867) (G.d f13154)
        have f13488 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10681) (G.d f13467) (G.d f1649) (G.d f1867) (G.d f13154)
        have f13490 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10682) (G.d f13469) f1784 (G.d f1870) (G.d f13155)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f13473, (G.d f1782), (G.d f1781), (G.c f1428), f13474, (G.c f1810), (G.c f1486), f13475, (G.c f1285), (G.d f13334), (G.d f13318), (G.d f1786), (G.d f1785), (G.c f1755), f13487, (G.c f1809), (G.c f1800), f13488, (G.c f1559), (G.d f13342), (G.d f13326), (G.c f1845), (G.c f1844), f13490, (G.c f1560), (G.d f13344), (G.d f13328), (G.c f1561), (G.d f13346), (G.d f13330), (G.d f13102)⟩
    have g10774 : G.Pos b (G.R y) w := by
      rcases G.gp mb mw (G.memR my) (Dis.n00 disbw) (Dis.n01 disby) (Dis.n01 diswy) with h | h
      · exfalso
        have f12607 : G.Pos b a (G.R y) := G.gpq (G.c cw.c1) (G.d tb.t0) h (G.d g10663) g10756
        have f12608 : G.Pos b u (G.R y) := G.gpq (G.c ruw.u0) (G.d tb.t0) h g10693 g10756
        have f12609 : G.Pos b v (G.R y) := G.gpq (G.c rvw.u0) (G.d tb.t0) h g10729 g10756
        have f12614 : G.Pos w a (G.R y) := G.gpp (G.d f10667) (G.c h) (G.d cw.c1) (G.d tw.t0) (G.c g10756)
        have f12615 : G.Pos w u (G.R y) := G.gpp (G.d f10697) (G.c h) (G.d ruw.u0) (G.d tw.t0) (G.c g10756)
        have f12616 : G.Pos w v (G.R y) := G.gpp (G.d f10732) (G.c h) (G.d rvw.u0) (G.d tw.t0) (G.c g10756)
        have f12635 : G.Pos a (G.R y) u := G.gpq (G.d ta.t0) cu.c1 f10665 (G.c f12607) g10663
        have f12636 : G.Pos a (G.R y) v := G.gpq (G.d ta.t0) cv.c1 f10666 (G.c f12607) g10663
        have f12646 : G.Pos u (G.R y) v := G.gpq (G.d f12635) ruv.u0 (G.d luv.u0) (G.c f12608) (G.d cu.c1)
        exact G.no7 ma my (G.memR my) mb mw mv mu
          ⟨(G.d ta.t0), g10663, f10667, f10666, f10665, (G.c f12607), (G.c f12614), f12636, f12635, cw.c1, cv.c1, cu.c1, lvw.u0, luw.u0, luv.u0, tb.t0, tw.t0, tv.t0, tu.t0, (G.d g10756), (G.d g10729), (G.d g10693), (G.c f10732), (G.c f10697), (G.c f10696), (G.d h), (G.d f12609), (G.d f12608), (G.d f12616), (G.d f12615), (G.c f12646), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c buvw.u0)⟩
      · exact h
    have f10775 : G.Pos (G.R b) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl g10774
    have f10776 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f10775
    have g10777 : G.Pos b (G.R y) (G.R w) := by
      rcases G.gp mb (G.memR mw) (G.memR my) (Dis.n01 disbw) (Dis.n01 disby) (Dis.n11 diswy) with h | h
      · exfalso
        have f12178 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f12208 : G.Pos (G.R (G.R b)) w y := G.rotP rfl (G.cube w).symm (G.cube y).symm f12178
        have f12222 : G.Pos (G.R (G.R w)) (G.R (G.R y)) a := G.gpn (G.c f1193) (G.c f12178) (G.c f1280) (G.d f10680) (G.d f591)
        have f12224 : G.Pos (G.R (G.R w)) (G.R (G.R y)) u := G.gpp f12222 (G.d f1250) (G.c f12178) (G.c f1451) (G.c f1280)
        have f12228 : G.Pos (G.R (G.R w)) (G.R (G.R y)) w := G.gpp f12222 (G.d f1270) (G.c f12178) f1750 (G.c f1280)
        have f12231 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f12222 (G.c f1530) (G.c f12178) (G.c f1660) (G.c f1280)
        have f12440 : G.Pos w y (G.R (G.R w)) := G.gpn (G.d f1750) (G.c f12208) (G.c f1314) (G.d f10667) (G.c f936)
        have f12507 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1328) (G.d f12222) (G.d f10662) (G.d f1660) (G.d f1193)
        have f12516 : G.Pos (G.R (G.R w)) u y := G.gpq f12224 (G.d f12440) (G.d f1864) (G.d f1640) f12228
        have f12517 : G.Pos (G.R (G.R w)) (G.R (G.R d)) y := G.gpq f12231 f12516 (G.d f1864) (G.c f1641) f12224
        have f12527 : G.Pos (G.R (G.R d)) a y := G.gpm (G.d f1867) f1660 (G.c f12507) (G.c f12517) (G.d f12231)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10663, f10667, f10666, f10665, (G.c f12527), cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10756), (G.d g10729), (G.d g10693), (G.d f10695), (G.c f10732), (G.c f10697), (G.c f10709), (G.c f10696), (G.c f10708), (G.d f10698), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩
      · exact h
    have f10778 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl g10777
    have f10779 : G.Pos b (G.R y) (G.R (G.R a)) := G.gpp g10777 f1237 g10774 f153 f954
    have f10784 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpp g10777 cw.c3 g10774 f953 f954
    have f10785 : G.Pos b (G.R y) (G.R (G.R w)) := G.gpp g10777 (G.c f1291) f10784 (G.d f668) f953
    have f10790 : G.Pos (G.R (G.R b)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f10778
    have f10791 : G.Pos (G.R b) (G.R (G.R y)) a := G.gpp f10778 f161 f10775 f1280 (G.c f757)
    have f10797 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R b)) := G.gpp f10778 f850 f10775 (G.c f1196) (G.c f757)
    have f10802 : G.Pos (G.R (G.R b)) y (G.R a) := G.gpp f10790 f1288 f10776 (G.c f1064) f1314
    have f10806 : G.Pos (G.R (G.R b)) y b := G.gpp f10790 f1291 f10776 (G.c cw.c3) f1314
    have f10808 : G.Pos (G.R (G.R b)) y (G.R b) := G.gpp f10790 f1196 f10776 (G.c f928) f1314
    have g10837 : G.Pos b (G.R y) d := by
      rcases G.gp mb md (G.memR my) (Dis.n00 disbd) (Dis.n01 disby) (Dis.n01 disdy) with h | h
      · exfalso
        have f11930 : G.Pos (G.R b) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f11954 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm f11930
        have f12045 : G.Pos (G.R (G.R d)) a y := G.gpn (G.c f11954) (G.d f1331) (G.c f10685) (G.d f1197) f1514
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10663, f10667, f10666, f10665, (G.c f12045), cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10756), (G.d g10729), (G.d g10693), (G.d f10695), (G.c f10732), (G.c f10697), (G.c f10709), (G.c f10696), (G.c f10708), (G.d f10698), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩
      · exact h
    have f10838 : G.Pos (G.R b) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl g10837
    have f10844 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f10838
    have f10845 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R u)) := G.gpp f10838 f1278 f10791 f243 f1198
    have f10849 : G.Pos (G.R b) (G.R d) y := G.gpq f10838 (G.d f10808) (G.d f1857) f150 f10797
    have f10855 : G.Pos (G.R (G.R b)) y v := G.gpp f10844 (G.c f1063) f10802 f1633 (G.d f1514)
    have f10856 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f10844 (G.d f1716) f10802 f1755 (G.d f1514)
    have f10857 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f10844 (G.d f1747) f10802 f1800 (G.d f1514)
    have f10858 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R y) := G.gpq f10844 (G.d f10784) (G.d tb.t2) f1277 f10806
    have f10859 : G.Pos (G.R b) (G.R (G.R u)) y := G.gpq f10845 (G.d f10808) (G.d f1857) f921 f10797
    have f10864 : G.Pos (G.R (G.R b)) v (G.R y) := G.gpq f10855 (G.d f10784) (G.d tb.t2) (G.c cv.c3) f10806
    have f10865 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R y) := G.gpq f10856 f10864 (G.d tb.t2) f1822 f10855
    have g10903 : G.Pos b (G.R y) (G.R (G.R d)) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR my) (Dis.n02 disbd) (Dis.n01 disby) (Dis.n21 disdy) with h | h
      · exfalso
        have f11589 : G.Pos (G.R b) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl h
        have f11590 : G.Pos b a (G.R y) := G.gpm h (G.c f1115) (G.d f1658) f10779 (G.d f1351)
        have f11593 : G.Pos (G.R (G.R d)) a (G.R y) := G.gpn (G.c f10858) f1658 (G.c h) (G.d f1197) (G.c f1277)
        have f11612 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R w)) := G.gpp (G.c h) (G.c f1559) (G.c f10858) (G.d f1512) (G.c f1277)
        have f11613 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpp (G.c h) (G.c f1755) (G.c f10858) (G.c f1679) (G.c f1277)
        have f11614 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpp (G.c h) (G.c f1800) (G.c f10858) (G.c f1736) (G.c f1277)
        have f11615 : G.Pos (G.R (G.R b)) (G.R d) y := G.rotP rfl rfl (G.cube y).symm f11589
        have f11644 : G.Pos a (G.R y) (G.R (G.R a)) := G.gpp (G.c f11590) (G.d f1328) (G.c f11593) f1115 (G.c f1658)
        have f11657 : G.Pos a (G.R y) (G.R d) := G.gpp (G.c f11590) f1344 (G.c f11593) f1117 (G.c f1658)
        have f11658 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpp (G.c f10784) (G.c ta.t0) (G.c tb.t2) (G.d f11590) (G.c tb.t0)
        have f11661 : G.Pos (G.R y) (G.R (G.R w)) a := G.gpp (G.c f10785) (G.c ta.t0) (G.c tw.t2) (G.d f11590) (G.c tb.t0)
        have f11684 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f11593) (G.c f1428) (G.d f11658) (G.d f1661) (G.c f1197)
        have f11685 : G.Pos a (G.R y) (G.R (G.R f)) := G.gpp (G.c f11593) (G.c f1486) (G.d f11658) (G.d f1662) (G.c f1197)
        have f11726 : G.Pos (G.R (G.R w)) (G.R (G.R e)) (G.R y) := G.gpq (G.c f1785) (G.d f10785) (G.d f11612) (G.d f1762) (G.c f1512)
        have f11727 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R y) := G.gpq f1809 (G.d f10785) (G.d f11612) (G.d f1803) (G.c f1512)
        have f11728 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpn f1786 (G.c f10865) (G.c f1844) (G.d f11613) (G.d f1755)
        have f11729 : G.Pos (G.R (G.R b)) y a := G.gpn f1282 f10802 (G.d f971) f11615 (G.c f433)
        have f11732 : G.Pos (G.R d) y a := G.gpp (G.c f11615) (G.c f1198) (G.c f10849) (G.d f1282) (G.c f150)
        have f11842 : G.Pos a (G.R (G.R a)) y := G.gpm (G.d f11732) f11644 (G.c f916) (G.d ta.t0) f11657
        have f11843 : G.Pos a (G.R (G.R d)) y := G.gpm f11842 (G.c f11593) (G.d f1328) (G.d ta.t0) f11644
        have f11844 : G.Pos a (G.R (G.R e)) y := G.gpm f11842 f11684 (G.d f1456) (G.d ta.t0) f11644
        have f11845 : G.Pos a (G.R (G.R f)) y := G.gpm f11842 f11685 (G.d f1500) (G.d ta.t0) f11644
        have f11859 : G.Pos a (G.R (G.R w)) y := G.gpm (G.d f11732) (G.d f11661) f1340 (G.d ta.t0) f11657
        have f11886 : G.Pos (G.R (G.R w)) y (G.R (G.R d)) := G.gpp (G.c f11859) (G.d f11612) (G.d tw.t2) (G.c f1660) (G.c f11661)
        have f11887 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp (G.c f11859) f11726 (G.d tw.t2) (G.c f1781) (G.c f11661)
        have f11888 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f11859) f11727 (G.d tw.t2) f1810 (G.c f11661)
        have f11904 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.c f11844) (G.d f11613) (G.d te.t2) (G.c f1661) (G.d f11684)
        have f11905 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) f1782 (G.c f11844) f11728 (G.d f11684)
        have f11908 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp (G.c f11845) (G.d f11614) (G.d tf.t2) (G.c f1662) (G.d f11685)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
          ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), f11843, (G.d f1782), (G.d f1781), (G.c f1428), f11844, (G.c f1810), (G.c f1486), f11845, (G.c f1285), f11859, (G.d f11729), (G.d f1786), (G.d f1785), (G.c f1755), (G.d f11904), (G.c f1809), (G.c f1800), (G.d f11908), (G.c f1559), (G.d f11886), (G.d f10844), (G.c f1845), (G.c f1844), f11905, (G.c f1560), (G.d f11887), (G.d f10856), (G.c f1561), (G.d f11888), (G.d f10857), (G.d f10776)⟩
      · exact h
    have f10905 : G.Pos b (G.R y) u := G.gpp f10779 (G.c f1612) g10903 f1235 (G.d f1351)
    have f10907 : G.Pos b (G.R y) (G.R (G.R e)) := G.gpp f10779 (G.d f1679) g10903 (G.d f1459) (G.d f1351)
    have g10918 : G.Pos u (G.R y) (G.R u) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exfalso
        have f11422 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f11443 : G.Pos (G.R (G.R u)) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm f11422
        have f11452 : G.Pos (G.R (G.R u)) (G.R (G.R y)) a := G.gpn (G.c f1060) (G.c f11422) (G.d f994) (G.d f10678) (G.d f858)
        have f11521 : G.Pos (G.R (G.R u)) a y := G.gpp (G.d f975) (G.c f10859) (G.c f1278) f11443 (G.d f1092)
        have f11553 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1328) (G.d f11452) (G.d f10662) (G.c f1502) (G.d f1060)
        have f11558 : G.Pos a y (G.R (G.R d)) := G.gpn f11553 (G.c f11521) (G.c f1502) (G.d f1853) (G.d f11452)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10663, f10667, f10666, f10665, f11558, cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10756), (G.d g10729), (G.d g10693), (G.d f10695), (G.c f10732), (G.c f10697), (G.c f10709), (G.c f10696), (G.c f10708), (G.d f10698), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩
      · exact h
    have f10919 : G.Pos (G.R u) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl g10918
    have f10927 : G.Pos u (G.R y) (G.R (G.R u)) := G.gpq (G.d f10905) (G.d f610) f1636 g10918 (G.d f124)
    have f10929 : G.Pos u (G.R y) (G.R (G.R w)) := G.gpq (G.d f10905) f1185 ruw.u2 g10918 (G.d f124)
    have f10930 : G.Pos u (G.R y) (G.R (G.R e)) := G.gpq (G.d f10905) f1068 rue.u2 g10918 (G.d f124)
    have f10938 : G.Pos (G.R (G.R u)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f10919
    have f10968 : G.Pos u (G.R (G.R w)) y := G.gpm (G.d f10938) f10929 (G.d f1587) (G.d tu.t0) f10927
    have f10969 : G.Pos u (G.R (G.R e)) y := G.gpm (G.d f10938) f10930 (G.d f1588) (G.d tu.t0) f10927
    have f10988 : G.Pos (G.R (G.R w)) (G.R (G.R e)) (G.R y) := G.gpq f1819 (G.d f10785) (G.d f10929) (G.d f1762) (G.d ruw.u2)
    have f10989 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R y) := G.gpq f1821 (G.d f10785) (G.d f10929) (G.d f1803) (G.d ruw.u2)
    have f10992 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp (G.c f10968) f10988 (G.d tw.t2) f1819 (G.d f10929)
    have f10993 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f10968) f10989 (G.d tw.t2) f1821 (G.d f10929)
    have f10994 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpm (G.c f1832) (G.d f10930) (G.d f10907) (G.d f1818) (G.d rue.u2)
    have f10995 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) (G.d f1818) (G.c f10969) f10994 (G.d f10930)
    have g11077 : G.Pos u (G.R y) d := by
      rcases G.gp mu md (G.memR my) (Dis.n00 disud) (Dis.n01 disuy) (Dis.n01 disdy) with h | h
      · exfalso
        have f11318 : G.Pos (G.R u) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f11330 : G.Pos (G.R (G.R u)) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm f11318
        have f11370 : G.Pos (G.R (G.R d)) a y := G.gpn (G.c f11330) (G.d f1331) (G.c f10685) (G.d f1502) f1515
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10663, f10667, f10666, f10665, (G.c f11370), cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10756), (G.d g10729), (G.d g10693), (G.d f10695), (G.c f10732), (G.c f10697), (G.c f10709), (G.c f10696), (G.c f10708), (G.d f10698), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩
      · exact h
    have f11078 : G.Pos (G.R u) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl g11077
    have f11084 : G.Pos (G.R (G.R u)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f11078
    have f11096 : G.Pos (G.R (G.R d)) (G.R (G.R w)) y := G.gpm (G.d f11084) f1525 (G.d f1604) (G.c f10685) f1515
    have f11097 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpm (G.d f11084) (G.c f1678) (G.d f1607) (G.c f10685) f1515
    have f11098 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f11084) (G.c f1735) (G.d f1608) (G.c f10685) f1515
    have g11239 : G.Pos a (G.R (G.R b)) y := by
      rcases G.gp ma (G.memR (G.memR mb)) my (Dis.n02 disab) (Dis.n00 disay) (Dis.n20 disby) with h | h
      · exact h
      · exfalso
        have f11281 : G.Pos a y (G.R (G.R d)) := G.gpp h10660 (G.c f1197) h f1331 f971
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10663, f10667, f10666, f10665, f11281, cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10756), (G.d g10729), (G.d g10693), (G.d f10695), (G.c f10732), (G.c f10697), (G.c f10709), (G.c f10696), (G.c f10708), (G.d f10698), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩
    have g11242 : G.Pos a (G.R (G.R u)) y := by
      rcases G.gp ma (G.memR (G.memR mu)) my (Dis.n02 disau) (Dis.n00 disay) (Dis.n20 disuy) with h | h
      · exact h
      · exfalso
        have f11267 : G.Pos a y (G.R (G.R d)) := G.gpp h10660 (G.c f1502) h f1331 f992
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10663, f10667, f10666, f10665, f11267, cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10756), (G.d g10729), (G.d g10693), (G.d f10695), (G.c f10732), (G.c f10697), (G.c f10709), (G.c f10696), (G.c f10708), (G.d f10698), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩
    have f11245 : G.Pos a (G.R (G.R w)) y := G.gpm g11242 f1330 (G.d f1571) h10660 f992
    have f11246 : G.Pos a (G.R (G.R e)) y := G.gpm g11242 f1465 (G.d f1572) h10660 f992
    have f11247 : G.Pos a (G.R (G.R f)) y := G.gpm g11242 f1466 (G.d f1573) h10660 f992
    rcases G.gp ma (G.memR (G.memR md)) my (Dis.n02 disad) (Dis.n00 disay) (Dis.n20 disdy) with h | h
    · exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
        ⟨(G.d f1661), (G.d f1662), (G.d f1660), (G.c f1197), h, (G.d f1782), (G.d f1781), (G.c f1428), f11246, (G.c f1810), (G.c f1486), f11247, (G.c f1285), f11245, g11239, (G.d f1786), (G.d f1785), (G.c f1755), f11097, (G.c f1809), (G.c f1800), f11098, (G.c f1559), f11096, (G.d f10844), (G.c f1845), (G.c f1844), f10995, (G.c f1560), (G.d f10992), (G.d f10856), (G.c f1561), (G.d f10993), (G.d f10857), (G.d f10776)⟩
    · exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
        ⟨g10663, f10667, f10666, f10665, h, cw.c1, cv.c1, cu.c1, (G.c f1658), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10756), (G.d g10729), (G.d g10693), (G.d f10695), (G.c f10732), (G.c f10697), (G.c f10709), (G.c f10696), (G.c f10708), (G.d f10698), (G.c rvw.u0), (G.c ruw.u0), (G.c f1812), (G.c ruv.u0), (G.c f1789), (G.c f1612), (G.c buvw.u0), (G.c f1799), (G.c f1749), (G.c f1722)⟩

end ErdosSzekeres.CapOrbit
