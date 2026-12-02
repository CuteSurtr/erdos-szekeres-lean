import CapTreeBase

/-!
# Case trees (generated)

The tree was found by a search program; every step below is an explicit term checked by the kernel.
-/

set_option maxRecDepth 4000

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Two hull orbits, three orbits in each cap in hull order CCDDCD, and an orbit containing all eight force a convex heptagon. Case tree with 37 leaves. -/
theorem par33_CCDDCD (G : HullGeo Pt) {a b u v w d e f y : Pt}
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
    (luv : Sup G.toGeo a v u)
    (ruv : Sup G.toGeo u b v)
    (quv : Hx G.toGeo u v)
    (buvd : Sup G.toGeo u d v)
    (buve : Sup G.toGeo u e v)
    (buvw : Sup G.toGeo u w v)
    (buvf : Sup G.toGeo u f v)
    (lud : Sup G.toGeo a d u)
    (rud : Sup G.toGeo u b d)
    (qud : Hx G.toGeo u d)
    (bude : Sup G.toGeo u e d)
    (budw : Sup G.toGeo u w d)
    (budf : Sup G.toGeo u f d)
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
    (lvd : Sup G.toGeo a d v)
    (rvd : Sup G.toGeo v b d)
    (qvd : Hx G.toGeo v d)
    (bvde : Sup G.toGeo v e d)
    (bvdw : Sup G.toGeo v w d)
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
  have f4 : G.Pos a d G.O := G.gpq ldw.u0 (G.c na) f3 cd.d3 cw.c2
  have f5 : G.Pos a e G.O := G.gpq lew.u0 (G.c na) f3 ce.d3 cw.c2
  have f6 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f7 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f8 : G.Pos (G.R a) G.O f := G.gpp (G.d na) (G.c cf.d1) (G.d hab.o2) (G.d cf.d3) (G.d hab.t1)
  have f9 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c lud.v0) f6 (G.d cu.c2) (G.d cd.d3)
  have f10 : G.Pos (G.R a) G.O v := G.gpp (G.d na) (G.c lvd.v0) f6 (G.d cv.c2) (G.d cd.d3)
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
  have f26 : G.Pos w (G.R a) (G.R w) := G.gpp luw.v1 (G.c nw) (G.d f11) quw.t2 (G.c quw.o2)
  have f27 : G.Pos w (G.R w) u := G.gpq quw.t2 (G.d quw.o1) (G.c quw.t1) (G.c nw) (G.c quw.o2)
  have f28 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f29 : G.Pos d (G.R d) a := G.gpq qud.t2 (G.c f4) (G.c lud.u1) (G.c nd) (G.c qud.o2)
  have f31 : G.Pos d (G.R a) (G.R d) := G.gpp lud.v1 (G.c nd) (G.d f6) qud.t2 (G.c qud.o2)
  have f32 : G.Pos d (G.R d) b := G.gpq qdw.t2 (G.c f15) (G.c rdw.u1) (G.c nd) (G.c qdw.o2)
  have f33 : G.Pos d (G.R d) e := G.gpp (G.c nd) (G.c rde.u0) f32 (G.d qde.o1) (G.c f15)
  have f34 : G.Pos d (G.R d) f := G.gpp (G.c nd) (G.c rdf.u0) f32 (G.d qdf.o1) (G.c f15)
  have f36 : G.Pos d (G.R d) w := G.gpq qdw.t2 (G.d qdw.o1) (G.c qdw.t1) (G.c nd) (G.c qdw.o2)
  have f37 : G.Pos G.O (G.R e) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl ne
  have f38 : G.Pos e (G.R e) a := G.gpq que.t2 (G.c f5) (G.c lue.u1) (G.c ne) (G.c que.o2)
  have f40 : G.Pos e (G.R a) (G.R e) := G.gpp lue.v1 (G.c ne) (G.d f7) que.t2 (G.c que.o2)
  have f41 : G.Pos e (G.R e) b := G.gpq qew.t2 (G.c f16) (G.c rew.u1) (G.c ne) (G.c qew.o2)
  have f44 : G.Pos e (G.R e) w := G.gpq qew.t2 (G.d qew.o1) (G.c qew.t1) (G.c ne) (G.c qew.o2)
  have f45 : G.Pos G.O (G.R f) (G.R (G.R f)) := G.rotP G.RO.symm rfl rfl nf
  have f49 : G.Pos f (G.R a) (G.R f) := G.gpp luf.v1 (G.c nf) (G.d f8) quf.t2 (G.c quf.o2)
  have f50 : G.Pos f (G.R f) u := G.gpq quf.t2 (G.d quf.o1) (G.c quf.t1) (G.c nf) (G.c quf.o2)
  have f51 : G.Pos (G.R f) G.O (G.R w) := G.gpp (G.d nf) (G.c bdwf.v1) (G.d qdf.o2) (G.d qwf.t2) (G.d qdf.t1)
  have f53 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f54 : G.Pos a b d := G.gpp cw.c1 f4 (G.c hab.o1) ldw.u0 f3
  have f55 : G.Pos a b e := G.gpp cw.c1 f5 (G.c hab.o1) lew.u0 f3
  have f56 : G.Pos b f a := G.gpq cf.d1 (G.d hab.o1) (G.c hab.t1) f17 (G.c hab.o2)
  have f57 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f58 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f53) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f59 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f53) (G.c cd.d1) (G.c hab.t2) f6 (G.d hab.o2)
  have f60 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f53) (G.c ce.d1) (G.c hab.t2) f7 (G.d hab.o2)
  have f61 : G.Pos (G.R a) (G.R b) f := G.gpp (G.c f53) (G.c cf.d1) (G.c hab.t2) f8 (G.d hab.o2)
  have f62 : G.Pos (G.R a) u b := G.gpq f9 (G.c cd.d1) (G.d hab.o2) (G.c lud.v0) f6
  have f63 : G.Pos (G.R a) v b := G.gpq f10 (G.c cd.d1) (G.d hab.o2) (G.c lvd.v0) f6
  have f64 : G.Pos (G.R a) w b := G.gpq f11 (G.c cf.d1) (G.d hab.o2) (G.c lwf.v0) f8
  have f65 : G.Pos G.O d (G.R b) := G.gpq (G.d f15) f53 nb (G.c f6) hab.o2
  have f66 : G.Pos G.O e (G.R b) := G.gpq (G.d f16) f53 nb (G.c f7) hab.o2
  have f67 : G.Pos G.O f (G.R b) := G.gpq (G.d f17) f53 nb (G.c f8) hab.o2
  have f68 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f69 : G.Pos a u (G.R b) := G.gpq cu.c1 (G.d f58) (G.d f14) cu.c2 hab.t1
  have f70 : G.Pos a v (G.R b) := G.gpq cv.c1 (G.d f58) (G.d f14) cv.c2 hab.t1
  have f71 : G.Pos a w (G.R b) := G.gpq cw.c1 (G.d f58) (G.d f14) cw.c2 hab.t1
  have f72 : G.Pos a d (G.R b) := G.gpq f54 (G.d f58) (G.d f14) cd.d3 hab.t1
  have f73 : G.Pos a e (G.R b) := G.gpq f55 (G.d f58) (G.d f14) ce.d3 hab.t1
  have f74 : G.Pos a f (G.R b) := G.gpq (G.d f56) (G.d f58) (G.d f14) cf.d3 hab.t1
  have f75 : G.Pos (G.R a) (G.R b) u := G.gpp f58 f62 (G.c hab.t2) (G.d cu.c2) (G.d hab.t1)
  have f76 : G.Pos (G.R a) (G.R b) v := G.gpp f58 f63 (G.c hab.t2) (G.d cv.c2) (G.d hab.t1)
  have f77 : G.Pos (G.R a) (G.R b) w := G.gpp f58 f64 (G.c hab.t2) (G.d cw.c2) (G.d hab.t1)
  have f78 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f79 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f68 (G.d hab.o2) (G.c hab.t2) (G.c f0) (G.c f53)
  have f80 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f57) (G.d hab.t2) (G.c f68) (G.d nb) (G.d f53)
  have f81 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f82 : G.Pos b (G.R w) a := G.gpq rdw.u1 (G.c cu.c1) (G.c f54) (G.c ruw.u1) (G.c rud.u0)
  have f83 : G.Pos b (G.R f) a := G.gpq rwf.v1 (G.c cu.c1) f82 (G.c ruf.u1) (G.c ruw.u1)
  have f84 : G.Pos b (G.R (G.R f)) a := G.gpq rwf.v2 (G.c cu.c1) f82 (G.c ruf.u2) (G.c ruw.u1)
  have f85 : G.Pos b (G.R (G.R w)) a := G.gpq rdw.u2 (G.c cu.c1) (G.c f54) (G.c ruw.u2) (G.c rud.u0)
  have f86 : G.Pos b (G.R d) a := G.gpq (G.d f32) (G.c cu.c1) (G.c f54) (G.c rud.u1) (G.c rud.u0)
  have f87 : G.Pos b (G.R e) a := G.gpq rde.u1 (G.c cu.c1) (G.c f54) (G.c rue.u1) (G.c rud.u0)
  have f88 : G.Pos b (G.R (G.R e)) a := G.gpq rde.u2 (G.c cu.c1) (G.c f54) (G.c rue.u2) (G.c rud.u0)
  have f89 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f90 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f91 : G.Pos (G.R a) (G.R b) (G.R v) := G.rotP rfl rfl rfl cv.c1
  have f92 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f93 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f94 : G.Pos (G.R a) (G.R b) (G.R w) := G.rotP rfl rfl rfl cw.c1
  have f95 : G.Pos b (G.R w) w := G.gpp rwf.v0 (G.c cw.c1) f82 (G.c rwf.u0) f56
  have f96 : G.Pos w (G.R f) a := G.gpm (G.c ldw.u0) rwf.u1 (G.d bdwf.v0) (G.d cw.c1) (G.d rdw.u0)
  have f97 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f98 : G.Pos w (G.R a) (G.R f) := G.gpp ldw.v0 f96 (G.c cw.c2) (G.d bdwf.v0) (G.c ldw.u0)
  have f99 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f100 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f101 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f0) (G.c cd.d1) f79 f6 (G.d hab.o2)
  have f102 : G.Pos (G.R a) (G.R u) b := G.gpq f81 (G.c cd.d1) (G.c hab.t2) (G.c lud.v1) f59
  have f103 : G.Pos (G.R a) (G.R v) b := G.gpq f91 (G.c cd.d1) (G.c hab.t2) (G.c lvd.v1) f59
  have f104 : G.Pos b (G.R u) a := G.gpq (G.d f102) (G.c f54) (G.c hab.t1) rud.v0 cd.d1
  have f105 : G.Pos b (G.R v) a := G.gpq (G.d f103) (G.c f54) (G.c hab.t1) rvd.v0 cd.d1
  have f106 : G.Pos b (G.R a) (G.R w) := G.gpp cd.d1 f82 (G.c hab.t1) rdw.u1 (G.c f54)
  have f107 : G.Pos b (G.R a) (G.R (G.R w)) := G.gpp cd.d1 f85 (G.c hab.t1) rdw.u2 (G.c f54)
  have f108 : G.Pos b (G.R a) (G.R d) := G.gpp cd.d1 f86 (G.c hab.t1) (G.d f32) (G.c f54)
  have f109 : G.Pos b (G.R a) (G.R e) := G.gpp cd.d1 f87 (G.c hab.t1) rde.u1 (G.c f54)
  have f110 : G.Pos b (G.R a) (G.R (G.R e)) := G.gpp cd.d1 f88 (G.c hab.t1) rde.u2 (G.c f54)
  have f111 : G.Pos b (G.R a) (G.R f) := G.gpp cd.d1 f83 (G.c hab.t1) rdf.u1 (G.c f54)
  have f112 : G.Pos b (G.R a) (G.R (G.R f)) := G.gpp cd.d1 f84 (G.c hab.t1) rdf.u2 (G.c f54)
  have f113 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f80) (G.d f79) cd.d2 hab.t2
  have f114 : G.Pos b (G.R u) (G.R (G.R a)) := G.gpq (G.d f102) f113 (G.d f79) rud.v0 cd.d1
  have f115 : G.Pos b (G.R v) (G.R (G.R a)) := G.gpq (G.d f103) f113 (G.d f79) rvd.v0 cd.d1
  have f116 : G.Pos b (G.R u) u := G.gpq (G.d f102) (G.c rud.u0) (G.d f62) rud.v0 cd.d1
  have f118 : G.Pos b (G.R v) v := G.gpq (G.d f103) (G.c rvd.u0) (G.d f63) rvd.v0 cd.d1
  have f119 : G.Pos b (G.R v) G.O := G.gpq (G.d f103) f15 (G.c hab.o2) rvd.v0 cd.d1
  have f120 : G.Pos d (G.R u) (G.R (G.R a)) := G.gpm (G.d f101) (G.d rud.v0) lud.v1 (G.c f113) (G.d cd.d1)
  have f122 : G.Pos d (G.R (G.R a)) w := G.gpn (G.d ldw.v0) (G.c f113) (G.c rdw.u0) (G.d f101) (G.d cd.d1)
  have f123 : G.Pos d (G.R (G.R a)) e := G.gpn (G.d lde.v0) (G.c f113) (G.c rde.u0) (G.d f101) (G.d cd.d1)
  have f124 : G.Pos d (G.R (G.R a)) f := G.gpn (G.d ldf.v0) (G.c f113) (G.c rdf.u0) (G.d f101) (G.d cd.d1)
  have f125 : G.Pos d (G.R u) (G.R b) := G.gpm (G.d f59) (G.d rud.v0) lud.v1 (G.c cd.d2) (G.d cd.d1)
  have f127 : G.Pos d (G.R a) (G.R w) := G.gpn (G.c rdw.u1) f31 qdw.t2 (G.d cd.d1) f32
  have f128 : G.Pos d (G.R a) (G.R f) := G.gpn (G.c rdf.u1) f127 bdwf.v1 (G.d cd.d1) (G.c rdw.u1)
  have f129 : G.Pos d (G.R a) (G.R e) := G.gpn (G.c rde.u1) f31 qde.t2 (G.d cd.d1) f32
  have f130 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f131 : G.Pos b (G.R w) (G.R (G.R a)) := G.gpq rdw.u1 (G.d f80) f113 (G.c f99) cd.d2
  have f132 : G.Pos b e (G.R (G.R a)) := G.gpq rde.u0 (G.d f80) f113 ce.d2 cd.d2
  have f133 : G.Pos b f (G.R (G.R a)) := G.gpq rdf.u0 (G.d f80) f113 cf.d2 cd.d2
  have f134 : G.Pos b (G.R w) G.O := G.gpq rdw.u1 (G.c nb) f15 (G.c f99) cd.d2
  have f135 : G.Pos (G.R b) a (G.R w) := G.gpp (G.c f14) (G.c rdw.v1) (G.d f72) f99 (G.d cd.d2)
  have f136 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f80 (G.c f59) (G.c f68) (G.d cd.d2) (G.d hab.t2)
  have f137 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.gpp f80 (G.c rdw.v1) f136 f99 (G.d cd.d2)
  have f138 : G.Pos (G.R b) (G.R (G.R a)) e := G.gpp f80 (G.c rde.v0) f136 (G.d ce.d2) (G.d cd.d2)
  have f139 : G.Pos (G.R b) (G.R (G.R a)) f := G.gpp f80 (G.c rdf.v0) f136 (G.d cf.d2) (G.d cd.d2)
  have f142 : G.Pos (G.R b) f (G.R u) := G.gpq (G.d cf.d2) (G.d f125) f90 (G.c rdf.v0) (G.d cd.d2)
  have f147 : G.Pos d (G.R b) u := G.gpp (G.c f65) (G.d rud.u0) (G.c cd.d2) (G.d qud.o1) (G.c f15)
  have f149 : G.Pos d (G.R b) (G.R d) := G.gpp rdw.v1 f32 (G.c cd.d2) qdw.t2 (G.c rdw.u1)
  have f150 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f151 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f0) (G.d cd.d3) f101 (G.d na) f6
  have f152 : G.Pos d (G.R w) a := G.gpq f127 f29 (G.c cd.d3) qdw.t2 f31
  have f153 : G.Pos d (G.R f) a := G.gpq f128 f152 (G.c cd.d3) bdwf.v1 f127
  have f154 : G.Pos d (G.R e) a := G.gpq f129 f29 (G.c cd.d3) qde.t2 f31
  have f155 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f156 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f151 (G.c ce.d1) f79 (G.d ce.d3) (G.d hab.t1)
  have f157 : G.Pos (G.R a) (G.R (G.R a)) w := G.gpp f156 f64 f79 (G.c lew.v0) (G.c ce.d1)
  have f158 : G.Pos (G.R a) (G.R w) e := G.gpp f97 (G.c ce.d1) (G.c f106) f156 f79
  have f159 : G.Pos (G.R a) (G.R (G.R a)) f := G.gpp f156 (G.c cf.d1) f79 (G.c lef.v0) (G.c ce.d1)
  have f161 : G.Pos e (G.R u) (G.R (G.R a)) := G.gpm (G.d f156) (G.d rue.v0) lue.v1 (G.c f132) (G.d ce.d1)
  have f164 : G.Pos e (G.R (G.R a)) f := G.gpn (G.d lef.v0) (G.c f132) (G.c ref.u0) (G.d f156) (G.d ce.d1)
  have f169 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f170 : G.Pos e (G.R b) u := G.gpp (G.c f66) (G.d rue.u0) (G.c ce.d2) (G.d que.o1) (G.c f16)
  have f172 : G.Pos e (G.R b) (G.R e) := G.gpp rew.v1 f41 (G.c ce.d2) qew.t2 (G.c rew.u1)
  have f173 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f174 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp f151 (G.c lue.v0) f156 (G.d cu.c2) (G.d ce.d3)
  have f175 : G.Pos (G.R a) (G.R u) a := G.gpp f89 (G.d ce.d3) (G.c lue.v1) f151 f156
  have f176 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp f151 (G.c lve.v0) f156 (G.d cv.c2) (G.d ce.d3)
  have f177 : G.Pos (G.R a) (G.R v) a := G.gpp f92 (G.d ce.d3) (G.c lve.v1) f151 f156
  have f178 : G.Pos (G.R a) (G.R w) a := G.gpp f97 (G.d ce.d3) f158 f151 f156
  have f179 : G.Pos (G.R a) (G.R d) a := G.gpp f150 (G.d ce.d3) (G.c lde.v1) f151 f156
  have f180 : G.Pos (G.R a) (G.R e) a := G.gpp f173 (G.d ce.d3) (G.c f40) f151 f156
  have f181 : G.Pos (G.R a) (G.R u) u := G.gpp f175 (G.c lue.v0) (G.c lue.v1) (G.d cu.c2) (G.d ce.d3)
  have f182 : G.Pos (G.R a) (G.R v) u := G.gpp f177 (G.c lue.v0) (G.c lve.v1) (G.d cu.c2) (G.d ce.d3)
  have f183 : G.Pos (G.R a) (G.R w) u := G.gpp f178 (G.c lue.v0) f158 (G.d cu.c2) (G.d ce.d3)
  have f184 : G.Pos (G.R a) (G.R d) u := G.gpp f179 (G.c lue.v0) (G.c lde.v1) (G.d cu.c2) (G.d ce.d3)
  have f185 : G.Pos (G.R a) (G.R e) u := G.gpp f180 (G.c lue.v0) (G.c f40) (G.d cu.c2) (G.d ce.d3)
  have f189 : G.Pos e (G.R w) a := G.gpq (G.d f158) f38 (G.c ce.d3) qew.t2 f40
  have f191 : G.Pos (G.R b) (G.R (G.R a)) (G.R f) := G.rotP rfl rfl rfl cf.d1
  have f192 : G.Pos f (G.R u) (G.R (G.R a)) := G.gpm (G.d f159) (G.d ruf.v0) luf.v1 (G.c f133) (G.d cf.d1)
  have f193 : G.Pos f (G.R v) (G.R (G.R a)) := G.gpm (G.d f159) (G.d rvf.v0) lvf.v1 (G.c f133) (G.d cf.d1)
  have f196 : G.Pos (G.R b) (G.R f) (G.R (G.R b)) := G.rotP rfl rfl rfl cf.d2
  have f197 : G.Pos f (G.R b) u := G.gpp (G.c f67) (G.d ruf.u0) (G.c cf.d2) (G.d quf.o1) (G.c f17)
  have f198 : G.Pos f (G.R b) v := G.gpp (G.c f67) (G.d rvf.u0) (G.c cf.d2) (G.d qvf.o1) (G.c f17)
  have f199 : G.Pos f (G.R b) w := G.gpp (G.c f67) (G.d rwf.u0) (G.c cf.d2) (G.d qwf.o1) (G.c f17)
  have f200 : G.Pos (G.R a) (G.R f) (G.R (G.R a)) := G.rotP rfl rfl rfl cf.d3
  have f201 : G.Pos a u (G.R u) := G.gpq luf.u0 (G.d f175) luf.u1 cu.c2 cf.d3
  have f202 : G.Pos a u (G.R v) := G.gpq luf.u0 (G.d f177) lvf.u1 cu.c2 cf.d3
  have f203 : G.Pos a u (G.R w) := G.gpq luf.u0 (G.d f178) lwf.u1 cu.c2 cf.d3
  have f204 : G.Pos a u (G.R d) := G.gpq luf.u0 (G.d f179) ldf.u1 cu.c2 cf.d3
  have f205 : G.Pos a u (G.R e) := G.gpq luf.u0 (G.d f180) lef.u1 cu.c2 cf.d3
  have f206 : G.Pos a v (G.R w) := G.gpq lvf.u0 (G.d f178) lwf.u1 cv.c2 cf.d3
  have f209 : G.Pos (G.R a) (G.R f) a := G.gpp f200 (G.d cf.d3) (G.c f49) f151 f159
  have f210 : G.Pos (G.R a) (G.R f) u := G.gpp f209 (G.c luf.v0) (G.c f49) (G.d cu.c2) (G.d cf.d3)
  have f212 : G.Pos (G.R a) (G.R v) (G.R u) := G.rotP rfl rfl rfl luv.u0
  have f213 : G.Pos u v (G.R w) := G.gpm ruw.u1 (G.d luv.u0) ruv.u0 (G.c f203) (G.d cu.c1)
  have f215 : G.Pos u v (G.R e) := G.gpm rue.u1 (G.d luv.u0) ruv.u0 (G.c f205) (G.d cu.c1)
  have f216 : G.Pos u v (G.R b) := G.gpm (G.d f147) (G.d luv.u0) buvd.u0 (G.c f69) (G.d lud.u0)
  have f217 : G.Pos (G.R v) (G.R (G.R a)) (G.R u) := G.rotP rfl rfl rfl luv.v0
  have f218 : G.Pos u v (G.R f) := G.gpq ruv.u0 (G.d f210) ruf.u1 (G.d luv.v0) (G.c f62)
  have f220 : G.Pos (G.R a) (G.R v) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.u1
  have f221 : G.Pos (G.R u) (G.R v) a := G.gpn (G.c f175) (G.c quv.t2) (G.d luv.u1) (G.d f212) (G.d luv.v1)
  have f223 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.v1
  have f224 : G.Pos (G.R a) (G.R u) G.O := G.gpp f89 f10 (G.c luv.v1) (G.c f0) f176
  have f226 : G.Pos (G.R u) (G.R b) v := G.gpn (G.d luv.v1) (G.d f90) (G.c ruv.v0) (G.d f81) (G.c f102)
  have f227 : G.Pos (G.R u) (G.R b) u := G.gpn (G.c f181) f226 (G.d quv.t1) (G.d f81) (G.d luv.v1)
  have f228 : G.Pos (G.R u) (G.R b) G.O := G.gpn (G.c f224) f226 (G.d quv.o2) (G.d f81) (G.d luv.v1)
  have f229 : G.Pos (G.R u) (G.R v) G.O := G.gpn (G.c f224) (G.c quv.t2) (G.d quv.o2) (G.d f212) (G.d luv.v1)
  have f230 : G.Pos (G.R v) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luv.v2
  have f231 : G.Pos (G.R a) (G.R (G.R u)) b := G.gpq f220 f63 f103 (G.c luv.v2) (G.c f21)
  have f232 : G.Pos (G.R a) (G.R b) (G.R (G.R u)) := G.gpp f91 (G.c luv.v2) f76 f220 (G.c f21)
  have f233 : G.Pos (G.R u) (G.R b) (G.R v) := G.rotP rfl rfl rfl ruv.u0
  have f234 : G.Pos u w (G.R f) := G.gpq ruw.u0 f218 ruf.u1 buvw.u0 ruv.u0
  have f235 : G.Pos u d (G.R w) := G.gpq rud.u0 f213 ruw.u1 buvd.u0 ruv.u0
  have f237 : G.Pos u d (G.R e) := G.gpq rud.u0 f215 rue.u1 buvd.u0 ruv.u0
  have f238 : G.Pos u d (G.R f) := G.gpq rud.u0 f218 ruf.u1 buvd.u0 ruv.u0
  have f241 : G.Pos v d (G.R w) := G.gpm rvw.u1 (G.d buvd.u0) rvd.u0 (G.c f213) (G.d ruv.u0)
  have f243 : G.Pos v d (G.R e) := G.gpm rve.u1 (G.d buvd.u0) rvd.u0 (G.c f215) (G.d ruv.u0)
  have f244 : G.Pos v d (G.R f) := G.gpm rvf.u1 (G.d buvd.u0) rvd.u0 (G.c f218) (G.d ruv.u0)
  have f246 : G.Pos (G.R b) (G.R (G.R u)) (G.R v) := G.rotP rfl rfl rfl ruv.v0
  have f247 : G.Pos b (G.R (G.R d)) a := G.gpq rud.v2 (G.c cv.c1) f104 (G.c rvd.u2) ruv.v0
  have f248 : G.Pos b (G.R a) (G.R (G.R d)) := G.gpp (G.d f102) (G.c rvd.u2) (G.d f63) rud.v2 ruv.v0
  have f249 : G.Pos (G.R u) (G.R b) w := G.gpp f226 (G.c ruw.v0) (G.d f90) (G.c buvw.v0) (G.c ruv.v0)
  have f251 : G.Pos (G.R v) (G.R b) u := G.gpn (G.c f182) (G.d f93) (G.d ruv.u1) (G.d f91) (G.c f103)
  have f252 : G.Pos (G.R v) (G.R (G.R a)) v := G.gpp f230 (G.c f118) (G.c f115) (G.c f22) (G.d ruv.u1)
  have f253 : G.Pos (G.R v) (G.R (G.R a)) w := G.gpp f230 (G.c rvw.v0) (G.c f115) (G.d buvw.u1) (G.d ruv.u1)
  have f254 : G.Pos (G.R v) (G.R b) v := G.gpp f251 (G.c f118) (G.d f93) (G.c f22) (G.d ruv.u1)
  have f256 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.v1
  have f258 : G.Pos (G.R u) (G.R b) (G.R (G.R a)) := G.gpp f233 (G.c f114) (G.d f90) (G.d f217) (G.c ruv.v1)
  have f260 : G.Pos (G.R v) (G.R b) (G.R (G.R a)) := G.gpn f217 (G.d f93) (G.c f115) (G.d f233) (G.d ruv.v1)
  have f261 : G.Pos (G.R v) (G.R b) G.O := G.gpn (G.c f229) (G.d f93) (G.c f119) (G.d f233) (G.d ruv.v1)
  have f262 : G.Pos b (G.R (G.R v)) a := G.gpq ruv.v2 (G.c cu.c1) f104 (G.c ruv.u2) f116
  have f263 : G.Pos b (G.R a) (G.R (G.R v)) := G.gpp (G.d f102) (G.c ruv.u2) (G.d f62) ruv.v2 f116
  have f264 : G.Pos (G.R b) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm ruv.v2
  have f265 : G.Pos G.O (G.R v) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quv.o2
  have f266 : G.Pos (G.R u) (G.R v) (G.R (G.R u)) := G.rotP rfl rfl rfl quv.t1
  have f267 : G.Pos (G.R v) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl quv.t2
  have f268 : G.Pos (G.R u) (G.R (G.R u)) v := G.gpq f266 (G.d quv.o2) (G.c quv.t2) (G.c f18) f229
  have f270 : G.Pos v (G.R v) (G.R (G.R u)) := G.gpq quv.t2 (G.d f264) (G.d f268) (G.d f254) (G.d f226)
  have f271 : G.Pos (G.R v) (G.R (G.R u)) b := G.gpp (G.c f270) (G.d ruv.v1) (G.c f266) (G.c f118) (G.d quv.t2)
  have f272 : G.Pos (G.R v) (G.R (G.R u)) w := G.gpp (G.c f270) (G.d buvw.v1) (G.c f266) (G.d qvw.t1) (G.d quv.t2)
  have f273 : G.Pos (G.R v) (G.R (G.R u)) d := G.gpp (G.c f270) (G.d buvd.v1) (G.c f266) (G.d qvd.t1) (G.d quv.t2)
  have f274 : G.Pos (G.R v) (G.R (G.R u)) e := G.gpp (G.c f270) (G.d buve.v1) (G.c f266) (G.d qve.t1) (G.d quv.t2)
  have f276 : G.Pos (G.R u) (G.R d) (G.R v) := G.rotP rfl rfl rfl buvd.u0
  have f278 : G.Pos (G.R u) (G.R (G.R u)) d := G.gpq f266 (G.c buvd.v0) (G.c buvd.v1) f268 (G.c quv.t2)
  have f279 : G.Pos (G.R u) (G.R d) v := G.gpp f276 (G.c buvd.v0) (G.c qud.t2) (G.c quv.t2) (G.c buvd.v1)
  have f280 : G.Pos d (G.R u) (G.R w) := G.gpn (G.c rdw.u1) buvd.v0 (G.c f241) (G.d rud.v0) (G.d rvd.u0)
  have f281 : G.Pos d (G.R u) (G.R e) := G.gpn (G.c rde.u1) buvd.v0 (G.c f243) (G.d rud.v0) (G.d rvd.u0)
  have f282 : G.Pos d (G.R u) (G.R f) := G.gpn (G.c rdf.u1) buvd.v0 (G.c f244) (G.d rud.v0) (G.d rvd.u0)
  have f289 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buvd.v1
  have f291 : G.Pos (G.R u) (G.R a) (G.R d) := G.gpn (G.c qud.t2) (G.d f212) f276 (G.d lud.v1) (G.c buvd.v1)
  have f292 : G.Pos (G.R u) (G.R (G.R a)) w := G.gpq (G.d f217) (G.c budw.v0) (G.c buvw.v1) (G.c f120) (G.c buvd.v1)
  have f293 : G.Pos (G.R u) (G.R d) (G.R (G.R a)) := G.gpp f276 (G.c f120) (G.c qud.t2) (G.d f217) (G.c buvd.v1)
  have f297 : G.Pos (G.R u) (G.R (G.R u)) w := G.gpq f266 (G.c budw.v0) (G.c buvw.v1) f278 (G.c buvd.v1)
  have f298 : G.Pos (G.R u) (G.R d) (G.R (G.R u)) := G.gpp f276 f278 (G.c qud.t2) f266 (G.c buvd.v1)
  have f299 : G.Pos (G.R u) (G.R (G.R u)) e := G.gpq f266 (G.c bude.v0) (G.c buve.v1) f278 (G.c buvd.v1)
  have f301 : G.Pos (G.R u) (G.R d) G.O := G.gpp f276 (G.d qud.o2) (G.c qud.t2) f229 (G.c buvd.v1)
  have f305 : G.Pos (G.R v) (G.R d) G.O := G.gpn (G.c f229) (G.c qvd.t2) (G.d qvd.o2) (G.d f276) (G.d buvd.v1)
  have f306 : G.Pos (G.R d) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvd.v2
  have f307 : G.Pos (G.R u) (G.R e) (G.R v) := G.rotP rfl rfl rfl buve.u0
  have f309 : G.Pos (G.R u) (G.R e) v := G.gpp f307 (G.c buve.v0) (G.c que.t2) (G.c quv.t2) (G.c buve.v1)
  have f313 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buve.v1
  have f318 : G.Pos (G.R u) (G.R e) (G.R (G.R u)) := G.gpp f307 f299 (G.c que.t2) f266 (G.c buve.v1)
  have f321 : G.Pos (G.R v) (G.R a) (G.R e) := G.gpm (G.d f307) (G.d lve.v1) (G.c f212) (G.c qve.t2) (G.d buve.v1)
  have f324 : G.Pos (G.R e) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buve.v2
  have f325 : G.Pos (G.R u) (G.R w) (G.R v) := G.rotP rfl rfl rfl buvw.u0
  have f326 : G.Pos u w (G.R b) := G.gpq buwf.u0 f216 (G.d f197) buvw.u0 buvf.u0
  have f329 : G.Pos (G.R u) (G.R w) v := G.gpp f325 (G.c buvw.v0) (G.c quw.t2) (G.c quv.t2) (G.c buvw.v1)
  have f335 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buvw.v1
  have f336 : G.Pos (G.R u) (G.R w) a := G.gpp f325 (G.d luw.u1) (G.c quw.t2) f221 (G.c buvw.v1)
  have f337 : G.Pos (G.R u) (G.R a) (G.R w) := G.gpn (G.c quw.t2) (G.d f212) f325 (G.d luw.v1) (G.c buvw.v1)
  have f338 : G.Pos (G.R u) (G.R w) (G.R (G.R a)) := G.gpp f325 f292 (G.c quw.t2) (G.d f217) (G.c buvw.v1)
  have f340 : G.Pos (G.R u) (G.R w) (G.R (G.R u)) := G.gpp f325 f297 (G.c quw.t2) f266 (G.c buvw.v1)
  have f343 : G.Pos (G.R v) (G.R a) (G.R w) := G.gpm (G.d f325) (G.d lvw.v1) (G.c f212) (G.c qvw.t2) (G.d buvw.v1)
  have f346 : G.Pos (G.R w) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvw.v2
  have f347 : G.Pos (G.R u) (G.R f) (G.R v) := G.rotP rfl rfl rfl buvf.u0
  have f353 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buvf.v1
  have f355 : G.Pos (G.R u) (G.R a) (G.R f) := G.gpn (G.c quf.t2) (G.d f212) f347 (G.d luf.v1) (G.c buvf.v1)
  have f361 : G.Pos (G.R v) (G.R a) (G.R f) := G.gpm (G.d f347) (G.d lvf.v1) (G.c f212) (G.c qvf.t2) (G.d buvf.v1)
  have f362 : G.Pos (G.R v) (G.R f) (G.R (G.R a)) := G.gpn f217 (G.c qvf.t2) (G.c f193) (G.d f347) (G.d buvf.v1)
  have f365 : G.Pos a u (G.R f) := G.gpq lud.u0 (G.d f209) (G.d f153) cu.c2 cd.d3
  have f366 : G.Pos (G.R a) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl lud.u1
  have f367 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl lud.v1
  have f369 : G.Pos (G.R a) (G.R d) G.O := G.gpp (G.c f291) f6 (G.c f31) f224 (G.c lud.v1)
  have f371 : G.Pos (G.R a) (G.R f) G.O := G.gpp (G.c f355) f6 (G.c f128) f224 (G.c lud.v1)
  have f372 : G.Pos (G.R d) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm lud.v2
  have f373 : G.Pos (G.R a) (G.R w) (G.R (G.R u)) := G.gpp (G.c f343) (G.c lud.v2) (G.c f127) f220 (G.c lvd.v1)
  have f374 : G.Pos (G.R a) (G.R e) (G.R (G.R u)) := G.gpp (G.c f321) (G.c lud.v2) (G.c f129) f220 (G.c lvd.v1)
  have f375 : G.Pos (G.R a) (G.R f) (G.R (G.R u)) := G.gpp (G.c f361) (G.c lud.v2) (G.c f128) f220 (G.c lvd.v1)
  have f376 : G.Pos (G.R u) (G.R b) (G.R d) := G.rotP rfl rfl rfl rud.u0
  have f377 : G.Pos (G.R b) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl rud.v0
  have f378 : G.Pos (G.R u) (G.R b) (G.R (G.R d)) := G.rotP rfl rfl rfl rud.u1
  have f379 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpp f372 (G.d f108) (G.c f150) (G.d rud.u1) (G.c f184)
  have f382 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpp f379 (G.d qud.t2) (G.c f293) (G.c f32) (G.d rud.v1)
  have f383 : G.Pos (G.R d) (G.R (G.R u)) b := G.gpp f306 (G.d rud.v1) (G.c f298) (G.d rvd.u1) (G.c f279)
  have f384 : G.Pos (G.R d) (G.R (G.R u)) d := G.gpp f383 (G.d qud.t2) (G.c f298) (G.c f32) (G.d rud.v1)
  have f385 : G.Pos (G.R b) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm rud.v2
  have f386 : G.Pos G.O (G.R d) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qud.o2
  have f387 : G.Pos (G.R u) (G.R (G.R u)) u := G.gpp (G.c f18) (G.d qud.t1) f278 (G.d nu) (G.d qud.o2)
  have f388 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl qud.t2
  have f389 : G.Pos d (G.R w) (G.R (G.R a)) := G.gpq f280 (G.d f382) f120 qdw.t2 qud.t2
  have f390 : G.Pos d (G.R e) (G.R (G.R a)) := G.gpq f281 (G.d f382) f120 qde.t2 qud.t2
  have f391 : G.Pos d (G.R f) (G.R (G.R a)) := G.gpq f282 (G.d f382) f120 qdf.t2 qud.t2
  have f394 : G.Pos d (G.R w) (G.R (G.R u)) := G.gpq f280 (G.d f384) (G.d f278) qdw.t2 qud.t2
  have f396 : G.Pos d (G.R e) (G.R (G.R u)) := G.gpq f281 (G.d f384) (G.d f278) qde.t2 qud.t2
  have f398 : G.Pos d (G.R f) (G.R (G.R u)) := G.gpq f282 (G.d f384) (G.d f278) qdf.t2 qud.t2
  have f399 : G.Pos (G.R d) (G.R v) (G.R b) := G.gpq (G.d qvd.t2) (G.d f376) (G.d f149) (G.c f276) (G.d qud.t2)
  have f400 : G.Pos (G.R u) (G.R e) (G.R d) := G.rotP rfl rfl rfl bude.u0
  have f401 : G.Pos (G.R e) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl bude.v0
  have f402 : G.Pos (G.R u) (G.R e) (G.R (G.R d)) := G.rotP rfl rfl rfl bude.u1
  have f406 : G.Pos (G.R u) (G.R w) (G.R d) := G.rotP rfl rfl rfl budw.u0
  have f407 : G.Pos (G.R w) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl budw.v0
  have f413 : G.Pos (G.R f) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl budf.v0
  have f420 : G.Pos (G.R u) (G.R b) (G.R e) := G.rotP rfl rfl rfl rue.u0
  have f421 : G.Pos (G.R b) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl rue.v0
  have f422 : G.Pos (G.R u) (G.R b) (G.R (G.R e)) := G.rotP rfl rfl rfl rue.u1
  have f425 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl rue.v1
  have f427 : G.Pos (G.R e) (G.R (G.R u)) b := G.gpp f324 (G.d rue.v1) (G.c f318) (G.d rve.u1) (G.c f309)
  have f430 : G.Pos G.O (G.R e) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl que.o2
  have f431 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl que.t2
  have f439 : G.Pos (G.R e) (G.R v) (G.R b) := G.gpq (G.d qve.t2) (G.d f420) (G.d f172) (G.c f307) (G.d que.t2)
  have f440 : G.Pos (G.R u) (G.R w) (G.R e) := G.rotP rfl rfl rfl buew.u0
  have f441 : G.Pos (G.R w) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buew.v0
  have f444 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl buew.v1
  have f447 : G.Pos (G.R f) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buef.v0
  have f448 : G.Pos (G.R u) (G.R f) (G.R (G.R e)) := G.rotP rfl rfl rfl buef.u1
  have f450 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl buef.v1
  have f453 : G.Pos (G.R w) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luw.v2
  have f454 : G.Pos (G.R b) (G.R (G.R u)) (G.R w) := G.rotP rfl rfl rfl ruw.v0
  have f455 : G.Pos (G.R u) (G.R b) (G.R (G.R w)) := G.rotP rfl rfl rfl ruw.u1
  have f456 : G.Pos (G.R w) (G.R b) u := G.gpp (G.d f135) (G.d ruw.u1) (G.d f99) (G.d f203) (G.c f82)
  have f457 : G.Pos (G.R w) (G.R (G.R a)) v := G.gpp f453 (G.d rvw.u1) (G.c f131) (G.d f213) (G.d ruw.u1)
  have f458 : G.Pos (G.R w) (G.R (G.R a)) w := G.gpp f453 (G.c f95) (G.c f131) (G.c f27) (G.d ruw.u1)
  have f461 : G.Pos (G.R w) (G.R f) u := G.gpn (G.d f235) (G.c rwf.v1) (G.d ruw.u1) (G.d bdwf.v1) (G.d rdw.u1)
  have f462 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl ruw.v1
  have f463 : G.Pos (G.R w) (G.R (G.R u)) b := G.gpp f346 (G.d ruw.v1) (G.c f340) (G.d rvw.u1) (G.c f329)
  have f464 : G.Pos (G.R w) (G.R u) (G.R f) := G.gpm (G.d bdwf.v1) (G.d ruw.v1) (G.d f280) (G.c rwf.v1) (G.d rdw.u1)
  have f466 : G.Pos G.O (G.R w) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quw.o2
  have f467 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl quw.t2
  have f474 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl buwf.v1
  have f476 : G.Pos (G.R w) (G.R a) (G.R f) := G.gpm f464 (G.d lwf.v1) (G.d f337) (G.c qwf.t2) (G.d buwf.v1)
  have f478 : G.Pos (G.R f) (G.R (G.R u)) w := G.rotP rfl rfl (G.cube w).symm buwf.v2
  have f479 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl luf.v1
  have f481 : G.Pos (G.R u) (G.R b) (G.R f) := G.rotP rfl rfl rfl ruf.u0
  have f482 : G.Pos (G.R b) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl ruf.v0
  have f487 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl ruf.v1
  have f490 : G.Pos G.O (G.R f) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quf.o2
  have f491 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl quf.t2
  have f496 : G.Pos (G.R b) (G.R (G.R v)) (G.R d) := G.rotP rfl rfl rfl rvd.v0
  have f500 : G.Pos G.O (G.R d) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qvd.o2
  have f502 : G.Pos (G.R v) (G.R (G.R v)) d := G.gpq f267 (G.d qvd.o2) f273 (G.c f19) (G.c f265)
  have f504 : G.Pos (G.R v) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl qvd.t1
  have f506 : G.Pos (G.R v) (G.R (G.R v)) b := G.gpq f504 (G.c rvd.v0) (G.c rvd.v1) f502 (G.c qvd.t2)
  have f509 : G.Pos (G.R v) (G.R (G.R v)) e := G.gpq f504 (G.c bvde.v0) (G.c bvde.v1) f502 (G.c qvd.t2)
  have f511 : G.Pos (G.R d) (G.R (G.R v)) d := G.gpn (G.d f149) (G.c f504) (G.d qvd.t2) (G.d f496) f399
  have f513 : G.Pos (G.R d) (G.R v) (G.R e) := G.gpq (G.d qvd.t2) (G.d f400) (G.d qde.t2) (G.c f276) (G.d qud.t2)
  have f520 : G.Pos (G.R v) (G.R e) (G.R (G.R v)) := G.gpp (G.c f513) f509 (G.c qve.t2) f504 (G.c bvde.v1)
  have f523 : G.Pos (G.R w) (G.R (G.R v)) (G.R d) := G.rotP rfl rfl rfl bvdw.v0
  have f535 : G.Pos (G.R v) (G.R (G.R v)) (G.R a) := G.gpq f267 (G.d lve.v1) (G.c f220) f509 f274
  have f536 : G.Pos (G.R a) (G.R b) (G.R (G.R v)) := G.gpp f91 (G.c lve.v2) f60 (G.d f535) (G.c lve.v1)
  have f539 : G.Pos (G.R b) (G.R (G.R v)) (G.R e) := G.rotP rfl rfl rfl rve.v0
  have f545 : G.Pos (G.R e) (G.R (G.R v)) e := G.gpn (G.d f172) (G.c f520) (G.d qve.t2) (G.d f539) f439
  have f548 : G.Pos (G.R w) (G.R (G.R v)) (G.R e) := G.rotP rfl rfl rfl bvew.v0
  have f578 : G.Pos (G.R v) (G.R b) (G.R f) := G.rotP rfl rfl rfl rvf.u0
  have f579 : G.Pos (G.R b) (G.R (G.R v)) (G.R f) := G.rotP rfl rfl rfl rvf.v0
  have f581 : G.Pos (G.R v) (G.R b) (G.R (G.R f)) := G.rotP rfl rfl rfl rvf.u1
  have f588 : G.Pos (G.R a) (G.R e) (G.R d) := G.rotP rfl rfl rfl lde.u0
  have f589 : G.Pos (G.R e) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl lde.v0
  have f591 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R d)) := G.rotP rfl rfl rfl lde.v1
  have f592 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f595 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f600 : G.Pos (G.R b) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.u1
  have f601 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f603 : G.Pos (G.R e) (G.R d) e := G.gpn (G.d f172) (G.c qde.t2) (G.d qde.t1) (G.d f592) (G.d rde.v1)
  have f604 : G.Pos (G.R d) (G.R (G.R b)) e := G.rotP rfl rfl (G.cube e).symm rde.v2
  have f606 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f100 (G.c rde.v2) f136 f600 (G.c f149)
  have f607 : G.Pos G.O (G.R e) (G.R d) := G.rotP G.RO.symm rfl rfl qde.o1
  have f608 : G.Pos G.O (G.R d) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl qde.o2
  have f610 : G.Pos (G.R e) (G.R (G.R e)) d := G.gpq f431 (G.d qde.o2) (G.c f396) (G.c f37) (G.c f430)
  have f612 : G.Pos (G.R e) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl qde.t1
  have f613 : G.Pos e (G.R w) (G.R d) := G.gpq (G.d bdew.v0) (G.d f603) (G.d f33) qew.t2 qde.t1
  have f615 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl qde.t2
  have f616 : G.Pos (G.R d) (G.R a) (G.R b) := G.gpq (G.d f31) (G.c f592) (G.d f149) (G.d f588) (G.d qde.t2)
  have f617 : G.Pos (G.R d) (G.R (G.R a)) G.O := G.gpn (G.d f607) f382 (G.d nd) (G.d f589) (G.d qde.t2)
  have f618 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f604 (G.d qde.t2) f595 (G.c f33) (G.c f603)
  have f619 : G.Pos (G.R d) (G.R (G.R e)) d := G.gpp (G.c f608) (G.d qde.t2) (G.c f612) (G.d nd) (G.d f607)
  have f620 : G.Pos (G.R e) (G.R (G.R e)) (G.R a) := G.gpq f612 (G.d f129) (G.c f588) f610 (G.c qde.t2)
  have f621 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f589 f610 (G.c f390) f612 (G.c qde.t2)
  have f624 : G.Pos (G.R w) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdew.u0
  have f626 : G.Pos (G.R w) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdew.u1
  have f627 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdew.v1
  have f628 : G.Pos (G.R w) (G.R e) (G.R a) := G.gpq f441 (G.d f127) (G.c f373) (G.c bdew.v1) (G.c f394)
  have f630 : G.Pos (G.R d) (G.R (G.R w)) e := G.rotP rfl rfl (G.cube e).symm bdew.v2
  have f631 : G.Pos (G.R w) (G.R (G.R e)) (G.R a) := G.gpq f444 (G.d f127) (G.c f373) (G.c bdew.v2) (G.c f394)
  have f635 : G.Pos (G.R f) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.u1
  have f636 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.v1
  have f637 : G.Pos (G.R e) (G.R a) (G.R f) := G.gpm (G.d bdef.v1) (G.c f374) (G.d f129) (G.d f447) (G.c f396)
  have f639 : G.Pos (G.R d) (G.R (G.R f)) e := G.rotP rfl rfl (G.cube e).symm bdef.v2
  have f640 : G.Pos (G.R f) (G.R (G.R e)) (G.R a) := G.gpq f450 (G.d f128) (G.c f375) (G.c bdef.v2) (G.c f398)
  have f642 : G.Pos (G.R a) (G.R w) (G.R d) := G.rotP rfl rfl rfl ldw.u0
  have f643 : G.Pos (G.R w) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldw.v0
  have f644 : G.Pos (G.R a) (G.R w) (G.R (G.R d)) := G.rotP rfl rfl rfl ldw.u1
  have f646 : G.Pos (G.R a) (G.R f) (G.R d) := G.gpp (G.c f476) (G.c ldw.v1) (G.c f98) f642 (G.c f26)
  have f647 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp f94 (G.c ldw.v2) f77 f644 (G.c f26)
  have f650 : G.Pos (G.R d) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rdw.v0
  have f651 : G.Pos (G.R b) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.u1
  have f652 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.v1
  have f653 : G.Pos (G.R b) (G.R d) w := G.rotP rfl rfl (G.cube w).symm rdw.u2
  have f654 : G.Pos (G.R d) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rdw.v2
  have f656 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f100 (G.c rdw.v2) f136 f651 (G.c f149)
  have f657 : G.Pos G.O (G.R w) (G.R d) := G.rotP G.RO.symm rfl rfl qdw.o1
  have f658 : G.Pos G.O (G.R d) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl qdw.o2
  have f660 : G.Pos (G.R w) (G.R d) b := G.gpp (G.c f657) (G.d rdw.u1) (G.c qdw.t2) (G.c f134) (G.d qdw.o2)
  have f661 : G.Pos (G.R w) (G.R (G.R w)) d := G.gpq f467 (G.d qdw.o2) (G.c f394) (G.c f23) (G.c f466)
  have f663 : G.Pos (G.R w) (G.R d) w := G.gpp (G.c f657) (G.d qdw.t1) (G.c qdw.t2) (G.d nw) (G.d qdw.o2)
  have f668 : G.Pos (G.R w) (G.R f) (G.R d) := G.gpn (G.c qdw.t2) (G.d f51) (G.c f657) (G.d bdwf.v1) (G.d qdw.o2)
  have f669 : G.Pos (G.R w) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl qdw.t1
  have f672 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdw.t2
  have f674 : G.Pos (G.R w) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f643 f661 (G.c f389) f669 (G.c qdw.t2)
  have f677 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f618 (G.d f642) f650 (G.d f31) (G.d qdw.t2)
  have f678 : G.Pos (G.R d) (G.R (G.R e)) (G.R a) := G.gpp f619 (G.d f642) (G.c f626) (G.d f31) (G.d qdw.t2)
  have f679 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R b)) := G.gpn f650 f382 f618 (G.d f643) (G.d qdw.t2)
  have f681 : G.Pos (G.R d) (G.R f) (G.R (G.R a)) := G.gpm (G.d f643) (G.d qdf.t2) (G.d f668) f382 (G.d qdw.t2)
  have f682 : G.Pos (G.R d) (G.R (G.R v)) b := G.gpn (G.c f660) f511 (G.c f32) (G.d f523) (G.d qdw.t2)
  have f683 : G.Pos (G.R d) b (G.R e) := G.gpp (G.c f32) (G.c f624) (G.c f660) (G.d qde.t2) (G.d qdw.t2)
  have f684 : G.Pos (G.R d) (G.R (G.R b)) (G.R u) := G.gpp f618 (G.d f406) f650 (G.d qud.t2) (G.d qdw.t2)
  have f688 : G.Pos (G.R d) (G.R (G.R e)) (G.R u) := G.gpp f619 (G.d f406) (G.c f626) (G.d qud.t2) (G.d qdw.t2)
  have f694 : G.Pos (G.R d) (G.R (G.R w)) d := G.gpp f630 (G.d qdw.t2) (G.c f669) (G.c f33) (G.d f613)
  have f696 : G.Pos (G.R d) (G.R (G.R f)) (G.R w) := G.rotP rfl rfl rfl bdwf.v0
  have f697 : G.Pos (G.R f) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl bdwf.u1
  have f698 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R w)) := G.rotP rfl rfl rfl bdwf.v1
  have f699 : G.Pos (G.R f) (G.R d) w := G.rotP rfl rfl (G.cube w).symm bdwf.u2
  have f700 : G.Pos d (G.R e) (G.R (G.R w)) := G.gpp qde.t2 (G.c bdwf.u2) (G.c bdef.u1) (G.d f694) f34
  have f701 : G.Pos (G.R d) (G.R (G.R f)) w := G.rotP rfl rfl (G.cube w).symm bdwf.v2
  have f705 : G.Pos (G.R b) (G.R d) (G.R f) := G.rotP rfl rfl rfl rdf.u0
  have f707 : G.Pos (G.R d) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl rdf.v0
  have f708 : G.Pos (G.R b) (G.R d) f := G.gpp f653 (G.c rdf.v0) (G.c f149) (G.c f199) (G.c rdw.v0)
  have f709 : G.Pos f (G.R d) b := G.gpm (G.c cf.d2) (G.d f34) (G.d f708) (G.d rdf.u0) (G.d rdf.v0)
  have f710 : G.Pos (G.R b) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.u1
  have f712 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.v1
  have f713 : G.Pos (G.R b) (G.R f) (G.R a) := G.gpq f191 (G.c f59) (G.c f68) (G.c rdf.v1) f136
  have f714 : G.Pos (G.R d) (G.R (G.R b)) f := G.rotP rfl rfl (G.cube f).symm rdf.v2
  have f715 : G.Pos (G.R b) (G.R (G.R f)) (G.R a) := G.gpq f487 (G.c f59) (G.c f232) (G.c rdf.v2) f385
  have f716 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f100 (G.c rdf.v2) f136 f710 (G.c f149)
  have f719 : G.Pos (G.R f) (G.R (G.R a)) G.O := G.gpp f479 (G.d qdf.o2) (G.c f391) (G.c f490) (G.c f398)
  have f720 : G.Pos (G.R f) (G.R (G.R f)) d := G.gpq f491 (G.d qdf.o2) (G.c f398) (G.c f45) (G.c f490)
  have f725 : G.Pos (G.R f) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl qdf.t1
  have f726 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdf.t2
  have f727 : G.Pos (G.R d) (G.R (G.R w)) (G.R a) := G.gpp f694 (G.d f646) (G.c f697) (G.d f31) (G.d qdf.t2)
  have f730 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R w)) := G.gpn (G.c f697) f384 f694 (G.d f413) (G.d qdf.t2)
  have f733 : G.Pos (G.R d) (G.R (G.R f)) d := G.gpp f701 (G.d qdf.t2) (G.c f725) (G.c f36) (G.c f699)
  have f734 : G.Pos (G.R f) (G.R (G.R f)) (G.R a) := G.gpq f725 (G.d f128) (G.c f646) f720 (G.c qdf.t2)
  have f735 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R f)) := G.gpp (G.c f681) f720 (G.c f391) f725 (G.c qdf.t2)
  have f740 : G.Pos (G.R e) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rew.v0
  have f742 : G.Pos (G.R b) (G.R e) (G.R (G.R w)) := G.rotP rfl rfl rfl rew.u1
  have f743 : G.Pos (G.R w) (G.R (G.R f)) e := G.gpq (G.d f696) (G.d rew.u1) (G.c f613) (G.c rwf.v2) f660
  have f744 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rew.v1
  have f748 : G.Pos (G.R e) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rew.v2
  have f750 : G.Pos G.O (G.R w) (G.R e) := G.rotP G.RO.symm rfl rfl qew.o1
  have f752 : G.Pos (G.R w) (G.R e) b := G.gpp (G.c f750) (G.d rew.u1) (G.c qew.t2) (G.c f134) (G.d qew.o2)
  have f753 : G.Pos (G.R w) (G.R e) w := G.gpp (G.c f750) (G.d qew.t1) (G.c qew.t2) (G.d nw) (G.d qew.o2)
  have f757 : G.Pos e (G.R e) (G.R (G.R f)) := G.gpq qew.t2 (G.d f639) (G.d f743) (G.d f603) f613
  have f760 : G.Pos (G.R e) (G.R (G.R v)) b := G.gpn (G.c f752) f545 (G.c f41) (G.d f548) (G.d qew.t2)
  have f761 : G.Pos (G.R e) (G.R (G.R b)) e := G.gpp f748 (G.d qew.t2) f740 (G.c f44) (G.c f753)
  have f769 : G.Pos (G.R f) (G.R e) (G.R (G.R w)) := G.rotP rfl rfl rfl bewf.u1
  have f770 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R w)) := G.rotP rfl rfl rfl bewf.v1
  have f771 : G.Pos (G.R f) (G.R e) w := G.rotP rfl rfl (G.cube w).symm bewf.u2
  have f772 : G.Pos (G.R e) (G.R (G.R f)) w := G.rotP rfl rfl (G.cube w).symm bewf.v2
  have f773 : G.Pos (G.R b) (G.R e) (G.R f) := G.rotP rfl rfl rfl ref.u0
  have f774 : G.Pos (G.R e) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl ref.v0
  have f777 : G.Pos (G.R b) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl ref.u1
  have f778 : G.Pos (G.R f) (G.R e) b := G.gpp f771 (G.d ref.u1) (G.c qef.t2) (G.d rwf.u1) (G.c bewf.v0)
  have f784 : G.Pos (G.R f) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl qef.t1
  have f785 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl qef.t2
  have f786 : G.Pos (G.R e) (G.R (G.R b)) (G.R a) := G.gpp f761 f637 f774 (G.d f40) (G.d qef.t2)
  have f787 : G.Pos (G.R e) (G.R (G.R f)) (G.R a) := G.gpp (G.c f757) f637 (G.c f784) (G.d f40) (G.d qef.t2)
  have f799 : G.Pos (G.R e) (G.R (G.R f)) d := G.gpp (G.c f757) (G.d bdef.v1) (G.c f784) (G.d qde.t1) (G.d qef.t2)
  have f801 : G.Pos (G.R b) (G.R (G.R w)) (G.R f) := G.rotP rfl rfl rfl rwf.v0
  have f802 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R f)) := G.rotP rfl rfl rfl rwf.v1
  have f804 : G.Pos (G.R w) (G.R (G.R f)) (G.R a) := G.gpq (G.d f696) (G.d f106) (G.c f642) (G.c rwf.v2) f660
  have f812 : G.Pos (G.R f) (G.R (G.R w)) (G.R (G.R f)) := G.rotP rfl rfl rfl qwf.t2
  have f814 : G.Pos (G.R y) (G.R (G.R y)) (G.R a) := G.rotP rfl rfl rfl ta.t0
  have f815 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl ta.t1
  have f816 : G.Pos (G.R y) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm ta.t2
  have f817 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.rotP rfl rfl rfl tb.t0
  have f818 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl tb.t1
  have f819 : G.Pos (G.R y) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm tb.t2
  have f820 : G.Pos (G.R y) (G.R (G.R y)) (G.R u) := G.rotP rfl rfl rfl tu.t0
  have f821 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl tu.t1
  have f822 : G.Pos (G.R y) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm tu.t2
  have f824 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl tv.t1
  have f827 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl tw.t1
  have f829 : G.Pos (G.R y) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl td.t0
  have f830 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl td.t1
  have f831 : G.Pos (G.R y) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm td.t2
  have f832 : G.Pos (G.R y) (G.R (G.R y)) (G.R e) := G.rotP rfl rfl rfl te.t0
  have f833 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R e)) := G.rotP rfl rfl rfl te.t1
  have f834 : G.Pos (G.R y) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm te.t2
  have f835 : G.Pos (G.R y) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl tf.t0
  have f836 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R f)) := G.rotP rfl rfl rfl tf.t1
  have f837 : G.Pos (G.R y) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm tf.t2
  have f839 : G.Pos (G.R (G.R a)) G.O (G.R u) := G.gpp (G.d f0) (G.d f258) (G.d f57) (G.d f89) (G.d f68)
  have f841 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f78 (G.d f53) (G.c f68) (G.c f13) (G.c f57)
  have f842 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f13) (G.d hab.t2) f841 (G.d nb) (G.d f53)
  have f843 : G.Pos (G.R b) (G.R (G.R b)) (G.R u) := G.gpp (G.c f13) (G.c f81) f841 (G.c f228) (G.d f53)
  have f844 : G.Pos (G.R b) (G.R (G.R b)) (G.R v) := G.gpp (G.c f13) (G.c f91) f841 (G.c f261) (G.d f53)
  have f847 : G.Pos (G.R b) (G.R d) G.O := G.gpp f130 (G.d f53) (G.d f616) (G.c f13) f841
  have f851 : G.Pos (G.R b) (G.R f) G.O := G.gpp f196 (G.d f53) f713 (G.c f13) f841
  have f856 : G.Pos G.O (G.R b) (G.R (G.R v)) := G.gpq (G.d f261) f500 f19 (G.d f847) (G.d f305)
  have f860 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f388 (G.c f369) (G.c f366) (G.c f28) (G.c f386)
  have f863 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f367 (G.c f28) f617 f388 (G.c f386)
  have f864 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f672 (G.c f847) (G.c f651) (G.c f28) (G.c f658)
  have f865 : G.Pos (G.R d) (G.R (G.R d)) (G.R e) := G.gpp (G.c f28) (G.c f592) f864 (G.d f607) (G.c f847)
  have f867 : G.Pos (G.R d) (G.R (G.R d)) (G.R u) := G.gpq f388 (G.c f301) (G.c f298) (G.c f28) (G.c f386)
  have f869 : G.Pos (G.R d) (G.R (G.R f)) (G.R a) := G.gpp f733 f616 (G.c f710) (G.d f31) (G.d f149)
  have f876 : G.Pos (G.R f) f (G.R b) := G.gpq (G.d nf) (G.c f713) (G.c f851) (G.d f49) (G.c f371)
  have f877 : G.Pos f (G.R f) b := G.gpq (G.c f876) (G.d ruf.u0) (G.c cf.d2) f50 f197
  have f880 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f53
  have f882 : G.Pos (G.R b) (G.R (G.R v)) b := G.gpp (G.c f856) (G.d hab.t2) (G.c f536) (G.d nb) (G.d f53)
  have f884 : G.Pos (G.R b) (G.R d) b := G.gpp f847 (G.d hab.t2) (G.d f616) (G.d nb) (G.d f53)
  have f886 : G.Pos (G.R b) (G.R f) b := G.gpp f851 (G.d hab.t2) f713 (G.d nb) (G.d f53)
  have f887 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f57
  have f888 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f880) (G.d f68) (G.c f78) (G.d f0) (G.d f57)
  have f889 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R u) := G.gpp (G.c f880) (G.d f258) (G.c f78) f839 (G.d f57)
  have f892 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R f) := G.gpp (G.c f880) (G.c f191) (G.c f78) (G.c f719) (G.d f57)
  have f896 : G.Pos b (G.R b) u := G.gpq hab.t2 (G.c ruv.u2) (G.d f62) (G.d f882) f263
  have f898 : G.Pos b (G.R b) w := G.gpq hab.t2 (G.c rwf.u1) (G.d f64) (G.d f886) f111
  have f899 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f68
  have f900 : G.Pos (G.R a) (G.R u) (G.R (G.R b)) := G.gpq f81 (G.d f888) (G.d f841) f89 f68
  have f902 : G.Pos (G.R a) (G.R w) (G.R (G.R b)) := G.gpq f94 (G.d f888) (G.d f841) f97 f68
  have f903 : G.Pos (G.R a) (G.R f) (G.R (G.R b)) := G.gpq (G.d f713) (G.d f888) (G.d f841) f200 f68
  have f904 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f899 (G.d f68) (G.c f78) (G.c f151) f888
  have f905 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f151) (G.d f258) f904 (G.d f89) (G.d f68)
  have f906 : G.Pos (G.R (G.R a)) a (G.R v) := G.gpp (G.c f151) (G.d f260) f904 (G.d f92) (G.d f68)
  have f907 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f151) (G.c f137) f904 (G.d f97) (G.d f68)
  have f908 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f151) (G.c f100) f904 (G.d f150) (G.d f68)
  have f909 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f151) (G.c f155) f904 (G.d f173) (G.d f68)
  have f910 : G.Pos (G.R (G.R a)) a (G.R f) := G.gpp (G.c f151) (G.c f191) f904 (G.d f200) (G.d f68)
  have f911 : G.Pos (G.R b) (G.R (G.R a)) u := G.gpp (G.d f904) (G.c f75) (G.c f68) (G.d f69) (G.c f58)
  have f912 : G.Pos (G.R b) (G.R (G.R a)) v := G.gpp (G.d f904) (G.c f76) (G.c f68) (G.d f70) (G.c f58)
  have f913 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f100 (G.c f647) (G.c f68) (G.d f864) (G.d f616)
  have f914 : G.Pos u (G.R u) (G.R (G.R a)) := G.gpq (G.d f181) (G.d f911) (G.d f174) (G.d f227) (G.d f75)
  have f915 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f78
  have f916 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R b)) := G.gpq f656 f196 f78 f801 f191
  have f917 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f887) (G.d f78) (G.c f899) (G.d f13) (G.d f880)
  have f918 : G.Pos (G.R (G.R b)) (G.R u) (G.R f) := G.gpp (G.c f843) (G.c f892) (G.c f889) (G.d f196) (G.d f78)
  have f921 : G.Pos (G.R (G.R b)) (G.R (G.R w)) (G.R (G.R a)) := G.gpq (G.d f916) (G.d f679) (G.d f78) (G.c f652) (G.d f130)
  have f923 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl f81
  have f926 : G.Pos a (G.R w) (G.R (G.R b)) := G.gpq (G.d f82) (G.c f917) (G.c f915) (G.c f135) (G.d f14)
  have f927 : G.Pos a u (G.R (G.R b)) := G.gpq cu.c1 f926 (G.c f915) f203 (G.d f82)
  have f928 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f104) f926 (G.c f915) (G.d f336) (G.d f82)
  have f929 : G.Pos a v (G.R (G.R b)) := G.gpq cv.c1 f926 (G.c f915) f206 (G.d f82)
  have f931 : G.Pos a w (G.R (G.R b)) := G.gpq cw.c1 f926 (G.c f915) (G.d f24) (G.d f82)
  have f932 : G.Pos a d (G.R (G.R b)) := G.gpq f54 f926 (G.c f915) (G.d f152) (G.d f82)
  have f934 : G.Pos a f (G.R (G.R b)) := G.gpq (G.d f56) f926 (G.c f915) lwf.u1 (G.d f82)
  have f935 : G.Pos b (G.R w) (G.R (G.R b)) := G.gpp (G.c f99) (G.d f915) f82 (G.d f842) f14
  have f936 : G.Pos b (G.R u) (G.R (G.R b)) := G.gpp ruw.v1 (G.d f915) f104 f935 f82
  have f938 : G.Pos b d (G.R (G.R b)) := G.gpp rdw.u1 (G.d f915) (G.c f54) f935 f82
  have f939 : G.Pos b e (G.R (G.R b)) := G.gpp rew.u1 (G.d f915) (G.c f55) f935 f82
  have f942 : G.Pos (G.R w) (G.R (G.R b)) w := G.gpp (G.c f926) (G.c f95) (G.c f935) (G.c f24) (G.c f82)
  have f943 : G.Pos (G.R w) (G.R d) a := G.gpp (G.d f650) (G.c f82) f660 (G.c f926) (G.c f935)
  have f944 : G.Pos (G.R w) (G.R e) a := G.gpp (G.d f740) (G.c f82) f752 (G.c f926) (G.c f935)
  have f948 : G.Pos (G.R w) (G.R (G.R u)) a := G.gpp f407 (G.c f82) f463 f943 f660
  have f953 : G.Pos (G.R d) (G.R (G.R v)) a := G.gpn (G.c f943) f682 (G.c f86) (G.d f523) (G.c f660)
  have f954 : G.Pos (G.R d) a (G.R e) := G.gpp (G.c f86) (G.c f624) (G.c f943) f683 (G.c f660)
  have f955 : G.Pos a (G.R e) (G.R (G.R v)) := G.gpq (G.d f87) (G.d f953) (G.d f262) (G.c f954) (G.d f86)
  have f958 : G.Pos (G.R e) (G.R (G.R u)) a := G.gpp f313 (G.c f87) f427 (G.c f955) f760
  have f961 : G.Pos (G.R (G.R a)) (G.R (G.R u)) a := G.rotP rfl rfl (G.cube a).symm f89
  have f962 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R u)) := G.rotP rfl rfl rfl f90
  have f963 : G.Pos b f (G.R (G.R b)) := G.gpq ruf.v0 (G.d f842) f936 cf.d2 (G.c f90)
  have f966 : G.Pos (G.R (G.R a)) (G.R (G.R v)) a := G.rotP rfl rfl (G.cube a).symm f92
  have f967 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R a) := G.gpp f961 (G.d f92) (G.c f223) (G.c f151) f906
  have f969 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R u) := G.gpp f967 (G.c f217) (G.c f223) (G.d f89) (G.d f92)
  have f971 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R v)) := G.rotP rfl rfl rfl f93
  have f974 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp f106 cw.c3 (G.d f64) f935 f95
  have f983 : G.Pos w d (G.R (G.R b)) := G.gpq (G.d rdw.u0) (G.d f942) (G.d cw.c3) qdw.t1 (G.d f95)
  have f984 : G.Pos w b (G.R d) := G.gpp (G.d f95) (G.d f654) (G.d cw.c3) (G.d f663) (G.d f942)
  have f989 : G.Pos w (G.R w) (G.R (G.R f)) := G.gpq (G.d f95) (G.d f701) rwf.u2 (G.d f663) f984
  have f992 : G.Pos w f (G.R (G.R f)) := G.gpq rwf.u0 f989 rwf.u2 qwf.t1 (G.d f95)
  have f995 : G.Pos (G.R (G.R a)) (G.R (G.R w)) a := G.rotP rfl rfl (G.cube a).symm f97
  have f996 : G.Pos (G.R a) (G.R u) (G.R (G.R u)) := G.gpq (G.c f337) (G.d f967) f373 f89 f97
  have f998 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R a) := G.gpp f995 (G.d f97) (G.c f674) (G.c f151) f907
  have f999 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R u) := G.gpp f998 (G.d f338) (G.c f674) (G.d f89) (G.d f97)
  have f1008 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f100
  have f1009 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R b) := G.gpq f923 (G.c f100) (G.c f78) (G.c f367) (G.c f679)
  have f1011 : G.Pos (G.R b) (G.R d) a := G.gpq f100 (G.d f917) (G.d f904) f130 f78
  have f1012 : G.Pos (G.R b) (G.R d) u := G.gpq f100 (G.d f69) f911 f1011 (G.d f904)
  have f1019 : G.Pos (G.R d) a (G.R f) := G.gpn f681 (G.c f1011) (G.c f705) (G.d f908) (G.d f100)
  have f1021 : G.Pos (G.R d) (G.R (G.R u)) u := G.gpm f372 (G.d f377) f367 (G.c f1012) (G.d f100)
  have f1028 : G.Pos (G.R a) (G.R u) (G.R (G.R w)) := G.gpp f89 (G.c f107) f102 (G.d f998) f79
  have f1031 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq hab.t1 f928 (G.c f915) (G.d f175) (G.d f104)
  have f1032 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f104) (G.d f899) (G.c f915) (G.c f905) f928
  have f1033 : G.Pos a u (G.R (G.R a)) := G.gpq cu.c1 (G.c f905) f1032 f201 (G.d f104)
  have f1034 : G.Pos a v (G.R (G.R a)) := G.gpq cv.c1 (G.c f905) f1032 luv.u1 (G.d f104)
  have f1036 : G.Pos a w (G.R (G.R a)) := G.gpq cw.c1 (G.c f905) f1032 luw.u1 (G.d f104)
  have f1037 : G.Pos a (G.R u) (G.R (G.R w)) := G.gpq (G.d f104) (G.d f995) (G.d f85) (G.c f905) f1032
  have f1038 : G.Pos a d (G.R (G.R a)) := G.gpq f54 (G.c f905) f1032 lud.u1 (G.d f104)
  have f1039 : G.Pos a e (G.R (G.R a)) := G.gpq f55 (G.c f905) f1032 lue.u1 (G.d f104)
  have f1040 : G.Pos a f (G.R (G.R a)) := G.gpq (G.d f56) (G.c f905) f1032 luf.u1 (G.d f104)
  have f1042 : G.Pos a u (G.R (G.R w)) := G.gpq cu.c1 f1037 (G.d f85) f201 (G.d f104)
  have f1048 : G.Pos (G.R u) (G.R (G.R b)) u := G.gpp (G.c f928) (G.c f116) (G.c f936) (G.d f201) (G.c f104)
  have f1050 : G.Pos (G.R u) (G.R (G.R b)) d := G.gpp (G.c f928) (G.c rud.v0) (G.c f936) (G.d lud.u1) (G.c f104)
  have f1054 : G.Pos (G.R u) (G.R (G.R w)) u := G.gpp (G.c f1037) (G.c f116) (G.c ruw.v2) (G.d f201) (G.c f104)
  have f1060 : G.Pos a (G.R v) (G.R (G.R v)) := G.gpq (G.d f105) (G.d f966) (G.d f262) (G.c f906) f1032
  have f1069 : G.Pos (G.R v) (G.R (G.R u)) a := G.gpp f267 (G.c f105) f271 (G.c f1060) f506
  have f1074 : G.Pos (G.R (G.R w)) a (G.R a) := G.gpp (G.c f85) (G.d f1028) (G.d f1037) (G.d f107) (G.d ruw.v2)
  have f1077 : G.Pos (G.R (G.R w)) u (G.R a) := G.gpp (G.d ruw.u2) (G.d f1028) (G.c f1054) (G.d f107) (G.d ruw.v2)
  have f1078 : G.Pos (G.R d) (G.R (G.R b)) b := G.gpp f654 (G.d f108) f677 (G.d f984) (G.d ldw.v1)
  have f1079 : G.Pos (G.R d) (G.R (G.R f)) b := G.gpp f701 (G.d f108) f869 (G.d f984) (G.d ldw.v1)
  have f1082 : G.Pos b (G.R e) (G.R (G.R f)) := G.gpq f109 (G.d f1079) f112 (G.c f683) f108
  have f1084 : G.Pos b (G.R f) (G.R (G.R f)) := G.gpq f111 f1082 f112 (G.d f778) f109
  have f1086 : G.Pos b (G.R b) (G.R (G.R f)) := G.gpq hab.t2 f1084 f112 (G.d f886) f111
  have f1087 : G.Pos (G.R (G.R f)) w (G.R a) := G.gpp (G.d rwf.u2) (G.c f804) (G.d f989) (G.d f112) (G.d rwf.v2)
  have f1088 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f899 (G.d f114) f889 (G.d f1032) f905
  have f1089 : G.Pos (G.R (G.R a)) (G.R (G.R u)) b := G.gpp f961 (G.d f114) f969 (G.d f1032) f905
  have f1091 : G.Pos (G.R (G.R a)) (G.R (G.R w)) b := G.gpp f995 (G.d f114) f999 (G.d f1032) f905
  have f1092 : G.Pos (G.R (G.R a)) (G.R (G.R b)) d := G.gpp f1088 (G.d f120) f889 (G.d f113) (G.d f114)
  have f1094 : G.Pos (G.R (G.R a)) (G.R (G.R b)) f := G.gpp f1088 (G.d f192) f889 (G.d f133) (G.d f114)
  have f1095 : G.Pos (G.R (G.R a)) (G.R (G.R u)) d := G.gpp f1089 (G.d f120) f969 (G.d f113) (G.d f114)
  have f1104 : G.Pos b (G.R (G.R a)) u := G.gpq f114 cu.c3 f116 (G.d f1088) f936
  have f1105 : G.Pos b (G.R (G.R a)) v := G.gpq f114 cv.c3 ruv.v0 (G.d f1088) f936
  have f1106 : G.Pos b (G.R (G.R a)) w := G.gpq f114 cw.c3 ruw.v0 (G.d f1088) f936
  have f1111 : G.Pos (G.R (G.R a)) u f := G.gpp (G.c f1104) (G.d f193) (G.c f230) (G.d f133) (G.d f115)
  have f1114 : G.Pos (G.R (G.R a)) v f := G.gpp (G.c f1105) (G.d f193) (G.c f252) (G.d f133) (G.d f115)
  have f1115 : G.Pos (G.R (G.R a)) w f := G.gpp (G.c f1106) (G.d f193) (G.c f253) (G.d f133) (G.d f115)
  have f1116 : G.Pos u (G.R a) (G.R (G.R b)) := G.gpq (G.c f62) (G.d f1048) (G.d cu.c3) (G.d f181) (G.d f116)
  have f1118 : G.Pos u v (G.R (G.R a)) := G.gpq ruv.u0 f914 (G.d f1104) quv.t1 (G.d f116)
  have f1119 : G.Pos u w (G.R (G.R a)) := G.gpq ruw.u0 f914 (G.d f1104) quw.t1 (G.d f116)
  have f1121 : G.Pos u d (G.R (G.R b)) := G.gpq rud.u0 (G.d f1048) (G.d cu.c3) qud.t1 (G.d f116)
  have f1123 : G.Pos u f (G.R (G.R b)) := G.gpq ruf.u0 (G.d f1048) (G.d cu.c3) quf.t1 (G.d f116)
  have f1130 : G.Pos v w (G.R (G.R a)) := G.gpq rvw.u0 (G.d f252) (G.d f1105) qvw.t1 (G.d f118)
  have f1137 : G.Pos d (G.R (G.R b)) e := G.gpm f123 (G.d f1050) (G.d f1092) (G.d bude.v0) f120
  have f1142 : G.Pos (G.R (G.R a)) (G.R (G.R u)) w := G.gpp f961 (G.c f122) f1095 (G.d f1036) (G.d f1038)
  have f1153 : G.Pos (G.R a) (G.R (G.R b)) d := G.gpq f902 (G.d cd.d3) (G.c f127) (G.c f1031) f178
  have f1158 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f130
  have f1159 : G.Pos (G.R b) (G.R (G.R b)) u := G.gpq f130 (G.d f69) f1012 (G.d f917) f1011
  have f1162 : G.Pos (G.R b) (G.R e) a := G.gpq f592 (G.d f917) f1011 f169 f130
  have f1163 : G.Pos (G.R b) (G.R f) a := G.gpq f705 (G.d f917) f1011 f196 f130
  have f1165 : G.Pos (G.R b) (G.R e) u := G.gpq f592 f1159 f1012 f169 f130
  have f1166 : G.Pos (G.R b) (G.R f) u := G.gpq f705 f1159 f1012 f196 f130
  have f1170 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f917 (G.d f679) (G.c f899) (G.d f130) (G.d f78)
  have f1171 : G.Pos (G.R (G.R b)) u (G.R d) := G.gpq (G.d f927) (G.d f130) f1170 (G.c f1159) f917
  have f1173 : G.Pos (G.R (G.R b)) a (G.R (G.R w)) := G.gpp f917 (G.c f652) f1170 (G.d f916) (G.d f130)
  have f1174 : G.Pos (G.R (G.R b)) a (G.R e) := G.gpp f917 (G.c f595) f1170 (G.d f169) (G.d f130)
  have f1175 : G.Pos (G.R (G.R b)) a (G.R f) := G.gpp f917 (G.c f707) f1170 (G.d f196) (G.d f130)
  have f1177 : G.Pos (G.R (G.R b)) b (G.R (G.R w)) := G.gpp (G.c f842) (G.c f652) (G.c f1078) (G.d f916) (G.d f130)
  have f1181 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R w)) := G.gpp (G.c f843) (G.c f652) (G.c f684) (G.d f916) (G.d f130)
  have f1197 : G.Pos (G.R w) (G.R (G.R u)) u := G.gpq (G.d f454) (G.d f203) f456 f948 (G.d f135)
  have f1202 : G.Pos (G.R b) (G.R (G.R f)) f := G.gpq f716 (G.d cf.d2) f139 (G.c f1086) f80
  have f1203 : G.Pos f (G.R u) (G.R (G.R f)) := G.gpp (G.c f142) (G.c f992) buwf.v0 (G.d f1202) f199
  have f1204 : G.Pos f d (G.R (G.R f)) := G.gpq budf.v0 (G.d f1202) f1203 (G.d rdf.v0) (G.c f142)
  have f1207 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f150
  have f1208 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f1207 (G.d f150) (G.c f863) (G.c f151) f908
  have f1212 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpq hab.t1 (G.d f1207) (G.d f247) (G.d f151) f1032
  have f1213 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq (G.d f58) (G.d f1207) f1212 (G.c f904) (G.d f151)
  have f1214 : G.Pos a (G.R u) (G.R (G.R d)) := G.gpq (G.d f175) (G.d f1207) f1212 (G.c f905) (G.d f151)
  have f1215 : G.Pos a (G.R a) (G.R (G.R u)) := G.gpq cv.c2 (G.d f961) luv.u2 (G.d f151) f1034
  have f1216 : G.Pos a (G.R f) (G.R (G.R u)) := G.gpq (G.d f209) (G.d f961) f1215 (G.c f910) (G.d f151)
  have f1221 : G.Pos a (G.R w) (G.R (G.R d)) := G.gpq (G.d f178) (G.d f1207) f1212 (G.c f907) (G.d f151)
  have f1222 : G.Pos a (G.R d) (G.R (G.R w)) := G.gpq (G.d f179) (G.d f995) (G.c f1074) (G.c f908) (G.d f151)
  have f1223 : G.Pos a (G.R e) (G.R (G.R w)) := G.gpq (G.d f180) (G.d f995) (G.c f1074) (G.c f909) (G.d f151)
  have f1224 : G.Pos a (G.R f) (G.R (G.R w)) := G.gpq (G.d f209) (G.d f995) (G.c f1074) (G.c f910) (G.d f151)
  have f1226 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f179) (G.d f1207) f1212 (G.c f908) (G.d f151)
  have f1227 : G.Pos a (G.R e) (G.R (G.R d)) := G.gpq (G.d f180) (G.d f1207) f1212 (G.c f909) (G.d f151)
  have f1228 : G.Pos a (G.R f) (G.R (G.R d)) := G.gpq (G.d f209) (G.d f1207) f1212 (G.c f910) (G.d f151)
  have f1230 : G.Pos (G.R a) (G.R (G.R u)) u := G.gpq (G.d f967) (G.d cu.c2) f174 (G.c f1215) f151
  have f1231 : G.Pos (G.R a) (G.R (G.R d)) u := G.gpq (G.d f1208) (G.d cu.c2) f174 (G.c f1212) f151
  have f1237 : G.Pos (G.R (G.R a)) (G.R (G.R d)) b := G.gpp f1207 (G.c f79) f1208 (G.d f1032) (G.c f151)
  have f1238 : G.Pos (G.R (G.R a)) (G.R (G.R b)) u := G.gpp f899 (G.c f174) f888 (G.d f1033) (G.c f151)
  have f1240 : G.Pos (G.R (G.R a)) (G.R (G.R u)) u := G.gpp f961 (G.c f174) f967 (G.d f1033) (G.c f151)
  have f1242 : G.Pos (G.R (G.R a)) (G.R (G.R w)) u := G.gpp f995 (G.c f174) f998 (G.d f1033) (G.c f151)
  have f1243 : G.Pos (G.R (G.R a)) (G.R (G.R d)) u := G.gpp f1207 (G.c f174) f1208 (G.d f1033) (G.c f151)
  have f1252 : G.Pos (G.R (G.R a)) (G.R (G.R d)) d := G.gpp f1207 (G.c f101) f1208 (G.d f1038) (G.c f151)
  have f1253 : G.Pos (G.R (G.R a)) (G.R (G.R d)) e := G.gpp f1207 (G.c f156) f1208 (G.d f1039) (G.c f151)
  have f1254 : G.Pos (G.R (G.R a)) (G.R (G.R d)) f := G.gpp f1207 (G.c f159) f1208 (G.d f1040) (G.c f151)
  have f1256 : G.Pos a d (G.R (G.R d)) := G.gpq f54 f1221 (G.d f247) (G.d f152) (G.d f82)
  have f1257 : G.Pos a u (G.R (G.R u)) := G.gpq lud.u0 (G.d f948) lud.u2 f203 (G.d f152)
  have f1258 : G.Pos a u (G.R (G.R d)) := G.gpq lud.u0 f1221 f1256 f203 (G.d f152)
  have f1259 : G.Pos a (G.R u) (G.R (G.R u)) := G.gpq lud.u1 (G.d f948) lud.u2 (G.d f336) (G.d f152)
  have f1260 : G.Pos a v (G.R (G.R d)) := G.gpq lvd.u0 f1221 f1256 f206 (G.d f152)
  have f1261 : G.Pos (G.R w) (G.R (G.R d)) d := G.gpp (G.c f1221) (G.d f127) (G.c f644) (G.c f152) (G.c f178)
  have f1270 : G.Pos d (G.R (G.R d)) b := G.gpq (G.d f1261) (G.d f54) (G.c rdw.u1) (G.c f1256) f152
  have f1279 : G.Pos (G.R f) (G.R e) a := G.gpn (G.c f1163) (G.c bdef.v1) (G.c f153) (G.d f773) (G.d rdf.v1)
  have f1280 : G.Pos (G.R f) (G.R (G.R u)) u := G.gpp (G.c f1216) (G.d f238) (G.c f398) (G.d f365) (G.c f153)
  have f1292 : G.Pos d (G.R e) (G.R (G.R d)) := G.gpp f390 (G.c f1256) f154 (G.d f1252) (G.c f1038)
  have f1294 : G.Pos (G.R e) (G.R (G.R u)) u := G.gpp f958 (G.d f237) (G.c f396) (G.d f205) (G.c f154)
  have f1296 : G.Pos (G.R e) (G.R (G.R d)) u := G.gpp (G.c f1227) (G.d f237) (G.c f1292) (G.d f205) (G.c f154)
  have f1300 : G.Pos (G.R e) (G.R (G.R f)) a := G.gpp f770 (G.c f154) f799 (G.c f1223) (G.c f700)
  have f1303 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f155
  have f1305 : G.Pos e (G.R b) (G.R (G.R d)) := G.gpq (G.d f60) (G.d f1253) lde.v2 (G.d f138) (G.d f156)
  have f1311 : G.Pos f (G.R (G.R d)) b := G.gpm (G.c f133) ldf.v2 (G.d f1254) (G.d cf.d1) (G.d f159)
  have f1315 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f169
  have f1317 : G.Pos (G.R b) (G.R (G.R d)) u := G.gpp (G.c f1213) (G.c f170) (G.c f1305) (G.d f69) (G.d f73)
  have f1318 : G.Pos (G.R b) (G.R (G.R d)) b := G.gpp f1317 (G.d ce.d2) (G.c f1305) (G.c f896) (G.c f170)
  have f1320 : G.Pos u (G.R u) (G.R (G.R d)) := G.gpq que.t1 (G.d f1317) bude.u2 (G.d f227) (G.d f170)
  have f1327 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f173
  have f1328 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R a) := G.gpp f1327 (G.d f173) (G.c f621) (G.c f151) f909
  have f1331 : G.Pos (G.R (G.R a)) (G.R (G.R e)) u := G.gpp f1327 (G.c f174) f1328 (G.d f1033) (G.c f151)
  have f1332 : G.Pos (G.R (G.R a)) (G.R (G.R e)) b := G.gpp f1331 (G.c f79) f1328 (G.c f1104) (G.c f174)
  have f1333 : G.Pos (G.R (G.R a)) (G.R (G.R e)) v := G.gpp f1331 (G.c f176) f1328 (G.d f1118) (G.c f174)
  have f1337 : G.Pos (G.R (G.R a)) (G.R (G.R e)) f := G.gpp f1331 (G.c f159) f1328 f1111 (G.c f174)
  have f1338 : G.Pos u (G.R a) (G.R (G.R e)) := G.gpq (G.c f62) (G.d f1331) rue.u2 (G.d f174) (G.d f1104)
  have f1339 : G.Pos u (G.R b) (G.R (G.R e)) := G.gpq (G.d f75) (G.d f1331) f1338 (G.d f911) (G.d f174)
  have f1341 : G.Pos u (G.R v) (G.R (G.R u)) := G.gpq (G.d f182) (G.d f1240) (G.d f1230) (G.d f230) (G.d f174)
  have f1343 : G.Pos u (G.R w) (G.R (G.R e)) := G.gpq (G.d f183) (G.d f1331) f1338 (G.d f453) (G.d f174)
  have f1344 : G.Pos u (G.R d) (G.R (G.R w)) := G.gpq (G.d f184) (G.d f1242) (G.c f1077) (G.d f372) (G.d f174)
  have f1346 : G.Pos u (G.R d) (G.R (G.R e)) := G.gpq (G.d f184) (G.d f1331) f1338 (G.d f372) (G.d f174)
  have f1349 : G.Pos (G.R a) (G.R (G.R e)) v := G.gpq (G.d f1328) (G.c luv.v0) f176 (G.c f1338) f174
  have f1354 : G.Pos v (G.R b) (G.R (G.R e)) := G.gpq (G.d f76) (G.d f1333) (G.d f1349) (G.d f912) (G.d f176)
  have f1364 : G.Pos (G.R d) (G.R (G.R f)) a := G.gpp f698 (G.c f179) f869 (G.c f1222) f727
  have f1365 : G.Pos (G.R d) (G.R (G.R e)) a := G.gpp f615 (G.c f179) f678 (G.c f1226) f860
  have f1368 : G.Pos a (G.R a) (G.R (G.R f)) := G.gpq hab.t1 (G.d f1300) (G.d f84) (G.d f180) (G.d f87)
  have f1369 : G.Pos a (G.R b) (G.R (G.R f)) := G.gpq (G.d f58) (G.d f1300) f1368 (G.d f1162) (G.d f180)
  have f1372 : G.Pos a (G.R w) (G.R (G.R f)) := G.gpq (G.d f178) (G.d f1300) f1368 (G.d f944) (G.d f180)
  have f1373 : G.Pos a (G.R f) (G.R (G.R f)) := G.gpq (G.d f209) (G.d f1300) f1368 (G.d f1279) (G.d f180)
  have f1374 : G.Pos (G.R a) (G.R (G.R f)) u := G.gpq (G.d f787) (G.d cu.c2) f185 (G.c f1368) f180
  have f1377 : G.Pos (G.R a) (G.R (G.R f)) e := G.gpq (G.d f787) (G.d ce.d3) (G.c f40) (G.c f1368) f180
  have f1379 : G.Pos (G.R e) (G.R (G.R f)) u := G.gpp f1300 (G.c f185) f787 (G.d f205) (G.c f180)
  have f1389 : G.Pos (G.R w) (G.R (G.R e)) b := G.gpp (G.c f1343) (G.d f106) f631 (G.d ruw.u1) (G.c f183)
  have f1395 : G.Pos (G.R w) (G.R f) (G.R (G.R e)) := G.gpn f631 f461 (G.c f1343) f476 (G.c f183)
  have f1397 : G.Pos (G.R d) (G.R (G.R e)) b := G.gpp (G.c f1346) (G.d f108) f678 (G.d rud.u1) (G.c f184)
  have f1400 : G.Pos u (G.R b) (G.R (G.R f)) := G.gpq (G.d f75) (G.d f1379) (G.d f1374) (G.d f1165) (G.d f185)
  have f1409 : G.Pos a e (G.R (G.R f)) := G.gpq f55 f1372 (G.d f84) (G.d f189) (G.d f82)
  have f1410 : G.Pos a u (G.R (G.R f)) := G.gpq lue.u0 f1372 f1409 f203 (G.d f189)
  have f1411 : G.Pos a v (G.R (G.R f)) := G.gpq lve.u0 f1372 f1409 f206 (G.d f189)
  have f1417 : G.Pos (G.R (G.R b)) a (G.R (G.R f)) := G.rotP rfl (G.cube a).symm rfl f191
  have f1419 : G.Pos f (G.R (G.R e)) b := G.gpm (G.c f133) buef.v2 (G.d f1337) (G.d ruf.v0) f192
  have f1420 : G.Pos f (G.R b) (G.R (G.R e)) := G.gpq (G.c f142) (G.d f1337) buef.v2 (G.d f139) f192
  have f1423 : G.Pos (G.R (G.R b)) (G.R (G.R f)) b := G.rotP rfl rfl (G.cube b).symm f196
  have f1424 : G.Pos (G.R b) (G.R (G.R e)) b := G.gpp (G.c f1339) (G.d cf.d2) (G.c f1420) (G.c f896) (G.c f197)
  have f1426 : G.Pos (G.R b) (G.R (G.R f)) w := G.gpp (G.c f1400) (G.c f199) f1202 (G.d f326) (G.c f197)
  have f1427 : G.Pos u (G.R (G.R e)) a := G.gpm (G.c f69) buef.u2 f1339 (G.d luf.u0) (G.d f197)
  have f1428 : G.Pos u f (G.R (G.R f)) := G.gpq ruf.u0 f1400 ruf.u2 (G.d f197) (G.d f896)
  have f1436 : G.Pos f (G.R (G.R f)) a := G.gpq (G.d f1202) (G.c luf.u0) (G.c f74) (G.c f1428) f197
  have f1437 : G.Pos v (G.R (G.R e)) a := G.gpm (G.c f70) bvef.u2 f1354 (G.d lvf.u0) (G.d f198)
  have f1444 : G.Pos w (G.R (G.R f)) a := G.gpm (G.c f71) f992 (G.d f1426) (G.d lwf.u0) (G.d f199)
  have f1449 : G.Pos (G.R (G.R a)) (G.R (G.R f)) a := G.rotP rfl rfl (G.cube a).symm f200
  have f1450 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R a) := G.gpp f1449 (G.d f200) (G.c f735) (G.c f151) f910
  have f1452 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R v) := G.gpp f1450 (G.d f362) (G.c f735) (G.d f92) (G.d f200)
  have f1456 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpq cu.c2 (G.d f1365) (G.d f1427) (G.d f179) f204
  have f1457 : G.Pos a (G.R b) (G.R (G.R e)) := G.gpq f69 (G.d f1365) (G.d f1427) (G.d f1011) f204
  have f1458 : G.Pos a (G.R e) (G.R (G.R e)) := G.gpq f205 (G.d f1365) (G.d f1427) (G.c f954) f204
  have f1459 : G.Pos a (G.R f) (G.R (G.R e)) := G.gpq f365 (G.d f1365) (G.d f1427) (G.c f1019) f204
  have f1460 : G.Pos (G.R f) (G.R (G.R e)) b := G.gpp (G.c f1459) (G.d f111) f640 (G.c f83) (G.c f209)
  have f1463 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R (G.R u)) := G.rotP rfl rfl rfl f212
  have f1464 : G.Pos (G.R (G.R v)) a (G.R (G.R u)) := G.rotP rfl (G.cube a).symm rfl f217
  have f1468 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R a) := G.gpp (G.d f1464) (G.d f220) (G.c f267) (G.d f1215) (G.c f1069)
  have f1469 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R u) := G.gpp f1468 (G.d f266) (G.c f267) (G.d f996) (G.d f220)
  have f1472 : G.Pos (G.R (G.R u)) (G.R (G.R v)) b := G.gpn (G.c f1089) (G.c f267) (G.c f271) (G.d f1463) (G.d f223)
  have f1473 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R v) := G.gpn (G.d f223) (G.d f962) (G.c f246) (G.d f923) (G.c f1009)
  have f1474 : G.Pos (G.R (G.R u)) (G.R (G.R b)) u := G.gpn (G.c f1240) f1473 (G.d f1341) (G.d f923) (G.d f223)
  have f1477 : G.Pos (G.R (G.R u)) (G.R (G.R b)) w := G.gpn (G.c f1142) f1473 (G.c f272) (G.d f923) (G.d f223)
  have f1482 : G.Pos (G.R (G.R u)) (G.R (G.R v)) u := G.gpn (G.c f1240) (G.c f267) (G.d f1341) (G.d f1463) (G.d f223)
  have f1484 : G.Pos (G.R (G.R u)) (G.R (G.R v)) w := G.gpn (G.c f1142) (G.c f267) (G.c f272) (G.d f1463) (G.d f223)
  have f1490 : G.Pos (G.R (G.R a)) (G.R (G.R f)) u := G.gpp f1449 (G.c f230) f1452 (G.d f1033) f906
  have f1491 : G.Pos (G.R (G.R a)) (G.R (G.R f)) b := G.gpp f1490 (G.d f115) f1452 (G.c f1104) (G.c f230)
  have f1497 : G.Pos b (G.R (G.R u)) a := G.gpq (G.d f231) f262 (G.c hab.t1) (G.d f1472) f263
  have f1498 : G.Pos b (G.R (G.R u)) u := G.gpq (G.d f231) (G.c ruv.u2) (G.d f62) (G.d f1472) f263
  have f1504 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl f233
  have f1505 : G.Pos u w (G.R (G.R u)) := G.gpq ruw.u0 (G.d f1280) (G.d f1498) f234 ruf.u1
  have f1516 : G.Pos b (G.R (G.R w)) (G.R (G.R d)) := G.gpp (G.c f1177) f247 f85 (G.d f1158) (G.d f915)
  have f1518 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R b)) := G.gpm (G.c f1158) (G.d f1212) (G.d f248) (G.d f1008) (G.c f247)
  have f1520 : G.Pos (G.R (G.R d)) (G.R b) (G.R (G.R b)) := G.gpm (G.c f1158) (G.d f1213) (G.c f1318) (G.d f1008) (G.c f247)
  have f1521 : G.Pos (G.R (G.R d)) (G.R u) (G.R (G.R b)) := G.gpm (G.c f1158) (G.d f1214) (G.d rud.v2) (G.d f1008) (G.c f247)
  have f1524 : G.Pos (G.R (G.R d)) d (G.R (G.R b)) := G.gpm (G.c f1158) (G.d f1256) (G.c f1270) (G.d f1008) (G.c f247)
  have f1527 : G.Pos (G.R (G.R d)) f (G.R (G.R b)) := G.gpm (G.c f1158) (G.d ldf.u2) (G.c f1311) (G.d f1008) (G.c f247)
  have f1544 : G.Pos (G.R (G.R v)) (G.R (G.R b)) b := G.gpn (G.c f1472) (G.d f971) (G.c f882) (G.d f1504) (G.d f256)
  have f1554 : G.Pos b (G.R (G.R v)) (G.R (G.R e)) := G.gpp (G.d f1544) f88 f262 (G.d f1315) (G.d f915)
  have f1555 : G.Pos b (G.R (G.R v)) (G.R (G.R f)) := G.gpp (G.d f1544) f84 f262 (G.d f1423) (G.d f915)
  have f1559 : G.Pos b (G.R (G.R u)) (G.R (G.R e)) := G.gpp (G.d f1472) f88 f1497 f1554 f262
  have f1560 : G.Pos b (G.R (G.R u)) (G.R (G.R f)) := G.gpp (G.d f1472) f84 f1497 f1555 f262
  have f1598 : G.Pos (G.R (G.R u)) (G.R (G.R d)) (G.R (G.R v)) := G.rotP rfl rfl rfl f276
  have f1608 : G.Pos (G.R (G.R u)) (G.R (G.R d)) u := G.gpp f1598 (G.c f1021) (G.c f388) f1482 (G.c f289)
  have f1616 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R v)) := G.rotP rfl rfl rfl f307
  have f1621 : G.Pos (G.R (G.R u)) (G.R (G.R e)) u := G.gpp f1616 (G.c f1294) (G.c f431) f1482 (G.c f313)
  have f1629 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl f325
  have f1636 : G.Pos (G.R (G.R u)) (G.R (G.R w)) a := G.gpp f1629 (G.c f948) (G.c f467) (G.d f1464) (G.c f335)
  have f1640 : G.Pos (G.R (G.R u)) (G.R (G.R w)) u := G.gpp f1629 (G.c f1197) (G.c f467) f1482 (G.c f335)
  have f1641 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R u) := G.gpp f1629 (G.d f340) (G.c f467) f1469 (G.c f335)
  have f1657 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R v)) := G.rotP rfl rfl rfl f347
  have f1662 : G.Pos (G.R (G.R u)) (G.R (G.R f)) u := G.gpp f1657 (G.c f1280) (G.c f491) f1482 (G.c f353)
  have f1663 : G.Pos (G.R (G.R u)) (G.R (G.R f)) w := G.gpp f1657 (G.c f478) (G.c f491) f1484 (G.c f353)
  have f1673 : G.Pos (G.R (G.R b)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f377
  have f1674 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R d)) := G.gpp f916 (G.c f378) (G.c f455) (G.c f1520) f843
  have f1676 : G.Pos (G.R b) (G.R f) (G.R (G.R d)) := G.gpp f196 (G.c f378) (G.c f481) (G.c f1520) f843
  have f1677 : G.Pos (G.R u) (G.R (G.R w)) (G.R (G.R d)) := G.gpq f455 (G.c f1521) f378 (G.c f1181) (G.d f843)
  have f1687 : G.Pos (G.R (G.R e)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f401
  have f1688 : G.Pos (G.R (G.R d)) (G.R e) (G.R (G.R w)) := G.gpq (G.d f402) (G.d f672) (G.d f1677) (G.c f865) (G.c f867)
  have f1691 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R d)) := G.rotP rfl rfl rfl f406
  have f1692 : G.Pos (G.R (G.R w)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f407
  have f1696 : G.Pos (G.R (G.R f)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f413
  have f1697 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl f420
  have f1698 : G.Pos (G.R (G.R b)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f421
  have f1699 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R b)) := G.gpq (G.c f1424) (G.d f1697) (G.c f1315) (G.d f425) (G.d f1559)
  have f1701 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R e)) := G.rotP rfl rfl rfl f440
  have f1702 : G.Pos (G.R (G.R w)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f441
  have f1703 : G.Pos (G.R (G.R e)) (G.R w) (G.R (G.R b)) := G.gpq (G.c f1389) (G.d f1697) (G.c f1315) (G.d f444) (G.d f1559)
  have f1704 : G.Pos (G.R (G.R e)) (G.R f) (G.R (G.R b)) := G.gpq (G.d f1395) (G.d f1697) f1703 (G.d f450) (G.d f444)
  have f1706 : G.Pos (G.R (G.R f)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f447
  have f1707 : G.Pos (G.R (G.R e)) (G.R u) (G.R (G.R b)) := G.gpq (G.d rue.v2) f1704 (G.c f1315) (G.d f448) (G.c f1460)
  have f1709 : G.Pos (G.R f) (G.R (G.R e)) (G.R b) := G.gpq (G.c f1704) (G.d f481) (G.c f196) (G.c f448) (G.d f918)
  have f1712 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R e)) := G.gpp f916 (G.c f422) (G.c f455) (G.c f1699) f843
  have f1719 : G.Pos (G.R (G.R w)) (G.R (G.R u)) (G.R (G.R f)) := G.gpm (G.d f698) (G.d f462) (G.d f730) (G.c f802) (G.d f651)
  have f1720 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R (G.R d)) := G.gpn (G.c f1691) (G.c f802) (G.c f1674) f1719 (G.d f462)
  have f1722 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R (G.R e)) := G.gpn (G.c f1701) (G.c f802) (G.c f1712) f1719 (G.d f462)
  have f1730 : G.Pos (G.R (G.R w)) (G.R (G.R f)) a := G.gpn (G.c f1636) (G.c f812) (G.d f1224) f1719 (G.d f474)
  have f1734 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl f481
  have f1735 : G.Pos (G.R (G.R b)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f482
  have f1736 : G.Pos (G.R (G.R f)) (G.R b) (G.R (G.R b)) := G.gpq (G.d f1086) (G.d f1734) (G.c f1423) (G.d f487) (G.d f1560)
  have f1740 : G.Pos (G.R (G.R b)) v (G.R (G.R d)) := G.rotP rfl (G.cube v).symm rfl f496
  have f1750 : G.Pos (G.R (G.R b)) v (G.R (G.R e)) := G.rotP rfl (G.cube v).symm rfl f539
  have f1755 : G.Pos (G.R b) (G.R f) (G.R (G.R f)) := G.gpp f196 (G.c f581) (G.c f578) (G.c f1736) f844
  have f1756 : G.Pos (G.R (G.R b)) v (G.R (G.R f)) := G.rotP rfl (G.cube v).symm rfl f579
  have f1760 : G.Pos (G.R (G.R e)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f589
  have f1761 : G.Pos (G.R (G.R d)) (G.R (G.R a)) (G.R (G.R w)) := G.gpm f1688 (G.c f1243) (G.d f591) (G.d f1692) (G.c f1296)
  have f1763 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f592
  have f1764 : G.Pos (G.R (G.R d)) b (G.R (G.R e)) := G.rotP rfl (G.cube b).symm rfl f595
  have f1765 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R b) := G.gpp (G.d f1764) (G.d f600) (G.c f615) (G.c f1424) (G.c f1397)
  have f1769 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R a) := G.gpp f1315 (G.c f677) (G.c f601) (G.d f974) (G.c f1078)
  have f1770 : G.Pos (G.R (G.R b)) (G.R (G.R e)) d := G.gpp f1315 (G.c f618) (G.c f601) (G.d f938) (G.c f1078)
  have f1772 : G.Pos (G.R (G.R b)) (G.R (G.R e)) f := G.gpp f1315 (G.c f714) (G.c f601) (G.d f963) (G.c f1078)
  have f1776 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R a) := G.gpn (G.c f1769) (G.c f615) (G.c f678) (G.d f1763) (G.d f601)
  have f1778 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R u) := G.gpn f1707 (G.c f615) (G.c f688) (G.d f1763) (G.d f601)
  have f1789 : G.Pos (G.R (G.R b)) (G.R (G.R f)) e := G.gpp f1423 (G.c f604) (G.c f712) (G.d f939) (G.c f1078)
  have f1791 : G.Pos (G.R (G.R b)) (G.R (G.R f)) d := G.gpp f1789 (G.c f618) (G.c f712) (G.c f1137) (G.c f604)
  have f1792 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R w)) := G.gpm (G.d f1712) (G.c f1331) (G.d f606) (G.d f1702) (G.d f1339)
  have f1798 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R a) := G.gpp f1791 (G.c f677) (G.c f712) (G.c f1153) (G.c f618)
  have f1800 : G.Pos (G.R (G.R w)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f624
  have f1802 : G.Pos (G.R (G.R w)) a (G.R (G.R e)) := G.gpp (G.d f1042) (G.c f627) (G.d f1222) f1702 (G.d f1344)
  have f1803 : G.Pos (G.R (G.R e)) (G.R (G.R f)) a := G.gpm (G.d f1802) (G.d f636) (G.d f1722) (G.c f1365) (G.d f627)
  have f1804 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R d)) := G.gpm (G.d f1800) (G.d f636) (G.d f1722) (G.c f615) (G.d f627)
  have f1805 : G.Pos (G.R (G.R f)) (G.R (G.R d)) e := G.rotP rfl rfl (G.cube e).symm f635
  have f1806 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R a) := G.gpp f1805 (G.c f869) (G.c f726) (G.c f1377) (G.c f639)
  have f1807 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R b) := G.gpp f1805 (G.d f710) (G.c f726) (G.d ref.v2) (G.c f639)
  have f1813 : G.Pos (G.R (G.R w)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f643
  have f1814 : G.Pos (G.R (G.R b)) (G.R (G.R d)) w := G.rotP rfl rfl (G.cube w).symm f651
  have f1815 : G.Pos (G.R (G.R d)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f652
  have f1821 : G.Pos (G.R (G.R d)) (G.R (G.R f)) a := G.gpm (G.d f1813) (G.d f726) (G.d f1720) (G.d f1226) (G.d f672)
  have f1823 : G.Pos (G.R (G.R f)) (G.R (G.R d)) w := G.rotP rfl rfl (G.cube w).symm f697
  have f1826 : G.Pos (G.R (G.R f)) (G.R (G.R d)) b := G.gpp f1823 (G.c f1079) (G.c f726) (G.d rwf.u2) (G.c f701)
  have f1829 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f705
  have f1830 : G.Pos (G.R (G.R b)) (G.R (G.R f)) f := G.gpp f1423 (G.c f714) (G.c f712) (G.d f963) (G.c f1078)
  have f1834 : G.Pos (G.R (G.R b)) (G.R (G.R e)) w := G.rotP rfl rfl (G.cube w).symm f742
  have f1835 : G.Pos (G.R (G.R e)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f744
  have f1837 : G.Pos (G.R (G.R f)) (G.R (G.R e)) w := G.rotP rfl rfl (G.cube w).symm f769
  have f1840 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R a) := G.gpp f1837 (G.c f787) (G.c f785) f1087 (G.c f772)
  have f1841 : G.Pos (G.R (G.R f)) (G.R (G.R e)) b := G.gpp f1837 (G.d f1082) (G.c f785) (G.d rwf.u2) (G.c f772)
  have f1842 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R b) := G.gpp f1837 (G.d f777) (G.c f785) (G.c f1426) (G.c f772)
  have f1850 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f773
  have f1851 : G.Pos (G.R (G.R b)) w (G.R (G.R f)) := G.rotP rfl (G.cube w).symm rfl f801
  have f1852 : G.Pos (G.R (G.R y)) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl f814
  have f1853 : G.Pos (G.R (G.R y)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f815
  have f1854 : G.Pos (G.R (G.R y)) y (G.R a) := G.rotP rfl (G.cube y).symm rfl f816
  have f1855 : G.Pos (G.R (G.R y)) y (G.R (G.R b)) := G.rotP rfl (G.cube y).symm rfl f817
  have f1856 : G.Pos (G.R (G.R y)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f818
  have f1857 : G.Pos (G.R (G.R y)) y (G.R b) := G.rotP rfl (G.cube y).symm rfl f819
  have f1858 : G.Pos (G.R (G.R y)) y (G.R (G.R u)) := G.rotP rfl (G.cube y).symm rfl f820
  have f1859 : G.Pos (G.R (G.R y)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f821
  have f1860 : G.Pos (G.R (G.R y)) y (G.R u) := G.rotP rfl (G.cube y).symm rfl f822
  have f1862 : G.Pos (G.R (G.R y)) y v := G.rotP rfl (G.cube y).symm (G.cube v).symm f824
  have f1865 : G.Pos (G.R (G.R y)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f827
  have f1867 : G.Pos (G.R (G.R y)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f829
  have f1868 : G.Pos (G.R (G.R y)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f830
  have f1869 : G.Pos (G.R (G.R y)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f831
  have f1870 : G.Pos (G.R (G.R y)) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl f832
  have f1871 : G.Pos (G.R (G.R y)) y e := G.rotP rfl (G.cube y).symm (G.cube e).symm f833
  have f1873 : G.Pos (G.R (G.R y)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f835
  have f1874 : G.Pos (G.R (G.R y)) y f := G.rotP rfl (G.cube y).symm (G.cube f).symm f836
  have f1875 : G.Pos (G.R (G.R y)) y (G.R f) := G.rotP rfl (G.cube y).symm rfl f837
  rcases G.gp ma (G.memR ma) my (rne01 na) (Dis.n00 disay) (Dis.n10 disay) with h | h
  · have h1876 := h
    have f1877 : G.Pos (G.R a) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl h1876
    have f1878 : G.Pos (G.R (G.R a)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f1877
    have g1879 : G.Pos a u y := by
      rcases G.gp ma mu my (Dis.n00 disau) (Dis.n00 disay) (Dis.n00 disuy) with h | h
      · exact h
      · exfalso
        have f10817 : G.Pos (G.R a) (G.R y) (G.R u) := G.rotP rfl rfl rfl h
        have f10818 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1033 (G.d f151) h cu.c2
        have f10819 : G.Pos a y b := G.gpn hab.t1 h cu.c1 h1876 cu.c2
        have f10822 : G.Pos a (G.R u) y := G.gpm h1876 f201 (G.d f175) h cu.c2
        have f10824 : G.Pos a y v := G.gpn cv.c2 h luv.u0 h1876 cu.c2
        have f10827 : G.Pos a y w := G.gpn cw.c2 h luw.u0 h1876 cu.c2
        have f10836 : G.Pos a y f := G.gpn cf.d3 h luf.u0 h1876 cu.c2
        have f10859 : G.Pos (G.R a) a (G.R y) := G.gpm f1877 f175 f151 f10817 f89
        have f10873 : G.Pos (G.R a) (G.R u) y := G.gpn (G.d ta.t1) f175 (G.c h1876) f10817 f10859
        have f10913 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f10818) ta.t2 (G.c f10819) ta.t0
        have f10920 : G.Pos b u y := G.gpq f1104 (G.d f10819) (G.c f10913) (G.c cu.c1) (G.c f1032)
        have f10922 : G.Pos b v y := G.gpq f1105 (G.d f10819) (G.c f10913) (G.c cv.c1) (G.c f1032)
        have f10924 : G.Pos b w y := G.gpq f1106 (G.d f10819) (G.c f10913) (G.c cw.c1) (G.c f1032)
        have f10971 : G.Pos (G.R u) y v := G.gpp (G.c f10822) (G.d luv.v1) (G.c f10873) (G.d luv.u1) (G.c f175)
        have f10973 : G.Pos (G.R u) y w := G.gpp (G.c f10822) (G.d luw.v1) (G.c f10873) (G.d luw.u1) (G.c f175)
        have f10979 : G.Pos (G.R u) y f := G.gpp (G.c f10822) (G.d luf.v1) (G.c f10873) (G.d luf.u1) (G.c f175)
        have f10982 : G.Pos y v (G.R a) := G.gpp (G.c f10824) (G.d f10873) (G.c f10971) (G.d h1876) (G.d f10822)
        have f10984 : G.Pos y w (G.R a) := G.gpp (G.c f10827) (G.d f10873) (G.c f10973) (G.d h1876) (G.d f10822)
        have f10990 : G.Pos y f (G.R a) := G.gpp (G.c f10836) (G.d f10873) (G.c f10979) (G.d h1876) (G.d f10822)
        have f10999 : G.Pos v u y := G.gpq luv.v0 (G.d f10824) (G.c f10982) (G.c luv.u0) (G.c cv.c2)
        have f11001 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.c f10982) (G.d f10824) (G.d lvw.v0) (G.c cv.c2)
        have f11007 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.c f10982) (G.d f10824) (G.d lvf.v0) (G.c cv.c2)
        have f11010 : G.Pos y w u := G.gpp (G.c f11001) (G.c h) (G.c f10827) (G.d f10999) (G.c f10824)
        have f11013 : G.Pos y f u := G.gpp (G.c f11007) (G.c h) (G.c f10836) (G.d f10999) (G.c f10824)
        have f11036 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.c f10984) (G.d f10827) (G.d lwf.v0) (G.c cw.c2)
        have f11105 : G.Pos f y b := G.gpm (G.c f56) (G.c f10990) (G.d f10836) (G.d cf.d1) (G.c cf.d3)
        exact G.no7 ma my mb mf mw mv mu
          ⟨f10819, f10836, f10827, f10824, h, (G.d f56), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.c f11105), (G.d f10924), (G.d f10922), (G.d f10920), (G.c f11036), (G.c f11007), f11013, (G.c f11001), f11010, (G.d f10999), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f1880 : G.Pos (G.R a) (G.R u) (G.R y) := G.rotP rfl rfl rfl g1879
    have f1881 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1880
    have g1882 : G.Pos a v y := by
      rcases G.gp ma mv my (Dis.n00 disav) (Dis.n00 disay) (Dis.n00 disvy) with h | h
      · exact h
      · exfalso
        have f10249 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1034 (G.d f151) h cv.c2
        have f10250 : G.Pos a y b := G.gpn hab.t1 h cv.c1 h1876 cv.c2
        have f10252 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f929 f1031 h cv.c2
        have f10262 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f1260 f1212 h cv.c2
        have f10265 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 (G.d f1437) f1456 h cv.c2
        have f10268 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 f1411 f1368 h cv.c2
        have f10346 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f10249) ta.t2 (G.c f10250) ta.t0
        have f10351 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1088) (G.d f10250) (G.c f10346) (G.d f915) (G.c f1032)
        have f10358 : G.Pos b (G.R (G.R d)) y := G.gpq (G.d f1237) (G.d f10250) (G.c f10346) f247 (G.c f1032)
        have f10359 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1332) (G.d f10250) (G.c f10346) f88 (G.c f1032)
        have f10383 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f10252) (G.c cu.c3) (G.c f10351) (G.d f927) f915
        have f10384 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f10252) f1158 (G.c f10351) f1008 f915
        have f10385 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f10252) f1315 (G.c f10351) f1303 f915
        have f10386 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f10252) f1423 (G.c f10351) f1417 f915
        have f10508 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f10262) (G.d rud.u2) (G.c f10358) (G.d f1258) (G.c f247)
        have f10509 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f10358) (G.d f1760) (G.c f10262) f1764 (G.c f247)
        have f10510 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f10358) f1821 (G.c f10262) (G.c f1826) (G.c f247)
        have f10520 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f10509) (G.d f10265) (G.c f10508) (G.d f10262)
        have f10521 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f10510) (G.d f10268) (G.c f10508) (G.d f10262)
        have f10525 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f10359) f1803 (G.c f10265) (G.c f1841) (G.c f88)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1258, (G.d f1427), f1410, f927, g1879, (G.c f1760), (G.d f1821), (G.c f1008), f10262, (G.d f1803), (G.c f1303), f10265, (G.c f1417), f10268, f10252, (G.c f1687), (G.c f1696), (G.c f1673), (G.d f10508), (G.c f1706), (G.c f1698), (G.c f10520), (G.c f1735), (G.c f10521), (G.d f10383), (G.d f1804), (G.c f1763), f10509, (G.c f1829), f10510, (G.d f10384), (G.c f1850), f10525, (G.d f10385), (G.d f10386)⟩
    have g1885 : G.Pos a w y := by
      rcases G.gp ma mw my (Dis.n00 disaw) (Dis.n00 disay) (Dis.n00 diswy) with h | h
      · exact h
      · exfalso
        have f9791 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1036 (G.d f151) h cw.c2
        have f9792 : G.Pos a y b := G.gpn hab.t1 h cw.c1 h1876 cw.c2
        have f9794 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f931 f1031 h cw.c2
        have f9802 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 ldw.u2 f1212 h cw.c2
        have f9804 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 lew.u2 f1456 h cw.c2
        have f9807 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1444) f1368 h cw.c2
        have f9884 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f9791) ta.t2 (G.c f9792) ta.t0
        have f9886 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1088) (G.d f9792) (G.c f9884) (G.d f915) (G.c f1032)
        have f9893 : G.Pos b (G.R (G.R d)) y := G.gpq (G.d f1237) (G.d f9792) (G.c f9884) f247 (G.c f1032)
        have f9894 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1332) (G.d f9792) (G.c f9884) f88 (G.c f1032)
        have f9908 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f9794) (G.c cu.c3) (G.c f9886) (G.d f927) f915
        have f9910 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f9794) f1158 (G.c f9886) f1008 f915
        have f9911 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f9794) f1315 (G.c f9886) f1303 f915
        have f9912 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f9794) f1423 (G.c f9886) f1417 f915
        have f9983 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f9802) (G.d rud.u2) (G.c f9893) (G.d f1258) (G.c f247)
        have f9985 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f9893) (G.d f1760) (G.c f9802) f1764 (G.c f247)
        have f9986 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f9893) f1821 (G.c f9802) (G.c f1826) (G.c f247)
        have f9995 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f9985) (G.d f9804) (G.c f9983) (G.d f9802)
        have f9996 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f9986) (G.d f9807) (G.c f9983) (G.d f9802)
        have f10002 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f9894) f1803 (G.c f9804) (G.c f1841) (G.c f88)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1258, (G.d f1427), f1410, f927, g1879, (G.c f1760), (G.d f1821), (G.c f1008), f9802, (G.d f1803), (G.c f1303), f9804, (G.c f1417), f9807, f9794, (G.c f1687), (G.c f1696), (G.c f1673), (G.d f9983), (G.c f1706), (G.c f1698), (G.c f9995), (G.c f1735), (G.c f9996), (G.d f9908), (G.d f1804), (G.c f1763), f9985, (G.c f1829), f9986, (G.d f9910), (G.c f1850), f10002, (G.d f9911), (G.d f9912)⟩
    have f1886 : G.Pos (G.R a) (G.R w) (G.R y) := G.rotP rfl rfl rfl g1885
    have f1887 : G.Pos a d y := G.gpq ldw.u0 h1876 g1885 cd.d3 cw.c2
    have f1889 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1886
    have f1890 : G.Pos (G.R a) (G.R d) (G.R y) := G.gpq f642 f1877 f1886 f150 f97
    have f1891 : G.Pos (G.R a) (G.R e) (G.R y) := G.gpq (G.d f628) f1877 f1886 f173 f97
    have f1892 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1761) f1878 f1889 f1207 f995
    have f1893 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.c f1792) f1878 f1889 f1327 f995
    have g1894 : G.Pos a (G.R (G.R y)) (G.R d) := by
      rcases G.gp ma (G.memR md) (G.memR (G.memR my)) (Dis.n01 disad) (Dis.n02 disay) (Dis.n12 disdy) with h | h
      · exfalso
        have f9230 : G.Pos (G.R a) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm h
        have f9231 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f179) (G.c f1878) (G.d f151) h (G.c f908)
        have f9238 : G.Pos a (G.R d) y := G.gpq (G.d f179) (G.d f1853) h1876 h f9231
        have f9240 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f899) (G.c f1170) (G.c f1878) (G.c f908)
        have f9246 : G.Pos a (G.R (G.R y)) (G.R (G.R w)) := G.gpq h (G.d f995) f1222 (G.c f1878) (G.c f908)
        have f9248 : G.Pos a (G.R (G.R y)) (G.R (G.R d)) := G.gpq h (G.d f1207) f1226 (G.c f1878) (G.c f908)
        have f9250 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := G.gpq h (G.d f1327) (G.d f1365) (G.c f1878) (G.c f908)
        have f9252 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1449) (G.d f1364) (G.c f1878) (G.c f908)
        have f9253 : G.Pos a (G.R y) (G.R d) := G.gpn f9238 (G.d f816) h (G.d ta.t0) (G.d f1853)
        have f9254 : G.Pos (G.R d) (G.R a) (G.R (G.R y)) := G.gpm (G.d f829) (G.c f179) (G.c f1890) (G.c h) (G.d f9253)
        have f9264 : G.Pos (G.R a) (G.R (G.R a)) y := G.gpp (G.d f1208) (G.c h1876) f151 f9230 (G.c f1212)
        have f9267 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.c f1518) (G.c h1876) (G.c f1031) f9230 (G.c f1212)
        have f9268 : G.Pos (G.R a) y u := G.gpq f9230 (G.d cu.c2) f1231 (G.c h1876) (G.c f1212)
        have f9278 : G.Pos (G.R a) (G.R d) y := G.gpp (G.d f860) (G.c h1876) f179 f9230 (G.c f1212)
        have f9281 : G.Pos (G.R a) (G.R (G.R e)) y := G.gpp (G.d f1776) (G.c h1876) (G.c f1456) f9230 (G.c f1212)
        have f9284 : G.Pos (G.R a) (G.R (G.R f)) y := G.gpp (G.d f1806) (G.c h1876) (G.c f1368) f9230 (G.c f1212)
        have f9286 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f9254) f9230 (G.d f1854) (G.d f860) f9278
        have f9287 : G.Pos (G.R (G.R d)) y a := G.gpn (G.d f9248) (G.c f9230) (G.d f1212) (G.d f1867) (G.d f9286)
        have f9289 : G.Pos y u (G.R (G.R d)) := G.gpq (G.d g1879) (G.d f9230) (G.c f9287) (G.c f9268) (G.d h1876)
        have f9307 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f9254) (G.c f1031) (G.c f9231) (G.d f677) f179
        have f9377 : G.Pos a (G.R (G.R a)) y := G.gpq (G.c f908) (G.d f9287) f9238 (G.d f1207) f1226
        have f9411 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f9240) (G.c f9267) (G.d f1031) (G.d f1855) (G.d f9307)
        have f9470 : G.Pos a (G.R (G.R w)) y := G.gpq f9246 (G.d f9411) (G.d f1853) (G.c f1173) f9240
        have f9471 : G.Pos a (G.R (G.R e)) y := G.gpq f9250 f9470 (G.d f1853) (G.c f1802) f9246
        have f9483 : G.Pos (G.R (G.R e)) (G.R (G.R a)) y := G.gpm (G.d f1870) (G.c f1327) (G.c f1893) (G.c f9471) (G.d f9250)
        have f9486 : G.Pos a (G.R (G.R f)) y := G.gpq f9252 (G.d f9411) (G.d f1853) (G.c f1417) f9240
        have f9550 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f9377) (G.c f174) (G.c f9264) (G.d f1033) (G.c f151)
        have f9563 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c f9268) (G.d f9483) (G.c f9550) (G.d f9281) (G.d f9264)
        have f9641 : G.Pos (G.R (G.R b)) y u := G.gpp f9411 (G.d f1116) (G.c f9267) (G.d f927) (G.d f1031)
        have f9643 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f9411 (G.d f1518) (G.c f9267) f1008 (G.d f1031)
        have f9644 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f9411 f1769 (G.c f9267) f1303 (G.d f1031)
        have f9645 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f9411 f1798 (G.c f9267) f1417 (G.d f1031)
        have f9646 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c f9268) (G.c f9645) (G.c f9641) (G.d f9284) (G.d f9267)
        have f9677 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.c f9471) f1776 (G.c f9281) f1760 (G.d f1456)
        have f9678 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f9281) f1803 (G.c f9471) (G.c f1840) (G.d f1456)
        have f9679 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f9230) (G.d f9678) (G.d f9284) (G.c f9677) (G.d f9281)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1258, (G.d f1427), f1410, f927, g1879, (G.c f1760), (G.d f1821), (G.c f1008), (G.d f9287), (G.d f1803), (G.c f1303), f9471, (G.c f1417), f9486, (G.d f9411), (G.c f1687), (G.c f1696), (G.c f1673), (G.c f9289), (G.c f1706), (G.c f1698), (G.c f9563), (G.c f1735), (G.c f9646), (G.d f9641), (G.d f1804), (G.c f1763), (G.d f9677), (G.c f1829), (G.c f9679), (G.d f9643), (G.c f1850), f9678, (G.d f9644), (G.d f9645)⟩
      · exact h
    have f1895 : G.Pos (G.R a) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl g1894
    have f1896 : G.Pos (G.R (G.R a)) (G.R y) d := G.rotP rfl rfl (G.cube d).symm f1895
    have g1897 : G.Pos a (G.R (G.R y)) (G.R e) := by
      rcases G.gp ma (G.memR me) (G.memR (G.memR my)) (Dis.n01 disae) (Dis.n02 disay) (Dis.n12 disey) with h | h
      · exfalso
        have f8658 : G.Pos (G.R a) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm h
        have f8659 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f180) (G.c f1878) (G.d f151) h (G.c f909)
        have f8665 : G.Pos a (G.R e) y := G.gpq (G.d f180) (G.d f1853) h1876 h f8659
        have f8667 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f899) (G.c f1174) (G.c f1878) (G.c f909)
        have f8677 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := G.gpq h (G.d f1327) f1458 (G.c f1878) (G.c f909)
        have f8679 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1449) (G.d f1300) (G.c f1878) (G.c f909)
        have f8680 : G.Pos a (G.R y) (G.R e) := G.gpn f8665 (G.d f816) h (G.d ta.t0) (G.d f1853)
        have f8681 : G.Pos (G.R e) (G.R a) (G.R (G.R y)) := G.gpm (G.d f832) (G.c f180) (G.c f1891) (G.c h) (G.d f8680)
        have f8695 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.d f1769) (G.c h1876) (G.c f1031) f8658 (G.c f1456)
        have f8696 : G.Pos (G.R a) y u := G.gpq f8658 (G.d cu.c2) (G.c f1338) (G.c h1876) (G.c f1456)
        have f8708 : G.Pos (G.R a) (G.R e) y := G.gpp (G.d f620) (G.c h1876) f180 f8658 (G.c f1456)
        have f8711 : G.Pos (G.R a) (G.R (G.R f)) y := G.gpp (G.d f1840) (G.c h1876) (G.c f1368) f8658 (G.c f1456)
        have f8713 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f8681) f8658 (G.d f1854) (G.d f620) f8708
        have f8714 : G.Pos (G.R (G.R e)) y a := G.gpn (G.d f8677) (G.c f8658) (G.d f1456) (G.d f1870) (G.d f8713)
        have f8716 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f8658) (G.c f8714) (G.c f8696) (G.d h1876)
        have f8722 : G.Pos y (G.R (G.R d)) (G.R (G.R e)) := G.gpq td.t2 (G.d f8658) te.t2 (G.c f1895) ta.t1
        have f8733 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f8681) (G.c f1031) (G.c f8659) (G.d f786) f180
        have f8802 : G.Pos a (G.R (G.R d)) y := G.gpq f1227 (G.d f8714) f8665 (G.c f1760) f1458
        have f8832 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f8667) (G.c f8695) (G.d f1031) (G.d f1855) (G.d f8733)
        have f8915 : G.Pos a (G.R (G.R f)) y := G.gpq f8679 (G.d f8832) (G.d f1853) (G.c f1417) f8667
        have f9072 : G.Pos (G.R (G.R b)) y u := G.gpp f8832 (G.d f1116) (G.c f8695) (G.d f927) (G.d f1031)
        have f9074 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f8832 (G.d f1518) (G.c f8695) f1008 (G.d f1031)
        have f9075 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f8832 f1769 (G.c f8695) f1303 (G.d f1031)
        have f9076 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f8832 f1798 (G.c f8695) f1417 (G.d f1031)
        have f9077 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c f8696) (G.c f9076) (G.c f9072) (G.d f8711) (G.d f8695)
        have f9079 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpp (G.c f1895) (G.c f9076) (G.c f9074) (G.d f8711) (G.d f8695)
        have f9083 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1231) (G.d f9072) (G.d f8696) (G.c f1673) f1116
        have f9115 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpp (G.c f8915) f1840 (G.c f8711) (G.c f1803) (G.d f1368)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1258, (G.d f1427), f1410, f927, g1879, (G.c f1760), (G.d f1821), (G.c f1008), f8802, (G.d f1803), (G.c f1303), (G.d f8714), (G.c f1417), f8915, (G.d f8832), (G.c f1687), (G.c f1696), (G.c f1673), f9083, (G.c f1706), (G.c f1698), (G.c f8716), (G.c f1735), (G.c f9077), (G.d f9072), (G.d f1804), (G.c f1763), (G.c f8722), (G.c f1829), (G.c f9079), (G.d f9074), (G.c f1850), (G.d f9115), (G.d f9075), (G.d f9076)⟩
      · exact h
    have f1898 : G.Pos (G.R a) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl g1897
    have f1899 : G.Pos (G.R (G.R a)) (G.R y) e := G.rotP rfl rfl (G.cube e).symm f1898
    have g1900 : G.Pos a f y := by
      rcases G.gp ma mf my (Dis.n00 disaf) (Dis.n00 disay) (Dis.n00 disfy) with h | h
      · exact h
      · exfalso
        have f8165 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1040 (G.d f151) h cf.d3
        have f8166 : G.Pos a y b := G.gpn hab.t1 h (G.d f56) h1876 cf.d3
        have f8168 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f934 f1031 h cf.d3
        have f8176 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 ldf.u2 f1212 h cf.d3
        have f8178 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 lef.u2 f1456 h cf.d3
        have f8180 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1436) f1368 h cf.d3
        have f8184 : G.Pos y f (G.R (G.R a)) := G.gpq tf.t0 (G.d f8165) ta.t2 (G.c h) ta.t0
        have f8254 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f8165) (G.d f133) (G.d f8184) (G.d f1032) (G.d f1040)
        have f8265 : G.Pos (G.R (G.R a)) y (G.R (G.R d)) := G.gpn f1892 (G.c f8165) f1207 (G.d f1852) f1878
        have f8266 : G.Pos (G.R (G.R a)) y (G.R (G.R e)) := G.gpn f1893 (G.c f8165) f1327 (G.d f1852) f1878
        have f8274 : G.Pos y b (G.R (G.R d)) := G.gpp (G.c f8166) (G.c f8265) (G.c f8254) (G.d f8176) (G.d f8165)
        have f8275 : G.Pos y b (G.R (G.R e)) := G.gpp (G.c f8166) (G.c f8266) (G.c f8254) (G.d f8178) (G.d f8165)
        have f8276 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1088) (G.d f8166) (G.d f8254) (G.d f915) (G.c f1032)
        have f8296 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f8168) (G.c cu.c3) (G.c f8276) (G.d f927) f915
        have f8299 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f8168) f1158 (G.c f8276) f1008 f915
        have f8300 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f8168) f1315 (G.c f8276) f1303 f915
        have f8301 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f8168) f1423 (G.c f8276) f1417 f915
        have f8383 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f8176) (G.d rud.u2) (G.d f8274) (G.d f1258) (G.c f247)
        have f8385 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f8274) (G.d f1760) (G.c f8176) f1764 (G.c f247)
        have f8386 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f8274) f1821 (G.c f8176) (G.c f1826) (G.c f247)
        have f8396 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f8385) (G.d f8178) (G.c f8383) (G.d f8176)
        have f8397 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f8386) (G.d f8180) (G.c f8383) (G.d f8176)
        have f8415 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d f8275) f1803 (G.c f8178) (G.c f1841) (G.c f88)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1258, (G.d f1427), f1410, f927, g1879, (G.c f1760), (G.d f1821), (G.c f1008), f8176, (G.d f1803), (G.c f1303), f8178, (G.c f1417), f8180, f8168, (G.c f1687), (G.c f1696), (G.c f1673), (G.d f8383), (G.c f1706), (G.c f1698), (G.c f8396), (G.c f1735), (G.c f8397), (G.d f8296), (G.d f1804), (G.c f1763), f8385, (G.c f1829), f8386, (G.d f8299), (G.c f1850), f8415, (G.d f8300), (G.d f8301)⟩
    have f1901 : G.Pos (G.R a) (G.R f) (G.R y) := G.rotP rfl rfl rfl g1900
    have f1902 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1901
    have g1903 : G.Pos a (G.R (G.R y)) (G.R f) := by
      rcases G.gp ma (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disaf) (Dis.n02 disay) (Dis.n12 disfy) with h | h
      · exfalso
        have f7586 : G.Pos (G.R a) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm h
        have f7587 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f209) (G.c f1878) (G.d f151) h (G.c f910)
        have f7592 : G.Pos a (G.R f) y := G.gpq (G.d f209) (G.d f1853) h1876 h f7587
        have f7594 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f899) (G.c f1175) (G.c f1878) (G.c f910)
        have f7606 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1449) f1373 (G.c f1878) (G.c f910)
        have f7607 : G.Pos a (G.R y) (G.R f) := G.gpn f7592 (G.d f816) h (G.d ta.t0) (G.d f1853)
        have f7608 : G.Pos (G.R f) (G.R a) (G.R (G.R y)) := G.gpm (G.d f835) (G.c f209) (G.c f1901) (G.c h) (G.d f7607)
        have f7623 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.d f1798) (G.c h1876) (G.c f1031) f7586 (G.c f1368)
        have f7624 : G.Pos (G.R a) y u := G.gpq f7586 (G.d cu.c2) f1374 (G.c h1876) (G.c f1368)
        have f7638 : G.Pos (G.R a) (G.R f) y := G.gpp (G.d f734) (G.c h1876) f209 f7586 (G.c f1368)
        have f7640 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f7608) f7586 (G.d f1854) (G.d f734) f7638
        have f7641 : G.Pos (G.R (G.R f)) y a := G.gpn (G.d f7606) (G.c f7586) (G.d f1368) (G.d f1873) (G.d f7640)
        have f7643 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f7586) (G.c f7641) (G.c f7624) (G.d h1876)
        have f7650 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpq td.t2 (G.d f7586) tf.t2 (G.c f1895) ta.t1
        have f7651 : G.Pos y (G.R (G.R e)) (G.R (G.R f)) := G.gpq te.t2 (G.d f7586) tf.t2 (G.c f1898) ta.t1
        have f7659 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f7608) (G.c f1031) (G.c f7587) f903 f209
        have f7724 : G.Pos a (G.R (G.R d)) y := G.gpq f1228 (G.d f7641) f7592 (G.d f1821) f1373
        have f7727 : G.Pos a (G.R (G.R e)) y := G.gpq f1459 (G.d f7641) f7592 (G.d f1803) f1373
        have f7760 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f7594) (G.c f7623) (G.d f1031) (G.d f1855) (G.d f7659)
        have f7997 : G.Pos (G.R (G.R b)) y u := G.gpp f7760 (G.d f1116) (G.c f7623) (G.d f927) (G.d f1031)
        have f8000 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f7760 (G.d f1518) (G.c f7623) f1008 (G.d f1031)
        have f8001 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f7760 f1769 (G.c f7623) f1303 (G.d f1031)
        have f8002 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f7760 f1798 (G.c f7623) f1417 (G.d f1031)
        have f8006 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1231) (G.d f7997) (G.d f7624) (G.c f1673) f1116
        have f8007 : G.Pos u (G.R (G.R e)) y := G.gpq f1338 (G.d f7997) (G.d f7624) (G.c f1698) f1116
        have f8053 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.d f1804) (G.c f7724) (G.d f1760) (G.c f7650) f1821
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1258, (G.d f1427), f1410, f927, g1879, (G.c f1760), (G.d f1821), (G.c f1008), f7724, (G.d f1803), (G.c f1303), f7727, (G.c f1417), (G.d f7641), (G.d f7760), (G.c f1687), (G.c f1696), (G.c f1673), f8006, (G.c f1706), (G.c f1698), f8007, (G.c f1735), (G.c f7643), (G.d f7997), (G.d f1804), (G.c f1763), f8053, (G.c f1829), (G.c f7650), (G.d f8000), (G.c f1850), (G.c f7651), (G.d f8001), (G.d f8002)⟩
      · exact h
    have f1904 : G.Pos (G.R a) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl g1903
    have f1905 : G.Pos (G.R (G.R a)) (G.R y) f := G.rotP rfl rfl (G.cube f).symm f1904
    have g1906 : G.Pos b y u := by
      rcases G.gp mb mu my (Dis.n00 disbu) (Dis.n00 disby) (Dis.n00 disuy) with h | h
      · exfalso
        have f7120 : G.Pos u (G.R a) y := G.gpn (G.c h) (G.c cu.c2) (G.c g1879) (G.c f62) (G.d cu.c1)
        have f7123 : G.Pos u (G.R (G.R b)) y := G.gpn (G.c h) (G.c f927) (G.c g1879) (G.d cu.c3) (G.d cu.c1)
        have f7131 : G.Pos u (G.R (G.R d)) y := G.gpn (G.c h) (G.c f1258) (G.c g1879) rud.u2 (G.d cu.c1)
        have f7133 : G.Pos u (G.R (G.R e)) y := G.gpn (G.c h) f1427 (G.c g1879) rue.u2 (G.d cu.c1)
        have f7135 : G.Pos u (G.R (G.R f)) y := G.gpn (G.c h) (G.c f1410) (G.c g1879) ruf.u2 (G.d cu.c1)
        have f7140 : G.Pos y b (G.R (G.R b)) := G.gpq tb.t0 (G.d f7123) tb.t2 (G.d h) tu.t0
        have f7148 : G.Pos y b (G.R (G.R d)) := G.gpq tb.t0 (G.d f7131) td.t2 (G.d h) tu.t0
        have f7150 : G.Pos y b (G.R (G.R e)) := G.gpq tb.t0 (G.d f7133) te.t2 (G.d h) tu.t0
        have f7196 : G.Pos y a (G.R (G.R d)) := G.gpp (G.d g1879) (G.c f1895) (G.d h1876) (G.d f7131) (G.d f7120)
        have f7197 : G.Pos y a (G.R (G.R e)) := G.gpp (G.d g1879) (G.c f1898) (G.d h1876) (G.d f7133) (G.d f7120)
        have f7198 : G.Pos y a (G.R (G.R f)) := G.gpp (G.d g1879) (G.c f1904) (G.d h1876) (G.d f7135) (G.d f7120)
        have f7215 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f7123) f1158 (G.d f7140) f1673 (G.c cu.c3)
        have f7216 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f7123) f1315 (G.d f7140) f1698 (G.c cu.c3)
        have f7217 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f7123) f1423 (G.d f7140) f1735 (G.c cu.c3)
        have f7218 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f7123) tb.t2 (G.d g1879) tu.t0
        have f7261 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f7148) (G.d f1687) (G.c f7131) f1764 (G.d rud.u2)
        have f7262 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f7148) (G.d f1696) (G.c f7131) (G.c f1826) (G.d rud.u2)
        have f7289 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d f7150) (G.d f1706) (G.c f7133) (G.c f1841) (G.d rue.u2)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1258, (G.d f1427), f1410, f927, g1879, (G.c f1760), (G.d f1821), (G.c f1008), (G.c f7196), (G.d f1803), (G.c f1303), (G.c f7197), (G.c f1417), (G.c f7198), (G.c f7218), (G.c f1687), (G.c f1696), (G.c f1673), f7131, (G.c f1706), (G.c f1698), f7133, (G.c f1735), f7135, f7123, (G.d f1804), (G.c f1763), f7261, (G.c f1829), f7262, (G.d f7215), (G.c f1850), f7289, (G.d f7216), (G.d f7217)⟩
      · exact h
    have f1907 : G.Pos (G.R b) (G.R y) (G.R u) := G.rotP rfl rfl rfl g1906
    have f1908 : G.Pos u v y := G.gpm (G.d g1906) (G.d luv.u0) ruv.u0 (G.c g1879) (G.d cu.c1)
    have f1909 : G.Pos u w y := G.gpm (G.d g1906) (G.d luw.u0) ruw.u0 (G.c g1879) (G.d cu.c1)
    have f1910 : G.Pos u d y := G.gpm (G.d g1906) (G.d lud.u0) rud.u0 (G.c g1879) (G.d cu.c1)
    have f1912 : G.Pos u f y := G.gpm (G.d g1906) (G.d luf.u0) ruf.u0 (G.c g1879) (G.d cu.c1)
    have f1913 : G.Pos y a b := G.gpq ta.t0 (G.c g1906) tb.t0 (G.d g1879) tu.t0
    have f1914 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl f1907
    have f1920 : G.Pos (G.R y) (G.R a) (G.R b) := G.gpp (G.d f1880) (G.c tb.t1) (G.c ta.t1) (G.c f1907) (G.c tu.t1)
    have f1926 : G.Pos (G.R (G.R y)) (G.R (G.R a)) (G.R (G.R b)) := G.gpq f1852 (G.c f1914) f1855 (G.d f1881) f1858
    have g1927 : G.Pos b y v := by
      rcases G.gp mb mv my (Dis.n00 disbv) (Dis.n00 disby) (Dis.n00 disvy) with h | h
      · exfalso
        have f6653 : G.Pos b (G.R a) y := G.gpp (G.d f63) (G.d f1913) (G.c hab.t1) h (G.c cv.c1)
        have f6656 : G.Pos b (G.R (G.R b)) y := G.gpp cv.c3 (G.d f1913) (G.d f915) h (G.c cv.c1)
        have f6666 : G.Pos b (G.R (G.R d)) y := G.gpp (G.c rvd.u2) (G.d f1913) f247 h (G.c cv.c1)
        have f6669 : G.Pos b (G.R (G.R e)) y := G.gpp (G.c rve.u2) (G.d f1913) f88 h (G.c cv.c1)
        have f6672 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c rvf.u2) (G.d f1913) f84 h (G.c cv.c1)
        have f6677 : G.Pos v (G.R (G.R b)) y := G.gpn (G.c h) (G.c f929) (G.c g1882) (G.d cv.c3) (G.d cv.c1)
        have f6731 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f62 (G.c f6653) (G.d cu.c2) (G.d hab.t1)
        have f6738 : G.Pos y a (G.R (G.R d)) := G.gpp f1913 (G.c f1895) (G.d h1876) (G.d f6666) (G.d f6653)
        have f6739 : G.Pos y a (G.R (G.R e)) := G.gpp f1913 (G.c f1898) (G.d h1876) (G.d f6669) (G.d f6653)
        have f6740 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f6672) (G.d f6653)
        have f6741 : G.Pos y u (G.R (G.R d)) := G.gpp (G.c g1906) (G.c f1895) (G.c f6731) (G.d f6666) (G.d f6653)
        have f6742 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c g1906) (G.c f1898) (G.c f6731) (G.d f6669) (G.d f6653)
        have f6743 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f6731) (G.d f6672) (G.d f6653)
        have f6761 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f6677) f1158 (G.c f6656) f1740 (G.c cv.c3)
        have f6762 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f6677) f1315 (G.c f6656) f1750 (G.c cv.c3)
        have f6763 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6677) f1423 (G.c f6656) f1756 (G.c cv.c3)
        have f6764 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f6656) tb.t2 f1913 tb.t0
        have f6765 : G.Pos y u (G.R (G.R b)) := G.gpq tu.t0 (G.d f6656) tb.t2 (G.c g1906) tb.t0
        have f6818 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f6666) (G.d f1760) (G.d f6738) f1764 (G.c f247)
        have f6819 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f6666) f1821 (G.d f6738) (G.c f1826) (G.c f247)
        have f6841 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f6669) f1803 (G.d f6739) (G.c f1841) (G.c f88)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1258, (G.d f1427), f1410, f927, g1879, (G.c f1760), (G.d f1821), (G.c f1008), (G.c f6738), (G.d f1803), (G.c f1303), (G.c f6739), (G.c f1417), (G.c f6740), (G.c f6764), (G.c f1687), (G.c f1696), (G.c f1673), (G.c f6741), (G.c f1706), (G.c f1698), (G.c f6742), (G.c f1735), (G.c f6743), (G.c f6765), (G.d f1804), (G.c f1763), f6818, (G.c f1829), f6819, (G.d f6761), (G.c f1850), f6841, (G.d f6762), (G.d f6763)⟩
      · exact h
    have f1932 : G.Pos v f y := G.gpm (G.d g1927) (G.d lvf.u0) rvf.u0 (G.c g1882) (G.d cv.c1)
    have g1942 : G.Pos b y w := by
      rcases G.gp mb mw my (Dis.n00 disbw) (Dis.n00 disby) (Dis.n00 diswy) with h | h
      · exfalso
        have f6201 : G.Pos b (G.R a) y := G.gpp (G.d f64) (G.d f1913) (G.c hab.t1) h (G.c cw.c1)
        have f6204 : G.Pos b (G.R (G.R b)) y := G.gpp cw.c3 (G.d f1913) (G.d f915) h (G.c cw.c1)
        have f6217 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c rwf.u2) (G.d f1913) f84 h (G.c cw.c1)
        have f6222 : G.Pos w (G.R (G.R b)) y := G.gpn (G.c h) (G.c f931) (G.c g1885) (G.d cw.c3) (G.d cw.c1)
        have f6273 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f62 (G.c f6201) (G.d cu.c2) (G.d hab.t1)
        have f6281 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f6217) (G.d f6201)
        have f6282 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f6273) (G.d f6217) (G.d f6201)
        have f6297 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6222) f1423 (G.c f6204) f1851 (G.c cw.c3)
        have f6298 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f6204) tb.t2 f1913 tb.t0
        have f6299 : G.Pos y u (G.R (G.R b)) := G.gpq tu.t0 (G.d f6204) tb.t2 (G.c g1906) tb.t0
        have f6363 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp (G.d f6281) f1826 (G.c f6217) (G.c f1821) (G.c f84)
        have f6364 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpp (G.d f6281) f1841 (G.c f6217) (G.c f1803) (G.c f84)
        have f6405 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.d f6298) f1814 (G.c f6222) f1008 (G.d f931)
        have f6406 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.d f6298) f1834 (G.c f6222) f1303 (G.d f931)
        have f6600 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1231) (G.c f6299) (G.d f6273) (G.c f1673) f1116
        have f6601 : G.Pos u (G.R (G.R e)) y := G.gpq f1338 (G.c f6299) (G.d f6273) (G.c f1698) f1116
        have f6602 : G.Pos y a (G.R (G.R d)) := G.gpp (G.d g1879) (G.c f1895) (G.d h1876) (G.d f6600) (G.c f6273)
        have f6603 : G.Pos y a (G.R (G.R e)) := G.gpp (G.d g1879) (G.c f1898) (G.d h1876) (G.d f6601) (G.c f6273)
        have f6631 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.d f1804) (G.d f6602) (G.d f1760) (G.d f6363) f1821
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1258, (G.d f1427), f1410, f927, g1879, (G.c f1760), (G.d f1821), (G.c f1008), (G.c f6602), (G.d f1803), (G.c f1303), (G.c f6603), (G.c f1417), (G.c f6281), (G.c f6298), (G.c f1687), (G.c f1696), (G.c f1673), f6600, (G.c f1706), (G.c f1698), f6601, (G.c f1735), (G.c f6282), (G.c f6299), (G.d f1804), (G.c f1763), f6631, (G.c f1829), (G.d f6363), (G.d f6405), (G.c f1850), (G.d f6364), (G.d f6406), (G.d f6297)⟩
      · exact h
    have f1943 : G.Pos (G.R b) (G.R y) (G.R w) := G.rotP rfl rfl rfl g1942
    have f1944 : G.Pos b y (G.R (G.R d)) := G.gpp g1942 f247 (G.d f1913) (G.c f1815) (G.c cw.c1)
    have f1945 : G.Pos b y (G.R (G.R e)) := G.gpp g1942 f88 (G.d f1913) (G.c f1835) (G.c cw.c1)
    have f1947 : G.Pos w y (G.R (G.R e)) := G.gpn (G.d f1835) (G.c g1885) (G.c lew.u2) (G.d g1942) (G.d cw.c1)
    have f1948 : G.Pos w f y := G.gpm (G.d g1942) (G.d lwf.u0) rwf.u0 (G.c g1885) (G.d cw.c1)
    have f1949 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl f1943
    have f1950 : G.Pos (G.R b) (G.R y) d := G.gpp f1943 (G.c f59) (G.d f1920) (G.c rdw.v1) (G.c f94)
    have f1961 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R d) := G.gpp f1949 (G.d f679) (G.d f1926) (G.c f652) f921
    have f1973 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f601 (G.d g1894) (G.d f1961) f1365 (G.d f1170)
    have f1974 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f712 (G.d g1894) (G.d f1961) f1364 (G.d f1170)
    have g1978 : G.Pos b (G.R d) (G.R y) := by
      rcases G.gp mb (G.memR md) (G.memR my) (Dis.n01 disbd) (Dis.n01 disby) (Dis.n11 disdy) with h | h
      · exact h
      · exfalso
        have f5643 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl h
        have f5644 : G.Pos (G.R d) a (G.R y) := G.gpp (G.c f86) (G.c f1890) (G.c f179) (G.d h) (G.d f108)
        have f5647 : G.Pos (G.R d) w (G.R y) := G.gpq (G.d ldw.u1) (G.d h) f5644 (G.d f984) (G.c f86)
        have f5648 : G.Pos (G.R d) b (G.R (G.R y)) := G.gpq (G.c f86) (G.d f829) (G.d g1894) (G.d h) f5644
        have f5661 : G.Pos (G.R d) y b := G.gpn f5648 (G.d td.t1) (G.d h) (G.d f1869) (G.d f829)
        have f5671 : G.Pos (G.R (G.R b)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f5643
        have f5672 : G.Pos (G.R (G.R d)) a (G.R (G.R y)) := G.gpp (G.d f1213) (G.c f1892) (G.c f1207) (G.d f5643) (G.d f913)
        have f5674 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R b)) := G.gpm f1520 f5672 (G.d f5643) (G.d f1008) (G.d f1213)
        have f5675 : G.Pos (G.R (G.R d)) u (G.R (G.R y)) := G.gpq (G.d f1258) (G.d f5643) f5672 (G.c f1317) (G.d f1213)
        have f5684 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R e)) := G.gpm (G.c f1765) f5672 (G.d f5643) (G.d f1760) (G.d f1213)
        have f5686 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R f)) := G.gpm (G.c f1807) f5672 (G.d f5643) f1821 (G.d f1213)
        have f5691 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R b) := G.gpq f1855 (G.c f5643) f1857 (G.c f5674) f1867
        have f5701 : G.Pos a (G.R d) y := G.gpm (G.d f1853) (G.c f5644) g1894 (G.d ta.t0) (G.d f816)
        have f5706 : G.Pos (G.R d) y w := G.gpp (G.c f5701) f5647 (G.d td.t1) (G.d ldw.u1) f5644
        have f5779 : G.Pos (G.R d) y (G.R (G.R b)) := G.gpn (G.d f1961) f5661 f1078 (G.d f1869) f5648
        have f5782 : G.Pos (G.R d) y (G.R (G.R e)) := G.gpn f1973 f5661 f1397 (G.d f1869) f5648
        have f5783 : G.Pos (G.R d) y (G.R (G.R f)) := G.gpn f1974 f5661 f1079 (G.d f1869) f5648
        have f5936 : G.Pos (G.R (G.R b)) y a := G.gpn f1170 f5671 (G.d f932) (G.d f5779) (G.c f618)
        have f5937 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f5936 (G.d f1524) f5671 f1008 (G.d f932)
        have f5939 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f5936 f1770 f5671 f1303 (G.d f932)
        have f5941 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f5936 f1791 f5671 f1417 (G.d f932)
        have f5945 : G.Pos (G.R (G.R b)) y u := G.gpn f1171 f5671 (G.d f1121) (G.d f5779) (G.c f618)
        have f5949 : G.Pos (G.R (G.R b)) y w := G.gpn (G.c f654) f5671 (G.d f983) (G.d f5779) (G.c f618)
        have f5969 : G.Pos (G.R (G.R d)) y a := G.gpm (G.d f1008) (G.d f1867) (G.d f5937) f5672 f5674
        have f5973 : G.Pos (G.R (G.R y)) (G.R (G.R b)) a := G.gpq f1926 (G.d f5672) (G.d f1878) (G.c f5674) (G.d f1892)
        have f5975 : G.Pos (G.R (G.R y)) (G.R (G.R e)) a := G.gpq (G.d f1893) (G.d f5672) (G.d f1878) (G.c f5684) (G.d f1892)
        have f5976 : G.Pos (G.R (G.R y)) (G.R (G.R f)) a := G.gpq (G.d f1902) (G.d f5672) (G.d f1878) (G.c f5686) (G.d f1892)
        have f5985 : G.Pos (G.R (G.R b)) u (G.R (G.R y)) := G.gpq (G.d f927) (G.d f5674) (G.c f5973) f1673 f1008
        have f5987 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R y)) := G.gpq (G.d f1518) (G.c f5691) (G.d f5674) (G.c f841) (G.d f1520)
        have f5989 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f1763 f5987 (G.d f5674) f1769 (G.d f1518)
        have f5991 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f1829 f5987 (G.d f5674) f1798 (G.d f1518)
        have f5997 : G.Pos (G.R (G.R d)) y u := G.gpm (G.d f1673) (G.d f1867) (G.d f5937) f5675 f5674
        have f6000 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpq f5684 (G.d f5937) (G.d f1867) (G.c f1763) f5674
        have f6001 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpq f5686 (G.d f5937) (G.d f1867) (G.c f1829) f5674
        have f6004 : G.Pos (G.R (G.R y)) (G.R (G.R e)) u := G.gpq (G.d f5989) (G.d f5675) (G.d f5985) (G.c f5684) (G.c f5674)
        have f6005 : G.Pos (G.R (G.R y)) (G.R (G.R f)) u := G.gpq (G.d f5991) (G.d f5675) (G.d f5985) (G.c f5686) (G.c f5674)
        have f6069 : G.Pos (G.R (G.R e)) y a := G.gpn (G.c f5975) (G.c f6000) f1760 (G.d f1870) (G.d f5684)
        have f6072 : G.Pos (G.R (G.R e)) y u := G.gpn (G.c f6004) (G.c f6000) f1687 (G.d f1870) (G.d f5684)
        have f6080 : G.Pos (G.R (G.R f)) y a := G.gpn (G.c f5976) (G.c f6001) (G.c f1821) (G.d f1873) (G.d f5686)
        have f6082 : G.Pos (G.R (G.R f)) y u := G.gpn (G.c f6005) (G.c f6001) f1696 (G.d f1873) (G.d f5686)
        have f6142 : G.Pos w (G.R (G.R f)) y := G.gpq (G.d f701) (G.d f5949) (G.d f5706) (G.c f1851) (G.d f654)
        have f6144 : G.Pos y (G.R (G.R e)) (G.R (G.R f)) := G.gpp (G.c f1947) (G.c f5783) (G.c f5782) (G.d f6142) (G.c f5706)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1258, (G.d f1427), f1410, f927, g1879, (G.c f1760), (G.d f1821), (G.c f1008), (G.d f5969), (G.d f1803), (G.c f1303), (G.d f6069), (G.c f1417), (G.d f6080), (G.d f5936), (G.c f1687), (G.c f1696), (G.c f1673), (G.d f5997), (G.c f1706), (G.c f1698), (G.d f6072), (G.c f1735), (G.d f6082), (G.d f5945), (G.d f1804), (G.c f1763), f6000, (G.c f1829), f6001, (G.d f5937), (G.c f1850), (G.c f6144), (G.d f5939), (G.d f5941)⟩
    have f1979 : G.Pos (G.R b) (G.R (G.R d)) (G.R (G.R y)) := G.rotP rfl rfl rfl g1978
    have f1981 : G.Pos (G.R (G.R b)) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm f1979
    have g1990 : G.Pos b f (G.R y) := by
      rcases G.gp mb mf (G.memR my) (Dis.n00 disbf) (Dis.n01 disby) (Dis.n01 disfy) with h | h
      · exact h
      · exfalso
        have f5200 : G.Pos (G.R b) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl h
        have f5201 : G.Pos b a (G.R y) := G.gpm g1978 f56 f86 h (G.d f709)
        have f5204 : G.Pos b (G.R y) (G.R a) := G.gpn f108 h cf.d1 g1978 (G.d f709)
        have f5205 : G.Pos b (G.R (G.R a)) (G.R y) := G.gpm g1978 f133 (G.d f379) h (G.d f709)
        have f5206 : G.Pos b (G.R (G.R d)) (G.R y) := G.gpm f5205 (G.d f1311) (G.d f1237) h f133
        have f5207 : G.Pos b (G.R (G.R e)) (G.R y) := G.gpm f5205 (G.d f1419) (G.d f1332) h f133
        have f5210 : G.Pos b u (G.R y) := G.gpm g1978 (G.c ruf.u0) (G.c rud.u1) h (G.d f709)
        have f5211 : G.Pos b (G.R y) (G.R u) := G.gpn rud.v1 h ruf.v0 g1978 (G.d f709)
        have f5220 : G.Pos f a (G.R y) := G.gpq (G.c f1040) (G.d h) (G.d f1905) (G.c f56) (G.c f133)
        have f5237 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f5200
        have f5280 : G.Pos (G.R y) (G.R a) a := G.gpp (G.c f5204) (G.c ta.t0) (G.c ta.t1) (G.d f5201) (G.c tb.t0)
        have f5281 : G.Pos (G.R y) (G.R u) a := G.gpp (G.c f5211) (G.c ta.t0) (G.c tu.t1) (G.d f5201) (G.c tb.t0)
        have f5320 : G.Pos (G.R a) u (G.R y) := G.gpq (G.d cu.c2) (G.d f5204) (G.c f5280) f62 (G.d hab.t1)
        have f5328 : G.Pos (G.R a) (G.R (G.R d)) (G.R y) := G.gpq (G.d f1208) (G.d f5204) f1877 (G.c f248) f79
        have f5329 : G.Pos (G.R a) (G.R (G.R e)) (G.R y) := G.gpq (G.d f1328) (G.d f5204) f1877 (G.c f110) f79
        have f5337 : G.Pos (G.R y) (G.R u) u := G.gpq (G.d f1880) (G.d f5210) (G.d f5320) (G.c f5211) (G.c f5204)
        have f5345 : G.Pos (G.R y) (G.R u) (G.R (G.R d)) := G.gpq (G.d f1880) (G.d f5206) (G.d f5328) (G.c f5211) (G.c f5204)
        have f5346 : G.Pos (G.R y) (G.R u) (G.R (G.R e)) := G.gpq (G.d f1880) (G.d f5207) (G.d f5329) (G.c f5211) (G.c f5204)
        have f5367 : G.Pos (G.R (G.R d)) (G.R u) y := G.gpm (G.d f1944) (G.d f5345) (G.d rud.v2) (G.d td.t2) (G.c f5206)
        have f5371 : G.Pos (G.R (G.R e)) (G.R u) y := G.gpm (G.d f1945) (G.d f5346) (G.d rue.v2) (G.d te.t2) (G.c f5207)
        have f5378 : G.Pos u (G.R u) y := G.gpm (G.d g1906) (G.d f5337) (G.d f116) (G.d tu.t0) (G.c f5210)
        have f5404 : G.Pos a (G.R u) y := G.gpm g1900 (G.d f5281) luf.u1 (G.d ta.t0) (G.c f5220)
        have f5407 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f932) f5237 f1417 f1981 f1791
        have f5408 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f5407 f1829 f5237 f1008 f1417
        have f5409 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f5407 f1850 f5237 f1303 f1417
        have f5417 : G.Pos (G.R (G.R b)) y u := G.gpn (G.d f1121) f5237 f1735 f1981 f1791
        have f5426 : G.Pos (G.R (G.R f)) y a := G.gpm (G.d f1417) (G.d f1904) (G.d f5237) (G.d f1368) (G.c f1798)
        have f5427 : G.Pos (G.R (G.R f)) y u := G.gpq (G.d f5237) (G.d f1410) (G.d f1735) f5426 (G.d f1417)
        have f5430 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpq (G.d f5237) (G.c f1821) (G.d f1829) f5426 (G.d f1417)
        have f5431 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpq (G.d f5237) (G.c f1803) (G.d f1850) f5426 (G.d f1417)
        have f5561 : G.Pos (G.R (G.R d)) y a := G.gpm (G.d f1008) f5367 (G.d f5408) (G.d f1214) f1521
        have f5569 : G.Pos (G.R (G.R d)) y u := G.gpm (G.d f1673) f5367 (G.d f5408) (G.d f1320) f1521
        have f5572 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpq (G.c f1778) (G.d f5408) f5367 (G.c f1763) f1521
        have f5573 : G.Pos y a (G.R (G.R e)) := G.gpp (G.c f5561) (G.d f5371) (G.d f5404) (G.d f5572) (G.d f5367)
        have f5574 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c f5569) (G.d f5371) (G.d f5378) (G.d f5572) (G.d f5367)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1258, (G.d f1427), f1410, f927, g1879, (G.c f1760), (G.d f1821), (G.c f1008), (G.d f5561), (G.d f1803), (G.c f1303), (G.c f5573), (G.c f1417), (G.d f5426), (G.d f5407), (G.c f1687), (G.c f1696), (G.c f1673), (G.d f5569), (G.c f1706), (G.c f1698), (G.c f5574), (G.c f1735), (G.d f5427), (G.d f5417), (G.d f1804), (G.c f1763), f5572, (G.c f1829), (G.d f5430), (G.d f5408), (G.c f1850), (G.d f5431), (G.d f5409), (G.d f5237)⟩
    have f1991 : G.Pos (G.R b) (G.R f) (G.R (G.R y)) := G.rotP rfl rfl rfl g1990
    have f1992 : G.Pos b (G.R b) (G.R y) := G.gpq cf.d2 g1978 g1990 (G.d f884) (G.d f709)
    have f1996 : G.Pos (G.R y) b (G.R (G.R a)) := G.gpp (G.d g1990) (G.c ta.t2) (G.c tb.t0) (G.c f1905) (G.c tf.t0)
    have f1997 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm f1991
    have f2002 : G.Pos (G.R (G.R y)) (G.R b) a := G.gpq f1857 (G.c g1903) f1853 (G.d f1991) f1875
    have f2003 : G.Pos (G.R (G.R b)) b y := G.gpq f1423 f1981 f1997 (G.d f938) f1791
    have f2007 : G.Pos y (G.R (G.R b)) (G.R a) := G.gpq tb.t2 (G.c f1904) ta.t1 (G.d f1997) tf.t2
    have g2008 : G.Pos b (G.R (G.R y)) f := by
      rcases G.gp mb mf (G.memR (G.memR my)) (Dis.n00 disbf) (Dis.n02 disby) (Dis.n02 disfy) with h | h
      · exfalso
        have f4724 : G.Pos b y f := G.gpn h (G.d tb.t0) g1990 (G.d f1856) (G.d f819)
        have f4725 : G.Pos f a (G.R (G.R y)) := G.gpn (G.d f1874) (G.c f56) (G.c h) (G.c g1900) (G.d f4724)
        have f4730 : G.Pos f u (G.R (G.R y)) := G.gpn (G.d f1874) (G.d ruf.u0) (G.c h) (G.c f1912) (G.d f4724)
        have f4731 : G.Pos f v (G.R (G.R y)) := G.gpn (G.d f1874) (G.d rvf.u0) (G.c h) (G.c f1932) (G.d f4724)
        have f4732 : G.Pos f w (G.R (G.R y)) := G.gpn (G.d f1874) (G.d rwf.u0) (G.c h) (G.c f1948) (G.d f4724)
        have f4739 : G.Pos (G.R (G.R y)) b a := G.gpq f1856 (G.d f4725) f1853 (G.d h) f1874
        have f4741 : G.Pos (G.R (G.R y)) b u := G.gpq f1856 (G.d f4730) f1859 (G.d h) f1874
        have f4742 : G.Pos (G.R (G.R y)) b v := G.gpq f1856 (G.d f4731) f1862 (G.d h) f1874
        have f4743 : G.Pos (G.R (G.R y)) b w := G.gpq f1856 (G.d f4732) f1865 (G.d h) f1874
        have f4847 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f4725) (G.d f151) (G.c f1878) cf.d3 f1040
        have f4848 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f4725) cu.c2 f4847 luf.u0 cf.d3
        have f4849 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f4725) cv.c2 f4847 lvf.u0 cf.d3
        have f4850 : G.Pos a (G.R (G.R y)) w := G.gpp (G.c f4725) cw.c2 f4847 lwf.u0 cf.d3
        have f4869 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f4848) buvf.u0 (G.d luv.u0) (G.c f4730) (G.d luf.u0)
        have f4870 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f4848) buwf.u0 (G.d luw.u0) (G.c f4730) (G.d luf.u0)
        have f4873 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f4849) bvwf.u0 (G.d lvw.u0) (G.c f4731) (G.d lvf.u0)
        exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
          ⟨(G.d f4739), (G.c f4725), f4850, f4849, f4848, (G.d f56), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d h), f4743, f4742, f4741, (G.d f4732), (G.d f4731), (G.d f4730), (G.c f4873), (G.c f4870), (G.c f4869), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f2009 : G.Pos (G.R b) y (G.R f) := G.rotP rfl (G.cube y).symm rfl g2008
    have f2010 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl f2009
    have g2011 : G.Pos b (G.R (G.R y)) (G.R f) := by
      rcases G.gp mb (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disbf) (Dis.n02 disby) (Dis.n12 disfy) with h | h
      · exfalso
        have f4161 : G.Pos (G.R b) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm h
        have f4162 : G.Pos b a (G.R (G.R y)) := G.gpm h f56 f83 g2008 (G.d f877)
        have f4196 : G.Pos (G.R (G.R b)) f (G.R y) := G.rotP rfl (G.cube f).symm rfl f4161
        have f4197 : G.Pos (G.R b) a y := G.gpm f4161 f1163 (G.c f1369) f2009 f1755
        have f4198 : G.Pos (G.R b) (G.R a) y := G.gpm f4161 f713 f715 f2009 f1755
        have f4199 : G.Pos (G.R b) (G.R y) (G.R (G.R f)) := G.gpn f4161 (G.d f1920) f715 (G.d tb.t1) f4198
        have f4202 : G.Pos (G.R b) u y := G.gpm f4161 f1166 (G.c f1400) f2009 f1755
        have f4213 : G.Pos (G.R b) (G.R (G.R d)) y := G.gpm f4161 f1676 (G.d f1807) f2009 f1755
        have f4216 : G.Pos (G.R b) (G.R (G.R e)) y := G.gpm f4161 (G.d f1709) (G.d f1842) f2009 f1755
        have f4218 : G.Pos (G.R (G.R f)) a y := G.gpp (G.d f1368) (G.c f4161) (G.d f1369) (G.d f1904) (G.c f715)
        have f4226 : G.Pos (G.R (G.R f)) u y := G.gpp (G.c f1374) (G.c f4161) (G.d f1400) (G.d f1904) (G.c f715)
        have f4229 : G.Pos (G.R (G.R f)) (G.R (G.R d)) y := G.gpp f1806 (G.c f4161) f1807 (G.d f1904) (G.c f715)
        have f4231 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f4162) (G.d f151) (G.c f1878) hab.t1 f1032
        have f4232 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f4162) cu.c2 f4231 cu.c1 hab.t1
        have f4235 : G.Pos a (G.R (G.R y)) d := G.gpp (G.c f4162) cd.d3 f4231 f54 hab.t1
        have f4500 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpn (G.d f934) f2010 f1417 f4196 f1830
        have f4504 : G.Pos (G.R (G.R b)) (G.R y) u := G.gpn (G.d f1123) f2010 f1735 f4196 f1830
        have f4515 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn (G.d f1527) f2010 f1829 f4196 f1830
        have f4518 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn f1772 f2010 f1850 f4196 f1830
        have f4520 : G.Pos f (G.R y) a := G.gpq (G.d f1905) (G.c f934) (G.c f1040) (G.c f4196) (G.d f1094)
        have f4526 : G.Pos f (G.R y) (G.R (G.R f)) := G.gpp (G.c f4196) f1436 f4520 (G.d f1830) (G.c f934)
        have f4533 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f917) f1031 (G.c f4197) (G.d f58)
        have f4534 : G.Pos a y (G.R (G.R d)) := G.gpq h1876 f1213 f1212 (G.c f4197) (G.d f58)
        have f4535 : G.Pos a y (G.R (G.R e)) := G.gpq h1876 f1457 f1456 (G.c f4197) (G.d f58)
        have f4536 : G.Pos a (G.R b) (G.R y) := G.gpq (G.c f4197) (G.d f4500) (G.d ta.t0) (G.c f917) f4533
        have f4539 : G.Pos y (G.R (G.R d)) u := G.gpq (G.d f4213) (G.d g1879) (G.d f4202) (G.c f4534) (G.d f4197)
        have f4540 : G.Pos y (G.R (G.R e)) u := G.gpq (G.d f4216) (G.d g1879) (G.d f4202) (G.c f4535) (G.d f4197)
        have f4550 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpm (G.d f1417) (G.d f4199) (G.d f2010) (G.d f1369) f1736
        have f4558 : G.Pos (G.R (G.R f)) (G.R y) u := G.gpm (G.d f1735) (G.d f4199) (G.d f2010) (G.d f1400) f1736
        have f4561 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpm (G.d f1829) (G.d f4199) (G.d f2010) f1807 f1736
        have f4562 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpm (G.d f1850) (G.d f4199) (G.d f2010) f1842 f1736
        have f4566 : G.Pos (G.R (G.R f)) d (G.R y) := G.gpq (G.d f1204) (G.d f4199) (G.d f4526) (G.d rdf.v2) (G.c f1202)
        have f4572 : G.Pos (G.R y) a d := G.gpp (G.c f4550) (G.c f1950) (G.d f4536) (G.d f4566) (G.c f4199)
        have f4628 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpq (G.d f1895) (G.c f1765) (G.c f1776) (G.c f4213) (G.d f647)
        have f4638 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq f4534 (G.d f4550) (G.d ta.t0) (G.d f1821) (G.c f4218)
        have f4640 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq f4535 (G.d f4550) (G.d ta.t0) (G.d f1803) (G.c f4218)
        have f4647 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq (G.d f4539) (G.d f4558) (G.d tu.t0) (G.c f1696) (G.c f4226)
        have f4649 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq (G.d f4540) (G.d f4558) (G.d tu.t0) (G.c f1706) (G.c f4226)
        have f4670 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpq f4628 (G.d f4561) (G.d td.t2) (G.d f1804) (G.c f4229)
        have f4681 : G.Pos a u (G.R y) := G.gpm (G.c f4572) f4232 lud.u0 (G.d f816) f4235
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1258, (G.d f1427), f1410, f927, f4681, (G.c f1760), (G.d f1821), (G.c f1008), f4638, (G.d f1803), (G.c f1303), f4640, (G.c f1417), (G.d f4550), (G.d f4500), (G.c f1687), (G.c f1696), (G.c f1673), f4647, (G.c f1706), (G.c f1698), f4649, (G.c f1735), (G.d f4558), (G.d f4504), (G.d f1804), (G.c f1763), f4670, (G.c f1829), (G.d f4561), (G.d f4515), (G.c f1850), (G.d f4562), (G.d f4518), (G.d f2010)⟩
      · exact h
    have f2012 : G.Pos (G.R b) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl g2011
    have f2013 : G.Pos b (G.R (G.R y)) (G.R b) := G.gpp g2008 (G.d f886) g2011 cf.d2 (G.d f877)
    have f2017 : G.Pos (G.R (G.R b)) (G.R y) f := G.rotP rfl rfl (G.cube f).symm f2012
    have f2018 : G.Pos (G.R b) y (G.R (G.R b)) := G.gpp f2009 (G.c f1736) f2012 f196 f1755
    have f2024 : G.Pos (G.R b) w (G.R (G.R y)) := G.gpq (G.d f71) (G.d f2013) (G.c f2002) (G.c f898) (G.c f14)
    have f2026 : G.Pos (G.R (G.R b)) (G.R y) b := G.gpp f2010 (G.d f963) f2017 f1423 f1830
    have f2030 : G.Pos (G.R (G.R b)) (G.R u) y := G.gpq (G.d f900) (G.d f2018) (G.c f2007) (G.c f843) (G.c f841)
    have f2036 : G.Pos b (G.R (G.R w)) (G.R y) := G.gpq (G.d f1091) (G.d f2026) (G.c f1996) (G.c f1177) (G.d f1088)
    have g2038 : G.Pos b (G.R (G.R f)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR mf)) (G.memR my) (Dis.n02 disbf) (Dis.n01 disby) (Dis.n21 disfy) with h | h
      · exact h
      · exfalso
        have f3611 : G.Pos b (G.R y) a := G.gpq (G.c f1996) f84 (G.c f1032) h (G.d f1491)
        have f3612 : G.Pos b (G.R y) u := G.gpp h (G.c cu.c1) f3611 (G.c ruf.u2) f84
        have f3615 : G.Pos b (G.R y) (G.R (G.R d)) := G.gpp h f247 f3611 (G.d f1826) f84
        have f3616 : G.Pos b (G.R y) (G.R (G.R e)) := G.gpp h f88 f3611 (G.d f1841) f84
        have f3624 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpm (G.d f1417) (G.d h) (G.d f2010) (G.c f84) (G.c f1423)
        have f3641 : G.Pos (G.R (G.R f)) (G.R y) u := G.gpm (G.d f1735) (G.d h) (G.d f2010) (G.d ruf.u2) (G.c f1423)
        have f3644 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpm (G.d f1829) (G.d h) (G.d f2010) f1826 (G.c f1423)
        have f3645 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpm (G.d f1850) (G.d h) (G.d f2010) f1841 (G.c f1423)
        have f3687 : G.Pos a u (G.R y) := G.gpq cu.c1 (G.d f3624) (G.d f3611) f1410 (G.d f84)
        have f3695 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpq (G.d f85) (G.d f3624) (G.d f3611) (G.d f1730) (G.d f84)
        have f3698 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq (G.d f247) (G.d f3624) (G.d f3611) (G.d f1821) (G.d f84)
        have f3701 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq (G.d f88) (G.d f3624) (G.d f3611) (G.d f1803) (G.d f84)
        have f3724 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.c f3611) (G.c tb.t2) (G.c ta.t0) (G.c f2026) (G.c tb.t0)
        have f3730 : G.Pos (G.R y) u (G.R (G.R w)) := G.gpq (G.d f3687) (G.d f2036) (G.d f3695) (G.c f3612) (G.c f3611)
        have f3792 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq rud.u2 (G.c f3730) (G.d f3612) (G.c f1692) ruw.u2
        have f3793 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq rue.u2 (G.c f3730) (G.d f3612) (G.c f1702) ruw.u2
        have f3794 : G.Pos (G.R y) u (G.R (G.R b)) := G.gpq (G.d f3687) (G.c f2026) f3724 (G.c f3612) (G.c f3611)
        have f3797 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d f3792) (G.c f2026) f3794 (G.c f3615) (G.c f3612)
        have f3798 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R b)) := G.gpq (G.d f3793) (G.c f2026) f3794 (G.c f3616) (G.c f3612)
        have f3804 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpq f1764 (G.c f3797) (G.d f3615) (G.c f1763) (G.c f1158)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1258, (G.d f1427), f1410, f927, f3687, (G.c f1760), (G.d f1821), (G.c f1008), f3698, (G.d f1803), (G.c f1303), f3701, (G.c f1417), (G.d f3624), (G.c f3724), (G.c f1687), (G.c f1696), (G.c f1673), f3792, (G.c f1706), (G.c f1698), f3793, (G.c f1735), (G.d f3641), (G.c f3794), (G.d f1804), (G.c f1763), f3804, (G.c f1829), (G.d f3644), (G.c f3797), (G.c f1850), (G.d f3645), (G.c f3798), (G.d f2010)⟩
    have f2039 : G.Pos (G.R b) f (G.R (G.R y)) := G.rotP rfl (G.cube f).symm rfl g2038
    have g2041 : G.Pos u (G.R u) y := by
      rcases G.gp mu (G.memR mu) my (rne01 nu) (Dis.n00 disuy) (Dis.n10 disuy) with h | h
      · exact h
      · exfalso
        have f3101 : G.Pos (G.R u) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl h
        have f3103 : G.Pos u y (G.R b) := G.gpp h (G.c f69) (G.c g1879) (G.d f227) (G.c f201)
        have f3104 : G.Pos u y (G.R (G.R b)) := G.gpp h (G.c f927) (G.c g1879) (G.d f1048) (G.c f201)
        have f3105 : G.Pos u y (G.R (G.R u)) := G.gpp h (G.c f1257) (G.c g1879) (G.d f387) (G.c f201)
        have f3119 : G.Pos (G.R u) (G.R a) y := G.gpm (G.d h) (G.c f900) (G.c f181) (G.c f2030) f1048
        have f3122 : G.Pos (G.R u) w y := G.gpq (G.d quw.t1) f3119 (G.d h) (G.d luw.v1) (G.c f181)
        have f3124 : G.Pos (G.R u) d y := G.gpq (G.d qud.t1) f3119 (G.d h) (G.d lud.v1) (G.c f181)
        have f3126 : G.Pos (G.R u) e y := G.gpq (G.d que.t1) f3119 (G.d h) (G.d lue.v1) (G.c f181)
        have f3128 : G.Pos (G.R u) f y := G.gpq (G.d quf.t1) f3119 (G.d h) (G.d luf.v1) (G.c f181)
        have f3131 : G.Pos (G.R u) b y := G.gpm (G.d h) (G.c f936) (G.c f116) (G.c f2030) f1048
        have f3136 : G.Pos (G.R (G.R u)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f3101
        have f3183 : G.Pos (G.R b) (G.R a) y := G.gpm (G.d f3103) f841 (G.c f75) f2018 f1159
        have f3186 : G.Pos (G.R b) w y := G.gpq (G.d f326) f3183 (G.d f3103) (G.c f77) (G.c f75)
        have f3190 : G.Pos (G.R b) f y := G.gpq (G.c f197) f3183 (G.d f3103) (G.c f61) (G.c f75)
        have f3192 : G.Pos (G.R b) b y := G.gpm (G.d f3103) f842 (G.c f896) f2018 f1159
        have f3231 : G.Pos u (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f3136) f3104 (G.d f1474) (G.d f1859) f3105
        have f3236 : G.Pos u (G.R (G.R y)) d := G.gpn f1121 (G.d f1859) f1910 f3231 f3104
        have f3456 : G.Pos w y d := G.gpp (G.c f3122) (G.c ldw.u0) (G.c g1885) budw.v0 (G.c luw.u1)
        have f3457 : G.Pos w y e := G.gpp (G.c f3122) (G.c lew.u0) (G.c g1885) buew.v0 (G.c luw.u1)
        have f3458 : G.Pos w (G.R (G.R y)) (G.R u) := G.gpp (G.d f1865) (G.d f249) (G.c f2024) (G.c f3122) (G.c f3186)
        have f3459 : G.Pos y d b := G.gpq (G.d f3124) (G.c g1942) (G.d f3131) (G.c f3456) (G.d f3122)
        have f3460 : G.Pos y e b := G.gpq (G.d f3126) (G.c g1942) (G.d f3131) (G.c f3457) (G.d f3122)
        have f3461 : G.Pos y d f := G.gpq (G.d f3124) (G.d f1948) (G.d f3128) (G.c f3456) (G.d f3122)
        have f3462 : G.Pos y e f := G.gpq (G.d f3126) (G.d f1948) (G.d f3128) (G.c f3457) (G.d f3122)
        have f3467 : G.Pos (G.R u) d (G.R (G.R y)) := G.gpp (G.c budw.v0) (G.d f1860) f3124 (G.d f3458) f3122
        have f3468 : G.Pos d e y := G.gpn (G.c f1887) (G.d bude.v0) (G.c f3124) (G.d lde.u0) (G.c lud.u1)
        have f3471 : G.Pos (G.R u) e (G.R (G.R y)) := G.gpp (G.c buew.v0) (G.d f1860) f3126 (G.d f3458) f3122
        have f3474 : G.Pos f b y := G.gpn (G.c g1900) (G.d ruf.v0) (G.c f3128) (G.c f56) (G.c luf.u1)
        have f3475 : G.Pos f (G.R (G.R y)) (G.R u) := G.gpq (G.d g2008) (G.c f3128) (G.d ruf.v0) (G.d f1874) f3474
        have f3478 : G.Pos b (G.R (G.R y)) (G.R u) := G.gpp (G.d f1856) (G.c f90) f2013 (G.c f3131) (G.c f3192)
        have f3576 : G.Pos f (G.R (G.R y)) d := G.gpp (G.d f1874) (G.d rdf.v0) (G.c f2039) (G.d f3461) (G.c f3190)
        have f3577 : G.Pos f (G.R (G.R y)) e := G.gpp (G.d f1874) (G.d ref.v0) (G.c f2039) (G.d f3462) (G.c f3190)
        have f3580 : G.Pos b (G.R (G.R y)) d := G.gpp (G.d f1856) cd.d2 f2013 (G.d f3459) (G.c f3192)
        have f3581 : G.Pos b (G.R (G.R y)) e := G.gpp (G.d f1856) ce.d2 f2013 (G.d f3460) (G.c f3192)
        have f3601 : G.Pos d e (G.R (G.R y)) := G.gpq (G.d bude.u0) (G.d f3580) (G.d f3236) (G.c rde.u0) (G.d rud.u0)
        exact G.no7 mb (G.memR (G.memR my)) my (G.memR mu) md me mf
          ⟨(G.d f1856), f3478, f3580, f3581, g2008, (G.c f3131), (G.d f3459), (G.d f3460), (G.c f3474), rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, f1860, f1868, f1871, f1874, (G.d f3467), (G.d f3471), (G.c f3475), (G.d f3601), (G.c f3576), (G.c f3577), (G.d f3124), (G.d f3126), (G.d f3128), (G.d f3468), f3461, f3462, (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
    have f2042 : G.Pos (G.R u) (G.R (G.R u)) (G.R y) := G.rotP rfl rfl rfl g2041
    have f2044 : G.Pos (G.R u) y a := G.gpp (G.c f2030) (G.d f201) (G.c g2041) (G.c f928) f1048
    have f2048 : G.Pos (G.R u) (G.R (G.R a)) (G.R y) := G.gpp (G.d f969) (G.c f1880) (G.c f89) f2042 (G.c f996)
    have g2056 : G.Pos u (G.R u) (G.R y) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exact h
      · exfalso
        have f2923 : G.Pos u a (G.R y) := G.gpm (G.d tu.t0) (G.c f201) (G.c g1879) h g2041
        have f2925 : G.Pos u (G.R y) b := G.gpn (G.d g1906) h (G.d f116) (G.d tu.t0) g2041
        have f2926 : G.Pos u (G.R y) v := G.gpn f1908 h quv.t1 (G.d tu.t0) g2041
        have f2927 : G.Pos u (G.R y) w := G.gpn f1909 h quw.t1 (G.d tu.t0) g2041
        have f2930 : G.Pos u (G.R y) f := G.gpn f1912 h quf.t1 (G.d tu.t0) g2041
        have f2957 : G.Pos a (G.R y) b := G.gpn (G.c f1913) (G.c f2923) cu.c1 (G.d ta.t0) g1879
        have f2958 : G.Pos a (G.R y) v := G.gpn g1882 (G.c f2923) luv.u0 (G.d ta.t0) g1879
        have f2959 : G.Pos a (G.R y) w := G.gpn g1885 (G.c f2923) luw.u0 (G.d ta.t0) g1879
        have f2962 : G.Pos a (G.R y) f := G.gpn g1900 (G.c f2923) luf.u0 (G.d ta.t0) g1879
        have f2970 : G.Pos b v (G.R y) := G.gpq f1105 (G.d f2925) (G.c f1996) (G.c ruv.u0) f1104
        have f2971 : G.Pos b w (G.R y) := G.gpq f1106 (G.d f2925) (G.c f1996) (G.c ruw.u0) f1104
        have f2974 : G.Pos v (G.R y) w := G.gpq (G.d f2926) rvw.u0 (G.d buvw.u0) (G.c f2970) (G.d ruv.u0)
        have f2977 : G.Pos v (G.R y) f := G.gpq (G.d f2926) rvf.u0 (G.d buvf.u0) (G.c f2970) (G.d ruv.u0)
        have f2980 : G.Pos w (G.R y) f := G.gpq (G.d f2927) rwf.u0 (G.d buwf.u0) (G.c f2971) (G.d ruw.u0)
        exact G.no7 ma (G.memR my) mb mf mw mv mu
          ⟨f2957, f2962, f2959, f2958, (G.c f2923), (G.d f56), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g1990), (G.d f2971), (G.d f2970), (G.c f2925), (G.c f2980), (G.c f2977), (G.c f2930), (G.c f2974), (G.c f2927), (G.c f2926), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f2057 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl g2056
    have f2058 : G.Pos u (G.R (G.R y)) (G.R u) := G.gpn g2056 (G.d f1859) g2041 (G.d f822) (G.d tu.t0)
    have f2059 : G.Pos (G.R u) (G.R y) b := G.gpp (G.c g2056) (G.c f102) (G.c f1880) (G.c f116) (G.c f181)
    have f2060 : G.Pos (G.R u) (G.R y) v := G.gpp (G.c g2056) (G.d luv.v1) (G.c f1880) (G.d quv.t1) (G.c f181)
    have f2061 : G.Pos (G.R u) (G.R y) w := G.gpp (G.c g2056) (G.d luw.v1) (G.c f1880) (G.d quw.t1) (G.c f181)
    have f2062 : G.Pos (G.R u) (G.R y) d := G.gpp (G.c g2056) (G.d lud.v1) (G.c f1880) (G.d qud.t1) (G.c f181)
    have f2063 : G.Pos (G.R u) (G.R y) e := G.gpp (G.c g2056) (G.d lue.v1) (G.c f1880) (G.d que.t1) (G.c f181)
    have f2064 : G.Pos (G.R u) (G.R y) f := G.gpp (G.c g2056) (G.d luf.v1) (G.c f1880) (G.d quf.t1) (G.c f181)
    have f2065 : G.Pos (G.R y) u (G.R (G.R a)) := G.gpp (G.d g2056) (G.c ta.t2) (G.c tu.t0) (G.d f2048) (G.c tu.t1)
    have f2067 : G.Pos (G.R y) u (G.R (G.R u)) := G.gpp (G.d g2056) (G.c tu.t2) (G.c tu.t0) (G.d f2042) (G.c tu.t1)
    have f2073 : G.Pos (G.R (G.R u)) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm f2057
    have f2074 : G.Pos (G.R u) a (G.R (G.R y)) := G.gpq (G.c f1259) (G.d f2058) f2057 (G.d f201) f387
    have f2076 : G.Pos (G.R u) (G.R (G.R w)) (G.R (G.R y)) := G.gpq (G.d f1641) f2074 f2057 (G.c f1037) (G.c f1259)
    have f2094 : G.Pos (G.R u) y (G.R (G.R w)) := G.gpn f2076 (G.c g2041) f1054 (G.d f1860) (G.d f2058)
    have f2097 : G.Pos b (G.R w) (G.R y) := G.gpq ruw.v1 (G.c f1996) (G.d f2059) f131 f114
    have f2098 : G.Pos b d (G.R y) := G.gpq rud.v0 (G.c f1996) (G.d f2059) f113 f114
    have f2099 : G.Pos b e (G.R y) := G.gpq rue.v0 (G.c f1996) (G.d f2059) f132 f114
    have f2100 : G.Pos b (G.R (G.R y)) (G.R u) := G.gpn (G.d f2059) f2013 (G.c f90) (G.d f819) f1992
    have f2103 : G.Pos (G.R u) d (G.R (G.R y)) := G.gpq f2062 (G.d f2100) (G.d f820) (G.c rud.v0) f2059
    have f2104 : G.Pos (G.R u) e (G.R (G.R y)) := G.gpq f2063 (G.d f2100) (G.d f820) (G.c rue.v0) f2059
    have f2105 : G.Pos (G.R u) f (G.R (G.R y)) := G.gpq f2064 (G.d f2100) (G.d f820) (G.c ruf.v0) f2059
    have f2112 : G.Pos (G.R y) v (G.R (G.R a)) := G.gpp (G.c f2060) (G.c ta.t2) (G.c tv.t0) (G.d f2048) (G.c tu.t1)
    have f2120 : G.Pos (G.R y) w (G.R (G.R a)) := G.gpp (G.c f2061) (G.c ta.t2) (G.c tw.t0) (G.d f2048) (G.c tu.t1)
    have f2123 : G.Pos (G.R y) w (G.R (G.R u)) := G.gpp (G.c f2061) (G.c tu.t2) (G.c tw.t0) (G.d f2042) (G.c tu.t1)
    have f2127 : G.Pos d (G.R y) e := G.gpm f123 (G.d f2062) (G.d f1896) (G.d bude.v0) f120
    have f2128 : G.Pos d (G.R y) f := G.gpm f124 (G.d f2062) (G.d f1896) (G.d budf.v0) f120
    have f2130 : G.Pos e (G.R y) f := G.gpm f164 (G.d f2063) (G.d f1899) (G.d buef.v0) f161
    have f2135 : G.Pos (G.R (G.R u)) w y := G.gpm f2073 (G.d f2123) (G.d f1505) (G.d tu.t2) (G.d f2067)
    have f2140 : G.Pos u y (G.R (G.R b)) := G.gpp (G.c f2073) (G.c f927) (G.c g1879) (G.d f1474) (G.c f1257)
    have f2142 : G.Pos u y (G.R (G.R w)) := G.gpp (G.c f2073) (G.c f1042) (G.c g1879) (G.d f1640) (G.c f1257)
    have f2143 : G.Pos u y (G.R (G.R d)) := G.gpp (G.c f2073) (G.c f1258) (G.c g1879) (G.d f1608) (G.c f1257)
    have f2144 : G.Pos u y (G.R (G.R e)) := G.gpp (G.c f2073) f1427 (G.c g1879) (G.d f1621) (G.c f1257)
    have f2145 : G.Pos u y (G.R (G.R f)) := G.gpp (G.c f2073) (G.c f1410) (G.c g1879) (G.d f1662) (G.c f1257)
    have f2191 : G.Pos (G.R (G.R w)) b y := G.gpq (G.d ruw.u2) (G.d f2094) (G.d f2142) (G.d ruw.v2) (G.c f1054)
    have f2197 : G.Pos (G.R (G.R w)) (G.R (G.R d)) y := G.gpq f1692 (G.d f2094) (G.d f2142) (G.c f1677) (G.c f1054)
    have f2205 : G.Pos b (G.R (G.R y)) (G.R w) := G.gpn f2097 f2013 (G.c f99) (G.d f819) f1992
    have f2206 : G.Pos b (G.R (G.R y)) d := G.gpn f2098 f2205 rdw.u1 (G.d f819) f2097
    have f2207 : G.Pos b (G.R (G.R y)) e := G.gpn f2099 f2205 rew.u1 (G.d f819) f2097
    have f2212 : G.Pos d e (G.R (G.R y)) := G.gpq f2127 (G.d f2206) (G.d f831) (G.c rde.u0) (G.c f2098)
    have f2213 : G.Pos d f (G.R (G.R y)) := G.gpq f2128 (G.d f2206) (G.d f831) (G.c rdf.u0) (G.c f2098)
    have f2215 : G.Pos e f (G.R (G.R y)) := G.gpq f2130 (G.d f2207) (G.d f834) (G.c ref.u0) (G.c f2099)
    have f2220 : G.Pos w y (G.R (G.R b)) := G.gpp (G.c f2135) (G.c f931) (G.c g1885) (G.d f1477) (G.c luw.u2)
    have f2221 : G.Pos w y (G.R (G.R f)) := G.gpp (G.c f2135) f1444 (G.c g1885) (G.d f1663) (G.c luw.u2)
    have f2224 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.gpq f1673 (G.c f2007) (G.d f2140) (G.d f1518) (G.d f1116)
    have f2225 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1698 (G.c f2007) (G.d f2140) f1769 (G.d f1116)
    have f2226 : G.Pos (G.R (G.R b)) (G.R y) u := G.gpn (G.d f2140) f2026 (G.c cu.c3) (G.d tb.t2) f2003
    have f2229 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq f2143 (G.d f2226) (G.d tu.t0) (G.c f1673) f2140
    have f2230 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq f2144 (G.d f2226) (G.d tu.t0) (G.c f1698) f2140
    have f2231 : G.Pos u (G.R (G.R f)) (G.R y) := G.gpq f2145 (G.d f2226) (G.d tu.t0) (G.c f1735) f2140
    have f2232 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpm (G.c f1776) (G.d f2143) (G.d f1895) (G.d f1687) (G.c f1231)
    have f2233 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpm (G.c f1806) (G.d f2143) (G.d f1895) (G.d f1696) (G.c f1231)
    have f2234 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm (G.c f1840) (G.d f2144) (G.d f1898) (G.d f1706) (G.d f1338)
    have f2256 : G.Pos (G.R (G.R w)) (G.R y) (G.R (G.R d)) := G.gpn f2197 (G.c f2036) (G.c f1516) (G.d tw.t2) f2191
    have f2260 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpq f2232 (G.d f2256) (G.d td.t2) (G.c f1800) (G.c f2197)
    have f2263 : G.Pos (G.R (G.R b)) (G.R y) w := G.gpn (G.d f2220) f2026 (G.c cw.c3) (G.d tb.t2) f2003
    have f2264 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn f2224 f2263 f1814 (G.d tb.t2) (G.d f2220)
    have f2265 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn f2225 f2263 f1834 (G.d tb.t2) (G.d f2220)
    have f2266 : G.Pos w (G.R (G.R f)) (G.R y) := G.gpq f2221 (G.d f2263) (G.d tw.t0) (G.c f1851) f2220
    have f2267 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpn (G.d f2233) (G.c f2266) f1823 (G.d tf.t2) (G.d f2221)
    have f2268 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpn (G.d f2234) (G.c f2266) f1837 (G.d tf.t2) (G.d f2221)
    have g2269 : G.Pos u (G.R y) v := by
      rcases G.gp mu mv (G.memR my) (Dis.n00 disuv) (Dis.n01 disuy) (Dis.n01 disvy) with h | h
      · exfalso
        have f2831 : G.Pos u (G.R y) a := G.gpm (G.c f1033) h (G.c f2065) (G.d luv.u0) f1118
        have f2855 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.c f2831) (G.c tb.t2) (G.c ta.t0) (G.c f2226) (G.c tu.t0)
        have f2858 : G.Pos (G.R y) a (G.R (G.R d)) := G.gpp (G.c f2831) (G.c td.t2) (G.c ta.t0) (G.d f2229) (G.c tu.t0)
        have f2859 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.c f2831) (G.c te.t2) (G.c ta.t0) (G.d f2230) (G.c tu.t0)
        have f2860 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.c f2831) (G.c tf.t2) (G.c ta.t0) (G.d f2231) (G.c tu.t0)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1258, (G.d f1427), f1410, f927, (G.d f2831), (G.c f1760), (G.d f1821), (G.c f1008), (G.c f2858), (G.d f1803), (G.c f1303), (G.c f2859), (G.c f1417), (G.c f2860), (G.c f2855), (G.c f1687), (G.c f1696), (G.c f1673), f2229, (G.c f1706), (G.c f1698), f2230, (G.c f1735), f2231, (G.d f2226), (G.d f1804), (G.c f1763), f2260, (G.c f1829), (G.d f2267), (G.d f2264), (G.c f1850), (G.d f2268), (G.d f2265), (G.d f2010)⟩
      · exact h
    have f2271 : G.Pos u (G.R y) b := G.gpn (G.d f1104) g2269 ruv.u0 (G.c f2065) f1118
    have f2272 : G.Pos u (G.R y) w := G.gpn f1119 g2269 buvw.u0 (G.c f2065) f1118
    have f2275 : G.Pos u (G.R y) f := G.gpn (G.c f1111) g2269 buvf.u0 (G.c f2065) f1118
    have f2276 : G.Pos v (G.R y) b := G.gpm (G.d ruv.u0) (G.c f2112) (G.d g2269) (G.d f1105) (G.c f1118)
    have f2277 : G.Pos v (G.R y) w := G.gpm (G.d buvw.u0) (G.c f2112) (G.d g2269) f1130 (G.c f1118)
    have f2280 : G.Pos v (G.R y) f := G.gpm (G.d buvf.u0) (G.c f2112) (G.d g2269) (G.c f1114) (G.c f1118)
    have f2292 : G.Pos b w (G.R y) := G.gpq f1106 (G.d f2271) (G.c f1996) (G.c ruw.u0) f1104
    have f2315 : G.Pos w (G.R y) f := G.gpm (G.d buwf.u0) (G.c f2120) (G.d f2272) (G.c f1115) (G.c f1119)
    have g2386 : G.Pos u (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mu (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disud) (Dis.n02 disuy) (Dis.n22 disdy) with h | h
      · exfalso
        have f2585 : G.Pos (G.R u) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f2613 : G.Pos (G.R u) b y := G.gpm f2585 (G.c f104) (G.c rud.v0) f2044 (G.d lud.u1)
        have f2616 : G.Pos (G.R u) w y := G.gpm f2585 (G.d luw.u1) (G.c budw.v0) f2044 (G.d lud.u1)
        have f2619 : G.Pos (G.R u) e y := G.gpm f2585 (G.d lue.u1) (G.c bude.v0) f2044 (G.d lud.u1)
        have f2621 : G.Pos (G.R u) f y := G.gpm f2585 (G.d luf.u1) (G.c budf.v0) f2044 (G.d lud.u1)
        have f2624 : G.Pos d b y := G.gpn (G.c f1887) (G.d rud.v0) (G.c f2585) (G.d f54) (G.c lud.u1)
        have f2630 : G.Pos d e y := G.gpn (G.c f1887) (G.d bude.v0) (G.c f2585) (G.d lde.u0) (G.c lud.u1)
        have f2632 : G.Pos d f y := G.gpn (G.c f1887) (G.d budf.v0) (G.c f2585) (G.d ldf.u0) (G.c lud.u1)
        have f2733 : G.Pos b y e := G.gpp (G.c f2613) (G.c f55) (G.d f1913) rue.v0 f104
        have f2735 : G.Pos b y f := G.gpp (G.c f2613) f56 (G.d f1913) ruf.v0 f104
        have f2768 : G.Pos w y e := G.gpp (G.c f2616) (G.c lew.u0) (G.c g1885) buew.v0 (G.c luw.u1)
        have f2769 : G.Pos y e f := G.gpq (G.d f2619) (G.d f1948) (G.d f2621) (G.c f2768) (G.d f2616)
        exact G.no7 mb (G.memR (G.memR my)) my (G.memR mu) md me mf
          ⟨(G.d f1856), f2100, f2206, f2207, g2008, (G.c f2613), (G.c f2624), f2733, f2735, rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, f1860, f1868, f1871, f1874, (G.d f2103), (G.d f2104), (G.d f2105), (G.d f2212), (G.d f2213), (G.d f2215), (G.d f2585), (G.d f2619), (G.d f2621), (G.d f2630), (G.d f2632), f2769, (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
      · exact h
    have f2388 : G.Pos (G.R (G.R d)) a (G.R (G.R y)) := G.gpp (G.d f1258) (G.c f1892) (G.c f1207) (G.d g2386) (G.c f1243)
    have g2401 : G.Pos a (G.R a) (G.R y) := by
      rcases G.gp ma (G.memR ma) (G.memR my) (rne01 na) (Dis.n01 disay) (Dis.n11 disay) with h | h
      · exact h
      · exfalso
        have f2545 : G.Pos a (G.R y) b := G.gpn (G.c f1913) h hab.t1 (G.d ta.t0) h1876
        have f2546 : G.Pos a (G.R y) u := G.gpn g1879 h cu.c2 (G.d ta.t0) h1876
        have f2547 : G.Pos a (G.R y) v := G.gpn g1882 h cv.c2 (G.d ta.t0) h1876
        have f2548 : G.Pos a (G.R y) w := G.gpn g1885 h cw.c2 (G.d ta.t0) h1876
        have f2551 : G.Pos a (G.R y) f := G.gpn g1900 h cf.d3 (G.d ta.t0) h1876
        exact G.no7 ma (G.memR my) mb mf mw mv mu
          ⟨f2545, f2551, f2548, f2547, f2546, (G.d f56), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g1990), (G.d f2292), (G.c f2276), (G.c f2271), (G.c f2315), (G.c f2280), (G.c f2275), (G.c f2277), (G.c f2272), (G.c g2269), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f2403 : G.Pos a (G.R u) (G.R y) := G.gpq (G.d f175) (G.d ta.t0) g2401 (G.d f2044) h1876
    have f2404 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn g2401 (G.c f2074) (G.d f175) (G.d f816) f2403
    have f2411 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm g2401 (G.c f2388) f1212 (G.d f816) f2404
    have f2449 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.d f2411) (G.c tb.t2) (G.c ta.t0) (G.c f2264) (G.c td.t2)
    have f2451 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.d f2411) (G.c te.t2) (G.c ta.t0) (G.d f2260) (G.c td.t2)
    have f2452 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.d f2411) (G.c tf.t2) (G.c ta.t0) (G.c f2267) (G.c td.t2)
    have g2476 : G.Pos a (G.R y) b := by
      rcases G.gp ma mb (G.memR my) (Dis.n00 disab) (Dis.n01 disay) (Dis.n01 disby) with h | h
      · exfalso
        have f2504 : G.Pos a u (G.R y) := G.gpq cu.c1 g2401 h cu.c2 hab.t1
        have f2505 : G.Pos a v (G.R y) := G.gpq cv.c1 g2401 h cv.c2 hab.t1
        have f2506 : G.Pos a w (G.R y) := G.gpq cw.c1 g2401 h cw.c2 hab.t1
        have f2509 : G.Pos a f (G.R y) := G.gpq (G.d f56) g2401 h cf.d3 hab.t1
        exact G.no7 ma mb mf mw mv mu (G.memR my)
          ⟨(G.d f56), cw.c1, cv.c1, cu.c1, h, lwf.u0, lvf.u0, luf.u0, f2509, lvw.u0, luw.u0, f2506, luv.u0, f2505, f2504, (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), g1990, (G.c rvw.u0), (G.c ruw.u0), f2292, (G.c ruv.u0), (G.d f2276), (G.d f2271), (G.c bvwf.u0), (G.c buwf.u0), (G.d f2315), (G.c buvf.u0), (G.d f2280), (G.d f2275), (G.c buvw.u0), (G.d f2277), (G.d f2272), (G.d g2269)⟩
      · exact h
    rcases G.gp ma mu (G.memR my) (Dis.n00 disau) (Dis.n01 disay) (Dis.n01 disuy) with h | h
    · exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
        ⟨f1258, (G.d f1427), f1410, f927, h, (G.c f1760), (G.d f1821), (G.c f1008), f2411, (G.d f1803), (G.c f1303), (G.c f2451), (G.c f1417), (G.c f2452), (G.c f2449), (G.c f1687), (G.c f1696), (G.c f1673), f2229, (G.c f1706), (G.c f1698), f2230, (G.c f1735), f2231, (G.d f2226), (G.d f1804), (G.c f1763), f2260, (G.c f1829), (G.d f2267), (G.d f2264), (G.c f1850), (G.d f2268), (G.d f2265), (G.d f2010)⟩
    · have f2487 : G.Pos a (G.R y) v := G.gpn cv.c2 h luv.u0 g2401 cu.c2
      have f2488 : G.Pos a (G.R y) w := G.gpn cw.c2 h luw.u0 g2401 cu.c2
      have f2491 : G.Pos a (G.R y) f := G.gpn cf.d3 h luf.u0 g2401 cu.c2
      exact G.no7 ma (G.memR my) mb mf mw mv mu
        ⟨g2476, f2491, f2488, f2487, h, (G.d f56), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g1990), (G.d f2292), (G.c f2276), (G.c f2271), (G.c f2315), (G.c f2280), (G.c f2275), (G.c f2277), (G.c f2272), (G.c g2269), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
  · have h11389 := h
    have f11390 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl h11389
    have f11391 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f11390
    have g11392 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR (G.memR mb)) (G.memR (G.memR my)) (Dis.n02 disab) (Dis.n02 disay) (Dis.n22 disby) with h | h
      · exact h
      · exfalso
        have f16190 : G.Pos (G.R a) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm h
        have f16191 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f151) h f1031 (G.d f11391) (G.d f899)
        have f16192 : G.Pos a b (G.R (G.R y)) := G.gpp hab.t1 h (G.c f915) f16191 f1031
        have f16193 : G.Pos a u (G.R (G.R y)) := G.gpp cu.c2 h f927 f16191 f1031
        have f16194 : G.Pos a v (G.R (G.R y)) := G.gpp cv.c2 h f929 f16191 f1031
        have f16195 : G.Pos a w (G.R (G.R y)) := G.gpp cw.c2 h f931 f16191 f1031
        have f16198 : G.Pos a f (G.R (G.R y)) := G.gpp cf.d3 h f934 f16191 f1031
        have f16210 : G.Pos (G.R (G.R y)) (G.R (G.R b)) b := G.gpq f1855 (G.d f16192) f1856 (G.c h) f1853
        have f16225 : G.Pos (G.R (G.R a)) (G.R y) (G.R b) := G.rotP rfl rfl rfl f16190
        have f16226 : G.Pos (G.R a) (G.R (G.R a)) y := G.gpp f151 f16190 f79 (G.d h11389) (G.d hab.t1)
        have f16242 : G.Pos (G.R a) b (G.R y) := G.gpm (G.d ta.t1) f79 f16190 f11390 f16226
        have f16243 : G.Pos y b a := G.gpq tb.t0 (G.c h11389) ta.t0 (G.c f16190) ta.t1
        have f16260 : G.Pos a y u := G.gpn f16193 h11389 cu.c2 (G.d f1853) f16191
        have f16261 : G.Pos a y v := G.gpn f16194 h11389 cv.c2 (G.d f1853) f16191
        have f16262 : G.Pos a y w := G.gpn f16195 h11389 cw.c2 (G.d f1853) f16191
        have f16265 : G.Pos a y f := G.gpn f16198 h11389 cf.d3 (G.d f1853) f16191
        have f16269 : G.Pos b (G.R (G.R y)) u := G.gpp (G.d f16210) (G.c cu.c1) (G.c f16192) cu.c3 (G.d f915)
        have f16270 : G.Pos b (G.R (G.R y)) v := G.gpp (G.d f16210) (G.c cv.c1) (G.c f16192) cv.c3 (G.d f915)
        have f16271 : G.Pos b (G.R (G.R y)) w := G.gpp (G.d f16210) (G.c cw.c1) (G.c f16192) cw.c3 (G.d f915)
        have f16275 : G.Pos b u y := G.gpq f16269 (G.c f16243) (G.d f1856) (G.c cu.c1) (G.c f16192)
        have f16276 : G.Pos b v y := G.gpq f16270 (G.c f16243) (G.d f1856) (G.c cv.c1) (G.c f16192)
        have f16277 : G.Pos b w y := G.gpq f16271 (G.c f16243) (G.d f1856) (G.c cw.c1) (G.c f16192)
        have f16278 : G.Pos u v (G.R (G.R y)) := G.gpm (G.d f16269) (G.d luv.u0) ruv.u0 (G.c f16193) (G.d cu.c1)
        have f16279 : G.Pos u w (G.R (G.R y)) := G.gpm (G.d f16269) (G.d luw.u0) ruw.u0 (G.c f16193) (G.d cu.c1)
        have f16282 : G.Pos u f (G.R (G.R y)) := G.gpm (G.d f16269) (G.d luf.u0) ruf.u0 (G.c f16193) (G.d cu.c1)
        have f16284 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f1859) (G.d f16260) f16278 (G.c f16193)
        have f16285 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f1859) (G.d f16260) f16279 (G.c f16193)
        have f16288 : G.Pos u y f := G.gpm (G.d luf.u0) (G.d f1859) (G.d f16260) f16282 (G.c f16193)
        have f16289 : G.Pos v w (G.R (G.R y)) := G.gpm (G.d f16270) (G.d lvw.u0) rvw.u0 (G.c f16194) (G.d cv.c1)
        have f16292 : G.Pos v f (G.R (G.R y)) := G.gpm (G.d f16270) (G.d lvf.u0) rvf.u0 (G.c f16194) (G.d cv.c1)
        have f16294 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f1862) (G.d f16261) f16289 (G.c f16194)
        have f16297 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.d f1862) (G.d f16261) f16292 (G.c f16194)
        have f16300 : G.Pos w f (G.R (G.R y)) := G.gpm (G.d f16271) (G.d lwf.u0) rwf.u0 (G.c f16195) (G.d cw.c1)
        have f16304 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.d f1865) (G.d f16262) f16300 (G.c f16195)
        have f16376 : G.Pos (G.R (G.R a)) b (G.R y) := G.gpp (G.c f79) f16225 (G.c f80) (G.d f11390) (G.d f68)
        have f16481 : G.Pos b (G.R y) f := G.gpp (G.c f16242) f133 (G.c f16376) cf.d1 (G.d f79)
        have f16484 : G.Pos b f y := G.gpm (G.d f16190) f16481 cf.d1 (G.d tb.t0) (G.c f16242)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.d f16243), f16265, f16262, f16261, f16260, (G.d f56), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f16484), (G.d f16277), (G.d f16276), (G.d f16275), (G.c f16304), (G.c f16297), (G.c f16288), (G.c f16294), (G.c f16285), (G.c f16284), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f11393 : G.Pos (G.R a) b y := G.rotP rfl (G.cube b).symm (G.cube y).symm g11392
    have f11397 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1207) g11392 (G.d f11391) (G.c f1008) (G.d f899)
    have f11398 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1327) g11392 (G.d f11391) (G.c f1303) (G.d f899)
    have f11399 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpq (G.d f1449) g11392 (G.d f11391) (G.c f1417) (G.d f899)
    have f11400 : G.Pos (G.R (G.R a)) (G.R b) (G.R y) := G.rotP rfl rfl rfl f11393
    have f11406 : G.Pos (G.R a) f y := G.gpq (G.d cf.d3) f11393 (G.d h11389) (G.c cf.d1) (G.d hab.t1)
    have f11407 : G.Pos (G.R (G.R a)) (G.R u) (G.R y) := G.gpq (G.d f89) f11400 (G.d f11390) (G.d f258) (G.d f68)
    have f11408 : G.Pos (G.R (G.R a)) (G.R v) (G.R y) := G.gpq (G.d f92) f11400 (G.d f11390) (G.d f260) (G.d f68)
    have f11409 : G.Pos (G.R (G.R a)) (G.R w) (G.R y) := G.gpq (G.d f97) f11400 (G.d f11390) (G.c f137) (G.d f68)
    have g11413 : G.Pos a y (G.R u) := by
      rcases G.gp ma (G.memR mu) my (Dis.n01 disau) (Dis.n00 disay) (Dis.n10 disuy) with h | h
      · exfalso
        have f15592 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f151) (G.c f905) h11389 (G.d f175)
        have f15593 : G.Pos a y b := G.gpn (G.d f104) h11389 hab.t1 h (G.d f175)
        have f15596 : G.Pos a y u := G.gpn f201 h11389 cu.c2 h (G.d f175)
        have f15598 : G.Pos a y v := G.gpn luv.u1 h11389 cv.c2 h (G.d f175)
        have f15601 : G.Pos a y w := G.gpn luw.u1 h11389 cw.c2 h (G.d f175)
        have f15610 : G.Pos a y f := G.gpn luf.u1 h11389 cf.d3 h (G.d f175)
        have f15613 : G.Pos a (G.R u) (G.R (G.R y)) := G.gpp (G.c f905) (G.d f1853) h (G.d f11391) f15592
        have f15614 : G.Pos a (G.R y) (G.R u) := G.gpn h (G.d f816) f15613 (G.d ta.t0) (G.d f1853)
        have f15615 : G.Pos (G.R u) (G.R (G.R a)) y := G.gpn (G.d tu.t1) (G.d f905) (G.c h) (G.c f11407) (G.d f15614)
        have f15617 : G.Pos y b (G.R u) := G.gpq tb.t0 (G.d h) tu.t1 (G.c f15593) ta.t0
        have f15669 : G.Pos (G.R (G.R a)) y (G.R a) := G.gpp (G.c f15592) (G.d f89) (G.c f15615) (G.c f151) f905
        have f15670 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f15592) (G.c f176) f15669 (G.d f1034) (G.c f151)
        have f15671 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f15592) (G.c f157) f15669 (G.d f1036) (G.c f151)
        have f15676 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f15592) (G.d f114) (G.c f15615) (G.d f1032) f905
        have f15678 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f15592) (G.d f914) (G.c f15615) (G.d f1033) f905
        have f15733 : G.Pos b u y := G.gpq f1104 (G.d f15593) (G.d f15676) (G.c cu.c1) (G.c f1032)
        have f15735 : G.Pos b v y := G.gpq f1105 (G.d f15593) (G.d f15676) (G.c cv.c1) (G.c f1032)
        have f15737 : G.Pos b w y := G.gpq f1106 (G.d f15593) (G.d f15676) (G.c cw.c1) (G.c f1032)
        have f15745 : G.Pos b f y := G.gpq ruf.v0 (G.d f15593) (G.c f15617) f56 f104
        have f15797 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f15678) (G.d f15596) f1118 (G.c f1033)
        have f15798 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f15678) (G.d f15596) f1119 (G.c f1033)
        have f15801 : G.Pos u y f := G.gpm (G.d luf.u0) (G.d f15678) (G.d f15596) (G.c f1111) (G.c f1033)
        have f15804 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f15670) (G.d f15598) f1130 (G.c f1034)
        have f15807 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.d f15670) (G.d f15598) (G.c f1114) (G.c f1034)
        have f15820 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.d f15671) (G.d f15601) (G.c f1115) (G.c f1036)
        exact G.no7 ma my mb mf mw mv mu
          ⟨f15593, f15610, f15601, f15598, f15596, (G.d f56), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f15745), (G.d f15737), (G.d f15735), (G.d f15733), (G.c f15820), (G.c f15807), (G.c f15801), (G.c f15804), (G.c f15798), (G.c f15797), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11414 : G.Pos (G.R a) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl g11413
    have f11415 : G.Pos (G.R (G.R a)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f11414
    have g11416 : G.Pos a y (G.R v) := by
      rcases G.gp ma (G.memR mv) my (Dis.n01 disav) (Dis.n00 disay) (Dis.n10 disvy) with h | h
      · exfalso
        have f14996 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f151) (G.c f906) h11389 (G.d f177)
        have f14997 : G.Pos a y b := G.gpn (G.d f105) h11389 hab.t1 h (G.d f177)
        have f15000 : G.Pos a y u := G.gpn f202 h11389 cu.c2 h (G.d f177)
        have f15002 : G.Pos a y v := G.gpn (G.d f20) h11389 cv.c2 h (G.d f177)
        have f15004 : G.Pos a y w := G.gpn lvw.u1 h11389 cw.c2 h (G.d f177)
        have f15013 : G.Pos a y f := G.gpn lvf.u1 h11389 cf.d3 h (G.d f177)
        have f15016 : G.Pos a (G.R v) (G.R (G.R y)) := G.gpp (G.c f906) (G.d f1853) h (G.d f11391) f14996
        have f15017 : G.Pos a (G.R y) (G.R v) := G.gpn h (G.d f816) f15016 (G.d ta.t0) (G.d f1853)
        have f15018 : G.Pos (G.R v) (G.R (G.R a)) y := G.gpn (G.d tv.t1) (G.d f906) (G.c h) (G.c f11408) (G.d f15017)
        have f15020 : G.Pos y b (G.R v) := G.gpq tb.t0 (G.d h) tv.t1 (G.c f14997) ta.t0
        have f15071 : G.Pos (G.R (G.R a)) y (G.R a) := G.gpp (G.c f14996) (G.d f92) (G.c f15018) (G.c f151) f906
        have f15072 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f14996) (G.c f157) f15071 (G.d f1036) (G.c f151)
        have f15077 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f14996) (G.d f115) (G.c f15018) (G.d f1032) f906
        have f15079 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f14996) (G.c f230) (G.c f15018) (G.d f1033) f906
        have f15081 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f14996) (G.c f252) (G.c f15018) (G.d f1034) f906
        have f15132 : G.Pos b u y := G.gpq f1104 (G.d f14997) (G.d f15077) (G.c cu.c1) (G.c f1032)
        have f15134 : G.Pos b v y := G.gpq f1105 (G.d f14997) (G.d f15077) (G.c cv.c1) (G.c f1032)
        have f15136 : G.Pos b w y := G.gpq f1106 (G.d f14997) (G.d f15077) (G.c cw.c1) (G.c f1032)
        have f15144 : G.Pos b f y := G.gpq rvf.v0 (G.d f14997) (G.c f15020) f56 f105
        have f15196 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f15079) (G.d f15000) f1118 (G.c f1033)
        have f15197 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f15079) (G.d f15000) f1119 (G.c f1033)
        have f15200 : G.Pos u y f := G.gpm (G.d luf.u0) (G.d f15079) (G.d f15000) (G.c f1111) (G.c f1033)
        have f15204 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f15081) (G.d f15002) f1130 (G.c f1034)
        have f15207 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.d f15081) (G.d f15002) (G.c f1114) (G.c f1034)
        have f15211 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.d f15072) (G.d f15004) (G.c f1115) (G.c f1036)
        exact G.no7 ma my mb mf mw mv mu
          ⟨f14997, f15013, f15004, f15002, f15000, (G.d f56), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f15144), (G.d f15136), (G.d f15134), (G.d f15132), (G.c f15211), (G.c f15207), (G.c f15200), (G.c f15204), (G.c f15197), (G.c f15196), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11417 : G.Pos (G.R a) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl g11416
    have f11418 : G.Pos (G.R (G.R a)) (G.R (G.R y)) v := G.rotP rfl rfl (G.cube v).symm f11417
    have g11419 : G.Pos a y (G.R w) := by
      rcases G.gp ma (G.memR mw) my (Dis.n01 disaw) (Dis.n00 disay) (Dis.n10 diswy) with h | h
      · exfalso
        have f14424 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f151) (G.c f907) h11389 (G.d f178)
        have f14425 : G.Pos a y b := G.gpn (G.d f82) h11389 hab.t1 h (G.d f178)
        have f14428 : G.Pos a y u := G.gpn f203 h11389 cu.c2 h (G.d f178)
        have f14430 : G.Pos a y v := G.gpn f206 h11389 cv.c2 h (G.d f178)
        have f14432 : G.Pos a y w := G.gpn (G.d f24) h11389 cw.c2 h (G.d f178)
        have f14440 : G.Pos a y f := G.gpn lwf.u1 h11389 cf.d3 h (G.d f178)
        have f14443 : G.Pos a (G.R w) (G.R (G.R y)) := G.gpp (G.c f907) (G.d f1853) h (G.d f11391) f14424
        have f14444 : G.Pos a (G.R y) (G.R w) := G.gpn h (G.d f816) f14443 (G.d ta.t0) (G.d f1853)
        have f14445 : G.Pos (G.R w) (G.R (G.R a)) y := G.gpn (G.d tw.t1) (G.d f907) (G.c h) (G.c f11409) (G.d f14444)
        have f14447 : G.Pos y b (G.R w) := G.gpq tb.t0 (G.d h) tw.t1 (G.c f14425) ta.t0
        have f14502 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f14424) (G.d f131) (G.c f14445) (G.d f1032) f907
        have f14504 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f14424) (G.c f453) (G.c f14445) (G.d f1033) f907
        have f14506 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f14424) (G.c f457) (G.c f14445) (G.d f1034) f907
        have f14508 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f14424) (G.c f458) (G.c f14445) (G.d f1036) f907
        have f14553 : G.Pos b u y := G.gpq f1104 (G.d f14425) (G.d f14502) (G.c cu.c1) (G.c f1032)
        have f14555 : G.Pos b v y := G.gpq f1105 (G.d f14425) (G.d f14502) (G.c cv.c1) (G.c f1032)
        have f14557 : G.Pos b w y := G.gpq f1106 (G.d f14425) (G.d f14502) (G.c cw.c1) (G.c f1032)
        have f14563 : G.Pos b f y := G.gpq rwf.v0 (G.d f14425) (G.c f14447) f56 f82
        have f14603 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f14504) (G.d f14428) f1118 (G.c f1033)
        have f14604 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f14504) (G.d f14428) f1119 (G.c f1033)
        have f14607 : G.Pos u y f := G.gpm (G.d luf.u0) (G.d f14504) (G.d f14428) (G.c f1111) (G.c f1033)
        have f14614 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f14506) (G.d f14430) f1130 (G.c f1034)
        have f14617 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.d f14506) (G.d f14430) (G.c f1114) (G.c f1034)
        have f14624 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.d f14508) (G.d f14432) (G.c f1115) (G.c f1036)
        exact G.no7 ma my mb mf mw mv mu
          ⟨f14425, f14440, f14432, f14430, f14428, (G.d f56), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f14563), (G.d f14557), (G.d f14555), (G.d f14553), (G.c f14624), (G.c f14617), (G.c f14607), (G.c f14614), (G.c f14604), (G.c f14603), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11420 : G.Pos (G.R a) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl g11419
    have f11421 : G.Pos (G.R (G.R a)) (G.R (G.R y)) w := G.rotP rfl rfl (G.cube w).symm f11420
    have g11422 : G.Pos b y (G.R u) := by
      rcases G.gp mb (G.memR mu) my (Dis.n01 disbu) (Dis.n00 disby) (Dis.n10 disuy) with h | h
      · exfalso
        have f13969 : G.Pos b a y := G.gpm h (G.c hab.t1) f104 (G.c f11393) (G.d f102)
        have f13973 : G.Pos b u y := G.gpq f116 f13969 h (G.c cu.c1) f104
        have f13975 : G.Pos b v y := G.gpq ruv.v0 f13969 h (G.c cv.c1) f104
        have f13978 : G.Pos b w y := G.gpq ruw.v0 f13969 h (G.c cw.c1) f104
        have f13987 : G.Pos b f y := G.gpq ruf.v0 f13969 h f56 f104
        have f14046 : G.Pos a y u := G.gpp (G.c f13969) cu.c2 h11389 cu.c1 hab.t1
        have f14047 : G.Pos a y v := G.gpp (G.c f13969) cv.c2 h11389 cv.c1 hab.t1
        have f14048 : G.Pos a y w := G.gpp (G.c f13969) cw.c2 h11389 cw.c1 hab.t1
        have f14051 : G.Pos a y f := G.gpp (G.c f13969) cf.d3 h11389 (G.d f56) hab.t1
        have f14086 : G.Pos u y v := G.gpq (G.d f14046) ruv.u0 (G.d luv.u0) (G.c f13973) (G.d cu.c1)
        have f14087 : G.Pos u y w := G.gpq (G.d f14046) ruw.u0 (G.d luw.u0) (G.c f13973) (G.d cu.c1)
        have f14090 : G.Pos u y f := G.gpq (G.d f14046) ruf.u0 (G.d luf.u0) (G.c f13973) (G.d cu.c1)
        have f14095 : G.Pos v y w := G.gpq (G.d f14047) rvw.u0 (G.d lvw.u0) (G.c f13975) (G.d cv.c1)
        have f14098 : G.Pos v y f := G.gpq (G.d f14047) rvf.u0 (G.d lvf.u0) (G.c f13975) (G.d cv.c1)
        have f14117 : G.Pos w y f := G.gpq (G.d f14048) rwf.u0 (G.d lwf.u0) (G.c f13978) (G.d cw.c1)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.c f13969), f14051, f14048, f14047, f14046, (G.d f56), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f13987), (G.d f13978), (G.d f13975), (G.d f13973), (G.c f14117), (G.c f14098), (G.c f14090), (G.c f14095), (G.c f14087), (G.c f14086), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11423 : G.Pos (G.R b) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl g11422
    have f11430 : G.Pos (G.R (G.R b)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f11423
    have f11440 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1243) (G.d f11430) (G.d f11415) (G.c f1673) (G.d f1238)
    have f11441 : G.Pos u (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1331) (G.d f11430) (G.d f11415) (G.c f1698) (G.d f1238)
    have f11442 : G.Pos u (G.R (G.R f)) (G.R (G.R y)) := G.gpq (G.d f1490) (G.d f11430) (G.d f11415) (G.c f1735) (G.d f1238)
    have g11464 : G.Pos b y (G.R w) := by
      rcases G.gp mb (G.memR mw) my (Dis.n01 disbw) (Dis.n00 disby) (Dis.n10 diswy) with h | h
      · exfalso
        have f13520 : G.Pos b a y := G.gpm h (G.c hab.t1) f82 (G.c f11393) f106
        have f13524 : G.Pos b u y := G.gpq (G.c ruw.u1) f13520 h (G.c cu.c1) f82
        have f13526 : G.Pos b v y := G.gpq (G.c rvw.u1) f13520 h (G.c cv.c1) f82
        have f13528 : G.Pos b w y := G.gpq f95 f13520 h (G.c cw.c1) f82
        have f13534 : G.Pos b f y := G.gpq rwf.v0 f13520 h f56 f82
        have f13593 : G.Pos a y u := G.gpp (G.c f13520) cu.c2 h11389 cu.c1 hab.t1
        have f13594 : G.Pos a y v := G.gpp (G.c f13520) cv.c2 h11389 cv.c1 hab.t1
        have f13595 : G.Pos a y w := G.gpp (G.c f13520) cw.c2 h11389 cw.c1 hab.t1
        have f13598 : G.Pos a y f := G.gpp (G.c f13520) cf.d3 h11389 (G.d f56) hab.t1
        have f13639 : G.Pos u y v := G.gpq (G.d f13593) ruv.u0 (G.d luv.u0) (G.c f13524) (G.d cu.c1)
        have f13640 : G.Pos u y w := G.gpq (G.d f13593) ruw.u0 (G.d luw.u0) (G.c f13524) (G.d cu.c1)
        have f13643 : G.Pos u y f := G.gpq (G.d f13593) ruf.u0 (G.d luf.u0) (G.c f13524) (G.d cu.c1)
        have f13653 : G.Pos v y w := G.gpq (G.d f13594) rvw.u0 (G.d lvw.u0) (G.c f13526) (G.d cv.c1)
        have f13656 : G.Pos v y f := G.gpq (G.d f13594) rvf.u0 (G.d lvf.u0) (G.c f13526) (G.d cv.c1)
        have f13668 : G.Pos w y f := G.gpq (G.d f13595) rwf.u0 (G.d lwf.u0) (G.c f13528) (G.d cw.c1)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.c f13520), f13598, f13595, f13594, f13593, (G.d f56), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f13534), (G.d f13528), (G.d f13526), (G.d f13524), (G.c f13668), (G.c f13656), (G.c f13643), (G.c f13653), (G.c f13640), (G.c f13639), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11465 : G.Pos (G.R b) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl g11464
    have f11472 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.rotP rfl rfl (G.cube w).symm f11465
    have f11484 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c g11392) f1814 f11472 f1008 (G.d f931)
    have f11485 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c g11392) f1834 f11472 f1303 (G.d f931)
    have f11496 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpp (G.c f1763) (G.c f11397) (G.d f1760) (G.d f11484) (G.d f1008)
    have f11497 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp (G.c f1829) (G.c f11397) f1821 (G.d f11484) (G.d f1008)
    have f11499 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp (G.c f1850) (G.c f11398) f1803 (G.d f11485) (G.d f1303)
    have g11500 : G.Pos b y f := by
      rcases G.gp mb mf my (Dis.n00 disbf) (Dis.n00 disby) (Dis.n00 disfy) with h | h
      · exfalso
        have f13056 : G.Pos b a y := G.gpm h (G.c hab.t1) f56 (G.c f11393) cf.d1
        have f13060 : G.Pos b u y := G.gpq (G.c ruf.u0) f13056 h (G.c cu.c1) f56
        have f13062 : G.Pos b v y := G.gpq (G.c rvf.u0) f13056 h (G.c cv.c1) f56
        have f13064 : G.Pos b w y := G.gpq (G.c rwf.u0) f13056 h (G.c cw.c1) f56
        have f13073 : G.Pos f a y := G.gpn (G.c f11406) (G.c f56) (G.c h) (G.c cf.d3) (G.d cf.d1)
        have f13077 : G.Pos f u y := G.gpp (G.c luf.u0) (G.c h) (G.d ruf.u0) f13073 (G.c f56)
        have f13079 : G.Pos f v y := G.gpp (G.c lvf.u0) (G.c h) (G.d rvf.u0) f13073 (G.c f56)
        have f13081 : G.Pos f w y := G.gpp (G.c lwf.u0) (G.c h) (G.d rwf.u0) f13073 (G.c f56)
        have f13125 : G.Pos a y u := G.gpp (G.c f13056) cu.c2 h11389 cu.c1 hab.t1
        have f13126 : G.Pos a y v := G.gpp (G.c f13056) cv.c2 h11389 cv.c1 hab.t1
        have f13127 : G.Pos a y w := G.gpp (G.c f13056) cw.c2 h11389 cw.c1 hab.t1
        have f13159 : G.Pos u y v := G.gpq (G.d f13125) ruv.u0 (G.d luv.u0) (G.c f13060) (G.d cu.c1)
        have f13160 : G.Pos u y w := G.gpq (G.d f13125) ruw.u0 (G.d luw.u0) (G.c f13060) (G.d cu.c1)
        have f13189 : G.Pos v y w := G.gpq (G.d f13126) rvw.u0 (G.d lvw.u0) (G.c f13062) (G.d cv.c1)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.c f13056), (G.c f13073), f13127, f13126, f13125, (G.d f56), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d h), (G.d f13064), (G.d f13062), (G.d f13060), (G.d f13081), (G.d f13079), (G.d f13077), (G.c f13189), (G.c f13160), (G.c f13159), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11501 : G.Pos (G.R b) (G.R y) (G.R f) := G.rotP rfl rfl rfl g11500
    have f11502 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.rotP rfl rfl rfl f11501
    have g11503 : G.Pos b f (G.R (G.R y)) := by
      rcases G.gp mb mf (G.memR (G.memR my)) (Dis.n00 disbf) (Dis.n02 disby) (Dis.n02 disfy) with h | h
      · exact h
      · exfalso
        have f12594 : G.Pos (G.R b) y (G.R f) := G.rotP rfl (G.cube y).symm rfl h
        have f12595 : G.Pos b (G.R (G.R y)) (G.R a) := G.gpp (G.d f1856) cf.d1 h (G.c f11393) g11500
        have f12608 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl f12594
        have f12622 : G.Pos (G.R a) a (G.R (G.R y)) := G.gpp (G.d hab.t1) (G.d f1854) (G.d h11389) (G.d f12595) f11393
        have f12693 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpp (G.d f818) f1417 f12608 (G.c g11392) f11502
        have f12697 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f818) f1829 f12608 f11484 f11502
        have f12698 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f818) f1850 f12608 f11485 f11502
        have f12700 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpq (G.d f12608) (G.c f11399) (G.d f1417) (G.d f836) (G.d f11502)
        have f12704 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpq (G.d f12608) (G.c f11497) (G.d f1829) (G.d f836) (G.d f11502)
        have f12705 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpq (G.d f12608) (G.c f11499) (G.d f1850) (G.d f836) (G.d f11502)
        have f12788 : G.Pos a (G.R a) (G.R y) := G.gpm (G.d ta.t0) (G.c f12622) h11389 (G.d f816) (G.d f1853)
        have f12901 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq f1212 (G.d f12693) f12788 (G.c f1008) f1031
        have f12903 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq f1456 (G.d f12693) f12788 (G.c f1303) f1031
        have f12975 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1763) (G.c f12901) (G.d f1760) (G.d f12697) (G.d f1008)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my) (G.memR (G.memR my))
          ⟨(G.c f1760), (G.d f1821), (G.c f1008), f12901, f11397, (G.d f1803), (G.c f1303), f12903, f11398, (G.c f1417), (G.d f12700), f11399, (G.d f12693), g11392, (G.d f816), (G.d f1804), (G.c f1763), f12975, f11496, (G.c f1829), (G.d f12704), f11497, (G.d f12697), (G.d f11484), (G.d f830), (G.c f1850), (G.d f12705), f11499, (G.d f12698), (G.d f11485), (G.d f833), (G.d f12608), (G.d f11502), (G.d f836), (G.d f818)⟩
    have g11506 : G.Pos b y (G.R f) := by
      rcases G.gp mb (G.memR mf) my (Dis.n01 disbf) (Dis.n00 disby) (Dis.n10 disfy) with h | h
      · exfalso
        have f12163 : G.Pos (G.R b) (G.R (G.R f)) (G.R y) := G.rotP rfl rfl rfl h
        have f12164 : G.Pos b a y := G.gpm h (G.c hab.t1) f83 (G.c f11393) f111
        have f12192 : G.Pos (G.R (G.R b)) f (G.R (G.R y)) := G.rotP rfl (G.cube f).symm rfl f12163
        have f12221 : G.Pos a y u := G.gpp (G.c f12164) cu.c2 h11389 cu.c1 hab.t1
        have f12226 : G.Pos a y f := G.gpp (G.c f12164) cf.d3 h11389 (G.d f56) hab.t1
        have f12394 : G.Pos f (G.R (G.R y)) a := G.gpp (G.c f12192) (G.c f56) (G.c g11503) (G.c f934) (G.c f963)
        have f12522 : G.Pos a u (G.R (G.R y)) := G.gpm (G.d f12394) f12221 luf.u0 (G.d f1853) f12226
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨f1258, (G.d f1427), f1410, f927, f12522, (G.c f1760), (G.d f1821), (G.c f1008), f11397, (G.d f1803), (G.c f1303), f11398, (G.c f1417), f11399, g11392, (G.c f1687), (G.c f1696), (G.c f1673), f11440, (G.c f1706), (G.c f1698), f11441, (G.c f1735), f11442, (G.d f11430), (G.d f1804), (G.c f1763), f11496, (G.c f1829), f11497, (G.d f11484), (G.c f1850), f11499, (G.d f11485), (G.d f11502)⟩
      · exact h
    have f11507 : G.Pos (G.R b) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl g11506
    have f11508 : G.Pos b y (G.R b) := G.gpp (G.c f11393) (G.d f886) g11506 hab.t2 f111
    have f11518 : G.Pos (G.R (G.R b)) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm f11507
    have f11529 : G.Pos b (G.R b) (G.R (G.R y)) := G.gpm g11503 f11508 cf.d2 (G.d f1856) g11500
    have f11538 : G.Pos (G.R (G.R b)) (G.R (G.R y)) b := G.gpp (G.c g11392) (G.d f963) f11518 f915 (G.d f934)
    have f11556 : G.Pos b (G.R (G.R a)) (G.R (G.R y)) := G.gpq (G.d f80) (G.d f11538) f11529 (G.d f1088) (G.d f842)
    have g11809 : G.Pos u (G.R (G.R y)) v := by
      rcases G.gp mu mv (G.memR (G.memR my)) (Dis.n00 disuv) (Dis.n02 disuy) (Dis.n02 disvy) with h | h
      · exfalso
        have f12099 : G.Pos u (G.R (G.R y)) a := G.gpm (G.c f1033) h (G.d f11415) (G.d luv.u0) f1118
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨f1258, (G.d f1427), f1410, f927, (G.d f12099), (G.c f1760), (G.d f1821), (G.c f1008), f11397, (G.d f1803), (G.c f1303), f11398, (G.c f1417), f11399, g11392, (G.c f1687), (G.c f1696), (G.c f1673), f11440, (G.c f1706), (G.c f1698), f11441, (G.c f1735), f11442, (G.d f11430), (G.d f1804), (G.c f1763), f11496, (G.c f1829), f11497, (G.d f11484), (G.c f1850), f11499, (G.d f11485), (G.d f11502)⟩
      · exact h
    have f11811 : G.Pos u (G.R (G.R y)) b := G.gpn (G.d f1104) g11809 ruv.u0 (G.d f11415) f1118
    have f11812 : G.Pos u (G.R (G.R y)) w := G.gpn f1119 g11809 buvw.u0 (G.d f11415) f1118
    have f11815 : G.Pos u (G.R (G.R y)) f := G.gpn (G.c f1111) g11809 buvf.u0 (G.d f11415) f1118
    have f11816 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d ruv.u0) (G.d f11418) (G.d g11809) (G.d f1105) (G.c f1118)
    have f11817 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d buvw.u0) (G.d f11418) (G.d g11809) f1130 (G.c f1118)
    have f11820 : G.Pos v (G.R (G.R y)) f := G.gpm (G.d buvf.u0) (G.d f11418) (G.d g11809) (G.c f1114) (G.c f1118)
    have f11832 : G.Pos b w (G.R (G.R y)) := G.gpq f1106 (G.d f11811) f11556 (G.c ruw.u0) f1104
    have f11855 : G.Pos w (G.R (G.R y)) f := G.gpm (G.d buwf.u0) (G.d f11421) (G.d f11812) (G.c f1115) (G.c f1119)
    have g11941 : G.Pos a (G.R a) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR ma) (G.memR (G.memR my)) (rne01 na) (Dis.n02 disay) (Dis.n12 disay) with h | h
      · exact h
      · exfalso
        have f12058 : G.Pos a (G.R (G.R y)) b := G.gpn f1032 h hab.t1 (G.d f11391) (G.d f151)
        have f12059 : G.Pos a (G.R (G.R y)) u := G.gpn f1033 h cu.c2 (G.d f11391) (G.d f151)
        have f12060 : G.Pos a (G.R (G.R y)) v := G.gpn f1034 h cv.c2 (G.d f11391) (G.d f151)
        have f12061 : G.Pos a (G.R (G.R y)) w := G.gpn f1036 h cw.c2 (G.d f11391) (G.d f151)
        have f12064 : G.Pos a (G.R (G.R y)) f := G.gpn f1040 h cf.d3 (G.d f11391) (G.d f151)
        exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
          ⟨f12058, f12064, f12061, f12060, f12059, (G.d f56), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g11503), (G.d f11832), (G.c f11816), (G.c f11811), (G.c f11855), (G.c f11820), (G.c f11815), (G.c f11817), (G.c f11812), (G.c g11809), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have g11989 : G.Pos a (G.R (G.R y)) b := by
      rcases G.gp ma mb (G.memR (G.memR my)) (Dis.n00 disab) (Dis.n02 disay) (Dis.n02 disby) with h | h
      · exfalso
        have f12017 : G.Pos a u (G.R (G.R y)) := G.gpq cu.c1 g11941 h cu.c2 hab.t1
        have f12018 : G.Pos a v (G.R (G.R y)) := G.gpq cv.c1 g11941 h cv.c2 hab.t1
        have f12019 : G.Pos a w (G.R (G.R y)) := G.gpq cw.c1 g11941 h cw.c2 hab.t1
        have f12022 : G.Pos a f (G.R (G.R y)) := G.gpq (G.d f56) g11941 h cf.d3 hab.t1
        exact G.no7 ma mb mf mw mv mu (G.memR (G.memR my))
          ⟨(G.d f56), cw.c1, cv.c1, cu.c1, h, lwf.u0, lvf.u0, luf.u0, f12022, lvw.u0, luw.u0, f12019, luv.u0, f12018, f12017, (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), g11503, (G.c rvw.u0), (G.c ruw.u0), f11832, (G.c ruv.u0), (G.d f11816), (G.d f11811), (G.c bvwf.u0), (G.c buwf.u0), (G.d f11855), (G.c buvf.u0), (G.d f11820), (G.d f11815), (G.c buvw.u0), (G.d f11817), (G.d f11812), (G.d g11809)⟩
      · exact h
    rcases G.gp ma mu (G.memR (G.memR my)) (Dis.n00 disau) (Dis.n02 disay) (Dis.n02 disuy) with h | h
    · exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
        ⟨f1258, (G.d f1427), f1410, f927, h, (G.c f1760), (G.d f1821), (G.c f1008), f11397, (G.d f1803), (G.c f1303), f11398, (G.c f1417), f11399, g11392, (G.c f1687), (G.c f1696), (G.c f1673), f11440, (G.c f1706), (G.c f1698), f11441, (G.c f1735), f11442, (G.d f11430), (G.d f1804), (G.c f1763), f11496, (G.c f1829), f11497, (G.d f11484), (G.c f1850), f11499, (G.d f11485), (G.d f11502)⟩
    · have f12000 : G.Pos a (G.R (G.R y)) v := G.gpn cv.c2 h luv.u0 g11941 cu.c2
      have f12001 : G.Pos a (G.R (G.R y)) w := G.gpn cw.c2 h luw.u0 g11941 cu.c2
      have f12004 : G.Pos a (G.R (G.R y)) f := G.gpn cf.d3 h luf.u0 g11941 cu.c2
      exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
        ⟨g11989, f12004, f12001, f12000, h, (G.d f56), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g11503), (G.d f11832), (G.c f11816), (G.c f11811), (G.c f11855), (G.c f11820), (G.c f11815), (G.c f11817), (G.c f11812), (G.c g11809), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩

end ErdosSzekeres.CapOrbit
