import CapTreeBase

/-!
# Case trees (generated)

The tree was found by a search program; every step below is an explicit term checked by the kernel.
-/

set_option maxRecDepth 4000

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Two hull orbits, three orbits in each cap in hull order CCCDDD, and an orbit containing all eight force a convex heptagon. Case tree with 44 leaves. -/
theorem par33_CCCDDD (G : HullGeo Pt) {a b u v w d e f y : Pt}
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
    (buvw : Sup G.toGeo u w v)
    (buvd : Sup G.toGeo u d v)
    (buve : Sup G.toGeo u e v)
    (buvf : Sup G.toGeo u f v)
    (luw : Sup G.toGeo a w u)
    (ruw : Sup G.toGeo u b w)
    (quw : Hx G.toGeo u w)
    (buwd : Sup G.toGeo u d w)
    (buwe : Sup G.toGeo u e w)
    (buwf : Sup G.toGeo u f w)
    (lud : Sup G.toGeo a d u)
    (rud : Sup G.toGeo u b d)
    (qud : Hx G.toGeo u d)
    (bude : Sup G.toGeo u e d)
    (budf : Sup G.toGeo u f d)
    (lue : Sup G.toGeo a e u)
    (rue : Sup G.toGeo u b e)
    (que : Hx G.toGeo u e)
    (buef : Sup G.toGeo u f e)
    (luf : Sup G.toGeo a f u)
    (ruf : Sup G.toGeo u b f)
    (quf : Hx G.toGeo u f)
    (lvw : Sup G.toGeo a w v)
    (rvw : Sup G.toGeo v b w)
    (qvw : Hx G.toGeo v w)
    (bvwd : Sup G.toGeo v d w)
    (bvwe : Sup G.toGeo v e w)
    (bvwf : Sup G.toGeo v f w)
    (lvd : Sup G.toGeo a d v)
    (rvd : Sup G.toGeo v b d)
    (qvd : Hx G.toGeo v d)
    (lve : Sup G.toGeo a e v)
    (rve : Sup G.toGeo v b e)
    (qve : Hx G.toGeo v e)
    (bvef : Sup G.toGeo v f e)
    (lvf : Sup G.toGeo a f v)
    (rvf : Sup G.toGeo v b f)
    (qvf : Hx G.toGeo v f)
    (lwd : Sup G.toGeo a d w)
    (rwd : Sup G.toGeo w b d)
    (bwdf : Sup G.toGeo w f d)
    (lwe : Sup G.toGeo a e w)
    (rwe : Sup G.toGeo w b e)
    (qwe : Hx G.toGeo w e)
    (bwef : Sup G.toGeo w f e)
    (lwf : Sup G.toGeo a f w)
    (rwf : Sup G.toGeo w b f)
    (qwf : Hx G.toGeo w f)
    (lde : Sup G.toGeo a e d)
    (rde : Sup G.toGeo b d e)
    (qde : Hx G.toGeo e d)
    (bdef : Sup G.toGeo f d e)
    (ldf : Sup G.toGeo a f d)
    (rdf : Sup G.toGeo b d f)
    (qdf : Hx G.toGeo f d)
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
  have f4 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f5 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f6 : G.Pos (G.R a) G.O f := G.gpp (G.d na) (G.c cf.d1) (G.d hab.o2) (G.d cf.d3) (G.d hab.t1)
  have f7 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c lud.v0) f4 (G.d cu.c2) (G.d cd.d3)
  have f8 : G.Pos (G.R a) G.O v := G.gpp (G.d na) (G.c lvd.v0) f4 (G.d cv.c2) (G.d cd.d3)
  have f9 : G.Pos (G.R a) G.O w := G.gpp (G.d na) (G.c lwd.v0) f4 (G.d cw.c2) (G.d cd.d3)
  have f10 : G.Pos G.O a d := G.gpp (G.d f1) (G.c f4) na qud.o1 (G.c f7)
  have f11 : G.Pos G.O a e := G.gpp (G.d f1) (G.c f5) na que.o1 (G.c f7)
  have f13 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f14 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f15 : G.Pos b d G.O := G.gpq cd.d1 (G.c nb) (G.c hab.o2) cd.d2 hab.t2
  have f16 : G.Pos b e G.O := G.gpq ce.d1 (G.c nb) (G.c hab.o2) ce.d2 hab.t2
  have f17 : G.Pos b f G.O := G.gpq cf.d1 (G.c nb) (G.c hab.o2) cf.d2 hab.t2
  have f18 : G.Pos G.O (G.R u) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl nu
  have f19 : G.Pos G.O (G.R v) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl nv
  have f20 : G.Pos v (G.R v) a := G.gpq quv.t2 (G.c f2) (G.c luv.u1) (G.c nv) (G.c quv.o2)
  have f21 : G.Pos v (G.R a) (G.R v) := G.gpp luv.v1 (G.c nv) (G.d f8) quv.t2 (G.c quv.o2)
  have f22 : G.Pos v (G.R v) u := G.gpq quv.t2 (G.d quv.o1) (G.c quv.t1) (G.c nv) (G.c quv.o2)
  have f24 : G.Pos w (G.R w) a := G.gpq quw.t2 (G.c f3) (G.c luw.u1) (G.c nw) (G.c quw.o2)
  have f26 : G.Pos w (G.R a) (G.R w) := G.gpp luw.v1 (G.c nw) (G.d f9) quw.t2 (G.c quw.o2)
  have f27 : G.Pos w (G.R w) u := G.gpq quw.t2 (G.d quw.o1) (G.c quw.t1) (G.c nw) (G.c quw.o2)
  have f28 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f29 : G.Pos d (G.R d) a := G.gpq qud.t2 (G.d f10) (G.c lud.u1) (G.c nd) (G.c qud.o2)
  have f32 : G.Pos d (G.R a) (G.R d) := G.gpp lud.v1 (G.c nd) (G.d f4) qud.t2 (G.c qud.o2)
  have f33 : G.Pos d (G.R d) b := G.gpq qde.t2 (G.c f15) (G.c rde.u1) (G.c nd) (G.c qde.o2)
  have f36 : G.Pos d (G.R d) e := G.gpq qde.t2 (G.d qde.o1) (G.c qde.t1) (G.c nd) (G.c qde.o2)
  have f37 : G.Pos G.O (G.R e) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl ne
  have f38 : G.Pos e (G.R e) a := G.gpq que.t2 (G.d f11) (G.c lue.u1) (G.c ne) (G.c que.o2)
  have f41 : G.Pos e (G.R a) (G.R e) := G.gpp lue.v1 (G.c ne) (G.d f5) que.t2 (G.c que.o2)
  have f42 : G.Pos e (G.R e) b := G.gpq qef.t2 (G.c f16) (G.c ref.u1) (G.c ne) (G.c qef.o2)
  have f44 : G.Pos e (G.R e) f := G.gpq qef.t2 (G.d qef.o1) (G.c qef.t1) (G.c ne) (G.c qef.o2)
  have f45 : G.Pos G.O (G.R f) (G.R (G.R f)) := G.rotP G.RO.symm rfl rfl nf
  have f49 : G.Pos f (G.R a) (G.R f) := G.gpp luf.v1 (G.c nf) (G.d f6) quf.t2 (G.c quf.o2)
  have f50 : G.Pos f (G.R f) u := G.gpq quf.t2 (G.d quf.o1) (G.c quf.t1) (G.c nf) (G.c quf.o2)
  have f52 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f53 : G.Pos b d a := G.gpq cd.d1 (G.d hab.o1) (G.c hab.t1) f15 (G.c hab.o2)
  have f54 : G.Pos b e a := G.gpq ce.d1 (G.d hab.o1) (G.c hab.t1) f16 (G.c hab.o2)
  have f55 : G.Pos b f a := G.gpq cf.d1 (G.d hab.o1) (G.c hab.t1) f17 (G.c hab.o2)
  have f56 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f57 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f52) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f58 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f52) (G.c cd.d1) (G.c hab.t2) f4 (G.d hab.o2)
  have f60 : G.Pos (G.R a) (G.R b) f := G.gpp (G.c f52) (G.c cf.d1) (G.c hab.t2) f6 (G.d hab.o2)
  have f61 : G.Pos (G.R a) u b := G.gpq f7 (G.c cd.d1) (G.d hab.o2) (G.c lud.v0) f4
  have f62 : G.Pos (G.R a) v b := G.gpq f8 (G.c cd.d1) (G.d hab.o2) (G.c lvd.v0) f4
  have f63 : G.Pos (G.R a) w b := G.gpq f9 (G.c cd.d1) (G.d hab.o2) (G.c lwd.v0) f4
  have f64 : G.Pos G.O d (G.R b) := G.gpq (G.d f15) f52 nb (G.c f4) hab.o2
  have f65 : G.Pos G.O e (G.R b) := G.gpq (G.d f16) f52 nb (G.c f5) hab.o2
  have f66 : G.Pos G.O f (G.R b) := G.gpq (G.d f17) f52 nb (G.c f6) hab.o2
  have f67 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f68 : G.Pos a u (G.R b) := G.gpq cu.c1 (G.d f57) (G.d f14) cu.c2 hab.t1
  have f69 : G.Pos a v (G.R b) := G.gpq cv.c1 (G.d f57) (G.d f14) cv.c2 hab.t1
  have f70 : G.Pos a w (G.R b) := G.gpq cw.c1 (G.d f57) (G.d f14) cw.c2 hab.t1
  have f72 : G.Pos a e (G.R b) := G.gpq (G.d f54) (G.d f57) (G.d f14) ce.d3 hab.t1
  have f73 : G.Pos a f (G.R b) := G.gpq (G.d f55) (G.d f57) (G.d f14) cf.d3 hab.t1
  have f74 : G.Pos (G.R a) (G.R b) u := G.gpp f57 f61 (G.c hab.t2) (G.d cu.c2) (G.d hab.t1)
  have f75 : G.Pos (G.R a) (G.R b) v := G.gpp f57 f62 (G.c hab.t2) (G.d cv.c2) (G.d hab.t1)
  have f76 : G.Pos (G.R a) (G.R b) w := G.gpp f57 f63 (G.c hab.t2) (G.d cw.c2) (G.d hab.t1)
  have f77 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f78 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f67 (G.d hab.o2) (G.c hab.t2) (G.c f0) (G.c f52)
  have f79 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f56) (G.d hab.t2) (G.c f67) (G.d nb) (G.d f52)
  have f80 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f81 : G.Pos b (G.R d) a := G.gpq (G.d f33) (G.c cu.c1) f53 (G.c rud.u1) (G.c rud.u0)
  have f82 : G.Pos b (G.R e) a := G.gpq rde.u1 (G.c cu.c1) f53 (G.c rue.u1) (G.c rud.u0)
  have f83 : G.Pos b (G.R (G.R e)) a := G.gpq rde.u2 (G.c cu.c1) f53 (G.c rue.u2) (G.c rud.u0)
  have f84 : G.Pos b (G.R f) a := G.gpq rdf.u1 (G.c cu.c1) f53 (G.c ruf.u1) (G.c rud.u0)
  have f85 : G.Pos b (G.R (G.R f)) a := G.gpq rdf.u2 (G.c cu.c1) f53 (G.c ruf.u2) (G.c rud.u0)
  have f86 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f87 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f88 : G.Pos (G.R a) (G.R b) (G.R v) := G.rotP rfl rfl rfl cv.c1
  have f89 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f90 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f91 : G.Pos (G.R a) (G.R b) (G.R w) := G.rotP rfl rfl rfl cw.c1
  have f92 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f93 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f94 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f95 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f0) (G.c cd.d1) f78 f4 (G.d hab.o2)
  have f96 : G.Pos (G.R a) (G.R u) b := G.gpq f80 (G.c cd.d1) (G.c hab.t2) (G.c lud.v1) f58
  have f97 : G.Pos (G.R a) (G.R v) b := G.gpq f88 (G.c cd.d1) (G.c hab.t2) (G.c lvd.v1) f58
  have f98 : G.Pos (G.R a) (G.R w) b := G.gpq f91 (G.c cd.d1) (G.c hab.t2) (G.c lwd.v1) f58
  have f99 : G.Pos b (G.R u) a := G.gpq (G.d f96) f53 (G.c hab.t1) rud.v0 cd.d1
  have f100 : G.Pos b (G.R v) a := G.gpq (G.d f97) f53 (G.c hab.t1) rvd.v0 cd.d1
  have f101 : G.Pos b (G.R w) a := G.gpq (G.d f98) f53 (G.c hab.t1) rwd.v0 cd.d1
  have f102 : G.Pos b (G.R a) (G.R d) := G.gpp cd.d1 f81 (G.c hab.t1) (G.d f33) f53
  have f103 : G.Pos b (G.R a) (G.R e) := G.gpp cd.d1 f82 (G.c hab.t1) rde.u1 f53
  have f104 : G.Pos b (G.R a) (G.R (G.R e)) := G.gpp cd.d1 f83 (G.c hab.t1) rde.u2 f53
  have f105 : G.Pos b (G.R a) (G.R f) := G.gpp cd.d1 f84 (G.c hab.t1) rdf.u1 f53
  have f107 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f79) (G.d f78) cd.d2 hab.t2
  have f108 : G.Pos b (G.R u) (G.R (G.R a)) := G.gpq (G.d f96) f107 (G.d f78) rud.v0 cd.d1
  have f109 : G.Pos b (G.R v) (G.R (G.R a)) := G.gpq (G.d f97) f107 (G.d f78) rvd.v0 cd.d1
  have f110 : G.Pos b (G.R w) (G.R (G.R a)) := G.gpq (G.d f98) f107 (G.d f78) rwd.v0 cd.d1
  have f111 : G.Pos b (G.R u) u := G.gpq (G.d f96) (G.c rud.u0) (G.d f61) rud.v0 cd.d1
  have f113 : G.Pos b (G.R v) v := G.gpq (G.d f97) (G.c rvd.u0) (G.d f62) rvd.v0 cd.d1
  have f114 : G.Pos b (G.R v) G.O := G.gpq (G.d f97) f15 (G.c hab.o2) rvd.v0 cd.d1
  have f115 : G.Pos b (G.R w) w := G.gpq (G.d f98) (G.c rwd.u0) (G.d f63) rwd.v0 cd.d1
  have f117 : G.Pos d (G.R u) (G.R (G.R a)) := G.gpm (G.d f95) (G.d rud.v0) lud.v1 (G.c f107) (G.d cd.d1)
  have f118 : G.Pos d (G.R v) (G.R (G.R a)) := G.gpm (G.d f95) (G.d rvd.v0) lvd.v1 (G.c f107) (G.d cd.d1)
  have f120 : G.Pos d (G.R (G.R a)) e := G.gpn (G.d lde.v0) (G.c f107) (G.c rde.u0) (G.d f95) (G.d cd.d1)
  have f121 : G.Pos d (G.R (G.R a)) f := G.gpn (G.d ldf.v0) (G.c f107) (G.c rdf.u0) (G.d f95) (G.d cd.d1)
  have f122 : G.Pos d (G.R u) (G.R b) := G.gpm (G.d f58) (G.d rud.v0) lud.v1 (G.c cd.d2) (G.d cd.d1)
  have f125 : G.Pos d (G.R a) (G.R e) := G.gpn (G.c rde.u1) f32 qde.t2 (G.d cd.d1) f33
  have f126 : G.Pos d (G.R a) (G.R f) := G.gpn (G.c rdf.u1) f32 qdf.t2 (G.d cd.d1) f33
  have f127 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f128 : G.Pos b e (G.R (G.R a)) := G.gpq rde.u0 (G.d f79) f107 ce.d2 cd.d2
  have f129 : G.Pos b f (G.R (G.R a)) := G.gpq rdf.u0 (G.d f79) f107 cf.d2 cd.d2
  have f130 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f79 (G.c f58) (G.c f67) (G.d cd.d2) (G.d hab.t2)
  have f132 : G.Pos (G.R b) (G.R (G.R a)) f := G.gpp f79 (G.c rdf.v0) f130 (G.d cf.d2) (G.d cd.d2)
  have f134 : G.Pos (G.R b) f (G.R u) := G.gpq (G.d cf.d2) (G.d f122) f87 (G.c rdf.v0) (G.d cd.d2)
  have f139 : G.Pos d (G.R b) u := G.gpp (G.c f64) (G.d rud.u0) (G.c cd.d2) (G.d qud.o1) (G.c f15)
  have f142 : G.Pos d (G.R b) (G.R d) := G.gpp rde.v1 f33 (G.c cd.d2) qde.t2 (G.c rde.u1)
  have f143 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f144 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f0) (G.d cd.d3) f95 (G.d na) f4
  have f145 : G.Pos d (G.R e) a := G.gpq f125 f29 (G.c cd.d3) qde.t2 f32
  have f146 : G.Pos d (G.R f) a := G.gpq f126 f29 (G.c cd.d3) qdf.t2 f32
  have f147 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f148 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f144 (G.c ce.d1) f78 (G.d ce.d3) (G.d hab.t1)
  have f149 : G.Pos (G.R a) (G.R (G.R a)) f := G.gpp f148 (G.c cf.d1) f78 (G.c lef.v0) (G.c ce.d1)
  have f150 : G.Pos (G.R a) (G.R f) e := G.gpp (G.c f126) (G.c ce.d1) (G.c f105) (G.c lde.v0) (G.c cd.d1)
  have f151 : G.Pos e (G.R u) (G.R (G.R a)) := G.gpm (G.d f148) (G.d rue.v0) lue.v1 (G.c f128) (G.d ce.d1)
  have f152 : G.Pos e (G.R v) (G.R (G.R a)) := G.gpm (G.d f148) (G.d rve.v0) lve.v1 (G.c f128) (G.d ce.d1)
  have f154 : G.Pos e (G.R (G.R a)) f := G.gpn (G.d lef.v0) (G.c f128) (G.c ref.u0) (G.d f148) (G.d ce.d1)
  have f158 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f159 : G.Pos e (G.R b) u := G.gpp (G.c f65) (G.d rue.u0) (G.c ce.d2) (G.d que.o1) (G.c f16)
  have f162 : G.Pos e (G.R b) (G.R e) := G.gpp ref.v1 f42 (G.c ce.d2) qef.t2 (G.c ref.u1)
  have f163 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f164 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp f144 (G.c lue.v0) f148 (G.d cu.c2) (G.d ce.d3)
  have f165 : G.Pos (G.R a) (G.R u) a := G.gpp f86 (G.d ce.d3) (G.c lue.v1) f144 f148
  have f166 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp f144 (G.c lve.v0) f148 (G.d cv.c2) (G.d ce.d3)
  have f167 : G.Pos (G.R a) (G.R v) a := G.gpp f89 (G.d ce.d3) (G.c lve.v1) f144 f148
  have f168 : G.Pos (G.R a) (G.R (G.R a)) w := G.gpp f144 (G.c lwe.v0) f148 (G.d cw.c2) (G.d ce.d3)
  have f169 : G.Pos (G.R a) (G.R w) a := G.gpp f92 (G.d ce.d3) (G.c lwe.v1) f144 f148
  have f170 : G.Pos (G.R a) (G.R d) a := G.gpp f143 (G.d ce.d3) (G.c lde.v1) f144 f148
  have f171 : G.Pos (G.R a) (G.R e) a := G.gpp f163 (G.d ce.d3) (G.c f41) f144 f148
  have f172 : G.Pos (G.R a) (G.R u) u := G.gpp f165 (G.c lue.v0) (G.c lue.v1) (G.d cu.c2) (G.d ce.d3)
  have f173 : G.Pos (G.R a) (G.R v) u := G.gpp f167 (G.c lue.v0) (G.c lve.v1) (G.d cu.c2) (G.d ce.d3)
  have f175 : G.Pos (G.R a) (G.R d) u := G.gpp f170 (G.c lue.v0) (G.c lde.v1) (G.d cu.c2) (G.d ce.d3)
  have f176 : G.Pos (G.R a) (G.R e) u := G.gpp f171 (G.c lue.v0) (G.c f41) (G.d cu.c2) (G.d ce.d3)
  have f178 : G.Pos (G.R a) (G.R d) v := G.gpp f170 (G.c lve.v0) (G.c lde.v1) (G.d cv.c2) (G.d ce.d3)
  have f179 : G.Pos (G.R a) (G.R e) v := G.gpp f171 (G.c lve.v0) (G.c f41) (G.d cv.c2) (G.d ce.d3)
  have f180 : G.Pos (G.R a) (G.R d) w := G.gpp f170 (G.c lwe.v0) (G.c lde.v1) (G.d cw.c2) (G.d ce.d3)
  have f181 : G.Pos (G.R a) (G.R e) w := G.gpp f171 (G.c lwe.v0) (G.c f41) (G.d cw.c2) (G.d ce.d3)
  have f182 : G.Pos e (G.R f) a := G.gpq (G.d f150) f38 (G.c ce.d3) qef.t2 f41
  have f183 : G.Pos (G.R b) (G.R (G.R a)) (G.R f) := G.rotP rfl rfl rfl cf.d1
  have f184 : G.Pos f (G.R u) (G.R (G.R a)) := G.gpm (G.d f149) (G.d ruf.v0) luf.v1 (G.c f129) (G.d cf.d1)
  have f185 : G.Pos f (G.R v) (G.R (G.R a)) := G.gpm (G.d f149) (G.d rvf.v0) lvf.v1 (G.c f129) (G.d cf.d1)
  have f187 : G.Pos (G.R b) (G.R f) (G.R (G.R b)) := G.rotP rfl rfl rfl cf.d2
  have f188 : G.Pos f (G.R b) u := G.gpp (G.c f66) (G.d ruf.u0) (G.c cf.d2) (G.d quf.o1) (G.c f17)
  have f189 : G.Pos f (G.R b) v := G.gpp (G.c f66) (G.d rvf.u0) (G.c cf.d2) (G.d qvf.o1) (G.c f17)
  have f190 : G.Pos f (G.R b) w := G.gpp (G.c f66) (G.d rwf.u0) (G.c cf.d2) (G.d qwf.o1) (G.c f17)
  have f191 : G.Pos (G.R a) (G.R f) (G.R (G.R a)) := G.rotP rfl rfl rfl cf.d3
  have f192 : G.Pos a u (G.R u) := G.gpq luf.u0 (G.d f165) luf.u1 cu.c2 cf.d3
  have f193 : G.Pos a u (G.R v) := G.gpq luf.u0 (G.d f167) lvf.u1 cu.c2 cf.d3
  have f194 : G.Pos a u (G.R w) := G.gpq luf.u0 (G.d f169) lwf.u1 cu.c2 cf.d3
  have f195 : G.Pos a u (G.R d) := G.gpq luf.u0 (G.d f170) ldf.u1 cu.c2 cf.d3
  have f196 : G.Pos a u (G.R e) := G.gpq luf.u0 (G.d f171) lef.u1 cu.c2 cf.d3
  have f197 : G.Pos a v (G.R w) := G.gpq lvf.u0 (G.d f169) lwf.u1 cv.c2 cf.d3
  have f198 : G.Pos a v (G.R d) := G.gpq lvf.u0 (G.d f170) ldf.u1 cv.c2 cf.d3
  have f199 : G.Pos a v (G.R e) := G.gpq lvf.u0 (G.d f171) lef.u1 cv.c2 cf.d3
  have f200 : G.Pos a w (G.R d) := G.gpq lwf.u0 (G.d f170) ldf.u1 cw.c2 cf.d3
  have f201 : G.Pos a w (G.R e) := G.gpq lwf.u0 (G.d f171) lef.u1 cw.c2 cf.d3
  have f202 : G.Pos (G.R a) (G.R f) a := G.gpp f191 (G.d cf.d3) (G.c f49) f144 f149
  have f203 : G.Pos (G.R a) (G.R f) u := G.gpp f202 (G.c luf.v0) (G.c f49) (G.d cu.c2) (G.d cf.d3)
  have f204 : G.Pos (G.R a) (G.R f) v := G.gpp f202 (G.c lvf.v0) (G.c f49) (G.d cv.c2) (G.d cf.d3)
  have f205 : G.Pos (G.R a) (G.R f) w := G.gpp f202 (G.c lwf.v0) (G.c f49) (G.d cw.c2) (G.d cf.d3)
  have f206 : G.Pos (G.R a) (G.R v) (G.R u) := G.rotP rfl rfl rfl luv.u0
  have f207 : G.Pos u v (G.R w) := G.gpm ruw.u1 (G.d luv.u0) ruv.u0 (G.c f194) (G.d cu.c1)
  have f208 : G.Pos u v (G.R d) := G.gpm rud.u1 (G.d luv.u0) ruv.u0 (G.c f195) (G.d cu.c1)
  have f209 : G.Pos u v (G.R e) := G.gpm rue.u1 (G.d luv.u0) ruv.u0 (G.c f196) (G.d cu.c1)
  have f211 : G.Pos (G.R v) (G.R (G.R a)) (G.R u) := G.rotP rfl rfl rfl luv.v0
  have f212 : G.Pos u v (G.R f) := G.gpq ruv.u0 (G.d f203) ruf.u1 (G.d luv.v0) (G.c f61)
  have f213 : G.Pos v (G.R f) a := G.gpq (G.d f204) (G.c luv.u0) (G.c cv.c2) (G.c f212) luv.v0
  have f214 : G.Pos (G.R a) (G.R v) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.u1
  have f215 : G.Pos (G.R u) (G.R v) a := G.gpn (G.c f165) (G.c quv.t2) (G.d luv.u1) (G.d f206) (G.d luv.v1)
  have f217 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.v1
  have f218 : G.Pos (G.R a) (G.R u) G.O := G.gpp f86 f8 (G.c luv.v1) (G.c f0) f166
  have f220 : G.Pos (G.R u) (G.R b) v := G.gpn (G.d luv.v1) (G.d f87) (G.c ruv.v0) (G.d f80) (G.c f96)
  have f221 : G.Pos (G.R u) (G.R b) u := G.gpn (G.c f172) f220 (G.d quv.t1) (G.d f80) (G.d luv.v1)
  have f222 : G.Pos (G.R u) (G.R b) G.O := G.gpn (G.c f218) f220 (G.d quv.o2) (G.d f80) (G.d luv.v1)
  have f223 : G.Pos (G.R u) (G.R v) G.O := G.gpn (G.c f218) (G.c quv.t2) (G.d quv.o2) (G.d f206) (G.d luv.v1)
  have f224 : G.Pos (G.R v) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luv.v2
  have f225 : G.Pos (G.R a) (G.R (G.R u)) b := G.gpq f214 f62 f97 (G.c luv.v2) (G.c f21)
  have f226 : G.Pos (G.R a) (G.R b) (G.R (G.R u)) := G.gpp f88 (G.c luv.v2) f75 f214 (G.c f21)
  have f227 : G.Pos (G.R u) (G.R b) (G.R v) := G.rotP rfl rfl rfl ruv.u0
  have f230 : G.Pos u w (G.R f) := G.gpq ruw.u0 f212 ruf.u1 buvw.u0 ruv.u0
  have f231 : G.Pos u d (G.R e) := G.gpq rud.u0 f209 rue.u1 buvd.u0 ruv.u0
  have f232 : G.Pos u d (G.R f) := G.gpq rud.u0 f212 ruf.u1 buvd.u0 ruv.u0
  have f233 : G.Pos u e (G.R f) := G.gpq rue.u0 f212 ruf.u1 buve.u0 ruv.u0
  have f234 : G.Pos v w (G.R d) := G.gpm rvd.u1 (G.d buvw.u0) rvw.u0 (G.c f208) (G.d ruv.u0)
  have f235 : G.Pos v w (G.R e) := G.gpm rve.u1 (G.d buvw.u0) rvw.u0 (G.c f209) (G.d ruv.u0)
  have f237 : G.Pos v d (G.R e) := G.gpm rve.u1 (G.d buvd.u0) rvd.u0 (G.c f209) (G.d ruv.u0)
  have f238 : G.Pos v d (G.R f) := G.gpm rvf.u1 (G.d buvd.u0) rvd.u0 (G.c f212) (G.d ruv.u0)
  have f240 : G.Pos (G.R b) (G.R (G.R u)) (G.R v) := G.rotP rfl rfl rfl ruv.v0
  have f242 : G.Pos b (G.R (G.R d)) a := G.gpq rud.v2 (G.c cv.c1) f99 (G.c rvd.u2) ruv.v0
  have f244 : G.Pos b (G.R a) (G.R (G.R d)) := G.gpp (G.d f96) (G.c rvd.u2) (G.d f62) rud.v2 ruv.v0
  have f245 : G.Pos (G.R u) (G.R b) w := G.gpp f220 (G.c ruw.v0) (G.d f87) (G.c buvw.v0) (G.c ruv.v0)
  have f247 : G.Pos (G.R v) (G.R b) u := G.gpn (G.c f173) (G.d f90) (G.d ruv.u1) (G.d f88) (G.c f97)
  have f248 : G.Pos (G.R v) (G.R (G.R a)) v := G.gpp f224 (G.c f113) (G.c f109) (G.c f22) (G.d ruv.u1)
  have f249 : G.Pos (G.R v) (G.R (G.R a)) w := G.gpp f224 (G.c rvw.v0) (G.c f109) (G.d buvw.u1) (G.d ruv.u1)
  have f250 : G.Pos (G.R v) (G.R b) v := G.gpp f247 (G.c f113) (G.d f90) (G.c f22) (G.d ruv.u1)
  have f252 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.v1
  have f253 : G.Pos (G.R u) (G.R b) a := G.gpp f227 (G.c f99) (G.d f87) f215 (G.c ruv.v1)
  have f254 : G.Pos (G.R u) (G.R b) (G.R (G.R a)) := G.gpp f227 (G.c f108) (G.d f87) (G.d f211) (G.c ruv.v1)
  have f255 : G.Pos (G.R v) (G.R b) a := G.gpn (G.c f215) (G.d f90) (G.c f100) (G.d f227) (G.d ruv.v1)
  have f256 : G.Pos (G.R v) (G.R b) (G.R (G.R a)) := G.gpn f211 (G.d f90) (G.c f109) (G.d f227) (G.d ruv.v1)
  have f257 : G.Pos (G.R v) (G.R b) G.O := G.gpn (G.c f223) (G.d f90) (G.c f114) (G.d f227) (G.d ruv.v1)
  have f258 : G.Pos b (G.R (G.R v)) a := G.gpq ruv.v2 (G.c cu.c1) f99 (G.c ruv.u2) f111
  have f259 : G.Pos b (G.R a) (G.R (G.R v)) := G.gpp (G.d f96) (G.c ruv.u2) (G.d f61) ruv.v2 f111
  have f260 : G.Pos (G.R b) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm ruv.v2
  have f261 : G.Pos G.O (G.R v) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quv.o2
  have f262 : G.Pos (G.R u) (G.R v) (G.R (G.R u)) := G.rotP rfl rfl rfl quv.t1
  have f263 : G.Pos (G.R v) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl quv.t2
  have f264 : G.Pos (G.R u) (G.R (G.R u)) v := G.gpq f262 (G.d quv.o2) (G.c quv.t2) (G.c f18) f223
  have f265 : G.Pos v (G.R u) (G.R (G.R a)) := G.gpq luv.v1 (G.d f248) (G.d f166) quv.t2 f21
  have f266 : G.Pos v (G.R v) (G.R (G.R u)) := G.gpq quv.t2 (G.d f260) (G.d f264) (G.d f250) (G.d f220)
  have f267 : G.Pos (G.R v) (G.R (G.R u)) b := G.gpp (G.c f266) (G.d ruv.v1) (G.c f262) (G.c f113) (G.d quv.t2)
  have f268 : G.Pos (G.R v) (G.R (G.R u)) w := G.gpp (G.c f266) (G.d buvw.v1) (G.c f262) (G.d qvw.t1) (G.d quv.t2)
  have f272 : G.Pos (G.R u) (G.R w) (G.R v) := G.rotP rfl rfl rfl buvw.u0
  have f276 : G.Pos (G.R u) (G.R (G.R a)) w := G.gpp (G.c f265) (G.d luw.v1) (G.c f86) (G.c buvw.v0) (G.d luv.v1)
  have f277 : G.Pos (G.R u) (G.R (G.R u)) w := G.gpq f262 (G.c buvw.v0) (G.c buvw.v1) f264 (G.c quv.t2)
  have f283 : G.Pos (G.R u) (G.R w) a := G.gpp f272 (G.d luw.u1) (G.c quw.t2) f215 (G.c buvw.v1)
  have f284 : G.Pos (G.R u) (G.R a) (G.R w) := G.gpn (G.c quw.t2) (G.d f206) f272 (G.d luw.v1) (G.c buvw.v1)
  have f285 : G.Pos (G.R u) (G.R w) (G.R (G.R a)) := G.gpp f272 f276 (G.c quw.t2) (G.d f211) (G.c buvw.v1)
  have f287 : G.Pos (G.R u) (G.R b) (G.R (G.R u)) := G.gpp f227 f277 f245 f262 (G.c buvw.v1)
  have f290 : G.Pos (G.R u) (G.R (G.R u)) d := G.gpq f262 (G.c buwd.v0) (G.c buvd.v1) f277 (G.c buvw.v1)
  have f299 : G.Pos (G.R u) (G.R d) (G.R v) := G.rotP rfl rfl rfl buvd.u0
  have f301 : G.Pos (G.R u) (G.R d) v := G.gpp f299 (G.c buvd.v0) (G.c qud.t2) (G.c quv.t2) (G.c buvd.v1)
  have f303 : G.Pos d (G.R u) (G.R e) := G.gpn (G.c rde.u1) buvd.v0 (G.c f237) (G.d rud.v0) (G.d rvd.u0)
  have f304 : G.Pos d (G.R u) (G.R f) := G.gpn (G.c rdf.u1) buvd.v0 (G.c f238) (G.d rud.v0) (G.d rvd.u0)
  have f311 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buvd.v1
  have f313 : G.Pos (G.R u) (G.R a) (G.R d) := G.gpn (G.c qud.t2) (G.d f206) f299 (G.d lud.v1) (G.c buvd.v1)
  have f314 : G.Pos (G.R u) (G.R d) (G.R (G.R a)) := G.gpp f299 (G.c f117) (G.c qud.t2) (G.d f211) (G.c buvd.v1)
  have f316 : G.Pos (G.R u) (G.R d) (G.R (G.R u)) := G.gpp f299 f290 (G.c qud.t2) f262 (G.c buvd.v1)
  have f319 : G.Pos (G.R v) (G.R a) (G.R d) := G.gpm (G.d f299) (G.d lvd.v1) (G.c f206) (G.c qvd.t2) (G.d buvd.v1)
  have f320 : G.Pos (G.R v) (G.R d) (G.R (G.R a)) := G.gpn f211 (G.c qvd.t2) (G.c f118) (G.d f299) (G.d buvd.v1)
  have f321 : G.Pos (G.R v) (G.R d) G.O := G.gpn (G.c f223) (G.c qvd.t2) (G.d qvd.o2) (G.d f299) (G.d buvd.v1)
  have f322 : G.Pos (G.R d) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvd.v2
  have f323 : G.Pos (G.R u) (G.R e) (G.R v) := G.rotP rfl rfl rfl buve.u0
  have f331 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buve.v1
  have f332 : G.Pos (G.R u) (G.R e) a := G.gpp f323 (G.d lue.u1) (G.c que.t2) f215 (G.c buve.v1)
  have f334 : G.Pos (G.R u) (G.R e) (G.R (G.R a)) := G.gpp f323 (G.c f151) (G.c que.t2) (G.d f211) (G.c buve.v1)
  have f339 : G.Pos (G.R v) (G.R a) (G.R e) := G.gpm (G.d f323) (G.d lve.v1) (G.c f206) (G.c qve.t2) (G.d buve.v1)
  have f340 : G.Pos (G.R v) (G.R e) (G.R (G.R a)) := G.gpn f211 (G.c qve.t2) (G.c f152) (G.d f323) (G.d buve.v1)
  have f343 : G.Pos (G.R u) (G.R f) (G.R v) := G.rotP rfl rfl rfl buvf.u0
  have f351 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buvf.v1
  have f352 : G.Pos (G.R u) (G.R f) a := G.gpp f343 (G.d luf.u1) (G.c quf.t2) f215 (G.c buvf.v1)
  have f353 : G.Pos (G.R u) (G.R a) (G.R f) := G.gpn (G.c quf.t2) (G.d f206) f343 (G.d luf.v1) (G.c buvf.v1)
  have f359 : G.Pos (G.R v) (G.R a) (G.R f) := G.gpm (G.d f343) (G.d lvf.v1) (G.c f206) (G.c qvf.t2) (G.d buvf.v1)
  have f360 : G.Pos (G.R v) (G.R f) (G.R (G.R a)) := G.gpn f211 (G.c qvf.t2) (G.c f185) (G.d f343) (G.d buvf.v1)
  have f363 : G.Pos u (G.R f) a := G.gpm (G.c cu.c2) f230 (G.d f203) (G.d luw.u0) (G.d luw.v0)
  have f364 : G.Pos w (G.R f) a := G.gpq (G.d f205) (G.c luw.u0) (G.c cw.c2) (G.c f230) luw.v0
  have f365 : G.Pos (G.R a) (G.R w) (G.R (G.R u)) := G.rotP rfl rfl rfl luw.u1
  have f368 : G.Pos (G.R a) (G.R d) G.O := G.gpp (G.c f313) f9 f180 f218 (G.c luw.v1)
  have f370 : G.Pos (G.R a) (G.R f) G.O := G.gpp (G.c f353) f9 f205 f218 (G.c luw.v1)
  have f371 : G.Pos (G.R w) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luw.v2
  have f372 : G.Pos (G.R a) (G.R d) (G.R (G.R u)) := G.gpp (G.c f319) (G.c luw.v2) f180 f214 (G.c lvw.v1)
  have f373 : G.Pos (G.R a) (G.R e) (G.R (G.R u)) := G.gpp (G.c f339) (G.c luw.v2) f181 f214 (G.c lvw.v1)
  have f374 : G.Pos (G.R a) (G.R f) (G.R (G.R u)) := G.gpp (G.c f359) (G.c luw.v2) f205 f214 (G.c lvw.v1)
  have f375 : G.Pos (G.R u) (G.R b) (G.R w) := G.rotP rfl rfl rfl ruw.u0
  have f382 : G.Pos (G.R w) (G.R (G.R a)) v := G.gpp f371 (G.d rvw.u1) (G.c f110) (G.d f207) (G.d ruw.u1)
  have f383 : G.Pos (G.R w) (G.R (G.R a)) w := G.gpp f371 (G.c f115) (G.c f110) (G.c f27) (G.d ruw.u1)
  have f387 : G.Pos (G.R w) (G.R b) a := G.gpn (G.c f283) (G.d f93) (G.c f101) (G.d f375) (G.d ruw.v1)
  have f388 : G.Pos (G.R w) (G.R b) (G.R (G.R a)) := G.gpn (G.c f285) (G.d f93) (G.c f110) (G.d f375) (G.d ruw.v1)
  have f393 : G.Pos (G.R u) (G.R (G.R u)) u := G.gpp (G.c f18) (G.d quw.t1) f277 (G.d nu) (G.d quw.o2)
  have f413 : G.Pos (G.R u) (G.R e) (G.R w) := G.rotP rfl rfl rfl buwe.u0
  have f420 : G.Pos (G.R w) (G.R e) a := G.gpn (G.c f283) (G.c qwe.t2) (G.d lwe.u1) (G.d f413) (G.d buwe.v1)
  have f437 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl lud.v1
  have f438 : G.Pos (G.R d) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm lud.v2
  have f440 : G.Pos (G.R b) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl rud.v0
  have f441 : G.Pos (G.R u) (G.R b) (G.R (G.R d)) := G.rotP rfl rfl rfl rud.u1
  have f442 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpp f438 (G.d f102) (G.c f143) (G.d rud.u1) (G.c f175)
  have f446 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpp f442 (G.d qud.t2) (G.c f314) (G.c f33) (G.d rud.v1)
  have f447 : G.Pos (G.R d) (G.R (G.R u)) b := G.gpp f322 (G.d rud.v1) (G.c f316) (G.d rvd.u1) (G.c f301)
  have f448 : G.Pos (G.R d) (G.R (G.R u)) d := G.gpp f447 (G.d qud.t2) (G.c f316) (G.c f33) (G.d rud.v1)
  have f449 : G.Pos (G.R b) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm rud.v2
  have f450 : G.Pos G.O (G.R d) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qud.o2
  have f451 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl qud.t2
  have f452 : G.Pos d (G.R e) (G.R (G.R a)) := G.gpq f303 (G.d f446) f117 qde.t2 qud.t2
  have f453 : G.Pos d (G.R f) (G.R (G.R a)) := G.gpq f304 (G.d f446) f117 qdf.t2 qud.t2
  have f456 : G.Pos d (G.R e) (G.R (G.R u)) := G.gpq f303 (G.d f448) (G.d f290) qde.t2 qud.t2
  have f458 : G.Pos d (G.R f) (G.R (G.R u)) := G.gpq f304 (G.d f448) (G.d f290) qdf.t2 qud.t2
  have f462 : G.Pos (G.R e) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl bude.v0
  have f467 : G.Pos (G.R u) (G.R f) (G.R d) := G.rotP rfl rfl rfl budf.u0
  have f468 : G.Pos (G.R f) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl budf.v0
  have f474 : G.Pos (G.R e) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm lue.v2
  have f475 : G.Pos (G.R u) (G.R b) (G.R e) := G.rotP rfl rfl rfl rue.u0
  have f476 : G.Pos (G.R b) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl rue.v0
  have f486 : G.Pos G.O (G.R e) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl que.o2
  have f487 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl que.t2
  have f495 : G.Pos (G.R f) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buef.v0
  have f498 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl buef.v1
  have f502 : G.Pos (G.R u) (G.R b) (G.R f) := G.rotP rfl rfl rfl ruf.u0
  have f503 : G.Pos (G.R b) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl ruf.v0
  have f508 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl ruf.v1
  have f511 : G.Pos G.O (G.R f) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quf.o2
  have f512 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl quf.t2
  have f515 : G.Pos (G.R a) (G.R w) (G.R (G.R v)) := G.rotP rfl rfl rfl lvw.u1
  have f517 : G.Pos (G.R a) (G.R b) (G.R (G.R v)) := G.gpp f91 (G.c lvw.v2) f76 f515 (G.c f26)
  have f527 : G.Pos (G.R v) (G.R (G.R a)) G.O := G.gpp f217 (G.d qvw.o2) f249 (G.c f261) f268
  have f562 : G.Pos (G.R b) (G.R (G.R v)) (G.R d) := G.rotP rfl rfl rfl rvd.v0
  have f568 : G.Pos G.O (G.R d) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qvd.o2
  have f589 : G.Pos (G.R b) (G.R (G.R v)) (G.R e) := G.rotP rfl rfl rfl rve.v0
  have f607 : G.Pos (G.R v) (G.R b) (G.R f) := G.rotP rfl rfl rfl rvf.u0
  have f608 : G.Pos (G.R b) (G.R (G.R v)) (G.R f) := G.rotP rfl rfl rfl rvf.v0
  have f610 : G.Pos (G.R v) (G.R b) (G.R (G.R f)) := G.rotP rfl rfl rfl rvf.u1
  have f619 : G.Pos (G.R b) (G.R (G.R w)) (G.R d) := G.rotP rfl rfl rfl rwd.v0
  have f652 : G.Pos (G.R b) (G.R (G.R w)) (G.R e) := G.rotP rfl rfl rfl rwe.v0
  have f667 : G.Pos (G.R b) (G.R (G.R w)) (G.R f) := G.rotP rfl rfl rfl rwf.v0
  have f675 : G.Pos (G.R a) (G.R e) (G.R d) := G.rotP rfl rfl rfl lde.u0
  have f676 : G.Pos (G.R e) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl lde.v0
  have f677 : G.Pos (G.R a) (G.R e) (G.R (G.R d)) := G.rotP rfl rfl rfl lde.u1
  have f679 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f682 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f683 : G.Pos (G.R b) (G.R d) e := G.gpp f679 (G.c rde.v0) (G.c f142) (G.c f162) (G.c rde.v1)
  have f684 : G.Pos e (G.R d) b := G.gpm (G.c ce.d2) (G.d f36) (G.d f683) (G.d rde.u0) (G.d rde.v0)
  have f685 : G.Pos e (G.R d) f := G.gpm ref.v0 (G.d f36) (G.d f683) (G.d bdef.u0) (G.d rde.v0)
  have f686 : G.Pos (G.R b) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.u1
  have f687 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f688 : G.Pos (G.R b) (G.R e) (G.R a) := G.gpq f147 (G.c f58) (G.c f67) (G.c rde.v1) f130
  have f689 : G.Pos (G.R e) (G.R d) e := G.gpn (G.d f162) (G.c qde.t2) (G.d qde.t1) (G.d f679) (G.d rde.v1)
  have f690 : G.Pos (G.R d) (G.R (G.R b)) e := G.rotP rfl rfl (G.cube e).symm rde.v2
  have f693 : G.Pos G.O (G.R e) (G.R d) := G.rotP G.RO.symm rfl rfl qde.o1
  have f694 : G.Pos G.O (G.R d) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl qde.o2
  have f696 : G.Pos (G.R e) (G.R (G.R e)) d := G.gpq f487 (G.d qde.o2) (G.c f456) (G.c f37) (G.c f486)
  have f698 : G.Pos (G.R e) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl qde.t1
  have f699 : G.Pos e (G.R f) (G.R d) := G.gpq (G.d bdef.v0) (G.d f689) (G.d f36) qef.t2 qde.t1
  have f700 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl qde.t2
  have f701 : G.Pos (G.R d) (G.R a) (G.R b) := G.gpq (G.d f32) (G.c f679) (G.d f142) (G.d f675) (G.d qde.t2)
  have f702 : G.Pos (G.R d) (G.R (G.R a)) G.O := G.gpn (G.d f693) f446 (G.d nd) (G.d f676) (G.d qde.t2)
  have f703 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f690 (G.d qde.t2) f682 (G.c f36) (G.c f689)
  have f705 : G.Pos (G.R d) (G.R (G.R e)) d := G.gpp (G.c f694) (G.d qde.t2) (G.c f698) (G.d nd) (G.d f693)
  have f706 : G.Pos (G.R e) (G.R (G.R e)) (G.R a) := G.gpq f698 (G.d f125) (G.c f675) f696 (G.c qde.t2)
  have f707 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f676 f696 (G.c f452) f698 (G.c qde.t2)
  have f711 : G.Pos (G.R f) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdef.u0
  have f713 : G.Pos (G.R f) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.u1
  have f714 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.v1
  have f715 : G.Pos (G.R e) (G.R a) (G.R f) := G.gpm (G.d bdef.v1) (G.c f373) (G.d f125) (G.d f495) (G.c f456)
  have f717 : G.Pos (G.R d) (G.R (G.R f)) e := G.rotP rfl rfl (G.cube e).symm bdef.v2
  have f718 : G.Pos (G.R f) (G.R (G.R e)) (G.R a) := G.gpq f498 (G.d f126) (G.c f374) (G.c bdef.v2) (G.c f458)
  have f720 : G.Pos (G.R a) (G.R f) (G.R d) := G.rotP rfl rfl rfl ldf.u0
  have f721 : G.Pos (G.R f) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldf.v0
  have f724 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp (G.d f688) (G.c ldf.v2) f60 f677 (G.c lef.v1)
  have f725 : G.Pos (G.R b) (G.R d) (G.R f) := G.rotP rfl rfl rfl rdf.u0
  have f727 : G.Pos (G.R d) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl rdf.v0
  have f728 : G.Pos (G.R b) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.u1
  have f729 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.v1
  have f730 : G.Pos (G.R b) (G.R f) (G.R a) := G.gpq f183 (G.c f58) (G.c f67) (G.c rdf.v1) f130
  have f731 : G.Pos (G.R b) (G.R d) f := G.rotP rfl rfl (G.cube f).symm rdf.u2
  have f732 : G.Pos (G.R d) (G.R (G.R b)) f := G.rotP rfl rfl (G.cube f).symm rdf.v2
  have f733 : G.Pos (G.R b) (G.R (G.R f)) (G.R a) := G.gpq f508 (G.c f58) (G.c f226) (G.c rdf.v2) f449
  have f734 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f94 (G.c rdf.v2) f130 f728 (G.c f142)
  have f738 : G.Pos (G.R f) (G.R (G.R f)) d := G.gpq f512 (G.d qdf.o2) (G.c f458) (G.c f45) (G.c f511)
  have f740 : G.Pos (G.R f) (G.R (G.R f)) e := G.gpp (G.c f45) (G.c bdef.v0) f738 (G.d qef.o2) (G.d qdf.o2)
  have f742 : G.Pos (G.R f) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl qdf.t1
  have f743 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdf.t2
  have f744 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f703 (G.d f720) f727 (G.d f32) (G.d qdf.t2)
  have f745 : G.Pos (G.R d) (G.R (G.R e)) (G.R a) := G.gpp f705 (G.d f720) (G.c f713) (G.d f32) (G.d qdf.t2)
  have f746 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R b)) := G.gpn f727 f446 f703 (G.d f721) (G.d qdf.t2)
  have f748 : G.Pos (G.R d) (G.R (G.R b)) (G.R u) := G.gpp f703 (G.d f467) f727 (G.d qud.t2) (G.d qdf.t2)
  have f749 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R b)) := G.gpn f727 f448 f703 (G.d f468) (G.d qdf.t2)
  have f754 : G.Pos (G.R d) (G.R (G.R e)) (G.R u) := G.gpp f705 (G.d f467) (G.c f713) (G.d qud.t2) (G.d qdf.t2)
  have f761 : G.Pos (G.R d) (G.R (G.R f)) d := G.gpp f717 (G.d qdf.t2) (G.c f742) (G.c f36) (G.d f699)
  have f763 : G.Pos (G.R f) (G.R (G.R f)) (G.R a) := G.gpq f742 (G.d f126) (G.c f720) f738 (G.c qdf.t2)
  have f764 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f721 f738 (G.c f453) f742 (G.c qdf.t2)
  have f769 : G.Pos (G.R b) (G.R e) (G.R f) := G.rotP rfl rfl rfl ref.u0
  have f770 : G.Pos f (G.R d) b := G.gpm (G.c cf.d2) (G.d f685) (G.d f731) (G.d ref.u0) (G.d ref.v0)
  have f771 : G.Pos (G.R e) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl ref.v0
  have f772 : G.Pos (G.R b) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl ref.u1
  have f773 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl ref.v1
  have f775 : G.Pos e (G.R e) (G.R (G.R f)) := G.gpp (G.d f689) (G.c ref.u2) f42 (G.d f717) f684
  have f776 : G.Pos (G.R e) (G.R (G.R b)) f := G.rotP rfl rfl (G.cube f).symm ref.v2
  have f777 : G.Pos G.O (G.R f) (G.R e) := G.rotP G.RO.symm rfl rfl qef.o1
  have f779 : G.Pos (G.R f) (G.R e) f := G.gpp (G.c f777) (G.d qef.t1) (G.c qef.t2) (G.d nf) (G.d qef.o2)
  have f780 : G.Pos (G.R f) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl qef.t1
  have f781 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl qef.t2
  have f782 : G.Pos (G.R e) (G.R (G.R f)) (G.R a) := G.gpp (G.c f775) f715 (G.c f780) (G.d f41) (G.d qef.t2)
  have f784 : G.Pos (G.R e) (G.R (G.R b)) e := G.gpp f776 (G.d qef.t2) f771 (G.c f44) (G.c f779)
  have f791 : G.Pos (G.R e) (G.R (G.R f)) d := G.gpp (G.c f775) (G.d bdef.v1) (G.c f780) (G.d qde.t1) (G.d qef.t2)
  have f793 : G.Pos (G.R y) (G.R (G.R y)) (G.R a) := G.rotP rfl rfl rfl ta.t0
  have f794 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl ta.t1
  have f795 : G.Pos (G.R y) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm ta.t2
  have f796 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.rotP rfl rfl rfl tb.t0
  have f797 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl tb.t1
  have f798 : G.Pos (G.R y) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm tb.t2
  have f799 : G.Pos (G.R y) (G.R (G.R y)) (G.R u) := G.rotP rfl rfl rfl tu.t0
  have f800 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl tu.t1
  have f801 : G.Pos (G.R y) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm tu.t2
  have f803 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl tv.t1
  have f806 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl tw.t1
  have f808 : G.Pos (G.R y) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl td.t0
  have f809 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl td.t1
  have f810 : G.Pos (G.R y) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm td.t2
  have f811 : G.Pos (G.R y) (G.R (G.R y)) (G.R e) := G.rotP rfl rfl rfl te.t0
  have f812 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R e)) := G.rotP rfl rfl rfl te.t1
  have f813 : G.Pos (G.R y) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm te.t2
  have f814 : G.Pos (G.R y) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl tf.t0
  have f815 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R f)) := G.rotP rfl rfl rfl tf.t1
  have f818 : G.Pos (G.R (G.R a)) G.O (G.R u) := G.gpp (G.d f0) (G.d f254) (G.d f56) (G.d f86) (G.d f67)
  have f820 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f77 (G.d f52) (G.c f67) (G.c f13) (G.c f56)
  have f821 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f13) (G.d hab.t2) f820 (G.d nb) (G.d f52)
  have f822 : G.Pos (G.R b) (G.R (G.R b)) (G.R u) := G.gpp (G.c f13) (G.c f80) f820 (G.c f222) (G.d f52)
  have f823 : G.Pos (G.R b) (G.R (G.R b)) (G.R v) := G.gpp (G.c f13) (G.c f88) f820 (G.c f257) (G.d f52)
  have f825 : G.Pos (G.R b) (G.R (G.R b)) d := G.gpp (G.c f13) (G.c f58) f820 (G.d f64) (G.d f52)
  have f826 : G.Pos (G.R b) (G.R d) G.O := G.gpp f127 (G.d f52) (G.d f701) (G.c f13) f820
  have f830 : G.Pos (G.R b) (G.R f) G.O := G.gpp f187 (G.d f52) f730 (G.c f13) f820
  have f835 : G.Pos G.O (G.R b) (G.R (G.R v)) := G.gpq (G.d f257) f568 f19 (G.d f826) (G.d f321)
  have f840 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f451 (G.c f368) (G.c f372) (G.c f28) (G.c f450)
  have f844 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f437 (G.c f28) f702 f451 (G.c f450)
  have f845 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f700 (G.c f826) (G.c f686) (G.c f28) (G.c f694)
  have f849 : G.Pos (G.R d) (G.R (G.R f)) (G.R a) := G.gpp f761 f701 (G.c f728) (G.d f32) (G.d f142)
  have f855 : G.Pos (G.R e) (G.R (G.R b)) (G.R a) := G.gpp f784 (G.c f688) (G.c f158) (G.d f41) (G.d f162)
  have f862 : G.Pos (G.R f) f (G.R b) := G.gpq (G.d nf) (G.c f730) (G.c f830) (G.d f49) (G.c f370)
  have f863 : G.Pos f (G.R f) b := G.gpq (G.c f862) (G.d ruf.u0) (G.c cf.d2) f50 f188
  have f865 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f52
  have f867 : G.Pos (G.R b) (G.R (G.R v)) b := G.gpp (G.c f835) (G.d hab.t2) (G.c f517) (G.d nb) (G.d f52)
  have f869 : G.Pos (G.R b) (G.R d) b := G.gpp f826 (G.d hab.t2) (G.d f701) (G.d nb) (G.d f52)
  have f871 : G.Pos (G.R b) (G.R f) b := G.gpp f830 (G.d hab.t2) f730 (G.d nb) (G.d f52)
  have f872 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f56
  have f873 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f865) (G.d f67) (G.c f77) (G.d f0) (G.d f56)
  have f874 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R u) := G.gpp (G.c f865) (G.d f254) (G.c f77) f818 (G.d f56)
  have f875 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R v) := G.gpp (G.c f865) (G.d f256) (G.c f77) (G.c f527) (G.d f56)
  have f882 : G.Pos b (G.R b) u := G.gpq hab.t2 (G.c ruv.u2) (G.d f61) (G.d f867) f259
  have f884 : G.Pos b (G.R b) w := G.gpq hab.t2 (G.c rwd.u1) (G.d f63) (G.d f869) f102
  have f885 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f67
  have f886 : G.Pos (G.R a) (G.R u) (G.R (G.R b)) := G.gpq f80 (G.d f873) (G.d f820) f86 f67
  have f889 : G.Pos (G.R a) (G.R f) (G.R (G.R b)) := G.gpq (G.d f730) (G.d f873) (G.d f820) f191 f67
  have f890 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f885 (G.d f67) (G.c f77) (G.c f144) f873
  have f891 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f144) (G.d f254) f890 (G.d f86) (G.d f67)
  have f892 : G.Pos (G.R (G.R a)) a (G.R v) := G.gpp (G.c f144) (G.d f256) f890 (G.d f89) (G.d f67)
  have f893 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f144) (G.d f388) f890 (G.d f92) (G.d f67)
  have f894 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f144) (G.c f94) f890 (G.d f143) (G.d f67)
  have f895 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f144) (G.c f147) f890 (G.d f163) (G.d f67)
  have f896 : G.Pos (G.R (G.R a)) a (G.R f) := G.gpp (G.c f144) (G.c f183) f890 (G.d f191) (G.d f67)
  have f897 : G.Pos (G.R b) (G.R (G.R a)) u := G.gpp (G.d f890) (G.c f74) (G.c f67) (G.d f68) (G.c f57)
  have f898 : G.Pos (G.R b) (G.R (G.R a)) v := G.gpp (G.d f890) (G.c f75) (G.c f67) (G.d f69) (G.c f57)
  have f899 : G.Pos (G.R b) (G.R (G.R a)) w := G.gpp (G.d f890) (G.c f76) (G.c f67) (G.d f70) (G.c f57)
  have f900 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f94 (G.c f724) (G.c f67) (G.d f845) (G.d f701)
  have f901 : G.Pos u (G.R u) (G.R (G.R a)) := G.gpq (G.d f172) (G.d f897) (G.d f164) (G.d f221) (G.d f74)
  have f902 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f77
  have f903 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f872) (G.d f77) (G.c f885) (G.d f13) (G.d f865)
  have f907 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl f80
  have f910 : G.Pos (G.R (G.R a)) (G.R (G.R u)) a := G.rotP rfl rfl (G.cube a).symm f86
  have f911 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R u)) := G.rotP rfl rfl rfl f87
  have f912 : G.Pos b (G.R u) (G.R (G.R b)) := G.gpp (G.c f87) (G.d f902) f99 (G.d f821) f14
  have f913 : G.Pos b (G.R v) (G.R (G.R b)) := G.gpq ruv.v1 (G.d f821) f912 (G.c f90) (G.c f87)
  have f914 : G.Pos b (G.R w) (G.R (G.R b)) := G.gpq ruw.v1 (G.d f821) f912 (G.c f93) (G.c f87)
  have f915 : G.Pos b d (G.R (G.R b)) := G.gpq rud.v0 (G.d f821) f912 cd.d2 (G.c f87)
  have f916 : G.Pos b e (G.R (G.R b)) := G.gpq rue.v0 (G.d f821) f912 ce.d2 (G.c f87)
  have f917 : G.Pos b f (G.R (G.R b)) := G.gpq ruf.v0 (G.d f821) f912 cf.d2 (G.c f87)
  have f921 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R a) := G.gpp f910 (G.d f89) (G.c f217) (G.c f144) f892
  have f923 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R u) := G.gpp f921 (G.c f211) (G.c f217) (G.d f86) (G.d f89)
  have f925 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R v)) := G.rotP rfl rfl rfl f90
  have f928 : G.Pos (G.R a) (G.R u) (G.R (G.R u)) := G.gpq (G.c f284) (G.d f921) f365 f86 f92
  have f934 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f94
  have f935 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R b) := G.gpq f907 (G.c f94) (G.c f77) (G.c f437) (G.c f746)
  have f938 : G.Pos (G.R b) (G.R d) a := G.gpq f94 (G.d f903) (G.d f890) f127 f77
  have f939 : G.Pos (G.R b) (G.R d) u := G.gpq f94 (G.d f68) f897 f938 (G.d f890)
  have f943 : G.Pos (G.R b) (G.R d) w := G.gpq f94 (G.d f70) f899 f938 (G.d f890)
  have f954 : G.Pos (G.R d) a (G.R e) := G.gpn (G.d f676) (G.c f938) (G.c f679) (G.d f894) (G.d f94)
  have f955 : G.Pos (G.R d) a (G.R f) := G.gpn (G.d f721) (G.c f938) (G.c f725) (G.d f894) (G.d f94)
  have f960 : G.Pos (G.R d) (G.R (G.R u)) u := G.gpm f438 (G.d f440) f437 (G.c f939) (G.d f94)
  have f964 : G.Pos (G.R d) u (G.R f) := G.gpn (G.d f721) (G.c f939) (G.c f725) f438 (G.d f94)
  have f977 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp (G.d f96) (G.d f902) (G.c hab.t1) f912 f99
  have f979 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f99) (G.c f903) (G.c f902) (G.d f253) (G.d f14)
  have f982 : G.Pos a u (G.R (G.R b)) := G.gpq cu.c1 f979 (G.c f902) f192 (G.d f99)
  have f983 : G.Pos a v (G.R (G.R b)) := G.gpq cv.c1 f979 (G.c f902) luv.u1 (G.d f99)
  have f984 : G.Pos a w (G.R (G.R b)) := G.gpq cw.c1 f979 (G.c f902) luw.u1 (G.d f99)
  have f985 : G.Pos a d (G.R (G.R b)) := G.gpq (G.d f53) f979 (G.c f902) lud.u1 (G.d f99)
  have f986 : G.Pos a e (G.R (G.R b)) := G.gpq (G.d f54) f979 (G.c f902) lue.u1 (G.d f99)
  have f987 : G.Pos a f (G.R (G.R b)) := G.gpq (G.d f55) f979 (G.c f902) luf.u1 (G.d f99)
  have f993 : G.Pos (G.R u) (G.R (G.R b)) u := G.gpp (G.c f979) (G.c f111) (G.c f912) (G.d f192) (G.c f99)
  have f996 : G.Pos (G.R u) (G.R (G.R b)) d := G.gpp (G.c f979) (G.c rud.v0) (G.c f912) (G.d lud.u1) (G.c f99)
  have f1004 : G.Pos a (G.R v) (G.R (G.R b)) := G.gpq (G.d f100) (G.c f903) (G.c f902) (G.d f255) (G.d f14)
  have f1008 : G.Pos (G.R v) (G.R (G.R b)) v := G.gpp (G.c f1004) (G.c f113) (G.c f913) (G.c f20) (G.c f100)
  have f1018 : G.Pos a (G.R w) (G.R (G.R b)) := G.gpq (G.d f101) (G.c f903) (G.c f902) (G.d f387) (G.d f14)
  have f1023 : G.Pos (G.R w) (G.R (G.R b)) w := G.gpp (G.c f1018) (G.c f115) (G.c f914) (G.c f24) (G.c f101)
  have f1036 : G.Pos u (G.R a) (G.R (G.R b)) := G.gpq (G.c f61) (G.d f993) (G.d cu.c3) (G.d f172) (G.d f111)
  have f1041 : G.Pos u d (G.R (G.R b)) := G.gpq rud.u0 (G.d f993) (G.d cu.c3) qud.t1 (G.d f111)
  have f1043 : G.Pos u f (G.R (G.R b)) := G.gpq ruf.u0 (G.d f993) (G.d cu.c3) quf.t1 (G.d f111)
  have f1049 : G.Pos v (G.R a) (G.R (G.R b)) := G.gpq (G.c f62) (G.d f1008) (G.d cv.c3) f21 (G.d f113)
  have f1056 : G.Pos w (G.R a) (G.R (G.R b)) := G.gpq (G.c f63) (G.d f1023) (G.d cw.c3) f26 (G.d f115)
  have f1060 : G.Pos d (G.R (G.R b)) e := G.gpm rde.v0 (G.d f996) (G.d f825) (G.d bude.v0) f122
  have f1062 : G.Pos (G.R a) (G.R (G.R b)) d := G.gpq (G.d f855) (G.c lud.v0) (G.c f125) (G.c f1036) f176
  have f1066 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f127
  have f1067 : G.Pos (G.R b) (G.R (G.R b)) u := G.gpq f127 (G.d f68) f939 (G.d f903) f938
  have f1070 : G.Pos (G.R b) (G.R e) a := G.gpq f679 (G.d f903) f938 f158 f127
  have f1071 : G.Pos (G.R b) (G.R f) a := G.gpq f725 (G.d f903) f938 f187 f127
  have f1073 : G.Pos (G.R b) (G.R f) u := G.gpq f725 f1067 f939 f187 f127
  have f1078 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f903 (G.d f746) (G.c f885) (G.d f127) (G.d f77)
  have f1079 : G.Pos (G.R (G.R b)) b (G.R d) := G.gpq f902 (G.d f127) f1078 (G.c f821) f903
  have f1083 : G.Pos (G.R (G.R b)) a (G.R e) := G.gpp f903 (G.c f682) f1078 (G.d f158) (G.d f127)
  have f1084 : G.Pos (G.R (G.R b)) a (G.R f) := G.gpp f903 (G.c f727) f1078 (G.d f187) (G.d f127)
  have f1090 : G.Pos (G.R (G.R b)) (G.R f) (G.R (G.R u)) := G.gpq (G.d f187) (G.d f749) f911 (G.c f727) (G.d f127)
  have f1103 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f143
  have f1104 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f1103 (G.d f143) (G.c f844) (G.c f144) f894
  have f1105 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R u) := G.gpp f1104 (G.d f314) (G.c f844) (G.d f86) (G.d f143)
  have f1106 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R v) := G.gpp f1104 (G.d f320) (G.c f844) (G.d f89) (G.d f143)
  have f1112 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq cd.d3 (G.c f1083) f985 (G.d f171) (G.d f145)
  have f1113 : G.Pos a d (G.R (G.R a)) := G.gpp (G.d f145) (G.d f885) f985 (G.c f895) (G.c f1083)
  have f1114 : G.Pos a u (G.R (G.R a)) := G.gpq lud.u0 (G.c f895) f1113 f196 (G.d f145)
  have f1115 : G.Pos a (G.R e) (G.R (G.R u)) := G.gpq (G.d f145) (G.d f910) lud.u2 (G.c f895) f1113
  have f1116 : G.Pos a v (G.R (G.R a)) := G.gpq lvd.u0 (G.c f895) f1113 f199 (G.d f145)
  have f1118 : G.Pos a w (G.R (G.R a)) := G.gpq lwd.u0 (G.c f895) f1113 f201 (G.d f145)
  have f1120 : G.Pos a u (G.R (G.R u)) := G.gpq lud.u0 f1115 lud.u2 f196 (G.d f145)
  have f1121 : G.Pos a (G.R u) (G.R (G.R u)) := G.gpq lud.u1 f1115 lud.u2 (G.d f332) (G.d f145)
  have f1122 : G.Pos (G.R e) a (G.R f) := G.gpp (G.c f145) (G.c f769) (G.c f1070) (G.d bdef.v1) (G.d rde.v1)
  have f1123 : G.Pos (G.R e) (G.R (G.R u)) u := G.gpp (G.c f1115) (G.d f231) (G.c f456) (G.d f196) (G.c f145)
  have f1132 : G.Pos a (G.R f) (G.R (G.R u)) := G.gpq (G.d f146) (G.d f910) lud.u2 (G.c f896) f1113
  have f1135 : G.Pos (G.R f) (G.R (G.R u)) u := G.gpp (G.c f1132) (G.d f232) (G.c f458) (G.c f363) (G.c f146)
  have f1141 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f147
  have f1148 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f158
  have f1150 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f163
  have f1151 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R a) := G.gpp f1150 (G.d f163) (G.c f707) (G.c f144) f895
  have f1152 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R u) := G.gpp f1151 (G.d f334) (G.c f707) (G.d f86) (G.d f163)
  have f1153 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R v) := G.gpp f1151 (G.d f340) (G.c f707) (G.d f89) (G.d f163)
  have f1157 : G.Pos (G.R (G.R a)) (G.R (G.R b)) u := G.gpp f885 (G.c f164) f873 (G.d f1114) (G.c f144)
  have f1158 : G.Pos (G.R (G.R a)) (G.R (G.R u)) u := G.gpp f910 (G.c f164) f921 (G.d f1114) (G.c f144)
  have f1161 : G.Pos (G.R (G.R a)) (G.R (G.R d)) u := G.gpp f1103 (G.c f164) f1104 (G.d f1114) (G.c f144)
  have f1162 : G.Pos (G.R (G.R a)) (G.R (G.R e)) u := G.gpp f1150 (G.c f164) f1151 (G.d f1114) (G.c f144)
  have f1163 : G.Pos u (G.R a) (G.R (G.R u)) := G.gpp (G.d f164) (G.c f1120) (G.c cu.c2) (G.d f1158) (G.c f1114)
  have f1164 : G.Pos u b (G.R (G.R a)) := G.gpp (G.c f61) (G.d f1157) (G.d cu.c3) (G.d f164) f1036
  have f1165 : G.Pos u v (G.R (G.R a)) := G.gpq ruv.u0 (G.d f164) f1164 (G.d luv.v0) (G.c f61)
  have f1166 : G.Pos u w (G.R (G.R a)) := G.gpq ruw.u0 (G.d f164) f1164 (G.d luw.v0) (G.c f61)
  have f1167 : G.Pos u d (G.R (G.R a)) := G.gpq rud.u0 (G.d f164) f1164 (G.d lud.v0) (G.c f61)
  have f1168 : G.Pos u (G.R a) (G.R (G.R d)) := G.gpq (G.c f61) (G.d f1161) rud.u2 (G.d f164) f1164
  have f1170 : G.Pos u (G.R a) (G.R (G.R e)) := G.gpq (G.c f61) (G.d f1162) rue.u2 (G.d f164) f1164
  have f1171 : G.Pos u f (G.R (G.R a)) := G.gpq ruf.u0 (G.d f164) f1164 (G.d luf.v0) (G.c f61)
  have f1172 : G.Pos u (G.R b) (G.R (G.R d)) := G.gpq (G.d f74) (G.d f1161) f1168 (G.d f897) (G.d f164)
  have f1173 : G.Pos u (G.R b) (G.R (G.R e)) := G.gpq (G.d f74) (G.d f1162) f1170 (G.d f897) (G.d f164)
  have f1174 : G.Pos u (G.R u) (G.R (G.R d)) := G.gpq (G.d f172) (G.d f1161) f1168 f901 (G.d f164)
  have f1176 : G.Pos u (G.R v) (G.R (G.R u)) := G.gpq (G.d f173) (G.d f1158) f1163 (G.d f224) (G.d f164)
  have f1182 : G.Pos u (G.R d) (G.R (G.R d)) := G.gpq (G.d f175) (G.d f1161) f1168 (G.d f438) (G.d f164)
  have f1183 : G.Pos u (G.R d) (G.R (G.R e)) := G.gpq (G.d f175) (G.d f1162) f1170 (G.d f438) (G.d f164)
  have f1186 : G.Pos u (G.R e) (G.R (G.R e)) := G.gpq (G.d f176) (G.d f1162) f1170 (G.d f474) (G.d f164)
  have f1192 : G.Pos (G.R a) (G.R (G.R e)) v := G.gpq (G.d f1151) (G.c luv.v0) f166 (G.c f1170) f164
  have f1196 : G.Pos (G.R a) (G.R (G.R e)) w := G.gpq (G.d f1151) (G.c lvw.v0) f168 f1192 f166
  have f1201 : G.Pos (G.R (G.R a)) (G.R (G.R b)) v := G.gpp f885 (G.c f166) f873 (G.d f1116) (G.c f144)
  have f1206 : G.Pos (G.R (G.R a)) (G.R (G.R e)) v := G.gpp f1150 (G.c f166) f1151 (G.d f1116) (G.c f144)
  have f1207 : G.Pos v b (G.R (G.R a)) := G.gpp (G.c f62) (G.d f1201) (G.d cv.c3) (G.d f166) f1049
  have f1208 : G.Pos v w (G.R (G.R a)) := G.gpq rvw.u0 (G.d f166) f1207 (G.d lvw.v0) (G.c f62)
  have f1209 : G.Pos v d (G.R (G.R a)) := G.gpq rvd.u0 (G.d f166) f1207 (G.d lvd.v0) (G.c f62)
  have f1211 : G.Pos v f (G.R (G.R a)) := G.gpq rvf.u0 (G.d f166) f1207 (G.d lvf.v0) (G.c f62)
  have f1213 : G.Pos v (G.R b) (G.R (G.R e)) := G.gpq (G.d f75) (G.d f1206) (G.d f1192) (G.d f898) (G.d f166)
  have f1226 : G.Pos (G.R (G.R a)) (G.R (G.R b)) w := G.gpp f885 (G.c f168) f873 (G.d f1118) (G.c f144)
  have f1231 : G.Pos (G.R (G.R a)) (G.R (G.R e)) w := G.gpp f1150 (G.c f168) f1151 (G.d f1118) (G.c f144)
  have f1232 : G.Pos w b (G.R (G.R a)) := G.gpp (G.c f63) (G.d f1226) (G.d cw.c3) (G.d f168) f1056
  have f1233 : G.Pos w d (G.R (G.R a)) := G.gpq rwd.u0 (G.d f168) f1232 (G.d lwd.v0) (G.c f63)
  have f1235 : G.Pos w f (G.R (G.R a)) := G.gpq rwf.u0 (G.d f168) f1232 (G.d lwf.v0) (G.c f63)
  have f1237 : G.Pos w (G.R b) (G.R (G.R e)) := G.gpq (G.d f76) (G.d f1231) (G.d f1196) (G.d f899) (G.d f168)
  have f1262 : G.Pos (G.R d) (G.R (G.R d)) b := G.gpp (G.c f1182) (G.d f102) f840 (G.d rud.u1) (G.c f175)
  have f1263 : G.Pos (G.R d) (G.R (G.R e)) b := G.gpp (G.c f1183) (G.d f102) f745 (G.d rud.u1) (G.c f175)
  have f1266 : G.Pos (G.R d) (G.R (G.R f)) u := G.gpp f743 (G.c f175) f849 (G.c f1182) f840
  have f1276 : G.Pos (G.R e) (G.R (G.R f)) u := G.gpp f781 (G.c f176) f782 (G.c f1186) f706
  have f1278 : G.Pos (G.R d) (G.R (G.R f)) v := G.gpp f1266 (G.c f178) f849 (G.d f208) (G.c f175)
  have f1279 : G.Pos (G.R d) (G.R (G.R f)) w := G.gpp f1278 (G.c f180) f849 (G.d f234) (G.c f178)
  have f1280 : G.Pos (G.R e) (G.R (G.R f)) v := G.gpp f1276 (G.c f179) f782 (G.d f209) (G.c f176)
  have f1281 : G.Pos (G.R e) (G.R (G.R f)) w := G.gpp f1280 (G.c f181) f782 (G.d f235) (G.c f179)
  have f1282 : G.Pos w (G.R a) (G.R (G.R f)) := G.gpq (G.c f63) (G.d f1279) rwf.u2 (G.d f180) rwd.u1
  have f1283 : G.Pos w (G.R b) (G.R (G.R f)) := G.gpq (G.d f76) (G.d f1279) f1282 (G.d f943) (G.d f180)
  have f1290 : G.Pos (G.R a) (G.R (G.R f)) e := G.gpq (G.d f782) (G.c lwe.v0) (G.c f41) (G.c f1282) f181
  have f1292 : G.Pos (G.R e) (G.R (G.R f)) b := G.gpp f1281 (G.d f103) f782 (G.d rwe.u1) (G.c f181)
  have f1293 : G.Pos a e (G.R (G.R a)) := G.gpp (G.d f182) (G.d f885) f986 (G.c f896) (G.c f1084)
  have f1294 : G.Pos a (G.R f) (G.R (G.R d)) := G.gpq (G.d f182) (G.d f1103) lde.u2 (G.c f896) f1293
  have f1295 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq f72 f1294 lde.u2 (G.d f1071) (G.d f182)
  have f1296 : G.Pos a u (G.R (G.R d)) := G.gpq lue.u0 f1294 lde.u2 (G.d f363) (G.d f182)
  have f1297 : G.Pos a (G.R u) (G.R (G.R d)) := G.gpq lue.u1 f1294 lde.u2 (G.d f352) (G.d f182)
  have f1298 : G.Pos a v (G.R (G.R d)) := G.gpq lve.u0 f1294 lde.u2 (G.d f213) (G.d f182)
  have f1300 : G.Pos a w (G.R (G.R d)) := G.gpq lwe.u0 f1294 lde.u2 (G.d f364) (G.d f182)
  have f1302 : G.Pos a d (G.R (G.R d)) := G.gpq lde.u0 f1294 lde.u2 (G.d f146) (G.d f182)
  have f1307 : G.Pos (G.R (G.R b)) a (G.R (G.R f)) := G.rotP rfl (G.cube a).symm rfl f183
  have f1308 : G.Pos (G.R (G.R a)) a f := G.gpp (G.d f1114) (G.d f184) f891 (G.d f1171) (G.d f901)
  have f1312 : G.Pos (G.R (G.R a)) (G.R (G.R d)) f := G.gpp f1103 (G.d f184) f1105 f1308 f891
  have f1313 : G.Pos (G.R (G.R a)) (G.R (G.R e)) f := G.gpp f1150 (G.d f184) f1152 f1308 f891
  have f1314 : G.Pos (G.R (G.R a)) (G.R (G.R b)) f := G.gpp f1157 (G.d f184) f874 (G.d f1171) (G.d f901)
  have f1327 : G.Pos f (G.R (G.R d)) b := G.gpm (G.c f129) budf.v2 (G.d f1312) (G.d ruf.v0) f184
  have f1328 : G.Pos f (G.R (G.R e)) b := G.gpm (G.c f129) buef.v2 (G.d f1313) (G.d ruf.v0) f184
  have f1329 : G.Pos f (G.R b) (G.R (G.R d)) := G.gpq (G.c f134) (G.d f1312) budf.v2 (G.d f132) f184
  have f1330 : G.Pos f (G.R b) (G.R (G.R e)) := G.gpq (G.c f134) (G.d f1313) buef.v2 (G.d f132) f184
  have f1334 : G.Pos (G.R (G.R b)) (G.R (G.R f)) b := G.rotP rfl rfl (G.cube b).symm f187
  have f1335 : G.Pos (G.R b) (G.R (G.R d)) b := G.gpp (G.c f1172) (G.d cf.d2) (G.c f1329) (G.c f882) (G.c f188)
  have f1336 : G.Pos (G.R b) (G.R (G.R e)) b := G.gpp (G.c f1173) (G.d cf.d2) (G.c f1330) (G.c f882) (G.c f188)
  have f1337 : G.Pos u (G.R (G.R e)) a := G.gpm (G.c f68) buef.u2 f1173 (G.d luf.u0) (G.d f188)
  have f1343 : G.Pos u d (G.R (G.R e)) := G.gpq budf.u0 f1173 buef.u2 (G.d f139) (G.d f188)
  have f1344 : G.Pos u e (G.R (G.R e)) := G.gpq buef.u0 f1173 buef.u2 (G.d f159) (G.d f188)
  have f1345 : G.Pos v (G.R (G.R e)) a := G.gpm (G.c f69) bvef.u2 f1213 (G.d lvf.u0) (G.d f189)
  have f1351 : G.Pos (G.R b) (G.R (G.R f)) f := G.gpp (G.c f1283) (G.c f60) f733 (G.c f190) (G.c f76)
  have f1352 : G.Pos (G.R b) (G.R (G.R f)) b := G.gpp (G.c f1283) (G.d cf.d2) f1351 (G.c f884) (G.c f190)
  have f1353 : G.Pos w (G.R (G.R e)) a := G.gpm (G.c f70) bwef.u2 f1237 (G.d lwf.u0) (G.d f190)
  have f1354 : G.Pos w f (G.R (G.R f)) := G.gpq rwf.u0 f1283 rwf.u2 (G.d f190) (G.d f884)
  have f1362 : G.Pos f (G.R (G.R f)) a := G.gpq (G.d f1351) (G.c lwf.u0) (G.c f73) (G.c f1354) f190
  have f1369 : G.Pos f d (G.R (G.R f)) := G.gpp (G.d rdf.v0) (G.c f1354) (G.c bwdf.u0) (G.d f1351) f190
  have f1371 : G.Pos (G.R (G.R a)) (G.R (G.R f)) a := G.rotP rfl rfl (G.cube a).symm f191
  have f1372 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R a) := G.gpp f1371 (G.d f191) (G.c f764) (G.c f144) f896
  have f1374 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R v) := G.gpp f1372 (G.d f360) (G.c f764) (G.d f89) (G.d f191)
  have f1376 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpq cu.c2 f1297 f1296 (G.d f165) f192
  have f1380 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq f195 (G.d f1103) f1296 (G.c f894) f1114
  have f1381 : G.Pos a (G.R d) (G.R (G.R e)) := G.gpq f195 (G.d f1150) (G.d f1337) (G.c f894) f1114
  have f1382 : G.Pos a (G.R b) (G.R (G.R e)) := G.gpq f68 f1381 (G.d f1337) (G.d f938) f195
  have f1383 : G.Pos a (G.R e) (G.R (G.R d)) := G.gpq f196 f1380 f1296 (G.c f954) f195
  have f1384 : G.Pos a (G.R e) (G.R (G.R e)) := G.gpq f196 f1381 (G.d f1337) (G.c f954) f195
  have f1385 : G.Pos a (G.R f) (G.R (G.R e)) := G.gpq (G.d f363) f1381 (G.d f1337) (G.c f955) f195
  have f1386 : G.Pos u (G.R (G.R f)) a := G.gpm (G.c f195) ruf.u2 (G.d f1266) (G.d cu.c1) rud.u1
  have f1387 : G.Pos u (G.R b) (G.R (G.R f)) := G.gpp (G.d f939) f1386 (G.c f68) (G.d f1266) (G.c f195)
  have f1391 : G.Pos u (G.R f) (G.R (G.R f)) := G.gpp (G.c f964) f1386 f363 (G.d f1266) (G.c f195)
  have f1392 : G.Pos (G.R d) (G.R (G.R f)) a := G.gpp f743 (G.d f195) f1266 (G.c f1380) (G.c f1182)
  have f1393 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpq cu.c2 f1384 (G.d f1337) (G.d f171) f196
  have f1394 : G.Pos a (G.R e) (G.R (G.R f)) := G.gpq f196 (G.d f1371) (G.d f1386) (G.c f895) f1114
  have f1395 : G.Pos a (G.R b) (G.R (G.R f)) := G.gpq f68 f1394 (G.d f1386) (G.d f1070) f196
  have f1398 : G.Pos a (G.R w) (G.R (G.R f)) := G.gpq f194 f1394 (G.d f1386) (G.d f420) f196
  have f1399 : G.Pos a (G.R f) (G.R (G.R f)) := G.gpq (G.d f363) f1394 (G.d f1386) (G.c f1122) f196
  have f1400 : G.Pos u (G.R a) (G.R (G.R f)) := G.gpp (G.d f176) f1386 (G.c cu.c2) (G.d f1276) (G.c f196)
  have f1401 : G.Pos a v (G.R (G.R f)) := G.gpq cv.c1 f1398 (G.d f85) f197 (G.d f101)
  have f1403 : G.Pos a (G.R a) (G.R (G.R f)) := G.gpq cv.c2 (G.d f1392) f1401 (G.d f170) f198
  have f1409 : G.Pos a w (G.R (G.R f)) := G.gpq cw.c1 (G.d f1392) (G.d f85) f200 (G.d f81)
  have f1410 : G.Pos (G.R f) (G.R (G.R e)) b := G.gpp (G.c f1385) (G.d f105) f718 (G.c f84) (G.c f202)
  have f1413 : G.Pos (G.R f) (G.R (G.R e)) e := G.gpp (G.c f1385) (G.c f150) f718 (G.c f182) (G.c f202)
  have f1414 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R (G.R u)) := G.rotP rfl rfl rfl f206
  have f1428 : G.Pos (G.R (G.R a)) (G.R (G.R u)) b := G.gpp f1158 (G.d f109) (G.c f217) (G.d f1164) (G.c f224)
  have f1430 : G.Pos (G.R (G.R u)) (G.R (G.R v)) b := G.gpn (G.c f1428) (G.c f263) (G.c f267) (G.d f1414) (G.d f217)
  have f1431 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R v) := G.gpn (G.d f217) (G.d f911) (G.c f240) (G.d f907) (G.c f935)
  have f1432 : G.Pos (G.R (G.R u)) (G.R (G.R b)) u := G.gpn (G.c f1158) f1431 (G.d f1176) (G.d f907) (G.d f217)
  have f1440 : G.Pos (G.R (G.R u)) (G.R (G.R v)) u := G.gpn (G.c f1158) (G.c f263) (G.d f1176) (G.d f1414) (G.d f217)
  have f1450 : G.Pos (G.R (G.R a)) a b := G.gpp (G.d f1114) (G.d f109) f892 (G.d f1164) (G.c f224)
  have f1451 : G.Pos (G.R (G.R a)) (G.R (G.R f)) u := G.gpp f1371 (G.c f224) f1374 (G.d f1114) f892
  have f1452 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f1157 (G.d f109) f875 (G.d f1164) (G.c f224)
  have f1454 : G.Pos (G.R (G.R a)) (G.R (G.R d)) b := G.gpp f1161 (G.d f109) f1106 (G.d f1164) (G.c f224)
  have f1455 : G.Pos (G.R (G.R a)) (G.R (G.R e)) b := G.gpp f1162 (G.d f109) f1153 (G.d f1164) (G.c f224)
  have f1456 : G.Pos (G.R (G.R a)) (G.R (G.R f)) b := G.gpp f1451 (G.d f109) f1374 (G.d f1164) (G.c f224)
  have f1462 : G.Pos b (G.R (G.R u)) a := G.gpq (G.d f225) f258 (G.c hab.t1) (G.d f1430) f259
  have f1469 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl f227
  have f1472 : G.Pos u d (G.R (G.R f)) := G.gpq rud.u0 (G.d f1276) ruf.u2 f231 rue.u1
  have f1473 : G.Pos d (G.R (G.R e)) a := G.gpq (G.d f696) (G.c lud.u0) f145 (G.c f1343) (G.c f231)
  have f1474 : G.Pos d (G.R (G.R f)) a := G.gpq (G.d f791) (G.c lud.u0) f145 (G.c f1472) (G.c f231)
  have f1480 : G.Pos u e (G.R (G.R f)) := G.gpq rue.u0 f1391 ruf.u2 f233 ruf.u1
  have f1481 : G.Pos e (G.R (G.R e)) a := G.gpq (G.d f1413) (G.c lue.u0) f182 (G.c f1344) (G.c f233)
  have f1482 : G.Pos e (G.R (G.R f)) a := G.gpq (G.d f740) (G.c lue.u0) f182 (G.c f1480) (G.c f233)
  have f1495 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R b)) := G.gpm (G.c f1066) (G.d f1376) (G.d f244) (G.d f934) (G.c f242)
  have f1497 : G.Pos (G.R (G.R d)) (G.R b) (G.R (G.R b)) := G.gpm (G.c f1066) (G.d f1295) (G.c f1335) (G.d f934) (G.c f242)
  have f1498 : G.Pos (G.R (G.R d)) (G.R u) (G.R (G.R b)) := G.gpm (G.c f1066) (G.d f1297) (G.d rud.v2) (G.d f934) (G.c f242)
  have f1504 : G.Pos (G.R (G.R d)) f (G.R (G.R b)) := G.gpm (G.c f1066) (G.d ldf.u2) (G.c f1327) (G.d f934) (G.c f242)
  have f1518 : G.Pos (G.R (G.R v)) (G.R (G.R b)) b := G.gpn (G.c f1430) (G.d f925) (G.c f867) (G.d f1469) (G.d f252)
  have f1529 : G.Pos b (G.R (G.R v)) (G.R (G.R e)) := G.gpp (G.d f1518) f83 f258 (G.d f1148) (G.d f902)
  have f1530 : G.Pos b (G.R (G.R v)) (G.R (G.R f)) := G.gpp (G.d f1518) f85 f258 (G.d f1334) (G.d f902)
  have f1534 : G.Pos b (G.R (G.R u)) (G.R (G.R e)) := G.gpp (G.d f1430) f83 f1462 f1529 f258
  have f1535 : G.Pos b (G.R (G.R u)) (G.R (G.R f)) := G.gpp (G.d f1430) f85 f1462 f1530 f258
  have f1612 : G.Pos (G.R (G.R u)) (G.R (G.R d)) (G.R (G.R v)) := G.rotP rfl rfl rfl f299
  have f1623 : G.Pos (G.R (G.R u)) (G.R (G.R d)) u := G.gpp f1612 (G.c f960) (G.c f451) f1440 (G.c f311)
  have f1631 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R v)) := G.rotP rfl rfl rfl f323
  have f1636 : G.Pos (G.R (G.R u)) (G.R (G.R e)) u := G.gpp f1631 (G.c f1123) (G.c f487) f1440 (G.c f331)
  have f1644 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R v)) := G.rotP rfl rfl rfl f343
  have f1649 : G.Pos (G.R (G.R u)) (G.R (G.R f)) u := G.gpp f1644 (G.c f1135) (G.c f512) f1440 (G.c f351)
  have f1723 : G.Pos (G.R (G.R b)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f440
  have f1725 : G.Pos (G.R b) (G.R f) (G.R (G.R d)) := G.gpp f187 (G.c f441) (G.c f502) (G.c f1497) f822
  have f1729 : G.Pos (G.R (G.R e)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f462
  have f1732 : G.Pos (G.R (G.R f)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f468
  have f1733 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl f475
  have f1734 : G.Pos (G.R (G.R b)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f476
  have f1739 : G.Pos (G.R (G.R f)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f495
  have f1740 : G.Pos (G.R (G.R e)) (G.R f) (G.R (G.R b)) := G.gpq (G.c f1410) (G.d f1733) (G.c f1148) (G.d f498) (G.d f1534)
  have f1741 : G.Pos (G.R f) (G.R (G.R e)) (G.R b) := G.gpm (G.c f187) f498 (G.c f1740) (G.d f503) (G.c f1090)
  have f1742 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl f502
  have f1743 : G.Pos (G.R (G.R b)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f503
  have f1744 : G.Pos (G.R (G.R f)) (G.R b) (G.R (G.R b)) := G.gpq (G.c f1352) (G.d f1742) (G.c f1334) (G.d f508) (G.d f1535)
  have f1756 : G.Pos (G.R (G.R b)) v (G.R (G.R d)) := G.rotP rfl (G.cube v).symm rfl f562
  have f1763 : G.Pos (G.R (G.R b)) v (G.R (G.R e)) := G.rotP rfl (G.cube v).symm rfl f589
  have f1769 : G.Pos (G.R b) (G.R f) (G.R (G.R f)) := G.gpp f187 (G.c f610) (G.c f607) (G.c f1744) f823
  have f1770 : G.Pos (G.R (G.R b)) v (G.R (G.R f)) := G.rotP rfl (G.cube v).symm rfl f608
  have f1773 : G.Pos (G.R (G.R b)) w (G.R (G.R d)) := G.rotP rfl (G.cube w).symm rfl f619
  have f1783 : G.Pos (G.R (G.R b)) w (G.R (G.R e)) := G.rotP rfl (G.cube w).symm rfl f652
  have f1785 : G.Pos (G.R (G.R b)) w (G.R (G.R f)) := G.rotP rfl (G.cube w).symm rfl f667
  have f1787 : G.Pos (G.R (G.R e)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f676
  have f1788 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f679
  have f1789 : G.Pos (G.R (G.R d)) b (G.R (G.R e)) := G.rotP rfl (G.cube b).symm rfl f682
  have f1790 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R b) := G.gpp (G.d f1789) (G.d f686) (G.c f700) (G.c f1336) (G.c f1263)
  have f1794 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R a) := G.gpp f1148 (G.c f744) (G.c f687) (G.d f977) f1079
  have f1795 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R u) := G.gpp f1794 (G.c f748) (G.c f687) (G.d f886) (G.c f744)
  have f1798 : G.Pos (G.R (G.R b)) (G.R (G.R e)) f := G.gpp f1148 (G.c f732) (G.c f687) (G.d f917) f1079
  have f1801 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R a) := G.gpn (G.c f1794) (G.c f700) (G.c f745) (G.d f1788) (G.d f687)
  have f1802 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R u) := G.gpn (G.c f1795) (G.c f700) (G.c f754) (G.d f1788) (G.d f687)
  have f1809 : G.Pos (G.R (G.R b)) (G.R (G.R f)) e := G.gpp f1334 (G.c f690) (G.c f729) (G.d f916) f1079
  have f1811 : G.Pos (G.R (G.R b)) (G.R (G.R f)) d := G.gpp f1809 (G.c f703) (G.c f729) (G.c f1060) (G.c f690)
  have f1816 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R a) := G.gpp f1811 (G.c f744) (G.c f729) (G.c f1062) (G.c f703)
  have f1818 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f711
  have f1819 : G.Pos (G.R (G.R f)) (G.R (G.R d)) e := G.rotP rfl rfl (G.cube e).symm f713
  have f1820 : G.Pos (G.R (G.R e)) (G.R (G.R f)) a := G.gpn (G.d f1381) (G.d f1739) (G.c f1337) (G.d f714) (G.d f1183)
  have f1821 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R a) := G.gpp f1819 (G.c f849) (G.c f743) (G.c f1290) (G.c f717)
  have f1822 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R b) := G.gpp f1819 (G.d f728) (G.c f743) (G.d ref.v2) (G.c f717)
  have f1829 : G.Pos (G.R (G.R f)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f721
  have f1830 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f725
  have f1831 : G.Pos (G.R (G.R d)) b (G.R (G.R f)) := G.rotP rfl (G.cube b).symm rfl f727
  have f1833 : G.Pos (G.R (G.R b)) (G.R (G.R f)) f := G.gpp f1334 (G.c f732) (G.c f729) (G.d f917) f1079
  have f1840 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f769
  have f1841 : G.Pos (G.R (G.R e)) b (G.R (G.R f)) := G.rotP rfl (G.cube b).symm rfl f771
  have f1842 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R b) := G.gpp (G.d f1841) (G.d f772) (G.c f781) (G.c f1352) (G.c f1292)
  have f1844 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R a) := G.gpn (G.c f1816) (G.c f781) (G.c f782) (G.d f1840) (G.d f773)
  have f1852 : G.Pos (G.R (G.R y)) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl f793
  have f1853 : G.Pos (G.R (G.R y)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f794
  have f1854 : G.Pos (G.R (G.R y)) y (G.R a) := G.rotP rfl (G.cube y).symm rfl f795
  have f1855 : G.Pos (G.R (G.R y)) y (G.R (G.R b)) := G.rotP rfl (G.cube y).symm rfl f796
  have f1856 : G.Pos (G.R (G.R y)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f797
  have f1857 : G.Pos (G.R (G.R y)) y (G.R b) := G.rotP rfl (G.cube y).symm rfl f798
  have f1858 : G.Pos (G.R (G.R y)) y (G.R (G.R u)) := G.rotP rfl (G.cube y).symm rfl f799
  have f1859 : G.Pos (G.R (G.R y)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f800
  have f1860 : G.Pos (G.R (G.R y)) y (G.R u) := G.rotP rfl (G.cube y).symm rfl f801
  have f1862 : G.Pos (G.R (G.R y)) y v := G.rotP rfl (G.cube y).symm (G.cube v).symm f803
  have f1865 : G.Pos (G.R (G.R y)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f806
  have f1867 : G.Pos (G.R (G.R y)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f808
  have f1868 : G.Pos (G.R (G.R y)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f809
  have f1869 : G.Pos (G.R (G.R y)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f810
  have f1870 : G.Pos (G.R (G.R y)) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl f811
  have f1871 : G.Pos (G.R (G.R y)) y e := G.rotP rfl (G.cube y).symm (G.cube e).symm f812
  have f1873 : G.Pos (G.R (G.R y)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f814
  have f1874 : G.Pos (G.R (G.R y)) y f := G.rotP rfl (G.cube y).symm (G.cube f).symm f815
  rcases G.gp ma (G.memR ma) my (rne01 na) (Dis.n00 disay) (Dis.n10 disay) with h | h
  · have h1876 := h
    have f1877 : G.Pos (G.R a) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl h1876
    have f1878 : G.Pos (G.R (G.R a)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f1877
    have g1879 : G.Pos a u y := by
      rcases G.gp ma mu my (Dis.n00 disau) (Dis.n00 disay) (Dis.n00 disuy) with h | h
      · exact h
      · exfalso
        have f12970 : G.Pos (G.R a) (G.R y) (G.R u) := G.rotP rfl rfl rfl h
        have f12971 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1114 (G.d f144) h cu.c2
        have f12972 : G.Pos a y b := G.gpn hab.t1 h cu.c1 h1876 cu.c2
        have f12975 : G.Pos a (G.R u) y := G.gpm h1876 f192 (G.d f165) h cu.c2
        have f12977 : G.Pos a y v := G.gpn cv.c2 h luv.u0 h1876 cu.c2
        have f12980 : G.Pos a y w := G.gpn cw.c2 h luw.u0 h1876 cu.c2
        have f12983 : G.Pos a y d := G.gpn cd.d3 h lud.u0 h1876 cu.c2
        have f13012 : G.Pos (G.R a) a (G.R y) := G.gpm f1877 f165 f144 f12970 f86
        have f13026 : G.Pos (G.R a) (G.R u) y := G.gpn (G.d ta.t1) f165 (G.c h1876) f12970 f13012
        have f13066 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f12971) ta.t2 (G.c f12972) ta.t0
        have f13073 : G.Pos b u y := G.gpq (G.c f1164) (G.d f12972) (G.c f13066) (G.c cu.c1) (G.d f1450)
        have f13075 : G.Pos b v y := G.gpq (G.c f1207) (G.d f12972) (G.c f13066) (G.c cv.c1) (G.d f1450)
        have f13077 : G.Pos b w y := G.gpq (G.c f1232) (G.d f12972) (G.c f13066) (G.c cw.c1) (G.d f1450)
        have f13124 : G.Pos (G.R u) y v := G.gpp (G.c f12975) (G.d luv.v1) (G.c f13026) (G.d luv.u1) (G.c f165)
        have f13126 : G.Pos (G.R u) y w := G.gpp (G.c f12975) (G.d luw.v1) (G.c f13026) (G.d luw.u1) (G.c f165)
        have f13128 : G.Pos (G.R u) y d := G.gpp (G.c f12975) (G.d lud.v1) (G.c f13026) (G.d lud.u1) (G.c f165)
        have f13135 : G.Pos y v (G.R a) := G.gpp (G.c f12977) (G.d f13026) (G.c f13124) (G.d h1876) (G.d f12975)
        have f13137 : G.Pos y w (G.R a) := G.gpp (G.c f12980) (G.d f13026) (G.c f13126) (G.d h1876) (G.d f12975)
        have f13139 : G.Pos y d (G.R a) := G.gpp (G.c f12983) (G.d f13026) (G.c f13128) (G.d h1876) (G.d f12975)
        have f13152 : G.Pos v u y := G.gpq luv.v0 (G.d f12977) (G.c f13135) (G.c luv.u0) (G.c cv.c2)
        have f13154 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.c f13135) (G.d f12977) (G.d lvw.v0) (G.c cv.c2)
        have f13156 : G.Pos v y d := G.gpm (G.d lvd.u0) (G.c f13135) (G.d f12977) (G.d lvd.v0) (G.c cv.c2)
        have f13163 : G.Pos y w u := G.gpp (G.c f13154) (G.c h) (G.c f12980) (G.d f13152) (G.c f12977)
        have f13164 : G.Pos y d u := G.gpp (G.c f13156) (G.c h) (G.c f12983) (G.d f13152) (G.c f12977)
        have f13185 : G.Pos w y d := G.gpm (G.d lwd.u0) (G.c f13137) (G.d f12980) (G.d lwd.v0) (G.c cw.c2)
        have f13207 : G.Pos d y b := G.gpm (G.c f53) (G.c f13139) (G.d f12983) (G.d cd.d1) (G.c cd.d3)
        exact G.no7 ma my mb md mw mv mu
          ⟨f12972, f12983, f12980, f12977, h, (G.d f53), cw.c1, cv.c1, cu.c1, lwd.u0, lvd.u0, lud.u0, lvw.u0, luw.u0, luv.u0, (G.c f13207), (G.d f13077), (G.d f13075), (G.d f13073), (G.c f13185), (G.c f13156), f13164, (G.c f13154), f13163, (G.d f13152), (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwd.u0), (G.c buwd.u0), (G.c buvd.u0), (G.c buvw.u0)⟩
    have f1880 : G.Pos (G.R a) (G.R u) (G.R y) := G.rotP rfl rfl rfl g1879
    have f1881 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1880
    have g1882 : G.Pos a v y := by
      rcases G.gp ma mv my (Dis.n00 disav) (Dis.n00 disay) (Dis.n00 disvy) with h | h
      · exact h
      · exfalso
        have f12402 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1116 (G.d f144) h cv.c2
        have f12403 : G.Pos a y b := G.gpn hab.t1 h cv.c1 h1876 cv.c2
        have f12405 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f983 f1112 h cv.c2
        have f12415 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f1298 f1376 h cv.c2
        have f12418 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 (G.d f1345) f1393 h cv.c2
        have f12421 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 f1401 f1403 h cv.c2
        have f12499 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f12402) ta.t2 (G.c f12403) ta.t0
        have f12504 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1452) (G.d f12403) (G.c f12499) (G.d f902) (G.d f1450)
        have f12511 : G.Pos b (G.R (G.R d)) y := G.gpq (G.d f1454) (G.d f12403) (G.c f12499) f242 (G.d f1450)
        have f12512 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1455) (G.d f12403) (G.c f12499) f83 (G.d f1450)
        have f12536 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f12405) (G.c cu.c3) (G.c f12504) (G.d f982) f902
        have f12537 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f12405) f1066 (G.c f12504) f934 f902
        have f12538 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f12405) f1148 (G.c f12504) f1141 f902
        have f12539 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f12405) f1334 (G.c f12504) f1307 f902
        have f12646 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f12415) (G.d rud.u2) (G.c f12511) (G.d f1296) (G.c f242)
        have f12647 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f12511) (G.d f1787) (G.c f12415) f1789 (G.c f242)
        have f12648 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f12511) (G.d f1829) (G.c f12415) f1831 (G.c f242)
        have f12660 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f12647) (G.d f12418) (G.c f12646) (G.d f12415)
        have f12661 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f12648) (G.d f12421) (G.c f12646) (G.d f12415)
        have f12672 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f12512) f1820 (G.c f12418) f1841 (G.c f83)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), f12415, (G.d f1820), (G.c f1141), f12418, (G.c f1307), f12421, f12405, (G.c f1729), (G.c f1732), (G.c f1723), (G.d f12646), (G.c f1739), (G.c f1734), (G.c f12660), (G.c f1743), (G.c f12661), (G.d f12536), (G.c f1818), (G.c f1788), f12647, (G.c f1830), f12648, (G.d f12537), (G.c f1840), f12672, (G.d f12538), (G.d f12539)⟩
    have g1885 : G.Pos a w y := by
      rcases G.gp ma mw my (Dis.n00 disaw) (Dis.n00 disay) (Dis.n00 diswy) with h | h
      · exact h
      · exfalso
        have f11842 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1118 (G.d f144) h cw.c2
        have f11843 : G.Pos a y b := G.gpn hab.t1 h cw.c1 h1876 cw.c2
        have f11845 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f984 f1112 h cw.c2
        have f11854 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f1300 f1376 h cw.c2
        have f11857 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 (G.d f1353) f1393 h cw.c2
        have f11860 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 f1409 f1403 h cw.c2
        have f11941 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f11842) ta.t2 (G.c f11843) ta.t0
        have f11945 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1452) (G.d f11843) (G.c f11941) (G.d f902) (G.d f1450)
        have f11952 : G.Pos b (G.R (G.R d)) y := G.gpq (G.d f1454) (G.d f11843) (G.c f11941) f242 (G.d f1450)
        have f11953 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1455) (G.d f11843) (G.c f11941) f83 (G.d f1450)
        have f11969 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f11845) (G.c cu.c3) (G.c f11945) (G.d f982) f902
        have f11971 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f11845) f1066 (G.c f11945) f934 f902
        have f11972 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f11845) f1148 (G.c f11945) f1141 f902
        have f11973 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f11845) f1334 (G.c f11945) f1307 f902
        have f12079 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f11854) (G.d rud.u2) (G.c f11952) (G.d f1296) (G.c f242)
        have f12081 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f11952) (G.d f1787) (G.c f11854) f1789 (G.c f242)
        have f12082 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f11952) (G.d f1829) (G.c f11854) f1831 (G.c f242)
        have f12094 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f12081) (G.d f11857) (G.c f12079) (G.d f11854)
        have f12095 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f12082) (G.d f11860) (G.c f12079) (G.d f11854)
        have f12108 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f11953) f1820 (G.c f11857) f1841 (G.c f83)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), f11854, (G.d f1820), (G.c f1141), f11857, (G.c f1307), f11860, f11845, (G.c f1729), (G.c f1732), (G.c f1723), (G.d f12079), (G.c f1739), (G.c f1734), (G.c f12094), (G.c f1743), (G.c f12095), (G.d f11969), (G.c f1818), (G.c f1788), f12081, (G.c f1830), f12082, (G.d f11971), (G.c f1840), f12108, (G.d f11972), (G.d f11973)⟩
    have g1888 : G.Pos a d y := by
      rcases G.gp ma md my (Dis.n00 disad) (Dis.n00 disay) (Dis.n00 disdy) with h | h
      · exact h
      · exfalso
        have f11297 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1113 (G.d f144) h cd.d3
        have f11298 : G.Pos a y b := G.gpn hab.t1 h (G.d f53) h1876 cd.d3
        have f11300 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f985 f1112 h cd.d3
        have f11308 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 f1302 f1376 h cd.d3
        have f11311 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 (G.d f1473) f1393 h cd.d3
        have f11314 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1474) f1403 h cd.d3
        have f11318 : G.Pos y d (G.R (G.R a)) := G.gpq td.t0 (G.d f11297) ta.t2 (G.c h) ta.t0
        have f11388 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f11297) (G.d f107) (G.d f11318) f1450 (G.d f1113)
        have f11422 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1452) (G.d f11298) (G.d f11388) (G.d f902) (G.d f1450)
        have f11423 : G.Pos b (G.R (G.R d)) y := G.gpq (G.d f1454) (G.d f11298) (G.d f11388) f242 (G.d f1450)
        have f11424 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1455) (G.d f11298) (G.d f11388) f83 (G.d f1450)
        have f11444 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f11300) (G.c cu.c3) (G.c f11422) (G.d f982) f902
        have f11447 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f11300) f1066 (G.c f11422) f934 f902
        have f11448 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f11300) f1148 (G.c f11422) f1141 f902
        have f11449 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f11300) f1334 (G.c f11422) f1307 f902
        have f11529 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f11308) (G.d rud.u2) (G.c f11423) (G.d f1296) (G.c f242)
        have f11532 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f11423) (G.d f1787) (G.c f11308) f1789 (G.c f242)
        have f11533 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f11423) (G.d f1829) (G.c f11308) f1831 (G.c f242)
        have f11543 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f11532) (G.d f11311) (G.c f11529) (G.d f11308)
        have f11544 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f11533) (G.d f11314) (G.c f11529) (G.d f11308)
        have f11562 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f11424) f1820 (G.c f11311) f1841 (G.c f83)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), f11308, (G.d f1820), (G.c f1141), f11311, (G.c f1307), f11314, f11300, (G.c f1729), (G.c f1732), (G.c f1723), (G.d f11529), (G.c f1739), (G.c f1734), (G.c f11543), (G.c f1743), (G.c f11544), (G.d f11444), (G.c f1818), (G.c f1788), f11532, (G.c f1830), f11533, (G.d f11447), (G.c f1840), f11562, (G.d f11448), (G.d f11449)⟩
    have f1889 : G.Pos (G.R a) (G.R d) (G.R y) := G.rotP rfl rfl rfl g1888
    have f1890 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1889
    have g1891 : G.Pos a (G.R (G.R y)) (G.R d) := by
      rcases G.gp ma (G.memR md) (G.memR (G.memR my)) (Dis.n01 disad) (Dis.n02 disay) (Dis.n12 disdy) with h | h
      · exfalso
        have f10751 : G.Pos (G.R a) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm h
        have f10752 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f170) (G.c f1878) (G.d f144) h (G.c f894)
        have f10759 : G.Pos a (G.R d) y := G.gpq (G.d f170) (G.d f1853) h1876 h f10752
        have f10761 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f885) (G.c f1078) (G.c f1878) (G.c f894)
        have f10769 : G.Pos a (G.R (G.R y)) (G.R (G.R d)) := G.gpq h (G.d f1103) f1380 (G.c f1878) (G.c f894)
        have f10771 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := G.gpq h (G.d f1150) f1381 (G.c f1878) (G.c f894)
        have f10773 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1371) (G.d f1392) (G.c f1878) (G.c f894)
        have f10774 : G.Pos a (G.R y) (G.R d) := G.gpn f10759 (G.d f795) h (G.d ta.t0) (G.d f1853)
        have f10775 : G.Pos (G.R d) (G.R a) (G.R (G.R y)) := G.gpm (G.d f808) (G.c f170) (G.c f1889) (G.c h) (G.d f10774)
        have f10788 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.c f1495) (G.c h1876) (G.c f1112) f10751 (G.c f1376)
        have f10789 : G.Pos (G.R a) y u := G.gpq f10751 (G.d cu.c2) (G.c f1168) (G.c h1876) (G.c f1376)
        have f10799 : G.Pos (G.R a) (G.R d) y := G.gpp (G.d f840) (G.c h1876) f170 f10751 (G.c f1376)
        have f10802 : G.Pos (G.R a) (G.R (G.R e)) y := G.gpp (G.d f1801) (G.c h1876) (G.c f1393) f10751 (G.c f1376)
        have f10805 : G.Pos (G.R a) (G.R (G.R f)) y := G.gpp (G.d f1821) (G.c h1876) (G.c f1403) f10751 (G.c f1376)
        have f10807 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f10775) f10751 (G.d f1854) (G.d f840) f10799
        have f10808 : G.Pos (G.R (G.R d)) y a := G.gpn (G.d f10769) (G.c f10751) (G.d f1376) (G.d f1867) (G.d f10807)
        have f10810 : G.Pos y u (G.R (G.R d)) := G.gpq (G.d g1879) (G.d f10751) (G.c f10808) (G.c f10789) (G.d h1876)
        have f10828 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f10775) (G.c f1112) (G.c f10752) (G.d f744) f170
        have f10924 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f10761) (G.c f10788) (G.d f1112) (G.d f1855) (G.d f10828)
        have f10991 : G.Pos a (G.R (G.R e)) y := G.gpq f10771 (G.d f10924) (G.d f1853) (G.c f1141) f10761
        have f10995 : G.Pos a (G.R (G.R f)) y := G.gpq f10773 (G.d f10924) (G.d f1853) (G.c f1307) f10761
        have f11144 : G.Pos (G.R (G.R b)) y u := G.gpp f10924 (G.d f1036) (G.c f10788) (G.d f982) (G.d f1112)
        have f11147 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f10924 (G.d f1495) (G.c f10788) f934 (G.d f1112)
        have f11148 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f10924 f1794 (G.c f10788) f1141 (G.d f1112)
        have f11149 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f10924 f1816 (G.c f10788) f1307 (G.d f1112)
        have f11150 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c f10789) (G.c f11148) (G.c f11144) (G.d f10802) (G.d f10788)
        have f11151 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c f10789) (G.c f11149) (G.c f11144) (G.d f10805) (G.d f10788)
        have f11183 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.c f10991) f1801 (G.c f10802) f1787 (G.d f1393)
        have f11184 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f10802) f1820 (G.c f10991) (G.c f1844) (G.d f1393)
        have f11185 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f10751) (G.d f11184) (G.d f10805) (G.c f11183) (G.d f10802)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), (G.d f10808), (G.d f1820), (G.c f1141), f10991, (G.c f1307), f10995, (G.d f10924), (G.c f1729), (G.c f1732), (G.c f1723), (G.c f10810), (G.c f1739), (G.c f1734), (G.c f11150), (G.c f1743), (G.c f11151), (G.d f11144), (G.c f1818), (G.c f1788), (G.d f11183), (G.c f1830), (G.c f11185), (G.d f11147), (G.c f1840), f11184, (G.d f11148), (G.d f11149)⟩
      · exact h
    have f1892 : G.Pos (G.R a) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl g1891
    have f1893 : G.Pos (G.R (G.R a)) (G.R y) d := G.rotP rfl rfl (G.cube d).symm f1892
    have g1894 : G.Pos a e y := by
      rcases G.gp ma me my (Dis.n00 disae) (Dis.n00 disay) (Dis.n00 disey) with h | h
      · exact h
      · exfalso
        have f10219 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1293 (G.d f144) h ce.d3
        have f10220 : G.Pos a y b := G.gpn hab.t1 h (G.d f54) h1876 ce.d3
        have f10222 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f986 f1112 h ce.d3
        have f10230 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 lde.u2 f1376 h ce.d3
        have f10232 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 (G.d f1481) f1393 h ce.d3
        have f10235 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1482) f1403 h ce.d3
        have f10239 : G.Pos y e (G.R (G.R a)) := G.gpq te.t0 (G.d f10219) ta.t2 (G.c h) ta.t0
        have f10309 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f10219) (G.d f128) (G.d f10239) f1450 (G.d f1293)
        have f10320 : G.Pos (G.R (G.R a)) y (G.R (G.R d)) := G.gpn f1890 (G.c f10219) f1103 (G.d f1852) f1878
        have f10330 : G.Pos y b (G.R (G.R d)) := G.gpp (G.c f10220) (G.c f10320) (G.c f10309) (G.d f10230) (G.d f10219)
        have f10338 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1452) (G.d f10220) (G.d f10309) (G.d f902) (G.d f1450)
        have f10339 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1455) (G.d f10220) (G.d f10309) f83 (G.d f1450)
        have f10359 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f10222) (G.c cu.c3) (G.c f10338) (G.d f982) f902
        have f10362 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f10222) f1066 (G.c f10338) f934 f902
        have f10363 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f10222) f1148 (G.c f10338) f1141 f902
        have f10364 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f10222) f1334 (G.c f10338) f1307 f902
        have f10453 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f10230) (G.d rud.u2) (G.d f10330) (G.d f1296) (G.c f242)
        have f10456 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f10330) (G.d f1787) (G.c f10230) f1789 (G.c f242)
        have f10457 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f10330) (G.d f1829) (G.c f10230) f1831 (G.c f242)
        have f10469 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f10456) (G.d f10232) (G.c f10453) (G.d f10230)
        have f10471 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f10457) (G.d f10235) (G.c f10453) (G.d f10230)
        have f10480 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f10339) f1820 (G.c f10232) f1841 (G.c f83)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), f10230, (G.d f1820), (G.c f1141), f10232, (G.c f1307), f10235, f10222, (G.c f1729), (G.c f1732), (G.c f1723), (G.d f10453), (G.c f1739), (G.c f1734), (G.c f10469), (G.c f1743), (G.c f10471), (G.d f10359), (G.c f1818), (G.c f1788), f10456, (G.c f1830), f10457, (G.d f10362), (G.c f1840), f10480, (G.d f10363), (G.d f10364)⟩
    have f1895 : G.Pos (G.R a) (G.R e) (G.R y) := G.rotP rfl rfl rfl g1894
    have f1896 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1895
    have g1897 : G.Pos a (G.R (G.R y)) (G.R e) := by
      rcases G.gp ma (G.memR me) (G.memR (G.memR my)) (Dis.n01 disae) (Dis.n02 disay) (Dis.n12 disey) with h | h
      · exfalso
        have f9646 : G.Pos (G.R a) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm h
        have f9647 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f171) (G.c f1878) (G.d f144) h (G.c f895)
        have f9653 : G.Pos a (G.R e) y := G.gpq (G.d f171) (G.d f1853) h1876 h f9647
        have f9655 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f885) (G.c f1083) (G.c f1878) (G.c f895)
        have f9665 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := G.gpq h (G.d f1150) f1384 (G.c f1878) (G.c f895)
        have f9667 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1371) f1394 (G.c f1878) (G.c f895)
        have f9668 : G.Pos a (G.R y) (G.R e) := G.gpn f9653 (G.d f795) h (G.d ta.t0) (G.d f1853)
        have f9669 : G.Pos (G.R e) (G.R a) (G.R (G.R y)) := G.gpm (G.d f811) (G.c f171) (G.c f1895) (G.c h) (G.d f9668)
        have f9683 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.d f1794) (G.c h1876) (G.c f1112) f9646 (G.c f1393)
        have f9684 : G.Pos (G.R a) y u := G.gpq f9646 (G.d cu.c2) (G.c f1170) (G.c h1876) (G.c f1393)
        have f9696 : G.Pos (G.R a) (G.R e) y := G.gpp (G.d f706) (G.c h1876) f171 f9646 (G.c f1393)
        have f9699 : G.Pos (G.R a) (G.R (G.R f)) y := G.gpp (G.d f1844) (G.c h1876) (G.c f1403) f9646 (G.c f1393)
        have f9701 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f9669) f9646 (G.d f1854) (G.d f706) f9696
        have f9702 : G.Pos (G.R (G.R e)) y a := G.gpn (G.d f9665) (G.c f9646) (G.d f1393) (G.d f1870) (G.d f9701)
        have f9704 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f9646) (G.c f9702) (G.c f9684) (G.d h1876)
        have f9710 : G.Pos y (G.R (G.R d)) (G.R (G.R e)) := G.gpq td.t2 (G.d f9646) te.t2 (G.c f1892) ta.t1
        have f9721 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f9669) (G.c f1112) (G.c f9647) (G.d f855) f171
        have f9792 : G.Pos a (G.R (G.R d)) y := G.gpq f1383 (G.d f9702) f9653 (G.c f1787) f1384
        have f9823 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f9655) (G.c f9683) (G.d f1112) (G.d f1855) (G.d f9721)
        have f9904 : G.Pos a (G.R (G.R f)) y := G.gpq f9667 (G.d f9823) (G.d f1853) (G.c f1307) f9655
        have f10053 : G.Pos (G.R (G.R b)) y u := G.gpp f9823 (G.d f1036) (G.c f9683) (G.d f982) (G.d f1112)
        have f10056 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f9823 (G.d f1495) (G.c f9683) f934 (G.d f1112)
        have f10057 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f9823 f1794 (G.c f9683) f1141 (G.d f1112)
        have f10058 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f9823 f1816 (G.c f9683) f1307 (G.d f1112)
        have f10059 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c f9684) (G.c f10058) (G.c f10053) (G.d f9699) (G.d f9683)
        have f10062 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpp (G.c f1892) (G.c f10058) (G.c f10056) (G.d f9699) (G.d f9683)
        have f10066 : G.Pos u (G.R (G.R d)) y := G.gpq f1168 (G.d f10053) (G.d f9684) (G.c f1723) f1036
        have f10100 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpp (G.c f9904) f1844 (G.c f9699) (G.c f1820) (G.d f1403)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), f9792, (G.d f1820), (G.c f1141), (G.d f9702), (G.c f1307), f9904, (G.d f9823), (G.c f1729), (G.c f1732), (G.c f1723), f10066, (G.c f1739), (G.c f1734), (G.c f9704), (G.c f1743), (G.c f10059), (G.d f10053), (G.c f1818), (G.c f1788), (G.c f9710), (G.c f1830), (G.c f10062), (G.d f10056), (G.c f1840), (G.d f10100), (G.d f10057), (G.d f10058)⟩
      · exact h
    have f1898 : G.Pos (G.R a) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl g1897
    have f1899 : G.Pos (G.R (G.R a)) (G.R y) e := G.rotP rfl rfl (G.cube e).symm f1898
    have g1900 : G.Pos a f y := by
      rcases G.gp ma mf my (Dis.n00 disaf) (Dis.n00 disay) (Dis.n00 disfy) with h | h
      · exact h
      · exfalso
        have f9141 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 (G.c f1308) (G.d f144) h cf.d3
        have f9142 : G.Pos a y b := G.gpn hab.t1 h (G.d f55) h1876 cf.d3
        have f9144 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f987 f1112 h cf.d3
        have f9152 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 ldf.u2 f1376 h cf.d3
        have f9154 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 lef.u2 f1393 h cf.d3
        have f9156 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1362) f1403 h cf.d3
        have f9160 : G.Pos y f (G.R (G.R a)) := G.gpq tf.t0 (G.d f9141) ta.t2 (G.c h) ta.t0
        have f9230 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f9141) (G.d f129) (G.d f9160) f1450 f1308
        have f9241 : G.Pos (G.R (G.R a)) y (G.R (G.R d)) := G.gpn f1890 (G.c f9141) f1103 (G.d f1852) f1878
        have f9242 : G.Pos (G.R (G.R a)) y (G.R (G.R e)) := G.gpn f1896 (G.c f9141) f1150 (G.d f1852) f1878
        have f9250 : G.Pos y b (G.R (G.R d)) := G.gpp (G.c f9142) (G.c f9241) (G.c f9230) (G.d f9152) (G.d f9141)
        have f9251 : G.Pos y b (G.R (G.R e)) := G.gpp (G.c f9142) (G.c f9242) (G.c f9230) (G.d f9154) (G.d f9141)
        have f9252 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1452) (G.d f9142) (G.d f9230) (G.d f902) (G.d f1450)
        have f9272 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f9144) (G.c cu.c3) (G.c f9252) (G.d f982) f902
        have f9275 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f9144) f1066 (G.c f9252) f934 f902
        have f9276 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f9144) f1148 (G.c f9252) f1141 f902
        have f9277 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f9144) f1334 (G.c f9252) f1307 f902
        have f9358 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f9152) (G.d rud.u2) (G.d f9250) (G.d f1296) (G.c f242)
        have f9361 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f9250) (G.d f1787) (G.c f9152) f1789 (G.c f242)
        have f9362 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f9250) (G.d f1829) (G.c f9152) f1831 (G.c f242)
        have f9374 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f9361) (G.d f9154) (G.c f9358) (G.d f9152)
        have f9375 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f9362) (G.d f9156) (G.c f9358) (G.d f9152)
        have f9396 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d f9251) f1820 (G.c f9154) f1841 (G.c f83)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), f9152, (G.d f1820), (G.c f1141), f9154, (G.c f1307), f9156, f9144, (G.c f1729), (G.c f1732), (G.c f1723), (G.d f9358), (G.c f1739), (G.c f1734), (G.c f9374), (G.c f1743), (G.c f9375), (G.d f9272), (G.c f1818), (G.c f1788), f9361, (G.c f1830), f9362, (G.d f9275), (G.c f1840), f9396, (G.d f9276), (G.d f9277)⟩
    have f1901 : G.Pos (G.R a) (G.R f) (G.R y) := G.rotP rfl rfl rfl g1900
    have f1902 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1901
    have g1903 : G.Pos a (G.R (G.R y)) (G.R f) := by
      rcases G.gp ma (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disaf) (Dis.n02 disay) (Dis.n12 disfy) with h | h
      · exfalso
        have f8550 : G.Pos (G.R a) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm h
        have f8551 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f202) (G.c f1878) (G.d f144) h (G.c f896)
        have f8556 : G.Pos a (G.R f) y := G.gpq (G.d f202) (G.d f1853) h1876 h f8551
        have f8558 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f885) (G.c f1084) (G.c f1878) (G.c f896)
        have f8570 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1371) f1399 (G.c f1878) (G.c f896)
        have f8571 : G.Pos a (G.R y) (G.R f) := G.gpn f8556 (G.d f795) h (G.d ta.t0) (G.d f1853)
        have f8572 : G.Pos (G.R f) (G.R a) (G.R (G.R y)) := G.gpm (G.d f814) (G.c f202) (G.c f1901) (G.c h) (G.d f8571)
        have f8587 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.d f1816) (G.c h1876) (G.c f1112) f8550 (G.c f1403)
        have f8588 : G.Pos (G.R a) y u := G.gpq f8550 (G.d cu.c2) (G.c f1400) (G.c h1876) (G.c f1403)
        have f8602 : G.Pos (G.R a) (G.R f) y := G.gpp (G.d f763) (G.c h1876) f202 f8550 (G.c f1403)
        have f8604 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f8572) f8550 (G.d f1854) (G.d f763) f8602
        have f8605 : G.Pos (G.R (G.R f)) y a := G.gpn (G.d f8570) (G.c f8550) (G.d f1403) (G.d f1873) (G.d f8604)
        have f8607 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f8550) (G.c f8605) (G.c f8588) (G.d h1876)
        have f8614 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpq td.t2 (G.d f8550) tf.t2 (G.c f1892) ta.t1
        have f8615 : G.Pos y (G.R (G.R e)) (G.R (G.R f)) := G.gpq te.t2 (G.d f8550) tf.t2 (G.c f1898) ta.t1
        have f8623 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f8572) (G.c f1112) (G.c f8551) f889 f202
        have f8690 : G.Pos a (G.R (G.R d)) y := G.gpq f1294 (G.d f8605) f8556 (G.c f1829) f1399
        have f8693 : G.Pos a (G.R (G.R e)) y := G.gpq f1385 (G.d f8605) f8556 (G.d f1820) f1399
        have f8726 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f8558) (G.c f8587) (G.d f1112) (G.d f1855) (G.d f8623)
        have f8965 : G.Pos (G.R (G.R b)) y u := G.gpp f8726 (G.d f1036) (G.c f8587) (G.d f982) (G.d f1112)
        have f8968 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f8726 (G.d f1495) (G.c f8587) f934 (G.d f1112)
        have f8969 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f8726 f1794 (G.c f8587) f1141 (G.d f1112)
        have f8970 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f8726 f1816 (G.c f8587) f1307 (G.d f1112)
        have f8974 : G.Pos u (G.R (G.R d)) y := G.gpq f1168 (G.d f8965) (G.d f8588) (G.c f1723) f1036
        have f8975 : G.Pos u (G.R (G.R e)) y := G.gpq f1170 (G.d f8965) (G.d f8588) (G.c f1734) f1036
        have f9025 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.c f1818) (G.c f8690) (G.d f1787) (G.c f8614) (G.d f1829)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), f8690, (G.d f1820), (G.c f1141), f8693, (G.c f1307), (G.d f8605), (G.d f8726), (G.c f1729), (G.c f1732), (G.c f1723), f8974, (G.c f1739), (G.c f1734), f8975, (G.c f1743), (G.c f8607), (G.d f8965), (G.c f1818), (G.c f1788), f9025, (G.c f1830), (G.c f8614), (G.d f8968), (G.c f1840), (G.c f8615), (G.d f8969), (G.d f8970)⟩
      · exact h
    have f1904 : G.Pos (G.R a) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl g1903
    have f1905 : G.Pos (G.R (G.R a)) (G.R y) f := G.rotP rfl rfl (G.cube f).symm f1904
    have g1906 : G.Pos b y u := by
      rcases G.gp mb mu my (Dis.n00 disbu) (Dis.n00 disby) (Dis.n00 disuy) with h | h
      · exfalso
        have f8084 : G.Pos u (G.R a) y := G.gpn (G.c h) (G.c cu.c2) (G.c g1879) (G.c f61) (G.d cu.c1)
        have f8087 : G.Pos u (G.R (G.R b)) y := G.gpn (G.c h) (G.c f982) (G.c g1879) (G.d cu.c3) (G.d cu.c1)
        have f8095 : G.Pos u (G.R (G.R d)) y := G.gpn (G.c h) (G.c f1296) (G.c g1879) rud.u2 (G.d cu.c1)
        have f8097 : G.Pos u (G.R (G.R e)) y := G.gpn (G.c h) f1337 (G.c g1879) rue.u2 (G.d cu.c1)
        have f8099 : G.Pos u (G.R (G.R f)) y := G.gpn (G.c h) f1386 (G.c g1879) ruf.u2 (G.d cu.c1)
        have f8104 : G.Pos y b (G.R (G.R b)) := G.gpq tb.t0 (G.d f8087) tb.t2 (G.d h) tu.t0
        have f8112 : G.Pos y b (G.R (G.R d)) := G.gpq tb.t0 (G.d f8095) td.t2 (G.d h) tu.t0
        have f8114 : G.Pos y b (G.R (G.R e)) := G.gpq tb.t0 (G.d f8097) te.t2 (G.d h) tu.t0
        have f8160 : G.Pos y a (G.R (G.R d)) := G.gpp (G.d g1879) (G.c f1892) (G.d h1876) (G.d f8095) (G.d f8084)
        have f8161 : G.Pos y a (G.R (G.R e)) := G.gpp (G.d g1879) (G.c f1898) (G.d h1876) (G.d f8097) (G.d f8084)
        have f8162 : G.Pos y a (G.R (G.R f)) := G.gpp (G.d g1879) (G.c f1904) (G.d h1876) (G.d f8099) (G.d f8084)
        have f8179 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f8087) f1066 (G.d f8104) f1723 (G.c cu.c3)
        have f8180 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f8087) f1148 (G.d f8104) f1734 (G.c cu.c3)
        have f8181 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f8087) f1334 (G.d f8104) f1743 (G.c cu.c3)
        have f8182 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f8087) tb.t2 (G.d g1879) tu.t0
        have f8227 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f8112) (G.d f1729) (G.c f8095) f1789 (G.d rud.u2)
        have f8228 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f8112) (G.d f1732) (G.c f8095) f1831 (G.d rud.u2)
        have f8257 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d f8114) (G.d f1739) (G.c f8097) f1841 (G.d rue.u2)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), (G.c f8160), (G.d f1820), (G.c f1141), (G.c f8161), (G.c f1307), (G.c f8162), (G.c f8182), (G.c f1729), (G.c f1732), (G.c f1723), f8095, (G.c f1739), (G.c f1734), f8097, (G.c f1743), f8099, f8087, (G.c f1818), (G.c f1788), f8227, (G.c f1830), f8228, (G.d f8179), (G.c f1840), f8257, (G.d f8180), (G.d f8181)⟩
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
        have f7617 : G.Pos b (G.R a) y := G.gpp (G.d f62) (G.d f1913) (G.c hab.t1) h (G.c cv.c1)
        have f7620 : G.Pos b (G.R (G.R b)) y := G.gpp cv.c3 (G.d f1913) (G.d f902) h (G.c cv.c1)
        have f7630 : G.Pos b (G.R (G.R d)) y := G.gpp (G.c rvd.u2) (G.d f1913) f242 h (G.c cv.c1)
        have f7633 : G.Pos b (G.R (G.R e)) y := G.gpp (G.c rve.u2) (G.d f1913) f83 h (G.c cv.c1)
        have f7636 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c rvf.u2) (G.d f1913) f85 h (G.c cv.c1)
        have f7641 : G.Pos v (G.R (G.R b)) y := G.gpn (G.c h) (G.c f983) (G.c g1882) (G.d cv.c3) (G.d cv.c1)
        have f7695 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f61 (G.c f7617) (G.d cu.c2) (G.d hab.t1)
        have f7702 : G.Pos y a (G.R (G.R d)) := G.gpp f1913 (G.c f1892) (G.d h1876) (G.d f7630) (G.d f7617)
        have f7703 : G.Pos y a (G.R (G.R e)) := G.gpp f1913 (G.c f1898) (G.d h1876) (G.d f7633) (G.d f7617)
        have f7704 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f7636) (G.d f7617)
        have f7705 : G.Pos y u (G.R (G.R d)) := G.gpp (G.c g1906) (G.c f1892) (G.c f7695) (G.d f7630) (G.d f7617)
        have f7706 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c g1906) (G.c f1898) (G.c f7695) (G.d f7633) (G.d f7617)
        have f7707 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f7695) (G.d f7636) (G.d f7617)
        have f7725 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f7641) f1066 (G.c f7620) f1756 (G.c cv.c3)
        have f7726 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f7641) f1148 (G.c f7620) f1763 (G.c cv.c3)
        have f7727 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f7641) f1334 (G.c f7620) f1770 (G.c cv.c3)
        have f7728 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f7620) tb.t2 f1913 tb.t0
        have f7729 : G.Pos y u (G.R (G.R b)) := G.gpq tu.t0 (G.d f7620) tb.t2 (G.c g1906) tb.t0
        have f7783 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f7630) (G.d f1787) (G.d f7702) f1789 (G.c f242)
        have f7784 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f7630) (G.d f1829) (G.d f7702) f1831 (G.c f242)
        have f7806 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f7633) f1820 (G.d f7703) f1841 (G.c f83)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), (G.c f7702), (G.d f1820), (G.c f1141), (G.c f7703), (G.c f1307), (G.c f7704), (G.c f7728), (G.c f1729), (G.c f1732), (G.c f1723), (G.c f7705), (G.c f1739), (G.c f1734), (G.c f7706), (G.c f1743), (G.c f7707), (G.c f7729), (G.c f1818), (G.c f1788), f7783, (G.c f1830), f7784, (G.d f7725), (G.c f1840), f7806, (G.d f7726), (G.d f7727)⟩
      · exact h
    have f1932 : G.Pos v f y := G.gpm (G.d g1927) (G.d lvf.u0) rvf.u0 (G.c g1882) (G.d cv.c1)
    have g1942 : G.Pos b y w := by
      rcases G.gp mb mw my (Dis.n00 disbw) (Dis.n00 disby) (Dis.n00 diswy) with h | h
      · exfalso
        have f7153 : G.Pos b (G.R a) y := G.gpp (G.d f63) (G.d f1913) (G.c hab.t1) h (G.c cw.c1)
        have f7156 : G.Pos b (G.R (G.R b)) y := G.gpp cw.c3 (G.d f1913) (G.d f902) h (G.c cw.c1)
        have f7165 : G.Pos b (G.R (G.R d)) y := G.gpp (G.c rwd.u2) (G.d f1913) f242 h (G.c cw.c1)
        have f7168 : G.Pos b (G.R (G.R e)) y := G.gpp (G.c rwe.u2) (G.d f1913) f83 h (G.c cw.c1)
        have f7171 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c rwf.u2) (G.d f1913) f85 h (G.c cw.c1)
        have f7176 : G.Pos w (G.R (G.R b)) y := G.gpn (G.c h) (G.c f984) (G.c g1885) (G.d cw.c3) (G.d cw.c1)
        have f7229 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f61 (G.c f7153) (G.d cu.c2) (G.d hab.t1)
        have f7237 : G.Pos y a (G.R (G.R d)) := G.gpp f1913 (G.c f1892) (G.d h1876) (G.d f7165) (G.d f7153)
        have f7238 : G.Pos y a (G.R (G.R e)) := G.gpp f1913 (G.c f1898) (G.d h1876) (G.d f7168) (G.d f7153)
        have f7239 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f7171) (G.d f7153)
        have f7240 : G.Pos y u (G.R (G.R d)) := G.gpp (G.c g1906) (G.c f1892) (G.c f7229) (G.d f7165) (G.d f7153)
        have f7241 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c g1906) (G.c f1898) (G.c f7229) (G.d f7168) (G.d f7153)
        have f7242 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f7229) (G.d f7171) (G.d f7153)
        have f7261 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f7176) f1066 (G.c f7156) f1773 (G.c cw.c3)
        have f7262 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f7176) f1148 (G.c f7156) f1783 (G.c cw.c3)
        have f7263 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f7176) f1334 (G.c f7156) f1785 (G.c cw.c3)
        have f7264 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f7156) tb.t2 f1913 tb.t0
        have f7265 : G.Pos y u (G.R (G.R b)) := G.gpq tu.t0 (G.d f7156) tb.t2 (G.c g1906) tb.t0
        have f7313 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f7165) (G.d f1787) (G.d f7237) f1789 (G.c f242)
        have f7314 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f7165) (G.d f1829) (G.d f7237) f1831 (G.c f242)
        have f7338 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f7168) f1820 (G.d f7238) f1841 (G.c f83)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), (G.c f7237), (G.d f1820), (G.c f1141), (G.c f7238), (G.c f1307), (G.c f7239), (G.c f7264), (G.c f1729), (G.c f1732), (G.c f1723), (G.c f7240), (G.c f1739), (G.c f1734), (G.c f7241), (G.c f1743), (G.c f7242), (G.c f7265), (G.c f1818), (G.c f1788), f7313, (G.c f1830), f7314, (G.d f7261), (G.c f1840), f7338, (G.d f7262), (G.d f7263)⟩
      · exact h
    have f1946 : G.Pos w f y := G.gpm (G.d g1942) (G.d lwf.u0) rwf.u0 (G.c g1885) (G.d cw.c1)
    have g1954 : G.Pos b (G.R d) (G.R y) := by
      rcases G.gp mb (G.memR md) (G.memR my) (Dis.n01 disbd) (Dis.n01 disby) (Dis.n11 disdy) with h | h
      · exact h
      · exfalso
        have f6619 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl h
        have f6620 : G.Pos (G.R d) a (G.R y) := G.gpp (G.c f81) (G.c f1889) (G.c f170) (G.d h) (G.d f102)
        have f6624 : G.Pos (G.R d) b (G.R (G.R y)) := G.gpq (G.c f81) (G.d f808) (G.d g1891) (G.d h) f6620
        have f6636 : G.Pos (G.R d) y b := G.gpn f6624 (G.d td.t1) (G.d h) (G.d f1869) (G.d f808)
        have f6644 : G.Pos (G.R (G.R b)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f6619
        have f6645 : G.Pos (G.R (G.R d)) a (G.R (G.R y)) := G.gpp (G.d f1295) (G.c f1890) (G.c f1103) (G.d f6619) (G.d f900)
        have f6646 : G.Pos (G.R (G.R d)) b (G.R (G.R y)) := G.gpq (G.c f242) (G.d f6619) f6645 (G.c f1335) (G.d f1295)
        have f6647 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R b)) := G.gpm f1497 f6645 (G.d f6619) (G.d f934) (G.d f1295)
        have f6648 : G.Pos (G.R (G.R d)) u (G.R (G.R y)) := G.gpq (G.d f1296) (G.d f6619) f6645 (G.d f1172) (G.d f1295)
        have f6656 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R e)) := G.gpm (G.c f1790) f6645 (G.d f6619) (G.d f1787) (G.d f1295)
        have f6658 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R f)) := G.gpm (G.c f1822) f6645 (G.d f6619) (G.d f1829) (G.d f1295)
        have f6659 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R y)) := G.gpp (G.d f724) (G.c f1890) (G.c f1104) (G.d f6619) (G.d f900)
        have f6663 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R b) := G.gpq f1855 (G.c f6619) f1857 (G.c f6647) f1867
        have f6724 : G.Pos b (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f6624) (G.d f1066) (G.c f6646) (G.c f1079) (G.d f1262)
        have f6824 : G.Pos b d y := G.gpp (G.d f33) (G.d f1913) f53 (G.d f6636) f81
        have f6869 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.c f6644) tb.t2 (G.d g1888) td.t0
        have f6870 : G.Pos y b (G.R (G.R b)) := G.gpq tb.t0 (G.c f6644) tb.t2 (G.d f6824) td.t0
        have f6871 : G.Pos y u (G.R (G.R b)) := G.gpq tu.t0 (G.c f6644) tb.t2 (G.d f1910) td.t0
        have f6879 : G.Pos (G.R (G.R y)) (G.R (G.R b)) a := G.gpq f1926 (G.d f6645) (G.d f1878) (G.c f6647) (G.d f1890)
        have f6880 : G.Pos (G.R (G.R y)) (G.R (G.R e)) a := G.gpq (G.d f1896) (G.d f6645) (G.d f1878) (G.c f6656) (G.d f1890)
        have f6881 : G.Pos (G.R (G.R y)) (G.R (G.R f)) a := G.gpq (G.d f1902) (G.d f6645) (G.d f1878) (G.c f6658) (G.d f1890)
        have f6882 : G.Pos (G.R (G.R b)) u (G.R (G.R y)) := G.gpq (G.d f982) (G.d f6647) (G.c f6879) f1723 f934
        have f6885 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R y)) := G.gpq (G.d f1495) (G.c f6663) (G.d f6647) (G.c f820) (G.d f1497)
        have f6887 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f1788 f6885 (G.d f6647) f1794 (G.d f1495)
        have f6889 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f1830 f6885 (G.d f6647) f1816 (G.d f1495)
        have f6890 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpn (G.d f6647) (G.d f6870) f1066 (G.d f1855) (G.d f6724)
        have f6898 : G.Pos (G.R (G.R d)) y a := G.gpm (G.d f934) (G.d f1867) (G.d f6890) f6645 f6647
        have f6900 : G.Pos (G.R (G.R d)) y u := G.gpm (G.d f1723) (G.d f1867) (G.d f6890) f6648 f6647
        have f6906 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpq f6656 (G.d f6890) (G.d f1867) (G.c f1788) f6647
        have f6907 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpq f6658 (G.d f6890) (G.d f1867) (G.c f1830) f6647
        have f6908 : G.Pos (G.R (G.R y)) (G.R (G.R e)) (G.R a) := G.gpq (G.d f6887) (G.d f6659) (G.d f6885) (G.c f6656) (G.c f6647)
        have f6910 : G.Pos (G.R (G.R y)) (G.R (G.R e)) u := G.gpq (G.d f6887) (G.d f6648) (G.d f6882) (G.c f6656) (G.c f6647)
        have f6911 : G.Pos (G.R (G.R y)) (G.R (G.R f)) u := G.gpq (G.d f6889) (G.d f6648) (G.d f6882) (G.c f6658) (G.c f6647)
        have f6983 : G.Pos (G.R (G.R e)) y a := G.gpn (G.c f6880) (G.c f6906) f1787 (G.d f1870) (G.d f6656)
        have f6984 : G.Pos (G.R (G.R e)) (G.R (G.R y)) (G.R (G.R f)) := G.gpm (G.c f1844) (G.d f6656) (G.c f6908) (G.d f1818) f1801
        have f6986 : G.Pos (G.R (G.R e)) y u := G.gpn (G.c f6910) (G.c f6906) f1729 (G.d f1870) (G.d f6656)
        have f6996 : G.Pos (G.R (G.R f)) y a := G.gpn (G.c f6881) (G.c f6907) f1829 (G.d f1873) (G.d f6658)
        have f6998 : G.Pos (G.R (G.R f)) y u := G.gpn (G.c f6911) (G.c f6907) f1732 (G.d f1873) (G.d f6658)
        have f7098 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpn f6887 (G.d f6870) f1148 (G.d f1855) (G.d f6724)
        have f7099 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpn f6889 (G.d f6870) f1334 (G.d f1855) (G.d f6724)
        have f7147 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpq f6984 (G.d f7098) (G.d f1870) (G.c f1840) (G.c f6887)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), (G.d f6898), (G.d f1820), (G.c f1141), (G.d f6983), (G.c f1307), (G.d f6996), (G.c f6869), (G.c f1729), (G.c f1732), (G.c f1723), (G.d f6900), (G.c f1739), (G.c f1734), (G.d f6986), (G.c f1743), (G.d f6998), (G.c f6871), (G.c f1818), (G.c f1788), f6906, (G.c f1830), f6907, (G.d f6890), (G.c f1840), f7147, (G.d f7098), (G.d f7099)⟩
    have f1955 : G.Pos (G.R b) (G.R (G.R d)) (G.R (G.R y)) := G.rotP rfl rfl rfl g1954
    have f1959 : G.Pos (G.R (G.R b)) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm f1955
    have g1966 : G.Pos b y (G.R (G.R d)) := by
      rcases G.gp mb (G.memR (G.memR md)) my (Dis.n02 disbd) (Dis.n00 disby) (Dis.n20 disdy) with h | h
      · exfalso
        have f6129 : G.Pos b (G.R a) y := G.gpp f244 (G.d f1913) (G.c hab.t1) h f242
        have f6130 : G.Pos b (G.R (G.R a)) y := G.gpp (G.d f1454) (G.d f1913) (G.d f1450) h f242
        have f6132 : G.Pos b (G.R (G.R b)) y := G.gpp (G.d f1066) (G.d f1913) (G.d f902) h f242
        have f6143 : G.Pos b (G.R (G.R e)) y := G.gpp (G.c f1789) (G.d f1913) f83 h f242
        have f6146 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c f1831) (G.d f1913) f85 h f242
        have f6150 : G.Pos (G.R (G.R d)) y a := G.gpn (G.d f1376) (G.c h) (G.c f242) (G.d f1892) (G.d f244)
        have f6151 : G.Pos (G.R (G.R d)) (G.R (G.R b)) y := G.gpn (G.c h) (G.d f934) f6150 (G.c f1066) (G.c f242)
        have f6152 : G.Pos (G.R (G.R d)) y u := G.gpp f6150 (G.d rud.u2) (G.c h) (G.d f1296) (G.c f242)
        have f6155 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c h) (G.d f1787) f6150 f1789 (G.c f242)
        have f6156 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c h) (G.d f1829) f6150 f1831 (G.c f242)
        have f6157 : G.Pos (G.R (G.R d)) (G.R (G.R a)) y := G.gpm (G.d f1892) (G.c f1454) (G.c f1104) (G.c h) (G.d f244)
        have f6210 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f61 (G.c f6129) (G.d cu.c2) (G.d hab.t1)
        have f6220 : G.Pos y a (G.R (G.R e)) := G.gpp f1913 (G.c f1898) (G.d h1876) (G.d f6143) (G.d f6129)
        have f6221 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f6146) (G.d f6129)
        have f6223 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c g1906) (G.c f1898) (G.c f6210) (G.d f6143) (G.d f6129)
        have f6224 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f6210) (G.d f6146) (G.d f6129)
        have f6229 : G.Pos (G.R (G.R a)) y a := G.gpp (G.c f6157) f1450 (G.c f6130) f1103 f1454
        have f6230 : G.Pos (G.R (G.R a)) b (G.R (G.R y)) := G.gpm f1878 (G.c f6130) f1450 (G.d f1852) f6229
        have f6231 : G.Pos (G.R (G.R a)) y (G.R (G.R b)) := G.gpn (G.c f1926) (G.c f6130) f1452 (G.d f1852) f6230
        have f6232 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f6157) (G.d f1164) (G.c f6130) f1161 f1454
        have f6249 : G.Pos y a (G.R (G.R b)) := G.gpp f1913 (G.c f6231) (G.c f6229) (G.d f6132) (G.d f6130)
        have f6253 : G.Pos y u (G.R (G.R b)) := G.gpp (G.c g1906) (G.c f6231) (G.c f6232) (G.d f6132) (G.d f6130)
        have f6284 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.d f6249) f1148 (G.c f6132) f1141 f902
        have f6285 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.d f6249) f1334 (G.c f6132) f1307 f902
        have f6389 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f6143) f1820 (G.d f6220) f1841 (G.c f83)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), (G.d f6150), (G.d f1820), (G.c f1141), (G.c f6220), (G.c f1307), (G.c f6221), (G.c f6249), (G.c f1729), (G.c f1732), (G.c f1723), (G.d f6152), (G.c f1739), (G.c f1734), (G.c f6223), (G.c f1743), (G.c f6224), (G.c f6253), (G.c f1818), (G.c f1788), f6155, (G.c f1830), f6156, f6151, (G.c f1840), f6389, (G.d f6284), (G.d f6285)⟩
      · exact h
    have f1967 : G.Pos (G.R b) (G.R y) d := G.rotP rfl rfl (G.cube d).symm g1966
    have g1984 : G.Pos b y (G.R (G.R e)) := by
      rcases G.gp mb (G.memR (G.memR me)) my (Dis.n02 disbe) (Dis.n00 disby) (Dis.n20 disey) with h | h
      · exfalso
        have f5641 : G.Pos b (G.R a) y := G.gpp f104 (G.d f1913) (G.c hab.t1) h f83
        have f5642 : G.Pos b (G.R (G.R a)) y := G.gpp (G.d f1455) (G.d f1913) (G.d f1450) h f83
        have f5644 : G.Pos b (G.R (G.R b)) y := G.gpp (G.d f1148) (G.d f1913) (G.d f902) h f83
        have f5651 : G.Pos b d y := G.gpp rde.u2 (G.d f1913) f53 h f83
        have f5657 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c f1841) (G.d f1913) f85 h f83
        have f5661 : G.Pos (G.R (G.R e)) y a := G.gpn (G.d f1393) (G.c h) (G.c f83) (G.d f1898) (G.d f104)
        have f5662 : G.Pos (G.R (G.R e)) (G.R (G.R b)) y := G.gpn (G.c h) (G.d f1141) f5661 (G.c f1148) (G.c f83)
        have f5663 : G.Pos (G.R (G.R e)) y u := G.gpp f5661 (G.d rue.u2) (G.c h) (G.c f1337) (G.c f83)
        have f5666 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp f5661 (G.d f1789) (G.c h) f1787 (G.c f83)
        have f5667 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c h) f1820 f5661 f1841 (G.c f83)
        have f5668 : G.Pos (G.R (G.R e)) (G.R (G.R a)) y := G.gpm (G.d f1898) (G.c f1455) (G.c f1151) (G.c h) (G.d f104)
        have f5720 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f61 (G.c f5641) (G.d cu.c2) (G.d hab.t1)
        have f5723 : G.Pos (G.R a) y d := G.gpp (G.c h1876) (G.c cd.d1) (G.c f5641) (G.d cd.d3) (G.d hab.t1)
        have f5731 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f5657) (G.d f5641)
        have f5732 : G.Pos y (G.R (G.R b)) (G.R a) := G.gpq (G.d f5644) (G.c f5723) (G.d f5641) (G.d f1959) (G.d f5651)
        have f5733 : G.Pos y (G.R (G.R d)) (G.R (G.R b)) := G.gpp (G.c g1966) f5732 (G.c f1892) (G.d f5644) (G.d f5641)
        have f5734 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f5720) (G.d f5657) (G.d f5641)
        have f5737 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpp (G.c g1966) (G.c f1904) (G.c f1892) (G.d f5657) (G.d f5641)
        have f5738 : G.Pos (G.R (G.R a)) y a := G.gpp (G.c f5668) f1450 (G.c f5642) f1150 f1455
        have f5739 : G.Pos (G.R (G.R a)) b (G.R (G.R y)) := G.gpm f1878 (G.c f5642) f1450 (G.d f1852) f5738
        have f5740 : G.Pos (G.R (G.R a)) y (G.R (G.R b)) := G.gpn (G.c f1926) (G.c f5642) f1452 (G.d f1852) f5739
        have f5741 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f5668) (G.d f1164) (G.c f5642) f1162 f1455
        have f5756 : G.Pos y a (G.R (G.R b)) := G.gpp f1913 (G.c f5740) (G.c f5738) (G.d f5644) (G.d f5642)
        have f5760 : G.Pos y u (G.R (G.R b)) := G.gpp (G.c g1906) (G.c f5740) (G.c f5741) (G.d f5644) (G.d f5642)
        have f5792 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.d f5756) f1334 (G.c f5644) f1307 f902
        have f5923 : G.Pos a (G.R (G.R d)) y := G.gpq f1376 (G.d f5661) h1876 (G.c f1787) f1393
        have f5927 : G.Pos u (G.R (G.R d)) y := G.gpp (G.c f1729) (G.c g1879) (G.c f1296) (G.d f5663) f1337
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), f5923, (G.d f1820), (G.c f1141), (G.d f5661), (G.c f1307), (G.c f5731), (G.c f5756), (G.c f1729), (G.c f1732), (G.c f1723), f5927, (G.c f1739), (G.c f1734), (G.d f5663), (G.c f1743), (G.c f5734), (G.c f5760), (G.c f1818), (G.c f1788), (G.d f5666), (G.c f1830), (G.c f5737), (G.c f5733), (G.c f1840), f5667, f5662, (G.d f5792)⟩
      · exact h
    have g1990 : G.Pos b f (G.R y) := by
      rcases G.gp mb mf (G.memR my) (Dis.n00 disbf) (Dis.n01 disby) (Dis.n01 disfy) with h | h
      · exact h
      · exfalso
        have f5197 : G.Pos (G.R b) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl h
        have f5198 : G.Pos b a (G.R y) := G.gpm g1954 f55 f81 h (G.d f770)
        have f5201 : G.Pos b (G.R y) (G.R a) := G.gpn f102 h cf.d1 g1954 (G.d f770)
        have f5202 : G.Pos b (G.R (G.R a)) (G.R y) := G.gpm g1954 f129 (G.d f442) h (G.d f770)
        have f5203 : G.Pos b (G.R (G.R d)) (G.R y) := G.gpm f5202 (G.d f1327) (G.d f1454) h f129
        have f5204 : G.Pos b (G.R (G.R e)) (G.R y) := G.gpm f5202 (G.d f1328) (G.d f1455) h f129
        have f5207 : G.Pos b u (G.R y) := G.gpm g1954 (G.c ruf.u0) (G.c rud.u1) h (G.d f770)
        have f5208 : G.Pos b (G.R y) (G.R u) := G.gpn rud.v1 h ruf.v0 g1954 (G.d f770)
        have f5217 : G.Pos f a (G.R y) := G.gpq (G.d f1308) (G.d h) (G.d f1905) (G.c f55) (G.c f129)
        have f5234 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f5197
        have f5277 : G.Pos (G.R y) (G.R a) a := G.gpp (G.c f5201) (G.c ta.t0) (G.c ta.t1) (G.d f5198) (G.c tb.t0)
        have f5278 : G.Pos (G.R y) (G.R u) a := G.gpp (G.c f5208) (G.c ta.t0) (G.c tu.t1) (G.d f5198) (G.c tb.t0)
        have f5305 : G.Pos (G.R a) u (G.R y) := G.gpq (G.d cu.c2) (G.d f5201) (G.c f5277) f61 (G.d hab.t1)
        have f5313 : G.Pos (G.R a) (G.R (G.R d)) (G.R y) := G.gpq (G.d f1104) (G.d f5201) f1877 (G.c f244) f78
        have f5314 : G.Pos (G.R a) (G.R (G.R e)) (G.R y) := G.gpq (G.d f1151) (G.d f5201) f1877 (G.c f104) f78
        have f5324 : G.Pos (G.R y) (G.R u) u := G.gpq (G.d f1880) (G.d f5207) (G.d f5305) (G.c f5208) (G.c f5201)
        have f5333 : G.Pos (G.R y) (G.R u) (G.R (G.R d)) := G.gpq (G.d f1880) (G.d f5203) (G.d f5313) (G.c f5208) (G.c f5201)
        have f5334 : G.Pos (G.R y) (G.R u) (G.R (G.R e)) := G.gpq (G.d f1880) (G.d f5204) (G.d f5314) (G.c f5208) (G.c f5201)
        have f5360 : G.Pos (G.R (G.R d)) (G.R u) y := G.gpm (G.d g1966) (G.d f5333) (G.d rud.v2) (G.d td.t2) (G.c f5203)
        have f5363 : G.Pos (G.R (G.R e)) (G.R u) y := G.gpm (G.d g1984) (G.d f5334) (G.d rue.v2) (G.d te.t2) (G.c f5204)
        have f5370 : G.Pos u (G.R u) y := G.gpm (G.d g1906) (G.d f5324) (G.d f111) (G.d tu.t0) (G.c f5207)
        have f5391 : G.Pos a (G.R u) y := G.gpm g1900 (G.d f5278) luf.u1 (G.d ta.t0) (G.c f5217)
        have f5394 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f985) f5234 f1307 f1959 f1811
        have f5395 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f5394 f1830 f5234 f934 f1307
        have f5396 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f5394 f1840 f5234 f1141 f1307
        have f5404 : G.Pos (G.R (G.R b)) y u := G.gpn (G.d f1041) f5234 f1743 f1959 f1811
        have f5413 : G.Pos (G.R (G.R f)) y a := G.gpm (G.d f1307) (G.d f1904) (G.d f5234) (G.d f1403) (G.c f1816)
        have f5414 : G.Pos (G.R (G.R f)) y u := G.gpq (G.d f5234) (G.c f1386) (G.d f1743) f5413 (G.d f1307)
        have f5417 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpq (G.d f5234) f1829 (G.d f1830) f5413 (G.d f1307)
        have f5418 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpq (G.d f5234) (G.c f1820) (G.d f1840) f5413 (G.d f1307)
        have f5549 : G.Pos (G.R (G.R d)) y a := G.gpm (G.d f934) f5360 (G.d f5395) (G.d f1297) f1498
        have f5558 : G.Pos (G.R (G.R d)) y u := G.gpm (G.d f1723) f5360 (G.d f5395) (G.d f1174) f1498
        have f5561 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpq (G.c f1802) (G.d f5395) f5360 (G.c f1788) f1498
        have f5562 : G.Pos y a (G.R (G.R e)) := G.gpp (G.c f5549) (G.d f5363) (G.d f5391) (G.d f5561) (G.d f5360)
        have f5563 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c f5558) (G.d f5363) (G.d f5370) (G.d f5561) (G.d f5360)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1296, (G.d f1337), (G.d f1386), f982, g1879, (G.c f1787), (G.c f1829), (G.c f934), (G.d f5549), (G.d f1820), (G.c f1141), (G.c f5562), (G.c f1307), (G.d f5413), (G.d f5394), (G.c f1729), (G.c f1732), (G.c f1723), (G.d f5558), (G.c f1739), (G.c f1734), (G.c f5563), (G.c f1743), (G.d f5414), (G.d f5404), (G.c f1818), (G.c f1788), f5561, (G.c f1830), (G.d f5417), (G.d f5395), (G.c f1840), (G.d f5418), (G.d f5396), (G.d f5234)⟩
    have f1991 : G.Pos (G.R b) (G.R f) (G.R (G.R y)) := G.rotP rfl rfl rfl g1990
    have f1992 : G.Pos b (G.R b) (G.R y) := G.gpq cf.d2 g1954 g1990 (G.d f869) (G.d f770)
    have f1996 : G.Pos (G.R y) b (G.R (G.R a)) := G.gpp (G.d g1990) (G.c ta.t2) (G.c tb.t0) (G.c f1905) (G.c tf.t0)
    have f1997 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm f1991
    have f2003 : G.Pos (G.R (G.R b)) b y := G.gpq f1334 f1959 f1997 (G.d f915) f1811
    have f2007 : G.Pos y (G.R (G.R b)) (G.R a) := G.gpq tb.t2 (G.c f1904) ta.t1 (G.d f1997) tf.t2
    have g2008 : G.Pos b (G.R (G.R y)) f := by
      rcases G.gp mb mf (G.memR (G.memR my)) (Dis.n00 disbf) (Dis.n02 disby) (Dis.n02 disfy) with h | h
      · exfalso
        have f4721 : G.Pos b y f := G.gpn h (G.d tb.t0) g1990 (G.d f1856) (G.d f798)
        have f4722 : G.Pos f a (G.R (G.R y)) := G.gpn (G.d f1874) (G.c f55) (G.c h) (G.c g1900) (G.d f4721)
        have f4727 : G.Pos f u (G.R (G.R y)) := G.gpn (G.d f1874) (G.d ruf.u0) (G.c h) (G.c f1912) (G.d f4721)
        have f4728 : G.Pos f v (G.R (G.R y)) := G.gpn (G.d f1874) (G.d rvf.u0) (G.c h) (G.c f1932) (G.d f4721)
        have f4729 : G.Pos f w (G.R (G.R y)) := G.gpn (G.d f1874) (G.d rwf.u0) (G.c h) (G.c f1946) (G.d f4721)
        have f4736 : G.Pos (G.R (G.R y)) b a := G.gpq f1856 (G.d f4722) f1853 (G.d h) f1874
        have f4738 : G.Pos (G.R (G.R y)) b u := G.gpq f1856 (G.d f4727) f1859 (G.d h) f1874
        have f4739 : G.Pos (G.R (G.R y)) b v := G.gpq f1856 (G.d f4728) f1862 (G.d h) f1874
        have f4740 : G.Pos (G.R (G.R y)) b w := G.gpq f1856 (G.d f4729) f1865 (G.d h) f1874
        have f4846 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f4722) (G.d f144) (G.c f1878) cf.d3 (G.c f1308)
        have f4847 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f4722) cu.c2 f4846 luf.u0 cf.d3
        have f4848 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f4722) cv.c2 f4846 lvf.u0 cf.d3
        have f4849 : G.Pos a (G.R (G.R y)) w := G.gpp (G.c f4722) cw.c2 f4846 lwf.u0 cf.d3
        have f4868 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f4847) buvf.u0 (G.d luv.u0) (G.c f4727) (G.d luf.u0)
        have f4869 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f4847) buwf.u0 (G.d luw.u0) (G.c f4727) (G.d luf.u0)
        have f4872 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f4848) bvwf.u0 (G.d lvw.u0) (G.c f4728) (G.d lvf.u0)
        exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
          ⟨(G.d f4736), (G.c f4722), f4849, f4848, f4847, (G.d f55), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d h), f4740, f4739, f4738, (G.d f4729), (G.d f4728), (G.d f4727), (G.c f4872), (G.c f4869), (G.c f4868), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f2009 : G.Pos (G.R b) y (G.R f) := G.rotP rfl (G.cube y).symm rfl g2008
    have f2010 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl f2009
    have g2011 : G.Pos b (G.R (G.R y)) (G.R f) := by
      rcases G.gp mb (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disbf) (Dis.n02 disby) (Dis.n12 disfy) with h | h
      · exfalso
        have f4158 : G.Pos (G.R b) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm h
        have f4159 : G.Pos b a (G.R (G.R y)) := G.gpm h f55 f84 g2008 (G.d f863)
        have f4193 : G.Pos (G.R (G.R b)) f (G.R y) := G.rotP rfl (G.cube f).symm rfl f4158
        have f4194 : G.Pos (G.R b) a y := G.gpm f4158 f1071 (G.c f1395) f2009 f1769
        have f4195 : G.Pos (G.R b) (G.R a) y := G.gpm f4158 f730 f733 f2009 f1769
        have f4196 : G.Pos (G.R b) (G.R y) (G.R (G.R f)) := G.gpn f4158 (G.d f1920) f733 (G.d tb.t1) f4195
        have f4199 : G.Pos (G.R b) u y := G.gpm f4158 f1073 (G.c f1387) f2009 f1769
        have f4210 : G.Pos (G.R b) (G.R (G.R d)) y := G.gpm f4158 f1725 (G.d f1822) f2009 f1769
        have f4213 : G.Pos (G.R b) (G.R (G.R e)) y := G.gpm f4158 (G.d f1741) (G.d f1842) f2009 f1769
        have f4215 : G.Pos (G.R (G.R f)) a y := G.gpp (G.d f1403) (G.c f4158) (G.d f1395) (G.d f1904) (G.c f733)
        have f4223 : G.Pos (G.R (G.R f)) u y := G.gpp (G.d f1400) (G.c f4158) (G.d f1387) (G.d f1904) (G.c f733)
        have f4226 : G.Pos (G.R (G.R f)) (G.R (G.R d)) y := G.gpp f1821 (G.c f4158) f1822 (G.d f1904) (G.c f733)
        have f4228 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f4159) (G.d f144) (G.c f1878) hab.t1 (G.c f1450)
        have f4229 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f4159) cu.c2 f4228 cu.c1 hab.t1
        have f4232 : G.Pos a (G.R (G.R y)) d := G.gpp (G.c f4159) cd.d3 f4228 (G.d f53) hab.t1
        have f4499 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpn (G.d f987) f2010 f1307 f4193 f1833
        have f4503 : G.Pos (G.R (G.R b)) (G.R y) u := G.gpn (G.d f1043) f2010 f1743 f4193 f1833
        have f4514 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn (G.d f1504) f2010 f1830 f4193 f1833
        have f4517 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn f1798 f2010 f1840 f4193 f1833
        have f4519 : G.Pos f (G.R y) a := G.gpq (G.d f1905) (G.c f987) (G.d f1308) (G.c f4193) (G.d f1314)
        have f4525 : G.Pos f (G.R y) (G.R (G.R f)) := G.gpp (G.c f4193) f1362 f4519 (G.d f1833) (G.c f987)
        have f4532 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f903) f1112 (G.c f4194) (G.d f57)
        have f4533 : G.Pos a y (G.R (G.R d)) := G.gpq h1876 f1295 f1376 (G.c f4194) (G.d f57)
        have f4534 : G.Pos a y (G.R (G.R e)) := G.gpq h1876 f1382 f1393 (G.c f4194) (G.d f57)
        have f4535 : G.Pos a (G.R b) (G.R y) := G.gpq (G.c f4194) (G.d f4499) (G.d ta.t0) (G.c f903) f4532
        have f4538 : G.Pos y (G.R (G.R d)) u := G.gpq (G.d f4210) (G.d g1879) (G.d f4199) (G.c f4533) (G.d f4194)
        have f4539 : G.Pos y (G.R (G.R e)) u := G.gpq (G.d f4213) (G.d g1879) (G.d f4199) (G.c f4534) (G.d f4194)
        have f4551 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpm (G.d f1307) (G.d f4196) (G.d f2010) (G.d f1395) f1744
        have f4559 : G.Pos (G.R (G.R f)) (G.R y) u := G.gpm (G.d f1743) (G.d f4196) (G.d f2010) (G.d f1387) f1744
        have f4562 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpm (G.d f1830) (G.d f4196) (G.d f2010) f1822 f1744
        have f4563 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpm (G.d f1840) (G.d f4196) (G.d f2010) f1842 f1744
        have f4567 : G.Pos (G.R (G.R f)) d (G.R y) := G.gpq (G.d f1369) (G.d f4196) (G.d f4525) (G.d rdf.v2) (G.c f1351)
        have f4573 : G.Pos (G.R y) a d := G.gpp (G.c f4551) (G.c f1967) (G.d f4535) (G.d f4567) (G.c f4196)
        have f4625 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpq (G.d f1892) (G.c f1790) (G.c f1801) (G.c f4210) (G.d f724)
        have f4635 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq f4533 (G.d f4551) (G.d ta.t0) (G.c f1829) (G.c f4215)
        have f4637 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq f4534 (G.d f4551) (G.d ta.t0) (G.d f1820) (G.c f4215)
        have f4644 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq (G.d f4538) (G.d f4559) (G.d tu.t0) (G.c f1732) (G.c f4223)
        have f4646 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq (G.d f4539) (G.d f4559) (G.d tu.t0) (G.c f1739) (G.c f4223)
        have f4669 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpq f4625 (G.d f4562) (G.d td.t2) (G.c f1818) (G.c f4226)
        have f4680 : G.Pos a u (G.R y) := G.gpm (G.c f4573) f4229 lud.u0 (G.d f795) f4232
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1296, (G.d f1337), (G.d f1386), f982, f4680, (G.c f1787), (G.c f1829), (G.c f934), f4635, (G.d f1820), (G.c f1141), f4637, (G.c f1307), (G.d f4551), (G.d f4499), (G.c f1729), (G.c f1732), (G.c f1723), f4644, (G.c f1739), (G.c f1734), f4646, (G.c f1743), (G.d f4559), (G.d f4503), (G.c f1818), (G.c f1788), f4669, (G.c f1830), (G.d f4562), (G.d f4514), (G.c f1840), (G.d f4563), (G.d f4517), (G.d f2010)⟩
      · exact h
    have f2012 : G.Pos (G.R b) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl g2011
    have f2013 : G.Pos b (G.R (G.R y)) (G.R b) := G.gpp g2008 (G.d f871) g2011 cf.d2 (G.d f863)
    have f2017 : G.Pos (G.R (G.R b)) (G.R y) f := G.rotP rfl rfl (G.cube f).symm f2012
    have f2018 : G.Pos (G.R b) y (G.R (G.R b)) := G.gpp f2009 (G.c f1744) f2012 f187 f1769
    have f2026 : G.Pos (G.R (G.R b)) (G.R y) b := G.gpp f2010 (G.d f917) f2017 f1334 f1833
    have f2030 : G.Pos (G.R (G.R b)) (G.R u) y := G.gpq (G.d f886) (G.d f2018) (G.c f2007) (G.c f822) (G.c f820)
    have g2038 : G.Pos b (G.R (G.R f)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR mf)) (G.memR my) (Dis.n02 disbf) (Dis.n01 disby) (Dis.n21 disfy) with h | h
      · exact h
      · exfalso
        have f3608 : G.Pos b (G.R y) a := G.gpq (G.c f1996) f85 (G.d f1450) h (G.d f1456)
        have f3609 : G.Pos b (G.R y) u := G.gpp h (G.c cu.c1) f3608 (G.c ruf.u2) f85
        have f3612 : G.Pos b (G.R y) (G.R (G.R d)) := G.gpp h f242 f3608 (G.c f1831) f85
        have f3613 : G.Pos b (G.R y) (G.R (G.R e)) := G.gpp h f83 f3608 (G.c f1841) f85
        have f3621 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpm (G.d f1307) (G.d h) (G.d f2010) (G.c f85) (G.c f1334)
        have f3638 : G.Pos (G.R (G.R f)) (G.R y) u := G.gpm (G.d f1743) (G.d h) (G.d f2010) (G.d ruf.u2) (G.c f1334)
        have f3641 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpm (G.d f1830) (G.d h) (G.d f2010) (G.d f1831) (G.c f1334)
        have f3642 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpm (G.d f1840) (G.d h) (G.d f2010) (G.d f1841) (G.c f1334)
        have f3684 : G.Pos a u (G.R y) := G.gpq cu.c1 (G.d f3621) (G.d f3608) (G.d f1386) (G.d f85)
        have f3695 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq (G.d f242) (G.d f3621) (G.d f3608) (G.c f1829) (G.d f85)
        have f3698 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq (G.d f83) (G.d f3621) (G.d f3608) (G.d f1820) (G.d f85)
        have f3721 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.c f3608) (G.c tb.t2) (G.c ta.t0) (G.c f2026) (G.c tb.t0)
        have f3789 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq rud.u2 (G.d f3638) (G.d f3609) (G.c f1732) ruf.u2
        have f3790 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq rue.u2 (G.d f3638) (G.d f3609) (G.c f1739) ruf.u2
        have f3791 : G.Pos (G.R y) u (G.R (G.R b)) := G.gpq (G.d f3684) (G.c f2026) f3721 (G.c f3609) (G.c f3608)
        have f3794 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d f3789) (G.c f2026) f3791 (G.c f3612) (G.c f3609)
        have f3795 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R b)) := G.gpq (G.d f3790) (G.c f2026) f3791 (G.c f3613) (G.c f3609)
        have f3801 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpq f1789 (G.c f3794) (G.d f3612) (G.c f1788) (G.c f1066)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1296, (G.d f1337), (G.d f1386), f982, f3684, (G.c f1787), (G.c f1829), (G.c f934), f3695, (G.d f1820), (G.c f1141), f3698, (G.c f1307), (G.d f3621), (G.c f3721), (G.c f1729), (G.c f1732), (G.c f1723), f3789, (G.c f1739), (G.c f1734), f3790, (G.c f1743), (G.d f3638), (G.c f3791), (G.c f1818), (G.c f1788), f3801, (G.c f1830), (G.d f3641), (G.c f3794), (G.c f1840), (G.d f3642), (G.c f3795), (G.d f2010)⟩
    have f2039 : G.Pos (G.R b) f (G.R (G.R y)) := G.rotP rfl (G.cube f).symm rfl g2038
    have g2041 : G.Pos u (G.R u) y := by
      rcases G.gp mu (G.memR mu) my (rne01 nu) (Dis.n00 disuy) (Dis.n10 disuy) with h | h
      · exact h
      · exfalso
        have f3098 : G.Pos (G.R u) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl h
        have f3100 : G.Pos u y (G.R b) := G.gpp h (G.c f68) (G.c g1879) (G.d f221) (G.c f192)
        have f3101 : G.Pos u y (G.R (G.R b)) := G.gpp h (G.c f982) (G.c g1879) (G.d f993) (G.c f192)
        have f3102 : G.Pos u y (G.R (G.R u)) := G.gpp h (G.c f1120) (G.c g1879) (G.d f393) (G.c f192)
        have f3116 : G.Pos (G.R u) (G.R a) y := G.gpm (G.d h) (G.c f886) (G.c f172) (G.c f2030) f993
        have f3121 : G.Pos (G.R u) d y := G.gpq (G.d qud.t1) f3116 (G.d h) (G.d lud.v1) (G.c f172)
        have f3123 : G.Pos (G.R u) e y := G.gpq (G.d que.t1) f3116 (G.d h) (G.d lue.v1) (G.c f172)
        have f3125 : G.Pos (G.R u) f y := G.gpq (G.d quf.t1) f3116 (G.d h) (G.d luf.v1) (G.c f172)
        have f3128 : G.Pos (G.R u) b y := G.gpm (G.d h) (G.c f912) (G.c f111) (G.c f2030) f993
        have f3133 : G.Pos (G.R (G.R u)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f3098
        have f3180 : G.Pos (G.R b) (G.R a) y := G.gpm (G.d f3100) f820 (G.c f74) f2018 f1067
        have f3187 : G.Pos (G.R b) f y := G.gpq (G.c f188) f3180 (G.d f3100) (G.c f60) (G.c f74)
        have f3189 : G.Pos (G.R b) b y := G.gpm (G.d f3100) f821 (G.c f882) f2018 f1067
        have f3228 : G.Pos u (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f3133) f3101 (G.d f1432) (G.d f1859) f3102
        have f3233 : G.Pos u (G.R (G.R y)) d := G.gpn f1041 (G.d f1859) f1910 f3228 f3101
        have f3462 : G.Pos d b y := G.gpn (G.c g1888) (G.d rud.v0) (G.c f3121) (G.c f53) (G.c lud.u1)
        have f3463 : G.Pos d e y := G.gpn (G.c g1888) (G.d bude.v0) (G.c f3121) (G.d lde.u0) (G.c lud.u1)
        have f3464 : G.Pos d f y := G.gpn (G.c g1888) (G.d budf.v0) (G.c f3121) (G.d ldf.u0) (G.c lud.u1)
        have f3467 : G.Pos e b y := G.gpn (G.c g1894) (G.d rue.v0) (G.c f3123) (G.c f54) (G.c lue.u1)
        have f3468 : G.Pos e f y := G.gpn (G.c g1894) (G.d buef.v0) (G.c f3123) (G.d lef.u0) (G.c lue.u1)
        have f3471 : G.Pos f b y := G.gpn (G.c g1900) (G.d ruf.v0) (G.c f3125) (G.c f55) (G.c luf.u1)
        have f3472 : G.Pos f (G.R (G.R y)) (G.R u) := G.gpq (G.d g2008) (G.c f3125) (G.d ruf.v0) (G.d f1874) f3471
        have f3475 : G.Pos b (G.R (G.R y)) (G.R u) := G.gpp (G.d f1856) (G.c f87) f2013 (G.c f3128) (G.c f3189)
        have f3476 : G.Pos (G.R u) d (G.R (G.R y)) := G.gpp (G.c rud.v0) (G.d f1860) f3121 (G.d f3475) f3128
        have f3477 : G.Pos (G.R u) e (G.R (G.R y)) := G.gpp (G.c rue.v0) (G.d f1860) f3123 (G.d f3475) f3128
        have f3569 : G.Pos f (G.R (G.R y)) d := G.gpp (G.d f1874) (G.d rdf.v0) (G.c f2039) (G.c f3464) (G.c f3187)
        have f3570 : G.Pos f (G.R (G.R y)) e := G.gpp (G.d f1874) (G.d ref.v0) (G.c f2039) (G.c f3468) (G.c f3187)
        have f3573 : G.Pos b (G.R (G.R y)) d := G.gpp (G.d f1856) cd.d2 f2013 (G.c f3462) (G.c f3189)
        have f3574 : G.Pos b (G.R (G.R y)) e := G.gpp (G.d f1856) ce.d2 f2013 (G.c f3467) (G.c f3189)
        have f3598 : G.Pos d e (G.R (G.R y)) := G.gpq (G.d bude.u0) (G.d f3573) (G.d f3233) (G.c rde.u0) (G.d rud.u0)
        exact G.no7 mb (G.memR (G.memR my)) my (G.memR mu) md me mf
          ⟨(G.d f1856), f3475, f3573, f3574, g2008, (G.c f3128), (G.c f3462), (G.c f3467), (G.c f3471), rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, f1860, f1868, f1871, f1874, (G.d f3476), (G.d f3477), (G.c f3472), (G.d f3598), (G.c f3569), (G.c f3570), (G.d f3121), (G.d f3123), (G.d f3125), (G.d f3463), (G.d f3464), (G.d f3468), (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
    have f2042 : G.Pos (G.R u) (G.R (G.R u)) (G.R y) := G.rotP rfl rfl rfl g2041
    have f2044 : G.Pos (G.R u) y a := G.gpp (G.c f2030) (G.d f192) (G.c g2041) (G.c f979) f993
    have f2048 : G.Pos (G.R u) (G.R (G.R a)) (G.R y) := G.gpp (G.d f923) (G.c f1880) (G.c f86) f2042 (G.c f928)
    have g2056 : G.Pos u (G.R u) (G.R y) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exact h
      · exfalso
        have f2920 : G.Pos u a (G.R y) := G.gpm (G.d tu.t0) (G.c f192) (G.c g1879) h g2041
        have f2922 : G.Pos u (G.R y) b := G.gpn (G.d g1906) h (G.d f111) (G.d tu.t0) g2041
        have f2923 : G.Pos u (G.R y) v := G.gpn f1908 h quv.t1 (G.d tu.t0) g2041
        have f2924 : G.Pos u (G.R y) w := G.gpn f1909 h quw.t1 (G.d tu.t0) g2041
        have f2927 : G.Pos u (G.R y) f := G.gpn f1912 h quf.t1 (G.d tu.t0) g2041
        have f2954 : G.Pos a (G.R y) b := G.gpn (G.c f1913) (G.c f2920) cu.c1 (G.d ta.t0) g1879
        have f2955 : G.Pos a (G.R y) v := G.gpn g1882 (G.c f2920) luv.u0 (G.d ta.t0) g1879
        have f2956 : G.Pos a (G.R y) w := G.gpn g1885 (G.c f2920) luw.u0 (G.d ta.t0) g1879
        have f2959 : G.Pos a (G.R y) f := G.gpn g1900 (G.c f2920) luf.u0 (G.d ta.t0) g1879
        have f2967 : G.Pos b v (G.R y) := G.gpq (G.c f1207) (G.d f2922) (G.c f1996) (G.c ruv.u0) (G.c f1164)
        have f2968 : G.Pos b w (G.R y) := G.gpq (G.c f1232) (G.d f2922) (G.c f1996) (G.c ruw.u0) (G.c f1164)
        have f2971 : G.Pos v (G.R y) w := G.gpq (G.d f2923) rvw.u0 (G.d buvw.u0) (G.c f2967) (G.d ruv.u0)
        have f2974 : G.Pos v (G.R y) f := G.gpq (G.d f2923) rvf.u0 (G.d buvf.u0) (G.c f2967) (G.d ruv.u0)
        have f2977 : G.Pos w (G.R y) f := G.gpq (G.d f2924) rwf.u0 (G.d buwf.u0) (G.c f2968) (G.d ruw.u0)
        exact G.no7 ma (G.memR my) mb mf mw mv mu
          ⟨f2954, f2959, f2956, f2955, (G.c f2920), (G.d f55), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g1990), (G.d f2968), (G.d f2967), (G.c f2922), (G.c f2977), (G.c f2974), (G.c f2927), (G.c f2971), (G.c f2924), (G.c f2923), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f2057 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl g2056
    have f2058 : G.Pos u (G.R (G.R y)) (G.R u) := G.gpn g2056 (G.d f1859) g2041 (G.d f801) (G.d tu.t0)
    have f2059 : G.Pos (G.R u) (G.R y) b := G.gpp (G.c g2056) (G.c f96) (G.c f1880) (G.c f111) (G.c f172)
    have f2060 : G.Pos (G.R u) (G.R y) v := G.gpp (G.c g2056) (G.d luv.v1) (G.c f1880) (G.d quv.t1) (G.c f172)
    have f2061 : G.Pos (G.R u) (G.R y) w := G.gpp (G.c g2056) (G.d luw.v1) (G.c f1880) (G.d quw.t1) (G.c f172)
    have f2062 : G.Pos (G.R u) (G.R y) d := G.gpp (G.c g2056) (G.d lud.v1) (G.c f1880) (G.d qud.t1) (G.c f172)
    have f2063 : G.Pos (G.R u) (G.R y) e := G.gpp (G.c g2056) (G.d lue.v1) (G.c f1880) (G.d que.t1) (G.c f172)
    have f2064 : G.Pos (G.R u) (G.R y) f := G.gpp (G.c g2056) (G.d luf.v1) (G.c f1880) (G.d quf.t1) (G.c f172)
    have f2065 : G.Pos (G.R y) u (G.R (G.R a)) := G.gpp (G.d g2056) (G.c ta.t2) (G.c tu.t0) (G.d f2048) (G.c tu.t1)
    have f2073 : G.Pos (G.R (G.R u)) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm f2057
    have f2074 : G.Pos (G.R u) a (G.R (G.R y)) := G.gpq (G.c f1121) (G.d f2058) f2057 (G.d f192) f393
    have f2098 : G.Pos b d (G.R y) := G.gpq rud.v0 (G.c f1996) (G.d f2059) f107 f108
    have f2099 : G.Pos b e (G.R y) := G.gpq rue.v0 (G.c f1996) (G.d f2059) f128 f108
    have f2100 : G.Pos b (G.R (G.R y)) (G.R u) := G.gpn (G.d f2059) f2013 (G.c f87) (G.d f798) f1992
    have f2103 : G.Pos (G.R u) d (G.R (G.R y)) := G.gpq f2062 (G.d f2100) (G.d f799) (G.c rud.v0) f2059
    have f2104 : G.Pos (G.R u) e (G.R (G.R y)) := G.gpq f2063 (G.d f2100) (G.d f799) (G.c rue.v0) f2059
    have f2105 : G.Pos (G.R u) f (G.R (G.R y)) := G.gpq f2064 (G.d f2100) (G.d f799) (G.c ruf.v0) f2059
    have f2114 : G.Pos (G.R y) v (G.R (G.R a)) := G.gpp (G.c f2060) (G.c ta.t2) (G.c tv.t0) (G.d f2048) (G.c tu.t1)
    have f2122 : G.Pos (G.R y) w (G.R (G.R a)) := G.gpp (G.c f2061) (G.c ta.t2) (G.c tw.t0) (G.d f2048) (G.c tu.t1)
    have f2128 : G.Pos d (G.R y) e := G.gpm f120 (G.d f2062) (G.d f1893) (G.d bude.v0) f117
    have f2129 : G.Pos d (G.R y) f := G.gpm f121 (G.d f2062) (G.d f1893) (G.d budf.v0) f117
    have f2130 : G.Pos e (G.R y) f := G.gpm f154 (G.d f2063) (G.d f1899) (G.d buef.v0) f151
    have f2140 : G.Pos u y (G.R (G.R b)) := G.gpp (G.c f2073) (G.c f982) (G.c g1879) (G.d f1432) (G.c f1120)
    have f2143 : G.Pos u y (G.R (G.R d)) := G.gpp (G.c f2073) (G.c f1296) (G.c g1879) (G.d f1623) (G.c f1120)
    have f2144 : G.Pos u y (G.R (G.R e)) := G.gpp (G.c f2073) f1337 (G.c g1879) (G.d f1636) (G.c f1120)
    have f2145 : G.Pos u y (G.R (G.R f)) := G.gpp (G.c f2073) f1386 (G.c g1879) (G.d f1649) (G.c f1120)
    have f2209 : G.Pos b (G.R (G.R y)) d := G.gpn f2098 f2013 cd.d2 (G.d f798) f1992
    have f2210 : G.Pos d e (G.R (G.R y)) := G.gpq f2128 (G.d f2209) (G.d f810) (G.c rde.u0) (G.c f2098)
    have f2211 : G.Pos d f (G.R (G.R y)) := G.gpq f2129 (G.d f2209) (G.d f810) (G.c rdf.u0) (G.c f2098)
    have f2212 : G.Pos b (G.R (G.R y)) e := G.gpn f2099 f2013 ce.d2 (G.d f798) f1992
    have f2213 : G.Pos e f (G.R (G.R y)) := G.gpq f2130 (G.d f2212) (G.d f813) (G.c ref.u0) (G.c f2099)
    have f2224 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.gpq f1723 (G.c f2007) (G.d f2140) (G.d f1495) (G.d f1036)
    have f2225 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1734 (G.c f2007) (G.d f2140) f1794 (G.d f1036)
    have f2226 : G.Pos (G.R (G.R b)) (G.R y) u := G.gpn (G.d f2140) f2026 (G.c cu.c3) (G.d tb.t2) f2003
    have f2229 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq f2143 (G.d f2226) (G.d tu.t0) (G.c f1723) f2140
    have f2230 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq f2144 (G.d f2226) (G.d tu.t0) (G.c f1734) f2140
    have f2231 : G.Pos u (G.R (G.R f)) (G.R y) := G.gpq f2145 (G.d f2226) (G.d tu.t0) (G.c f1743) f2140
    have f2232 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpm (G.c f1801) (G.d f2143) (G.d f1892) (G.d f1729) (G.d f1168)
    have f2233 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpm (G.c f1821) (G.d f2143) (G.d f1892) (G.d f1732) (G.d f1168)
    have f2234 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm (G.c f1844) (G.d f2144) (G.d f1898) (G.d f1739) (G.d f1170)
    have f2264 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn f2224 f2026 f1066 (G.d tb.t2) f2003
    have f2265 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpq f2232 (G.d f2264) (G.d td.t2) (G.c f1788) (G.c f2224)
    have f2266 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R y) := G.gpq f2233 (G.d f2264) (G.d td.t2) (G.c f1830) (G.c f2224)
    have f2267 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn f2225 f2026 f1148 (G.d tb.t2) f2003
    have f2268 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R y) := G.gpq f2234 (G.d f2267) (G.d te.t2) (G.c f1840) (G.c f2225)
    have g2269 : G.Pos u (G.R y) v := by
      rcases G.gp mu mv (G.memR my) (Dis.n00 disuv) (Dis.n01 disuy) (Dis.n01 disvy) with h | h
      · exfalso
        have f2828 : G.Pos u (G.R y) a := G.gpm (G.c f1114) h (G.c f2065) (G.d luv.u0) f1165
        have f2852 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.c f2828) (G.c tb.t2) (G.c ta.t0) (G.c f2226) (G.c tu.t0)
        have f2855 : G.Pos (G.R y) a (G.R (G.R d)) := G.gpp (G.c f2828) (G.c td.t2) (G.c ta.t0) (G.d f2229) (G.c tu.t0)
        have f2856 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.c f2828) (G.c te.t2) (G.c ta.t0) (G.d f2230) (G.c tu.t0)
        have f2857 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.c f2828) (G.c tf.t2) (G.c ta.t0) (G.d f2231) (G.c tu.t0)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1296, (G.d f1337), (G.d f1386), f982, (G.d f2828), (G.c f1787), (G.c f1829), (G.c f934), (G.c f2855), (G.d f1820), (G.c f1141), (G.c f2856), (G.c f1307), (G.c f2857), (G.c f2852), (G.c f1729), (G.c f1732), (G.c f1723), f2229, (G.c f1739), (G.c f1734), f2230, (G.c f1743), f2231, (G.d f2226), (G.c f1818), (G.c f1788), f2265, (G.c f1830), f2266, (G.d f2264), (G.c f1840), f2268, (G.d f2267), (G.d f2010)⟩
      · exact h
    have f2271 : G.Pos u (G.R y) b := G.gpn f1164 g2269 ruv.u0 (G.c f2065) f1165
    have f2272 : G.Pos u (G.R y) w := G.gpn f1166 g2269 buvw.u0 (G.c f2065) f1165
    have f2273 : G.Pos u (G.R y) d := G.gpn f1167 g2269 buvd.u0 (G.c f2065) f1165
    have f2276 : G.Pos v (G.R y) b := G.gpm (G.d ruv.u0) (G.c f2114) (G.d g2269) f1207 (G.c f1165)
    have f2277 : G.Pos v (G.R y) w := G.gpm (G.d buvw.u0) (G.c f2114) (G.d g2269) f1208 (G.c f1165)
    have f2278 : G.Pos v (G.R y) d := G.gpm (G.d buvd.u0) (G.c f2114) (G.d g2269) f1209 (G.c f1165)
    have f2292 : G.Pos b w (G.R y) := G.gpq (G.c f1232) (G.d f2271) (G.c f1996) (G.c ruw.u0) (G.c f1164)
    have f2313 : G.Pos w (G.R y) d := G.gpm (G.d buwd.u0) (G.c f2122) (G.d f2272) f1233 (G.c f1166)
    have g2398 : G.Pos u (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mu (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disud) (Dis.n02 disuy) (Dis.n22 disdy) with h | h
      · exfalso
        have f2609 : G.Pos (G.R u) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f2635 : G.Pos (G.R u) b y := G.gpm f2609 (G.c f99) (G.c rud.v0) f2044 (G.d lud.u1)
        have f2640 : G.Pos (G.R u) e y := G.gpm f2609 (G.d lue.u1) (G.c bude.v0) f2044 (G.d lud.u1)
        have f2642 : G.Pos (G.R u) f y := G.gpm f2609 (G.d luf.u1) (G.c budf.v0) f2044 (G.d lud.u1)
        have f2645 : G.Pos d b y := G.gpn (G.c g1888) (G.d rud.v0) (G.c f2609) (G.c f53) (G.c lud.u1)
        have f2650 : G.Pos d e y := G.gpn (G.c g1888) (G.d bude.v0) (G.c f2609) (G.d lde.u0) (G.c lud.u1)
        have f2652 : G.Pos d f y := G.gpn (G.c g1888) (G.d budf.v0) (G.c f2609) (G.d ldf.u0) (G.c lud.u1)
        have f2744 : G.Pos b y e := G.gpp (G.c f2635) f54 (G.d f1913) rue.v0 f99
        have f2746 : G.Pos b y f := G.gpp (G.c f2635) f55 (G.d f1913) ruf.v0 f99
        have f2776 : G.Pos e f y := G.gpn (G.c g1894) (G.d buef.v0) (G.c f2640) (G.d lef.u0) (G.c lue.u1)
        exact G.no7 mb (G.memR (G.memR my)) my (G.memR mu) md me mf
          ⟨(G.d f1856), f2100, f2209, f2212, g2008, (G.c f2635), (G.c f2645), f2744, f2746, rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, f1860, f1868, f1871, f1874, (G.d f2103), (G.d f2104), (G.d f2105), (G.d f2210), (G.d f2211), (G.d f2213), (G.d f2609), (G.d f2640), (G.d f2642), (G.d f2650), (G.d f2652), (G.d f2776), (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
      · exact h
    have f2400 : G.Pos (G.R (G.R d)) a (G.R (G.R y)) := G.gpp (G.d f1296) (G.c f1890) (G.c f1103) (G.d g2398) (G.c f1161)
    have g2428 : G.Pos a (G.R a) (G.R y) := by
      rcases G.gp ma (G.memR ma) (G.memR my) (rne01 na) (Dis.n01 disay) (Dis.n11 disay) with h | h
      · exact h
      · exfalso
        have f2572 : G.Pos a (G.R y) b := G.gpn (G.c f1913) h hab.t1 (G.d ta.t0) h1876
        have f2573 : G.Pos a (G.R y) u := G.gpn g1879 h cu.c2 (G.d ta.t0) h1876
        have f2574 : G.Pos a (G.R y) v := G.gpn g1882 h cv.c2 (G.d ta.t0) h1876
        have f2575 : G.Pos a (G.R y) w := G.gpn g1885 h cw.c2 (G.d ta.t0) h1876
        have f2576 : G.Pos a (G.R y) d := G.gpn g1888 h cd.d3 (G.d ta.t0) h1876
        exact G.no7 ma (G.memR my) mb md mw mv mu
          ⟨f2572, f2576, f2575, f2574, f2573, (G.d f53), cw.c1, cv.c1, cu.c1, lwd.u0, lvd.u0, lud.u0, lvw.u0, luw.u0, luv.u0, (G.d f2098), (G.d f2292), (G.c f2276), (G.c f2271), (G.c f2313), (G.c f2278), (G.c f2273), (G.c f2277), (G.c f2272), (G.c g2269), (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwd.u0), (G.c buwd.u0), (G.c buvd.u0), (G.c buvw.u0)⟩
    have f2430 : G.Pos a (G.R u) (G.R y) := G.gpq (G.d f165) (G.d ta.t0) g2428 (G.d f2044) h1876
    have f2431 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn g2428 (G.c f2074) (G.d f165) (G.d f795) f2430
    have f2439 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm g2428 (G.c f2400) f1376 (G.d f795) f2431
    have f2479 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.d f2439) (G.c tb.t2) (G.c ta.t0) (G.c f2264) (G.c td.t2)
    have f2480 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.d f2439) (G.c te.t2) (G.c ta.t0) (G.d f2265) (G.c td.t2)
    have f2481 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.d f2439) (G.c tf.t2) (G.c ta.t0) (G.d f2266) (G.c td.t2)
    have g2503 : G.Pos a (G.R y) b := by
      rcases G.gp ma mb (G.memR my) (Dis.n00 disab) (Dis.n01 disay) (Dis.n01 disby) with h | h
      · exfalso
        have f2531 : G.Pos a u (G.R y) := G.gpq cu.c1 g2428 h cu.c2 hab.t1
        have f2532 : G.Pos a v (G.R y) := G.gpq cv.c1 g2428 h cv.c2 hab.t1
        have f2533 : G.Pos a w (G.R y) := G.gpq cw.c1 g2428 h cw.c2 hab.t1
        have f2534 : G.Pos a d (G.R y) := G.gpq (G.d f53) g2428 h cd.d3 hab.t1
        exact G.no7 ma mb md mw mv mu (G.memR my)
          ⟨(G.d f53), cw.c1, cv.c1, cu.c1, h, lwd.u0, lvd.u0, lud.u0, f2534, lvw.u0, luw.u0, f2533, luv.u0, f2532, f2531, (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), f2098, (G.c rvw.u0), (G.c ruw.u0), f2292, (G.c ruv.u0), (G.d f2276), (G.d f2271), (G.c bvwd.u0), (G.c buwd.u0), (G.d f2313), (G.c buvd.u0), (G.d f2278), (G.d f2273), (G.c buvw.u0), (G.d f2277), (G.d f2272), (G.d g2269)⟩
      · exact h
    rcases G.gp ma mu (G.memR my) (Dis.n00 disau) (Dis.n01 disay) (Dis.n01 disuy) with h | h
    · exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
        ⟨f1296, (G.d f1337), (G.d f1386), f982, h, (G.c f1787), (G.c f1829), (G.c f934), f2439, (G.d f1820), (G.c f1141), (G.c f2480), (G.c f1307), (G.c f2481), (G.c f2479), (G.c f1729), (G.c f1732), (G.c f1723), f2229, (G.c f1739), (G.c f1734), f2230, (G.c f1743), f2231, (G.d f2226), (G.c f1818), (G.c f1788), f2265, (G.c f1830), f2266, (G.d f2264), (G.c f1840), f2268, (G.d f2267), (G.d f2010)⟩
    · have f2514 : G.Pos a (G.R y) v := G.gpn cv.c2 h luv.u0 g2428 cu.c2
      have f2515 : G.Pos a (G.R y) w := G.gpn cw.c2 h luw.u0 g2428 cu.c2
      have f2516 : G.Pos a (G.R y) d := G.gpn cd.d3 h lud.u0 g2428 cu.c2
      exact G.no7 ma (G.memR my) mb md mw mv mu
        ⟨g2503, f2516, f2515, f2514, h, (G.d f53), cw.c1, cv.c1, cu.c1, lwd.u0, lvd.u0, lud.u0, lvw.u0, luw.u0, luv.u0, (G.d f2098), (G.d f2292), (G.c f2276), (G.c f2271), (G.c f2313), (G.c f2278), (G.c f2273), (G.c f2277), (G.c f2272), (G.c g2269), (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwd.u0), (G.c buwd.u0), (G.c buvd.u0), (G.c buvw.u0)⟩
  · have h13542 := h
    have f13543 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl h13542
    have f13544 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f13543
    have g13545 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR (G.memR mb)) (G.memR (G.memR my)) (Dis.n02 disab) (Dis.n02 disay) (Dis.n22 disby) with h | h
      · exact h
      · exfalso
        have f19501 : G.Pos (G.R a) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm h
        have f19502 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f144) h f1112 (G.d f13544) (G.d f885)
        have f19503 : G.Pos a b (G.R (G.R y)) := G.gpp hab.t1 h (G.c f902) f19502 f1112
        have f19504 : G.Pos a u (G.R (G.R y)) := G.gpp cu.c2 h f982 f19502 f1112
        have f19505 : G.Pos a v (G.R (G.R y)) := G.gpp cv.c2 h f983 f19502 f1112
        have f19506 : G.Pos a w (G.R (G.R y)) := G.gpp cw.c2 h f984 f19502 f1112
        have f19507 : G.Pos a d (G.R (G.R y)) := G.gpp cd.d3 h f985 f19502 f1112
        have f19521 : G.Pos (G.R (G.R y)) (G.R (G.R b)) b := G.gpq f1855 (G.d f19503) f1856 (G.c h) f1853
        have f19536 : G.Pos (G.R (G.R a)) (G.R y) (G.R b) := G.rotP rfl rfl rfl f19501
        have f19537 : G.Pos (G.R a) (G.R (G.R a)) y := G.gpp f144 f19501 f78 (G.d h13542) (G.d hab.t1)
        have f19553 : G.Pos (G.R a) b (G.R y) := G.gpm (G.d ta.t1) f78 f19501 f13543 f19537
        have f19554 : G.Pos y b a := G.gpq tb.t0 (G.c h13542) ta.t0 (G.c f19501) ta.t1
        have f19571 : G.Pos a y u := G.gpn f19504 h13542 cu.c2 (G.d f1853) f19502
        have f19572 : G.Pos a y v := G.gpn f19505 h13542 cv.c2 (G.d f1853) f19502
        have f19573 : G.Pos a y w := G.gpn f19506 h13542 cw.c2 (G.d f1853) f19502
        have f19574 : G.Pos a y d := G.gpn f19507 h13542 cd.d3 (G.d f1853) f19502
        have f19580 : G.Pos b (G.R (G.R y)) u := G.gpp (G.d f19521) (G.c cu.c1) (G.c f19503) cu.c3 (G.d f902)
        have f19581 : G.Pos b (G.R (G.R y)) v := G.gpp (G.d f19521) (G.c cv.c1) (G.c f19503) cv.c3 (G.d f902)
        have f19582 : G.Pos b (G.R (G.R y)) w := G.gpp (G.d f19521) (G.c cw.c1) (G.c f19503) cw.c3 (G.d f902)
        have f19586 : G.Pos b u y := G.gpq f19580 (G.c f19554) (G.d f1856) (G.c cu.c1) (G.c f19503)
        have f19587 : G.Pos b v y := G.gpq f19581 (G.c f19554) (G.d f1856) (G.c cv.c1) (G.c f19503)
        have f19588 : G.Pos b w y := G.gpq f19582 (G.c f19554) (G.d f1856) (G.c cw.c1) (G.c f19503)
        have f19589 : G.Pos u v (G.R (G.R y)) := G.gpm (G.d f19580) (G.d luv.u0) ruv.u0 (G.c f19504) (G.d cu.c1)
        have f19590 : G.Pos u w (G.R (G.R y)) := G.gpm (G.d f19580) (G.d luw.u0) ruw.u0 (G.c f19504) (G.d cu.c1)
        have f19591 : G.Pos u d (G.R (G.R y)) := G.gpm (G.d f19580) (G.d lud.u0) rud.u0 (G.c f19504) (G.d cu.c1)
        have f19595 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f1859) (G.d f19571) f19589 (G.c f19504)
        have f19596 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f1859) (G.d f19571) f19590 (G.c f19504)
        have f19597 : G.Pos u y d := G.gpm (G.d lud.u0) (G.d f1859) (G.d f19571) f19591 (G.c f19504)
        have f19600 : G.Pos v w (G.R (G.R y)) := G.gpm (G.d f19581) (G.d lvw.u0) rvw.u0 (G.c f19505) (G.d cv.c1)
        have f19601 : G.Pos v d (G.R (G.R y)) := G.gpm (G.d f19581) (G.d lvd.u0) rvd.u0 (G.c f19505) (G.d cv.c1)
        have f19605 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f1862) (G.d f19572) f19600 (G.c f19505)
        have f19606 : G.Pos v y d := G.gpm (G.d lvd.u0) (G.d f1862) (G.d f19572) f19601 (G.c f19505)
        have f19609 : G.Pos w d (G.R (G.R y)) := G.gpm (G.d f19582) (G.d lwd.u0) rwd.u0 (G.c f19506) (G.d cw.c1)
        have f19613 : G.Pos w y d := G.gpm (G.d lwd.u0) (G.d f1865) (G.d f19573) f19609 (G.c f19506)
        have f19685 : G.Pos (G.R (G.R a)) b (G.R y) := G.gpp (G.c f78) f19536 (G.c f79) (G.d f13543) (G.d f67)
        have f19788 : G.Pos b (G.R y) d := G.gpp (G.c f19553) f107 (G.c f19685) cd.d1 (G.d f78)
        have f19791 : G.Pos b d y := G.gpm (G.d f19501) f19788 cd.d1 (G.d tb.t0) (G.c f19553)
        exact G.no7 ma my mb md mw mv mu
          ⟨(G.d f19554), f19574, f19573, f19572, f19571, (G.d f53), cw.c1, cv.c1, cu.c1, lwd.u0, lvd.u0, lud.u0, lvw.u0, luw.u0, luv.u0, (G.d f19791), (G.d f19588), (G.d f19587), (G.d f19586), (G.c f19613), (G.c f19606), (G.c f19597), (G.c f19605), (G.c f19596), (G.c f19595), (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwd.u0), (G.c buwd.u0), (G.c buvd.u0), (G.c buvw.u0)⟩
    have f13546 : G.Pos (G.R a) b y := G.rotP rfl (G.cube b).symm (G.cube y).symm g13545
    have f13550 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1103) g13545 (G.d f13544) (G.c f934) (G.d f885)
    have f13551 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1150) g13545 (G.d f13544) (G.c f1141) (G.d f885)
    have f13552 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpq (G.d f1371) g13545 (G.d f13544) (G.c f1307) (G.d f885)
    have f13553 : G.Pos (G.R (G.R a)) (G.R b) (G.R y) := G.rotP rfl rfl rfl f13546
    have f13557 : G.Pos (G.R a) d y := G.gpq (G.d cd.d3) f13546 (G.d h13542) (G.c cd.d1) (G.d hab.t1)
    have f13558 : G.Pos (G.R a) e y := G.gpq (G.d ce.d3) f13546 (G.d h13542) (G.c ce.d1) (G.d hab.t1)
    have f13559 : G.Pos (G.R a) f y := G.gpq (G.d cf.d3) f13546 (G.d h13542) (G.c cf.d1) (G.d hab.t1)
    have f13560 : G.Pos (G.R (G.R a)) (G.R u) (G.R y) := G.gpq (G.d f86) f13553 (G.d f13543) (G.d f254) (G.d f67)
    have f13561 : G.Pos (G.R (G.R a)) (G.R v) (G.R y) := G.gpq (G.d f89) f13553 (G.d f13543) (G.d f256) (G.d f67)
    have f13562 : G.Pos (G.R (G.R a)) (G.R w) (G.R y) := G.gpq (G.d f92) f13553 (G.d f13543) (G.d f388) (G.d f67)
    have g13566 : G.Pos a y (G.R u) := by
      rcases G.gp ma (G.memR mu) my (Dis.n01 disau) (Dis.n00 disay) (Dis.n10 disuy) with h | h
      · exfalso
        have f18903 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f144) (G.c f891) h13542 (G.d f165)
        have f18904 : G.Pos a y b := G.gpn (G.d f99) h13542 hab.t1 h (G.d f165)
        have f18907 : G.Pos a y u := G.gpn f192 h13542 cu.c2 h (G.d f165)
        have f18909 : G.Pos a y v := G.gpn luv.u1 h13542 cv.c2 h (G.d f165)
        have f18912 : G.Pos a y w := G.gpn luw.u1 h13542 cw.c2 h (G.d f165)
        have f18915 : G.Pos a y d := G.gpn lud.u1 h13542 cd.d3 h (G.d f165)
        have f18924 : G.Pos a (G.R u) (G.R (G.R y)) := G.gpp (G.c f891) (G.d f1853) h (G.d f13544) f18903
        have f18925 : G.Pos a (G.R y) (G.R u) := G.gpn h (G.d f795) f18924 (G.d ta.t0) (G.d f1853)
        have f18926 : G.Pos (G.R u) (G.R (G.R a)) y := G.gpn (G.d tu.t1) (G.d f891) (G.c h) (G.c f13560) (G.d f18925)
        have f18928 : G.Pos y b (G.R u) := G.gpq tb.t0 (G.d h) tu.t1 (G.c f18904) ta.t0
        have f18980 : G.Pos (G.R (G.R a)) y (G.R a) := G.gpp (G.c f18903) (G.d f86) (G.c f18926) (G.c f144) f891
        have f18981 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f18903) (G.c f166) f18980 (G.d f1116) (G.c f144)
        have f18982 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f18903) (G.c f168) f18980 (G.d f1118) (G.c f144)
        have f18987 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f18903) (G.d f108) (G.c f18926) f1450 f891
        have f18989 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f18903) (G.d f901) (G.c f18926) (G.d f1114) f891
        have f19044 : G.Pos b u y := G.gpq (G.c f1164) (G.d f18904) (G.d f18987) (G.c cu.c1) (G.d f1450)
        have f19046 : G.Pos b v y := G.gpq (G.c f1207) (G.d f18904) (G.d f18987) (G.c cv.c1) (G.d f1450)
        have f19048 : G.Pos b w y := G.gpq (G.c f1232) (G.d f18904) (G.d f18987) (G.c cw.c1) (G.d f1450)
        have f19054 : G.Pos b d y := G.gpq rud.v0 (G.d f18904) (G.c f18928) f53 f99
        have f19108 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f18989) (G.d f18907) f1165 (G.c f1114)
        have f19109 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f18989) (G.d f18907) f1166 (G.c f1114)
        have f19110 : G.Pos u y d := G.gpm (G.d lud.u0) (G.d f18989) (G.d f18907) f1167 (G.c f1114)
        have f19115 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f18981) (G.d f18909) f1208 (G.c f1116)
        have f19116 : G.Pos v y d := G.gpm (G.d lvd.u0) (G.d f18981) (G.d f18909) f1209 (G.c f1116)
        have f19131 : G.Pos w y d := G.gpm (G.d lwd.u0) (G.d f18982) (G.d f18912) f1233 (G.c f1118)
        exact G.no7 ma my mb md mw mv mu
          ⟨f18904, f18915, f18912, f18909, f18907, (G.d f53), cw.c1, cv.c1, cu.c1, lwd.u0, lvd.u0, lud.u0, lvw.u0, luw.u0, luv.u0, (G.d f19054), (G.d f19048), (G.d f19046), (G.d f19044), (G.c f19131), (G.c f19116), (G.c f19110), (G.c f19115), (G.c f19109), (G.c f19108), (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwd.u0), (G.c buwd.u0), (G.c buvd.u0), (G.c buvw.u0)⟩
      · exact h
    have f13567 : G.Pos (G.R a) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl g13566
    have f13568 : G.Pos (G.R (G.R a)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f13567
    have g13569 : G.Pos a y (G.R v) := by
      rcases G.gp ma (G.memR mv) my (Dis.n01 disav) (Dis.n00 disay) (Dis.n10 disvy) with h | h
      · exfalso
        have f18307 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f144) (G.c f892) h13542 (G.d f167)
        have f18308 : G.Pos a y b := G.gpn (G.d f100) h13542 hab.t1 h (G.d f167)
        have f18311 : G.Pos a y u := G.gpn f193 h13542 cu.c2 h (G.d f167)
        have f18313 : G.Pos a y v := G.gpn (G.d f20) h13542 cv.c2 h (G.d f167)
        have f18315 : G.Pos a y w := G.gpn lvw.u1 h13542 cw.c2 h (G.d f167)
        have f18318 : G.Pos a y d := G.gpn lvd.u1 h13542 cd.d3 h (G.d f167)
        have f18327 : G.Pos a (G.R v) (G.R (G.R y)) := G.gpp (G.c f892) (G.d f1853) h (G.d f13544) f18307
        have f18328 : G.Pos a (G.R y) (G.R v) := G.gpn h (G.d f795) f18327 (G.d ta.t0) (G.d f1853)
        have f18329 : G.Pos (G.R v) (G.R (G.R a)) y := G.gpn (G.d tv.t1) (G.d f892) (G.c h) (G.c f13561) (G.d f18328)
        have f18331 : G.Pos y b (G.R v) := G.gpq tb.t0 (G.d h) tv.t1 (G.c f18308) ta.t0
        have f18382 : G.Pos (G.R (G.R a)) y (G.R a) := G.gpp (G.c f18307) (G.d f89) (G.c f18329) (G.c f144) f892
        have f18383 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f18307) (G.c f168) f18382 (G.d f1118) (G.c f144)
        have f18388 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f18307) (G.d f109) (G.c f18329) f1450 f892
        have f18390 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f18307) (G.c f224) (G.c f18329) (G.d f1114) f892
        have f18392 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f18307) (G.c f248) (G.c f18329) (G.d f1116) f892
        have f18443 : G.Pos b u y := G.gpq (G.c f1164) (G.d f18308) (G.d f18388) (G.c cu.c1) (G.d f1450)
        have f18445 : G.Pos b v y := G.gpq (G.c f1207) (G.d f18308) (G.d f18388) (G.c cv.c1) (G.d f1450)
        have f18447 : G.Pos b w y := G.gpq (G.c f1232) (G.d f18308) (G.d f18388) (G.c cw.c1) (G.d f1450)
        have f18453 : G.Pos b d y := G.gpq rvd.v0 (G.d f18308) (G.c f18331) f53 f100
        have f18507 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f18390) (G.d f18311) f1165 (G.c f1114)
        have f18508 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f18390) (G.d f18311) f1166 (G.c f1114)
        have f18509 : G.Pos u y d := G.gpm (G.d lud.u0) (G.d f18390) (G.d f18311) f1167 (G.c f1114)
        have f18515 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f18392) (G.d f18313) f1208 (G.c f1116)
        have f18516 : G.Pos v y d := G.gpm (G.d lvd.u0) (G.d f18392) (G.d f18313) f1209 (G.c f1116)
        have f18522 : G.Pos w y d := G.gpm (G.d lwd.u0) (G.d f18383) (G.d f18315) f1233 (G.c f1118)
        exact G.no7 ma my mb md mw mv mu
          ⟨f18308, f18318, f18315, f18313, f18311, (G.d f53), cw.c1, cv.c1, cu.c1, lwd.u0, lvd.u0, lud.u0, lvw.u0, luw.u0, luv.u0, (G.d f18453), (G.d f18447), (G.d f18445), (G.d f18443), (G.c f18522), (G.c f18516), (G.c f18509), (G.c f18515), (G.c f18508), (G.c f18507), (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwd.u0), (G.c buwd.u0), (G.c buvd.u0), (G.c buvw.u0)⟩
      · exact h
    have f13570 : G.Pos (G.R a) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl g13569
    have f13571 : G.Pos (G.R (G.R a)) (G.R (G.R y)) v := G.rotP rfl rfl (G.cube v).symm f13570
    have g13572 : G.Pos a y (G.R w) := by
      rcases G.gp ma (G.memR mw) my (Dis.n01 disaw) (Dis.n00 disay) (Dis.n10 diswy) with h | h
      · exfalso
        have f17714 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f144) (G.c f893) h13542 (G.d f169)
        have f17715 : G.Pos a y b := G.gpn (G.d f101) h13542 hab.t1 h (G.d f169)
        have f17718 : G.Pos a y u := G.gpn f194 h13542 cu.c2 h (G.d f169)
        have f17720 : G.Pos a y v := G.gpn f197 h13542 cv.c2 h (G.d f169)
        have f17722 : G.Pos a y w := G.gpn (G.d f24) h13542 cw.c2 h (G.d f169)
        have f17724 : G.Pos a y d := G.gpn lwd.u1 h13542 cd.d3 h (G.d f169)
        have f17733 : G.Pos a (G.R w) (G.R (G.R y)) := G.gpp (G.c f893) (G.d f1853) h (G.d f13544) f17714
        have f17734 : G.Pos a (G.R y) (G.R w) := G.gpn h (G.d f795) f17733 (G.d ta.t0) (G.d f1853)
        have f17735 : G.Pos (G.R w) (G.R (G.R a)) y := G.gpn (G.d tw.t1) (G.d f893) (G.c h) (G.c f13562) (G.d f17734)
        have f17737 : G.Pos y b (G.R w) := G.gpq tb.t0 (G.d h) tw.t1 (G.c f17715) ta.t0
        have f17792 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f17714) (G.d f110) (G.c f17735) f1450 f893
        have f17794 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f17714) (G.c f371) (G.c f17735) (G.d f1114) f893
        have f17796 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f17714) (G.c f382) (G.c f17735) (G.d f1116) f893
        have f17798 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f17714) (G.c f383) (G.c f17735) (G.d f1118) f893
        have f17843 : G.Pos b u y := G.gpq (G.c f1164) (G.d f17715) (G.d f17792) (G.c cu.c1) (G.d f1450)
        have f17845 : G.Pos b v y := G.gpq (G.c f1207) (G.d f17715) (G.d f17792) (G.c cv.c1) (G.d f1450)
        have f17847 : G.Pos b w y := G.gpq (G.c f1232) (G.d f17715) (G.d f17792) (G.c cw.c1) (G.d f1450)
        have f17853 : G.Pos b d y := G.gpq rwd.v0 (G.d f17715) (G.c f17737) f53 f101
        have f17907 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f17794) (G.d f17718) f1165 (G.c f1114)
        have f17908 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f17794) (G.d f17718) f1166 (G.c f1114)
        have f17909 : G.Pos u y d := G.gpm (G.d lud.u0) (G.d f17794) (G.d f17718) f1167 (G.c f1114)
        have f17916 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f17796) (G.d f17720) f1208 (G.c f1116)
        have f17917 : G.Pos v y d := G.gpm (G.d lvd.u0) (G.d f17796) (G.d f17720) f1209 (G.c f1116)
        have f17924 : G.Pos w y d := G.gpm (G.d lwd.u0) (G.d f17798) (G.d f17722) f1233 (G.c f1118)
        exact G.no7 ma my mb md mw mv mu
          ⟨f17715, f17724, f17722, f17720, f17718, (G.d f53), cw.c1, cv.c1, cu.c1, lwd.u0, lvd.u0, lud.u0, lvw.u0, luw.u0, luv.u0, (G.d f17853), (G.d f17847), (G.d f17845), (G.d f17843), (G.c f17924), (G.c f17917), (G.c f17909), (G.c f17916), (G.c f17908), (G.c f17907), (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwd.u0), (G.c buwd.u0), (G.c buvd.u0), (G.c buvw.u0)⟩
      · exact h
    have f13573 : G.Pos (G.R a) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl g13572
    have f13574 : G.Pos (G.R (G.R a)) (G.R (G.R y)) w := G.rotP rfl rfl (G.cube w).symm f13573
    have g13575 : G.Pos b y (G.R u) := by
      rcases G.gp mb (G.memR mu) my (Dis.n01 disbu) (Dis.n00 disby) (Dis.n10 disuy) with h | h
      · exfalso
        have f17280 : G.Pos b a y := G.gpm h (G.c hab.t1) f99 (G.c f13546) (G.d f96)
        have f17284 : G.Pos b u y := G.gpq f111 f17280 h (G.c cu.c1) f99
        have f17286 : G.Pos b v y := G.gpq ruv.v0 f17280 h (G.c cv.c1) f99
        have f17289 : G.Pos b w y := G.gpq ruw.v0 f17280 h (G.c cw.c1) f99
        have f17292 : G.Pos b d y := G.gpq rud.v0 f17280 h f53 f99
        have f17357 : G.Pos a y u := G.gpp (G.c f17280) cu.c2 h13542 cu.c1 hab.t1
        have f17358 : G.Pos a y v := G.gpp (G.c f17280) cv.c2 h13542 cv.c1 hab.t1
        have f17359 : G.Pos a y w := G.gpp (G.c f17280) cw.c2 h13542 cw.c1 hab.t1
        have f17360 : G.Pos a y d := G.gpp (G.c f17280) cd.d3 h13542 (G.d f53) hab.t1
        have f17397 : G.Pos u y v := G.gpq (G.d f17357) ruv.u0 (G.d luv.u0) (G.c f17284) (G.d cu.c1)
        have f17398 : G.Pos u y w := G.gpq (G.d f17357) ruw.u0 (G.d luw.u0) (G.c f17284) (G.d cu.c1)
        have f17399 : G.Pos u y d := G.gpq (G.d f17357) rud.u0 (G.d lud.u0) (G.c f17284) (G.d cu.c1)
        have f17406 : G.Pos v y w := G.gpq (G.d f17358) rvw.u0 (G.d lvw.u0) (G.c f17286) (G.d cv.c1)
        have f17407 : G.Pos v y d := G.gpq (G.d f17358) rvd.u0 (G.d lvd.u0) (G.c f17286) (G.d cv.c1)
        have f17426 : G.Pos w y d := G.gpq (G.d f17359) rwd.u0 (G.d lwd.u0) (G.c f17289) (G.d cw.c1)
        exact G.no7 ma my mb md mw mv mu
          ⟨(G.c f17280), f17360, f17359, f17358, f17357, (G.d f53), cw.c1, cv.c1, cu.c1, lwd.u0, lvd.u0, lud.u0, lvw.u0, luw.u0, luv.u0, (G.d f17292), (G.d f17289), (G.d f17286), (G.d f17284), (G.c f17426), (G.c f17407), (G.c f17399), (G.c f17406), (G.c f17398), (G.c f17397), (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwd.u0), (G.c buwd.u0), (G.c buvd.u0), (G.c buvw.u0)⟩
      · exact h
    have f13576 : G.Pos (G.R b) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl g13575
    have f13580 : G.Pos (G.R u) d y := G.gpq (G.d lud.u1) (G.d g13575) (G.d g13566) (G.c rud.v0) (G.c f99)
    have f13581 : G.Pos (G.R u) e y := G.gpq (G.d lue.u1) (G.d g13575) (G.d g13566) (G.c rue.v0) (G.c f99)
    have f13582 : G.Pos (G.R u) f y := G.gpq (G.d luf.u1) (G.d g13575) (G.d g13566) (G.c ruf.v0) (G.c f99)
    have f13583 : G.Pos (G.R (G.R b)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f13576
    have f13584 : G.Pos (G.R (G.R u)) (G.R u) (G.R y) := G.gpq (G.d f928) (G.d f13576) (G.d f13567) (G.d f287) (G.d f226)
    have f13593 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1161) (G.d f13583) (G.d f13568) (G.c f1723) (G.d f1157)
    have f13594 : G.Pos u (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1162) (G.d f13583) (G.d f13568) (G.c f1734) (G.d f1157)
    have f13595 : G.Pos u (G.R (G.R f)) (G.R (G.R y)) := G.gpq (G.d f1451) (G.d f13583) (G.d f13568) (G.c f1743) (G.d f1157)
    have g13638 : G.Pos b y d := by
      rcases G.gp mb md my (Dis.n00 disbd) (Dis.n00 disby) (Dis.n00 disdy) with h | h
      · exfalso
        have f16819 : G.Pos b a y := G.gpm h (G.c hab.t1) f53 (G.c f13546) cd.d1
        have f16823 : G.Pos b u y := G.gpq (G.c rud.u0) f16819 h (G.c cu.c1) f53
        have f16825 : G.Pos b v y := G.gpq (G.c rvd.u0) f16819 h (G.c cv.c1) f53
        have f16827 : G.Pos b w y := G.gpq (G.c rwd.u0) f16819 h (G.c cw.c1) f53
        have f16838 : G.Pos d a y := G.gpn (G.c f13557) (G.c f53) (G.c h) (G.c cd.d3) (G.d cd.d1)
        have f16842 : G.Pos d u y := G.gpp (G.c lud.u0) (G.c h) (G.d rud.u0) f16838 (G.c f53)
        have f16844 : G.Pos d v y := G.gpp (G.c lvd.u0) (G.c h) (G.d rvd.u0) f16838 (G.c f53)
        have f16846 : G.Pos d w y := G.gpp (G.c lwd.u0) (G.c h) (G.d rwd.u0) f16838 (G.c f53)
        have f16892 : G.Pos a y u := G.gpp (G.c f16819) cu.c2 h13542 cu.c1 hab.t1
        have f16893 : G.Pos a y v := G.gpp (G.c f16819) cv.c2 h13542 cv.c1 hab.t1
        have f16894 : G.Pos a y w := G.gpp (G.c f16819) cw.c2 h13542 cw.c1 hab.t1
        have f16928 : G.Pos u y v := G.gpq (G.d f16892) ruv.u0 (G.d luv.u0) (G.c f16823) (G.d cu.c1)
        have f16929 : G.Pos u y w := G.gpq (G.d f16892) ruw.u0 (G.d luw.u0) (G.c f16823) (G.d cu.c1)
        have f16952 : G.Pos v y w := G.gpq (G.d f16893) rvw.u0 (G.d lvw.u0) (G.c f16825) (G.d cv.c1)
        exact G.no7 ma my mb md mw mv mu
          ⟨(G.c f16819), (G.c f16838), f16894, f16893, f16892, (G.d f53), cw.c1, cv.c1, cu.c1, lwd.u0, lvd.u0, lud.u0, lvw.u0, luw.u0, luv.u0, (G.d h), (G.d f16827), (G.d f16825), (G.d f16823), (G.d f16846), (G.d f16844), (G.d f16842), (G.c f16952), (G.c f16929), (G.c f16928), (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwd.u0), (G.c buwd.u0), (G.c buvd.u0), (G.c buvw.u0)⟩
      · exact h
    have f13639 : G.Pos (G.R b) (G.R y) (G.R d) := G.rotP rfl rfl rfl g13638
    have f13640 : G.Pos d e y := G.gpp (G.c rde.u0) (G.c f13557) (G.d lde.v0) (G.d g13638) (G.d cd.d1)
    have f13641 : G.Pos d f y := G.gpp (G.c rdf.u0) (G.c f13557) (G.d ldf.v0) (G.d g13638) (G.d cd.d1)
    have f13642 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl f13639
    have f13645 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpp (G.c f1788) (G.c f13550) (G.d f1787) (G.d f13642) (G.d f934)
    have f13646 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp (G.c f1830) (G.c f13550) (G.d f1829) (G.d f13642) (G.d f934)
    have g13647 : G.Pos b y e := by
      rcases G.gp mb me my (Dis.n00 disbe) (Dis.n00 disby) (Dis.n00 disey) with h | h
      · exfalso
        have f16355 : G.Pos b a y := G.gpm h (G.c hab.t1) f54 (G.c f13546) ce.d1
        have f16359 : G.Pos b u y := G.gpq (G.c rue.u0) f16355 h (G.c cu.c1) f54
        have f16361 : G.Pos b v y := G.gpq (G.c rve.u0) f16355 h (G.c cv.c1) f54
        have f16363 : G.Pos b w y := G.gpq (G.c rwe.u0) f16355 h (G.c cw.c1) f54
        have f16373 : G.Pos e a y := G.gpn (G.c f13558) (G.c f54) (G.c h) (G.c ce.d3) (G.d ce.d1)
        have f16377 : G.Pos e u y := G.gpp (G.c lue.u0) (G.c h) (G.d rue.u0) f16373 (G.c f54)
        have f16379 : G.Pos e v y := G.gpp (G.c lve.u0) (G.c h) (G.d rve.u0) f16373 (G.c f54)
        have f16381 : G.Pos e w y := G.gpp (G.c lwe.u0) (G.c h) (G.d rwe.u0) f16373 (G.c f54)
        have f16426 : G.Pos a y u := G.gpp (G.c f16355) cu.c2 h13542 cu.c1 hab.t1
        have f16427 : G.Pos a y v := G.gpp (G.c f16355) cv.c2 h13542 cv.c1 hab.t1
        have f16428 : G.Pos a y w := G.gpp (G.c f16355) cw.c2 h13542 cw.c1 hab.t1
        have f16463 : G.Pos u y v := G.gpq (G.d f16426) ruv.u0 (G.d luv.u0) (G.c f16359) (G.d cu.c1)
        have f16464 : G.Pos u y w := G.gpq (G.d f16426) ruw.u0 (G.d luw.u0) (G.c f16359) (G.d cu.c1)
        have f16490 : G.Pos v y w := G.gpq (G.d f16427) rvw.u0 (G.d lvw.u0) (G.c f16361) (G.d cv.c1)
        exact G.no7 ma my mb me mw mv mu
          ⟨(G.c f16355), (G.c f16373), f16428, f16427, f16426, (G.d f54), cw.c1, cv.c1, cu.c1, lwe.u0, lve.u0, lue.u0, lvw.u0, luw.u0, luv.u0, (G.d h), (G.d f16363), (G.d f16361), (G.d f16359), (G.d f16381), (G.d f16379), (G.d f16377), (G.c f16490), (G.c f16464), (G.c f16463), (G.c rwe.u0), (G.c rve.u0), (G.c rue.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwe.u0), (G.c buwe.u0), (G.c buve.u0), (G.c buvw.u0)⟩
      · exact h
    have f13648 : G.Pos (G.R b) (G.R y) (G.R e) := G.rotP rfl rfl rfl g13647
    have f13649 : G.Pos e f y := G.gpp (G.c ref.u0) (G.c f13558) (G.d lef.v0) (G.d g13647) (G.d ce.d1)
    have f13650 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.rotP rfl rfl rfl f13648
    have f13652 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp (G.c f1840) (G.c f13551) f1820 (G.d f13650) (G.d f1141)
    have g13653 : G.Pos b y f := by
      rcases G.gp mb mf my (Dis.n00 disbf) (Dis.n00 disby) (Dis.n00 disfy) with h | h
      · exfalso
        have f15891 : G.Pos b a y := G.gpm h (G.c hab.t1) f55 (G.c f13546) cf.d1
        have f15895 : G.Pos b u y := G.gpq (G.c ruf.u0) f15891 h (G.c cu.c1) f55
        have f15897 : G.Pos b v y := G.gpq (G.c rvf.u0) f15891 h (G.c cv.c1) f55
        have f15899 : G.Pos b w y := G.gpq (G.c rwf.u0) f15891 h (G.c cw.c1) f55
        have f15908 : G.Pos f a y := G.gpn (G.c f13559) (G.c f55) (G.c h) (G.c cf.d3) (G.d cf.d1)
        have f15912 : G.Pos f u y := G.gpp (G.c luf.u0) (G.c h) (G.d ruf.u0) f15908 (G.c f55)
        have f15914 : G.Pos f v y := G.gpp (G.c lvf.u0) (G.c h) (G.d rvf.u0) f15908 (G.c f55)
        have f15916 : G.Pos f w y := G.gpp (G.c lwf.u0) (G.c h) (G.d rwf.u0) f15908 (G.c f55)
        have f15960 : G.Pos a y u := G.gpp (G.c f15891) cu.c2 h13542 cu.c1 hab.t1
        have f15961 : G.Pos a y v := G.gpp (G.c f15891) cv.c2 h13542 cv.c1 hab.t1
        have f15962 : G.Pos a y w := G.gpp (G.c f15891) cw.c2 h13542 cw.c1 hab.t1
        have f15996 : G.Pos u y v := G.gpq (G.d f15960) ruv.u0 (G.d luv.u0) (G.c f15895) (G.d cu.c1)
        have f15997 : G.Pos u y w := G.gpq (G.d f15960) ruw.u0 (G.d luw.u0) (G.c f15895) (G.d cu.c1)
        have f16026 : G.Pos v y w := G.gpq (G.d f15961) rvw.u0 (G.d lvw.u0) (G.c f15897) (G.d cv.c1)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.c f15891), (G.c f15908), f15962, f15961, f15960, (G.d f55), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d h), (G.d f15899), (G.d f15897), (G.d f15895), (G.d f15916), (G.d f15914), (G.d f15912), (G.c f16026), (G.c f15997), (G.c f15996), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f13654 : G.Pos (G.R b) (G.R y) (G.R f) := G.rotP rfl rfl rfl g13653
    have f13655 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.rotP rfl rfl rfl f13654
    have g13656 : G.Pos b f (G.R (G.R y)) := by
      rcases G.gp mb mf (G.memR (G.memR my)) (Dis.n00 disbf) (Dis.n02 disby) (Dis.n02 disfy) with h | h
      · exact h
      · exfalso
        have f15429 : G.Pos (G.R b) y (G.R f) := G.rotP rfl (G.cube y).symm rfl h
        have f15430 : G.Pos b (G.R (G.R y)) (G.R a) := G.gpp (G.d f1856) cf.d1 h (G.c f13546) g13653
        have f15443 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl f15429
        have f15457 : G.Pos (G.R a) a (G.R (G.R y)) := G.gpp (G.d hab.t1) (G.d f1854) (G.d h13542) (G.d f15430) f13546
        have f15526 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpp (G.d f797) f1307 f15443 (G.c g13545) f13655
        have f15530 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f797) f1830 f15443 f13642 f13655
        have f15531 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f797) f1840 f15443 f13650 f13655
        have f15533 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpq (G.d f15443) (G.c f13552) (G.d f1307) (G.d f815) (G.d f13655)
        have f15537 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpq (G.d f15443) (G.c f13646) (G.d f1830) (G.d f815) (G.d f13655)
        have f15538 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpq (G.d f15443) (G.c f13652) (G.d f1840) (G.d f815) (G.d f13655)
        have f15619 : G.Pos a (G.R a) (G.R y) := G.gpm (G.d ta.t0) (G.c f15457) h13542 (G.d f795) (G.d f1853)
        have f15733 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq f1376 (G.d f15526) f15619 (G.c f934) f1112
        have f15735 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq f1393 (G.d f15526) f15619 (G.c f1141) f1112
        have f15809 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1788) (G.c f15733) (G.d f1787) (G.d f15530) (G.d f934)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my) (G.memR (G.memR my))
          ⟨(G.c f1787), (G.c f1829), (G.c f934), f15733, f13550, (G.d f1820), (G.c f1141), f15735, f13551, (G.c f1307), (G.d f15533), f13552, (G.d f15526), g13545, (G.d f795), (G.c f1818), (G.c f1788), f15809, f13645, (G.c f1830), (G.d f15537), f13646, (G.d f15530), (G.d f13642), (G.d f809), (G.c f1840), (G.d f15538), f13652, (G.d f15531), (G.d f13650), (G.d f812), (G.d f15443), (G.d f13655), (G.d f815), (G.d f797)⟩
    have f13657 : G.Pos (G.R b) (G.R f) y := G.rotP rfl rfl (G.cube y).symm g13656
    have f13658 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R y) := G.rotP rfl rfl rfl f13657
    have g13659 : G.Pos b y (G.R f) := by
      rcases G.gp mb (G.memR mf) my (Dis.n01 disbf) (Dis.n00 disby) (Dis.n10 disfy) with h | h
      · exfalso
        have f14998 : G.Pos (G.R b) (G.R (G.R f)) (G.R y) := G.rotP rfl rfl rfl h
        have f14999 : G.Pos b a y := G.gpm h (G.c hab.t1) f84 (G.c f13546) f105
        have f15027 : G.Pos (G.R (G.R b)) f (G.R (G.R y)) := G.rotP rfl (G.cube f).symm rfl f14998
        have f15056 : G.Pos a y u := G.gpp (G.c f14999) cu.c2 h13542 cu.c1 hab.t1
        have f15061 : G.Pos a y f := G.gpp (G.c f14999) cf.d3 h13542 (G.d f55) hab.t1
        have f15231 : G.Pos f (G.R (G.R y)) a := G.gpp (G.c f15027) (G.c f55) (G.c g13656) (G.c f987) (G.c f917)
        have f15359 : G.Pos a u (G.R (G.R y)) := G.gpm (G.d f15231) f15056 luf.u0 (G.d f1853) f15061
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨f1296, (G.d f1337), (G.d f1386), f982, f15359, (G.c f1787), (G.c f1829), (G.c f934), f13550, (G.d f1820), (G.c f1141), f13551, (G.c f1307), f13552, g13545, (G.c f1729), (G.c f1732), (G.c f1723), f13593, (G.c f1739), (G.c f1734), f13594, (G.c f1743), f13595, (G.d f13583), (G.c f1818), (G.c f1788), f13645, (G.c f1830), f13646, (G.d f13642), (G.c f1840), f13652, (G.d f13650), (G.d f13655)⟩
      · exact h
    have f13660 : G.Pos (G.R b) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl g13659
    have f13661 : G.Pos b y (G.R b) := G.gpp (G.c f13546) (G.d f871) g13659 hab.t2 f105
    have f13671 : G.Pos (G.R (G.R b)) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm f13660
    have f13672 : G.Pos (G.R b) (G.R y) (G.R (G.R b)) := G.gpp (G.c f13553) (G.c f1744) f13660 f77 f734
    have f13682 : G.Pos b (G.R b) (G.R (G.R y)) := G.gpm g13656 f13661 cf.d2 (G.d f1856) g13653
    have f13691 : G.Pos (G.R (G.R b)) (G.R (G.R y)) b := G.gpp (G.c g13545) (G.d f917) f13671 f902 (G.d f987)
    have f13702 : G.Pos (G.R (G.R b)) b (G.R y) := G.gpq f1334 (G.d f13672) f13658 (G.c f821) (G.d f1744)
    have f13709 : G.Pos b (G.R (G.R a)) (G.R (G.R y)) := G.gpq (G.d f79) (G.d f13691) f13682 (G.d f1452) (G.d f821)
    have g13719 : G.Pos u (G.R u) (G.R y) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exact h
      · exfalso
        have f14615 : G.Pos (G.R u) (G.R a) (G.R y) := G.gpm (G.d h) (G.c f86) (G.c f172) (G.c f13560) (G.c f901)
        have f14616 : G.Pos (G.R u) b (G.R y) := G.gpq (G.c f111) f14615 (G.d h) (G.c f96) (G.c f172)
        have f14622 : G.Pos (G.R u) d (G.R y) := G.gpq (G.d qud.t1) f14615 (G.d h) (G.d lud.v1) (G.c f172)
        have f14624 : G.Pos (G.R u) e (G.R y) := G.gpq (G.d que.t1) f14615 (G.d h) (G.d lue.v1) (G.c f172)
        have f14626 : G.Pos (G.R u) f (G.R y) := G.gpq (G.d quf.t1) f14615 (G.d h) (G.d luf.v1) (G.c f172)
        have f14721 : G.Pos b (G.R y) (G.R (G.R a)) := G.gpp (G.c f14616) (G.d f1452) (G.c f13702) f108 f912
        have f14722 : G.Pos b (G.R y) d := G.gpp (G.c f14616) f107 f14721 rud.v0 f108
        have f14724 : G.Pos b (G.R y) e := G.gpp (G.c f14616) f128 f14721 rue.v0 f108
        have f14726 : G.Pos b (G.R y) f := G.gpp (G.c f14616) f129 f14721 ruf.v0 f108
        have f14731 : G.Pos (G.R y) (G.R (G.R a)) d := G.gpp (G.d f13560) (G.c f14722) (G.c f14721) (G.d f14622) (G.d f14616)
        have f14732 : G.Pos (G.R y) (G.R (G.R a)) e := G.gpp (G.d f13560) (G.c f14724) (G.c f14721) (G.d f14624) (G.d f14616)
        have f14771 : G.Pos d e (G.R y) := G.gpn (G.d f14731) (G.d bude.v0) (G.c f14622) f120 f117
        have f14772 : G.Pos d f (G.R y) := G.gpn (G.d f14731) (G.d budf.v0) (G.c f14622) f121 f117
        have f14773 : G.Pos e f (G.R y) := G.gpn (G.d f14732) (G.d buef.v0) (G.c f14624) f154 f151
        exact G.no7 mb my (G.memR my) (G.memR mu) md me mf
          ⟨(G.d tb.t0), g13575, g13638, g13647, g13653, (G.c f14616), f14722, f14724, f14726, rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, tu.t1, td.t0, te.t0, tf.t0, (G.d f13580), (G.d f13581), (G.d f13582), (G.d f13640), (G.d f13641), (G.d f13649), (G.d f14622), (G.d f14624), (G.d f14626), (G.d f14771), (G.d f14772), (G.d f14773), (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
    have f13720 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl g13719
    have f13727 : G.Pos (G.R u) (G.R (G.R a)) (G.R (G.R y)) := G.gpq (G.c f13560) f13720 (G.d f799) (G.d f923) (G.c f13584)
    have g13749 : G.Pos u (G.R u) (G.R (G.R y)) := by
      rcases G.gp mu (G.memR mu) (G.memR (G.memR my)) (rne01 nu) (Dis.n02 disuy) (Dis.n12 disuy) with h | h
      · exact h
      · exfalso
        have f14341 : G.Pos u a (G.R (G.R y)) := G.gpm (G.d f13568) (G.c f192) (G.c f1114) h f901
        have f14343 : G.Pos u (G.R (G.R y)) b := G.gpn f1164 h (G.d f111) (G.d f13568) f901
        have f14344 : G.Pos u (G.R (G.R y)) v := G.gpn f1165 h quv.t1 (G.d f13568) f901
        have f14345 : G.Pos u (G.R (G.R y)) w := G.gpn f1166 h quw.t1 (G.d f13568) f901
        have f14348 : G.Pos u (G.R (G.R y)) f := G.gpn f1171 h quf.t1 (G.d f13568) f901
        have f14375 : G.Pos a (G.R (G.R y)) b := G.gpn (G.c f1450) (G.c f14341) cu.c1 (G.d f13544) f1114
        have f14376 : G.Pos a (G.R (G.R y)) v := G.gpn f1116 (G.c f14341) luv.u0 (G.d f13544) f1114
        have f14377 : G.Pos a (G.R (G.R y)) w := G.gpn f1118 (G.c f14341) luw.u0 (G.d f13544) f1114
        have f14380 : G.Pos a (G.R (G.R y)) f := G.gpn (G.c f1308) (G.c f14341) luf.u0 (G.d f13544) f1114
        have f14388 : G.Pos b v (G.R (G.R y)) := G.gpq (G.c f1207) (G.d f14343) f13709 (G.c ruv.u0) (G.c f1164)
        have f14389 : G.Pos b w (G.R (G.R y)) := G.gpq (G.c f1232) (G.d f14343) f13709 (G.c ruw.u0) (G.c f1164)
        have f14403 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d buvw.u0) (G.d f13571) (G.d f14344) f1208 (G.c f1165)
        have f14406 : G.Pos v (G.R (G.R y)) f := G.gpm (G.d buvf.u0) (G.d f13571) (G.d f14344) f1211 (G.c f1165)
        have f14410 : G.Pos w (G.R (G.R y)) f := G.gpm (G.d buwf.u0) (G.d f13574) (G.d f14345) f1235 (G.c f1166)
        exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
          ⟨f14375, f14380, f14377, f14376, (G.c f14341), (G.d f55), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g13656), (G.d f14389), (G.d f14388), (G.c f14343), (G.c f14410), (G.c f14406), (G.c f14348), (G.c f14403), (G.c f14345), (G.c f14344), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f13758 : G.Pos (G.R u) (G.R (G.R y)) (G.R a) := G.gpq f13727 (G.c f172) (G.c f86) (G.c g13749) (G.c f901)
    have f13759 : G.Pos (G.R u) (G.R (G.R y)) b := G.gpp (G.c g13749) (G.c f96) f13758 (G.c f111) (G.c f172)
    have f13837 : G.Pos b d (G.R (G.R y)) := G.gpq rud.v0 f13709 (G.d f13759) f107 f108
    have g13962 : G.Pos u (G.R (G.R y)) v := by
      rcases G.gp mu mv (G.memR (G.memR my)) (Dis.n00 disuv) (Dis.n02 disuy) (Dis.n02 disvy) with h | h
      · exfalso
        have f14276 : G.Pos u (G.R (G.R y)) a := G.gpm (G.c f1114) h (G.d f13568) (G.d luv.u0) f1165
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨f1296, (G.d f1337), (G.d f1386), f982, (G.d f14276), (G.c f1787), (G.c f1829), (G.c f934), f13550, (G.d f1820), (G.c f1141), f13551, (G.c f1307), f13552, g13545, (G.c f1729), (G.c f1732), (G.c f1723), f13593, (G.c f1739), (G.c f1734), f13594, (G.c f1743), f13595, (G.d f13583), (G.c f1818), (G.c f1788), f13645, (G.c f1830), f13646, (G.d f13642), (G.c f1840), f13652, (G.d f13650), (G.d f13655)⟩
      · exact h
    have f13964 : G.Pos u (G.R (G.R y)) b := G.gpn f1164 g13962 ruv.u0 (G.d f13568) f1165
    have f13965 : G.Pos u (G.R (G.R y)) w := G.gpn f1166 g13962 buvw.u0 (G.d f13568) f1165
    have f13966 : G.Pos u (G.R (G.R y)) d := G.gpn f1167 g13962 buvd.u0 (G.d f13568) f1165
    have f13969 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d ruv.u0) (G.d f13571) (G.d g13962) f1207 (G.c f1165)
    have f13970 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d buvw.u0) (G.d f13571) (G.d g13962) f1208 (G.c f1165)
    have f13971 : G.Pos v (G.R (G.R y)) d := G.gpm (G.d buvd.u0) (G.d f13571) (G.d g13962) f1209 (G.c f1165)
    have f13985 : G.Pos b w (G.R (G.R y)) := G.gpq (G.c f1232) (G.d f13964) f13709 (G.c ruw.u0) (G.c f1164)
    have f14006 : G.Pos w (G.R (G.R y)) d := G.gpm (G.d buwd.u0) (G.d f13574) (G.d f13965) f1233 (G.c f1166)
    have g14121 : G.Pos a (G.R a) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR ma) (G.memR (G.memR my)) (rne01 na) (Dis.n02 disay) (Dis.n12 disay) with h | h
      · exact h
      · exfalso
        have f14238 : G.Pos a (G.R (G.R y)) b := G.gpn (G.c f1450) h hab.t1 (G.d f13544) (G.d f144)
        have f14239 : G.Pos a (G.R (G.R y)) u := G.gpn f1114 h cu.c2 (G.d f13544) (G.d f144)
        have f14240 : G.Pos a (G.R (G.R y)) v := G.gpn f1116 h cv.c2 (G.d f13544) (G.d f144)
        have f14241 : G.Pos a (G.R (G.R y)) w := G.gpn f1118 h cw.c2 (G.d f13544) (G.d f144)
        have f14242 : G.Pos a (G.R (G.R y)) d := G.gpn f1113 h cd.d3 (G.d f13544) (G.d f144)
        exact G.no7 ma (G.memR (G.memR my)) mb md mw mv mu
          ⟨f14238, f14242, f14241, f14240, f14239, (G.d f53), cw.c1, cv.c1, cu.c1, lwd.u0, lvd.u0, lud.u0, lvw.u0, luw.u0, luv.u0, (G.d f13837), (G.d f13985), (G.c f13969), (G.c f13964), (G.c f14006), (G.c f13971), (G.c f13966), (G.c f13970), (G.c f13965), (G.c g13962), (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwd.u0), (G.c buwd.u0), (G.c buvd.u0), (G.c buvw.u0)⟩
    have g14169 : G.Pos a (G.R (G.R y)) b := by
      rcases G.gp ma mb (G.memR (G.memR my)) (Dis.n00 disab) (Dis.n02 disay) (Dis.n02 disby) with h | h
      · exfalso
        have f14197 : G.Pos a u (G.R (G.R y)) := G.gpq cu.c1 g14121 h cu.c2 hab.t1
        have f14198 : G.Pos a v (G.R (G.R y)) := G.gpq cv.c1 g14121 h cv.c2 hab.t1
        have f14199 : G.Pos a w (G.R (G.R y)) := G.gpq cw.c1 g14121 h cw.c2 hab.t1
        have f14200 : G.Pos a d (G.R (G.R y)) := G.gpq (G.d f53) g14121 h cd.d3 hab.t1
        exact G.no7 ma mb md mw mv mu (G.memR (G.memR my))
          ⟨(G.d f53), cw.c1, cv.c1, cu.c1, h, lwd.u0, lvd.u0, lud.u0, f14200, lvw.u0, luw.u0, f14199, luv.u0, f14198, f14197, (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), f13837, (G.c rvw.u0), (G.c ruw.u0), f13985, (G.c ruv.u0), (G.d f13969), (G.d f13964), (G.c bvwd.u0), (G.c buwd.u0), (G.d f14006), (G.c buvd.u0), (G.d f13971), (G.d f13966), (G.c buvw.u0), (G.d f13970), (G.d f13965), (G.d g13962)⟩
      · exact h
    rcases G.gp ma mu (G.memR (G.memR my)) (Dis.n00 disau) (Dis.n02 disay) (Dis.n02 disuy) with h | h
    · exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
        ⟨f1296, (G.d f1337), (G.d f1386), f982, h, (G.c f1787), (G.c f1829), (G.c f934), f13550, (G.d f1820), (G.c f1141), f13551, (G.c f1307), f13552, g13545, (G.c f1729), (G.c f1732), (G.c f1723), f13593, (G.c f1739), (G.c f1734), f13594, (G.c f1743), f13595, (G.d f13583), (G.c f1818), (G.c f1788), f13645, (G.c f1830), f13646, (G.d f13642), (G.c f1840), f13652, (G.d f13650), (G.d f13655)⟩
    · have f14180 : G.Pos a (G.R (G.R y)) v := G.gpn cv.c2 h luv.u0 g14121 cu.c2
      have f14181 : G.Pos a (G.R (G.R y)) w := G.gpn cw.c2 h luw.u0 g14121 cu.c2
      have f14182 : G.Pos a (G.R (G.R y)) d := G.gpn cd.d3 h lud.u0 g14121 cu.c2
      exact G.no7 ma (G.memR (G.memR my)) mb md mw mv mu
        ⟨g14169, f14182, f14181, f14180, h, (G.d f53), cw.c1, cv.c1, cu.c1, lwd.u0, lvd.u0, lud.u0, lvw.u0, luw.u0, luv.u0, (G.d f13837), (G.d f13985), (G.c f13969), (G.c f13964), (G.c f14006), (G.c f13971), (G.c f13966), (G.c f13970), (G.c f13965), (G.c g13962), (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwd.u0), (G.c buwd.u0), (G.c buvd.u0), (G.c buvw.u0)⟩

end ErdosSzekeres.CapOrbit
