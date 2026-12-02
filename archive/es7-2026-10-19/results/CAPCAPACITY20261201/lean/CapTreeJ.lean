import CapTreeBase

/-!
# Case trees (generated)

The tree was found by a search program; every step below is an explicit term checked by the kernel.
-/

set_option maxRecDepth 4000

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Two hull orbits, three orbits in each cap in hull order DCDDCC, and an orbit containing all eight force a convex heptagon. Case tree with 41 leaves. -/
theorem par33_DCDDCC (G : HullGeo Pt) {a b u v w d e f y : Pt}
    (ma : G.mem a) (mb : G.mem b) (mu : G.mem u) (mv : G.mem v) (mw : G.mem w) (md : G.mem d) (me : G.mem e) (mf : G.mem f) (my : G.mem y)
    (disab : Dis G.toGeo a b) (disau : Dis G.toGeo a u) (disad : Dis G.toGeo a d) (disae : Dis G.toGeo a e) (disaf : Dis G.toGeo a f) (disay : Dis G.toGeo a y) (disbu : Dis G.toGeo b u) (disbv : Dis G.toGeo b v) (disbw : Dis G.toGeo b w) (disbd : Dis G.toGeo b d) (disbe : Dis G.toGeo b e) (disby : Dis G.toGeo b y) (disuv : Dis G.toGeo u v) (disud : Dis G.toGeo u d) (disuy : Dis G.toGeo u y) (disvw : Dis G.toGeo v w) (disvy : Dis G.toGeo v y) (diswy : Dis G.toGeo w y) (disdy : Dis G.toGeo d y) (disey : Dis G.toGeo e y) (disfy : Dis G.toGeo f y)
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
    (bduf : Sup G.toGeo f d u)
    (bduv : Sup G.toGeo v d u)
    (bduw : Sup G.toGeo w d u)
    (lde : Sup G.toGeo a e d)
    (rde : Sup G.toGeo b d e)
    (qde : Hx G.toGeo e d)
    (bdef : Sup G.toGeo f d e)
    (bdev : Sup G.toGeo v d e)
    (bdew : Sup G.toGeo w d e)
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
    (lue : Sup G.toGeo a e u)
    (rue : Sup G.toGeo u b e)
    (que : Hx G.toGeo u e)
    (buef : Sup G.toGeo u f e)
    (buev : Sup G.toGeo u v e)
    (buew : Sup G.toGeo u w e)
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
    (lef : Sup G.toGeo a f e)
    (ref : Sup G.toGeo b e f)
    (qef : Hx G.toGeo f e)
    (befv : Sup G.toGeo v e f)
    (befw : Sup G.toGeo w e f)
    (lev : Sup G.toGeo a v e)
    (rev : Sup G.toGeo b e v)
    (qev : Hx G.toGeo v e)
    (bevw : Sup G.toGeo w e v)
    (lew : Sup G.toGeo a w e)
    (rew : Sup G.toGeo b e w)
    (qew : Hx G.toGeo w e)
    (lfv : Sup G.toGeo a v f)
    (rfv : Sup G.toGeo b f v)
    (qfv : Hx G.toGeo v f)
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
  have f5 : G.Pos a e G.O := G.gpq lev.u0 (G.c na) f2 ce.d3 cv.c2
  have f7 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f8 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f9 : G.Pos (G.R a) G.O f := G.gpp (G.d na) (G.c cf.d1) (G.d hab.o2) (G.d cf.d3) (G.d hab.t1)
  have f10 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c lue.v0) f8 (G.d cu.c2) (G.d ce.d3)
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
  have f39 : G.Pos d (G.R d) u := G.gpq qdu.t2 (G.d qdu.o1) (G.c qdu.t1) (G.c nd) (G.c qdu.o2)
  have f42 : G.Pos e (G.R a) (G.R e) := G.gpp lue.v1 (G.c ne) (G.d f8) que.t2 (G.c que.o2)
  have f43 : G.Pos e (G.R e) b := G.gpq qev.t2 (G.c f16) (G.c rev.u1) (G.c ne) (G.c qev.o2)
  have f45 : G.Pos e (G.R e) f := G.gpp (G.c ne) (G.c ref.u0) f43 (G.d qef.o1) (G.c f16)
  have f47 : G.Pos e (G.R e) v := G.gpq qev.t2 (G.d qev.o1) (G.c qev.t1) (G.c ne) (G.c qev.o2)
  have f51 : G.Pos f (G.R a) (G.R f) := G.gpp luf.v1 (G.c nf) (G.d f9) quf.t2 (G.c quf.o2)
  have f52 : G.Pos f (G.R f) b := G.gpq qfv.t2 (G.c f17) (G.c rfv.u1) (G.c nf) (G.c qfv.o2)
  have f55 : G.Pos f (G.R f) v := G.gpq qfv.t2 (G.d qfv.o1) (G.c qfv.t1) (G.c nf) (G.c qfv.o2)
  have f58 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f59 : G.Pos a b d := G.gpp cu.c1 f4 (G.c hab.o1) ldu.u0 f1
  have f60 : G.Pos a b e := G.gpp cv.c1 f5 (G.c hab.o1) lev.u0 f2
  have f62 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f63 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f58) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f64 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f58) (G.c cd.d1) (G.c hab.t2) f7 (G.d hab.o2)
  have f65 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f58) (G.c ce.d1) (G.c hab.t2) f8 (G.d hab.o2)
  have f67 : G.Pos (G.R a) u b := G.gpq f10 (G.c ce.d1) (G.d hab.o2) (G.c lue.v0) f8
  have f68 : G.Pos G.O d (G.R b) := G.gpq (G.d f15) f58 nb (G.c f7) hab.o2
  have f71 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f72 : G.Pos a u (G.R b) := G.gpq cu.c1 (G.d f63) (G.d f14) cu.c2 hab.t1
  have f73 : G.Pos a v (G.R b) := G.gpq cv.c1 (G.d f63) (G.d f14) cv.c2 hab.t1
  have f75 : G.Pos a d (G.R b) := G.gpq f59 (G.d f63) (G.d f14) cd.d3 hab.t1
  have f76 : G.Pos a e (G.R b) := G.gpq f60 (G.d f63) (G.d f14) ce.d3 hab.t1
  have f78 : G.Pos (G.R a) (G.R b) u := G.gpp f63 f67 (G.c hab.t2) (G.d cu.c2) (G.d hab.t1)
  have f79 : G.Pos b (G.R a) v := G.gpp cd.d1 (G.c cv.c1) (G.c hab.t1) rdv.u0 (G.c f59)
  have f80 : G.Pos b (G.R a) w := G.gpp cd.d1 (G.c cw.c1) (G.c hab.t1) rdw.u0 (G.c f59)
  have f81 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f82 : G.Pos (G.R a) (G.R b) v := G.gpp f63 (G.c f79) (G.c hab.t2) (G.d cv.c2) (G.d hab.t1)
  have f83 : G.Pos (G.R a) (G.R b) w := G.gpp f63 (G.c f80) (G.c hab.t2) (G.d cw.c2) (G.d hab.t1)
  have f84 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f71 (G.d hab.o2) (G.c hab.t2) (G.c f0) (G.c f58)
  have f85 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f62) (G.d hab.t2) (G.c f71) (G.d nb) (G.d f58)
  have f86 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f87 : G.Pos b (G.R v) a := G.gpq rdv.u1 (G.c cu.c1) (G.c f59) (G.c ruv.u1) rdu.u0
  have f88 : G.Pos b (G.R (G.R v)) a := G.gpq rdv.u2 (G.c cu.c1) (G.c f59) (G.c ruv.u2) rdu.u0
  have f89 : G.Pos b (G.R w) a := G.gpq rdw.u1 (G.c cu.c1) (G.c f59) (G.c ruw.u1) rdu.u0
  have f90 : G.Pos b (G.R (G.R w)) a := G.gpq rdw.u2 (G.c cu.c1) (G.c f59) (G.c ruw.u2) rdu.u0
  have f91 : G.Pos b (G.R e) a := G.gpq rde.u1 (G.c cu.c1) (G.c f59) (G.c rue.u1) rdu.u0
  have f92 : G.Pos b (G.R (G.R e)) a := G.gpq rde.u2 (G.c cu.c1) (G.c f59) (G.c rue.u2) rdu.u0
  have f93 : G.Pos b (G.R f) a := G.gpq rdf.u1 (G.c cu.c1) (G.c f59) (G.c ruf.u1) rdu.u0
  have f94 : G.Pos b (G.R (G.R f)) a := G.gpq rdf.u2 (G.c cu.c1) (G.c f59) (G.c ruf.u2) rdu.u0
  have f95 : G.Pos u (G.R v) a := G.gpm (G.c ldu.u0) ruv.u1 (G.d bduv.v0) (G.d cu.c1) (G.d rdu.u0)
  have f96 : G.Pos u e (G.R v) := G.gpm ruv.u1 (G.d lue.u0) rue.u0 f95 (G.d cu.c1)
  have f97 : G.Pos u f (G.R v) := G.gpm ruv.u1 (G.d luf.u0) ruf.u0 f95 (G.d cu.c1)
  have f98 : G.Pos u (G.R w) a := G.gpm (G.c ldu.u0) ruw.u1 (G.d bduw.v0) (G.d cu.c1) (G.d rdu.u0)
  have f99 : G.Pos u e (G.R w) := G.gpm ruw.u1 (G.d lue.u0) rue.u0 f98 (G.d cu.c1)
  have f100 : G.Pos u f (G.R w) := G.gpm ruw.u1 (G.d luf.u0) ruf.u0 f98 (G.d cu.c1)
  have f101 : G.Pos u (G.R e) a := G.gpm (G.c ldu.u0) rue.u1 (G.d bdue.v0) (G.d cu.c1) (G.d rdu.u0)
  have f102 : G.Pos u (G.R f) a := G.gpm (G.c ldu.u0) ruf.u1 (G.d bduf.v0) (G.d cu.c1) (G.d rdu.u0)
  have f103 : G.Pos u e (G.R f) := G.gpm ruf.u1 (G.d lue.u0) rue.u0 f102 (G.d cu.c1)
  have f104 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f105 : G.Pos u (G.R a) (G.R v) := G.gpp ldu.v0 f95 (G.c cu.c2) (G.d bduv.v0) (G.c ldu.u0)
  have f106 : G.Pos u (G.R a) (G.R w) := G.gpp ldu.v0 f98 (G.c cu.c2) (G.d bduw.v0) (G.c ldu.u0)
  have f107 : G.Pos u (G.R a) (G.R e) := G.gpp ldu.v0 f101 (G.c cu.c2) (G.d bdue.v0) (G.c ldu.u0)
  have f108 : G.Pos u (G.R a) (G.R f) := G.gpp ldu.v0 f102 (G.c cu.c2) (G.d bduf.v0) (G.c ldu.u0)
  have f109 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f110 : G.Pos (G.R a) (G.R b) (G.R v) := G.rotP rfl rfl rfl cv.c1
  have f111 : G.Pos a v (G.R w) := G.gpq cv.c1 (G.d f98) (G.d f89) luv.u0 cu.c1
  have f112 : G.Pos b (G.R u) a := G.gpq rdu.u1 (G.c cv.c1) (G.c f59) ruv.v0 rdv.u0
  have f113 : G.Pos b (G.R v) v := G.gpp rvw.v0 (G.c cv.c1) f87 (G.c rvw.u0) (G.c cw.c1)
  have f114 : G.Pos v (G.R w) u := G.gpn (G.d ruv.u0) (G.c f111) (G.c luv.u0) rvw.u1 (G.d cv.c1)
  have f115 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f117 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f118 : G.Pos (G.R a) (G.R b) (G.R w) := G.rotP rfl rfl rfl cw.c1
  have f119 : G.Pos b (G.R u) u := G.gpp ruw.v0 (G.c cu.c1) f112 (G.c ruw.u0) (G.c cw.c1)
  have f120 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f121 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f122 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f123 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f0) (G.c cd.d1) f84 f7 (G.d hab.o2)
  have f124 : G.Pos b (G.R a) (G.R u) := G.gpp cd.d1 f112 (G.c hab.t1) rdu.u1 (G.c f59)
  have f125 : G.Pos b (G.R a) (G.R v) := G.gpp cd.d1 f87 (G.c hab.t1) rdv.u1 (G.c f59)
  have f126 : G.Pos b (G.R a) (G.R (G.R v)) := G.gpp cd.d1 f88 (G.c hab.t1) rdv.u2 (G.c f59)
  have f127 : G.Pos b (G.R a) (G.R w) := G.gpp cd.d1 f89 (G.c hab.t1) rdw.u1 (G.c f59)
  have f128 : G.Pos b (G.R a) (G.R (G.R w)) := G.gpp cd.d1 f90 (G.c hab.t1) rdw.u2 (G.c f59)
  have f130 : G.Pos b (G.R a) (G.R (G.R e)) := G.gpp cd.d1 f92 (G.c hab.t1) rde.u2 (G.c f59)
  have f131 : G.Pos b (G.R a) (G.R f) := G.gpp cd.d1 f93 (G.c hab.t1) rdf.u1 (G.c f59)
  have f132 : G.Pos b (G.R a) (G.R (G.R f)) := G.gpp cd.d1 f94 (G.c hab.t1) rdf.u2 (G.c f59)
  have f133 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f85) (G.d f84) cd.d2 hab.t2
  have f134 : G.Pos d (G.R (G.R a)) u := G.gpn (G.d ldu.v0) (G.c f133) (G.c rdu.u0) (G.d f123) (G.d cd.d1)
  have f135 : G.Pos d (G.R (G.R a)) v := G.gpn (G.d ldv.v0) (G.c f133) (G.c rdv.u0) (G.d f123) (G.d cd.d1)
  have f136 : G.Pos d (G.R (G.R a)) w := G.gpn (G.d ldw.v0) (G.c f133) (G.c rdw.u0) (G.d f123) (G.d cd.d1)
  have f137 : G.Pos d (G.R (G.R a)) e := G.gpn (G.d lde.v0) (G.c f133) (G.c rde.u0) (G.d f123) (G.d cd.d1)
  have f139 : G.Pos d (G.R a) (G.R u) := G.gpn (G.c rdu.u1) (G.d f7) (G.c qdu.o2) (G.d cd.d1) (G.c f15)
  have f140 : G.Pos d (G.R a) (G.R v) := G.gpn (G.c rdv.u1) (G.d f7) (G.c qdv.o2) (G.d cd.d1) (G.c f15)
  have f141 : G.Pos d (G.R a) (G.R w) := G.gpn (G.c rdw.u1) (G.d f7) (G.c qdw.o2) (G.d cd.d1) (G.c f15)
  have f142 : G.Pos d (G.R a) (G.R d) := G.gpn f34 (G.d f7) (G.c nd) (G.d cd.d1) (G.c f15)
  have f143 : G.Pos d (G.R a) (G.R e) := G.gpn (G.c rde.u1) (G.d f7) (G.c qde.o2) (G.d cd.d1) (G.c f15)
  have f144 : G.Pos d (G.R a) (G.R f) := G.gpn (G.c rdf.u1) (G.d f7) (G.c qdf.o2) (G.d cd.d1) (G.c f15)
  have f145 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f146 : G.Pos b (G.R u) (G.R (G.R a)) := G.gpq rdu.u1 (G.d f85) f133 (G.c f109) cd.d2
  have f148 : G.Pos b (G.R w) (G.R (G.R a)) := G.gpq rdw.u1 (G.d f85) f133 (G.c f121) cd.d2
  have f149 : G.Pos b e (G.R (G.R a)) := G.gpq rde.u0 (G.d f85) f133 ce.d2 cd.d2
  have f151 : G.Pos b (G.R u) G.O := G.gpq rdu.u1 (G.c nb) f15 (G.c f109) cd.d2
  have f152 : G.Pos b (G.R v) G.O := G.gpq rdv.u1 (G.c nb) f15 (G.c f117) cd.d2
  have f153 : G.Pos b (G.R w) G.O := G.gpq rdw.u1 (G.c nb) f15 (G.c f121) cd.d2
  have f154 : G.Pos (G.R b) a (G.R u) := G.gpp (G.c f14) (G.c rdu.v1) (G.d f75) f109 (G.d cd.d2)
  have f155 : G.Pos (G.R b) a (G.R v) := G.gpp (G.c f14) (G.c rdv.v1) (G.d f75) f117 (G.d cd.d2)
  have f156 : G.Pos (G.R b) a (G.R w) := G.gpp (G.c f14) (G.c rdw.v1) (G.d f75) f121 (G.d cd.d2)
  have f157 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f85 (G.c f64) (G.c f71) (G.d cd.d2) (G.d hab.t2)
  have f158 : G.Pos (G.R b) (G.R (G.R a)) (G.R u) := G.gpp f85 (G.c rdu.v1) f157 f109 (G.d cd.d2)
  have f159 : G.Pos (G.R b) (G.R (G.R a)) (G.R v) := G.gpp f85 (G.c rdv.v1) f157 f117 (G.d cd.d2)
  have f160 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.gpp f85 (G.c rdw.v1) f157 f121 (G.d cd.d2)
  have f161 : G.Pos (G.R b) (G.R (G.R a)) e := G.gpp f85 (G.c rde.v0) f157 (G.d ce.d2) (G.d cd.d2)
  have f163 : G.Pos (G.R b) G.O (G.R u) := G.gpp (G.d nb) (G.c rdu.v1) (G.d f68) f109 (G.d cd.d2)
  have f164 : G.Pos (G.R b) G.O (G.R v) := G.gpp (G.d nb) (G.c rdv.v1) (G.d f68) f117 (G.d cd.d2)
  have f165 : G.Pos (G.R b) G.O (G.R w) := G.gpp (G.d nb) (G.c rdw.v1) (G.d f68) f121 (G.d cd.d2)
  have f166 : G.Pos d (G.R b) (G.R d) := G.gpp rdu.v1 f34 (G.c cd.d2) qdu.t2 (G.c rdu.u1)
  have f167 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f168 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f0) (G.d cd.d3) f123 (G.d na) f7
  have f169 : G.Pos d (G.R u) a := G.gpq f139 (G.c f4) (G.c cd.d3) (G.c qdu.o2) (G.d f7)
  have f170 : G.Pos d (G.R v) a := G.gpq f140 (G.c f4) (G.c cd.d3) (G.c qdv.o2) (G.d f7)
  have f172 : G.Pos d (G.R d) a := G.gpq f142 (G.c f4) (G.c cd.d3) (G.c nd) (G.d f7)
  have f175 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f176 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f168 (G.c ce.d1) f84 (G.d ce.d3) (G.d hab.t1)
  have f177 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp f176 (G.c f79) f84 (G.c lev.v0) (G.c ce.d1)
  have f178 : G.Pos (G.R a) (G.R v) e := G.gpp f115 (G.c ce.d1) (G.c f125) f176 f84
  have f180 : G.Pos (G.R a) (G.R w) e := G.gpp f120 (G.c ce.d1) (G.c f127) f176 f84
  have f181 : G.Pos (G.R a) (G.R (G.R a)) f := G.gpp f176 (G.c cf.d1) f84 (G.c lef.v0) (G.c ce.d1)
  have f182 : G.Pos (G.R a) (G.R f) e := G.gpp (G.c f108) (G.c ce.d1) (G.c f131) (G.c lue.v0) f67
  have f189 : G.Pos e (G.R u) (G.R b) := G.gpm (G.d f65) (G.d rue.v0) lue.v1 (G.c ce.d2) (G.d ce.d1)
  have f190 : G.Pos e (G.R u) (G.R v) := G.gpm (G.d f178) (G.d rue.v0) lue.v1 (G.c rev.u1) (G.d ce.d1)
  have f192 : G.Pos e (G.R u) (G.R f) := G.gpm (G.d f182) (G.d rue.v0) lue.v1 (G.c ref.u1) (G.d ce.d1)
  have f193 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f194 : G.Pos (G.R b) (G.R v) (G.R u) := G.gpq f117 (G.d f189) f109 (G.c rev.v1) (G.d ce.d2)
  have f195 : G.Pos (G.R b) (G.R w) (G.R u) := G.gpq f121 (G.d f189) f109 (G.c rew.v1) (G.d ce.d2)
  have f197 : G.Pos e (G.R b) u := G.gpp rev.v1 (G.d rue.u0) (G.c ce.d2) (G.c f96) (G.c rev.u1)
  have f198 : G.Pos e (G.R b) (G.R e) := G.gpp rev.v1 f43 (G.c ce.d2) qev.t2 (G.c rev.u1)
  have f199 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f200 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp f168 (G.c lue.v0) f176 (G.d cu.c2) (G.d ce.d3)
  have f201 : G.Pos (G.R a) (G.R u) a := G.gpp f104 (G.d ce.d3) (G.c lue.v1) f168 f176
  have f202 : G.Pos (G.R a) (G.R v) a := G.gpp f115 (G.d ce.d3) f178 f168 f176
  have f203 : G.Pos (G.R a) (G.R w) a := G.gpp f120 (G.d ce.d3) f180 f168 f176
  have f204 : G.Pos (G.R a) (G.R d) a := G.gpp f167 (G.d ce.d3) (G.c lde.v1) f168 f176
  have f205 : G.Pos (G.R a) (G.R e) a := G.gpp f199 (G.d ce.d3) (G.c f42) f168 f176
  have f206 : G.Pos e (G.R v) a := G.gpq (G.d f178) (G.c lue.u0) (G.c ce.d3) (G.c f96) lue.v0
  have f207 : G.Pos e (G.R w) a := G.gpq (G.d f180) (G.c lue.u0) (G.c ce.d3) (G.c f99) lue.v0
  have f209 : G.Pos (G.R b) (G.R (G.R a)) (G.R f) := G.rotP rfl rfl rfl cf.d1
  have f215 : G.Pos (G.R b) (G.R f) (G.R (G.R b)) := G.rotP rfl rfl rfl cf.d2
  have f217 : G.Pos f (G.R b) (G.R f) := G.gpp rfv.v1 f52 (G.c cf.d2) qfv.t2 (G.c rfv.u1)
  have f218 : G.Pos (G.R a) (G.R f) (G.R (G.R a)) := G.rotP rfl rfl rfl cf.d3
  have f221 : G.Pos (G.R a) (G.R f) a := G.gpp f218 (G.d cf.d3) (G.c f51) f168 f181
  have f222 : G.Pos (G.R a) (G.R u) (G.R d) := G.rotP rfl rfl rfl ldu.u0
  have f223 : G.Pos (G.R u) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldu.v0
  have f224 : G.Pos (G.R a) (G.R u) (G.R (G.R d)) := G.rotP rfl rfl rfl ldu.u1
  have f225 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R d)) := G.rotP rfl rfl rfl ldu.v1
  have f226 : G.Pos (G.R a) (G.R d) G.O := G.gpp f167 f10 (G.c ldu.v1) (G.c f0) f200
  have f227 : G.Pos (G.R a) (G.R d) b := G.gpq f222 f67 (G.c f124) (G.c ldu.v1) (G.c f20)
  have f228 : G.Pos (G.R a) (G.R b) (G.R d) := G.gpp f86 (G.c ldu.v1) f78 f222 (G.c f20)
  have f230 : G.Pos (G.R u) (G.R (G.R a)) d := G.rotP rfl rfl (G.cube d).symm ldu.v2
  have f231 : G.Pos (G.R a) (G.R (G.R d)) b := G.gpq f224 f67 (G.c f124) (G.c ldu.v2) (G.c f20)
  have f232 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp f86 (G.c ldu.v2) f78 f224 (G.c f20)
  have f233 : G.Pos (G.R b) (G.R d) (G.R u) := G.rotP rfl rfl rfl rdu.u0
  have f234 : G.Pos (G.R d) (G.R (G.R b)) (G.R u) := G.rotP rfl rfl rfl rdu.v0
  have f235 : G.Pos (G.R b) u (G.R u) := G.gpp (G.c f197) (G.c rdu.v1) (G.c rdu.v0) (G.d f189) (G.c rde.v0)
  have f236 : G.Pos (G.R b) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.u1
  have f237 : G.Pos (G.R u) (G.R v) a := G.gpn (G.c f169) (G.c ruv.v1) (G.c f112) (G.d bduv.v1) (G.d rdu.u1)
  have f238 : G.Pos (G.R u) (G.R w) a := G.gpn (G.c f169) (G.c ruw.v1) (G.c f112) (G.d bduw.v1) (G.d rdu.u1)
  have f241 : G.Pos (G.R u) (G.R a) (G.R v) := G.gpm (G.d bduv.v1) (G.d f124) (G.d f139) (G.c ruv.v1) (G.d rdu.u1)
  have f243 : G.Pos (G.R u) (G.R a) (G.R e) := G.gpm (G.d bdue.v1) (G.d f124) (G.d f139) (G.c rue.v1) (G.d rdu.u1)
  have f244 : G.Pos (G.R u) (G.R a) (G.R f) := G.gpm (G.d bduf.v1) (G.d f124) (G.d f139) (G.c ruf.v1) (G.d rdu.u1)
  have f247 : G.Pos (G.R u) (G.R e) (G.R (G.R a)) := G.gpn f230 (G.c rue.v1) (G.c f146) (G.d bdue.v1) (G.d rdu.u1)
  have f249 : G.Pos (G.R u) (G.R b) v := G.gpn (G.d bduv.u1) (G.d f109) (G.c ruv.v0) (G.d rdu.v1) (G.d rdu.u1)
  have f250 : G.Pos (G.R u) (G.R b) w := G.gpn (G.d bduw.u1) (G.d f109) (G.c ruw.v0) (G.d rdu.v1) (G.d rdu.u1)
  have f251 : G.Pos (G.R u) (G.R v) u := G.gpn (G.d qdu.t1) (G.c ruv.v1) (G.c f119) (G.d bduv.v1) (G.d rdu.u1)
  have f252 : G.Pos (G.R u) (G.R w) u := G.gpn (G.d qdu.t1) (G.c ruw.v1) (G.c f119) (G.d bduw.v1) (G.d rdu.u1)
  have f255 : G.Pos (G.R u) (G.R w) v := G.gpn (G.d bduv.u1) (G.c ruw.v1) (G.c ruv.v0) (G.d bduw.v1) (G.d rdu.u1)
  have f256 : G.Pos d (G.R v) (G.R (G.R a)) := G.gpp bduv.v1 (G.c f133) (G.c rdv.u1) (G.d f230) (G.c rdu.u1)
  have f257 : G.Pos d (G.R w) (G.R (G.R a)) := G.gpp bduw.v1 (G.c f133) (G.c rdw.u1) (G.d f230) (G.c rdu.u1)
  have f258 : G.Pos d (G.R e) (G.R (G.R a)) := G.gpp bdue.v1 (G.c f133) (G.c rde.u1) (G.d f230) (G.c rdu.u1)
  have f260 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.v1
  have f261 : G.Pos (G.R b) (G.R (G.R v)) (G.R u) := G.gpp (G.c rev.v2) (G.c rdu.v1) (G.c rdv.v2) (G.d f189) (G.c rde.v0)
  have f262 : G.Pos (G.R b) (G.R (G.R w)) (G.R u) := G.gpp (G.c rew.v2) (G.c rdu.v1) (G.c rdw.v2) (G.d f189) (G.c rde.v0)
  have f263 : G.Pos (G.R b) (G.R e) (G.R u) := G.gpp (G.c f198) (G.c rdu.v1) (G.c rde.v1) (G.d f189) (G.c rde.v0)
  have f264 : G.Pos (G.R b) (G.R f) (G.R u) := G.gpp (G.c ref.v1) (G.c rdu.v1) (G.c rdf.v1) (G.d f189) (G.c rde.v0)
  have f266 : G.Pos (G.R u) (G.R v) (G.R d) := G.gpm (G.d f233) (G.d bduv.v1) (G.d f194) (G.c qdu.t2) (G.d rdu.v1)
  have f267 : G.Pos (G.R u) (G.R w) (G.R d) := G.gpm (G.d f233) (G.d bduw.v1) (G.d f195) (G.c qdu.t2) (G.d rdu.v1)
  have f268 : G.Pos (G.R u) (G.R e) (G.R d) := G.gpm (G.d f233) (G.d bdue.v1) (G.d f263) (G.c qdu.t2) (G.d rdu.v1)
  have f269 : G.Pos (G.R u) (G.R f) (G.R d) := G.gpm (G.d f233) (G.d bduf.v1) (G.d f264) (G.c qdu.t2) (G.d rdu.v1)
  have f270 : G.Pos (G.R b) (G.R d) u := G.rotP rfl rfl (G.cube u).symm rdu.u2
  have f271 : G.Pos (G.R d) (G.R (G.R b)) u := G.rotP rfl rfl (G.cube u).symm rdu.v2
  have f272 : G.Pos (G.R b) (G.R (G.R u)) (G.R a) := G.gpq f236 (G.c f64) (G.c f228) (G.c rdu.v2) (G.c f166)
  have f273 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R u)) := G.gpp f122 (G.c rdu.v2) f157 f236 (G.c f166)
  have f274 : G.Pos G.O (G.R u) (G.R d) := G.rotP G.RO.symm rfl rfl qdu.o1
  have f275 : G.Pos G.O (G.R d) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qdu.o2
  have f276 : G.Pos (G.R u) (G.R (G.R a)) G.O := G.gpp f223 (G.d qdu.o2) f230 (G.c f274) (G.c qdu.t2)
  have f277 : G.Pos (G.R u) (G.R d) b := G.gpp (G.c f274) (G.d rdu.u1) (G.c qdu.t2) (G.c f151) (G.d qdu.o2)
  have f278 : G.Pos (G.R u) (G.R d) u := G.gpp (G.c f274) (G.d qdu.t1) (G.c qdu.t2) (G.d nu) (G.d qdu.o2)
  have f279 : G.Pos (G.R u) (G.R d) v := G.gpp (G.c f274) (G.d bduv.u1) (G.c qdu.t2) (G.d quv.o2) (G.d qdu.o2)
  have f280 : G.Pos (G.R u) (G.R d) w := G.gpp (G.c f274) (G.d bduw.u1) (G.c qdu.t2) (G.d quw.o2) (G.d qdu.o2)
  have f282 : G.Pos (G.R u) (G.R d) f := G.gpp (G.c f274) (G.d bduf.u1) (G.c qdu.t2) (G.d quf.o2) (G.d qdu.o2)
  have f287 : G.Pos (G.R u) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl qdu.t1
  have f289 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdu.t2
  have f290 : G.Pos (G.R u) (G.R (G.R a)) v := G.gpp f223 (G.d bduv.u1) f230 f279 (G.c qdu.t2)
  have f292 : G.Pos (G.R u) (G.R (G.R u)) d := G.gpq f287 (G.d qdu.o2) (G.c qdu.t2) (G.c f18) (G.c f274)
  have f293 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpn (G.d qdu.t2) (G.c f167) (G.d f142) (G.d f223) (G.d f222)
  have f294 : G.Pos (G.R d) (G.R a) (G.R v) := G.gpq (G.d f142) (G.d f266) (G.d qdv.t2) (G.d f222) (G.d qdu.t2)
  have f295 : G.Pos (G.R d) (G.R a) (G.R w) := G.gpq (G.d f142) (G.d f267) (G.d qdw.t2) (G.d f222) (G.d qdu.t2)
  have f296 : G.Pos (G.R d) (G.R a) (G.R e) := G.gpq (G.d f142) (G.d f268) (G.d qde.t2) (G.d f222) (G.d qdu.t2)
  have f297 : G.Pos (G.R d) (G.R a) (G.R f) := G.gpq (G.d f142) (G.d f269) (G.d qdf.t2) (G.d f222) (G.d qdu.t2)
  have f298 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpn (G.c f277) f293 (G.c f34) (G.d f223) (G.d qdu.t2)
  have f299 : G.Pos (G.R d) (G.R (G.R a)) u := G.gpn (G.c f278) f293 (G.c f39) (G.d f223) (G.d qdu.t2)
  have f300 : G.Pos (G.R d) (G.R (G.R a)) v := G.gpn (G.c f279) f293 (G.c f35) (G.d f223) (G.d qdu.t2)
  have f301 : G.Pos (G.R d) (G.R v) (G.R (G.R a)) := G.gpm (G.d f223) (G.d qdv.t2) (G.d f266) f293 (G.d qdu.t2)
  have f302 : G.Pos (G.R d) (G.R (G.R a)) w := G.gpn (G.c f280) f293 (G.c f36) (G.d f223) (G.d qdu.t2)
  have f303 : G.Pos (G.R d) (G.R w) (G.R (G.R a)) := G.gpm (G.d f223) (G.d qdw.t2) (G.d f267) f293 (G.d qdu.t2)
  have f305 : G.Pos (G.R d) (G.R e) (G.R (G.R a)) := G.gpm (G.d f223) (G.d qde.t2) (G.d f268) f293 (G.d qdu.t2)
  have f307 : G.Pos (G.R d) (G.R f) (G.R (G.R a)) := G.gpm (G.d f223) (G.d qdf.t2) (G.d f269) f293 (G.d qdu.t2)
  have f308 : G.Pos (G.R d) (G.R (G.R a)) G.O := G.gpn (G.d f274) f293 (G.d nd) (G.d f223) (G.d qdu.t2)
  have f309 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f271 (G.d qdu.t2) f234 (G.c f39) (G.c f278)
  have f310 : G.Pos (G.R d) (G.R (G.R u)) d := G.gpp (G.c f275) (G.d qdu.t2) (G.c f287) (G.d nd) (G.d f274)
  have f311 : G.Pos (G.R d) (G.R (G.R e)) (G.R u) := G.rotP rfl rfl rfl bdue.v0
  have f312 : G.Pos (G.R e) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bdue.u1
  have f313 : G.Pos (G.R u) (G.R (G.R u)) e := G.gpp (G.c f18) (G.d bdue.u1) f292 (G.d que.o2) (G.d qdu.o2)
  have f314 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R u)) := G.rotP rfl rfl rfl bdue.v1
  have f315 : G.Pos (G.R u) (G.R e) (G.R (G.R u)) := G.gpn f292 (G.c que.t2) f313 (G.d bdue.v1) (G.d bdue.u1)
  have f318 : G.Pos (G.R e) (G.R u) (G.R f) := G.gpq (G.d que.t2) (G.d bdef.v1) (G.d qef.t2) (G.c bdue.v1) (G.d qde.t1)
  have f319 : G.Pos (G.R e) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bdue.u2
  have f320 : G.Pos (G.R d) (G.R (G.R e)) u := G.rotP rfl rfl (G.cube u).symm bdue.v2
  have f321 : G.Pos (G.R e) (G.R (G.R u)) (G.R a) := G.gpq f312 (G.d f143) (G.d f296) (G.c bdue.v2) (G.c qde.t2)
  have f323 : G.Pos (G.R d) (G.R (G.R f)) (G.R u) := G.rotP rfl rfl rfl bduf.v0
  have f324 : G.Pos (G.R f) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bduf.u1
  have f325 : G.Pos (G.R u) (G.R (G.R u)) f := G.gpp f313 (G.d bduf.u1) f292 (G.c buef.v0) (G.d bdue.u1)
  have f326 : G.Pos (G.R u) (G.R f) (G.R (G.R u)) := G.gpn f292 (G.c quf.t2) f325 (G.d bduf.v1) (G.d bduf.u1)
  have f327 : G.Pos (G.R u) (G.R (G.R e)) d := G.gpq (G.d f311) (G.d bduf.u1) (G.c qdu.t2) (G.c buef.v2) f282
  have f330 : G.Pos d (G.R e) (G.R (G.R e)) := G.gpp bdue.v1 (G.c bdef.u2) (G.c bdef.u1) (G.d f327) (G.c bduf.u1)
  have f331 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduf.v1
  have f332 : G.Pos (G.R f) (G.R u) (G.R v) := G.gpq (G.d f192) (G.d bdfv.v1) (G.d befv.v1) (G.c bduf.v1) (G.c bdef.v0)
  have f333 : G.Pos (G.R f) (G.R u) (G.R w) := G.gpq (G.d f192) (G.d bdfw.v1) (G.d befw.v1) (G.c bduf.v1) (G.c bdef.v0)
  have f334 : G.Pos (G.R f) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bduf.u2
  have f335 : G.Pos (G.R d) (G.R (G.R f)) u := G.rotP rfl rfl (G.cube u).symm bduf.v2
  have f338 : G.Pos (G.R d) (G.R (G.R v)) (G.R u) := G.rotP rfl rfl rfl bduv.v0
  have f340 : G.Pos (G.R v) (G.R w) u := G.gpn (G.c bduv.v0) (G.c rvw.v1) (G.d ruv.u1) (G.d bdvw.v1) (G.d rdv.u1)
  have f341 : G.Pos (G.R v) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bduv.u1
  have f343 : G.Pos (G.R u) (G.R (G.R u)) v := G.gpp f313 (G.d bduv.u1) f292 (G.c buev.v0) (G.d bdue.u1)
  have f346 : G.Pos (G.R u) (G.R (G.R f)) d := G.gpq (G.d f323) (G.d bduv.u1) (G.c qdu.t2) (G.c bufv.v2) f279
  have f351 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduv.v1
  have f353 : G.Pos (G.R u) (G.R v) (G.R (G.R u)) := G.gpn f292 (G.c quv.t2) f343 (G.d bduv.v1) (G.d bduv.u1)
  have f354 : G.Pos (G.R v) (G.R u) (G.R w) := G.gpq (G.d f190) (G.d bdvw.v1) (G.d bevw.v1) (G.c bduv.v1) (G.c bdev.v0)
  have f355 : G.Pos (G.R v) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bduv.u2
  have f356 : G.Pos (G.R d) (G.R (G.R v)) u := G.rotP rfl rfl (G.cube u).symm bduv.v2
  have f357 : G.Pos (G.R v) (G.R (G.R u)) (G.R a) := G.gpq f341 (G.d f140) (G.d f294) (G.c bduv.v2) (G.c qdv.t2)
  have f359 : G.Pos (G.R d) (G.R (G.R w)) (G.R u) := G.rotP rfl rfl rfl bduw.v0
  have f361 : G.Pos (G.R w) (G.R v) (G.R a) := G.gpq (G.c f340) (G.d f141) (G.d f106) (G.c bdvw.v1) (G.c bduw.v0)
  have f362 : G.Pos (G.R w) (G.R b) u := G.gpn (G.c bduw.v0) (G.d f121) (G.d ruw.u1) (G.d rdw.v1) (G.d rdw.u1)
  have f364 : G.Pos (G.R u) (G.R (G.R u)) w := G.gpp f343 (G.d bduw.u1) f292 (G.c buvw.v0) (G.d bduv.u1)
  have f365 : G.Pos (G.R u) (G.R w) (G.R (G.R u)) := G.gpn f292 (G.c quw.t2) f364 (G.d bduw.v1) (G.d bduw.u1)
  have f366 : G.Pos (G.R u) (G.R (G.R v)) d := G.gpq (G.d f338) (G.d bduw.u1) (G.c qdu.t2) (G.c buvw.v2) f280
  have f370 : G.Pos d (G.R v) (G.R (G.R v)) := G.gpp bduv.v1 (G.c bdvw.u2) (G.c bdvw.u1) (G.d f366) (G.c bduw.u1)
  have f373 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduw.v1
  have f374 : G.Pos (G.R u) (G.R w) (G.R (G.R v)) := G.gpn f366 (G.c ruw.v1) (G.c ruv.v2) (G.d bduw.v1) (G.d rdu.u1)
  have f376 : G.Pos (G.R w) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bduw.u2
  have f377 : G.Pos (G.R d) (G.R (G.R w)) u := G.rotP rfl rfl (G.cube u).symm bduw.v2
  have f380 : G.Pos (G.R a) (G.R e) (G.R (G.R d)) := G.rotP rfl rfl rfl lde.u1
  have f384 : G.Pos (G.R a) (G.R f) (G.R (G.R d)) := G.gpp (G.c f244) (G.c lde.v2) f182 f224 (G.c lue.v1)
  have f385 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f386 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f387 : G.Pos (G.R b) (G.R d) e := G.gpp f270 (G.c rde.v0) (G.c f166) (G.c f197) (G.c rdu.v0)
  have f388 : G.Pos e (G.R d) b := G.gpm (G.c ce.d2) (G.d f37) (G.d f387) (G.d rde.u0) (G.d rde.v0)
  have f392 : G.Pos (G.R b) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.u1
  have f393 : G.Pos (G.R e) (G.R d) b := G.gpp f319 (G.d rde.u1) (G.c qde.t2) (G.d rue.u1) (G.c bdue.v0)
  have f394 : G.Pos (G.R e) (G.R d) e := G.gpp f393 (G.d qde.t1) (G.c qde.t2) (G.c f43) (G.d rde.u1)
  have f395 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f396 : G.Pos (G.R b) (G.R e) (G.R a) := G.gpq f175 (G.c f64) (G.c f71) (G.c rde.v1) f157
  have f397 : G.Pos (G.R e) (G.R (G.R a)) e := G.gpn (G.d f198) (G.c f258) (G.d qde.t1) (G.d f175) (G.d rde.v1)
  have f400 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f122 (G.c rde.v2) f157 f392 (G.c f166)
  have f405 : G.Pos (G.R e) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl qde.t1
  have f407 : G.Pos e (G.R w) (G.R (G.R a)) := G.gpq (G.d bdew.v0) (G.d f397) (G.d f137) qew.t2 qde.t1
  have f411 : G.Pos e (G.R f) (G.R d) := G.gpq (G.d bdef.v0) (G.d f394) (G.d f37) qef.t2 qde.t1
  have f412 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl qde.t2
  have f413 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f309 f296 f386 (G.d f142) (G.d qde.t2)
  have f414 : G.Pos (G.R d) (G.R (G.R u)) (G.R a) := G.gpp f310 f296 (G.c f312) (G.d f142) (G.d qde.t2)
  have f415 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R b)) := G.gpn f386 f293 f309 f305 (G.d qde.t2)
  have f416 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R u)) := G.gpn (G.c f312) f293 f310 f305 (G.d qde.t2)
  have f417 : G.Pos (G.R d) (G.R (G.R e)) d := G.gpp f320 (G.d qde.t2) (G.c f405) (G.c f39) (G.c f319)
  have f418 : G.Pos (G.R e) (G.R (G.R e)) (G.R a) := G.gpq f405 (G.d f143) (G.d f296) (G.c f330) (G.c qde.t2)
  have f421 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R e)) := G.gpp (G.c f305) (G.c f330) (G.c f258) f405 (G.c qde.t2)
  have f425 : G.Pos (G.R f) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdef.u0
  have f428 : G.Pos (G.R f) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.u1
  have f430 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.v1
  have f433 : G.Pos (G.R d) (G.R (G.R f)) e := G.rotP rfl rfl (G.cube e).symm bdef.v2
  have f434 : G.Pos (G.R f) (G.R (G.R e)) (G.R a) := G.gpq f428 (G.d f144) (G.d f297) (G.c bdef.v2) (G.c qdf.t2)
  have f436 : G.Pos (G.R v) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdev.u0
  have f437 : G.Pos (G.R d) (G.R (G.R v)) (G.R e) := G.rotP rfl rfl rfl bdev.v0
  have f438 : G.Pos (G.R v) (G.R (G.R v)) e := G.gpp (G.c f21) (G.c bdev.v0) (G.c f370) (G.d qev.o2) (G.d qdv.o2)
  have f441 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdev.v1
  have f442 : G.Pos (G.R v) (G.R e) (G.R a) := G.gpq f436 (G.d f140) (G.d f294) (G.c bdev.v1) (G.c qdv.t2)
  have f444 : G.Pos (G.R d) (G.R (G.R v)) e := G.rotP rfl rfl (G.cube e).symm bdev.v2
  have f447 : G.Pos (G.R w) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdew.u0
  have f451 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdew.v1
  have f453 : G.Pos (G.R w) (G.R (G.R a)) (G.R e) := G.gpp (G.c f303) (G.c bdew.v1) (G.c f257) f447 (G.c qdw.t2)
  have f454 : G.Pos (G.R d) (G.R (G.R w)) e := G.rotP rfl rfl (G.cube e).symm bdew.v2
  have f458 : G.Pos (G.R a) (G.R (G.R u)) b := G.gpq (G.d f414) (G.c cf.d1) f227 (G.c luf.v2) (G.c ldf.v1)
  have f459 : G.Pos (G.R a) (G.R u) (G.R (G.R u)) := G.gpp f222 (G.c luf.v2) (G.c luf.v1) (G.d f414) (G.c ldf.v1)
  have f460 : G.Pos (G.R b) (G.R d) (G.R f) := G.rotP rfl rfl rfl rdf.u0
  have f466 : G.Pos (G.R b) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.u1
  have f467 : G.Pos (G.R f) (G.R d) b := G.gpp f334 (G.d rdf.u1) (G.c qdf.t2) (G.d ruf.u1) (G.c bduf.v0)
  have f469 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.v1
  have f470 : G.Pos (G.R b) (G.R f) (G.R a) := G.gpq f209 (G.c f64) (G.c f71) (G.c rdf.v1) f157
  have f474 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f122 (G.c rdf.v2) f157 f466 (G.c f166)
  have f479 : G.Pos (G.R f) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl qdf.t1
  have f484 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdf.t2
  have f485 : G.Pos (G.R d) (G.R (G.R e)) (G.R a) := G.gpp f417 f297 (G.c f428) (G.d f142) (G.d qdf.t2)
  have f486 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R e)) := G.gpn (G.c f428) f293 f417 f307 (G.d qdf.t2)
  have f487 : G.Pos (G.R d) (G.R (G.R f)) d := G.gpp f335 (G.d qdf.t2) (G.c f479) (G.c f39) (G.c f334)
  have f494 : G.Pos (G.R v) (G.R d) (G.R f) := G.rotP rfl rfl rfl bdfv.u0
  have f497 : G.Pos (G.R v) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfv.u1
  have f499 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfv.v1
  have f505 : G.Pos (G.R w) (G.R d) (G.R f) := G.rotP rfl rfl rfl bdfw.u0
  have f509 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfw.v1
  have f510 : G.Pos (G.R w) (G.R f) (G.R a) := G.gpq f505 (G.d f141) (G.d f295) (G.c bdfw.v1) (G.c qdw.t2)
  have f515 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R d)) := G.rotP rfl rfl rfl ldv.v1
  have f516 : G.Pos (G.R a) (G.R u) (G.R (G.R e)) := G.gpp f222 (G.c lev.v2) (G.c luv.v1) (G.d f485) (G.c ldv.v1)
  have f518 : G.Pos (G.R d) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rdv.v0
  have f519 : G.Pos (G.R b) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.u1
  have f521 : G.Pos (G.R v) (G.R b) v := G.gpn (G.d qdv.t1) (G.d f117) (G.c f113) (G.d rdv.v1) (G.d rdv.u1)
  have f523 : G.Pos (G.R v) (G.R d) b := G.gpp f355 (G.d rdv.u1) (G.c qdv.t2) (G.d ruv.u1) (G.c bduv.v0)
  have f525 : G.Pos (G.R v) (G.R (G.R v)) b := G.gpp (G.c f21) (G.d rdv.u1) (G.c f370) (G.c f152) (G.d qdv.o2)
  have f527 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.v1
  have f528 : G.Pos (G.R v) (G.R b) (G.R (G.R v)) := G.gpn (G.c f370) (G.d f117) f525 (G.d rdv.v1) (G.d rdv.u1)
  have f530 : G.Pos (G.R d) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rdv.v2
  have f531 : G.Pos (G.R b) (G.R (G.R v)) (G.R a) := G.gpq f519 (G.c f64) (G.c f228) (G.c rdv.v2) (G.c f166)
  have f532 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f122 (G.c rdv.v2) f157 f519 (G.c f166)
  have f533 : G.Pos G.O (G.R v) (G.R d) := G.rotP G.RO.symm rfl rfl qdv.o1
  have f534 : G.Pos G.O (G.R d) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qdv.o2
  have f537 : G.Pos (G.R v) (G.R d) v := G.gpp (G.c f533) (G.d qdv.t1) (G.c qdv.t2) (G.d nv) (G.d qdv.o2)
  have f539 : G.Pos (G.R v) (G.R w) (G.R (G.R v)) := G.gpn (G.c f370) (G.d f32) (G.c f21) (G.d bdvw.v1) (G.d qdv.o2)
  have f541 : G.Pos (G.R v) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl qdv.t1
  have f544 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdv.t2
  have f545 : G.Pos (G.R v) (G.R (G.R v)) (G.R a) := G.gpq f541 (G.d f140) (G.d f294) (G.c f370) (G.c qdv.t2)
  have f547 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R v)) := G.gpp (G.c f301) (G.c f370) (G.c f256) f541 (G.c qdv.t2)
  have f548 : G.Pos (G.R d) (G.R (G.R f)) (G.R a) := G.gpp f487 f294 (G.c f497) (G.d f142) (G.d qdv.t2)
  have f550 : G.Pos (G.R d) (G.R (G.R v)) d := G.gpp f356 (G.d qdv.t2) (G.c f541) (G.c f39) (G.c f355)
  have f552 : G.Pos (G.R w) (G.R b) v := G.gpn (G.c bdvw.v0) (G.d f121) (G.d rvw.u1) (G.d rdw.v1) (G.d rdw.u1)
  have f555 : G.Pos (G.R w) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvw.u1
  have f556 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvw.v1
  have f561 : G.Pos (G.R a) (G.R u) (G.R (G.R f)) := G.gpp f222 (G.c lfw.v2) (G.c luw.v1) (G.d f548) (G.c ldw.v1)
  have f562 : G.Pos (G.R a) (G.R e) (G.R (G.R f)) := G.gpp (G.c f296) (G.c lfw.v2) (G.c lew.v1) (G.d f548) (G.c ldw.v1)
  have f566 : G.Pos (G.R b) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.u1
  have f568 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.v1
  have f570 : G.Pos (G.R d) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rdw.v2
  have f571 : G.Pos (G.R b) (G.R (G.R w)) (G.R a) := G.gpq f566 (G.c f64) (G.c f228) (G.c rdw.v2) (G.c f166)
  have f572 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f122 (G.c rdw.v2) f157 f566 (G.c f166)
  have f574 : G.Pos G.O (G.R d) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl qdw.o2
  have f576 : G.Pos (G.R w) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl qdw.t1
  have f577 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdw.t2
  have f581 : G.Pos (G.R d) (G.R (G.R v)) (G.R a) := G.gpp f550 f295 (G.c f555) (G.d f142) (G.d qdw.t2)
  have f582 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R v)) := G.gpn (G.c f555) f293 f550 f303 (G.d qdw.t2)
  have f583 : G.Pos (G.R d) (G.R (G.R w)) d := G.gpp f377 (G.d qdw.t2) (G.c f576) (G.c f39) (G.c f376)
  have f585 : G.Pos (G.R u) (G.R b) (G.R (G.R u)) := G.gpn (G.c f459) (G.c f189) f313 (G.d f86) (G.d lue.v1)
  have f586 : G.Pos (G.R b) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl rue.v0
  have f587 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl rue.v1
  have f588 : G.Pos (G.R u) (G.R e) (G.R (G.R w)) := G.gpp f268 (G.c ruw.v2) (G.c rue.v1) (G.d f359) f277
  have f589 : G.Pos (G.R u) (G.R f) (G.R (G.R w)) := G.gpp (G.c f318) (G.c ruw.v2) (G.c ruf.v1) f588 (G.c rue.v1)
  have f590 : G.Pos (G.R b) (G.R (G.R u)) e := G.rotP rfl rfl (G.cube e).symm rue.v2
  have f591 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f223 (G.c rue.v2) (G.c f146) (G.d f311) f277
  have f593 : G.Pos (G.R u) (G.R (G.R u)) u := G.gpp (G.c f18) (G.d que.t1) f313 (G.d nu) (G.d que.o2)
  have f594 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl que.t2
  have f595 : G.Pos (G.R e) (G.R (G.R u)) e := G.gpn (G.d f198) (G.c f315) (G.d que.t2) (G.d f586) (G.c f263)
  have f596 : G.Pos (G.R f) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buef.v0
  have f597 : G.Pos e (G.R (G.R u)) f := G.gpm ref.v0 (G.d f313) (G.d f590) (G.d buef.v0) f189
  have f600 : G.Pos (G.R v) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buev.v0
  have f604 : G.Pos (G.R w) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buew.v0
  have f608 : G.Pos (G.R b) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl ruf.v0
  have f609 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl ruf.v1
  have f610 : G.Pos (G.R u) (G.R v) (G.R (G.R w)) := G.gpp (G.c f332) (G.c ruw.v2) (G.c ruv.v1) f589 (G.c ruf.v1)
  have f611 : G.Pos (G.R u) (G.R w) (G.R (G.R w)) := G.gpp (G.c f333) (G.c ruw.v2) (G.c ruw.v1) f589 (G.c ruf.v1)
  have f613 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f223 (G.c ruf.v2) (G.c f146) (G.d f323) f277
  have f616 : G.Pos (G.R f) (G.R (G.R u)) f := G.gpn (G.d f217) (G.c f326) (G.d quf.t2) (G.d f608) (G.c f264)
  have f617 : G.Pos (G.R v) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl bufv.v0
  have f626 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.v1
  have f627 : G.Pos (G.R v) (G.R b) (G.R (G.R w)) := G.gpn (G.c f610) (G.d f117) (G.c rvw.v2) (G.c f194) (G.d ruv.v1)
  have f631 : G.Pos (G.R b) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm ruv.v2
  have f632 : G.Pos (G.R u) (G.R (G.R v)) (G.R a) := G.gpq (G.d f338) (G.d f124) (G.c f222) (G.c ruv.v2) f277
  have f633 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f223 (G.c ruv.v2) (G.c f146) (G.d f338) f277
  have f636 : G.Pos v (G.R v) (G.R (G.R u)) := G.gpq quv.t2 (G.d f631) (G.d f343) (G.d f521) (G.d f249)
  have f637 : G.Pos (G.R v) (G.R (G.R u)) b := G.gpp (G.c f636) (G.d ruv.v1) (G.c f353) (G.c f113) (G.d quv.t2)
  have f641 : G.Pos (G.R w) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvw.v2
  have f642 : G.Pos (G.R a) (G.R e) (G.R (G.R v)) := G.gpp (G.c f243) (G.c lvw.v2) (G.c lew.v1) (G.d f632) (G.c luw.v1)
  have f643 : G.Pos (G.R a) (G.R f) (G.R (G.R v)) := G.gpp (G.c f244) (G.c lvw.v2) (G.c lfw.v1) (G.d f632) (G.c luw.v1)
  have f648 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl ruw.v1
  have f649 : G.Pos (G.R w) (G.R (G.R u)) b := G.gpp f641 (G.d ruw.v1) (G.c f365) (G.d rvw.u1) (G.c f255)
  have f650 : G.Pos (G.R w) (G.R (G.R w)) b := G.gpp (G.c f26) (G.d ruw.v1) (G.c f611) (G.c f153) f31
  have f651 : G.Pos (G.R b) (G.R (G.R u)) w := G.rotP rfl rfl (G.cube w).symm ruw.v2
  have f652 : G.Pos (G.R u) (G.R (G.R w)) (G.R a) := G.gpq (G.d f359) (G.d f124) (G.c f222) (G.c ruw.v2) f277
  have f653 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f223 (G.c ruw.v2) (G.c f146) (G.d f359) f277
  have f662 : G.Pos (G.R b) (G.R e) (G.R f) := G.rotP rfl rfl rfl ref.u0
  have f663 : G.Pos e (G.R (G.R u)) b := G.gpq (G.d f590) (G.c ref.u0) (G.c ce.d2) f597 ref.v0
  have f665 : G.Pos (G.R e) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl ref.v0
  have f666 : G.Pos (G.R b) (G.R e) f := G.gpp f662 (G.c ref.v0) (G.c f198) (G.c f217) (G.c ref.v1)
  have f668 : G.Pos f (G.R e) v := G.gpm rfv.v0 (G.d f45) (G.d f666) (G.d befv.u0) (G.d ref.v0)
  have f669 : G.Pos f (G.R e) w := G.gpm rfw.v0 (G.d f45) (G.d f666) (G.d befw.u0) (G.d ref.v0)
  have f671 : G.Pos e (G.R f) (G.R (G.R v)) := G.gpp f411 (G.c rev.u2) (G.c ref.u1) (G.d f444) f388
  have f672 : G.Pos e (G.R f) (G.R (G.R w)) := G.gpp f411 (G.c rew.u2) (G.c ref.u1) (G.d f454) f388
  have f673 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl ref.v1
  have f674 : G.Pos e (G.R w) (G.R (G.R w)) := G.gpq rew.v1 f672 rew.v2 befw.v1 ref.v1
  have f675 : G.Pos (G.R f) (G.R e) f := G.gpn (G.d f217) (G.c qef.t2) (G.d qef.t1) (G.d f662) (G.d ref.v1)
  have f677 : G.Pos (G.R e) (G.R (G.R b)) f := G.rotP rfl rfl (G.cube f).symm ref.v2
  have f678 : G.Pos (G.R (G.R f)) e (G.R (G.R u)) := G.gpp (G.d ref.v2) (G.c f331) (G.c f433) (G.d f609) (G.d f466)
  have f684 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl qef.t2
  have f685 : G.Pos e (G.R e) (G.R (G.R v)) := G.gpq qef.t2 (G.d f444) f671 (G.d f394) f411
  have f686 : G.Pos e (G.R e) (G.R (G.R w)) := G.gpq qef.t2 (G.d f454) f672 (G.d f394) f411
  have f688 : G.Pos (G.R e) (G.R (G.R b)) e := G.gpp f677 (G.d qef.t2) f665 (G.c f45) (G.c f675)
  have f691 : G.Pos (G.R v) (G.R e) (G.R f) := G.rotP rfl rfl rfl befv.u0
  have f694 : G.Pos (G.R e) (G.R (G.R v)) (G.R (G.R f)) := G.rotP rfl rfl rfl befv.v1
  have f700 : G.Pos (G.R e) (G.R (G.R w)) (G.R (G.R f)) := G.rotP rfl rfl rfl befw.v1
  have f703 : G.Pos (G.R e) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rev.v0
  have f705 : G.Pos (G.R b) (G.R e) (G.R (G.R v)) := G.rotP rfl rfl rfl rev.u1
  have f706 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rev.v1
  have f707 : G.Pos (G.R b) (G.R e) v := G.rotP rfl rfl (G.cube v).symm rev.u2
  have f710 : G.Pos (G.R (G.R v)) (G.R v) (G.R e) := G.gpq (G.c f438) (G.d f705) (G.d f685) (G.d f528) (G.d rev.v2)
  have f711 : G.Pos G.O (G.R v) (G.R e) := G.rotP G.RO.symm rfl rfl qev.o1
  have f713 : G.Pos (G.R v) (G.R e) b := G.gpp (G.c f711) (G.d rev.u1) (G.c qev.t2) (G.c f152) (G.d qev.o2)
  have f718 : G.Pos (G.R e) (G.R (G.R b)) (G.R a) := G.gpp f688 (G.c f442) f703 (G.d f42) (G.d qev.t2)
  have f721 : G.Pos (G.R e) (G.R (G.R u)) b := G.gpn (G.c f713) f595 (G.c f43) (G.d f600) (G.d qev.t2)
  have f722 : G.Pos (G.R e) b (G.R f) := G.gpp (G.c f43) (G.c f691) (G.c f713) (G.d qef.t2) (G.d qev.t2)
  have f724 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R b)) := G.gpn f703 f595 f688 (G.d f600) (G.d qev.t2)
  have f727 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R v)) := G.gpn (G.d f710) f595 (G.c f685) (G.d f600) (G.d qev.t2)
  have f732 : G.Pos v (G.R w) (G.R e) := G.gpq (G.d bevw.v0) (G.d f707) (G.d f47) (G.d f552) (G.d rev.v0)
  have f733 : G.Pos (G.R w) (G.R e) b := G.gpp (G.c f732) (G.d rew.u1) (G.c qew.t2) (G.d rvw.u1) (G.c bevw.v0)
  have f737 : G.Pos (G.R e) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl bevw.v1
  have f739 : G.Pos (G.R e) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rew.v0
  have f740 : G.Pos (G.R b) (G.R (G.R a)) w := G.gpp f273 (G.c rew.v0) f161 f651 f590
  have f741 : G.Pos (G.R b) (G.R e) (G.R (G.R w)) := G.rotP rfl rfl rfl rew.u1
  have f742 : G.Pos (G.R w) (G.R b) (G.R (G.R w)) := G.gpn (G.c f674) (G.d f121) f650 (G.d rew.v1) (G.d rew.u1)
  have f744 : G.Pos (G.R b) (G.R e) w := G.rotP rfl rfl (G.cube w).symm rew.u2
  have f747 : G.Pos (G.R (G.R w)) (G.R w) (G.R e) := G.gpq (G.d f674) (G.d f741) (G.d f686) (G.d f742) (G.d rew.v2)
  have f751 : G.Pos (G.R w) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f453 (G.c f674) (G.c f407) (G.c f747) (G.c qew.t2)
  have f759 : G.Pos (G.R f) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rfv.v0
  have f760 : G.Pos v (G.R b) u := G.gpq (G.d rfv.v0) (G.c buev.u1) (G.c bufv.u0) (G.d f707) (G.d f668)
  have f762 : G.Pos (G.R f) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rfv.v1
  have f765 : G.Pos (G.R f) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rfv.v2
  have f768 : G.Pos G.O (G.R v) (G.R f) := G.rotP G.RO.symm rfl rfl qfv.o1
  have f770 : G.Pos (G.R v) (G.R f) b := G.gpp (G.c f768) (G.d rfv.u1) (G.c qfv.t2) (G.c f152) (G.d qfv.o2)
  have f771 : G.Pos (G.R v) (G.R f) v := G.gpp (G.c f768) (G.d qfv.t1) (G.c qfv.t2) (G.d nv) (G.d qfv.o2)
  have f777 : G.Pos (G.R f) (G.R (G.R u)) b := G.gpn (G.c f770) f616 (G.c f52) (G.d f617) (G.d qfv.t2)
  have f778 : G.Pos (G.R f) (G.R (G.R b)) f := G.gpp f765 (G.d qfv.t2) f759 (G.c f55) (G.c f771)
  have f780 : G.Pos (G.R f) (G.R (G.R b)) e := G.gpp f778 (G.d befv.v1) f759 (G.d qef.t1) (G.d qfv.t2)
  have f791 : G.Pos (G.R f) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rfw.v0
  have f792 : G.Pos w (G.R b) u := G.gpq (G.d rfw.v0) (G.c buew.u1) (G.c bufw.u0) (G.d f744) (G.d f669)
  have f802 : G.Pos (G.R f) (G.R (G.R b)) (G.R a) := G.gpp f778 (G.c f510) f791 (G.d f51) (G.d qfw.t2)
  have f811 : G.Pos (G.R v) (G.R b) (G.R w) := G.rotP rfl rfl rfl rvw.u0
  have f813 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R w)) := G.rotP rfl rfl rfl rvw.v1
  have f817 : G.Pos G.O (G.R w) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qvw.o2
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
  have f846 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f81 (G.d f58) (G.c f71) (G.c f13) (G.c f62)
  have f847 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f13) (G.d hab.t2) f846 (G.d nb) (G.d f58)
  have f848 : G.Pos (G.R b) (G.R (G.R b)) (G.R u) := G.gpp (G.c f13) (G.c f86) f846 f163 (G.d f58)
  have f849 : G.Pos (G.R b) (G.R (G.R b)) (G.R v) := G.gpp (G.c f13) (G.c f110) f846 f164 (G.d f58)
  have f850 : G.Pos (G.R b) (G.R (G.R b)) (G.R w) := G.gpp (G.c f13) (G.c f118) f846 f165 (G.d f58)
  have f851 : G.Pos (G.R b) (G.R (G.R b)) d := G.gpp (G.c f13) (G.c f64) f846 (G.d f68) (G.d f58)
  have f852 : G.Pos (G.R b) (G.R d) G.O := G.gpp f145 (G.d f58) (G.c f228) (G.c f13) f846
  have f858 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R u)) := G.gpp f223 (G.c f18) f276 f287 (G.c f274)
  have f859 : G.Pos (G.R (G.R u)) G.O (G.R b) := G.gpp (G.d f18) (G.d f236) (G.d f275) (G.d f585) (G.d f287)
  have f861 : G.Pos (G.R (G.R v)) G.O (G.R b) := G.gpp (G.d f21) (G.d f519) (G.d f534) (G.d f528) (G.d f541)
  have f864 : G.Pos (G.R (G.R w)) G.O (G.R b) := G.gpp (G.d f26) (G.d f566) (G.d f574) (G.d f742) (G.d f576)
  have f867 : G.Pos (G.R w) (G.R (G.R v)) b := G.gpp (G.c f817) (G.d ruw.v1) (G.c f374) (G.c f153) f31
  have f869 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f289 (G.c f226) f414 (G.c f33) (G.c f275)
  have f870 : G.Pos (G.R d) (G.R (G.R d)) d := G.gpp (G.c f33) (G.d f142) f869 (G.d nd) (G.c f226)
  have f871 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f416 (G.c f33) f308 f289 (G.c f275)
  have f872 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f289 (G.c f852) (G.c f236) (G.c f33) (G.c f275)
  have f878 : G.Pos u (G.R b) (G.R (G.R a)) := G.gpq (G.d rdu.v0) (G.d f299) (G.d f134) (G.d f270) (G.d f39)
  have f888 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f58
  have f889 : G.Pos (G.R b) (G.R (G.R u)) b := G.gpp (G.d f859) (G.d hab.t2) f272 (G.d nb) (G.d f58)
  have f890 : G.Pos (G.R b) (G.R (G.R v)) b := G.gpp (G.d f861) (G.d hab.t2) f531 (G.d nb) (G.d f58)
  have f891 : G.Pos (G.R b) (G.R (G.R w)) b := G.gpp (G.d f864) (G.d hab.t2) f571 (G.d nb) (G.d f58)
  have f895 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f62
  have f896 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f888) (G.d f71) (G.c f81) (G.d f0) (G.d f62)
  have f897 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R u) := G.gpp (G.c f888) (G.c f158) (G.c f81) (G.c f276) (G.d f62)
  have f901 : G.Pos b (G.R b) u := G.gpq hab.t2 (G.c ruv.u2) (G.d f67) (G.d f890) f126
  have f902 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f71
  have f903 : G.Pos (G.R a) (G.R u) (G.R (G.R b)) := G.gpq f86 (G.d f896) (G.d f846) f104 f71
  have f904 : G.Pos (G.R a) (G.R v) (G.R (G.R b)) := G.gpq f110 (G.d f896) (G.d f846) f115 f71
  have f906 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f902 (G.d f71) (G.c f81) (G.c f168) f896
  have f907 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f168) (G.c f158) f906 (G.d f104) (G.d f71)
  have f908 : G.Pos (G.R (G.R a)) a (G.R v) := G.gpp (G.c f168) (G.c f159) f906 (G.d f115) (G.d f71)
  have f909 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f168) (G.c f160) f906 (G.d f120) (G.d f71)
  have f910 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f168) (G.c f122) f906 (G.d f167) (G.d f71)
  have f911 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f168) (G.c f175) f906 (G.d f199) (G.d f71)
  have f912 : G.Pos (G.R (G.R a)) a (G.R f) := G.gpp (G.c f168) (G.c f209) f906 (G.d f218) (G.d f71)
  have f913 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f122 (G.c f232) (G.c f71) (G.d f872) (G.c f228)
  have f914 : G.Pos b (G.R b) v := G.gpq hab.t2 (G.c rvw.u2) f79 (G.d f891) f128
  have f915 : G.Pos v w (G.R b) := G.gpq rvw.u0 (G.d f82) (G.d f914) (G.d lvw.v0) (G.d f79)
  have f916 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f81
  have f917 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R b)) := G.gpq f273 f193 f81 f586 f175
  have f918 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f895) (G.d f81) (G.c f902) (G.d f13) (G.d f888)
  have f919 : G.Pos (G.R (G.R b)) (G.R (G.R u)) (G.R (G.R a)) := G.gpq (G.d f917) (G.d f415) (G.d f81) (G.c f260) (G.d f145)
  have f921 : G.Pos (G.R b) (G.R (G.R b)) v := G.gpp (G.d f918) (G.c f82) f846 (G.d f73) (G.c f63)
  have f922 : G.Pos (G.R b) (G.R (G.R b)) w := G.gpp f921 (G.c f83) f846 (G.d f915) (G.c f82)
  have f923 : G.Pos v (G.R a) (G.R (G.R b)) := G.gpq (G.d f79) (G.d f921) (G.d cv.c3) (G.d f82) (G.d f914)
  have f925 : G.Pos v (G.R v) (G.R (G.R b)) := G.gpq f23 (G.d f921) f923 (G.d f521) (G.d f82)
  have f930 : G.Pos (G.R a) (G.R (G.R b)) w := G.gpq (G.d f846) (G.c lvw.v0) f83 (G.c f923) f82
  have f931 : G.Pos w b (G.R b) := G.gpp (G.d f80) (G.d f922) (G.d cw.c3) (G.d f83) (G.d f930)
  have f932 : G.Pos w (G.R u) (G.R (G.R b)) := G.gpq luw.v1 (G.d f922) (G.d f930) (G.d f250) (G.d f83)
  have f937 : G.Pos (G.R a) (G.R (G.R b)) b := G.gpq (G.d f896) (G.c f79) f84 (G.c f923) f177
  have f939 : G.Pos (G.R u) (G.R v) (G.R (G.R b)) := G.gpm (G.d f848) f241 (G.d f194) (G.c f903) (G.d f86)
  have f941 : G.Pos (G.R u) (G.R (G.R b)) d := G.gpn (G.d rdu.v1) (G.c f903) (G.d f139) (G.d f848) (G.d f86)
  have f942 : G.Pos a (G.R v) (G.R (G.R b)) := G.gpq (G.d f87) (G.c f918) (G.c f916) (G.c f155) (G.d f14)
  have f943 : G.Pos a u (G.R (G.R b)) := G.gpq cu.c1 f942 (G.c f916) (G.d f95) (G.d f87)
  have f944 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f112) f942 (G.c f916) (G.d f237) (G.d f87)
  have f945 : G.Pos a v (G.R (G.R b)) := G.gpq cv.c1 f942 (G.c f916) (G.d f22) (G.d f87)
  have f946 : G.Pos a w (G.R (G.R b)) := G.gpq cw.c1 f942 (G.c f916) lvw.u1 (G.d f87)
  have f947 : G.Pos a d (G.R (G.R b)) := G.gpq f59 f942 (G.c f916) (G.d f170) (G.d f87)
  have f950 : G.Pos b (G.R v) (G.R (G.R b)) := G.gpp (G.c f117) (G.d f916) f87 (G.d f847) f14
  have f951 : G.Pos b (G.R u) (G.R (G.R b)) := G.gpp ruv.v1 (G.d f916) f112 f950 f87
  have f952 : G.Pos b d (G.R (G.R b)) := G.gpp rdv.u1 (G.d f916) (G.c f59) f950 f87
  have f955 : G.Pos (G.R v) (G.R (G.R b)) u := G.gpp (G.c f942) (G.d ruv.u1) (G.c f950) (G.c f95) (G.c f87)
  have f956 : G.Pos (G.R v) (G.R d) a := G.gpp (G.d f518) (G.c f87) f523 (G.c f942) (G.c f950)
  have f957 : G.Pos (G.R v) (G.R e) a := G.gpp (G.d f703) (G.c f87) f713 (G.c f942) (G.c f950)
  have f958 : G.Pos (G.R v) (G.R f) a := G.gpp (G.d f759) (G.c f87) f770 (G.c f942) (G.c f950)
  have f961 : G.Pos (G.R v) (G.R (G.R u)) a := G.gpp f600 (G.c f87) f637 f957 f713
  have f962 : G.Pos a (G.R w) (G.R (G.R b)) := G.gpq (G.d f89) (G.c f918) (G.c f916) (G.c f156) (G.d f14)
  have f963 : G.Pos b (G.R w) (G.R (G.R b)) := G.gpp (G.c f121) (G.d f916) f89 (G.d f847) f14
  have f964 : G.Pos b (G.R w) w := G.gpp (G.c f121) (G.c cw.c1) f89 (G.c f931) f14
  have f968 : G.Pos (G.R w) (G.R e) a := G.gpp (G.d f739) (G.c f89) f733 (G.c f962) (G.c f963)
  have f972 : G.Pos (G.R w) (G.R (G.R u)) a := G.gpp f604 (G.c f89) f649 f968 f733
  have f973 : G.Pos (G.R e) (G.R (G.R u)) a := G.gpn (G.c f957) f721 (G.c f91) (G.d f600) (G.c f713)
  have f974 : G.Pos (G.R e) (G.R d) a := G.gpp f312 (G.c f91) f393 f973 f721
  have f975 : G.Pos (G.R e) a (G.R f) := G.gpp (G.c f91) (G.c f691) (G.c f957) f722 (G.c f713)
  have f976 : G.Pos (G.R f) (G.R e) u := G.gpp (G.d f975) (G.d ruf.u1) (G.d f722) (G.c f102) (G.c f93)
  have f977 : G.Pos (G.R f) (G.R (G.R u)) a := G.gpn (G.c f958) f777 (G.c f93) (G.d f617) (G.c f770)
  have f978 : G.Pos (G.R f) (G.R d) a := G.gpp f324 (G.c f93) f467 f977 f777
  have f979 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq cu.c2 f942 f943 (G.d f202) (G.d f95)
  have f980 : G.Pos a u (G.R (G.R a)) := G.gpp (G.d f95) (G.d f902) f943 (G.c f908) f942
  have f981 : G.Pos a d (G.R (G.R a)) := G.gpq ldu.u0 (G.c f908) f980 (G.d f170) (G.d f95)
  have f982 : G.Pos a (G.R u) (G.R d) := G.gpq (G.d f19) (G.d f956) ldu.u1 (G.d f237) (G.d f95)
  have f983 : G.Pos a u (G.R (G.R u)) := G.gpq luv.u0 (G.d f961) luv.u2 (G.d f95) (G.d f22)
  have f985 : G.Pos u (G.R a) (G.R (G.R b)) := G.gpp f105 (G.c f943) (G.c cu.c2) (G.d f955) f95
  have f986 : G.Pos u (G.R u) (G.R (G.R b)) := G.gpp (G.d f251) (G.c f943) f19 (G.d f955) f95
  have f988 : G.Pos (G.R v) (G.R (G.R u)) u := G.gpp f961 (G.d f105) f357 (G.c f95) (G.c f202)
  have f989 : G.Pos u e (G.R (G.R b)) := G.gpq rue.u0 (G.d f955) (G.d cu.c3) f96 ruv.u1
  have f990 : G.Pos u e (G.R d) := G.gpp f96 (G.d f271) f989 (G.d f355) (G.d f955)
  have f991 : G.Pos (G.R v) (G.R (G.R b)) e := G.gpp f955 (G.c f178) (G.c f904) (G.d f96) (G.d f105)
  have f992 : G.Pos (G.R v) (G.R w) (G.R (G.R b)) := G.gpn f991 f340 f955 (G.d bevw.v1) (G.d f96)
  have f999 : G.Pos u f (G.R (G.R b)) := G.gpq ruf.u0 (G.d f955) (G.d cu.c3) f97 ruv.u1
  have f1000 : G.Pos u f (G.R d) := G.gpp f97 (G.d f271) f999 (G.d f355) (G.d f955)
  have f1001 : G.Pos u (G.R v) (G.R (G.R e)) := G.gpq f97 (G.d f320) buef.u2 (G.d f355) f1000
  have f1002 : G.Pos u e (G.R (G.R e)) := G.gpq buef.u0 f1001 buef.u2 f96 f97
  have f1019 : G.Pos a (G.R a) (G.R (G.R u)) := G.gpq cu.c2 (G.d f972) f983 (G.d f203) (G.d f98)
  have f1020 : G.Pos a (G.R u) (G.R (G.R u)) := G.gpq (G.d f19) (G.d f972) f983 (G.d f238) (G.d f98)
  have f1022 : G.Pos u (G.R w) (G.R (G.R e)) := G.gpq f99 (G.d f320) f1002 (G.d f376) f990
  have f1036 : G.Pos u (G.R (G.R e)) a := G.gpm f98 buef.u2 f1022 (G.d luf.u0) f100
  have f1037 : G.Pos u (G.R a) (G.R (G.R e)) := G.gpq (G.d luf.v0) f1022 buef.u2 f106 f100
  have f1038 : G.Pos u (G.R u) (G.R (G.R e)) := G.gpq quf.t1 f1022 buef.u2 (G.d f252) f100
  have f1040 : G.Pos a (G.R e) (G.R (G.R b)) := G.gpq (G.d f101) (G.d f902) f943 (G.c f911) f980
  have f1041 : G.Pos a (G.R f) (G.R (G.R b)) := G.gpq (G.d f102) f1040 f943 (G.c f975) (G.d f101)
  have f1042 : G.Pos u (G.R e) (G.R (G.R b)) := G.gpp (G.d f319) (G.c f943) f101 (G.d f271) (G.c ldu.u1)
  have f1043 : G.Pos u (G.R f) (G.R (G.R b)) := G.gpp (G.d f976) (G.c f943) f102 f1042 f101
  have f1044 : G.Pos u (G.R e) (G.R (G.R e)) := G.gpp (G.d f319) f1036 f101 (G.d f320) (G.c ldu.u1)
  have f1045 : G.Pos u (G.R f) (G.R (G.R e)) := G.gpp (G.d f976) f1036 f102 f1044 f101
  have f1046 : G.Pos (G.R e) (G.R (G.R u)) u := G.gpp f973 (G.d f107) f321 (G.c f101) (G.c f205)
  have f1047 : G.Pos u (G.R f) (G.R (G.R u)) := G.gpp (G.d f976) (G.c f983) f102 (G.d f1046) f101
  have f1051 : G.Pos (G.R f) u (G.R b) := G.gpq (G.c f1043) (G.d ref.v1) (G.c f215) (G.d f103) f780
  have f1055 : G.Pos (G.R (G.R a)) (G.R (G.R u)) a := G.rotP rfl rfl (G.cube a).symm f104
  have f1056 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R a) := G.gpp f1055 (G.d f104) (G.c f858) (G.c f168) f907
  have f1057 : G.Pos (G.R a) (G.R (G.R u)) u := G.gpq (G.d f357) (G.d cu.c2) (G.c f105) (G.c f1019) f202
  have f1058 : G.Pos u d (G.R (G.R u)) := G.gpq ldu.v0 (G.d f988) (G.d f1057) (G.d bduv.v0) f105
  have f1072 : G.Pos u (G.R b) (G.R (G.R b)) := G.gpq (G.d f78) f1043 f985 (G.c f1051) f108
  have f1073 : G.Pos u (G.R b) (G.R (G.R u)) := G.gpq (G.d f78) f1047 (G.d f1057) (G.c f1051) f108
  have f1074 : G.Pos u (G.R b) (G.R (G.R e)) := G.gpq (G.d f78) f1045 f1037 (G.c f1051) f108
  have f1076 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl f110
  have f1077 : G.Pos a v (G.R (G.R a)) := G.gpp f111 (G.d f902) f945 (G.c f909) f962
  have f1078 : G.Pos a e (G.R (G.R a)) := G.gpq lev.u0 (G.c f909) f1077 (G.d f207) f111
  have f1080 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f112) (G.d f902) (G.c f916) (G.c f907) f944
  have f1081 : G.Pos a w (G.R (G.R a)) := G.gpq cw.c1 (G.c f907) f1080 luw.u1 (G.d f112)
  have f1082 : G.Pos a b (G.R d) := G.gpp (G.d f112) (G.c f910) f1080 f982 (G.c f907)
  have f1087 : G.Pos v (G.R (G.R b)) u := G.gpm f24 (G.d cv.c3) f925 (G.d ruv.u0) (G.d f113)
  have f1088 : G.Pos v w (G.R (G.R b)) := G.gpq rvw.u0 f925 (G.d cv.c3) qvw.t1 (G.d f113)
  have f1089 : G.Pos v b (G.R d) := G.gpp (G.d f113) (G.d f530) (G.d cv.c3) (G.d f537) f925
  have f1090 : G.Pos v (G.R d) u := G.gpm f24 f1089 (G.d f537) (G.d ruv.u0) (G.d f113)
  have f1091 : G.Pos v w (G.R d) := G.gpq rvw.u0 (G.d f537) f1089 qvw.t1 (G.d f113)
  have f1098 : G.Pos u (G.R w) (G.R (G.R f)) := G.gpq (G.d f114) (G.d f335) bufv.u2 (G.d f376) (G.d f1090)
  have f1099 : G.Pos u e (G.R (G.R f)) := G.gpq buev.u0 f1098 bufv.u2 f99 (G.d f114)
  have f1102 : G.Pos (G.R (G.R a)) (G.R (G.R v)) a := G.rotP rfl rfl (G.cube a).symm f115
  have f1103 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R a) := G.gpp f1102 (G.d f115) (G.c f547) (G.c f168) f908
  have f1111 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R v)) := G.rotP rfl rfl rfl f117
  have f1112 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl f118
  have f1115 : G.Pos b (G.R d) u := G.gpq (G.d f277) (G.c ruv.u0) f119 (G.c f1089) ruv.v0
  have f1116 : G.Pos u w (G.R (G.R b)) := G.gpq ruw.u0 f986 (G.d cu.c3) quw.t1 (G.d f119)
  have f1117 : G.Pos u (G.R u) (G.R (G.R v)) := G.gpq (G.d f119) (G.d f356) ruv.u2 (G.d f278) (G.d f1115)
  have f1118 : G.Pos u e (G.R (G.R v)) := G.gpq rue.u0 f1117 ruv.u2 que.t1 (G.d f119)
  have f1120 : G.Pos u w (G.R d) := G.gpq ruw.u0 (G.d f278) (G.d f1115) quw.t1 (G.d f119)
  have f1121 : G.Pos u (G.R u) (G.R (G.R f)) := G.gpq (G.d f119) f1098 ruf.u2 (G.d f252) ruw.u1
  have f1122 : G.Pos u (G.R u) (G.R (G.R w)) := G.gpq (G.d f119) (G.d f377) ruw.u2 (G.d f278) (G.d f1115)
  have f1123 : G.Pos u e (G.R (G.R w)) := G.gpq rue.u0 f1122 ruw.u2 que.t1 (G.d f119)
  have f1126 : G.Pos (G.R u) (G.R (G.R v)) v := G.gpp (G.c f1117) (G.c ruv.v0) (G.c ruv.v2) (G.d quv.t1) (G.c f119)
  have f1135 : G.Pos (G.R (G.R a)) (G.R (G.R w)) a := G.rotP rfl rfl (G.cube a).symm f120
  have f1136 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R a) := G.gpp f1135 (G.d f120) (G.c f751) (G.c f168) f909
  have f1138 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R w)) := G.rotP rfl rfl rfl f121
  have f1139 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f122
  have f1140 : G.Pos (G.R b) (G.R d) a := G.gpq f122 (G.d f918) (G.d f906) f145 f81
  have f1141 : G.Pos (G.R a) (G.R (G.R b)) d := G.gpq (G.d f896) (G.d cd.d3) f123 (G.c f979) f168
  have f1143 : G.Pos (G.R (G.R a)) (G.R (G.R b)) d := G.gpp f902 (G.c f123) f896 (G.d f981) (G.c f168)
  have f1144 : G.Pos (G.R (G.R a)) (G.R (G.R u)) d := G.gpp f1055 (G.c f123) f1056 (G.d f981) (G.c f168)
  have f1145 : G.Pos (G.R (G.R a)) (G.R (G.R v)) d := G.gpp f1102 (G.c f123) f1103 (G.d f981) (G.c f168)
  have f1146 : G.Pos (G.R (G.R a)) (G.R (G.R w)) d := G.gpp f1135 (G.c f123) f1136 (G.d f981) (G.c f168)
  have f1150 : G.Pos (G.R (G.R v)) u (G.R a) := G.gpp (G.d ruv.u2) (G.c f632) (G.d f1117) (G.d f126) (G.d ruv.v2)
  have f1151 : G.Pos (G.R (G.R v)) b (G.R d) := G.gpq (G.d ruv.u2) (G.c f581) (G.c f356) (G.d f126) f1150
  have f1155 : G.Pos (G.R (G.R w)) u (G.R a) := G.gpp (G.d ruw.u2) (G.c f652) (G.d f1122) (G.d f128) (G.d ruw.v2)
  have f1163 : G.Pos (G.R (G.R e)) b (G.R d) := G.gpq (G.d rue.u2) (G.c f485) (G.c f320) (G.d f130) (G.d f1037)
  have f1168 : G.Pos (G.R (G.R f)) u (G.R a) := G.gpp (G.d ruf.u2) (G.d f561) (G.d f1121) (G.d f132) (G.d ruf.v2)
  have f1169 : G.Pos (G.R (G.R f)) b (G.R d) := G.gpq (G.d ruf.u2) (G.c f548) (G.c f335) (G.d f132) f1168
  have f1170 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f902 (G.d f133) f1143 (G.d f1080) (G.d f981)
  have f1171 : G.Pos (G.R (G.R a)) (G.R (G.R u)) b := G.gpp f1055 (G.d f133) f1144 (G.d f1080) (G.d f981)
  have f1172 : G.Pos (G.R (G.R a)) (G.R (G.R v)) b := G.gpp f1102 (G.d f133) f1145 (G.d f1080) (G.d f981)
  have f1173 : G.Pos (G.R (G.R a)) (G.R (G.R w)) b := G.gpp f1135 (G.d f133) f1146 (G.d f1080) (G.d f981)
  have f1176 : G.Pos (G.R (G.R a)) (G.R (G.R u)) e := G.gpp f1171 (G.c f137) f1144 (G.d f149) (G.d f133)
  have f1182 : G.Pos b (G.R (G.R a)) u := G.gpq f133 cu.c3 rdu.u0 (G.d f1170) f952
  have f1183 : G.Pos b (G.R (G.R a)) v := G.gpq f133 cv.c3 rdv.u0 (G.d f1170) f952
  have f1184 : G.Pos b (G.R (G.R a)) w := G.gpq f133 cw.c3 rdw.u0 (G.d f1170) f952
  have f1185 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpq (G.d f34) (G.d f1170) f952 (G.d f298) f133
  have f1186 : G.Pos b (G.R d) (G.R (G.R u)) := G.gpq (G.d f34) (G.d f1171) rdu.u2 (G.d f298) f133
  have f1188 : G.Pos (G.R (G.R a)) (G.R (G.R b)) u := G.gpp f902 (G.c f134) f1143 (G.d f980) (G.d f981)
  have f1189 : G.Pos (G.R (G.R a)) (G.R (G.R u)) u := G.gpp f1055 (G.c f134) f1144 (G.d f980) (G.d f981)
  have f1190 : G.Pos (G.R (G.R a)) (G.R (G.R v)) u := G.gpp f1102 (G.c f134) f1145 (G.d f980) (G.d f981)
  have f1191 : G.Pos (G.R (G.R a)) (G.R (G.R w)) u := G.gpp f1135 (G.c f134) f1146 (G.d f980) (G.d f981)
  have f1194 : G.Pos u d (G.R (G.R v)) := G.gpq ldu.v0 (G.d f1190) (G.c f1150) (G.d f134) (G.d f200)
  have f1195 : G.Pos u d (G.R (G.R w)) := G.gpq ldu.v0 (G.d f1191) (G.c f1155) (G.d f134) (G.d f200)
  have f1196 : G.Pos u v (G.R (G.R a)) := G.gpq ruv.u0 (G.d f134) (G.d f1182) (G.d bduv.u0) (G.d rdu.u0)
  have f1198 : G.Pos u (G.R b) (G.R (G.R v)) := G.gpq (G.d rdu.v0) (G.d f1190) f1194 f878 (G.d f134)
  have f1199 : G.Pos u (G.R b) (G.R (G.R w)) := G.gpq (G.d rdu.v0) (G.d f1191) f1195 f878 (G.d f134)
  have f1200 : G.Pos u (G.R d) (G.R (G.R u)) := G.gpq (G.d f39) (G.d f1189) f1058 (G.d f299) (G.d f134)
  have f1207 : G.Pos d (G.R (G.R v)) v := G.gpq (G.d f1145) (G.c bduv.u0) f135 (G.c f1194) f134
  have f1211 : G.Pos d (G.R (G.R w)) w := G.gpq (G.d f1146) (G.c bduw.u0) f136 (G.c f1195) f134
  have f1215 : G.Pos (G.R (G.R a)) (G.R (G.R u)) v := G.gpp f1055 (G.c f135) f1144 (G.d f1077) (G.d f981)
  have f1216 : G.Pos (G.R (G.R a)) (G.R (G.R v)) v := G.gpp f1102 (G.c f135) f1145 (G.d f1077) (G.d f981)
  have f1218 : G.Pos v w (G.R (G.R a)) := G.gpq rvw.u0 (G.d f135) (G.d f1183) (G.d bdvw.u0) (G.d rdv.u0)
  have f1221 : G.Pos v (G.R d) (G.R (G.R u)) := G.gpq (G.d f35) (G.d f1215) bduv.u2 (G.d f300) (G.d f135)
  have f1223 : G.Pos v (G.R d) (G.R (G.R v)) := G.gpq (G.d f35) (G.d f1216) (G.d f1207) (G.d f300) (G.d f135)
  have f1232 : G.Pos (G.R (G.R a)) (G.R (G.R w)) w := G.gpp f1135 (G.c f136) f1146 (G.d f1081) (G.d f981)
  have f1233 : G.Pos w (G.R b) (G.R (G.R w)) := G.gpq (G.d rdw.v0) (G.d f1232) (G.d f1211) (G.d f740) (G.d f136)
  have f1238 : G.Pos w (G.R d) (G.R (G.R w)) := G.gpq (G.d f36) (G.d f1232) (G.d f1211) (G.d f302) (G.d f136)
  have f1247 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f145
  have f1248 : G.Pos (G.R b) (G.R (G.R u)) a := G.gpq f236 (G.d f918) f1140 f917 f145
  have f1249 : G.Pos (G.R b) (G.R (G.R v)) a := G.gpq f519 (G.d f918) f1140 (G.c f1111) f145
  have f1250 : G.Pos (G.R b) (G.R (G.R w)) a := G.gpq f566 (G.d f918) f1140 (G.c f1138) f145
  have f1253 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f918 (G.d f415) (G.c f902) (G.d f145) (G.d f81)
  have f1254 : G.Pos (G.R (G.R b)) a (G.R (G.R u)) := G.gpp f918 (G.c f260) f1253 (G.d f917) (G.d f145)
  have f1255 : G.Pos (G.R (G.R b)) a (G.R (G.R v)) := G.gpp f918 (G.c f527) f1253 f1111 (G.d f145)
  have f1256 : G.Pos (G.R (G.R b)) a (G.R (G.R w)) := G.gpp f918 (G.c f568) f1253 f1138 (G.d f145)
  have f1257 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R u)) := G.gpp (G.c f846) (G.c f260) (G.c f413) (G.d f917) (G.d f145)
  have f1258 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R v)) := G.gpp (G.c f846) (G.c f527) (G.c f413) f1111 (G.d f145)
  have f1259 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R w)) := G.gpp (G.c f846) (G.c f568) (G.c f413) f1138 (G.d f145)
  have f1260 : G.Pos (G.R (G.R b)) b (G.R (G.R u)) := G.gpp (G.c f847) (G.c f260) (G.d f1185) (G.d f917) (G.d f145)
  have f1261 : G.Pos (G.R (G.R b)) b (G.R (G.R v)) := G.gpp (G.c f847) (G.c f527) (G.d f1185) f1111 (G.d f145)
  have f1262 : G.Pos (G.R (G.R b)) b (G.R (G.R w)) := G.gpp (G.c f847) (G.c f568) (G.d f1185) f1138 (G.d f145)
  have f1263 : G.Pos (G.R (G.R b)) u (G.R (G.R u)) := G.gpp (G.d f1072) (G.c f260) (G.c f271) (G.d f917) (G.d f145)
  have f1264 : G.Pos (G.R (G.R b)) u (G.R (G.R v)) := G.gpp (G.d f1072) (G.c f527) (G.c f271) f1111 (G.d f145)
  have f1265 : G.Pos (G.R (G.R b)) u (G.R (G.R w)) := G.gpp (G.d f1072) (G.c f568) (G.c f271) f1138 (G.d f145)
  have f1266 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R u)) := G.gpp (G.c f848) (G.c f260) (G.c f234) (G.d f917) (G.d f145)
  have f1267 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R v)) := G.gpp (G.c f848) (G.c f527) (G.c f234) f1111 (G.d f145)
  have f1268 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R w)) := G.gpp (G.c f848) (G.c f568) (G.c f234) f1138 (G.d f145)
  have f1271 : G.Pos (G.R (G.R b)) w (G.R (G.R u)) := G.gpp (G.c f922) (G.c f260) (G.c f570) (G.d f917) (G.d f145)
  have f1276 : G.Pos (G.R (G.R b)) v (G.R (G.R v)) := G.gpp (G.c f921) (G.c f527) (G.c f530) f1111 (G.d f145)
  have f1278 : G.Pos (G.R (G.R b)) (G.R v) (G.R (G.R v)) := G.gpp (G.c f849) (G.c f527) (G.c f518) f1111 (G.d f145)
  have f1282 : G.Pos (G.R (G.R b)) d (G.R (G.R v)) := G.gpp (G.c f851) (G.c f527) (G.c f309) f1111 (G.d f145)
  have f1286 : G.Pos (G.R (G.R b)) w (G.R (G.R w)) := G.gpp (G.c f922) (G.c f568) (G.c f570) f1138 (G.d f145)
  have f1288 : G.Pos (G.R (G.R b)) d (G.R (G.R w)) := G.gpp (G.c f851) (G.c f568) (G.c f309) f1138 (G.d f145)
  have f1292 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R d)) := G.gpp f260 f872 (G.c f145) f289 (G.c f236)
  have f1293 : G.Pos e (G.R (G.R a)) (G.R (G.R f)) := G.gpp (G.d f1176) (G.c ref.u2) (G.c f149) (G.c f678) f663
  have f1295 : G.Pos a (G.R u) (G.R (G.R v)) := G.gpq (G.d f112) (G.d f1249) (G.d f88) (G.c f154) (G.d f14)
  have f1302 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R a) := G.gpp (G.c f1293) (G.d f71) (G.c f474) (G.c f176) (G.c f161)
  have f1303 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f167
  have f1304 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f1303 (G.d f167) (G.c f871) (G.c f168) f910
  have f1305 : G.Pos a (G.R a) (G.R (G.R v)) := G.gpq hab.t1 (G.d f1102) (G.d f88) (G.d f168) f1080
  have f1306 : G.Pos a (G.R a) (G.R (G.R w)) := G.gpq hab.t1 (G.d f1135) (G.d f90) (G.d f168) f1080
  have f1307 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpp (G.d f168) (G.c f1139) f979 (G.d f1303) (G.d f902)
  have f1308 : G.Pos a (G.R u) (G.R (G.R d)) := G.gpq (G.d f201) (G.d f1303) f1307 (G.c f907) (G.d f168)
  have f1309 : G.Pos a (G.R d) (G.R (G.R u)) := G.gpq (G.d f204) (G.d f1055) f1019 (G.c f910) (G.d f168)
  have f1312 : G.Pos a (G.R d) (G.R (G.R v)) := G.gpq (G.d f204) (G.d f1102) f1305 (G.c f910) (G.d f168)
  have f1313 : G.Pos a (G.R e) (G.R (G.R v)) := G.gpq (G.d f205) (G.d f1102) f1305 (G.c f911) (G.d f168)
  have f1314 : G.Pos a (G.R f) (G.R (G.R v)) := G.gpq (G.d f221) (G.d f1102) f1305 (G.c f912) (G.d f168)
  have f1317 : G.Pos a (G.R d) (G.R (G.R w)) := G.gpq (G.d f204) (G.d f1135) f1306 (G.c f910) (G.d f168)
  have f1321 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f204) (G.d f1303) f1307 (G.c f910) (G.d f168)
  have f1322 : G.Pos a (G.R e) (G.R (G.R d)) := G.gpq (G.d f205) (G.d f1303) f1307 (G.c f911) (G.d f168)
  have f1323 : G.Pos a (G.R f) (G.R (G.R d)) := G.gpq (G.d f221) (G.d f1303) f1307 (G.c f912) (G.d f168)
  have f1326 : G.Pos (G.R a) (G.R (G.R v)) d := G.gpq (G.d f1103) (G.d cd.d3) f123 (G.c f1305) f168
  have f1333 : G.Pos (G.R a) (G.R (G.R d)) d := G.gpq (G.d f1304) (G.d cd.d3) f123 (G.c f1307) f168
  have f1334 : G.Pos (G.R (G.R a)) (G.R (G.R d)) b := G.gpp f1303 (G.c f84) f1304 (G.d f1080) (G.c f168)
  have f1335 : G.Pos (G.R (G.R a)) (G.R (G.R d)) u := G.gpp f1303 (G.c f200) f1304 (G.d f980) (G.c f168)
  have f1337 : G.Pos (G.R (G.R a)) (G.R (G.R d)) v := G.gpp f1303 (G.c f177) f1304 (G.d f1077) (G.c f168)
  have f1342 : G.Pos (G.R (G.R a)) (G.R (G.R d)) e := G.gpp f1303 (G.c f176) f1304 (G.d f1078) (G.c f168)
  have f1345 : G.Pos a d (G.R (G.R v)) := G.gpq f59 f1295 (G.d f88) (G.d f169) (G.d f112)
  have f1347 : G.Pos a d (G.R (G.R d)) := G.gpp (G.d f169) (G.c f1139) f947 f1308 f944
  have f1348 : G.Pos (G.R u) (G.R (G.R d)) d := G.gpp (G.c f1308) (G.d f139) (G.c f224) (G.c f169) (G.c f201)
  have f1349 : G.Pos (G.R u) (G.R (G.R d)) b := G.gpp (G.c f1308) (G.d rdu.u1) f1348 (G.c f112) (G.c f169)
  have f1350 : G.Pos (G.R u) (G.R b) (G.R (G.R d)) := G.gpn f1348 (G.d f154) (G.c f1308) (G.d rdu.v1) (G.c f169)
  have f1353 : G.Pos (G.R u) (G.R v) (G.R (G.R d)) := G.gpn f1348 f237 (G.c f1308) (G.d bduv.v1) (G.c f169)
  have f1360 : G.Pos d (G.R (G.R d)) b := G.gpq (G.d f1348) (G.d f59) (G.c rdu.u1) (G.c f1347) f169
  have f1361 : G.Pos d (G.R b) (G.R (G.R d)) := G.gpp rdu.v1 (G.c f1347) (G.c f75) (G.d f1348) f169
  have f1386 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq f75 f1321 f1347 (G.d f1140) (G.d f172)
  have f1387 : G.Pos (G.R d) (G.R (G.R d)) b := G.gpp (G.c f1321) (G.c f34) f870 (G.d f1082) (G.c f172)
  have f1388 : G.Pos (G.R d) (G.R (G.R d)) u := G.gpp (G.c f1321) (G.c f39) f870 (G.d ldu.u1) (G.c f172)
  have f1389 : G.Pos (G.R d) (G.R (G.R e)) a := G.gpp f314 (G.c f172) f417 (G.c f1309) f310
  have f1390 : G.Pos (G.R d) (G.R (G.R f)) a := G.gpp f331 (G.c f172) f487 (G.c f1309) f310
  have f1412 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f175
  have f1416 : G.Pos e (G.R b) (G.R (G.R d)) := G.gpq (G.d f65) (G.d f1342) lde.v2 (G.d f161) (G.d f176)
  have f1430 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f193
  have f1431 : G.Pos (G.R (G.R b)) (G.R (G.R v)) (G.R (G.R u)) := G.gpq f1111 (G.d f724) (G.d f917) (G.c f706) (G.d f193)
  have f1434 : G.Pos (G.R b) (G.R (G.R d)) u := G.gpp (G.c f1386) (G.c f197) (G.c f1416) (G.d f72) (G.d f76)
  have f1435 : G.Pos (G.R b) (G.R (G.R d)) b := G.gpp f1434 (G.d ce.d2) (G.c f1416) (G.c f901) (G.c f197)
  have f1438 : G.Pos u (G.R (G.R v)) a := G.gpm (G.c f72) f1118 f1198 (G.d lue.u0) (G.d f197)
  have f1439 : G.Pos u (G.R (G.R w)) a := G.gpm (G.c f72) f1123 f1199 (G.d lue.u0) (G.d f197)
  have f1441 : G.Pos u (G.R b) (G.R (G.R f)) := G.gpq (G.d f197) (G.d f335) f1099 (G.d f270) f990
  have f1444 : G.Pos e (G.R (G.R f)) a := G.gpq ref.v2 (G.c lue.u0) (G.c f76) (G.c f1099) f197
  have f1445 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f199
  have f1446 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R a) := G.gpp f1445 (G.d f199) (G.c f421) (G.c f168) f911
  have f1447 : G.Pos (G.R (G.R a)) (G.R (G.R e)) u := G.gpp f1445 (G.c f200) f1446 (G.d f980) (G.c f168)
  have f1448 : G.Pos (G.R (G.R a)) (G.R (G.R e)) b := G.gpp f1447 (G.c f84) f1446 (G.c f1182) (G.c f200)
  have f1449 : G.Pos (G.R (G.R a)) (G.R (G.R e)) v := G.gpp f1447 (G.c f177) f1446 (G.d f1196) (G.c f200)
  have f1454 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpq hab.t1 (G.d f1389) (G.d f92) (G.d f204) f1082
  have f1455 : G.Pos a (G.R a) (G.R (G.R f)) := G.gpq hab.t1 (G.d f1390) (G.d f94) (G.d f204) f1082
  have f1456 : G.Pos a (G.R b) (G.R (G.R e)) := G.gpq (G.d f63) (G.d f1389) f1454 (G.d f1140) (G.d f204)
  have f1457 : G.Pos a (G.R b) (G.R (G.R f)) := G.gpq (G.d f63) (G.d f1390) f1455 (G.d f1140) (G.d f204)
  have f1461 : G.Pos a (G.R v) (G.R (G.R f)) := G.gpq (G.d f202) (G.d f1390) f1455 (G.d f956) (G.d f204)
  have f1464 : G.Pos a (G.R e) (G.R (G.R e)) := G.gpq (G.d f205) (G.d f1389) f1454 (G.d f974) (G.d f204)
  have f1465 : G.Pos a (G.R e) (G.R (G.R f)) := G.gpq (G.d f205) (G.d f1390) f1455 (G.d f974) (G.d f204)
  have f1466 : G.Pos a (G.R f) (G.R (G.R e)) := G.gpq (G.d f221) (G.d f1389) f1454 (G.d f978) (G.d f204)
  have f1467 : G.Pos a (G.R f) (G.R (G.R f)) := G.gpq (G.d f221) (G.d f1390) f1455 (G.d f978) (G.d f204)
  have f1468 : G.Pos (G.R a) (G.R (G.R e)) d := G.gpq (G.d f485) (G.d cd.d3) (G.c f142) (G.c f1454) f204
  have f1469 : G.Pos (G.R a) (G.R (G.R f)) d := G.gpq (G.d f548) (G.d cd.d3) (G.c f142) (G.c f1455) f204
  have f1472 : G.Pos a u (G.R (G.R f)) := G.gpq lue.u0 f1461 (G.d f1444) (G.d f95) (G.d f206)
  have f1480 : G.Pos (G.R (G.R b)) a (G.R (G.R f)) := G.rotP rfl (G.cube a).symm rfl f209
  have f1481 : G.Pos (G.R (G.R b)) (G.R (G.R f)) b := G.rotP rfl rfl (G.cube b).symm f215
  have f1489 : G.Pos (G.R (G.R a)) (G.R (G.R f)) a := G.rotP rfl rfl (G.cube a).symm f218
  have f1490 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl f222
  have f1491 : G.Pos (G.R (G.R u)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f223
  have f1492 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.d f919) (G.c f225) f897 f1490 (G.c f858)
  have f1493 : G.Pos (G.R (G.R d)) (G.R u) (G.R (G.R b)) := G.gpq (G.c f1349) (G.d f1492) (G.c f1247) (G.d f225) (G.c f1334)
  have f1494 : G.Pos (G.R (G.R d)) (G.R b) (G.R (G.R b)) := G.gpq (G.d f1350) (G.d f1492) f1493 (G.d f913) (G.d f225)
  have f1495 : G.Pos (G.R (G.R d)) (G.R v) (G.R (G.R b)) := G.gpq (G.d f1353) (G.d f1492) f1493 (G.d f515) (G.d f225)
  have f1499 : G.Pos b (G.R (G.R u)) (G.R (G.R d)) := G.gpq (G.d f458) (G.d f1247) (G.d f231) (G.c f1260) (G.d f937)
  have f1500 : G.Pos b (G.R (G.R v)) (G.R (G.R d)) := G.gpq f126 (G.d f1247) (G.d f231) (G.c f1261) (G.d f937)
  have f1501 : G.Pos b (G.R (G.R w)) (G.R (G.R d)) := G.gpq f128 (G.d f1247) (G.d f231) (G.c f1262) (G.d f937)
  have f1503 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R b)) := G.gpq (G.c f231) (G.d f1492) (G.c f1247) (G.c f1304) (G.c f1334)
  have f1504 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R u)) := G.gpq (G.c f231) (G.d f1490) (G.d f1499) (G.c f1304) (G.c f1334)
  have f1505 : G.Pos (G.R (G.R d)) d (G.R (G.R b)) := G.gpq (G.c f1360) f1503 (G.c f1247) (G.c f1333) (G.c f231)
  have f1511 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R v)) := G.gpq (G.c f231) (G.d f544) (G.d f1500) (G.c f869) (G.c f1387)
  have f1514 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R w)) := G.gpq (G.c f231) (G.d f577) (G.d f1501) (G.c f869) (G.c f1387)
  have f1517 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R d)) := G.gpp f917 (G.c f232) f272 (G.c f1494) f846
  have f1518 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R d)) := G.gpp (G.c f1111) (G.c f232) f531 (G.c f1494) f846
  have f1519 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R d)) := G.gpp (G.c f1138) (G.c f232) f571 (G.c f1494) f846
  have f1523 : G.Pos (G.R (G.R d)) (G.R u) (G.R (G.R v)) := G.gpq (G.d f224) (G.d f1518) f1511 (G.d f1350) (G.d f232)
  have f1535 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R u)) := G.rotP rfl rfl rfl f233
  have f1536 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R u) := G.gpp f1430 (G.c f234) (G.c f395) (G.d f951) (G.d f1185)
  have f1537 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R u) := G.gpp f1481 (G.c f234) (G.c f469) (G.d f951) (G.d f1185)
  have f1542 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R v) := G.gpp f1536 (G.c f518) (G.c f395) (G.d f939) (G.c f234)
  have f1543 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R v) := G.gpp f1537 (G.c f518) (G.c f469) (G.d f939) (G.c f234)
  have f1544 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R v)) := G.gpp (G.d f1493) (G.c f527) (G.c f1292) f1267 (G.c f234)
  have f1545 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R v)) := G.gpp f1536 (G.c f527) (G.c f395) f1267 (G.c f234)
  have f1546 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R v)) := G.gpp f1537 (G.c f527) (G.c f469) f1267 (G.c f234)
  have f1549 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R w)) := G.gpp (G.d f1493) (G.c f568) (G.c f1292) f1268 (G.c f234)
  have f1550 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R w)) := G.gpp f1536 (G.c f568) (G.c f395) f1268 (G.c f234)
  have f1551 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R w)) := G.gpp f1537 (G.c f568) (G.c f469) f1268 (G.c f234)
  have f1553 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R e)) := G.gpq f287 (G.d f1536) (G.d f311) (G.c f1266) (G.d f234)
  have f1554 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R f)) := G.gpq f287 (G.d f1537) (G.d f323) (G.c f1266) (G.d f234)
  have f1555 : G.Pos (G.R u) (G.R (G.R v)) (G.R (G.R e)) := G.gpq (G.d f338) (G.d f1536) (G.d f311) (G.c f1267) (G.d f234)
  have f1556 : G.Pos (G.R u) (G.R (G.R v)) (G.R (G.R f)) := G.gpq (G.d f338) (G.d f1537) (G.d f323) (G.c f1267) (G.d f234)
  have f1557 : G.Pos (G.R u) (G.R (G.R w)) (G.R (G.R e)) := G.gpq (G.d f359) (G.d f1536) (G.d f311) (G.c f1268) (G.d f234)
  have f1558 : G.Pos (G.R u) (G.R (G.R w)) (G.R (G.R f)) := G.gpq (G.d f359) (G.d f1537) (G.d f323) (G.c f1268) (G.d f234)
  have f1559 : G.Pos (G.R (G.R b)) (G.R (G.R d)) u := G.rotP rfl rfl (G.cube u).symm f236
  have f1560 : G.Pos (G.R (G.R u)) (G.R (G.R v)) a := G.gpn (G.d f1309) (G.c f626) (G.c f1248) (G.d f351) (G.d f236)
  have f1562 : G.Pos (G.R (G.R u)) (G.R (G.R e)) a := G.gpn (G.d f1309) (G.c f587) (G.c f1248) (G.d f314) (G.d f236)
  have f1563 : G.Pos (G.R (G.R u)) (G.R (G.R f)) a := G.gpn (G.d f1309) (G.c f609) (G.c f1248) (G.d f331) (G.d f236)
  have f1564 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R a) := G.gpn (G.c f414) (G.c f626) (G.c f272) (G.d f351) (G.d f236)
  have f1566 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R a) := G.gpn (G.c f414) (G.c f587) (G.c f272) (G.d f314) (G.d f236)
  have f1567 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R a) := G.gpn (G.c f414) (G.c f609) (G.c f272) (G.d f331) (G.d f236)
  have f1568 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R (G.R v)) := G.gpm (G.d f351) (G.d f273) (G.d f416) (G.c f626) (G.d f236)
  have f1570 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R (G.R e)) := G.gpm (G.d f314) (G.d f273) (G.d f416) (G.c f587) (G.d f236)
  have f1571 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R (G.R f)) := G.gpm (G.d f331) (G.d f273) (G.d f416) (G.c f609) (G.d f236)
  have f1572 : G.Pos (G.R (G.R u)) (G.R (G.R v)) b := G.gpn (G.d f1186) (G.c f626) (G.c f889) (G.d f351) (G.d f236)
  have f1574 : G.Pos (G.R (G.R u)) (G.R (G.R e)) b := G.gpn (G.d f1186) (G.c f587) (G.c f889) (G.d f314) (G.d f236)
  have f1576 : G.Pos (G.R (G.R u)) (G.R (G.R v)) u := G.gpn (G.d f1200) (G.c f626) (G.d f1073) (G.d f351) (G.d f236)
  have f1578 : G.Pos (G.R (G.R u)) (G.R (G.R e)) u := G.gpn (G.d f1200) (G.c f587) (G.d f1073) (G.d f314) (G.d f236)
  have f1584 : G.Pos (G.R (G.R u)) (G.R (G.R e)) v := G.gpn (G.d f1221) (G.c f587) (G.c f631) (G.d f314) (G.d f236)
  have f1588 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R d)) := G.gpn (G.c f289) (G.c f626) (G.c f1517) (G.d f351) (G.d f236)
  have f1593 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R d)) := G.gpn (G.c f289) (G.c f648) (G.c f1517) (G.d f373) (G.d f236)
  have f1596 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R d)) := G.gpn (G.c f289) (G.c f587) (G.c f1517) (G.d f314) (G.d f236)
  have f1597 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R d)) := G.gpn (G.c f289) (G.c f609) (G.c f1517) (G.d f331) (G.d f236)
  have f1601 : G.Pos (G.R (G.R d)) b u := G.rotP rfl (G.cube b).symm (G.cube u).symm f260
  have f1609 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R u) := G.gpn (G.c f338) (G.c f813) (G.c f261) (G.d f556) (G.d f519)
  have f1612 : G.Pos (G.R (G.R w)) (G.R v) (G.R (G.R v)) := G.gpq (G.d f610) (G.d f813) (G.c f1609) (G.d f627) (G.c f262)
  have f1623 : G.Pos (G.R (G.R b)) (G.R (G.R d)) v := G.gpp f1559 (G.c f530) (G.c f1292) (G.c f1087) (G.c f271)
  have f1626 : G.Pos u b (G.R (G.R u)) := G.gpp (G.d f1115) (G.c f1263) (G.d cu.c3) f1200 (G.d f271)
  have f1628 : G.Pos u w (G.R (G.R u)) := G.gpp f1120 (G.c f1263) f1116 f1200 (G.d f271)
  have f1630 : G.Pos u v (G.R (G.R v)) := G.gpp (G.d f1090) (G.c f1264) (G.d f1087) (G.d f356) (G.d f271)
  have f1632 : G.Pos u (G.R (G.R v)) (G.R (G.R d)) := G.gpq (G.d f356) (G.d f1559) (G.d f1388) (G.c f1264) (G.d f271)
  have f1633 : G.Pos u w (G.R (G.R w)) := G.gpp f1120 (G.c f1265) f1116 (G.d f377) (G.d f271)
  have f1634 : G.Pos u (G.R (G.R w)) (G.R (G.R d)) := G.gpq (G.d f377) (G.d f1559) (G.d f1388) (G.c f1265) (G.d f271)
  have f1638 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R (G.R d)) := G.gpp (G.c f1568) (G.c f913) (G.c f532) f1490 (G.c f273)
  have f1641 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R (G.R d)) := G.gpp (G.c f1570) (G.c f913) (G.c f400) f1490 (G.c f273)
  have f1642 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R (G.R d)) := G.gpp (G.c f1571) (G.c f913) (G.c f474) f1490 (G.c f273)
  have f1648 : G.Pos (G.R (G.R u)) a b := G.gpp f1491 (G.d f1186) (G.d f1309) (G.c f1499) (G.c f289)
  have f1651 : G.Pos (G.R (G.R d)) a b := G.gpn (G.d f1499) (G.d f1321) (G.c f1387) (G.d f1491) (G.d f289)
  have f1652 : G.Pos (G.R (G.R d)) (G.R (G.R v)) a := G.gpm (G.d f1491) (G.d f544) (G.d f1588) (G.d f1321) (G.d f289)
  have f1653 : G.Pos (G.R (G.R d)) (G.R (G.R w)) a := G.gpm (G.d f1491) (G.d f577) (G.d f1593) (G.d f1321) (G.d f289)
  have f1654 : G.Pos (G.R (G.R d)) (G.R (G.R e)) a := G.gpm (G.d f1491) (G.d f412) (G.d f1596) (G.d f1321) (G.d f289)
  have f1655 : G.Pos (G.R (G.R d)) (G.R (G.R f)) a := G.gpm (G.d f1491) (G.d f484) (G.d f1597) (G.d f1321) (G.d f289)
  have f1656 : G.Pos (G.R (G.R b)) (G.R (G.R e)) d := G.gpp f1430 (G.c f309) (G.c f395) (G.d f952) (G.d f1185)
  have f1657 : G.Pos (G.R (G.R b)) (G.R (G.R f)) d := G.gpp f1481 (G.c f309) (G.c f469) (G.d f952) (G.d f1185)
  have f1659 : G.Pos d (G.R (G.R v)) (G.R (G.R e)) := G.gpq (G.d f550) (G.d f1656) (G.d f417) (G.c f1282) (G.d f309)
  have f1660 : G.Pos d (G.R (G.R v)) (G.R (G.R f)) := G.gpq (G.d f550) (G.d f1657) (G.d f487) (G.c f1282) (G.d f309)
  have f1662 : G.Pos d (G.R (G.R w)) (G.R (G.R e)) := G.gpq (G.d f583) (G.d f1656) (G.d f417) (G.c f1288) (G.d f309)
  have f1663 : G.Pos d (G.R (G.R w)) (G.R (G.R f)) := G.gpq (G.d f583) (G.d f1657) (G.d f487) (G.c f1288) (G.d f309)
  have f1664 : G.Pos (G.R (G.R e)) (G.R (G.R u)) (G.R (G.R v)) := G.gpq (G.d f1553) (G.d f441) (G.d f1555) (G.c f314) (G.c f311)
  have f1668 : G.Pos (G.R (G.R e)) (G.R (G.R d)) u := G.rotP rfl rfl (G.cube u).symm f312
  have f1670 : G.Pos (G.R (G.R e)) (G.R (G.R u)) (G.R (G.R f)) := G.gpq (G.d f594) (G.d f430) (G.d f684) (G.c f314) (G.d f405)
  have f1671 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R u) := G.rotP rfl rfl rfl f319
  have f1672 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R a) := G.gpp f1668 (G.c f485) (G.c f412) (G.d f1037) (G.c f320)
  have f1673 : G.Pos (G.R (G.R e)) (G.R (G.R d)) b := G.gpp f1668 f1163 (G.c f412) (G.d rue.u2) (G.c f320)
  have f1674 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R b) := G.gpp f1668 (G.d f392) (G.c f412) (G.d f1074) (G.c f320)
  have f1685 : G.Pos (G.R (G.R f)) (G.R (G.R u)) (G.R (G.R v)) := G.gpq (G.d f1554) (G.d f499) (G.d f1556) (G.c f331) (G.c f323)
  have f1687 : G.Pos (G.R (G.R f)) (G.R (G.R d)) u := G.rotP rfl rfl (G.cube u).symm f324
  have f1688 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R b)) := G.gpq (G.c f1468) (G.c f1536) (G.c f1656) (G.d f516) (G.c f327)
  have f1689 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R v)) := G.gpq (G.c f1468) (G.d f1555) (G.d f1659) (G.d f516) (G.c f327)
  have f1690 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R w)) := G.gpq (G.c f1468) (G.d f1557) (G.d f1662) (G.d f516) (G.c f327)
  have f1697 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R u) := G.rotP rfl rfl rfl f334
  have f1698 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R a) := G.gpp f1687 (G.c f548) (G.c f484) f1168 (G.c f335)
  have f1699 : G.Pos (G.R (G.R f)) (G.R (G.R d)) b := G.gpp f1687 f1169 (G.c f484) (G.d ruf.u2) (G.c f335)
  have f1700 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R b) := G.gpp f1687 (G.d f466) (G.c f484) (G.d f1441) (G.c f335)
  have f1710 : G.Pos (G.R (G.R v)) (G.R (G.R w)) a := G.gpn (G.d f1312) f1609 (G.d f1295) (G.d f556) (G.c f338)
  have f1711 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R a) := G.gpn (G.c f581) f1609 (G.c f632) (G.d f556) (G.c f338)
  have f1712 : G.Pos (G.R (G.R v)) (G.R (G.R a)) (G.R (G.R w)) := G.gpm (G.d f556) (G.d f633) (G.d f582) f1609 (G.c f338)
  have f1713 : G.Pos (G.R (G.R v)) (G.R (G.R w)) b := G.gpn f1151 f1609 (G.d ruv.v2) (G.d f556) (G.c f338)
  have f1718 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R (G.R d)) := G.gpn (G.c f544) f1609 (G.d f1523) (G.d f556) (G.c f338)
  have f1720 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R (G.R e)) := G.gpn (G.c f441) f1609 (G.c f1555) (G.d f556) (G.c f338)
  have f1722 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R (G.R f)) := G.gpn (G.c f499) f1609 (G.c f1556) (G.d f556) (G.c f338)
  have f1725 : G.Pos (G.R (G.R f)) (G.R a) (G.R (G.R b)) := G.gpq (G.c f1469) (G.c f1537) (G.c f1657) (G.d f561) (G.c f346)
  have f1726 : G.Pos (G.R (G.R f)) (G.R a) (G.R (G.R v)) := G.gpq (G.c f1469) (G.d f1556) (G.d f1660) (G.d f561) (G.c f346)
  have f1727 : G.Pos (G.R (G.R f)) (G.R a) (G.R (G.R w)) := G.gpq (G.c f1469) (G.d f1558) (G.d f1663) (G.d f561) (G.c f346)
  have f1728 : G.Pos (G.R (G.R d)) v u := G.rotP rfl (G.cube v).symm (G.cube u).symm f351
  have f1729 : G.Pos (G.R (G.R v)) (G.R (G.R u)) (G.R (G.R w)) := G.gpq (G.d f727) (G.d f556) (G.d f737) (G.c f351) (G.c f437)
  have f1730 : G.Pos (G.R (G.R v)) a v := G.gpp (G.c f1438) (G.d f1223) (G.d f1312) (G.d f1630) (G.c f356)
  have f1735 : G.Pos w b (G.R (G.R u)) := G.gpp (G.d ruw.v0) (G.c f1271) (G.d cw.c3) (G.d f364) f932
  have f1736 : G.Pos (G.R (G.R d)) w u := G.rotP rfl (G.cube w).symm (G.cube u).symm f373
  have f1738 : G.Pos (G.R (G.R w)) a w := G.gpp (G.c f1439) (G.d f1238) (G.d f1317) (G.d f1633) (G.c f377)
  have f1743 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f385
  have f1744 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R a)) := G.gpq f1412 (G.d f415) (G.c f902) (G.c f395) f1253
  have f1749 : G.Pos (G.R (G.R e)) b (G.R (G.R v)) := G.gpp f1163 (G.c f1545) (G.c f1430) (G.d f441) (G.d f395)
  have f1750 : G.Pos (G.R (G.R e)) b (G.R (G.R w)) := G.gpp f1163 (G.c f1550) (G.c f1430) (G.d f451) (G.d f395)
  have f1767 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f425
  have f1768 : G.Pos (G.R (G.R e)) (G.R (G.R f)) a := G.gpn (G.c f1389) (G.d f1767) (G.c f1654) (G.d f430) (G.c f412)
  have f1769 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R f)) := G.gpm (G.d f430) (G.c f1641) (G.d f486) (G.d f1767) (G.c f412)
  have f1770 : G.Pos (G.R (G.R v)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f436
  have f1771 : G.Pos (G.R (G.R v)) a (G.R (G.R e)) := G.gpp (G.c f1652) (G.c f441) (G.d f1312) f1770 (G.c f544)
  have f1772 : G.Pos (G.R (G.R v)) (G.R (G.R e)) (G.R (G.R a)) := G.gpq f1770 (G.d f582) (G.c f1638) (G.c f441) (G.c f544)
  have f1773 : G.Pos (G.R (G.R e)) (G.R (G.R w)) a := G.gpm (G.d f1771) (G.d f451) (G.d f1720) (G.c f1389) (G.d f441)
  have f1775 : G.Pos (G.R (G.R e)) (G.R (G.R w)) (G.R (G.R d)) := G.gpm (G.d f1770) (G.d f451) (G.d f1720) (G.c f412) (G.d f441)
  have f1776 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f460
  have f1780 : G.Pos (G.R (G.R f)) b (G.R (G.R v)) := G.gpp f1169 (G.c f1546) (G.c f1481) (G.d f499) (G.d f469)
  have f1781 : G.Pos (G.R (G.R f)) b (G.R (G.R w)) := G.gpp f1169 (G.c f1551) (G.c f1481) (G.d f509) (G.d f469)
  have f1791 : G.Pos (G.R (G.R v)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f494
  have f1792 : G.Pos (G.R (G.R v)) a (G.R (G.R f)) := G.gpp (G.c f1652) (G.c f499) (G.d f1312) f1791 (G.c f544)
  have f1794 : G.Pos (G.R (G.R f)) (G.R (G.R w)) a := G.gpm (G.d f1792) (G.d f509) (G.d f1722) (G.c f1390) (G.d f499)
  have f1796 : G.Pos (G.R (G.R f)) (G.R (G.R w)) (G.R (G.R d)) := G.gpm (G.d f1791) (G.d f509) (G.d f1722) (G.c f484) (G.d f499)
  have f1797 : G.Pos b (G.R (G.R v)) v := G.gpq (G.d f525) cv.c3 f113 (G.c f1261) f950
  have f1798 : G.Pos b (G.R (G.R v)) w := G.gpq (G.d f525) cw.c3 rvw.v0 (G.c f1261) f950
  have f1799 : G.Pos (G.R (G.R d)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f527
  have f1801 : G.Pos v w (G.R (G.R v)) := G.gpp f1091 (G.c f1276) f1088 f1223 (G.d f530)
  have f1805 : G.Pos (G.R (G.R d)) w v := G.rotP rfl (G.cube w).symm (G.cube v).symm f556
  have f1806 : G.Pos (G.R (G.R d)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f568
  have f1810 : G.Pos (G.R (G.R b)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f586
  have f1811 : G.Pos (G.R (G.R f)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f596
  have f1812 : G.Pos (G.R (G.R v)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f600
  have f1814 : G.Pos (G.R (G.R b)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f608
  have f1815 : G.Pos (G.R (G.R v)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f617
  have f1817 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f662
  have f1818 : G.Pos (G.R (G.R e)) b (G.R (G.R f)) := G.rotP rfl (G.cube b).symm rfl f665
  have f1821 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R a) := G.gpn f1725 (G.c f684) (G.d f562) (G.d f1817) (G.d f673)
  have f1829 : G.Pos (G.R (G.R v)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f691
  have f1831 : G.Pos (G.R (G.R f)) (G.R (G.R w)) (G.R (G.R e)) := G.gpm (G.d f1829) (G.d f700) (G.d f1722) (G.c f684) (G.d f694)
  have f1833 : G.Pos (G.R (G.R b)) (G.R (G.R e)) v := G.rotP rfl rfl (G.cube v).symm f705
  have f1834 : G.Pos (G.R (G.R e)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f706
  have f1839 : G.Pos (G.R (G.R e)) w v := G.rotP rfl (G.cube w).symm (G.cube v).symm f737
  have f1851 : G.Pos (G.R (G.R v)) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl f811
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
        have f9802 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1307 (G.c f1878) (G.d f168) h (G.d f1303)
        have f9804 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f979 (G.c f1139) f9802 f1307
        have f9808 : G.Pos a (G.R (G.R v)) (G.R (G.R y)) := G.gpm h f1305 (G.d f1652) f9802 f1307
        have f9813 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm h f1454 (G.d f1654) f9802 f1307
        have f9815 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm h f1455 (G.d f1655) f9802 f1307
        have f9895 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f9804) f1855 (G.c f9802) f1853
        have f9897 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R v)) := G.gpq f1854 (G.d f9808) f1861 (G.c f9802) f1853
        have f9899 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R e)) := G.gpq f1854 (G.d f9813) f1870 (G.c f9802) f1853
        have f9912 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f9804) (G.d f1503) (G.d f9895) f1139 (G.d f979)
        have f9914 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f9804) (G.d f1688) (G.d f9895) f1412 (G.d f979)
        have f9916 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f9804) (G.d f1725) (G.d f9895) f1480 (G.d f979)
        have f9917 : G.Pos (G.R (G.R y)) (G.R (G.R a)) (G.R (G.R b)) := G.gpq f1852 (G.d f9804) f1855 (G.d f1878) f1853
        have f9987 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f9808) (G.d f1511) (G.d f9897) (G.c f1652) (G.d f1305)
        have f9989 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f9808) (G.d f1689) (G.d f9897) f1771 (G.d f1305)
        have f9991 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f9808) (G.d f1726) (G.d f9897) f1792 (G.d f1305)
        have f10033 : G.Pos (G.R (G.R e)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f9813) f1672 (G.d f9899) (G.c f1654) (G.d f1454)
        have f10034 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f9899) f1768 (G.c f9813) (G.c f1821) (G.d f1454)
        have f10044 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d h) (G.d f10034) (G.d f9815) (G.c f10033) (G.d f9813)
        have f10272 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp (G.d f9895) (G.c f1076) (G.d f9917) f1258 (G.c f896)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), h, (G.d f1768), (G.c f1771), (G.c f1412), f9813, (G.c f1792), (G.c f1480), f9815, (G.c f1255), f9808, f9804, (G.c f1767), (G.c f1770), (G.c f1743), (G.d f10033), (G.c f1791), (G.c f1776), (G.c f10044), (G.c f1544), (G.d f9987), (G.d f9912), (G.c f1829), (G.c f1817), f10034, (G.c f1545), (G.d f9989), (G.d f9914), (G.c f1546), (G.d f9991), (G.d f9916), (G.d f10272)⟩
      · exact h
    have f1880 : G.Pos (G.R a) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g1879
    have f1881 : G.Pos (G.R (G.R a)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f1880
    have g1882 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := by
      rcases G.gp ma (G.memR (G.memR me)) (G.memR (G.memR my)) (Dis.n02 disae) (Dis.n02 disay) (Dis.n22 disey) with h | h
      · exfalso
        have f9275 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1454 (G.c f1878) (G.d f168) h (G.d f1445)
        have f9276 : G.Pos a (G.R (G.R y)) b := G.gpn (G.d f92) f9275 hab.t1 h f1454
        have f9277 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f979 (G.c f1412) f9275 f1454
        have f9278 : G.Pos a (G.R (G.R y)) u := G.gpn (G.d f1036) f9275 cu.c2 h f1454
        have f9279 : G.Pos a (G.R (G.R y)) v := G.gpn lev.u2 f9275 cv.c2 h f1454
        have f9281 : G.Pos a (G.R (G.R y)) w := G.gpn lew.u2 f9275 cw.c2 h f1454
        have f9298 : G.Pos (G.R (G.R y)) b (G.R (G.R e)) := G.gpq f1856 (G.d h) f1870 (G.c f9276) f1853
        have f9366 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f9277) f1855 (G.c f9275) f1853
        have f9370 : G.Pos b u (G.R (G.R y)) := G.gpq (G.c rue.u2) (G.d f9276) (G.c f9298) (G.c cu.c1) f92
        have f9372 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1673) (G.d f9276) (G.c f9298) (G.d f1651) f92
        have f9380 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.gpp (G.c f9277) (G.d f923) (G.d f9366) (G.d f945) (G.d f979)
        have f9381 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.gpp (G.c f9277) (G.c f930) (G.d f9366) (G.d f946) (G.d f979)
        have f9404 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f9278) ruv.u0 (G.d luv.u0) (G.c f9370) (G.d cu.c1)
        have f9405 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f9278) ruw.u0 (G.d luw.u0) (G.c f9370) (G.d cu.c1)
        have f9406 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldu.u2) (G.c f9370) (G.d f1601) (G.d f9278) (G.d cu.c1)
        have f9421 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpp (G.c f9404) (G.c g1879) (G.c f9279) (G.d f9406) (G.c f9278)
        have f9423 : G.Pos (G.R (G.R y)) w (G.R (G.R d)) := G.gpp (G.c f9405) (G.c g1879) (G.c f9281) (G.d f9406) (G.c f9278)
        have f9427 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d cv.c1) (G.d f9380) (G.d f9279) (G.d cv.c3) (G.c f945)
        have f9428 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f9279) rvw.u0 (G.d lvw.u0) f9427 (G.d cv.c1)
        have f9452 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d cw.c1) (G.d f9381) (G.d f9281) (G.d cw.c3) (G.c f946)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨f9276, f9281, f9279, f9278, g1879, cw.c1, cv.c1, cu.c1, (G.c f1651), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f9452), (G.c f9427), (G.d f9370), (G.d f9372), (G.c f9428), (G.c f9405), f9423, (G.c f9404), f9421, (G.d f9406), (G.c rvw.u0), (G.c ruw.u0), (G.c f1806), (G.c ruv.u0), (G.c f1799), (G.c f1601), (G.c buvw.u0), (G.c f1805), (G.c f1736), (G.c f1728)⟩
      · exact h
    have f1883 : G.Pos (G.R a) y e := G.rotP rfl (G.cube y).symm (G.cube e).symm g1882
    have f1884 : G.Pos a (G.R (G.R y)) (G.R (G.R u)) := G.gpp (G.c f1878) (G.d f1562) g1882 (G.d f1055) (G.d f1445)
    have f1885 : G.Pos (G.R (G.R a)) (G.R y) (G.R e) := G.rotP rfl rfl rfl f1883
    have f1886 : G.Pos (G.R a) y u := G.gpp (G.c h1876) (G.c lue.v0) f1883 (G.d cu.c2) (G.d ce.d3)
    have f1887 : G.Pos (G.R (G.R a)) (G.R y) (G.R u) := G.gpp (G.c f1877) (G.d f247) f1885 (G.d f104) (G.d f199)
    have g1888 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := by
      rcases G.gp ma (G.memR (G.memR mf)) (G.memR (G.memR my)) (Dis.n02 disaf) (Dis.n02 disay) (Dis.n22 disfy) with h | h
      · exfalso
        have f8760 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1455 (G.c f1878) (G.d f168) h (G.d f1489)
        have f8761 : G.Pos a (G.R (G.R y)) b := G.gpn (G.d f94) f8760 hab.t1 h f1455
        have f8762 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f979 (G.c f1480) f8760 f1455
        have f8763 : G.Pos a (G.R (G.R y)) u := G.gpn f1472 f8760 cu.c2 h f1455
        have f8764 : G.Pos a (G.R (G.R y)) v := G.gpn lfv.u2 f8760 cv.c2 h f1455
        have f8766 : G.Pos a (G.R (G.R y)) w := G.gpn lfw.u2 f8760 cw.c2 h f1455
        have f8782 : G.Pos (G.R (G.R y)) b (G.R (G.R f)) := G.gpq f1856 (G.d h) f1873 (G.c f8761) f1853
        have f8855 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f8762) f1855 (G.c f8760) f1853
        have f8858 : G.Pos b u (G.R (G.R y)) := G.gpq (G.c ruf.u2) (G.d f8761) (G.c f8782) (G.c cu.c1) f94
        have f8860 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1699) (G.d f8761) (G.c f8782) (G.d f1651) f94
        have f8869 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.gpp (G.c f8762) (G.d f923) (G.d f8855) (G.d f945) (G.d f979)
        have f8870 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.gpp (G.c f8762) (G.c f930) (G.d f8855) (G.d f946) (G.d f979)
        have f8887 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f8763) ruv.u0 (G.d luv.u0) (G.c f8858) (G.d cu.c1)
        have f8888 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f8763) ruw.u0 (G.d luw.u0) (G.c f8858) (G.d cu.c1)
        have f8889 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldu.u2) (G.c f8858) (G.d f1601) (G.d f8763) (G.d cu.c1)
        have f8902 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpp (G.c f8887) (G.c g1879) (G.c f8764) (G.d f8889) (G.c f8763)
        have f8904 : G.Pos (G.R (G.R y)) w (G.R (G.R d)) := G.gpp (G.c f8888) (G.c g1879) (G.c f8766) (G.d f8889) (G.c f8763)
        have f8908 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d cv.c1) (G.d f8869) (G.d f8764) (G.d cv.c3) (G.c f945)
        have f8909 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f8764) rvw.u0 (G.d lvw.u0) f8908 (G.d cv.c1)
        have f8937 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d cw.c1) (G.d f8870) (G.d f8766) (G.d cw.c3) (G.c f946)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨f8761, f8766, f8764, f8763, g1879, cw.c1, cv.c1, cu.c1, (G.c f1651), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f8937), (G.c f8908), (G.d f8858), (G.d f8860), (G.c f8909), (G.c f8888), f8904, (G.c f8887), f8902, (G.d f8889), (G.c rvw.u0), (G.c ruw.u0), (G.c f1806), (G.c ruv.u0), (G.c f1799), (G.c f1601), (G.c buvw.u0), (G.c f1805), (G.c f1736), (G.c f1728)⟩
      · exact h
    have g1891 : G.Pos b (G.R (G.R y)) (G.R (G.R u)) := by
      rcases G.gp mb (G.memR (G.memR mu)) (G.memR (G.memR my)) (Dis.n02 disbu) (Dis.n02 disby) (Dis.n22 disuy) with h | h
      · exfalso
        have f8325 : G.Pos (G.R b) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm h
        have f8326 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R a) := G.gpq (G.d f1884) (G.c f458) (G.d f1019) (G.c h) f1648
        have f8329 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R y)) := G.gpp (G.d f1254) (G.c h) (G.d f1260) (G.d f1884) f1648
        have f8339 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R y)) := G.gpp f1562 (G.c h) f1574 (G.d f1884) f1648
        have f8343 : G.Pos (G.R (G.R y)) b a := G.gpq f1856 (G.c f1884) f1853 (G.d h) f1858
        have f8344 : G.Pos (G.R (G.R y)) b (G.R (G.R b)) := G.gpq f1856 (G.d f8329) f1855 (G.d h) f1858
        have f8347 : G.Pos (G.R (G.R y)) b (G.R (G.R e)) := G.gpq f1856 (G.d f8339) f1870 (G.d h) f1858
        have f8350 : G.Pos u y a := G.gpq (G.d f1886) (G.c f72) (G.c cu.c2) (G.c f8325) (G.d f78)
        have f8352 : G.Pos u b y := G.gpn f8350 (G.d f901) (G.c f8325) (G.d cu.c1) (G.c f72)
        have f8355 : G.Pos u v y := G.gpn f8350 (G.d f760) (G.c f8325) (G.d luv.u0) (G.c f72)
        have f8357 : G.Pos u w y := G.gpn f8350 (G.d f792) (G.c f8325) (G.d luw.u0) (G.c f72)
        have f8360 : G.Pos u y (G.R (G.R d)) := G.gpp (G.c f8325) (G.c ldu.u2) f8350 (G.d f1434) (G.c f72)
        have f8373 : G.Pos (G.R (G.R y)) (G.R a) a := G.gpq f1854 (G.c f1884) f1853 (G.c f8326) f1858
        have f8465 : G.Pos (G.R (G.R e)) (G.R (G.R y)) v := G.gpp (G.d f8347) (G.c f1584) (G.c f8339) f1834 (G.c f1574)
        have f8481 : G.Pos a (G.R (G.R y)) u := G.gpp (G.d f8343) cu.c2 (G.d f8373) cu.c1 hab.t1
        have f8482 : G.Pos a (G.R (G.R y)) v := G.gpp (G.d f8343) cv.c2 (G.d f8373) cv.c1 hab.t1
        have f8483 : G.Pos a (G.R (G.R y)) w := G.gpp (G.d f8343) cw.c2 (G.d f8373) cw.c1 hab.t1
        have f8484 : G.Pos a b y := G.gpq (G.d f8343) h1876 (G.d f1853) hab.t1 (G.d f8373)
        have f8486 : G.Pos b u (G.R (G.R y)) := G.gpq cu.c3 (G.c f8343) (G.c f8344) (G.c cu.c1) (G.d f916)
        have f8487 : G.Pos b v (G.R (G.R y)) := G.gpq cv.c3 (G.c f8343) (G.c f8344) (G.c cv.c1) (G.d f916)
        have f8488 : G.Pos b w (G.R (G.R y)) := G.gpq cw.c3 (G.c f8343) (G.c f8344) (G.c cw.c1) (G.d f916)
        have f8489 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1247) (G.c f8343) (G.c f8344) (G.d f1651) (G.d f916)
        have f8492 : G.Pos b y v := G.gpn f8487 (G.c f8484) (G.c cv.c1) (G.d f1856) (G.c f8343)
        have f8494 : G.Pos b y w := G.gpn f8488 (G.c f8484) (G.c cw.c1) (G.d f1856) (G.c f8343)
        have f8496 : G.Pos b y (G.R (G.R d)) := G.gpn f8489 (G.c f8484) (G.d f1651) (G.d f1856) (G.c f8343)
        have f8540 : G.Pos u (G.R (G.R y)) v := G.gpp (G.c f8486) f8355 (G.d f1859) ruv.u0 f8352
        have f8541 : G.Pos u (G.R (G.R y)) w := G.gpp (G.c f8486) f8357 (G.d f1859) ruw.u0 f8352
        have f8542 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1601) (G.c f8486) f8360 f8352
        have f8552 : G.Pos y (G.R (G.R d)) v := G.gpp (G.c f8360) (G.c f8492) (G.c f8496) (G.d f8355) (G.d f8352)
        have f8560 : G.Pos y (G.R (G.R d)) w := G.gpp (G.c f8360) (G.c f8494) (G.c f8496) (G.d f8357) (G.d f8352)
        have f8574 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f8540) (G.d f8552) (G.c f1728) (G.d f1862) (G.c f8355)
        have f8580 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f8541) (G.d f8560) (G.c f1736) (G.d f1865) (G.c f8357)
        have f8698 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f8465) rvw.u0 (G.d f1839) (G.c f8487) (G.d f1834)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.d f8343), f8483, f8482, f8481, g1879, cw.c1, cv.c1, cu.c1, (G.c f1651), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f8488), (G.d f8487), (G.d f8486), (G.d f8489), (G.c f8698), (G.c f8541), (G.d f8580), (G.c f8540), (G.d f8574), (G.d f8542), (G.c rvw.u0), (G.c ruw.u0), (G.c f1806), (G.c ruv.u0), (G.c f1799), (G.c f1601), (G.c buvw.u0), (G.c f1805), (G.c f1736), (G.c f1728)⟩
      · exact h
    have f1892 : G.Pos (G.R b) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm g1891
    have f1895 : G.Pos (G.R (G.R u)) w (G.R (G.R y)) := G.gpq (G.d luw.u2) (G.d g1891) (G.d f1884) (G.d f1735) f1648
    have f1897 : G.Pos (G.R (G.R b)) (G.R y) (G.R u) := G.rotP rfl rfl rfl f1892
    have f1898 : G.Pos u (G.R u) y := G.gpq f20 (G.d f1892) (G.d f1886) (G.c f235) (G.d f78)
    have f1903 : G.Pos (G.R u) (G.R (G.R v)) (G.R y) := G.gpq f633 (G.d f1897) (G.d f1887) (G.c f1267) (G.d f897)
    have f1904 : G.Pos (G.R u) (G.R (G.R w)) (G.R y) := G.gpq f653 (G.d f1897) (G.d f1887) (G.c f1268) (G.d f897)
    have g1921 : G.Pos b (G.R (G.R y)) w := by
      rcases G.gp mb mw (G.memR (G.memR my)) (Dis.n00 disbw) (Dis.n02 disby) (Dis.n02 diswy) with h | h
      · exfalso
        have f7814 : G.Pos b a (G.R (G.R y)) := G.gpm h (G.d f1648) (G.c cw.c1) g1891 (G.c f1735)
        have f7815 : G.Pos b v (G.R (G.R y)) := G.gpq (G.c rvw.u0) f7814 h (G.c cv.c1) (G.c cw.c1)
        have f7816 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1806) f7814 h (G.d f1651) (G.c cw.c1)
        have f7830 : G.Pos b u (G.R (G.R y)) := G.gpm h (G.c f1626) (G.c ruw.u0) g1891 (G.c f1735)
        have f7833 : G.Pos w a (G.R (G.R y)) := G.gpn (G.c f1895) (G.d cw.c1) (G.c h) (G.c luw.u2) f1735
        have f7834 : G.Pos w v (G.R (G.R y)) := G.gpp (G.c lvw.u0) (G.c h) (G.d rvw.u0) f7833 (G.d cw.c1)
        have f7835 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldw.u2) (G.c h) (G.d f1806) f7833 (G.d cw.c1)
        have f7849 : G.Pos w u (G.R (G.R y)) := G.gpn (G.c f1895) (G.d ruw.u0) (G.c h) (G.c f1628) f1735
        have f7889 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f7814) (G.d f168) (G.c f1878) hab.t1 f1080
        have f7890 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f7814) cu.c2 f7889 cu.c1 hab.t1
        have f7891 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f7814) cv.c2 f7889 cv.c1 hab.t1
        have f7972 : G.Pos v u (G.R (G.R y)) := G.gpp (G.c luv.u0) (G.c f7815) (G.d ruv.u0) (G.d f7891) (G.d cv.c1)
        have f7973 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldv.u2) (G.c f7815) (G.d f1799) (G.d f7891) (G.d cv.c1)
        have f7977 : G.Pos (G.R (G.R d)) (G.R (G.R y)) u := G.gpq (G.d g1879) f1601 (G.d ldu.u2) (G.c f7816) f1651
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f7814), (G.c f7833), f7891, f7890, g1879, cw.c1, cv.c1, cu.c1, (G.c f1651), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d h), (G.d f7815), (G.d f7830), (G.d f7816), (G.d f7834), (G.d f7849), (G.d f7835), (G.d f7972), (G.d f7973), (G.c f7977), (G.c rvw.u0), (G.c ruw.u0), (G.c f1806), (G.c ruv.u0), (G.c f1799), (G.c f1601), (G.c buvw.u0), (G.c f1805), (G.c f1736), (G.c f1728)⟩
      · exact h
    have f1922 : G.Pos (G.R b) y (G.R w) := G.rotP rfl (G.cube y).symm rfl g1921
    have f1923 : G.Pos b (G.R (G.R y)) (G.R (G.R b)) := G.gpp g1891 cw.c3 g1921 (G.c f1260) (G.c f1735)
    have f1927 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl f1922
    have f1928 : G.Pos (G.R b) y b := G.gpp f1892 f121 f1922 (G.c f901) (G.c f362)
    have f1932 : G.Pos (G.R (G.R b)) (G.R y) (G.R b) := G.gpp f1897 f1138 f1927 (G.c f848) f1268
    have f1934 : G.Pos (G.R (G.R w)) (G.R y) (G.R b) := G.gpq (G.d f1927) (G.c f262) (G.d f1138) (G.c f1904) (G.d f1268)
    have g1936 : G.Pos b d y := by
      rcases G.gp mb md my (Dis.n00 disbd) (Dis.n00 disby) (Dis.n00 disdy) with h | h
      · exact h
      · exfalso
        have f7759 : G.Pos b a y := G.gpm (G.d f1928) (G.c f59) f14 h cd.d2
        have f7777 : G.Pos d y a := G.gpm (G.c cd.d3) (G.d h) (G.d f1880) (G.d f59) (G.d cd.d1)
        have fx : G.Pos y a b := G.gpq ta.t0 (G.c h) tb.t0 (G.c f7777) td.t0
        exact G.absurd fx (G.d f7759)
    have f1937 : G.Pos (G.R b) (G.R d) (G.R y) := G.rotP rfl rfl rfl g1936
    have f1938 : G.Pos b (G.R u) y := G.gpq rdu.u1 (G.d f1928) g1936 (G.c f109) cd.d2
    have f1945 : G.Pos y b (G.R a) := G.gpq tb.t0 (G.c f1880) ta.t1 (G.d g1936) td.t0
    have f1946 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1937
    have f1954 : G.Pos (G.R y) (G.R b) (G.R (G.R a)) := G.gpp (G.d f1937) (G.c ta.t2) (G.c tb.t1) (G.c f1881) (G.c td.t1)
    have f1955 : G.Pos (G.R u) y v := G.gpp (G.c f1898) (G.c ruv.v0) (G.c f1938) (G.d quv.t1) (G.c f119)
    have f1967 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f1743 (G.d f1923) f1946 f1430 f1247
    have f1968 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f1776 (G.d f1923) f1946 f1481 f1247
    have f1969 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R v)) := G.gpn f1652 (G.c f1946) (G.c f1544) (G.d g1879) (G.d f1139)
    have f1970 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R w)) := G.gpn f1653 (G.c f1946) (G.c f1549) (G.d g1879) (G.d f1139)
    have f1971 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R e)) := G.gpn f1654 (G.c f1946) (G.c f1743) (G.d g1879) (G.d f1139)
    have f1972 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R f)) := G.gpn f1655 (G.c f1946) (G.c f1776) (G.d g1879) (G.d f1139)
    have f1973 : G.Pos (G.R (G.R y)) (G.R (G.R b)) a := G.gpq f1855 (G.c g1879) f1853 (G.d f1946) f1867
    have f1994 : G.Pos (G.R (G.R y)) (G.R (G.R v)) a := G.gpq f1861 (G.c g1879) f1853 (G.c f1969) f1867
    have f1995 : G.Pos (G.R (G.R y)) (G.R (G.R w)) a := G.gpq f1864 (G.c g1879) f1853 (G.c f1970) f1867
    have g1996 : G.Pos b (G.R d) y := by
      rcases G.gp mb (G.memR md) my (Dis.n01 disbd) (Dis.n00 disby) (Dis.n10 disdy) with h | h
      · exact h
      · exfalso
        have f7372 : G.Pos (G.R b) (G.R y) (G.R (G.R d)) := G.rotP rfl rfl rfl h
        have f7399 : G.Pos (G.R b) (G.R y) a := G.gpq (G.c f1954) (G.c f1386) (G.d f906) f7372 f913
        have f7400 : G.Pos (G.R b) (G.R y) (G.R a) := G.gpq (G.c f1954) (G.c f232) (G.c f71) f7372 f913
        have f7401 : G.Pos (G.R b) (G.R y) b := G.gpp f7372 (G.d hab.t2) f7400 f1435 (G.c f232)
        have f7411 : G.Pos (G.R b) y (G.R (G.R d)) := G.gpp (G.d tb.t1) f1435 f1928 f7372 f7401
        have f7412 : G.Pos (G.R b) (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f823) f7411 f7372 (G.d f1857) (G.d tb.t1)
        have f7413 : G.Pos (G.R (G.R d)) (G.R y) a := G.gpn (G.d f1386) (G.d f836) (G.d g1879) (G.d f7372) (G.c f7412)
        have f7414 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpm (G.d f7372) (G.c f1946) f1494 (G.d f836) (G.c f7412)
        have f7417 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpm (G.d f7372) f1970 (G.d f1519) (G.d f836) (G.c f7412)
        have f7418 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpm (G.d f7372) f1971 (G.c f1674) (G.d f836) (G.c f7412)
        have f7419 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f7372) f1972 (G.c f1700) (G.d f836) (G.c f7412)
        have f7581 : G.Pos a (G.R (G.R a)) (G.R y) := G.gpq (G.c f906) (G.d f7413) (G.d f7399) (G.d f1303) f1386
        have f7584 : G.Pos a (G.R (G.R y)) (G.R b) := G.gpn (G.d f7399) (G.c f1878) (G.c f906) (G.d f822) f7581
        have f7585 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f7399) (G.d f1973) (G.c f918) (G.d f822) f7584
        have f7588 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f7399) (G.d f1995) (G.d f1250) (G.d f822) f7584
        have f7589 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f7399) g1882 f1456 (G.d f822) f7584
        have f7590 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f7399) g1888 f1457 (G.d f822) f7584
        have f7596 : G.Pos (G.R y) (G.R a) (G.R (G.R b)) := G.gpp (G.c f7400) (G.c tb.t2) (G.c ta.t1) (G.c f1932) (G.c tb.t1)
        have f7601 : G.Pos (G.R y) (G.R a) (G.R (G.R w)) := G.gpp (G.c f7400) (G.c tw.t2) (G.c ta.t1) (G.c f1934) (G.c tb.t1)
        have f7668 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f7414) (G.d f1688) (G.d f7596) f1743 (G.d f1503)
        have f7669 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f7414) (G.d f1725) (G.d f7596) f1776 (G.d f1503)
        have f7675 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f7417) (G.d f1690) (G.d f7601) (G.c f1775) (G.d f1514)
        have f7676 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f7417) (G.d f1727) (G.d f7601) (G.c f1796) (G.d f1514)
        have f7678 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1817) (G.c f7418) (G.d f1767) (G.d f7668) (G.d f1743)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1654), (G.d f1655), (G.d f1653), (G.c f1139), (G.d f7413), (G.d f1768), (G.d f1773), (G.c f1412), f7589, (G.d f1794), (G.c f1480), f7590, (G.c f1256), f7588, f7585, (G.c f1767), (G.d f1775), (G.c f1743), f7418, (G.d f1796), (G.c f1776), f7419, (G.c f1549), f7417, f7414, (G.d f1831), (G.c f1817), f7678, (G.c f1550), (G.d f7675), (G.d f7668), (G.c f1551), (G.d f7676), (G.d f7669), (G.d f1927)⟩
    have f1997 : G.Pos (G.R b) (G.R (G.R d)) (G.R y) := G.rotP rfl rfl rfl g1996
    have f2000 : G.Pos (G.R (G.R b)) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl f1997
    have g2005 : G.Pos b (G.R (G.R d)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR my) (Dis.n02 disbd) (Dis.n01 disby) (Dis.n21 disdy) with h | h
      · exact h
      · exfalso
        have f6857 : G.Pos (G.R b) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm h
        have f6858 : G.Pos (G.R (G.R d)) a (G.R y) := G.gpp f1651 (G.c f1997) (G.d f1386) (G.d h) (G.c f1435)
        have f6859 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1247) f6858 (G.d h) (G.d f1139) f1651
        have f6861 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R v)) := G.gpm (G.d f1500) f6858 (G.d h) f1652 f1651
        have f6863 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpm (G.c f1673) f6858 (G.d h) f1654 f1651
        have f6864 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpm (G.c f1699) f6858 (G.d h) f1655 f1651
        have f6865 : G.Pos (G.R (G.R d)) b (G.R (G.R y)) := G.gpq f1651 (G.d f836) (G.d g1879) (G.d h) f6858
        have f6873 : G.Pos (G.R y) (G.R (G.R b)) b := G.gpp (G.c f6859) (G.c tb.t0) (G.c tb.t2) (G.c h) (G.c td.t2)
        have f6879 : G.Pos (G.R y) (G.R (G.R e)) b := G.gpp (G.c f6863) (G.c tb.t0) (G.c te.t2) (G.c h) (G.c td.t2)
        have f6882 : G.Pos (G.R (G.R b)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f6857
        have f6883 : G.Pos d (G.R (G.R y)) a := G.gpq (G.d f6857) (G.c f947) (G.c f75) (G.c f2000) (G.d f851)
        have f6891 : G.Pos d (G.R (G.R y)) b := G.gpq (G.d f6857) (G.c f952) (G.c cd.d2) (G.c f2000) (G.d f851)
        have f6892 : G.Pos d (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f6857) (G.c f1505) f1361 (G.c f2000) (G.d f851)
        have f6896 : G.Pos (G.R (G.R y)) a (G.R b) := G.gpq f1853 (G.c f6857) f1857 (G.c f6883) f1868
        have f6897 : G.Pos (G.R (G.R y)) b (G.R b) := G.gpq f1856 (G.c f6857) f1857 (G.c f6891) f1868
        have f6898 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R b) := G.gpq f1855 (G.c f6857) f1857 (G.d f2000) f1868
        have f6902 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R b) := G.gpq f1867 (G.c f6857) f1857 (G.c f6892) f1868
        have f6907 : G.Pos a (G.R y) (G.R (G.R a)) := G.gpp (G.d f822) (G.d f1303) (G.c f6858) (G.c f1878) g1879
        have f6908 : G.Pos a (G.R (G.R d)) y := G.gpm (G.d f1853) (G.c f6858) g1879 (G.d ta.t0) (G.d f822)
        have f6909 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpn (G.d td.t2) (G.d f1139) (G.c f6908) f6859 f6858
        have f6911 : G.Pos (G.R (G.R d)) (G.R (G.R v)) y := G.gpn (G.d td.t2) f1652 (G.c f6908) f6861 f6858
        have f6913 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d td.t2) f1654 (G.c f6908) f6863 f6858
        have f6914 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d td.t2) f1655 (G.c f6908) f6864 f6858
        have f6915 : G.Pos (G.R y) (G.R b) a := G.gpp (G.d f1997) (G.c ta.t0) (G.c tb.t1) (G.d f6858) (G.c td.t2)
        have f6918 : G.Pos (G.R y) (G.R (G.R v)) a := G.gpp (G.c f6861) (G.c ta.t0) (G.c tv.t2) (G.d f6858) (G.c td.t2)
        have f6922 : G.Pos (G.R y) (G.R (G.R e)) a := G.gpp (G.c f6863) (G.c ta.t0) (G.c te.t2) (G.d f6858) (G.c td.t2)
        have f6924 : G.Pos (G.R y) (G.R (G.R f)) a := G.gpp (G.c f6864) (G.c ta.t0) (G.c tf.t2) (G.d f6858) (G.c td.t2)
        have f6929 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R y) := G.gpq f1743 (G.c f6873) (G.d f6859) f1430 f1247
        have f6930 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R y) := G.gpq f1776 (G.c f6873) (G.d f6859) f1481 f1247
        have f6931 : G.Pos (G.R (G.R b)) y b := G.gpp (G.c f6909) (G.c f6873) (G.d tb.t2) f1247 (G.d f6859)
        have f6933 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R v)) := G.gpq (G.d f6859) f1111 f1544 f1932 (G.d f1494)
        have f6940 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f6909) f6929 (G.d tb.t2) f1743 (G.d f6859)
        have f6941 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6909) f6930 (G.d tb.t2) f1776 (G.d f6859)
        have f6948 : G.Pos (G.R y) (G.R (G.R v)) (G.R (G.R e)) := G.gpp (G.c f6933) (G.c f6863) (G.c f6861) (G.d f6929) (G.c f6859)
        have f6949 : G.Pos (G.R y) (G.R (G.R v)) (G.R (G.R f)) := G.gpp (G.c f6933) (G.c f6864) (G.c f6861) (G.d f6930) (G.c f6859)
        have f6992 : G.Pos (G.R (G.R v)) y (G.R (G.R e)) := G.gpp (G.c f6911) (G.c f6948) (G.d tv.t2) f1770 (G.d f6861)
        have f6993 : G.Pos (G.R (G.R v)) y (G.R (G.R f)) := G.gpp (G.c f6911) (G.c f6949) (G.d tv.t2) f1791 (G.d f6861)
        have f7004 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpm f1818 (G.d f6863) (G.c f6879) (G.d f1767) f1673
        have f7008 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) (G.d f1767) (G.c f6913) f7004 (G.d f6863)
        have f7013 : G.Pos b (G.R (G.R y)) a := G.gpq (G.c f6897) (G.d f1651) f14 (G.c f6865) (G.d f1435)
        have f7014 : G.Pos b (G.R a) (G.R (G.R y)) := G.gpp hab.t2 (G.c f6865) (G.d f231) (G.c f6897) (G.d f1435)
        have f7028 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R y)) := G.gpq (G.c f231) (G.c f6902) f6865 (G.d f232) (G.c f1435)
        have f7037 : G.Pos (G.R (G.R y)) a (G.R a) := G.gpq (G.c g1879) (G.d f7014) (G.d f7028) (G.c f7013) (G.d f6865)
        have f7128 : G.Pos (G.R (G.R b)) y (G.R a) := G.gpp f6931 (G.c f413) f6882 (G.c f937) (G.d f1185)
        have f7129 : G.Pos (G.R (G.R b)) y (G.R b) := G.gpp f7128 (G.d f145) f6882 (G.c f846) (G.c f413)
        have f7133 : G.Pos (G.R (G.R b)) y (G.R (G.R v)) := G.gpp f7128 (G.c f527) f6882 f1258 (G.c f413)
        have f7262 : G.Pos a (G.R b) y := G.gpq (G.d f63) (G.d f1853) h1876 (G.c f6896) (G.c f7037)
        have f7278 : G.Pos (G.R (G.R b)) y a := G.gpn (G.c f1973) f7129 f918 (G.d f1855) (G.c f6898)
        have f7285 : G.Pos a (G.R (G.R a)) y := G.gpm f7262 f6907 (G.c f906) (G.d ta.t0) (G.d f6915)
        have f7287 : G.Pos a (G.R (G.R v)) y := G.gpm f7285 (G.d f6918) (G.d f1102) (G.d ta.t0) f6907
        have f7289 : G.Pos a (G.R (G.R e)) y := G.gpm f7285 (G.d f6922) (G.d f1445) (G.d ta.t0) f6907
        have f7290 : G.Pos a (G.R (G.R f)) y := G.gpm f7285 (G.d f6924) (G.d f1489) (G.d ta.t0) f6907
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) my
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), f6908, (G.d f1768), (G.c f1771), (G.c f1412), f7289, (G.c f1792), (G.c f1480), f7290, (G.c f1255), f7287, (G.d f7278), (G.c f1767), (G.c f1770), (G.c f1743), f6913, (G.c f1791), (G.c f1776), f6914, (G.c f1544), f6911, f6909, (G.c f1829), (G.c f1817), f7008, (G.c f1545), (G.d f6992), (G.d f6940), (G.c f1546), (G.d f6993), (G.d f6941), (G.d f7133)⟩
    have f2006 : G.Pos (G.R b) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl g2005
    have f2007 : G.Pos (G.R (G.R d)) (G.R y) (G.R a) := G.gpp (G.c g2005) (G.d f232) (G.c f1997) (G.c f231) (G.c f1435)
    have f2008 : G.Pos (G.R (G.R d)) (G.R y) u := G.gpp (G.c g2005) (G.d ldu.v2) f2007 f1601 (G.c f231)
    have f2009 : G.Pos (G.R (G.R d)) (G.R y) v := G.gpp (G.c g2005) (G.d ldv.v2) f2007 f1799 (G.c f231)
    have f2010 : G.Pos (G.R (G.R d)) (G.R y) w := G.gpp (G.c g2005) (G.d ldw.v2) f2007 f1806 (G.c f231)
    have f2014 : G.Pos (G.R (G.R d)) (G.R y) (G.R u) := G.gpp (G.c g2005) (G.d f1350) (G.c f1997) (G.c f1349) (G.c f1435)
    have f2017 : G.Pos (G.R (G.R b)) (G.R d) y := G.rotP rfl rfl (G.cube y).symm f2006
    have f2018 : G.Pos d (G.R (G.R y)) (G.R (G.R a)) := G.gpp (G.c f2006) (G.d f1143) (G.c f2000) (G.d f157) (G.d f851)
    have f2019 : G.Pos d (G.R (G.R y)) (G.R u) := G.gpp (G.c f2006) (G.d f230) f2018 rdu.v1 (G.d f157)
    have f2028 : G.Pos (G.R a) (G.R (G.R b)) (G.R y) := G.gpq (G.d f896) (G.d f2007) f1877 (G.c f1503) (G.d f1304)
    have f2029 : G.Pos (G.R a) (G.R (G.R u)) (G.R y) := G.gpq (G.d f1056) (G.d f2007) f1877 (G.c f1504) (G.d f1304)
    have f2030 : G.Pos (G.R a) (G.R (G.R v)) (G.R y) := G.gpq (G.d f1103) (G.d f2007) f1877 (G.c f1511) (G.d f1304)
    have f2032 : G.Pos (G.R a) (G.R (G.R e)) (G.R y) := G.gpq (G.d f1446) (G.d f2007) f1877 (G.d f1672) (G.d f1304)
    have f2033 : G.Pos (G.R a) (G.R (G.R f)) (G.R y) := G.gpq (G.d f1302) (G.d f2007) f1877 (G.d f1698) (G.d f1304)
    have f2034 : G.Pos (G.R u) (G.R (G.R e)) (G.R y) := G.gpq f591 (G.d f2014) (G.d f1887) (G.d f1671) f225
    have f2035 : G.Pos (G.R u) (G.R (G.R f)) (G.R y) := G.gpq f613 (G.d f2014) (G.d f1887) (G.d f1697) f225
    have f2040 : G.Pos (G.R d) y a := G.gpp (G.c f2017) (G.d f1082) (G.c g1996) (G.d f1253) (G.c f1185)
    have f2041 : G.Pos (G.R d) y (G.R (G.R u)) := G.gpp (G.c f2017) (G.c f1309) f2040 f260 (G.d f1253)
    have f2045 : G.Pos (G.R d) y (G.R (G.R e)) := G.gpp (G.c f2017) f1389 f2040 f395 (G.d f1253)
    have f2050 : G.Pos (G.R (G.R a)) b (G.R (G.R y)) := G.gpq (G.d f1080) (G.d f2018) f1878 (G.d f133) (G.d f981)
    have f2051 : G.Pos (G.R (G.R a)) u (G.R (G.R y)) := G.gpq (G.d f980) (G.d f2018) f1878 (G.c f134) (G.d f981)
    have f2063 : G.Pos a (G.R u) y := G.gpq (G.d f201) (G.d f2040) h1876 f982 (G.d f204)
    have g2074 : G.Pos b (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disbd) (Dis.n02 disby) (Dis.n22 disdy) with h | h
      · exfalso
        have f6498 : G.Pos (G.R b) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f6499 : G.Pos b a (G.R (G.R y)) := G.gpm h (G.c f1080) (G.d f1651) (G.c f2050) (G.d f1334)
        have f6529 : G.Pos (G.R (G.R b)) (G.R d) (G.R y) := G.rotP rfl rfl rfl f6498
        have f6572 : G.Pos a (G.R (G.R y)) (G.R d) := G.gpp (G.c f6499) (G.c f910) (G.c f1878) f1082 f1080
        have f6653 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpn f1253 (G.c f2028) (G.d f979) f6529 (G.c f413)
        have f6661 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f1292) (G.c f2028) (G.d f1503) f6529 (G.c f413)
        have f6663 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn (G.c f395) (G.c f2028) (G.d f1688) f6529 (G.c f413)
        have f6665 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpn (G.c f469) (G.c f2028) (G.d f1725) f6529 (G.c f413)
        have f6667 : G.Pos (G.R d) (G.R y) a := G.gpq (G.d f1881) (G.d f1253) (G.d f910) (G.c f6529) f415
        have f6775 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f6667) (G.d f1995) f1317 (G.d f822) f6572
        have f6776 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f6667) g1879 f1321 (G.d f822) f6572
        have f6777 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f6667) g1882 (G.d f1389) (G.d f822) f6572
        have f6778 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f6667) g1888 (G.d f1390) (G.d f822) f6572
        have f6841 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1549) (G.c f6776) f1653 (G.d f6661) (G.d f1139)
        have f6842 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1743) (G.c f6776) f1654 (G.d f6661) (G.d f1139)
        have f6843 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1776) (G.c f6776) f1655 (G.d f6661) (G.d f1139)
        have f6845 : G.Pos (G.R (G.R e)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1550) (G.c f6777) f1773 (G.d f6663) (G.d f1412)
        have f6846 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1817) (G.c f6777) f1768 (G.d f6663) (G.d f1412)
        have f6849 : G.Pos (G.R (G.R f)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1551) (G.c f6778) f1794 (G.d f6665) (G.d f1480)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1654), (G.d f1655), (G.d f1653), (G.c f1139), f6776, (G.d f1768), (G.d f1773), (G.c f1412), f6777, (G.d f1794), (G.c f1480), f6778, (G.c f1256), f6775, (G.d f6653), (G.c f1767), (G.d f1775), (G.c f1743), f6842, (G.d f1796), (G.c f1776), f6843, (G.c f1549), f6841, (G.d f6661), (G.d f1831), (G.c f1817), f6846, (G.c f1550), f6845, (G.d f6663), (G.c f1551), f6849, (G.d f6665), (G.d f1927)⟩
      · exact h
    have f2075 : G.Pos (G.R b) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g2074
    have f2076 : G.Pos b (G.R (G.R y)) u := G.gpp (G.c f2050) (G.c f1601) g2074 f1182 (G.d f1334)
    have f2080 : G.Pos (G.R (G.R b)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f2075
    have f2085 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R u)) := G.gpp (G.c f2028) (G.c f260) f2080 f1257 (G.c f413)
    have f2086 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R v)) := G.gpp (G.c f2028) (G.c f527) f2080 f1258 (G.c f413)
    have g2089 : G.Pos b (G.R (G.R e)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR me)) (G.memR my) (Dis.n02 disbe) (Dis.n01 disby) (Dis.n21 disey) with h | h
      · exact h
      · exfalso
        have f6034 : G.Pos (G.R b) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm h
        have f6035 : G.Pos b a (G.R y) := G.gpm g2005 f92 (G.d f1651) h (G.d f1673)
        have f6040 : G.Pos b (G.R y) (G.R (G.R f)) := G.gpn f94 h (G.c f1818) f6035 f92
        have f6042 : G.Pos b (G.R y) (G.R a) := G.gpn (G.d f231) h f130 g2005 (G.d f1673)
        have f6043 : G.Pos b (G.R (G.R e)) y := G.gpm (G.c f1945) h f130 (G.d tb.t0) f6042
        have f6046 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpn (G.d f1247) h (G.d f1430) g2005 (G.d f1673)
        have f6051 : G.Pos b (G.R y) (G.R (G.R v)) := G.gpn f1500 h (G.c f1749) g2005 (G.d f1673)
        have f6057 : G.Pos (G.R (G.R e)) a (G.R y) := G.gpp (G.c f92) (G.c f2032) (G.d f1454) (G.d h) (G.d f130)
        have f6058 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1430) f6057 (G.d h) (G.d f1412) (G.c f92)
        have f6060 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R v)) := G.gpm f1749 f6057 (G.d h) (G.d f1771) (G.c f92)
        have f6062 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R y) := G.gpq (G.c f1654) (G.d h) f6057 f1673 (G.c f92)
        have f6069 : G.Pos (G.R (G.R b)) y (G.R e) := G.rotP rfl (G.cube y).symm rfl f6034
        have f6104 : G.Pos a (G.R y) (G.R a) := G.gpp (G.c f6035) f1454 (G.c f6057) hab.t1 (G.d f92)
        have f6120 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f6035) (G.d f1654) (G.c f6057) (G.c f1651) (G.d f92)
        have f6123 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpq (G.d f2028) (G.d f6035) (G.c f6104) (G.c f6046) (G.c f6042)
        have f6124 : G.Pos (G.R y) (G.R (G.R v)) a := G.gpq (G.d f2030) (G.d f6035) (G.c f6104) (G.c f6051) (G.c f6042)
        have f6126 : G.Pos (G.R y) (G.R (G.R f)) a := G.gpq (G.d f2033) (G.d f6035) (G.c f6104) (G.c f6040) (G.c f6042)
        have f6128 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.c f6046) (G.c f6120) f6123 (G.d g2005) (G.d f6035)
        have f6130 : G.Pos (G.R y) (G.R (G.R v)) (G.R (G.R d)) := G.gpp (G.c f6051) (G.c f6120) f6124 (G.d g2005) (G.d f6035)
        have f6135 : G.Pos (G.R y) (G.R (G.R f)) (G.R (G.R d)) := G.gpp (G.c f6040) (G.c f6120) f6126 (G.d g2005) (G.d f6035)
        have f6193 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1481) (G.c f6126) (G.d f6040) (G.d f1480) (G.c f94)
        have f6195 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R v)) := G.gpm f1780 (G.c f6126) (G.d f6040) (G.d f1792) (G.c f94)
        have f6220 : G.Pos (G.R (G.R e)) y a := G.gpn (G.c f1389) (G.c f6043) (G.c f92) (G.d f2045) f1163
        have f6221 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp f6220 f1673 (G.c f6043) (G.c f1654) (G.c f92)
        have f6222 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f6043) f1768 f6220 f1818 (G.c f92)
        have f6224 : G.Pos (G.R (G.R e)) (G.R (G.R b)) y := G.gpm (G.d f2045) (G.c f1430) (G.d f395) (G.c f6043) f1163
        have f6226 : G.Pos (G.R (G.R e)) (G.R (G.R v)) y := G.gpm (G.d f2045) f1749 (G.d f441) (G.c f6043) f1163
        have f6320 : G.Pos a (G.R (G.R b)) y := G.gpm (G.d f6220) (G.d f6123) (G.c f1412) (G.d ta.t0) (G.c f6057)
        have f6321 : G.Pos a (G.R (G.R v)) y := G.gpm (G.d f6220) (G.d f6124) (G.c f1771) (G.d ta.t0) (G.c f6057)
        have f6323 : G.Pos a (G.R (G.R f)) y := G.gpm (G.d f6220) (G.d f6126) (G.d f1768) (G.d ta.t0) (G.c f6057)
        have f6326 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6224) (G.d f6193) (G.d tb.t2) f1817 (G.d f6058)
        have f6333 : G.Pos (G.R (G.R v)) y (G.R (G.R f)) := G.gpp (G.c f6226) (G.d f6195) (G.d tv.t2) f1829 (G.d f6060)
        have f6337 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpm (G.d f6221) (G.d f6128) (G.c f1743) (G.d td.t2) (G.c f6062)
        have f6338 : G.Pos (G.R (G.R d)) (G.R (G.R v)) y := G.gpm (G.d f6221) (G.d f6130) (G.c f1770) (G.d td.t2) (G.c f6062)
        have f6340 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f6221) (G.d f6135) (G.c f1767) (G.d td.t2) (G.c f6062)
        have f6351 : G.Pos (G.R (G.R b)) y (G.R (G.R v)) := G.gpp (G.c f6320) (G.c f706) f6069 f1255 (G.d f1040)
        have f6471 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f6120 f1307 (G.d ta.t0) f6104
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) my
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), f6471, (G.d f1768), (G.c f1771), (G.c f1412), (G.d f6220), (G.c f1792), (G.c f1480), f6323, (G.c f1255), f6321, f6320, (G.c f1767), (G.c f1770), (G.c f1743), (G.d f6221), (G.c f1791), (G.c f1776), f6340, (G.c f1544), f6338, f6337, (G.c f1829), (G.c f1817), f6222, (G.c f1545), f6226, f6224, (G.c f1546), (G.d f6333), (G.d f6326), (G.d f6351)⟩
    have f2090 : G.Pos (G.R b) e (G.R (G.R y)) := G.rotP rfl (G.cube e).symm rfl g2089
    have f2091 : G.Pos b u (G.R y) := G.gpq (G.c rue.u2) g2005 g2089 (G.c f1601) (G.d f1673)
    have f2092 : G.Pos (G.R (G.R e)) (G.R y) v := G.gpp (G.c g2089) (G.d lev.v2) (G.c f2032) f1834 (G.d f130)
    have f2097 : G.Pos (G.R (G.R b)) (G.R e) y := G.rotP rfl rfl (G.cube y).symm f2090
    have f2098 : G.Pos (G.R b) (G.R u) (G.R (G.R y)) := G.gpq (G.d f189) f2006 f2090 (G.c rdu.v1) (G.c rde.v0)
    have f2104 : G.Pos u (G.R y) v := G.gpq (G.d f2008) ruv.u0 (G.d f1728) (G.c f2091) (G.d f1601)
    have f2105 : G.Pos u (G.R y) w := G.gpq (G.d f2008) ruw.u0 (G.d f1736) (G.c f2091) (G.d f1601)
    have f2108 : G.Pos (G.R (G.R b)) (G.R (G.R u)) y := G.gpq (G.d f724) f2017 f2097 (G.c f260) (G.c f386)
    have f2114 : G.Pos (G.R u) (G.R (G.R y)) (G.R v) := G.gpq (G.d f2019) (G.d f194) (G.d bduv.v1) (G.c f2098) (G.d rdu.v1)
    have f2118 : G.Pos (G.R (G.R u)) y (G.R (G.R v)) := G.gpq (G.d f2041) (G.d f1431) (G.d f351) (G.c f2108) (G.d f260)
    have g2140 : G.Pos u v (G.R (G.R y)) := by
      rcases G.gp mu mv (G.memR (G.memR my)) (Dis.n00 disuv) (Dis.n02 disuy) (Dis.n02 disvy) with h | h
      · exact h
      · exfalso
        have f5732 : G.Pos (G.R u) y (G.R v) := G.rotP rfl (G.cube y).symm rfl h
        have f5762 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl f5732
        have f5867 : G.Pos (G.R (G.R u)) (G.R y) a := G.gpp f5762 (G.d f1019) (G.c f2029) f1560 f1564
        have f5868 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R y) := G.gpn f5867 f1568 f5762 (G.c f1055) f1560
        have f5870 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp f5762 f1562 f5867 (G.c f1664) f1560
        have f5871 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R f)) := G.gpp f5762 f1563 f5867 (G.c f1685) f1560
        have f5873 : G.Pos (G.R (G.R u)) (G.R y) b := G.gpp f5762 (G.c f458) (G.c f2029) f1572 f1564
        have f5878 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp f5762 (G.d f1504) (G.c f2029) f1588 f1564
        have f5882 : G.Pos (G.R (G.R v)) (G.R y) a := G.gpn (G.c f1560) (G.c f2030) (G.d f1305) (G.d f5762) (G.c f1564)
        have f5890 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f1588) (G.c f2030) (G.d f1511) (G.d f5762) (G.c f1564)
        have f5892 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R e)) := G.gpn (G.d f1664) (G.c f2030) (G.d f1689) (G.d f5762) (G.c f1564)
        have f5894 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R f)) := G.gpn (G.d f1685) (G.c f2030) (G.d f1726) (G.d f5762) (G.c f1564)
        have f5969 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f5867) (G.d f1973) (G.c f1254) (G.d f822) f1884
        have f5970 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq (G.d f1562) (G.d f5882) (G.d f5867) (G.c f1771) (G.d f1560)
        have f5971 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpq (G.d f1563) (G.d f5882) (G.d f5867) (G.c f1792) (G.d f1560)
        have f5977 : G.Pos (G.R y) a (G.R (G.R a)) := G.gpp (G.c f5867) (G.c ta.t2) (G.c ta.t0) (G.d f5868) (G.c tu.t2)
        have f5979 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R b)) := G.gpq (G.d f5970) (G.c f2085) (G.d f5969) (G.c f5870) (G.c f5867)
        have f5980 : G.Pos (G.R y) (G.R (G.R f)) (G.R (G.R b)) := G.gpq (G.d f5971) (G.c f2085) (G.d f5969) (G.c f5871) (G.c f5867)
        have f5983 : G.Pos (G.R (G.R a)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f5868) f1303 (G.d f5977) f1490 f1055
        have f6009 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f1596) (G.c f2032) f1672 (G.d f5870) (G.c f1566)
        have f6010 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f5870) (G.c f1821) f1670 (G.c f2032) (G.c f1566)
        have f6012 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R f)) := G.gpp (G.c f6009) (G.c f5871) (G.c f5878) (G.d f6010) (G.c f5870)
        have f6014 : G.Pos b (G.R (G.R b)) (G.R y) := G.gpq (G.c f1260) f2091 (G.d f5873) cu.c3 (G.c f1626)
        have f6021 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d g2005) (G.c f2085) (G.d f6014) (G.c f5878) (G.c f5873)
        have f6027 : G.Pos (G.R (G.R d)) (G.R y) a := G.gpm (G.d f1491) (G.d f5983) (G.d f5878) (G.c f1303) (G.d f1490)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), (G.d f6027), (G.d f1768), (G.c f1771), (G.c f1412), f5970, (G.c f1792), (G.c f1480), f5971, (G.c f1255), (G.d f5882), f5969, (G.c f1767), (G.c f1770), (G.c f1743), (G.d f6009), (G.c f1791), (G.c f1776), (G.c f6012), (G.c f1544), (G.d f5890), (G.c f6021), (G.c f1829), (G.c f1817), f6010, (G.c f1545), (G.d f5892), (G.c f5979), (G.c f1546), (G.d f5894), (G.c f5980), (G.d f2086)⟩
    have f2141 : G.Pos (G.R u) (G.R v) y := G.rotP rfl rfl (G.cube y).symm g2140
    have f2146 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R y) := G.rotP rfl rfl rfl f2141
    have g2161 : G.Pos u (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mu (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disud) (Dis.n02 disuy) (Dis.n22 disdy) with h | h
      · exfalso
        have f5484 : G.Pos (G.R u) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f5485 : G.Pos u a (G.R (G.R y)) := G.gpm h (G.c f980) (G.c ldu.u2) (G.c f2051) (G.d f1335)
        have f5508 : G.Pos (G.R (G.R u)) (G.R d) (G.R y) := G.rotP rfl rfl rfl f5484
        have f5511 : G.Pos (G.R u) y (G.R (G.R b)) := G.gpn f941 (G.c f2063) (G.c f944) f5484 (G.c f169)
        have f5513 : G.Pos (G.R u) y (G.R (G.R v)) := G.gpn f366 (G.c f2063) (G.c f1295) f5484 (G.c f169)
        have f5521 : G.Pos d y a := G.gpq (G.d f1880) f169 (G.c cd.d3) (G.c f5484) f139
        have f5523 : G.Pos d y (G.R (G.R b)) := G.gpp (G.c f5484) (G.c f947) f5521 (G.d f941) f169
        have f5525 : G.Pos d y (G.R (G.R v)) := G.gpp (G.c f5484) (G.c f1345) f5521 (G.d f366) f169
        have f5539 : G.Pos a (G.R (G.R y)) (G.R d) := G.gpp (G.c f5485) (G.c f910) (G.c f1878) ldu.u1 f980
        have f5589 : G.Pos (G.R (G.R u)) (G.R y) a := G.gpn (G.d f1309) (G.c f2029) (G.d f1019) f5508 (G.c f414)
        have f5597 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f289) (G.c f2029) (G.d f1504) f5508 (G.c f414)
        have f5601 : G.Pos (G.R d) (G.R y) a := G.gpq (G.d f1881) (G.c f1309) (G.d f910) (G.c f5508) f416
        have f5637 : G.Pos (G.R (G.R b)) (G.R y) d := G.gpn (G.d f5523) f1897 (G.c f941) (G.d tb.t2) (G.d f5511)
        have f5650 : G.Pos (G.R (G.R v)) (G.R y) d := G.gpn (G.d f5525) (G.c f1903) (G.c f366) (G.d tv.t2) (G.d f5513)
        have f5665 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f5601) (G.d f1973) (G.c f1253) (G.d f822) f5539
        have f5666 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpm (G.d f5601) (G.d f1994) f1312 (G.d f822) f5539
        have f5668 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f5601) g1879 f1321 (G.d f822) f5539
        have f5669 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f5601) g1882 (G.d f1389) (G.d f822) f5539
        have f5670 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f5601) g1888 (G.d f1390) (G.d f822) f5539
        have f5701 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d f5668) (G.c f2085) (G.d f5665) (G.c f5597) (G.c f5589)
        have f5702 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R v)) := G.gpq (G.d f5668) (G.d f2146) (G.d f5666) (G.c f5597) (G.c f5589)
        have f5716 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpm (G.d f5597) (G.c f1672) (G.d f1596) f2007 f1504
        have f5717 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f5597) (G.c f1698) (G.d f1597) f2007 f1504
        have f5725 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f5665) f1656 f5637 f1412 (G.d f947)
        have f5726 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f5665) f1657 f5637 f1480 (G.d f947)
        have f5727 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f5666) (G.c f1659) f5650 f1771 (G.d f1345)
        have f5728 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f5666) (G.c f1660) f5650 f1792 (G.d f1345)
        have f5731 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2032) f1768 (G.c f5669) (G.c f1821) (G.d f1454)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), f5668, (G.d f1768), (G.c f1771), (G.c f1412), f5669, (G.c f1792), (G.c f1480), f5670, (G.c f1255), f5666, f5665, (G.c f1767), (G.c f1770), (G.c f1743), f5716, (G.c f1791), (G.c f1776), f5717, (G.c f1544), (G.c f5702), (G.c f5701), (G.c f1829), (G.c f1817), f5731, (G.c f1545), (G.d f5727), (G.d f5725), (G.c f1546), (G.d f5728), (G.d f5726), (G.d f2086)⟩
      · exact h
    have f2162 : G.Pos (G.R u) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g2161
    have f2169 : G.Pos (G.R (G.R u)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f2162
    have f2182 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R y) := G.gpn f2169 f1566 (G.c f2029) (G.d f314) (G.c f414)
    have f2183 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R y) := G.gpn f2169 f1567 (G.c f2029) (G.d f331) (G.c f414)
    have g2200 : G.Pos v (G.R y) w := by
      rcases G.gp mv mw (G.memR my) (Dis.n00 disvw) (Dis.n01 disvy) (Dis.n01 diswy) with h | h
      · exfalso
        have f5080 : G.Pos (G.R v) (G.R w) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f5081 : G.Pos v a (G.R y) := G.gpq (G.c luv.u0) h (G.d f2104) (G.d lvw.u0) (G.d buvw.u0)
        have f5082 : G.Pos v (G.R y) (G.R u) := G.gpm (G.d buvw.v0) f5081 h (G.c luv.u1) (G.d lvw.u0)
        have f5085 : G.Pos v (G.R y) (G.R (G.R v)) := G.gpm f1801 f5081 h (G.d f1730) (G.d lvw.u0)
        have f5095 : G.Pos v (G.R y) (G.R a) := G.gpm (G.d lvw.v0) (G.d f2104) h luv.v0 (G.d buvw.u0)
        have f5097 : G.Pos v (G.R y) (G.R (G.R a)) := G.gpm f1218 (G.d f2104) h (G.c f1196) (G.d buvw.u0)
        have f5098 : G.Pos v b (G.R y) := G.gpq (G.d ruv.u0) h (G.d f2104) rvw.u0 (G.d buvw.u0)
        have f5100 : G.Pos v (G.R y) (G.R (G.R b)) := G.gpm f1088 (G.d f2104) h f1087 (G.d buvw.u0)
        have f5101 : G.Pos w a (G.R y) := G.gpm (G.d f2105) (G.c lvw.u0) (G.c luw.u0) (G.c h) (G.c buvw.u0)
        have f5120 : G.Pos (G.R (G.R v)) (G.R (G.R w)) y := G.rotP rfl rfl (G.cube y).symm f5080
        have f5124 : G.Pos (G.R v) (G.R a) (G.R (G.R y)) := G.gpq (G.d f241) f5080 (G.d f2114) (G.c f361) f354
        have f5126 : G.Pos (G.R v) (G.R (G.R y)) (G.R (G.R v)) := G.gpm f539 f5124 f5080 f545 (G.c f361)
        have f5139 : G.Pos (G.R v) (G.R (G.R y)) (G.R (G.R b)) := G.gpm f992 (G.d f2114) f5080 (G.c f939) f354
        have f5161 : G.Pos (G.R y) (G.R a) a := G.gpp (G.c f5095) (G.c ta.t0) (G.c ta.t1) (G.d f5081) (G.c tv.t0)
        have f5164 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpp (G.c f5100) (G.c ta.t0) (G.c tb.t2) (G.d f5081) (G.c tv.t0)
        have f5165 : G.Pos (G.R y) (G.R u) a := G.gpp (G.c f5082) (G.c ta.t0) (G.c tu.t1) (G.d f5081) (G.c tv.t0)
        have f5178 : G.Pos (G.R u) u (G.R y) := G.gpq (G.c f19) (G.d f5082) (G.c f5165) (G.d quv.t1) (G.d luv.u1)
        have f5182 : G.Pos v (G.R (G.R a)) y := G.gpm (G.d f1955) f5097 (G.d f290) (G.d tv.t0) f5082
        have f5187 : G.Pos v (G.R (G.R v)) y := G.gpm (G.d f1955) f5085 (G.d f1126) (G.d tv.t0) f5082
        have f5192 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R d)) := G.gpq (G.c f1887) (G.c f2009) (G.c f2014) (G.c f5097) (G.c f5082)
        have f5193 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R e)) := G.gpq (G.c f1887) (G.c f2092) (G.d f2034) (G.c f5097) (G.c f5082)
        have f5195 : G.Pos (G.R y) (G.R u) b := G.gpp (G.c f5082) (G.d f2091) (G.d f5178) (G.d f5098) (G.c f2104)
        have f5197 : G.Pos (G.R y) (G.R (G.R v)) b := G.gpq (G.d f1903) (G.d f5098) f5195 (G.c f5085) (G.c f5082)
        have f5203 : G.Pos (G.R y) (G.R (G.R b)) u := G.gpq (G.c f1897) (G.c f2104) (G.d f5178) (G.c f5100) (G.c f5082)
        have f5205 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R e)) := G.gpq (G.c f1897) (G.c f2092) (G.d f2034) (G.c f5100) (G.c f5082)
        have f5244 : G.Pos (G.R (G.R v)) y b := G.gpp (G.c f5187) (G.c f5197) (G.d tv.t2) (G.c f1797) (G.d f5085)
        have f5310 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f5101) (G.c f1139) (G.d f5164) ldw.u2 f946
        have f5311 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f5101) (G.c f1412) (G.d f5164) lew.u2 f946
        have f5312 : G.Pos a (G.R y) (G.R (G.R f)) := G.gpp (G.c f5101) (G.c f1480) (G.d f5164) lfw.u2 f946
        have f5319 : G.Pos (G.R (G.R v)) y a := G.gpm f1710 (G.d f2118) f5120 (G.c f1560) f1729
        have f5323 : G.Pos (G.R (G.R v)) y (G.R (G.R d)) := G.gpq f5120 (G.c f1652) f1718 f5319 f1710
        have f5325 : G.Pos (G.R (G.R v)) y (G.R (G.R e)) := G.gpq f5120 f1771 f1720 f5319 f1710
        have f5327 : G.Pos (G.R (G.R v)) y (G.R (G.R f)) := G.gpq f5120 f1792 f1722 f5319 f1710
        have f5328 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R w)) := G.gpn f1710 (G.d f1861) f5120 (G.c f1994) f5319
        have f5330 : G.Pos (G.R (G.R v)) y (G.R a) := G.gpq f5120 (G.d f126) f1711 f5244 f1713
        have f5332 : G.Pos (G.R (G.R v)) (G.R (G.R b)) y := G.gpp f1851 f5330 (G.d f1258) f5120 f1711
        have f5334 : G.Pos (G.R (G.R v)) (G.R (G.R a)) y := G.gpq (G.d f1568) f5120 (G.d f2118) f1712 f1729
        have f5392 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R b)) := G.gpn (G.d f1278) f5328 f1851 (G.d f5126) (G.d f1612)
        have f5428 : G.Pos (G.R (G.R b)) y (G.R v) := G.gpn (G.d f5139) (G.c f5332) f1278 (G.d f1855) (G.d f5392)
        have f5430 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpn f1946 f5428 (G.d f1495) (G.d f1855) (G.d f5139)
        have f5432 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpn f1967 f5428 f1542 (G.d f1855) (G.d f5139)
        have f5434 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpn f1968 f5428 f1543 (G.d f1855) (G.d f5139)
        have f5442 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 (G.d f5164) f979 (G.d ta.t0) (G.d f5161)
        have f5444 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f5310 f1307 (G.d ta.t0) (G.d f5161)
        have f5445 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 f5311 f1454 (G.d ta.t0) (G.d f5161)
        have f5446 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 f5312 f1455 (G.d ta.t0) (G.d f5161)
        have f5452 : G.Pos u (G.R y) (G.R (G.R e)) := G.gpp (G.c f5178) (G.c f1810) (G.d f5203) f1038 f986
        have f5453 : G.Pos u (G.R y) (G.R (G.R f)) := G.gpp (G.c f5178) (G.c f1814) (G.d f5203) f1121 f986
        have f5456 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R d)) := G.gpq (G.d f2034) (G.c f2008) (G.c f2014) (G.c f5452) (G.d f5178)
        have f5457 : G.Pos (G.R y) (G.R (G.R f)) (G.R (G.R d)) := G.gpq (G.d f2035) (G.c f2008) (G.c f2014) (G.c f5453) (G.d f5178)
        have f5458 : G.Pos (G.R (G.R a)) y (G.R (G.R u)) := G.gpp (G.c f5334) f1215 (G.c f5182) (G.c f1568) f1216
        have f5459 : G.Pos (G.R (G.R a)) y (G.R (G.R d)) := G.gpp f5458 f1337 (G.c f5182) f1490 f1215
        have f5460 : G.Pos (G.R (G.R a)) y (G.R (G.R e)) := G.gpp (G.c f5334) f1449 (G.c f5182) (G.d f1772) f1216
        have f5479 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpm (G.d f5459) (G.d f5456) (G.d f1641) (G.d td.t2) (G.d f5192)
        have f5480 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f5459) (G.d f5457) (G.d f1642) (G.d td.t2) (G.d f5192)
        have f5481 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f5193) (G.c f1817) (G.d f5205) f1769 (G.c f1744)
        have f5482 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpm (G.d f5460) f5481 f1769 (G.d te.t2) (G.d f5193)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) my
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), f5444, (G.d f1768), (G.c f1771), (G.c f1412), f5445, (G.c f1792), (G.c f1480), f5446, (G.c f1255), (G.d f5319), f5442, (G.c f1767), (G.c f1770), (G.c f1743), f5479, (G.c f1791), (G.c f1776), f5480, (G.c f1544), (G.d f5323), (G.d f5430), (G.c f1829), (G.c f1817), f5482, (G.c f1545), (G.d f5325), (G.d f5432), (G.c f1546), (G.d f5327), (G.d f5434), f5332⟩
      · exact h
    have g2215 : G.Pos a (G.R y) (G.R a) := by
      rcases G.gp ma (G.memR ma) (G.memR my) (rne01 na) (Dis.n01 disay) (Dis.n11 disay) with h | h
      · exfalso
        have f4610 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.d h) (G.c tb.t2) (G.c ta.t0) (G.d f2028) (G.c ta.t1)
        have f4611 : G.Pos (G.R y) a (G.R (G.R u)) := G.gpp (G.d h) (G.c tu.t2) (G.c ta.t0) (G.d f2029) (G.c ta.t1)
        have f4612 : G.Pos (G.R y) a (G.R (G.R v)) := G.gpp (G.d h) (G.c tv.t2) (G.c ta.t0) (G.d f2030) (G.c ta.t1)
        have f4614 : G.Pos (G.R y) a (G.R (G.R d)) := G.gpp (G.d h) (G.c td.t2) (G.c ta.t0) (G.c f2007) (G.c ta.t1)
        have f4615 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.d h) (G.c te.t2) (G.c ta.t0) (G.d f2032) (G.c ta.t1)
        have f4616 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.d h) (G.c tf.t2) (G.c ta.t0) (G.d f2033) (G.c ta.t1)
        have f4804 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f4610) (G.d f1503) (G.c f2028) f1139 (G.d f979)
        have f4805 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f4610) (G.d f1688) (G.c f2028) f1412 (G.d f979)
        have f4806 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f4610) (G.d f1725) (G.c f2028) f1480 (G.d f979)
        have f4825 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f4611) (G.d f1504) (G.c f2029) f1491 (G.d f1019)
        have f4842 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R v)) := G.gpq f4614 (G.d f2146) f4612 (G.c f4825) f4611
        have f4846 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R e)) := G.gpq f4614 (G.d f2182) f4615 (G.c f4825) f4611
        have f4847 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R f)) := G.gpq f4614 (G.d f2183) f4616 (G.c f4825) f4611
        have f4848 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f4612) (G.d f1689) (G.c f2030) f1771 (G.d f1305)
        have f4849 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f4612) (G.d f1726) (G.c f2030) f1792 (G.d f1305)
        have f4896 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2032) f1768 (G.d f4615) (G.c f1821) (G.d f1454)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), (G.c f4614), (G.d f1768), (G.c f1771), (G.c f1412), (G.c f4615), (G.c f1792), (G.c f1480), (G.c f4616), (G.c f1255), (G.c f4612), (G.c f4610), (G.c f1767), (G.c f1770), (G.c f1743), (G.c f4846), (G.c f1791), (G.c f1776), (G.c f4847), (G.c f1544), (G.c f4842), (G.d f4804), (G.c f1829), (G.c f1817), f4896, (G.c f1545), (G.d f4848), (G.d f4805), (G.c f1546), (G.d f4849), (G.d f4806), (G.d f2086)⟩
      · exact h
    have f2216 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl g2215
    have f2218 : G.Pos (G.R (G.R a)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f2216
    have g2221 : G.Pos a (G.R a) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR ma) (G.memR (G.memR my)) (rne01 na) (Dis.n02 disay) (Dis.n12 disay) with h | h
      · exact h
      · exfalso
        have f4371 : G.Pos (G.R a) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl h
        have f4394 : G.Pos (G.R (G.R a)) (G.R y) a := G.rotP rfl rfl (G.cube a).symm f4371
        have f4467 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f4394) f979 (G.d f902) g2215 (G.d f168)
        have f4469 : G.Pos a (G.R (G.R u)) (G.R y) := G.gpm (G.d f4394) f1019 (G.d f1055) g2215 (G.d f168)
        have f4471 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpm (G.d f4394) f1305 (G.d f1102) g2215 (G.d f168)
        have f4475 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f4394) f1307 (G.d f1303) g2215 (G.d f168)
        have f4477 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f4394) f1454 (G.d f1445) g2215 (G.d f168)
        have f4479 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f4394) f1455 (G.d f1489) g2215 (G.d f168)
        have f4558 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f4467) (G.d f1503) (G.c f2028) f1139 (G.d f979)
        have f4560 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f4467) (G.d f1688) (G.c f2028) f1412 (G.d f979)
        have f4562 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f4467) (G.d f1725) (G.c f2028) f1480 (G.d f979)
        have f4573 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f4469) (G.d f1504) (G.c f2029) f1491 (G.d f1019)
        have f4575 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R v)) := G.gpq (G.d f4475) (G.d f2146) (G.d f4471) (G.c f4573) (G.d f4469)
        have f4577 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R e)) := G.gpq (G.d f4475) (G.d f2182) (G.d f4477) (G.c f4573) (G.d f4469)
        have f4578 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f4475) (G.d f2183) (G.d f4479) (G.c f4573) (G.d f4469)
        have f4579 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f4471) (G.d f1689) (G.c f2030) f1771 (G.d f1305)
        have f4580 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f4471) (G.d f1726) (G.c f2030) f1792 (G.d f1305)
        have f4585 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2032) f1768 (G.c f4477) (G.c f1821) (G.d f1454)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), f4475, (G.d f1768), (G.c f1771), (G.c f1412), f4477, (G.c f1792), (G.c f1480), f4479, (G.c f1255), f4471, f4467, (G.c f1767), (G.c f1770), (G.c f1743), (G.c f4577), (G.c f1791), (G.c f1776), (G.c f4578), (G.c f1544), (G.c f4575), (G.d f4558), (G.c f1829), (G.c f1817), f4585, (G.c f1545), (G.d f4579), (G.d f4560), (G.c f1546), (G.d f4580), (G.d f4562), (G.d f2086)⟩
    have f2222 : G.Pos (G.R a) (G.R (G.R a)) y := G.rotP rfl rfl (G.cube y).symm g2221
    have f2223 : G.Pos a b (G.R (G.R y)) := G.gpp hab.t1 (G.c f1878) f1080 g2221 (G.d f168)
    have f2224 : G.Pos a u (G.R (G.R y)) := G.gpp cu.c2 (G.c f1878) f980 g2221 (G.d f168)
    have f2225 : G.Pos a v (G.R (G.R y)) := G.gpp cv.c2 (G.c f1878) f1077 g2221 (G.d f168)
    have f2226 : G.Pos a w (G.R (G.R y)) := G.gpp cw.c2 (G.c f1878) f1081 g2221 (G.d f168)
    have f2227 : G.Pos a d (G.R (G.R y)) := G.gpp cd.d3 (G.c f1878) f981 g2221 (G.d f168)
    have f2238 : G.Pos (G.R (G.R a)) a (G.R y) := G.rotP rfl (G.cube a).symm rfl f2222
    have f2240 : G.Pos (G.R a) (G.R u) y := G.gpp f104 (G.c h1876) f201 f2222 f168
    have f2243 : G.Pos (G.R a) (G.R d) y := G.gpp f167 (G.c h1876) f204 f2222 f168
    have f2246 : G.Pos (G.R (G.R a)) y b := G.gpp f2218 (G.c f84) (G.c f2222) (G.d f1080) (G.c f168)
    have f2254 : G.Pos b a (G.R y) := G.gpm f2091 (G.c f2223) (G.c cu.c1) (G.d f825) f2076
    have f2255 : G.Pos a (G.R y) u := G.gpp (G.c f2254) f2224 (G.d f822) cu.c1 f2223
    have f2256 : G.Pos a (G.R y) d := G.gpp f2255 f2227 (G.d f822) ldu.u0 f2224
    have f2257 : G.Pos a (G.R y) v := G.gpp (G.c f2254) f2225 (G.d f822) cv.c1 f2223
    have f2260 : G.Pos a (G.R y) w := G.gpp (G.c f2254) f2226 (G.d f822) cw.c1 f2223
    have f2269 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R y) := G.gpp f902 (G.c f1877) f896 f2238 (G.c f168)
    have f2271 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R y) := G.gpp f1102 (G.c f1877) f1103 f2238 (G.c f168)
    have f2272 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R y) := G.gpp f1135 (G.c f1877) f1136 f2238 (G.c f168)
    have f2283 : G.Pos (G.R (G.R b)) (G.R (G.R a)) y := G.gpm f2108 (G.c f2269) f919 (G.d tb.t2) f2085
    have f2286 : G.Pos (G.R (G.R a)) y (G.R (G.R v)) := G.gpp (G.c f2283) f2271 (G.d ta.t2) f1076 f2269
    have f2289 : G.Pos (G.R (G.R a)) y (G.R (G.R w)) := G.gpp (G.c f2283) f2272 (G.d ta.t2) f1112 f2269
    have g2290 : G.Pos a (G.R (G.R d)) y := by
      rcases G.gp ma (G.memR (G.memR md)) my (Dis.n02 disad) (Dis.n00 disay) (Dis.n20 disdy) with h | h
      · exact h
      · exfalso
        have f3910 : G.Pos (G.R a) (G.R y) d := G.rotP rfl rfl (G.cube d).symm h
        have f3911 : G.Pos a b y := G.gpp hab.t1 h (G.c f1651) h1876 f1307
        have f3912 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1139) f979 h f1307
        have f3916 : G.Pos a y (G.R (G.R v)) := G.gpq h1876 (G.d f1652) f1305 h f1307
        have f3921 : G.Pos a y (G.R (G.R e)) := G.gpq h1876 (G.d f1654) f1454 h f1307
        have f3923 : G.Pos a y (G.R (G.R f)) := G.gpq h1876 (G.d f1655) f1455 h f1307
        have f3924 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d ta.t0) f1307 h g2215 h1876
        have f3962 : G.Pos d (G.R (G.R b)) (G.R y) := G.gpq (G.d f1141) (G.d f2256) (G.d f3910) (G.c f947) (G.c cd.d3)
        have f3968 : G.Pos d (G.R (G.R v)) (G.R y) := G.gpq (G.d f1326) (G.d f2256) (G.d f3910) (G.c f1345) (G.c cd.d3)
        have f3978 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d ta.t0) (G.c f916) f3912 (G.c f2254) f3911
        have f3980 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpm (G.d ta.t0) (G.d f88) f3916 (G.c f2254) f3911
        have f3982 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d ta.t0) (G.d f92) f3921 (G.c f2254) f3911
        have f3983 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d ta.t0) (G.d f94) f3923 (G.c f2254) f3911
        have f4105 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpn f2007 (G.d f1139) (G.c f3924) f1503 (G.d f1307)
        have f4107 : G.Pos (G.R (G.R d)) (G.R (G.R v)) (G.R y) := G.gpn f2007 f1652 (G.c f3924) f1511 (G.d f1307)
        have f4109 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2007 f1654 (G.c f3924) (G.c f1672) (G.d f1307)
        have f4110 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpn f2007 f1655 (G.c f3924) (G.c f1698) (G.d f1307)
        have f4270 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3978) f1656 (G.c f3962) f1412 (G.d f947)
        have f4271 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3978) f1657 (G.c f3962) f1480 (G.d f947)
        have f4272 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3980) (G.c f1659) (G.c f3968) f1771 (G.d f1345)
        have f4273 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3980) (G.c f1660) (G.c f3968) f1792 (G.d f1345)
        have f4280 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2032) f1768 (G.c f3982) (G.c f1821) (G.d f1454)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), f3924, (G.d f1768), (G.c f1771), (G.c f1412), f3982, (G.c f1792), (G.c f1480), f3983, (G.c f1255), f3980, f3978, (G.c f1767), (G.c f1770), (G.c f1743), f4109, (G.c f1791), (G.c f1776), f4110, (G.c f1544), f4107, f4105, (G.c f1829), (G.c f1817), f4280, (G.c f1545), (G.d f4272), (G.d f4270), (G.c f1546), (G.d f4273), (G.d f4271), (G.d f2086)⟩
    have g2293 : G.Pos a (G.R y) (G.R (G.R d)) := by
      rcases G.gp ma (G.memR (G.memR md)) (G.memR my) (Dis.n02 disad) (Dis.n01 disay) (Dis.n21 disdy) with h | h
      · exfalso
        have f3744 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm h f979 (G.c f1139) g2215 f1307
        have f3746 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpm h f1305 (G.d f1652) g2215 f1307
        have f3748 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm h f1454 (G.d f1654) g2215 f1307
        have f3749 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm h f1455 (G.d f1655) g2215 f1307
        have f3750 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpn f2007 (G.d f1139) (G.c h) f1503 (G.d f1307)
        have f3752 : G.Pos (G.R (G.R d)) (G.R (G.R v)) (G.R y) := G.gpn f2007 f1652 (G.c h) f1511 (G.d f1307)
        have f3754 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2007 f1654 (G.c h) (G.c f1672) (G.d f1307)
        have f3755 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpn f2007 f1655 (G.c h) (G.c f1698) (G.d f1307)
        have f3775 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3744) (G.d f1688) (G.c f2028) f1412 (G.d f979)
        have f3777 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3744) (G.d f1725) (G.c f2028) f1480 (G.d f979)
        have f3805 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3746) (G.d f1689) (G.c f2030) f1771 (G.d f1305)
        have f3806 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3746) (G.d f1726) (G.c f2030) f1792 (G.d f1305)
        have f3809 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2032) f1768 (G.c f3748) (G.c f1821) (G.d f1454)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), h, (G.d f1768), (G.c f1771), (G.c f1412), f3748, (G.c f1792), (G.c f1480), f3749, (G.c f1255), f3746, f3744, (G.c f1767), (G.c f1770), (G.c f1743), f3754, (G.c f1791), (G.c f1776), f3755, (G.c f1544), f3752, f3750, (G.c f1829), (G.c f1817), f3809, (G.c f1545), (G.d f3805), (G.d f3775), (G.c f1546), (G.d f3806), (G.d f3777), (G.d f2086)⟩
      · exact h
    have f2294 : G.Pos (G.R a) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm g2293
    have f2295 : G.Pos (G.R (G.R a)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f2294
    have g2296 : G.Pos a (G.R (G.R e)) y := by
      rcases G.gp ma (G.memR (G.memR me)) my (Dis.n02 disae) (Dis.n00 disay) (Dis.n20 disey) with h | h
      · exact h
      · exfalso
        have f3334 : G.Pos a b y := G.gpp hab.t1 h (G.d f92) h1876 f1454
        have f3335 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1412) f979 h f1454
        have f3402 : G.Pos y (G.R (G.R b)) b := G.gpp (G.c f3335) (G.c f2246) (G.d f2283) (G.d f3334) (G.c f2218)
        have f3423 : G.Pos (G.R (G.R b)) (G.R a) y := G.gpq (G.d f979) f2283 (G.d f3335) (G.c f896) (G.c f902)
        exact G.no7 ma mb (G.memR ma) (G.memR md) (G.memR (G.memR ma)) my (G.memR (G.memR mb))
          ⟨hab.t1, f1082, f1080, f3334, (G.c f916), (G.d f204), (G.d f168), h1876, f979, (G.c f910), (G.d f2040), (G.c f1253), (G.d f2218), (G.d f902), f3335, (G.d f227), (G.d f84), (G.c f1945), (G.d f937), (G.d f298), g1996, f1185, (G.d f2246), (G.d f1170), (G.d f3402), f167, f2243, (G.d f413), f2222, (G.d f896), (G.c f3423), (G.d f2295), f415, (G.c f2017), (G.c f2283)⟩
    have g2302 : G.Pos a (G.R y) (G.R (G.R e)) := by
      rcases G.gp ma (G.memR (G.memR me)) (G.memR my) (Dis.n02 disae) (Dis.n01 disay) (Dis.n21 disey) with h | h
      · exfalso
        have f3200 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm h f979 (G.c f1412) g2215 f1454
        have f3221 : G.Pos (G.R (G.R b)) (G.R y) b := G.gpp (G.c f3200) (G.c f937) (G.c f2028) f916 (G.d f979)
        have f3295 : G.Pos b v (G.R y) := G.gpq cv.c3 f2254 (G.d f3221) (G.c cv.c1) (G.d f916)
        have f3296 : G.Pos b w (G.R y) := G.gpq cw.c3 f2254 (G.d f3221) (G.c cw.c1) (G.d f916)
        exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f2254), f2260, f2257, f2255, g2293, cw.c1, cv.c1, cu.c1, (G.c f1651), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f3296), (G.d f3295), (G.d f2091), (G.d g2005), (G.c g2200), (G.c f2105), (G.c f2010), (G.c f2104), (G.c f2009), (G.c f2008), (G.c rvw.u0), (G.c ruw.u0), (G.c f1806), (G.c ruv.u0), (G.c f1799), (G.c f1601), (G.c buvw.u0), (G.c f1805), (G.c f1736), (G.c f1728)⟩
      · exact h
    have f2303 : G.Pos (G.R a) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm g2302
    have f2305 : G.Pos (G.R (G.R a)) y (G.R e) := G.rotP rfl (G.cube y).symm rfl f2303
    have f2307 : G.Pos (G.R (G.R a)) y (G.R u) := G.gpp f2218 (G.d f247) f2305 f907 f911
    have g2308 : G.Pos a (G.R (G.R f)) y := by
      rcases G.gp ma (G.memR (G.memR mf)) my (Dis.n02 disaf) (Dis.n00 disay) (Dis.n20 disfy) with h | h
      · exact h
      · exfalso
        have f2808 : G.Pos a b y := G.gpp hab.t1 h (G.d f94) h1876 f1455
        have f2809 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1480) f979 h f1455
        have f2875 : G.Pos y (G.R (G.R b)) b := G.gpp (G.c f2809) (G.c f2246) (G.d f2283) (G.d f2808) (G.c f2218)
        have f2903 : G.Pos (G.R (G.R b)) (G.R a) y := G.gpq (G.d f979) f2283 (G.d f2809) (G.c f896) (G.c f902)
        have f2910 : G.Pos (G.R (G.R b)) (G.R u) y := G.gpq (G.d f944) f2283 (G.d f2809) (G.c f897) (G.c f902)
        exact G.no7 ma mb (G.memR ma) (G.memR mu) (G.memR (G.memR ma)) my (G.memR (G.memR mb))
          ⟨hab.t1, (G.d f112), f1080, f2808, (G.c f916), (G.d f201), (G.d f168), h1876, f979, (G.c f907), f2063, f944, (G.d f2218), (G.d f902), f2809, f124, (G.d f84), (G.c f1945), (G.d f937), f146, f1938, f951, (G.d f2246), (G.d f1170), (G.d f2875), f104, f2240, f903, f2222, (G.d f896), (G.c f2903), (G.d f2307), (G.d f897), (G.c f2910), (G.c f2283)⟩
    have g2314 : G.Pos b (G.R y) (G.R b) := by
      rcases G.gp mb (G.memR mb) (G.memR my) (rne01 nb) (Dis.n01 disby) (Dis.n11 disby) with h | h
      · exfalso
        have f2617 : G.Pos b v (G.R y) := G.gpq f914 f2254 h (G.c cv.c1) f14
        have f2619 : G.Pos b w (G.R y) := G.gpq (G.c f931) f2254 h (G.c cw.c1) f14
        exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f2254), f2260, f2257, f2255, g2293, cw.c1, cv.c1, cu.c1, (G.c f1651), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f2619), (G.d f2617), (G.d f2091), (G.d g2005), (G.c g2200), (G.c f2105), (G.c f2010), (G.c f2104), (G.c f2009), (G.c f2008), (G.c rvw.u0), (G.c ruw.u0), (G.c f1806), (G.c ruv.u0), (G.c f1799), (G.c f1601), (G.c buvw.u0), (G.c f1805), (G.c f1736), (G.c f1728)⟩
      · exact h
    have f2315 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl g2314
    have f2327 : G.Pos (G.R (G.R b)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f2315
    have f2366 : G.Pos b (G.R (G.R v)) y := G.gpq f126 (G.d f2327) (G.c f1945) (G.c f1261) (G.d f937)
    have f2367 : G.Pos b (G.R (G.R w)) y := G.gpq f128 (G.d f2327) (G.c f1945) (G.c f1262) (G.d f937)
    have f2369 : G.Pos (G.R (G.R b)) y a := G.gpn (G.c f902) f2327 f916 f2283 (G.c f1170)
    have f2373 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f2369 f1247 f2327 f1139 f916
    have f2374 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f2369 f1430 f2327 f1412 f916
    have f2375 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f2369 f1481 f2327 f1480 f916
    have f2406 : G.Pos (G.R (G.R v)) y a := G.gpn (G.c f1102) (G.c f2366) (G.c f88) (G.d f2286) (G.c f1172)
    have f2410 : G.Pos (G.R (G.R v)) y (G.R (G.R d)) := G.gpp f2406 (G.c f1500) (G.c f2366) (G.c f1652) (G.c f88)
    have f2411 : G.Pos (G.R (G.R v)) y (G.R (G.R e)) := G.gpp f2406 (G.d f1749) (G.c f2366) f1771 (G.c f88)
    have f2412 : G.Pos (G.R (G.R v)) y (G.R (G.R f)) := G.gpp f2406 (G.d f1780) (G.c f2366) f1792 (G.c f88)
    have f2413 : G.Pos (G.R (G.R w)) y a := G.gpn (G.c f1135) (G.c f2367) (G.c f90) (G.d f2289) (G.c f1173)
    have f2417 : G.Pos (G.R (G.R w)) y (G.R (G.R d)) := G.gpp f2413 (G.c f1501) (G.c f2367) (G.c f1653) (G.c f90)
    have f2418 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp f2413 (G.d f1750) (G.c f2367) (G.c f1773) (G.c f90)
    have f2419 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp f2413 (G.d f1781) (G.c f2367) (G.c f1794) (G.c f90)
    have f2425 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.c f1743) (G.c g2290) f1654 (G.d f2373) (G.d f1139)
    have f2426 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpp (G.c f1776) (G.c g2290) f1655 (G.d f2373) (G.d f1139)
    have f2427 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpp (G.c f1817) (G.c g2296) f1768 (G.d f2374) (G.d f1412)
    have g2590 : G.Pos b v (G.R y) := by
      rcases G.gp mb mv (G.memR my) (Dis.n00 disbv) (Dis.n01 disby) (Dis.n01 disvy) with h | h
      · exact h
      · exfalso
        have f2602 : G.Pos (G.R b) (G.R (G.R y)) (G.R v) := G.rotP rfl rfl rfl h
        have f2605 : G.Pos (G.R (G.R b)) y (G.R (G.R v)) := G.rotP rfl (G.cube y).symm rfl f2602
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) my
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), g2290, (G.d f1768), (G.c f1771), (G.c f1412), g2296, (G.c f1792), (G.c f1480), g2308, (G.c f1255), (G.d f2406), (G.d f2369), (G.c f1767), (G.c f1770), (G.c f1743), f2425, (G.c f1791), (G.c f1776), f2426, (G.c f1544), (G.d f2410), (G.d f2373), (G.c f1829), (G.c f1817), f2427, (G.c f1545), (G.d f2411), (G.d f2374), (G.c f1546), (G.d f2412), (G.d f2375), (G.d f2605)⟩
    rcases G.gp mb mw (G.memR my) (Dis.n00 disbw) (Dis.n01 disby) (Dis.n01 diswy) with h | h
    · exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
        ⟨(G.c f2254), f2260, f2257, f2255, g2293, cw.c1, cv.c1, cu.c1, (G.c f1651), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d h), (G.d g2590), (G.d f2091), (G.d g2005), (G.c g2200), (G.c f2105), (G.c f2010), (G.c f2104), (G.c f2009), (G.c f2008), (G.c rvw.u0), (G.c ruw.u0), (G.c f1806), (G.c ruv.u0), (G.c f1799), (G.c f1601), (G.c buvw.u0), (G.c f1805), (G.c f1736), (G.c f1728)⟩
    · have f2600 : G.Pos (G.R b) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl h
      have f2601 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f2600
      exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
        ⟨(G.d f1654), (G.d f1655), (G.d f1653), (G.c f1139), g2290, (G.d f1768), (G.d f1773), (G.c f1412), g2296, (G.d f1794), (G.c f1480), g2308, (G.c f1256), (G.d f2413), (G.d f2369), (G.c f1767), (G.d f1775), (G.c f1743), f2425, (G.d f1796), (G.c f1776), f2426, (G.c f1549), (G.d f2417), (G.d f2373), (G.d f1831), (G.c f1817), f2427, (G.c f1550), (G.d f2418), (G.d f2374), (G.c f1551), (G.d f2419), (G.d f2375), (G.d f2601)⟩
  · have h10373 := h
    have f10374 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl h10373
    have f10375 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f10374
    have g10376 : G.Pos a y b := by
      rcases G.gp ma mb my (Dis.n00 disab) (Dis.n00 disay) (Dis.n00 disby) with h | h
      · exfalso
        have f15900 : G.Pos (G.R a) (G.R b) (G.R y) := G.rotP rfl rfl rfl h
        have f15901 : G.Pos a y (G.R (G.R a)) := G.gpq h (G.d f168) f1080 h10373 hab.t1
        have f15903 : G.Pos a y (G.R (G.R b)) := G.gpq h f979 (G.c f916) h10373 hab.t1
        have f15907 : G.Pos a y (G.R (G.R v)) := G.gpq h f1305 (G.d f88) h10373 hab.t1
        have f15911 : G.Pos a y (G.R (G.R d)) := G.gpq h f1307 (G.c f1651) h10373 hab.t1
        have f15913 : G.Pos a y (G.R (G.R e)) := G.gpq h f1454 (G.d f92) h10373 hab.t1
        have f15915 : G.Pos a y (G.R (G.R f)) := G.gpq h f1455 (G.d f94) h10373 hab.t1
        have f15921 : G.Pos y (G.R (G.R b)) b := G.gpq tb.t2 (G.d h) tb.t0 (G.c f15903) ta.t0
        have f15925 : G.Pos y (G.R (G.R v)) b := G.gpq tv.t2 (G.d h) tb.t0 (G.c f15907) ta.t0
        have f15929 : G.Pos y (G.R (G.R d)) b := G.gpq td.t2 (G.d h) tb.t0 (G.c f15911) ta.t0
        have f15931 : G.Pos y (G.R (G.R e)) b := G.gpq te.t2 (G.d h) tb.t0 (G.c f15913) ta.t0
        have f15935 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R y)) := G.rotP rfl rfl rfl f15900
        have f15970 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10375) f15903 (G.d f902) (G.d f1853) f15901
        have f15972 : G.Pos a (G.R (G.R v)) (G.R (G.R y)) := G.gpm (G.d f10375) f15907 (G.d f1102) (G.d f1853) f15901
        have f15974 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10375) f15911 (G.d f1303) (G.d f1853) f15901
        have f15975 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10375) f15913 (G.d f1445) (G.d f1853) f15901
        have f15976 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10375) f15915 (G.d f1489) (G.d f1853) f15901
        have f15999 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.gpq f1139 (G.c f15921) (G.d f15903) f1247 f916
        have f16000 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1412 (G.c f15921) (G.d f15903) f1430 f916
        have f16001 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f1480 (G.c f15921) (G.d f15903) f1481 f916
        have f16006 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15970) f15999 (G.d f1855) f1139 (G.d f15903)
        have f16007 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15970) f16000 (G.d f1855) f1412 (G.d f15903)
        have f16008 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15970) f16001 (G.d f1855) f1480 (G.d f15903)
        have f16029 : G.Pos (G.R (G.R v)) (G.R (G.R d)) y := G.gpq (G.c f1652) (G.c f15925) (G.d f15907) (G.c f1500) (G.c f88)
        have f16030 : G.Pos (G.R (G.R v)) (G.R (G.R e)) y := G.gpq f1771 (G.c f15925) (G.d f15907) (G.d f1749) (G.c f88)
        have f16031 : G.Pos (G.R (G.R v)) (G.R (G.R f)) y := G.gpq f1792 (G.c f15925) (G.d f15907) (G.d f1780) (G.c f88)
        have f16036 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15972) f16029 (G.d f1861) (G.c f1652) (G.d f15907)
        have f16037 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15972) f16030 (G.d f1861) f1771 (G.d f15907)
        have f16038 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15972) f16031 (G.d f1861) f1792 (G.d f15907)
        have f16058 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpm (G.c f1673) (G.d f15911) (G.c f15929) f1654 f1651
        have f16059 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpm (G.c f1699) (G.d f15911) (G.c f15929) f1655 f1651
        have f16061 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.d f1867) f1654 (G.c f15974) f16058 (G.d f15911)
        have f16062 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1867) f1655 (G.c f15974) f16059 (G.d f15911)
        have f16067 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm f1818 (G.d f15913) (G.c f15931) f1768 (G.c f92)
        have f16070 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1870) f1768 (G.c f15975) f16067 (G.d f15913)
        have f16130 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp (G.c f15970) (G.c f1076) (G.c f15935) f1255 (G.c f902)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), f15974, (G.d f1768), (G.c f1771), (G.c f1412), f15975, (G.c f1792), (G.c f1480), f15976, (G.c f1255), f15972, f15970, (G.c f1767), (G.c f1770), (G.c f1743), f16061, (G.c f1791), (G.c f1776), f16062, (G.c f1544), (G.d f16036), (G.d f16006), (G.c f1829), (G.c f1817), f16070, (G.c f1545), (G.d f16037), (G.d f16007), (G.c f1546), (G.d f16038), (G.d f16008), (G.d f16130)⟩
      · exact h
    have f10377 : G.Pos (G.R a) (G.R y) (G.R b) := G.rotP rfl rfl rfl g10376
    have f10378 : G.Pos a y u := G.gpp g10376 cu.c2 h10373 cu.c1 hab.t1
    have f10379 : G.Pos a y v := G.gpp g10376 cv.c2 h10373 cv.c1 hab.t1
    have f10380 : G.Pos a y w := G.gpp g10376 cw.c2 h10373 cw.c1 hab.t1
    have f10384 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl f10377
    have f10388 : G.Pos (G.R a) (G.R y) (G.R d) := G.gpp f10377 f167 f10374 f228 f71
    have f10389 : G.Pos (G.R a) (G.R y) (G.R e) := G.gpp f10377 f199 f10374 (G.d f396) f71
    have f10390 : G.Pos (G.R a) (G.R y) (G.R f) := G.gpp f10377 f218 f10374 (G.d f470) f71
    have f10391 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R u)) := G.gpp f10384 f1055 f10375 (G.d f919) f902
    have f10392 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp f10384 f1102 f10375 f1076 f902
    have f10393 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp f10384 f1135 f10375 f1112 f902
    have f10394 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f10384 f1303 f10375 f1492 f902
    have f10395 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f10384 f1445 f10375 (G.d f1744) f902
    have g10397 : G.Pos a (G.R d) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR md) (G.memR (G.memR my)) (Dis.n01 disad) (Dis.n02 disay) (Dis.n12 disdy) with h | h
      · exact h
      · exfalso
        have f15302 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f168) h (G.d f204) (G.d f10375) (G.c f910)
        have f15309 : G.Pos a y (G.R d) := G.gpq (G.d f1853) (G.d f204) h h10373 f15302
        have f15311 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10375) (G.c f1253) (G.d f902) h (G.c f910)
        have f15313 : G.Pos a (G.R (G.R u)) (G.R (G.R y)) := G.gpm (G.d f10375) f1309 (G.d f1055) h (G.c f910)
        have f15315 : G.Pos a (G.R (G.R v)) (G.R (G.R y)) := G.gpm (G.d f10375) f1312 (G.d f1102) h (G.c f910)
        have f15319 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10375) f1321 (G.d f1303) h (G.c f910)
        have f15321 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10375) (G.d f1389) (G.d f1445) h (G.c f910)
        have f15323 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10375) (G.d f1390) (G.d f1489) h (G.c f910)
        have f15324 : G.Pos a (G.R d) (G.R y) := G.gpm (G.d ta.t0) h f15309 (G.d f822) (G.d f1853)
        have f15325 : G.Pos (G.R d) (G.R (G.R y)) (G.R a) := G.gpm (G.c f204) (G.d f835) (G.d h) (G.d f10388) (G.c f15324)
        have f15327 : G.Pos (G.R (G.R y)) (G.R d) (G.R (G.R b)) := G.gpq f1869 (G.d f15311) f1855 (G.c h) f1853
        have f15328 : G.Pos (G.R (G.R y)) (G.R d) (G.R (G.R u)) := G.gpq f1869 (G.d f15313) f1858 (G.c h) f1853
        have f15374 : G.Pos (G.R a) (G.R (G.R a)) (G.R (G.R y)) := G.gpq f167 (G.d f15302) (G.d f15325) f168 f204
        have f15375 : G.Pos (G.R a) (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1446) (G.d f15302) f15374 (G.c f1454) f168
        have f15379 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f413) (G.d f15302) (G.d f15325) (G.c f979) f204
        have f15381 : G.Pos (G.R a) (G.R (G.R u)) (G.R (G.R y)) := G.gpq (G.d f414) (G.d f15302) (G.d f15325) (G.c f1019) f204
        have f15383 : G.Pos (G.R a) (G.R (G.R v)) (G.R (G.R y)) := G.gpq (G.d f581) (G.d f15302) (G.d f15325) (G.c f1305) f204
        have f15482 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15311) (G.d f1503) (G.c f15379) f1139 (G.d f979)
        have f15484 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15311) (G.d f1688) (G.c f15379) f1412 (G.d f979)
        have f15486 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15311) (G.d f1725) (G.c f15379) f1480 (G.d f979)
        have f15491 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp (G.c f15311) (G.c f527) (G.d f15327) f1255 f1253
        have f15536 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15313) (G.d f1504) (G.c f15381) f1491 (G.d f1019)
        have f15539 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R y)) := G.gpn (G.d f15328) f1560 (G.c f15313) (G.d f351) (G.d f1309)
        have f15541 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.d f15328) f1562 (G.c f15313) (G.d f314) (G.d f1309)
        have f15542 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f15328) f1563 (G.c f15313) (G.d f331) (G.d f1309)
        have f15543 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R v)) := G.gpq (G.d f15319) (G.d f15539) (G.d f15315) (G.c f15536) (G.d f15313)
        have f15545 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R e)) := G.gpq (G.d f15319) (G.d f15541) (G.d f15321) (G.c f15536) (G.d f15313)
        have f15546 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f15319) (G.d f15542) (G.d f15323) (G.c f15536) (G.d f15313)
        have f15553 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15315) (G.d f1689) (G.c f15383) f1771 (G.d f1305)
        have f15554 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15315) (G.d f1726) (G.c f15383) f1792 (G.d f1305)
        have f15568 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f15375) f1768 (G.c f15321) (G.c f1821) (G.d f1454)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), f15319, (G.d f1768), (G.c f1771), (G.c f1412), f15321, (G.c f1792), (G.c f1480), f15323, (G.c f1255), f15315, f15311, (G.c f1767), (G.c f1770), (G.c f1743), (G.c f15545), (G.c f1791), (G.c f1776), (G.c f15546), (G.c f1544), (G.c f15543), (G.d f15482), (G.c f1829), (G.c f1817), f15568, (G.c f1545), (G.d f15553), (G.d f15484), (G.c f1546), (G.d f15554), (G.d f15486), (G.d f15491)⟩
    have f10398 : G.Pos (G.R a) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm g10397
    have g10400 : G.Pos a (G.R e) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR me) (G.memR (G.memR my)) (Dis.n01 disae) (Dis.n02 disay) (Dis.n12 disey) with h | h
      · exact h
      · exfalso
        have f14720 : G.Pos (G.R a) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl h
        have f14721 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f168) h (G.d f205) (G.d f10375) (G.c f911)
        have f14727 : G.Pos a y (G.R e) := G.gpq (G.d f1853) (G.d f205) h h10373 f14721
        have f14729 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10375) f1040 (G.d f902) h (G.c f911)
        have f14733 : G.Pos a (G.R (G.R v)) (G.R (G.R y)) := G.gpm (G.d f10375) f1313 (G.d f1102) h (G.c f911)
        have f14737 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10375) f1322 (G.d f1303) h (G.c f911)
        have f14739 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10375) f1464 (G.d f1445) h (G.c f911)
        have f14741 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10375) f1465 (G.d f1489) h (G.c f911)
        have f14742 : G.Pos a (G.R e) (G.R y) := G.gpm (G.d ta.t0) h f14727 (G.d f822) (G.d f1853)
        have f14743 : G.Pos (G.R e) (G.R (G.R y)) (G.R a) := G.gpm (G.c f205) (G.d f838) (G.d h) (G.d f10389) (G.c f14742)
        have f14745 : G.Pos (G.R (G.R y)) (G.R e) (G.R (G.R b)) := G.gpq f1872 (G.d f14729) f1855 (G.c h) f1853
        have f14770 : G.Pos (G.R a) y (G.R e) := G.gpn f205 f14720 (G.d f418) (G.d h10373) (G.c f1454)
        have f14775 : G.Pos (G.R a) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f14743) f14720 (G.d f418) (G.d f1854) f14770
        have f14796 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f718) (G.d f14721) (G.d f14743) (G.c f979) f205
        have f14800 : G.Pos (G.R a) (G.R (G.R v)) (G.R (G.R y)) := G.gpq f642 (G.d f14721) (G.d f14743) (G.c f1305) f205
        have f14804 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f380 (G.d f14721) (G.d f14743) (G.c f1307) f205
        have f14896 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14729) (G.d f1503) (G.c f14796) f1139 (G.d f979)
        have f14898 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14729) (G.d f1688) (G.c f14796) f1412 (G.d f979)
        have f14900 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14729) (G.d f1725) (G.c f14796) f1480 (G.d f979)
        have f14904 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp (G.c f14729) (G.c f706) (G.d f14745) f1255 (G.d f1040)
        have f14958 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14733) (G.d f1511) (G.c f14800) (G.c f1652) (G.d f1305)
        have f14959 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14733) (G.d f1689) (G.c f14800) f1771 (G.d f1305)
        have f14960 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14733) (G.d f1726) (G.c f14800) f1792 (G.d f1305)
        have f14975 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.c f14804) f1654 (G.c f14737) (G.c f1672) (G.d f1307)
        have f14976 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f14804) f1655 (G.c f14737) (G.c f1698) (G.d f1307)
        have f14980 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f14775) f1768 (G.c f14739) (G.c f1821) (G.d f1454)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), f14737, (G.d f1768), (G.c f1771), (G.c f1412), f14739, (G.c f1792), (G.c f1480), f14741, (G.c f1255), f14733, f14729, (G.c f1767), (G.c f1770), (G.c f1743), f14975, (G.c f1791), (G.c f1776), f14976, (G.c f1544), (G.d f14958), (G.d f14896), (G.c f1829), (G.c f1817), f14980, (G.c f1545), (G.d f14959), (G.d f14898), (G.c f1546), (G.d f14960), (G.d f14900), (G.d f14904)⟩
    have f10401 : G.Pos (G.R a) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm g10400
    have g10403 : G.Pos a (G.R f) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disaf) (Dis.n02 disay) (Dis.n12 disfy) with h | h
      · exact h
      · exfalso
        have f14134 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f168) h (G.d f221) (G.d f10375) (G.c f912)
        have f14139 : G.Pos a y (G.R f) := G.gpq (G.d f1853) (G.d f221) h h10373 f14134
        have f14141 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f10375) f1041 (G.d f902) h (G.c f912)
        have f14145 : G.Pos a (G.R (G.R v)) (G.R (G.R y)) := G.gpm (G.d f10375) f1314 (G.d f1102) h (G.c f912)
        have f14149 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10375) f1323 (G.d f1303) h (G.c f912)
        have f14151 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10375) f1466 (G.d f1445) h (G.c f912)
        have f14153 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10375) f1467 (G.d f1489) h (G.c f912)
        have f14154 : G.Pos a (G.R f) (G.R y) := G.gpm (G.d ta.t0) h f14139 (G.d f822) (G.d f1853)
        have f14155 : G.Pos (G.R f) (G.R (G.R y)) (G.R a) := G.gpm (G.c f221) (G.d f841) (G.d h) (G.d f10390) (G.c f14154)
        have f14157 : G.Pos (G.R (G.R y)) (G.R f) (G.R (G.R b)) := G.gpq f1875 (G.d f14141) f1855 (G.c h) f1853
        have f14207 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f802) (G.d f14134) (G.d f14155) (G.c f979) f221
        have f14211 : G.Pos (G.R a) (G.R (G.R v)) (G.R (G.R y)) := G.gpq f643 (G.d f14134) (G.d f14155) (G.c f1305) f221
        have f14215 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f384 (G.d f14134) (G.d f14155) (G.c f1307) f221
        have f14217 : G.Pos (G.R a) (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f434) (G.d f14134) (G.d f14155) (G.c f1454) f221
        have f14303 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14141) (G.d f1503) (G.c f14207) f1139 (G.d f979)
        have f14305 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14141) (G.d f1688) (G.c f14207) f1412 (G.d f979)
        have f14307 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14141) (G.d f1725) (G.c f14207) f1480 (G.d f979)
        have f14311 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp (G.c f14141) (G.c f762) (G.d f14157) f1255 (G.d f1041)
        have f14372 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14145) (G.d f1511) (G.c f14211) (G.c f1652) (G.d f1305)
        have f14373 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f14145) (G.d f1689) (G.c f14211) f1771 (G.d f1305)
        have f14374 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f14145) (G.d f1726) (G.c f14211) f1792 (G.d f1305)
        have f14390 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.c f14215) f1654 (G.c f14149) (G.c f1672) (G.d f1307)
        have f14391 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f14215) f1655 (G.c f14149) (G.c f1698) (G.d f1307)
        have f14396 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f14217) f1768 (G.c f14151) (G.c f1821) (G.d f1454)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), f14149, (G.d f1768), (G.c f1771), (G.c f1412), f14151, (G.c f1792), (G.c f1480), f14153, (G.c f1255), f14145, f14141, (G.c f1767), (G.c f1770), (G.c f1743), f14390, (G.c f1791), (G.c f1776), f14391, (G.c f1544), (G.d f14372), (G.d f14303), (G.c f1829), (G.c f1817), f14396, (G.c f1545), (G.d f14373), (G.d f14305), (G.c f1546), (G.d f14374), (G.d f14307), (G.d f14311)⟩
    have f10404 : G.Pos (G.R a) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm g10403
    have g10406 : G.Pos b u y := by
      rcases G.gp mb mu my (Dis.n00 disbu) (Dis.n00 disby) (Dis.n00 disuy) with h | h
      · exact h
      · exfalso
        have f13696 : G.Pos (G.R b) (G.R y) (G.R u) := G.rotP rfl rfl rfl h
        have f13697 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h (G.d f67) (G.d g10376) (G.c cu.c1)
        have f13698 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1080) h f1182 (G.d g10376) (G.c cu.c1)
        have f13700 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f916) h cu.c3 (G.d g10376) (G.c cu.c1)
        have f13705 : G.Pos b y (G.R (G.R v)) := G.gpn f88 h (G.c ruv.u2) (G.d g10376) (G.c cu.c1)
        have f13713 : G.Pos b y (G.R (G.R e)) := G.gpn f92 h (G.c rue.u2) (G.d g10376) (G.c cu.c1)
        have f13716 : G.Pos b y (G.R (G.R f)) := G.gpn f94 h (G.c ruf.u2) (G.d g10376) (G.c cu.c1)
        have f13719 : G.Pos u y (G.R (G.R a)) := G.gpm (G.d f1182) (G.d f10378) (G.d h) (G.c f980) (G.d cu.c1)
        have f13721 : G.Pos u y (G.R (G.R b)) := G.gpm (G.d cu.c3) (G.d f10378) (G.d h) (G.c f943) (G.d cu.c1)
        have f13725 : G.Pos u y (G.R (G.R v)) := G.gpm ruv.u2 (G.d f10378) (G.d h) f1438 (G.d cu.c1)
        have f13731 : G.Pos u y (G.R (G.R e)) := G.gpm rue.u2 (G.d f10378) (G.d h) f1036 (G.d cu.c1)
        have f13735 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl f13696
        have f13781 : G.Pos y (G.R (G.R e)) a := G.gpq (G.d f10401) (G.c g10376) (G.c h10373) (G.c f13713) (G.c f13697)
        have f13782 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f10404) (G.c g10376) (G.c h10373) (G.c f13716) (G.c f13697)
        have f13785 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g10376) ta.t0 (G.c f13698) tb.t0
        have f13801 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1810 (G.d f13700) (G.d f13721) f1430 (G.c cu.c3)
        have f13802 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f1814 (G.d f13700) (G.d f13721) f1481 (G.c cu.c3)
        have f13829 : G.Pos (G.R (G.R v)) (G.R (G.R e)) y := G.gpq f1812 (G.d f13705) (G.d f13725) (G.d f1749) (G.d ruv.u2)
        have f13830 : G.Pos (G.R (G.R v)) (G.R (G.R f)) y := G.gpq f1815 (G.d f13705) (G.d f13725) (G.d f1780) (G.d ruv.u2)
        have f13831 : G.Pos y (G.R (G.R v)) a := G.gpq tv.t2 (G.c g10376) ta.t0 (G.c f13705) tb.t0
        have f13865 : G.Pos (G.R (G.R e)) (G.R (G.R d)) y := G.gpq (G.c f1654) (G.d f13713) (G.c f13781) f1673 (G.c f92)
        have f13866 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm f1818 (G.c f13781) (G.d f13713) f1768 (G.c f92)
        have f13885 : G.Pos (G.R (G.R f)) (G.R (G.R d)) y := G.gpq (G.c f1655) (G.d f13716) (G.c f13782) f1699 (G.c f94)
        have f13901 : G.Pos (G.R (G.R a)) (G.R (G.R y)) u := G.gpp f10375 (G.d f13719) (G.d f1852) (G.d f980) (G.c f13785)
        have f13911 : G.Pos u (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f13901) f13721 (G.d f1188) (G.d f1859) f13719
        have f13913 : G.Pos u (G.R (G.R v)) (G.R (G.R y)) := G.gpm (G.d f13901) f13725 (G.d f1190) (G.d f1859) f13719
        have f13915 : G.Pos u (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f13901) f13731 (G.d f1447) (G.d f1859) f13719
        have f13922 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f13911) f13801 (G.d f1855) f1810 (G.d f13721)
        have f13923 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f13911) f13802 (G.d f1855) f1814 (G.d f13721)
        have f13935 : G.Pos (G.R (G.R v)) (G.R (G.R d)) y := G.gpq (G.c f1652) (G.d f13725) (G.c f13831) (G.c f1632) (G.c f1438)
        have f13939 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f13913) f13829 (G.d f1861) f1812 (G.d f13725)
        have f13940 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f13913) f13830 (G.d f1861) f1815 (G.d f13725)
        have f13962 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1870) (G.d f1811) (G.c f13915) f13866 (G.d f13731)
        have f13966 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f902) f13735 f1254 (G.d f10384) f919
        have f13970 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp f13966 f1431 f13735 f1255 f1254
        have f13974 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f13966 f1535 f13735 f1139 f1254
        have f14101 : G.Pos a y (G.R (G.R d)) := G.gpp h10373 (G.d f1654) (G.d f13781) f1307 f1454
        have f14102 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10375) (G.d f13781) (G.d f1445) (G.d f1853) (G.d f13785)
        have f14103 : G.Pos a (G.R (G.R v)) (G.R (G.R y)) := G.gpm f14102 (G.d f13831) (G.c f1771) (G.d f1853) (G.d f13781)
        have f14105 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm f14102 (G.d f13782) (G.d f1768) (G.d f1853) (G.d f13781)
        have f14106 : G.Pos (G.R (G.R e)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14102) f13865 (G.d f1870) (G.c f1654) (G.c f13781)
        have f14107 : G.Pos (G.R (G.R f)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14105) f13885 (G.d f1873) (G.c f1655) (G.c f13782)
        have f14110 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10375) f14101 (G.d f1303) (G.d f1853) (G.d f13785)
        have f14111 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f14103) f13935 (G.d f1861) (G.c f1652) (G.c f13831)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), f14110, (G.d f1768), (G.c f1771), (G.c f1412), f14102, (G.c f1792), (G.c f1480), f14105, (G.c f1255), f14103, (G.d f13966), (G.c f1767), (G.c f1770), (G.c f1743), (G.d f14106), (G.c f1791), (G.c f1776), (G.d f14107), (G.c f1544), (G.d f14111), (G.d f13974), (G.c f1829), (G.c f1817), f13962, (G.c f1545), (G.d f13939), (G.d f13922), (G.c f1546), (G.d f13940), (G.d f13923), (G.d f13970)⟩
    have f10408 : G.Pos b (G.R (G.R d)) y := G.gpq (G.c f1601) (G.d g10376) g10406 (G.d f1651) (G.c cu.c1)
    have f10409 : G.Pos u y v := G.gpq (G.d f10378) ruv.u0 (G.d luv.u0) (G.c g10406) (G.d cu.c1)
    have f10410 : G.Pos u y w := G.gpq (G.d f10378) ruw.u0 (G.d luw.u0) (G.c g10406) (G.d cu.c1)
    have f10411 : G.Pos u (G.R (G.R d)) y := G.gpp (G.c ldu.u2) (G.c g10406) (G.d f1601) (G.d f10378) (G.d cu.c1)
    have f10421 : G.Pos (G.R (G.R d)) y v := G.gpp (G.c f10408) (G.d ldv.v2) (G.c f10398) f1799 (G.c f231)
    have f10422 : G.Pos (G.R (G.R d)) y w := G.gpp (G.c f10408) (G.d ldw.v2) (G.c f10398) f1806 (G.c f231)
    have g10442 : G.Pos b v y := by
      rcases G.gp mb mv my (Dis.n00 disbv) (Dis.n00 disby) (Dis.n00 disvy) with h | h
      · exact h
      · exfalso
        have f13256 : G.Pos (G.R b) (G.R y) (G.R v) := G.rotP rfl rfl rfl h
        have f13257 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h f79 (G.d g10376) (G.c cv.c1)
        have f13258 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1080) h f1183 (G.d g10376) (G.c cv.c1)
        have f13260 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f916) h cv.c3 (G.d g10376) (G.c cv.c1)
        have f13276 : G.Pos v y (G.R (G.R a)) := G.gpm (G.d f1183) (G.d f10379) (G.d h) (G.c f1077) (G.d cv.c1)
        have f13278 : G.Pos v y (G.R (G.R b)) := G.gpm (G.d cv.c3) (G.d f10379) (G.d h) (G.c f945) (G.d cv.c1)
        have f13292 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl f13256
        have f13329 : G.Pos (G.R a) u y := G.gpq (G.d cu.c2) (G.d f13257) (G.d h10373) f67 (G.d hab.t1)
        have f13339 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g10376) ta.t0 (G.c f13258) tb.t0
        have f13341 : G.Pos y (G.R (G.R a)) (G.R (G.R d)) := G.gpq ta.t2 (G.d f10408) td.t2 (G.c f13258) tb.t0
        have f13354 : G.Pos y (G.R (G.R b)) a := G.gpq tb.t2 (G.c g10376) ta.t0 (G.c f13260) tb.t0
        have f13355 : G.Pos y (G.R (G.R b)) u := G.gpq tb.t2 (G.d g10406) tu.t0 (G.c f13260) tb.t0
        have f13440 : G.Pos (G.R (G.R a)) (G.R (G.R y)) v := G.gpp f10375 (G.d f13276) (G.d f1852) (G.d f1077) (G.c f13339)
        have f13447 : G.Pos (G.R (G.R a)) (G.R (G.R e)) y := G.gpq f10395 (G.d f13276) (G.d f1852) f1449 f13440
        have f13454 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1412 (G.d f13278) (G.c f13354) f1833 (G.d f945)
        have f13494 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f902) f13292 f1255 (G.d f10384) (G.c f1076)
        have f13502 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f13494 f1544 f13292 f1139 f1255
        have f13504 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f13494 f1545 f13292 f1412 f1255
        have f13506 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp f13494 f1546 f13292 f1480 f1255
        have f13510 : G.Pos (G.R (G.R v)) (G.R (G.R y)) a := G.gpm (G.d f1255) (G.d f10392) (G.d f13292) (G.c f1102) (G.d f1076)
        have f13517 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f13292) (G.c f1652) (G.d f1544) f13510 (G.d f1255)
        have f13519 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpq (G.d f13292) f1771 (G.d f1545) f13510 (G.d f1255)
        have f13521 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpq (G.d f13292) f1792 (G.d f1546) f13510 (G.d f1255)
        have f13628 : G.Pos u y (G.R (G.R e)) := G.gpp (G.c f13329) (G.c f1810) (G.d f13355) f1037 f985
        have f13629 : G.Pos u y (G.R (G.R f)) := G.gpp (G.c f13329) (G.c f1814) (G.d f13355) (G.c f1168) f985
        have f13630 : G.Pos y (G.R (G.R e)) a := G.gpq (G.d f10401) (G.c f10378) (G.c h10373) (G.c f13628) (G.d f13329)
        have f13631 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f10404) (G.c f10378) (G.c h10373) (G.c f13629) (G.d f13329)
        have f13632 : G.Pos y (G.R (G.R e)) (G.R (G.R d)) := G.gpq (G.d f10401) (G.d f10411) (G.d f10398) (G.c f13628) (G.d f13329)
        have f13633 : G.Pos y (G.R (G.R f)) (G.R (G.R d)) := G.gpq (G.d f10404) (G.d f10411) (G.d f10398) (G.c f13629) (G.d f13329)
        have f13635 : G.Pos a y (G.R (G.R d)) := G.gpp (G.d f13339) (G.c f1139) (G.d f13354) (G.d f1303) (G.d f902)
        have f13638 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10375) f13635 (G.d f1303) (G.d f1853) (G.d f13339)
        have f13639 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10375) (G.d f13630) (G.d f1445) (G.d f1853) (G.d f13339)
        have f13640 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10375) (G.d f13631) (G.d f1489) (G.d f1853) (G.d f13339)
        have f13648 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10394) (G.d f13632) (G.d f1641) (G.d f1867) (G.d f13341)
        have f13649 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10394) (G.d f13633) (G.d f1642) (G.d f1867) (G.d f13341)
        have f13673 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpp (G.c f13447) (G.c f1817) (G.c f13454) f1769 (G.c f1744)
        have f13674 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10395) f13673 f1769 (G.d f1870) (G.c f13447)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), f13638, (G.d f1768), (G.c f1771), (G.c f1412), f13639, (G.c f1792), (G.c f1480), f13640, (G.c f1255), (G.d f13510), (G.d f13494), (G.c f1767), (G.c f1770), (G.c f1743), f13648, (G.c f1791), (G.c f1776), f13649, (G.c f1544), (G.d f13517), (G.d f13502), (G.c f1829), (G.c f1817), f13674, (G.c f1545), (G.d f13519), (G.d f13504), (G.c f1546), (G.d f13521), (G.d f13506), (G.d f13292)⟩
    have f10444 : G.Pos b (G.R (G.R e)) y := G.gpq (G.c f1834) (G.d g10376) g10442 f92 (G.c cv.c1)
    have f10446 : G.Pos v y w := G.gpq (G.d f10379) rvw.u0 (G.d lvw.u0) (G.c g10442) (G.d cv.c1)
    have g10484 : G.Pos b w y := by
      rcases G.gp mb mw my (Dis.n00 disbw) (Dis.n00 disby) (Dis.n00 diswy) with h | h
      · exact h
      · exfalso
        have f12792 : G.Pos (G.R b) (G.R y) (G.R w) := G.rotP rfl rfl rfl h
        have f12793 : G.Pos b y (G.R a) := G.gpn (G.c hab.t1) h f80 (G.d g10376) (G.c cw.c1)
        have f12794 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f1080) h f1184 (G.d g10376) (G.c cw.c1)
        have f12796 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f916) h cw.c3 (G.d g10376) (G.c cw.c1)
        have f12827 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl f12792
        have f12863 : G.Pos (G.R a) u y := G.gpq (G.d cu.c2) (G.d f12793) (G.d h10373) f67 (G.d hab.t1)
        have f12878 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g10376) ta.t0 (G.c f12794) tb.t0
        have f12881 : G.Pos y (G.R (G.R a)) (G.R (G.R d)) := G.gpq ta.t2 (G.d f10408) td.t2 (G.c f12794) tb.t0
        have f12882 : G.Pos y (G.R (G.R a)) (G.R (G.R e)) := G.gpq ta.t2 (G.d f10444) te.t2 (G.c f12794) tb.t0
        have f12896 : G.Pos y (G.R (G.R b)) a := G.gpq tb.t2 (G.c g10376) ta.t0 (G.c f12796) tb.t0
        have f12897 : G.Pos y (G.R (G.R b)) u := G.gpq tb.t2 (G.d g10406) tu.t0 (G.c f12796) tb.t0
        have f12900 : G.Pos y (G.R (G.R b)) (G.R (G.R e)) := G.gpq tb.t2 (G.d f10444) te.t2 (G.c f12796) tb.t0
        have f13058 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f902) f12827 f1256 (G.d f10384) (G.c f1112)
        have f13066 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f13058 f1549 f12827 f1139 f1256
        have f13068 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f13058 f1550 f12827 f1412 f1256
        have f13070 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp f13058 f1551 f12827 f1480 f1256
        have f13074 : G.Pos (G.R (G.R w)) (G.R (G.R y)) a := G.gpm (G.d f1256) (G.d f10393) (G.d f12827) (G.c f1135) (G.d f1112)
        have f13082 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f12827) (G.c f1653) (G.d f1549) f13074 (G.d f1256)
        have f13084 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpq (G.d f12827) (G.c f1773) (G.d f1550) f13074 (G.d f1256)
        have f13086 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpq (G.d f12827) (G.c f1794) (G.d f1551) f13074 (G.d f1256)
        have f13208 : G.Pos u y (G.R (G.R e)) := G.gpp (G.c f12863) (G.c f1810) (G.d f12897) f1037 f985
        have f13209 : G.Pos u y (G.R (G.R f)) := G.gpp (G.c f12863) (G.c f1814) (G.d f12897) (G.c f1168) f985
        have f13210 : G.Pos y (G.R (G.R e)) a := G.gpq (G.d f10401) (G.c f10378) (G.c h10373) (G.c f13208) (G.d f12863)
        have f13211 : G.Pos y (G.R (G.R f)) a := G.gpq (G.d f10404) (G.c f10378) (G.c h10373) (G.c f13209) (G.d f12863)
        have f13212 : G.Pos y (G.R (G.R e)) (G.R (G.R d)) := G.gpq (G.d f10401) (G.d f10411) (G.d f10398) (G.c f13208) (G.d f12863)
        have f13213 : G.Pos y (G.R (G.R f)) (G.R (G.R d)) := G.gpq (G.d f10404) (G.d f10411) (G.d f10398) (G.c f13209) (G.d f12863)
        have f13214 : G.Pos a y (G.R (G.R d)) := G.gpp (G.d f12878) (G.c f1139) (G.d f12896) (G.d f1303) (G.d f902)
        have f13217 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f10375) f13214 (G.d f1303) (G.d f1853) (G.d f12878)
        have f13218 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10375) (G.d f13210) (G.d f1445) (G.d f1853) (G.d f12878)
        have f13219 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10375) (G.d f13211) (G.d f1489) (G.d f1853) (G.d f12878)
        have f13230 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f10394) (G.d f13212) (G.d f1641) (G.d f1867) (G.d f12881)
        have f13231 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10394) (G.d f13213) (G.d f1642) (G.d f1867) (G.d f12881)
        have f13232 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpp (G.d f12882) (G.c f1817) (G.d f12900) f1769 (G.c f1744)
        have f13234 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f10395) f13232 f1769 (G.d f1870) (G.d f12882)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.d f1654), (G.d f1655), (G.d f1653), (G.c f1139), f13217, (G.d f1768), (G.d f1773), (G.c f1412), f13218, (G.d f1794), (G.c f1480), f13219, (G.c f1256), (G.d f13074), (G.d f13058), (G.c f1767), (G.d f1775), (G.c f1743), f13230, (G.d f1796), (G.c f1776), f13231, (G.c f1549), (G.d f13082), (G.d f13066), (G.d f1831), (G.c f1817), f13234, (G.c f1550), (G.d f13084), (G.d f13068), (G.c f1551), (G.d f13086), (G.d f13070), (G.d f12827)⟩
    have g10487 : G.Pos b (G.R y) w := by
      rcases G.gp mb mw (G.memR my) (Dis.n00 disbw) (Dis.n01 disby) (Dis.n01 diswy) with h | h
      · exfalso
        have f12332 : G.Pos b a (G.R y) := G.gpq (G.c cw.c1) (G.d tb.t0) h (G.d g10376) g10484
        have f12333 : G.Pos b u (G.R y) := G.gpq (G.c ruw.u0) (G.d tb.t0) h g10406 g10484
        have f12334 : G.Pos b v (G.R y) := G.gpq (G.c rvw.u0) (G.d tb.t0) h g10442 g10484
        have f12339 : G.Pos w a (G.R y) := G.gpp (G.d f10380) (G.c h) (G.d cw.c1) (G.d tw.t0) (G.c g10484)
        have f12340 : G.Pos w u (G.R y) := G.gpp (G.d f10410) (G.c h) (G.d ruw.u0) (G.d tw.t0) (G.c g10484)
        have f12341 : G.Pos w v (G.R y) := G.gpp (G.d f10446) (G.c h) (G.d rvw.u0) (G.d tw.t0) (G.c g10484)
        have f12360 : G.Pos a (G.R y) u := G.gpq (G.d ta.t0) cu.c1 f10378 (G.c f12332) g10376
        have f12361 : G.Pos a (G.R y) v := G.gpq (G.d ta.t0) cv.c1 f10379 (G.c f12332) g10376
        have f12371 : G.Pos u (G.R y) v := G.gpq (G.d f12360) ruv.u0 (G.d luv.u0) (G.c f12333) (G.d cu.c1)
        exact G.no7 ma my (G.memR my) mb mw mv mu
          ⟨(G.d ta.t0), g10376, f10380, f10379, f10378, (G.c f12332), (G.c f12339), f12361, f12360, cw.c1, cv.c1, cu.c1, lvw.u0, luw.u0, luv.u0, tb.t0, tw.t0, tv.t0, tu.t0, (G.d g10484), (G.d g10442), (G.d g10406), (G.c f10446), (G.c f10410), (G.c f10409), (G.d h), (G.d f12334), (G.d f12333), (G.d f12341), (G.d f12340), (G.c f12371), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c buvw.u0)⟩
      · exact h
    have f10488 : G.Pos (G.R b) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl g10487
    have f10489 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f10488
    have g10490 : G.Pos b (G.R y) (G.R w) := by
      rcases G.gp mb (G.memR mw) (G.memR my) (Dis.n01 disbw) (Dis.n01 disby) (Dis.n11 diswy) with h | h
      · exfalso
        have f11903 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f11933 : G.Pos (G.R (G.R b)) w y := G.rotP rfl (G.cube w).symm (G.cube y).symm f11903
        have f11947 : G.Pos (G.R (G.R w)) (G.R (G.R y)) a := G.gpn (G.c f1135) (G.c f11903) (G.c f1250) (G.d f10393) (G.d f572)
        have f11949 : G.Pos (G.R (G.R w)) (G.R (G.R y)) u := G.gpp f11947 (G.d f1199) (G.c f11903) (G.c f1439) (G.c f1250)
        have f11953 : G.Pos (G.R (G.R w)) (G.R (G.R y)) w := G.gpp f11947 (G.d f1233) (G.c f11903) f1738 (G.c f1250)
        have f11956 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f11947 (G.c f1519) (G.c f11903) (G.c f1653) (G.c f1250)
        have f12164 : G.Pos w y (G.R (G.R w)) := G.gpn (G.d f1738) (G.c f11933) (G.c f1286) (G.d f10380) (G.c f946)
        have f12234 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1303) (G.d f11947) (G.d f10375) (G.d f1653) (G.d f1135)
        have f12243 : G.Pos (G.R (G.R w)) u y := G.gpq f11949 (G.d f12164) (G.d f1864) (G.d f1633) f11953
        have f12244 : G.Pos (G.R (G.R w)) (G.R (G.R d)) y := G.gpq f11956 f12243 (G.d f1864) (G.c f1634) f11949
        have f12253 : G.Pos (G.R (G.R d)) a y := G.gpm (G.d f1867) f1653 (G.c f12234) (G.c f12244) (G.d f11956)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10376, f10380, f10379, f10378, (G.c f12253), cw.c1, cv.c1, cu.c1, (G.c f1651), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10484), (G.d g10442), (G.d g10406), (G.d f10408), (G.c f10446), (G.c f10410), (G.c f10422), (G.c f10409), (G.c f10421), (G.d f10411), (G.c rvw.u0), (G.c ruw.u0), (G.c f1806), (G.c ruv.u0), (G.c f1799), (G.c f1601), (G.c buvw.u0), (G.c f1805), (G.c f1736), (G.c f1728)⟩
      · exact h
    have f10491 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl g10490
    have f10492 : G.Pos b (G.R y) (G.R (G.R a)) := G.gpp g10490 f1184 g10487 f148 f964
    have f10497 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpp g10490 cw.c3 g10487 f963 f964
    have f10498 : G.Pos b (G.R y) (G.R (G.R w)) := G.gpp g10490 (G.c f1262) f10497 (G.d f650) f963
    have f10501 : G.Pos b (G.R y) (G.R (G.R v)) := G.gpp g10490 f1798 g10487 (G.d f867) f964
    have f10503 : G.Pos (G.R (G.R b)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f10491
    have f10504 : G.Pos (G.R b) (G.R (G.R y)) a := G.gpp f10491 f156 f10488 f1250 (G.c f742)
    have f10510 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R b)) := G.gpp f10491 f850 f10488 (G.c f1138) (G.c f742)
    have f10515 : G.Pos (G.R (G.R b)) y (G.R a) := G.gpp f10503 f1259 f10489 (G.c f930) f1286
    have f10519 : G.Pos (G.R (G.R b)) y b := G.gpp f10503 f1262 f10489 (G.c cw.c3) f1286
    have f10521 : G.Pos (G.R (G.R b)) y (G.R b) := G.gpp f10503 f1138 f10489 (G.c f922) f1286
    have g10550 : G.Pos b (G.R y) d := by
      rcases G.gp mb md (G.memR my) (Dis.n00 disbd) (Dis.n01 disby) (Dis.n01 disdy) with h | h
      · exfalso
        have f11655 : G.Pos (G.R b) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f11679 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm f11655
        have f11770 : G.Pos (G.R (G.R d)) a y := G.gpn (G.c f11679) (G.d f1307) (G.c f10398) (G.d f1139) f1503
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10376, f10380, f10379, f10378, (G.c f11770), cw.c1, cv.c1, cu.c1, (G.c f1651), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10484), (G.d g10442), (G.d g10406), (G.d f10408), (G.c f10446), (G.c f10410), (G.c f10422), (G.c f10409), (G.c f10421), (G.d f10411), (G.c rvw.u0), (G.c ruw.u0), (G.c f1806), (G.c ruv.u0), (G.c f1799), (G.c f1601), (G.c buvw.u0), (G.c f1805), (G.c f1736), (G.c f1728)⟩
      · exact h
    have f10551 : G.Pos (G.R b) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl g10550
    have f10557 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f10551
    have f10558 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R u)) := G.gpp f10551 f1248 f10504 f236 f1140
    have f10562 : G.Pos (G.R b) (G.R d) y := G.gpq f10551 (G.d f10521) (G.d f1857) f145 f10510
    have f10568 : G.Pos (G.R (G.R b)) y v := G.gpp f10557 (G.d f923) f10515 f1623 (G.d f1503)
    have f10569 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f10557 (G.d f1688) f10515 f1743 (G.d f1503)
    have f10570 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f10557 (G.d f1725) f10515 f1776 (G.d f1503)
    have f10571 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R y) := G.gpq f10557 (G.d f10497) (G.d tb.t2) f1247 f10519
    have f10572 : G.Pos (G.R b) (G.R (G.R u)) y := G.gpq f10558 (G.d f10521) (G.d f1857) f917 f10510
    have f10577 : G.Pos (G.R (G.R b)) v (G.R y) := G.gpq f10568 (G.d f10497) (G.d tb.t2) (G.c cv.c3) f10519
    have f10578 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R y) := G.gpq f10569 f10577 (G.d tb.t2) f1833 f10568
    have g10616 : G.Pos b (G.R y) (G.R (G.R d)) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR my) (Dis.n02 disbd) (Dis.n01 disby) (Dis.n21 disdy) with h | h
      · exfalso
        have f11314 : G.Pos (G.R b) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl h
        have f11315 : G.Pos b a (G.R y) := G.gpm h (G.c f1080) (G.d f1651) f10492 (G.d f1334)
        have f11318 : G.Pos (G.R (G.R d)) a (G.R y) := G.gpn (G.c f10571) f1651 (G.c h) (G.d f1139) (G.c f1247)
        have f11337 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R w)) := G.gpp (G.c h) (G.c f1549) (G.c f10571) (G.d f1501) (G.c f1247)
        have f11338 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpp (G.c h) (G.c f1743) (G.c f10571) (G.c f1673) (G.c f1247)
        have f11339 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpp (G.c h) (G.c f1776) (G.c f10571) (G.c f1699) (G.c f1247)
        have f11340 : G.Pos (G.R (G.R b)) (G.R d) y := G.rotP rfl rfl (G.cube y).symm f11314
        have f11369 : G.Pos a (G.R y) (G.R (G.R a)) := G.gpp (G.c f11315) (G.d f1303) (G.c f11318) f1080 (G.c f1651)
        have f11382 : G.Pos a (G.R y) (G.R d) := G.gpp (G.c f11315) f1321 (G.c f11318) f1082 (G.c f1651)
        have f11383 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpp (G.c f10497) (G.c ta.t0) (G.c tb.t2) (G.d f11315) (G.c tb.t0)
        have f11386 : G.Pos (G.R y) (G.R (G.R w)) a := G.gpp (G.c f10498) (G.c ta.t0) (G.c tw.t2) (G.d f11315) (G.c tb.t0)
        have f11408 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f11318) (G.c f1412) (G.d f11383) (G.d f1654) (G.c f1139)
        have f11409 : G.Pos a (G.R y) (G.R (G.R f)) := G.gpp (G.c f11318) (G.c f1480) (G.d f11383) (G.d f1655) (G.c f1139)
        have f11451 : G.Pos (G.R (G.R w)) (G.R (G.R e)) (G.R y) := G.gpq (G.c f1775) (G.d f10498) (G.d f11337) (G.d f1750) (G.c f1501)
        have f11452 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R y) := G.gpq (G.c f1796) (G.d f10498) (G.d f11337) (G.d f1781) (G.c f1501)
        have f11453 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpn (G.d f1767) (G.c f10578) (G.c f1817) (G.d f11338) (G.d f1743)
        have f11454 : G.Pos (G.R (G.R b)) y a := G.gpn f1253 f10515 (G.d f979) f11340 (G.c f413)
        have f11457 : G.Pos (G.R d) y a := G.gpp (G.c f11340) (G.c f1140) (G.c f10562) (G.d f1253) (G.c f145)
        have f11567 : G.Pos a (G.R (G.R a)) y := G.gpm (G.d f11457) f11369 (G.c f910) (G.d ta.t0) f11382
        have f11568 : G.Pos a (G.R (G.R d)) y := G.gpm f11567 (G.c f11318) (G.d f1303) (G.d ta.t0) f11369
        have f11569 : G.Pos a (G.R (G.R e)) y := G.gpm f11567 f11408 (G.d f1445) (G.d ta.t0) f11369
        have f11570 : G.Pos a (G.R (G.R f)) y := G.gpm f11567 f11409 (G.d f1489) (G.d ta.t0) f11369
        have f11584 : G.Pos a (G.R (G.R w)) y := G.gpm (G.d f11457) (G.d f11386) f1317 (G.d ta.t0) f11382
        have f11612 : G.Pos (G.R (G.R w)) y (G.R (G.R d)) := G.gpp (G.c f11584) (G.d f11337) (G.d tw.t2) (G.c f1653) (G.c f11386)
        have f11613 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp (G.c f11584) f11451 (G.d tw.t2) (G.c f1773) (G.c f11386)
        have f11614 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f11584) f11452 (G.d tw.t2) (G.c f1794) (G.c f11386)
        have f11631 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.c f11569) (G.d f11338) (G.d te.t2) (G.c f1654) (G.d f11408)
        have f11632 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) f1768 (G.c f11569) f11453 (G.d f11408)
        have f11634 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp (G.c f11570) (G.d f11339) (G.d tf.t2) (G.c f1655) (G.d f11409)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
          ⟨(G.d f1654), (G.d f1655), (G.d f1653), (G.c f1139), f11568, (G.d f1768), (G.d f1773), (G.c f1412), f11569, (G.d f1794), (G.c f1480), f11570, (G.c f1256), f11584, (G.d f11454), (G.c f1767), (G.d f1775), (G.c f1743), (G.d f11631), (G.d f1796), (G.c f1776), (G.d f11634), (G.c f1549), (G.d f11612), (G.d f10557), (G.d f1831), (G.c f1817), f11632, (G.c f1550), (G.d f11613), (G.d f10569), (G.c f1551), (G.d f11614), (G.d f10570), (G.d f10489)⟩
      · exact h
    have f10617 : G.Pos (G.R b) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm g10616
    have f10618 : G.Pos b (G.R y) u := G.gpp f10492 (G.c f1601) g10616 f1182 (G.d f1334)
    have f10620 : G.Pos b (G.R y) (G.R (G.R e)) := G.gpp f10492 (G.d f1673) g10616 (G.d f1448) (G.d f1334)
    have f10622 : G.Pos (G.R (G.R b)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f10617
    have f10628 : G.Pos (G.R (G.R b)) y (G.R (G.R v)) := G.gpp f10515 (G.c f527) f10622 f1258 (G.c f413)
    have g10631 : G.Pos u (G.R y) (G.R u) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exfalso
        have f11147 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f11168 : G.Pos (G.R (G.R u)) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm f11147
        have f11177 : G.Pos (G.R (G.R u)) (G.R (G.R y)) a := G.gpn (G.c f1055) (G.c f11147) (G.d f1020) (G.d f10391) (G.d f858)
        have f11246 : G.Pos (G.R (G.R u)) a y := G.gpp (G.d f983) (G.c f10572) (G.c f1248) f11168 (G.d f1073)
        have f11278 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1303) (G.d f11177) (G.d f10375) (G.c f1491) (G.d f1055)
        have f11283 : G.Pos a y (G.R (G.R d)) := G.gpn f11278 (G.c f11246) (G.c f1491) (G.d f1853) (G.d f11177)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10376, f10380, f10379, f10378, f11283, cw.c1, cv.c1, cu.c1, (G.c f1651), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10484), (G.d g10442), (G.d g10406), (G.d f10408), (G.c f10446), (G.c f10410), (G.c f10422), (G.c f10409), (G.c f10421), (G.d f10411), (G.c rvw.u0), (G.c ruw.u0), (G.c f1806), (G.c ruv.u0), (G.c f1799), (G.c f1601), (G.c buvw.u0), (G.c f1805), (G.c f1736), (G.c f1728)⟩
      · exact h
    have f10632 : G.Pos (G.R u) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl g10631
    have f10640 : G.Pos u (G.R y) (G.R (G.R u)) := G.gpq (G.d f10618) (G.d f593) f1626 g10631 (G.d f119)
    have f10641 : G.Pos u (G.R y) (G.R (G.R v)) := G.gpq (G.d f10618) f1117 ruv.u2 g10631 (G.d f119)
    have f10643 : G.Pos u (G.R y) (G.R (G.R e)) := G.gpq (G.d f10618) f1038 rue.u2 g10631 (G.d f119)
    have f10651 : G.Pos (G.R (G.R u)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f10632
    have f10679 : G.Pos u (G.R (G.R v)) y := G.gpm (G.d f10651) f10641 (G.d f1576) (G.d tu.t0) f10640
    have f10681 : G.Pos u (G.R (G.R e)) y := G.gpm (G.d f10651) f10643 (G.d f1578) (G.d tu.t0) f10640
    have f10691 : G.Pos (G.R (G.R v)) (G.R (G.R e)) (G.R y) := G.gpq f1812 (G.d f10501) (G.d f10641) (G.d f1749) (G.d ruv.u2)
    have f10692 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R y) := G.gpq f1815 (G.d f10501) (G.d f10641) (G.d f1780) (G.d ruv.u2)
    have f10698 : G.Pos (G.R (G.R v)) y (G.R (G.R e)) := G.gpp (G.c f10679) f10691 (G.d tv.t2) f1812 (G.d f10641)
    have f10700 : G.Pos (G.R (G.R v)) y (G.R (G.R f)) := G.gpp (G.c f10679) f10692 (G.d tv.t2) f1815 (G.d f10641)
    have f10708 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpm f1818 (G.d f10643) (G.d f10620) (G.d f1811) (G.d rue.u2)
    have f10709 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) (G.d f1811) (G.c f10681) f10708 (G.d f10643)
    have g10778 : G.Pos u (G.R y) d := by
      rcases G.gp mu md (G.memR my) (Dis.n00 disud) (Dis.n01 disuy) (Dis.n01 disdy) with h | h
      · exfalso
        have f11031 : G.Pos (G.R u) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f11044 : G.Pos (G.R (G.R u)) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm f11031
        have f11089 : G.Pos (G.R (G.R d)) a y := G.gpn (G.c f11044) (G.d f1307) (G.c f10398) (G.d f1491) f1504
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10376, f10380, f10379, f10378, (G.c f11089), cw.c1, cv.c1, cu.c1, (G.c f1651), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10484), (G.d g10442), (G.d g10406), (G.d f10408), (G.c f10446), (G.c f10410), (G.c f10422), (G.c f10409), (G.c f10421), (G.d f10411), (G.c rvw.u0), (G.c ruw.u0), (G.c f1806), (G.c ruv.u0), (G.c f1799), (G.c f1601), (G.c buvw.u0), (G.c f1805), (G.c f1736), (G.c f1728)⟩
      · exact h
    have f10779 : G.Pos (G.R u) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl g10778
    have f10785 : G.Pos (G.R (G.R u)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f10779
    have f10796 : G.Pos (G.R (G.R d)) (G.R (G.R v)) y := G.gpm (G.d f10785) f1511 (G.d f1588) (G.c f10398) f1504
    have f10798 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpm (G.d f10785) (G.c f1672) (G.d f1596) (G.c f10398) f1504
    have f10799 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f10785) (G.c f1698) (G.d f1597) (G.c f10398) f1504
    have g10952 : G.Pos a (G.R (G.R b)) y := by
      rcases G.gp ma (G.memR (G.memR mb)) my (Dis.n02 disab) (Dis.n00 disay) (Dis.n20 disby) with h | h
      · exact h
      · exfalso
        have f10994 : G.Pos a y (G.R (G.R d)) := G.gpp h10373 (G.c f1139) h f1307 f979
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10376, f10380, f10379, f10378, f10994, cw.c1, cv.c1, cu.c1, (G.c f1651), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10484), (G.d g10442), (G.d g10406), (G.d f10408), (G.c f10446), (G.c f10410), (G.c f10422), (G.c f10409), (G.c f10421), (G.d f10411), (G.c rvw.u0), (G.c ruw.u0), (G.c f1806), (G.c ruv.u0), (G.c f1799), (G.c f1601), (G.c buvw.u0), (G.c f1805), (G.c f1736), (G.c f1728)⟩
    have g10955 : G.Pos a (G.R (G.R u)) y := by
      rcases G.gp ma (G.memR (G.memR mu)) my (Dis.n02 disau) (Dis.n00 disay) (Dis.n20 disuy) with h | h
      · exact h
      · exfalso
        have f10980 : G.Pos a y (G.R (G.R d)) := G.gpp h10373 (G.c f1491) h f1307 f1019
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g10376, f10380, f10379, f10378, f10980, cw.c1, cv.c1, cu.c1, (G.c f1651), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10484), (G.d g10442), (G.d g10406), (G.d f10408), (G.c f10446), (G.c f10410), (G.c f10422), (G.c f10409), (G.c f10421), (G.d f10411), (G.c rvw.u0), (G.c ruw.u0), (G.c f1806), (G.c ruv.u0), (G.c f1799), (G.c f1601), (G.c buvw.u0), (G.c f1805), (G.c f1736), (G.c f1728)⟩
    have f10957 : G.Pos a (G.R (G.R v)) y := G.gpm g10955 f1305 (G.d f1560) h10373 f1019
    have f10959 : G.Pos a (G.R (G.R e)) y := G.gpm g10955 f1454 (G.d f1562) h10373 f1019
    have f10960 : G.Pos a (G.R (G.R f)) y := G.gpm g10955 f1455 (G.d f1563) h10373 f1019
    rcases G.gp ma (G.memR (G.memR md)) my (Dis.n02 disad) (Dis.n00 disay) (Dis.n20 disdy) with h | h
    · exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) my
        ⟨(G.d f1654), (G.d f1655), (G.d f1652), (G.c f1139), h, (G.d f1768), (G.c f1771), (G.c f1412), f10959, (G.c f1792), (G.c f1480), f10960, (G.c f1255), f10957, g10952, (G.c f1767), (G.c f1770), (G.c f1743), f10798, (G.c f1791), (G.c f1776), f10799, (G.c f1544), f10796, (G.d f10557), (G.c f1829), (G.c f1817), f10709, (G.c f1545), (G.d f10698), (G.d f10569), (G.c f1546), (G.d f10700), (G.d f10570), (G.d f10628)⟩
    · exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
        ⟨g10376, f10380, f10379, f10378, h, cw.c1, cv.c1, cu.c1, (G.c f1651), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g10484), (G.d g10442), (G.d g10406), (G.d f10408), (G.c f10446), (G.c f10410), (G.c f10422), (G.c f10409), (G.c f10421), (G.d f10411), (G.c rvw.u0), (G.c ruw.u0), (G.c f1806), (G.c ruv.u0), (G.c f1799), (G.c f1601), (G.c buvw.u0), (G.c f1805), (G.c f1736), (G.c f1728)⟩

end ErdosSzekeres.CapOrbit
