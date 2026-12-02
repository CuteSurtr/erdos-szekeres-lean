import CapTreeBase

/-!
# Case trees (generated)

The tree was found by a search program; every step below is an explicit term checked by the kernel.
-/

set_option maxRecDepth 4000

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Two hull orbits, three orbits in each cap in hull order CCDCDD, and an orbit containing all eight force a convex heptagon. Case tree with 42 leaves. -/
theorem par33_CCDCDD (G : HullGeo Pt) {a b u v w d e f y : Pt}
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
    (luv : Sup G.toGeo a v u)
    (ruv : Sup G.toGeo u b v)
    (quv : Hx G.toGeo u v)
    (buvd : Sup G.toGeo u d v)
    (buvw : Sup G.toGeo u w v)
    (buve : Sup G.toGeo u e v)
    (buvf : Sup G.toGeo u f v)
    (lud : Sup G.toGeo a d u)
    (rud : Sup G.toGeo u b d)
    (qud : Hx G.toGeo u d)
    (budw : Sup G.toGeo u w d)
    (bude : Sup G.toGeo u e d)
    (budf : Sup G.toGeo u f d)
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
    (lvd : Sup G.toGeo a d v)
    (rvd : Sup G.toGeo v b d)
    (qvd : Hx G.toGeo v d)
    (bvdw : Sup G.toGeo v w d)
    (lvw : Sup G.toGeo a w v)
    (rvw : Sup G.toGeo v b w)
    (qvw : Hx G.toGeo v w)
    (bvwe : Sup G.toGeo v e w)
    (bvwf : Sup G.toGeo v f w)
    (lve : Sup G.toGeo a e v)
    (rve : Sup G.toGeo v b e)
    (qve : Hx G.toGeo v e)
    (lvf : Sup G.toGeo a f v)
    (rvf : Sup G.toGeo v b f)
    (qvf : Hx G.toGeo v f)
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
    (lwe : Sup G.toGeo a e w)
    (rwe : Sup G.toGeo w b e)
    (qwe : Hx G.toGeo w e)
    (bwef : Sup G.toGeo w f e)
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
  have f4 : G.Pos a d G.O := G.gpq ldw.u0 (G.c na) f3 cd.d3 cw.c2
  have f5 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f6 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f7 : G.Pos (G.R a) G.O f := G.gpp (G.d na) (G.c cf.d1) (G.d hab.o2) (G.d cf.d3) (G.d hab.t1)
  have f8 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c lud.v0) f5 (G.d cu.c2) (G.d cd.d3)
  have f9 : G.Pos (G.R a) G.O v := G.gpp (G.d na) (G.c lvd.v0) f5 (G.d cv.c2) (G.d cd.d3)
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
  have f26 : G.Pos w (G.R a) (G.R w) := G.gpp luw.v1 (G.c nw) (G.d f10) quw.t2 (G.c quw.o2)
  have f27 : G.Pos w (G.R w) u := G.gpq quw.t2 (G.d quw.o1) (G.c quw.t1) (G.c nw) (G.c quw.o2)
  have f28 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f29 : G.Pos d (G.R d) a := G.gpq qud.t2 (G.c f4) (G.c lud.u1) (G.c nd) (G.c qud.o2)
  have f31 : G.Pos d (G.R a) (G.R d) := G.gpp lud.v1 (G.c nd) (G.d f5) qud.t2 (G.c qud.o2)
  have f32 : G.Pos d (G.R d) b := G.gpq qdw.t2 (G.c f15) (G.c rdw.u1) (G.c nd) (G.c qdw.o2)
  have f33 : G.Pos d (G.R d) e := G.gpp (G.c nd) (G.c rde.u0) f32 (G.d qde.o1) (G.c f15)
  have f34 : G.Pos d (G.R d) f := G.gpp (G.c nd) (G.c rdf.u0) f32 (G.d qdf.o1) (G.c f15)
  have f36 : G.Pos d (G.R d) w := G.gpq qdw.t2 (G.d qdw.o1) (G.c qdw.t1) (G.c nd) (G.c qdw.o2)
  have f37 : G.Pos G.O (G.R e) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl ne
  have f38 : G.Pos e (G.R e) a := G.gpq que.t2 (G.d f11) (G.c lue.u1) (G.c ne) (G.c que.o2)
  have f40 : G.Pos e (G.R e) w := G.gpp (G.c ne) (G.c lwe.u0) f38 (G.d qwe.o1) (G.d f11)
  have f41 : G.Pos e (G.R a) (G.R e) := G.gpp lue.v1 (G.c ne) (G.d f6) que.t2 (G.c que.o2)
  have f42 : G.Pos e (G.R e) b := G.gpq qef.t2 (G.c f16) (G.c ref.u1) (G.c ne) (G.c qef.o2)
  have f44 : G.Pos e (G.R e) f := G.gpq qef.t2 (G.d qef.o1) (G.c qef.t1) (G.c ne) (G.c qef.o2)
  have f45 : G.Pos (G.R e) G.O (G.R w) := G.gpp (G.d ne) (G.c bdwe.v1) (G.d qde.o2) (G.d qwe.t2) (G.d qde.t1)
  have f46 : G.Pos G.O (G.R f) (G.R (G.R f)) := G.rotP G.RO.symm rfl rfl nf
  have f50 : G.Pos f (G.R a) (G.R f) := G.gpp luf.v1 (G.c nf) (G.d f7) quf.t2 (G.c quf.o2)
  have f51 : G.Pos f (G.R f) u := G.gpq quf.t2 (G.d quf.o1) (G.c quf.t1) (G.c nf) (G.c quf.o2)
  have f54 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f55 : G.Pos a b d := G.gpp cw.c1 f4 (G.c hab.o1) ldw.u0 f3
  have f56 : G.Pos b e a := G.gpq ce.d1 (G.d hab.o1) (G.c hab.t1) f16 (G.c hab.o2)
  have f57 : G.Pos b f a := G.gpq cf.d1 (G.d hab.o1) (G.c hab.t1) f17 (G.c hab.o2)
  have f58 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f59 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f54) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f60 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f54) (G.c cd.d1) (G.c hab.t2) f5 (G.d hab.o2)
  have f61 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f54) (G.c ce.d1) (G.c hab.t2) f6 (G.d hab.o2)
  have f62 : G.Pos (G.R a) (G.R b) f := G.gpp (G.c f54) (G.c cf.d1) (G.c hab.t2) f7 (G.d hab.o2)
  have f63 : G.Pos (G.R a) u b := G.gpq f8 (G.c cd.d1) (G.d hab.o2) (G.c lud.v0) f5
  have f64 : G.Pos (G.R a) v b := G.gpq f9 (G.c cd.d1) (G.d hab.o2) (G.c lvd.v0) f5
  have f65 : G.Pos (G.R a) w b := G.gpq f10 (G.c ce.d1) (G.d hab.o2) (G.c lwe.v0) f6
  have f66 : G.Pos G.O d (G.R b) := G.gpq (G.d f15) f54 nb (G.c f5) hab.o2
  have f67 : G.Pos G.O e (G.R b) := G.gpq (G.d f16) f54 nb (G.c f6) hab.o2
  have f68 : G.Pos G.O f (G.R b) := G.gpq (G.d f17) f54 nb (G.c f7) hab.o2
  have f69 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f70 : G.Pos a u (G.R b) := G.gpq cu.c1 (G.d f59) (G.d f14) cu.c2 hab.t1
  have f71 : G.Pos a v (G.R b) := G.gpq cv.c1 (G.d f59) (G.d f14) cv.c2 hab.t1
  have f72 : G.Pos a w (G.R b) := G.gpq cw.c1 (G.d f59) (G.d f14) cw.c2 hab.t1
  have f73 : G.Pos a d (G.R b) := G.gpq f55 (G.d f59) (G.d f14) cd.d3 hab.t1
  have f74 : G.Pos a e (G.R b) := G.gpq (G.d f56) (G.d f59) (G.d f14) ce.d3 hab.t1
  have f75 : G.Pos a f (G.R b) := G.gpq (G.d f57) (G.d f59) (G.d f14) cf.d3 hab.t1
  have f76 : G.Pos (G.R a) (G.R b) u := G.gpp f59 f63 (G.c hab.t2) (G.d cu.c2) (G.d hab.t1)
  have f77 : G.Pos (G.R a) (G.R b) v := G.gpp f59 f64 (G.c hab.t2) (G.d cv.c2) (G.d hab.t1)
  have f78 : G.Pos (G.R a) (G.R b) w := G.gpp f59 f65 (G.c hab.t2) (G.d cw.c2) (G.d hab.t1)
  have f79 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f80 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f69 (G.d hab.o2) (G.c hab.t2) (G.c f0) (G.c f54)
  have f81 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f58) (G.d hab.t2) (G.c f69) (G.d nb) (G.d f54)
  have f82 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f83 : G.Pos b (G.R w) a := G.gpq rdw.u1 (G.c cu.c1) (G.c f55) (G.c ruw.u1) (G.c rud.u0)
  have f84 : G.Pos b (G.R e) a := G.gpq rwe.v1 (G.c cu.c1) f83 (G.c rue.u1) (G.c ruw.u1)
  have f85 : G.Pos b (G.R (G.R e)) a := G.gpq rwe.v2 (G.c cu.c1) f83 (G.c rue.u2) (G.c ruw.u1)
  have f86 : G.Pos b (G.R f) a := G.gpq rwf.v1 (G.c cu.c1) f83 (G.c ruf.u1) (G.c ruw.u1)
  have f87 : G.Pos b (G.R (G.R f)) a := G.gpq rwf.v2 (G.c cu.c1) f83 (G.c ruf.u2) (G.c ruw.u1)
  have f88 : G.Pos b (G.R (G.R w)) a := G.gpq rdw.u2 (G.c cu.c1) (G.c f55) (G.c ruw.u2) (G.c rud.u0)
  have f89 : G.Pos b (G.R d) a := G.gpq (G.d f32) (G.c cu.c1) (G.c f55) (G.c rud.u1) (G.c rud.u0)
  have f90 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f91 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f92 : G.Pos (G.R a) (G.R b) (G.R v) := G.rotP rfl rfl rfl cv.c1
  have f93 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f94 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f95 : G.Pos (G.R a) (G.R b) (G.R w) := G.rotP rfl rfl rfl cw.c1
  have f96 : G.Pos b (G.R w) w := G.gpp rwe.v0 (G.c cw.c1) f83 (G.c rwe.u0) f56
  have f97 : G.Pos w (G.R e) a := G.gpm (G.c ldw.u0) rwe.u1 (G.d bdwe.v0) (G.d cw.c1) (G.d rdw.u0)
  have f98 : G.Pos w (G.R f) a := G.gpm (G.c ldw.u0) rwf.u1 (G.d bdwf.v0) (G.d cw.c1) (G.d rdw.u0)
  have f99 : G.Pos w e (G.R f) := G.gpm rwf.u1 (G.d lwe.u0) rwe.u0 f98 (G.d cw.c1)
  have f100 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f101 : G.Pos w (G.R a) (G.R e) := G.gpp ldw.v0 f97 (G.c cw.c2) (G.d bdwe.v0) (G.c ldw.u0)
  have f102 : G.Pos w (G.R a) (G.R f) := G.gpp ldw.v0 f98 (G.c cw.c2) (G.d bdwf.v0) (G.c ldw.u0)
  have f103 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f104 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f105 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f0) (G.c cd.d1) f80 f5 (G.d hab.o2)
  have f106 : G.Pos (G.R a) (G.R u) b := G.gpq f82 (G.c cd.d1) (G.c hab.t2) (G.c lud.v1) f60
  have f107 : G.Pos (G.R a) (G.R v) b := G.gpq f92 (G.c cd.d1) (G.c hab.t2) (G.c lvd.v1) f60
  have f108 : G.Pos b (G.R u) a := G.gpq (G.d f106) (G.c f55) (G.c hab.t1) rud.v0 cd.d1
  have f109 : G.Pos b (G.R v) a := G.gpq (G.d f107) (G.c f55) (G.c hab.t1) rvd.v0 cd.d1
  have f110 : G.Pos b (G.R a) (G.R w) := G.gpp cd.d1 f83 (G.c hab.t1) rdw.u1 (G.c f55)
  have f111 : G.Pos b (G.R a) (G.R (G.R w)) := G.gpp cd.d1 f88 (G.c hab.t1) rdw.u2 (G.c f55)
  have f112 : G.Pos b (G.R a) (G.R d) := G.gpp cd.d1 f89 (G.c hab.t1) (G.d f32) (G.c f55)
  have f113 : G.Pos b (G.R a) (G.R e) := G.gpp cd.d1 f84 (G.c hab.t1) rde.u1 (G.c f55)
  have f114 : G.Pos b (G.R a) (G.R (G.R e)) := G.gpp cd.d1 f85 (G.c hab.t1) rde.u2 (G.c f55)
  have f115 : G.Pos b (G.R a) (G.R f) := G.gpp cd.d1 f86 (G.c hab.t1) rdf.u1 (G.c f55)
  have f116 : G.Pos b (G.R a) (G.R (G.R f)) := G.gpp cd.d1 f87 (G.c hab.t1) rdf.u2 (G.c f55)
  have f117 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f81) (G.d f80) cd.d2 hab.t2
  have f118 : G.Pos b (G.R u) (G.R (G.R a)) := G.gpq (G.d f106) f117 (G.d f80) rud.v0 cd.d1
  have f119 : G.Pos b (G.R v) (G.R (G.R a)) := G.gpq (G.d f107) f117 (G.d f80) rvd.v0 cd.d1
  have f120 : G.Pos b (G.R u) u := G.gpq (G.d f106) (G.c rud.u0) (G.d f63) rud.v0 cd.d1
  have f122 : G.Pos b (G.R v) v := G.gpq (G.d f107) (G.c rvd.u0) (G.d f64) rvd.v0 cd.d1
  have f123 : G.Pos b (G.R v) G.O := G.gpq (G.d f107) f15 (G.c hab.o2) rvd.v0 cd.d1
  have f124 : G.Pos d (G.R u) (G.R (G.R a)) := G.gpm (G.d f105) (G.d rud.v0) lud.v1 (G.c f117) (G.d cd.d1)
  have f126 : G.Pos d (G.R (G.R a)) w := G.gpn (G.d ldw.v0) (G.c f117) (G.c rdw.u0) (G.d f105) (G.d cd.d1)
  have f127 : G.Pos d (G.R (G.R a)) e := G.gpn (G.d lde.v0) (G.c f117) (G.c rde.u0) (G.d f105) (G.d cd.d1)
  have f128 : G.Pos d (G.R (G.R a)) f := G.gpn (G.d ldf.v0) (G.c f117) (G.c rdf.u0) (G.d f105) (G.d cd.d1)
  have f129 : G.Pos d (G.R u) (G.R b) := G.gpm (G.d f60) (G.d rud.v0) lud.v1 (G.c cd.d2) (G.d cd.d1)
  have f131 : G.Pos d (G.R a) (G.R w) := G.gpn (G.c rdw.u1) f31 qdw.t2 (G.d cd.d1) f32
  have f132 : G.Pos d (G.R a) (G.R e) := G.gpn (G.c rde.u1) f131 bdwe.v1 (G.d cd.d1) (G.c rdw.u1)
  have f133 : G.Pos d (G.R a) (G.R f) := G.gpn (G.c rdf.u1) f131 bdwf.v1 (G.d cd.d1) (G.c rdw.u1)
  have f134 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f135 : G.Pos b (G.R w) (G.R (G.R a)) := G.gpq rdw.u1 (G.d f81) f117 (G.c f103) cd.d2
  have f136 : G.Pos b e (G.R (G.R a)) := G.gpq rde.u0 (G.d f81) f117 ce.d2 cd.d2
  have f137 : G.Pos b f (G.R (G.R a)) := G.gpq rdf.u0 (G.d f81) f117 cf.d2 cd.d2
  have f138 : G.Pos b (G.R w) G.O := G.gpq rdw.u1 (G.c nb) f15 (G.c f103) cd.d2
  have f139 : G.Pos (G.R b) a (G.R w) := G.gpp (G.c f14) (G.c rdw.v1) (G.d f73) f103 (G.d cd.d2)
  have f140 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f81 (G.c f60) (G.c f69) (G.d cd.d2) (G.d hab.t2)
  have f141 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.gpp f81 (G.c rdw.v1) f140 f103 (G.d cd.d2)
  have f142 : G.Pos (G.R b) (G.R (G.R a)) e := G.gpp f81 (G.c rde.v0) f140 (G.d ce.d2) (G.d cd.d2)
  have f145 : G.Pos (G.R b) e (G.R u) := G.gpq (G.d ce.d2) (G.d f129) f91 (G.c rde.v0) (G.d cd.d2)
  have f146 : G.Pos (G.R b) f (G.R u) := G.gpq (G.d cf.d2) (G.d f129) f91 (G.c rdf.v0) (G.d cd.d2)
  have f151 : G.Pos d (G.R b) u := G.gpp (G.c f66) (G.d rud.u0) (G.c cd.d2) (G.d qud.o1) (G.c f15)
  have f153 : G.Pos d (G.R b) (G.R d) := G.gpp rdw.v1 f32 (G.c cd.d2) qdw.t2 (G.c rdw.u1)
  have f154 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f155 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f0) (G.d cd.d3) f105 (G.d na) f5
  have f156 : G.Pos d (G.R w) a := G.gpq f131 f29 (G.c cd.d3) qdw.t2 f31
  have f157 : G.Pos d (G.R e) a := G.gpq f132 f156 (G.c cd.d3) bdwe.v1 f131
  have f158 : G.Pos d (G.R f) a := G.gpq f133 f156 (G.c cd.d3) bdwf.v1 f131
  have f159 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f160 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f155 (G.c ce.d1) f80 (G.d ce.d3) (G.d hab.t1)
  have f161 : G.Pos (G.R a) (G.R (G.R a)) f := G.gpp f160 (G.c cf.d1) f80 (G.c lef.v0) (G.c ce.d1)
  have f162 : G.Pos (G.R a) (G.R f) e := G.gpp (G.c f102) (G.c ce.d1) (G.c f115) (G.c lwe.v0) f65
  have f163 : G.Pos e (G.R u) (G.R (G.R a)) := G.gpm (G.d f160) (G.d rue.v0) lue.v1 (G.c f136) (G.d ce.d1)
  have f164 : G.Pos e (G.R v) (G.R (G.R a)) := G.gpm (G.d f160) (G.d rve.v0) lve.v1 (G.c f136) (G.d ce.d1)
  have f166 : G.Pos e (G.R (G.R a)) f := G.gpn (G.d lef.v0) (G.c f136) (G.c ref.u0) (G.d f160) (G.d ce.d1)
  have f167 : G.Pos e (G.R w) (G.R b) := G.gpm (G.d f61) (G.d rwe.v0) lwe.v1 (G.c ce.d2) (G.d ce.d1)
  have f168 : G.Pos e (G.R u) (G.R f) := G.gpm (G.d f162) (G.d rue.v0) lue.v1 (G.c ref.u1) (G.d ce.d1)
  have f170 : G.Pos e (G.R w) (G.R f) := G.gpm (G.d f162) (G.d rwe.v0) lwe.v1 (G.c ref.u1) (G.d ce.d1)
  have f171 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f172 : G.Pos (G.R b) f (G.R w) := G.gpq (G.d cf.d2) (G.d f167) f103 (G.c ref.v0) (G.d ce.d2)
  have f173 : G.Pos e (G.R b) u := G.gpp (G.c f67) (G.d rue.u0) (G.c ce.d2) (G.d que.o1) (G.c f16)
  have f175 : G.Pos e (G.R b) w := G.gpp ref.v1 (G.d rwe.u0) (G.c ce.d2) (G.c f99) (G.c ref.u1)
  have f176 : G.Pos e (G.R b) (G.R e) := G.gpp ref.v1 f42 (G.c ce.d2) qef.t2 (G.c ref.u1)
  have f177 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f178 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp f155 (G.c lue.v0) f160 (G.d cu.c2) (G.d ce.d3)
  have f179 : G.Pos (G.R a) (G.R u) a := G.gpp f90 (G.d ce.d3) (G.c lue.v1) f155 f160
  have f180 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp f155 (G.c lve.v0) f160 (G.d cv.c2) (G.d ce.d3)
  have f181 : G.Pos (G.R a) (G.R v) a := G.gpp f93 (G.d ce.d3) (G.c lve.v1) f155 f160
  have f182 : G.Pos (G.R a) (G.R (G.R a)) w := G.gpp f155 (G.c lwe.v0) f160 (G.d cw.c2) (G.d ce.d3)
  have f183 : G.Pos (G.R a) (G.R w) a := G.gpp f100 (G.d ce.d3) (G.c lwe.v1) f155 f160
  have f184 : G.Pos (G.R a) (G.R d) a := G.gpp f154 (G.d ce.d3) (G.c lde.v1) f155 f160
  have f185 : G.Pos (G.R a) (G.R e) a := G.gpp f177 (G.d ce.d3) (G.c f41) f155 f160
  have f186 : G.Pos (G.R a) (G.R u) u := G.gpp f179 (G.c lue.v0) (G.c lue.v1) (G.d cu.c2) (G.d ce.d3)
  have f187 : G.Pos (G.R a) (G.R v) u := G.gpp f181 (G.c lue.v0) (G.c lve.v1) (G.d cu.c2) (G.d ce.d3)
  have f189 : G.Pos (G.R a) (G.R d) u := G.gpp f184 (G.c lue.v0) (G.c lde.v1) (G.d cu.c2) (G.d ce.d3)
  have f192 : G.Pos (G.R a) (G.R d) v := G.gpp f184 (G.c lve.v0) (G.c lde.v1) (G.d cv.c2) (G.d ce.d3)
  have f194 : G.Pos e (G.R f) a := G.gpq (G.d f162) (G.c lwe.u0) (G.c ce.d3) (G.c f99) lwe.v0
  have f195 : G.Pos (G.R b) (G.R (G.R a)) (G.R f) := G.rotP rfl rfl rfl cf.d1
  have f196 : G.Pos f (G.R u) (G.R (G.R a)) := G.gpm (G.d f161) (G.d ruf.v0) luf.v1 (G.c f137) (G.d cf.d1)
  have f197 : G.Pos f (G.R v) (G.R (G.R a)) := G.gpm (G.d f161) (G.d rvf.v0) lvf.v1 (G.c f137) (G.d cf.d1)
  have f199 : G.Pos (G.R b) (G.R f) (G.R (G.R b)) := G.rotP rfl rfl rfl cf.d2
  have f200 : G.Pos f (G.R b) u := G.gpp (G.c f68) (G.d ruf.u0) (G.c cf.d2) (G.d quf.o1) (G.c f17)
  have f201 : G.Pos f (G.R b) v := G.gpp (G.c f68) (G.d rvf.u0) (G.c cf.d2) (G.d qvf.o1) (G.c f17)
  have f202 : G.Pos f (G.R b) w := G.gpp (G.c f68) (G.d rwf.u0) (G.c cf.d2) (G.d qwf.o1) (G.c f17)
  have f203 : G.Pos (G.R a) (G.R f) (G.R (G.R a)) := G.rotP rfl rfl rfl cf.d3
  have f204 : G.Pos a u (G.R u) := G.gpq luf.u0 (G.d f179) luf.u1 cu.c2 cf.d3
  have f205 : G.Pos a u (G.R v) := G.gpq luf.u0 (G.d f181) lvf.u1 cu.c2 cf.d3
  have f206 : G.Pos a u (G.R w) := G.gpq luf.u0 (G.d f183) lwf.u1 cu.c2 cf.d3
  have f207 : G.Pos a u (G.R d) := G.gpq luf.u0 (G.d f184) ldf.u1 cu.c2 cf.d3
  have f208 : G.Pos a u (G.R e) := G.gpq luf.u0 (G.d f185) lef.u1 cu.c2 cf.d3
  have f209 : G.Pos a v (G.R w) := G.gpq lvf.u0 (G.d f183) lwf.u1 cv.c2 cf.d3
  have f212 : G.Pos (G.R a) (G.R f) a := G.gpp f203 (G.d cf.d3) (G.c f50) f155 f161
  have f213 : G.Pos (G.R a) (G.R f) u := G.gpp f212 (G.c luf.v0) (G.c f50) (G.d cu.c2) (G.d cf.d3)
  have f214 : G.Pos (G.R a) (G.R f) v := G.gpp f212 (G.c lvf.v0) (G.c f50) (G.d cv.c2) (G.d cf.d3)
  have f215 : G.Pos (G.R a) (G.R v) (G.R u) := G.rotP rfl rfl rfl luv.u0
  have f216 : G.Pos u v (G.R w) := G.gpm ruw.u1 (G.d luv.u0) ruv.u0 (G.c f206) (G.d cu.c1)
  have f217 : G.Pos u v (G.R d) := G.gpm rud.u1 (G.d luv.u0) ruv.u0 (G.c f207) (G.d cu.c1)
  have f218 : G.Pos u v (G.R e) := G.gpm rue.u1 (G.d luv.u0) ruv.u0 (G.c f208) (G.d cu.c1)
  have f219 : G.Pos u v (G.R b) := G.gpm (G.d f151) (G.d luv.u0) buvd.u0 (G.c f70) (G.d lud.u0)
  have f220 : G.Pos (G.R v) (G.R (G.R a)) (G.R u) := G.rotP rfl rfl rfl luv.v0
  have f221 : G.Pos u v (G.R f) := G.gpq ruv.u0 (G.d f213) ruf.u1 (G.d luv.v0) (G.c f63)
  have f222 : G.Pos v (G.R f) a := G.gpq (G.d f214) (G.c luv.u0) (G.c cv.c2) (G.c f221) luv.v0
  have f223 : G.Pos (G.R a) (G.R v) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.u1
  have f224 : G.Pos (G.R u) (G.R v) a := G.gpn (G.c f179) (G.c quv.t2) (G.d luv.u1) (G.d f215) (G.d luv.v1)
  have f225 : G.Pos (G.R u) (G.R v) u := G.gpp f224 (G.d quv.t1) (G.c quv.t2) (G.d f204) (G.d luv.u1)
  have f226 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.v1
  have f227 : G.Pos (G.R a) (G.R u) G.O := G.gpp f90 f9 (G.c luv.v1) (G.c f0) f180
  have f229 : G.Pos (G.R u) (G.R b) v := G.gpn (G.d luv.v1) (G.d f91) (G.c ruv.v0) (G.d f82) (G.c f106)
  have f230 : G.Pos (G.R u) (G.R b) u := G.gpn (G.c f186) f229 (G.d quv.t1) (G.d f82) (G.d luv.v1)
  have f231 : G.Pos (G.R u) (G.R b) G.O := G.gpn (G.c f227) f229 (G.d quv.o2) (G.d f82) (G.d luv.v1)
  have f232 : G.Pos (G.R u) (G.R v) G.O := G.gpn (G.c f227) (G.c quv.t2) (G.d quv.o2) (G.d f215) (G.d luv.v1)
  have f233 : G.Pos (G.R v) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luv.v2
  have f234 : G.Pos (G.R a) (G.R (G.R u)) b := G.gpq f223 f64 f107 (G.c luv.v2) (G.c f21)
  have f235 : G.Pos (G.R a) (G.R b) (G.R (G.R u)) := G.gpp f92 (G.c luv.v2) f77 f223 (G.c f21)
  have f236 : G.Pos (G.R u) (G.R b) (G.R v) := G.rotP rfl rfl rfl ruv.u0
  have f237 : G.Pos u w (G.R e) := G.gpq ruw.u0 f218 rue.u1 buvw.u0 ruv.u0
  have f240 : G.Pos u d (G.R e) := G.gpq rud.u0 f218 rue.u1 buvd.u0 ruv.u0
  have f241 : G.Pos u d (G.R f) := G.gpq rud.u0 f221 ruf.u1 buvd.u0 ruv.u0
  have f244 : G.Pos v w (G.R f) := G.gpm rvf.u1 (G.d buvw.u0) rvw.u0 (G.c f221) (G.d ruv.u0)
  have f245 : G.Pos v d (G.R w) := G.gpm rvw.u1 (G.d buvd.u0) rvd.u0 (G.c f216) (G.d ruv.u0)
  have f246 : G.Pos v d (G.R e) := G.gpm rve.u1 (G.d buvd.u0) rvd.u0 (G.c f218) (G.d ruv.u0)
  have f247 : G.Pos v d (G.R f) := G.gpm rvf.u1 (G.d buvd.u0) rvd.u0 (G.c f221) (G.d ruv.u0)
  have f249 : G.Pos (G.R b) (G.R (G.R u)) (G.R v) := G.rotP rfl rfl rfl ruv.v0
  have f250 : G.Pos b (G.R (G.R d)) a := G.gpq rud.v2 (G.c cv.c1) f108 (G.c rvd.u2) ruv.v0
  have f251 : G.Pos b (G.R a) (G.R (G.R d)) := G.gpp (G.d f106) (G.c rvd.u2) (G.d f64) rud.v2 ruv.v0
  have f252 : G.Pos (G.R u) (G.R b) w := G.gpp f229 (G.c ruw.v0) (G.d f91) (G.c buvw.v0) (G.c ruv.v0)
  have f254 : G.Pos (G.R v) (G.R b) u := G.gpn (G.c f187) (G.d f94) (G.d ruv.u1) (G.d f92) (G.c f107)
  have f255 : G.Pos (G.R v) (G.R (G.R a)) v := G.gpp f233 (G.c f122) (G.c f119) (G.c f22) (G.d ruv.u1)
  have f256 : G.Pos (G.R v) (G.R (G.R a)) w := G.gpp f233 (G.c rvw.v0) (G.c f119) (G.d buvw.u1) (G.d ruv.u1)
  have f257 : G.Pos (G.R v) (G.R b) v := G.gpp f254 (G.c f122) (G.d f94) (G.c f22) (G.d ruv.u1)
  have f259 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.v1
  have f261 : G.Pos (G.R u) (G.R b) (G.R (G.R a)) := G.gpp f236 (G.c f118) (G.d f91) (G.d f220) (G.c ruv.v1)
  have f263 : G.Pos (G.R v) (G.R b) (G.R (G.R a)) := G.gpn f220 (G.d f94) (G.c f119) (G.d f236) (G.d ruv.v1)
  have f264 : G.Pos (G.R v) (G.R b) G.O := G.gpn (G.c f232) (G.d f94) (G.c f123) (G.d f236) (G.d ruv.v1)
  have f265 : G.Pos b (G.R (G.R v)) a := G.gpq ruv.v2 (G.c cu.c1) f108 (G.c ruv.u2) f120
  have f266 : G.Pos b (G.R a) (G.R (G.R v)) := G.gpp (G.d f106) (G.c ruv.u2) (G.d f63) ruv.v2 f120
  have f267 : G.Pos (G.R b) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm ruv.v2
  have f268 : G.Pos G.O (G.R v) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quv.o2
  have f269 : G.Pos (G.R u) (G.R v) (G.R (G.R u)) := G.rotP rfl rfl rfl quv.t1
  have f270 : G.Pos (G.R v) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl quv.t2
  have f271 : G.Pos (G.R u) (G.R (G.R u)) v := G.gpq f269 (G.d quv.o2) (G.c quv.t2) (G.c f18) f232
  have f273 : G.Pos v (G.R v) (G.R (G.R u)) := G.gpq quv.t2 (G.d f267) (G.d f271) (G.d f257) (G.d f229)
  have f274 : G.Pos (G.R v) (G.R (G.R u)) b := G.gpp (G.c f273) (G.d ruv.v1) (G.c f269) (G.c f122) (G.d quv.t2)
  have f275 : G.Pos (G.R v) (G.R (G.R u)) w := G.gpp (G.c f273) (G.d buvw.v1) (G.c f269) (G.d qvw.t1) (G.d quv.t2)
  have f276 : G.Pos (G.R v) (G.R (G.R u)) d := G.gpp (G.c f273) (G.d buvd.v1) (G.c f269) (G.d qvd.t1) (G.d quv.t2)
  have f279 : G.Pos (G.R u) (G.R d) (G.R v) := G.rotP rfl rfl rfl buvd.u0
  have f281 : G.Pos (G.R u) (G.R (G.R u)) d := G.gpq f269 (G.c buvd.v0) (G.c buvd.v1) f271 (G.c quv.t2)
  have f282 : G.Pos (G.R u) (G.R d) v := G.gpp f279 (G.c buvd.v0) (G.c qud.t2) (G.c quv.t2) (G.c buvd.v1)
  have f283 : G.Pos d (G.R u) (G.R w) := G.gpn (G.c rdw.u1) buvd.v0 (G.c f245) (G.d rud.v0) (G.d rvd.u0)
  have f284 : G.Pos d (G.R u) (G.R e) := G.gpn (G.c rde.u1) buvd.v0 (G.c f246) (G.d rud.v0) (G.d rvd.u0)
  have f285 : G.Pos d (G.R u) (G.R f) := G.gpn (G.c rdf.u1) buvd.v0 (G.c f247) (G.d rud.v0) (G.d rvd.u0)
  have f292 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buvd.v1
  have f294 : G.Pos (G.R u) (G.R a) (G.R d) := G.gpn (G.c qud.t2) (G.d f215) f279 (G.d lud.v1) (G.c buvd.v1)
  have f295 : G.Pos (G.R u) (G.R (G.R a)) w := G.gpq (G.d f220) (G.c budw.v0) (G.c buvw.v1) (G.c f124) (G.c buvd.v1)
  have f296 : G.Pos (G.R u) (G.R d) (G.R (G.R a)) := G.gpp f279 (G.c f124) (G.c qud.t2) (G.d f220) (G.c buvd.v1)
  have f298 : G.Pos (G.R u) (G.R b) (G.R (G.R u)) := G.gpp f236 f281 (G.c f129) f269 (G.c buvd.v1)
  have f300 : G.Pos (G.R u) (G.R (G.R u)) w := G.gpq f269 (G.c budw.v0) (G.c buvw.v1) f281 (G.c buvd.v1)
  have f301 : G.Pos (G.R u) (G.R d) (G.R (G.R u)) := G.gpp f279 f281 (G.c qud.t2) f269 (G.c buvd.v1)
  have f308 : G.Pos (G.R v) (G.R d) G.O := G.gpn (G.c f232) (G.c qvd.t2) (G.d qvd.o2) (G.d f279) (G.d buvd.v1)
  have f309 : G.Pos (G.R d) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvd.v2
  have f310 : G.Pos (G.R u) (G.R w) (G.R v) := G.rotP rfl rfl rfl buvw.u0
  have f311 : G.Pos u w (G.R b) := G.gpq buwe.u0 f219 (G.d f173) buvw.u0 buve.u0
  have f314 : G.Pos (G.R u) (G.R w) v := G.gpp f310 (G.c buvw.v0) (G.c quw.t2) (G.c quv.t2) (G.c buvw.v1)
  have f316 : G.Pos w (G.R u) (G.R f) := G.gpp budw.v0 (G.c f244) buvw.v0 (G.d bdwf.v0) (G.c bvdw.u0)
  have f322 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buvw.v1
  have f323 : G.Pos (G.R u) (G.R w) a := G.gpp f310 (G.d luw.u1) (G.c quw.t2) f224 (G.c buvw.v1)
  have f324 : G.Pos (G.R u) (G.R a) (G.R w) := G.gpn (G.c quw.t2) (G.d f215) f310 (G.d luw.v1) (G.c buvw.v1)
  have f325 : G.Pos (G.R u) (G.R w) (G.R (G.R a)) := G.gpp f310 f295 (G.c quw.t2) (G.d f220) (G.c buvw.v1)
  have f326 : G.Pos (G.R u) (G.R w) u := G.gpp f310 (G.d quw.t1) (G.c quw.t2) f225 (G.c buvw.v1)
  have f327 : G.Pos (G.R u) (G.R w) (G.R (G.R u)) := G.gpp f310 f300 (G.c quw.t2) f269 (G.c buvw.v1)
  have f330 : G.Pos (G.R v) (G.R a) (G.R w) := G.gpm (G.d f310) (G.d lvw.v1) (G.c f215) (G.c qvw.t2) (G.d buvw.v1)
  have f333 : G.Pos (G.R w) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvw.v2
  have f334 : G.Pos (G.R u) (G.R e) (G.R v) := G.rotP rfl rfl rfl buve.u0
  have f340 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buve.v1
  have f348 : G.Pos (G.R v) (G.R a) (G.R e) := G.gpm (G.d f334) (G.d lve.v1) (G.c f215) (G.c qve.t2) (G.d buve.v1)
  have f352 : G.Pos (G.R u) (G.R f) (G.R v) := G.rotP rfl rfl rfl buvf.u0
  have f358 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buvf.v1
  have f359 : G.Pos (G.R u) (G.R f) a := G.gpp f352 (G.d luf.u1) (G.c quf.t2) f224 (G.c buvf.v1)
  have f360 : G.Pos (G.R u) (G.R a) (G.R f) := G.gpn (G.c quf.t2) (G.d f215) f352 (G.d luf.v1) (G.c buvf.v1)
  have f370 : G.Pos a u (G.R f) := G.gpq lud.u0 (G.d f212) (G.d f158) cu.c2 cd.d3
  have f371 : G.Pos (G.R a) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl lud.u1
  have f372 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl lud.v1
  have f374 : G.Pos (G.R a) (G.R d) G.O := G.gpp (G.c f294) f5 (G.c f31) f227 (G.c lud.v1)
  have f376 : G.Pos (G.R a) (G.R f) G.O := G.gpp (G.c f360) f5 (G.c f133) f227 (G.c lud.v1)
  have f377 : G.Pos (G.R d) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm lud.v2
  have f378 : G.Pos (G.R a) (G.R w) (G.R (G.R u)) := G.gpp (G.c f330) (G.c lud.v2) (G.c f131) f223 (G.c lvd.v1)
  have f379 : G.Pos (G.R a) (G.R e) (G.R (G.R u)) := G.gpp (G.c f348) (G.c lud.v2) (G.c f132) f223 (G.c lvd.v1)
  have f382 : G.Pos (G.R b) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl rud.v0
  have f383 : G.Pos (G.R u) (G.R b) (G.R (G.R d)) := G.rotP rfl rfl rfl rud.u1
  have f384 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpp f377 (G.d f112) (G.c f154) (G.d rud.u1) (G.c f189)
  have f387 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpp f384 (G.d qud.t2) (G.c f296) (G.c f32) (G.d rud.v1)
  have f388 : G.Pos (G.R d) (G.R (G.R u)) b := G.gpp f309 (G.d rud.v1) (G.c f301) (G.d rvd.u1) (G.c f282)
  have f389 : G.Pos (G.R d) (G.R (G.R u)) d := G.gpp f388 (G.d qud.t2) (G.c f301) (G.c f32) (G.d rud.v1)
  have f390 : G.Pos (G.R b) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm rud.v2
  have f391 : G.Pos G.O (G.R d) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qud.o2
  have f392 : G.Pos (G.R u) (G.R (G.R u)) u := G.gpp (G.c f18) (G.d qud.t1) f281 (G.d nu) (G.d qud.o2)
  have f393 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl qud.t2
  have f394 : G.Pos d (G.R w) (G.R (G.R a)) := G.gpq f283 (G.d f387) f124 qdw.t2 qud.t2
  have f395 : G.Pos d (G.R e) (G.R (G.R a)) := G.gpq f284 (G.d f387) f124 qde.t2 qud.t2
  have f399 : G.Pos d (G.R w) (G.R (G.R u)) := G.gpq f283 (G.d f389) (G.d f281) qdw.t2 qud.t2
  have f401 : G.Pos d (G.R e) (G.R (G.R u)) := G.gpq f284 (G.d f389) (G.d f281) qde.t2 qud.t2
  have f403 : G.Pos d (G.R f) (G.R (G.R u)) := G.gpq f285 (G.d f389) (G.d f281) qdf.t2 qud.t2
  have f405 : G.Pos (G.R u) (G.R w) (G.R d) := G.rotP rfl rfl rfl budw.u0
  have f406 : G.Pos (G.R w) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl budw.v0
  have f412 : G.Pos (G.R e) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl bude.v0
  have f417 : G.Pos (G.R u) (G.R f) (G.R d) := G.rotP rfl rfl rfl budf.u0
  have f418 : G.Pos (G.R f) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl budf.v0
  have f424 : G.Pos (G.R w) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luw.v2
  have f426 : G.Pos (G.R u) (G.R b) (G.R (G.R w)) := G.rotP rfl rfl rfl ruw.u1
  have f427 : G.Pos (G.R w) (G.R b) u := G.gpp (G.d f139) (G.d ruw.u1) (G.d f103) (G.d f206) (G.c f83)
  have f428 : G.Pos (G.R w) (G.R (G.R a)) v := G.gpp f424 (G.d rvw.u1) (G.c f135) (G.d f216) (G.d ruw.u1)
  have f429 : G.Pos (G.R w) (G.R (G.R a)) w := G.gpp f424 (G.c f96) (G.c f135) (G.c f27) (G.d ruw.u1)
  have f431 : G.Pos (G.R w) (G.R b) w := G.gpp f427 (G.c f96) (G.d f103) (G.c f27) (G.d ruw.u1)
  have f434 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl ruw.v1
  have f435 : G.Pos (G.R w) (G.R (G.R u)) b := G.gpp f333 (G.d ruw.v1) (G.c f327) (G.d rvw.u1) (G.c f314)
  have f436 : G.Pos (G.R w) (G.R u) (G.R e) := G.gpm (G.d bdwe.v1) (G.d ruw.v1) (G.d f283) (G.c rwe.v1) (G.d rdw.u1)
  have f437 : G.Pos (G.R w) (G.R u) (G.R f) := G.gpm (G.d bdwf.v1) (G.d ruw.v1) (G.d f283) (G.c rwf.v1) (G.d rdw.u1)
  have f439 : G.Pos G.O (G.R w) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quw.o2
  have f440 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl quw.t2
  have f451 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl buwe.v1
  have f454 : G.Pos (G.R w) (G.R a) (G.R e) := G.gpm f436 (G.d lwe.v1) (G.d f324) (G.c qwe.t2) (G.d buwe.v1)
  have f455 : G.Pos (G.R w) (G.R a) (G.R f) := G.gpm f437 (G.d lwe.v1) (G.d f324) (G.c f170) (G.d buwe.v1)
  have f458 : G.Pos (G.R e) (G.R (G.R u)) w := G.rotP rfl rfl (G.cube w).symm buwe.v2
  have f461 : G.Pos (G.R f) (G.R (G.R u)) w := G.rotP rfl rfl (G.cube w).symm buwf.v2
  have f464 : G.Pos (G.R u) (G.R b) (G.R e) := G.rotP rfl rfl rfl rue.u0
  have f465 : G.Pos (G.R b) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl rue.v0
  have f470 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl rue.v1
  have f476 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl que.t2
  have f482 : G.Pos (G.R e) (G.R w) (G.R b) := G.gpq (G.d qwe.t2) (G.d f464) (G.d f176) (G.d f436) (G.d que.t2)
  have f484 : G.Pos (G.R f) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buef.v0
  have f487 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl buef.v1
  have f491 : G.Pos (G.R u) (G.R b) (G.R f) := G.rotP rfl rfl rfl ruf.u0
  have f492 : G.Pos (G.R b) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl ruf.v0
  have f493 : G.Pos (G.R u) (G.R b) (G.R (G.R f)) := G.rotP rfl rfl rfl ruf.u1
  have f497 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl ruf.v1
  have f500 : G.Pos G.O (G.R f) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quf.o2
  have f501 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl quf.t2
  have f506 : G.Pos (G.R b) (G.R (G.R v)) (G.R d) := G.rotP rfl rfl rfl rvd.v0
  have f510 : G.Pos G.O (G.R d) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qvd.o2
  have f512 : G.Pos (G.R v) (G.R (G.R v)) d := G.gpq f270 (G.d qvd.o2) f276 (G.c f19) (G.c f268)
  have f514 : G.Pos (G.R v) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl qvd.t1
  have f518 : G.Pos (G.R v) (G.R (G.R v)) w := G.gpq f514 (G.c bvdw.v0) (G.c bvdw.v1) f512 (G.c qvd.t2)
  have f522 : G.Pos (G.R d) (G.R v) (G.R w) := G.gpq (G.d qvd.t2) (G.d f405) (G.d qdw.t2) (G.c f279) (G.d qud.t2)
  have f545 : G.Pos (G.R v) (G.R (G.R v)) (G.R a) := G.gpq f270 (G.d lvw.v1) (G.c f223) f518 f275
  have f546 : G.Pos (G.R a) (G.R b) (G.R (G.R v)) := G.gpp f92 (G.c lvw.v2) f78 (G.d f545) (G.c lvw.v1)
  have f572 : G.Pos (G.R b) (G.R (G.R v)) (G.R e) := G.rotP rfl rfl rfl rve.v0
  have f573 : G.Pos (G.R v) (G.R b) (G.R (G.R e)) := G.rotP rfl rfl rfl rve.u1
  have f591 : G.Pos (G.R v) (G.R b) (G.R f) := G.rotP rfl rfl rfl rvf.u0
  have f592 : G.Pos (G.R b) (G.R (G.R v)) (G.R f) := G.rotP rfl rfl rfl rvf.v0
  have f594 : G.Pos (G.R v) (G.R b) (G.R (G.R f)) := G.rotP rfl rfl rfl rvf.u1
  have f601 : G.Pos (G.R a) (G.R w) (G.R d) := G.rotP rfl rfl rfl ldw.u0
  have f602 : G.Pos (G.R w) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldw.v0
  have f603 : G.Pos (G.R a) (G.R w) (G.R (G.R d)) := G.rotP rfl rfl rfl ldw.u1
  have f605 : G.Pos (G.R a) (G.R b) (G.R d) := G.gpp f95 (G.c ldw.v1) f78 f601 (G.c f26)
  have f606 : G.Pos (G.R a) (G.R e) (G.R d) := G.gpp (G.c f454) (G.c ldw.v1) (G.c f101) f601 (G.c f26)
  have f607 : G.Pos (G.R a) (G.R f) (G.R d) := G.gpp (G.c f455) (G.c ldw.v1) (G.c f102) f601 (G.c f26)
  have f608 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp f95 (G.c ldw.v2) f78 f603 (G.c f26)
  have f611 : G.Pos (G.R b) (G.R d) (G.R w) := G.rotP rfl rfl rfl rdw.u0
  have f613 : G.Pos (G.R d) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rdw.v0
  have f614 : G.Pos (G.R b) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.u1
  have f615 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.v1
  have f616 : G.Pos (G.R b) (G.R f) (G.R w) := G.gpp (G.c ref.v1) (G.c rdw.v1) (G.c rdf.v1) (G.d f167) (G.c rde.v0)
  have f617 : G.Pos (G.R b) (G.R (G.R f)) (G.R w) := G.gpp (G.c ref.v2) (G.c rdw.v1) (G.c rdf.v2) (G.d f167) (G.c rde.v0)
  have f618 : G.Pos (G.R w) (G.R e) (G.R d) := G.gpm (G.d f611) (G.d bdwe.v1) (G.c f482) (G.c qdw.t2) (G.d rdw.v1)
  have f619 : G.Pos (G.R w) (G.R f) (G.R d) := G.gpm (G.d f611) (G.d bdwf.v1) (G.d f616) (G.c qdw.t2) (G.d rdw.v1)
  have f620 : G.Pos (G.R b) (G.R d) w := G.rotP rfl rfl (G.cube w).symm rdw.u2
  have f621 : G.Pos (G.R d) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rdw.v2
  have f622 : G.Pos (G.R b) (G.R (G.R w)) (G.R a) := G.gpq f434 (G.c f60) (G.c f235) (G.c rdw.v2) f390
  have f623 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f104 (G.c rdw.v2) f140 f614 (G.c f153)
  have f624 : G.Pos G.O (G.R w) (G.R d) := G.rotP G.RO.symm rfl rfl qdw.o1
  have f625 : G.Pos G.O (G.R d) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl qdw.o2
  have f627 : G.Pos (G.R w) (G.R d) b := G.gpp (G.c f624) (G.d rdw.u1) (G.c qdw.t2) (G.c f138) (G.d qdw.o2)
  have f628 : G.Pos (G.R w) (G.R (G.R w)) d := G.gpq f440 (G.d qdw.o2) (G.c f399) (G.c f23) (G.c f439)
  have f629 : G.Pos (G.R w) (G.R (G.R w)) w := G.gpp (G.c f23) (G.d qdw.t1) f628 (G.d nw) (G.d qdw.o2)
  have f630 : G.Pos (G.R w) (G.R d) w := G.gpp (G.c f624) (G.d qdw.t1) (G.c qdw.t2) (G.d nw) (G.d qdw.o2)
  have f632 : G.Pos (G.R w) (G.R e) (G.R (G.R w)) := G.gpn f628 (G.d f45) (G.c f23) (G.d bdwe.v1) (G.d qdw.o2)
  have f636 : G.Pos (G.R w) (G.R d) f := G.gpp (G.c f624) (G.d bdwf.u1) (G.c qdw.t2) (G.d qwf.o2) (G.d qdw.o2)
  have f637 : G.Pos (G.R w) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl qdw.t1
  have f639 : G.Pos (G.R w) (G.R b) (G.R (G.R w)) := G.gpn f628 f431 f629 (G.d rdw.v1) (G.d qdw.t1)
  have f640 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdw.t2
  have f642 : G.Pos (G.R w) (G.R (G.R a)) (G.R (G.R w)) := G.gpp f602 f628 (G.c f394) f637 (G.c qdw.t2)
  have f645 : G.Pos (G.R d) (G.R e) (G.R (G.R a)) := G.gpm (G.d f602) (G.d qde.t2) (G.d f618) f387 (G.d qdw.t2)
  have f646 : G.Pos (G.R d) (G.R f) (G.R (G.R a)) := G.gpm (G.d f602) (G.d qdf.t2) (G.d f619) f387 (G.d qdw.t2)
  have f647 : G.Pos (G.R d) (G.R (G.R a)) G.O := G.gpn (G.d f624) f387 (G.d nd) (G.d f602) (G.d qdw.t2)
  have f649 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f621 (G.d qdw.t2) f613 (G.c f36) (G.c f630)
  have f651 : G.Pos (G.R d) (G.R (G.R w)) d := G.gpp (G.c f625) (G.d qdw.t2) (G.c f637) (G.d nd) (G.d f624)
  have f652 : G.Pos (G.R d) (G.R (G.R e)) (G.R w) := G.rotP rfl rfl rfl bdwe.v0
  have f653 : G.Pos (G.R e) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl bdwe.u1
  have f654 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R w)) := G.rotP rfl rfl rfl bdwe.v1
  have f655 : G.Pos (G.R e) (G.R d) w := G.rotP rfl rfl (G.cube w).symm bdwe.u2
  have f656 : G.Pos (G.R d) (G.R (G.R e)) w := G.rotP rfl rfl (G.cube w).symm bdwe.v2
  have f660 : G.Pos (G.R f) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl bdwf.u1
  have f661 : G.Pos (G.R w) (G.R (G.R e)) d := G.gpq (G.d f652) (G.d bdwf.u1) (G.c qdw.t2) (G.c bwef.v2) f636
  have f664 : G.Pos d (G.R e) (G.R (G.R e)) := G.gpp bdwe.v1 (G.c bdef.u2) (G.c bdef.u1) (G.d f661) (G.c bdwf.u1)
  have f665 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R w)) := G.rotP rfl rfl rfl bdwf.v1
  have f666 : G.Pos (G.R f) (G.R d) w := G.rotP rfl rfl (G.cube w).symm bdwf.u2
  have f667 : G.Pos (G.R d) (G.R (G.R f)) w := G.rotP rfl rfl (G.cube w).symm bdwf.v2
  have f671 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f672 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f673 : G.Pos (G.R b) (G.R d) e := G.gpp f620 (G.c rde.v0) (G.c f153) (G.c f175) (G.c rdw.v0)
  have f674 : G.Pos e (G.R d) b := G.gpm (G.c ce.d2) (G.d f33) (G.d f673) (G.d rde.u0) (G.d rde.v0)
  have f676 : G.Pos (G.R b) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.u1
  have f677 : G.Pos (G.R e) (G.R d) b := G.gpp f655 (G.d rde.u1) (G.c qde.t2) (G.d rwe.u1) (G.c bdwe.v0)
  have f678 : G.Pos (G.R e) (G.R d) e := G.gpp f677 (G.d qde.t1) (G.c qde.t2) (G.c f42) (G.d rde.u1)
  have f679 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f680 : G.Pos (G.R b) (G.R e) (G.R a) := G.gpq f159 (G.c f60) (G.c f69) (G.c rde.v1) f140
  have f681 : G.Pos (G.R d) (G.R (G.R b)) e := G.rotP rfl rfl (G.cube e).symm rde.v2
  have f687 : G.Pos (G.R e) (G.R (G.R e)) e := G.gpp (G.c f37) (G.d qde.t1) (G.c f664) (G.d ne) (G.d qde.o2)
  have f688 : G.Pos (G.R e) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl qde.t1
  have f689 : G.Pos e (G.R f) (G.R d) := G.gpq (G.d bdef.v0) (G.d f678) (G.d f33) qef.t2 qde.t1
  have f690 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl qde.t2
  have f691 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f649 (G.d f606) f672 (G.d f31) (G.d qde.t2)
  have f692 : G.Pos (G.R d) (G.R (G.R w)) (G.R a) := G.gpp f651 (G.d f606) (G.c f653) (G.d f31) (G.d qde.t2)
  have f693 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R b)) := G.gpn f672 f387 f649 f645 (G.d qde.t2)
  have f696 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R b)) := G.gpn f672 f389 f649 (G.d f412) (G.d qde.t2)
  have f700 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R w)) := G.gpn (G.c f653) f389 f651 (G.d f412) (G.d qde.t2)
  have f703 : G.Pos (G.R d) (G.R (G.R e)) d := G.gpp f656 (G.d qde.t2) (G.c f688) (G.c f36) (G.c f655)
  have f704 : G.Pos (G.R e) (G.R (G.R e)) (G.R a) := G.gpq f688 (G.d f132) (G.c f606) (G.c f664) (G.c qde.t2)
  have f705 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R e)) := G.gpp (G.c f645) (G.c f664) (G.c f395) f688 (G.c qde.t2)
  have f709 : G.Pos (G.R f) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdef.u0
  have f711 : G.Pos (G.R f) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.u1
  have f712 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.v1
  have f713 : G.Pos (G.R e) (G.R a) (G.R f) := G.gpm (G.d bdef.v1) (G.c f379) (G.d f132) (G.d f484) (G.c f401)
  have f715 : G.Pos (G.R d) (G.R (G.R f)) e := G.rotP rfl rfl (G.cube e).symm bdef.v2
  have f719 : G.Pos (G.R b) (G.R d) (G.R f) := G.rotP rfl rfl rfl rdf.u0
  have f721 : G.Pos (G.R d) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl rdf.v0
  have f722 : G.Pos (G.R b) (G.R d) f := G.gpp f620 (G.c rdf.v0) (G.c f153) (G.c f202) (G.c rdw.v0)
  have f723 : G.Pos f (G.R d) b := G.gpm (G.c cf.d2) (G.d f34) (G.d f722) (G.d rdf.u0) (G.d rdf.v0)
  have f724 : G.Pos (G.R b) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.u1
  have f726 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.v1
  have f727 : G.Pos (G.R b) (G.R f) (G.R a) := G.gpq f195 (G.c f60) (G.c f69) (G.c rdf.v1) f140
  have f728 : G.Pos (G.R d) (G.R (G.R b)) f := G.rotP rfl rfl (G.cube f).symm rdf.v2
  have f729 : G.Pos (G.R b) (G.R (G.R f)) (G.R a) := G.gpq f497 (G.c f60) (G.c f235) (G.c rdf.v2) f390
  have f730 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f104 (G.c rdf.v2) f140 f724 (G.c f153)
  have f734 : G.Pos (G.R f) (G.R (G.R f)) d := G.gpq f501 (G.d qdf.o2) (G.c f403) (G.c f46) (G.c f500)
  have f737 : G.Pos (G.R f) (G.R (G.R f)) e := G.gpp (G.c f46) (G.c bdef.v0) f734 (G.d qef.o2) (G.d qdf.o2)
  have f739 : G.Pos (G.R f) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl qdf.t1
  have f740 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdf.t2
  have f741 : G.Pos (G.R d) (G.R (G.R e)) (G.R a) := G.gpp f703 (G.d f607) (G.c f711) (G.d f31) (G.d qdf.t2)
  have f743 : G.Pos (G.R d) (G.R (G.R e)) (G.R u) := G.gpp f703 (G.d f417) (G.c f711) (G.d qud.t2) (G.d qdf.t2)
  have f747 : G.Pos (G.R d) (G.R (G.R f)) d := G.gpp f667 (G.d qdf.t2) (G.c f739) (G.c f36) (G.c f666)
  have f748 : G.Pos (G.R f) (G.R (G.R f)) (G.R a) := G.gpq f739 (G.d f133) (G.c f607) f734 (G.c qdf.t2)
  have f752 : G.Pos (G.R b) (G.R (G.R w)) (G.R e) := G.rotP rfl rfl rfl rwe.v0
  have f753 : G.Pos (G.R w) (G.R b) (G.R (G.R e)) := G.rotP rfl rfl rfl rwe.u1
  have f754 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R e)) := G.rotP rfl rfl rfl rwe.v1
  have f757 : G.Pos (G.R w) (G.R (G.R e)) (G.R a) := G.gpq (G.d f652) (G.d f110) (G.c f601) (G.c rwe.v2) f627
  have f761 : G.Pos (G.R w) (G.R (G.R e)) (G.R v) := G.gpq (G.d f652) (G.d rvw.v1) (G.d f522) (G.c rwe.v2) f627
  have f765 : G.Pos (G.R e) (G.R (G.R w)) e := G.gpn (G.d f176) (G.c f632) (G.d qwe.t2) (G.d f752) f482
  have f766 : G.Pos (G.R f) (G.R (G.R w)) (G.R e) := G.rotP rfl rfl rfl bwef.v0
  have f770 : G.Pos (G.R b) (G.R (G.R w)) (G.R f) := G.rotP rfl rfl rfl rwf.v0
  have f771 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R f)) := G.rotP rfl rfl rfl rwf.v1
  have f783 : G.Pos (G.R b) (G.R e) (G.R f) := G.rotP rfl rfl rfl ref.u0
  have f786 : G.Pos (G.R e) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl ref.v0
  have f787 : G.Pos (G.R b) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl ref.u1
  have f788 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl ref.v1
  have f789 : G.Pos (G.R b) (G.R e) f := G.rotP rfl rfl (G.cube f).symm ref.u2
  have f790 : G.Pos e (G.R e) (G.R (G.R f)) := G.gpp (G.d f678) (G.c ref.u2) f42 (G.d f715) f674
  have f791 : G.Pos (G.R e) (G.R (G.R b)) f := G.rotP rfl rfl (G.cube f).symm ref.v2
  have f792 : G.Pos (G.R (G.R f)) e (G.R (G.R w)) := G.gpp (G.d ref.v2) (G.c f665) (G.c f715) (G.d f771) (G.d f724)
  have f793 : G.Pos G.O (G.R f) (G.R e) := G.rotP G.RO.symm rfl rfl qef.o1
  have f795 : G.Pos (G.R f) (G.R e) f := G.gpp (G.c f793) (G.d qef.t1) (G.c qef.t2) (G.d nf) (G.d qef.o2)
  have f796 : G.Pos (G.R f) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl qef.t1
  have f797 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl qef.t2
  have f798 : G.Pos (G.R e) (G.R (G.R f)) (G.R a) := G.gpp (G.c f790) f713 (G.c f796) (G.d f41) (G.d qef.t2)
  have f800 : G.Pos (G.R e) (G.R (G.R b)) e := G.gpp f791 (G.d qef.t2) f786 (G.c f44) (G.c f795)
  have f806 : G.Pos (G.R e) (G.R (G.R w)) (G.R (G.R f)) := G.gpn (G.c f796) f765 (G.c f790) (G.d f766) (G.d qef.t2)
  have f809 : G.Pos (G.R y) (G.R (G.R y)) (G.R a) := G.rotP rfl rfl rfl ta.t0
  have f810 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl ta.t1
  have f811 : G.Pos (G.R y) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm ta.t2
  have f812 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.rotP rfl rfl rfl tb.t0
  have f813 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl tb.t1
  have f814 : G.Pos (G.R y) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm tb.t2
  have f815 : G.Pos (G.R y) (G.R (G.R y)) (G.R u) := G.rotP rfl rfl rfl tu.t0
  have f816 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl tu.t1
  have f817 : G.Pos (G.R y) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm tu.t2
  have f819 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl tv.t1
  have f822 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl tw.t1
  have f824 : G.Pos (G.R y) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl td.t0
  have f825 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl td.t1
  have f826 : G.Pos (G.R y) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm td.t2
  have f827 : G.Pos (G.R y) (G.R (G.R y)) (G.R e) := G.rotP rfl rfl rfl te.t0
  have f828 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R e)) := G.rotP rfl rfl rfl te.t1
  have f829 : G.Pos (G.R y) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm te.t2
  have f830 : G.Pos (G.R y) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl tf.t0
  have f831 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R f)) := G.rotP rfl rfl rfl tf.t1
  have f832 : G.Pos (G.R y) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm tf.t2
  have f834 : G.Pos (G.R (G.R a)) G.O (G.R u) := G.gpp (G.d f0) (G.d f261) (G.d f58) (G.d f90) (G.d f69)
  have f836 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f79 (G.d f54) (G.c f69) (G.c f13) (G.c f58)
  have f837 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f13) (G.d hab.t2) f836 (G.d nb) (G.d f54)
  have f838 : G.Pos (G.R b) (G.R (G.R b)) (G.R u) := G.gpp (G.c f13) (G.c f82) f836 (G.c f231) (G.d f54)
  have f839 : G.Pos (G.R b) (G.R (G.R b)) (G.R v) := G.gpp (G.c f13) (G.c f92) f836 (G.c f264) (G.d f54)
  have f842 : G.Pos (G.R b) (G.R d) G.O := G.gpp f134 (G.d f54) (G.c f605) (G.c f13) f836
  have f844 : G.Pos (G.R b) (G.R e) G.O := G.gpp f171 (G.d f54) f680 (G.c f13) f836
  have f846 : G.Pos (G.R b) (G.R f) G.O := G.gpp f199 (G.d f54) f727 (G.c f13) f836
  have f851 : G.Pos G.O (G.R b) (G.R (G.R v)) := G.gpq (G.d f264) f510 f19 (G.d f842) (G.d f308)
  have f853 : G.Pos (G.R (G.R w)) G.O (G.R b) := G.gpp (G.d f23) (G.d f614) (G.d f625) (G.d f639) (G.d f637)
  have f855 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f393 (G.c f374) (G.c f371) (G.c f28) (G.c f391)
  have f858 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f372 (G.c f28) f647 f393 (G.c f391)
  have f859 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f640 (G.c f842) (G.c f614) (G.c f28) (G.c f625)
  have f864 : G.Pos (G.R d) (G.R (G.R f)) (G.R a) := G.gpp f747 (G.d f605) (G.c f724) (G.d f31) (G.d f153)
  have f871 : G.Pos (G.R e) (G.R (G.R b)) (G.R a) := G.gpp f800 (G.c f680) (G.c f171) (G.d f41) (G.d f176)
  have f876 : G.Pos f (G.R e) b := G.gpm (G.c cf.d2) (G.d f44) (G.d f789) (G.d ref.u0) (G.d ref.v0)
  have f880 : G.Pos (G.R f) f (G.R b) := G.gpq (G.d nf) (G.c f727) (G.c f846) (G.d f50) (G.c f376)
  have f881 : G.Pos f (G.R f) b := G.gpq (G.c f880) (G.d ruf.u0) (G.c cf.d2) f51 f200
  have f883 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f54
  have f885 : G.Pos (G.R b) (G.R (G.R v)) b := G.gpp (G.c f851) (G.d hab.t2) (G.c f546) (G.d nb) (G.d f54)
  have f886 : G.Pos (G.R b) (G.R (G.R w)) b := G.gpp (G.d f853) (G.d hab.t2) f622 (G.d nb) (G.d f54)
  have f887 : G.Pos (G.R b) (G.R d) b := G.gpp f842 (G.d hab.t2) (G.c f605) (G.d nb) (G.d f54)
  have f888 : G.Pos (G.R b) (G.R e) b := G.gpp f844 (G.d hab.t2) f680 (G.d nb) (G.d f54)
  have f889 : G.Pos (G.R b) (G.R f) b := G.gpp f846 (G.d hab.t2) f727 (G.d nb) (G.d f54)
  have f890 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f58
  have f891 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f883) (G.d f69) (G.c f79) (G.d f0) (G.d f58)
  have f892 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R u) := G.gpp (G.c f883) (G.d f261) (G.c f79) f834 (G.d f58)
  have f899 : G.Pos b (G.R b) u := G.gpq hab.t2 (G.c ruv.u2) (G.d f63) (G.d f885) f266
  have f900 : G.Pos b (G.R b) v := G.gpq hab.t2 (G.c rvw.u2) (G.d f64) (G.d f886) f111
  have f901 : G.Pos b (G.R b) w := G.gpq hab.t2 (G.c rwe.u1) (G.d f65) (G.d f888) f113
  have f902 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f69
  have f903 : G.Pos (G.R a) (G.R u) (G.R (G.R b)) := G.gpq f82 (G.d f891) (G.d f836) f90 f69
  have f906 : G.Pos (G.R a) (G.R f) (G.R (G.R b)) := G.gpq (G.d f727) (G.d f891) (G.d f836) f203 f69
  have f907 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f902 (G.d f69) (G.c f79) (G.c f155) f891
  have f908 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f155) (G.d f261) f907 (G.d f90) (G.d f69)
  have f909 : G.Pos (G.R (G.R a)) a (G.R v) := G.gpp (G.c f155) (G.d f263) f907 (G.d f93) (G.d f69)
  have f910 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f155) (G.c f141) f907 (G.d f100) (G.d f69)
  have f911 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f155) (G.c f104) f907 (G.d f154) (G.d f69)
  have f912 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f155) (G.c f159) f907 (G.d f177) (G.d f69)
  have f913 : G.Pos (G.R (G.R a)) a (G.R f) := G.gpp (G.c f155) (G.c f195) f907 (G.d f203) (G.d f69)
  have f914 : G.Pos (G.R b) (G.R (G.R a)) u := G.gpp (G.d f907) (G.c f76) (G.c f69) (G.d f70) (G.c f59)
  have f915 : G.Pos (G.R b) (G.R (G.R a)) v := G.gpp (G.d f907) (G.c f77) (G.c f69) (G.d f71) (G.c f59)
  have f916 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f104 (G.c f608) (G.c f69) (G.d f859) (G.c f605)
  have f917 : G.Pos u (G.R u) (G.R (G.R a)) := G.gpq (G.d f186) (G.d f914) (G.d f178) (G.d f230) (G.d f76)
  have f918 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f79
  have f919 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R b)) := G.gpq f623 f171 f79 f752 f159
  have f920 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f890) (G.d f79) (G.c f902) (G.d f13) (G.d f883)
  have f924 : G.Pos (G.R (G.R b)) (G.R (G.R w)) (G.R (G.R a)) := G.gpq (G.d f919) (G.d f693) (G.d f79) (G.c f615) (G.d f134)
  have f926 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl f82
  have f929 : G.Pos a (G.R w) (G.R (G.R b)) := G.gpq (G.d f83) (G.c f920) (G.c f918) (G.c f139) (G.d f14)
  have f930 : G.Pos a u (G.R (G.R b)) := G.gpq cu.c1 f929 (G.c f918) f206 (G.d f83)
  have f931 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f108) f929 (G.c f918) (G.d f323) (G.d f83)
  have f932 : G.Pos a v (G.R (G.R b)) := G.gpq cv.c1 f929 (G.c f918) f209 (G.d f83)
  have f934 : G.Pos a w (G.R (G.R b)) := G.gpq cw.c1 f929 (G.c f918) (G.d f24) (G.d f83)
  have f935 : G.Pos a d (G.R (G.R b)) := G.gpq f55 f929 (G.c f918) (G.d f156) (G.d f83)
  have f936 : G.Pos a e (G.R (G.R b)) := G.gpq (G.d f56) f929 (G.c f918) lwe.u1 (G.d f83)
  have f937 : G.Pos a f (G.R (G.R b)) := G.gpq (G.d f57) f929 (G.c f918) lwf.u1 (G.d f83)
  have f938 : G.Pos b (G.R w) (G.R (G.R b)) := G.gpp (G.c f103) (G.d f918) f83 (G.d f837) f14
  have f939 : G.Pos b (G.R u) (G.R (G.R b)) := G.gpp ruw.v1 (G.d f918) f108 f938 f83
  have f941 : G.Pos b d (G.R (G.R b)) := G.gpp rdw.u1 (G.d f918) (G.c f55) f938 f83
  have f944 : G.Pos (G.R w) (G.R (G.R b)) w := G.gpp (G.c f929) (G.c f96) (G.c f938) (G.c f24) (G.c f83)
  have f945 : G.Pos (G.R w) (G.R d) a := G.gpp (G.d f613) (G.c f83) f627 (G.c f929) (G.c f938)
  have f949 : G.Pos (G.R w) (G.R (G.R u)) a := G.gpp f406 (G.c f83) f435 f945 f627
  have f954 : G.Pos (G.R (G.R a)) (G.R (G.R u)) a := G.rotP rfl rfl (G.cube a).symm f90
  have f955 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R u)) := G.rotP rfl rfl rfl f91
  have f957 : G.Pos b f (G.R (G.R b)) := G.gpq ruf.v0 (G.d f837) f939 cf.d2 (G.c f91)
  have f961 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R a) := G.gpp f954 (G.d f93) (G.c f226) (G.c f155) f909
  have f963 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R u) := G.gpp f961 (G.c f220) (G.c f226) (G.d f90) (G.d f93)
  have f965 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R v)) := G.rotP rfl rfl rfl f94
  have f967 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp f110 cw.c3 (G.d f65) f938 f96
  have f977 : G.Pos w b (G.R d) := G.gpp (G.d f96) (G.d f621) (G.d cw.c3) (G.d f630) (G.d f944)
  have f978 : G.Pos w e (G.R (G.R b)) := G.gpq rwe.u0 (G.d f944) (G.d cw.c3) qwe.t1 (G.d f96)
  have f980 : G.Pos w e (G.R d) := G.gpq rwe.u0 (G.d f630) f977 qwe.t1 (G.d f96)
  have f981 : G.Pos w (G.R w) (G.R (G.R e)) := G.gpq (G.d f96) (G.d f656) rwe.u2 (G.d f630) f977
  have f983 : G.Pos w (G.R w) (G.R (G.R f)) := G.gpq (G.d f96) (G.d f667) rwf.u2 (G.d f630) f977
  have f984 : G.Pos w e (G.R (G.R e)) := G.gpq rwe.u0 f981 rwe.u2 qwe.t1 (G.d f96)
  have f985 : G.Pos w e (G.R (G.R f)) := G.gpq rwe.u0 f983 rwf.u2 qwe.t1 (G.d f96)
  have f991 : G.Pos w (G.R f) (G.R (G.R b)) := G.gpp (G.d f666) (G.c f934) f98 (G.d f621) (G.c ldw.u1)
  have f992 : G.Pos w (G.R f) (G.R (G.R e)) := G.gpq f99 (G.d f656) f984 (G.d f666) f980
  have f993 : G.Pos w (G.R f) (G.R (G.R f)) := G.gpq f99 (G.d f667) f985 (G.d f666) f980
  have f994 : G.Pos e (G.R (G.R f)) a := G.gpq (G.d f737) (G.c lwe.u0) f194 (G.c f985) (G.c f99)
  have f996 : G.Pos e (G.R f) (G.R (G.R b)) := G.gpp f689 (G.c f978) (G.c f99) (G.d f681) (G.c f980)
  have f999 : G.Pos e (G.R u) (G.R (G.R f)) := G.gpp f168 (G.c f985) buwe.v0 (G.d f737) (G.c f99)
  have f1003 : G.Pos e d (G.R (G.R f)) := G.gpp (G.d bdef.v0) (G.c f985) bdwe.u0 (G.d f737) (G.c f99)
  have f1004 : G.Pos e (G.R f) (G.R (G.R e)) := G.gpp qef.t2 (G.c f984) (G.c f99) (G.d f687) f40
  have f1008 : G.Pos (G.R f) (G.R (G.R e)) b := G.gpp (G.c f992) (G.d ref.u1) (G.c f1004) (G.d rwf.u1) (G.d f99)
  have f1009 : G.Pos (G.R f) (G.R (G.R f)) b := G.gpp (G.c f993) (G.d ref.u1) f737 (G.d rwf.u1) (G.d f99)
  have f1010 : G.Pos (G.R f) w (G.R b) := G.gpq (G.c f991) (G.d ref.v1) (G.c f199) (G.d f99) (G.c f996)
  have f1015 : G.Pos (G.R (G.R a)) (G.R (G.R w)) a := G.rotP rfl rfl (G.cube a).symm f100
  have f1016 : G.Pos (G.R a) (G.R u) (G.R (G.R u)) := G.gpq (G.c f324) (G.d f961) f378 f90 f100
  have f1018 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R a) := G.gpp f1015 (G.d f100) (G.c f642) (G.c f155) f910
  have f1019 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R u) := G.gpp f1018 (G.d f325) (G.c f642) (G.d f90) (G.d f100)
  have f1027 : G.Pos w (G.R a) (G.R (G.R e)) := G.gpq (G.c f65) f992 rwe.u2 f102 rwf.u1
  have f1028 : G.Pos w (G.R a) (G.R (G.R f)) := G.gpq (G.c f65) f993 rwf.u2 f102 rwf.u1
  have f1030 : G.Pos w (G.R b) (G.R (G.R e)) := G.gpq (G.d f78) f992 f1027 (G.c f1010) f102
  have f1031 : G.Pos w (G.R b) (G.R (G.R f)) := G.gpq (G.d f78) f993 f1028 (G.c f1010) f102
  have f1032 : G.Pos w (G.R u) (G.R (G.R e)) := G.gpq luw.v1 f992 f1027 f316 f102
  have f1041 : G.Pos b (G.R b) (G.R (G.R e)) := G.gpq (G.c f103) (G.d f1008) rwe.v2 (G.d f889) rwf.v1
  have f1042 : G.Pos b (G.R b) (G.R (G.R f)) := G.gpq (G.c f103) (G.d f1009) rwf.v2 (G.d f889) rwf.v1
  have f1043 : G.Pos (G.R b) (G.R (G.R e)) e := G.gpp (G.c f1041) (G.d f167) (G.c f753) (G.d ce.d2) f103
  have f1045 : G.Pos (G.R b) (G.R (G.R f)) f := G.gpp (G.c f1042) f172 f617 (G.d cf.d2) f103
  have f1046 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f104
  have f1047 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R b) := G.gpq f926 (G.c f104) (G.c f79) (G.c f372) (G.c f693)
  have f1049 : G.Pos (G.R b) (G.R d) a := G.gpq f104 (G.d f920) (G.d f907) f134 f79
  have f1050 : G.Pos (G.R b) (G.R d) u := G.gpq f104 (G.d f70) f914 f1049 (G.d f907)
  have f1052 : G.Pos (G.R b) (G.R d) v := G.gpq f104 (G.d f71) f915 f1049 (G.d f907)
  have f1057 : G.Pos (G.R d) a (G.R e) := G.gpn f645 (G.c f1049) (G.c f671) (G.d f911) (G.d f104)
  have f1058 : G.Pos (G.R d) a (G.R f) := G.gpn f646 (G.c f1049) (G.c f719) (G.d f911) (G.d f104)
  have f1060 : G.Pos (G.R d) (G.R (G.R u)) u := G.gpm f377 (G.d f382) f372 (G.c f1050) (G.d f104)
  have f1069 : G.Pos (G.R a) (G.R u) (G.R (G.R w)) := G.gpp f90 (G.c f111) f106 (G.d f1018) f80
  have f1072 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq hab.t1 f931 (G.c f918) (G.d f179) (G.d f108)
  have f1073 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f108) (G.d f902) (G.c f918) (G.c f908) f931
  have f1074 : G.Pos a u (G.R (G.R a)) := G.gpq cu.c1 (G.c f908) f1073 f204 (G.d f108)
  have f1075 : G.Pos a v (G.R (G.R a)) := G.gpq cv.c1 (G.c f908) f1073 luv.u1 (G.d f108)
  have f1077 : G.Pos a w (G.R (G.R a)) := G.gpq cw.c1 (G.c f908) f1073 luw.u1 (G.d f108)
  have f1078 : G.Pos a (G.R u) (G.R (G.R w)) := G.gpq (G.d f108) (G.d f1015) (G.d f88) (G.c f908) f1073
  have f1079 : G.Pos a d (G.R (G.R a)) := G.gpq f55 (G.c f908) f1073 lud.u1 (G.d f108)
  have f1080 : G.Pos a e (G.R (G.R a)) := G.gpq (G.d f56) (G.c f908) f1073 lue.u1 (G.d f108)
  have f1081 : G.Pos a f (G.R (G.R a)) := G.gpq (G.d f57) (G.c f908) f1073 luf.u1 (G.d f108)
  have f1088 : G.Pos (G.R u) (G.R (G.R b)) u := G.gpp (G.c f931) (G.c f120) (G.c f939) (G.d f204) (G.c f108)
  have f1112 : G.Pos (G.R (G.R w)) a (G.R a) := G.gpp (G.c f88) (G.d f1069) (G.d f1078) (G.d f111) (G.d ruw.v2)
  have f1116 : G.Pos (G.R d) (G.R (G.R b)) b := G.gpp f621 (G.d f112) f691 (G.d f977) (G.d ldw.v1)
  have f1117 : G.Pos (G.R d) (G.R (G.R e)) b := G.gpp f656 (G.d f112) f741 (G.d f977) (G.d ldw.v1)
  have f1118 : G.Pos (G.R d) (G.R (G.R f)) b := G.gpp f667 (G.d f112) f864 (G.d f977) (G.d ldw.v1)
  have f1122 : G.Pos b (G.R e) (G.R (G.R e)) := G.gpq f113 (G.d f1117) f114 (G.d f677) f112
  have f1123 : G.Pos b (G.R e) (G.R (G.R f)) := G.gpq f113 (G.d f1118) f116 (G.d f677) f112
  have f1125 : G.Pos b f (G.R (G.R e)) := G.gpq cf.d1 f1122 f114 (G.d f876) f113
  have f1131 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f902 (G.d f118) f892 (G.d f1073) f908
  have f1132 : G.Pos (G.R (G.R a)) (G.R (G.R u)) b := G.gpp f954 (G.d f118) f963 (G.d f1073) f908
  have f1134 : G.Pos (G.R (G.R a)) (G.R (G.R w)) b := G.gpp f1015 (G.d f118) f1019 (G.d f1073) f908
  have f1137 : G.Pos (G.R (G.R a)) (G.R (G.R b)) f := G.gpp f1131 (G.d f196) f892 (G.d f137) (G.d f118)
  have f1138 : G.Pos (G.R (G.R a)) (G.R (G.R u)) d := G.gpp f1132 (G.d f124) f963 (G.d f117) (G.d f118)
  have f1145 : G.Pos (G.R (G.R a)) (G.R (G.R w)) e := G.gpp f1134 (G.d f163) f1019 (G.d f136) (G.d f118)
  have f1147 : G.Pos b (G.R (G.R a)) u := G.gpq f118 cu.c3 f120 (G.d f1131) f939
  have f1148 : G.Pos b (G.R (G.R a)) v := G.gpq f118 cv.c3 ruv.v0 (G.d f1131) f939
  have f1149 : G.Pos b (G.R (G.R a)) w := G.gpq f118 cw.c3 ruw.v0 (G.d f1131) f939
  have f1152 : G.Pos (G.R (G.R a)) u e := G.gpp (G.c f1147) (G.d f164) (G.c f233) (G.d f136) (G.d f119)
  have f1153 : G.Pos (G.R (G.R a)) u f := G.gpp (G.c f1147) (G.d f197) (G.c f233) (G.d f137) (G.d f119)
  have f1155 : G.Pos (G.R (G.R a)) v e := G.gpp (G.c f1148) (G.d f164) (G.c f255) (G.d f136) (G.d f119)
  have f1156 : G.Pos (G.R (G.R a)) v f := G.gpp (G.c f1148) (G.d f197) (G.c f255) (G.d f137) (G.d f119)
  have f1157 : G.Pos (G.R (G.R a)) w e := G.gpp (G.c f1149) (G.d f164) (G.c f256) (G.d f136) (G.d f119)
  have f1158 : G.Pos (G.R (G.R a)) w f := G.gpp (G.c f1149) (G.d f197) (G.c f256) (G.d f137) (G.d f119)
  have f1159 : G.Pos u (G.R a) (G.R (G.R b)) := G.gpq (G.c f63) (G.d f1088) (G.d cu.c3) (G.d f186) (G.d f120)
  have f1161 : G.Pos u v (G.R (G.R a)) := G.gpq ruv.u0 f917 (G.d f1147) quv.t1 (G.d f120)
  have f1162 : G.Pos u w (G.R (G.R a)) := G.gpq ruw.u0 f917 (G.d f1147) quw.t1 (G.d f120)
  have f1164 : G.Pos u d (G.R (G.R b)) := G.gpq rud.u0 (G.d f1088) (G.d cu.c3) qud.t1 (G.d f120)
  have f1166 : G.Pos u f (G.R (G.R b)) := G.gpq ruf.u0 (G.d f1088) (G.d cu.c3) quf.t1 (G.d f120)
  have f1172 : G.Pos v w (G.R (G.R a)) := G.gpq rvw.u0 (G.d f255) (G.d f1148) qvw.t1 (G.d f122)
  have f1182 : G.Pos (G.R (G.R a)) (G.R (G.R u)) w := G.gpp f954 (G.c f126) f1138 (G.d f1077) (G.d f1079)
  have f1188 : G.Pos e (G.R (G.R a)) (G.R (G.R f)) := G.gpq (G.d f127) (G.c f792) f1003 (G.d f1145) bdwe.u2
  have f1192 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f134
  have f1193 : G.Pos (G.R b) (G.R (G.R b)) u := G.gpq f134 (G.d f70) f1050 (G.d f920) f1049
  have f1197 : G.Pos (G.R b) (G.R f) a := G.gpq f719 (G.d f920) f1049 f199 f134
  have f1200 : G.Pos (G.R b) (G.R f) u := G.gpq f719 f1193 f1050 f199 f134
  have f1204 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f920 (G.d f693) (G.c f902) (G.d f134) (G.d f79)
  have f1205 : G.Pos (G.R (G.R b)) u (G.R d) := G.gpq (G.d f930) (G.d f134) f1204 (G.c f1193) f920
  have f1208 : G.Pos (G.R (G.R b)) a (G.R e) := G.gpp f920 (G.c f672) f1204 (G.d f171) (G.d f134)
  have f1209 : G.Pos (G.R (G.R b)) a (G.R f) := G.gpp f920 (G.c f721) f1204 (G.d f199) (G.d f134)
  have f1211 : G.Pos (G.R (G.R b)) b (G.R (G.R w)) := G.gpp (G.c f837) (G.c f615) (G.c f1116) (G.d f919) (G.d f134)
  have f1218 : G.Pos (G.R (G.R b)) (G.R f) (G.R (G.R u)) := G.gpq (G.d f199) (G.d f696) f955 (G.c f721) (G.d f134)
  have f1241 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R v) := G.gpp (G.c f1188) (G.d f263) (G.c f730) (G.d f164) (G.c f142)
  have f1243 : G.Pos (G.R u) (G.R (G.R f)) f := G.gpq f493 (G.c buef.v0) (G.d f146) (G.c f999) (G.d f145)
  have f1247 : G.Pos f d (G.R (G.R f)) := G.gpq budf.v0 (G.d f1045) (G.d f1243) (G.d rdf.v0) (G.c f146)
  have f1248 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f154
  have f1251 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f1248 (G.d f154) (G.c f858) (G.c f155) f911
  have f1255 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpq hab.t1 (G.d f1248) (G.d f250) (G.d f155) f1073
  have f1256 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq (G.d f59) (G.d f1248) f1255 (G.c f907) (G.d f155)
  have f1257 : G.Pos a (G.R u) (G.R (G.R d)) := G.gpq (G.d f179) (G.d f1248) f1255 (G.c f908) (G.d f155)
  have f1258 : G.Pos a (G.R a) (G.R (G.R u)) := G.gpq cv.c2 (G.d f954) luv.u2 (G.d f155) f1075
  have f1259 : G.Pos a (G.R e) (G.R (G.R u)) := G.gpq (G.d f185) (G.d f954) f1258 (G.c f912) (G.d f155)
  have f1260 : G.Pos a (G.R f) (G.R (G.R u)) := G.gpq (G.d f212) (G.d f954) f1258 (G.c f913) (G.d f155)
  have f1266 : G.Pos a (G.R w) (G.R (G.R d)) := G.gpq (G.d f183) (G.d f1248) f1255 (G.c f910) (G.d f155)
  have f1267 : G.Pos a (G.R d) (G.R (G.R w)) := G.gpq (G.d f184) (G.d f1015) (G.c f1112) (G.c f911) (G.d f155)
  have f1268 : G.Pos a (G.R e) (G.R (G.R w)) := G.gpq (G.d f185) (G.d f1015) (G.c f1112) (G.c f912) (G.d f155)
  have f1271 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f184) (G.d f1248) f1255 (G.c f911) (G.d f155)
  have f1272 : G.Pos a (G.R e) (G.R (G.R d)) := G.gpq (G.d f185) (G.d f1248) f1255 (G.c f912) (G.d f155)
  have f1273 : G.Pos a (G.R f) (G.R (G.R d)) := G.gpq (G.d f212) (G.d f1248) f1255 (G.c f913) (G.d f155)
  have f1275 : G.Pos (G.R a) (G.R (G.R u)) u := G.gpq (G.d f961) (G.d cu.c2) f178 (G.c f1258) f155
  have f1276 : G.Pos (G.R a) (G.R (G.R d)) u := G.gpq (G.d f1251) (G.d cu.c2) f178 (G.c f1255) f155
  have f1282 : G.Pos (G.R (G.R a)) (G.R (G.R d)) b := G.gpp f1248 (G.c f80) f1251 (G.d f1073) (G.c f155)
  have f1283 : G.Pos (G.R (G.R a)) (G.R (G.R b)) u := G.gpp f902 (G.c f178) f891 (G.d f1074) (G.c f155)
  have f1285 : G.Pos (G.R (G.R a)) (G.R (G.R u)) u := G.gpp f954 (G.c f178) f961 (G.d f1074) (G.c f155)
  have f1288 : G.Pos (G.R (G.R a)) (G.R (G.R d)) u := G.gpp f1248 (G.c f178) f1251 (G.d f1074) (G.c f155)
  have f1298 : G.Pos (G.R (G.R a)) (G.R (G.R d)) e := G.gpp f1248 (G.c f160) f1251 (G.d f1080) (G.c f155)
  have f1299 : G.Pos (G.R (G.R a)) (G.R (G.R d)) f := G.gpp f1248 (G.c f161) f1251 (G.d f1081) (G.c f155)
  have f1301 : G.Pos a d (G.R (G.R d)) := G.gpq f55 f1266 (G.d f250) (G.d f156) (G.d f83)
  have f1302 : G.Pos a u (G.R (G.R u)) := G.gpq lud.u0 (G.d f949) lud.u2 f206 (G.d f156)
  have f1303 : G.Pos a u (G.R (G.R d)) := G.gpq lud.u0 f1266 f1301 f206 (G.d f156)
  have f1304 : G.Pos a (G.R u) (G.R (G.R u)) := G.gpq lud.u1 (G.d f949) lud.u2 (G.d f323) (G.d f156)
  have f1305 : G.Pos a v (G.R (G.R d)) := G.gpq lvd.u0 f1266 f1301 f209 (G.d f156)
  have f1306 : G.Pos (G.R w) (G.R (G.R d)) d := G.gpp (G.c f1266) (G.d f131) (G.c f603) (G.c f156) (G.c f183)
  have f1316 : G.Pos d (G.R (G.R d)) b := G.gpq (G.d f1306) (G.d f55) (G.c rdw.u1) (G.c f1301) f156
  have f1327 : G.Pos (G.R e) (G.R (G.R u)) u := G.gpp (G.c f1259) (G.d f240) (G.c f401) (G.d f208) (G.c f157)
  have f1340 : G.Pos (G.R f) (G.R (G.R u)) u := G.gpp (G.c f1260) (G.d f241) (G.c f403) (G.d f370) (G.c f158)
  have f1350 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f159
  have f1353 : G.Pos e (G.R b) (G.R (G.R d)) := G.gpq (G.d f61) (G.d f1298) lde.v2 (G.d f142) (G.d f160)
  have f1356 : G.Pos f (G.R (G.R d)) b := G.gpm (G.c f137) ldf.v2 (G.d f1299) (G.d cf.d1) (G.d f161)
  have f1361 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f171
  have f1364 : G.Pos (G.R b) (G.R (G.R d)) u := G.gpp (G.c f1256) (G.c f173) (G.c f1353) (G.d f70) (G.d f74)
  have f1365 : G.Pos (G.R b) (G.R (G.R d)) b := G.gpp f1364 (G.d ce.d2) (G.c f1353) (G.c f899) (G.c f173)
  have f1368 : G.Pos u (G.R u) (G.R (G.R d)) := G.gpq que.t1 (G.d f1364) bude.u2 (G.d f230) (G.d f173)
  have f1377 : G.Pos w (G.R (G.R e)) a := G.gpm (G.c f72) f984 f1030 (G.d lwe.u0) (G.d f175)
  have f1378 : G.Pos w (G.R (G.R f)) a := G.gpm (G.c f72) f985 f1031 (G.d lwe.u0) (G.d f175)
  have f1383 : G.Pos e (G.R (G.R e)) a := G.gpq (G.d f1043) (G.c lwe.u0) (G.c f74) (G.c f984) f175
  have f1384 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f177
  have f1385 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R a) := G.gpp f1384 (G.d f177) (G.c f705) (G.c f155) f912
  have f1388 : G.Pos (G.R (G.R a)) (G.R (G.R e)) u := G.gpp f1384 (G.c f178) f1385 (G.d f1074) (G.c f155)
  have f1389 : G.Pos (G.R (G.R a)) (G.R (G.R e)) b := G.gpp f1388 (G.c f80) f1385 (G.c f1147) (G.c f178)
  have f1395 : G.Pos u (G.R a) (G.R (G.R e)) := G.gpq (G.c f63) (G.d f1388) rue.u2 (G.d f178) (G.d f1147)
  have f1398 : G.Pos u (G.R v) (G.R (G.R u)) := G.gpq (G.d f187) (G.d f1285) (G.d f1275) (G.d f233) (G.d f178)
  have f1403 : G.Pos u (G.R d) (G.R (G.R e)) := G.gpq (G.d f189) (G.d f1388) f1395 (G.d f377) (G.d f178)
  have f1406 : G.Pos (G.R a) (G.R (G.R e)) v := G.gpq (G.d f1385) (G.c luv.v0) f180 (G.c f1395) f178
  have f1409 : G.Pos (G.R a) (G.R (G.R e)) d := G.gpq (G.d f1385) (G.c lvd.v0) f105 f1406 f180
  have f1422 : G.Pos (G.R d) (G.R (G.R e)) a := G.gpp f654 (G.c f184) f741 (G.c f1267) f692
  have f1423 : G.Pos (G.R d) (G.R (G.R f)) a := G.gpp f665 (G.c f184) f864 (G.c f1267) f692
  have f1427 : G.Pos (G.R d) (G.R (G.R f)) u := G.gpp f1423 (G.c f189) f864 (G.d f207) (G.c f184)
  have f1428 : G.Pos (G.R d) (G.R (G.R f)) v := G.gpp f1427 (G.c f192) f864 (G.d f217) (G.c f189)
  have f1430 : G.Pos v (G.R a) (G.R (G.R f)) := G.gpq (G.c f64) (G.d f1428) rvf.u2 (G.d f192) rvd.u1
  have f1431 : G.Pos v (G.R b) (G.R (G.R f)) := G.gpq (G.d f77) (G.d f1428) f1430 (G.d f1052) (G.d f192)
  have f1439 : G.Pos a (G.R f) (G.R (G.R e)) := G.gpq (G.d f194) (G.d f1384) (G.d f1383) (G.c f913) f1080
  have f1440 : G.Pos a (G.R b) (G.R (G.R e)) := G.gpq f74 f1439 (G.d f1383) (G.d f1197) (G.d f194)
  have f1441 : G.Pos a u (G.R (G.R e)) := G.gpq lue.u0 f1439 (G.d f1383) f370 (G.d f194)
  have f1442 : G.Pos a (G.R u) (G.R (G.R e)) := G.gpq lue.u1 f1439 (G.d f1383) (G.d f359) (G.d f194)
  have f1443 : G.Pos a v (G.R (G.R e)) := G.gpq lve.u0 f1439 (G.d f1383) (G.d f222) (G.d f194)
  have f1447 : G.Pos a (G.R f) (G.R (G.R f)) := G.gpq (G.d f194) (G.d f1423) (G.d f994) (G.c f1058) lde.u1
  have f1449 : G.Pos (G.R (G.R b)) a (G.R (G.R f)) := G.rotP rfl (G.cube a).symm rfl f195
  have f1450 : G.Pos (G.R (G.R b)) (G.R (G.R f)) b := G.rotP rfl rfl (G.cube b).symm f199
  have f1454 : G.Pos v f (G.R (G.R f)) := G.gpq rvf.u0 f1431 rvf.u2 (G.d f201) (G.d f900)
  have f1458 : G.Pos f (G.R (G.R f)) a := G.gpq (G.d f1045) (G.c lvf.u0) (G.c f75) (G.c f1454) f201
  have f1460 : G.Pos (G.R (G.R a)) (G.R (G.R f)) a := G.rotP rfl rfl (G.cube a).symm f203
  have f1461 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpq cu.c2 f1442 f1441 (G.d f179) f204
  have f1462 : G.Pos a u (G.R (G.R f)) := G.gpq cu.c1 (G.d f1423) (G.d f87) f207 (G.d f89)
  have f1463 : G.Pos a (G.R b) (G.R (G.R f)) := G.gpq f70 (G.d f1423) f1462 (G.d f1049) f207
  have f1466 : G.Pos a (G.R w) (G.R (G.R f)) := G.gpq f206 (G.d f1423) f1462 (G.d f945) f207
  have f1467 : G.Pos a (G.R e) (G.R (G.R e)) := G.gpq f208 (G.d f1422) f1441 (G.c f1057) f207
  have f1468 : G.Pos a (G.R e) (G.R (G.R f)) := G.gpq f208 (G.d f1423) f1462 (G.c f1057) f207
  have f1469 : G.Pos u (G.R a) (G.R (G.R f)) := G.gpp (G.d f189) (G.c f1462) (G.c cu.c2) (G.d f1427) (G.c f207)
  have f1470 : G.Pos u (G.R b) (G.R (G.R f)) := G.gpp (G.d f1050) (G.c f1462) (G.c f70) (G.d f1427) (G.c f207)
  have f1474 : G.Pos a (G.R a) (G.R (G.R f)) := G.gpq cu.c2 f1468 f1462 (G.d f185) f208
  have f1475 : G.Pos a v (G.R (G.R f)) := G.gpq cv.c1 f1466 (G.d f87) f209 (G.d f83)
  have f1476 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R (G.R u)) := G.rotP rfl rfl rfl f215
  have f1477 : G.Pos (G.R (G.R v)) a (G.R (G.R u)) := G.rotP rfl (G.cube a).symm rfl f220
  have f1482 : G.Pos (G.R (G.R u)) (G.R (G.R v)) b := G.gpn (G.c f1132) (G.c f270) (G.c f274) (G.d f1476) (G.d f226)
  have f1483 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R v) := G.gpn (G.d f226) (G.d f955) (G.c f249) (G.d f926) (G.c f1047)
  have f1484 : G.Pos (G.R (G.R u)) (G.R (G.R b)) u := G.gpn (G.c f1285) f1483 (G.d f1398) (G.d f926) (G.d f226)
  have f1487 : G.Pos (G.R (G.R u)) (G.R (G.R b)) w := G.gpn (G.c f1182) f1483 (G.c f275) (G.d f926) (G.d f226)
  have f1492 : G.Pos (G.R (G.R u)) (G.R (G.R v)) u := G.gpn (G.c f1285) (G.c f270) (G.d f1398) (G.d f1476) (G.d f226)
  have f1494 : G.Pos (G.R (G.R u)) (G.R (G.R v)) w := G.gpn (G.c f1182) (G.c f270) (G.c f275) (G.d f1476) (G.d f226)
  have f1499 : G.Pos (G.R (G.R a)) (G.R (G.R f)) u := G.gpp f1460 (G.c f233) f1241 (G.d f1074) f909
  have f1500 : G.Pos (G.R (G.R a)) (G.R (G.R f)) b := G.gpp f1499 (G.d f119) f1241 (G.c f1147) (G.c f233)
  have f1504 : G.Pos b (G.R (G.R u)) a := G.gpq (G.d f234) f265 (G.c hab.t1) (G.d f1482) f266
  have f1505 : G.Pos b (G.R (G.R u)) u := G.gpq (G.d f234) (G.c ruv.u2) (G.d f63) (G.d f1482) f266
  have f1511 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl f236
  have f1512 : G.Pos u w (G.R (G.R u)) := G.gpq ruw.u0 (G.d f1327) (G.d f1505) f237 rue.u1
  have f1522 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R b)) := G.gpm (G.c f1192) (G.d f1255) (G.d f251) (G.d f1046) (G.c f250)
  have f1524 : G.Pos (G.R (G.R d)) (G.R b) (G.R (G.R b)) := G.gpm (G.c f1192) (G.d f1256) (G.c f1365) (G.d f1046) (G.c f250)
  have f1525 : G.Pos (G.R (G.R d)) (G.R u) (G.R (G.R b)) := G.gpm (G.c f1192) (G.d f1257) (G.d rud.v2) (G.d f1046) (G.c f250)
  have f1528 : G.Pos (G.R (G.R d)) d (G.R (G.R b)) := G.gpm (G.c f1192) (G.d f1301) (G.c f1316) (G.d f1046) (G.c f250)
  have f1531 : G.Pos (G.R (G.R d)) f (G.R (G.R b)) := G.gpm (G.c f1192) (G.d ldf.u2) (G.c f1356) (G.d f1046) (G.c f250)
  have f1548 : G.Pos (G.R (G.R v)) (G.R (G.R b)) b := G.gpn (G.c f1482) (G.d f965) (G.c f885) (G.d f1511) (G.d f259)
  have f1558 : G.Pos b (G.R (G.R v)) (G.R (G.R e)) := G.gpp (G.d f1548) f85 f265 (G.d f1361) (G.d f918)
  have f1559 : G.Pos b (G.R (G.R v)) (G.R (G.R f)) := G.gpp (G.d f1548) f87 f265 (G.d f1450) (G.d f918)
  have f1563 : G.Pos b (G.R (G.R u)) (G.R (G.R e)) := G.gpp (G.d f1482) f85 f1504 f1558 f265
  have f1564 : G.Pos b (G.R (G.R u)) (G.R (G.R f)) := G.gpp (G.d f1482) f87 f1504 f1559 f265
  have f1604 : G.Pos (G.R (G.R u)) (G.R (G.R d)) (G.R (G.R v)) := G.rotP rfl rfl rfl f279
  have f1614 : G.Pos (G.R (G.R u)) (G.R (G.R d)) u := G.gpp f1604 (G.c f1060) (G.c f393) f1492 (G.c f292)
  have f1622 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R v)) := G.rotP rfl rfl rfl f310
  have f1629 : G.Pos (G.R (G.R u)) (G.R (G.R w)) a := G.gpp f1622 (G.c f949) (G.c f440) (G.d f1477) (G.c f322)
  have f1650 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R v)) := G.rotP rfl rfl rfl f334
  have f1655 : G.Pos (G.R (G.R u)) (G.R (G.R e)) u := G.gpp f1650 (G.c f1327) (G.c f476) f1492 (G.c f340)
  have f1656 : G.Pos (G.R (G.R u)) (G.R (G.R e)) w := G.gpp f1650 (G.c f458) (G.c f476) f1494 (G.c f340)
  have f1663 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R v)) := G.rotP rfl rfl rfl f352
  have f1668 : G.Pos (G.R (G.R u)) (G.R (G.R f)) u := G.gpp f1663 (G.c f1340) (G.c f501) f1492 (G.c f358)
  have f1669 : G.Pos (G.R (G.R u)) (G.R (G.R f)) w := G.gpp f1663 (G.c f461) (G.c f501) f1494 (G.c f358)
  have f1679 : G.Pos (G.R (G.R b)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f382
  have f1680 : G.Pos (G.R b) (G.R (G.R w)) (G.R (G.R d)) := G.gpp f919 (G.c f383) (G.c f426) (G.c f1524) f838
  have f1682 : G.Pos (G.R b) (G.R f) (G.R (G.R d)) := G.gpp f199 (G.c f383) (G.c f491) (G.c f1524) f838
  have f1691 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R (G.R d)) := G.rotP rfl rfl rfl f405
  have f1692 : G.Pos (G.R (G.R w)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f406
  have f1697 : G.Pos (G.R (G.R e)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f412
  have f1700 : G.Pos (G.R (G.R f)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f418
  have f1704 : G.Pos (G.R (G.R w)) (G.R (G.R u)) (G.R (G.R e)) := G.gpm (G.d f654) (G.d f434) (G.d f700) (G.c f754) (G.d f614)
  have f1705 : G.Pos (G.R (G.R w)) (G.R (G.R u)) (G.R (G.R f)) := G.gpm (G.d f665) (G.d f434) (G.d f700) (G.c f771) (G.d f614)
  have f1706 : G.Pos (G.R (G.R w)) (G.R (G.R e)) (G.R (G.R d)) := G.gpn (G.c f1691) (G.c f754) (G.c f1680) f1704 (G.d f434)
  have f1707 : G.Pos (G.R (G.R w)) (G.R (G.R f)) (G.R (G.R d)) := G.gpn (G.c f1691) (G.c f771) (G.c f1680) f1705 (G.d f434)
  have f1724 : G.Pos (G.R (G.R w)) (G.R (G.R f)) a := G.gpn (G.c f1629) (G.c f806) (G.d f1268) f1705 (G.d f451)
  have f1731 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl f464
  have f1732 : G.Pos (G.R (G.R b)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f465
  have f1733 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R b)) := G.gpq (G.d f1041) (G.d f1731) (G.c f1361) (G.d f470) (G.d f1563)
  have f1737 : G.Pos (G.R (G.R f)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f484
  have f1738 : G.Pos (G.R (G.R e)) (G.R f) (G.R (G.R b)) := G.gpq (G.c f1008) (G.d f1731) (G.c f1361) (G.d f487) (G.d f1563)
  have f1739 : G.Pos (G.R f) (G.R (G.R e)) (G.R b) := G.gpm (G.c f199) f487 (G.c f1738) (G.d f492) (G.c f1218)
  have f1740 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl f491
  have f1741 : G.Pos (G.R (G.R b)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f492
  have f1742 : G.Pos (G.R (G.R f)) (G.R b) (G.R (G.R b)) := G.gpq (G.d f1042) (G.d f1740) (G.c f1450) (G.d f497) (G.d f1564)
  have f1746 : G.Pos (G.R (G.R b)) v (G.R (G.R d)) := G.rotP rfl (G.cube v).symm rfl f506
  have f1758 : G.Pos (G.R (G.R b)) v (G.R (G.R e)) := G.rotP rfl (G.cube v).symm rfl f572
  have f1759 : G.Pos (G.R (G.R e)) (G.R v) (G.R (G.R b)) := G.gpq (G.d rve.v2) f1733 (G.c f1361) (G.d f573) (G.d f1041)
  have f1760 : G.Pos (G.R (G.R e)) (G.R w) (G.R (G.R b)) := G.gpq (G.c f761) f1733 f1759 (G.d f753) (G.d f573)
  have f1764 : G.Pos (G.R b) (G.R f) (G.R (G.R f)) := G.gpp f199 (G.c f594) (G.c f591) (G.c f1742) f839
  have f1765 : G.Pos (G.R (G.R b)) v (G.R (G.R f)) := G.rotP rfl (G.cube v).symm rfl f592
  have f1768 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R (G.R d)) := G.rotP rfl rfl rfl f601
  have f1769 : G.Pos (G.R (G.R w)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f602
  have f1772 : G.Pos (G.R (G.R b)) (G.R (G.R d)) w := G.rotP rfl rfl (G.cube w).symm f614
  have f1773 : G.Pos (G.R (G.R d)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f615
  have f1781 : G.Pos (G.R (G.R d)) (G.R (G.R e)) a := G.gpm (G.d f1769) (G.d f690) (G.d f1706) (G.d f1271) (G.d f640)
  have f1782 : G.Pos (G.R (G.R d)) (G.R (G.R f)) a := G.gpm (G.d f1769) (G.d f740) (G.d f1707) (G.d f1271) (G.d f640)
  have f1783 : G.Pos (G.R (G.R b)) (G.R (G.R e)) d := G.gpp f1361 (G.c f649) (G.c f679) (G.d f941) (G.c f1116)
  have f1784 : G.Pos (G.R (G.R b)) (G.R (G.R f)) d := G.gpp f1450 (G.c f649) (G.c f726) (G.d f941) (G.c f1116)
  have f1787 : G.Pos (G.R (G.R e)) (G.R (G.R d)) w := G.rotP rfl rfl (G.cube w).symm f653
  have f1791 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R a) := G.gpp f1787 (G.c f741) (G.c f690) (G.d f1027) (G.c f656)
  have f1792 : G.Pos (G.R (G.R e)) (G.R (G.R d)) b := G.gpp f1787 (G.c f1117) (G.c f690) (G.d rwe.u2) (G.c f656)
  have f1793 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R b) := G.gpp f1787 (G.d f676) (G.c f690) (G.d f1030) (G.c f656)
  have f1794 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R u) := G.gpp f1787 (G.c f743) (G.c f690) (G.d f1032) (G.c f656)
  have f1802 : G.Pos (G.R (G.R f)) (G.R (G.R d)) w := G.rotP rfl rfl (G.cube w).symm f660
  have f1803 : G.Pos (G.R (G.R e)) (G.R a) (G.R (G.R b)) := G.gpq (G.c f1409) f1760 (G.c f1783) (G.c f757) (G.c f661)
  have f1808 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R a) := G.gpp f1802 (G.c f864) (G.c f740) (G.d f1028) (G.c f667)
  have f1809 : G.Pos (G.R (G.R f)) (G.R (G.R d)) b := G.gpp f1802 (G.c f1118) (G.c f740) (G.d rwf.u2) (G.c f667)
  have f1810 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R b) := G.gpp f1802 (G.d f724) (G.c f740) (G.d f1031) (G.c f667)
  have f1818 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f671
  have f1821 : G.Pos (G.R (G.R b)) (G.R (G.R e)) f := G.gpp f1361 (G.c f728) (G.c f679) (G.d f957) (G.c f1116)
  have f1827 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R a) := G.gpp f1450 (G.c f691) (G.c f726) (G.d f967) (G.c f1116)
  have f1830 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f709
  have f1831 : G.Pos (G.R (G.R e)) (G.R (G.R f)) a := G.gpn (G.c f1422) (G.d f1737) (G.d f1441) (G.d f712) (G.d f1403)
  have f1832 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f719
  have f1833 : G.Pos (G.R (G.R b)) (G.R (G.R f)) f := G.gpp f1450 (G.c f728) (G.c f726) (G.d f957) (G.c f1116)
  have f1837 : G.Pos (G.R (G.R b)) w (G.R (G.R e)) := G.rotP rfl (G.cube w).symm rfl f752
  have f1839 : G.Pos (G.R (G.R b)) w (G.R (G.R f)) := G.rotP rfl (G.cube w).symm rfl f770
  have f1840 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f783
  have f1841 : G.Pos (G.R (G.R e)) b (G.R (G.R f)) := G.rotP rfl (G.cube b).symm rfl f786
  have f1842 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R b) := G.gpp (G.d f1841) (G.d f787) (G.c f797) (G.d f1042) (G.d f1123)
  have f1844 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R a) := G.gpn (G.c f1827) (G.c f797) (G.c f798) (G.d f1840) (G.d f788)
  have f1852 : G.Pos (G.R (G.R y)) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl f809
  have f1853 : G.Pos (G.R (G.R y)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f810
  have f1854 : G.Pos (G.R (G.R y)) y (G.R a) := G.rotP rfl (G.cube y).symm rfl f811
  have f1855 : G.Pos (G.R (G.R y)) y (G.R (G.R b)) := G.rotP rfl (G.cube y).symm rfl f812
  have f1856 : G.Pos (G.R (G.R y)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f813
  have f1857 : G.Pos (G.R (G.R y)) y (G.R b) := G.rotP rfl (G.cube y).symm rfl f814
  have f1858 : G.Pos (G.R (G.R y)) y (G.R (G.R u)) := G.rotP rfl (G.cube y).symm rfl f815
  have f1859 : G.Pos (G.R (G.R y)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f816
  have f1860 : G.Pos (G.R (G.R y)) y (G.R u) := G.rotP rfl (G.cube y).symm rfl f817
  have f1862 : G.Pos (G.R (G.R y)) y v := G.rotP rfl (G.cube y).symm (G.cube v).symm f819
  have f1865 : G.Pos (G.R (G.R y)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f822
  have f1867 : G.Pos (G.R (G.R y)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f824
  have f1868 : G.Pos (G.R (G.R y)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f825
  have f1869 : G.Pos (G.R (G.R y)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f826
  have f1870 : G.Pos (G.R (G.R y)) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl f827
  have f1871 : G.Pos (G.R (G.R y)) y e := G.rotP rfl (G.cube y).symm (G.cube e).symm f828
  have f1873 : G.Pos (G.R (G.R y)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f830
  have f1874 : G.Pos (G.R (G.R y)) y f := G.rotP rfl (G.cube y).symm (G.cube f).symm f831
  have f1875 : G.Pos (G.R (G.R y)) y (G.R f) := G.rotP rfl (G.cube y).symm rfl f832
  rcases G.gp ma (G.memR ma) my (rne01 na) (Dis.n00 disay) (Dis.n10 disay) with h | h
  · have h1876 := h
    have f1877 : G.Pos (G.R a) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl h1876
    have f1878 : G.Pos (G.R (G.R a)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f1877
    have g1879 : G.Pos a u y := by
      rcases G.gp ma mu my (Dis.n00 disau) (Dis.n00 disay) (Dis.n00 disuy) with h | h
      · exact h
      · exfalso
        have f11895 : G.Pos (G.R a) (G.R y) (G.R u) := G.rotP rfl rfl rfl h
        have f11896 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1074 (G.d f155) h cu.c2
        have f11897 : G.Pos a y b := G.gpn hab.t1 h cu.c1 h1876 cu.c2
        have f11900 : G.Pos a (G.R u) y := G.gpm h1876 f204 (G.d f179) h cu.c2
        have f11902 : G.Pos a y v := G.gpn cv.c2 h luv.u0 h1876 cu.c2
        have f11905 : G.Pos a y w := G.gpn cw.c2 h luw.u0 h1876 cu.c2
        have f11911 : G.Pos a y e := G.gpn ce.d3 h lue.u0 h1876 cu.c2
        have f11937 : G.Pos (G.R a) a (G.R y) := G.gpm f1877 f179 f155 f11895 f90
        have f11951 : G.Pos (G.R a) (G.R u) y := G.gpn (G.d ta.t1) f179 (G.c h1876) f11895 f11937
        have f11991 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f11896) ta.t2 (G.c f11897) ta.t0
        have f11998 : G.Pos b u y := G.gpq f1147 (G.d f11897) (G.c f11991) (G.c cu.c1) (G.c f1073)
        have f12000 : G.Pos b v y := G.gpq f1148 (G.d f11897) (G.c f11991) (G.c cv.c1) (G.c f1073)
        have f12002 : G.Pos b w y := G.gpq f1149 (G.d f11897) (G.c f11991) (G.c cw.c1) (G.c f1073)
        have f12049 : G.Pos (G.R u) y v := G.gpp (G.c f11900) (G.d luv.v1) (G.c f11951) (G.d luv.u1) (G.c f179)
        have f12051 : G.Pos (G.R u) y w := G.gpp (G.c f11900) (G.d luw.v1) (G.c f11951) (G.d luw.u1) (G.c f179)
        have f12055 : G.Pos (G.R u) y e := G.gpp (G.c f11900) (G.d lue.v1) (G.c f11951) (G.d lue.u1) (G.c f179)
        have f12060 : G.Pos y v (G.R a) := G.gpp (G.c f11902) (G.d f11951) (G.c f12049) (G.d h1876) (G.d f11900)
        have f12062 : G.Pos y w (G.R a) := G.gpp (G.c f11905) (G.d f11951) (G.c f12051) (G.d h1876) (G.d f11900)
        have f12066 : G.Pos y e (G.R a) := G.gpp (G.c f11911) (G.d f11951) (G.c f12055) (G.d h1876) (G.d f11900)
        have f12077 : G.Pos v u y := G.gpq luv.v0 (G.d f11902) (G.c f12060) (G.c luv.u0) (G.c cv.c2)
        have f12079 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.c f12060) (G.d f11902) (G.d lvw.v0) (G.c cv.c2)
        have f12083 : G.Pos v y e := G.gpm (G.d lve.u0) (G.c f12060) (G.d f11902) (G.d lve.v0) (G.c cv.c2)
        have f12088 : G.Pos y w u := G.gpp (G.c f12079) (G.c h) (G.c f11905) (G.d f12077) (G.c f11902)
        have f12090 : G.Pos y e u := G.gpp (G.c f12083) (G.c h) (G.c f11911) (G.d f12077) (G.c f11902)
        have f12112 : G.Pos w y e := G.gpm (G.d lwe.u0) (G.c f12062) (G.d f11905) (G.d lwe.v0) (G.c cw.c2)
        have f12162 : G.Pos e y b := G.gpm (G.c f56) (G.c f12066) (G.d f11911) (G.d ce.d1) (G.c ce.d3)
        exact G.no7 ma my mb me mw mv mu
          ⟨f11897, f11911, f11905, f11902, h, (G.d f56), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.c f12162), (G.d f12002), (G.d f12000), (G.d f11998), (G.c f12112), (G.c f12083), f12090, (G.c f12079), f12088, (G.d f12077), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
    have f1880 : G.Pos (G.R a) (G.R u) (G.R y) := G.rotP rfl rfl rfl g1879
    have f1881 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1880
    have g1882 : G.Pos a v y := by
      rcases G.gp ma mv my (Dis.n00 disav) (Dis.n00 disay) (Dis.n00 disvy) with h | h
      · exact h
      · exfalso
        have f11327 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1075 (G.d f155) h cv.c2
        have f11328 : G.Pos a y b := G.gpn hab.t1 h cv.c1 h1876 cv.c2
        have f11330 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f932 f1072 h cv.c2
        have f11340 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f1305 f1255 h cv.c2
        have f11343 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 f1443 f1461 h cv.c2
        have f11346 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 f1475 f1474 h cv.c2
        have f11424 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f11327) ta.t2 (G.c f11328) ta.t0
        have f11429 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1131) (G.d f11328) (G.c f11424) (G.d f918) (G.c f1073)
        have f11436 : G.Pos b (G.R (G.R d)) y := G.gpq (G.d f1282) (G.d f11328) (G.c f11424) f250 (G.c f1073)
        have f11437 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1389) (G.d f11328) (G.c f11424) f85 (G.c f1073)
        have f11461 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f11330) (G.c cu.c3) (G.c f11429) (G.d f930) f918
        have f11462 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f11330) f1192 (G.c f11429) f1046 f918
        have f11463 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f11330) f1361 (G.c f11429) f1350 f918
        have f11464 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f11330) f1450 (G.c f11429) f1449 f918
        have f11577 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f11340) (G.d rud.u2) (G.c f11436) (G.d f1303) (G.c f250)
        have f11578 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f11436) f1781 (G.c f11340) (G.c f1792) (G.c f250)
        have f11579 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f11436) f1782 (G.c f11340) (G.c f1809) (G.c f250)
        have f11589 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f11578) (G.d f11343) (G.c f11577) (G.d f11340)
        have f11590 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f11579) (G.d f11346) (G.c f11577) (G.d f11340)
        have f11601 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f11437) f1831 (G.c f11343) f1841 (G.c f85)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1303, f1441, f1462, f930, g1879, (G.d f1781), (G.d f1782), (G.c f1046), f11340, (G.d f1831), (G.c f1350), f11343, (G.c f1449), f11346, f11330, (G.c f1697), (G.c f1700), (G.c f1679), (G.d f11577), (G.c f1737), (G.c f1732), (G.c f11589), (G.c f1741), (G.c f11590), (G.d f11461), (G.c f1830), (G.c f1818), f11578, (G.c f1832), f11579, (G.d f11462), (G.c f1840), f11601, (G.d f11463), (G.d f11464)⟩
    have g1885 : G.Pos a w y := by
      rcases G.gp ma mw my (Dis.n00 disaw) (Dis.n00 disay) (Dis.n00 diswy) with h | h
      · exact h
      · exfalso
        have f10815 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1077 (G.d f155) h cw.c2
        have f10816 : G.Pos a y b := G.gpn hab.t1 h cw.c1 h1876 cw.c2
        have f10818 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f934 f1072 h cw.c2
        have f10826 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 ldw.u2 f1255 h cw.c2
        have f10829 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 (G.d f1377) f1461 h cw.c2
        have f10832 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1378) f1474 h cw.c2
        have f10911 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f10815) ta.t2 (G.c f10816) ta.t0
        have f10914 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1131) (G.d f10816) (G.c f10911) (G.d f918) (G.c f1073)
        have f10921 : G.Pos b (G.R (G.R d)) y := G.gpq (G.d f1282) (G.d f10816) (G.c f10911) f250 (G.c f1073)
        have f10922 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1389) (G.d f10816) (G.c f10911) f85 (G.c f1073)
        have f10937 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f10818) (G.c cu.c3) (G.c f10914) (G.d f930) f918
        have f10939 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f10818) f1192 (G.c f10914) f1046 f918
        have f10940 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f10818) f1361 (G.c f10914) f1350 f918
        have f10941 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f10818) f1450 (G.c f10914) f1449 f918
        have f11024 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f10826) (G.d rud.u2) (G.c f10921) (G.d f1303) (G.c f250)
        have f11026 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f10921) f1781 (G.c f10826) (G.c f1792) (G.c f250)
        have f11027 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f10921) f1782 (G.c f10826) (G.c f1809) (G.c f250)
        have f11038 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f11026) (G.d f10829) (G.c f11024) (G.d f10826)
        have f11039 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f11027) (G.d f10832) (G.c f11024) (G.d f10826)
        have f11055 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f10922) f1831 (G.c f10829) f1841 (G.c f85)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1303, f1441, f1462, f930, g1879, (G.d f1781), (G.d f1782), (G.c f1046), f10826, (G.d f1831), (G.c f1350), f10829, (G.c f1449), f10832, f10818, (G.c f1697), (G.c f1700), (G.c f1679), (G.d f11024), (G.c f1737), (G.c f1732), (G.c f11038), (G.c f1741), (G.c f11039), (G.d f10937), (G.c f1830), (G.c f1818), f11026, (G.c f1832), f11027, (G.d f10939), (G.c f1840), f11055, (G.d f10940), (G.d f10941)⟩
    have f1886 : G.Pos (G.R a) (G.R w) (G.R y) := G.rotP rfl rfl rfl g1885
    have f1887 : G.Pos a d y := G.gpq ldw.u0 h1876 g1885 cd.d3 cw.c2
    have f1888 : G.Pos (G.R (G.R a)) (G.R (G.R w)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1886
    have f1889 : G.Pos (G.R a) (G.R d) (G.R y) := G.gpq f601 f1877 f1886 f154 f100
    have f1890 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R (G.R y)) := G.gpq f1768 f1878 f1888 f1248 f1015
    have g1891 : G.Pos a (G.R (G.R y)) (G.R d) := by
      rcases G.gp ma (G.memR md) (G.memR (G.memR my)) (Dis.n01 disad) (Dis.n02 disay) (Dis.n12 disdy) with h | h
      · exfalso
        have f10257 : G.Pos (G.R a) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm h
        have f10258 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f184) (G.c f1878) (G.d f155) h (G.c f911)
        have f10265 : G.Pos a (G.R d) y := G.gpq (G.d f184) (G.d f1853) h1876 h f10258
        have f10267 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f902) (G.c f1204) (G.c f1878) (G.c f911)
        have f10275 : G.Pos a (G.R (G.R y)) (G.R (G.R d)) := G.gpq h (G.d f1248) f1271 (G.c f1878) (G.c f911)
        have f10277 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := G.gpq h (G.d f1384) (G.d f1422) (G.c f1878) (G.c f911)
        have f10279 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1460) (G.d f1423) (G.c f1878) (G.c f911)
        have f10280 : G.Pos a (G.R y) (G.R d) := G.gpn f10265 (G.d f811) h (G.d ta.t0) (G.d f1853)
        have f10281 : G.Pos (G.R d) (G.R a) (G.R (G.R y)) := G.gpm (G.d f824) (G.c f184) (G.c f1889) (G.c h) (G.d f10280)
        have f10294 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.c f1522) (G.c h1876) (G.c f1072) f10257 (G.c f1255)
        have f10295 : G.Pos (G.R a) y u := G.gpq f10257 (G.d cu.c2) f1276 (G.c h1876) (G.c f1255)
        have f10305 : G.Pos (G.R a) (G.R d) y := G.gpp (G.d f855) (G.c h1876) f184 f10257 (G.c f1255)
        have f10308 : G.Pos (G.R a) (G.R (G.R e)) y := G.gpp (G.d f1791) (G.c h1876) (G.c f1461) f10257 (G.c f1255)
        have f10311 : G.Pos (G.R a) (G.R (G.R f)) y := G.gpp (G.d f1808) (G.c h1876) (G.c f1474) f10257 (G.c f1255)
        have f10313 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f10281) f10257 (G.d f1854) (G.d f855) f10305
        have f10314 : G.Pos (G.R (G.R d)) y a := G.gpn (G.d f10275) (G.c f10257) (G.d f1255) (G.d f1867) (G.d f10313)
        have f10316 : G.Pos y u (G.R (G.R d)) := G.gpq (G.d g1879) (G.d f10257) (G.c f10314) (G.c f10295) (G.d h1876)
        have f10334 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f10281) (G.c f1072) (G.c f10258) (G.d f691) f184
        have f10429 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f10267) (G.c f10294) (G.d f1072) (G.d f1855) (G.d f10334)
        have f10500 : G.Pos a (G.R (G.R e)) y := G.gpq f10277 (G.d f10429) (G.d f1853) (G.c f1350) f10267
        have f10504 : G.Pos a (G.R (G.R f)) y := G.gpq f10279 (G.d f10429) (G.d f1853) (G.c f1449) f10267
        have f10660 : G.Pos (G.R (G.R b)) y u := G.gpp f10429 (G.d f1159) (G.c f10294) (G.d f930) (G.d f1072)
        have f10662 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f10429 (G.d f1522) (G.c f10294) f1046 (G.d f1072)
        have f10663 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f10429 (G.d f1803) (G.c f10294) f1350 (G.d f1072)
        have f10664 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f10429 f1827 (G.c f10294) f1449 (G.d f1072)
        have f10665 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c f10295) (G.c f10663) (G.c f10660) (G.d f10308) (G.d f10294)
        have f10666 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c f10295) (G.c f10664) (G.c f10660) (G.d f10311) (G.d f10294)
        have f10698 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.c f10500) f1791 (G.c f10308) (G.c f1781) (G.d f1461)
        have f10699 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f10308) f1831 (G.c f10500) (G.c f1844) (G.d f1461)
        have f10700 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f10257) (G.d f10699) (G.d f10311) (G.c f10698) (G.d f10308)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1303, f1441, f1462, f930, g1879, (G.d f1781), (G.d f1782), (G.c f1046), (G.d f10314), (G.d f1831), (G.c f1350), f10500, (G.c f1449), f10504, (G.d f10429), (G.c f1697), (G.c f1700), (G.c f1679), (G.c f10316), (G.c f1737), (G.c f1732), (G.c f10665), (G.c f1741), (G.c f10666), (G.d f10660), (G.c f1830), (G.c f1818), (G.d f10698), (G.c f1832), (G.c f10700), (G.d f10662), (G.c f1840), f10699, (G.d f10663), (G.d f10664)⟩
      · exact h
    have f1892 : G.Pos (G.R a) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl g1891
    have f1893 : G.Pos (G.R (G.R a)) (G.R y) d := G.rotP rfl rfl (G.cube d).symm f1892
    have g1894 : G.Pos a e y := by
      rcases G.gp ma me my (Dis.n00 disae) (Dis.n00 disay) (Dis.n00 disey) with h | h
      · exact h
      · exfalso
        have f9734 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1080 (G.d f155) h ce.d3
        have f9735 : G.Pos a y b := G.gpn hab.t1 h (G.d f56) h1876 ce.d3
        have f9737 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f936 f1072 h ce.d3
        have f9745 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 lde.u2 f1255 h ce.d3
        have f9747 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 (G.d f1383) f1461 h ce.d3
        have f9750 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f994) f1474 h ce.d3
        have f9754 : G.Pos y e (G.R (G.R a)) := G.gpq te.t0 (G.d f9734) ta.t2 (G.c h) ta.t0
        have f9824 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f9734) (G.d f136) (G.d f9754) (G.d f1073) (G.d f1080)
        have f9835 : G.Pos (G.R (G.R a)) y (G.R (G.R d)) := G.gpn f1890 (G.c f9734) f1248 (G.d f1852) f1878
        have f9845 : G.Pos y b (G.R (G.R d)) := G.gpp (G.c f9735) (G.c f9835) (G.c f9824) (G.d f9745) (G.d f9734)
        have f9853 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1131) (G.d f9735) (G.d f9824) (G.d f918) (G.c f1073)
        have f9854 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1389) (G.d f9735) (G.d f9824) f85 (G.c f1073)
        have f9874 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f9737) (G.c cu.c3) (G.c f9853) (G.d f930) f918
        have f9877 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f9737) f1192 (G.c f9853) f1046 f918
        have f9878 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f9737) f1361 (G.c f9853) f1350 f918
        have f9879 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f9737) f1450 (G.c f9853) f1449 f918
        have f9968 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f9745) (G.d rud.u2) (G.d f9845) (G.d f1303) (G.c f250)
        have f9970 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f9845) f1781 (G.c f9745) (G.c f1792) (G.c f250)
        have f9971 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f9845) f1782 (G.c f9745) (G.c f1809) (G.c f250)
        have f9981 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f9970) (G.d f9747) (G.c f9968) (G.d f9745)
        have f9983 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f9971) (G.d f9750) (G.c f9968) (G.d f9745)
        have f9990 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f9854) f1831 (G.c f9747) f1841 (G.c f85)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1303, f1441, f1462, f930, g1879, (G.d f1781), (G.d f1782), (G.c f1046), f9745, (G.d f1831), (G.c f1350), f9747, (G.c f1449), f9750, f9737, (G.c f1697), (G.c f1700), (G.c f1679), (G.d f9968), (G.c f1737), (G.c f1732), (G.c f9981), (G.c f1741), (G.c f9983), (G.d f9874), (G.c f1830), (G.c f1818), f9970, (G.c f1832), f9971, (G.d f9877), (G.c f1840), f9990, (G.d f9878), (G.d f9879)⟩
    have f1895 : G.Pos (G.R a) (G.R e) (G.R y) := G.rotP rfl rfl rfl g1894
    have f1896 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1895
    have g1897 : G.Pos a (G.R (G.R y)) (G.R e) := by
      rcases G.gp ma (G.memR me) (G.memR (G.memR my)) (Dis.n01 disae) (Dis.n02 disay) (Dis.n12 disey) with h | h
      · exfalso
        have f9170 : G.Pos (G.R a) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm h
        have f9171 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f185) (G.c f1878) (G.d f155) h (G.c f912)
        have f9177 : G.Pos a (G.R e) y := G.gpq (G.d f185) (G.d f1853) h1876 h f9171
        have f9179 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f902) (G.c f1208) (G.c f1878) (G.c f912)
        have f9189 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := G.gpq h (G.d f1384) f1467 (G.c f1878) (G.c f912)
        have f9191 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1460) f1468 (G.c f1878) (G.c f912)
        have f9192 : G.Pos a (G.R y) (G.R e) := G.gpn f9177 (G.d f811) h (G.d ta.t0) (G.d f1853)
        have f9193 : G.Pos (G.R e) (G.R a) (G.R (G.R y)) := G.gpm (G.d f827) (G.c f185) (G.c f1895) (G.c h) (G.d f9192)
        have f9207 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.c f1803) (G.c h1876) (G.c f1072) f9170 (G.c f1461)
        have f9208 : G.Pos (G.R a) y u := G.gpq f9170 (G.d cu.c2) (G.c f1395) (G.c h1876) (G.c f1461)
        have f9220 : G.Pos (G.R a) (G.R e) y := G.gpp (G.d f704) (G.c h1876) f185 f9170 (G.c f1461)
        have f9223 : G.Pos (G.R a) (G.R (G.R f)) y := G.gpp (G.d f1844) (G.c h1876) (G.c f1474) f9170 (G.c f1461)
        have f9225 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f9193) f9170 (G.d f1854) (G.d f704) f9220
        have f9226 : G.Pos (G.R (G.R e)) y a := G.gpn (G.d f9189) (G.c f9170) (G.d f1461) (G.d f1870) (G.d f9225)
        have f9228 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f9170) (G.c f9226) (G.c f9208) (G.d h1876)
        have f9234 : G.Pos y (G.R (G.R d)) (G.R (G.R e)) := G.gpq td.t2 (G.d f9170) te.t2 (G.c f1892) ta.t1
        have f9245 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f9193) (G.c f1072) (G.c f9171) (G.d f871) f185
        have f9314 : G.Pos a (G.R (G.R d)) y := G.gpq f1272 (G.d f9226) f9177 (G.d f1781) f1467
        have f9345 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f9179) (G.c f9207) (G.d f1072) (G.d f1855) (G.d f9245)
        have f9425 : G.Pos a (G.R (G.R f)) y := G.gpq f9191 (G.d f9345) (G.d f1853) (G.c f1449) f9179
        have f9574 : G.Pos (G.R (G.R b)) y u := G.gpp f9345 (G.d f1159) (G.c f9207) (G.d f930) (G.d f1072)
        have f9577 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f9345 (G.d f1522) (G.c f9207) f1046 (G.d f1072)
        have f9578 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f9345 (G.d f1803) (G.c f9207) f1350 (G.d f1072)
        have f9579 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f9345 f1827 (G.c f9207) f1449 (G.d f1072)
        have f9580 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c f9208) (G.c f9579) (G.c f9574) (G.d f9223) (G.d f9207)
        have f9583 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpp (G.c f1892) (G.c f9579) (G.c f9577) (G.d f9223) (G.d f9207)
        have f9587 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1276) (G.d f9574) (G.d f9208) (G.c f1679) f1159
        have f9618 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpp (G.c f9425) f1844 (G.c f9223) (G.c f1831) (G.d f1474)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1303, f1441, f1462, f930, g1879, (G.d f1781), (G.d f1782), (G.c f1046), f9314, (G.d f1831), (G.c f1350), (G.d f9226), (G.c f1449), f9425, (G.d f9345), (G.c f1697), (G.c f1700), (G.c f1679), f9587, (G.c f1737), (G.c f1732), (G.c f9228), (G.c f1741), (G.c f9580), (G.d f9574), (G.c f1830), (G.c f1818), (G.c f9234), (G.c f1832), (G.c f9583), (G.d f9577), (G.c f1840), (G.d f9618), (G.d f9578), (G.d f9579)⟩
      · exact h
    have f1898 : G.Pos (G.R a) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl g1897
    have f1899 : G.Pos (G.R (G.R a)) (G.R y) e := G.rotP rfl rfl (G.cube e).symm f1898
    have g1900 : G.Pos a f y := by
      rcases G.gp ma mf my (Dis.n00 disaf) (Dis.n00 disay) (Dis.n00 disfy) with h | h
      · exact h
      · exfalso
        have f8665 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1081 (G.d f155) h cf.d3
        have f8666 : G.Pos a y b := G.gpn hab.t1 h (G.d f57) h1876 cf.d3
        have f8668 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f937 f1072 h cf.d3
        have f8676 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 ldf.u2 f1255 h cf.d3
        have f8678 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 lef.u2 f1461 h cf.d3
        have f8680 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1458) f1474 h cf.d3
        have f8684 : G.Pos y f (G.R (G.R a)) := G.gpq tf.t0 (G.d f8665) ta.t2 (G.c h) ta.t0
        have f8754 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f8665) (G.d f137) (G.d f8684) (G.d f1073) (G.d f1081)
        have f8765 : G.Pos (G.R (G.R a)) y (G.R (G.R d)) := G.gpn f1890 (G.c f8665) f1248 (G.d f1852) f1878
        have f8766 : G.Pos (G.R (G.R a)) y (G.R (G.R e)) := G.gpn f1896 (G.c f8665) f1384 (G.d f1852) f1878
        have f8774 : G.Pos y b (G.R (G.R d)) := G.gpp (G.c f8666) (G.c f8765) (G.c f8754) (G.d f8676) (G.d f8665)
        have f8775 : G.Pos y b (G.R (G.R e)) := G.gpp (G.c f8666) (G.c f8766) (G.c f8754) (G.d f8678) (G.d f8665)
        have f8776 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1131) (G.d f8666) (G.d f8754) (G.d f918) (G.c f1073)
        have f8796 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f8668) (G.c cu.c3) (G.c f8776) (G.d f930) f918
        have f8799 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f8668) f1192 (G.c f8776) f1046 f918
        have f8800 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f8668) f1361 (G.c f8776) f1350 f918
        have f8801 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f8668) f1450 (G.c f8776) f1449 f918
        have f8882 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f8676) (G.d rud.u2) (G.d f8774) (G.d f1303) (G.c f250)
        have f8884 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f8774) f1781 (G.c f8676) (G.c f1792) (G.c f250)
        have f8885 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f8774) f1782 (G.c f8676) (G.c f1809) (G.c f250)
        have f8895 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f8884) (G.d f8678) (G.c f8882) (G.d f8676)
        have f8896 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f8885) (G.d f8680) (G.c f8882) (G.d f8676)
        have f8916 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d f8775) f1831 (G.c f8678) f1841 (G.c f85)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1303, f1441, f1462, f930, g1879, (G.d f1781), (G.d f1782), (G.c f1046), f8676, (G.d f1831), (G.c f1350), f8678, (G.c f1449), f8680, f8668, (G.c f1697), (G.c f1700), (G.c f1679), (G.d f8882), (G.c f1737), (G.c f1732), (G.c f8895), (G.c f1741), (G.c f8896), (G.d f8796), (G.c f1830), (G.c f1818), f8884, (G.c f1832), f8885, (G.d f8799), (G.c f1840), f8916, (G.d f8800), (G.d f8801)⟩
    have f1901 : G.Pos (G.R a) (G.R f) (G.R y) := G.rotP rfl rfl rfl g1900
    have f1902 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1901
    have g1903 : G.Pos a (G.R (G.R y)) (G.R f) := by
      rcases G.gp ma (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disaf) (Dis.n02 disay) (Dis.n12 disfy) with h | h
      · exfalso
        have f8074 : G.Pos (G.R a) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm h
        have f8075 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f212) (G.c f1878) (G.d f155) h (G.c f913)
        have f8080 : G.Pos a (G.R f) y := G.gpq (G.d f212) (G.d f1853) h1876 h f8075
        have f8082 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f902) (G.c f1209) (G.c f1878) (G.c f913)
        have f8094 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1460) f1447 (G.c f1878) (G.c f913)
        have f8095 : G.Pos a (G.R y) (G.R f) := G.gpn f8080 (G.d f811) h (G.d ta.t0) (G.d f1853)
        have f8096 : G.Pos (G.R f) (G.R a) (G.R (G.R y)) := G.gpm (G.d f830) (G.c f212) (G.c f1901) (G.c h) (G.d f8095)
        have f8111 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.d f1827) (G.c h1876) (G.c f1072) f8074 (G.c f1474)
        have f8112 : G.Pos (G.R a) y u := G.gpq f8074 (G.d cu.c2) (G.c f1469) (G.c h1876) (G.c f1474)
        have f8126 : G.Pos (G.R a) (G.R f) y := G.gpp (G.d f748) (G.c h1876) f212 f8074 (G.c f1474)
        have f8128 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f8096) f8074 (G.d f1854) (G.d f748) f8126
        have f8129 : G.Pos (G.R (G.R f)) y a := G.gpn (G.d f8094) (G.c f8074) (G.d f1474) (G.d f1873) (G.d f8128)
        have f8131 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f8074) (G.c f8129) (G.c f8112) (G.d h1876)
        have f8138 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpq td.t2 (G.d f8074) tf.t2 (G.c f1892) ta.t1
        have f8139 : G.Pos y (G.R (G.R e)) (G.R (G.R f)) := G.gpq te.t2 (G.d f8074) tf.t2 (G.c f1898) ta.t1
        have f8147 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f8096) (G.c f1072) (G.c f8075) f906 f212
        have f8215 : G.Pos a (G.R (G.R d)) y := G.gpq f1273 (G.d f8129) f8080 (G.d f1782) f1447
        have f8218 : G.Pos a (G.R (G.R e)) y := G.gpq f1439 (G.d f8129) f8080 (G.d f1831) f1447
        have f8251 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f8082) (G.c f8111) (G.d f1072) (G.d f1855) (G.d f8147)
        have f8489 : G.Pos (G.R (G.R b)) y u := G.gpp f8251 (G.d f1159) (G.c f8111) (G.d f930) (G.d f1072)
        have f8492 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f8251 (G.d f1522) (G.c f8111) f1046 (G.d f1072)
        have f8493 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f8251 (G.d f1803) (G.c f8111) f1350 (G.d f1072)
        have f8494 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f8251 f1827 (G.c f8111) f1449 (G.d f1072)
        have f8498 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1276) (G.d f8489) (G.d f8112) (G.c f1679) f1159
        have f8499 : G.Pos u (G.R (G.R e)) y := G.gpq f1395 (G.d f8489) (G.d f8112) (G.c f1732) f1159
        have f8549 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.c f1830) (G.c f8215) f1781 (G.c f8138) f1782
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1303, f1441, f1462, f930, g1879, (G.d f1781), (G.d f1782), (G.c f1046), f8215, (G.d f1831), (G.c f1350), f8218, (G.c f1449), (G.d f8129), (G.d f8251), (G.c f1697), (G.c f1700), (G.c f1679), f8498, (G.c f1737), (G.c f1732), f8499, (G.c f1741), (G.c f8131), (G.d f8489), (G.c f1830), (G.c f1818), f8549, (G.c f1832), (G.c f8138), (G.d f8492), (G.c f1840), (G.c f8139), (G.d f8493), (G.d f8494)⟩
      · exact h
    have f1904 : G.Pos (G.R a) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl g1903
    have f1905 : G.Pos (G.R (G.R a)) (G.R y) f := G.rotP rfl rfl (G.cube f).symm f1904
    have g1906 : G.Pos b y u := by
      rcases G.gp mb mu my (Dis.n00 disbu) (Dis.n00 disby) (Dis.n00 disuy) with h | h
      · exfalso
        have f7608 : G.Pos u (G.R a) y := G.gpn (G.c h) (G.c cu.c2) (G.c g1879) (G.c f63) (G.d cu.c1)
        have f7611 : G.Pos u (G.R (G.R b)) y := G.gpn (G.c h) (G.c f930) (G.c g1879) (G.d cu.c3) (G.d cu.c1)
        have f7619 : G.Pos u (G.R (G.R d)) y := G.gpn (G.c h) (G.c f1303) (G.c g1879) rud.u2 (G.d cu.c1)
        have f7621 : G.Pos u (G.R (G.R e)) y := G.gpn (G.c h) (G.c f1441) (G.c g1879) rue.u2 (G.d cu.c1)
        have f7623 : G.Pos u (G.R (G.R f)) y := G.gpn (G.c h) (G.c f1462) (G.c g1879) ruf.u2 (G.d cu.c1)
        have f7628 : G.Pos y b (G.R (G.R b)) := G.gpq tb.t0 (G.d f7611) tb.t2 (G.d h) tu.t0
        have f7636 : G.Pos y b (G.R (G.R d)) := G.gpq tb.t0 (G.d f7619) td.t2 (G.d h) tu.t0
        have f7638 : G.Pos y b (G.R (G.R e)) := G.gpq tb.t0 (G.d f7621) te.t2 (G.d h) tu.t0
        have f7684 : G.Pos y a (G.R (G.R d)) := G.gpp (G.d g1879) (G.c f1892) (G.d h1876) (G.d f7619) (G.d f7608)
        have f7685 : G.Pos y a (G.R (G.R e)) := G.gpp (G.d g1879) (G.c f1898) (G.d h1876) (G.d f7621) (G.d f7608)
        have f7686 : G.Pos y a (G.R (G.R f)) := G.gpp (G.d g1879) (G.c f1904) (G.d h1876) (G.d f7623) (G.d f7608)
        have f7703 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f7611) f1192 (G.d f7628) f1679 (G.c cu.c3)
        have f7704 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f7611) f1361 (G.d f7628) f1732 (G.c cu.c3)
        have f7705 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f7611) f1450 (G.d f7628) f1741 (G.c cu.c3)
        have f7706 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f7611) tb.t2 (G.d g1879) tu.t0
        have f7749 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f7636) (G.d f1697) (G.c f7619) (G.c f1792) (G.d rud.u2)
        have f7750 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f7636) (G.d f1700) (G.c f7619) (G.c f1809) (G.d rud.u2)
        have f7779 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d f7638) (G.d f1737) (G.c f7621) f1841 (G.d rue.u2)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1303, f1441, f1462, f930, g1879, (G.d f1781), (G.d f1782), (G.c f1046), (G.c f7684), (G.d f1831), (G.c f1350), (G.c f7685), (G.c f1449), (G.c f7686), (G.c f7706), (G.c f1697), (G.c f1700), (G.c f1679), f7619, (G.c f1737), (G.c f1732), f7621, (G.c f1741), f7623, f7611, (G.c f1830), (G.c f1818), f7749, (G.c f1832), f7750, (G.d f7703), (G.c f1840), f7779, (G.d f7704), (G.d f7705)⟩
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
        have f7141 : G.Pos b (G.R a) y := G.gpp (G.d f64) (G.d f1913) (G.c hab.t1) h (G.c cv.c1)
        have f7144 : G.Pos b (G.R (G.R b)) y := G.gpp cv.c3 (G.d f1913) (G.d f918) h (G.c cv.c1)
        have f7154 : G.Pos b (G.R (G.R d)) y := G.gpp (G.c rvd.u2) (G.d f1913) f250 h (G.c cv.c1)
        have f7157 : G.Pos b (G.R (G.R e)) y := G.gpp (G.c rve.u2) (G.d f1913) f85 h (G.c cv.c1)
        have f7160 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c rvf.u2) (G.d f1913) f87 h (G.c cv.c1)
        have f7165 : G.Pos v (G.R (G.R b)) y := G.gpn (G.c h) (G.c f932) (G.c g1882) (G.d cv.c3) (G.d cv.c1)
        have f7219 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f63 (G.c f7141) (G.d cu.c2) (G.d hab.t1)
        have f7226 : G.Pos y a (G.R (G.R d)) := G.gpp f1913 (G.c f1892) (G.d h1876) (G.d f7154) (G.d f7141)
        have f7227 : G.Pos y a (G.R (G.R e)) := G.gpp f1913 (G.c f1898) (G.d h1876) (G.d f7157) (G.d f7141)
        have f7228 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f7160) (G.d f7141)
        have f7229 : G.Pos y u (G.R (G.R d)) := G.gpp (G.c g1906) (G.c f1892) (G.c f7219) (G.d f7154) (G.d f7141)
        have f7230 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c g1906) (G.c f1898) (G.c f7219) (G.d f7157) (G.d f7141)
        have f7231 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f7219) (G.d f7160) (G.d f7141)
        have f7249 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f7165) f1192 (G.c f7144) f1746 (G.c cv.c3)
        have f7250 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f7165) f1361 (G.c f7144) f1758 (G.c cv.c3)
        have f7251 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f7165) f1450 (G.c f7144) f1765 (G.c cv.c3)
        have f7252 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f7144) tb.t2 f1913 tb.t0
        have f7253 : G.Pos y u (G.R (G.R b)) := G.gpq tu.t0 (G.d f7144) tb.t2 (G.c g1906) tb.t0
        have f7307 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f7154) f1781 (G.d f7226) (G.c f1792) (G.c f250)
        have f7308 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f7154) f1782 (G.d f7226) (G.c f1809) (G.c f250)
        have f7329 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f7157) f1831 (G.d f7227) f1841 (G.c f85)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1303, f1441, f1462, f930, g1879, (G.d f1781), (G.d f1782), (G.c f1046), (G.c f7226), (G.d f1831), (G.c f1350), (G.c f7227), (G.c f1449), (G.c f7228), (G.c f7252), (G.c f1697), (G.c f1700), (G.c f1679), (G.c f7229), (G.c f1737), (G.c f1732), (G.c f7230), (G.c f1741), (G.c f7231), (G.c f7253), (G.c f1830), (G.c f1818), f7307, (G.c f1832), f7308, (G.d f7249), (G.c f1840), f7329, (G.d f7250), (G.d f7251)⟩
      · exact h
    have f1932 : G.Pos v f y := G.gpm (G.d g1927) (G.d lvf.u0) rvf.u0 (G.c g1882) (G.d cv.c1)
    have g1942 : G.Pos b y w := by
      rcases G.gp mb mw my (Dis.n00 disbw) (Dis.n00 disby) (Dis.n00 diswy) with h | h
      · exfalso
        have f6683 : G.Pos b (G.R a) y := G.gpp (G.d f65) (G.d f1913) (G.c hab.t1) h (G.c cw.c1)
        have f6686 : G.Pos b (G.R (G.R b)) y := G.gpp cw.c3 (G.d f1913) (G.d f918) h (G.c cw.c1)
        have f6697 : G.Pos b (G.R (G.R e)) y := G.gpp (G.c rwe.u2) (G.d f1913) f85 h (G.c cw.c1)
        have f6700 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c rwf.u2) (G.d f1913) f87 h (G.c cw.c1)
        have f6705 : G.Pos w (G.R (G.R b)) y := G.gpn (G.c h) (G.c f934) (G.c g1885) (G.d cw.c3) (G.d cw.c1)
        have f6757 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f63 (G.c f6683) (G.d cu.c2) (G.d hab.t1)
        have f6765 : G.Pos y a (G.R (G.R e)) := G.gpp f1913 (G.c f1898) (G.d h1876) (G.d f6697) (G.d f6683)
        have f6766 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f6700) (G.d f6683)
        have f6767 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c g1906) (G.c f1898) (G.c f6757) (G.d f6697) (G.d f6683)
        have f6768 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f6757) (G.d f6700) (G.d f6683)
        have f6785 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f6705) f1361 (G.c f6686) f1837 (G.c cw.c3)
        have f6786 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6705) f1450 (G.c f6686) f1839 (G.c cw.c3)
        have f6787 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f6686) tb.t2 f1913 tb.t0
        have f6788 : G.Pos y u (G.R (G.R b)) := G.gpq tu.t0 (G.d f6686) tb.t2 (G.c g1906) tb.t0
        have f6845 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.d f6765) f1792 (G.c f6697) (G.c f1781) (G.c f85)
        have f6846 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f6697) f1831 (G.d f6765) f1841 (G.c f85)
        have f6869 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp (G.d f6766) f1809 (G.c f6700) (G.c f1782) (G.c f87)
        have f6908 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.d f6787) f1772 (G.c f6705) f1046 (G.d f934)
        have f7093 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1276) (G.c f6788) (G.d f6757) (G.c f1679) f1159
        have f7094 : G.Pos y a (G.R (G.R d)) := G.gpp (G.d g1879) (G.c f1892) (G.d h1876) (G.d f7093) (G.c f6757)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1303, f1441, f1462, f930, g1879, (G.d f1781), (G.d f1782), (G.c f1046), (G.c f7094), (G.d f1831), (G.c f1350), (G.c f6765), (G.c f1449), (G.c f6766), (G.c f6787), (G.c f1697), (G.c f1700), (G.c f1679), f7093, (G.c f1737), (G.c f1732), (G.c f6767), (G.c f1741), (G.c f6768), (G.c f6788), (G.c f1830), (G.c f1818), (G.d f6845), (G.c f1832), (G.d f6869), (G.d f6908), (G.c f1840), f6846, (G.d f6785), (G.d f6786)⟩
      · exact h
    have f1943 : G.Pos (G.R b) (G.R y) (G.R w) := G.rotP rfl rfl rfl g1942
    have f1944 : G.Pos b y (G.R (G.R d)) := G.gpp g1942 f250 (G.d f1913) (G.c f1773) (G.c cw.c1)
    have f1946 : G.Pos w e y := G.gpm (G.d g1942) (G.d lwe.u0) rwe.u0 (G.c g1885) (G.d cw.c1)
    have f1947 : G.Pos w f y := G.gpm (G.d g1942) (G.d lwf.u0) rwf.u0 (G.c g1885) (G.d cw.c1)
    have f1948 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl f1943
    have f1949 : G.Pos (G.R b) (G.R y) d := G.gpp f1943 (G.c f60) (G.d f1920) (G.c rdw.v1) (G.c f95)
    have f1956 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R d) := G.gpp f1948 (G.d f693) (G.d f1926) (G.c f615) f924
    have f1964 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f679 (G.d g1891) (G.d f1956) f1422 (G.d f1204)
    have g1966 : G.Pos b (G.R d) (G.R y) := by
      rcases G.gp mb (G.memR md) (G.memR my) (Dis.n01 disbd) (Dis.n01 disby) (Dis.n11 disdy) with h | h
      · exact h
      · exfalso
        have f6131 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl h
        have f6132 : G.Pos (G.R d) a (G.R y) := G.gpp (G.c f89) (G.c f1889) (G.c f184) (G.d h) (G.d f112)
        have f6136 : G.Pos (G.R d) b (G.R (G.R y)) := G.gpq (G.c f89) (G.d f824) (G.d g1891) (G.d h) f6132
        have f6149 : G.Pos (G.R d) y b := G.gpn f6136 (G.d td.t1) (G.d h) (G.d f1869) (G.d f824)
        have f6158 : G.Pos (G.R (G.R b)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f6131
        have f6159 : G.Pos (G.R (G.R d)) a (G.R (G.R y)) := G.gpp (G.d f1256) (G.c f1890) (G.c f1248) (G.d f6131) (G.d f916)
        have f6161 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R b)) := G.gpm f1524 f6159 (G.d f6131) (G.d f1046) (G.d f1256)
        have f6162 : G.Pos (G.R (G.R d)) u (G.R (G.R y)) := G.gpq (G.d f1303) (G.d f6131) f6159 (G.c f1364) (G.d f1256)
        have f6171 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R e)) := G.gpm (G.c f1793) f6159 (G.d f6131) f1781 (G.d f1256)
        have f6173 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R f)) := G.gpm (G.c f1810) f6159 (G.d f6131) f1782 (G.d f1256)
        have f6178 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R b) := G.gpq f1855 (G.c f6131) f1857 (G.c f6161) f1867
        have f6262 : G.Pos (G.R d) y (G.R (G.R b)) := G.gpn (G.d f1956) f6149 f1116 (G.d f1869) f6136
        have f6265 : G.Pos (G.R d) y (G.R (G.R e)) := G.gpn f1964 f6149 f1117 (G.d f1869) f6136
        have f6409 : G.Pos (G.R (G.R b)) y a := G.gpn f1204 f6158 (G.d f935) (G.d f6262) (G.c f649)
        have f6410 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f6409 (G.d f1528) f6158 f1046 (G.d f935)
        have f6412 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f6409 f1783 f6158 f1350 (G.d f935)
        have f6414 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f6409 f1784 f6158 f1449 (G.d f935)
        have f6418 : G.Pos (G.R (G.R b)) y u := G.gpn f1205 f6158 (G.d f1164) (G.d f6262) (G.c f649)
        have f6441 : G.Pos (G.R (G.R d)) y a := G.gpm (G.d f1046) (G.d f1867) (G.d f6410) f6159 f6161
        have f6444 : G.Pos (G.R (G.R y)) (G.R (G.R b)) a := G.gpq f1926 (G.d f6159) (G.d f1878) (G.c f6161) (G.d f1890)
        have f6446 : G.Pos (G.R (G.R y)) (G.R (G.R e)) a := G.gpq (G.d f1896) (G.d f6159) (G.d f1878) (G.c f6171) (G.d f1890)
        have f6447 : G.Pos (G.R (G.R y)) (G.R (G.R f)) a := G.gpq (G.d f1902) (G.d f6159) (G.d f1878) (G.c f6173) (G.d f1890)
        have f6455 : G.Pos (G.R (G.R b)) u (G.R (G.R y)) := G.gpq (G.d f930) (G.d f6161) (G.c f6444) f1679 f1046
        have f6457 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R y)) := G.gpq (G.d f1522) (G.c f6178) (G.d f6161) (G.c f836) (G.d f1524)
        have f6459 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f1818 f6457 (G.d f6161) (G.d f1803) (G.d f1522)
        have f6461 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f1832 f6457 (G.d f6161) f1827 (G.d f1522)
        have f6467 : G.Pos (G.R (G.R d)) y u := G.gpm (G.d f1679) (G.d f1867) (G.d f6410) f6162 f6161
        have f6470 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpq f6171 (G.d f6410) (G.d f1867) (G.c f1818) f6161
        have f6471 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpq f6173 (G.d f6410) (G.d f1867) (G.c f1832) f6161
        have f6474 : G.Pos (G.R (G.R y)) (G.R (G.R e)) u := G.gpq (G.d f6459) (G.d f6162) (G.d f6455) (G.c f6171) (G.c f6161)
        have f6475 : G.Pos (G.R (G.R y)) (G.R (G.R f)) u := G.gpq (G.d f6461) (G.d f6162) (G.d f6455) (G.c f6173) (G.c f6161)
        have f6536 : G.Pos (G.R (G.R e)) y a := G.gpn (G.c f6446) (G.c f6470) (G.c f1781) (G.d f1870) (G.d f6171)
        have f6539 : G.Pos (G.R (G.R e)) y u := G.gpn (G.c f6474) (G.c f6470) f1697 (G.d f1870) (G.d f6171)
        have f6545 : G.Pos (G.R (G.R f)) y a := G.gpn (G.c f6447) (G.c f6471) (G.c f1782) (G.d f1873) (G.d f6173)
        have f6547 : G.Pos (G.R (G.R f)) y u := G.gpn (G.c f6475) (G.c f6471) f1700 (G.d f1873) (G.d f6173)
        have f6660 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpq (G.d f712) (G.d f6412) (G.d f6265) (G.c f1840) (G.d f679)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1303, f1441, f1462, f930, g1879, (G.d f1781), (G.d f1782), (G.c f1046), (G.d f6441), (G.d f1831), (G.c f1350), (G.d f6536), (G.c f1449), (G.d f6545), (G.d f6409), (G.c f1697), (G.c f1700), (G.c f1679), (G.d f6467), (G.c f1737), (G.c f1732), (G.d f6539), (G.c f1741), (G.d f6547), (G.d f6418), (G.c f1830), (G.c f1818), f6470, (G.c f1832), f6471, (G.d f6410), (G.c f1840), f6660, (G.d f6412), (G.d f6414)⟩
    have f1967 : G.Pos (G.R b) (G.R (G.R d)) (G.R (G.R y)) := G.rotP rfl rfl rfl g1966
    have f1970 : G.Pos (G.R (G.R b)) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm f1967
    have g1984 : G.Pos b y (G.R (G.R e)) := by
      rcases G.gp mb (G.memR (G.memR me)) my (Dis.n02 disbe) (Dis.n00 disby) (Dis.n20 disey) with h | h
      · exfalso
        have f5644 : G.Pos b (G.R a) y := G.gpp f114 (G.d f1913) (G.c hab.t1) h f85
        have f5645 : G.Pos b (G.R (G.R a)) y := G.gpp (G.d f1389) (G.d f1913) (G.c f1073) h f85
        have f5647 : G.Pos b (G.R (G.R b)) y := G.gpp (G.d f1361) (G.d f1913) (G.d f918) h f85
        have f5654 : G.Pos b d y := G.gpp rde.u2 (G.d f1913) (G.c f55) h f85
        have f5660 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c f1841) (G.d f1913) f87 h f85
        have f5664 : G.Pos (G.R (G.R e)) y a := G.gpn (G.d f1461) (G.c h) (G.c f85) (G.d f1898) (G.d f114)
        have f5665 : G.Pos (G.R (G.R e)) (G.R (G.R b)) y := G.gpn (G.c h) (G.d f1350) f5664 (G.c f1361) (G.c f85)
        have f5666 : G.Pos (G.R (G.R e)) y u := G.gpp f5664 (G.d rue.u2) (G.c h) (G.d f1441) (G.c f85)
        have f5669 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp f5664 f1792 (G.c h) (G.c f1781) (G.c f85)
        have f5670 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c h) f1831 f5664 f1841 (G.c f85)
        have f5671 : G.Pos (G.R (G.R e)) (G.R (G.R a)) y := G.gpm (G.d f1898) (G.c f1389) (G.c f1385) (G.c h) (G.d f114)
        have f5723 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f63 (G.c f5644) (G.d cu.c2) (G.d hab.t1)
        have f5726 : G.Pos (G.R a) y d := G.gpp (G.c h1876) (G.c cd.d1) (G.c f5644) (G.d cd.d3) (G.d hab.t1)
        have f5734 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f5660) (G.d f5644)
        have f5735 : G.Pos y (G.R (G.R b)) (G.R a) := G.gpq (G.d f5647) (G.c f5726) (G.d f5644) (G.d f1970) (G.d f5654)
        have f5736 : G.Pos y (G.R (G.R d)) (G.R (G.R b)) := G.gpp (G.c f1944) f5735 (G.c f1892) (G.d f5647) (G.d f5644)
        have f5737 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f5723) (G.d f5660) (G.d f5644)
        have f5741 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpp (G.c f1944) (G.c f1904) (G.c f1892) (G.d f5660) (G.d f5644)
        have f5742 : G.Pos (G.R (G.R a)) y a := G.gpp (G.c f5671) (G.d f1073) (G.c f5645) f1384 f1389
        have f5743 : G.Pos (G.R (G.R a)) b (G.R (G.R y)) := G.gpm f1878 (G.c f5645) (G.d f1073) (G.d f1852) f5742
        have f5744 : G.Pos (G.R (G.R a)) y (G.R (G.R b)) := G.gpn (G.c f1926) (G.c f5645) f1131 (G.d f1852) f5743
        have f5745 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f5671) (G.c f1147) (G.c f5645) f1388 f1389
        have f5760 : G.Pos y a (G.R (G.R b)) := G.gpp f1913 (G.c f5744) (G.c f5742) (G.d f5647) (G.d f5645)
        have f5764 : G.Pos y u (G.R (G.R b)) := G.gpp (G.c g1906) (G.c f5744) (G.c f5745) (G.d f5647) (G.d f5645)
        have f5796 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.d f5760) f1450 (G.c f5647) f1449 f918
        have f5926 : G.Pos a (G.R (G.R d)) y := G.gpq f1255 (G.d f5664) h1876 (G.d f1781) f1461
        have f5930 : G.Pos u (G.R (G.R d)) y := G.gpp (G.c f1697) (G.c g1879) (G.c f1303) (G.d f5666) (G.c f1441)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1303, f1441, f1462, f930, g1879, (G.d f1781), (G.d f1782), (G.c f1046), f5926, (G.d f1831), (G.c f1350), (G.d f5664), (G.c f1449), (G.c f5734), (G.c f5760), (G.c f1697), (G.c f1700), (G.c f1679), f5930, (G.c f1737), (G.c f1732), (G.d f5666), (G.c f1741), (G.c f5737), (G.c f5764), (G.c f1830), (G.c f1818), (G.d f5669), (G.c f1832), (G.c f5741), (G.c f5736), (G.c f1840), f5670, f5665, (G.d f5796)⟩
      · exact h
    have g1990 : G.Pos b f (G.R y) := by
      rcases G.gp mb mf (G.memR my) (Dis.n00 disbf) (Dis.n01 disby) (Dis.n01 disfy) with h | h
      · exact h
      · exfalso
        have f5200 : G.Pos (G.R b) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl h
        have f5201 : G.Pos b a (G.R y) := G.gpm g1966 f57 f89 h (G.d f723)
        have f5204 : G.Pos b (G.R y) (G.R a) := G.gpn f112 h cf.d1 g1966 (G.d f723)
        have f5205 : G.Pos b (G.R (G.R a)) (G.R y) := G.gpm g1966 f137 (G.d f384) h (G.d f723)
        have f5206 : G.Pos b (G.R (G.R d)) (G.R y) := G.gpm f5205 (G.d f1356) (G.d f1282) h f137
        have f5207 : G.Pos b (G.R (G.R e)) (G.R y) := G.gpm f5205 f1125 (G.d f1389) h f137
        have f5210 : G.Pos b u (G.R y) := G.gpm g1966 (G.c ruf.u0) (G.c rud.u1) h (G.d f723)
        have f5211 : G.Pos b (G.R y) (G.R u) := G.gpn rud.v1 h ruf.v0 g1966 (G.d f723)
        have f5220 : G.Pos f a (G.R y) := G.gpq (G.c f1081) (G.d h) (G.d f1905) (G.c f57) (G.c f137)
        have f5237 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f5200
        have f5280 : G.Pos (G.R y) (G.R a) a := G.gpp (G.c f5204) (G.c ta.t0) (G.c ta.t1) (G.d f5201) (G.c tb.t0)
        have f5281 : G.Pos (G.R y) (G.R u) a := G.gpp (G.c f5211) (G.c ta.t0) (G.c tu.t1) (G.d f5201) (G.c tb.t0)
        have f5308 : G.Pos (G.R a) u (G.R y) := G.gpq (G.d cu.c2) (G.d f5204) (G.c f5280) f63 (G.d hab.t1)
        have f5316 : G.Pos (G.R a) (G.R (G.R d)) (G.R y) := G.gpq (G.d f1251) (G.d f5204) f1877 (G.c f251) f80
        have f5317 : G.Pos (G.R a) (G.R (G.R e)) (G.R y) := G.gpq (G.d f1385) (G.d f5204) f1877 (G.c f114) f80
        have f5327 : G.Pos (G.R y) (G.R u) u := G.gpq (G.d f1880) (G.d f5210) (G.d f5308) (G.c f5211) (G.c f5204)
        have f5336 : G.Pos (G.R y) (G.R u) (G.R (G.R d)) := G.gpq (G.d f1880) (G.d f5206) (G.d f5316) (G.c f5211) (G.c f5204)
        have f5337 : G.Pos (G.R y) (G.R u) (G.R (G.R e)) := G.gpq (G.d f1880) (G.d f5207) (G.d f5317) (G.c f5211) (G.c f5204)
        have f5366 : G.Pos (G.R (G.R d)) (G.R u) y := G.gpm (G.d f1944) (G.d f5336) (G.d rud.v2) (G.d td.t2) (G.c f5206)
        have f5369 : G.Pos (G.R (G.R e)) (G.R u) y := G.gpm (G.d g1984) (G.d f5337) (G.d rue.v2) (G.d te.t2) (G.c f5207)
        have f5376 : G.Pos u (G.R u) y := G.gpm (G.d g1906) (G.d f5327) (G.d f120) (G.d tu.t0) (G.c f5210)
        have f5399 : G.Pos a (G.R u) y := G.gpm g1900 (G.d f5281) luf.u1 (G.d ta.t0) (G.c f5220)
        have f5402 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f935) f5237 f1449 f1970 f1784
        have f5403 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f5402 f1832 f5237 f1046 f1449
        have f5404 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f5402 f1840 f5237 f1350 f1449
        have f5412 : G.Pos (G.R (G.R b)) y u := G.gpn (G.d f1164) f5237 f1741 f1970 f1784
        have f5421 : G.Pos (G.R (G.R f)) y a := G.gpm (G.d f1449) (G.d f1904) (G.d f5237) (G.d f1474) (G.c f1827)
        have f5422 : G.Pos (G.R (G.R f)) y u := G.gpq (G.d f5237) (G.d f1462) (G.d f1741) f5421 (G.d f1449)
        have f5425 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpq (G.d f5237) (G.c f1782) (G.d f1832) f5421 (G.d f1449)
        have f5426 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpq (G.d f5237) (G.c f1831) (G.d f1840) f5421 (G.d f1449)
        have f5557 : G.Pos (G.R (G.R d)) y a := G.gpm (G.d f1046) f5366 (G.d f5403) (G.d f1257) f1525
        have f5565 : G.Pos (G.R (G.R d)) y u := G.gpm (G.d f1679) f5366 (G.d f5403) (G.d f1368) f1525
        have f5568 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpq (G.c f1794) (G.d f5403) f5366 (G.c f1818) f1525
        have f5569 : G.Pos y a (G.R (G.R e)) := G.gpp (G.c f5557) (G.d f5369) (G.d f5399) (G.d f5568) (G.d f5366)
        have f5570 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c f5565) (G.d f5369) (G.d f5376) (G.d f5568) (G.d f5366)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1303, f1441, f1462, f930, g1879, (G.d f1781), (G.d f1782), (G.c f1046), (G.d f5557), (G.d f1831), (G.c f1350), (G.c f5569), (G.c f1449), (G.d f5421), (G.d f5402), (G.c f1697), (G.c f1700), (G.c f1679), (G.d f5565), (G.c f1737), (G.c f1732), (G.c f5570), (G.c f1741), (G.d f5422), (G.d f5412), (G.c f1830), (G.c f1818), f5568, (G.c f1832), (G.d f5425), (G.d f5403), (G.c f1840), (G.d f5426), (G.d f5404), (G.d f5237)⟩
    have f1991 : G.Pos (G.R b) (G.R f) (G.R (G.R y)) := G.rotP rfl rfl rfl g1990
    have f1992 : G.Pos b (G.R b) (G.R y) := G.gpq cf.d2 g1966 g1990 (G.d f887) (G.d f723)
    have f1996 : G.Pos (G.R y) b (G.R (G.R a)) := G.gpp (G.d g1990) (G.c ta.t2) (G.c tb.t0) (G.c f1905) (G.c tf.t0)
    have f1997 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm f1991
    have f2002 : G.Pos (G.R (G.R y)) (G.R b) a := G.gpq f1857 (G.c g1903) f1853 (G.d f1991) f1875
    have f2003 : G.Pos (G.R (G.R b)) b y := G.gpq f1450 f1970 f1997 (G.d f941) f1784
    have f2007 : G.Pos y (G.R (G.R b)) (G.R a) := G.gpq tb.t2 (G.c f1904) ta.t1 (G.d f1997) tf.t2
    have g2008 : G.Pos b (G.R (G.R y)) f := by
      rcases G.gp mb mf (G.memR (G.memR my)) (Dis.n00 disbf) (Dis.n02 disby) (Dis.n02 disfy) with h | h
      · exfalso
        have f4724 : G.Pos b y f := G.gpn h (G.d tb.t0) g1990 (G.d f1856) (G.d f814)
        have f4725 : G.Pos f a (G.R (G.R y)) := G.gpn (G.d f1874) (G.c f57) (G.c h) (G.c g1900) (G.d f4724)
        have f4730 : G.Pos f u (G.R (G.R y)) := G.gpn (G.d f1874) (G.d ruf.u0) (G.c h) (G.c f1912) (G.d f4724)
        have f4731 : G.Pos f v (G.R (G.R y)) := G.gpn (G.d f1874) (G.d rvf.u0) (G.c h) (G.c f1932) (G.d f4724)
        have f4732 : G.Pos f w (G.R (G.R y)) := G.gpn (G.d f1874) (G.d rwf.u0) (G.c h) (G.c f1947) (G.d f4724)
        have f4739 : G.Pos (G.R (G.R y)) b a := G.gpq f1856 (G.d f4725) f1853 (G.d h) f1874
        have f4741 : G.Pos (G.R (G.R y)) b u := G.gpq f1856 (G.d f4730) f1859 (G.d h) f1874
        have f4742 : G.Pos (G.R (G.R y)) b v := G.gpq f1856 (G.d f4731) f1862 (G.d h) f1874
        have f4743 : G.Pos (G.R (G.R y)) b w := G.gpq f1856 (G.d f4732) f1865 (G.d h) f1874
        have f4848 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f4725) (G.d f155) (G.c f1878) cf.d3 f1081
        have f4849 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f4725) cu.c2 f4848 luf.u0 cf.d3
        have f4850 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f4725) cv.c2 f4848 lvf.u0 cf.d3
        have f4851 : G.Pos a (G.R (G.R y)) w := G.gpp (G.c f4725) cw.c2 f4848 lwf.u0 cf.d3
        have f4870 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f4849) buvf.u0 (G.d luv.u0) (G.c f4730) (G.d luf.u0)
        have f4871 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f4849) buwf.u0 (G.d luw.u0) (G.c f4730) (G.d luf.u0)
        have f4874 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f4850) bvwf.u0 (G.d lvw.u0) (G.c f4731) (G.d lvf.u0)
        exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
          ⟨(G.d f4739), (G.c f4725), f4851, f4850, f4849, (G.d f57), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d h), f4743, f4742, f4741, (G.d f4732), (G.d f4731), (G.d f4730), (G.c f4874), (G.c f4871), (G.c f4870), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f2009 : G.Pos (G.R b) y (G.R f) := G.rotP rfl (G.cube y).symm rfl g2008
    have f2010 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl f2009
    have g2011 : G.Pos b (G.R (G.R y)) (G.R f) := by
      rcases G.gp mb (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disbf) (Dis.n02 disby) (Dis.n12 disfy) with h | h
      · exfalso
        have f4161 : G.Pos (G.R b) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm h
        have f4162 : G.Pos b a (G.R (G.R y)) := G.gpm h f57 f86 g2008 (G.d f881)
        have f4196 : G.Pos (G.R (G.R b)) f (G.R y) := G.rotP rfl (G.cube f).symm rfl f4161
        have f4197 : G.Pos (G.R b) a y := G.gpm f4161 f1197 (G.c f1463) f2009 f1764
        have f4198 : G.Pos (G.R b) (G.R a) y := G.gpm f4161 f727 f729 f2009 f1764
        have f4199 : G.Pos (G.R b) (G.R y) (G.R (G.R f)) := G.gpn f4161 (G.d f1920) f729 (G.d tb.t1) f4198
        have f4202 : G.Pos (G.R b) u y := G.gpm f4161 f1200 (G.c f1470) f2009 f1764
        have f4213 : G.Pos (G.R b) (G.R (G.R d)) y := G.gpm f4161 f1682 (G.d f1810) f2009 f1764
        have f4216 : G.Pos (G.R b) (G.R (G.R e)) y := G.gpm f4161 (G.d f1739) (G.d f1842) f2009 f1764
        have f4218 : G.Pos (G.R (G.R f)) a y := G.gpp (G.d f1474) (G.c f4161) (G.d f1463) (G.d f1904) (G.c f729)
        have f4226 : G.Pos (G.R (G.R f)) u y := G.gpp (G.d f1469) (G.c f4161) (G.d f1470) (G.d f1904) (G.c f729)
        have f4229 : G.Pos (G.R (G.R f)) (G.R (G.R d)) y := G.gpp f1808 (G.c f4161) f1810 (G.d f1904) (G.c f729)
        have f4231 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f4162) (G.d f155) (G.c f1878) hab.t1 f1073
        have f4232 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f4162) cu.c2 f4231 cu.c1 hab.t1
        have f4235 : G.Pos a (G.R (G.R y)) d := G.gpp (G.c f4162) cd.d3 f4231 f55 hab.t1
        have f4501 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpn (G.d f937) f2010 f1449 f4196 f1833
        have f4505 : G.Pos (G.R (G.R b)) (G.R y) u := G.gpn (G.d f1166) f2010 f1741 f4196 f1833
        have f4516 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn (G.d f1531) f2010 f1832 f4196 f1833
        have f4519 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn f1821 f2010 f1840 f4196 f1833
        have f4521 : G.Pos f (G.R y) a := G.gpq (G.d f1905) (G.c f937) (G.c f1081) (G.c f4196) (G.d f1137)
        have f4527 : G.Pos f (G.R y) (G.R (G.R f)) := G.gpp (G.c f4196) f1458 f4521 (G.d f1833) (G.c f937)
        have f4534 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f920) f1072 (G.c f4197) (G.d f59)
        have f4535 : G.Pos a y (G.R (G.R d)) := G.gpq h1876 f1256 f1255 (G.c f4197) (G.d f59)
        have f4536 : G.Pos a y (G.R (G.R e)) := G.gpq h1876 f1440 f1461 (G.c f4197) (G.d f59)
        have f4537 : G.Pos a (G.R b) (G.R y) := G.gpq (G.c f4197) (G.d f4501) (G.d ta.t0) (G.c f920) f4534
        have f4540 : G.Pos y (G.R (G.R d)) u := G.gpq (G.d f4213) (G.d g1879) (G.d f4202) (G.c f4535) (G.d f4197)
        have f4541 : G.Pos y (G.R (G.R e)) u := G.gpq (G.d f4216) (G.d g1879) (G.d f4202) (G.c f4536) (G.d f4197)
        have f4552 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpm (G.d f1449) (G.d f4199) (G.d f2010) (G.d f1463) f1742
        have f4560 : G.Pos (G.R (G.R f)) (G.R y) u := G.gpm (G.d f1741) (G.d f4199) (G.d f2010) (G.d f1470) f1742
        have f4563 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpm (G.d f1832) (G.d f4199) (G.d f2010) f1810 f1742
        have f4564 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpm (G.d f1840) (G.d f4199) (G.d f2010) f1842 f1742
        have f4568 : G.Pos (G.R (G.R f)) d (G.R y) := G.gpq (G.d f1247) (G.d f4199) (G.d f4527) (G.d rdf.v2) (G.c f1045)
        have f4574 : G.Pos (G.R y) a d := G.gpp (G.c f4552) (G.c f1949) (G.d f4537) (G.d f4568) (G.c f4199)
        have f4628 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpq (G.d f1892) (G.c f1793) (G.c f1791) (G.c f4213) (G.d f608)
        have f4638 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq f4535 (G.d f4552) (G.d ta.t0) (G.d f1782) (G.c f4218)
        have f4640 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq f4536 (G.d f4552) (G.d ta.t0) (G.d f1831) (G.c f4218)
        have f4647 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq (G.d f4540) (G.d f4560) (G.d tu.t0) (G.c f1700) (G.c f4226)
        have f4649 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq (G.d f4541) (G.d f4560) (G.d tu.t0) (G.c f1737) (G.c f4226)
        have f4671 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpq f4628 (G.d f4563) (G.d td.t2) (G.c f1830) (G.c f4229)
        have f4682 : G.Pos a u (G.R y) := G.gpm (G.c f4574) f4232 lud.u0 (G.d f811) f4235
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1303, f1441, f1462, f930, f4682, (G.d f1781), (G.d f1782), (G.c f1046), f4638, (G.d f1831), (G.c f1350), f4640, (G.c f1449), (G.d f4552), (G.d f4501), (G.c f1697), (G.c f1700), (G.c f1679), f4647, (G.c f1737), (G.c f1732), f4649, (G.c f1741), (G.d f4560), (G.d f4505), (G.c f1830), (G.c f1818), f4671, (G.c f1832), (G.d f4563), (G.d f4516), (G.c f1840), (G.d f4564), (G.d f4519), (G.d f2010)⟩
      · exact h
    have f2012 : G.Pos (G.R b) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl g2011
    have f2013 : G.Pos b (G.R (G.R y)) (G.R b) := G.gpp g2008 (G.d f889) g2011 cf.d2 (G.d f881)
    have f2017 : G.Pos (G.R (G.R b)) (G.R y) f := G.rotP rfl rfl (G.cube f).symm f2012
    have f2018 : G.Pos (G.R b) y (G.R (G.R b)) := G.gpp f2009 (G.c f1742) f2012 f199 f1764
    have f2022 : G.Pos (G.R b) u (G.R (G.R y)) := G.gpq (G.d f70) (G.d f2013) (G.c f2002) (G.c f899) (G.c f14)
    have f2024 : G.Pos (G.R b) w (G.R (G.R y)) := G.gpq (G.d f72) (G.d f2013) (G.c f2002) (G.c f901) (G.c f14)
    have f2026 : G.Pos (G.R (G.R b)) (G.R y) b := G.gpp f2010 (G.d f957) f2017 f1450 f1833
    have f2030 : G.Pos (G.R (G.R b)) (G.R u) y := G.gpq (G.d f903) (G.d f2018) (G.c f2007) (G.c f838) (G.c f836)
    have f2036 : G.Pos b (G.R (G.R w)) (G.R y) := G.gpq (G.d f1134) (G.d f2026) (G.c f1996) (G.c f1211) (G.d f1131)
    have g2038 : G.Pos b (G.R (G.R f)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR mf)) (G.memR my) (Dis.n02 disbf) (Dis.n01 disby) (Dis.n21 disfy) with h | h
      · exact h
      · exfalso
        have f3611 : G.Pos b (G.R y) a := G.gpq (G.c f1996) f87 (G.c f1073) h (G.d f1500)
        have f3612 : G.Pos b (G.R y) u := G.gpp h (G.c cu.c1) f3611 (G.c ruf.u2) f87
        have f3614 : G.Pos b (G.R y) w := G.gpp h (G.c cw.c1) f3611 (G.c rwf.u2) f87
        have f3615 : G.Pos b (G.R y) (G.R (G.R d)) := G.gpp h f250 f3611 (G.d f1809) f87
        have f3616 : G.Pos b (G.R y) (G.R (G.R e)) := G.gpp h f85 f3611 (G.c f1841) f87
        have f3624 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpm (G.d f1449) (G.d h) (G.d f2010) (G.c f87) (G.c f1450)
        have f3641 : G.Pos (G.R (G.R f)) (G.R y) u := G.gpm (G.d f1741) (G.d h) (G.d f2010) (G.d ruf.u2) (G.c f1450)
        have f3644 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpm (G.d f1832) (G.d h) (G.d f2010) f1809 (G.c f1450)
        have f3645 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpm (G.d f1840) (G.d h) (G.d f2010) (G.d f1841) (G.c f1450)
        have f3687 : G.Pos a u (G.R y) := G.gpq cu.c1 (G.d f3624) (G.d f3611) f1462 (G.d f87)
        have f3693 : G.Pos a w (G.R y) := G.gpq cw.c1 (G.d f3624) (G.d f3611) (G.d f1378) (G.d f87)
        have f3695 : G.Pos a (G.R (G.R w)) (G.R y) := G.gpq (G.d f88) (G.d f3624) (G.d f3611) (G.d f1724) (G.d f87)
        have f3698 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq (G.d f250) (G.d f3624) (G.d f3611) (G.d f1782) (G.d f87)
        have f3701 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq (G.d f85) (G.d f3624) (G.d f3611) (G.d f1831) (G.d f87)
        have f3724 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.c f3611) (G.c tb.t2) (G.c ta.t0) (G.c f2026) (G.c tb.t0)
        have f3730 : G.Pos (G.R y) u (G.R (G.R w)) := G.gpq (G.d f3687) (G.d f2036) (G.d f3695) (G.c f3612) (G.c f3611)
        have f3791 : G.Pos u w (G.R y) := G.gpm (G.d f3612) (G.d luw.u0) ruw.u0 (G.c f3687) (G.d cu.c1)
        have f3792 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq rud.u2 (G.c f3730) (G.d f3612) (G.c f1692) ruw.u2
        have f3793 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq rue.u2 (G.d f3641) (G.d f3612) (G.c f1737) ruf.u2
        have f3794 : G.Pos (G.R y) u (G.R (G.R b)) := G.gpq (G.d f3687) (G.c f2026) f3724 (G.c f3612) (G.c f3611)
        have f3796 : G.Pos (G.R y) w (G.R (G.R b)) := G.gpq (G.d f3791) (G.c f2026) f3794 (G.c f3614) (G.c f3612)
        have f3797 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d f3792) (G.c f2026) f3794 (G.c f3615) (G.c f3612)
        have f3798 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R b)) := G.gpq (G.d f3793) (G.c f2026) f3794 (G.c f3616) (G.c f3612)
        have f3802 : G.Pos w (G.R y) (G.R (G.R d)) := G.gpn (G.d f1773) (G.c f3693) (G.c ldw.u2) (G.d f3614) (G.d cw.c1)
        have f3803 : G.Pos w (G.R (G.R e)) (G.R y) := G.gpq rwe.u2 (G.c f3796) (G.d f3614) (G.c f1837) (G.d cw.c3)
        have f3804 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R e)) := G.gpp (G.c f3802) (G.c f3616) (G.c f3615) (G.d f3803) (G.c f3614)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1303, f1441, f1462, f930, f3687, (G.d f1781), (G.d f1782), (G.c f1046), f3698, (G.d f1831), (G.c f1350), f3701, (G.c f1449), (G.d f3624), (G.c f3724), (G.c f1697), (G.c f1700), (G.c f1679), f3792, (G.c f1737), (G.c f1732), f3793, (G.c f1741), (G.d f3641), (G.c f3794), (G.c f1830), (G.c f1818), (G.c f3804), (G.c f1832), (G.d f3644), (G.c f3797), (G.c f1840), (G.d f3645), (G.c f3798), (G.d f2010)⟩
    have f2039 : G.Pos (G.R b) f (G.R (G.R y)) := G.rotP rfl (G.cube f).symm rfl g2038
    have g2041 : G.Pos u (G.R u) y := by
      rcases G.gp mu (G.memR mu) my (rne01 nu) (Dis.n00 disuy) (Dis.n10 disuy) with h | h
      · exact h
      · exfalso
        have f3103 : G.Pos u y (G.R b) := G.gpp h (G.c f70) (G.c g1879) (G.d f230) (G.c f204)
        have f3108 : G.Pos u y (G.R w) := G.gpp h (G.c f206) (G.c g1879) (G.d f326) (G.c f204)
        have f3119 : G.Pos (G.R u) (G.R a) y := G.gpm (G.d h) (G.c f903) (G.c f186) (G.c f2030) f1088
        have f3122 : G.Pos (G.R u) w y := G.gpq (G.d quw.t1) f3119 (G.d h) (G.d luw.v1) (G.c f186)
        have f3124 : G.Pos (G.R u) d y := G.gpq (G.d qud.t1) f3119 (G.d h) (G.d lud.v1) (G.c f186)
        have f3126 : G.Pos (G.R u) e y := G.gpq (G.d que.t1) f3119 (G.d h) (G.d lue.v1) (G.c f186)
        have f3128 : G.Pos (G.R u) f y := G.gpq (G.d quf.t1) f3119 (G.d h) (G.d luf.v1) (G.c f186)
        have f3131 : G.Pos (G.R u) b y := G.gpm (G.d h) (G.c f939) (G.c f120) (G.c f2030) f1088
        have f3183 : G.Pos (G.R b) (G.R a) y := G.gpm (G.d f3103) f836 (G.c f76) f2018 f1193
        have f3186 : G.Pos (G.R b) w y := G.gpq (G.d f311) f3183 (G.d f3103) (G.c f78) (G.c f76)
        have f3187 : G.Pos (G.R b) (G.R w) y := G.gpq (G.c f427) f3183 (G.d f3103) (G.c f95) (G.c f76)
        have f3189 : G.Pos (G.R b) e y := G.gpq (G.c f173) f3183 (G.d f3103) (G.c f61) (G.c f76)
        have f3190 : G.Pos (G.R b) f y := G.gpq (G.c f200) f3183 (G.d f3103) (G.c f62) (G.c f76)
        have f3192 : G.Pos (G.R b) b y := G.gpm (G.d f3103) f837 (G.c f899) f2018 f1193
        have f3199 : G.Pos u (G.R (G.R y)) (G.R w) := G.gpp (G.d f1859) (G.d f427) (G.c f2022) f3108 f3103
        have f3203 : G.Pos y (G.R w) b := G.gpq (G.d f3187) (G.c g1906) (G.d f3192) (G.c f3108) (G.c f3103)
        have f3222 : G.Pos y (G.R w) e := G.gpq (G.d f3187) (G.d f1911) (G.d f3189) (G.c f3108) (G.c f3103)
        have f3457 : G.Pos w y d := G.gpp (G.c f3122) (G.c ldw.u0) (G.c g1885) budw.v0 (G.c luw.u1)
        have f3458 : G.Pos w (G.R (G.R y)) (G.R u) := G.gpp (G.d f1865) (G.d f252) (G.c f2024) (G.c f3122) (G.c f3186)
        have f3459 : G.Pos y d b := G.gpq (G.d f3124) (G.c g1942) (G.d f3131) (G.c f3457) (G.d f3122)
        have f3460 : G.Pos y d e := G.gpq (G.d f3124) (G.d f1946) (G.d f3126) (G.c f3457) (G.d f3122)
        have f3461 : G.Pos y d f := G.gpq (G.d f3124) (G.d f1947) (G.d f3128) (G.c f3457) (G.d f3122)
        have f3467 : G.Pos (G.R u) d (G.R (G.R y)) := G.gpp (G.c budw.v0) (G.d f1860) f3124 (G.d f3458) f3122
        have f3470 : G.Pos e b y := G.gpn (G.c g1894) (G.d rue.v0) (G.c f3126) (G.c f56) (G.c lue.u1)
        have f3471 : G.Pos e f y := G.gpn (G.c g1894) (G.d buef.v0) (G.c f3126) (G.d lef.u0) (G.c lue.u1)
        have f3474 : G.Pos f b y := G.gpn (G.c g1900) (G.d ruf.v0) (G.c f3128) (G.c f57) (G.c luf.u1)
        have f3475 : G.Pos f (G.R (G.R y)) (G.R u) := G.gpq (G.d g2008) (G.c f3128) (G.d ruf.v0) (G.d f1874) f3474
        have f3478 : G.Pos b (G.R (G.R y)) (G.R u) := G.gpp (G.d f1856) (G.c f91) f2013 (G.c f3131) (G.c f3192)
        have f3479 : G.Pos (G.R u) e (G.R (G.R y)) := G.gpp (G.c rue.v0) (G.d f1860) f3126 (G.d f3478) f3131
        have f3574 : G.Pos f (G.R (G.R y)) d := G.gpp (G.d f1874) (G.d rdf.v0) (G.c f2039) (G.d f3461) (G.c f3190)
        have f3575 : G.Pos f (G.R (G.R y)) e := G.gpp (G.d f1874) (G.d ref.v0) (G.c f2039) (G.c f3471) (G.c f3190)
        have f3577 : G.Pos b (G.R (G.R y)) (G.R w) := G.gpp (G.d f1856) (G.c f103) f2013 (G.d f3203) (G.c f3192)
        have f3578 : G.Pos b (G.R (G.R y)) d := G.gpp (G.d f1856) cd.d2 f2013 (G.d f3459) (G.c f3192)
        have f3579 : G.Pos b (G.R (G.R y)) e := G.gpp (G.d f1856) ce.d2 f2013 (G.c f3470) (G.c f3192)
        have f3588 : G.Pos (G.R w) e (G.R (G.R y)) := G.gpq (G.d buwe.u1) (G.d f3577) (G.d f3199) (G.c rwe.v0) (G.d ruw.u1)
        have f3590 : G.Pos e (G.R (G.R y)) d := G.gpp (G.d f1871) bdwe.u1 (G.c f3588) (G.d f3460) (G.d f3222)
        exact G.no7 mb (G.memR (G.memR my)) my (G.memR mu) md me mf
          ⟨(G.d f1856), f3478, f3578, f3579, g2008, (G.c f3131), (G.d f3459), (G.c f3470), (G.c f3474), rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, f1860, f1868, f1871, f1874, (G.d f3467), (G.d f3479), (G.c f3475), (G.c f3590), (G.c f3574), (G.c f3575), (G.d f3124), (G.d f3126), (G.d f3128), f3460, f3461, (G.d f3471), (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
    have f2042 : G.Pos (G.R u) (G.R (G.R u)) (G.R y) := G.rotP rfl rfl rfl g2041
    have f2044 : G.Pos (G.R u) y a := G.gpp (G.c f2030) (G.d f204) (G.c g2041) (G.c f931) f1088
    have f2048 : G.Pos (G.R u) (G.R (G.R a)) (G.R y) := G.gpp (G.d f963) (G.c f1880) (G.c f90) f2042 (G.c f1016)
    have g2056 : G.Pos u (G.R u) (G.R y) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exact h
      · exfalso
        have f2923 : G.Pos u a (G.R y) := G.gpm (G.d tu.t0) (G.c f204) (G.c g1879) h g2041
        have f2925 : G.Pos u (G.R y) b := G.gpn (G.d g1906) h (G.d f120) (G.d tu.t0) g2041
        have f2926 : G.Pos u (G.R y) v := G.gpn f1908 h quv.t1 (G.d tu.t0) g2041
        have f2927 : G.Pos u (G.R y) w := G.gpn f1909 h quw.t1 (G.d tu.t0) g2041
        have f2930 : G.Pos u (G.R y) f := G.gpn f1912 h quf.t1 (G.d tu.t0) g2041
        have f2957 : G.Pos a (G.R y) b := G.gpn (G.c f1913) (G.c f2923) cu.c1 (G.d ta.t0) g1879
        have f2958 : G.Pos a (G.R y) v := G.gpn g1882 (G.c f2923) luv.u0 (G.d ta.t0) g1879
        have f2959 : G.Pos a (G.R y) w := G.gpn g1885 (G.c f2923) luw.u0 (G.d ta.t0) g1879
        have f2962 : G.Pos a (G.R y) f := G.gpn g1900 (G.c f2923) luf.u0 (G.d ta.t0) g1879
        have f2970 : G.Pos b v (G.R y) := G.gpq f1148 (G.d f2925) (G.c f1996) (G.c ruv.u0) f1147
        have f2971 : G.Pos b w (G.R y) := G.gpq f1149 (G.d f2925) (G.c f1996) (G.c ruw.u0) f1147
        have f2974 : G.Pos v (G.R y) w := G.gpq (G.d f2926) rvw.u0 (G.d buvw.u0) (G.c f2970) (G.d ruv.u0)
        have f2977 : G.Pos v (G.R y) f := G.gpq (G.d f2926) rvf.u0 (G.d buvf.u0) (G.c f2970) (G.d ruv.u0)
        have f2980 : G.Pos w (G.R y) f := G.gpq (G.d f2927) rwf.u0 (G.d buwf.u0) (G.c f2971) (G.d ruw.u0)
        exact G.no7 ma (G.memR my) mb mf mw mv mu
          ⟨f2957, f2962, f2959, f2958, (G.c f2923), (G.d f57), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g1990), (G.d f2971), (G.d f2970), (G.c f2925), (G.c f2980), (G.c f2977), (G.c f2930), (G.c f2974), (G.c f2927), (G.c f2926), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f2057 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl g2056
    have f2058 : G.Pos u (G.R (G.R y)) (G.R u) := G.gpn g2056 (G.d f1859) g2041 (G.d f817) (G.d tu.t0)
    have f2059 : G.Pos (G.R u) (G.R y) b := G.gpp (G.c g2056) (G.c f106) (G.c f1880) (G.c f120) (G.c f186)
    have f2060 : G.Pos (G.R u) (G.R y) v := G.gpp (G.c g2056) (G.d luv.v1) (G.c f1880) (G.d quv.t1) (G.c f186)
    have f2061 : G.Pos (G.R u) (G.R y) w := G.gpp (G.c g2056) (G.d luw.v1) (G.c f1880) (G.d quw.t1) (G.c f186)
    have f2062 : G.Pos (G.R u) (G.R y) d := G.gpp (G.c g2056) (G.d lud.v1) (G.c f1880) (G.d qud.t1) (G.c f186)
    have f2063 : G.Pos (G.R u) (G.R y) e := G.gpp (G.c g2056) (G.d lue.v1) (G.c f1880) (G.d que.t1) (G.c f186)
    have f2064 : G.Pos (G.R u) (G.R y) f := G.gpp (G.c g2056) (G.d luf.v1) (G.c f1880) (G.d quf.t1) (G.c f186)
    have f2065 : G.Pos (G.R y) u (G.R (G.R a)) := G.gpp (G.d g2056) (G.c ta.t2) (G.c tu.t0) (G.d f2048) (G.c tu.t1)
    have f2067 : G.Pos (G.R y) u (G.R (G.R u)) := G.gpp (G.d g2056) (G.c tu.t2) (G.c tu.t0) (G.d f2042) (G.c tu.t1)
    have f2073 : G.Pos (G.R (G.R u)) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm f2057
    have f2074 : G.Pos (G.R u) a (G.R (G.R y)) := G.gpq (G.c f1304) (G.d f2058) f2057 (G.d f204) f392
    have f2097 : G.Pos b (G.R w) (G.R y) := G.gpq ruw.v1 (G.c f1996) (G.d f2059) f135 f118
    have f2098 : G.Pos b d (G.R y) := G.gpq rud.v0 (G.c f1996) (G.d f2059) f117 f118
    have f2099 : G.Pos b e (G.R y) := G.gpq rue.v0 (G.c f1996) (G.d f2059) f136 f118
    have f2100 : G.Pos b (G.R (G.R y)) (G.R u) := G.gpn (G.d f2059) f2013 (G.c f91) (G.d f814) f1992
    have f2103 : G.Pos (G.R u) d (G.R (G.R y)) := G.gpq f2062 (G.d f2100) (G.d f815) (G.c rud.v0) f2059
    have f2104 : G.Pos (G.R u) e (G.R (G.R y)) := G.gpq f2063 (G.d f2100) (G.d f815) (G.c rue.v0) f2059
    have f2105 : G.Pos (G.R u) f (G.R (G.R y)) := G.gpq f2064 (G.d f2100) (G.d f815) (G.c ruf.v0) f2059
    have f2113 : G.Pos (G.R y) v (G.R (G.R a)) := G.gpp (G.c f2060) (G.c ta.t2) (G.c tv.t0) (G.d f2048) (G.c tu.t1)
    have f2121 : G.Pos (G.R y) w (G.R (G.R a)) := G.gpp (G.c f2061) (G.c ta.t2) (G.c tw.t0) (G.d f2048) (G.c tu.t1)
    have f2124 : G.Pos (G.R y) w (G.R (G.R u)) := G.gpp (G.c f2061) (G.c tu.t2) (G.c tw.t0) (G.d f2042) (G.c tu.t1)
    have f2128 : G.Pos d (G.R y) e := G.gpm f127 (G.d f2062) (G.d f1893) (G.d bude.v0) f124
    have f2129 : G.Pos d (G.R y) f := G.gpm f128 (G.d f2062) (G.d f1893) (G.d budf.v0) f124
    have f2130 : G.Pos e (G.R y) f := G.gpm f166 (G.d f2063) (G.d f1899) (G.d buef.v0) f163
    have f2135 : G.Pos (G.R (G.R u)) w y := G.gpm f2073 (G.d f2124) (G.d f1512) (G.d tu.t2) (G.d f2067)
    have f2140 : G.Pos u y (G.R (G.R b)) := G.gpp (G.c f2073) (G.c f930) (G.c g1879) (G.d f1484) (G.c f1302)
    have f2143 : G.Pos u y (G.R (G.R d)) := G.gpp (G.c f2073) (G.c f1303) (G.c g1879) (G.d f1614) (G.c f1302)
    have f2144 : G.Pos u y (G.R (G.R e)) := G.gpp (G.c f2073) (G.c f1441) (G.c g1879) (G.d f1655) (G.c f1302)
    have f2145 : G.Pos u y (G.R (G.R f)) := G.gpp (G.c f2073) (G.c f1462) (G.c g1879) (G.d f1668) (G.c f1302)
    have f2204 : G.Pos b (G.R (G.R y)) (G.R w) := G.gpn f2097 f2013 (G.c f103) (G.d f814) f1992
    have f2205 : G.Pos b (G.R (G.R y)) d := G.gpn f2098 f2204 rdw.u1 (G.d f814) f2097
    have f2211 : G.Pos d e (G.R (G.R y)) := G.gpq f2128 (G.d f2205) (G.d f826) (G.c rde.u0) (G.c f2098)
    have f2212 : G.Pos d f (G.R (G.R y)) := G.gpq f2129 (G.d f2205) (G.d f826) (G.c rdf.u0) (G.c f2098)
    have f2213 : G.Pos b (G.R (G.R y)) e := G.gpn f2099 f2013 ce.d2 (G.d f814) f1992
    have f2214 : G.Pos e f (G.R (G.R y)) := G.gpq f2130 (G.d f2213) (G.d f829) (G.c ref.u0) (G.c f2099)
    have f2219 : G.Pos w y (G.R (G.R b)) := G.gpp (G.c f2135) (G.c f934) (G.c g1885) (G.d f1487) (G.c luw.u2)
    have f2220 : G.Pos w y (G.R (G.R e)) := G.gpp (G.c f2135) f1377 (G.c g1885) (G.d f1656) (G.c luw.u2)
    have f2221 : G.Pos w y (G.R (G.R f)) := G.gpp (G.c f2135) f1378 (G.c g1885) (G.d f1669) (G.c luw.u2)
    have f2224 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.gpq f1679 (G.c f2007) (G.d f2140) (G.d f1522) (G.d f1159)
    have f2225 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1732 (G.c f2007) (G.d f2140) (G.d f1803) (G.d f1159)
    have f2226 : G.Pos (G.R (G.R b)) (G.R y) u := G.gpn (G.d f2140) f2026 (G.c cu.c3) (G.d tb.t2) f2003
    have f2229 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq f2143 (G.d f2226) (G.d tu.t0) (G.c f1679) f2140
    have f2230 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq f2144 (G.d f2226) (G.d tu.t0) (G.c f1732) f2140
    have f2231 : G.Pos u (G.R (G.R f)) (G.R y) := G.gpq f2145 (G.d f2226) (G.d tu.t0) (G.c f1741) f2140
    have f2232 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpm (G.c f1791) (G.d f2143) (G.d f1892) (G.d f1697) (G.c f1276)
    have f2233 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpm (G.c f1808) (G.d f2143) (G.d f1892) (G.d f1700) (G.c f1276)
    have f2234 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm (G.c f1844) (G.d f2144) (G.d f1898) (G.d f1737) (G.d f1395)
    have f2261 : G.Pos (G.R (G.R b)) (G.R y) w := G.gpn (G.d f2219) f2026 (G.c cw.c3) (G.d tb.t2) f2003
    have f2262 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn f2224 f2261 f1772 (G.d tb.t2) (G.d f2219)
    have f2263 : G.Pos w (G.R (G.R e)) (G.R y) := G.gpq f2220 (G.d f2261) (G.d tw.t0) (G.c f1837) f2219
    have f2264 : G.Pos w (G.R (G.R f)) (G.R y) := G.gpq f2221 (G.d f2261) (G.d tw.t0) (G.c f1839) f2219
    have f2265 : G.Pos (G.R (G.R e)) (G.R y) (G.R (G.R d)) := G.gpn (G.d f2232) (G.c f2263) f1787 (G.d te.t2) (G.d f2220)
    have f2266 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpn (G.d f2233) (G.c f2264) f1802 (G.d tf.t2) (G.d f2221)
    have f2267 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn f2225 f2026 f1361 (G.d tb.t2) f2003
    have f2268 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpq f2234 (G.d f2267) (G.d te.t2) (G.c f1840) (G.c f2225)
    have g2269 : G.Pos u (G.R y) v := by
      rcases G.gp mu mv (G.memR my) (Dis.n00 disuv) (Dis.n01 disuy) (Dis.n01 disvy) with h | h
      · exfalso
        have f2831 : G.Pos u (G.R y) a := G.gpm (G.c f1074) h (G.c f2065) (G.d luv.u0) f1161
        have f2855 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.c f2831) (G.c tb.t2) (G.c ta.t0) (G.c f2226) (G.c tu.t0)
        have f2858 : G.Pos (G.R y) a (G.R (G.R d)) := G.gpp (G.c f2831) (G.c td.t2) (G.c ta.t0) (G.d f2229) (G.c tu.t0)
        have f2859 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.c f2831) (G.c te.t2) (G.c ta.t0) (G.d f2230) (G.c tu.t0)
        have f2860 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.c f2831) (G.c tf.t2) (G.c ta.t0) (G.d f2231) (G.c tu.t0)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1303, f1441, f1462, f930, (G.d f2831), (G.d f1781), (G.d f1782), (G.c f1046), (G.c f2858), (G.d f1831), (G.c f1350), (G.c f2859), (G.c f1449), (G.c f2860), (G.c f2855), (G.c f1697), (G.c f1700), (G.c f1679), f2229, (G.c f1737), (G.c f1732), f2230, (G.c f1741), f2231, (G.d f2226), (G.c f1830), (G.c f1818), (G.d f2265), (G.c f1832), (G.d f2266), (G.d f2262), (G.c f1840), f2268, (G.d f2267), (G.d f2010)⟩
      · exact h
    have f2271 : G.Pos u (G.R y) b := G.gpn (G.d f1147) g2269 ruv.u0 (G.c f2065) f1161
    have f2272 : G.Pos u (G.R y) w := G.gpn f1162 g2269 buvw.u0 (G.c f2065) f1161
    have f2274 : G.Pos u (G.R y) e := G.gpn (G.c f1152) g2269 buve.u0 (G.c f2065) f1161
    have f2276 : G.Pos v (G.R y) b := G.gpm (G.d ruv.u0) (G.c f2113) (G.d g2269) (G.d f1148) (G.c f1161)
    have f2277 : G.Pos v (G.R y) w := G.gpm (G.d buvw.u0) (G.c f2113) (G.d g2269) f1172 (G.c f1161)
    have f2279 : G.Pos v (G.R y) e := G.gpm (G.d buve.u0) (G.c f2113) (G.d g2269) (G.c f1155) (G.c f1161)
    have f2292 : G.Pos b w (G.R y) := G.gpq f1149 (G.d f2271) (G.c f1996) (G.c ruw.u0) f1147
    have f2314 : G.Pos w (G.R y) e := G.gpm (G.d buwe.u0) (G.c f2121) (G.d f2272) (G.c f1157) (G.c f1162)
    have g2386 : G.Pos u (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mu (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disud) (Dis.n02 disuy) (Dis.n22 disdy) with h | h
      · exfalso
        have f2585 : G.Pos (G.R u) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f2613 : G.Pos (G.R u) b y := G.gpm f2585 (G.c f108) (G.c rud.v0) f2044 (G.d lud.u1)
        have f2619 : G.Pos (G.R u) e y := G.gpm f2585 (G.d lue.u1) (G.c bude.v0) f2044 (G.d lud.u1)
        have f2621 : G.Pos (G.R u) f y := G.gpm f2585 (G.d luf.u1) (G.c budf.v0) f2044 (G.d lud.u1)
        have f2624 : G.Pos d b y := G.gpn (G.c f1887) (G.d rud.v0) (G.c f2585) (G.d f55) (G.c lud.u1)
        have f2630 : G.Pos d e y := G.gpn (G.c f1887) (G.d bude.v0) (G.c f2585) (G.d lde.u0) (G.c lud.u1)
        have f2632 : G.Pos d f y := G.gpn (G.c f1887) (G.d budf.v0) (G.c f2585) (G.d ldf.u0) (G.c lud.u1)
        have f2733 : G.Pos b y e := G.gpp (G.c f2613) f56 (G.d f1913) rue.v0 f108
        have f2735 : G.Pos b y f := G.gpp (G.c f2613) f57 (G.d f1913) ruf.v0 f108
        have f2772 : G.Pos e f y := G.gpn (G.c g1894) (G.d buef.v0) (G.c f2619) (G.d lef.u0) (G.c lue.u1)
        exact G.no7 mb (G.memR (G.memR my)) my (G.memR mu) md me mf
          ⟨(G.d f1856), f2100, f2205, f2213, g2008, (G.c f2613), (G.c f2624), f2733, f2735, rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, f1860, f1868, f1871, f1874, (G.d f2103), (G.d f2104), (G.d f2105), (G.d f2211), (G.d f2212), (G.d f2214), (G.d f2585), (G.d f2619), (G.d f2621), (G.d f2630), (G.d f2632), (G.d f2772), (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
      · exact h
    have f2388 : G.Pos (G.R (G.R d)) a (G.R (G.R y)) := G.gpp (G.d f1303) (G.c f1890) (G.c f1248) (G.d g2386) (G.c f1288)
    have g2401 : G.Pos a (G.R a) (G.R y) := by
      rcases G.gp ma (G.memR ma) (G.memR my) (rne01 na) (Dis.n01 disay) (Dis.n11 disay) with h | h
      · exact h
      · exfalso
        have f2545 : G.Pos a (G.R y) b := G.gpn (G.c f1913) h hab.t1 (G.d ta.t0) h1876
        have f2546 : G.Pos a (G.R y) u := G.gpn g1879 h cu.c2 (G.d ta.t0) h1876
        have f2547 : G.Pos a (G.R y) v := G.gpn g1882 h cv.c2 (G.d ta.t0) h1876
        have f2548 : G.Pos a (G.R y) w := G.gpn g1885 h cw.c2 (G.d ta.t0) h1876
        have f2550 : G.Pos a (G.R y) e := G.gpn g1894 h ce.d3 (G.d ta.t0) h1876
        exact G.no7 ma (G.memR my) mb me mw mv mu
          ⟨f2545, f2550, f2548, f2547, f2546, (G.d f56), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f2099), (G.d f2292), (G.c f2276), (G.c f2271), (G.c f2314), (G.c f2279), (G.c f2274), (G.c f2277), (G.c f2272), (G.c g2269), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
    have f2403 : G.Pos a (G.R u) (G.R y) := G.gpq (G.d f179) (G.d ta.t0) g2401 (G.d f2044) h1876
    have f2404 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn g2401 (G.c f2074) (G.d f179) (G.d f811) f2403
    have f2411 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm g2401 (G.c f2388) f1255 (G.d f811) f2404
    have f2449 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.d f2411) (G.c tb.t2) (G.c ta.t0) (G.c f2262) (G.c td.t2)
    have f2451 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.d f2411) (G.c te.t2) (G.c ta.t0) (G.c f2265) (G.c td.t2)
    have f2452 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.d f2411) (G.c tf.t2) (G.c ta.t0) (G.c f2266) (G.c td.t2)
    have g2476 : G.Pos a (G.R y) b := by
      rcases G.gp ma mb (G.memR my) (Dis.n00 disab) (Dis.n01 disay) (Dis.n01 disby) with h | h
      · exfalso
        have f2504 : G.Pos a u (G.R y) := G.gpq cu.c1 g2401 h cu.c2 hab.t1
        have f2505 : G.Pos a v (G.R y) := G.gpq cv.c1 g2401 h cv.c2 hab.t1
        have f2506 : G.Pos a w (G.R y) := G.gpq cw.c1 g2401 h cw.c2 hab.t1
        have f2508 : G.Pos a e (G.R y) := G.gpq (G.d f56) g2401 h ce.d3 hab.t1
        exact G.no7 ma mb me mw mv mu (G.memR my)
          ⟨(G.d f56), cw.c1, cv.c1, cu.c1, h, lwe.u0, lve.u0, lue.u0, f2508, lvw.u0, luw.u0, f2506, luv.u0, f2505, f2504, (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), f2099, (G.c rvw.u0), (G.c ruw.u0), f2292, (G.c ruv.u0), (G.d f2276), (G.d f2271), (G.c bvwe.u0), (G.c buwe.u0), (G.d f2314), (G.c buve.u0), (G.d f2279), (G.d f2274), (G.c buvw.u0), (G.d f2277), (G.d f2272), (G.d g2269)⟩
      · exact h
    rcases G.gp ma mu (G.memR my) (Dis.n00 disau) (Dis.n01 disay) (Dis.n01 disuy) with h | h
    · exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
        ⟨f1303, f1441, f1462, f930, h, (G.d f1781), (G.d f1782), (G.c f1046), f2411, (G.d f1831), (G.c f1350), (G.c f2451), (G.c f1449), (G.c f2452), (G.c f2449), (G.c f1697), (G.c f1700), (G.c f1679), f2229, (G.c f1737), (G.c f1732), f2230, (G.c f1741), f2231, (G.d f2226), (G.c f1830), (G.c f1818), (G.d f2265), (G.c f1832), (G.d f2266), (G.d f2262), (G.c f1840), f2268, (G.d f2267), (G.d f2010)⟩
    · have f2487 : G.Pos a (G.R y) v := G.gpn cv.c2 h luv.u0 g2401 cu.c2
      have f2488 : G.Pos a (G.R y) w := G.gpn cw.c2 h luw.u0 g2401 cu.c2
      have f2490 : G.Pos a (G.R y) e := G.gpn ce.d3 h lue.u0 g2401 cu.c2
      exact G.no7 ma (G.memR my) mb me mw mv mu
        ⟨g2476, f2490, f2488, f2487, h, (G.d f56), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f2099), (G.d f2292), (G.c f2276), (G.c f2271), (G.c f2314), (G.c f2279), (G.c f2274), (G.c f2277), (G.c f2272), (G.c g2269), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
  · have h12467 := h
    have f12468 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl h12467
    have f12469 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f12468
    have g12470 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR (G.memR mb)) (G.memR (G.memR my)) (Dis.n02 disab) (Dis.n02 disay) (Dis.n22 disby) with h | h
      · exact h
      · exfalso
        have f18387 : G.Pos (G.R a) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm h
        have f18388 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f155) h f1072 (G.d f12469) (G.d f902)
        have f18389 : G.Pos a b (G.R (G.R y)) := G.gpp hab.t1 h (G.c f918) f18388 f1072
        have f18390 : G.Pos a u (G.R (G.R y)) := G.gpp cu.c2 h f930 f18388 f1072
        have f18391 : G.Pos a v (G.R (G.R y)) := G.gpp cv.c2 h f932 f18388 f1072
        have f18392 : G.Pos a w (G.R (G.R y)) := G.gpp cw.c2 h f934 f18388 f1072
        have f18394 : G.Pos a e (G.R (G.R y)) := G.gpp ce.d3 h f936 f18388 f1072
        have f18407 : G.Pos (G.R (G.R y)) (G.R (G.R b)) b := G.gpq f1855 (G.d f18389) f1856 (G.c h) f1853
        have f18422 : G.Pos (G.R (G.R a)) (G.R y) (G.R b) := G.rotP rfl rfl rfl f18387
        have f18423 : G.Pos (G.R a) (G.R (G.R a)) y := G.gpp f155 f18387 f80 (G.d h12467) (G.d hab.t1)
        have f18439 : G.Pos (G.R a) b (G.R y) := G.gpm (G.d ta.t1) f80 f18387 f12468 f18423
        have f18440 : G.Pos y b a := G.gpq tb.t0 (G.c h12467) ta.t0 (G.c f18387) ta.t1
        have f18457 : G.Pos a y u := G.gpn f18390 h12467 cu.c2 (G.d f1853) f18388
        have f18458 : G.Pos a y v := G.gpn f18391 h12467 cv.c2 (G.d f1853) f18388
        have f18459 : G.Pos a y w := G.gpn f18392 h12467 cw.c2 (G.d f1853) f18388
        have f18461 : G.Pos a y e := G.gpn f18394 h12467 ce.d3 (G.d f1853) f18388
        have f18466 : G.Pos b (G.R (G.R y)) u := G.gpp (G.d f18407) (G.c cu.c1) (G.c f18389) cu.c3 (G.d f918)
        have f18467 : G.Pos b (G.R (G.R y)) v := G.gpp (G.d f18407) (G.c cv.c1) (G.c f18389) cv.c3 (G.d f918)
        have f18468 : G.Pos b (G.R (G.R y)) w := G.gpp (G.d f18407) (G.c cw.c1) (G.c f18389) cw.c3 (G.d f918)
        have f18472 : G.Pos b u y := G.gpq f18466 (G.c f18440) (G.d f1856) (G.c cu.c1) (G.c f18389)
        have f18473 : G.Pos b v y := G.gpq f18467 (G.c f18440) (G.d f1856) (G.c cv.c1) (G.c f18389)
        have f18474 : G.Pos b w y := G.gpq f18468 (G.c f18440) (G.d f1856) (G.c cw.c1) (G.c f18389)
        have f18475 : G.Pos u v (G.R (G.R y)) := G.gpm (G.d f18466) (G.d luv.u0) ruv.u0 (G.c f18390) (G.d cu.c1)
        have f18476 : G.Pos u w (G.R (G.R y)) := G.gpm (G.d f18466) (G.d luw.u0) ruw.u0 (G.c f18390) (G.d cu.c1)
        have f18478 : G.Pos u e (G.R (G.R y)) := G.gpm (G.d f18466) (G.d lue.u0) rue.u0 (G.c f18390) (G.d cu.c1)
        have f18481 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f1859) (G.d f18457) f18475 (G.c f18390)
        have f18482 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f1859) (G.d f18457) f18476 (G.c f18390)
        have f18484 : G.Pos u y e := G.gpm (G.d lue.u0) (G.d f1859) (G.d f18457) f18478 (G.c f18390)
        have f18486 : G.Pos v w (G.R (G.R y)) := G.gpm (G.d f18467) (G.d lvw.u0) rvw.u0 (G.c f18391) (G.d cv.c1)
        have f18488 : G.Pos v e (G.R (G.R y)) := G.gpm (G.d f18467) (G.d lve.u0) rve.u0 (G.c f18391) (G.d cv.c1)
        have f18491 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f1862) (G.d f18458) f18486 (G.c f18391)
        have f18493 : G.Pos v y e := G.gpm (G.d lve.u0) (G.d f1862) (G.d f18458) f18488 (G.c f18391)
        have f18496 : G.Pos w e (G.R (G.R y)) := G.gpm (G.d f18468) (G.d lwe.u0) rwe.u0 (G.c f18392) (G.d cw.c1)
        have f18500 : G.Pos w y e := G.gpm (G.d lwe.u0) (G.d f1865) (G.d f18459) f18496 (G.c f18392)
        have f18572 : G.Pos (G.R (G.R a)) b (G.R y) := G.gpp (G.c f80) f18422 (G.c f81) (G.d f12468) (G.d f69)
        have f18676 : G.Pos b (G.R y) e := G.gpp (G.c f18439) f136 (G.c f18572) ce.d1 (G.d f80)
        have f18679 : G.Pos b e y := G.gpm (G.d f18387) f18676 ce.d1 (G.d tb.t0) (G.c f18439)
        exact G.no7 ma my mb me mw mv mu
          ⟨(G.d f18440), f18461, f18459, f18458, f18457, (G.d f56), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f18679), (G.d f18474), (G.d f18473), (G.d f18472), (G.c f18500), (G.c f18493), (G.c f18484), (G.c f18491), (G.c f18482), (G.c f18481), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
    have f12471 : G.Pos (G.R a) b y := G.rotP rfl (G.cube b).symm (G.cube y).symm g12470
    have f12475 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1248) g12470 (G.d f12469) (G.c f1046) (G.d f902)
    have f12476 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1384) g12470 (G.d f12469) (G.c f1350) (G.d f902)
    have f12477 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpq (G.d f1460) g12470 (G.d f12469) (G.c f1449) (G.d f902)
    have f12478 : G.Pos (G.R (G.R a)) (G.R b) (G.R y) := G.rotP rfl rfl rfl f12471
    have f12482 : G.Pos (G.R a) d y := G.gpq (G.d cd.d3) f12471 (G.d h12467) (G.c cd.d1) (G.d hab.t1)
    have f12483 : G.Pos (G.R a) e y := G.gpq (G.d ce.d3) f12471 (G.d h12467) (G.c ce.d1) (G.d hab.t1)
    have f12484 : G.Pos (G.R a) f y := G.gpq (G.d cf.d3) f12471 (G.d h12467) (G.c cf.d1) (G.d hab.t1)
    have f12485 : G.Pos (G.R (G.R a)) (G.R u) (G.R y) := G.gpq (G.d f90) f12478 (G.d f12468) (G.d f261) (G.d f69)
    have f12486 : G.Pos (G.R (G.R a)) (G.R v) (G.R y) := G.gpq (G.d f93) f12478 (G.d f12468) (G.d f263) (G.d f69)
    have f12487 : G.Pos (G.R (G.R a)) (G.R w) (G.R y) := G.gpq (G.d f100) f12478 (G.d f12468) (G.c f141) (G.d f69)
    have g12491 : G.Pos a y (G.R u) := by
      rcases G.gp ma (G.memR mu) my (Dis.n01 disau) (Dis.n00 disay) (Dis.n10 disuy) with h | h
      · exfalso
        have f17789 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f155) (G.c f908) h12467 (G.d f179)
        have f17790 : G.Pos a y b := G.gpn (G.d f108) h12467 hab.t1 h (G.d f179)
        have f17793 : G.Pos a y u := G.gpn f204 h12467 cu.c2 h (G.d f179)
        have f17795 : G.Pos a y v := G.gpn luv.u1 h12467 cv.c2 h (G.d f179)
        have f17798 : G.Pos a y w := G.gpn luw.u1 h12467 cw.c2 h (G.d f179)
        have f17804 : G.Pos a y e := G.gpn lue.u1 h12467 ce.d3 h (G.d f179)
        have f17810 : G.Pos a (G.R u) (G.R (G.R y)) := G.gpp (G.c f908) (G.d f1853) h (G.d f12469) f17789
        have f17811 : G.Pos a (G.R y) (G.R u) := G.gpn h (G.d f811) f17810 (G.d ta.t0) (G.d f1853)
        have f17812 : G.Pos (G.R u) (G.R (G.R a)) y := G.gpn (G.d tu.t1) (G.d f908) (G.c h) (G.c f12485) (G.d f17811)
        have f17814 : G.Pos y b (G.R u) := G.gpq tb.t0 (G.d h) tu.t1 (G.c f17790) ta.t0
        have f17866 : G.Pos (G.R (G.R a)) y (G.R a) := G.gpp (G.c f17789) (G.d f90) (G.c f17812) (G.c f155) f908
        have f17867 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f17789) (G.c f180) f17866 (G.d f1075) (G.c f155)
        have f17868 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f17789) (G.c f182) f17866 (G.d f1077) (G.c f155)
        have f17873 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f17789) (G.d f118) (G.c f17812) (G.d f1073) f908
        have f17875 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f17789) (G.d f917) (G.c f17812) (G.d f1074) f908
        have f17930 : G.Pos b u y := G.gpq f1147 (G.d f17790) (G.d f17873) (G.c cu.c1) (G.c f1073)
        have f17932 : G.Pos b v y := G.gpq f1148 (G.d f17790) (G.d f17873) (G.c cv.c1) (G.c f1073)
        have f17934 : G.Pos b w y := G.gpq f1149 (G.d f17790) (G.d f17873) (G.c cw.c1) (G.c f1073)
        have f17941 : G.Pos b e y := G.gpq rue.v0 (G.d f17790) (G.c f17814) f56 f108
        have f17994 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f17875) (G.d f17793) f1161 (G.c f1074)
        have f17995 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f17875) (G.d f17793) f1162 (G.c f1074)
        have f17997 : G.Pos u y e := G.gpm (G.d lue.u0) (G.d f17875) (G.d f17793) (G.c f1152) (G.c f1074)
        have f18001 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f17867) (G.d f17795) f1172 (G.c f1075)
        have f18003 : G.Pos v y e := G.gpm (G.d lve.u0) (G.d f17867) (G.d f17795) (G.c f1155) (G.c f1075)
        have f18017 : G.Pos w y e := G.gpm (G.d lwe.u0) (G.d f17868) (G.d f17798) (G.c f1157) (G.c f1077)
        exact G.no7 ma my mb me mw mv mu
          ⟨f17790, f17804, f17798, f17795, f17793, (G.d f56), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f17941), (G.d f17934), (G.d f17932), (G.d f17930), (G.c f18017), (G.c f18003), (G.c f17997), (G.c f18001), (G.c f17995), (G.c f17994), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
      · exact h
    have f12492 : G.Pos (G.R a) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl g12491
    have f12493 : G.Pos (G.R (G.R a)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f12492
    have g12494 : G.Pos a y (G.R v) := by
      rcases G.gp ma (G.memR mv) my (Dis.n01 disav) (Dis.n00 disay) (Dis.n10 disvy) with h | h
      · exfalso
        have f17193 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f155) (G.c f909) h12467 (G.d f181)
        have f17194 : G.Pos a y b := G.gpn (G.d f109) h12467 hab.t1 h (G.d f181)
        have f17197 : G.Pos a y u := G.gpn f205 h12467 cu.c2 h (G.d f181)
        have f17199 : G.Pos a y v := G.gpn (G.d f20) h12467 cv.c2 h (G.d f181)
        have f17201 : G.Pos a y w := G.gpn lvw.u1 h12467 cw.c2 h (G.d f181)
        have f17207 : G.Pos a y e := G.gpn lve.u1 h12467 ce.d3 h (G.d f181)
        have f17213 : G.Pos a (G.R v) (G.R (G.R y)) := G.gpp (G.c f909) (G.d f1853) h (G.d f12469) f17193
        have f17214 : G.Pos a (G.R y) (G.R v) := G.gpn h (G.d f811) f17213 (G.d ta.t0) (G.d f1853)
        have f17215 : G.Pos (G.R v) (G.R (G.R a)) y := G.gpn (G.d tv.t1) (G.d f909) (G.c h) (G.c f12486) (G.d f17214)
        have f17217 : G.Pos y b (G.R v) := G.gpq tb.t0 (G.d h) tv.t1 (G.c f17194) ta.t0
        have f17268 : G.Pos (G.R (G.R a)) y (G.R a) := G.gpp (G.c f17193) (G.d f93) (G.c f17215) (G.c f155) f909
        have f17269 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f17193) (G.c f182) f17268 (G.d f1077) (G.c f155)
        have f17274 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f17193) (G.d f119) (G.c f17215) (G.d f1073) f909
        have f17276 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f17193) (G.c f233) (G.c f17215) (G.d f1074) f909
        have f17278 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f17193) (G.c f255) (G.c f17215) (G.d f1075) f909
        have f17329 : G.Pos b u y := G.gpq f1147 (G.d f17194) (G.d f17274) (G.c cu.c1) (G.c f1073)
        have f17331 : G.Pos b v y := G.gpq f1148 (G.d f17194) (G.d f17274) (G.c cv.c1) (G.c f1073)
        have f17333 : G.Pos b w y := G.gpq f1149 (G.d f17194) (G.d f17274) (G.c cw.c1) (G.c f1073)
        have f17340 : G.Pos b e y := G.gpq rve.v0 (G.d f17194) (G.c f17217) f56 f109
        have f17393 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f17276) (G.d f17197) f1161 (G.c f1074)
        have f17394 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f17276) (G.d f17197) f1162 (G.c f1074)
        have f17396 : G.Pos u y e := G.gpm (G.d lue.u0) (G.d f17276) (G.d f17197) (G.c f1152) (G.c f1074)
        have f17401 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f17278) (G.d f17199) f1172 (G.c f1075)
        have f17403 : G.Pos v y e := G.gpm (G.d lve.u0) (G.d f17278) (G.d f17199) (G.c f1155) (G.c f1075)
        have f17408 : G.Pos w y e := G.gpm (G.d lwe.u0) (G.d f17269) (G.d f17201) (G.c f1157) (G.c f1077)
        exact G.no7 ma my mb me mw mv mu
          ⟨f17194, f17207, f17201, f17199, f17197, (G.d f56), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f17340), (G.d f17333), (G.d f17331), (G.d f17329), (G.c f17408), (G.c f17403), (G.c f17396), (G.c f17401), (G.c f17394), (G.c f17393), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
      · exact h
    have f12495 : G.Pos (G.R a) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl g12494
    have f12496 : G.Pos (G.R (G.R a)) (G.R (G.R y)) v := G.rotP rfl rfl (G.cube v).symm f12495
    have g12497 : G.Pos a y (G.R w) := by
      rcases G.gp ma (G.memR mw) my (Dis.n01 disaw) (Dis.n00 disay) (Dis.n10 diswy) with h | h
      · exfalso
        have f16612 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f155) (G.c f910) h12467 (G.d f183)
        have f16613 : G.Pos a y b := G.gpn (G.d f83) h12467 hab.t1 h (G.d f183)
        have f16616 : G.Pos a y u := G.gpn f206 h12467 cu.c2 h (G.d f183)
        have f16618 : G.Pos a y v := G.gpn f209 h12467 cv.c2 h (G.d f183)
        have f16620 : G.Pos a y w := G.gpn (G.d f24) h12467 cw.c2 h (G.d f183)
        have f16625 : G.Pos a y e := G.gpn lwe.u1 h12467 ce.d3 h (G.d f183)
        have f16631 : G.Pos a (G.R w) (G.R (G.R y)) := G.gpp (G.c f910) (G.d f1853) h (G.d f12469) f16612
        have f16632 : G.Pos a (G.R y) (G.R w) := G.gpn h (G.d f811) f16631 (G.d ta.t0) (G.d f1853)
        have f16633 : G.Pos (G.R w) (G.R (G.R a)) y := G.gpn (G.d tw.t1) (G.d f910) (G.c h) (G.c f12487) (G.d f16632)
        have f16635 : G.Pos y b (G.R w) := G.gpq tb.t0 (G.d h) tw.t1 (G.c f16613) ta.t0
        have f16690 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f16612) (G.d f135) (G.c f16633) (G.d f1073) f910
        have f16692 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f16612) (G.c f424) (G.c f16633) (G.d f1074) f910
        have f16694 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f16612) (G.c f428) (G.c f16633) (G.d f1075) f910
        have f16696 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f16612) (G.c f429) (G.c f16633) (G.d f1077) f910
        have f16741 : G.Pos b u y := G.gpq f1147 (G.d f16613) (G.d f16690) (G.c cu.c1) (G.c f1073)
        have f16743 : G.Pos b v y := G.gpq f1148 (G.d f16613) (G.d f16690) (G.c cv.c1) (G.c f1073)
        have f16745 : G.Pos b w y := G.gpq f1149 (G.d f16613) (G.d f16690) (G.c cw.c1) (G.c f1073)
        have f16751 : G.Pos b e y := G.gpq rwe.v0 (G.d f16613) (G.c f16635) f56 f83
        have f16798 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f16692) (G.d f16616) f1161 (G.c f1074)
        have f16799 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f16692) (G.d f16616) f1162 (G.c f1074)
        have f16801 : G.Pos u y e := G.gpm (G.d lue.u0) (G.d f16692) (G.d f16616) (G.c f1152) (G.c f1074)
        have f16808 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f16694) (G.d f16618) f1172 (G.c f1075)
        have f16810 : G.Pos v y e := G.gpm (G.d lve.u0) (G.d f16694) (G.d f16618) (G.c f1155) (G.c f1075)
        have f16817 : G.Pos w y e := G.gpm (G.d lwe.u0) (G.d f16696) (G.d f16620) (G.c f1157) (G.c f1077)
        exact G.no7 ma my mb me mw mv mu
          ⟨f16613, f16625, f16620, f16618, f16616, (G.d f56), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f16751), (G.d f16745), (G.d f16743), (G.d f16741), (G.c f16817), (G.c f16810), (G.c f16801), (G.c f16808), (G.c f16799), (G.c f16798), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
      · exact h
    have f12498 : G.Pos (G.R a) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl g12497
    have f12499 : G.Pos (G.R (G.R a)) (G.R (G.R y)) w := G.rotP rfl rfl (G.cube w).symm f12498
    have g12500 : G.Pos b y (G.R u) := by
      rcases G.gp mb (G.memR mu) my (Dis.n01 disbu) (Dis.n00 disby) (Dis.n10 disuy) with h | h
      · exfalso
        have f16169 : G.Pos b a y := G.gpm h (G.c hab.t1) f108 (G.c f12471) (G.d f106)
        have f16173 : G.Pos b u y := G.gpq f120 f16169 h (G.c cu.c1) f108
        have f16175 : G.Pos b v y := G.gpq ruv.v0 f16169 h (G.c cv.c1) f108
        have f16178 : G.Pos b w y := G.gpq ruw.v0 f16169 h (G.c cw.c1) f108
        have f16184 : G.Pos b e y := G.gpq rue.v0 f16169 h f56 f108
        have f16246 : G.Pos a y u := G.gpp (G.c f16169) cu.c2 h12467 cu.c1 hab.t1
        have f16247 : G.Pos a y v := G.gpp (G.c f16169) cv.c2 h12467 cv.c1 hab.t1
        have f16248 : G.Pos a y w := G.gpp (G.c f16169) cw.c2 h12467 cw.c1 hab.t1
        have f16250 : G.Pos a y e := G.gpp (G.c f16169) ce.d3 h12467 (G.d f56) hab.t1
        have f16286 : G.Pos u y v := G.gpq (G.d f16246) ruv.u0 (G.d luv.u0) (G.c f16173) (G.d cu.c1)
        have f16287 : G.Pos u y w := G.gpq (G.d f16246) ruw.u0 (G.d luw.u0) (G.c f16173) (G.d cu.c1)
        have f16289 : G.Pos u y e := G.gpq (G.d f16246) rue.u0 (G.d lue.u0) (G.c f16173) (G.d cu.c1)
        have f16295 : G.Pos v y w := G.gpq (G.d f16247) rvw.u0 (G.d lvw.u0) (G.c f16175) (G.d cv.c1)
        have f16297 : G.Pos v y e := G.gpq (G.d f16247) rve.u0 (G.d lve.u0) (G.c f16175) (G.d cv.c1)
        have f16316 : G.Pos w y e := G.gpq (G.d f16248) rwe.u0 (G.d lwe.u0) (G.c f16178) (G.d cw.c1)
        exact G.no7 ma my mb me mw mv mu
          ⟨(G.c f16169), f16250, f16248, f16247, f16246, (G.d f56), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f16184), (G.d f16178), (G.d f16175), (G.d f16173), (G.c f16316), (G.c f16297), (G.c f16289), (G.c f16295), (G.c f16287), (G.c f16286), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
      · exact h
    have f12501 : G.Pos (G.R b) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl g12500
    have f12505 : G.Pos (G.R u) d y := G.gpq (G.d lud.u1) (G.d g12500) (G.d g12491) (G.c rud.v0) (G.c f108)
    have f12506 : G.Pos (G.R u) e y := G.gpq (G.d lue.u1) (G.d g12500) (G.d g12491) (G.c rue.v0) (G.c f108)
    have f12507 : G.Pos (G.R u) f y := G.gpq (G.d luf.u1) (G.d g12500) (G.d g12491) (G.c ruf.v0) (G.c f108)
    have f12508 : G.Pos (G.R (G.R b)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f12501
    have f12509 : G.Pos (G.R (G.R u)) (G.R u) (G.R y) := G.gpq (G.d f1016) (G.d f12501) (G.d f12492) (G.d f298) (G.d f235)
    have f12518 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1288) (G.d f12508) (G.d f12493) (G.c f1679) (G.d f1283)
    have f12519 : G.Pos u (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1388) (G.d f12508) (G.d f12493) (G.c f1732) (G.d f1283)
    have f12520 : G.Pos u (G.R (G.R f)) (G.R (G.R y)) := G.gpq (G.d f1499) (G.d f12508) (G.d f12493) (G.c f1741) (G.d f1283)
    have g12542 : G.Pos b y (G.R w) := by
      rcases G.gp mb (G.memR mw) my (Dis.n01 disbw) (Dis.n00 disby) (Dis.n10 diswy) with h | h
      · exfalso
        have f15720 : G.Pos b a y := G.gpm h (G.c hab.t1) f83 (G.c f12471) f110
        have f15724 : G.Pos b u y := G.gpq (G.c ruw.u1) f15720 h (G.c cu.c1) f83
        have f15726 : G.Pos b v y := G.gpq (G.c rvw.u1) f15720 h (G.c cv.c1) f83
        have f15728 : G.Pos b w y := G.gpq f96 f15720 h (G.c cw.c1) f83
        have f15732 : G.Pos b e y := G.gpq rwe.v0 f15720 h f56 f83
        have f15793 : G.Pos a y u := G.gpp (G.c f15720) cu.c2 h12467 cu.c1 hab.t1
        have f15794 : G.Pos a y v := G.gpp (G.c f15720) cv.c2 h12467 cv.c1 hab.t1
        have f15795 : G.Pos a y w := G.gpp (G.c f15720) cw.c2 h12467 cw.c1 hab.t1
        have f15797 : G.Pos a y e := G.gpp (G.c f15720) ce.d3 h12467 (G.d f56) hab.t1
        have f15842 : G.Pos u y v := G.gpq (G.d f15793) ruv.u0 (G.d luv.u0) (G.c f15724) (G.d cu.c1)
        have f15843 : G.Pos u y w := G.gpq (G.d f15793) ruw.u0 (G.d luw.u0) (G.c f15724) (G.d cu.c1)
        have f15845 : G.Pos u y e := G.gpq (G.d f15793) rue.u0 (G.d lue.u0) (G.c f15724) (G.d cu.c1)
        have f15855 : G.Pos v y w := G.gpq (G.d f15794) rvw.u0 (G.d lvw.u0) (G.c f15726) (G.d cv.c1)
        have f15857 : G.Pos v y e := G.gpq (G.d f15794) rve.u0 (G.d lve.u0) (G.c f15726) (G.d cv.c1)
        have f15868 : G.Pos w y e := G.gpq (G.d f15795) rwe.u0 (G.d lwe.u0) (G.c f15728) (G.d cw.c1)
        exact G.no7 ma my mb me mw mv mu
          ⟨(G.c f15720), f15797, f15795, f15794, f15793, (G.d f56), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f15732), (G.d f15728), (G.d f15726), (G.d f15724), (G.c f15868), (G.c f15857), (G.c f15845), (G.c f15855), (G.c f15843), (G.c f15842), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
      · exact h
    have f12543 : G.Pos (G.R b) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl g12542
    have f12544 : G.Pos b y d := G.gpp (G.c f12471) rdw.u1 g12542 cd.d1 f110
    have f12550 : G.Pos (G.R (G.R b)) (G.R (G.R y)) w := G.rotP rfl rfl (G.cube w).symm f12543
    have f12558 : G.Pos d e y := G.gpp (G.c rde.u0) (G.c f12482) (G.d lde.v0) (G.d f12544) (G.d cd.d1)
    have f12559 : G.Pos d f y := G.gpp (G.c rdf.u0) (G.c f12482) (G.d ldf.v0) (G.d f12544) (G.d cd.d1)
    have f12560 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c g12470) f1772 f12550 f1046 (G.d f934)
    have f12570 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpp (G.c f1818) (G.c f12475) f1781 (G.d f12560) (G.d f1046)
    have f12571 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp (G.c f1832) (G.c f12475) f1782 (G.d f12560) (G.d f1046)
    have g12572 : G.Pos b y e := by
      rcases G.gp mb me my (Dis.n00 disbe) (Dis.n00 disby) (Dis.n00 disey) with h | h
      · exfalso
        have f15256 : G.Pos b a y := G.gpm h (G.c hab.t1) f56 (G.c f12471) ce.d1
        have f15260 : G.Pos b u y := G.gpq (G.c rue.u0) f15256 h (G.c cu.c1) f56
        have f15262 : G.Pos b v y := G.gpq (G.c rve.u0) f15256 h (G.c cv.c1) f56
        have f15264 : G.Pos b w y := G.gpq (G.c rwe.u0) f15256 h (G.c cw.c1) f56
        have f15274 : G.Pos e a y := G.gpn (G.c f12483) (G.c f56) (G.c h) (G.c ce.d3) (G.d ce.d1)
        have f15278 : G.Pos e u y := G.gpp (G.c lue.u0) (G.c h) (G.d rue.u0) f15274 (G.c f56)
        have f15280 : G.Pos e v y := G.gpp (G.c lve.u0) (G.c h) (G.d rve.u0) f15274 (G.c f56)
        have f15282 : G.Pos e w y := G.gpp (G.c lwe.u0) (G.c h) (G.d rwe.u0) f15274 (G.c f56)
        have f15327 : G.Pos a y u := G.gpp (G.c f15256) cu.c2 h12467 cu.c1 hab.t1
        have f15328 : G.Pos a y v := G.gpp (G.c f15256) cv.c2 h12467 cv.c1 hab.t1
        have f15329 : G.Pos a y w := G.gpp (G.c f15256) cw.c2 h12467 cw.c1 hab.t1
        have f15363 : G.Pos u y v := G.gpq (G.d f15327) ruv.u0 (G.d luv.u0) (G.c f15260) (G.d cu.c1)
        have f15364 : G.Pos u y w := G.gpq (G.d f15327) ruw.u0 (G.d luw.u0) (G.c f15260) (G.d cu.c1)
        have f15390 : G.Pos v y w := G.gpq (G.d f15328) rvw.u0 (G.d lvw.u0) (G.c f15262) (G.d cv.c1)
        exact G.no7 ma my mb me mw mv mu
          ⟨(G.c f15256), (G.c f15274), f15329, f15328, f15327, (G.d f56), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d h), (G.d f15264), (G.d f15262), (G.d f15260), (G.d f15282), (G.d f15280), (G.d f15278), (G.c f15390), (G.c f15364), (G.c f15363), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
      · exact h
    have f12573 : G.Pos (G.R b) (G.R y) (G.R e) := G.rotP rfl rfl rfl g12572
    have f12574 : G.Pos e f y := G.gpp (G.c ref.u0) (G.c f12483) (G.d lef.v0) (G.d g12572) (G.d ce.d1)
    have f12575 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.rotP rfl rfl rfl f12573
    have f12577 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp (G.c f1840) (G.c f12476) f1831 (G.d f12575) (G.d f1350)
    have g12578 : G.Pos b y f := by
      rcases G.gp mb mf my (Dis.n00 disbf) (Dis.n00 disby) (Dis.n00 disfy) with h | h
      · exfalso
        have f14792 : G.Pos b a y := G.gpm h (G.c hab.t1) f57 (G.c f12471) cf.d1
        have f14796 : G.Pos b u y := G.gpq (G.c ruf.u0) f14792 h (G.c cu.c1) f57
        have f14798 : G.Pos b v y := G.gpq (G.c rvf.u0) f14792 h (G.c cv.c1) f57
        have f14800 : G.Pos b w y := G.gpq (G.c rwf.u0) f14792 h (G.c cw.c1) f57
        have f14809 : G.Pos f a y := G.gpn (G.c f12484) (G.c f57) (G.c h) (G.c cf.d3) (G.d cf.d1)
        have f14813 : G.Pos f u y := G.gpp (G.c luf.u0) (G.c h) (G.d ruf.u0) f14809 (G.c f57)
        have f14815 : G.Pos f v y := G.gpp (G.c lvf.u0) (G.c h) (G.d rvf.u0) f14809 (G.c f57)
        have f14817 : G.Pos f w y := G.gpp (G.c lwf.u0) (G.c h) (G.d rwf.u0) f14809 (G.c f57)
        have f14861 : G.Pos a y u := G.gpp (G.c f14792) cu.c2 h12467 cu.c1 hab.t1
        have f14862 : G.Pos a y v := G.gpp (G.c f14792) cv.c2 h12467 cv.c1 hab.t1
        have f14863 : G.Pos a y w := G.gpp (G.c f14792) cw.c2 h12467 cw.c1 hab.t1
        have f14896 : G.Pos u y v := G.gpq (G.d f14861) ruv.u0 (G.d luv.u0) (G.c f14796) (G.d cu.c1)
        have f14897 : G.Pos u y w := G.gpq (G.d f14861) ruw.u0 (G.d luw.u0) (G.c f14796) (G.d cu.c1)
        have f14926 : G.Pos v y w := G.gpq (G.d f14862) rvw.u0 (G.d lvw.u0) (G.c f14798) (G.d cv.c1)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.c f14792), (G.c f14809), f14863, f14862, f14861, (G.d f57), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d h), (G.d f14800), (G.d f14798), (G.d f14796), (G.d f14817), (G.d f14815), (G.d f14813), (G.c f14926), (G.c f14897), (G.c f14896), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f12579 : G.Pos (G.R b) (G.R y) (G.R f) := G.rotP rfl rfl rfl g12578
    have f12580 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.rotP rfl rfl rfl f12579
    have g12581 : G.Pos b f (G.R (G.R y)) := by
      rcases G.gp mb mf (G.memR (G.memR my)) (Dis.n00 disbf) (Dis.n02 disby) (Dis.n02 disfy) with h | h
      · exact h
      · exfalso
        have f14330 : G.Pos (G.R b) y (G.R f) := G.rotP rfl (G.cube y).symm rfl h
        have f14331 : G.Pos b (G.R (G.R y)) (G.R a) := G.gpp (G.d f1856) cf.d1 h (G.c f12471) g12578
        have f14344 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl f14330
        have f14358 : G.Pos (G.R a) a (G.R (G.R y)) := G.gpp (G.d hab.t1) (G.d f1854) (G.d h12467) (G.d f14331) f12471
        have f14428 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpp (G.d f813) f1449 f14344 (G.c g12470) f12580
        have f14432 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f813) f1832 f14344 f12560 f12580
        have f14433 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f813) f1840 f14344 f12575 f12580
        have f14435 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpq (G.d f14344) (G.c f12477) (G.d f1449) (G.d f831) (G.d f12580)
        have f14439 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpq (G.d f14344) (G.c f12571) (G.d f1832) (G.d f831) (G.d f12580)
        have f14440 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpq (G.d f14344) (G.c f12577) (G.d f1840) (G.d f831) (G.d f12580)
        have f14522 : G.Pos a (G.R a) (G.R y) := G.gpm (G.d ta.t0) (G.c f14358) h12467 (G.d f811) (G.d f1853)
        have f14636 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq f1255 (G.d f14428) f14522 (G.c f1046) f1072
        have f14638 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq f1461 (G.d f14428) f14522 (G.c f1350) f1072
        have f14711 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1818) (G.c f14636) f1781 (G.d f14432) (G.d f1046)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my) (G.memR (G.memR my))
          ⟨(G.d f1781), (G.d f1782), (G.c f1046), f14636, f12475, (G.d f1831), (G.c f1350), f14638, f12476, (G.c f1449), (G.d f14435), f12477, (G.d f14428), g12470, (G.d f811), (G.c f1830), (G.c f1818), f14711, f12570, (G.c f1832), (G.d f14439), f12571, (G.d f14432), (G.d f12560), (G.d f825), (G.c f1840), (G.d f14440), f12577, (G.d f14433), (G.d f12575), (G.d f828), (G.d f14344), (G.d f12580), (G.d f831), (G.d f813)⟩
    have f12582 : G.Pos (G.R b) (G.R f) y := G.rotP rfl rfl (G.cube y).symm g12581
    have f12583 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R y) := G.rotP rfl rfl rfl f12582
    have g12584 : G.Pos b y (G.R f) := by
      rcases G.gp mb (G.memR mf) my (Dis.n01 disbf) (Dis.n00 disby) (Dis.n10 disfy) with h | h
      · exfalso
        have f13899 : G.Pos (G.R b) (G.R (G.R f)) (G.R y) := G.rotP rfl rfl rfl h
        have f13900 : G.Pos b a y := G.gpm h (G.c hab.t1) f86 (G.c f12471) f115
        have f13928 : G.Pos (G.R (G.R b)) f (G.R (G.R y)) := G.rotP rfl (G.cube f).symm rfl f13899
        have f13957 : G.Pos a y u := G.gpp (G.c f13900) cu.c2 h12467 cu.c1 hab.t1
        have f13962 : G.Pos a y f := G.gpp (G.c f13900) cf.d3 h12467 (G.d f57) hab.t1
        have f14131 : G.Pos f (G.R (G.R y)) a := G.gpp (G.c f13928) (G.c f57) (G.c g12581) (G.c f937) (G.c f957)
        have f14259 : G.Pos a u (G.R (G.R y)) := G.gpm (G.d f14131) f13957 luf.u0 (G.d f1853) f13962
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨f1303, f1441, f1462, f930, f14259, (G.d f1781), (G.d f1782), (G.c f1046), f12475, (G.d f1831), (G.c f1350), f12476, (G.c f1449), f12477, g12470, (G.c f1697), (G.c f1700), (G.c f1679), f12518, (G.c f1737), (G.c f1732), f12519, (G.c f1741), f12520, (G.d f12508), (G.c f1830), (G.c f1818), f12570, (G.c f1832), f12571, (G.d f12560), (G.c f1840), f12577, (G.d f12575), (G.d f12580)⟩
      · exact h
    have f12585 : G.Pos (G.R b) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl g12584
    have f12586 : G.Pos b y (G.R b) := G.gpp (G.c f12471) (G.d f889) g12584 hab.t2 f115
    have f12596 : G.Pos (G.R (G.R b)) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm f12585
    have f12597 : G.Pos (G.R b) (G.R y) (G.R (G.R b)) := G.gpp (G.c f12478) (G.c f1742) f12585 f79 f730
    have f12607 : G.Pos b (G.R b) (G.R (G.R y)) := G.gpm g12581 f12586 cf.d2 (G.d f1856) g12578
    have f12616 : G.Pos (G.R (G.R b)) (G.R (G.R y)) b := G.gpp (G.c g12470) (G.d f957) f12596 f918 (G.d f937)
    have f12627 : G.Pos (G.R (G.R b)) b (G.R y) := G.gpq f1450 (G.d f12597) f12583 (G.c f837) (G.d f1742)
    have f12634 : G.Pos b (G.R (G.R a)) (G.R (G.R y)) := G.gpq (G.d f81) (G.d f12616) f12607 (G.d f1131) (G.d f837)
    have g12644 : G.Pos u (G.R u) (G.R y) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exact h
      · exfalso
        have f13516 : G.Pos (G.R u) (G.R a) (G.R y) := G.gpm (G.d h) (G.c f90) (G.c f186) (G.c f12485) (G.c f917)
        have f13517 : G.Pos (G.R u) b (G.R y) := G.gpq (G.c f120) f13516 (G.d h) (G.c f106) (G.c f186)
        have f13523 : G.Pos (G.R u) d (G.R y) := G.gpq (G.d qud.t1) f13516 (G.d h) (G.d lud.v1) (G.c f186)
        have f13525 : G.Pos (G.R u) e (G.R y) := G.gpq (G.d que.t1) f13516 (G.d h) (G.d lue.v1) (G.c f186)
        have f13527 : G.Pos (G.R u) f (G.R y) := G.gpq (G.d quf.t1) f13516 (G.d h) (G.d luf.v1) (G.c f186)
        have f13621 : G.Pos b (G.R y) (G.R (G.R a)) := G.gpp (G.c f13517) (G.d f1131) (G.c f12627) f118 f939
        have f13622 : G.Pos b (G.R y) d := G.gpp (G.c f13517) f117 f13621 rud.v0 f118
        have f13624 : G.Pos b (G.R y) e := G.gpp (G.c f13517) f136 f13621 rue.v0 f118
        have f13626 : G.Pos b (G.R y) f := G.gpp (G.c f13517) f137 f13621 ruf.v0 f118
        have f13631 : G.Pos (G.R y) (G.R (G.R a)) d := G.gpp (G.d f12485) (G.c f13622) (G.c f13621) (G.d f13523) (G.d f13517)
        have f13632 : G.Pos (G.R y) (G.R (G.R a)) e := G.gpp (G.d f12485) (G.c f13624) (G.c f13621) (G.d f13525) (G.d f13517)
        have f13671 : G.Pos d e (G.R y) := G.gpn (G.d f13631) (G.d bude.v0) (G.c f13523) f127 f124
        have f13672 : G.Pos d f (G.R y) := G.gpn (G.d f13631) (G.d budf.v0) (G.c f13523) f128 f124
        have f13673 : G.Pos e f (G.R y) := G.gpn (G.d f13632) (G.d buef.v0) (G.c f13525) f166 f163
        exact G.no7 mb my (G.memR my) (G.memR mu) md me mf
          ⟨(G.d tb.t0), g12500, f12544, g12572, g12578, (G.c f13517), f13622, f13624, f13626, rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, tu.t1, td.t0, te.t0, tf.t0, (G.d f12505), (G.d f12506), (G.d f12507), (G.d f12558), (G.d f12559), (G.d f12574), (G.d f13523), (G.d f13525), (G.d f13527), (G.d f13671), (G.d f13672), (G.d f13673), (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
    have f12645 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl g12644
    have f12652 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R y)) := G.gpq (G.c f12485) f12645 (G.d f815) (G.d f963) (G.c f12509)
    have g12674 : G.Pos u (G.R u) (G.R (G.R y)) := by
      rcases G.gp mu (G.memR mu) (G.memR (G.memR my)) (rne01 nu) (Dis.n02 disuy) (Dis.n12 disuy) with h | h
      · exact h
      · exfalso
        have f13242 : G.Pos u a (G.R (G.R y)) := G.gpm (G.d f12493) (G.c f204) (G.c f1074) h f917
        have f13244 : G.Pos u (G.R (G.R y)) b := G.gpn (G.d f1147) h (G.d f120) (G.d f12493) f917
        have f13245 : G.Pos u (G.R (G.R y)) v := G.gpn f1161 h quv.t1 (G.d f12493) f917
        have f13246 : G.Pos u (G.R (G.R y)) w := G.gpn f1162 h quw.t1 (G.d f12493) f917
        have f13249 : G.Pos u (G.R (G.R y)) f := G.gpn (G.c f1153) h quf.t1 (G.d f12493) f917
        have f13276 : G.Pos a (G.R (G.R y)) b := G.gpn f1073 (G.c f13242) cu.c1 (G.d f12469) f1074
        have f13277 : G.Pos a (G.R (G.R y)) v := G.gpn f1075 (G.c f13242) luv.u0 (G.d f12469) f1074
        have f13278 : G.Pos a (G.R (G.R y)) w := G.gpn f1077 (G.c f13242) luw.u0 (G.d f12469) f1074
        have f13281 : G.Pos a (G.R (G.R y)) f := G.gpn f1081 (G.c f13242) luf.u0 (G.d f12469) f1074
        have f13289 : G.Pos b v (G.R (G.R y)) := G.gpq f1148 (G.d f13244) f12634 (G.c ruv.u0) f1147
        have f13290 : G.Pos b w (G.R (G.R y)) := G.gpq f1149 (G.d f13244) f12634 (G.c ruw.u0) f1147
        have f13305 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d buvw.u0) (G.d f12496) (G.d f13245) f1172 (G.c f1161)
        have f13308 : G.Pos v (G.R (G.R y)) f := G.gpm (G.d buvf.u0) (G.d f12496) (G.d f13245) (G.c f1156) (G.c f1161)
        have f13311 : G.Pos w (G.R (G.R y)) f := G.gpm (G.d buwf.u0) (G.d f12499) (G.d f13246) (G.c f1158) (G.c f1162)
        exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
          ⟨f13276, f13281, f13278, f13277, (G.c f13242), (G.d f57), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g12581), (G.d f13290), (G.d f13289), (G.c f13244), (G.c f13311), (G.c f13308), (G.c f13249), (G.c f13305), (G.c f13246), (G.c f13245), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f12683 : G.Pos (G.R u) (G.R (G.R y)) (G.R a) := G.gpq f12652 (G.c f186) (G.c f90) (G.c g12674) (G.c f917)
    have f12684 : G.Pos (G.R u) (G.R (G.R y)) b := G.gpp (G.c g12674) (G.c f106) f12683 (G.c f120) (G.c f186)
    have f12762 : G.Pos b e (G.R (G.R y)) := G.gpq rue.v0 f12634 (G.d f12684) f136 f118
    have g12887 : G.Pos u (G.R (G.R y)) v := by
      rcases G.gp mu mv (G.memR (G.memR my)) (Dis.n00 disuv) (Dis.n02 disuy) (Dis.n02 disvy) with h | h
      · exfalso
        have f13177 : G.Pos u (G.R (G.R y)) a := G.gpm (G.c f1074) h (G.d f12493) (G.d luv.u0) f1161
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨f1303, f1441, f1462, f930, (G.d f13177), (G.d f1781), (G.d f1782), (G.c f1046), f12475, (G.d f1831), (G.c f1350), f12476, (G.c f1449), f12477, g12470, (G.c f1697), (G.c f1700), (G.c f1679), f12518, (G.c f1737), (G.c f1732), f12519, (G.c f1741), f12520, (G.d f12508), (G.c f1830), (G.c f1818), f12570, (G.c f1832), f12571, (G.d f12560), (G.c f1840), f12577, (G.d f12575), (G.d f12580)⟩
      · exact h
    have f12889 : G.Pos u (G.R (G.R y)) b := G.gpn (G.d f1147) g12887 ruv.u0 (G.d f12493) f1161
    have f12890 : G.Pos u (G.R (G.R y)) w := G.gpn f1162 g12887 buvw.u0 (G.d f12493) f1161
    have f12892 : G.Pos u (G.R (G.R y)) e := G.gpn (G.c f1152) g12887 buve.u0 (G.d f12493) f1161
    have f12894 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d ruv.u0) (G.d f12496) (G.d g12887) (G.d f1148) (G.c f1161)
    have f12895 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d buvw.u0) (G.d f12496) (G.d g12887) f1172 (G.c f1161)
    have f12897 : G.Pos v (G.R (G.R y)) e := G.gpm (G.d buve.u0) (G.d f12496) (G.d g12887) (G.c f1155) (G.c f1161)
    have f12910 : G.Pos b w (G.R (G.R y)) := G.gpq f1149 (G.d f12889) f12634 (G.c ruw.u0) f1147
    have f12932 : G.Pos w (G.R (G.R y)) e := G.gpm (G.d buwe.u0) (G.d f12499) (G.d f12890) (G.c f1157) (G.c f1162)
    have g13019 : G.Pos a (G.R a) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR ma) (G.memR (G.memR my)) (rne01 na) (Dis.n02 disay) (Dis.n12 disay) with h | h
      · exact h
      · exfalso
        have f13136 : G.Pos a (G.R (G.R y)) b := G.gpn f1073 h hab.t1 (G.d f12469) (G.d f155)
        have f13137 : G.Pos a (G.R (G.R y)) u := G.gpn f1074 h cu.c2 (G.d f12469) (G.d f155)
        have f13138 : G.Pos a (G.R (G.R y)) v := G.gpn f1075 h cv.c2 (G.d f12469) (G.d f155)
        have f13139 : G.Pos a (G.R (G.R y)) w := G.gpn f1077 h cw.c2 (G.d f12469) (G.d f155)
        have f13141 : G.Pos a (G.R (G.R y)) e := G.gpn f1080 h ce.d3 (G.d f12469) (G.d f155)
        exact G.no7 ma (G.memR (G.memR my)) mb me mw mv mu
          ⟨f13136, f13141, f13139, f13138, f13137, (G.d f56), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f12762), (G.d f12910), (G.c f12894), (G.c f12889), (G.c f12932), (G.c f12897), (G.c f12892), (G.c f12895), (G.c f12890), (G.c g12887), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
    have g13067 : G.Pos a (G.R (G.R y)) b := by
      rcases G.gp ma mb (G.memR (G.memR my)) (Dis.n00 disab) (Dis.n02 disay) (Dis.n02 disby) with h | h
      · exfalso
        have f13095 : G.Pos a u (G.R (G.R y)) := G.gpq cu.c1 g13019 h cu.c2 hab.t1
        have f13096 : G.Pos a v (G.R (G.R y)) := G.gpq cv.c1 g13019 h cv.c2 hab.t1
        have f13097 : G.Pos a w (G.R (G.R y)) := G.gpq cw.c1 g13019 h cw.c2 hab.t1
        have f13099 : G.Pos a e (G.R (G.R y)) := G.gpq (G.d f56) g13019 h ce.d3 hab.t1
        exact G.no7 ma mb me mw mv mu (G.memR (G.memR my))
          ⟨(G.d f56), cw.c1, cv.c1, cu.c1, h, lwe.u0, lve.u0, lue.u0, f13099, lvw.u0, luw.u0, f13097, luv.u0, f13096, f13095, (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), f12762, (G.c rvw.u0), (G.c ruw.u0), f12910, (G.c ruv.u0), (G.d f12894), (G.d f12889), (G.c bvwe.u0), (G.c buwe.u0), (G.d f12932), (G.c buve.u0), (G.d f12897), (G.d f12892), (G.c buvw.u0), (G.d f12895), (G.d f12890), (G.d g12887)⟩
      · exact h
    rcases G.gp ma mu (G.memR (G.memR my)) (Dis.n00 disau) (Dis.n02 disay) (Dis.n02 disuy) with h | h
    · exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
        ⟨f1303, f1441, f1462, f930, h, (G.d f1781), (G.d f1782), (G.c f1046), f12475, (G.d f1831), (G.c f1350), f12476, (G.c f1449), f12477, g12470, (G.c f1697), (G.c f1700), (G.c f1679), f12518, (G.c f1737), (G.c f1732), f12519, (G.c f1741), f12520, (G.d f12508), (G.c f1830), (G.c f1818), f12570, (G.c f1832), f12571, (G.d f12560), (G.c f1840), f12577, (G.d f12575), (G.d f12580)⟩
    · have f13078 : G.Pos a (G.R (G.R y)) v := G.gpn cv.c2 h luv.u0 g13019 cu.c2
      have f13079 : G.Pos a (G.R (G.R y)) w := G.gpn cw.c2 h luw.u0 g13019 cu.c2
      have f13081 : G.Pos a (G.R (G.R y)) e := G.gpn ce.d3 h lue.u0 g13019 cu.c2
      exact G.no7 ma (G.memR (G.memR my)) mb me mw mv mu
        ⟨g13067, f13081, f13079, f13078, h, (G.d f56), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d f12762), (G.d f12910), (G.c f12894), (G.c f12889), (G.c f12932), (G.c f12897), (G.c f12892), (G.c f12895), (G.c f12890), (G.c g12887), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩

end ErdosSzekeres.CapOrbit
