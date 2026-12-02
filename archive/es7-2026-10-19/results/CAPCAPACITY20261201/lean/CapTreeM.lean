import CapTreeBase

/-!
# Case trees (generated)

The tree was found by a search program; every step below is an explicit term checked by the kernel.
-/

set_option maxRecDepth 4000

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Two hull orbits, three orbits in each cap in hull order DDDCCC, and an orbit containing all eight force a convex heptagon. Case tree with 51 leaves. -/
theorem par33_DDDCCC (G : HullGeo Pt) {a b u v w d e f y : Pt}
    (ma : G.mem a) (mb : G.mem b) (mu : G.mem u) (mv : G.mem v) (mw : G.mem w) (md : G.mem d) (me : G.mem e) (mf : G.mem f) (my : G.mem y)
    (disab : Dis G.toGeo a b) (disau : Dis G.toGeo a u) (disad : Dis G.toGeo a d) (disae : Dis G.toGeo a e) (disaf : Dis G.toGeo a f) (disay : Dis G.toGeo a y) (disbu : Dis G.toGeo b u) (disbv : Dis G.toGeo b v) (disbw : Dis G.toGeo b w) (disbd : Dis G.toGeo b d) (disbe : Dis G.toGeo b e) (disbf : Dis G.toGeo b f) (disby : Dis G.toGeo b y) (disuv : Dis G.toGeo u v) (disuw : Dis G.toGeo u w) (disud : Dis G.toGeo u d) (disuy : Dis G.toGeo u y) (disvw : Dis G.toGeo v w) (disvy : Dis G.toGeo v y) (diswy : Dis G.toGeo w y) (disde : Dis G.toGeo d e) (disdy : Dis G.toGeo d y) (disey : Dis G.toGeo e y) (disfy : Dis G.toGeo f y)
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
    (bdef : Sup G.toGeo f d e)
    (bdeu : Sup G.toGeo u d e)
    (bdev : Sup G.toGeo v d e)
    (bdew : Sup G.toGeo w d e)
    (ldf : Sup G.toGeo a f d)
    (rdf : Sup G.toGeo b d f)
    (qdf : Hx G.toGeo f d)
    (bdfu : Sup G.toGeo u d f)
    (bdfv : Sup G.toGeo v d f)
    (bdfw : Sup G.toGeo w d f)
    (ldu : Sup G.toGeo a u d)
    (rdu : Sup G.toGeo b d u)
    (qdu : Hx G.toGeo u d)
    (bduv : Sup G.toGeo v d u)
    (bduw : Sup G.toGeo w d u)
    (ldv : Sup G.toGeo a v d)
    (rdv : Sup G.toGeo b d v)
    (qdv : Hx G.toGeo v d)
    (bdvw : Sup G.toGeo w d v)
    (ldw : Sup G.toGeo a w d)
    (rdw : Sup G.toGeo b d w)
    (qdw : Hx G.toGeo w d)
    (lef : Sup G.toGeo a f e)
    (ref : Sup G.toGeo b e f)
    (qef : Hx G.toGeo f e)
    (befu : Sup G.toGeo u e f)
    (befv : Sup G.toGeo v e f)
    (befw : Sup G.toGeo w e f)
    (leu : Sup G.toGeo a u e)
    (reu : Sup G.toGeo b e u)
    (qeu : Hx G.toGeo u e)
    (beuv : Sup G.toGeo v e u)
    (beuw : Sup G.toGeo w e u)
    (lev : Sup G.toGeo a v e)
    (rev : Sup G.toGeo b e v)
    (qev : Hx G.toGeo v e)
    (lew : Sup G.toGeo a w e)
    (rew : Sup G.toGeo b e w)
    (qew : Hx G.toGeo w e)
    (lfu : Sup G.toGeo a u f)
    (rfu : Sup G.toGeo b f u)
    (qfu : Hx G.toGeo u f)
    (bfuv : Sup G.toGeo v f u)
    (lfv : Sup G.toGeo a v f)
    (rfv : Sup G.toGeo b f v)
    (bfvw : Sup G.toGeo w f v)
    (lfw : Sup G.toGeo a w f)
    (rfw : Sup G.toGeo b f w)
    (qfw : Hx G.toGeo w f)
    (luv : Sup G.toGeo a v u)
    (ruv : Sup G.toGeo u b v)
    (quv : Hx G.toGeo u v)
    (buvw : Sup G.toGeo u w v)
    (luw : Sup G.toGeo a w u)
    (ruw : Sup G.toGeo u b w)
    (quw : Hx G.toGeo u w)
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
  have f6 : G.Pos a f G.O := G.gpq lfu.u0 (G.c na) f1 cf.d3 cu.c2
  have f7 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f8 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f9 : G.Pos (G.R a) G.O f := G.gpp (G.d na) (G.c cf.d1) (G.d hab.o2) (G.d cf.d3) (G.d hab.t1)
  have f10 : G.Pos G.O u (G.R a) := G.gpq (G.d f1) (G.c f7) na qdu.o1 (G.d f4)
  have f11 : G.Pos G.O v (G.R a) := G.gpq (G.d f2) (G.c f7) na qdv.o1 (G.d f4)
  have f13 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f14 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f15 : G.Pos b d G.O := G.gpq cd.d1 (G.c nb) (G.c hab.o2) cd.d2 hab.t2
  have f16 : G.Pos b e G.O := G.gpq ce.d1 (G.c nb) (G.c hab.o2) ce.d2 hab.t2
  have f17 : G.Pos b f G.O := G.gpq cf.d1 (G.c nb) (G.c hab.o2) cf.d2 hab.t2
  have f18 : G.Pos G.O (G.R u) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl nu
  have f19 : G.Pos u (G.R u) a := G.gpq qdu.t1 (G.c f1) (G.c ldu.u0) (G.c nu) (G.c qdu.o1)
  have f20 : G.Pos u (G.R a) (G.R u) := G.gpp ldu.v0 (G.c nu) (G.c f10) qdu.t1 (G.c qdu.o1)
  have f21 : G.Pos G.O (G.R v) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl nv
  have f22 : G.Pos v (G.R v) a := G.gpq quv.t2 (G.c f2) (G.c luv.u1) (G.c nv) (G.c quv.o2)
  have f23 : G.Pos v (G.R a) (G.R v) := G.gpp luv.v1 (G.c nv) (G.c f11) quv.t2 (G.c quv.o2)
  have f24 : G.Pos v (G.R v) u := G.gpq quv.t2 (G.d quv.o1) (G.c quv.t1) (G.c nv) (G.c quv.o2)
  have f25 : G.Pos (G.R v) G.O (G.R u) := G.gpp (G.d nv) (G.c bduv.v1) (G.d qdv.o2) (G.d quv.t2) (G.d qdv.t1)
  have f26 : G.Pos G.O (G.R w) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl nw
  have f30 : G.Pos w (G.R w) u := G.gpq quw.t2 (G.d quw.o1) (G.c quw.t1) (G.c nw) (G.c quw.o2)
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
  have f46 : G.Pos e (G.R e) f := G.gpp (G.c ne) (G.c ref.u0) f43 (G.d qef.o1) (G.c f16)
  have f47 : G.Pos e (G.R e) u := G.gpq qeu.t2 (G.d qeu.o1) (G.c qeu.t1) (G.c ne) (G.c qeu.o2)
  have f48 : G.Pos G.O (G.R f) (G.R (G.R f)) := G.rotP G.RO.symm rfl rfl nf
  have f51 : G.Pos f (G.R f) b := G.gpq qfu.t2 (G.c f17) (G.c rfu.u1) (G.c nf) (G.c qfu.o2)
  have f56 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f57 : G.Pos a b d := G.gpp cu.c1 f4 (G.c hab.o1) ldu.u0 f1
  have f58 : G.Pos a b e := G.gpp cu.c1 f5 (G.c hab.o1) leu.u0 f1
  have f59 : G.Pos a b f := G.gpp cu.c1 f6 (G.c hab.o1) lfu.u0 f1
  have f60 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f61 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f56) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f62 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f56) (G.c cd.d1) (G.c hab.t2) f7 (G.d hab.o2)
  have f63 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f56) (G.c ce.d1) (G.c hab.t2) f8 (G.d hab.o2)
  have f64 : G.Pos (G.R a) (G.R b) f := G.gpp (G.c f56) (G.c cf.d1) (G.c hab.t2) f9 (G.d hab.o2)
  have f65 : G.Pos G.O d (G.R b) := G.gpq (G.d f15) f56 nb (G.c f7) hab.o2
  have f66 : G.Pos G.O e (G.R b) := G.gpq (G.d f16) f56 nb (G.c f8) hab.o2
  have f68 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f69 : G.Pos a u (G.R b) := G.gpq cu.c1 (G.d f61) (G.d f14) cu.c2 hab.t1
  have f70 : G.Pos a v (G.R b) := G.gpq cv.c1 (G.d f61) (G.d f14) cv.c2 hab.t1
  have f71 : G.Pos a w (G.R b) := G.gpq cw.c1 (G.d f61) (G.d f14) cw.c2 hab.t1
  have f72 : G.Pos a d (G.R b) := G.gpq f57 (G.d f61) (G.d f14) cd.d3 hab.t1
  have f75 : G.Pos b (G.R a) u := G.gpp cd.d1 (G.c cu.c1) (G.c hab.t1) rdu.u0 (G.c f57)
  have f76 : G.Pos b (G.R a) v := G.gpp cd.d1 (G.c cv.c1) (G.c hab.t1) rdv.u0 (G.c f57)
  have f77 : G.Pos b (G.R a) w := G.gpp cd.d1 (G.c cw.c1) (G.c hab.t1) rdw.u0 (G.c f57)
  have f78 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f79 : G.Pos (G.R a) (G.R b) u := G.gpp f61 (G.c f75) (G.c hab.t2) (G.d cu.c2) (G.d hab.t1)
  have f80 : G.Pos (G.R a) (G.R b) v := G.gpp f61 (G.c f76) (G.c hab.t2) (G.d cv.c2) (G.d hab.t1)
  have f81 : G.Pos (G.R a) (G.R b) w := G.gpp f61 (G.c f77) (G.c hab.t2) (G.d cw.c2) (G.d hab.t1)
  have f82 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f68 (G.d hab.o2) (G.c hab.t2) (G.c f0) (G.c f56)
  have f83 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f60) (G.d hab.t2) (G.c f68) (G.d nb) (G.d f56)
  have f84 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f85 : G.Pos b (G.R v) a := G.gpq rdv.u1 (G.c cu.c1) (G.c f57) (G.c ruv.u1) rdu.u0
  have f86 : G.Pos b (G.R (G.R v)) a := G.gpq rdv.u2 (G.c cu.c1) (G.c f57) (G.c ruv.u2) rdu.u0
  have f87 : G.Pos b (G.R w) a := G.gpq rdw.u1 (G.c cu.c1) (G.c f57) (G.c ruw.u1) rdu.u0
  have f88 : G.Pos b (G.R (G.R w)) a := G.gpq rdw.u2 (G.c cu.c1) (G.c f57) (G.c ruw.u2) rdu.u0
  have f89 : G.Pos u (G.R v) a := G.gpm (G.c ldu.u0) ruv.u1 (G.d bduv.v0) (G.d cu.c1) (G.d rdu.u0)
  have f90 : G.Pos u (G.R w) a := G.gpm (G.c ldu.u0) ruw.u1 (G.d bduw.v0) (G.d cu.c1) (G.d rdu.u0)
  have f91 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f92 : G.Pos u (G.R a) (G.R v) := G.gpp ldu.v0 f89 (G.c cu.c2) (G.d bduv.v0) (G.c ldu.u0)
  have f93 : G.Pos u (G.R a) (G.R w) := G.gpp ldu.v0 f90 (G.c cu.c2) (G.d bduw.v0) (G.c ldu.u0)
  have f94 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f95 : G.Pos (G.R a) (G.R b) (G.R v) := G.rotP rfl rfl rfl cv.c1
  have f96 : G.Pos a v (G.R w) := G.gpq cv.c1 (G.d f90) (G.d f87) luv.u0 cu.c1
  have f97 : G.Pos b (G.R u) a := G.gpq rdu.u1 (G.c cv.c1) (G.c f57) ruv.v0 rdv.u0
  have f98 : G.Pos b (G.R v) v := G.gpp rvw.v0 (G.c cv.c1) f85 (G.c rvw.u0) (G.c cw.c1)
  have f99 : G.Pos v (G.R w) u := G.gpn (G.d ruv.u0) (G.c f96) (G.c luv.u0) rvw.u1 (G.d cv.c1)
  have f100 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f102 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f103 : G.Pos (G.R a) (G.R b) (G.R w) := G.rotP rfl rfl rfl cw.c1
  have f104 : G.Pos b (G.R u) u := G.gpp ruw.v0 (G.c cu.c1) f97 (G.c ruw.u0) (G.c cw.c1)
  have f105 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f106 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f107 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f108 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f0) (G.c cd.d1) f82 f7 (G.d hab.o2)
  have f109 : G.Pos b (G.R a) (G.R u) := G.gpp cd.d1 f97 (G.c hab.t1) rdu.u1 (G.c f57)
  have f110 : G.Pos b (G.R a) (G.R v) := G.gpp cd.d1 f85 (G.c hab.t1) rdv.u1 (G.c f57)
  have f111 : G.Pos b (G.R a) (G.R (G.R v)) := G.gpp cd.d1 f86 (G.c hab.t1) rdv.u2 (G.c f57)
  have f112 : G.Pos b (G.R a) (G.R w) := G.gpp cd.d1 f87 (G.c hab.t1) rdw.u1 (G.c f57)
  have f113 : G.Pos b (G.R a) (G.R (G.R w)) := G.gpp cd.d1 f88 (G.c hab.t1) rdw.u2 (G.c f57)
  have f114 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f83) (G.d f82) cd.d2 hab.t2
  have f115 : G.Pos d (G.R (G.R a)) u := G.gpn (G.d ldu.v0) (G.c f114) (G.c rdu.u0) (G.d f108) (G.d cd.d1)
  have f116 : G.Pos d (G.R (G.R a)) v := G.gpn (G.d ldv.v0) (G.c f114) (G.c rdv.u0) (G.d f108) (G.d cd.d1)
  have f117 : G.Pos d (G.R (G.R a)) w := G.gpn (G.d ldw.v0) (G.c f114) (G.c rdw.u0) (G.d f108) (G.d cd.d1)
  have f118 : G.Pos d (G.R (G.R a)) e := G.gpn (G.d lde.v0) (G.c f114) (G.c rde.u0) (G.d f108) (G.d cd.d1)
  have f120 : G.Pos d (G.R a) (G.R u) := G.gpn (G.c rdu.u1) (G.d f7) (G.c qdu.o2) (G.d cd.d1) (G.c f15)
  have f121 : G.Pos d (G.R a) (G.R v) := G.gpn (G.c rdv.u1) (G.d f7) (G.c qdv.o2) (G.d cd.d1) (G.c f15)
  have f122 : G.Pos d (G.R a) (G.R w) := G.gpn (G.c rdw.u1) (G.d f7) (G.c qdw.o2) (G.d cd.d1) (G.c f15)
  have f123 : G.Pos d (G.R a) (G.R d) := G.gpn f34 (G.d f7) (G.c nd) (G.d cd.d1) (G.c f15)
  have f124 : G.Pos d (G.R a) (G.R e) := G.gpn (G.c rde.u1) (G.d f7) (G.c qde.o2) (G.d cd.d1) (G.c f15)
  have f126 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f127 : G.Pos b (G.R u) (G.R (G.R a)) := G.gpq rdu.u1 (G.d f83) f114 (G.c f94) cd.d2
  have f128 : G.Pos b (G.R v) (G.R (G.R a)) := G.gpq rdv.u1 (G.d f83) f114 (G.c f102) cd.d2
  have f129 : G.Pos b (G.R w) (G.R (G.R a)) := G.gpq rdw.u1 (G.d f83) f114 (G.c f106) cd.d2
  have f130 : G.Pos b e (G.R (G.R a)) := G.gpq rde.u0 (G.d f83) f114 ce.d2 cd.d2
  have f131 : G.Pos b f (G.R (G.R a)) := G.gpq rdf.u0 (G.d f83) f114 cf.d2 cd.d2
  have f132 : G.Pos b (G.R u) G.O := G.gpq rdu.u1 (G.c nb) f15 (G.c f94) cd.d2
  have f133 : G.Pos b (G.R v) G.O := G.gpq rdv.u1 (G.c nb) f15 (G.c f102) cd.d2
  have f134 : G.Pos b (G.R w) G.O := G.gpq rdw.u1 (G.c nb) f15 (G.c f106) cd.d2
  have f135 : G.Pos (G.R b) a (G.R u) := G.gpp (G.c f14) (G.c rdu.v1) (G.d f72) f94 (G.d cd.d2)
  have f136 : G.Pos (G.R b) a (G.R v) := G.gpp (G.c f14) (G.c rdv.v1) (G.d f72) f102 (G.d cd.d2)
  have f137 : G.Pos (G.R b) a (G.R w) := G.gpp (G.c f14) (G.c rdw.v1) (G.d f72) f106 (G.d cd.d2)
  have f138 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f83 (G.c f62) (G.c f68) (G.d cd.d2) (G.d hab.t2)
  have f139 : G.Pos (G.R b) (G.R (G.R a)) (G.R u) := G.gpp f83 (G.c rdu.v1) f138 f94 (G.d cd.d2)
  have f140 : G.Pos (G.R b) (G.R (G.R a)) (G.R v) := G.gpp f83 (G.c rdv.v1) f138 f102 (G.d cd.d2)
  have f141 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.gpp f83 (G.c rdw.v1) f138 f106 (G.d cd.d2)
  have f142 : G.Pos (G.R b) (G.R (G.R a)) e := G.gpp f83 (G.c rde.v0) f138 (G.d ce.d2) (G.d cd.d2)
  have f144 : G.Pos (G.R b) G.O (G.R u) := G.gpp (G.d nb) (G.c rdu.v1) (G.d f65) f94 (G.d cd.d2)
  have f145 : G.Pos (G.R b) G.O (G.R v) := G.gpp (G.d nb) (G.c rdv.v1) (G.d f65) f102 (G.d cd.d2)
  have f146 : G.Pos (G.R b) G.O (G.R w) := G.gpp (G.d nb) (G.c rdw.v1) (G.d f65) f106 (G.d cd.d2)
  have f147 : G.Pos d (G.R b) (G.R d) := G.gpp rdu.v1 f34 (G.c cd.d2) qdu.t2 (G.c rdu.u1)
  have f148 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f149 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f0) (G.d cd.d3) f108 (G.d na) f7
  have f150 : G.Pos d (G.R u) a := G.gpq f120 (G.c f4) (G.c cd.d3) (G.c qdu.o2) (G.d f7)
  have f151 : G.Pos d (G.R v) a := G.gpq f121 (G.c f4) (G.c cd.d3) (G.c qdv.o2) (G.d f7)
  have f152 : G.Pos d (G.R w) a := G.gpq f122 (G.c f4) (G.c cd.d3) (G.c qdw.o2) (G.d f7)
  have f153 : G.Pos d (G.R d) a := G.gpq f123 (G.c f4) (G.c cd.d3) (G.c nd) (G.d f7)
  have f154 : G.Pos d (G.R e) a := G.gpq f124 (G.c f4) (G.c cd.d3) (G.c qde.o2) (G.d f7)
  have f156 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f157 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f149 (G.c ce.d1) f82 (G.d ce.d3) (G.d hab.t1)
  have f158 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp f157 (G.c f75) f82 (G.c leu.v0) (G.c ce.d1)
  have f159 : G.Pos (G.R a) (G.R u) e := G.gpp f91 (G.c ce.d1) (G.c f109) f157 f82
  have f160 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp f157 (G.c f76) f82 (G.c lev.v0) (G.c ce.d1)
  have f161 : G.Pos (G.R a) (G.R v) e := G.gpp f100 (G.c ce.d1) (G.c f110) f157 f82
  have f163 : G.Pos (G.R a) (G.R w) e := G.gpp f105 (G.c ce.d1) (G.c f112) f157 f82
  have f164 : G.Pos (G.R a) (G.R (G.R a)) f := G.gpp f157 (G.c cf.d1) f82 (G.c lef.v0) (G.c ce.d1)
  have f165 : G.Pos (G.R a) (G.R u) f := G.gpp f159 (G.c cf.d1) (G.c f109) (G.c lef.v0) (G.c ce.d1)
  have f166 : G.Pos (G.R a) (G.R v) f := G.gpp f161 (G.c cf.d1) (G.c f110) (G.c lef.v0) (G.c ce.d1)
  have f167 : G.Pos (G.R a) (G.R w) f := G.gpp f163 (G.c cf.d1) (G.c f112) (G.c lef.v0) (G.c ce.d1)
  have f168 : G.Pos e (G.R (G.R a)) u := G.gpn (G.d leu.v0) (G.c f130) (G.c reu.u0) (G.d f157) (G.d ce.d1)
  have f171 : G.Pos e (G.R (G.R a)) f := G.gpn (G.d lef.v0) (G.c f130) (G.c ref.u0) (G.d f157) (G.d ce.d1)
  have f173 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f174 : G.Pos e (G.R b) (G.R e) := G.gpp reu.v1 f43 (G.c ce.d2) qeu.t2 (G.c reu.u1)
  have f175 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f176 : G.Pos (G.R a) (G.R u) a := G.gpp f91 (G.d ce.d3) f159 f149 f157
  have f177 : G.Pos (G.R a) (G.R v) a := G.gpp f100 (G.d ce.d3) f161 f149 f157
  have f178 : G.Pos (G.R a) (G.R w) a := G.gpp f105 (G.d ce.d3) f163 f149 f157
  have f179 : G.Pos (G.R a) (G.R d) a := G.gpp f148 (G.d ce.d3) (G.c lde.v1) f149 f157
  have f180 : G.Pos (G.R a) (G.R e) a := G.gpp f175 (G.d ce.d3) (G.c f42) f149 f157
  have f181 : G.Pos e (G.R u) a := G.gpq (G.d f159) f41 (G.c ce.d3) qeu.t2 f42
  have f182 : G.Pos e (G.R v) a := G.gpq (G.d f161) f41 (G.c ce.d3) qev.t2 f42
  have f185 : G.Pos (G.R b) (G.R (G.R a)) (G.R f) := G.rotP rfl rfl rfl cf.d1
  have f189 : G.Pos (G.R b) (G.R f) (G.R (G.R b)) := G.rotP rfl rfl rfl cf.d2
  have f190 : G.Pos f (G.R b) (G.R f) := G.gpp rfu.v1 f51 (G.c cf.d2) qfu.t2 (G.c rfu.u1)
  have f191 : G.Pos (G.R a) (G.R f) (G.R (G.R a)) := G.rotP rfl rfl rfl cf.d3
  have f192 : G.Pos a f (G.R u) := G.gpq f59 (G.d f176) (G.d f97) cf.d3 hab.t1
  have f193 : G.Pos a f (G.R v) := G.gpq f59 (G.d f177) (G.d f85) cf.d3 hab.t1
  have f196 : G.Pos (G.R a) (G.R e) (G.R d) := G.rotP rfl rfl rfl lde.u0
  have f197 : G.Pos (G.R e) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl lde.v0
  have f198 : G.Pos (G.R a) (G.R e) (G.R (G.R d)) := G.rotP rfl rfl rfl lde.u1
  have f199 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R d)) := G.rotP rfl rfl rfl lde.v1
  have f200 : G.Pos (G.R a) (G.R d) G.O := G.gpp f148 f8 (G.c lde.v1) (G.c f0) f157
  have f201 : G.Pos (G.R a) (G.R e) G.O := G.gpp f196 f8 (G.c f42) f200 (G.c lde.v1)
  have f202 : G.Pos (G.R e) (G.R (G.R a)) d := G.rotP rfl rfl (G.cube d).symm lde.v2
  have f203 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f204 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f205 : G.Pos (G.R b) (G.R d) e := G.gpp f203 (G.c rde.v0) (G.c f147) (G.c f174) (G.c rde.v1)
  have f206 : G.Pos e (G.R d) b := G.gpm (G.c ce.d2) (G.d f37) (G.d f205) (G.d rde.u0) (G.d rde.v0)
  have f211 : G.Pos (G.R b) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.u1
  have f212 : G.Pos d (G.R u) (G.R (G.R a)) := G.gpp bdeu.v1 (G.c f114) (G.c rdu.u1) (G.d f202) (G.c rde.u1)
  have f213 : G.Pos d (G.R v) (G.R (G.R a)) := G.gpp bdev.v1 (G.c f114) (G.c rdv.u1) (G.d f202) (G.c rde.u1)
  have f214 : G.Pos d (G.R w) (G.R (G.R a)) := G.gpp bdew.v1 (G.c f114) (G.c rdw.u1) (G.d f202) (G.c rde.u1)
  have f215 : G.Pos d (G.R f) (G.R (G.R a)) := G.gpp bdef.v1 (G.c f114) (G.c rdf.u1) (G.d f202) (G.c rde.u1)
  have f216 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f217 : G.Pos (G.R b) (G.R e) (G.R a) := G.gpq f156 (G.c f62) (G.c f68) (G.c rde.v1) f138
  have f218 : G.Pos (G.R e) (G.R (G.R a)) e := G.gpn (G.d f174) f202 (G.d qde.t1) (G.d f156) (G.d rde.v1)
  have f219 : G.Pos (G.R e) (G.R d) e := G.gpn (G.d f174) (G.c qde.t2) (G.d qde.t1) (G.d f203) (G.d rde.v1)
  have f220 : G.Pos (G.R d) (G.R (G.R b)) e := G.rotP rfl rfl (G.cube e).symm rde.v2
  have f221 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f107 (G.c rde.v2) f138 f211 (G.c f147)
  have f222 : G.Pos G.O (G.R e) (G.R d) := G.rotP G.RO.symm rfl rfl qde.o1
  have f223 : G.Pos G.O (G.R d) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl qde.o2
  have f224 : G.Pos (G.R e) (G.R (G.R a)) G.O := G.gpp f197 (G.d qde.o2) f202 (G.c f222) (G.c qde.t2)
  have f225 : G.Pos (G.R e) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl qde.t1
  have f226 : G.Pos e (G.R u) (G.R (G.R a)) := G.gpq (G.d bdeu.v0) (G.d f218) (G.d f118) qeu.t2 qde.t1
  have f228 : G.Pos e (G.R w) (G.R (G.R a)) := G.gpq (G.d bdew.v0) (G.d f218) (G.d f118) qew.t2 qde.t1
  have f229 : G.Pos e (G.R f) (G.R (G.R a)) := G.gpq (G.d bdef.v0) (G.d f218) (G.d f118) qef.t2 qde.t1
  have f230 : G.Pos e (G.R u) (G.R d) := G.gpq (G.d bdeu.v0) (G.d f219) (G.d f37) qeu.t2 qde.t1
  have f233 : G.Pos e (G.R f) (G.R d) := G.gpq (G.d bdef.v0) (G.d f219) (G.d f37) qef.t2 qde.t1
  have f234 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl qde.t2
  have f235 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpn (G.d qde.t2) (G.c f148) (G.d f123) (G.d f197) (G.d f196)
  have f236 : G.Pos (G.R d) (G.R a) (G.R b) := G.gpq (G.d f123) (G.c f203) (G.d f147) (G.d f196) (G.d qde.t2)
  have f238 : G.Pos (G.R d) (G.R (G.R a)) G.O := G.gpn (G.d f222) f235 (G.d nd) (G.d f197) (G.d qde.t2)
  have f239 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f220 (G.d qde.t2) f204 (G.c f37) (G.c f219)
  have f240 : G.Pos (G.R d) (G.R (G.R e)) d := G.gpp (G.c f223) (G.d qde.t2) (G.c f225) (G.d nd) (G.d f222)
  have f242 : G.Pos (G.R f) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdef.u0
  have f243 : G.Pos (G.R d) (G.R (G.R f)) (G.R e) := G.rotP rfl rfl rfl bdef.v0
  have f244 : G.Pos (G.R f) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.u1
  have f245 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.v1
  have f247 : G.Pos (G.R e) (G.R f) (G.R (G.R a)) := G.gpn f202 (G.d f242) f197 (G.d bdef.v1) (G.c qde.t2)
  have f248 : G.Pos (G.R d) (G.R (G.R f)) e := G.rotP rfl rfl (G.cube e).symm bdef.v2
  have f249 : G.Pos (G.R u) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdeu.u0
  have f251 : G.Pos (G.R u) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdeu.u1
  have f252 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdeu.v1
  have f253 : G.Pos (G.R e) (G.R a) (G.R u) := G.gpm (G.d bdeu.v1) (G.c f196) (G.d f124) (G.d f249) (G.c qde.t2)
  have f254 : G.Pos (G.R e) (G.R u) (G.R (G.R a)) := G.gpn f202 (G.d f249) f197 (G.d bdeu.v1) (G.c qde.t2)
  have f255 : G.Pos (G.R d) (G.R (G.R u)) e := G.rotP rfl rfl (G.cube e).symm bdeu.v2
  have f256 : G.Pos (G.R v) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdev.u0
  have f258 : G.Pos (G.R v) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdev.u1
  have f259 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdev.v1
  have f260 : G.Pos (G.R e) (G.R a) (G.R v) := G.gpm (G.d bdev.v1) (G.c f196) (G.d f124) (G.d f256) (G.c qde.t2)
  have f262 : G.Pos (G.R d) (G.R (G.R v)) e := G.rotP rfl rfl (G.cube e).symm bdev.v2
  have f263 : G.Pos (G.R w) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdew.u0
  have f266 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdew.v1
  have f267 : G.Pos (G.R e) (G.R a) (G.R w) := G.gpm (G.d bdew.v1) (G.c f196) (G.d f124) (G.d f263) (G.c qde.t2)
  have f268 : G.Pos (G.R e) (G.R w) (G.R (G.R a)) := G.gpn f202 (G.d f263) f197 (G.d bdew.v1) (G.c qde.t2)
  have f269 : G.Pos (G.R d) (G.R (G.R w)) e := G.rotP rfl rfl (G.cube e).symm bdew.v2
  have f270 : G.Pos (G.R a) (G.R f) (G.R d) := G.rotP rfl rfl rfl ldf.u0
  have f271 : G.Pos (G.R f) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldf.v0
  have f273 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R d)) := G.rotP rfl rfl rfl ldf.v1
  have f274 : G.Pos (G.R a) (G.R d) b := G.gpq (G.c f236) (G.c cf.d1) (G.c hab.t2) (G.c ldf.v1) f64
  have f275 : G.Pos (G.R a) (G.R u) (G.R d) := G.gpp (G.c f253) (G.c ldf.v1) f165 f196 (G.c lef.v1)
  have f277 : G.Pos (G.R a) (G.R v) (G.R d) := G.gpp (G.c f260) (G.c ldf.v1) f166 f196 (G.c lef.v1)
  have f279 : G.Pos (G.R a) (G.R w) (G.R d) := G.gpp (G.c f267) (G.c ldf.v1) f167 f196 (G.c lef.v1)
  have f282 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp (G.d f217) (G.c ldf.v2) f64 f198 (G.c lef.v1)
  have f283 : G.Pos (G.R a) (G.R u) (G.R (G.R d)) := G.gpp (G.c f253) (G.c ldf.v2) f165 f198 (G.c lef.v1)
  have f286 : G.Pos (G.R b) (G.R d) (G.R f) := G.rotP rfl rfl rfl rdf.u0
  have f287 : G.Pos (G.R d) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl rdf.v0
  have f288 : G.Pos (G.R b) (G.R d) f := G.gpp f286 (G.c rdf.v0) (G.c f147) (G.c f190) (G.c rdf.v1)
  have f289 : G.Pos f (G.R d) b := G.gpm (G.c cf.d2) (G.d f38) (G.d f288) (G.d rdf.u0) (G.d rdf.v0)
  have f293 : G.Pos (G.R b) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.u1
  have f294 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.v1
  have f295 : G.Pos (G.R b) (G.R f) (G.R a) := G.gpq f185 (G.c f62) (G.c f68) (G.c rdf.v1) f138
  have f296 : G.Pos (G.R f) (G.R (G.R a)) f := G.gpn (G.d f190) (G.c f215) (G.d qdf.t1) (G.d f185) (G.d rdf.v1)
  have f297 : G.Pos (G.R f) (G.R d) f := G.gpn (G.d f190) (G.c qdf.t2) (G.d qdf.t1) (G.d f286) (G.d rdf.v1)
  have f298 : G.Pos (G.R d) (G.R (G.R b)) f := G.rotP rfl rfl (G.cube f).symm rdf.v2
  have f304 : G.Pos (G.R f) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl qdf.t1
  have f308 : G.Pos f (G.R u) (G.R d) := G.gpq (G.d bdfu.v0) (G.d f297) (G.d f38) qfu.t2 qdf.t1
  have f311 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdf.t2
  have f312 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f239 (G.d f270) f287 (G.d f123) (G.d qdf.t2)
  have f313 : G.Pos (G.R d) (G.R (G.R e)) (G.R a) := G.gpp f240 (G.d f270) (G.c f244) (G.d f123) (G.d qdf.t2)
  have f314 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R b)) := G.gpn f287 f235 f239 (G.d f271) (G.d qdf.t2)
  have f315 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R e)) := G.gpn (G.c f244) f235 f240 (G.d f271) (G.d qdf.t2)
  have f317 : G.Pos (G.R d) (G.R (G.R f)) d := G.gpp f248 (G.d qdf.t2) (G.c f304) (G.c f37) (G.d f233)
  have f320 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f271 (G.c bdef.v2) (G.c f215) f244 (G.c qdf.t2)
  have f322 : G.Pos (G.R u) (G.R d) (G.R f) := G.rotP rfl rfl rfl bdfu.u0
  have f324 : G.Pos (G.R u) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfu.u1
  have f325 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfu.v1
  have f327 : G.Pos (G.R f) (G.R u) (G.R (G.R a)) := G.gpn (G.c f215) (G.d f322) f271 (G.d bdfu.v1) (G.c qdf.t2)
  have f329 : G.Pos (G.R d) (G.R (G.R u)) f := G.rotP rfl rfl (G.cube f).symm bdfu.v2
  have f334 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfv.v1
  have f339 : G.Pos (G.R w) (G.R d) (G.R f) := G.rotP rfl rfl rfl bdfw.u0
  have f342 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R f)) := G.rotP rfl rfl rfl bdfw.v1
  have f344 : G.Pos (G.R f) (G.R w) (G.R (G.R a)) := G.gpn (G.c f215) (G.d f339) f271 (G.d bdfw.v1) (G.c qdf.t2)
  have f345 : G.Pos (G.R d) (G.R (G.R w)) f := G.rotP rfl rfl (G.cube f).symm bdfw.v2
  have f347 : G.Pos (G.R u) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldu.v0
  have f348 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R d)) := G.rotP rfl rfl rfl ldu.v1
  have f349 : G.Pos (G.R a) (G.R (G.R e)) b := G.gpq (G.d f313) (G.c f75) f274 (G.c leu.v2) (G.c ldu.v1)
  have f354 : G.Pos (G.R a) (G.R e) (G.R (G.R e)) := G.gpp f196 (G.c leu.v2) (G.c leu.v1) (G.d f313) (G.c ldu.v1)
  have f355 : G.Pos (G.R a) (G.R (G.R d)) b := G.gpq f282 (G.c f75) (G.c hab.t2) (G.c ldu.v2) f79
  have f356 : G.Pos (G.R b) (G.R d) (G.R u) := G.rotP rfl rfl rfl rdu.u0
  have f357 : G.Pos (G.R d) (G.R (G.R b)) (G.R u) := G.rotP rfl rfl rfl rdu.v0
  have f358 : G.Pos (G.R b) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.u1
  have f359 : G.Pos (G.R u) (G.R v) a := G.gpn (G.c f150) (G.c ruv.v1) (G.c f97) (G.d bduv.v1) (G.d rdu.u1)
  have f360 : G.Pos (G.R u) (G.R w) a := G.gpn (G.c f150) (G.c ruw.v1) (G.c f97) (G.d bduw.v1) (G.d rdu.u1)
  have f361 : G.Pos (G.R u) (G.R a) (G.R v) := G.gpm (G.d bduv.v1) (G.d f109) (G.d f120) (G.c ruv.v1) (G.d rdu.u1)
  have f362 : G.Pos (G.R u) (G.R a) (G.R w) := G.gpm (G.d bduw.v1) (G.d f109) (G.d f120) (G.c ruw.v1) (G.d rdu.u1)
  have f363 : G.Pos (G.R u) (G.R v) (G.R (G.R a)) := G.gpn (G.c f212) (G.c ruv.v1) (G.c f127) (G.d bduv.v1) (G.d rdu.u1)
  have f364 : G.Pos (G.R u) (G.R w) (G.R (G.R a)) := G.gpn (G.c f212) (G.c ruw.v1) (G.c f127) (G.d bduw.v1) (G.d rdu.u1)
  have f365 : G.Pos (G.R u) (G.R b) u := G.gpn (G.d qdu.t1) (G.d f94) (G.c f104) (G.d rdu.v1) (G.d rdu.u1)
  have f366 : G.Pos (G.R u) (G.R b) v := G.gpn (G.d bduv.u1) (G.d f94) (G.c ruv.v0) (G.d rdu.v1) (G.d rdu.u1)
  have f367 : G.Pos (G.R u) (G.R b) w := G.gpn (G.d bduw.u1) (G.d f94) (G.c ruw.v0) (G.d rdu.v1) (G.d rdu.u1)
  have f369 : G.Pos (G.R u) (G.R w) u := G.gpn (G.d qdu.t1) (G.c ruw.v1) (G.c f104) (G.d bduw.v1) (G.d rdu.u1)
  have f371 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.v1
  have f372 : G.Pos (G.R b) (G.R d) u := G.rotP rfl rfl (G.cube u).symm rdu.u2
  have f373 : G.Pos (G.R d) (G.R (G.R b)) u := G.rotP rfl rfl (G.cube u).symm rdu.v2
  have f374 : G.Pos (G.R b) (G.R (G.R u)) (G.R a) := G.gpq f358 (G.c f62) (G.d f236) (G.c rdu.v2) (G.c f147)
  have f376 : G.Pos G.O (G.R u) (G.R d) := G.rotP G.RO.symm rfl rfl qdu.o1
  have f377 : G.Pos G.O (G.R d) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qdu.o2
  have f379 : G.Pos (G.R u) (G.R d) b := G.gpp (G.c f376) (G.d rdu.u1) (G.c qdu.t2) (G.c f132) (G.d qdu.o2)
  have f380 : G.Pos (G.R u) (G.R d) u := G.gpp (G.c f376) (G.d qdu.t1) (G.c qdu.t2) (G.d nu) (G.d qdu.o2)
  have f381 : G.Pos (G.R u) (G.R d) v := G.gpp (G.c f376) (G.d bduv.u1) (G.c qdu.t2) (G.d quv.o2) (G.d qdu.o2)
  have f382 : G.Pos (G.R u) (G.R v) (G.R d) := G.gpn (G.c qdu.t2) (G.d f25) (G.c f376) (G.d bduv.v1) (G.d qdu.o2)
  have f383 : G.Pos (G.R u) (G.R d) w := G.gpp (G.c f376) (G.d bduw.u1) (G.c qdu.t2) (G.d quw.o2) (G.d qdu.o2)
  have f384 : G.Pos (G.R u) (G.R w) (G.R d) := G.gpn (G.c qdu.t2) (G.d f31) (G.c f376) (G.d bduw.v1) (G.d qdu.o2)
  have f385 : G.Pos (G.R u) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl qdu.t1
  have f386 : G.Pos (G.R u) (G.R (G.R a)) u := G.gpp f347 (G.d qdu.t1) (G.c f212) f380 (G.c qdu.t2)
  have f387 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdu.t2
  have f388 : G.Pos (G.R u) (G.R (G.R a)) v := G.gpp f347 (G.d bduv.u1) (G.c f212) f381 (G.c qdu.t2)
  have f390 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f347 (G.c bdeu.v2) (G.c f212) f251 (G.c qdu.t2)
  have f392 : G.Pos (G.R u) (G.R (G.R u)) d := G.gpq f385 (G.d qdu.o2) (G.c qdu.t2) (G.c f18) (G.c f376)
  have f393 : G.Pos (G.R d) (G.R (G.R f)) (G.R a) := G.gpp f317 (G.d f275) (G.c f324) (G.d f123) (G.d qdu.t2)
  have f394 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpn (G.c f379) f235 (G.c f34) (G.d f347) (G.d qdu.t2)
  have f395 : G.Pos (G.R d) (G.R (G.R a)) u := G.gpn (G.c f380) f235 (G.c f39) (G.d f347) (G.d qdu.t2)
  have f396 : G.Pos (G.R d) (G.R (G.R a)) v := G.gpn (G.c f381) f235 (G.c f35) (G.d f347) (G.d qdu.t2)
  have f397 : G.Pos (G.R d) (G.R v) (G.R (G.R a)) := G.gpm (G.d f347) (G.d qdv.t2) (G.d f382) f235 (G.d qdu.t2)
  have f398 : G.Pos (G.R d) (G.R (G.R a)) w := G.gpn (G.c f383) f235 (G.c f36) (G.d f347) (G.d qdu.t2)
  have f399 : G.Pos (G.R d) (G.R w) (G.R (G.R a)) := G.gpm (G.d f347) (G.d qdw.t2) (G.d f384) f235 (G.d qdu.t2)
  have f403 : G.Pos (G.R d) u (G.R e) := G.gpp (G.c f39) (G.c f249) (G.c f380) (G.d qde.t2) (G.d qdu.t2)
  have f405 : G.Pos (G.R d) (G.R (G.R u)) d := G.gpp f255 (G.d qdu.t2) (G.c f385) (G.c f37) (G.d f230)
  have f406 : G.Pos (G.R d) v (G.R e) := G.gpp (G.c f35) (G.c f249) (G.c f381) (G.d qde.t2) (G.d qdu.t2)
  have f410 : G.Pos (G.R d) (G.R (G.R v)) (G.R u) := G.rotP rfl rfl rfl bduv.v0
  have f411 : G.Pos (G.R v) (G.R b) u := G.gpn (G.c bduv.v0) (G.d f102) (G.d ruv.u1) (G.d rdv.v1) (G.d rdv.u1)
  have f412 : G.Pos (G.R v) (G.R w) u := G.gpn (G.c bduv.v0) (G.c rvw.v1) (G.d ruv.u1) (G.d bdvw.v1) (G.d rdv.u1)
  have f413 : G.Pos (G.R v) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl bduv.u1
  have f414 : G.Pos (G.R u) (G.R (G.R u)) v := G.gpp (G.c f18) (G.d bduv.u1) f392 (G.d quv.o2) (G.d qdu.o2)
  have f415 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduv.v1
  have f416 : G.Pos (G.R u) (G.R v) (G.R (G.R u)) := G.gpn f392 (G.c quv.t2) f414 (G.d bduv.v1) (G.d bduv.u1)
  have f417 : G.Pos (G.R u) (G.R (G.R u)) e := G.gpn (G.d beuv.v1) f392 (G.c bdeu.v0) f416 (G.d bduv.v1)
  have f418 : G.Pos (G.R u) (G.R (G.R u)) f := G.gpn (G.d bfuv.v1) f392 (G.c bdfu.v0) f416 (G.d bduv.v1)
  have f419 : G.Pos (G.R v) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bduv.u2
  have f422 : G.Pos (G.R d) (G.R (G.R v)) u := G.rotP rfl rfl (G.cube u).symm bduv.v2
  have f425 : G.Pos (G.R d) (G.R (G.R w)) (G.R u) := G.rotP rfl rfl rfl bduw.v0
  have f427 : G.Pos (G.R w) (G.R v) (G.R a) := G.gpq (G.c f412) (G.d f122) (G.d f93) (G.c bdvw.v1) (G.c bduw.v0)
  have f430 : G.Pos (G.R u) (G.R (G.R u)) w := G.gpp f414 (G.d bduw.u1) f392 (G.c buvw.v0) (G.d bduv.u1)
  have f431 : G.Pos (G.R u) (G.R w) (G.R (G.R u)) := G.gpn f392 (G.c quw.t2) f430 (G.d bduw.v1) (G.d bduw.u1)
  have f432 : G.Pos (G.R u) (G.R (G.R v)) d := G.gpq (G.d f410) (G.d bduw.u1) (G.c qdu.t2) (G.c buvw.v2) f383
  have f433 : G.Pos (G.R u) (G.R (G.R v)) e := G.gpp (G.c buvw.v2) (G.c bdeu.v0) f432 (G.d beuw.u1) (G.d bduw.u1)
  have f435 : G.Pos d (G.R v) (G.R (G.R v)) := G.gpp bduv.v1 (G.c bdvw.u2) (G.c bdvw.u1) (G.d f432) (G.c bduw.u1)
  have f436 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduw.v1
  have f438 : G.Pos (G.R w) (G.R d) u := G.rotP rfl rfl (G.cube u).symm bduw.u2
  have f439 : G.Pos (G.R d) (G.R (G.R w)) u := G.rotP rfl rfl (G.cube u).symm bduw.v2
  have f442 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R d)) := G.rotP rfl rfl rfl ldv.v1
  have f443 : G.Pos (G.R a) (G.R (G.R f)) b := G.gpq (G.d f393) (G.c f76) f274 (G.c lfv.v2) (G.c ldv.v1)
  have f444 : G.Pos (G.R a) (G.R e) (G.R (G.R f)) := G.gpp f196 (G.c lfv.v2) (G.c lev.v1) (G.d f393) (G.c ldv.v1)
  have f446 : G.Pos v (G.R e) (G.R (G.R a)) := G.gpq lev.v1 (G.d f396) (G.d f160) (G.c f406) ldv.v1
  have f448 : G.Pos (G.R b) (G.R d) (G.R v) := G.rotP rfl rfl rfl rdv.u0
  have f449 : G.Pos (G.R d) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rdv.v0
  have f450 : G.Pos (G.R b) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.u1
  have f452 : G.Pos (G.R v) (G.R b) v := G.gpn (G.d qdv.t1) (G.d f102) (G.c f98) (G.d rdv.v1) (G.d rdv.u1)
  have f454 : G.Pos (G.R v) (G.R d) b := G.gpp f419 (G.d rdv.u1) (G.c qdv.t2) (G.d ruv.u1) (G.c bduv.v0)
  have f456 : G.Pos (G.R v) (G.R (G.R v)) b := G.gpp (G.c f21) (G.d rdv.u1) (G.c f435) (G.c f133) (G.d qdv.o2)
  have f458 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.v1
  have f459 : G.Pos (G.R v) (G.R b) (G.R (G.R v)) := G.gpn (G.c f435) (G.d f102) f456 (G.d rdv.v1) (G.d rdv.u1)
  have f460 : G.Pos (G.R v) (G.R (G.R v)) e := G.gpn (G.d rev.v1) (G.c f435) (G.c bdev.v0) f459 (G.d rdv.v1)
  have f463 : G.Pos (G.R d) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rdv.v2
  have f464 : G.Pos (G.R b) (G.R (G.R v)) (G.R a) := G.gpq f450 (G.c f62) (G.d f236) (G.c rdv.v2) (G.c f147)
  have f466 : G.Pos G.O (G.R v) (G.R d) := G.rotP G.RO.symm rfl rfl qdv.o1
  have f467 : G.Pos G.O (G.R d) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qdv.o2
  have f471 : G.Pos (G.R v) (G.R d) v := G.gpp (G.c f466) (G.d qdv.t1) (G.c qdv.t2) (G.d nv) (G.d qdv.o2)
  have f473 : G.Pos (G.R v) (G.R w) (G.R (G.R v)) := G.gpn (G.c f435) (G.d f32) (G.c f21) (G.d bdvw.v1) (G.d qdv.o2)
  have f475 : G.Pos (G.R v) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl qdv.t1
  have f478 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdv.t2
  have f479 : G.Pos (G.R v) (G.R (G.R v)) (G.R a) := G.gpq f475 (G.d f121) (G.c f277) (G.c f435) (G.c qdv.t2)
  have f480 : G.Pos (G.R v) (G.R (G.R a)) u := G.gpp (G.c f397) (G.c bduv.v0) (G.c f213) f419 (G.c qdv.t2)
  have f481 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R v)) := G.gpp (G.c f397) (G.c f435) (G.c f213) f475 (G.c qdv.t2)
  have f482 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R e)) := G.gpp (G.c f397) (G.c bdev.v2) (G.c f213) f258 (G.c qdv.t2)
  have f484 : G.Pos (G.R d) (G.R (G.R u)) (G.R a) := G.gpp f405 (G.d f277) (G.c f413) (G.d f123) (G.d qdv.t2)
  have f485 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R u)) := G.gpn (G.c f413) f235 f405 f397 (G.d qdv.t2)
  have f486 : G.Pos (G.R d) (G.R (G.R v)) d := G.gpp f422 (G.d qdv.t2) (G.c f475) (G.c f39) (G.c f419)
  have f489 : G.Pos (G.R w) (G.R d) v := G.gpp f438 (G.c bdvw.v0) (G.c qdw.t2) (G.c f99) (G.c bduw.v0)
  have f491 : G.Pos (G.R w) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvw.u1
  have f492 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvw.v1
  have f495 : G.Pos (G.R d) (G.R (G.R w)) v := G.rotP rfl rfl (G.cube v).symm bdvw.v2
  have f499 : G.Pos (G.R a) (G.R (G.R u)) b := G.gpq (G.d f484) (G.c f77) f274 (G.c luw.v2) (G.c ldw.v1)
  have f500 : G.Pos (G.R a) (G.R u) (G.R (G.R u)) := G.gpp f275 (G.c luw.v2) (G.c luw.v1) (G.d f484) (G.c ldw.v1)
  have f501 : G.Pos (G.R a) (G.R e) (G.R (G.R u)) := G.gpp f196 (G.c luw.v2) (G.c lew.v1) (G.d f484) (G.c ldw.v1)
  have f506 : G.Pos (G.R b) (G.R d) (G.R w) := G.rotP rfl rfl rfl rdw.u0
  have f508 : G.Pos (G.R b) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.u1
  have f510 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.v1
  have f511 : G.Pos (G.R b) (G.R d) w := G.rotP rfl rfl (G.cube w).symm rdw.u2
  have f512 : G.Pos (G.R d) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rdw.v2
  have f513 : G.Pos (G.R b) (G.R (G.R w)) (G.R a) := G.gpq f508 (G.c f62) (G.d f236) (G.c rdw.v2) (G.c f147)
  have f514 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f107 (G.c rdw.v2) f138 f508 (G.c f147)
  have f516 : G.Pos G.O (G.R d) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl qdw.o2
  have f518 : G.Pos (G.R w) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl qdw.t1
  have f519 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdw.t2
  have f520 : G.Pos (G.R w) (G.R (G.R a)) u := G.gpp (G.c f399) (G.c bduw.v0) (G.c f214) f438 (G.c qdw.t2)
  have f521 : G.Pos (G.R w) (G.R (G.R a)) v := G.gpp (G.c f399) (G.c bdvw.v0) (G.c f214) f489 (G.c qdw.t2)
  have f525 : G.Pos (G.R d) (G.R (G.R v)) (G.R a) := G.gpp f486 (G.d f279) (G.c f491) (G.d f123) (G.d qdw.t2)
  have f526 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R v)) := G.gpn (G.c f491) f235 f486 f399 (G.d qdw.t2)
  have f530 : G.Pos (G.R b) (G.R e) (G.R f) := G.rotP rfl rfl rfl ref.u0
  have f531 : G.Pos (G.R e) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl ref.v0
  have f532 : G.Pos (G.R b) (G.R e) f := G.gpp f530 (G.c ref.v0) (G.c f174) (G.c f190) (G.c ref.v1)
  have f540 : G.Pos e (G.R f) (G.R (G.R u)) := G.gpp f233 (G.c reu.u2) (G.c ref.u1) (G.d f255) f206
  have f541 : G.Pos e (G.R f) (G.R (G.R v)) := G.gpp f233 (G.c rev.u2) (G.c ref.u1) (G.d f262) f206
  have f542 : G.Pos e (G.R f) (G.R (G.R w)) := G.gpp f233 (G.c rew.u2) (G.c ref.u1) (G.d f269) f206
  have f543 : G.Pos e (G.R f) (G.R (G.R f)) := G.gpp f233 (G.c ref.u2) (G.c ref.u1) (G.d f248) f206
  have f544 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl ref.v1
  have f545 : G.Pos e (G.R u) (G.R (G.R w)) := G.gpq reu.v1 f542 rew.v2 befu.v1 ref.v1
  have f547 : G.Pos e (G.R w) (G.R (G.R w)) := G.gpq rew.v1 f542 rew.v2 befw.v1 ref.v1
  have f548 : G.Pos (G.R f) (G.R e) f := G.gpn (G.d f190) (G.c qef.t2) (G.d qef.t1) (G.d f530) (G.d ref.v1)
  have f550 : G.Pos (G.R e) (G.R (G.R b)) f := G.rotP rfl rfl (G.cube f).symm ref.v2
  have f554 : G.Pos (G.R f) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl qef.t1
  have f558 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl qef.t2
  have f559 : G.Pos e (G.R e) (G.R (G.R u)) := G.gpq qef.t2 (G.d f255) f540 (G.d f219) f233
  have f560 : G.Pos e (G.R e) (G.R (G.R v)) := G.gpq qef.t2 (G.d f262) f541 (G.d f219) f233
  have f561 : G.Pos e (G.R e) (G.R (G.R w)) := G.gpq qef.t2 (G.d f269) f542 (G.d f219) f233
  have f563 : G.Pos (G.R e) (G.R (G.R b)) e := G.gpp f550 (G.d qef.t2) f531 (G.c f46) (G.c f548)
  have f564 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R f)) := G.gpp (G.c f247) (G.c f543) (G.c f229) f554 (G.c qef.t2)
  have f565 : G.Pos (G.R u) (G.R e) (G.R f) := G.rotP rfl rfl rfl befu.u0
  have f567 : G.Pos (G.R u) (G.R (G.R w)) f := G.gpp (G.c ruw.v2) (G.c befu.v0) (G.c f545) (G.d rfu.u1) (G.d reu.u1)
  have f570 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl befu.v1
  have f576 : G.Pos (G.R e) (G.R (G.R v)) (G.R (G.R f)) := G.rotP rfl rfl rfl befv.v1
  have f580 : G.Pos (G.R w) (G.R (G.R w)) f := G.gpp (G.c f26) (G.c befw.v0) (G.c f547) (G.d qfw.o2) (G.d qew.o2)
  have f582 : G.Pos (G.R e) (G.R (G.R w)) (G.R (G.R f)) := G.rotP rfl rfl rfl befw.v1
  have f584 : G.Pos u (G.R e) (G.R (G.R a)) := G.gpq leu.v1 (G.d f395) (G.d f158) (G.c f403) ldu.v1
  have f586 : G.Pos (G.R e) (G.R (G.R b)) (G.R u) := G.rotP rfl rfl rfl reu.v0
  have f587 : G.Pos (G.R b) (G.R (G.R a)) u := G.gpp f107 (G.c reu.v0) f142 f372 f205
  have f588 : G.Pos (G.R b) (G.R e) (G.R (G.R u)) := G.rotP rfl rfl rfl reu.u1
  have f589 : G.Pos (G.R u) (G.R b) (G.R (G.R v)) := G.gpn f433 (G.d f94) (G.c ruv.v2) (G.d reu.v1) (G.d reu.u1)
  have f591 : G.Pos (G.R u) (G.R (G.R u)) b := G.gpp f414 (G.d reu.u1) f417 (G.c ruv.v0) (G.d beuv.u1)
  have f593 : G.Pos (G.R u) (G.R w) (G.R (G.R w)) := G.gpn (G.c f545) (G.c ruw.v1) (G.c ruw.v2) (G.d beuw.v1) (G.d reu.u1)
  have f594 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl reu.v1
  have f595 : G.Pos (G.R u) (G.R b) (G.R (G.R u)) := G.gpn f417 (G.d f94) f591 (G.d reu.v1) (G.d reu.u1)
  have f596 : G.Pos (G.R b) (G.R e) u := G.rotP rfl rfl (G.cube u).symm reu.u2
  have f597 : G.Pos (G.R e) (G.R (G.R b)) u := G.rotP rfl rfl (G.cube u).symm reu.v2
  have f598 : G.Pos (G.R (G.R u)) (G.R u) (G.R e) := G.gpq (G.c f417) (G.d f588) (G.d f559) (G.d f595) (G.d reu.v2)
  have f599 : G.Pos G.O (G.R u) (G.R e) := G.rotP G.RO.symm rfl rfl qeu.o1
  have f600 : G.Pos G.O (G.R e) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qeu.o2
  have f601 : G.Pos (G.R u) (G.R e) b := G.gpp (G.c f599) (G.d reu.u1) (G.c qeu.t2) (G.c f132) (G.d qeu.o2)
  have f602 : G.Pos (G.R u) (G.R (G.R u)) u := G.gpp (G.c f18) (G.d qeu.t1) f417 (G.d nu) (G.d qeu.o2)
  have f608 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl qeu.t2
  have f609 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R u)) := G.gpp (G.c f254) f417 (G.c f226) (G.c f598) (G.c qeu.t2)
  have f610 : G.Pos (G.R e) (G.R (G.R b)) (G.R a) := G.gpp f563 f253 f586 (G.d f42) (G.d qeu.t2)
  have f611 : G.Pos (G.R e) (G.R (G.R a)) b := G.gpn (G.c f601) f218 (G.c f43) f254 (G.d qeu.t2)
  have f613 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R u)) := G.gpn (G.d f598) f218 (G.c f559) f254 (G.d qeu.t2)
  have f620 : G.Pos u (G.R v) (G.R e) := G.gpq (G.d beuv.v0) (G.d f596) (G.d f47) (G.d f411) (G.d reu.v0)
  have f623 : G.Pos (G.R v) (G.R e) v := G.gpp (G.c f620) (G.d qev.t1) (G.c qev.t2) (G.c f24) (G.c beuv.v0)
  have f640 : G.Pos (G.R b) (G.R e) (G.R (G.R v)) := G.rotP rfl rfl rfl rev.u1
  have f643 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rev.v1
  have f645 : G.Pos (G.R e) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rev.v2
  have f646 : G.Pos (G.R (G.R v)) (G.R v) (G.R e) := G.gpq (G.c f460) (G.d f640) (G.d f560) (G.d f459) (G.d rev.v2)
  have f650 : G.Pos (G.R e) (G.R (G.R v)) (G.R a) := G.gpp (G.c f560) f260 (G.d f646) (G.d f42) (G.d qev.t2)
  have f656 : G.Pos (G.R a) (G.R u) (G.R (G.R v)) := G.gpp (G.c f253) (G.c lvw.v2) (G.c luw.v1) (G.d f650) (G.c lew.v1)
  have f659 : G.Pos (G.R b) (G.R (G.R a)) w := G.gpp f107 (G.c rew.v0) f142 f511 f205
  have f660 : G.Pos (G.R b) (G.R e) (G.R (G.R w)) := G.rotP rfl rfl rfl rew.u1
  have f661 : G.Pos (G.R w) (G.R (G.R w)) b := G.gpp (G.c f26) (G.d rew.u1) (G.c f547) (G.c f134) (G.d qew.o2)
  have f663 : G.Pos (G.R w) (G.R b) (G.R (G.R w)) := G.gpn (G.c f547) (G.d f106) f661 (G.d rew.v1) (G.d rew.u1)
  have f665 : G.Pos (G.R e) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rew.v2
  have f666 : G.Pos (G.R (G.R w)) (G.R w) (G.R e) := G.gpq (G.d f547) (G.d f660) (G.d f561) (G.d f663) (G.d rew.v2)
  have f672 : G.Pos (G.R w) (G.R (G.R a)) (G.R (G.R w)) := G.gpp (G.c f268) (G.c f547) (G.c f228) (G.c f666) (G.c qew.t2)
  have f678 : G.Pos (G.R b) (G.R f) (G.R (G.R u)) := G.rotP rfl rfl rfl rfu.u1
  have f679 : G.Pos (G.R f) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl rfu.v1
  have f681 : G.Pos f (G.R f) (G.R (G.R u)) := G.gpp (G.d f297) (G.c rfu.u2) f51 (G.d f329) f289
  have f682 : G.Pos (G.R f) (G.R (G.R b)) u := G.rotP rfl rfl (G.cube u).symm rfu.v2
  have f683 : G.Pos (G.R (G.R u)) (G.R u) (G.R f) := G.gpq (G.c f418) (G.d f678) (G.d f681) (G.d f595) (G.d rfu.v2)
  have f685 : G.Pos G.O (G.R f) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qfu.o2
  have f692 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl qfu.t2
  have f694 : G.Pos f (G.R f) (G.R (G.R w)) := G.gpq qfu.t2 (G.d f345) (G.d f567) (G.d f297) f308
  have f695 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R u)) := G.gpn (G.d f683) f296 (G.c f681) f327 (G.d qfu.t2)
  have f723 : G.Pos (G.R f) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rfv.v2
  have f737 : G.Pos (G.R b) (G.R f) (G.R (G.R w)) := G.rotP rfl rfl rfl rfw.u1
  have f740 : G.Pos (G.R f) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rfw.v2
  have f741 : G.Pos (G.R (G.R w)) (G.R w) (G.R f) := G.gpq (G.c f580) (G.d f737) (G.d f694) (G.d f663) (G.d rfw.v2)
  have f746 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R w)) := G.gpn (G.d f741) f296 (G.c f694) f344 (G.d qfw.t2)
  have f749 : G.Pos (G.R u) (G.R b) (G.R v) := G.rotP rfl rfl rfl ruv.u0
  have f751 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.v1
  have f759 : G.Pos (G.R u) (G.R w) (G.R v) := G.rotP rfl rfl rfl buvw.u0
  have f762 : G.Pos (G.R w) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvw.v2
  have f763 : G.Pos (G.R u) (G.R b) (G.R w) := G.rotP rfl rfl rfl ruw.u0
  have f765 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl ruw.v1
  have f768 : G.Pos (G.R u) (G.R (G.R w)) (G.R a) := G.gpq (G.d f425) (G.d f109) (G.c f275) (G.c ruw.v2) f379
  have f769 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f347 (G.c ruw.v2) (G.c f127) (G.d f425) f379
  have f776 : G.Pos (G.R v) (G.R b) (G.R w) := G.rotP rfl rfl rfl rvw.u0
  have f778 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R w)) := G.rotP rfl rfl rfl rvw.v1
  have f779 : G.Pos (G.R b) (G.R (G.R v)) w := G.rotP rfl rfl (G.cube w).symm rvw.v2
  have f784 : G.Pos (G.R y) (G.R (G.R y)) (G.R a) := G.rotP rfl rfl rfl ta.t0
  have f785 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl ta.t1
  have f786 : G.Pos (G.R y) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm ta.t2
  have f787 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.rotP rfl rfl rfl tb.t0
  have f788 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl tb.t1
  have f789 : G.Pos (G.R y) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm tb.t2
  have f790 : G.Pos (G.R y) (G.R (G.R y)) (G.R u) := G.rotP rfl rfl rfl tu.t0
  have f791 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl tu.t1
  have f792 : G.Pos (G.R y) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm tu.t2
  have f793 : G.Pos (G.R y) (G.R (G.R y)) (G.R v) := G.rotP rfl rfl rfl tv.t0
  have f794 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl tv.t1
  have f796 : G.Pos (G.R y) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl tw.t0
  have f797 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl tw.t1
  have f799 : G.Pos (G.R y) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl td.t0
  have f800 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl td.t1
  have f801 : G.Pos (G.R y) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm td.t2
  have f802 : G.Pos (G.R y) (G.R (G.R y)) (G.R e) := G.rotP rfl rfl rfl te.t0
  have f804 : G.Pos (G.R y) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm te.t2
  have f805 : G.Pos (G.R y) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl tf.t0
  have f810 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f78 (G.d f56) (G.c f68) (G.c f13) (G.c f60)
  have f811 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f13) (G.d hab.t2) f810 (G.d nb) (G.d f56)
  have f812 : G.Pos (G.R b) (G.R (G.R b)) (G.R u) := G.gpp (G.c f13) (G.c f84) f810 f144 (G.d f56)
  have f813 : G.Pos (G.R b) (G.R (G.R b)) (G.R v) := G.gpp (G.c f13) (G.c f95) f810 f145 (G.d f56)
  have f814 : G.Pos (G.R b) (G.R (G.R b)) (G.R w) := G.gpp (G.c f13) (G.c f103) f810 f146 (G.d f56)
  have f815 : G.Pos (G.R b) (G.R (G.R b)) d := G.gpp (G.c f13) (G.c f62) f810 (G.d f65) (G.d f56)
  have f816 : G.Pos (G.R b) (G.R d) G.O := G.gpp f126 (G.d f56) (G.d f236) (G.c f13) f810
  have f817 : G.Pos (G.R b) (G.R (G.R b)) e := G.gpp (G.c f13) (G.c f63) f810 (G.d f66) (G.d f56)
  have f818 : G.Pos (G.R b) (G.R e) G.O := G.gpp f173 (G.d f56) f217 (G.c f13) f810
  have f820 : G.Pos (G.R b) (G.R f) G.O := G.gpp f189 (G.d f56) f295 (G.c f13) f810
  have f824 : G.Pos (G.R (G.R v)) G.O (G.R b) := G.gpp (G.d f21) (G.d f450) (G.d f467) (G.d f459) (G.d f475)
  have f827 : G.Pos (G.R (G.R w)) G.O (G.R b) := G.gpp (G.d f26) (G.d f508) (G.d f516) (G.d f663) (G.d f518)
  have f832 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f387 (G.c f200) f484 (G.c f33) (G.c f377)
  have f833 : G.Pos (G.R d) (G.R (G.R d)) d := G.gpp (G.c f33) (G.d f123) f832 (G.d nd) (G.c f200)
  have f834 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f485 (G.c f33) f238 f387 (G.c f377)
  have f835 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f387 (G.c f816) (G.c f358) (G.c f33) (G.c f377)
  have f838 : G.Pos (G.R d) (G.R (G.R d)) (G.R e) := G.gpp (G.c f33) (G.c f203) f835 (G.d f222) (G.c f816)
  have f840 : G.Pos (G.R d) (G.R (G.R d)) (G.R u) := G.gpq f387 (G.d f376) (G.c f385) (G.c f33) (G.c f377)
  have f842 : G.Pos (G.R e) (G.R (G.R e)) e := G.gpp (G.c f40) (G.d f42) (G.c f354) (G.d ne) (G.c f201)
  have f843 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f613 (G.c f40) f224 f608 (G.c f600)
  have f844 : G.Pos (G.R e) (G.R (G.R e)) (G.R b) := G.gpq f608 (G.c f818) (G.c f588) (G.c f40) (G.c f600)
  have f850 : G.Pos (G.R f) (G.R (G.R f)) (G.R b) := G.gpq f692 (G.c f820) (G.c f678) (G.c f48) (G.c f685)
  have f852 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f56
  have f854 : G.Pos (G.R b) (G.R (G.R v)) b := G.gpp (G.d f824) (G.d hab.t2) f464 (G.d nb) (G.d f56)
  have f855 : G.Pos (G.R b) (G.R (G.R w)) b := G.gpp (G.d f827) (G.d hab.t2) f513 (G.d nb) (G.d f56)
  have f856 : G.Pos (G.R b) (G.R d) b := G.gpp f816 (G.d hab.t2) (G.d f236) (G.d nb) (G.d f56)
  have f859 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f60
  have f860 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f852) (G.d f68) (G.c f78) (G.d f0) (G.d f60)
  have f867 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f68
  have f868 : G.Pos (G.R a) (G.R u) (G.R (G.R b)) := G.gpq f84 (G.d f860) (G.d f810) f91 f68
  have f869 : G.Pos (G.R a) (G.R v) (G.R (G.R b)) := G.gpq f95 (G.d f860) (G.d f810) f100 f68
  have f871 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f867 (G.d f68) (G.c f78) (G.c f149) f860
  have f872 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f149) (G.c f139) f871 (G.d f91) (G.d f68)
  have f873 : G.Pos (G.R (G.R a)) a (G.R v) := G.gpp (G.c f149) (G.c f140) f871 (G.d f100) (G.d f68)
  have f874 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f149) (G.c f141) f871 (G.d f105) (G.d f68)
  have f875 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f149) (G.c f107) f871 (G.d f148) (G.d f68)
  have f876 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f149) (G.c f156) f871 (G.d f175) (G.d f68)
  have f877 : G.Pos (G.R (G.R a)) a (G.R f) := G.gpp (G.c f149) (G.c f185) f871 (G.d f191) (G.d f68)
  have f878 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f107 (G.c f282) (G.c f68) (G.d f835) (G.d f236)
  have f879 : G.Pos w (G.R b) u := G.gpp (G.d f779) (G.c luw.u0) (G.c f71) (G.c buvw.u2) (G.c lvw.u2)
  have f880 : G.Pos b (G.R b) u := G.gpq hab.t2 (G.c ruv.u2) f75 (G.d f854) f111
  have f881 : G.Pos u v (G.R b) := G.gpq ruv.u0 (G.d f79) (G.d f880) (G.d luv.v0) (G.d f75)
  have f882 : G.Pos b (G.R b) v := G.gpq hab.t2 (G.c rvw.u2) f76 (G.d f855) f113
  have f884 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f78
  have f885 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f859) (G.d f78) (G.c f867) (G.d f13) (G.d f852)
  have f886 : G.Pos (G.R b) (G.R (G.R b)) u := G.gpp (G.d f885) (G.c f79) f810 (G.d f69) (G.c f61)
  have f887 : G.Pos (G.R b) (G.R (G.R b)) v := G.gpp f886 (G.c f80) f810 (G.d f881) (G.c f79)
  have f888 : G.Pos (G.R b) (G.R (G.R b)) w := G.gpp f886 (G.c f81) f810 (G.c f879) (G.c f79)
  have f889 : G.Pos u (G.R a) (G.R (G.R b)) := G.gpq (G.d f75) (G.d f886) (G.d cu.c3) (G.d f79) (G.d f880)
  have f890 : G.Pos u (G.R u) (G.R (G.R b)) := G.gpq f20 (G.d f886) f889 (G.d f365) (G.d f79)
  have f891 : G.Pos u (G.R v) (G.R (G.R b)) := G.gpq f92 (G.d f886) f889 (G.d f411) (G.d f79)
  have f895 : G.Pos u f (G.R (G.R b)) := G.gpq lfu.v0 (G.d f886) f889 (G.d rfu.v0) (G.d f79)
  have f896 : G.Pos (G.R a) (G.R (G.R b)) v := G.gpq (G.d f810) (G.c luv.v0) f80 (G.c f889) f79
  have f897 : G.Pos (G.R a) (G.R (G.R b)) w := G.gpq (G.d f810) (G.c lvw.v0) f81 f896 f80
  have f898 : G.Pos v (G.R u) (G.R (G.R b)) := G.gpq luv.v1 (G.d f887) (G.d f896) (G.d f366) (G.d f80)
  have f899 : G.Pos v (G.R v) (G.R (G.R b)) := G.gpq f23 (G.d f887) (G.d f896) (G.d f452) (G.d f80)
  have f903 : G.Pos v f (G.R (G.R b)) := G.gpq lfv.v0 (G.d f887) (G.d f896) (G.d rfv.v0) (G.d f80)
  have f904 : G.Pos (G.R a) (G.R (G.R b)) b := G.gpq (G.d f810) (G.c f77) (G.c hab.t2) f897 f81
  have f905 : G.Pos w b (G.R b) := G.gpp (G.d f77) (G.d f888) (G.d cw.c3) (G.d f81) (G.d f897)
  have f906 : G.Pos w (G.R u) (G.R (G.R b)) := G.gpq luw.v1 (G.d f888) (G.d f897) (G.d f367) (G.d f81)
  have f912 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl f84
  have f913 : G.Pos (G.R u) (G.R v) (G.R (G.R b)) := G.gpm (G.d f812) f361 f749 (G.c f868) (G.d f84)
  have f914 : G.Pos (G.R u) (G.R w) (G.R (G.R b)) := G.gpm (G.d f812) f362 f763 (G.c f868) (G.d f84)
  have f916 : G.Pos (G.R u) (G.R (G.R b)) e := G.gpn (G.d reu.v1) (G.c f868) (G.c f159) (G.d f812) (G.d f84)
  have f918 : G.Pos a (G.R v) (G.R (G.R b)) := G.gpq (G.d f85) (G.c f885) (G.c f884) (G.c f136) (G.d f14)
  have f919 : G.Pos a u (G.R (G.R b)) := G.gpq cu.c1 f918 (G.c f884) (G.d f89) (G.d f85)
  have f920 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f97) f918 (G.c f884) (G.d f359) (G.d f85)
  have f921 : G.Pos a v (G.R (G.R b)) := G.gpq cv.c1 f918 (G.c f884) (G.d f22) (G.d f85)
  have f922 : G.Pos a w (G.R (G.R b)) := G.gpq cw.c1 f918 (G.c f884) lvw.u1 (G.d f85)
  have f923 : G.Pos a d (G.R (G.R b)) := G.gpq f57 f918 (G.c f884) (G.d f151) (G.d f85)
  have f924 : G.Pos a e (G.R (G.R b)) := G.gpq f58 f918 (G.c f884) (G.d f182) (G.d f85)
  have f925 : G.Pos a f (G.R (G.R b)) := G.gpq f59 f918 (G.c f884) f193 (G.d f85)
  have f926 : G.Pos b (G.R v) (G.R (G.R b)) := G.gpp (G.c f102) (G.d f884) f85 (G.d f811) f14
  have f928 : G.Pos b d (G.R (G.R b)) := G.gpp rdv.u1 (G.d f884) (G.c f57) f926 f85
  have f929 : G.Pos b e (G.R (G.R b)) := G.gpp rev.u1 (G.d f884) (G.c f58) f926 f85
  have f930 : G.Pos b f (G.R (G.R b)) := G.gpp rfv.u1 (G.d f884) (G.c f59) f926 f85
  have f931 : G.Pos (G.R v) (G.R d) a := G.gpp (G.d f449) (G.c f85) f454 (G.c f918) (G.c f926)
  have f934 : G.Pos a (G.R w) (G.R (G.R b)) := G.gpq (G.d f87) (G.c f885) (G.c f884) (G.c f137) (G.d f14)
  have f935 : G.Pos b (G.R w) (G.R (G.R b)) := G.gpp (G.c f106) (G.d f884) f87 (G.d f811) f14
  have f936 : G.Pos b (G.R w) w := G.gpp (G.c f106) (G.c cw.c1) f87 (G.c f905) f14
  have f941 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq cu.c2 f918 f919 (G.d f177) (G.d f89)
  have f942 : G.Pos a u (G.R (G.R a)) := G.gpp (G.d f89) (G.d f867) f919 (G.c f873) f918
  have f943 : G.Pos a d (G.R (G.R a)) := G.gpq ldu.u0 (G.c f873) f942 (G.d f151) (G.d f89)
  have f944 : G.Pos a e (G.R (G.R a)) := G.gpq leu.u0 (G.c f873) f942 (G.d f182) (G.d f89)
  have f945 : G.Pos a f (G.R (G.R a)) := G.gpq lfu.u0 (G.c f873) f942 f193 (G.d f89)
  have f946 : G.Pos a (G.R u) (G.R d) := G.gpq (G.d f19) (G.d f931) ldu.u1 (G.d f359) (G.d f89)
  have f949 : G.Pos (G.R (G.R a)) (G.R (G.R u)) a := G.rotP rfl rfl (G.cube a).symm f91
  have f950 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R a) := G.gpp f949 (G.d f91) (G.c f609) (G.c f149) f872
  have f951 : G.Pos (G.R v) (G.R w) (G.R (G.R b)) := G.gpn (G.c f869) f412 (G.c f891) (G.c f427) (G.d f92)
  have f952 : G.Pos (G.R v) (G.R (G.R b)) d := G.gpp (G.c f891) (G.d f121) (G.c f869) (G.c bduv.v0) (G.d f92)
  have f953 : G.Pos (G.R v) (G.R (G.R b)) e := G.gpp (G.c f891) (G.c f161) (G.c f869) (G.c beuv.v0) (G.d f92)
  have f958 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R u)) := G.rotP rfl rfl rfl f94
  have f959 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl f95
  have f960 : G.Pos a v (G.R (G.R a)) := G.gpp f96 (G.d f867) f921 (G.c f874) f934
  have f961 : G.Pos a (G.R w) (G.R (G.R u)) := G.gpq f96 (G.d f949) luv.u2 (G.c f874) f960
  have f962 : G.Pos a u (G.R (G.R u)) := G.gpq luv.u0 f961 luv.u2 (G.d f90) f96
  have f963 : G.Pos a (G.R u) (G.R (G.R u)) := G.gpq luv.u1 f961 luv.u2 (G.d f360) f96
  have f965 : G.Pos a d (G.R (G.R u)) := G.gpq ldv.u0 f961 luv.u2 (G.d f152) f96
  have f968 : G.Pos (G.R w) (G.R (G.R u)) u := G.gpp (G.c f961) (G.c f99) f762 (G.c f90) (G.d f96)
  have f969 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f97) (G.d f867) (G.c f884) (G.c f872) f920
  have f970 : G.Pos a w (G.R (G.R a)) := G.gpq cw.c1 (G.c f872) f969 luw.u1 (G.d f97)
  have f971 : G.Pos a b (G.R d) := G.gpp (G.d f97) (G.c f875) f969 f946 (G.c f872)
  have f976 : G.Pos v (G.R (G.R b)) u := G.gpm f24 (G.d cv.c3) f899 (G.d ruv.u0) (G.d f98)
  have f977 : G.Pos v w (G.R (G.R b)) := G.gpq rvw.u0 f899 (G.d cv.c3) qvw.t1 (G.d f98)
  have f978 : G.Pos v b (G.R d) := G.gpp (G.d f98) (G.d f463) (G.d cv.c3) (G.d f471) f899
  have f979 : G.Pos v b (G.R e) := G.gpp (G.d f98) (G.d f645) (G.d cv.c3) (G.d f623) f899
  have f981 : G.Pos v (G.R d) u := G.gpm f24 f978 (G.d f471) (G.d ruv.u0) (G.d f98)
  have f982 : G.Pos v (G.R e) u := G.gpm f24 f979 (G.d f623) (G.d ruv.u0) (G.d f98)
  have f984 : G.Pos v w (G.R d) := G.gpq rvw.u0 (G.d f471) f978 qvw.t1 (G.d f98)
  have f991 : G.Pos (G.R (G.R a)) (G.R (G.R v)) a := G.rotP rfl rfl (G.cube a).symm f100
  have f992 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R a) := G.gpp f991 (G.d f100) (G.c f481) (G.c f149) f873
  have f993 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R v)) := G.rotP rfl rfl rfl f102
  have f994 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl f103
  have f995 : G.Pos b (G.R d) u := G.gpq (G.d f379) (G.c ruv.u0) f104 (G.c f978) ruv.v0
  have f998 : G.Pos u w (G.R (G.R b)) := G.gpq ruw.u0 f890 (G.d cu.c3) quw.t1 (G.d f104)
  have f999 : G.Pos u (G.R u) (G.R (G.R v)) := G.gpq (G.d f104) (G.d f422) ruv.u2 (G.d f380) (G.d f995)
  have f1002 : G.Pos u w (G.R d) := G.gpq ruw.u0 (G.d f380) (G.d f995) quw.t1 (G.d f104)
  have f1005 : G.Pos u (G.R u) (G.R (G.R w)) := G.gpq (G.d f104) (G.d f439) ruw.u2 (G.d f380) (G.d f995)
  have f1008 : G.Pos (G.R u) (G.R (G.R v)) v := G.gpp (G.c f999) (G.c ruv.v0) (G.c ruv.v2) (G.d quv.t1) (G.c f104)
  have f1011 : G.Pos (G.R (G.R a)) (G.R (G.R w)) a := G.rotP rfl rfl (G.cube a).symm f105
  have f1012 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R a) := G.gpp f1011 (G.d f105) (G.c f672) (G.c f149) f874
  have f1013 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R d) := G.gpp f1012 (G.d f399) (G.c f672) (G.d f148) (G.d f105)
  have f1014 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R w)) := G.rotP rfl rfl rfl f106
  have f1015 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f107
  have f1016 : G.Pos (G.R b) (G.R d) a := G.gpq f107 (G.d f885) (G.d f871) f126 f78
  have f1017 : G.Pos (G.R d) a (G.R e) := G.gpn (G.d f197) (G.c f1016) (G.c f203) (G.d f875) (G.d f107)
  have f1019 : G.Pos (G.R a) (G.R (G.R b)) d := G.gpq (G.d f860) (G.d cd.d3) f108 (G.c f941) f149
  have f1022 : G.Pos (G.R (G.R a)) (G.R (G.R b)) d := G.gpp f867 (G.c f108) f860 (G.d f943) (G.c f149)
  have f1023 : G.Pos (G.R (G.R a)) (G.R (G.R u)) d := G.gpp f949 (G.c f108) f950 (G.d f943) (G.c f149)
  have f1024 : G.Pos (G.R (G.R a)) (G.R (G.R v)) d := G.gpp f991 (G.c f108) f992 (G.d f943) (G.c f149)
  have f1025 : G.Pos (G.R (G.R a)) (G.R (G.R w)) d := G.gpp f1011 (G.c f108) f1012 (G.d f943) (G.c f149)
  have f1026 : G.Pos d (G.R a) (G.R (G.R u)) := G.gpp (G.d f108) (G.c f965) (G.c cd.d3) (G.d f1023) (G.c f943)
  have f1027 : G.Pos d (G.R (G.R b)) e := G.gpm f118 (G.d f1019) (G.d f1022) (G.d lde.v0) (G.d f108)
  have f1029 : G.Pos d (G.R (G.R u)) u := G.gpm f115 f1026 (G.d f1023) (G.d ldu.v0) (G.d f108)
  have f1032 : G.Pos (G.R (G.R v)) u (G.R a) := G.gpp (G.d ruv.u2) (G.d f656) (G.d f999) (G.d f111) (G.d ruv.v2)
  have f1033 : G.Pos (G.R (G.R v)) b (G.R d) := G.gpq (G.d ruv.u2) (G.c f525) (G.c f422) (G.d f111) f1032
  have f1036 : G.Pos (G.R a) (G.R d) (G.R (G.R w)) := G.gpp f148 (G.c f113) f274 (G.d f1012) f82
  have f1037 : G.Pos (G.R (G.R w)) u (G.R a) := G.gpp (G.d ruw.u2) (G.c f768) (G.d f1005) (G.d f113) (G.d ruw.v2)
  have f1038 : G.Pos (G.R (G.R w)) b (G.R d) := G.gpq (G.d ruw.u2) (G.d f1036) (G.c f439) (G.d f113) f1037
  have f1042 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f867 (G.d f114) f1022 (G.d f969) (G.d f943)
  have f1043 : G.Pos (G.R (G.R a)) (G.R (G.R u)) b := G.gpp f949 (G.d f114) f1023 (G.d f969) (G.d f943)
  have f1044 : G.Pos (G.R (G.R a)) (G.R (G.R v)) b := G.gpp f991 (G.d f114) f1024 (G.d f969) (G.d f943)
  have f1045 : G.Pos (G.R (G.R a)) (G.R (G.R w)) b := G.gpp f1011 (G.d f114) f1025 (G.d f969) (G.d f943)
  have f1046 : G.Pos (G.R (G.R a)) (G.R (G.R b)) e := G.gpp f1042 (G.c f118) f1022 (G.d f130) (G.d f114)
  have f1050 : G.Pos (G.R (G.R a)) (G.R (G.R v)) e := G.gpp f1044 (G.c f118) f1024 (G.d f130) (G.d f114)
  have f1054 : G.Pos b (G.R (G.R a)) u := G.gpq f114 cu.c3 rdu.u0 (G.d f1042) f928
  have f1055 : G.Pos b (G.R (G.R a)) v := G.gpq f114 cv.c3 rdv.u0 (G.d f1042) f928
  have f1056 : G.Pos b (G.R (G.R a)) w := G.gpq f114 cw.c3 rdw.u0 (G.d f1042) f928
  have f1057 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpq (G.d f34) (G.d f1042) f928 (G.d f394) f114
  have f1058 : G.Pos b (G.R e) (G.R (G.R b)) := G.gpq rde.u1 (G.d f1042) f928 (G.d f611) f114
  have f1060 : G.Pos b (G.R d) (G.R (G.R u)) := G.gpq (G.d f34) (G.d f1043) rdu.u2 (G.d f394) f114
  have f1063 : G.Pos b (G.R d) w := G.gpq (G.d f34) f1056 rdw.u0 (G.d f394) f114
  have f1067 : G.Pos (G.R (G.R a)) (G.R (G.R u)) u := G.gpp f949 (G.c f115) f1023 (G.d f942) (G.d f943)
  have f1068 : G.Pos (G.R (G.R a)) (G.R (G.R v)) u := G.gpp f991 (G.c f115) f1024 (G.d f942) (G.d f943)
  have f1069 : G.Pos (G.R (G.R a)) (G.R (G.R w)) u := G.gpp f1011 (G.c f115) f1025 (G.d f942) (G.d f943)
  have f1070 : G.Pos u d (G.R (G.R v)) := G.gpq ldu.v0 (G.d f1068) (G.c f1032) (G.d f115) (G.d f158)
  have f1071 : G.Pos u d (G.R (G.R w)) := G.gpq ldu.v0 (G.d f1069) (G.c f1037) (G.d f115) (G.d f158)
  have f1072 : G.Pos u v (G.R (G.R a)) := G.gpq ruv.u0 (G.d f115) (G.d f1054) (G.d bduv.u0) (G.d rdu.u0)
  have f1073 : G.Pos u w (G.R (G.R a)) := G.gpq ruw.u0 (G.d f115) (G.d f1054) (G.d bduw.u0) (G.d rdu.u0)
  have f1074 : G.Pos u (G.R b) (G.R (G.R u)) := G.gpq (G.d rdu.v0) (G.d f1067) (G.d f1029) (G.d f587) (G.d f115)
  have f1076 : G.Pos u (G.R b) (G.R (G.R w)) := G.gpq (G.d rdu.v0) (G.d f1069) f1071 (G.d f587) (G.d f115)
  have f1077 : G.Pos u (G.R v) (G.R (G.R u)) := G.gpq (G.d bduv.v0) (G.d f1067) (G.d f1029) (G.d f480) (G.d f115)
  have f1078 : G.Pos u (G.R d) (G.R (G.R u)) := G.gpq (G.d f39) (G.d f1067) (G.d f1029) (G.d f395) (G.d f115)
  have f1079 : G.Pos u e (G.R (G.R u)) := G.gpq bdeu.u0 (G.d f1067) (G.d f1029) (G.d f168) (G.d f115)
  have f1087 : G.Pos d (G.R (G.R v)) v := G.gpq (G.d f1024) (G.c bduv.u0) f116 (G.c f1070) f115
  have f1089 : G.Pos d (G.R (G.R w)) w := G.gpq (G.d f1025) (G.c bduw.u0) f117 (G.c f1071) f115
  have f1091 : G.Pos (G.R (G.R a)) (G.R (G.R u)) v := G.gpp f949 (G.c f116) f1023 (G.d f960) (G.d f943)
  have f1092 : G.Pos (G.R (G.R a)) (G.R (G.R v)) v := G.gpp f991 (G.c f116) f1024 (G.d f960) (G.d f943)
  have f1094 : G.Pos v w (G.R (G.R a)) := G.gpq rvw.u0 (G.d f116) (G.d f1055) (G.d bdvw.u0) (G.d rdv.u0)
  have f1101 : G.Pos v (G.R d) (G.R (G.R v)) := G.gpq (G.d f35) (G.d f1092) (G.d f1087) (G.d f396) (G.d f116)
  have f1110 : G.Pos (G.R (G.R a)) (G.R (G.R w)) w := G.gpp f1011 (G.c f117) f1025 (G.d f970) (G.d f943)
  have f1111 : G.Pos w (G.R b) (G.R (G.R w)) := G.gpq (G.d rdw.v0) (G.d f1110) (G.d f1089) (G.d f659) (G.d f117)
  have f1118 : G.Pos w (G.R d) (G.R (G.R w)) := G.gpq (G.d f36) (G.d f1110) (G.d f1089) (G.d f398) (G.d f117)
  have f1123 : G.Pos e (G.R (G.R b)) f := G.gpm f171 (G.d f1027) (G.d f1046) (G.d bdef.u0) (G.d f118)
  have f1125 : G.Pos (G.R a) (G.R (G.R u)) u := G.gpq f500 (G.c ldu.v0) (G.c f20) (G.c f1026) (G.c f120)
  have f1128 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f126
  have f1129 : G.Pos (G.R b) (G.R (G.R u)) a := G.gpq f358 (G.d f885) f1016 (G.c f958) f126
  have f1130 : G.Pos (G.R b) (G.R (G.R v)) a := G.gpq f450 (G.d f885) f1016 (G.c f993) f126
  have f1131 : G.Pos (G.R b) (G.R (G.R w)) a := G.gpq f508 (G.d f885) f1016 (G.c f1014) f126
  have f1132 : G.Pos (G.R b) (G.R e) a := G.gpq f203 (G.d f885) f1016 f173 f126
  have f1134 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f885 (G.d f314) (G.c f867) (G.d f126) (G.d f78)
  have f1135 : G.Pos (G.R (G.R b)) a (G.R (G.R u)) := G.gpp f885 (G.c f371) f1134 f958 (G.d f126)
  have f1136 : G.Pos (G.R (G.R b)) a (G.R (G.R v)) := G.gpp f885 (G.c f458) f1134 f993 (G.d f126)
  have f1137 : G.Pos (G.R (G.R b)) a (G.R (G.R w)) := G.gpp f885 (G.c f510) f1134 f1014 (G.d f126)
  have f1138 : G.Pos (G.R (G.R b)) a (G.R e) := G.gpp f885 (G.c f204) f1134 (G.d f173) (G.d f126)
  have f1139 : G.Pos (G.R (G.R b)) a (G.R f) := G.gpp f885 (G.c f287) f1134 (G.d f189) (G.d f126)
  have f1140 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R u)) := G.gpp (G.c f810) (G.c f371) (G.c f312) f958 (G.d f126)
  have f1141 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R v)) := G.gpp (G.c f810) (G.c f458) (G.c f312) f993 (G.d f126)
  have f1142 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R w)) := G.gpp (G.c f810) (G.c f510) (G.c f312) f1014 (G.d f126)
  have f1143 : G.Pos (G.R (G.R b)) b (G.R (G.R u)) := G.gpp (G.c f811) (G.c f371) (G.d f1057) f958 (G.d f126)
  have f1144 : G.Pos (G.R (G.R b)) b (G.R (G.R v)) := G.gpp (G.c f811) (G.c f458) (G.d f1057) f993 (G.d f126)
  have f1145 : G.Pos (G.R (G.R b)) b (G.R (G.R w)) := G.gpp (G.c f811) (G.c f510) (G.d f1057) f1014 (G.d f126)
  have f1146 : G.Pos (G.R (G.R b)) u (G.R (G.R u)) := G.gpp (G.c f886) (G.c f371) (G.c f373) f958 (G.d f126)
  have f1147 : G.Pos (G.R (G.R b)) u (G.R (G.R v)) := G.gpp (G.c f886) (G.c f458) (G.c f373) f993 (G.d f126)
  have f1148 : G.Pos (G.R (G.R b)) u (G.R (G.R w)) := G.gpp (G.c f886) (G.c f510) (G.c f373) f1014 (G.d f126)
  have f1149 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R u)) := G.gpp (G.c f812) (G.c f371) (G.c f357) f958 (G.d f126)
  have f1151 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R w)) := G.gpp (G.c f812) (G.c f510) (G.c f357) f1014 (G.d f126)
  have f1152 : G.Pos (G.R (G.R b)) v (G.R (G.R u)) := G.gpp (G.c f887) (G.c f371) (G.c f463) f958 (G.d f126)
  have f1153 : G.Pos (G.R (G.R b)) (G.R v) (G.R (G.R u)) := G.gpp (G.c f813) (G.c f371) (G.c f449) f958 (G.d f126)
  have f1154 : G.Pos (G.R (G.R b)) w (G.R (G.R u)) := G.gpp (G.c f888) (G.c f371) (G.c f512) f958 (G.d f126)
  have f1156 : G.Pos (G.R (G.R b)) d (G.R (G.R u)) := G.gpp (G.c f815) (G.c f371) (G.c f239) f958 (G.d f126)
  have f1157 : G.Pos (G.R (G.R b)) e (G.R (G.R u)) := G.gpp (G.c f817) (G.c f371) (G.c f220) f958 (G.d f126)
  have f1160 : G.Pos (G.R (G.R b)) v (G.R (G.R v)) := G.gpp (G.c f887) (G.c f458) (G.c f463) f993 (G.d f126)
  have f1161 : G.Pos (G.R (G.R b)) v (G.R (G.R w)) := G.gpp (G.c f887) (G.c f510) (G.c f463) f1014 (G.d f126)
  have f1162 : G.Pos (G.R (G.R b)) (G.R v) (G.R (G.R v)) := G.gpp (G.c f813) (G.c f458) (G.c f449) f993 (G.d f126)
  have f1167 : G.Pos (G.R (G.R b)) e (G.R (G.R v)) := G.gpp (G.c f817) (G.c f458) (G.c f220) f993 (G.d f126)
  have f1170 : G.Pos (G.R (G.R b)) w (G.R (G.R w)) := G.gpp (G.c f888) (G.c f510) (G.c f512) f1014 (G.d f126)
  have f1173 : G.Pos (G.R (G.R b)) e (G.R (G.R w)) := G.gpp (G.c f817) (G.c f510) (G.c f220) f1014 (G.d f126)
  have f1176 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R d)) := G.gpp f371 f835 (G.c f126) f387 (G.c f358)
  have f1178 : G.Pos a (G.R u) (G.R (G.R v)) := G.gpq (G.d f97) (G.d f1130) (G.d f86) (G.c f135) (G.d f14)
  have f1179 : G.Pos a (G.R u) (G.R (G.R w)) := G.gpq (G.d f97) (G.d f1131) (G.d f88) (G.c f135) (G.d f14)
  have f1184 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f148
  have f1185 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f1184 (G.d f148) (G.c f834) (G.c f149) f875
  have f1186 : G.Pos a (G.R a) (G.R (G.R v)) := G.gpq hab.t1 (G.d f991) (G.d f86) (G.d f149) f969
  have f1187 : G.Pos a (G.R a) (G.R (G.R w)) := G.gpq hab.t1 (G.d f1011) (G.d f88) (G.d f149) f969
  have f1188 : G.Pos a (G.R a) (G.R (G.R u)) := G.gpp (G.d f149) (G.c f1135) f941 (G.d f949) (G.d f867)
  have f1189 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpp (G.d f149) (G.c f1015) f941 (G.d f1184) (G.d f867)
  have f1190 : G.Pos a (G.R u) (G.R (G.R d)) := G.gpq (G.d f176) (G.d f1184) f1189 (G.c f872) (G.d f149)
  have f1191 : G.Pos a (G.R d) (G.R (G.R u)) := G.gpq (G.d f179) (G.d f949) f1188 (G.c f875) (G.d f149)
  have f1192 : G.Pos a (G.R e) (G.R (G.R u)) := G.gpq (G.d f180) (G.d f949) f1188 (G.c f876) (G.d f149)
  have f1195 : G.Pos a (G.R v) (G.R (G.R d)) := G.gpq (G.d f177) (G.d f1184) f1189 (G.c f873) (G.d f149)
  have f1196 : G.Pos a (G.R d) (G.R (G.R v)) := G.gpq (G.d f179) (G.d f991) f1186 (G.c f875) (G.d f149)
  have f1200 : G.Pos a (G.R w) (G.R (G.R d)) := G.gpq (G.d f178) (G.d f1184) f1189 (G.c f874) (G.d f149)
  have f1201 : G.Pos a (G.R d) (G.R (G.R w)) := G.gpq (G.d f179) (G.d f1011) f1187 (G.c f875) (G.d f149)
  have f1205 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f179) (G.d f1184) f1189 (G.c f875) (G.d f149)
  have f1206 : G.Pos a (G.R e) (G.R (G.R d)) := G.gpq (G.d f180) (G.d f1184) f1189 (G.c f876) (G.d f149)
  have f1218 : G.Pos (G.R (G.R a)) (G.R (G.R d)) b := G.gpp f1184 (G.c f82) f1185 (G.d f969) (G.c f149)
  have f1219 : G.Pos (G.R (G.R a)) (G.R (G.R d)) u := G.gpp f1184 (G.c f158) f1185 (G.d f942) (G.c f149)
  have f1221 : G.Pos (G.R (G.R a)) (G.R (G.R d)) v := G.gpp f1184 (G.c f160) f1185 (G.d f960) (G.c f149)
  have f1226 : G.Pos (G.R (G.R a)) (G.R (G.R d)) e := G.gpp f1184 (G.c f157) f1185 (G.d f944) (G.c f149)
  have f1227 : G.Pos (G.R (G.R a)) (G.R (G.R d)) f := G.gpp f1184 (G.c f164) f1185 (G.d f945) (G.c f149)
  have f1231 : G.Pos a d (G.R (G.R d)) := G.gpp (G.d f150) (G.c f1015) f923 f1190 f920
  have f1232 : G.Pos (G.R u) (G.R (G.R d)) d := G.gpp (G.c f1190) (G.d f120) (G.c f283) (G.c f150) (G.c f176)
  have f1233 : G.Pos (G.R u) (G.R (G.R d)) b := G.gpp (G.c f1190) (G.d rdu.u1) f1232 (G.c f97) (G.c f150)
  have f1234 : G.Pos (G.R u) (G.R b) (G.R (G.R d)) := G.gpn f1232 (G.d f135) (G.c f1190) (G.d rdu.v1) (G.c f150)
  have f1235 : G.Pos (G.R u) (G.R (G.R d)) u := G.gpp (G.c f1190) (G.d qdu.t1) f1232 (G.c f19) (G.c f150)
  have f1242 : G.Pos d (G.R (G.R d)) b := G.gpq (G.d f1232) (G.d f57) (G.c rdu.u1) (G.c f1231) f150
  have f1244 : G.Pos d (G.R (G.R d)) u := G.gpq (G.d f1232) (G.d ldu.u0) (G.c qdu.t1) (G.c f1231) f150
  have f1245 : G.Pos d (G.R (G.R d)) v := G.gpq (G.d f1232) (G.d ldv.u0) (G.c bduv.u1) (G.c f1231) f150
  have f1246 : G.Pos d (G.R v) (G.R (G.R d)) := G.gpp bduv.v1 (G.c f1231) f151 (G.d f1232) f150
  have f1249 : G.Pos d (G.R (G.R d)) w := G.gpq (G.d f1232) (G.d ldw.u0) (G.c bduw.u1) (G.c f1231) f150
  have f1250 : G.Pos d (G.R w) (G.R (G.R d)) := G.gpp bduw.v1 (G.c f1231) f152 (G.d f1232) f150
  have f1255 : G.Pos (G.R v) (G.R (G.R d)) b := G.gpp (G.c f1195) (G.d rdv.u1) (G.c f1246) (G.c f85) (G.c f151)
  have f1256 : G.Pos (G.R v) (G.R b) (G.R (G.R d)) := G.gpn (G.c f1246) (G.d f136) (G.c f1195) (G.d rdv.v1) (G.c f151)
  have f1257 : G.Pos (G.R v) (G.R (G.R d)) u := G.gpp (G.c f1195) (G.c bduv.v0) (G.c f1246) (G.c f89) (G.c f151)
  have f1265 : G.Pos (G.R w) (G.R (G.R d)) u := G.gpp (G.c f1200) (G.c bduw.v0) (G.c f1250) (G.c f90) (G.c f152)
  have f1270 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq f72 f1205 f1231 (G.d f1016) (G.d f153)
  have f1271 : G.Pos d (G.R e) (G.R (G.R d)) := G.gpp qde.t2 (G.c f1231) f154 (G.d f833) f153
  have f1273 : G.Pos (G.R d) (G.R (G.R d)) b := G.gpp (G.c f1205) (G.c f34) f833 (G.d f971) (G.c f153)
  have f1274 : G.Pos (G.R d) (G.R (G.R d)) u := G.gpp (G.c f1205) (G.c f39) f833 (G.d ldu.u1) (G.c f153)
  have f1278 : G.Pos (G.R d) (G.R (G.R e)) a := G.gpp f234 (G.c f153) f240 (G.c f1205) f833
  have f1280 : G.Pos (G.R d) (G.R (G.R f)) a := G.gpp f311 (G.c f153) f317 (G.c f1205) f833
  have f1282 : G.Pos (G.R d) (G.R (G.R e)) f := G.gpp f1278 (G.c f38) f240 (G.d ldf.u1) (G.c f153)
  have f1286 : G.Pos (G.R e) (G.R (G.R d)) u := G.gpp (G.c f1206) (G.d bdeu.u1) (G.c f1271) (G.d leu.u1) (G.c f154)
  have f1297 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f156
  have f1298 : G.Pos e (G.R (G.R d)) b := G.gpm (G.c f130) lde.v2 (G.d f1226) (G.d ce.d1) (G.d f157)
  have f1312 : G.Pos f (G.R (G.R d)) b := G.gpm (G.c f131) ldf.v2 (G.d f1227) (G.d cf.d1) (G.d f164)
  have f1314 : G.Pos f (G.R u) (G.R (G.R e)) := G.gpq (G.d f165) (G.d f1282) lef.v2 f308 ldf.v1
  have f1316 : G.Pos f (G.R v) (G.R (G.R e)) := G.gpq (G.d f166) f1314 lef.v2 bfuv.v1 (G.d f165)
  have f1319 : G.Pos f (G.R w) (G.R (G.R e)) := G.gpq (G.d f167) f1316 lef.v2 bfvw.v1 (G.d f166)
  have f1322 : G.Pos f (G.R b) (G.R (G.R e)) := G.gpq (G.d f64) f1319 lef.v2 rfw.v1 (G.d f167)
  have f1324 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f173
  have f1325 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R e)) := G.gpp f594 f844 (G.c f173) f608 (G.c f588)
  have f1326 : G.Pos (G.R b) (G.R (G.R e)) e := G.gpq (G.d f844) (G.c ref.v0) (G.c f174) (G.c f1322) f532
  have f1327 : G.Pos e (G.R u) (G.R (G.R e)) := G.gpq reu.v1 (G.d f842) (G.d f1326) qeu.t2 f174
  have f1330 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f175
  have f1331 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R a) := G.gpp f1330 (G.d f175) (G.c f843) (G.c f149) f876
  have f1332 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpp (G.d f179) (G.c f1297) f941 (G.d f1278) (G.c f1134)
  have f1333 : G.Pos a (G.R a) (G.R (G.R f)) := G.gpq cu.c2 (G.d f1280) lfu.u2 (G.d f179) ldu.u1
  have f1334 : G.Pos a (G.R u) (G.R (G.R e)) := G.gpq (G.d f176) (G.d f1278) f1332 f946 (G.d f179)
  have f1335 : G.Pos a (G.R u) (G.R (G.R f)) := G.gpq (G.d f176) (G.d f1280) f1333 f946 (G.d f179)
  have f1340 : G.Pos a (G.R e) (G.R (G.R e)) := G.gpq (G.d f180) (G.d f1278) f1332 (G.c f1017) (G.d f179)
  have f1341 : G.Pos a (G.R e) (G.R (G.R f)) := G.gpq (G.d f180) (G.d f1280) f1333 (G.c f1017) (G.d f179)
  have f1347 : G.Pos (G.R a) (G.R (G.R f)) e := G.gpq (G.d f393) (G.d ce.d3) (G.c lde.v1) (G.c f1333) f179
  have f1349 : G.Pos (G.R d) (G.R (G.R e)) b := G.gpp f1278 (G.c f274) f313 (G.d f971) (G.c f179)
  have f1350 : G.Pos (G.R d) (G.R (G.R f)) b := G.gpp f1280 (G.c f274) f393 (G.d f971) (G.c f179)
  have f1357 : G.Pos a (G.R b) (G.R (G.R e)) := G.gpq (G.d f61) f1340 f1332 (G.d f1132) (G.d f180)
  have f1358 : G.Pos a (G.R b) (G.R (G.R f)) := G.gpq (G.d f61) f1341 f1333 (G.d f1132) (G.d f180)
  have f1361 : G.Pos (G.R e) (G.R (G.R e)) u := G.gpp (G.c f1340) (G.d leu.v1) (G.c f354) (G.d leu.u1) (G.c f180)
  have f1369 : G.Pos a e (G.R (G.R v)) := G.gpq f58 f1178 (G.d f86) (G.d f181) (G.d f97)
  have f1371 : G.Pos a e (G.R (G.R e)) := G.gpp (G.d f181) (G.c f1297) f924 f1334 f920
  have f1389 : G.Pos (G.R u) (G.R (G.R f)) f := G.gpp (G.c f1335) (G.c befu.v0) (G.c befu.v2) (G.d f192) (G.c f181)
  have f1390 : G.Pos e (G.R (G.R e)) b := G.gpq f1327 (G.d f58) (G.c reu.u1) (G.c f1371) f181
  have f1430 : G.Pos (G.R (G.R b)) a (G.R (G.R f)) := G.rotP rfl (G.cube a).symm rfl f185
  have f1431 : G.Pos (G.R (G.R b)) (G.R (G.R f)) b := G.rotP rfl rfl (G.cube b).symm f189
  have f1432 : G.Pos (G.R f) (G.R (G.R b)) (G.R (G.R f)) := G.gpp f679 f850 (G.c f189) f692 (G.c f678)
  have f1434 : G.Pos (G.R (G.R a)) (G.R (G.R f)) a := G.rotP rfl rfl (G.cube a).symm f191
  have f1435 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R a) := G.gpp f1434 (G.d f191) (G.c f564) (G.c f149) f877
  have f1438 : G.Pos a f (G.R (G.R f)) := G.gpp f192 (G.c f1430) f925 f1335 f920
  have f1439 : G.Pos f (G.R (G.R f)) b := G.gpq (G.d f1389) (G.d f59) (G.c rfu.u1) (G.c f1438) (G.c f192)
  have f1444 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl f196
  have f1445 : G.Pos (G.R (G.R e)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f197
  have f1448 : G.Pos (G.R (G.R a)) (G.R (G.R e)) u := G.gpp f1444 (G.d f584) (G.c f843) f1219 (G.c f199)
  have f1449 : G.Pos (G.R (G.R a)) (G.R (G.R e)) v := G.gpp f1444 (G.d f446) (G.c f843) f1221 (G.c f199)
  have f1455 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f203
  have f1456 : G.Pos (G.R (G.R d)) b (G.R (G.R e)) := G.rotP rfl (G.cube b).symm rfl f204
  have f1457 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R e) := G.gpp f1128 (G.c f204) (G.c f1176) (G.d f1058) (G.d f1057)
  have f1463 : G.Pos b (G.R b) (G.R (G.R d)) := G.gpq ce.d2 (G.d f1273) (G.d f1298) (G.d f856) (G.d f206)
  have f1464 : G.Pos b (G.R b) (G.R (G.R e)) := G.gpq ce.d2 (G.d f1349) (G.d f1390) (G.d f856) (G.d f206)
  have f1473 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R b)) := G.gpq (G.d f1464) (G.d f216) (G.c f1324) (G.d f211) (G.c f1349)
  have f1474 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R b) := G.gpp (G.d f1456) (G.d f211) (G.c f234) (G.d f1464) (G.c f1349)
  have f1475 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R e) := G.gpp f1474 (G.d f225) (G.c f234) (G.c f844) (G.d f211)
  have f1476 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R a)) := G.gpq f1297 (G.d f314) (G.c f867) (G.c f216) f1134
  have f1477 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R a) := G.gpp f1324 (G.c f312) (G.c f216) (G.c f904) (G.d f1057)
  have f1478 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R u) := G.gpp f1477 (G.c f357) (G.c f216) (G.d f868) (G.c f312)
  have f1479 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R u)) := G.gpp f1477 (G.c f371) (G.c f216) f1140 (G.c f312)
  have f1480 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R v) := G.gpp f1477 (G.c f449) (G.c f216) (G.d f869) (G.c f312)
  have f1481 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R v)) := G.gpp f1477 (G.c f458) (G.c f216) f1141 (G.c f312)
  have f1483 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R w)) := G.gpp f1477 (G.c f510) (G.c f216) f1142 (G.c f312)
  have f1484 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R a) := G.gpp f1455 (G.c f312) (G.c f1176) f1477 (G.c f216)
  have f1486 : G.Pos (G.R (G.R b)) (G.R (G.R e)) d := G.gpp f1324 (G.c f239) (G.c f216) (G.d f928) (G.d f1057)
  have f1488 : G.Pos (G.R (G.R b)) (G.R (G.R e)) f := G.gpp f1324 (G.c f298) (G.c f216) (G.d f930) (G.d f1057)
  have f1490 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R b) := G.gpp f1455 (G.d f126) (G.c f1176) (G.d f1473) (G.c f216)
  have f1491 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R u) := G.gpp f1455 (G.c f357) (G.c f1176) f1478 (G.c f216)
  have f1492 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R u)) := G.gpp f1455 (G.c f371) (G.c f1176) f1479 (G.c f216)
  have f1493 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R v) := G.gpp f1455 (G.c f449) (G.c f1176) f1480 (G.c f216)
  have f1494 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R v)) := G.gpp f1455 (G.c f458) (G.c f1176) f1481 (G.c f216)
  have f1496 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R w)) := G.gpp f1455 (G.c f510) (G.c f1176) f1483 (G.c f216)
  have f1501 : G.Pos (G.R (G.R e)) a b := G.gpn (G.c f1324) (G.c f1278) (G.c f1349) (G.d f1297) (G.d f216)
  have f1503 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R u)) := G.gpp (G.c f313) (G.c f1479) (G.c f1477) (G.d f252) (G.d f216)
  have f1505 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R w)) := G.gpp (G.c f313) (G.c f1483) (G.c f1477) (G.d f266) (G.d f216)
  have f1506 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R a) := G.gpn (G.c f1477) (G.c f234) (G.c f313) (G.d f1455) (G.d f216)
  have f1507 : G.Pos (G.R (G.R e)) b (G.R (G.R u)) := G.gpp (G.c f1349) (G.c f1479) (G.c f1324) (G.d f252) (G.d f216)
  have f1508 : G.Pos (G.R (G.R e)) b (G.R (G.R v)) := G.gpp (G.c f1349) (G.c f1481) (G.c f1324) (G.d f259) (G.d f216)
  have f1509 : G.Pos (G.R (G.R e)) b (G.R (G.R w)) := G.gpp (G.c f1349) (G.c f1483) (G.c f1324) (G.d f266) (G.d f216)
  have f1510 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R u)) := G.gpp (G.d f211) (G.c f1479) f1473 (G.d f252) (G.d f216)
  have f1511 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R v)) := G.gpp (G.d f211) (G.c f1481) f1473 (G.d f259) (G.d f216)
  have f1512 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R w)) := G.gpp (G.d f211) (G.c f1483) f1473 (G.d f266) (G.d f216)
  have f1515 : G.Pos (G.R (G.R e)) (G.R u) (G.R (G.R w)) := G.gpp (G.d f251) (G.c f1483) (G.c f1478) (G.d f266) (G.d f216)
  have f1516 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R u) := G.gpn (G.c f1478) (G.c f234) (G.d f251) (G.d f1455) (G.d f216)
  have f1519 : G.Pos (G.R (G.R e)) d (G.R (G.R u)) := G.gpp (G.c f240) (G.c f1479) (G.c f1486) (G.d f252) (G.d f216)
  have f1526 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R v) := G.gpn (G.c f1480) (G.c f234) (G.d f258) (G.d f1455) (G.d f216)
  have f1546 : G.Pos (G.R (G.R b)) (G.R (G.R f)) e := G.gpp f1431 (G.c f220) (G.c f294) (G.d f929) (G.d f1057)
  have f1548 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R u) := G.gpp f1546 (G.c f357) (G.c f294) (G.c f916) (G.c f220)
  have f1549 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R u)) := G.gpp f1546 (G.c f371) (G.c f294) f1157 (G.c f220)
  have f1550 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R v) := G.gpp f1546 (G.c f449) (G.c f294) (G.c f953) (G.c f220)
  have f1551 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R v)) := G.gpp f1546 (G.c f458) (G.c f294) f1167 (G.c f220)
  have f1553 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R w)) := G.gpp f1546 (G.c f510) (G.c f294) f1173 (G.c f220)
  have f1554 : G.Pos (G.R (G.R b)) (G.R (G.R f)) d := G.gpp f1546 (G.c f239) (G.c f294) (G.c f1027) (G.c f220)
  have f1556 : G.Pos e (G.R (G.R u)) (G.R (G.R f)) := G.gpq (G.d f255) (G.d f1546) (G.d f248) (G.c f1157) (G.d f220)
  have f1558 : G.Pos e (G.R (G.R v)) (G.R (G.R f)) := G.gpq (G.d f262) (G.d f1546) (G.d f248) (G.c f1167) (G.d f220)
  have f1560 : G.Pos e (G.R (G.R w)) (G.R (G.R f)) := G.gpq (G.d f269) (G.d f1546) (G.d f248) (G.c f1173) (G.d f220)
  have f1561 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.d f1476) (G.c f878) (G.c f78) f1444 (G.c f221)
  have f1565 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R d)) := G.gpq f514 (G.d f1474) f878 (G.c f1512) f221
  have f1583 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R d)) := G.gpq (G.d f243) (G.d f1475) (G.d f838) f558 f225
  have f1584 : G.Pos (G.R (G.R d)) a b := G.gpn f1456 (G.d f1205) (G.c f1273) (G.d f1445) (G.d f234)
  have f1585 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R a) := G.gpp f1554 (G.c f312) (G.c f294) (G.c f1019) (G.c f239)
  have f1587 : G.Pos d (G.R (G.R u)) (G.R (G.R f)) := G.gpq (G.d f405) (G.d f1554) (G.d f317) (G.c f1156) (G.d f239)
  have f1592 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f242
  have f1593 : G.Pos (G.R (G.R f)) (G.R (G.R d)) e := G.rotP rfl rfl (G.cube e).symm f244
  have f1600 : G.Pos (G.R (G.R e)) (G.R (G.R f)) a := G.gpn (G.c f1278) (G.d f1592) f1445 (G.d f245) (G.c f234)
  have f1601 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R f)) := G.gpm (G.d f245) (G.c f1444) (G.d f315) (G.d f1592) (G.c f234)
  have f1602 : G.Pos (G.R (G.R f)) (G.R a) (G.R (G.R u)) := G.gpq (G.c f1347) (G.d f325) (G.d f1556) (G.c f393) (G.c f248)
  have f1604 : G.Pos (G.R (G.R f)) (G.R a) (G.R (G.R w)) := G.gpq (G.c f1347) (G.d f342) (G.d f1560) (G.c f393) (G.c f248)
  have f1605 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R a) := G.gpp f1593 (G.c f393) (G.c f311) (G.c f1347) (G.c f248)
  have f1609 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R b) := G.gpp f1593 (G.d f293) (G.c f311) (G.d ref.v2) (G.c f248)
  have f1624 : G.Pos (G.R (G.R u)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f249
  have f1628 : G.Pos (G.R u) (G.R (G.R w)) (G.R (G.R d)) := G.gpq (G.d f425) (G.d f1516) (G.d f840) (G.c f1515) f251
  have f1629 : G.Pos (G.R (G.R u)) (G.R (G.R d)) (G.R a) := G.gpp f1624 (G.c f484) (G.c f387) (G.d f1503) (G.c f252)
  have f1630 : G.Pos (G.R (G.R u)) (G.R (G.R d)) b := G.gpp f1624 (G.d f1060) (G.c f387) (G.d f1507) (G.c f252)
  have f1631 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R e)) := G.gpn (G.c f252) (G.c f751) (G.d f1510) (G.d f415) (G.d f358)
  have f1632 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R e)) := G.gpn (G.c f252) (G.c f765) (G.d f1510) (G.d f436) (G.d f358)
  have f1634 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R d)) := G.gpn (G.c f387) f1631 f1624 (G.d f415) (G.c f252)
  have f1636 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R d)) := G.gpn (G.c f387) f1632 f1624 (G.d f436) (G.c f252)
  have f1638 : G.Pos (G.R (G.R e)) (G.R (G.R u)) a := G.gpn (G.c f1278) (G.d f1624) f1445 (G.d f252) (G.c f234)
  have f1639 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R u)) := G.gpm (G.d f252) (G.c f1444) (G.d f315) (G.d f1624) (G.c f234)
  have f1640 : G.Pos (G.R (G.R e)) (G.R (G.R v)) (G.R (G.R d)) := G.gpm (G.d f1624) (G.d f259) (G.d f1631) (G.c f234) (G.d f252)
  have f1641 : G.Pos (G.R (G.R e)) (G.R (G.R w)) (G.R (G.R d)) := G.gpm (G.d f1624) (G.d f266) (G.d f1632) (G.c f234) (G.d f252)
  have f1642 : G.Pos (G.R (G.R u)) (G.R (G.R v)) e := G.gpn (G.c f255) (G.c f751) (G.d reu.v2) (G.d f415) (G.d f358)
  have f1643 : G.Pos (G.R (G.R u)) (G.R (G.R w)) e := G.gpn (G.c f255) (G.c f765) (G.d reu.v2) (G.d f436) (G.d f358)
  have f1644 : G.Pos (G.R (G.R u)) (G.R (G.R v)) u := G.gpn (G.d f1078) f1642 (G.d f1079) (G.d f415) (G.c f255)
  have f1645 : G.Pos (G.R (G.R u)) (G.R (G.R w)) u := G.gpn (G.d f1078) f1643 (G.d f1079) (G.d f436) (G.c f255)
  have f1650 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R f)) := G.gpn (G.c f325) f1642 (G.c f1556) (G.d f415) (G.c f255)
  have f1653 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R f)) := G.gpn (G.c f325) f1643 (G.c f1556) (G.d f436) (G.c f255)
  have f1658 : G.Pos (G.R (G.R v)) (G.R (G.R d)) b := G.gpp (G.c f1640) f1033 (G.c f478) (G.d f1508) (G.c f259)
  have f1659 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R (G.R e)) := G.gpn (G.c f259) (G.c f778) (G.d f1511) (G.d f492) (G.d f450)
  have f1661 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R (G.R d)) := G.gpn (G.c f478) f1659 (G.c f1640) (G.d f492) (G.c f259)
  have f1663 : G.Pos (G.R (G.R e)) (G.R (G.R v)) a := G.gpm f1638 (G.d f259) (G.d f1631) (G.c f1278) (G.d f252)
  have f1664 : G.Pos (G.R (G.R e)) (G.R (G.R w)) a := G.gpm f1663 (G.d f266) (G.d f1659) (G.c f1278) (G.d f259)
  have f1665 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R v)) := G.gpq (G.d f315) (G.d f1631) (G.d f259) f1639 (G.d f252)
  have f1666 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R w)) := G.gpq (G.d f315) (G.d f1659) (G.d f266) f1665 (G.d f259)
  have f1667 : G.Pos (G.R (G.R v)) a (G.R (G.R u)) := G.gpp (G.d f1369) (G.c f415) (G.d f1196) (G.c f1642) (G.c f262)
  have f1668 : G.Pos (G.R (G.R v)) (G.R (G.R u)) (G.R (G.R a)) := G.gpq (G.c f1642) (G.d f526) (G.c f1050) (G.c f415) (G.c f262)
  have f1669 : G.Pos (G.R (G.R v)) b (G.R (G.R u)) := G.gpp (G.d rev.u2) (G.c f415) f1033 (G.c f1642) (G.c f262)
  have f1670 : G.Pos (G.R (G.R v)) (G.R (G.R w)) e := G.gpn (G.c f262) (G.c f778) (G.d rev.v2) (G.d f492) (G.d f450)
  have f1675 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R (G.R f)) := G.gpn (G.c f334) f1670 (G.c f1558) (G.d f492) (G.c f262)
  have f1678 : G.Pos (G.R (G.R w)) a (G.R (G.R u)) := G.gpp (G.c f1664) (G.c f436) (G.d f1201) (G.c f1632) (G.c f266)
  have f1679 : G.Pos (G.R (G.R w)) a (G.R (G.R v)) := G.gpp (G.c f1664) (G.c f492) (G.d f1201) (G.c f1659) (G.c f266)
  have f1680 : G.Pos (G.R (G.R w)) (G.R (G.R d)) (G.R a) := G.gpp (G.c f1641) (G.d f1036) (G.c f519) (G.d f1505) (G.c f266)
  have f1681 : G.Pos (G.R (G.R w)) (G.R (G.R u)) (G.R (G.R a)) := G.gpq (G.c f1632) (G.c f1013) (G.d f1666) (G.c f436) (G.c f266)
  have f1682 : G.Pos (G.R (G.R w)) (G.R (G.R v)) (G.R (G.R a)) := G.gpq (G.c f1659) (G.c f1013) (G.d f1666) (G.c f492) (G.c f266)
  have f1683 : G.Pos (G.R (G.R w)) (G.R (G.R d)) b := G.gpp (G.c f1641) f1038 (G.c f519) (G.d f1509) (G.c f266)
  have f1685 : G.Pos (G.R (G.R w)) b (G.R (G.R u)) := G.gpp (G.d rew.u2) (G.c f436) f1038 (G.c f1643) (G.c f269)
  have f1686 : G.Pos (G.R (G.R w)) b (G.R (G.R v)) := G.gpp (G.d rew.u2) (G.c f492) f1038 (G.c f1670) (G.c f269)
  have f1687 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl f270
  have f1688 : G.Pos (G.R (G.R f)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f271
  have f1691 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R (G.R d)) := G.gpp (G.c f1639) (G.c f273) (G.c f695) f1444 (G.c f320)
  have f1695 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R (G.R d)) := G.gpp (G.c f1666) (G.c f273) (G.c f746) f1444 (G.c f320)
  have f1697 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f286
  have f1698 : G.Pos (G.R (G.R d)) b (G.R (G.R f)) := G.rotP rfl (G.cube b).symm rfl f287
  have f1702 : G.Pos (G.R (G.R f)) a b := G.gpn (G.c f1431) (G.c f1280) (G.c f1350) (G.d f1430) (G.d f294)
  have f1704 : G.Pos (G.R (G.R f)) b (G.R (G.R u)) := G.gpp (G.c f1350) (G.c f1549) (G.c f1431) (G.d f325) (G.d f294)
  have f1705 : G.Pos (G.R (G.R f)) b (G.R (G.R v)) := G.gpp (G.c f1350) (G.c f1551) (G.c f1431) (G.d f334) (G.d f294)
  have f1706 : G.Pos (G.R (G.R f)) b (G.R (G.R w)) := G.gpp (G.c f1350) (G.c f1553) (G.c f1431) (G.d f342) (G.d f294)
  have f1720 : G.Pos (G.R (G.R u)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f322
  have f1723 : G.Pos (G.R (G.R f)) (G.R (G.R u)) a := G.gpn (G.c f1280) (G.d f1720) f1688 (G.d f325) (G.c f311)
  have f1726 : G.Pos (G.R (G.R f)) (G.R (G.R v)) (G.R (G.R d)) := G.gpm (G.d f1720) (G.d f334) (G.d f1650) (G.c f311) (G.d f325)
  have f1727 : G.Pos (G.R (G.R f)) (G.R (G.R w)) (G.R (G.R d)) := G.gpm (G.d f1720) (G.d f342) (G.d f1653) (G.c f311) (G.d f325)
  have f1729 : G.Pos (G.R (G.R f)) (G.R (G.R v)) a := G.gpm f1723 (G.d f334) (G.d f1650) (G.c f1280) (G.d f325)
  have f1730 : G.Pos (G.R (G.R f)) (G.R (G.R w)) a := G.gpm f1729 (G.d f342) (G.d f1675) (G.c f1280) (G.d f334)
  have f1732 : G.Pos (G.R (G.R u)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f347
  have f1733 : G.Pos b (G.R (G.R u)) a := G.gpq (G.d f499) (G.d f1501) (G.c hab.t1) (G.c f1507) (G.d f349)
  have f1735 : G.Pos (G.R (G.R b)) (G.R (G.R d)) u := G.rotP rfl rfl (G.cube u).symm f358
  have f1736 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R a) := G.gpn (G.c f484) (G.c f751) (G.c f374) (G.d f415) (G.d f358)
  have f1737 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R a) := G.gpn (G.c f484) (G.c f765) (G.c f374) (G.d f436) (G.d f358)
  have f1738 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R u) := G.gpn (G.d f385) (G.c f751) (G.d f595) (G.d f415) (G.d f358)
  have f1739 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R u) := G.gpn (G.d f385) (G.c f765) (G.d f595) (G.d f436) (G.d f358)
  have f1743 : G.Pos (G.R (G.R d)) b u := G.rotP rfl (G.cube b).symm (G.cube u).symm f371
  have f1745 : G.Pos (G.R (G.R b)) (G.R (G.R d)) v := G.gpp f1735 (G.c f463) (G.c f1176) (G.c f976) (G.c f373)
  have f1746 : G.Pos (G.R (G.R b)) (G.R (G.R d)) w := G.gpp f1735 (G.c f512) (G.c f1176) (G.d f998) (G.c f373)
  have f1747 : G.Pos u (G.R (G.R v)) a := G.gpq (G.d f422) (G.c f919) (G.c ldu.u1) (G.c f1147) (G.d f373)
  have f1748 : G.Pos u (G.R (G.R w)) a := G.gpq (G.d f439) (G.c f919) (G.c ldu.u1) (G.c f1148) (G.d f373)
  have f1749 : G.Pos u b (G.R (G.R u)) := G.gpp (G.d f995) (G.c f1146) (G.d cu.c3) f1078 (G.d f373)
  have f1750 : G.Pos u v (G.R (G.R u)) := G.gpp (G.d f981) (G.c f1146) (G.d f976) f1078 (G.d f373)
  have f1751 : G.Pos u w (G.R (G.R u)) := G.gpp f1002 (G.c f1146) f998 f1078 (G.d f373)
  have f1752 : G.Pos u (G.R (G.R u)) (G.R (G.R d)) := G.gpq f1078 (G.d f1735) (G.d f1274) (G.c f1146) (G.d f373)
  have f1753 : G.Pos u v (G.R (G.R v)) := G.gpp (G.d f981) (G.c f1147) (G.d f976) (G.d f422) (G.d f373)
  have f1754 : G.Pos u v (G.R (G.R w)) := G.gpp (G.d f981) (G.c f1148) (G.d f976) (G.d f439) (G.d f373)
  have f1755 : G.Pos u (G.R (G.R v)) (G.R (G.R d)) := G.gpq (G.d f422) (G.d f1735) (G.d f1274) (G.c f1147) (G.d f373)
  have f1756 : G.Pos u w (G.R (G.R w)) := G.gpp f1002 (G.c f1148) f998 (G.d f439) (G.d f373)
  have f1757 : G.Pos u (G.R (G.R w)) (G.R (G.R d)) := G.gpq (G.d f439) (G.d f1735) (G.d f1274) (G.c f1148) (G.d f373)
  have f1761 : G.Pos (G.R (G.R d)) (G.R (G.R v)) a := G.gpm (G.d f1732) (G.d f478) (G.d f1634) (G.d f1205) (G.d f387)
  have f1762 : G.Pos (G.R (G.R d)) (G.R (G.R w)) a := G.gpm (G.d f1732) (G.d f519) (G.d f1636) (G.d f1205) (G.d f387)
  have f1763 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R u) := G.gpn (G.c f410) (G.c f778) (G.d f589) (G.d f492) (G.d f450)
  have f1764 : G.Pos (G.R (G.R v)) (G.R (G.R w)) d := G.gpn (G.c f486) f1763 (G.c f432) (G.d f492) (G.c f410)
  have f1765 : G.Pos v b (G.R (G.R u)) := G.gpp (G.d ruv.v0) (G.c f1152) (G.d cv.c3) (G.d f414) f898
  have f1766 : G.Pos v w (G.R (G.R u)) := G.gpq rvw.u0 (G.d f414) f1765 (G.d buvw.v0) (G.d ruv.v0)
  have f1767 : G.Pos (G.R (G.R d)) v u := G.rotP rfl (G.cube v).symm (G.cube u).symm f415
  have f1768 : G.Pos (G.R (G.R v)) a v := G.gpp (G.c f1747) (G.d f1101) (G.d f1196) (G.d f1753) (G.c f422)
  have f1772 : G.Pos (G.R (G.R w)) (G.R a) (G.R (G.R v)) := G.gpp (G.c f768) (G.c f492) (G.d f1036) (G.c f1763) (G.c f425)
  have f1773 : G.Pos w b (G.R (G.R u)) := G.gpp (G.d ruw.v0) (G.c f1154) (G.d cw.c3) (G.d f430) f906
  have f1774 : G.Pos (G.R (G.R v)) (G.R (G.R w)) (G.R v) := G.gpp f1764 (G.d f459) (G.c f778) (G.d f435) (G.d rdv.v2)
  have f1775 : G.Pos (G.R (G.R d)) w u := G.rotP rfl (G.cube w).symm (G.cube u).symm f436
  have f1776 : G.Pos (G.R (G.R w)) a v := G.gpp (G.c f1748) (G.c f495) (G.d f1201) (G.d f1754) (G.c f439)
  have f1777 : G.Pos (G.R (G.R w)) a w := G.gpp (G.c f1748) (G.d f1118) (G.d f1201) (G.d f1756) (G.c f439)
  have f1781 : G.Pos b (G.R (G.R v)) v := G.gpq (G.d f456) cv.c3 f98 (G.c f1144) f926
  have f1782 : G.Pos b (G.R (G.R v)) w := G.gpq (G.d f456) cw.c3 rvw.v0 (G.c f1144) f926
  have f1783 : G.Pos (G.R (G.R d)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f458
  have f1785 : G.Pos v w (G.R (G.R v)) := G.gpp f984 (G.c f1160) f977 f1101 (G.d f463)
  have f1786 : G.Pos v w (G.R (G.R w)) := G.gpp f984 (G.c f1161) f977 (G.d f495) (G.d f463)
  have f1789 : G.Pos (G.R (G.R d)) w v := G.rotP rfl (G.cube w).symm (G.cube v).symm f492
  have f1790 : G.Pos (G.R (G.R d)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f510
  have f1792 : G.Pos w b (G.R (G.R w)) := G.gpp (G.d f1063) (G.c f1170) (G.d cw.c3) f1118 (G.d f512)
  have f1794 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f530
  have f1795 : G.Pos (G.R (G.R e)) b (G.R (G.R f)) := G.rotP rfl (G.cube b).symm rfl f531
  have f1803 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R a) := G.gpn (G.c f1585) (G.c f558) (G.d f444) (G.d f1794) (G.d f544)
  have f1806 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f565
  have f1808 : G.Pos (G.R (G.R f)) (G.R (G.R v)) (G.R (G.R e)) := G.gpm (G.d f1806) (G.d f576) (G.d f1650) (G.c f558) (G.d f570)
  have f1809 : G.Pos (G.R (G.R f)) (G.R (G.R w)) (G.R (G.R e)) := G.gpm (G.d f1806) (G.d f582) (G.d f1653) (G.c f558) (G.d f570)
  have f1812 : G.Pos (G.R (G.R b)) (G.R (G.R e)) u := G.rotP rfl rfl (G.cube u).symm f588
  have f1813 : G.Pos (G.R (G.R e)) b u := G.rotP rfl (G.cube b).symm (G.cube u).symm f594
  have f1814 : G.Pos (G.R (G.R b)) (G.R (G.R e)) v := G.gpp f1812 (G.c f645) (G.c f1325) (G.c f976) (G.c f597)
  have f1815 : G.Pos (G.R (G.R b)) (G.R (G.R e)) w := G.gpp f1812 (G.c f665) (G.c f1325) (G.d f998) (G.c f597)
  have f1827 : G.Pos (G.R (G.R e)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f643
  have f1830 : G.Pos (G.R (G.R b)) (G.R (G.R f)) u := G.rotP rfl rfl (G.cube u).symm f678
  have f1831 : G.Pos (G.R (G.R f)) b u := G.rotP rfl (G.cube b).symm (G.cube u).symm f679
  have f1832 : G.Pos (G.R (G.R b)) (G.R (G.R f)) v := G.gpp f1830 (G.c f723) (G.c f1432) (G.c f976) (G.c f682)
  have f1833 : G.Pos (G.R (G.R b)) (G.R (G.R f)) w := G.gpp f1830 (G.c f740) (G.c f1432) (G.d f998) (G.c f682)
  have f1848 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl f749
  have f1849 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl f759
  have f1850 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl f763
  have f1851 : G.Pos (G.R (G.R v)) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl f776
  have f1852 : G.Pos (G.R (G.R y)) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl f784
  have f1853 : G.Pos (G.R (G.R y)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f785
  have f1854 : G.Pos (G.R (G.R y)) y (G.R a) := G.rotP rfl (G.cube y).symm rfl f786
  have f1855 : G.Pos (G.R (G.R y)) y (G.R (G.R b)) := G.rotP rfl (G.cube y).symm rfl f787
  have f1856 : G.Pos (G.R (G.R y)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f788
  have f1857 : G.Pos (G.R (G.R y)) y (G.R b) := G.rotP rfl (G.cube y).symm rfl f789
  have f1858 : G.Pos (G.R (G.R y)) y (G.R (G.R u)) := G.rotP rfl (G.cube y).symm rfl f790
  have f1859 : G.Pos (G.R (G.R y)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f791
  have f1860 : G.Pos (G.R (G.R y)) y (G.R u) := G.rotP rfl (G.cube y).symm rfl f792
  have f1861 : G.Pos (G.R (G.R y)) y (G.R (G.R v)) := G.rotP rfl (G.cube y).symm rfl f793
  have f1862 : G.Pos (G.R (G.R y)) y v := G.rotP rfl (G.cube y).symm (G.cube v).symm f794
  have f1864 : G.Pos (G.R (G.R y)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f796
  have f1865 : G.Pos (G.R (G.R y)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f797
  have f1867 : G.Pos (G.R (G.R y)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f799
  have f1868 : G.Pos (G.R (G.R y)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f800
  have f1869 : G.Pos (G.R (G.R y)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f801
  have f1870 : G.Pos (G.R (G.R y)) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl f802
  have f1872 : G.Pos (G.R (G.R y)) y (G.R e) := G.rotP rfl (G.cube y).symm rfl f804
  have f1873 : G.Pos (G.R (G.R y)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f805
  rcases G.gp ma (G.memR ma) my (rne01 na) (Dis.n00 disay) (Dis.n10 disay) with h | h
  · have h1876 := h
    have f1877 : G.Pos (G.R a) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl h1876
    have f1878 : G.Pos (G.R (G.R a)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f1877
    have g1879 : G.Pos a (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp ma (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disad) (Dis.n02 disay) (Dis.n22 disdy) with h | h
      · exfalso
        have f15451 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1189 (G.c f1878) (G.d f149) h (G.d f1184)
        have f15453 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f941 (G.c f1015) f15451 f1189
        have f15455 : G.Pos a (G.R (G.R u)) (G.R (G.R y)) := G.gpm h f1188 (G.c f1732) f15451 f1189
        have f15462 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm h f1332 (G.c f1445) f15451 f1189
        have f15464 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm h f1333 (G.c f1688) f15451 f1189
        have f15544 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f15453) f1855 (G.c f15451) f1853
        have f15545 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R u)) := G.gpq f1854 (G.d f15455) f1858 (G.c f15451) f1853
        have f15548 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R e)) := G.gpq f1854 (G.d f15462) f1870 (G.c f15451) f1853
        have f15561 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15453) f1484 (G.d f15544) f1015 (G.d f941)
        have f15563 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15453) f1477 (G.d f15544) f1297 (G.d f941)
        have f15565 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15453) f1585 (G.d f15544) f1430 (G.d f941)
        have f15566 : G.Pos (G.R (G.R y)) (G.R (G.R a)) (G.R (G.R b)) := G.gpq f1852 (G.d f15453) f1855 (G.d f1878) f1853
        have f15603 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15455) f1629 (G.d f15545) f1732 (G.d f1188)
        have f15605 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f15455) (G.d f1503) (G.d f15545) (G.c f1638) (G.d f1188)
        have f15607 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f15455) (G.d f1602) (G.d f15545) (G.c f1723) (G.d f1188)
        have f15678 : G.Pos (G.R (G.R e)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f15462) f1506 (G.d f15548) f1445 (G.d f1332)
        have f15679 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f15548) f1600 (G.c f15462) (G.c f1803) (G.d f1332)
        have f15689 : G.Pos (G.R (G.R y)) (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d h) (G.d f15679) (G.d f15464) (G.c f15678) (G.d f15462)
        have f15911 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R u)) := G.gpp (G.d f15544) (G.c f912) (G.d f15566) f1140 (G.c f860)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), h, (G.d f1600), (G.d f1638), (G.c f1297), f15462, (G.d f1723), (G.c f1430), f15464, (G.c f1135), f15455, f15453, (G.c f1592), (G.c f1624), (G.c f1455), (G.d f15678), (G.c f1720), (G.c f1697), (G.c f15689), (G.c f1492), (G.d f15603), (G.d f15561), (G.c f1806), (G.c f1794), f15679, (G.c f1479), (G.d f15605), (G.d f15563), (G.c f1549), (G.d f15607), (G.d f15565), (G.d f15911)⟩
      · exact h
    have f1880 : G.Pos (G.R a) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g1879
    have f1881 : G.Pos (G.R (G.R a)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f1880
    have g1882 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := by
      rcases G.gp ma (G.memR (G.memR me)) (G.memR (G.memR my)) (Dis.n02 disae) (Dis.n02 disay) (Dis.n22 disey) with h | h
      · exfalso
        have f14882 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1332 (G.c f1878) (G.d f149) h (G.d f1330)
        have f14883 : G.Pos a (G.R (G.R y)) b := G.gpn (G.c f1501) f14882 hab.t1 h f1332
        have f14884 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f941 (G.c f1297) f14882 f1332
        have f14885 : G.Pos a (G.R (G.R y)) u := G.gpn leu.u2 f14882 cu.c2 h f1332
        have f14887 : G.Pos a (G.R (G.R y)) v := G.gpn lev.u2 f14882 cv.c2 h f1332
        have f14889 : G.Pos a (G.R (G.R y)) w := G.gpn lew.u2 f14882 cw.c2 h f1332
        have f14906 : G.Pos (G.R (G.R y)) b (G.R (G.R e)) := G.gpq f1856 (G.d h) f1870 (G.c f14883) f1853
        have f14976 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f14884) f1855 (G.c f14882) f1853
        have f14981 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1456) (G.d f14883) (G.c f14906) (G.d f1584) (G.d f1501)
        have f14989 : G.Pos (G.R (G.R b)) (G.R (G.R y)) u := G.gpp (G.c f14884) (G.d f889) (G.d f14976) (G.d f919) (G.d f941)
        have f14990 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.gpp (G.c f14884) (G.c f896) (G.d f14976) (G.d f921) (G.d f941)
        have f14991 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.gpp (G.c f14884) (G.c f897) (G.d f14976) (G.d f922) (G.d f941)
        have f15014 : G.Pos u (G.R (G.R y)) b := G.gpm (G.d cu.c1) (G.d f14989) (G.d f14885) (G.d cu.c3) (G.c f919)
        have f15015 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f14885) ruv.u0 (G.d luv.u0) f15014 (G.d cu.c1)
        have f15016 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f14885) ruw.u0 (G.d luw.u0) f15014 (G.d cu.c1)
        have f15017 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldu.u2) f15014 (G.d f1743) (G.d f14885) (G.d cu.c1)
        have f15029 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpp (G.c f15015) (G.c g1879) (G.c f14887) (G.d f15017) (G.c f14885)
        have f15031 : G.Pos (G.R (G.R y)) w (G.R (G.R d)) := G.gpp (G.c f15016) (G.c g1879) (G.c f14889) (G.d f15017) (G.c f14885)
        have f15049 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d cv.c1) (G.d f14990) (G.d f14887) (G.d cv.c3) (G.c f921)
        have f15050 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f14887) rvw.u0 (G.d lvw.u0) f15049 (G.d cv.c1)
        have f15077 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d cw.c1) (G.d f14991) (G.d f14889) (G.d cw.c3) (G.c f922)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨f14883, f14889, f14887, f14885, g1879, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f15077), (G.c f15049), (G.c f15014), (G.d f14981), (G.c f15050), (G.c f15016), f15031, (G.c f15015), f15029, (G.d f15017), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
      · exact h
    have f1883 : G.Pos (G.R a) y e := G.rotP rfl (G.cube y).symm (G.cube e).symm g1882
    have f1884 : G.Pos (G.R (G.R a)) (G.R y) (G.R e) := G.rotP rfl rfl rfl f1883
    have g1885 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := by
      rcases G.gp ma (G.memR (G.memR mf)) (G.memR (G.memR my)) (Dis.n02 disaf) (Dis.n02 disay) (Dis.n22 disfy) with h | h
      · exfalso
        have f14322 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn f1333 (G.c f1878) (G.d f149) h (G.d f1434)
        have f14323 : G.Pos a (G.R (G.R y)) b := G.gpn (G.c f1702) f14322 hab.t1 h f1333
        have f14324 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm h f941 (G.c f1430) f14322 f1333
        have f14325 : G.Pos a (G.R (G.R y)) u := G.gpn lfu.u2 f14322 cu.c2 h f1333
        have f14327 : G.Pos a (G.R (G.R y)) v := G.gpn lfv.u2 f14322 cv.c2 h f1333
        have f14329 : G.Pos a (G.R (G.R y)) w := G.gpn lfw.u2 f14322 cw.c2 h f1333
        have f14345 : G.Pos (G.R (G.R y)) b (G.R (G.R f)) := G.gpq f1856 (G.d h) f1873 (G.c f14323) f1853
        have f14417 : G.Pos (G.R (G.R y)) (G.R a) (G.R (G.R b)) := G.gpq f1854 (G.d f14324) f1855 (G.c f14322) f1853
        have f14421 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1698) (G.d f14323) (G.c f14345) (G.d f1584) (G.d f1702)
        have f14430 : G.Pos (G.R (G.R b)) (G.R (G.R y)) u := G.gpp (G.c f14324) (G.d f889) (G.d f14417) (G.d f919) (G.d f941)
        have f14431 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.gpp (G.c f14324) (G.c f896) (G.d f14417) (G.d f921) (G.d f941)
        have f14432 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.gpp (G.c f14324) (G.c f897) (G.d f14417) (G.d f922) (G.d f941)
        have f14448 : G.Pos u (G.R (G.R y)) b := G.gpm (G.d cu.c1) (G.d f14430) (G.d f14325) (G.d cu.c3) (G.c f919)
        have f14449 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f14325) ruv.u0 (G.d luv.u0) f14448 (G.d cu.c1)
        have f14450 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f14325) ruw.u0 (G.d luw.u0) f14448 (G.d cu.c1)
        have f14451 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldu.u2) f14448 (G.d f1743) (G.d f14325) (G.d cu.c1)
        have f14465 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpp (G.c f14449) (G.c g1879) (G.c f14327) (G.d f14451) (G.c f14325)
        have f14469 : G.Pos (G.R (G.R y)) w (G.R (G.R d)) := G.gpp (G.c f14450) (G.c g1879) (G.c f14329) (G.d f14451) (G.c f14325)
        have f14488 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d cv.c1) (G.d f14431) (G.d f14327) (G.d cv.c3) (G.c f921)
        have f14489 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f14327) rvw.u0 (G.d lvw.u0) f14488 (G.d cv.c1)
        have f14515 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d cw.c1) (G.d f14432) (G.d f14329) (G.d cw.c3) (G.c f922)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨f14323, f14329, f14327, f14325, g1879, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f14515), (G.c f14488), (G.c f14448), (G.d f14421), (G.c f14489), (G.c f14450), f14469, (G.c f14449), f14465, (G.d f14451), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
      · exact h
    have g1888 : G.Pos b d y := by
      rcases G.gp mb md my (Dis.n00 disbd) (Dis.n00 disby) (Dis.n00 disdy) with h | h
      · exact h
      · exfalso
        have f13962 : G.Pos (G.R b) (G.R y) (G.R d) := G.rotP rfl rfl rfl h
        have f13963 : G.Pos d y a := G.gpm (G.c cd.d3) (G.d h) (G.d f1880) (G.d f57) (G.d cd.d1)
        have f13964 : G.Pos d y (G.R (G.R a)) := G.gpn (G.c f114) f13963 (G.c f943) (G.d h) (G.d f57)
        have f13966 : G.Pos d y (G.R (G.R b)) := G.gpn (G.c f928) f13963 (G.c f923) (G.d h) (G.d f57)
        have f13974 : G.Pos d y (G.R (G.R d)) := G.gpn f1242 f13963 (G.c f1231) (G.d h) (G.d f57)
        have f13980 : G.Pos y a b := G.gpq ta.t0 (G.c h) tb.t0 (G.c f13963) td.t0
        have f13981 : G.Pos y (G.R (G.R a)) b := G.gpq ta.t2 (G.c h) tb.t0 (G.c f13964) td.t0
        have f13983 : G.Pos y (G.R (G.R b)) b := G.gpq tb.t2 (G.c h) tb.t0 (G.c f13966) td.t0
        have f13991 : G.Pos y (G.R (G.R d)) b := G.gpq td.t2 (G.c h) tb.t0 (G.c f13974) td.t0
        have f13997 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl f13962
        have f14032 : G.Pos a u y := G.gpq cu.c1 (G.d f13963) (G.c f13980) ldu.u0 f57
        have f14033 : G.Pos a v y := G.gpq cv.c1 (G.d f13963) (G.c f13980) ldv.u0 f57
        have f14034 : G.Pos a w y := G.gpq cw.c1 (G.d f13963) (G.c f13980) ldw.u0 f57
        have f14088 : G.Pos (G.R (G.R d)) u y := G.gpq f1743 (G.d f13974) (G.c f13991) (G.c f1244) (G.c f1242)
        have f14089 : G.Pos (G.R (G.R d)) v y := G.gpq f1783 (G.d f13974) (G.c f13991) (G.c f1245) (G.c f1242)
        have f14090 : G.Pos (G.R (G.R d)) w y := G.gpq f1790 (G.d f13974) (G.c f13991) (G.c f1249) (G.c f1242)
        have f14123 : G.Pos b y u := G.gpp (G.d f13981) (G.c cu.c1) (G.d f13980) f1054 (G.c f969)
        have f14124 : G.Pos b y v := G.gpp (G.d f13981) (G.c cv.c1) (G.d f13980) f1055 (G.c f969)
        have f14125 : G.Pos b y w := G.gpp (G.d f13981) (G.c cw.c1) (G.d f13980) f1056 (G.c f969)
        have f14135 : G.Pos (G.R (G.R d)) (G.R (G.R y)) b := G.gpm f1584 (G.d f13997) (G.d g1879) (G.c f1128) (G.d f1015)
        have f14137 : G.Pos (G.R (G.R d)) (G.R (G.R y)) u := G.gpm (G.d ldu.u2) (G.d f13997) (G.d g1879) (G.c f1735) (G.d f1015)
        have f14139 : G.Pos (G.R (G.R d)) (G.R (G.R y)) v := G.gpm (G.d ldv.u2) (G.d f13997) (G.d g1879) (G.c f1745) (G.d f1015)
        have f14141 : G.Pos (G.R (G.R d)) (G.R (G.R y)) w := G.gpm (G.d ldw.u2) (G.d f13997) (G.d g1879) (G.c f1746) (G.d f1015)
        have f14153 : G.Pos (G.R (G.R y)) b (G.R (G.R b)) := G.gpq f1856 (G.c f13997) f1855 (G.c f14135) f1867
        have f14252 : G.Pos u v y := G.gpm (G.d f14123) (G.d luv.u0) ruv.u0 (G.c f14032) (G.d cu.c1)
        have f14253 : G.Pos u w y := G.gpm (G.d f14123) (G.d luw.u0) ruw.u0 (G.c f14032) (G.d cu.c1)
        have f14254 : G.Pos u a (G.R (G.R y)) := G.gpm (G.d f14137) (G.c f14032) (G.c ldu.u2) (G.d f1859) (G.c f14088)
        have f14255 : G.Pos v w y := G.gpm (G.d f14124) (G.d lvw.u0) rvw.u0 (G.c f14033) (G.d cv.c1)
        have f14256 : G.Pos v a (G.R (G.R y)) := G.gpm (G.d f14139) (G.c f14033) (G.c ldv.u2) (G.d f1862) (G.c f14089)
        have f14257 : G.Pos w a (G.R (G.R y)) := G.gpm (G.d f14141) (G.c f14034) (G.c ldw.u2) (G.d f1865) (G.c f14090)
        have f14285 : G.Pos b u (G.R (G.R y)) := G.gpm (G.c f14153) f14123 cu.c3 (G.d f1856) (G.d f13983)
        have f14288 : G.Pos u (G.R (G.R y)) v := G.gpp (G.c f14285) f14252 (G.d f1859) ruv.u0 (G.d f14123)
        have f14289 : G.Pos u (G.R (G.R y)) w := G.gpp (G.c f14285) f14253 (G.d f1859) ruw.u0 (G.d f14123)
        have f14290 : G.Pos b v (G.R (G.R y)) := G.gpm (G.c f14153) f14124 cv.c3 (G.d f1856) (G.d f13983)
        have f14291 : G.Pos v (G.R (G.R y)) w := G.gpp (G.c f14290) f14255 (G.d f1862) rvw.u0 (G.d f14124)
        have f14292 : G.Pos b w (G.R (G.R y)) := G.gpm (G.c f14153) f14125 cw.c3 (G.d f1856) (G.d f13983)
        have f14298 : G.Pos b a (G.R (G.R y)) := G.gpm (G.d f14135) (G.d f13980) (G.d f1584) (G.d f1856) (G.d f13991)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f14298), (G.c f14257), (G.c f14256), (G.c f14254), g1879, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f14292), (G.d f14290), (G.d f14285), (G.c f14135), (G.c f14291), (G.c f14289), (G.c f14141), (G.c f14288), (G.c f14139), (G.c f14137), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
    have f1889 : G.Pos (G.R b) (G.R d) (G.R y) := G.rotP rfl rfl rfl g1888
    have f1890 : G.Pos d y u := G.gpn (G.d ldu.v0) (G.c g1888) (G.c rdu.u0) (G.d f1880) (G.d cd.d1)
    have f1891 : G.Pos d y v := G.gpn (G.d ldv.v0) (G.c g1888) (G.c rdv.u0) (G.d f1880) (G.d cd.d1)
    have f1892 : G.Pos d y w := G.gpn (G.d ldw.v0) (G.c g1888) (G.c rdw.u0) (G.d f1880) (G.d cd.d1)
    have f1895 : G.Pos y b (G.R a) := G.gpq tb.t0 (G.c f1880) ta.t1 (G.d g1888) td.t0
    have f1896 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1889
    have f1897 : G.Pos (G.R d) (G.R y) (G.R u) := G.gpn (G.d f347) (G.c f1889) (G.c f356) (G.d f1881) (G.d f107)
    have f1898 : G.Pos (G.R d) (G.R y) (G.R v) := G.gpn f397 (G.c f1889) (G.c f448) (G.d f1881) (G.d f107)
    have f1899 : G.Pos (G.R d) (G.R y) (G.R w) := G.gpn f399 (G.c f1889) (G.c f506) (G.d f1881) (G.d f107)
    have f1902 : G.Pos (G.R y) (G.R b) (G.R (G.R a)) := G.gpp (G.d f1889) (G.c ta.t2) (G.c tb.t1) (G.c f1881) (G.c td.t1)
    have f1903 : G.Pos y u (G.R a) := G.gpq tu.t0 (G.c f1880) ta.t1 (G.c f1890) td.t0
    have f1904 : G.Pos y v (G.R a) := G.gpq tv.t0 (G.c f1880) ta.t1 (G.c f1891) td.t0
    have f1905 : G.Pos y w (G.R a) := G.gpq tw.t0 (G.c f1880) ta.t1 (G.c f1892) td.t0
    have f1906 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R u)) := G.gpn (G.d f1732) (G.c f1896) (G.c f1492) (G.d g1879) (G.d f1015)
    have f1907 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R v)) := G.gpn f1761 (G.c f1896) (G.c f1494) (G.d g1879) (G.d f1015)
    have f1908 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R w)) := G.gpn f1762 (G.c f1896) (G.c f1496) (G.d g1879) (G.d f1015)
    have f1909 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R e)) := G.gpn (G.d f1445) (G.c f1896) (G.c f1455) (G.d g1879) (G.d f1015)
    have f1910 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R f)) := G.gpn (G.d f1688) (G.c f1896) (G.c f1697) (G.d g1879) (G.d f1015)
    have f1911 : G.Pos (G.R (G.R y)) (G.R (G.R b)) a := G.gpq f1855 (G.c g1879) f1853 (G.d f1896) f1867
    have f1912 : G.Pos (G.R y) (G.R u) (G.R (G.R a)) := G.gpp (G.c f1897) (G.c ta.t2) (G.c tu.t1) (G.c f1881) (G.c td.t1)
    have f1913 : G.Pos (G.R y) (G.R v) (G.R (G.R a)) := G.gpp (G.c f1898) (G.c ta.t2) (G.c tv.t1) (G.c f1881) (G.c td.t1)
    have f1914 : G.Pos (G.R y) (G.R w) (G.R (G.R a)) := G.gpp (G.c f1899) (G.c ta.t2) (G.c tw.t1) (G.c f1881) (G.c td.t1)
    have f1915 : G.Pos (G.R (G.R y)) (G.R (G.R u)) a := G.gpq f1858 (G.c g1879) f1853 (G.c f1906) f1867
    have f1916 : G.Pos (G.R (G.R y)) (G.R (G.R v)) a := G.gpq f1861 (G.c g1879) f1853 (G.c f1907) f1867
    have f1917 : G.Pos (G.R (G.R y)) (G.R (G.R w)) a := G.gpq f1864 (G.c g1879) f1853 (G.c f1908) f1867
    have g1918 : G.Pos b e y := by
      rcases G.gp mb me my (Dis.n00 disbe) (Dis.n00 disby) (Dis.n00 disey) with h | h
      · exact h
      · exfalso
        have f13579 : G.Pos (G.R b) (G.R y) (G.R e) := G.rotP rfl rfl rfl h
        have f13580 : G.Pos b y a := G.gpq (G.c f1895) (G.c f58) (G.c hab.t1) h ce.d1
        have f13583 : G.Pos b y (G.R (G.R b)) := G.gpp h (G.d f884) f13580 f929 (G.c f58)
        have f13584 : G.Pos b y u := G.gpp h (G.c cu.c1) f13580 reu.u0 (G.c f58)
        have f13587 : G.Pos b y v := G.gpp h (G.c cv.c1) f13580 rev.u0 (G.c f58)
        have f13590 : G.Pos b y w := G.gpp h (G.c cw.c1) f13580 rew.u0 (G.c f58)
        have f13594 : G.Pos b y (G.R (G.R d)) := G.gpp h (G.d f1584) f13580 (G.d f1298) (G.c f58)
        have f13596 : G.Pos b y (G.R (G.R e)) := G.gpp h (G.d f1501) f13580 (G.d f1390) (G.c f58)
        have f13601 : G.Pos e y a := G.gpm (G.c ce.d3) (G.d h) (G.d f1883) (G.d f58) (G.d ce.d1)
        have f13604 : G.Pos e y (G.R (G.R b)) := G.gpn (G.c f929) f13601 (G.c f924) (G.d h) (G.d f58)
        have f13618 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.rotP rfl rfl rfl f13579
        have f13657 : G.Pos a u y := G.gpq cu.c1 h1876 (G.d f13580) cu.c2 hab.t1
        have f13658 : G.Pos a v y := G.gpq cv.c1 h1876 (G.d f13580) cv.c2 hab.t1
        have f13659 : G.Pos a w y := G.gpq cw.c1 h1876 (G.d f13580) cw.c2 hab.t1
        have f13691 : G.Pos (G.R (G.R b)) f y := G.gpq (G.d f930) (G.d f13604) (G.d f13583) (G.c f1123) (G.d f929)
        have f13692 : G.Pos y (G.R (G.R b)) (G.R a) := G.gpq tb.t2 f1895 ta.t1 (G.c f13583) tb.t0
        have f13694 : G.Pos u v y := G.gpm (G.d f13584) (G.d luv.u0) ruv.u0 (G.c f13657) (G.d cu.c1)
        have f13695 : G.Pos u w y := G.gpm (G.d f13584) (G.d luw.u0) ruw.u0 (G.c f13657) (G.d cu.c1)
        have f13696 : G.Pos u y (G.R (G.R d)) := G.gpn (G.d f1743) (G.c f13657) (G.c ldu.u2) (G.d f13584) (G.d cu.c1)
        have f13697 : G.Pos u y (G.R (G.R e)) := G.gpn (G.d f1813) (G.c f13657) (G.c leu.u2) (G.d f13584) (G.d cu.c1)
        have f13699 : G.Pos y (G.R (G.R d)) v := G.gpp (G.c f13696) (G.c f13587) (G.c f13594) (G.d f13694) (G.c f13584)
        have f13700 : G.Pos y (G.R (G.R e)) v := G.gpp (G.c f13697) (G.c f13587) (G.c f13596) (G.d f13694) (G.c f13584)
        have f13702 : G.Pos y (G.R (G.R d)) w := G.gpp (G.c f13696) (G.c f13590) (G.c f13594) (G.d f13695) (G.c f13584)
        have f13703 : G.Pos y (G.R (G.R e)) w := G.gpp (G.c f13697) (G.c f13590) (G.c f13596) (G.d f13695) (G.c f13584)
        have f13713 : G.Pos v w y := G.gpm (G.d f13587) (G.d lvw.u0) rvw.u0 (G.c f13658) (G.d cv.c1)
        have f13734 : G.Pos y (G.R (G.R d)) (G.R a) := G.gpq td.t2 f1895 ta.t1 (G.c f13594) tb.t0
        have f13764 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R a) := G.gpq (G.c f1911) f1477 (G.d f941) f13618 f1297
        have f13766 : G.Pos (G.R (G.R b)) (G.R (G.R y)) b := G.gpq (G.c f1911) f1324 f884 f13618 f1297
        have f13768 : G.Pos (G.R (G.R b)) (G.R (G.R y)) u := G.gpq (G.c f1911) f1812 (G.d f919) f13618 f1297
        have f13771 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.gpq (G.c f1911) f1814 (G.d f921) f13618 f1297
        have f13785 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f13618 (G.c f13692) (G.d f1855) f1477 f13764
        have f13790 : G.Pos (G.R (G.R e)) (G.R (G.R y)) u := G.gpm (G.d leu.u2) (G.d f13618) (G.d g1882) (G.c f1812) (G.d f1297)
        have f13792 : G.Pos (G.R (G.R e)) (G.R (G.R y)) v := G.gpm (G.d lev.u2) (G.d f13618) (G.d g1882) (G.c f1814) (G.d f1297)
        have f13794 : G.Pos (G.R (G.R e)) (G.R (G.R y)) w := G.gpm (G.d lew.u2) (G.d f13618) (G.d g1882) (G.c f1815) (G.d f1297)
        have f13892 : G.Pos u a (G.R (G.R y)) := G.gpm (G.d f13790) (G.c f13657) (G.c leu.u2) (G.d f1859) f13697
        have f13893 : G.Pos v a (G.R (G.R y)) := G.gpm (G.d f13792) (G.c f13658) (G.c lev.u2) (G.d f1862) (G.d f13700)
        have f13894 : G.Pos w a (G.R (G.R y)) := G.gpm (G.d f13794) (G.c f13659) (G.c lew.u2) (G.d f1865) (G.d f13703)
        have f13906 : G.Pos (G.R (G.R b)) u y := G.gpq f1812 f13691 f13785 (G.d f895) f1488
        have f13907 : G.Pos (G.R (G.R b)) v y := G.gpq f1814 f13691 f13785 (G.d f903) f1488
        have f13912 : G.Pos (G.R a) a (G.R (G.R y)) := G.gpm (G.d f13764) (G.c h1876) (G.c f941) (G.d f1854) (G.d f13692)
        have f13913 : G.Pos (G.R a) b (G.R (G.R y)) := G.gpm (G.d f13764) (G.d f1895) f904 (G.d f1854) (G.d f13692)
        have f13917 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f13764) (G.d f13734) (G.d f1484) (G.d f1854) (G.d f13692)
        have f13922 : G.Pos u (G.R (G.R y)) v := G.gpn (G.d f976) (G.d f1859) f13694 (G.d f13768) (G.c f13906)
        have f13923 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1767) f13922 f13696 f13694
        have f13925 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f13922) (G.d f13699) (G.c f1767) (G.d f1862) (G.c f13694)
        have f13927 : G.Pos u (G.R (G.R y)) w := G.gpn f998 (G.d f1859) f13695 (G.d f13768) (G.c f13906)
        have f13928 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f13927) (G.d f13702) (G.c f1775) (G.d f1865) (G.c f13695)
        have f13932 : G.Pos v (G.R (G.R y)) w := G.gpn f977 (G.d f1862) f13713 (G.d f13771) (G.c f13907)
        have f13933 : G.Pos (G.R (G.R y)) b a := G.gpq (G.d f13913) f1911 (G.d f13912) (G.c f13766) (G.c f13764)
        have f13934 : G.Pos (G.R (G.R y)) b (G.R (G.R d)) := G.gpq (G.d f13913) (G.d f1896) (G.d f13917) (G.c f13766) (G.c f13764)
        have f13940 : G.Pos b u (G.R (G.R y)) := G.gpq cu.c3 (G.c f13933) (G.d f13766) (G.c cu.c1) (G.d f884)
        have f13941 : G.Pos b v (G.R (G.R y)) := G.gpq cv.c3 (G.c f13933) (G.d f13766) (G.c cv.c1) (G.d f884)
        have f13942 : G.Pos b w (G.R (G.R y)) := G.gpq cw.c3 (G.c f13933) (G.d f13766) (G.c cw.c1) (G.d f884)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.d f13933), (G.c f13894), (G.c f13893), (G.c f13892), g1879, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f13942), (G.d f13941), (G.d f13940), f13934, (G.c f13932), (G.c f13927), (G.d f13928), (G.c f13922), (G.d f13925), (G.d f13923), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
    have f1919 : G.Pos (G.R b) (G.R e) (G.R y) := G.rotP rfl rfl rfl g1918
    have f1920 : G.Pos e y u := G.gpn (G.d leu.v0) (G.c g1918) (G.c reu.u0) (G.d f1883) (G.d ce.d1)
    have f1924 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1919
    have g1933 : G.Pos b f y := by
      rcases G.gp mb mf my (Dis.n00 disbf) (Dis.n00 disby) (Dis.n00 disfy) with h | h
      · exact h
      · exfalso
        have f13187 : G.Pos (G.R b) (G.R y) (G.R f) := G.rotP rfl rfl rfl h
        have f13188 : G.Pos b y a := G.gpq (G.c f1895) (G.c f59) (G.c hab.t1) h cf.d1
        have f13191 : G.Pos b y (G.R (G.R b)) := G.gpp h (G.d f884) f13188 f930 (G.c f59)
        have f13192 : G.Pos b y u := G.gpp h (G.c cu.c1) f13188 rfu.u0 (G.c f59)
        have f13195 : G.Pos b y v := G.gpp h (G.c cv.c1) f13188 rfv.u0 (G.c f59)
        have f13198 : G.Pos b y w := G.gpp h (G.c cw.c1) f13188 rfw.u0 (G.c f59)
        have f13202 : G.Pos b y (G.R (G.R d)) := G.gpp h (G.d f1584) f13188 (G.d f1312) (G.c f59)
        have f13206 : G.Pos b y (G.R (G.R f)) := G.gpp h (G.d f1702) f13188 (G.d f1439) (G.c f59)
        have f13225 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.rotP rfl rfl rfl f13187
        have f13263 : G.Pos a u y := G.gpq cu.c1 h1876 (G.d f13188) cu.c2 hab.t1
        have f13264 : G.Pos a v y := G.gpq cv.c1 h1876 (G.d f13188) cv.c2 hab.t1
        have f13265 : G.Pos a w y := G.gpq cw.c1 h1876 (G.d f13188) cw.c2 hab.t1
        have f13302 : G.Pos y (G.R (G.R b)) (G.R a) := G.gpq tb.t2 f1895 ta.t1 (G.c f13191) tb.t0
        have f13305 : G.Pos u v y := G.gpm (G.d f13192) (G.d luv.u0) ruv.u0 (G.c f13263) (G.d cu.c1)
        have f13306 : G.Pos u w y := G.gpm (G.d f13192) (G.d luw.u0) ruw.u0 (G.c f13263) (G.d cu.c1)
        have f13307 : G.Pos u y (G.R (G.R d)) := G.gpn (G.d f1743) (G.c f13263) (G.c ldu.u2) (G.d f13192) (G.d cu.c1)
        have f13309 : G.Pos u y (G.R (G.R f)) := G.gpn (G.d f1831) (G.c f13263) (G.c lfu.u2) (G.d f13192) (G.d cu.c1)
        have f13310 : G.Pos y (G.R (G.R d)) v := G.gpp (G.c f13307) (G.c f13195) (G.c f13202) (G.d f13305) (G.c f13192)
        have f13312 : G.Pos y (G.R (G.R f)) v := G.gpp (G.c f13309) (G.c f13195) (G.c f13206) (G.d f13305) (G.c f13192)
        have f13313 : G.Pos y (G.R (G.R d)) w := G.gpp (G.c f13307) (G.c f13198) (G.c f13202) (G.d f13306) (G.c f13192)
        have f13315 : G.Pos y (G.R (G.R f)) w := G.gpp (G.c f13309) (G.c f13198) (G.c f13206) (G.d f13306) (G.c f13192)
        have f13321 : G.Pos v w y := G.gpm (G.d f13195) (G.d lvw.u0) rvw.u0 (G.c f13264) (G.d cv.c1)
        have f13344 : G.Pos y (G.R (G.R d)) (G.R a) := G.gpq td.t2 f1895 ta.t1 (G.c f13202) tb.t0
        have f13368 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R a) := G.gpq (G.c f1911) f1585 (G.d f941) f13225 f1430
        have f13370 : G.Pos (G.R (G.R b)) (G.R (G.R y)) b := G.gpq (G.c f1911) f1431 f884 f13225 f1430
        have f13372 : G.Pos (G.R (G.R b)) (G.R (G.R y)) u := G.gpq (G.c f1911) f1830 (G.d f919) f13225 f1430
        have f13375 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.gpq (G.c f1911) f1832 (G.d f921) f13225 f1430
        have f13388 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f13225 (G.c f13302) (G.d f1855) f1585 f13368
        have f13393 : G.Pos (G.R (G.R f)) (G.R (G.R y)) u := G.gpm (G.d lfu.u2) (G.d f13225) (G.d g1885) (G.c f1830) (G.d f1430)
        have f13395 : G.Pos (G.R (G.R f)) (G.R (G.R y)) v := G.gpm (G.d lfv.u2) (G.d f13225) (G.d g1885) (G.c f1832) (G.d f1430)
        have f13397 : G.Pos (G.R (G.R f)) (G.R (G.R y)) w := G.gpm (G.d lfw.u2) (G.d f13225) (G.d g1885) (G.c f1833) (G.d f1430)
        have f13499 : G.Pos u a (G.R (G.R y)) := G.gpm (G.d f13393) (G.c f13263) (G.c lfu.u2) (G.d f1859) f13309
        have f13500 : G.Pos v a (G.R (G.R y)) := G.gpm (G.d f13395) (G.c f13264) (G.c lfv.u2) (G.d f1862) (G.d f13312)
        have f13501 : G.Pos w a (G.R (G.R y)) := G.gpm (G.d f13397) (G.c f13265) (G.c lfw.u2) (G.d f1865) (G.d f13315)
        have f13517 : G.Pos (G.R a) a (G.R (G.R y)) := G.gpm (G.d f13368) (G.c h1876) (G.c f941) (G.d f1854) (G.d f13302)
        have f13518 : G.Pos (G.R a) b (G.R (G.R y)) := G.gpm (G.d f13368) (G.d f1895) f904 (G.d f1854) (G.d f13302)
        have f13522 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f13368) (G.d f13344) (G.d f1484) (G.d f1854) (G.d f13302)
        have f13525 : G.Pos (G.R (G.R b)) u y := G.gpq f1830 (G.c f13302) f13388 (G.d f889) f1585
        have f13526 : G.Pos (G.R (G.R b)) v y := G.gpq f1832 (G.c f13302) f13388 (G.c f896) f1585
        have f13532 : G.Pos u (G.R (G.R y)) v := G.gpn (G.d f976) (G.d f1859) f13305 (G.d f13372) (G.c f13525)
        have f13533 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1767) f13532 f13307 f13305
        have f13535 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f13532) (G.d f13310) (G.c f1767) (G.d f1862) (G.c f13305)
        have f13537 : G.Pos u (G.R (G.R y)) w := G.gpn f998 (G.d f1859) f13306 (G.d f13372) (G.c f13525)
        have f13538 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f13537) (G.d f13313) (G.c f1775) (G.d f1865) (G.c f13306)
        have f13542 : G.Pos v (G.R (G.R y)) w := G.gpn f977 (G.d f1862) f13321 (G.d f13375) (G.c f13526)
        have f13543 : G.Pos (G.R (G.R y)) b a := G.gpq (G.d f13518) f1911 (G.d f13517) (G.c f13370) (G.c f13368)
        have f13545 : G.Pos (G.R (G.R y)) b (G.R (G.R d)) := G.gpq (G.d f13518) (G.d f1896) (G.d f13522) (G.c f13370) (G.c f13368)
        have f13552 : G.Pos b u (G.R (G.R y)) := G.gpq cu.c3 (G.c f13543) (G.d f13370) (G.c cu.c1) (G.d f884)
        have f13553 : G.Pos b v (G.R (G.R y)) := G.gpq cv.c3 (G.c f13543) (G.d f13370) (G.c cv.c1) (G.d f884)
        have f13554 : G.Pos b w (G.R (G.R y)) := G.gpq cw.c3 (G.c f13543) (G.d f13370) (G.c cw.c1) (G.d f884)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.d f13543), (G.c f13501), (G.c f13500), (G.c f13499), g1879, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f13554), (G.d f13553), (G.d f13552), f13545, (G.c f13542), (G.c f13537), (G.d f13538), (G.c f13532), (G.d f13535), (G.d f13533), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
    have f1934 : G.Pos (G.R b) (G.R f) (G.R y) := G.rotP rfl rfl rfl g1933
    have f1938 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1934
    have g1945 : G.Pos u (G.R u) y := by
      rcases G.gp mu (G.memR mu) my (rne01 nu) (Dis.n00 disuy) (Dis.n10 disuy) with h | h
      · exact h
      · exfalso
        have f12681 : G.Pos (G.R u) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl h
        have f12682 : G.Pos u y a := G.gpq (G.c f1903) f19 (G.c cu.c2) h f20
        have f12683 : G.Pos u y (G.R (G.R a)) := G.gpp h (G.c f942) f12682 (G.d f386) f19
        have f12684 : G.Pos u b y := G.gpn f12682 (G.d f104) h (G.d cu.c1) f19
        have f12686 : G.Pos u y (G.R (G.R b)) := G.gpp h (G.c f919) f12682 f890 f19
        have f12687 : G.Pos u y (G.R (G.R u)) := G.gpp h (G.c f962) f12682 (G.d f602) f19
        have f12688 : G.Pos u v y := G.gpn f12682 quv.t1 h (G.d luv.u0) f19
        have f12691 : G.Pos u w y := G.gpn f12682 quw.t1 h (G.d luw.u0) f19
        have f12695 : G.Pos u y (G.R (G.R d)) := G.gpp h (G.c ldu.u2) f12682 (G.d f1235) f19
        have f12708 : G.Pos (G.R (G.R u)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f12681
        have f12735 : G.Pos a d y := G.gpq ldu.u0 h1876 (G.d f12682) cd.d3 cu.c2
        have f12738 : G.Pos u a (G.R (G.R y)) := G.gpm (G.d f12708) f12682 (G.c f962) (G.d f1859) f12687
        have f12739 : G.Pos u (G.R (G.R y)) d := G.gpn (G.c ldu.u0) (G.d f1859) (G.d f1890) f12738 f12682
        have f12742 : G.Pos y a b := G.gpp (G.c f12682) f1895 (G.d h1876) (G.d f12684) f1903
        have f12743 : G.Pos y a v := G.gpp (G.c f12682) f1904 (G.d h1876) (G.d f12688) f1903
        have f12744 : G.Pos y a w := G.gpp (G.c f12682) f1905 (G.d h1876) (G.d f12691) f1903
        have f12746 : G.Pos y (G.R (G.R a)) b := G.gpq ta.t2 (G.d f12684) tb.t0 (G.c f12683) tu.t0
        have f12747 : G.Pos y (G.R (G.R a)) v := G.gpq ta.t2 (G.d f12688) tv.t0 (G.c f12683) tu.t0
        have f12752 : G.Pos b y (G.R (G.R d)) := G.gpp (G.c f12684) (G.d f1584) (G.d f12742) (G.c f1743) (G.c cu.c1)
        have f12755 : G.Pos b y (G.R (G.R b)) := G.gpp (G.d f12746) cu.c3 (G.c f12684) (G.d f1042) f1054
        have f12757 : G.Pos b y v := G.gpp (G.d f12746) (G.c ruv.u0) (G.c f12684) f1055 f1054
        have f12759 : G.Pos b y w := G.gpp (G.d f12746) (G.c ruw.u0) (G.c f12684) f1056 f1054
        have f12768 : G.Pos u (G.R (G.R y)) b := G.gpn f1749 (G.d f1859) f12684 (G.d f12708) f12687
        have f12769 : G.Pos u (G.R (G.R y)) v := G.gpp f12768 f12688 (G.d f1859) ruv.u0 f12684
        have f12770 : G.Pos u (G.R (G.R y)) w := G.gpp f12768 f12691 (G.d f1859) ruw.u0 f12684
        have f12771 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1743) f12768 f12695 f12684
        have f12785 : G.Pos y (G.R (G.R d)) v := G.gpp (G.c f12695) (G.c f12757) (G.c f12752) (G.d f12688) (G.d f12684)
        have f12796 : G.Pos y (G.R (G.R d)) w := G.gpp (G.c f12695) (G.c f12759) (G.c f12752) (G.d f12691) (G.d f12684)
        have f12806 : G.Pos u (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f12708) f12686 (G.c f1146) (G.d f1859) f12687
        have f12821 : G.Pos v a (G.R (G.R y)) := G.gpm (G.d f12769) (G.d f12743) (G.c luv.u0) (G.d f1862) (G.c f12688)
        have f12823 : G.Pos v w y := G.gpn (G.c f12688) f1094 (G.d f12747) (G.d buvw.u0) (G.c f1072)
        have f12825 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f12769) (G.d f12785) (G.c f1767) (G.d f1862) (G.c f12688)
        have f12841 : G.Pos w a (G.R (G.R y)) := G.gpm (G.d f12770) (G.d f12744) (G.c luw.u0) (G.d f1865) (G.c f12691)
        have f12844 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f12770) (G.d f12796) (G.c f1775) (G.d f1865) (G.c f12691)
        have f13056 : G.Pos a (G.R (G.R y)) d := G.gpp (G.c f12738) f12735 (G.d f1853) ldu.u0 (G.d f12682)
        have f13058 : G.Pos d b (G.R (G.R y)) := G.gpm (G.d f13056) (G.c g1888) (G.d f57) (G.d f1868) (G.c f12735)
        have f13083 : G.Pos (G.R (G.R y)) b a := G.gpq (G.d f13058) (G.d f12738) (G.c f13056) (G.c f12768) (G.c f12739)
        have f13084 : G.Pos (G.R (G.R y)) b (G.R (G.R d)) := G.gpp (G.c f12768) (G.c g1879) f13083 (G.d f12771) (G.d f12738)
        have f13089 : G.Pos (G.R (G.R y)) d (G.R (G.R b)) := G.gpp (G.c f12739) f1911 (G.c f13056) (G.d f12806) (G.d f12738)
        have f13108 : G.Pos (G.R (G.R y)) b (G.R (G.R b)) := G.gpq (G.d f13058) (G.d f12806) f13089 (G.c f12768) (G.c f12739)
        have f13112 : G.Pos b v (G.R (G.R y)) := G.gpm (G.c f13108) f12757 cv.c3 (G.d f1856) f12755
        have f13113 : G.Pos b w (G.R (G.R y)) := G.gpm (G.c f13108) f12759 cw.c3 (G.d f1856) f12755
        have f13114 : G.Pos v (G.R (G.R y)) w := G.gpp (G.c f13112) f12823 (G.d f1862) rvw.u0 (G.d f12757)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.d f13083), (G.c f12841), (G.c f12821), (G.c f12738), g1879, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f13113), (G.d f13112), (G.c f12768), f13084, (G.c f13114), (G.c f12770), (G.d f12844), (G.c f12769), (G.d f12825), (G.d f12771), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
    have f1946 : G.Pos (G.R u) (G.R (G.R u)) (G.R y) := G.rotP rfl rfl rfl g1945
    have f1947 : G.Pos (G.R (G.R u)) u (G.R (G.R y)) := G.rotP rfl (G.cube u).symm rfl f1946
    have g1948 : G.Pos u (G.R v) y := by
      rcases G.gp mu (G.memR mv) my (Dis.n01 disuv) (Dis.n00 disuy) (Dis.n10 disvy) with h | h
      · exact h
      · exfalso
        have f12160 : G.Pos (G.R u) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl h
        have f12161 : G.Pos u y a := G.gpq (G.c f1903) f89 (G.c cu.c2) h f92
        have f12162 : G.Pos u y (G.R (G.R a)) := G.gpp h (G.c f942) f12161 (G.d f480) f89
        have f12163 : G.Pos u b y := G.gpn f12161 ruv.u1 h (G.d cu.c1) f89
        have f12166 : G.Pos u y (G.R (G.R u)) := G.gpp h (G.c f962) f12161 f1077 f89
        have f12167 : G.Pos u v y := G.gpn f12161 (G.d f24) h (G.d luv.u0) f89
        have f12169 : G.Pos u w y := G.gpn f12161 buvw.u1 h (G.d luw.u0) f89
        have f12173 : G.Pos u y (G.R (G.R d)) := G.gpp h (G.c ldu.u2) f12161 (G.d f1257) f89
        have f12178 : G.Pos u (G.R (G.R y)) (G.R v) := G.gpp (G.d f1859) f1077 (G.c f1947) h f12166
        have f12179 : G.Pos u (G.R v) (G.R y) := G.gpm (G.d tu.t0) f12178 h (G.d f792) (G.d f1859)
        have f12180 : G.Pos (G.R v) y (G.R (G.R a)) := G.gpn f480 (G.d tv.t1) (G.c f1913) (G.d h) (G.c f12179)
        have f12192 : G.Pos (G.R (G.R u)) (G.R (G.R y)) v := G.rotP rfl rfl (G.cube v).symm f12160
        have f12227 : G.Pos y a b := G.gpp (G.c f12161) f1895 (G.d h1876) (G.d f12163) f1903
        have f12229 : G.Pos y a w := G.gpp (G.c f12161) f1905 (G.d h1876) (G.d f12169) f1903
        have f12237 : G.Pos (G.R (G.R a)) b y := G.gpq (G.c f1054) (G.d f12180) (G.d f12162) (G.d f128) (G.c f480)
        have f12295 : G.Pos b y (G.R (G.R d)) := G.gpp (G.c f12163) (G.d f1584) (G.d f12227) (G.c f1743) (G.c cu.c1)
        have f12298 : G.Pos b y (G.R (G.R b)) := G.gpp (G.c f12237) cu.c3 (G.c f12163) (G.d f1042) f1054
        have f12299 : G.Pos b y (G.R (G.R u)) := G.gpp (G.c f12237) (G.c f1749) (G.c f12163) (G.d f1043) f1054
        have f12300 : G.Pos b y v := G.gpp (G.c f12237) (G.c ruv.u0) (G.c f12163) f1055 f1054
        have f12302 : G.Pos b y w := G.gpp (G.c f12237) (G.c ruw.u0) (G.c f12163) f1056 f1054
        have f12307 : G.Pos y (G.R (G.R u)) v := G.gpp (G.c f12166) (G.c f12300) (G.c f12299) (G.d f12167) (G.d f12163)
        have f12311 : G.Pos y (G.R (G.R d)) v := G.gpp (G.c f12173) (G.c f12300) (G.c f12295) (G.d f12167) (G.d f12163)
        have f12316 : G.Pos y (G.R (G.R d)) w := G.gpp (G.c f12173) (G.c f12302) (G.c f12295) (G.d f12169) (G.d f12163)
        have f12341 : G.Pos v u (G.R (G.R y)) := G.gpm (G.d f12192) (G.c f12167) (G.c f1750) (G.d f1862) (G.d f12307)
        have f12343 : G.Pos v (G.R (G.R y)) d := G.gpn bduv.u0 (G.d f1862) (G.d f1891) f12341 (G.c f12167)
        have f12344 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpm f12341 (G.d f12311) (G.c f1767) (G.d f1862) (G.c f12167)
        have f12362 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1767) (G.c f12341) f12173 f12167
        have f12384 : G.Pos u a (G.R (G.R y)) := G.gpn f12178 (G.d luv.u0) (G.c f12341) f89 (G.d f24)
        have f12455 : G.Pos (G.R (G.R u)) (G.R (G.R y)) b := G.gpq (G.c f1915) (G.d f1765) (G.c f1733) f12192 (G.d luv.u2)
        have f12471 : G.Pos v a (G.R (G.R y)) := G.gpm (G.d f12192) (G.c ldv.u0) (G.c luv.u2) f12343 bduv.u2
        have f12473 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d ruv.u0) (G.d f12192) f12341 f1765 (G.c f1750)
        have f12477 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d buvw.u0) (G.d f12192) f12341 f1766 (G.c f1750)
        have f12629 : G.Pos b a (G.R (G.R y)) := G.gpm (G.d f12455) (G.d f12227) f1733 (G.d f1856) f12299
        have f12631 : G.Pos a (G.R (G.R y)) w := G.gpp (G.c f12629) (G.c f12229) (G.d f1853) cw.c1 (G.c f12227)
        have f12637 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f12455) f12295 (G.d f1630) (G.d f1856) f12299
        have f12639 : G.Pos (G.R (G.R d)) (G.R (G.R y)) w := G.gpp (G.c f12637) (G.c f12316) (G.d f1867) f1790 (G.d f12295)
        have f12655 : G.Pos b (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f12455) f12298 (G.c f1143) (G.d f1856) f12299
        have f12656 : G.Pos b w (G.R (G.R y)) := G.gpm f12655 f12302 cw.c3 (G.d f1856) f12298
        have f12662 : G.Pos b u (G.R (G.R y)) := G.gpm (G.d f12455) (G.c f12163) (G.c f1749) (G.d f1856) f12299
        have f12664 : G.Pos w u (G.R (G.R y)) := G.gpn (G.d f1865) (G.d ruw.u0) (G.c f12656) (G.c f12169) (G.d f12302)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f12629), f12631, (G.c f12471), (G.c f12384), g1879, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f12656), (G.c f12473), (G.d f12662), (G.d f12637), (G.c f12477), (G.d f12664), (G.c f12639), (G.d f12341), (G.d f12344), (G.d f12362), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
    have f1949 : G.Pos (G.R u) (G.R (G.R v)) (G.R y) := G.rotP rfl rfl rfl g1948
    have f1950 : G.Pos (G.R (G.R u)) v (G.R (G.R y)) := G.rotP rfl (G.cube v).symm rfl f1949
    have g1951 : G.Pos u (G.R (G.R y)) (G.R (G.R v)) := by
      rcases G.gp mu (G.memR (G.memR mv)) (G.memR (G.memR my)) (Dis.n02 disuv) (Dis.n02 disuy) (Dis.n22 disvy) with h | h
      · exfalso
        have f11630 : G.Pos (G.R u) v y := G.rotP rfl (G.cube v).symm (G.cube y).symm h
        have f11631 : G.Pos u a (G.R (G.R y)) := G.gpm h (G.c f962) f1747 (G.c f1947) (G.d f1644)
        have f11632 : G.Pos u (G.R (G.R y)) v := G.gpm (G.d luv.u0) h f11631 f1753 f1747
        have f11633 : G.Pos u (G.R (G.R y)) w := G.gpm (G.d luw.u0) h f11631 buvw.u2 f1747
        have f11635 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpq f1755 f11631 h (G.c ldu.u2) f1747
        have f11649 : G.Pos u (G.R (G.R y)) b := G.gpn ruv.u2 (G.c f1947) f1749 h (G.d f1644)
        have f11652 : G.Pos u (G.R (G.R y)) (G.R u) := G.gpn f999 (G.c f1947) (G.d f602) h (G.d f1644)
        have f11661 : G.Pos (G.R (G.R v)) (G.R (G.R y)) v := G.gpq (G.c f1916) (G.d f1753) f1768 (G.c h) (G.c f1747)
        have f11663 : G.Pos (G.R (G.R v)) (G.R (G.R y)) w := G.gpq (G.c f1916) (G.d buvw.u2) (G.d lvw.u2) (G.c h) (G.c f1747)
        have f11698 : G.Pos v y a := G.gpq (G.c f1904) (G.c luv.u1) (G.c cv.c2) (G.c f11630) luv.v1
        have f11704 : G.Pos v y (G.R (G.R u)) := G.gpp (G.c f11630) (G.c luv.u2) f11698 (G.d f414) (G.c luv.u1)
        have f11717 : G.Pos v (G.R (G.R y)) (G.R u) := G.gpp (G.d f1862) (G.d f414) (G.c f1950) (G.c f11630) f11704
        have f11724 : G.Pos a (G.R (G.R y)) (G.R u) := G.gpp (G.c f11631) (G.c f872) (G.c f1878) (G.d f19) f942
        have f11748 : G.Pos (G.R (G.R y)) b a := G.gpq f1856 (G.d f11631) f1853 (G.c f11649) f1859
        have f11765 : G.Pos (G.R (G.R y)) v a := G.gpq (G.c f11717) (G.d f11631) (G.c f11724) (G.c f11632) (G.c f11652)
        have f11772 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpp (G.c f11632) (G.c g1879) f11765 (G.d f11635) (G.d f11631)
        have f11779 : G.Pos (G.R (G.R y)) w a := G.gpq f1865 (G.d f11631) f1853 (G.c f11633) f1859
        have f11822 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d ruv.u0) (G.d f11661) (G.d f11632) (G.d f1781) (G.c f1753)
        have f11823 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f11632) rvw.u0 (G.d buvw.u0) f11822 (G.d ruv.u0)
        have f11826 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1775) (G.c f11779) (G.d f11633) (G.c ldw.u2) (G.c luw.u0)
        have f11830 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d ruw.u0) (G.d f11663) (G.d f11633) (G.d f1782) (G.c buvw.u2)
        have f11843 : G.Pos (G.R (G.R y)) b (G.R (G.R d)) := G.gpp (G.c f11649) (G.c g1879) f11748 (G.d f11635) (G.d f11631)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.d f11748), (G.d f11779), (G.d f11765), (G.c f11631), g1879, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f11830), (G.c f11822), (G.c f11649), f11843, (G.c f11823), (G.c f11633), (G.d f11826), (G.c f11632), f11772, (G.d f11635), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
      · exact h
    have f1952 : G.Pos (G.R u) y v := G.rotP rfl (G.cube y).symm (G.cube v).symm g1951
    have g1954 : G.Pos u (G.R w) y := by
      rcases G.gp mu (G.memR mw) my (Dis.n01 disuw) (Dis.n00 disuy) (Dis.n10 diswy) with h | h
      · exact h
      · exfalso
        have f11097 : G.Pos (G.R u) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl h
        have f11098 : G.Pos u y a := G.gpq (G.c f1903) f90 (G.c cu.c2) h f93
        have f11099 : G.Pos u y (G.R (G.R a)) := G.gpp h (G.c f942) f11098 (G.d f520) f90
        have f11100 : G.Pos u b y := G.gpn f11098 ruw.u1 h (G.d cu.c1) f90
        have f11103 : G.Pos u y (G.R (G.R u)) := G.gpp h (G.c f962) f11098 (G.d f968) f90
        have f11104 : G.Pos u v y := G.gpn f11098 (G.d f99) h (G.d luv.u0) f90
        have f11106 : G.Pos u w y := G.gpn f11098 (G.d f30) h (G.d luw.u0) f90
        have f11109 : G.Pos u y (G.R (G.R d)) := G.gpp h (G.c ldu.u2) f11098 (G.d f1265) f90
        have f11114 : G.Pos u (G.R (G.R y)) (G.R w) := G.gpp (G.d f1859) (G.d f968) (G.c f1947) h f11103
        have f11115 : G.Pos u (G.R w) (G.R y) := G.gpm (G.d tu.t0) f11114 h (G.d f792) (G.d f1859)
        have f11116 : G.Pos (G.R w) y (G.R (G.R a)) := G.gpn f520 (G.d tw.t1) (G.c f1914) (G.d h) (G.c f11115)
        have f11129 : G.Pos (G.R (G.R u)) (G.R (G.R y)) w := G.rotP rfl rfl (G.cube w).symm f11097
        have f11130 : G.Pos (G.R u) (G.R y) a := G.gpq (G.c f1912) (G.c f1179) (G.d f872) f11097 f769
        have f11132 : G.Pos (G.R u) (G.R y) (G.R (G.R d)) := G.gpp f11097 (G.c f1190) f11130 f1628 (G.c f1179)
        have f11135 : G.Pos (G.R u) (G.R y) (G.R a) := G.gpq (G.c f1912) f768 (G.c f91) f11097 f769
        have f11138 : G.Pos (G.R u) (G.R y) u := G.gpp f11097 (G.d f20) f11135 (G.c f1005) f768
        have f11146 : G.Pos (G.R u) y (G.R (G.R w)) := G.gpp (G.d tu.t1) (G.c f1005) (G.c g1945) f11097 f11138
        have f11147 : G.Pos (G.R u) (G.R (G.R w)) (G.R (G.R y)) := G.gpm (G.d f790) f11146 f11097 (G.d f1860) (G.d tu.t1)
        have f11148 : G.Pos (G.R (G.R w)) (G.R y) a := G.gpn (G.d f1179) (G.d f797) (G.c f1917) (G.d f11097) (G.c f11147)
        have f11149 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f1628) (G.d f797) (G.d f1908) (G.d f11097) (G.c f11147)
        have f11164 : G.Pos y a b := G.gpp (G.c f11098) f1895 (G.d h1876) (G.d f11100) f1903
        have f11165 : G.Pos y a v := G.gpp (G.c f11098) f1904 (G.d h1876) (G.d f11104) f1903
        have f11174 : G.Pos (G.R (G.R a)) b y := G.gpq (G.c f1054) (G.d f11116) (G.d f11099) (G.d f129) (G.c f520)
        have f11180 : G.Pos (G.R (G.R a)) v y := G.gpq (G.d f1072) (G.d f11116) (G.d f11099) (G.c f521) (G.c f520)
        have f11184 : G.Pos u (G.R (G.R y)) (G.R (G.R a)) := G.gpp (G.d f1859) (G.d f1067) (G.c f1947) f11099 f11103
        have f11227 : G.Pos b y (G.R (G.R d)) := G.gpp (G.c f11100) (G.d f1584) (G.d f11164) (G.c f1743) (G.c cu.c1)
        have f11230 : G.Pos b y (G.R (G.R b)) := G.gpp (G.c f11174) cu.c3 (G.c f11100) (G.d f1042) f1054
        have f11231 : G.Pos b y (G.R (G.R u)) := G.gpp (G.c f11174) (G.c f1749) (G.c f11100) (G.d f1043) f1054
        have f11232 : G.Pos b y v := G.gpp (G.c f11174) (G.c ruv.u0) (G.c f11100) f1055 f1054
        have f11234 : G.Pos b y w := G.gpp (G.c f11174) (G.c ruw.u0) (G.c f11100) f1056 f1054
        have f11239 : G.Pos y (G.R (G.R u)) v := G.gpp (G.c f11103) (G.c f11232) (G.c f11231) (G.d f11104) (G.d f11100)
        have f11240 : G.Pos y (G.R (G.R u)) w := G.gpp (G.c f11103) (G.c f11234) (G.c f11231) (G.d f11106) (G.d f11100)
        have f11248 : G.Pos y (G.R (G.R d)) w := G.gpp (G.c f11109) (G.c f11234) (G.c f11227) (G.d f11106) (G.d f11100)
        have f11278 : G.Pos w u (G.R (G.R y)) := G.gpm (G.d f11129) (G.c f11106) (G.c f1751) (G.d f1865) (G.d f11240)
        have f11280 : G.Pos w (G.R (G.R y)) d := G.gpn bduw.u0 (G.d f1865) (G.d f1892) f11278 (G.c f11106)
        have f11281 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpm f11278 (G.d f11248) (G.c f1775) (G.d f1865) (G.c f11106)
        have f11293 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1775) (G.c f11278) f11109 f11106
        have f11318 : G.Pos u a (G.R (G.R y)) := G.gpn f11114 (G.d luw.u0) (G.c f11278) f90 (G.d f30)
        have f11321 : G.Pos u (G.R (G.R y)) v := G.gpp (G.c f11278) (G.d f99) f11114 buvw.u0 (G.d f30)
        have f11393 : G.Pos (G.R (G.R u)) (G.R (G.R y)) b := G.gpq (G.c f1915) (G.d f1773) (G.c f1733) f11129 (G.d luw.u2)
        have f11408 : G.Pos w a (G.R (G.R y)) := G.gpm (G.d f11129) (G.c ldw.u0) (G.c luw.u2) f11280 bduw.u2
        have f11410 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d ruw.u0) (G.d f11129) f11278 f1773 (G.c f1751)
        have f11414 : G.Pos w v (G.R (G.R y)) := G.gpq (G.c f1766) f11278 (G.d f11129) (G.c buvw.u0) (G.c f1751)
        have f11415 : G.Pos a (G.R (G.R a)) (G.R y) := G.gpq (G.c f872) (G.d f11148) (G.d f11130) (G.d f1011) f1179
        have f11422 : G.Pos a (G.R (G.R u)) (G.R y) := G.gpq f963 (G.d f11148) (G.d f11130) (G.c f1678) f1179
        have f11423 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq f1190 f11422 (G.d f11130) (G.c f1732) f963
        have f11433 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R a)) := G.gpq (G.d f11423) f1912 (G.d f11415) (G.c f11132) (G.c f11130)
        have f11518 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R a)) := G.gpn (G.c f11433) f1908 (G.d f1695) (G.d f800) (G.d f11149)
        have f11569 : G.Pos b a (G.R (G.R y)) := G.gpm (G.d f11393) (G.d f11164) f1733 (G.d f1856) f11231
        have f11570 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f11569) (G.c f11165) (G.d f1853) cv.c1 (G.c f11164)
        have f11574 : G.Pos v (G.R (G.R y)) (G.R (G.R a)) := G.gpp (G.d f1862) (G.d f1091) (G.c f1950) (G.c f11180) (G.d f11239)
        have f11579 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpq (G.c f11574) (G.d f11293) (G.c f11518) (G.c f11321) (G.c f11184)
        have f11586 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f11393) f11227 (G.d f1630) (G.d f1856) f11231
        have f11601 : G.Pos b (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f11393) f11230 (G.c f1143) (G.d f1856) f11231
        have f11602 : G.Pos b v (G.R (G.R y)) := G.gpm f11601 f11232 cv.c3 (G.d f1856) f11230
        have f11609 : G.Pos b u (G.R (G.R y)) := G.gpm (G.d f11393) (G.c f11100) (G.c f1749) (G.d f1856) f11231
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f11569), (G.c f11408), f11570, (G.c f11318), g1879, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f11410), (G.d f11602), (G.d f11609), (G.d f11586), (G.d f11414), (G.d f11278), (G.d f11281), (G.c f11321), f11579, (G.d f11293), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
    have f1955 : G.Pos (G.R u) (G.R (G.R w)) (G.R y) := G.rotP rfl rfl rfl g1954
    have f1956 : G.Pos (G.R (G.R u)) w (G.R (G.R y)) := G.rotP rfl (G.cube w).symm rfl f1955
    have g1957 : G.Pos u (G.R (G.R y)) (G.R (G.R w)) := by
      rcases G.gp mu (G.memR (G.memR mw)) (G.memR (G.memR my)) (Dis.n02 disuw) (Dis.n02 disuy) (Dis.n22 diswy) with h | h
      · exfalso
        have f10579 : G.Pos (G.R u) w y := G.rotP rfl (G.cube w).symm (G.cube y).symm h
        have f10580 : G.Pos u a (G.R (G.R y)) := G.gpm h (G.c f962) f1748 (G.c f1947) (G.d f1645)
        have f10581 : G.Pos u (G.R (G.R y)) v := G.gpm (G.d luv.u0) h f10580 f1754 f1748
        have f10582 : G.Pos u (G.R (G.R y)) w := G.gpm (G.d luw.u0) h f10580 f1756 f1748
        have f10583 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpq f1757 f10580 h (G.c ldu.u2) f1748
        have f10597 : G.Pos u (G.R (G.R y)) b := G.gpn ruw.u2 (G.c f1947) f1749 h (G.d f1645)
        have f10600 : G.Pos u (G.R (G.R y)) (G.R u) := G.gpn f1005 (G.c f1947) (G.d f602) h (G.d f1645)
        have f10609 : G.Pos (G.R (G.R w)) (G.R (G.R y)) v := G.gpq (G.c f1917) (G.d f1754) f1776 (G.c h) (G.c f1748)
        have f10612 : G.Pos (G.R (G.R w)) (G.R (G.R y)) w := G.gpq (G.c f1917) (G.d f1756) f1777 (G.c h) (G.c f1748)
        have f10645 : G.Pos w y a := G.gpq (G.c f1905) (G.c luw.u1) (G.c cw.c2) (G.c f10579) luw.v1
        have f10651 : G.Pos w y (G.R (G.R u)) := G.gpp (G.c f10579) (G.c luw.u2) f10645 (G.d f430) (G.c luw.u1)
        have f10664 : G.Pos w (G.R (G.R y)) (G.R u) := G.gpp (G.d f1865) (G.d f430) (G.c f1956) (G.c f10579) f10651
        have f10671 : G.Pos a (G.R (G.R y)) (G.R u) := G.gpp (G.c f10580) (G.c f872) (G.c f1878) (G.d f19) f942
        have f10692 : G.Pos (G.R (G.R y)) b a := G.gpq f1856 (G.d f10580) f1853 (G.c f10597) f1859
        have f10709 : G.Pos (G.R (G.R y)) w a := G.gpq (G.c f10664) (G.d f10580) (G.c f10671) (G.c f10582) (G.c f10600)
        have f10713 : G.Pos (G.R (G.R y)) v a := G.gpq (G.d f1950) (G.d f10580) f1915 (G.c f10581) (G.d f1947)
        have f10714 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpp (G.c f10581) (G.c g1879) f10713 (G.d f10583) (G.d f10580)
        have f10720 : G.Pos (G.R (G.R y)) w (G.R (G.R d)) := G.gpp (G.c f10582) (G.c g1879) f10709 (G.d f10583) (G.d f10580)
        have f10757 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d ruv.u0) (G.d f10609) (G.d f10581) rvw.u2 (G.c f1754)
        have f10763 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d buvw.u0) (G.d f10609) (G.d f10581) f1786 (G.c f1754)
        have f10775 : G.Pos w (G.R (G.R y)) b := G.gpm (G.d ruw.u0) (G.d f10612) (G.d f10582) f1792 (G.c f1756)
        have f10779 : G.Pos (G.R (G.R y)) b (G.R (G.R d)) := G.gpp (G.c f10597) (G.c g1879) f10692 (G.d f10583) (G.d f10580)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.d f10692), (G.d f10709), (G.d f10713), (G.c f10580), g1879, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c f10775), (G.c f10757), (G.c f10597), f10779, (G.c f10763), (G.c f10582), f10720, (G.c f10581), f10714, (G.d f10583), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
      · exact h
    have f1958 : G.Pos (G.R u) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm g1957
    have f1959 : G.Pos (G.R (G.R u)) (G.R y) (G.R w) := G.rotP rfl rfl rfl f1958
    have g1972 : G.Pos a (G.R b) y := by
      rcases G.gp ma (G.memR mb) my (Dis.n01 disab) (Dis.n00 disay) (Dis.n10 disby) with h | h
      · exact h
      · exfalso
        have f9944 : G.Pos (G.R a) (G.R y) (G.R (G.R b)) := G.rotP rfl rfl rfl h
        have f9945 : G.Pos a y (G.R (G.R a)) := G.gpq h1876 (G.c f871) (G.d f149) h (G.d f61)
        have f9946 : G.Pos a b y := G.gpp hab.t1 h (G.d f14) h1876 (G.d f61)
        have f9948 : G.Pos a u y := G.gpp cu.c2 h f69 h1876 (G.d f61)
        have f9950 : G.Pos a v y := G.gpp cv.c2 h f70 h1876 (G.d f61)
        have f9952 : G.Pos a w y := G.gpp cw.c2 h f71 h1876 (G.d f61)
        have f9956 : G.Pos a y (G.R (G.R d)) := G.gpq h1876 f1270 f1189 h (G.d f61)
        have f9963 : G.Pos a (G.R (G.R y)) (G.R b) := G.gpp (G.d f1853) (G.c f871) (G.c f1878) h f9945
        have f9964 : G.Pos a (G.R b) (G.R y) := G.gpm (G.d ta.t0) f9963 h (G.d f786) (G.d f1853)
        have f9965 : G.Pos (G.R b) y (G.R (G.R a)) := G.gpn (G.d f871) (G.d tb.t1) (G.c f1902) (G.d h) (G.c f9964)
        have f9977 : G.Pos (G.R (G.R a)) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm f9944
        have f10017 : G.Pos (G.R (G.R a)) (G.R a) y := G.gpq (G.c f149) (G.d f9965) (G.d f9945) (G.d f68) f871
        have f10018 : G.Pos (G.R (G.R a)) u y := G.gpq (G.d f942) f10017 (G.d f9945) (G.c f158) (G.c f149)
        have f10019 : G.Pos (G.R (G.R a)) v y := G.gpq (G.d f960) f10017 (G.d f9945) (G.c f160) (G.c f149)
        have f10025 : G.Pos (G.R (G.R a)) b y := G.gpq (G.d f969) (G.d f9965) (G.d f9945) (G.c f83) f871
        have f10069 : G.Pos b y u := G.gpp (G.c f10025) (G.c cu.c1) (G.c f9946) f1054 (G.c f969)
        have f10071 : G.Pos b y v := G.gpp (G.c f10025) (G.c cv.c1) (G.c f9946) f1055 (G.c f969)
        have f10073 : G.Pos b y w := G.gpp (G.c f10025) (G.c cw.c1) (G.c f9946) f1056 (G.c f969)
        have f10075 : G.Pos b y (G.R (G.R d)) := G.gpp (G.c f10025) (G.d f1584) (G.c f9946) (G.d f1218) (G.c f969)
        have f10078 : G.Pos b a (G.R (G.R y)) := G.gpm (G.d f9977) (G.c f9946) (G.c f969) (G.d f1856) (G.c f10025)
        have f10089 : G.Pos y (G.R (G.R d)) u := G.gpp (G.c f9956) (G.c f10069) (G.c f10075) (G.d f9948) (G.d f9946)
        have f10096 : G.Pos y (G.R (G.R d)) v := G.gpp (G.c f9956) (G.c f10071) (G.c f10075) (G.d f9950) (G.d f9946)
        have f10101 : G.Pos y (G.R (G.R d)) w := G.gpp (G.c f9956) (G.c f10073) (G.c f10075) (G.d f9952) (G.d f9946)
        have f10131 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f10078) f9948 (G.d f1853) cu.c1 f9946
        have f10139 : G.Pos u v y := G.gpn (G.c f9948) f1072 (G.c f10018) (G.d luv.u0) (G.c f942)
        have f10140 : G.Pos u w y := G.gpn (G.c f9948) f1073 (G.c f10018) (G.d luw.u0) (G.c f942)
        have f10167 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f10078) f9950 (G.d f1853) cv.c1 f9946
        have f10169 : G.Pos v w y := G.gpn (G.c f9950) f1094 (G.c f10019) (G.d lvw.u0) (G.c f960)
        have f10187 : G.Pos a (G.R (G.R y)) w := G.gpp (G.c f10078) f9952 (G.d f1853) cw.c1 f9946
        have f10324 : G.Pos b u (G.R (G.R y)) := G.gpq f1054 f10078 (G.d f9977) (G.c cu.c1) (G.c f969)
        have f10326 : G.Pos b v (G.R (G.R y)) := G.gpq f1055 f10078 (G.d f9977) (G.c cv.c1) (G.c f969)
        have f10328 : G.Pos b w (G.R (G.R y)) := G.gpq f1056 f10078 (G.d f9977) (G.c cw.c1) (G.c f969)
        have f10330 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1218) f10078 (G.d f9977) (G.d f1584) (G.c f969)
        have f10551 : G.Pos u (G.R (G.R y)) v := G.gpp (G.c f10324) f10139 (G.d f1859) ruv.u0 (G.d f10069)
        have f10552 : G.Pos u (G.R (G.R y)) w := G.gpp (G.c f10324) f10140 (G.d f1859) ruw.u0 (G.d f10069)
        have f10553 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1743) (G.c f10324) (G.d f10089) (G.d f10069)
        have f10556 : G.Pos v (G.R (G.R y)) w := G.gpp (G.c f10326) f10169 (G.d f1862) rvw.u0 (G.d f10071)
        have f10557 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1862) (G.d f1783) (G.c f10326) (G.d f10096) (G.d f10071)
        have f10560 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1865) (G.d f1790) (G.c f10328) (G.d f10101) (G.d f10073)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f10078), f10187, f10167, f10131, g1879, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f10328), (G.d f10326), (G.d f10324), (G.d f10330), (G.c f10556), (G.c f10552), (G.d f10560), (G.c f10551), (G.d f10557), (G.d f10553), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
    have f1973 : G.Pos (G.R a) (G.R (G.R b)) (G.R y) := G.rotP rfl rfl rfl g1972
    have f1977 : G.Pos (G.R (G.R a)) b (G.R (G.R y)) := G.rotP rfl (G.cube b).symm rfl f1973
    have f1978 : G.Pos (G.R a) (G.R (G.R u)) (G.R y) := G.gpq (G.d f950) f1973 f1877 (G.c f1140) (G.d f860)
    have f1980 : G.Pos (G.R a) (G.R (G.R w)) (G.R y) := G.gpq (G.d f1012) f1973 f1877 (G.c f1142) (G.d f860)
    have f1983 : G.Pos (G.R (G.R a)) w (G.R (G.R y)) := G.gpq (G.d f970) f1977 f1878 (G.c f1056) (G.d f969)
    have g1984 : G.Pos b (G.R b) y := by
      rcases G.gp mb (G.memR mb) my (rne01 nb) (Dis.n00 disby) (Dis.n10 disby) with h | h
      · exact h
      · exfalso
        have f9468 : G.Pos (G.R b) (G.R y) (G.R (G.R b)) := G.rotP rfl rfl rfl h
        have f9469 : G.Pos b y a := G.gpq (G.c f1895) f14 (G.c hab.t1) h hab.t2
        have f9471 : G.Pos b y (G.R (G.R b)) := G.gpp h (G.d f884) f9469 (G.d f811) f14
        have f9472 : G.Pos b y u := G.gpp h (G.c cu.c1) f9469 f880 f14
        have f9474 : G.Pos b y v := G.gpp h (G.c cv.c1) f9469 f882 f14
        have f9476 : G.Pos b y w := G.gpp h (G.c cw.c1) f9469 (G.c f905) f14
        have f9479 : G.Pos b y (G.R (G.R d)) := G.gpp h (G.d f1584) f9469 f1463 f14
        have f9505 : G.Pos (G.R (G.R b)) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm f9468
        have f9540 : G.Pos a u y := G.gpq cu.c1 h1876 (G.d f9469) cu.c2 hab.t1
        have f9541 : G.Pos a v y := G.gpq cv.c1 h1876 (G.d f9469) cv.c2 hab.t1
        have f9542 : G.Pos a w y := G.gpq cw.c1 h1876 (G.d f9469) cw.c2 hab.t1
        have f9546 : G.Pos b a (G.R (G.R y)) := G.gpm (G.d f9505) f9469 (G.d f884) (G.d f1856) f9471
        have f9580 : G.Pos b u (G.R (G.R y)) := G.gpm (G.d f9505) f9472 cu.c3 (G.d f1856) f9471
        have f9582 : G.Pos b v (G.R (G.R y)) := G.gpm (G.d f9505) f9474 cv.c3 (G.d f1856) f9471
        have f9584 : G.Pos b w (G.R (G.R y)) := G.gpm (G.d f9505) f9476 cw.c3 (G.d f1856) f9471
        have f9586 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f9505) f9479 (G.d f1128) (G.d f1856) f9471
        have f9610 : G.Pos u v y := G.gpm (G.d f9472) (G.d luv.u0) ruv.u0 (G.c f9540) (G.d cu.c1)
        have f9611 : G.Pos u w y := G.gpm (G.d f9472) (G.d luw.u0) ruw.u0 (G.c f9540) (G.d cu.c1)
        have f9612 : G.Pos u y (G.R (G.R d)) := G.gpn (G.d f1743) (G.c f9540) (G.c ldu.u2) (G.d f9472) (G.d cu.c1)
        have f9615 : G.Pos u a (G.R (G.R y)) := G.gpn (G.d f1859) (G.d cu.c1) (G.c f9580) (G.c f9540) (G.d f9472)
        have f9618 : G.Pos u (G.R (G.R y)) v := G.gpp (G.c f9580) f9610 (G.d f1859) ruv.u0 (G.d f9472)
        have f9620 : G.Pos u (G.R (G.R y)) w := G.gpp (G.c f9580) f9611 (G.d f1859) ruw.u0 (G.d f9472)
        have f9623 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1859) (G.d f1743) (G.c f9580) f9612 (G.d f9472)
        have f9628 : G.Pos y (G.R (G.R d)) v := G.gpp (G.c f9612) (G.c f9474) (G.c f9479) (G.d f9610) (G.c f9472)
        have f9631 : G.Pos y (G.R (G.R d)) w := G.gpp (G.c f9612) (G.c f9476) (G.c f9479) (G.d f9611) (G.c f9472)
        have f9641 : G.Pos v w y := G.gpm (G.d f9474) (G.d lvw.u0) rvw.u0 (G.c f9541) (G.d cv.c1)
        have f9642 : G.Pos v a (G.R (G.R y)) := G.gpn (G.d f1862) (G.d cv.c1) (G.c f9582) (G.c f9541) (G.d f9474)
        have f9646 : G.Pos v (G.R (G.R y)) w := G.gpp (G.c f9582) f9641 (G.d f1862) rvw.u0 (G.d f9474)
        have f9649 : G.Pos v (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1862) (G.d f1783) (G.c f9582) (G.d f9628) (G.d f9474)
        have f9661 : G.Pos w a (G.R (G.R y)) := G.gpn (G.d f1865) (G.d cw.c1) (G.c f9584) (G.c f9542) (G.d f9476)
        have f9667 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpn (G.d f1865) (G.d f1790) (G.c f9584) (G.d f9631) (G.d f9476)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f9546), (G.c f9661), (G.c f9642), (G.c f9615), g1879, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f9584), (G.d f9582), (G.d f9580), (G.d f9586), (G.c f9646), (G.c f9620), (G.d f9667), (G.c f9618), (G.d f9649), (G.d f9623), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
    have f1985 : G.Pos (G.R b) (G.R (G.R b)) (G.R y) := G.rotP rfl rfl rfl g1984
    have f1996 : G.Pos (G.R (G.R b)) (G.R y) (G.R u) := G.gpp (G.c f1973) (G.c f812) (G.c f1985) (G.d f868) (G.c f810)
    have f1997 : G.Pos (G.R (G.R b)) (G.R y) (G.R v) := G.gpp (G.c f1973) (G.c f813) (G.c f1985) (G.d f869) (G.c f810)
    have g2005 : G.Pos b (G.R (G.R y)) w := by
      rcases G.gp mb mw (G.memR (G.memR my)) (Dis.n00 disbw) (Dis.n02 disby) (Dis.n02 diswy) with h | h
      · exfalso
        have f9023 : G.Pos b a (G.R (G.R y)) := G.gpm h (G.c f969) (G.c cw.c1) (G.c f1977) f1056
        have f9024 : G.Pos b u (G.R (G.R y)) := G.gpq (G.c ruw.u0) f9023 h (G.c cu.c1) (G.c cw.c1)
        have f9025 : G.Pos b v (G.R (G.R y)) := G.gpq (G.c rvw.u0) f9023 h (G.c cv.c1) (G.c cw.c1)
        have f9026 : G.Pos b (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1790) f9023 h (G.d f1584) (G.c cw.c1)
        have f9042 : G.Pos w a (G.R (G.R y)) := G.gpn (G.c f1983) (G.d cw.c1) (G.c h) (G.c f970) (G.d f1056)
        have f9043 : G.Pos w u (G.R (G.R y)) := G.gpp (G.c luw.u0) (G.c h) (G.d ruw.u0) f9042 (G.d cw.c1)
        have f9044 : G.Pos w v (G.R (G.R y)) := G.gpp (G.c lvw.u0) (G.c h) (G.d rvw.u0) f9042 (G.d cw.c1)
        have f9045 : G.Pos w (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldw.u2) (G.c h) (G.d f1790) f9042 (G.d cw.c1)
        have f9098 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f9023) (G.d f149) (G.c f1878) hab.t1 f969
        have f9099 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f9023) cu.c2 f9098 cu.c1 hab.t1
        have f9100 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f9023) cv.c2 f9098 cv.c1 hab.t1
        have f9181 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f9099) ruv.u0 (G.d luv.u0) (G.c f9024) (G.d cu.c1)
        have f9182 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpp (G.c ldu.u2) (G.c f9024) (G.d f1743) (G.d f9099) (G.d cu.c1)
        have f9185 : G.Pos (G.R (G.R y)) v (G.R (G.R d)) := G.gpq (G.d f9025) (G.d f9182) (G.d f9026) (G.c f9181) (G.d f9024)
        exact G.no7 ma (G.memR (G.memR my)) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f9023), (G.c f9042), f9100, f9099, g1879, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d h), (G.d f9025), (G.d f9024), (G.d f9026), (G.d f9044), (G.d f9043), (G.d f9045), (G.c f9181), f9185, (G.d f9182), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
      · exact h
    have f2006 : G.Pos (G.R b) y (G.R w) := G.rotP rfl (G.cube y).symm rfl g2005
    have f2007 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl f2006
    have g2008 : G.Pos b (G.R d) y := by
      rcases G.gp mb (G.memR md) my (Dis.n01 disbd) (Dis.n00 disby) (Dis.n10 disdy) with h | h
      · exact h
      · exfalso
        have f8648 : G.Pos (G.R b) (G.R y) (G.R (G.R d)) := G.rotP rfl rfl rfl h
        have f8675 : G.Pos (G.R b) (G.R y) a := G.gpq (G.c f1902) (G.c f1270) (G.d f871) f8648 f878
        have f8676 : G.Pos (G.R b) y (G.R (G.R d)) := G.gpp (G.d tb.t1) (G.c f1270) (G.c g1972) f8648 f8675
        have f8688 : G.Pos (G.R b) (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f787) f8676 f8648 (G.d f1857) (G.d tb.t1)
        have f8689 : G.Pos (G.R (G.R d)) (G.R y) a := G.gpn (G.d f1270) (G.d f800) (G.d g1879) (G.d f8648) (G.c f8688)
        have f8690 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpm (G.d f8648) (G.c f1896) (G.c f1490) (G.d f800) (G.c f8688)
        have f8693 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpm (G.d f8648) f1908 (G.d f1565) (G.d f800) (G.c f8688)
        have f8694 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpm (G.d f8648) f1909 (G.c f1474) (G.d f800) (G.c f8688)
        have f8695 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpm (G.d f8648) f1910 (G.c f1609) (G.d f800) (G.c f8688)
        have f8852 : G.Pos a (G.R (G.R a)) (G.R y) := G.gpq (G.c f871) (G.d f8689) (G.d f8675) (G.d f1184) f1270
        have f8855 : G.Pos a (G.R (G.R y)) (G.R b) := G.gpn (G.d f8675) (G.c f1878) (G.c f871) (G.d f786) f8852
        have f8856 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f8675) (G.d f1911) (G.c f885) (G.d f786) f8855
        have f8859 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f8675) (G.d f1917) (G.d f1131) (G.d f786) f8855
        have f8860 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f8675) g1882 f1357 (G.d f786) f8855
        have f8861 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f8675) g1885 f1358 (G.d f786) f8855
        have f8933 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f8690) f1477 (G.c f1973) f1455 f1484
        have f8934 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f8690) f1585 (G.c f1973) f1697 f1484
        have f8942 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f8693) (G.d f1505) (G.c f1980) (G.c f1641) f1680
        have f8943 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f8693) (G.d f1604) (G.c f1980) (G.c f1727) f1680
        have f8945 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1794) (G.c f8694) (G.d f1592) (G.d f8933) (G.d f1455)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1445), (G.c f1688), (G.d f1762), (G.c f1015), (G.d f8689), (G.d f1600), (G.d f1664), (G.c f1297), f8860, (G.d f1730), (G.c f1430), f8861, (G.c f1137), f8859, f8856, (G.c f1592), (G.d f1641), (G.c f1455), f8694, (G.d f1727), (G.c f1697), f8695, (G.c f1496), f8693, f8690, (G.d f1809), (G.c f1794), f8945, (G.c f1483), (G.d f8942), (G.d f8933), (G.c f1553), (G.d f8943), (G.d f8934), (G.d f2007)⟩
    have f2009 : G.Pos (G.R b) (G.R (G.R d)) (G.R y) := G.rotP rfl rfl rfl g2008
    have f2012 : G.Pos (G.R (G.R b)) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl f2009
    have g2017 : G.Pos b (G.R (G.R d)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR my) (Dis.n02 disbd) (Dis.n01 disby) (Dis.n21 disdy) with h | h
      · exact h
      · exfalso
        have f8145 : G.Pos (G.R b) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm h
        have f8146 : G.Pos (G.R (G.R d)) a (G.R y) := G.gpp f1584 (G.c f2009) (G.d f1270) (G.d h) (G.d f1463)
        have f8147 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1128) f8146 (G.d h) (G.d f1015) f1584
        have f8148 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R u)) := G.gpm (G.c f1630) f8146 (G.d h) (G.d f1732) f1584
        have f8151 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpm f1456 f8146 (G.d h) (G.d f1445) f1584
        have f8152 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpm f1698 f8146 (G.d h) (G.d f1688) f1584
        have f8161 : G.Pos (G.R y) (G.R (G.R b)) b := G.gpp (G.c f8147) (G.c tb.t0) (G.c tb.t2) (G.c h) (G.c td.t2)
        have f8167 : G.Pos (G.R y) (G.R (G.R e)) b := G.gpp (G.c f8151) (G.c tb.t0) (G.c te.t2) (G.c h) (G.c td.t2)
        have f8170 : G.Pos (G.R (G.R b)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f8145
        have f8186 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R b) := G.gpq f1855 (G.c f8145) f1857 (G.d f2012) f1868
        have f8195 : G.Pos a (G.R y) (G.R (G.R a)) := G.gpp (G.d f786) (G.d f1184) (G.c f8146) (G.c f1878) g1879
        have f8196 : G.Pos a (G.R (G.R d)) y := G.gpm (G.d f1853) (G.c f8146) g1879 (G.d ta.t0) (G.d f786)
        have f8197 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpn (G.d td.t2) (G.d f1015) (G.c f8196) f8147 f8146
        have f8198 : G.Pos (G.R (G.R d)) (G.R (G.R u)) y := G.gpn (G.d td.t2) (G.d f1732) (G.c f8196) f8148 f8146
        have f8201 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d td.t2) (G.d f1445) (G.c f8196) f8151 f8146
        have f8202 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d td.t2) (G.d f1688) (G.c f8196) f8152 f8146
        have f8203 : G.Pos (G.R y) (G.R b) a := G.gpp (G.d f2009) (G.c ta.t0) (G.c tb.t1) (G.d f8146) (G.c td.t2)
        have f8205 : G.Pos (G.R y) (G.R (G.R u)) a := G.gpp (G.c f8148) (G.c ta.t0) (G.c tu.t2) (G.d f8146) (G.c td.t2)
        have f8210 : G.Pos (G.R y) (G.R (G.R e)) a := G.gpp (G.c f8151) (G.c ta.t0) (G.c te.t2) (G.d f8146) (G.c td.t2)
        have f8212 : G.Pos (G.R y) (G.R (G.R f)) a := G.gpp (G.c f8152) (G.c ta.t0) (G.c tf.t2) (G.d f8146) (G.c td.t2)
        have f8214 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R u)) := G.gpq (G.d f8147) f1140 f1492 (G.c f1973) f1484
        have f8222 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R y) := G.gpq f1455 (G.c f8161) (G.d f8147) f1324 f1128
        have f8223 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R y) := G.gpq f1697 (G.c f8161) (G.d f8147) f1431 f1128
        have f8224 : G.Pos (G.R (G.R b)) y b := G.gpp (G.c f8197) (G.c f8161) (G.d tb.t2) f1128 (G.d f8147)
        have f8228 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f8197) f8222 (G.d tb.t2) f1455 (G.d f8147)
        have f8229 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f8197) f8223 (G.d tb.t2) f1697 (G.d f8147)
        have f8234 : G.Pos (G.R y) (G.R (G.R u)) (G.R (G.R e)) := G.gpp (G.c f8214) (G.c f8151) (G.c f8148) (G.d f8222) (G.c f8147)
        have f8235 : G.Pos (G.R y) (G.R (G.R u)) (G.R (G.R f)) := G.gpp (G.c f8214) (G.c f8152) (G.c f8148) (G.d f8223) (G.c f8147)
        have f8261 : G.Pos (G.R (G.R u)) y (G.R (G.R e)) := G.gpp (G.c f8198) (G.c f8234) (G.d tu.t2) f1624 (G.d f8148)
        have f8262 : G.Pos (G.R (G.R u)) y (G.R (G.R f)) := G.gpp (G.c f8198) (G.c f8235) (G.d tu.t2) f1720 (G.d f8148)
        have f8298 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpm f1795 (G.d f8151) (G.c f8167) (G.d f1592) (G.d f1456)
        have f8301 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) (G.d f1592) (G.c f8201) f8298 (G.d f8151)
        have f8413 : G.Pos (G.R (G.R b)) y (G.R a) := G.gpp f8224 (G.c f312) f8170 (G.c f904) (G.d f1057)
        have f8414 : G.Pos (G.R (G.R b)) y (G.R b) := G.gpp f8413 (G.d f126) f8170 (G.c f810) (G.c f312)
        have f8416 : G.Pos (G.R (G.R b)) y (G.R (G.R u)) := G.gpp f8413 (G.c f371) f8170 f1140 (G.c f312)
        have f8559 : G.Pos (G.R (G.R b)) y a := G.gpn (G.c f1911) f8414 f885 (G.d f1855) (G.c f8186)
        have f8566 : G.Pos a (G.R (G.R a)) y := G.gpm g1972 f8195 (G.c f871) (G.d ta.t0) (G.d f8203)
        have f8568 : G.Pos a (G.R (G.R u)) y := G.gpm f8566 (G.d f8205) (G.d f949) (G.d ta.t0) f8195
        have f8573 : G.Pos a (G.R (G.R e)) y := G.gpm f8566 (G.d f8210) (G.d f1330) (G.d ta.t0) f8195
        have f8574 : G.Pos a (G.R (G.R f)) y := G.gpm f8566 (G.d f8212) (G.d f1434) (G.d ta.t0) f8195
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) my
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), f8196, (G.d f1600), (G.d f1638), (G.c f1297), f8573, (G.d f1723), (G.c f1430), f8574, (G.c f1135), f8568, (G.d f8559), (G.c f1592), (G.c f1624), (G.c f1455), f8201, (G.c f1720), (G.c f1697), f8202, (G.c f1492), f8198, f8197, (G.c f1806), (G.c f1794), f8301, (G.c f1479), (G.d f8261), (G.d f8228), (G.c f1549), (G.d f8262), (G.d f8229), (G.d f8416)⟩
    have f2018 : G.Pos (G.R b) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl g2017
    have f2019 : G.Pos (G.R (G.R d)) (G.R y) (G.R a) := G.gpp (G.c g2017) (G.d f282) (G.c f2009) (G.c f355) (G.d f1463)
    have f2020 : G.Pos (G.R (G.R d)) (G.R y) u := G.gpp (G.c g2017) (G.d ldu.v2) f2019 f1743 (G.c f355)
    have f2021 : G.Pos (G.R (G.R d)) (G.R y) v := G.gpp (G.c g2017) (G.d ldv.v2) f2019 f1783 (G.c f355)
    have f2022 : G.Pos (G.R (G.R d)) (G.R y) w := G.gpp (G.c g2017) (G.d ldw.v2) f2019 f1790 (G.c f355)
    have f2026 : G.Pos (G.R (G.R d)) (G.R y) (G.R u) := G.gpp (G.c g2017) (G.d f1234) (G.c f2009) (G.c f1233) (G.d f1463)
    have f2027 : G.Pos (G.R (G.R d)) (G.R y) (G.R v) := G.gpp (G.c g2017) (G.d f1256) (G.c f2009) (G.c f1255) (G.d f1463)
    have f2029 : G.Pos (G.R (G.R b)) (G.R d) y := G.rotP rfl rfl (G.cube y).symm f2018
    have f2030 : G.Pos d (G.R (G.R y)) (G.R (G.R a)) := G.gpp (G.c f2018) (G.d f1022) (G.c f2012) (G.d f138) (G.d f815)
    have f2031 : G.Pos d (G.R (G.R y)) (G.R u) := G.gpp (G.c f2018) f212 f2030 rdu.v1 (G.d f138)
    have f2032 : G.Pos d (G.R (G.R y)) (G.R v) := G.gpp (G.c f2018) f213 f2030 rdv.v1 (G.d f138)
    have f2040 : G.Pos (G.R a) (G.R (G.R e)) (G.R y) := G.gpq (G.d f1331) (G.d f2019) f1877 (G.d f1506) (G.d f1185)
    have f2041 : G.Pos (G.R a) (G.R (G.R f)) (G.R y) := G.gpq (G.d f1435) (G.d f2019) f1877 (G.d f1605) (G.d f1185)
    have f2042 : G.Pos (G.R u) (G.R (G.R e)) (G.R y) := G.gpq f390 (G.d f2026) (G.c f1912) (G.d f1516) f348
    have f2044 : G.Pos (G.R v) (G.R (G.R e)) (G.R y) := G.gpq f482 (G.d f2027) (G.c f1913) (G.d f1526) f442
    have f2048 : G.Pos (G.R d) y a := G.gpp (G.c f2029) (G.d f971) (G.c g2008) (G.d f1134) (G.c f1057)
    have f2049 : G.Pos (G.R d) y (G.R (G.R u)) := G.gpp (G.c f2029) (G.c f1191) f2048 f371 (G.d f1134)
    have f2053 : G.Pos (G.R d) y (G.R (G.R e)) := G.gpp (G.c f2029) f1278 f2048 f216 (G.d f1134)
    have f2054 : G.Pos (G.R d) y (G.R (G.R f)) := G.gpp (G.c f2029) f1280 f2048 f294 (G.d f1134)
    have f2066 : G.Pos a (G.R e) y := G.gpq (G.d f180) (G.d f2048) h1876 (G.c f1017) (G.d f179)
    have g2074 : G.Pos b (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disbd) (Dis.n02 disby) (Dis.n22 disdy) with h | h
      · exfalso
        have f7786 : G.Pos (G.R b) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f7787 : G.Pos b a (G.R (G.R y)) := G.gpm h (G.c f969) (G.d f1584) (G.c f1977) (G.d f1218)
        have f7817 : G.Pos (G.R (G.R b)) (G.R d) (G.R y) := G.rotP rfl rfl rfl f7786
        have f7860 : G.Pos a (G.R (G.R y)) (G.R d) := G.gpp (G.c f7787) (G.c f875) (G.c f1878) f971 f969
        have f7941 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpn f1134 (G.c f1973) (G.d f941) f7817 (G.c f312)
        have f7949 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn (G.c f1176) (G.c f1973) f1484 f7817 (G.c f312)
        have f7951 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn (G.c f216) (G.c f1973) f1477 f7817 (G.c f312)
        have f7953 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpn (G.c f294) (G.c f1973) f1585 f7817 (G.c f312)
        have f7955 : G.Pos (G.R d) (G.R y) a := G.gpq (G.d f1881) (G.d f1134) (G.d f875) (G.c f7817) f314
        have f8063 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpm (G.d f7955) (G.d f1917) f1201 (G.d f786) f7860
        have f8064 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f7955) g1879 f1205 (G.d f786) f7860
        have f8065 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f7955) g1882 (G.d f1278) (G.d f786) f7860
        have f8066 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f7955) g1885 (G.d f1280) (G.d f786) f7860
        have f8123 : G.Pos (G.R (G.R d)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1496) (G.c f8064) f1762 (G.d f7949) (G.d f1015)
        have f8124 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1455) (G.c f8064) (G.d f1445) (G.d f7949) (G.d f1015)
        have f8125 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1697) (G.c f8064) (G.d f1688) (G.d f7949) (G.d f1015)
        have f8132 : G.Pos (G.R (G.R e)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1483) (G.c f8065) f1664 (G.d f7951) (G.d f1297)
        have f8133 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1794) (G.c f8065) f1600 (G.d f7951) (G.d f1297)
        have f8137 : G.Pos (G.R (G.R f)) (G.R (G.R w)) (G.R y) := G.gpp (G.c f1553) (G.c f8066) f1730 (G.d f7953) (G.d f1430)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1445), (G.c f1688), (G.d f1762), (G.c f1015), f8064, (G.d f1600), (G.d f1664), (G.c f1297), f8065, (G.d f1730), (G.c f1430), f8066, (G.c f1137), f8063, (G.d f7941), (G.c f1592), (G.d f1641), (G.c f1455), f8124, (G.d f1727), (G.c f1697), f8125, (G.c f1496), f8123, (G.d f7949), (G.d f1809), (G.c f1794), f8133, (G.c f1483), f8132, (G.d f7951), (G.c f1553), f8137, (G.d f7953), (G.d f2007)⟩
      · exact h
    have f2075 : G.Pos (G.R b) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm g2074
    have f2080 : G.Pos (G.R (G.R b)) (G.R y) (G.R d) := G.rotP rfl rfl rfl f2075
    have f2085 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R u)) := G.gpp (G.c f1973) (G.c f371) f2080 f1140 (G.c f312)
    have f2087 : G.Pos (G.R (G.R b)) (G.R y) (G.R e) := G.gpp (G.c f1973) (G.c f204) f2080 (G.c f610) (G.c f312)
    have g2089 : G.Pos b (G.R (G.R e)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR me)) (G.memR my) (Dis.n02 disbe) (Dis.n01 disby) (Dis.n21 disey) with h | h
      · exact h
      · exfalso
        have f7316 : G.Pos (G.R b) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm h
        have f7317 : G.Pos b a (G.R y) := G.gpm g2017 (G.d f1501) (G.d f1584) h (G.c f1456)
        have f7322 : G.Pos b (G.R y) (G.R (G.R f)) := G.gpn (G.d f1702) h (G.c f1795) f7317 (G.d f1501)
        have f7324 : G.Pos b (G.R y) (G.R a) := G.gpn (G.d f355) h (G.d f349) g2017 (G.c f1456)
        have f7325 : G.Pos b (G.R (G.R e)) y := G.gpm (G.c f1895) h (G.d f349) (G.d tb.t0) f7324
        have f7328 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpn (G.d f1128) h (G.d f1324) g2017 (G.c f1456)
        have f7331 : G.Pos b (G.R y) (G.R (G.R u)) := G.gpn (G.d f1630) h (G.c f1507) g2017 (G.c f1456)
        have f7340 : G.Pos (G.R (G.R e)) a (G.R y) := G.gpp f1501 (G.c f2040) (G.d f1332) (G.d h) (G.c f349)
        have f7341 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1324) f7340 (G.d h) (G.d f1297) f1501
        have f7342 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R u)) := G.gpm f1507 f7340 (G.d h) f1638 f1501
        have f7345 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R y) := G.gpq f1445 (G.d h) f7340 (G.d f1456) f1501
        have f7351 : G.Pos (G.R (G.R b)) y (G.R e) := G.rotP rfl (G.cube y).symm rfl f7316
        have f7386 : G.Pos a (G.R y) (G.R a) := G.gpp (G.c f7317) f1332 (G.c f7340) hab.t1 (G.c f1501)
        have f7401 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f7317) (G.c f1445) (G.c f7340) (G.c f1584) (G.c f1501)
        have f7404 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpq (G.d f1973) (G.d f7317) (G.c f7386) (G.c f7328) (G.c f7324)
        have f7405 : G.Pos (G.R y) (G.R (G.R u)) a := G.gpq (G.d f1978) (G.d f7317) (G.c f7386) (G.c f7331) (G.c f7324)
        have f7408 : G.Pos (G.R y) (G.R (G.R f)) a := G.gpq (G.d f2041) (G.d f7317) (G.c f7386) (G.c f7322) (G.c f7324)
        have f7410 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.c f7328) (G.c f7401) f7404 (G.d g2017) (G.d f7317)
        have f7411 : G.Pos (G.R y) (G.R (G.R u)) (G.R (G.R d)) := G.gpp (G.c f7331) (G.c f7401) f7405 (G.d g2017) (G.d f7317)
        have f7417 : G.Pos (G.R y) (G.R (G.R f)) (G.R (G.R d)) := G.gpp (G.c f7322) (G.c f7401) f7408 (G.d g2017) (G.d f7317)
        have f7483 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R b)) := G.gpm (G.c f1431) (G.c f7408) (G.d f7322) (G.d f1430) f1702
        have f7484 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R u)) := G.gpm f1704 (G.c f7408) (G.d f7322) f1723 f1702
        have f7508 : G.Pos (G.R (G.R e)) y a := G.gpn (G.c f1278) (G.c f7325) f1501 (G.d f2053) (G.c f1349)
        have f7509 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp f7508 (G.d f1456) (G.c f7325) f1445 f1501
        have f7510 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f7325) f1600 f7508 f1795 f1501
        have f7512 : G.Pos (G.R (G.R e)) (G.R (G.R b)) y := G.gpm (G.d f2053) (G.c f1324) (G.d f216) (G.c f7325) (G.c f1349)
        have f7513 : G.Pos (G.R (G.R e)) (G.R (G.R u)) y := G.gpm (G.d f2053) f1507 (G.d f252) (G.c f7325) (G.c f1349)
        have f7607 : G.Pos a (G.R (G.R b)) y := G.gpm (G.d f7508) (G.d f7404) (G.c f1297) (G.d ta.t0) (G.c f7340)
        have f7608 : G.Pos a (G.R (G.R u)) y := G.gpm (G.d f7508) (G.d f7405) (G.d f1638) (G.d ta.t0) (G.c f7340)
        have f7611 : G.Pos a (G.R (G.R f)) y := G.gpm (G.d f7508) (G.d f7408) (G.d f1600) (G.d ta.t0) (G.c f7340)
        have f7615 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f7512) (G.d f7483) (G.d tb.t2) f1794 (G.d f7341)
        have f7619 : G.Pos (G.R (G.R u)) y (G.R (G.R f)) := G.gpp (G.c f7513) (G.d f7484) (G.d tu.t2) f1806 (G.d f7342)
        have f7628 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpm (G.d f7509) (G.d f7410) (G.c f1455) (G.d td.t2) (G.c f7345)
        have f7629 : G.Pos (G.R (G.R d)) (G.R (G.R u)) y := G.gpm (G.d f7509) (G.d f7411) (G.c f1624) (G.d td.t2) (G.c f7345)
        have f7632 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f7509) (G.d f7417) (G.c f1592) (G.d td.t2) (G.c f7345)
        have f7641 : G.Pos (G.R (G.R b)) y (G.R (G.R u)) := G.gpp (G.c f7607) (G.c f594) f7351 f1135 f1138
        have f7757 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f7401 f1189 (G.d ta.t0) f7386
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) my
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), f7757, (G.d f1600), (G.d f1638), (G.c f1297), (G.d f7508), (G.d f1723), (G.c f1430), f7611, (G.c f1135), f7608, f7607, (G.c f1592), (G.c f1624), (G.c f1455), (G.d f7509), (G.c f1720), (G.c f1697), f7632, (G.c f1492), f7629, f7628, (G.c f1806), (G.c f1794), f7510, (G.c f1479), f7513, f7512, (G.c f1549), (G.d f7619), (G.d f7615), (G.d f7641)⟩
    have f2090 : G.Pos (G.R b) e (G.R (G.R y)) := G.rotP rfl (G.cube e).symm rfl g2089
    have f2091 : G.Pos (G.R (G.R e)) (G.R y) u := G.gpp (G.c g2089) (G.d leu.v2) (G.c f2040) f1813 (G.c f349)
    have f2092 : G.Pos (G.R (G.R e)) (G.R y) v := G.gpp (G.c g2089) (G.d lev.v2) (G.c f2040) f1827 (G.c f349)
    have f2097 : G.Pos (G.R (G.R b)) (G.R e) y := G.rotP rfl rfl (G.cube y).symm f2090
    have f2107 : G.Pos (G.R e) y (G.R (G.R d)) := G.gpp (G.c f2097) (G.c f1206) (G.c f2066) (G.d f1457) (G.d f1138)
    have f2108 : G.Pos (G.R e) y (G.R (G.R e)) := G.gpp (G.c f2097) (G.c f1340) (G.c f2066) f1325 (G.d f1138)
    have g2110 : G.Pos b (G.R (G.R f)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR mf)) (G.memR my) (Dis.n02 disbf) (Dis.n01 disby) (Dis.n21 disfy) with h | h
      · exact h
      · exfalso
        have f6849 : G.Pos (G.R b) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm h
        have f6850 : G.Pos b a (G.R y) := G.gpm g2017 (G.d f1702) (G.d f1584) h (G.c f1698)
        have f6856 : G.Pos b (G.R y) (G.R a) := G.gpn (G.d f355) h (G.d f443) g2017 (G.c f1698)
        have f6857 : G.Pos b (G.R (G.R f)) y := G.gpm (G.c f1895) h (G.d f443) (G.d tb.t0) f6856
        have f6860 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpn (G.d f1128) h (G.d f1431) g2017 (G.c f1698)
        have f6863 : G.Pos b (G.R y) (G.R (G.R u)) := G.gpn (G.d f1630) h (G.c f1704) g2017 (G.c f1698)
        have f6872 : G.Pos (G.R (G.R f)) a (G.R y) := G.gpp f1702 (G.c f2041) (G.d f1333) (G.d h) (G.c f443)
        have f6877 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R y) := G.gpq f1688 (G.d h) f6872 (G.d f1698) f1702
        have f6878 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R y) := G.gpq (G.c f1600) (G.d h) f6872 (G.d f1795) f1702
        have f6883 : G.Pos (G.R (G.R b)) y (G.R f) := G.rotP rfl (G.cube y).symm rfl f6849
        have f6917 : G.Pos a (G.R y) (G.R a) := G.gpp (G.c f6850) f1333 (G.c f6872) hab.t1 (G.c f1702)
        have f6930 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f6850) (G.c f1688) (G.c f6872) (G.c f1584) (G.c f1702)
        have f6933 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f6850) (G.d f1600) (G.c f6872) (G.c f1501) (G.c f1702)
        have f6936 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpq (G.d f1973) (G.d f6850) (G.c f6917) (G.c f6860) (G.c f6856)
        have f6937 : G.Pos (G.R y) (G.R (G.R u)) a := G.gpq (G.d f1978) (G.d f6850) (G.c f6917) (G.c f6863) (G.c f6856)
        have f6942 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.c f6860) (G.c f6930) f6936 (G.d g2017) (G.d f6850)
        have f6943 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R e)) := G.gpp (G.c f6860) (G.c f6933) f6936 (G.d g2089) (G.d f6850)
        have f6944 : G.Pos (G.R y) (G.R (G.R u)) (G.R (G.R d)) := G.gpp (G.c f6863) (G.c f6930) f6937 (G.d g2017) (G.d f6850)
        have f6945 : G.Pos (G.R y) (G.R (G.R u)) (G.R (G.R e)) := G.gpp (G.c f6863) (G.c f6933) f6937 (G.d g2089) (G.d f6850)
        have f7038 : G.Pos (G.R (G.R f)) y a := G.gpn (G.c f1280) (G.c f6857) f1702 (G.d f2054) (G.c f1350)
        have f7039 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp f7038 (G.d f1698) (G.c f6857) f1688 f1702
        have f7040 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpp f7038 (G.d f1795) (G.c f6857) (G.c f1600) f1702
        have f7042 : G.Pos (G.R (G.R f)) (G.R (G.R b)) y := G.gpm (G.d f2054) (G.c f1431) (G.d f294) (G.c f6857) (G.c f1350)
        have f7043 : G.Pos (G.R (G.R f)) (G.R (G.R u)) y := G.gpm (G.d f2054) f1704 (G.d f325) (G.c f6857) (G.c f1350)
        have f7138 : G.Pos a (G.R (G.R b)) y := G.gpm (G.d f7038) (G.d f6936) (G.c f1430) (G.d ta.t0) (G.c f6872)
        have f7139 : G.Pos a (G.R (G.R u)) y := G.gpm (G.d f7038) (G.d f6937) (G.d f1723) (G.d ta.t0) (G.c f6872)
        have f7154 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpn (G.d f1445) (G.c f6877) (G.c f1592) (G.d f6930) (G.d f1688)
        have f7155 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpm (G.d f7039) (G.d f6942) (G.c f1697) (G.d td.t2) (G.c f6877)
        have f7156 : G.Pos (G.R (G.R d)) (G.R (G.R u)) y := G.gpm (G.d f7039) (G.d f6944) (G.c f1720) (G.d td.t2) (G.c f6877)
        have f7159 : G.Pos (G.R (G.R e)) (G.R (G.R b)) y := G.gpm (G.d f7040) (G.d f6943) (G.c f1794) (G.d te.t2) (G.c f6878)
        have f7160 : G.Pos (G.R (G.R e)) (G.R (G.R u)) y := G.gpm (G.d f7040) (G.d f6945) (G.c f1806) (G.d te.t2) (G.c f6878)
        have f7172 : G.Pos (G.R (G.R b)) y (G.R (G.R u)) := G.gpp (G.c f7138) (G.c f679) f6883 f1135 f1139
        have f7287 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f6930 f1189 (G.d ta.t0) f6917
        have f7288 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 f6933 f1332 (G.d ta.t0) f6917
        have f7293 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d td.t2) (G.d f1445) (G.c f7287) f7154 (G.d f6930)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) my
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), f7287, (G.d f1600), (G.d f1638), (G.c f1297), f7288, (G.d f1723), (G.c f1430), (G.d f7038), (G.c f1135), f7139, f7138, (G.c f1592), (G.c f1624), (G.c f1455), f7293, (G.c f1720), (G.c f1697), (G.d f7039), (G.c f1492), f7156, f7155, (G.c f1806), (G.c f1794), (G.d f7040), (G.c f1479), f7160, f7159, (G.c f1549), f7043, f7042, (G.d f7172)⟩
    have g2131 : G.Pos u (G.R y) v := by
      rcases G.gp mu mv (G.memR my) (Dis.n00 disuv) (Dis.n01 disuy) (Dis.n01 disvy) with h | h
      · exfalso
        have f6367 : G.Pos (G.R u) (G.R v) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f6368 : G.Pos u a (G.R y) := G.gpq (G.c ldu.u2) h (G.d f2020) (G.d luv.u0) (G.d f1767)
        have f6369 : G.Pos u (G.R y) e := G.gpm (G.d beuv.u0) f6368 h (G.c leu.u0) (G.d luv.u0)
        have f6370 : G.Pos u (G.R y) (G.R e) := G.gpm (G.d f982) f6368 h (G.c leu.u1) (G.d luv.u0)
        have f6374 : G.Pos u (G.R y) (G.R a) := G.gpm (G.d luv.v0) (G.d f2020) h ldu.v2 (G.d f1767)
        have f6376 : G.Pos u (G.R y) (G.R (G.R a)) := G.gpm f1072 (G.d f2020) h (G.d f1219) (G.d f1767)
        have f6378 : G.Pos u b (G.R y) := G.gpq (G.d f1743) h (G.d f2020) ruv.u0 (G.d f1767)
        have f6380 : G.Pos u (G.R y) (G.R (G.R b)) := G.gpm (G.d f976) (G.d f2020) h (G.d f1735) (G.d f1767)
        have f6382 : G.Pos u (G.R y) (G.R (G.R u)) := G.gpm f1750 (G.d f2020) h f1752 (G.d f1767)
        have f6390 : G.Pos v a (G.R y) := G.gpm (G.d f2021) (G.c luv.u0) (G.c ldv.u2) (G.c h) (G.c f1767)
        have f6410 : G.Pos (G.R (G.R u)) (G.R (G.R v)) y := G.rotP rfl rfl (G.cube y).symm f6367
        have f6427 : G.Pos (G.R u) (G.R (G.R y)) (G.R (G.R u)) := G.gpm f416 (G.d f2031) f6367 f392 (G.d bduv.v1)
        have f6445 : G.Pos (G.R v) (G.R (G.R y)) (G.R (G.R b)) := G.gpn f952 (G.c f6367) (G.c f913) (G.d f2032) (G.c bduv.v1)
        have f6457 : G.Pos (G.R y) (G.R a) a := G.gpp (G.c f6374) (G.c ta.t0) (G.c ta.t1) (G.d f6368) (G.c tu.t0)
        have f6460 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpp (G.c f6380) (G.c ta.t0) (G.c tb.t2) (G.d f6368) (G.c tu.t0)
        have f6478 : G.Pos u (G.R (G.R u)) y := G.gpm (G.d f1920) f6382 f1079 (G.d tu.t0) f6369
        have f6503 : G.Pos (G.R e) (G.R (G.R d)) (G.R y) := G.gpq f199 (G.d f6370) (G.d f1884) f1286 (G.c f584)
        have f6504 : G.Pos (G.R e) (G.R (G.R e)) (G.R y) := G.gpq f843 (G.d f6370) (G.d f1884) f1361 (G.c f584)
        have f6510 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.gpq (G.c f2087) (G.c f2020) (G.d f6503) (G.c f6380) (G.c f6370)
        have f6511 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R e)) := G.gpq (G.c f2087) (G.c f2091) (G.d f6504) (G.c f6380) (G.c f6370)
        have f6552 : G.Pos (G.R y) (G.R a) b := G.gpp (G.c f6374) (G.d g2017) (G.c f2019) (G.d f6378) (G.c f2020)
        have f6562 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R y) := G.gpp f1067 (G.c f1877) f950 (G.d f6376) (G.c f158)
        have f6566 : G.Pos (G.R y) (G.R (G.R a)) b := G.gpq (G.d f1877) (G.d f6378) f6552 (G.c f6376) (G.c f6374)
        have f6569 : G.Pos (G.R y) (G.R (G.R u)) b := G.gpq (G.d f6562) (G.d f6378) f6566 (G.c f6382) (G.c f6376)
        have f6614 : G.Pos (G.R (G.R u)) y b := G.gpp (G.c f6478) (G.c f6569) (G.d tu.t2) (G.d f1749) (G.d f6382)
        have f6641 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f6390) (G.c f1015) (G.d f6460) ldv.u2 f921
        have f6642 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f6390) (G.c f1297) (G.d f6460) lev.u2 f921
        have f6643 : G.Pos a (G.R y) (G.R (G.R f)) := G.gpp (G.c f6390) (G.c f1430) (G.d f6460) lfv.u2 f921
        have f6671 : G.Pos (G.R (G.R u)) y a := G.gpm (G.d f1667) (G.d f2049) f6410 (G.d f1191) (G.d f415)
        have f6672 : G.Pos (G.R (G.R u)) y (G.R (G.R d)) := G.gpq f6410 f1732 f1634 f6671 (G.d f1667)
        have f6674 : G.Pos (G.R (G.R u)) y (G.R (G.R e)) := G.gpq f6410 (G.c f1638) f1631 f6671 (G.d f1667)
        have f6676 : G.Pos (G.R (G.R u)) y (G.R (G.R f)) := G.gpq f6410 (G.c f1723) f1650 f6671 (G.d f1667)
        have f6677 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R v)) := G.gpn (G.d f1667) (G.d f1858) f6410 (G.c f1915) f6671
        have f6679 : G.Pos (G.R (G.R u)) y (G.R a) := G.gpq f6410 (G.c f499) f1736 f6614 (G.d f1669)
        have f6681 : G.Pos (G.R (G.R u)) (G.R (G.R b)) y := G.gpp f1848 f6679 (G.d f1140) f6410 f1736
        have f6782 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R b)) := G.gpn (G.d f1149) f6677 f1848 (G.d f6427) f1738
        have f6799 : G.Pos (G.R (G.R b)) y (G.R v) := G.gpn (G.d f6445) (G.c f6681) f1153 (G.d f1855) (G.d f6782)
        have f6801 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpn f1896 f6799 f1493 (G.d f1855) (G.d f6445)
        have f6803 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpn f1924 f6799 f1480 (G.d f1855) (G.d f6445)
        have f6805 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpn f1938 f6799 f1550 (G.d f1855) (G.d f6445)
        have f6809 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 (G.d f6460) f941 (G.d ta.t0) (G.d f6457)
        have f6810 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f6641 f1189 (G.d ta.t0) (G.d f6457)
        have f6811 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 f6642 f1332 (G.d ta.t0) (G.d f6457)
        have f6812 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 f6643 f1333 (G.d ta.t0) (G.d f6457)
        have f6840 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f6503) (G.c f1455) (G.d f6510) (G.c f1475) (G.c f1457)
        have f6841 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f6503) (G.c f1697) (G.d f6510) (G.d f1583) (G.c f1457)
        have f6842 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpm (G.d f2107) f6840 (G.c f1475) (G.d td.t2) (G.c f6503)
        have f6843 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f2107) f6841 (G.d f1583) (G.d td.t2) (G.c f6503)
        have f6844 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f6504) (G.c f1794) (G.d f6511) (G.d f558) (G.d f1325)
        have f6845 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpm (G.d f2108) f6844 (G.d f558) (G.d te.t2) (G.c f6504)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) my
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), f6810, (G.d f1600), (G.d f1638), (G.c f1297), f6811, (G.d f1723), (G.c f1430), f6812, (G.c f1135), (G.d f6671), f6809, (G.c f1592), (G.c f1624), (G.c f1455), f6842, (G.c f1720), (G.c f1697), f6843, (G.c f1492), (G.d f6672), (G.d f6801), (G.c f1806), (G.c f1794), f6845, (G.c f1479), (G.d f6674), (G.d f6803), (G.c f1549), (G.d f6676), (G.d f6805), f6681⟩
      · exact h
    have f2132 : G.Pos (G.R u) (G.R (G.R y)) (G.R v) := G.rotP rfl rfl rfl g2131
    have f2133 : G.Pos (G.R (G.R u)) y (G.R (G.R v)) := G.rotP rfl (G.cube y).symm rfl f2132
    have g2134 : G.Pos u v (G.R (G.R y)) := by
      rcases G.gp mu mv (G.memR (G.memR my)) (Dis.n00 disuv) (Dis.n02 disuy) (Dis.n02 disvy) with h | h
      · exact h
      · exfalso
        have f5975 : G.Pos (G.R u) y (G.R v) := G.rotP rfl (G.cube y).symm rfl h
        have f6009 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl f5975
        have f6158 : G.Pos (G.R (G.R u)) (G.R y) a := G.gpp f6009 (G.d f1188) (G.c f1978) (G.d f1667) f1736
        have f6159 : G.Pos (G.R (G.R u)) (G.R (G.R a)) (G.R y) := G.gpn f6158 (G.c f1668) f6009 (G.c f949) (G.d f1667)
        have f6164 : G.Pos (G.R (G.R u)) (G.R y) b := G.gpp f6009 (G.c f499) (G.c f1978) (G.d f1669) f1736
        have f6169 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp f6009 f1629 (G.c f1978) f1634 f1736
        have f6171 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp f6009 (G.d f1503) (G.c f1978) f1631 f1736
        have f6173 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R f)) := G.gpp f6009 (G.d f1602) (G.c f1978) f1650 f1736
        have f6294 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f6158) (G.d f1911) (G.c f1135) (G.d f786) (G.d f1915)
        have f6300 : G.Pos (G.R y) a (G.R (G.R a)) := G.gpp (G.c f6158) (G.c ta.t2) (G.c ta.t0) (G.d f6159) (G.c tu.t2)
        have f6304 : G.Pos (G.R (G.R a)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f6159) f1184 (G.d f6300) f1691 f949
        have f6340 : G.Pos b (G.R (G.R b)) (G.R y) := G.gpq (G.c f1143) g2017 (G.d f6164) (G.d f1128) (G.d f1630)
        have f6348 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d g2017) (G.c f2085) (G.d f6340) (G.c f6169) (G.c f6164)
        have f6349 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R b)) := G.gpq (G.d g2089) (G.c f2085) (G.d f6340) (G.c f6171) (G.c f6164)
        have f6350 : G.Pos (G.R y) (G.R (G.R f)) (G.R (G.R b)) := G.gpq (G.d g2110) (G.c f2085) (G.d f6340) (G.c f6173) (G.c f6164)
        have f6357 : G.Pos (G.R (G.R d)) (G.R y) a := G.gpm (G.d f1732) (G.d f6304) (G.d f6169) (G.c f1184) (G.d f1691)
        have f6358 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1624) f6357 (G.d f1445) (G.d f6169) (G.d f1732)
        have f6359 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1720) f6357 (G.d f1688) (G.d f6169) (G.d f1732)
        have f6361 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.c f6357) (G.c f6171) (G.c f6158) (G.d f6358) (G.c f6169)
        have f6362 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.c f6357) (G.c f6173) (G.c f6158) (G.d f6359) (G.c f6169)
        have f6363 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpp (G.c f1806) (G.d f6361) f1600 (G.d f6171) f1638
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), (G.d f6357), (G.d f1600), (G.d f1638), (G.c f1297), (G.c f6361), (G.d f1723), (G.c f1430), (G.c f6362), (G.c f1135), (G.d f6158), f6294, (G.c f1592), (G.c f1624), (G.c f1455), f6358, (G.c f1720), (G.c f1697), f6359, (G.c f1492), (G.d f6169), (G.c f6348), (G.c f1806), (G.c f1794), f6363, (G.c f1479), (G.d f6171), (G.c f6349), (G.c f1549), (G.d f6173), (G.c f6350), (G.d f2085)⟩
    have f2135 : G.Pos (G.R u) (G.R v) y := G.rotP rfl rfl (G.cube y).symm g2134
    have f2138 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R y) := G.rotP rfl rfl rfl f2135
    have g2143 : G.Pos u (G.R y) w := by
      rcases G.gp mu mw (G.memR my) (Dis.n00 disuw) (Dis.n01 disuy) (Dis.n01 diswy) with h | h
      · exfalso
        have f5508 : G.Pos (G.R u) (G.R w) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f5509 : G.Pos u a (G.R y) := G.gpp (G.d luw.u0) g2131 (G.d luv.u0) h buvw.u0
        have f5510 : G.Pos u (G.R y) (G.R v) := G.gpm buvw.u1 f5509 h f89 (G.d luw.u0)
        have f5512 : G.Pos u (G.R y) (G.R w) := G.gpm (G.d f30) f5509 h f90 (G.d luw.u0)
        have f5521 : G.Pos u (G.R y) (G.R a) := G.gpq h (G.d luv.v0) (G.d luw.v0) g2131 buvw.u0
        have f5523 : G.Pos u (G.R y) (G.R (G.R a)) := G.gpq h f1072 f1073 g2131 buvw.u0
        have f5524 : G.Pos u b (G.R y) := G.gpp ruw.u0 g2131 ruv.u0 h buvw.u0
        have f5526 : G.Pos u (G.R y) (G.R (G.R b)) := G.gpq h (G.d f976) f998 g2131 buvw.u0
        have f5528 : G.Pos u (G.R y) (G.R (G.R u)) := G.gpq h f1750 f1751 g2131 buvw.u0
        have f5529 : G.Pos w a (G.R y) := G.gpm (G.d f2022) (G.c luw.u0) (G.c ldw.u2) (G.c h) (G.c f1775)
        have f5549 : G.Pos (G.R (G.R u)) (G.R (G.R w)) y := G.rotP rfl rfl (G.cube y).symm f5508
        have f5552 : G.Pos (G.R u) (G.R a) (G.R (G.R y)) := G.gpp f362 f2132 f361 f5508 f759
        have f5554 : G.Pos (G.R u) (G.R (G.R y)) (G.R (G.R w)) := G.gpm f593 f5552 f5508 f768 f362
        have f5562 : G.Pos (G.R u) (G.R (G.R y)) (G.R (G.R a)) := G.gpq f5508 f363 f364 f2132 f759
        have f5563 : G.Pos (G.R u) (G.R y) (G.R w) := G.gpn f364 (G.d f790) f5508 (G.c f1912) f5562
        have f5566 : G.Pos (G.R u) (G.R (G.R y)) (G.R (G.R b)) := G.gpq f5508 f913 f914 f2132 f759
        have f5568 : G.Pos (G.R u) (G.R (G.R y)) (G.R (G.R u)) := G.gpq f5508 f416 f431 f2132 f759
        have f5595 : G.Pos (G.R y) (G.R a) a := G.gpp (G.c f5521) (G.c ta.t0) (G.c ta.t1) (G.d f5509) (G.c tu.t0)
        have f5598 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpp (G.c f5526) (G.c ta.t0) (G.c tb.t2) (G.d f5509) (G.c tu.t0)
        have f5612 : G.Pos u (G.R (G.R a)) y := G.gpm g1948 f5523 (G.d f480) (G.d tu.t0) f5510
        have f5615 : G.Pos u (G.R (G.R u)) y := G.gpm g1948 f5528 f1077 (G.d tu.t0) f5510
        have f5636 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R d)) := G.gpq f1913 (G.c f2020) (G.c f2027) (G.c f5523) (G.c f5510)
        have f5637 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R e)) := G.gpq f1913 (G.c f2091) (G.d f2044) (G.c f5523) (G.c f5510)
        have f5642 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.gpq (G.c f1997) (G.c f2020) (G.c f2027) (G.c f5526) (G.c f5510)
        have f5643 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R e)) := G.gpq (G.c f1997) (G.c f2091) (G.d f2044) (G.c f5526) (G.c f5510)
        have f5687 : G.Pos (G.R w) b (G.R y) := G.gpq (G.d ruw.u1) (G.d f5563) (G.d f5512) (G.d ruw.v1) (G.c f369)
        have f5692 : G.Pos (G.R y) (G.R (G.R u)) b := G.gpq (G.c f1959) (G.d f5524) (G.d f5687) (G.c f5528) (G.c f5512)
        have f5781 : G.Pos (G.R (G.R u)) y b := G.gpp (G.c f5615) (G.c f5692) (G.d tu.t2) (G.d f1749) (G.d f5528)
        have f5785 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f5529) (G.c f1015) (G.d f5598) ldw.u2 f922
        have f5786 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f5529) (G.c f1297) (G.d f5598) lew.u2 f922
        have f5787 : G.Pos a (G.R y) (G.R (G.R f)) := G.gpp (G.c f5529) (G.c f1430) (G.d f5598) lfw.u2 f922
        have f5806 : G.Pos (G.R (G.R u)) y a := G.gpq f5549 (G.d f1667) (G.d f1678) f2133 f1849
        have f5809 : G.Pos (G.R (G.R u)) y (G.R (G.R d)) := G.gpq f5549 f1732 f1636 f5806 (G.d f1678)
        have f5811 : G.Pos (G.R (G.R u)) y (G.R (G.R e)) := G.gpq f5549 (G.c f1638) f1632 f5806 (G.d f1678)
        have f5813 : G.Pos (G.R (G.R u)) y (G.R (G.R f)) := G.gpq f5549 (G.c f1723) f1653 f5806 (G.d f1678)
        have f5814 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R w)) := G.gpn (G.d f1678) (G.d f1858) f5549 (G.c f1915) f5806
        have f5816 : G.Pos (G.R (G.R u)) y (G.R a) := G.gpq f5549 (G.c f499) f1737 f5781 (G.d f1685)
        have f5818 : G.Pos (G.R (G.R u)) (G.R (G.R b)) y := G.gpp f1850 f5816 (G.d f1140) f5549 f1737
        have f5821 : G.Pos (G.R (G.R u)) (G.R (G.R a)) y := G.gpp (G.c f1681) f2133 (G.c f1668) f5549 f1849
        have f5879 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R b)) := G.gpm (G.d f1850) (G.d f5554) (G.d f5814) (G.d f1151) (G.c f1739)
        have f5880 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R (G.R u)) := G.gpp (G.c f5879) (G.c f5568) (G.c f5566) (G.c f5814) (G.c f5554)
        have f5916 : G.Pos (G.R (G.R b)) y (G.R u) := G.gpn (G.d f5566) (G.c f5818) f1149 (G.d f1855) (G.c f5880)
        have f5918 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpn f1896 f5916 f1491 (G.d f1855) (G.d f5566)
        have f5920 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpn f1924 f5916 f1478 (G.d f1855) (G.d f5566)
        have f5922 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpn f1938 f5916 f1548 (G.d f1855) (G.d f5566)
        have f5943 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 (G.d f5598) f941 (G.d ta.t0) (G.d f5595)
        have f5944 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f5785 f1189 (G.d ta.t0) (G.d f5595)
        have f5945 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 f5786 f1332 (G.d ta.t0) (G.d f5595)
        have f5946 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 f5787 f1333 (G.d ta.t0) (G.d f5595)
        have f5948 : G.Pos (G.R (G.R a)) y (G.R (G.R d)) := G.gpp (G.c f5821) f1219 (G.c f5612) f1691 f1067
        have f5949 : G.Pos (G.R (G.R a)) y (G.R (G.R e)) := G.gpp (G.c f5821) f1448 (G.c f5612) (G.c f1639) f1067
        have f5969 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f5636) (G.c f1455) (G.d f5642) (G.d f1444) (G.d f1561)
        have f5970 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f5636) (G.c f1697) (G.d f5642) (G.d f1687) (G.d f1561)
        have f5971 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpm (G.d f5948) f5969 (G.d f1444) (G.d td.t2) (G.d f5636)
        have f5972 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f5948) f5970 (G.d f1687) (G.d td.t2) (G.d f5636)
        have f5973 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f5637) (G.c f1794) (G.d f5643) f1601 (G.c f1476)
        have f5974 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpm (G.d f5949) f5973 f1601 (G.d te.t2) (G.d f5637)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) my
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), f5944, (G.d f1600), (G.d f1638), (G.c f1297), f5945, (G.d f1723), (G.c f1430), f5946, (G.c f1135), (G.d f5806), f5943, (G.c f1592), (G.c f1624), (G.c f1455), f5971, (G.c f1720), (G.c f1697), f5972, (G.c f1492), (G.d f5809), (G.d f5918), (G.c f1806), (G.c f1794), f5974, (G.c f1479), (G.d f5811), (G.d f5920), (G.c f1549), (G.d f5813), (G.d f5922), f5818⟩
      · exact h
    have g2173 : G.Pos v (G.R y) w := by
      rcases G.gp mv mw (G.memR my) (Dis.n00 disvw) (Dis.n01 disvy) (Dis.n01 diswy) with h | h
      · exfalso
        have f5080 : G.Pos (G.R v) (G.R w) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f5081 : G.Pos v a (G.R y) := G.gpq (G.c luv.u0) h (G.d g2131) (G.d lvw.u0) (G.d buvw.u0)
        have f5082 : G.Pos v (G.R y) (G.R u) := G.gpm (G.d buvw.v0) f5081 h (G.c luv.u1) (G.d lvw.u0)
        have f5083 : G.Pos v (G.R y) (G.R (G.R u)) := G.gpm f1766 f5081 h (G.c luv.u2) (G.d lvw.u0)
        have f5085 : G.Pos v (G.R y) (G.R (G.R v)) := G.gpm f1785 f5081 h (G.d f1768) (G.d lvw.u0)
        have f5095 : G.Pos v (G.R y) (G.R a) := G.gpm (G.d lvw.v0) (G.d g2131) h luv.v0 (G.d buvw.u0)
        have f5097 : G.Pos v (G.R y) (G.R (G.R a)) := G.gpm f1094 (G.d g2131) h (G.c f1072) (G.d buvw.u0)
        have f5098 : G.Pos v b (G.R y) := G.gpq (G.d ruv.u0) h (G.d g2131) rvw.u0 (G.d buvw.u0)
        have f5100 : G.Pos v (G.R y) (G.R (G.R b)) := G.gpm f977 (G.d g2131) h f976 (G.d buvw.u0)
        have f5101 : G.Pos w a (G.R y) := G.gpm (G.d g2143) (G.c lvw.u0) (G.c luw.u0) (G.c h) (G.c buvw.u0)
        have f5120 : G.Pos (G.R (G.R v)) (G.R (G.R w)) y := G.rotP rfl rfl (G.cube y).symm f5080
        have f5124 : G.Pos (G.R v) (G.R a) (G.R (G.R y)) := G.gpq (G.d f361) f5080 (G.d f2132) (G.c f427) (G.d f759)
        have f5126 : G.Pos (G.R v) (G.R (G.R y)) (G.R (G.R v)) := G.gpm f473 f5124 f5080 f479 (G.c f427)
        have f5139 : G.Pos (G.R v) (G.R (G.R y)) (G.R (G.R b)) := G.gpm f951 (G.d f2132) f5080 (G.c f913) (G.d f759)
        have f5161 : G.Pos (G.R y) (G.R a) a := G.gpp (G.c f5095) (G.c ta.t0) (G.c ta.t1) (G.d f5081) (G.c tv.t0)
        have f5164 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpp (G.c f5100) (G.c ta.t0) (G.c tb.t2) (G.d f5081) (G.c tv.t0)
        have f5180 : G.Pos v (G.R (G.R a)) y := G.gpm (G.d f1952) f5097 (G.d f388) (G.d tv.t0) f5082
        have f5185 : G.Pos v (G.R (G.R v)) y := G.gpm (G.d f1952) f5085 (G.d f1008) (G.d tv.t0) f5082
        have f5192 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R d)) := G.gpq f1912 (G.c f2021) (G.c f2026) (G.c f5097) (G.c f5082)
        have f5193 : G.Pos (G.R y) (G.R (G.R a)) (G.R (G.R e)) := G.gpq f1912 (G.c f2092) (G.d f2042) (G.c f5097) (G.c f5082)
        have f5195 : G.Pos (G.R y) (G.R u) b := G.gpp (G.c f5082) (G.d g2017) (G.c f2026) (G.d f5098) (G.c f2021)
        have f5200 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R d)) := G.gpq (G.c f1996) (G.c f2021) (G.c f2026) (G.c f5100) (G.c f5082)
        have f5201 : G.Pos (G.R y) (G.R (G.R b)) (G.R (G.R e)) := G.gpq (G.c f1996) (G.c f2092) (G.d f2042) (G.c f5100) (G.c f5082)
        have f5236 : G.Pos (G.R y) (G.R (G.R u)) b := G.gpq (G.d f1946) (G.d f5098) f5195 (G.c f5083) (G.c f5082)
        have f5237 : G.Pos (G.R y) (G.R (G.R v)) b := G.gpq (G.d f2138) (G.d f5098) f5236 (G.c f5085) (G.c f5083)
        have f5249 : G.Pos (G.R (G.R v)) y b := G.gpp (G.c f5185) (G.c f5237) (G.d tv.t2) (G.c f1781) (G.d f5085)
        have f5325 : G.Pos a (G.R y) (G.R (G.R d)) := G.gpp (G.c f5101) (G.c f1015) (G.d f5164) ldw.u2 f922
        have f5326 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f5101) (G.c f1297) (G.d f5164) lew.u2 f922
        have f5327 : G.Pos a (G.R y) (G.R (G.R f)) := G.gpp (G.c f5101) (G.c f1430) (G.d f5164) lfw.u2 f922
        have f5335 : G.Pos (G.R (G.R v)) y a := G.gpm (G.d f1679) (G.d f2133) f5120 f1667 (G.d f1849)
        have f5339 : G.Pos (G.R (G.R v)) y (G.R (G.R d)) := G.gpq f5120 (G.c f1761) f1661 f5335 (G.d f1679)
        have f5341 : G.Pos (G.R (G.R v)) y (G.R (G.R e)) := G.gpq f5120 (G.c f1663) f1659 f5335 (G.d f1679)
        have f5343 : G.Pos (G.R (G.R v)) y (G.R (G.R f)) := G.gpq f5120 (G.c f1729) f1675 f5335 (G.d f1679)
        have f5344 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R w)) := G.gpn (G.d f1679) (G.d f1861) f5120 (G.c f1916) f5335
        have f5346 : G.Pos (G.R (G.R v)) y (G.R a) := G.gpq f5120 (G.d f111) (G.d f1772) f5249 (G.d f1686)
        have f5348 : G.Pos (G.R (G.R v)) (G.R (G.R b)) y := G.gpp f1851 f5346 (G.d f1141) f5120 (G.d f1772)
        have f5350 : G.Pos (G.R (G.R v)) (G.R (G.R a)) y := G.gpq f1668 f5120 (G.d f2133) (G.c f1682) (G.d f1849)
        have f5410 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R b)) := G.gpn (G.d f1162) f5344 f1851 (G.d f5126) f1774
        have f5452 : G.Pos (G.R (G.R b)) y (G.R v) := G.gpn (G.d f5139) (G.c f5348) f1162 (G.d f1855) (G.d f5410)
        have f5454 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpn f1896 f5452 f1493 (G.d f1855) (G.d f5139)
        have f5456 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpn f1924 f5452 f1480 (G.d f1855) (G.d f5139)
        have f5458 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpn f1938 f5452 f1550 (G.d f1855) (G.d f5139)
        have f5466 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 (G.d f5164) f941 (G.d ta.t0) (G.d f5161)
        have f5468 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f5325 f1189 (G.d ta.t0) (G.d f5161)
        have f5469 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 f5326 f1332 (G.d ta.t0) (G.d f5161)
        have f5470 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 f5327 f1333 (G.d ta.t0) (G.d f5161)
        have f5478 : G.Pos (G.R (G.R a)) y (G.R (G.R u)) := G.gpp (G.c f5350) f1091 (G.c f5180) (G.d f1668) f1092
        have f5479 : G.Pos (G.R (G.R a)) y (G.R (G.R d)) := G.gpp f5478 f1221 (G.c f5180) f1691 f1091
        have f5480 : G.Pos (G.R (G.R a)) y (G.R (G.R e)) := G.gpp f5478 f1449 (G.c f5180) (G.c f1639) f1091
        have f5501 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f5192) (G.c f1455) (G.d f5200) (G.d f1444) (G.d f1561)
        have f5502 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f5192) (G.c f1697) (G.d f5200) (G.d f1687) (G.d f1561)
        have f5503 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpm (G.d f5479) f5501 (G.d f1444) (G.d td.t2) (G.d f5192)
        have f5504 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm (G.d f5479) f5502 (G.d f1687) (G.d td.t2) (G.d f5192)
        have f5505 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f5193) (G.c f1794) (G.d f5201) f1601 (G.c f1476)
        have f5506 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpm (G.d f5480) f5505 f1601 (G.d te.t2) (G.d f5193)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) my
          ⟨(G.c f1445), (G.c f1688), (G.d f1761), (G.c f1015), f5468, (G.d f1600), (G.d f1663), (G.c f1297), f5469, (G.d f1729), (G.c f1430), f5470, (G.c f1136), (G.d f5335), f5466, (G.c f1592), (G.d f1640), (G.c f1455), f5503, (G.d f1726), (G.c f1697), f5504, (G.c f1494), (G.d f5339), (G.d f5454), (G.d f1808), (G.c f1794), f5506, (G.c f1481), (G.d f5341), (G.d f5456), (G.c f1551), (G.d f5343), (G.d f5458), f5348⟩
      · exact h
    have g2212 : G.Pos a (G.R y) (G.R a) := by
      rcases G.gp ma (G.memR ma) (G.memR my) (rne01 na) (Dis.n01 disay) (Dis.n11 disay) with h | h
      · exfalso
        have f4607 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.d h) (G.c tb.t2) (G.c ta.t0) (G.d f1973) (G.c ta.t1)
        have f4608 : G.Pos (G.R y) a (G.R (G.R u)) := G.gpp (G.d h) (G.c tu.t2) (G.c ta.t0) (G.d f1978) (G.c ta.t1)
        have f4611 : G.Pos (G.R y) a (G.R (G.R d)) := G.gpp (G.d h) (G.c td.t2) (G.c ta.t0) (G.c f2019) (G.c ta.t1)
        have f4612 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.d h) (G.c te.t2) (G.c ta.t0) (G.d f2040) (G.c ta.t1)
        have f4613 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.d h) (G.c tf.t2) (G.c ta.t0) (G.d f2041) (G.c ta.t1)
        have f4800 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f4607) f1484 (G.c f1973) f1015 (G.d f941)
        have f4801 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f4607) f1477 (G.c f1973) f1297 (G.d f941)
        have f4802 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f4607) f1585 (G.c f1973) f1430 (G.d f941)
        have f4822 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f4608) f1629 (G.c f1978) f1732 (G.d f1188)
        have f4823 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f4608) (G.d f1503) (G.c f1978) (G.c f1638) (G.d f1188)
        have f4824 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R f)) := G.gpp (G.d f4608) (G.d f1602) (G.c f1978) (G.c f1723) (G.d f1188)
        have f4879 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2019 (G.d f1445) (G.d f4611) (G.c f1506) (G.d f1189)
        have f4880 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpn f2019 (G.d f1688) (G.d f4611) (G.c f1605) (G.d f1189)
        have f4895 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2040) f1600 (G.d f4612) (G.c f1803) (G.d f1332)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), (G.c f4611), (G.d f1600), (G.d f1638), (G.c f1297), (G.c f4612), (G.d f1723), (G.c f1430), (G.c f4613), (G.c f1135), (G.c f4608), (G.c f4607), (G.c f1592), (G.c f1624), (G.c f1455), f4879, (G.c f1720), (G.c f1697), f4880, (G.c f1492), (G.d f4822), (G.d f4800), (G.c f1806), (G.c f1794), f4895, (G.c f1479), (G.d f4823), (G.d f4801), (G.c f1549), (G.d f4824), (G.d f4802), (G.d f2085)⟩
      · exact h
    have f2213 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl g2212
    have f2215 : G.Pos (G.R (G.R a)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f2213
    have g2218 : G.Pos a (G.R a) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR ma) (G.memR (G.memR my)) (rne01 na) (Dis.n02 disay) (Dis.n12 disay) with h | h
      · exact h
      · exfalso
        have f4365 : G.Pos (G.R a) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl h
        have f4388 : G.Pos (G.R (G.R a)) (G.R y) a := G.rotP rfl rfl (G.cube a).symm f4365
        have f4462 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d f4388) f941 (G.d f867) g2212 (G.d f149)
        have f4464 : G.Pos a (G.R (G.R u)) (G.R y) := G.gpm (G.d f4388) f1188 (G.d f949) g2212 (G.d f149)
        have f4470 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d f4388) f1189 (G.d f1184) g2212 (G.d f149)
        have f4472 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d f4388) f1332 (G.d f1330) g2212 (G.d f149)
        have f4474 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d f4388) f1333 (G.d f1434) g2212 (G.d f149)
        have f4553 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f4462) f1484 (G.c f1973) f1015 (G.d f941)
        have f4555 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f4462) f1477 (G.c f1973) f1297 (G.d f941)
        have f4557 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f4462) f1585 (G.c f1973) f1430 (G.d f941)
        have f4568 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R d)) := G.gpp (G.c f4464) f1629 (G.c f1978) f1732 (G.d f1188)
        have f4569 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f4464) (G.d f1503) (G.c f1978) (G.c f1638) (G.d f1188)
        have f4570 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f4464) (G.d f1602) (G.c f1978) (G.c f1723) (G.d f1188)
        have f4580 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2019 (G.d f1445) (G.c f4470) (G.c f1506) (G.d f1189)
        have f4581 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpn f2019 (G.d f1688) (G.c f4470) (G.c f1605) (G.d f1189)
        have f4582 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2040) f1600 (G.c f4472) (G.c f1803) (G.d f1332)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), f4470, (G.d f1600), (G.d f1638), (G.c f1297), f4472, (G.d f1723), (G.c f1430), f4474, (G.c f1135), f4464, f4462, (G.c f1592), (G.c f1624), (G.c f1455), f4580, (G.c f1720), (G.c f1697), f4581, (G.c f1492), (G.d f4568), (G.d f4553), (G.c f1806), (G.c f1794), f4582, (G.c f1479), (G.d f4569), (G.d f4555), (G.c f1549), (G.d f4570), (G.d f4557), (G.d f2085)⟩
    have f2219 : G.Pos (G.R a) (G.R (G.R a)) y := G.rotP rfl rfl (G.cube y).symm g2218
    have f2220 : G.Pos a b (G.R (G.R y)) := G.gpp hab.t1 (G.c f1878) f969 g2218 (G.d f149)
    have f2221 : G.Pos a u (G.R (G.R y)) := G.gpp cu.c2 (G.c f1878) f942 g2218 (G.d f149)
    have f2222 : G.Pos a v (G.R (G.R y)) := G.gpp cv.c2 (G.c f1878) f960 g2218 (G.d f149)
    have f2223 : G.Pos a w (G.R (G.R y)) := G.gpp cw.c2 (G.c f1878) f970 g2218 (G.d f149)
    have f2224 : G.Pos a d (G.R (G.R y)) := G.gpp cd.d3 (G.c f1878) f943 g2218 (G.d f149)
    have f2235 : G.Pos (G.R (G.R a)) a (G.R y) := G.rotP rfl (G.cube a).symm rfl f2219
    have f2240 : G.Pos (G.R a) (G.R d) y := G.gpp f148 (G.c h1876) f179 f2219 f149
    have f2243 : G.Pos (G.R (G.R a)) y b := G.gpp f2215 (G.c f82) (G.c f2219) (G.d f969) (G.c f149)
    have f2251 : G.Pos b a (G.R y) := G.gpm g2017 (G.c f2220) (G.d f1584) (G.d f789) g2074
    have f2252 : G.Pos a (G.R y) u := G.gpp (G.c f2251) f2221 (G.d f786) cu.c1 f2220
    have f2253 : G.Pos a (G.R y) d := G.gpp f2252 f2224 (G.d f786) ldu.u0 f2221
    have f2256 : G.Pos a (G.R y) v := G.gpp (G.c f2251) f2222 (G.d f786) cv.c1 f2220
    have f2257 : G.Pos a (G.R y) w := G.gpp (G.c f2251) f2223 (G.d f786) cw.c1 f2220
    have f2266 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R y) := G.gpp f867 (G.c f1877) f860 f2235 (G.c f149)
    have f2267 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R y) := G.gpp f949 (G.c f1877) f950 f2235 (G.c f149)
    have f2268 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R y) := G.gpp f991 (G.c f1877) f992 f2235 (G.c f149)
    have f2269 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R y) := G.gpp f1011 (G.c f1877) f1012 f2235 (G.c f149)
    have f2280 : G.Pos (G.R (G.R b)) (G.R (G.R a)) y := G.gpm f2029 (G.c f2266) (G.d f314) (G.d tb.t2) f2080
    have f2281 : G.Pos (G.R (G.R a)) y (G.R (G.R u)) := G.gpp (G.c f2280) f2267 (G.d ta.t2) f912 f2266
    have f2285 : G.Pos (G.R (G.R a)) y (G.R (G.R v)) := G.gpp (G.c f2280) f2268 (G.d ta.t2) f959 f2266
    have f2286 : G.Pos (G.R (G.R a)) y (G.R (G.R w)) := G.gpp (G.c f2280) f2269 (G.d ta.t2) f994 f2266
    have g2287 : G.Pos a (G.R (G.R d)) y := by
      rcases G.gp ma (G.memR (G.memR md)) my (Dis.n02 disad) (Dis.n00 disay) (Dis.n20 disdy) with h | h
      · exact h
      · exfalso
        have f3901 : G.Pos (G.R a) (G.R y) d := G.rotP rfl rfl (G.cube d).symm h
        have f3902 : G.Pos a b y := G.gpp hab.t1 h (G.c f1584) h1876 f1189
        have f3903 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1015) f941 h f1189
        have f3905 : G.Pos a y (G.R (G.R u)) := G.gpq h1876 (G.c f1732) f1188 h f1189
        have f3912 : G.Pos a y (G.R (G.R e)) := G.gpq h1876 (G.c f1445) f1332 h f1189
        have f3914 : G.Pos a y (G.R (G.R f)) := G.gpq h1876 (G.c f1688) f1333 h f1189
        have f3915 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm (G.d ta.t0) f1189 h g2212 h1876
        have f3953 : G.Pos d (G.R (G.R b)) (G.R y) := G.gpq (G.d f1019) (G.d f2253) (G.d f3901) (G.c f923) (G.c cd.d3)
        have f3956 : G.Pos d (G.R (G.R u)) (G.R y) := G.gpq f1026 (G.d f2253) (G.d f3901) (G.c f965) (G.c cd.d3)
        have f3969 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm (G.d ta.t0) (G.c f884) f3903 (G.c f2251) f3902
        have f3970 : G.Pos a (G.R (G.R u)) (G.R y) := G.gpm (G.d ta.t0) (G.d f1733) f3905 (G.c f2251) f3902
        have f3973 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm (G.d ta.t0) (G.c f1501) f3912 (G.c f2251) f3902
        have f3974 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm (G.d ta.t0) (G.c f1702) f3914 (G.c f2251) f3902
        have f4094 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpn f2019 (G.d f1015) (G.c f3915) (G.c f1484) (G.d f1189)
        have f4095 : G.Pos (G.R (G.R d)) (G.R (G.R u)) (G.R y) := G.gpn f2019 (G.d f1732) (G.c f3915) (G.c f1629) (G.d f1189)
        have f4098 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2019 (G.d f1445) (G.c f3915) (G.c f1506) (G.d f1189)
        have f4099 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpn f2019 (G.d f1688) (G.c f3915) (G.c f1605) (G.d f1189)
        have f4249 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3969) f1486 (G.c f3953) f1297 (G.d f923)
        have f4250 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3969) f1554 (G.c f3953) f1430 (G.d f923)
        have f4251 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3970) (G.d f1519) (G.c f3956) (G.c f1638) (G.d f965)
        have f4252 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3970) (G.c f1587) (G.c f3956) (G.c f1723) (G.d f965)
        have f4261 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2040) f1600 (G.c f3973) (G.c f1803) (G.d f1332)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), f3915, (G.d f1600), (G.d f1638), (G.c f1297), f3973, (G.d f1723), (G.c f1430), f3974, (G.c f1135), f3970, f3969, (G.c f1592), (G.c f1624), (G.c f1455), f4098, (G.c f1720), (G.c f1697), f4099, (G.c f1492), f4095, f4094, (G.c f1806), (G.c f1794), f4261, (G.c f1479), (G.d f4251), (G.d f4249), (G.c f1549), (G.d f4252), (G.d f4250), (G.d f2085)⟩
    have g2290 : G.Pos a (G.R y) (G.R (G.R d)) := by
      rcases G.gp ma (G.memR (G.memR md)) (G.memR my) (Dis.n02 disad) (Dis.n01 disay) (Dis.n21 disdy) with h | h
      · exfalso
        have f3732 : G.Pos a (G.R (G.R b)) (G.R y) := G.gpm h f941 (G.c f1015) g2212 f1189
        have f3733 : G.Pos a (G.R (G.R u)) (G.R y) := G.gpm h f1188 (G.c f1732) g2212 f1189
        have f3736 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpm h f1332 (G.c f1445) g2212 f1189
        have f3737 : G.Pos a (G.R (G.R f)) (G.R y) := G.gpm h f1333 (G.c f1688) g2212 f1189
        have f3738 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R y) := G.gpn f2019 (G.d f1015) (G.c h) (G.c f1484) (G.d f1189)
        have f3739 : G.Pos (G.R (G.R d)) (G.R (G.R u)) (G.R y) := G.gpn f2019 (G.d f1732) (G.c h) (G.c f1629) (G.d f1189)
        have f3742 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpn f2019 (G.d f1445) (G.c h) (G.c f1506) (G.d f1189)
        have f3743 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpn f2019 (G.d f1688) (G.c h) (G.c f1605) (G.d f1189)
        have f3763 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3732) f1477 (G.c f1973) f1297 (G.d f941)
        have f3765 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3732) f1585 (G.c f1973) f1430 (G.d f941)
        have f3791 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R e)) := G.gpp (G.c f3733) (G.d f1503) (G.c f1978) (G.c f1638) (G.d f1188)
        have f3792 : G.Pos (G.R (G.R u)) (G.R y) (G.R (G.R f)) := G.gpp (G.c f3733) (G.d f1602) (G.c f1978) (G.c f1723) (G.d f1188)
        have f3797 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpn (G.c f2040) f1600 (G.c f3736) (G.c f1803) (G.d f1332)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) (G.memR my)
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), h, (G.d f1600), (G.d f1638), (G.c f1297), f3736, (G.d f1723), (G.c f1430), f3737, (G.c f1135), f3733, f3732, (G.c f1592), (G.c f1624), (G.c f1455), f3742, (G.c f1720), (G.c f1697), f3743, (G.c f1492), f3739, f3738, (G.c f1806), (G.c f1794), f3797, (G.c f1479), (G.d f3791), (G.d f3763), (G.c f1549), (G.d f3792), (G.d f3765), (G.d f2085)⟩
      · exact h
    have f2291 : G.Pos (G.R a) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm g2290
    have f2292 : G.Pos (G.R (G.R a)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f2291
    have g2293 : G.Pos a (G.R (G.R e)) y := by
      rcases G.gp ma (G.memR (G.memR me)) my (Dis.n02 disae) (Dis.n00 disay) (Dis.n20 disey) with h | h
      · exact h
      · exfalso
        have f3274 : G.Pos a b y := G.gpp hab.t1 h (G.c f1501) h1876 f1332
        have f3275 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1297) f941 h f1332
        have f3346 : G.Pos y (G.R (G.R b)) b := G.gpp (G.c f3275) (G.c f2243) (G.d f2280) (G.d f3274) (G.c f2215)
        have f3363 : G.Pos (G.R (G.R b)) (G.R a) y := G.gpq (G.d f941) f2280 (G.d f3275) (G.c f860) (G.c f867)
        exact G.no7 ma mb (G.memR ma) (G.memR md) (G.memR (G.memR ma)) my (G.memR (G.memR mb))
          ⟨hab.t1, f971, f969, f3274, (G.c f884), (G.d f179), (G.d f149), h1876, f941, (G.c f875), (G.d f2048), (G.c f1134), (G.d f2215), (G.d f867), f3275, (G.d f274), (G.d f82), (G.c f1895), (G.d f904), (G.d f394), g2008, f1057, (G.d f2243), (G.d f1042), (G.d f3346), f148, f2240, (G.d f312), f2219, (G.d f860), (G.c f3363), (G.d f2292), f314, (G.c f2029), (G.c f2280)⟩
    have g2299 : G.Pos a (G.R (G.R f)) y := by
      rcases G.gp ma (G.memR (G.memR mf)) my (Dis.n02 disaf) (Dis.n00 disay) (Dis.n20 disfy) with h | h
      · exact h
      · exfalso
        have f2828 : G.Pos a b y := G.gpp hab.t1 h (G.c f1702) h1876 f1333
        have f2829 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f1430) f941 h f1333
        have f2899 : G.Pos y (G.R (G.R b)) b := G.gpp (G.c f2829) (G.c f2243) (G.d f2280) (G.d f2828) (G.c f2215)
        have f2925 : G.Pos (G.R (G.R b)) (G.R a) y := G.gpq (G.d f941) f2280 (G.d f2829) (G.c f860) (G.c f867)
        exact G.no7 ma mb (G.memR ma) (G.memR md) (G.memR (G.memR ma)) my (G.memR (G.memR mb))
          ⟨hab.t1, f971, f969, f2828, (G.c f884), (G.d f179), (G.d f149), h1876, f941, (G.c f875), (G.d f2048), (G.c f1134), (G.d f2215), (G.d f867), f2829, (G.d f274), (G.d f82), (G.c f1895), (G.d f904), (G.d f394), g2008, f1057, (G.d f2243), (G.d f1042), (G.d f2899), f148, f2240, (G.d f312), f2219, (G.d f860), (G.c f2925), (G.d f2292), f314, (G.c f2029), (G.c f2280)⟩
    have g2305 : G.Pos b (G.R y) (G.R b) := by
      rcases G.gp mb (G.memR mb) (G.memR my) (rne01 nb) (Dis.n01 disby) (Dis.n11 disby) with h | h
      · exfalso
        have f2633 : G.Pos b u (G.R y) := G.gpq f880 f2251 h (G.c cu.c1) f14
        have f2635 : G.Pos b v (G.R y) := G.gpq f882 f2251 h (G.c cv.c1) f14
        have f2637 : G.Pos b w (G.R y) := G.gpq (G.c f905) f2251 h (G.c cw.c1) f14
        exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
          ⟨(G.c f2251), f2257, f2256, f2252, g2290, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d f2637), (G.d f2635), (G.d f2633), (G.d g2017), (G.c g2173), (G.c g2143), (G.c f2022), (G.c g2131), (G.c f2021), (G.c f2020), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
      · exact h
    have f2306 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl g2305
    have f2318 : G.Pos (G.R (G.R b)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f2306
    have f2357 : G.Pos b (G.R (G.R u)) y := G.gpq (G.d f499) (G.d f2318) (G.c f1895) (G.c f1143) (G.d f904)
    have f2358 : G.Pos b (G.R (G.R v)) y := G.gpq f111 (G.d f2318) (G.c f1895) (G.c f1144) (G.d f904)
    have f2359 : G.Pos b (G.R (G.R w)) y := G.gpq f113 (G.d f2318) (G.c f1895) (G.c f1145) (G.d f904)
    have f2361 : G.Pos (G.R (G.R b)) y a := G.gpn (G.c f867) f2318 f884 f2280 (G.c f1042)
    have f2365 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f2361 f1128 f2318 f1015 f884
    have f2366 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f2361 f1324 f2318 f1297 f884
    have f2367 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f2361 f1431 f2318 f1430 f884
    have f2395 : G.Pos (G.R (G.R u)) y a := G.gpn (G.c f949) (G.c f2357) (G.c f1733) (G.d f2281) (G.c f1043)
    have f2399 : G.Pos (G.R (G.R u)) y (G.R (G.R d)) := G.gpp f2395 f1630 (G.c f2357) f1732 (G.c f1733)
    have f2400 : G.Pos (G.R (G.R u)) y (G.R (G.R e)) := G.gpp f2395 (G.d f1507) (G.c f2357) (G.c f1638) (G.c f1733)
    have f2401 : G.Pos (G.R (G.R u)) y (G.R (G.R f)) := G.gpp f2395 (G.d f1704) (G.c f2357) (G.c f1723) (G.c f1733)
    have f2402 : G.Pos (G.R (G.R v)) y a := G.gpn (G.c f991) (G.c f2358) (G.c f86) (G.d f2285) (G.c f1044)
    have f2406 : G.Pos (G.R (G.R v)) y (G.R (G.R d)) := G.gpp f2402 f1658 (G.c f2358) (G.c f1761) (G.c f86)
    have f2407 : G.Pos (G.R (G.R v)) y (G.R (G.R e)) := G.gpp f2402 (G.d f1508) (G.c f2358) (G.c f1663) (G.c f86)
    have f2408 : G.Pos (G.R (G.R v)) y (G.R (G.R f)) := G.gpp f2402 (G.d f1705) (G.c f2358) (G.c f1729) (G.c f86)
    have f2409 : G.Pos (G.R (G.R w)) y a := G.gpn (G.c f1011) (G.c f2359) (G.c f88) (G.d f2286) (G.c f1045)
    have f2413 : G.Pos (G.R (G.R w)) y (G.R (G.R d)) := G.gpp f2409 f1683 (G.c f2359) (G.c f1762) (G.c f88)
    have f2414 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp f2409 (G.d f1509) (G.c f2359) (G.c f1664) (G.c f88)
    have f2415 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp f2409 (G.d f1706) (G.c f2359) (G.c f1730) (G.c f88)
    have f2419 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.c f1455) (G.c g2287) (G.d f1445) (G.d f2365) (G.d f1015)
    have f2420 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpp (G.c f1697) (G.c g2287) (G.d f1688) (G.d f2365) (G.d f1015)
    have f2421 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpp (G.c f1794) (G.c g2293) f1600 (G.d f2366) (G.d f1297)
    have g2587 : G.Pos b u (G.R y) := by
      rcases G.gp mb mu (G.memR my) (Dis.n00 disbu) (Dis.n01 disby) (Dis.n01 disuy) with h | h
      · exact h
      · exfalso
        have f2613 : G.Pos (G.R b) (G.R (G.R y)) (G.R u) := G.rotP rfl rfl rfl h
        have f2617 : G.Pos (G.R (G.R b)) y (G.R (G.R u)) := G.rotP rfl (G.cube y).symm rfl f2613
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) my
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), g2287, (G.d f1600), (G.d f1638), (G.c f1297), g2293, (G.d f1723), (G.c f1430), g2299, (G.c f1135), (G.d f2395), (G.d f2361), (G.c f1592), (G.c f1624), (G.c f1455), f2419, (G.c f1720), (G.c f1697), f2420, (G.c f1492), (G.d f2399), (G.d f2365), (G.c f1806), (G.c f1794), f2421, (G.c f1479), (G.d f2400), (G.d f2366), (G.c f1549), (G.d f2401), (G.d f2367), (G.d f2617)⟩
    have g2590 : G.Pos b v (G.R y) := by
      rcases G.gp mb mv (G.memR my) (Dis.n00 disbv) (Dis.n01 disby) (Dis.n01 disvy) with h | h
      · exact h
      · exfalso
        have f2602 : G.Pos (G.R b) (G.R (G.R y)) (G.R v) := G.rotP rfl rfl rfl h
        have f2605 : G.Pos (G.R (G.R b)) y (G.R (G.R v)) := G.rotP rfl (G.cube y).symm rfl f2602
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) my
          ⟨(G.c f1445), (G.c f1688), (G.d f1761), (G.c f1015), g2287, (G.d f1600), (G.d f1663), (G.c f1297), g2293, (G.d f1729), (G.c f1430), g2299, (G.c f1136), (G.d f2402), (G.d f2361), (G.c f1592), (G.d f1640), (G.c f1455), f2419, (G.d f1726), (G.c f1697), f2420, (G.c f1494), (G.d f2406), (G.d f2365), (G.d f1808), (G.c f1794), f2421, (G.c f1481), (G.d f2407), (G.d f2366), (G.c f1551), (G.d f2408), (G.d f2367), (G.d f2605)⟩
    rcases G.gp mb mw (G.memR my) (Dis.n00 disbw) (Dis.n01 disby) (Dis.n01 diswy) with h | h
    · exact G.no7 ma (G.memR my) mb mw mv mu (G.memR (G.memR md))
        ⟨(G.c f2251), f2257, f2256, f2252, g2290, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d h), (G.d g2590), (G.d g2587), (G.d g2017), (G.c g2173), (G.c g2143), (G.c f2022), (G.c g2131), (G.c f2021), (G.c f2020), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
    · have f2600 : G.Pos (G.R b) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl h
      have f2601 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f2600
      exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
        ⟨(G.c f1445), (G.c f1688), (G.d f1762), (G.c f1015), g2287, (G.d f1600), (G.d f1664), (G.c f1297), g2293, (G.d f1730), (G.c f1430), g2299, (G.c f1137), (G.d f2409), (G.d f2361), (G.c f1592), (G.d f1641), (G.c f1455), f2419, (G.d f1727), (G.c f1697), f2420, (G.c f1496), (G.d f2413), (G.d f2365), (G.d f1809), (G.c f1794), f2421, (G.c f1483), (G.d f2414), (G.d f2366), (G.c f1553), (G.d f2415), (G.d f2367), (G.d f2601)⟩
  · have h16022 := h
    have f16023 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl h16022
    have f16024 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f16023
    have g16025 : G.Pos a y b := by
      rcases G.gp ma mb my (Dis.n00 disab) (Dis.n00 disay) (Dis.n00 disby) with h | h
      · exfalso
        have f21183 : G.Pos (G.R a) (G.R b) (G.R y) := G.rotP rfl rfl rfl h
        have f21184 : G.Pos a y (G.R (G.R a)) := G.gpq h (G.d f149) f969 h16022 hab.t1
        have f21186 : G.Pos a y (G.R (G.R b)) := G.gpq h f941 (G.c f884) h16022 hab.t1
        have f21188 : G.Pos a y (G.R (G.R u)) := G.gpq h f1188 (G.d f1733) h16022 hab.t1
        have f21194 : G.Pos a y (G.R (G.R d)) := G.gpq h f1189 (G.c f1584) h16022 hab.t1
        have f21196 : G.Pos a y (G.R (G.R e)) := G.gpq h f1332 (G.c f1501) h16022 hab.t1
        have f21198 : G.Pos a y (G.R (G.R f)) := G.gpq h f1333 (G.c f1702) h16022 hab.t1
        have f21204 : G.Pos y (G.R (G.R b)) b := G.gpq tb.t2 (G.d h) tb.t0 (G.c f21186) ta.t0
        have f21206 : G.Pos y (G.R (G.R u)) b := G.gpq tu.t2 (G.d h) tb.t0 (G.c f21188) ta.t0
        have f21212 : G.Pos y (G.R (G.R d)) b := G.gpq td.t2 (G.d h) tb.t0 (G.c f21194) ta.t0
        have f21214 : G.Pos y (G.R (G.R e)) b := G.gpq te.t2 (G.d h) tb.t0 (G.c f21196) ta.t0
        have f21218 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R y)) := G.rotP rfl rfl rfl f21183
        have f21253 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f16024) f21186 (G.d f867) (G.d f1853) f21184
        have f21254 : G.Pos a (G.R (G.R u)) (G.R (G.R y)) := G.gpm (G.d f16024) f21188 (G.d f949) (G.d f1853) f21184
        have f21257 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f16024) f21194 (G.d f1184) (G.d f1853) f21184
        have f21258 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f16024) f21196 (G.d f1330) (G.d f1853) f21184
        have f21259 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f16024) f21198 (G.d f1434) (G.d f1853) f21184
        have f21282 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.gpq f1015 (G.c f21204) (G.d f21186) f1128 f884
        have f21283 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1297 (G.c f21204) (G.d f21186) f1324 f884
        have f21284 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.gpq f1430 (G.c f21204) (G.d f21186) f1431 f884
        have f21289 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f21253) f21282 (G.d f1855) f1015 (G.d f21186)
        have f21290 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f21253) f21283 (G.d f1855) f1297 (G.d f21186)
        have f21291 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f21253) f21284 (G.d f1855) f1430 (G.d f21186)
        have f21298 : G.Pos (G.R (G.R u)) (G.R (G.R d)) y := G.gpq f1732 (G.c f21206) (G.d f21188) f1630 (G.c f1733)
        have f21299 : G.Pos (G.R (G.R u)) (G.R (G.R e)) y := G.gpq (G.c f1638) (G.c f21206) (G.d f21188) (G.d f1507) (G.c f1733)
        have f21300 : G.Pos (G.R (G.R u)) (G.R (G.R f)) y := G.gpq (G.c f1723) (G.c f21206) (G.d f21188) (G.d f1704) (G.c f1733)
        have f21305 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f21254) f21298 (G.d f1858) f1732 (G.d f21188)
        have f21306 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f21254) f21299 (G.d f1858) (G.c f1638) (G.d f21188)
        have f21307 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f21254) f21300 (G.d f1858) (G.c f1723) (G.d f21188)
        have f21343 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpm f1456 (G.d f21194) (G.c f21212) (G.d f1445) f1584
        have f21344 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpm f1698 (G.d f21194) (G.c f21212) (G.d f1688) f1584
        have f21346 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.d f1867) (G.d f1445) (G.c f21257) f21343 (G.d f21194)
        have f21347 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1867) (G.d f1688) (G.c f21257) f21344 (G.d f21194)
        have f21351 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm f1795 (G.d f21196) (G.c f21214) f1600 f1501
        have f21353 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.d f1870) f1600 (G.c f21258) f21351 (G.d f21196)
        have f21407 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R u)) := G.gpp (G.c f21253) (G.c f912) (G.c f21218) f1135 (G.c f867)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), f21257, (G.d f1600), (G.d f1638), (G.c f1297), f21258, (G.d f1723), (G.c f1430), f21259, (G.c f1135), f21254, f21253, (G.c f1592), (G.c f1624), (G.c f1455), f21346, (G.c f1720), (G.c f1697), f21347, (G.c f1492), (G.d f21305), (G.d f21289), (G.c f1806), (G.c f1794), f21353, (G.c f1479), (G.d f21306), (G.d f21290), (G.c f1549), (G.d f21307), (G.d f21291), (G.d f21407)⟩
      · exact h
    have f16026 : G.Pos (G.R a) (G.R y) (G.R b) := G.rotP rfl rfl rfl g16025
    have f16027 : G.Pos a y u := G.gpp g16025 cu.c2 h16022 cu.c1 hab.t1
    have f16028 : G.Pos a y v := G.gpp g16025 cv.c2 h16022 cv.c1 hab.t1
    have f16029 : G.Pos a y w := G.gpp g16025 cw.c2 h16022 cw.c1 hab.t1
    have f16033 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl f16026
    have f16037 : G.Pos (G.R a) (G.R y) (G.R d) := G.gpp f16026 f148 f16023 (G.c f236) f68
    have f16038 : G.Pos (G.R a) (G.R y) (G.R e) := G.gpp f16026 f175 f16023 (G.d f217) f68
    have f16040 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R u)) := G.gpp f16033 f949 f16024 f912 f867
    have f16041 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R v)) := G.gpp f16033 f991 f16024 f959 f867
    have f16042 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R w)) := G.gpp f16033 f1011 f16024 f994 f867
    have f16043 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f16033 f1184 f16024 f1561 f867
    have f16044 : G.Pos (G.R (G.R a)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f16033 f1330 f16024 (G.d f1476) f867
    have g16046 : G.Pos a (G.R d) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR md) (G.memR (G.memR my)) (Dis.n01 disad) (Dis.n02 disay) (Dis.n12 disdy) with h | h
      · exact h
      · exfalso
        have f20584 : G.Pos (G.R a) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl h
        have f20585 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f149) h (G.d f179) (G.d f16024) (G.c f875)
        have f20592 : G.Pos a y (G.R d) := G.gpq (G.d f1853) (G.d f179) h h16022 f20585
        have f20594 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f16024) (G.c f1134) (G.d f867) h (G.c f875)
        have f20596 : G.Pos a (G.R (G.R u)) (G.R (G.R y)) := G.gpm (G.d f16024) f1191 (G.d f949) h (G.c f875)
        have f20602 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f16024) f1205 (G.d f1184) h (G.c f875)
        have f20604 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f16024) (G.d f1278) (G.d f1330) h (G.c f875)
        have f20606 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f16024) (G.d f1280) (G.d f1434) h (G.c f875)
        have f20607 : G.Pos a (G.R d) (G.R y) := G.gpm (G.d ta.t0) h f20592 (G.d f786) (G.d f1853)
        have f20608 : G.Pos (G.R d) (G.R (G.R y)) (G.R a) := G.gpm (G.c f179) (G.d f799) (G.d h) (G.d f16037) (G.c f20607)
        have f20610 : G.Pos (G.R (G.R y)) (G.R d) (G.R (G.R b)) := G.gpq f1869 (G.d f20594) f1855 (G.c h) f1853
        have f20632 : G.Pos (G.R a) y (G.R d) := G.gpn f179 f20584 (G.d f832) (G.d h16022) (G.c f1189)
        have f20640 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f20608) f20584 (G.d f832) (G.d f1854) f20632
        have f20657 : G.Pos (G.R a) (G.R (G.R a)) (G.R (G.R y)) := G.gpq f148 (G.d f20585) (G.d f20608) f149 f179
        have f20658 : G.Pos (G.R a) (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1331) (G.d f20585) f20657 (G.c f1332) f149
        have f20662 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f312) (G.d f20585) (G.d f20608) (G.c f941) f179
        have f20664 : G.Pos (G.R a) (G.R (G.R u)) (G.R (G.R y)) := G.gpq (G.d f484) (G.d f20585) (G.d f20608) (G.c f1188) f179
        have f20767 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f20594) f1484 (G.c f20662) f1015 (G.d f941)
        have f20769 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f20594) f1477 (G.c f20662) f1297 (G.d f941)
        have f20771 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f20594) f1585 (G.c f20662) f1430 (G.d f941)
        have f20775 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R u)) := G.gpp (G.c f20594) (G.c f371) (G.d f20610) f1135 f1134
        have f20821 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f20596) f1629 (G.c f20664) f1732 (G.d f1188)
        have f20822 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f20596) (G.d f1503) (G.c f20664) (G.c f1638) (G.d f1188)
        have f20823 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f20596) (G.d f1602) (G.c f20664) (G.c f1723) (G.d f1188)
        have f20847 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.c f20640) (G.d f1445) (G.c f20602) (G.c f1506) (G.d f1189)
        have f20848 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f20640) (G.d f1688) (G.c f20602) (G.c f1605) (G.d f1189)
        have f20851 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f20658) f1600 (G.c f20604) (G.c f1803) (G.d f1332)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), f20602, (G.d f1600), (G.d f1638), (G.c f1297), f20604, (G.d f1723), (G.c f1430), f20606, (G.c f1135), f20596, f20594, (G.c f1592), (G.c f1624), (G.c f1455), f20847, (G.c f1720), (G.c f1697), f20848, (G.c f1492), (G.d f20821), (G.d f20767), (G.c f1806), (G.c f1794), f20851, (G.c f1479), (G.d f20822), (G.d f20769), (G.c f1549), (G.d f20823), (G.d f20771), (G.d f20775)⟩
    have f16047 : G.Pos (G.R a) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm g16046
    have g16049 : G.Pos a (G.R e) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR me) (G.memR (G.memR my)) (Dis.n01 disae) (Dis.n02 disay) (Dis.n12 disey) with h | h
      · exact h
      · exfalso
        have f19988 : G.Pos (G.R a) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl h
        have f19989 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn (G.d f149) h (G.d f180) (G.d f16024) (G.c f876)
        have f19995 : G.Pos a y (G.R e) := G.gpq (G.d f1853) (G.d f180) h h16022 f19989
        have f19997 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f16024) (G.c f1138) (G.d f867) h (G.c f876)
        have f19999 : G.Pos a (G.R (G.R u)) (G.R (G.R y)) := G.gpm (G.d f16024) f1192 (G.d f949) h (G.c f876)
        have f20005 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f16024) f1206 (G.d f1184) h (G.c f876)
        have f20007 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f16024) f1340 (G.d f1330) h (G.c f876)
        have f20009 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f16024) f1341 (G.d f1434) h (G.c f876)
        have f20010 : G.Pos a (G.R e) (G.R y) := G.gpm (G.d ta.t0) h f19995 (G.d f786) (G.d f1853)
        have f20011 : G.Pos (G.R e) (G.R (G.R y)) (G.R a) := G.gpm (G.c f180) (G.d f802) (G.d h) (G.d f16038) (G.c f20010)
        have f20013 : G.Pos (G.R (G.R y)) (G.R e) (G.R (G.R b)) := G.gpq f1872 (G.d f19997) f1855 (G.c h) f1853
        have f20038 : G.Pos (G.R a) y (G.R e) := G.gpn f180 f19988 f354 (G.d h16022) (G.c f1332)
        have f20043 : G.Pos (G.R a) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f20011) f19988 f354 (G.d f1854) f20038
        have f20064 : G.Pos (G.R a) (G.R (G.R b)) (G.R (G.R y)) := G.gpq (G.d f610) (G.d f19989) (G.d f20011) (G.c f941) f180
        have f20066 : G.Pos (G.R a) (G.R (G.R u)) (G.R (G.R y)) := G.gpq f501 (G.d f19989) (G.d f20011) (G.c f1188) f180
        have f20072 : G.Pos (G.R a) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f198 (G.d f19989) (G.d f20011) (G.c f1189) f180
        have f20164 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f19997) f1484 (G.c f20064) f1015 (G.d f941)
        have f20166 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f19997) f1477 (G.c f20064) f1297 (G.d f941)
        have f20168 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f19997) f1585 (G.c f20064) f1430 (G.d f941)
        have f20172 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R u)) := G.gpp (G.c f19997) (G.c f594) (G.d f20013) f1135 f1138
        have f20218 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f19999) f1629 (G.c f20066) f1732 (G.d f1188)
        have f20219 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f19999) (G.d f1503) (G.c f20066) (G.c f1638) (G.d f1188)
        have f20220 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f19999) (G.d f1602) (G.c f20066) (G.c f1723) (G.d f1188)
        have f20247 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpn (G.c f20072) (G.d f1445) (G.c f20005) (G.c f1506) (G.d f1189)
        have f20248 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f20072) (G.d f1688) (G.c f20005) (G.c f1605) (G.d f1189)
        have f20252 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpn (G.c f20043) f1600 (G.c f20007) (G.c f1803) (G.d f1332)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), f20005, (G.d f1600), (G.d f1638), (G.c f1297), f20007, (G.d f1723), (G.c f1430), f20009, (G.c f1135), f19999, f19997, (G.c f1592), (G.c f1624), (G.c f1455), f20247, (G.c f1720), (G.c f1697), f20248, (G.c f1492), (G.d f20218), (G.d f20164), (G.c f1806), (G.c f1794), f20252, (G.c f1479), (G.d f20219), (G.d f20166), (G.c f1549), (G.d f20220), (G.d f20168), (G.d f20172)⟩
    have f16050 : G.Pos (G.R a) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm g16049
    have g16055 : G.Pos b u y := by
      rcases G.gp mb mu my (Dis.n00 disbu) (Dis.n00 disby) (Dis.n00 disuy) with h | h
      · exact h
      · exfalso
        have f19572 : G.Pos (G.R b) (G.R y) (G.R u) := G.rotP rfl rfl rfl h
        have f19574 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f969) h f1054 (G.d g16025) (G.c cu.c1)
        have f19576 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f884) h cu.c3 (G.d g16025) (G.c cu.c1)
        have f19593 : G.Pos u y (G.R (G.R a)) := G.gpm (G.d f1054) (G.d f16027) (G.d h) (G.c f942) (G.d cu.c1)
        have f19595 : G.Pos u y (G.R (G.R b)) := G.gpm (G.d cu.c3) (G.d f16027) (G.d h) (G.c f919) (G.d cu.c1)
        have f19609 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl f19572
        have f19655 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g16025) ta.t0 (G.c f19574) tb.t0
        have f19669 : G.Pos y (G.R (G.R b)) a := G.gpq tb.t2 (G.c g16025) ta.t0 (G.c f19576) tb.t0
        have f19738 : G.Pos (G.R (G.R a)) (G.R (G.R y)) u := G.gpp f16024 (G.d f19593) (G.d f1852) (G.d f942) (G.c f19655)
        have f19746 : G.Pos (G.R (G.R a)) (G.R (G.R d)) y := G.gpq f16043 (G.d f19593) (G.d f1852) f1219 f19738
        have f19747 : G.Pos (G.R (G.R a)) (G.R (G.R e)) y := G.gpq f16044 (G.d f19593) (G.d f1852) f1448 f19738
        have f19754 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.gpq f1015 (G.d f19595) (G.c f19669) f1735 (G.d f919)
        have f19755 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1297 (G.d f19595) (G.c f19669) f1812 (G.d f919)
        have f19792 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f867) f19609 f1135 (G.d f16033) (G.c f912)
        have f19800 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f19792 f1492 f19609 f1015 f1135
        have f19802 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f19792 f1479 f19609 f1297 f1135
        have f19804 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp f19792 f1549 f19609 f1430 f1135
        have f19808 : G.Pos (G.R (G.R u)) (G.R (G.R y)) a := G.gpm (G.d f1135) (G.d f16040) (G.d f19609) (G.c f949) (G.d f912)
        have f19814 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f19609) f1732 (G.d f1492) f19808 (G.d f1135)
        have f19816 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R e)) := G.gpq (G.d f19609) (G.c f1638) (G.d f1479) f19808 (G.d f1135)
        have f19818 : G.Pos (G.R (G.R u)) (G.R (G.R y)) (G.R (G.R f)) := G.gpq (G.d f19609) (G.c f1723) (G.d f1549) f19808 (G.d f1135)
        have f19915 : G.Pos a y (G.R (G.R d)) := G.gpp (G.d f19655) (G.c f1015) (G.d f19669) (G.d f1184) (G.d f867)
        have f19916 : G.Pos a y (G.R (G.R e)) := G.gpp (G.d f19655) (G.c f1297) (G.d f19669) (G.d f1330) (G.d f867)
        have f19917 : G.Pos a y (G.R (G.R f)) := G.gpp (G.d f19655) (G.c f1430) (G.d f19669) (G.d f1434) (G.d f867)
        have f19920 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f16024) f19915 (G.d f1184) (G.d f1853) (G.d f19655)
        have f19921 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f16024) f19916 (G.d f1330) (G.d f1853) (G.d f19655)
        have f19922 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f16024) f19917 (G.d f1434) (G.d f1853) (G.d f19655)
        have f19956 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpp (G.c f19746) (G.c f1455) (G.c f19754) (G.d f1444) (G.d f1561)
        have f19957 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpp (G.c f19746) (G.c f1697) (G.c f19754) (G.d f1687) (G.d f1561)
        have f19958 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f16043) f19956 (G.d f1444) (G.d f1867) (G.c f19746)
        have f19959 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f16043) f19957 (G.d f1687) (G.d f1867) (G.c f19746)
        have f19963 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpp (G.c f19747) (G.c f1794) (G.c f19755) f1601 (G.c f1476)
        have f19964 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f16044) f19963 f1601 (G.d f1870) (G.c f19747)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), f19920, (G.d f1600), (G.d f1638), (G.c f1297), f19921, (G.d f1723), (G.c f1430), f19922, (G.c f1135), (G.d f19808), (G.d f19792), (G.c f1592), (G.c f1624), (G.c f1455), f19958, (G.c f1720), (G.c f1697), f19959, (G.c f1492), (G.d f19814), (G.d f19800), (G.c f1806), (G.c f1794), f19964, (G.c f1479), (G.d f19816), (G.d f19802), (G.c f1549), (G.d f19818), (G.d f19804), (G.d f19609)⟩
    have f16057 : G.Pos b (G.R (G.R d)) y := G.gpq (G.c f1743) (G.d g16025) g16055 (G.d f1584) (G.c cu.c1)
    have f16058 : G.Pos b (G.R (G.R e)) y := G.gpq (G.c f1813) (G.d g16025) g16055 (G.d f1501) (G.c cu.c1)
    have f16060 : G.Pos u y v := G.gpq (G.d f16027) ruv.u0 (G.d luv.u0) (G.c g16055) (G.d cu.c1)
    have f16061 : G.Pos u y w := G.gpq (G.d f16027) ruw.u0 (G.d luw.u0) (G.c g16055) (G.d cu.c1)
    have f16062 : G.Pos u (G.R (G.R d)) y := G.gpp (G.c ldu.u2) (G.c g16055) (G.d f1743) (G.d f16027) (G.d cu.c1)
    have f16074 : G.Pos (G.R (G.R d)) y v := G.gpp (G.c f16057) (G.d ldv.v2) (G.c f16047) f1783 (G.c f355)
    have f16075 : G.Pos (G.R (G.R d)) y w := G.gpp (G.c f16057) (G.d ldw.v2) (G.c f16047) f1790 (G.c f355)
    have g16127 : G.Pos b v y := by
      rcases G.gp mb mv my (Dis.n00 disbv) (Dis.n00 disby) (Dis.n00 disvy) with h | h
      · exact h
      · exfalso
        have f19108 : G.Pos (G.R b) (G.R y) (G.R v) := G.rotP rfl rfl rfl h
        have f19110 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f969) h f1055 (G.d g16025) (G.c cv.c1)
        have f19112 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f884) h cv.c3 (G.d g16025) (G.c cv.c1)
        have f19144 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl f19108
        have f19195 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g16025) ta.t0 (G.c f19110) tb.t0
        have f19197 : G.Pos y (G.R (G.R a)) (G.R (G.R d)) := G.gpq ta.t2 (G.d f16057) td.t2 (G.c f19110) tb.t0
        have f19198 : G.Pos y (G.R (G.R a)) (G.R (G.R e)) := G.gpq ta.t2 (G.d f16058) te.t2 (G.c f19110) tb.t0
        have f19214 : G.Pos y (G.R (G.R b)) a := G.gpq tb.t2 (G.c g16025) ta.t0 (G.c f19112) tb.t0
        have f19216 : G.Pos y (G.R (G.R b)) (G.R (G.R d)) := G.gpq tb.t2 (G.d f16057) td.t2 (G.c f19112) tb.t0
        have f19217 : G.Pos y (G.R (G.R b)) (G.R (G.R e)) := G.gpq tb.t2 (G.d f16058) te.t2 (G.c f19112) tb.t0
        have f19380 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f867) f19144 f1136 (G.d f16033) (G.c f959)
        have f19388 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f19380 f1494 f19144 f1015 f1136
        have f19390 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f19380 f1481 f19144 f1297 f1136
        have f19392 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp f19380 f1551 f19144 f1430 f1136
        have f19396 : G.Pos (G.R (G.R v)) (G.R (G.R y)) a := G.gpm (G.d f1136) (G.d f16041) (G.d f19144) (G.c f991) (G.d f959)
        have f19403 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f19144) (G.c f1761) (G.d f1494) f19396 (G.d f1136)
        have f19405 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R e)) := G.gpq (G.d f19144) (G.c f1663) (G.d f1481) f19396 (G.d f1136)
        have f19407 : G.Pos (G.R (G.R v)) (G.R (G.R y)) (G.R (G.R f)) := G.gpq (G.d f19144) (G.c f1729) (G.d f1551) f19396 (G.d f1136)
        have f19529 : G.Pos a y (G.R (G.R d)) := G.gpp (G.d f19195) (G.c f1015) (G.d f19214) (G.d f1184) (G.d f867)
        have f19530 : G.Pos a y (G.R (G.R e)) := G.gpp (G.d f19195) (G.c f1297) (G.d f19214) (G.d f1330) (G.d f867)
        have f19531 : G.Pos a y (G.R (G.R f)) := G.gpp (G.d f19195) (G.c f1430) (G.d f19214) (G.d f1434) (G.d f867)
        have f19534 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f16024) f19529 (G.d f1184) (G.d f1853) (G.d f19195)
        have f19535 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f16024) f19530 (G.d f1330) (G.d f1853) (G.d f19195)
        have f19536 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f16024) f19531 (G.d f1434) (G.d f1853) (G.d f19195)
        have f19540 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpp (G.d f19197) (G.c f1455) (G.d f19216) (G.d f1444) (G.d f1561)
        have f19541 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpp (G.d f19197) (G.c f1697) (G.d f19216) (G.d f1687) (G.d f1561)
        have f19544 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f16043) f19540 (G.d f1444) (G.d f1867) (G.d f19197)
        have f19545 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f16043) f19541 (G.d f1687) (G.d f1867) (G.d f19197)
        have f19546 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpp (G.d f19198) (G.c f1794) (G.d f19217) f1601 (G.c f1476)
        have f19549 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f16044) f19546 f1601 (G.d f1870) (G.d f19198)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mv)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1445), (G.c f1688), (G.d f1761), (G.c f1015), f19534, (G.d f1600), (G.d f1663), (G.c f1297), f19535, (G.d f1729), (G.c f1430), f19536, (G.c f1136), (G.d f19396), (G.d f19380), (G.c f1592), (G.d f1640), (G.c f1455), f19544, (G.d f1726), (G.c f1697), f19545, (G.c f1494), (G.d f19403), (G.d f19388), (G.d f1808), (G.c f1794), f19549, (G.c f1481), (G.d f19405), (G.d f19390), (G.c f1551), (G.d f19407), (G.d f19392), (G.d f19144)⟩
    have f16129 : G.Pos v y w := G.gpq (G.d f16028) rvw.u0 (G.d lvw.u0) (G.c g16127) (G.d cv.c1)
    have g16133 : G.Pos b w y := by
      rcases G.gp mb mw my (Dis.n00 disbw) (Dis.n00 disby) (Dis.n00 diswy) with h | h
      · exact h
      · exfalso
        have f18644 : G.Pos (G.R b) (G.R y) (G.R w) := G.rotP rfl rfl rfl h
        have f18646 : G.Pos b y (G.R (G.R a)) := G.gpn (G.c f969) h f1056 (G.d g16025) (G.c cw.c1)
        have f18648 : G.Pos b y (G.R (G.R b)) := G.gpn (G.d f884) h cw.c3 (G.d g16025) (G.c cw.c1)
        have f18679 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl f18644
        have f18732 : G.Pos y (G.R (G.R a)) a := G.gpq ta.t2 (G.c g16025) ta.t0 (G.c f18646) tb.t0
        have f18735 : G.Pos y (G.R (G.R a)) (G.R (G.R d)) := G.gpq ta.t2 (G.d f16057) td.t2 (G.c f18646) tb.t0
        have f18736 : G.Pos y (G.R (G.R a)) (G.R (G.R e)) := G.gpq ta.t2 (G.d f16058) te.t2 (G.c f18646) tb.t0
        have f18750 : G.Pos y (G.R (G.R b)) a := G.gpq tb.t2 (G.c g16025) ta.t0 (G.c f18648) tb.t0
        have f18753 : G.Pos y (G.R (G.R b)) (G.R (G.R d)) := G.gpq tb.t2 (G.d f16057) td.t2 (G.c f18648) tb.t0
        have f18754 : G.Pos y (G.R (G.R b)) (G.R (G.R e)) := G.gpq tb.t2 (G.d f16058) te.t2 (G.c f18648) tb.t0
        have f18910 : G.Pos (G.R (G.R b)) (G.R (G.R y)) a := G.gpn (G.c f867) f18679 f1137 (G.d f16033) (G.c f994)
        have f18918 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f18910 f1496 f18679 f1015 f1137
        have f18920 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp f18910 f1483 f18679 f1297 f1137
        have f18922 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.gpp f18910 f1553 f18679 f1430 f1137
        have f18926 : G.Pos (G.R (G.R w)) (G.R (G.R y)) a := G.gpm (G.d f1137) (G.d f16042) (G.d f18679) (G.c f1011) (G.d f994)
        have f18934 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpq (G.d f18679) (G.c f1762) (G.d f1496) f18926 (G.d f1137)
        have f18936 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R e)) := G.gpq (G.d f18679) (G.c f1664) (G.d f1483) f18926 (G.d f1137)
        have f18938 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R f)) := G.gpq (G.d f18679) (G.c f1730) (G.d f1553) f18926 (G.d f1137)
        have f19060 : G.Pos a y (G.R (G.R d)) := G.gpp (G.d f18732) (G.c f1015) (G.d f18750) (G.d f1184) (G.d f867)
        have f19061 : G.Pos a y (G.R (G.R e)) := G.gpp (G.d f18732) (G.c f1297) (G.d f18750) (G.d f1330) (G.d f867)
        have f19062 : G.Pos a y (G.R (G.R f)) := G.gpp (G.d f18732) (G.c f1430) (G.d f18750) (G.d f1434) (G.d f867)
        have f19065 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpm (G.d f16024) f19060 (G.d f1184) (G.d f1853) (G.d f18732)
        have f19066 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f16024) f19061 (G.d f1330) (G.d f1853) (G.d f18732)
        have f19067 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f16024) f19062 (G.d f1434) (G.d f1853) (G.d f18732)
        have f19074 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpp (G.d f18735) (G.c f1455) (G.d f18753) (G.d f1444) (G.d f1561)
        have f19075 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpp (G.d f18735) (G.c f1697) (G.d f18753) (G.d f1687) (G.d f1561)
        have f19078 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpm (G.d f16043) f19074 (G.d f1444) (G.d f1867) (G.d f18735)
        have f19079 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f16043) f19075 (G.d f1687) (G.d f1867) (G.d f18735)
        have f19080 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpp (G.d f18736) (G.c f1794) (G.d f18754) f1601 (G.c f1476)
        have f19083 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpm (G.d f16044) f19080 f1601 (G.d f1870) (G.d f18736)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨(G.c f1445), (G.c f1688), (G.d f1762), (G.c f1015), f19065, (G.d f1600), (G.d f1664), (G.c f1297), f19066, (G.d f1730), (G.c f1430), f19067, (G.c f1137), (G.d f18926), (G.d f18910), (G.c f1592), (G.d f1641), (G.c f1455), f19078, (G.d f1727), (G.c f1697), f19079, (G.c f1496), (G.d f18934), (G.d f18918), (G.d f1809), (G.c f1794), f19083, (G.c f1483), (G.d f18936), (G.d f18920), (G.c f1553), (G.d f18938), (G.d f18922), (G.d f18679)⟩
    have g16136 : G.Pos b (G.R y) w := by
      rcases G.gp mb mw (G.memR my) (Dis.n00 disbw) (Dis.n01 disby) (Dis.n01 diswy) with h | h
      · exfalso
        have f18184 : G.Pos b a (G.R y) := G.gpq (G.c cw.c1) (G.d tb.t0) h (G.d g16025) g16133
        have f18185 : G.Pos b u (G.R y) := G.gpq (G.c ruw.u0) (G.d tb.t0) h g16055 g16133
        have f18186 : G.Pos b v (G.R y) := G.gpq (G.c rvw.u0) (G.d tb.t0) h g16127 g16133
        have f18191 : G.Pos w a (G.R y) := G.gpp (G.d f16029) (G.c h) (G.d cw.c1) (G.d tw.t0) (G.c g16133)
        have f18192 : G.Pos w u (G.R y) := G.gpp (G.d f16061) (G.c h) (G.d ruw.u0) (G.d tw.t0) (G.c g16133)
        have f18193 : G.Pos w v (G.R y) := G.gpp (G.d f16129) (G.c h) (G.d rvw.u0) (G.d tw.t0) (G.c g16133)
        have f18212 : G.Pos a (G.R y) u := G.gpq (G.d ta.t0) cu.c1 f16027 (G.c f18184) g16025
        have f18213 : G.Pos a (G.R y) v := G.gpq (G.d ta.t0) cv.c1 f16028 (G.c f18184) g16025
        have f18223 : G.Pos u (G.R y) v := G.gpq (G.d f18212) ruv.u0 (G.d luv.u0) (G.c f18185) (G.d cu.c1)
        exact G.no7 ma my (G.memR my) mb mw mv mu
          ⟨(G.d ta.t0), g16025, f16029, f16028, f16027, (G.c f18184), (G.c f18191), f18213, f18212, cw.c1, cv.c1, cu.c1, lvw.u0, luw.u0, luv.u0, tb.t0, tw.t0, tv.t0, tu.t0, (G.d g16133), (G.d g16127), (G.d g16055), (G.c f16129), (G.c f16061), (G.c f16060), (G.d h), (G.d f18186), (G.d f18185), (G.d f18193), (G.d f18192), (G.c f18223), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c buvw.u0)⟩
      · exact h
    have f16137 : G.Pos (G.R b) (G.R (G.R y)) (G.R w) := G.rotP rfl rfl rfl g16136
    have f16138 : G.Pos (G.R (G.R b)) y (G.R (G.R w)) := G.rotP rfl (G.cube y).symm rfl f16137
    have g16139 : G.Pos b (G.R y) (G.R w) := by
      rcases G.gp mb (G.memR mw) (G.memR my) (Dis.n01 disbw) (Dis.n01 disby) (Dis.n11 diswy) with h | h
      · exfalso
        have f17755 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f17785 : G.Pos (G.R (G.R b)) w y := G.rotP rfl (G.cube w).symm (G.cube y).symm f17755
        have f17799 : G.Pos (G.R (G.R w)) (G.R (G.R y)) a := G.gpn (G.c f1011) (G.c f17755) (G.c f1131) (G.d f16042) (G.d f514)
        have f17801 : G.Pos (G.R (G.R w)) (G.R (G.R y)) u := G.gpp f17799 (G.d f1076) (G.c f17755) (G.c f1748) (G.c f1131)
        have f17805 : G.Pos (G.R (G.R w)) (G.R (G.R y)) w := G.gpp f17799 (G.d f1111) (G.c f17755) f1777 (G.c f1131)
        have f17808 : G.Pos (G.R (G.R w)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp f17799 (G.c f1565) (G.c f17755) (G.c f1762) (G.c f1131)
        have f18015 : G.Pos w y (G.R (G.R w)) := G.gpn (G.d f1777) (G.c f17785) (G.c f1170) (G.d f16029) (G.c f922)
        have f18090 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1184) (G.d f17799) (G.d f16024) (G.d f1762) (G.d f1011)
        have f18097 : G.Pos (G.R (G.R w)) u y := G.gpq f17801 (G.d f18015) (G.d f1864) (G.d f1756) f17805
        have f18098 : G.Pos (G.R (G.R w)) (G.R (G.R d)) y := G.gpq f17808 f18097 (G.d f1864) (G.c f1757) f17801
        have f18107 : G.Pos (G.R (G.R d)) a y := G.gpm (G.d f1867) f1762 (G.c f18090) (G.c f18098) (G.d f17808)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g16025, f16029, f16028, f16027, (G.c f18107), cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g16133), (G.d g16127), (G.d g16055), (G.d f16057), (G.c f16129), (G.c f16061), (G.c f16075), (G.c f16060), (G.c f16074), (G.d f16062), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
      · exact h
    have f16140 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl g16139
    have f16141 : G.Pos b (G.R y) (G.R (G.R a)) := G.gpp g16139 f1056 g16136 f129 f936
    have f16146 : G.Pos b (G.R y) (G.R (G.R b)) := G.gpp g16139 cw.c3 g16136 f935 f936
    have f16147 : G.Pos b (G.R y) (G.R (G.R w)) := G.gpp g16139 (G.c f1145) f16146 (G.d f661) f935
    have f16152 : G.Pos (G.R (G.R b)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f16140
    have f16153 : G.Pos (G.R b) (G.R (G.R y)) a := G.gpp f16140 f137 f16137 f1131 (G.c f663)
    have f16159 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R b)) := G.gpp f16140 f814 f16137 (G.c f1014) (G.c f663)
    have f16164 : G.Pos (G.R (G.R b)) y (G.R a) := G.gpp f16152 f1142 f16138 (G.c f897) f1170
    have f16168 : G.Pos (G.R (G.R b)) y b := G.gpp f16152 f1145 f16138 (G.c cw.c3) f1170
    have f16170 : G.Pos (G.R (G.R b)) y (G.R b) := G.gpp f16152 f1014 f16138 (G.c f888) f1170
    have g16199 : G.Pos b (G.R y) d := by
      rcases G.gp mb md (G.memR my) (Dis.n00 disbd) (Dis.n01 disby) (Dis.n01 disdy) with h | h
      · exfalso
        have f17507 : G.Pos (G.R b) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f17531 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm f17507
        have f17622 : G.Pos (G.R (G.R d)) a y := G.gpn (G.c f17531) (G.d f1189) (G.c f16047) (G.d f1015) (G.c f1484)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g16025, f16029, f16028, f16027, (G.c f17622), cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g16133), (G.d g16127), (G.d g16055), (G.d f16057), (G.c f16129), (G.c f16061), (G.c f16075), (G.c f16060), (G.c f16074), (G.d f16062), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
      · exact h
    have f16200 : G.Pos (G.R b) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl g16199
    have f16206 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f16200
    have f16207 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R u)) := G.gpp f16200 f1129 f16153 f358 f1016
    have f16211 : G.Pos (G.R b) (G.R d) y := G.gpq f16200 (G.d f16170) (G.d f1857) f126 f16159
    have f16216 : G.Pos (G.R (G.R b)) y u := G.gpp f16206 (G.d f889) f16164 f1735 f1484
    have f16218 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f16206 f1477 f16164 f1455 f1484
    have f16219 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f16206 f1585 f16164 f1697 f1484
    have f16220 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R y) := G.gpq f16206 (G.d f16146) (G.d tb.t2) f1128 f16168
    have f16221 : G.Pos (G.R b) (G.R (G.R u)) y := G.gpq f16207 (G.d f16170) (G.d f1857) (G.c f958) f16159
    have f16225 : G.Pos (G.R (G.R b)) u (G.R y) := G.gpq f16216 (G.d f16146) (G.d tb.t2) (G.c cu.c3) f16168
    have f16226 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R y) := G.gpq f16218 f16225 (G.d tb.t2) f1812 f16216
    have g16265 : G.Pos b (G.R y) (G.R (G.R d)) := by
      rcases G.gp mb (G.memR (G.memR md)) (G.memR my) (Dis.n02 disbd) (Dis.n01 disby) (Dis.n21 disdy) with h | h
      · exfalso
        have f17166 : G.Pos (G.R b) d (G.R (G.R y)) := G.rotP rfl (G.cube d).symm rfl h
        have f17167 : G.Pos b a (G.R y) := G.gpm h (G.c f969) (G.d f1584) f16141 (G.d f1218)
        have f17170 : G.Pos (G.R (G.R d)) a (G.R y) := G.gpn (G.c f16220) f1584 (G.c h) (G.d f1015) (G.c f1128)
        have f17189 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R w)) := G.gpp (G.c h) (G.c f1496) (G.c f16220) (G.c f1683) (G.c f1128)
        have f17190 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R e)) := G.gpp (G.c h) (G.c f1455) (G.c f16220) f1456 (G.c f1128)
        have f17191 : G.Pos (G.R (G.R d)) (G.R y) (G.R (G.R f)) := G.gpp (G.c h) (G.c f1697) (G.c f16220) f1698 (G.c f1128)
        have f17192 : G.Pos (G.R (G.R b)) (G.R d) y := G.rotP rfl rfl (G.cube y).symm f17166
        have f17221 : G.Pos a (G.R y) (G.R (G.R a)) := G.gpp (G.c f17167) (G.d f1184) (G.c f17170) f969 (G.c f1584)
        have f17234 : G.Pos a (G.R y) (G.R d) := G.gpp (G.c f17167) f1205 (G.c f17170) f971 (G.c f1584)
        have f17235 : G.Pos (G.R y) (G.R (G.R b)) a := G.gpp (G.c f16146) (G.c ta.t0) (G.c tb.t2) (G.d f17167) (G.c tb.t0)
        have f17238 : G.Pos (G.R y) (G.R (G.R w)) a := G.gpp (G.c f16147) (G.c ta.t0) (G.c tw.t2) (G.d f17167) (G.c tb.t0)
        have f17258 : G.Pos a (G.R y) (G.R (G.R e)) := G.gpp (G.c f17170) (G.c f1297) (G.d f17235) (G.c f1445) (G.c f1015)
        have f17259 : G.Pos a (G.R y) (G.R (G.R f)) := G.gpp (G.c f17170) (G.c f1430) (G.d f17235) (G.c f1688) (G.c f1015)
        have f17303 : G.Pos (G.R (G.R w)) (G.R (G.R e)) (G.R y) := G.gpq (G.c f1641) (G.d f16147) (G.d f17189) (G.d f1509) f1683
        have f17304 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R y) := G.gpq (G.c f1727) (G.d f16147) (G.d f17189) (G.d f1706) f1683
        have f17305 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R f)) := G.gpn (G.d f1592) (G.c f16226) (G.c f1794) (G.d f17190) (G.d f1455)
        have f17306 : G.Pos (G.R (G.R b)) y a := G.gpn f1134 f16164 (G.d f941) f17192 (G.c f312)
        have f17309 : G.Pos (G.R d) y a := G.gpp (G.c f17192) (G.c f1016) (G.c f16211) (G.d f1134) (G.c f126)
        have f17419 : G.Pos a (G.R (G.R a)) y := G.gpm (G.d f17309) f17221 (G.c f875) (G.d ta.t0) f17234
        have f17420 : G.Pos a (G.R (G.R d)) y := G.gpm f17419 (G.c f17170) (G.d f1184) (G.d ta.t0) f17221
        have f17421 : G.Pos a (G.R (G.R e)) y := G.gpm f17419 f17258 (G.d f1330) (G.d ta.t0) f17221
        have f17422 : G.Pos a (G.R (G.R f)) y := G.gpm f17419 f17259 (G.d f1434) (G.d ta.t0) f17221
        have f17436 : G.Pos a (G.R (G.R w)) y := G.gpm (G.d f17309) (G.d f17238) f1201 (G.d ta.t0) f17234
        have f17466 : G.Pos (G.R (G.R w)) y (G.R (G.R d)) := G.gpp (G.c f17436) (G.d f17189) (G.d tw.t2) (G.c f1762) (G.c f17238)
        have f17467 : G.Pos (G.R (G.R w)) y (G.R (G.R e)) := G.gpp (G.c f17436) f17303 (G.d tw.t2) (G.c f1664) (G.c f17238)
        have f17468 : G.Pos (G.R (G.R w)) y (G.R (G.R f)) := G.gpp (G.c f17436) f17304 (G.d tw.t2) (G.c f1730) (G.c f17238)
        have f17486 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.c f17421) (G.d f17190) (G.d te.t2) f1445 (G.d f17258)
        have f17487 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d te.t2) f1600 (G.c f17421) f17305 (G.d f17258)
        have f17488 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp (G.c f17422) (G.d f17191) (G.d tf.t2) f1688 (G.d f17259)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mw)) (G.memR (G.memR mb)) my
          ⟨(G.c f1445), (G.c f1688), (G.d f1762), (G.c f1015), f17420, (G.d f1600), (G.d f1664), (G.c f1297), f17421, (G.d f1730), (G.c f1430), f17422, (G.c f1137), f17436, (G.d f17306), (G.c f1592), (G.d f1641), (G.c f1455), (G.d f17486), (G.d f1727), (G.c f1697), (G.d f17488), (G.c f1496), (G.d f17466), (G.d f16206), (G.d f1809), (G.c f1794), f17487, (G.c f1483), (G.d f17467), (G.d f16218), (G.c f1553), (G.d f17468), (G.d f16219), (G.d f16138)⟩
      · exact h
    have f16266 : G.Pos (G.R b) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm g16265
    have f16271 : G.Pos (G.R (G.R b)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f16266
    have f16276 : G.Pos (G.R (G.R b)) y (G.R (G.R u)) := G.gpp f16164 (G.c f371) f16271 f1140 (G.c f312)
    have g16280 : G.Pos u (G.R y) (G.R u) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exfalso
        have f16957 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f16982 : G.Pos (G.R (G.R u)) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm f16957
        have f16993 : G.Pos (G.R (G.R u)) (G.R (G.R y)) a := G.gpn (G.c f949) (G.c f16957) (G.d f963) (G.d f16040) (G.d f609)
        have f17089 : G.Pos (G.R (G.R u)) a y := G.gpp (G.d f962) (G.c f16221) (G.c f1129) f16982 (G.d f1074)
        have f17115 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1184) (G.d f16993) (G.d f16024) (G.c f1732) (G.d f949)
        have f17122 : G.Pos a y (G.R (G.R d)) := G.gpn f17115 (G.c f17089) (G.c f1732) (G.d f1853) (G.d f16993)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g16025, f16029, f16028, f16027, f17122, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g16133), (G.d g16127), (G.d g16055), (G.d f16057), (G.c f16129), (G.c f16061), (G.c f16075), (G.c f16060), (G.c f16074), (G.d f16062), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
      · exact h
    have f16281 : G.Pos (G.R u) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl g16280
    have f16296 : G.Pos (G.R (G.R u)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f16281
    have f16341 : G.Pos (G.R (G.R u)) y (G.R a) := G.gpp f16296 (G.c f374) (G.c f16221) (G.c f1125) (G.d f1074)
    have g16373 : G.Pos u (G.R y) d := by
      rcases G.gp mu md (G.memR my) (Dis.n00 disud) (Dis.n01 disuy) (Dis.n01 disdy) with h | h
      · exfalso
        have f16805 : G.Pos (G.R u) (G.R d) (G.R (G.R y)) := G.rotP rfl rfl rfl h
        have f16820 : G.Pos (G.R (G.R u)) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm f16805
        have f16877 : G.Pos (G.R (G.R d)) a y := G.gpn (G.c f16820) (G.d f1189) (G.c f16047) (G.d f1732) (G.c f1629)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g16025, f16029, f16028, f16027, (G.c f16877), cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g16133), (G.d g16127), (G.d g16055), (G.d f16057), (G.c f16129), (G.c f16061), (G.c f16075), (G.c f16060), (G.c f16074), (G.d f16062), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
      · exact h
    have f16374 : G.Pos (G.R u) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl g16373
    have f16380 : G.Pos (G.R (G.R u)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f16374
    have f16394 : G.Pos (G.R (G.R u)) y (G.R (G.R e)) := G.gpp f16380 (G.d f1503) f16341 f1624 f1629
    have f16395 : G.Pos (G.R (G.R u)) y (G.R (G.R f)) := G.gpp f16380 (G.d f1602) f16341 f1720 f1629
    have g16592 : G.Pos d e (G.R y) := by
      rcases G.gp md me (G.memR my) (Dis.n00 disde) (Dis.n01 disdy) (Dis.n01 disey) with h | h
      · exact h
      · exfalso
        have f16740 : G.Pos (G.R d) (G.R (G.R y)) (G.R e) := G.rotP rfl rfl rfl h
        have f16746 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl f16740
        have f16768 : G.Pos (G.R (G.R d)) a y := G.gpn f16746 (G.d f1189) (G.c f16047) (G.d f1445) (G.c f1506)
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g16025, f16029, f16028, f16027, (G.c f16768), cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g16133), (G.d g16127), (G.d g16055), (G.d f16057), (G.c f16129), (G.c f16061), (G.c f16075), (G.c f16060), (G.c f16074), (G.d f16062), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
    have f16593 : G.Pos (G.R d) (G.R e) (G.R (G.R y)) := G.rotP rfl rfl rfl g16592
    have f16596 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm f16593
    have f16599 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpm f16596 (G.c f1605) (G.c f1592) (G.c f16047) (G.c f1506)
    have f16600 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f16050) (G.d f1592) (G.c f16596) (G.c f1803) f1506
    have g16649 : G.Pos a (G.R (G.R b)) y := by
      rcases G.gp ma (G.memR (G.memR mb)) my (Dis.n02 disab) (Dis.n00 disay) (Dis.n20 disby) with h | h
      · exact h
      · exfalso
        have f16703 : G.Pos a y (G.R (G.R d)) := G.gpp h16022 (G.c f1015) h f1189 f941
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g16025, f16029, f16028, f16027, f16703, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g16133), (G.d g16127), (G.d g16055), (G.d f16057), (G.c f16129), (G.c f16061), (G.c f16075), (G.c f16060), (G.c f16074), (G.d f16062), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
    have g16652 : G.Pos a (G.R (G.R u)) y := by
      rcases G.gp ma (G.memR (G.memR mu)) my (Dis.n02 disau) (Dis.n00 disay) (Dis.n20 disuy) with h | h
      · exact h
      · exfalso
        have f16677 : G.Pos a y (G.R (G.R d)) := G.gpp h16022 (G.c f1732) h f1189 f1188
        exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
          ⟨g16025, f16029, f16028, f16027, f16677, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g16133), (G.d g16127), (G.d g16055), (G.d f16057), (G.c f16129), (G.c f16061), (G.c f16075), (G.c f16060), (G.c f16074), (G.d f16062), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩
    rcases G.gp ma (G.memR (G.memR md)) my (Dis.n02 disad) (Dis.n00 disay) (Dis.n20 disdy) with h | h
    · have f16663 : G.Pos a (G.R (G.R e)) y := G.gpm h f1332 (G.c f1445) h16022 f1189
      have f16664 : G.Pos a (G.R (G.R f)) y := G.gpm h f1333 (G.c f1688) h16022 f1189
      exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mu)) (G.memR (G.memR mb)) my
        ⟨(G.c f1445), (G.c f1688), (G.c f1732), (G.c f1015), h, (G.d f1600), (G.d f1638), (G.c f1297), f16663, (G.d f1723), (G.c f1430), f16664, (G.c f1135), g16652, g16649, (G.c f1592), (G.c f1624), (G.c f1455), f16596, (G.c f1720), (G.c f1697), f16599, (G.c f1492), (G.d f16380), (G.d f16206), (G.c f1806), (G.c f1794), f16600, (G.c f1479), (G.d f16394), (G.d f16218), (G.c f1549), (G.d f16395), (G.d f16219), (G.d f16276)⟩
    · exact G.no7 ma my mb mw mv mu (G.memR (G.memR md))
        ⟨g16025, f16029, f16028, f16027, h, cw.c1, cv.c1, cu.c1, (G.c f1584), lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.d g16133), (G.d g16127), (G.d g16055), (G.d f16057), (G.c f16129), (G.c f16061), (G.c f16075), (G.c f16060), (G.c f16074), (G.d f16062), (G.c rvw.u0), (G.c ruw.u0), (G.c f1790), (G.c ruv.u0), (G.c f1783), (G.c f1743), (G.c buvw.u0), (G.c f1789), (G.c f1775), (G.c f1767)⟩

end ErdosSzekeres.CapOrbit
