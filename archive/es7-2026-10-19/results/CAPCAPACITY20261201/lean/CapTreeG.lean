import CapTreeBase

/-!
# Case trees (generated)

The tree was found by a search program; every step below is an explicit term checked by the kernel.
-/

set_option maxRecDepth 4000

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Two hull orbits, three orbits in each cap in hull order CDDCCD, and an orbit containing all eight force a convex heptagon. Case tree with 37 leaves. -/
theorem par33_CDDCCD (G : HullGeo Pt) {a b u v w d e f y : Pt}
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
    (lud : Sup G.toGeo a d u)
    (rud : Sup G.toGeo u b d)
    (qud : Hx G.toGeo u d)
    (bude : Sup G.toGeo u e d)
    (budv : Sup G.toGeo u v d)
    (budw : Sup G.toGeo u w d)
    (budf : Sup G.toGeo u f d)
    (lue : Sup G.toGeo a e u)
    (rue : Sup G.toGeo u b e)
    (que : Hx G.toGeo u e)
    (buev : Sup G.toGeo u v e)
    (buew : Sup G.toGeo u w e)
    (buef : Sup G.toGeo u f e)
    (luv : Sup G.toGeo a v u)
    (ruv : Sup G.toGeo u b v)
    (quv : Hx G.toGeo u v)
    (buvw : Sup G.toGeo u w v)
    (buvf : Sup G.toGeo u f v)
    (luw : Sup G.toGeo a w u)
    (ruw : Sup G.toGeo u b w)
    (quw : Hx G.toGeo u w)
    (buwf : Sup G.toGeo u f w)
    (luf : Sup G.toGeo a f u)
    (ruf : Sup G.toGeo u b f)
    (quf : Hx G.toGeo u f)
    (lde : Sup G.toGeo a e d)
    (rde : Sup G.toGeo b d e)
    (qde : Hx G.toGeo e d)
    (bdev : Sup G.toGeo v d e)
    (bdew : Sup G.toGeo w d e)
    (bdef : Sup G.toGeo f d e)
    (ldv : Sup G.toGeo a v d)
    (rdv : Sup G.toGeo b d v)
    (qdv : Hx G.toGeo v d)
    (bdvw : Sup G.toGeo w d v)
    (bdvf : Sup G.toGeo f d v)
    (ldw : Sup G.toGeo a w d)
    (rdw : Sup G.toGeo b d w)
    (qdw : Hx G.toGeo w d)
    (bdwf : Sup G.toGeo f d w)
    (ldf : Sup G.toGeo a f d)
    (rdf : Sup G.toGeo b d f)
    (qdf : Hx G.toGeo f d)
    (lev : Sup G.toGeo a v e)
    (rev : Sup G.toGeo b e v)
    (qev : Hx G.toGeo v e)
    (bevf : Sup G.toGeo f e v)
    (lew : Sup G.toGeo a w e)
    (rew : Sup G.toGeo b e w)
    (qew : Hx G.toGeo w e)
    (lef : Sup G.toGeo a f e)
    (ref : Sup G.toGeo b e f)
    (qef : Hx G.toGeo f e)
    (lvw : Sup G.toGeo a w v)
    (rvw : Sup G.toGeo v b w)
    (qvw : Hx G.toGeo v w)
    (bvwf : Sup G.toGeo v f w)
    (lvf : Sup G.toGeo a f v)
    (rvf : Sup G.toGeo v b f)
    (qvf : Hx G.toGeo v f)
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
  have f4 : G.Pos a d G.O := G.gpq ldv.u0 (G.c na) f2 cd.d3 cv.c2
  have f5 : G.Pos a e G.O := G.gpq lev.u0 (G.c na) f2 ce.d3 cv.c2
  have f6 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f7 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c ce.d1) (G.d hab.o2) (G.d ce.d3) (G.d hab.t1)
  have f8 : G.Pos (G.R a) G.O f := G.gpp (G.d na) (G.c cf.d1) (G.d hab.o2) (G.d cf.d3) (G.d hab.t1)
  have f9 : G.Pos (G.R a) G.O u := G.gpp (G.d na) (G.c lud.v0) f6 (G.d cu.c2) (G.d cd.d3)
  have f10 : G.Pos (G.R a) G.O v := G.gpp (G.d na) (G.c lvf.v0) f8 (G.d cv.c2) (G.d cf.d3)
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
  have f25 : G.Pos w (G.R w) v := G.gpp (G.c nw) (G.c lvw.u0) f24 (G.d qvw.o1) (G.c f3)
  have f27 : G.Pos w (G.R w) u := G.gpq quw.t2 (G.d quw.o1) (G.c quw.t1) (G.c nw) (G.c quw.o2)
  have f29 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f30 : G.Pos d (G.R d) a := G.gpq qud.t2 (G.c f4) (G.c lud.u1) (G.c nd) (G.c qud.o2)
  have f31 : G.Pos d (G.R a) (G.R d) := G.gpp lud.v1 (G.c nd) (G.d f6) qud.t2 (G.c qud.o2)
  have f32 : G.Pos d (G.R d) b := G.gpq qdv.t2 (G.c f15) (G.c rdv.u1) (G.c nd) (G.c qdv.o2)
  have f33 : G.Pos d (G.R d) w := G.gpp (G.c nd) (G.c rdw.u0) f32 (G.d qdw.o1) (G.c f15)
  have f34 : G.Pos d (G.R d) e := G.gpp (G.c nd) (G.c rde.u0) f32 (G.d qde.o1) (G.c f15)
  have f37 : G.Pos d (G.R d) v := G.gpq qdv.t2 (G.d qdv.o1) (G.c qdv.t1) (G.c nd) (G.c qdv.o2)
  have f38 : G.Pos G.O (G.R e) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl ne
  have f39 : G.Pos e (G.R e) a := G.gpq que.t2 (G.c f5) (G.c lue.u1) (G.c ne) (G.c que.o2)
  have f40 : G.Pos e (G.R a) (G.R e) := G.gpp lue.v1 (G.c ne) (G.d f7) que.t2 (G.c que.o2)
  have f41 : G.Pos e (G.R e) b := G.gpq qev.t2 (G.c f16) (G.c rev.u1) (G.c ne) (G.c qev.o2)
  have f45 : G.Pos e (G.R e) v := G.gpq qev.t2 (G.d qev.o1) (G.c qev.t1) (G.c ne) (G.c qev.o2)
  have f46 : G.Pos G.O (G.R f) (G.R (G.R f)) := G.rotP G.RO.symm rfl rfl nf
  have f50 : G.Pos f (G.R a) (G.R f) := G.gpp luf.v1 (G.c nf) (G.d f8) quf.t2 (G.c quf.o2)
  have f51 : G.Pos f (G.R f) u := G.gpq quf.t2 (G.d quf.o1) (G.c quf.t1) (G.c nf) (G.c quf.o2)
  have f52 : G.Pos (G.R f) G.O (G.R v) := G.gpp (G.d nf) (G.c bdvf.v1) (G.d qdf.o2) (G.d qvf.t2) (G.d qdf.t1)
  have f55 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f56 : G.Pos a b d := G.gpp cv.c1 f4 (G.c hab.o1) ldv.u0 f2
  have f57 : G.Pos a b e := G.gpp cv.c1 f5 (G.c hab.o1) lev.u0 f2
  have f58 : G.Pos b f a := G.gpq cf.d1 (G.d hab.o1) (G.c hab.t1) f17 (G.c hab.o2)
  have f59 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f60 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f55) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f61 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f55) (G.c cd.d1) (G.c hab.t2) f6 (G.d hab.o2)
  have f62 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f55) (G.c ce.d1) (G.c hab.t2) f7 (G.d hab.o2)
  have f63 : G.Pos (G.R a) (G.R b) f := G.gpp (G.c f55) (G.c cf.d1) (G.c hab.t2) f8 (G.d hab.o2)
  have f64 : G.Pos (G.R a) u b := G.gpq f9 (G.c cd.d1) (G.d hab.o2) (G.c lud.v0) f6
  have f65 : G.Pos (G.R a) v b := G.gpq f10 (G.c cf.d1) (G.d hab.o2) (G.c lvf.v0) f8
  have f66 : G.Pos (G.R a) w b := G.gpq f11 (G.c cf.d1) (G.d hab.o2) (G.c lwf.v0) f8
  have f67 : G.Pos G.O d (G.R b) := G.gpq (G.d f15) f55 nb (G.c f6) hab.o2
  have f68 : G.Pos G.O e (G.R b) := G.gpq (G.d f16) f55 nb (G.c f7) hab.o2
  have f69 : G.Pos G.O f (G.R b) := G.gpq (G.d f17) f55 nb (G.c f8) hab.o2
  have f70 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f71 : G.Pos a u (G.R b) := G.gpq cu.c1 (G.d f60) (G.d f14) cu.c2 hab.t1
  have f72 : G.Pos a v (G.R b) := G.gpq cv.c1 (G.d f60) (G.d f14) cv.c2 hab.t1
  have f73 : G.Pos a w (G.R b) := G.gpq cw.c1 (G.d f60) (G.d f14) cw.c2 hab.t1
  have f74 : G.Pos a d (G.R b) := G.gpq f56 (G.d f60) (G.d f14) cd.d3 hab.t1
  have f75 : G.Pos a e (G.R b) := G.gpq f57 (G.d f60) (G.d f14) ce.d3 hab.t1
  have f76 : G.Pos a f (G.R b) := G.gpq (G.d f58) (G.d f60) (G.d f14) cf.d3 hab.t1
  have f77 : G.Pos (G.R a) (G.R b) u := G.gpp f60 f64 (G.c hab.t2) (G.d cu.c2) (G.d hab.t1)
  have f78 : G.Pos (G.R a) (G.R b) v := G.gpp f60 f65 (G.c hab.t2) (G.d cv.c2) (G.d hab.t1)
  have f80 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f81 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f70 (G.d hab.o2) (G.c hab.t2) (G.c f0) (G.c f55)
  have f82 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f59) (G.d hab.t2) (G.c f70) (G.d nb) (G.d f55)
  have f83 : G.Pos (G.R a) (G.R b) (G.R u) := G.rotP rfl rfl rfl cu.c1
  have f84 : G.Pos b (G.R v) a := G.gpq rdv.u1 (G.c cu.c1) (G.c f56) (G.c ruv.u1) (G.c rud.u0)
  have f85 : G.Pos b (G.R f) a := G.gpq rvf.v1 (G.c cu.c1) f84 (G.c ruf.u1) (G.c ruv.u1)
  have f86 : G.Pos b (G.R (G.R f)) a := G.gpq rvf.v2 (G.c cu.c1) f84 (G.c ruf.u2) (G.c ruv.u1)
  have f87 : G.Pos b (G.R (G.R v)) a := G.gpq rdv.u2 (G.c cu.c1) (G.c f56) (G.c ruv.u2) (G.c rud.u0)
  have f88 : G.Pos b (G.R w) a := G.gpq rdw.u1 (G.c cu.c1) (G.c f56) (G.c ruw.u1) (G.c rud.u0)
  have f89 : G.Pos b (G.R (G.R w)) a := G.gpq rdw.u2 (G.c cu.c1) (G.c f56) (G.c ruw.u2) (G.c rud.u0)
  have f90 : G.Pos b (G.R d) a := G.gpq (G.d f32) (G.c cu.c1) (G.c f56) (G.c rud.u1) (G.c rud.u0)
  have f91 : G.Pos b (G.R e) a := G.gpq rde.u1 (G.c cu.c1) (G.c f56) (G.c rue.u1) (G.c rud.u0)
  have f92 : G.Pos b (G.R (G.R e)) a := G.gpq rde.u2 (G.c cu.c1) (G.c f56) (G.c rue.u2) (G.c rud.u0)
  have f93 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f94 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f95 : G.Pos (G.R a) (G.R b) (G.R v) := G.rotP rfl rfl rfl cv.c1
  have f96 : G.Pos b (G.R v) v := G.gpp rvw.v0 (G.c cv.c1) f84 (G.c rvw.u0) (G.c cw.c1)
  have f97 : G.Pos v (G.R w) a := G.gpm (G.c ldv.u0) rvw.u1 (G.d bdvw.v0) (G.d cv.c1) (G.d rdv.u0)
  have f98 : G.Pos v (G.R f) a := G.gpm (G.c ldv.u0) rvf.u1 (G.d bdvf.v0) (G.d cv.c1) (G.d rdv.u0)
  have f99 : G.Pos (G.R a) (G.R v) (G.R (G.R a)) := G.rotP rfl rfl rfl cv.c2
  have f100 : G.Pos v (G.R a) (G.R w) := G.gpp ldv.v0 f97 (G.c cv.c2) (G.d bdvw.v0) (G.c ldv.u0)
  have f101 : G.Pos v (G.R a) (G.R f) := G.gpp ldv.v0 f98 (G.c cv.c2) (G.d bdvf.v0) (G.c ldv.u0)
  have f102 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f103 : G.Pos (G.R a) (G.R b) (G.R w) := G.rotP rfl rfl rfl cw.c1
  have f104 : G.Pos a w (G.R f) := G.gpq cw.c1 (G.d f98) (G.d f85) lvw.u0 cv.c1
  have f105 : G.Pos b (G.R w) w := G.gpp rwf.v0 (G.c cw.c1) f88 (G.c rwf.u0) f58
  have f106 : G.Pos w (G.R f) u := G.gpn (G.d ruw.u0) (G.c f104) (G.c luw.u0) rwf.u1 (G.d cw.c1)
  have f107 : G.Pos w (G.R f) v := G.gpn (G.d rvw.u0) (G.c f104) (G.c lvw.u0) rwf.u1 (G.d cw.c1)
  have f108 : G.Pos (G.R a) (G.R w) (G.R (G.R a)) := G.rotP rfl rfl rfl cw.c2
  have f109 : G.Pos w (G.R a) (G.R f) := G.gpp ldw.v0 (G.c f104) (G.c cw.c2) (G.d bdwf.v0) (G.c ldw.u0)
  have f110 : G.Pos (G.R b) b (G.R w) := G.rotP rfl (G.cube b).symm rfl cw.c3
  have f111 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f112 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f0) (G.c cd.d1) f81 f6 (G.d hab.o2)
  have f113 : G.Pos (G.R a) (G.R u) b := G.gpq f83 (G.c cd.d1) (G.c hab.t2) (G.c lud.v1) f61
  have f114 : G.Pos b (G.R u) a := G.gpq (G.d f113) (G.c f56) (G.c hab.t1) rud.v0 cd.d1
  have f115 : G.Pos b (G.R a) (G.R v) := G.gpp cd.d1 f84 (G.c hab.t1) rdv.u1 (G.c f56)
  have f116 : G.Pos b (G.R a) (G.R (G.R v)) := G.gpp cd.d1 f87 (G.c hab.t1) rdv.u2 (G.c f56)
  have f117 : G.Pos b (G.R a) (G.R w) := G.gpp cd.d1 f88 (G.c hab.t1) rdw.u1 (G.c f56)
  have f118 : G.Pos b (G.R a) (G.R (G.R w)) := G.gpp cd.d1 f89 (G.c hab.t1) rdw.u2 (G.c f56)
  have f119 : G.Pos b (G.R a) (G.R d) := G.gpp cd.d1 f90 (G.c hab.t1) (G.d f32) (G.c f56)
  have f120 : G.Pos b (G.R a) (G.R e) := G.gpp cd.d1 f91 (G.c hab.t1) rde.u1 (G.c f56)
  have f121 : G.Pos b (G.R a) (G.R (G.R e)) := G.gpp cd.d1 f92 (G.c hab.t1) rde.u2 (G.c f56)
  have f122 : G.Pos b (G.R a) (G.R f) := G.gpp cd.d1 f85 (G.c hab.t1) rdf.u1 (G.c f56)
  have f123 : G.Pos b (G.R a) (G.R (G.R f)) := G.gpp cd.d1 f86 (G.c hab.t1) rdf.u2 (G.c f56)
  have f124 : G.Pos b d (G.R (G.R a)) := G.gpq cd.d1 (G.d f82) (G.d f81) cd.d2 hab.t2
  have f125 : G.Pos b (G.R u) (G.R (G.R a)) := G.gpq (G.d f113) f124 (G.d f81) rud.v0 cd.d1
  have f126 : G.Pos b (G.R u) u := G.gpq (G.d f113) (G.c rud.u0) (G.d f64) rud.v0 cd.d1
  have f128 : G.Pos d (G.R u) (G.R (G.R a)) := G.gpm (G.d f112) (G.d rud.v0) lud.v1 (G.c f124) (G.d cd.d1)
  have f129 : G.Pos d (G.R (G.R a)) v := G.gpn (G.d ldv.v0) (G.c f124) (G.c rdv.u0) (G.d f112) (G.d cd.d1)
  have f131 : G.Pos d (G.R (G.R a)) e := G.gpn (G.d lde.v0) (G.c f124) (G.c rde.u0) (G.d f112) (G.d cd.d1)
  have f132 : G.Pos d (G.R (G.R a)) f := G.gpn (G.d ldf.v0) (G.c f124) (G.c rdf.u0) (G.d f112) (G.d cd.d1)
  have f133 : G.Pos d (G.R u) (G.R b) := G.gpm (G.d f61) (G.d rud.v0) lud.v1 (G.c cd.d2) (G.d cd.d1)
  have f134 : G.Pos d (G.R a) (G.R v) := G.gpn (G.c rdv.u1) f31 qdv.t2 (G.d cd.d1) f32
  have f135 : G.Pos d (G.R a) (G.R f) := G.gpn (G.c rdf.u1) f134 bdvf.v1 (G.d cd.d1) (G.c rdv.u1)
  have f136 : G.Pos d (G.R a) (G.R w) := G.gpn (G.c rdw.u1) f31 qdw.t2 (G.d cd.d1) f32
  have f137 : G.Pos d (G.R a) (G.R e) := G.gpn (G.c rde.u1) f31 qde.t2 (G.d cd.d1) f32
  have f138 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl cd.d2
  have f139 : G.Pos b (G.R v) (G.R (G.R a)) := G.gpq rdv.u1 (G.d f82) f124 (G.c f102) cd.d2
  have f140 : G.Pos b (G.R w) (G.R (G.R a)) := G.gpq rdw.u1 (G.d f82) f124 (G.c f110) cd.d2
  have f141 : G.Pos b e (G.R (G.R a)) := G.gpq rde.u0 (G.d f82) f124 ce.d2 cd.d2
  have f142 : G.Pos b f (G.R (G.R a)) := G.gpq rdf.u0 (G.d f82) f124 cf.d2 cd.d2
  have f143 : G.Pos b (G.R v) G.O := G.gpq rdv.u1 (G.c nb) f15 (G.c f102) cd.d2
  have f144 : G.Pos b (G.R w) G.O := G.gpq rdw.u1 (G.c nb) f15 (G.c f110) cd.d2
  have f145 : G.Pos (G.R b) a (G.R v) := G.gpp (G.c f14) (G.c rdv.v1) (G.d f74) f102 (G.d cd.d2)
  have f146 : G.Pos (G.R b) a (G.R w) := G.gpp (G.c f14) (G.c rdw.v1) (G.d f74) f110 (G.d cd.d2)
  have f147 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f82 (G.c f61) (G.c f70) (G.d cd.d2) (G.d hab.t2)
  have f148 : G.Pos (G.R b) (G.R (G.R a)) (G.R v) := G.gpp f82 (G.c rdv.v1) f147 f102 (G.d cd.d2)
  have f149 : G.Pos (G.R b) (G.R (G.R a)) (G.R w) := G.gpp f82 (G.c rdw.v1) f147 f110 (G.d cd.d2)
  have f150 : G.Pos (G.R b) (G.R (G.R a)) e := G.gpp f82 (G.c rde.v0) f147 (G.d ce.d2) (G.d cd.d2)
  have f151 : G.Pos (G.R b) (G.R (G.R a)) f := G.gpp f82 (G.c rdf.v0) f147 (G.d cf.d2) (G.d cd.d2)
  have f152 : G.Pos (G.R b) (G.R v) (G.R u) := G.gpq f102 (G.d f133) f94 (G.c rdv.v1) (G.d cd.d2)
  have f153 : G.Pos (G.R b) (G.R w) (G.R u) := G.gpq f110 (G.d f133) f94 (G.c rdw.v1) (G.d cd.d2)
  have f155 : G.Pos (G.R b) f (G.R u) := G.gpq (G.d cf.d2) (G.d f133) f94 (G.c rdf.v0) (G.d cd.d2)
  have f156 : G.Pos (G.R b) G.O (G.R v) := G.gpp (G.d nb) (G.c rdv.v1) (G.d f67) f102 (G.d cd.d2)
  have f157 : G.Pos (G.R b) G.O (G.R w) := G.gpp (G.d nb) (G.c rdw.v1) (G.d f67) f110 (G.d cd.d2)
  have f158 : G.Pos d (G.R b) u := G.gpp (G.c f67) (G.d rud.u0) (G.c cd.d2) (G.d qud.o1) (G.c f15)
  have f159 : G.Pos d (G.R b) (G.R d) := G.gpp rdv.v1 f32 (G.c cd.d2) qdv.t2 (G.c rdv.u1)
  have f160 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f161 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f0) (G.d cd.d3) f112 (G.d na) f6
  have f162 : G.Pos d (G.R v) a := G.gpq f134 f30 (G.c cd.d3) qdv.t2 f31
  have f163 : G.Pos d (G.R f) a := G.gpq f135 f162 (G.c cd.d3) bdvf.v1 f134
  have f164 : G.Pos d (G.R w) a := G.gpq f136 f30 (G.c cd.d3) qdw.t2 f31
  have f165 : G.Pos d (G.R e) a := G.gpq f137 f30 (G.c cd.d3) qde.t2 f31
  have f166 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl ce.d1
  have f167 : G.Pos (G.R a) (G.R (G.R a)) e := G.gpp f161 (G.c ce.d1) f81 (G.d ce.d3) (G.d hab.t1)
  have f168 : G.Pos (G.R a) (G.R (G.R a)) v := G.gpp f167 f65 f81 (G.c lev.v0) (G.c ce.d1)
  have f169 : G.Pos (G.R a) (G.R v) e := G.gpp f99 (G.c ce.d1) (G.c f115) f167 f81
  have f170 : G.Pos (G.R a) (G.R (G.R a)) w := G.gpp f167 f66 f81 (G.c lew.v0) (G.c ce.d1)
  have f171 : G.Pos (G.R a) (G.R w) e := G.gpp f108 (G.c ce.d1) (G.c f117) f167 f81
  have f172 : G.Pos (G.R a) (G.R (G.R a)) f := G.gpp f167 (G.c cf.d1) f81 (G.c lef.v0) (G.c ce.d1)
  have f173 : G.Pos (G.R a) (G.R f) e := G.gpp (G.c f135) (G.c ce.d1) (G.c f122) (G.c lde.v0) (G.c cd.d1)
  have f174 : G.Pos e (G.R u) (G.R (G.R a)) := G.gpm (G.d f167) (G.d rue.v0) lue.v1 (G.c f141) (G.d ce.d1)
  have f177 : G.Pos e (G.R (G.R a)) f := G.gpn (G.d lef.v0) (G.c f141) (G.c ref.u0) (G.d f167) (G.d ce.d1)
  have f181 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl ce.d2
  have f182 : G.Pos e (G.R b) u := G.gpp (G.c f68) (G.d rue.u0) (G.c ce.d2) (G.d que.o1) (G.c f16)
  have f183 : G.Pos e (G.R b) (G.R e) := G.gpp rev.v1 f41 (G.c ce.d2) qev.t2 (G.c rev.u1)
  have f184 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl ce.d3
  have f185 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp f161 (G.c lue.v0) f167 (G.d cu.c2) (G.d ce.d3)
  have f186 : G.Pos (G.R a) (G.R u) a := G.gpp f93 (G.d ce.d3) (G.c lue.v1) f161 f167
  have f187 : G.Pos (G.R a) (G.R v) a := G.gpp f99 (G.d ce.d3) f169 f161 f167
  have f188 : G.Pos (G.R a) (G.R w) a := G.gpp f108 (G.d ce.d3) f171 f161 f167
  have f189 : G.Pos (G.R a) (G.R d) a := G.gpp f160 (G.d ce.d3) (G.c lde.v1) f161 f167
  have f190 : G.Pos (G.R a) (G.R e) a := G.gpp f184 (G.d ce.d3) (G.c f40) f161 f167
  have f191 : G.Pos (G.R a) (G.R u) u := G.gpp f186 (G.c lue.v0) (G.c lue.v1) (G.d cu.c2) (G.d ce.d3)
  have f192 : G.Pos (G.R a) (G.R v) u := G.gpp f187 (G.c lue.v0) f169 (G.d cu.c2) (G.d ce.d3)
  have f193 : G.Pos (G.R a) (G.R w) u := G.gpp f188 (G.c lue.v0) f171 (G.d cu.c2) (G.d ce.d3)
  have f194 : G.Pos (G.R a) (G.R d) u := G.gpp f189 (G.c lue.v0) (G.c lde.v1) (G.d cu.c2) (G.d ce.d3)
  have f195 : G.Pos (G.R a) (G.R e) u := G.gpp f190 (G.c lue.v0) (G.c f40) (G.d cu.c2) (G.d ce.d3)
  have f196 : G.Pos e (G.R v) a := G.gpq (G.d f169) f39 (G.c ce.d3) qev.t2 f40
  have f198 : G.Pos e (G.R w) a := G.gpq (G.d f171) f39 (G.c ce.d3) qew.t2 f40
  have f199 : G.Pos (G.R b) (G.R (G.R a)) (G.R f) := G.rotP rfl rfl rfl cf.d1
  have f200 : G.Pos f (G.R u) (G.R (G.R a)) := G.gpm (G.d f172) (G.d ruf.v0) luf.v1 (G.c f142) (G.d cf.d1)
  have f205 : G.Pos (G.R b) (G.R f) (G.R (G.R b)) := G.rotP rfl rfl rfl cf.d2
  have f206 : G.Pos f (G.R b) u := G.gpp (G.c f69) (G.d ruf.u0) (G.c cf.d2) (G.d quf.o1) (G.c f17)
  have f207 : G.Pos f (G.R b) v := G.gpp (G.c f69) (G.d rvf.u0) (G.c cf.d2) (G.d qvf.o1) (G.c f17)
  have f208 : G.Pos f (G.R b) w := G.gpp (G.c f69) (G.d rwf.u0) (G.c cf.d2) (G.d qwf.o1) (G.c f17)
  have f209 : G.Pos (G.R a) (G.R f) (G.R (G.R a)) := G.rotP rfl rfl rfl cf.d3
  have f210 : G.Pos a u (G.R u) := G.gpq luf.u0 (G.d f186) luf.u1 cu.c2 cf.d3
  have f211 : G.Pos a u (G.R v) := G.gpq luf.u0 (G.d f187) lvf.u1 cu.c2 cf.d3
  have f212 : G.Pos a u (G.R w) := G.gpq luf.u0 (G.d f188) lwf.u1 cu.c2 cf.d3
  have f213 : G.Pos a u (G.R d) := G.gpq luf.u0 (G.d f189) ldf.u1 cu.c2 cf.d3
  have f214 : G.Pos a u (G.R e) := G.gpq luf.u0 (G.d f190) lef.u1 cu.c2 cf.d3
  have f215 : G.Pos (G.R a) (G.R f) a := G.gpp f209 (G.d cf.d3) (G.c f50) f161 f172
  have f216 : G.Pos (G.R a) (G.R f) u := G.gpp f215 (G.c luf.v0) (G.c f50) (G.d cu.c2) (G.d cf.d3)
  have f217 : G.Pos (G.R a) (G.R d) (G.R u) := G.rotP rfl rfl rfl lud.u0
  have f218 : G.Pos a u (G.R f) := G.gpq lud.u0 (G.d f215) (G.d f163) cu.c2 cd.d3
  have f219 : G.Pos u d (G.R v) := G.gpm ruv.u1 (G.d lud.u0) rud.u0 (G.c f211) (G.d cu.c1)
  have f220 : G.Pos u d (G.R w) := G.gpm ruw.u1 (G.d lud.u0) rud.u0 (G.c f212) (G.d cu.c1)
  have f221 : G.Pos u d (G.R e) := G.gpm rue.u1 (G.d lud.u0) rud.u0 (G.c f214) (G.d cu.c1)
  have f222 : G.Pos u d (G.R f) := G.gpm ruf.u1 (G.d lud.u0) rud.u0 (G.c f218) (G.d cu.c1)
  have f223 : G.Pos (G.R d) (G.R (G.R a)) (G.R u) := G.rotP rfl rfl rfl lud.v0
  have f224 : G.Pos (G.R a) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl lud.u1
  have f225 : G.Pos (G.R u) (G.R b) a := G.gpn (G.c f186) (G.c f133) (G.d lud.u1) (G.d f83) (G.d lud.v1)
  have f226 : G.Pos (G.R u) (G.R d) a := G.gpn (G.c f186) (G.c qud.t2) (G.d lud.u1) (G.d f217) (G.d lud.v1)
  have f227 : G.Pos (G.R u) (G.R b) u := G.gpp f225 (G.d qud.t1) (G.c f133) (G.d f210) (G.d lud.u1)
  have f228 : G.Pos (G.R u) (G.R d) u := G.gpp f226 (G.d qud.t1) (G.c qud.t2) (G.d f210) (G.d lud.u1)
  have f229 : G.Pos d (G.R u) (G.R v) := G.gpn (G.c rdv.u1) (G.c lud.u1) f162 (G.d rud.v0) (G.d f56)
  have f230 : G.Pos d (G.R u) (G.R w) := G.gpn (G.c rdw.u1) (G.c lud.u1) f164 (G.d rud.v0) (G.d f56)
  have f231 : G.Pos d (G.R u) (G.R e) := G.gpn (G.c rde.u1) (G.c lud.u1) f165 (G.d rud.v0) (G.d f56)
  have f232 : G.Pos d (G.R u) (G.R f) := G.gpn (G.c rdf.u1) (G.c lud.u1) f163 (G.d rud.v0) (G.d f56)
  have f233 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl lud.v1
  have f234 : G.Pos (G.R a) (G.R u) G.O := G.gpp f93 f6 (G.c lud.v1) (G.c f0) f112
  have f235 : G.Pos (G.R a) (G.R d) G.O := G.gpp f217 f6 (G.c f31) f234 (G.c lud.v1)
  have f236 : G.Pos (G.R u) (G.R b) (G.R (G.R a)) := G.gpn (G.c f93) (G.c f133) (G.c f128) (G.d f83) (G.d lud.v1)
  have f237 : G.Pos (G.R u) (G.R (G.R a)) v := G.gpp (G.c f128) (G.d luv.v1) (G.c f93) (G.c budv.v0) (G.d lud.v1)
  have f238 : G.Pos (G.R u) (G.R (G.R a)) w := G.gpp (G.c f128) (G.d luw.v1) (G.c f93) (G.c budw.v0) (G.d lud.v1)
  have f239 : G.Pos (G.R u) (G.R b) G.O := G.gpn (G.c f234) (G.c f133) (G.d qud.o2) (G.d f83) (G.d lud.v1)
  have f240 : G.Pos (G.R u) (G.R d) G.O := G.gpn (G.c f234) (G.c qud.t2) (G.d qud.o2) (G.d f217) (G.d lud.v1)
  have f241 : G.Pos (G.R d) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm lud.v2
  have f242 : G.Pos (G.R a) (G.R (G.R u)) b := G.gpq f224 (G.c cd.d1) (G.c f119) (G.c lud.v2) (G.c f31)
  have f243 : G.Pos (G.R u) (G.R b) (G.R d) := G.rotP rfl rfl rfl rud.u0
  have f244 : G.Pos u v (G.R w) := G.gpq ruv.u0 f220 ruw.u1 budv.u0 rud.u0
  have f245 : G.Pos u v (G.R f) := G.gpq ruv.u0 f222 ruf.u1 budv.u0 rud.u0
  have f249 : G.Pos (G.R b) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl rud.v0
  have f250 : G.Pos (G.R u) (G.R b) v := G.gpp (G.c f133) (G.c ruv.v0) (G.d f94) (G.c budv.v0) (G.c rud.v0)
  have f252 : G.Pos (G.R u) (G.R w) v := G.gpp (G.c f230) (G.c ruv.v0) (G.c ruw.v1) (G.c budv.v0) (G.c rud.v0)
  have f256 : G.Pos (G.R d) (G.R (G.R a)) b := G.gpp f241 (G.d f119) (G.c f160) (G.d rud.u1) (G.c f194)
  have f257 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl rud.v1
  have f258 : G.Pos (G.R d) (G.R (G.R a)) d := G.gpp f256 (G.d qud.t2) f223 (G.c f32) (G.d rud.v1)
  have f259 : G.Pos b (G.R (G.R d)) a := G.gpq rud.v2 (G.c cu.c1) f114 (G.c rud.u2) f126
  have f260 : G.Pos b (G.R a) (G.R (G.R d)) := G.gpp (G.d f113) (G.c rud.u2) (G.d f64) rud.v2 f126
  have f261 : G.Pos (G.R b) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm rud.v2
  have f262 : G.Pos G.O (G.R d) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl qud.o2
  have f263 : G.Pos (G.R u) (G.R d) (G.R (G.R u)) := G.rotP rfl rfl rfl qud.t1
  have f264 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl qud.t2
  have f265 : G.Pos (G.R u) (G.R (G.R u)) d := G.gpq f263 (G.d qud.o2) (G.c qud.t2) (G.c f18) f240
  have f266 : G.Pos d (G.R v) (G.R (G.R a)) := G.gpq f229 (G.d f258) f128 qdv.t2 qud.t2
  have f268 : G.Pos d (G.R e) (G.R (G.R a)) := G.gpq f231 (G.d f258) f128 qde.t2 qud.t2
  have f269 : G.Pos d (G.R f) (G.R (G.R a)) := G.gpq f232 (G.d f258) f128 qdf.t2 qud.t2
  have f270 : G.Pos (G.R d) (G.R (G.R u)) d := G.gpn (G.d f159) (G.c f263) (G.d qud.t2) (G.d f249) (G.d f243)
  have f271 : G.Pos (G.R u) (G.R e) (G.R d) := G.rotP rfl rfl rfl bude.u0
  have f272 : G.Pos (G.R e) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl bude.v0
  have f273 : G.Pos (G.R u) (G.R (G.R u)) e := G.gpq f263 (G.c bude.v0) (G.c bude.v1) f265 (G.c qud.t2)
  have f275 : G.Pos (G.R u) (G.R e) (G.R (G.R d)) := G.rotP rfl rfl rfl bude.u1
  have f277 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl bude.v1
  have f284 : G.Pos (G.R u) (G.R (G.R u)) v := G.gpq f263 (G.c buev.v0) (G.c budv.v1) f273 (G.c bude.v1)
  have f285 : G.Pos (G.R u) (G.R (G.R u)) w := G.gpq f263 (G.c buew.v0) (G.c budw.v1) f273 (G.c bude.v1)
  have f286 : G.Pos (G.R u) (G.R e) (G.R (G.R u)) := G.gpp f271 f273 (G.c que.t2) f263 (G.c bude.v1)
  have f289 : G.Pos (G.R e) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm bude.v2
  have f290 : G.Pos (G.R u) (G.R v) (G.R d) := G.rotP rfl rfl rfl budv.u0
  have f291 : G.Pos u v (G.R b) := G.gpq buvf.u0 (G.d f158) (G.d f206) budv.u0 budf.u0
  have f292 : G.Pos (G.R v) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl budv.v0
  have f294 : G.Pos (G.R u) (G.R v) (G.R (G.R d)) := G.rotP rfl rfl rfl budv.u1
  have f296 : G.Pos (G.R v) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl budv.v1
  have f297 : G.Pos (G.R u) (G.R v) a := G.gpp f290 (G.d luv.u1) (G.c quv.t2) f226 (G.c budv.v1)
  have f298 : G.Pos (G.R u) (G.R a) (G.R v) := G.gpn (G.c quv.t2) (G.d f217) f290 (G.d luv.v1) (G.c budv.v1)
  have f299 : G.Pos (G.R u) (G.R v) (G.R (G.R a)) := G.gpp f290 f237 (G.c quv.t2) (G.d f223) (G.c budv.v1)
  have f301 : G.Pos (G.R u) (G.R v) (G.R (G.R u)) := G.gpp f290 f284 (G.c quv.t2) f263 (G.c budv.v1)
  have f303 : G.Pos (G.R v) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm budv.v2
  have f304 : G.Pos (G.R u) (G.R w) (G.R d) := G.rotP rfl rfl rfl budw.u0
  have f305 : G.Pos u w (G.R b) := G.gpq buwf.u0 (G.d f158) (G.d f206) budw.u0 budf.u0
  have f306 : G.Pos (G.R w) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl budw.v0
  have f311 : G.Pos (G.R u) (G.R w) a := G.gpp f304 (G.d luw.u1) (G.c quw.t2) f226 (G.c budw.v1)
  have f312 : G.Pos (G.R u) (G.R a) (G.R w) := G.gpn (G.c quw.t2) (G.d f217) f304 (G.d luw.v1) (G.c budw.v1)
  have f315 : G.Pos (G.R u) (G.R w) (G.R (G.R u)) := G.gpp f304 f285 (G.c quw.t2) f263 (G.c budw.v1)
  have f317 : G.Pos (G.R w) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm budw.v2
  have f318 : G.Pos (G.R u) (G.R f) (G.R d) := G.rotP rfl rfl rfl budf.u0
  have f319 : G.Pos (G.R f) (G.R (G.R u)) (G.R d) := G.rotP rfl rfl rfl budf.v0
  have f321 : G.Pos (G.R u) (G.R f) (G.R (G.R d)) := G.rotP rfl rfl rfl budf.u1
  have f323 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R d)) := G.rotP rfl rfl rfl budf.v1
  have f324 : G.Pos (G.R u) (G.R f) a := G.gpp f318 (G.d luf.u1) (G.c quf.t2) f226 (G.c budf.v1)
  have f325 : G.Pos (G.R u) (G.R a) (G.R f) := G.gpn (G.c quf.t2) (G.d f217) f318 (G.d luf.v1) (G.c budf.v1)
  have f326 : G.Pos (G.R u) (G.R f) (G.R (G.R a)) := G.gpp f318 (G.c f200) (G.c quf.t2) (G.d f223) (G.c budf.v1)
  have f327 : G.Pos (G.R u) (G.R f) u := G.gpp f318 (G.d quf.t1) (G.c quf.t2) f228 (G.c budf.v1)
  have f330 : G.Pos (G.R f) (G.R (G.R u)) d := G.rotP rfl rfl (G.cube d).symm budf.v2
  have f331 : G.Pos (G.R a) (G.R e) (G.R (G.R u)) := G.rotP rfl rfl rfl lue.u1
  have f336 : G.Pos (G.R a) (G.R f) G.O := G.gpp (G.c f325) f7 f173 f234 (G.c lue.v1)
  have f338 : G.Pos (G.R u) (G.R b) (G.R e) := G.rotP rfl rfl rfl rue.u0
  have f339 : G.Pos (G.R b) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl rue.v0
  have f342 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl rue.v1
  have f345 : G.Pos G.O (G.R e) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl que.o2
  have f346 : G.Pos (G.R u) (G.R (G.R u)) u := G.gpp (G.c f18) (G.d que.t1) f273 (G.d nu) (G.d que.o2)
  have f347 : G.Pos (G.R e) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl que.t2
  have f351 : G.Pos (G.R e) (G.R (G.R u)) e := G.gpn (G.d f183) (G.c f286) (G.d que.t2) (G.d f339) (G.d f338)
  have f352 : G.Pos (G.R u) (G.R v) (G.R e) := G.rotP rfl rfl rfl buev.u0
  have f353 : G.Pos (G.R v) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buev.v0
  have f357 : G.Pos (G.R v) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl buev.v1
  have f359 : G.Pos (G.R u) (G.R w) (G.R e) := G.rotP rfl rfl rfl buew.u0
  have f360 : G.Pos (G.R w) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buew.v0
  have f362 : G.Pos (G.R u) (G.R w) (G.R (G.R e)) := G.rotP rfl rfl rfl buew.u1
  have f364 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl buew.v1
  have f367 : G.Pos (G.R f) (G.R (G.R u)) (G.R e) := G.rotP rfl rfl rfl buef.v0
  have f369 : G.Pos (G.R u) (G.R f) (G.R (G.R e)) := G.rotP rfl rfl rfl buef.u1
  have f371 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R e)) := G.rotP rfl rfl rfl buef.v1
  have f373 : G.Pos (G.R a) (G.R v) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.u1
  have f374 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl luv.v1
  have f375 : G.Pos (G.R v) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luv.v2
  have f376 : G.Pos (G.R a) (G.R b) (G.R (G.R u)) := G.gpp f95 (G.c luv.v2) f78 f373 (G.c f21)
  have f377 : G.Pos (G.R b) (G.R (G.R u)) (G.R v) := G.rotP rfl rfl rfl ruv.v0
  have f378 : G.Pos (G.R u) (G.R b) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.u1
  have f379 : G.Pos (G.R v) (G.R b) u := G.gpp (G.d f145) (G.d ruv.u1) (G.d f102) (G.d f211) (G.c f84)
  have f380 : G.Pos (G.R v) (G.R (G.R a)) v := G.gpp f375 (G.c f96) (G.c f139) (G.c f22) (G.d ruv.u1)
  have f382 : G.Pos (G.R v) (G.R b) v := G.gpp f379 (G.c f96) (G.d f102) (G.c f22) (G.d ruv.u1)
  have f384 : G.Pos (G.R v) (G.R w) u := G.gpn (G.d f219) (G.c rvw.v1) (G.d ruv.u1) (G.d bdvw.v1) (G.d rdv.u1)
  have f385 : G.Pos (G.R v) (G.R f) u := G.gpn (G.d f219) (G.c rvf.v1) (G.d ruv.u1) (G.d bdvf.v1) (G.d rdv.u1)
  have f386 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl ruv.v1
  have f387 : G.Pos (G.R v) (G.R u) (G.R w) := G.gpm (G.d bdvw.v1) (G.d ruv.v1) (G.d f229) (G.c rvw.v1) (G.d rdv.u1)
  have f388 : G.Pos (G.R v) (G.R u) (G.R f) := G.gpm (G.d bdvf.v1) (G.d ruv.v1) (G.d f229) (G.c rvf.v1) (G.d rdv.u1)
  have f389 : G.Pos (G.R b) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm ruv.v2
  have f390 : G.Pos G.O (G.R v) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quv.o2
  have f391 : G.Pos (G.R v) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl quv.t2
  have f392 : G.Pos v (G.R v) (G.R (G.R u)) := G.gpq quv.t2 (G.d f389) (G.d f284) (G.d f382) (G.d f250)
  have f393 : G.Pos (G.R v) (G.R (G.R u)) b := G.gpp (G.c f392) (G.d ruv.v1) (G.c f301) (G.c f96) (G.d quv.t2)
  have f400 : G.Pos v w (G.R b) := G.gpm (G.d f207) (G.d buvw.u0) bvwf.u0 (G.c f291) (G.d buvf.u0)
  have f401 : G.Pos (G.R u) (G.R w) (G.R (G.R v)) := G.rotP rfl rfl rfl buvw.u1
  have f402 : G.Pos (G.R v) (G.R f) w := G.gpp f385 (G.c rvw.v0) (G.c rvf.v1) (G.d buvw.u1) (G.d ruv.u1)
  have f403 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl buvw.v1
  have f406 : G.Pos (G.R v) (G.R a) (G.R w) := G.gpm f387 (G.d lvw.v1) (G.d f298) (G.c qvw.t2) (G.d buvw.v1)
  have f407 : G.Pos (G.R v) (G.R a) (G.R f) := G.gpm f388 (G.d lvw.v1) (G.d f298) f402 (G.d buvw.v1)
  have f410 : G.Pos (G.R w) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvw.v2
  have f413 : G.Pos (G.R f) (G.R (G.R u)) v := G.rotP rfl rfl (G.cube v).symm buvf.v2
  have f414 : G.Pos (G.R a) (G.R w) (G.R (G.R u)) := G.rotP rfl rfl rfl luw.u1
  have f416 : G.Pos (G.R w) (G.R (G.R a)) u := G.rotP rfl rfl (G.cube u).symm luw.v2
  have f423 : G.Pos (G.R w) (G.R b) u := G.gpp (G.d f146) (G.d ruw.u1) (G.d f110) (G.d f212) (G.c f88)
  have f424 : G.Pos (G.R w) (G.R (G.R a)) v := G.gpp f416 (G.d rvw.u1) (G.c f140) (G.d f244) (G.d ruw.u1)
  have f425 : G.Pos (G.R w) (G.R (G.R a)) w := G.gpp f416 (G.c f105) (G.c f140) (G.c f27) (G.d ruw.u1)
  have f426 : G.Pos (G.R w) (G.R b) v := G.gpp f423 (G.d rvw.u1) (G.d f110) (G.d f244) (G.d ruw.u1)
  have f429 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R w)) := G.rotP rfl rfl rfl ruw.v1
  have f430 : G.Pos (G.R w) (G.R (G.R u)) b := G.gpp f410 (G.d ruw.v1) (G.c f315) (G.d rvw.u1) (G.c f252)
  have f431 : G.Pos (G.R w) (G.R u) (G.R f) := G.gpm (G.d bdwf.v1) (G.d ruw.v1) (G.d f230) (G.c rwf.v1) (G.d rdw.u1)
  have f442 : G.Pos (G.R w) (G.R f) a := G.gpn (G.c f311) (G.c qwf.t2) (G.d lwf.u1) f431 (G.d buwf.v1)
  have f446 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R u)) := G.rotP rfl rfl rfl luf.v1
  have f450 : G.Pos (G.R u) (G.R b) (G.R f) := G.rotP rfl rfl rfl ruf.u0
  have f451 : G.Pos (G.R b) (G.R (G.R u)) (G.R f) := G.rotP rfl rfl rfl ruf.v0
  have f456 : G.Pos (G.R b) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl ruf.v1
  have f459 : G.Pos G.O (G.R f) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl quf.o2
  have f460 : G.Pos (G.R f) (G.R (G.R u)) (G.R (G.R f)) := G.rotP rfl rfl rfl quf.t2
  have f463 : G.Pos (G.R a) (G.R e) (G.R d) := G.rotP rfl rfl rfl lde.u0
  have f464 : G.Pos (G.R e) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl lde.v0
  have f466 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R d)) := G.rotP rfl rfl rfl lde.v1
  have f467 : G.Pos (G.R b) (G.R d) (G.R e) := G.rotP rfl rfl rfl rde.u0
  have f470 : G.Pos (G.R d) (G.R (G.R b)) (G.R e) := G.rotP rfl rfl rfl rde.v0
  have f471 : G.Pos (G.R b) (G.R d) e := G.gpp f467 (G.c rde.v0) (G.c f159) (G.c f183) (G.c rde.v1)
  have f472 : G.Pos e (G.R d) b := G.gpm (G.c ce.d2) (G.d f34) (G.d f471) (G.d rde.u0) (G.d rde.v0)
  have f476 : G.Pos (G.R b) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.u1
  have f477 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl rde.v1
  have f479 : G.Pos (G.R e) (G.R d) e := G.gpn (G.d f183) (G.c qde.t2) (G.d qde.t1) (G.d f467) (G.d rde.v1)
  have f480 : G.Pos (G.R d) (G.R (G.R b)) e := G.rotP rfl rfl (G.cube e).symm rde.v2
  have f482 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f111 (G.c rde.v2) f147 f476 (G.c f159)
  have f483 : G.Pos G.O (G.R e) (G.R d) := G.rotP G.RO.symm rfl rfl qde.o1
  have f484 : G.Pos G.O (G.R d) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl qde.o2
  have f486 : G.Pos (G.R e) (G.R (G.R e)) d := G.gpq f347 (G.d qde.o2) f289 (G.c f38) (G.c f345)
  have f488 : G.Pos (G.R e) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl qde.t1
  have f489 : G.Pos e (G.R v) (G.R d) := G.gpq (G.d bdev.v0) (G.d f479) (G.d f34) qev.t2 qde.t1
  have f492 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl qde.t2
  have f493 : G.Pos (G.R d) (G.R a) (G.R b) := G.gpq (G.d f31) (G.c f467) (G.d f159) (G.d f463) (G.d qde.t2)
  have f494 : G.Pos (G.R d) (G.R (G.R a)) G.O := G.gpn (G.d f483) f258 (G.d nd) (G.d f464) (G.d qde.t2)
  have f495 : G.Pos (G.R d) (G.R (G.R b)) d := G.gpp f480 (G.d qde.t2) f470 (G.c f34) (G.c f479)
  have f496 : G.Pos (G.R d) (G.R (G.R e)) d := G.gpp (G.c f484) (G.d qde.t2) (G.c f488) (G.d nd) (G.d f483)
  have f497 : G.Pos (G.R e) (G.R (G.R e)) (G.R a) := G.gpq f488 (G.d f137) (G.c f463) f486 (G.c qde.t2)
  have f498 : G.Pos (G.R e) (G.R (G.R a)) (G.R (G.R e)) := G.gpp f464 f486 (G.c f268) f488 (G.c qde.t2)
  have f500 : G.Pos (G.R v) (G.R d) (G.R e) := G.rotP rfl rfl rfl bdev.u0
  have f502 : G.Pos (G.R v) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdev.u1
  have f503 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdev.v1
  have f504 : G.Pos (G.R v) (G.R e) (G.R a) := G.gpq f353 (G.d f134) (G.c f373) (G.c bdev.v1) f303
  have f506 : G.Pos (G.R d) (G.R (G.R v)) e := G.rotP rfl rfl (G.cube e).symm bdev.v2
  have f507 : G.Pos (G.R v) (G.R (G.R e)) (G.R a) := G.gpq f357 (G.d f134) (G.c f373) (G.c bdev.v2) f303
  have f513 : G.Pos (G.R w) (G.R e) (G.R a) := G.gpq f360 (G.d f136) (G.c f414) (G.c bdew.v1) f317
  have f516 : G.Pos (G.R w) (G.R (G.R e)) (G.R a) := G.gpq f364 (G.d f136) (G.c f414) (G.c bdew.v2) f317
  have f520 : G.Pos (G.R f) (G.R d) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.u1
  have f521 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl bdef.v1
  have f522 : G.Pos (G.R e) (G.R a) (G.R f) := G.gpm (G.d bdef.v1) (G.c f331) (G.d f137) (G.d f367) f289
  have f524 : G.Pos (G.R d) (G.R (G.R f)) e := G.rotP rfl rfl (G.cube e).symm bdef.v2
  have f527 : G.Pos (G.R a) (G.R v) (G.R d) := G.rotP rfl rfl rfl ldv.u0
  have f528 : G.Pos (G.R v) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl ldv.v0
  have f529 : G.Pos (G.R a) (G.R v) (G.R (G.R d)) := G.rotP rfl rfl rfl ldv.u1
  have f531 : G.Pos (G.R a) (G.R w) (G.R d) := G.gpp (G.c f406) (G.c ldv.v1) (G.c f100) f527 (G.c f21)
  have f532 : G.Pos (G.R a) (G.R f) (G.R d) := G.gpp (G.c f407) (G.c ldv.v1) (G.c f101) f527 (G.c f21)
  have f533 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp f95 (G.c ldv.v2) f78 f529 (G.c f21)
  have f537 : G.Pos (G.R d) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rdv.v0
  have f538 : G.Pos (G.R b) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.u1
  have f539 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.v1
  have f540 : G.Pos (G.R b) (G.R d) v := G.rotP rfl rfl (G.cube v).symm rdv.u2
  have f541 : G.Pos (G.R d) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rdv.v2
  have f542 : G.Pos (G.R b) (G.R (G.R v)) (G.R a) := G.gpq f386 (G.c f61) (G.c f376) (G.c rdv.v2) f261
  have f543 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f111 (G.c rdv.v2) f147 f538 (G.c f159)
  have f544 : G.Pos G.O (G.R v) (G.R d) := G.rotP G.RO.symm rfl rfl qdv.o1
  have f545 : G.Pos G.O (G.R d) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl qdv.o2
  have f547 : G.Pos (G.R v) (G.R d) b := G.gpp (G.c f544) (G.d rdv.u1) (G.c qdv.t2) (G.c f143) (G.d qdv.o2)
  have f548 : G.Pos (G.R v) (G.R (G.R v)) d := G.gpq f391 (G.d qdv.o2) f303 (G.c f19) (G.c f390)
  have f549 : G.Pos (G.R v) (G.R (G.R v)) v := G.gpp (G.c f19) (G.d qdv.t1) f548 (G.d nv) (G.d qdv.o2)
  have f550 : G.Pos (G.R v) (G.R d) v := G.gpp (G.c f544) (G.d qdv.t1) (G.c qdv.t2) (G.d nv) (G.d qdv.o2)
  have f553 : G.Pos (G.R v) (G.R (G.R v)) e := G.gpp (G.c f19) (G.c bdev.v0) f548 (G.d qev.o2) (G.d qdv.o2)
  have f558 : G.Pos (G.R v) (G.R d) f := G.gpp (G.c f544) (G.d bdvf.u1) (G.c qdv.t2) (G.d qvf.o2) (G.d qdv.o2)
  have f559 : G.Pos (G.R v) (G.R f) (G.R d) := G.gpn (G.c qdv.t2) (G.d f52) (G.c f544) (G.d bdvf.v1) (G.d qdv.o2)
  have f560 : G.Pos (G.R v) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl qdv.t1
  have f562 : G.Pos (G.R v) (G.R b) (G.R (G.R v)) := G.gpn f548 f382 f549 (G.d rdv.v1) (G.d qdv.t1)
  have f563 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdv.t2
  have f565 : G.Pos (G.R v) (G.R (G.R a)) (G.R (G.R v)) := G.gpp f528 f548 (G.c f266) f560 (G.c qdv.t2)
  have f566 : G.Pos (G.R v) (G.R (G.R v)) (G.R u) := G.gpq f560 (G.d f229) (G.c f290) f548 (G.c qdv.t2)
  have f567 : G.Pos (G.R d) (G.R (G.R b)) (G.R a) := G.gpp f495 (G.d f527) f537 (G.d f31) (G.d qdv.t2)
  have f568 : G.Pos (G.R d) (G.R (G.R e)) (G.R a) := G.gpp f496 (G.d f527) (G.c f502) (G.d f31) (G.d qdv.t2)
  have f569 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R b)) := G.gpn f537 f258 f495 (G.d f528) (G.d qdv.t2)
  have f572 : G.Pos (G.R d) (G.R f) (G.R (G.R a)) := G.gpm (G.d f528) (G.d qdf.t2) (G.d f559) f258 (G.d qdv.t2)
  have f573 : G.Pos (G.R d) (G.R (G.R u)) b := G.gpn (G.c f547) f270 (G.c f32) (G.d f292) (G.d qdv.t2)
  have f574 : G.Pos (G.R d) b (G.R e) := G.gpp (G.c f32) (G.c f500) (G.c f547) (G.d qde.t2) (G.d qdv.t2)
  have f575 : G.Pos (G.R d) (G.R (G.R b)) (G.R u) := G.gpp f495 (G.d f290) f537 (G.d qud.t2) (G.d qdv.t2)
  have f576 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R b)) := G.gpn f537 f270 f495 (G.d f292) (G.d qdv.t2)
  have f577 : G.Pos (G.R d) (G.R (G.R e)) (G.R u) := G.gpp f496 (G.d f290) (G.c f502) (G.d qud.t2) (G.d qdv.t2)
  have f578 : G.Pos (G.R d) (G.R (G.R u)) v := G.gpn (G.c f550) f270 (G.c f37) (G.d f292) (G.d qdv.t2)
  have f581 : G.Pos (G.R d) (G.R (G.R v)) d := G.gpp f506 (G.d qdv.t2) (G.c f560) (G.c f34) (G.d f489)
  have f584 : G.Pos (G.R d) (G.R (G.R w)) (G.R v) := G.rotP rfl rfl rfl bdvw.v0
  have f585 : G.Pos v (G.R w) (G.R d) := G.gpq (G.d bdvw.v0) (G.d f540) (G.d f37) (G.d f426) (G.d rdv.v0)
  have f586 : G.Pos (G.R w) (G.R d) b := G.gpp (G.c f585) (G.d rdw.u1) (G.c qdw.t2) (G.d rvw.u1) (G.c bdvw.v0)
  have f588 : G.Pos (G.R w) (G.R d) w := G.gpp (G.c f585) (G.d qdw.t1) (G.c qdw.t2) (G.c f25) (G.c bdvw.v0)
  have f591 : G.Pos (G.R w) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvw.u1
  have f593 : G.Pos d (G.R e) (G.R (G.R v)) := G.gpp qde.t2 (G.c bdvw.u2) (G.c bdew.u1) (G.d f581) f33
  have f597 : G.Pos (G.R d) (G.R (G.R f)) (G.R v) := G.rotP rfl rfl rfl bdvf.v0
  have f598 : G.Pos (G.R f) (G.R d) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvf.u1
  have f599 : G.Pos (G.R v) (G.R (G.R w)) d := G.gpq (G.d f584) (G.d bdvf.u1) (G.c qdv.t2) (G.c bvwf.v2) f558
  have f602 : G.Pos d (G.R w) (G.R (G.R w)) := G.gpp bdvw.v1 (G.c bdwf.u2) (G.c bdwf.u1) (G.d f599) (G.c bdvf.u1)
  have f603 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvf.v1
  have f604 : G.Pos (G.R f) (G.R d) v := G.rotP rfl rfl (G.cube v).symm bdvf.u2
  have f605 : G.Pos (G.R d) (G.R (G.R f)) v := G.rotP rfl rfl (G.cube v).symm bdvf.v2
  have f609 : G.Pos (G.R d) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rdw.v0
  have f610 : G.Pos (G.R b) (G.R d) w := G.gpp f540 (G.c rdw.v0) (G.c f159) (G.d f400) (G.c rdv.v0)
  have f611 : G.Pos (G.R b) (G.R d) f := G.gpp f610 (G.c rdf.v0) (G.c f159) (G.c f208) (G.c rdw.v0)
  have f613 : G.Pos (G.R b) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.u1
  have f614 : G.Pos (G.R w) (G.R (G.R w)) b := G.gpp (G.c f23) (G.d rdw.u1) (G.c f602) (G.c f144) (G.d qdw.o2)
  have f616 : G.Pos (G.R w) (G.R b) (G.R (G.R w)) := G.gpn (G.c f602) (G.d f110) f614 (G.d rdw.v1) (G.d rdw.u1)
  have f618 : G.Pos (G.R d) (G.R (G.R b)) w := G.rotP rfl rfl (G.cube w).symm rdw.v2
  have f619 : G.Pos (G.R b) (G.R (G.R w)) (G.R a) := G.gpq f429 (G.c f61) (G.c f376) (G.c rdw.v2) f261
  have f622 : G.Pos G.O (G.R d) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl qdw.o2
  have f628 : G.Pos (G.R w) (G.R d) (G.R (G.R w)) := G.rotP rfl rfl rfl qdw.t1
  have f633 : G.Pos (G.R d) (G.R (G.R v)) (G.R a) := G.gpp f581 (G.d f531) (G.c f591) (G.d f31) (G.d qdw.t2)
  have f635 : G.Pos (G.R d) (G.R (G.R v)) (G.R u) := G.gpp f581 (G.d f304) (G.c f591) (G.d qud.t2) (G.d qdw.t2)
  have f636 : G.Pos (G.R d) (G.R (G.R u)) (G.R (G.R v)) := G.gpn (G.c f591) f270 f581 (G.d f306) (G.d qdw.t2)
  have f644 : G.Pos (G.R d) (G.R (G.R f)) w := G.rotP rfl rfl (G.cube w).symm bdwf.v2
  have f647 : G.Pos f (G.R d) b := G.gpq (G.d f611) (G.c f58) (G.c cf.d2) (G.c ldf.u1) (G.c f76)
  have f651 : G.Pos (G.R b) (G.R d) (G.R f) := G.rotP rfl rfl rfl rdf.u0
  have f652 : G.Pos (G.R d) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl rdf.v0
  have f653 : G.Pos (G.R b) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.u1
  have f655 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl rdf.v1
  have f656 : G.Pos (G.R b) (G.R f) (G.R a) := G.gpq f199 (G.c f61) (G.c f70) (G.c rdf.v1) f147
  have f657 : G.Pos (G.R d) (G.R (G.R b)) f := G.rotP rfl rfl (G.cube f).symm rdf.v2
  have f658 : G.Pos (G.R b) (G.R (G.R f)) (G.R a) := G.gpq f456 (G.c f61) (G.c f376) (G.c rdf.v2) f261
  have f659 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R f)) := G.gpp f111 (G.c rdf.v2) f147 f653 (G.c f159)
  have f662 : G.Pos (G.R f) (G.R (G.R a)) G.O := G.gpp f446 (G.d qdf.o2) (G.c f269) (G.c f459) f330
  have f663 : G.Pos (G.R f) (G.R (G.R f)) d := G.gpq f460 (G.d qdf.o2) f330 (G.c f46) (G.c f459)
  have f668 : G.Pos (G.R f) (G.R d) (G.R (G.R f)) := G.rotP rfl rfl rfl qdf.t1
  have f669 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl qdf.t2
  have f674 : G.Pos (G.R d) (G.R (G.R f)) d := G.gpp f605 (G.d qdf.t2) (G.c f668) (G.c f37) (G.c f604)
  have f675 : G.Pos (G.R f) (G.R (G.R f)) (G.R a) := G.gpq f668 (G.d f135) (G.c f532) f663 (G.c qdf.t2)
  have f676 : G.Pos (G.R f) (G.R (G.R a)) (G.R (G.R f)) := G.gpp (G.c f572) f663 (G.c f269) f668 (G.c qdf.t2)
  have f680 : G.Pos (G.R e) (G.R (G.R b)) (G.R v) := G.rotP rfl rfl rfl rev.v0
  have f682 : G.Pos (G.R b) (G.R e) (G.R (G.R v)) := G.rotP rfl rfl rfl rev.u1
  have f684 : G.Pos (G.R v) (G.R (G.R f)) e := G.gpq (G.d f597) (G.d rev.u1) (G.c f489) (G.c rvf.v2) f547
  have f686 : G.Pos (G.R e) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rev.v1
  have f689 : G.Pos e (G.R e) (G.R (G.R v)) := G.gpp (G.d f479) (G.c rev.u2) f41 (G.d f506) f472
  have f690 : G.Pos (G.R e) (G.R (G.R b)) v := G.rotP rfl rfl (G.cube v).symm rev.v2
  have f691 : G.Pos (G.R (G.R v)) (G.R v) (G.R e) := G.gpq (G.c f553) (G.d f682) (G.d f689) (G.d f562) (G.d rev.v2)
  have f692 : G.Pos G.O (G.R v) (G.R e) := G.rotP G.RO.symm rfl rfl qev.o1
  have f694 : G.Pos (G.R v) (G.R e) b := G.gpp (G.c f692) (G.d rev.u1) (G.c qev.t2) (G.c f143) (G.d qev.o2)
  have f695 : G.Pos (G.R v) (G.R e) v := G.gpp (G.c f692) (G.d qev.t1) (G.c qev.t2) (G.d nv) (G.d qev.o2)
  have f702 : G.Pos e (G.R e) (G.R (G.R f)) := G.gpq qev.t2 (G.d f524) (G.d f684) (G.d f479) f489
  have f704 : G.Pos (G.R e) (G.R (G.R u)) b := G.gpn (G.c f694) f351 (G.c f41) (G.d f353) (G.d qev.t2)
  have f705 : G.Pos (G.R e) (G.R (G.R b)) e := G.gpp f690 (G.d qev.t2) f680 (G.c f45) (G.c f695)
  have f707 : G.Pos (G.R e) (G.R (G.R v)) (G.R u) := G.gpp (G.c f689) (G.d f352) (G.d f691) (G.d que.t2) (G.d qev.t2)
  have f722 : G.Pos (G.R f) (G.R e) (G.R (G.R v)) := G.rotP rfl rfl rfl bevf.u1
  have f723 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R v)) := G.rotP rfl rfl rfl bevf.v1
  have f724 : G.Pos (G.R f) (G.R e) v := G.rotP rfl rfl (G.cube v).symm bevf.u2
  have f725 : G.Pos (G.R e) (G.R (G.R f)) v := G.rotP rfl rfl (G.cube v).symm bevf.v2
  have f726 : G.Pos (G.R e) (G.R (G.R b)) (G.R w) := G.rotP rfl rfl rfl rew.v0
  have f737 : G.Pos (G.R e) (G.R (G.R b)) (G.R a) := G.gpp f705 (G.c f513) f726 (G.d f40) (G.d qew.t2)
  have f741 : G.Pos (G.R e) (G.R (G.R b)) (G.R u) := G.gpp f705 (G.d f359) f726 (G.d que.t2) (G.d qew.t2)
  have f754 : G.Pos (G.R b) (G.R e) (G.R f) := G.rotP rfl rfl rfl ref.u0
  have f755 : G.Pos (G.R e) (G.R (G.R b)) (G.R f) := G.rotP rfl rfl rfl ref.v0
  have f756 : G.Pos (G.R b) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl ref.u1
  have f757 : G.Pos (G.R f) (G.R e) b := G.gpp f724 (G.d ref.u1) (G.c qef.t2) (G.d rvf.u1) (G.c bevf.v0)
  have f762 : G.Pos (G.R f) (G.R e) (G.R (G.R f)) := G.rotP rfl rfl rfl qef.t1
  have f763 : G.Pos (G.R e) (G.R (G.R f)) (G.R (G.R e)) := G.rotP rfl rfl rfl qef.t2
  have f764 : G.Pos (G.R e) (G.R (G.R f)) (G.R a) := G.gpp (G.c f702) f522 (G.c f762) (G.d f40) (G.d qef.t2)
  have f769 : G.Pos (G.R e) (G.R (G.R f)) d := G.gpp (G.c f702) (G.d bdef.v1) (G.c f762) (G.d qde.t1) (G.d qef.t2)
  have f771 : G.Pos (G.R b) (G.R (G.R v)) (G.R w) := G.rotP rfl rfl rfl rvw.v0
  have f785 : G.Pos (G.R f) (G.R (G.R v)) w := G.rotP rfl rfl (G.cube w).symm bvwf.v2
  have f787 : G.Pos (G.R b) (G.R (G.R v)) (G.R f) := G.rotP rfl rfl rfl rvf.v0
  have f788 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R f)) := G.rotP rfl rfl rfl rvf.v1
  have f791 : G.Pos (G.R v) (G.R (G.R f)) (G.R a) := G.gpq (G.d f597) (G.d f115) (G.c f527) (G.c rvf.v2) f547
  have f803 : G.Pos (G.R b) (G.R (G.R w)) (G.R f) := G.rotP rfl rfl rfl rwf.v0
  have f812 : G.Pos (G.R y) (G.R (G.R y)) (G.R a) := G.rotP rfl rfl rfl ta.t0
  have f813 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R a)) := G.rotP rfl rfl rfl ta.t1
  have f814 : G.Pos (G.R y) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm ta.t2
  have f815 : G.Pos (G.R y) (G.R (G.R y)) (G.R b) := G.rotP rfl rfl rfl tb.t0
  have f816 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R b)) := G.rotP rfl rfl rfl tb.t1
  have f817 : G.Pos (G.R y) (G.R (G.R y)) b := G.rotP rfl rfl (G.cube b).symm tb.t2
  have f818 : G.Pos (G.R y) (G.R (G.R y)) (G.R u) := G.rotP rfl rfl rfl tu.t0
  have f819 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R u)) := G.rotP rfl rfl rfl tu.t1
  have f820 : G.Pos (G.R y) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm tu.t2
  have f822 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl tv.t1
  have f825 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R w)) := G.rotP rfl rfl rfl tw.t1
  have f827 : G.Pos (G.R y) (G.R (G.R y)) (G.R d) := G.rotP rfl rfl rfl td.t0
  have f828 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl td.t1
  have f829 : G.Pos (G.R y) (G.R (G.R y)) d := G.rotP rfl rfl (G.cube d).symm td.t2
  have f830 : G.Pos (G.R y) (G.R (G.R y)) (G.R e) := G.rotP rfl rfl rfl te.t0
  have f831 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R e)) := G.rotP rfl rfl rfl te.t1
  have f832 : G.Pos (G.R y) (G.R (G.R y)) e := G.rotP rfl rfl (G.cube e).symm te.t2
  have f833 : G.Pos (G.R y) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl tf.t0
  have f834 : G.Pos (G.R y) (G.R (G.R y)) (G.R (G.R f)) := G.rotP rfl rfl rfl tf.t1
  have f835 : G.Pos (G.R y) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm tf.t2
  have f837 : G.Pos (G.R (G.R a)) G.O (G.R u) := G.gpp (G.d f0) (G.d f236) (G.d f59) (G.d f93) (G.d f70)
  have f839 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f80 (G.d f55) (G.c f70) (G.c f13) (G.c f59)
  have f840 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f13) (G.d hab.t2) f839 (G.d nb) (G.d f55)
  have f841 : G.Pos (G.R b) (G.R (G.R b)) (G.R u) := G.gpp (G.c f13) (G.c f83) f839 (G.c f239) (G.d f55)
  have f842 : G.Pos (G.R b) (G.R (G.R b)) (G.R v) := G.gpp (G.c f13) (G.c f95) f839 f156 (G.d f55)
  have f843 : G.Pos (G.R b) (G.R (G.R b)) (G.R w) := G.gpp (G.c f13) (G.c f103) f839 f157 (G.d f55)
  have f845 : G.Pos (G.R b) (G.R d) G.O := G.gpp f138 (G.d f55) (G.d f493) (G.c f13) f839
  have f849 : G.Pos (G.R b) (G.R f) G.O := G.gpp f205 (G.d f55) f656 (G.c f13) f839
  have f853 : G.Pos (G.R (G.R v)) G.O (G.R b) := G.gpp (G.d f19) (G.d f538) (G.d f545) (G.d f562) (G.d f560)
  have f855 : G.Pos (G.R (G.R w)) G.O (G.R b) := G.gpp (G.d f23) (G.d f613) (G.d f622) (G.d f616) (G.d f628)
  have f858 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq f264 (G.c f235) (G.c f224) (G.c f29) (G.c f262)
  have f860 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f233 (G.c f29) f494 f264 (G.c f262)
  have f861 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq f563 (G.c f845) (G.c f538) (G.c f29) (G.c f545)
  have f863 : G.Pos (G.R d) (G.R (G.R d)) (G.R e) := G.gpp (G.c f29) (G.c f467) f861 (G.d f483) (G.c f845)
  have f865 : G.Pos (G.R d) (G.R (G.R d)) (G.R u) := G.gpq f264 (G.c f240) (G.c f263) (G.c f29) (G.c f262)
  have f867 : G.Pos (G.R d) (G.R (G.R f)) (G.R a) := G.gpp f674 f493 (G.c f653) (G.d f31) (G.d f159)
  have f874 : G.Pos (G.R f) f (G.R b) := G.gpq (G.d nf) (G.c f656) (G.c f849) (G.d f50) (G.c f336)
  have f875 : G.Pos f (G.R f) b := G.gpq (G.c f874) (G.d ruf.u0) (G.c cf.d2) f51 f206
  have f878 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f55
  have f880 : G.Pos (G.R b) (G.R (G.R v)) b := G.gpp (G.d f853) (G.d hab.t2) f542 (G.d nb) (G.d f55)
  have f881 : G.Pos (G.R b) (G.R (G.R w)) b := G.gpp (G.d f855) (G.d hab.t2) f619 (G.d nb) (G.d f55)
  have f882 : G.Pos (G.R b) (G.R d) b := G.gpp f845 (G.d hab.t2) (G.d f493) (G.d nb) (G.d f55)
  have f884 : G.Pos (G.R b) (G.R f) b := G.gpp f849 (G.d hab.t2) f656 (G.d nb) (G.d f55)
  have f885 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f59
  have f886 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f878) (G.d f70) (G.c f80) (G.d f0) (G.d f59)
  have f887 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R u) := G.gpp (G.c f878) (G.d f236) (G.c f80) f837 (G.d f59)
  have f890 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R f) := G.gpp (G.c f878) (G.c f199) (G.c f80) (G.c f662) (G.d f59)
  have f894 : G.Pos b (G.R b) u := G.gpq hab.t2 (G.c ruv.u2) (G.d f64) (G.d f880) f116
  have f895 : G.Pos b (G.R b) v := G.gpq hab.t2 (G.c rvw.u2) (G.d f65) (G.d f881) f118
  have f897 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f70
  have f898 : G.Pos (G.R a) (G.R u) (G.R (G.R b)) := G.gpq f83 (G.d f886) (G.d f839) f93 f70
  have f901 : G.Pos (G.R a) (G.R f) (G.R (G.R b)) := G.gpq (G.d f656) (G.d f886) (G.d f839) f209 f70
  have f902 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f897 (G.d f70) (G.c f80) (G.c f161) f886
  have f903 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f161) (G.d f236) f902 (G.d f93) (G.d f70)
  have f904 : G.Pos (G.R (G.R a)) a (G.R v) := G.gpp (G.c f161) (G.c f148) f902 (G.d f99) (G.d f70)
  have f905 : G.Pos (G.R (G.R a)) a (G.R w) := G.gpp (G.c f161) (G.c f149) f902 (G.d f108) (G.d f70)
  have f906 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f161) (G.c f111) f902 (G.d f160) (G.d f70)
  have f907 : G.Pos (G.R (G.R a)) a (G.R e) := G.gpp (G.c f161) (G.c f166) f902 (G.d f184) (G.d f70)
  have f908 : G.Pos (G.R (G.R a)) a (G.R f) := G.gpp (G.c f161) (G.c f199) f902 (G.d f209) (G.d f70)
  have f909 : G.Pos (G.R b) (G.R (G.R a)) u := G.gpp (G.d f902) (G.c f77) (G.c f70) (G.d f71) (G.c f60)
  have f910 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R d)) := G.gpp f111 (G.c f533) (G.c f70) (G.d f861) (G.d f493)
  have f911 : G.Pos u (G.R u) (G.R (G.R a)) := G.gpq (G.d f191) (G.d f909) (G.d f185) (G.d f227) (G.d f77)
  have f912 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f80
  have f913 : G.Pos (G.R b) (G.R (G.R v)) (G.R (G.R b)) := G.gpq f543 f205 f80 f787 f199
  have f915 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f885) (G.d f80) (G.c f897) (G.d f13) (G.d f878)
  have f916 : G.Pos (G.R (G.R b)) (G.R u) (G.R f) := G.gpp (G.c f841) (G.c f890) (G.c f887) (G.d f205) (G.d f80)
  have f918 : G.Pos (G.R (G.R b)) (G.R (G.R v)) (G.R (G.R a)) := G.gpq (G.d f913) (G.d f569) (G.d f80) (G.c f539) (G.d f138)
  have f923 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl f83
  have f924 : G.Pos (G.R u) (G.R v) (G.R (G.R b)) := G.gpm (G.d f841) f298 (G.d f152) (G.c f898) (G.d f83)
  have f925 : G.Pos (G.R u) (G.R w) (G.R (G.R b)) := G.gpm (G.d f841) f312 (G.d f153) (G.c f898) (G.d f83)
  have f926 : G.Pos a (G.R v) (G.R (G.R b)) := G.gpq (G.d f84) (G.c f915) (G.c f912) (G.c f145) (G.d f14)
  have f927 : G.Pos a u (G.R (G.R b)) := G.gpq cu.c1 f926 (G.c f912) f211 (G.d f84)
  have f928 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f114) f926 (G.c f912) (G.d f297) (G.d f84)
  have f929 : G.Pos a v (G.R (G.R b)) := G.gpq cv.c1 f926 (G.c f912) (G.d f20) (G.d f84)
  have f930 : G.Pos a w (G.R (G.R b)) := G.gpq cw.c1 f926 (G.c f912) lvw.u1 (G.d f84)
  have f931 : G.Pos a d (G.R (G.R b)) := G.gpq f56 f926 (G.c f912) (G.d f162) (G.d f84)
  have f933 : G.Pos a f (G.R (G.R b)) := G.gpq (G.d f58) f926 (G.c f912) lvf.u1 (G.d f84)
  have f934 : G.Pos b (G.R v) (G.R (G.R b)) := G.gpp (G.c f102) (G.d f912) f84 (G.d f840) f14
  have f935 : G.Pos b (G.R u) (G.R (G.R b)) := G.gpp ruv.v1 (G.d f912) f114 f934 f84
  have f936 : G.Pos b d (G.R (G.R b)) := G.gpp rdv.u1 (G.d f912) (G.c f56) f934 f84
  have f937 : G.Pos b e (G.R (G.R b)) := G.gpp rev.u1 (G.d f912) (G.c f57) f934 f84
  have f939 : G.Pos (G.R v) (G.R (G.R b)) v := G.gpp (G.c f926) (G.c f96) (G.c f934) (G.c f20) (G.c f84)
  have f941 : G.Pos (G.R v) (G.R d) a := G.gpp (G.d f537) (G.c f84) f547 (G.c f926) (G.c f934)
  have f942 : G.Pos (G.R v) (G.R e) a := G.gpp (G.d f680) (G.c f84) f694 (G.c f926) (G.c f934)
  have f946 : G.Pos (G.R v) (G.R (G.R u)) a := G.gpp f292 (G.c f84) f393 f941 f547
  have f947 : G.Pos a (G.R w) (G.R (G.R b)) := G.gpq (G.d f88) (G.c f915) (G.c f912) (G.c f146) (G.d f14)
  have f948 : G.Pos b (G.R w) (G.R (G.R b)) := G.gpp (G.c f110) (G.d f912) f88 (G.d f840) f14
  have f951 : G.Pos (G.R w) (G.R (G.R b)) w := G.gpp (G.c f947) (G.c f105) (G.c f948) (G.c f24) (G.c f88)
  have f952 : G.Pos (G.R w) (G.R d) a := G.gpp (G.d f609) (G.c f88) f586 (G.c f947) (G.c f948)
  have f957 : G.Pos (G.R w) (G.R (G.R u)) a := G.gpp f306 (G.c f88) f430 f952 f586
  have f958 : G.Pos (G.R d) (G.R (G.R u)) a := G.gpn (G.c f941) f573 (G.c f90) (G.d f292) (G.c f547)
  have f959 : G.Pos (G.R d) a (G.R e) := G.gpp (G.c f90) (G.c f500) (G.c f941) f574 (G.c f547)
  have f961 : G.Pos (G.R e) (G.R (G.R u)) a := G.gpn (G.c f942) f704 (G.c f91) (G.d f353) (G.c f694)
  have f962 : G.Pos (G.R (G.R a)) (G.R (G.R u)) a := G.rotP rfl rfl (G.cube a).symm f93
  have f964 : G.Pos b f (G.R (G.R b)) := G.gpq ruf.v0 (G.d f840) f935 cf.d2 (G.c f94)
  have f968 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp f115 cv.c3 (G.d f65) f934 f96
  have f975 : G.Pos v d (G.R (G.R b)) := G.gpq (G.d rdv.u0) (G.d f939) (G.d cv.c3) qdv.t1 (G.d f96)
  have f976 : G.Pos v b (G.R d) := G.gpp (G.d f96) (G.d f541) (G.d cv.c3) (G.d f550) (G.d f939)
  have f985 : G.Pos v (G.R v) (G.R (G.R f)) := G.gpq (G.d f96) (G.d f605) rvf.u2 (G.d f550) f976
  have f988 : G.Pos v f (G.R (G.R f)) := G.gpq rvf.u0 f985 rvf.u2 qvf.t1 (G.d f96)
  have f992 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq cv.c2 f947 f929 (G.d f188) (G.d f97)
  have f993 : G.Pos a (G.R a) (G.R (G.R u)) := G.gpq cv.c2 (G.d f957) luv.u2 (G.d f188) (G.d f97)
  have f994 : G.Pos a v (G.R (G.R a)) := G.gpp (G.d f97) (G.d f897) f929 (G.c f905) f947
  have f995 : G.Pos a u (G.R (G.R a)) := G.gpq luv.u0 (G.c f905) f994 f212 (G.d f97)
  have f996 : G.Pos a d (G.R (G.R a)) := G.gpq ldv.u0 (G.c f905) f994 (G.d f164) (G.d f97)
  have f997 : G.Pos a e (G.R (G.R a)) := G.gpq lev.u0 (G.c f905) f994 (G.d f198) (G.d f97)
  have f998 : G.Pos a u (G.R (G.R u)) := G.gpq luv.u0 (G.d f957) luv.u2 f212 (G.d f97)
  have f999 : G.Pos a (G.R u) (G.R (G.R u)) := G.gpq luv.u1 (G.d f957) luv.u2 (G.d f311) (G.d f97)
  have f1000 : G.Pos (G.R w) (G.R (G.R u)) u := G.gpp f957 (G.d f244) f410 (G.d f212) (G.c f97)
  have f1001 : G.Pos a (G.R f) (G.R (G.R b)) := G.gpq (G.d f98) (G.d f897) f929 (G.c f908) f994
  have f1002 : G.Pos a (G.R f) (G.R (G.R u)) := G.gpq (G.d f98) (G.d f962) luv.u2 (G.c f908) f994
  have f1003 : G.Pos v (G.R f) (G.R (G.R b)) := G.gpp (G.d f604) (G.c f929) f98 (G.d f541) (G.c ldv.u1)
  have f1004 : G.Pos (G.R f) (G.R (G.R b)) u := G.gpp (G.c f1001) (G.d f245) (G.c f1003) (G.d f218) (G.c f98)
  have f1005 : G.Pos (G.R f) (G.R d) a := G.gpp (G.d f652) (G.c f98) f604 (G.c f1001) (G.c f1003)
  have f1006 : G.Pos (G.R f) (G.R e) a := G.gpp (G.d f755) (G.c f98) f724 (G.c f1001) (G.c f1003)
  have f1007 : G.Pos (G.R f) (G.R (G.R u)) u := G.gpp (G.c f1002) (G.d f245) f413 (G.d f218) (G.c f98)
  have f1008 : G.Pos (G.R f) (G.R d) u := G.gpp f1005 (G.d f245) f604 (G.d f218) (G.c f98)
  have f1009 : G.Pos (G.R f) (G.R e) u := G.gpp f1006 (G.d f245) f724 (G.d f218) (G.c f98)
  have f1010 : G.Pos (G.R (G.R a)) (G.R (G.R v)) a := G.rotP rfl rfl (G.cube a).symm f99
  have f1011 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R a) := G.gpp f962 (G.d f99) (G.c f374) (G.c f161) f904
  have f1012 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R a) := G.gpp f1010 (G.d f99) (G.c f565) (G.c f161) f904
  have f1013 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R u) := G.gpp f1011 (G.d f299) (G.c f374) (G.d f93) (G.d f99)
  have f1020 : G.Pos (G.R f) v (G.R b) := G.gpq (G.c f1003) (G.c f656) (G.c f205) (G.d f101) (G.c f901)
  have f1022 : G.Pos (G.R f) w (G.R b) := G.gpq (G.c f107) (G.c f656) f1020 (G.d f109) (G.d f101)
  have f1024 : G.Pos (G.R f) (G.R (G.R b)) w := G.gpp (G.c f1003) (G.d f109) (G.c f901) (G.c f107) (G.d f101)
  have f1029 : G.Pos a w (G.R (G.R a)) := G.gpp f104 (G.d f897) f930 (G.c f908) f1001
  have f1030 : G.Pos a (G.R f) (G.R (G.R v)) := G.gpq f104 (G.d f1010) lvw.u2 (G.c f908) f1029
  have f1031 : G.Pos a u (G.R (G.R v)) := G.gpq luw.u0 f1030 lvw.u2 f218 f104
  have f1032 : G.Pos a (G.R u) (G.R (G.R v)) := G.gpq luw.u1 f1030 lvw.u2 (G.d f324) f104
  have f1035 : G.Pos a (G.R w) (G.R (G.R v)) := G.gpq (G.d f24) f1030 lvw.u2 (G.d f442) f104
  have f1042 : G.Pos (G.R f) a (G.R b) := G.gpq (G.c f1001) f1022 (G.c f205) (G.d f104) f1024
  have f1043 : G.Pos (G.R f) u (G.R b) := G.gpq (G.d f218) f1022 f1042 (G.c f106) (G.d f104)
  have f1045 : G.Pos (G.R f) (G.R (G.R v)) u := G.gpp (G.c f1030) (G.c f106) f785 (G.d f218) (G.d f104)
  have f1048 : G.Pos w (G.R (G.R b)) u := G.gpm f27 (G.d cw.c3) (G.d f951) (G.d ruw.u0) (G.d f105)
  have f1049 : G.Pos w b (G.R d) := G.gpp (G.d f105) (G.d f618) (G.d cw.c3) (G.d f588) (G.d f951)
  have f1053 : G.Pos w (G.R w) (G.R (G.R f)) := G.gpq (G.d f105) (G.d f644) rwf.u2 (G.d f588) f1049
  have f1056 : G.Pos w f (G.R (G.R f)) := G.gpq rwf.u0 f1053 rwf.u2 qwf.t1 (G.d f105)
  have f1058 : G.Pos u (G.R a) (G.R (G.R b)) := G.gpq (G.d luw.v0) (G.d f1004) (G.d f1048) (G.d f216) (G.d f106)
  have f1059 : G.Pos u (G.R a) (G.R (G.R v)) := G.gpq (G.d luw.v0) (G.d f1045) buvw.u2 (G.d f216) (G.d f106)
  have f1061 : G.Pos u (G.R b) (G.R (G.R b)) := G.gpq f305 (G.d f1004) (G.d f1048) (G.c f1043) (G.d f106)
  have f1064 : G.Pos u (G.R b) (G.R d) := G.gpq f305 (G.d f1008) budw.u1 (G.c f1043) (G.d f106)
  have f1065 : G.Pos u (G.R b) (G.R e) := G.gpq f305 (G.d f1009) buew.u1 (G.c f1043) (G.d f106)
  have f1066 : G.Pos u (G.R u) (G.R (G.R b)) := G.gpq quw.t1 (G.d f1004) (G.d f1048) (G.d f327) (G.d f106)
  have f1067 : G.Pos u d (G.R (G.R b)) := G.gpq budw.u0 (G.d f1004) (G.d f1048) f222 (G.d f106)
  have f1069 : G.Pos u (G.R u) (G.R (G.R v)) := G.gpq quw.t1 (G.d f1045) buvw.u2 (G.d f327) (G.d f106)
  have f1094 : G.Pos (G.R a) (G.R u) (G.R (G.R u)) := G.gpq (G.c f312) (G.d f1011) f414 f93 f108
  have f1099 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f111
  have f1101 : G.Pos (G.R b) (G.R d) a := G.gpq f111 (G.d f915) (G.d f902) f138 f80
  have f1104 : G.Pos (G.R d) (G.R (G.R a)) (G.R (G.R f)) := G.gpn (G.c f653) (G.c f160) f867 (G.d f111) f493
  have f1105 : G.Pos (G.R d) (G.R (G.R u)) u := G.gpm f241 (G.d f249) f233 (G.d f1064) (G.d f111)
  have f1107 : G.Pos (G.R a) (G.R (G.R b)) d := G.gpq (G.d f886) (G.d cd.d3) f112 (G.c f992) f161
  have f1112 : G.Pos (G.R (G.R a)) (G.R (G.R b)) d := G.gpp f897 (G.c f112) f886 (G.d f996) (G.c f161)
  have f1113 : G.Pos (G.R (G.R a)) (G.R (G.R u)) d := G.gpp f962 (G.c f112) f1011 (G.d f996) (G.c f161)
  have f1118 : G.Pos d (G.R (G.R b)) e := G.gpm f131 (G.d f1107) (G.d f1112) (G.d lde.v0) (G.d f112)
  have f1127 : G.Pos a (G.R a) (G.R (G.R v)) := G.gpq hab.t1 f1032 (G.d f87) (G.d f186) (G.d f114)
  have f1128 : G.Pos a b (G.R (G.R a)) := G.gpp (G.d f114) (G.d f897) (G.c f912) (G.c f903) f928
  have f1130 : G.Pos a f (G.R (G.R a)) := G.gpq (G.d f58) (G.c f903) f1128 luf.u1 (G.d f114)
  have f1140 : G.Pos (G.R (G.R v)) b (G.R (G.R a)) := G.gpq (G.c f87) (G.c f1012) (G.c f1010) (G.d f116) (G.d f1127)
  have f1155 : G.Pos (G.R d) (G.R (G.R b)) b := G.gpp f541 (G.d f119) f567 (G.d f976) (G.d ldv.v1)
  have f1156 : G.Pos (G.R d) (G.R (G.R f)) b := G.gpp f605 (G.d f119) f867 (G.d f976) (G.d ldv.v1)
  have f1159 : G.Pos b (G.R e) (G.R (G.R f)) := G.gpq f120 (G.d f1156) f123 (G.c f574) f119
  have f1161 : G.Pos b (G.R f) (G.R (G.R f)) := G.gpq f122 f1159 f123 (G.d f757) f120
  have f1163 : G.Pos b (G.R b) (G.R (G.R f)) := G.gpq hab.t2 f1161 f123 (G.d f884) f122
  have f1164 : G.Pos (G.R (G.R f)) v (G.R a) := G.gpp (G.d rvf.u2) (G.c f791) (G.d f985) (G.d f123) (G.d rvf.v2)
  have f1166 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f897 (G.d f124) f1112 (G.d f1128) (G.d f996)
  have f1167 : G.Pos (G.R (G.R a)) (G.R (G.R u)) b := G.gpp f962 (G.d f124) f1113 (G.d f1128) (G.d f996)
  have f1170 : G.Pos (G.R (G.R a)) (G.R (G.R b)) f := G.gpp f1166 (G.c f132) f1112 (G.d f142) (G.d f124)
  have f1175 : G.Pos b (G.R (G.R a)) u := G.gpq f124 cu.c3 (G.c rud.u0) (G.d f1166) f936
  have f1176 : G.Pos b (G.R (G.R a)) v := G.gpq f124 cv.c3 rdv.u0 (G.d f1166) f936
  have f1177 : G.Pos b (G.R (G.R a)) w := G.gpq f124 cw.c3 rdw.u0 (G.d f1166) f936
  have f1179 : G.Pos (G.R (G.R a)) u f := G.gpp (G.c f1175) (G.d f200) (G.d f911) (G.d f142) (G.d f125)
  have f1180 : G.Pos (G.R (G.R a)) v f := G.gpp (G.c f1176) (G.d f200) (G.c f237) (G.d f142) (G.d f125)
  have f1181 : G.Pos (G.R (G.R a)) w f := G.gpp (G.c f1177) (G.d f200) (G.c f238) (G.d f142) (G.d f125)
  have f1182 : G.Pos u v (G.R (G.R a)) := G.gpq ruv.u0 f911 (G.d f1175) quv.t1 (G.d f126)
  have f1183 : G.Pos u w (G.R (G.R a)) := G.gpq ruw.u0 f911 (G.d f1175) quw.t1 (G.d f126)
  have f1184 : G.Pos u f (G.R (G.R b)) := G.gpq ruf.u0 f1066 (G.d cu.c3) quf.t1 (G.d f126)
  have f1186 : G.Pos (G.R (G.R a)) (G.R (G.R u)) v := G.gpp f962 (G.c f129) f1113 (G.d f994) (G.d f996)
  have f1189 : G.Pos v w (G.R (G.R a)) := G.gpq rvw.u0 (G.d f129) (G.d f1176) (G.d bdvw.u0) (G.d rdv.u0)
  have f1204 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f138
  have f1207 : G.Pos (G.R b) (G.R e) a := G.gpq f467 (G.d f915) f1101 f181 f138
  have f1208 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f915 (G.d f569) (G.c f897) (G.d f138) (G.d f80)
  have f1209 : G.Pos (G.R (G.R b)) u (G.R d) := G.gpq (G.d f927) (G.d f138) f1208 (G.d f1061) f915
  have f1210 : G.Pos (G.R (G.R b)) a (G.R (G.R v)) := G.gpp f915 (G.c f539) f1208 (G.d f913) (G.d f138)
  have f1212 : G.Pos (G.R (G.R b)) a (G.R e) := G.gpp f915 (G.c f470) f1208 (G.d f181) (G.d f138)
  have f1215 : G.Pos (G.R (G.R b)) b (G.R (G.R v)) := G.gpp (G.c f840) (G.c f539) (G.c f1155) (G.d f913) (G.d f138)
  have f1220 : G.Pos (G.R (G.R b)) (G.R u) (G.R (G.R v)) := G.gpp (G.c f841) (G.c f539) (G.c f575) (G.d f913) (G.d f138)
  have f1227 : G.Pos (G.R (G.R b)) (G.R v) (G.R (G.R v)) := G.gpp (G.c f842) (G.c f539) (G.c f537) (G.d f913) (G.d f138)
  have f1230 : G.Pos (G.R (G.R b)) (G.R w) (G.R (G.R v)) := G.gpp (G.c f843) (G.c f539) (G.c f609) (G.d f913) (G.d f138)
  have f1242 : G.Pos (G.R v) (G.R (G.R u)) u := G.gpq (G.d f377) (G.d f211) f379 f946 (G.d f145)
  have f1243 : G.Pos (G.R b) (G.R (G.R f)) f := G.gpq f659 (G.d cf.d2) f151 (G.c f1163) f82
  have f1244 : G.Pos f (G.R u) (G.R (G.R f)) := G.gpp (G.c f155) (G.c f988) buvf.v0 (G.d f1243) f207
  have f1245 : G.Pos f d (G.R (G.R f)) := G.gpq budf.v0 (G.d f1243) f1244 (G.d rdf.v0) (G.c f155)
  have f1247 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f160
  have f1248 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpp f1247 (G.d f160) (G.c f860) (G.c f161) f906
  have f1250 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpq hab.t1 (G.d f1247) (G.d f259) (G.d f161) f1128
  have f1251 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq (G.d f60) (G.d f1247) f1250 (G.c f902) (G.d f161)
  have f1252 : G.Pos a (G.R u) (G.R (G.R d)) := G.gpq (G.d f186) (G.d f1247) f1250 (G.c f903) (G.d f161)
  have f1254 : G.Pos a (G.R v) (G.R (G.R d)) := G.gpq (G.d f187) (G.d f1247) f1250 (G.c f904) (G.d f161)
  have f1255 : G.Pos a (G.R d) (G.R (G.R v)) := G.gpq (G.d f189) (G.d f1010) f1127 (G.c f906) (G.d f161)
  have f1256 : G.Pos a (G.R e) (G.R (G.R v)) := G.gpq (G.d f190) (G.d f1010) f1127 (G.c f907) (G.d f161)
  have f1262 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f189) (G.d f1247) f1250 (G.c f906) (G.d f161)
  have f1263 : G.Pos a (G.R e) (G.R (G.R d)) := G.gpq (G.d f190) (G.d f1247) f1250 (G.c f907) (G.d f161)
  have f1264 : G.Pos a (G.R f) (G.R (G.R d)) := G.gpq (G.d f215) (G.d f1247) f1250 (G.c f908) (G.d f161)
  have f1267 : G.Pos (G.R a) (G.R (G.R d)) u := G.gpq (G.d f1248) (G.d cu.c2) f185 (G.c f1250) f161
  have f1270 : G.Pos (G.R (G.R a)) (G.R (G.R d)) b := G.gpp f1247 (G.c f81) f1248 (G.d f1128) (G.c f161)
  have f1271 : G.Pos (G.R (G.R a)) (G.R (G.R b)) u := G.gpp f897 (G.c f185) f886 (G.d f995) (G.c f161)
  have f1272 : G.Pos (G.R (G.R a)) (G.R (G.R u)) u := G.gpp f962 (G.c f185) f1011 (G.d f995) (G.c f161)
  have f1273 : G.Pos (G.R (G.R a)) (G.R (G.R v)) u := G.gpp f1010 (G.c f185) f1012 (G.d f995) (G.c f161)
  have f1275 : G.Pos (G.R (G.R a)) (G.R (G.R d)) u := G.gpp f1247 (G.c f185) f1248 (G.d f995) (G.c f161)
  have f1281 : G.Pos (G.R (G.R a)) (G.R (G.R d)) d := G.gpp f1247 (G.c f112) f1248 (G.d f996) (G.c f161)
  have f1282 : G.Pos (G.R (G.R a)) (G.R (G.R d)) e := G.gpp f1247 (G.c f167) f1248 (G.d f997) (G.c f161)
  have f1283 : G.Pos (G.R (G.R a)) (G.R (G.R d)) f := G.gpp f1247 (G.c f172) f1248 (G.d f1130) (G.c f161)
  have f1285 : G.Pos a d (G.R (G.R d)) := G.gpq f56 f1254 (G.d f259) (G.d f162) (G.d f84)
  have f1286 : G.Pos a u (G.R (G.R d)) := G.gpq lud.u0 f1254 f1285 f211 (G.d f162)
  have f1287 : G.Pos (G.R v) (G.R (G.R d)) d := G.gpp (G.c f1254) (G.d f134) (G.c f529) (G.c f162) (G.c f187)
  have f1288 : G.Pos (G.R v) (G.R (G.R d)) b := G.gpp (G.c f1254) (G.d rdv.u1) f1287 (G.c f84) (G.c f162)
  have f1289 : G.Pos (G.R v) (G.R b) (G.R (G.R d)) := G.gpn f1287 (G.d f145) (G.c f1254) (G.d rdv.v1) (G.c f162)
  have f1297 : G.Pos d (G.R (G.R d)) b := G.gpq (G.d f1287) (G.d f56) (G.c rdv.u1) (G.c f1285) f162
  have f1305 : G.Pos d (G.R f) (G.R (G.R d)) := G.gpp bdvf.v1 (G.c f1285) f163 (G.d f1287) f162
  have f1306 : G.Pos (G.R f) (G.R (G.R d)) b := G.gpp (G.c f1264) (G.d rdf.u1) (G.c f1305) (G.c f85) (G.c f163)
  have f1320 : G.Pos d (G.R e) (G.R (G.R d)) := G.gpp f268 (G.c f1285) f165 (G.d f1281) (G.c f996)
  have f1322 : G.Pos (G.R e) (G.R (G.R u)) u := G.gpp f961 (G.d f221) f289 (G.d f214) (G.c f165)
  have f1325 : G.Pos (G.R e) (G.R (G.R d)) u := G.gpp (G.c f1263) (G.d f221) (G.c f1320) (G.d f214) (G.c f165)
  have f1327 : G.Pos (G.R e) (G.R (G.R f)) a := G.gpp f723 (G.c f165) f769 (G.c f1256) (G.c f593)
  have f1331 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f166
  have f1333 : G.Pos e (G.R b) (G.R (G.R d)) := G.gpq (G.d f62) (G.d f1282) lde.v2 (G.d f150) (G.d f167)
  have f1342 : G.Pos f (G.R (G.R d)) b := G.gpm (G.c f142) ldf.v2 (G.d f1283) (G.d cf.d1) (G.d f172)
  have f1345 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f181
  have f1347 : G.Pos (G.R b) (G.R (G.R d)) u := G.gpp (G.c f1251) (G.c f182) (G.c f1333) (G.d f71) (G.d f75)
  have f1348 : G.Pos (G.R b) (G.R (G.R d)) b := G.gpp f1347 (G.d ce.d2) (G.c f1333) (G.c f894) (G.c f182)
  have f1349 : G.Pos u (G.R u) (G.R (G.R d)) := G.gpq que.t1 (G.d f1347) bude.u2 (G.d f227) (G.d f182)
  have f1351 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f184
  have f1352 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R a) := G.gpp f1351 (G.d f184) (G.c f498) (G.c f161) f907
  have f1354 : G.Pos (G.R (G.R a)) (G.R (G.R e)) u := G.gpp f1351 (G.c f185) f1352 (G.d f995) (G.c f161)
  have f1355 : G.Pos (G.R (G.R a)) (G.R (G.R e)) b := G.gpp f1354 (G.c f81) f1352 (G.c f1175) (G.c f185)
  have f1360 : G.Pos (G.R (G.R a)) (G.R (G.R e)) f := G.gpp f1354 (G.c f172) f1352 f1179 (G.c f185)
  have f1361 : G.Pos u (G.R a) (G.R (G.R e)) := G.gpq (G.c f64) (G.d f1354) rue.u2 (G.d f185) (G.d f1175)
  have f1362 : G.Pos u (G.R b) (G.R (G.R e)) := G.gpq (G.d f77) (G.d f1354) f1361 (G.d f909) (G.d f185)
  have f1364 : G.Pos u (G.R v) (G.R (G.R e)) := G.gpq (G.d f192) (G.d f1354) f1361 (G.d f375) (G.d f185)
  have f1365 : G.Pos u (G.R d) (G.R (G.R v)) := G.gpq (G.d f194) (G.d f1273) f1059 (G.d f241) (G.d f185)
  have f1366 : G.Pos u (G.R w) (G.R (G.R e)) := G.gpq (G.d f193) (G.d f1354) f1361 (G.d f416) (G.d f185)
  have f1369 : G.Pos u (G.R d) (G.R (G.R e)) := G.gpq (G.d f194) (G.d f1354) f1361 (G.d f241) (G.d f185)
  have f1373 : G.Pos (G.R d) (G.R (G.R f)) a := G.gpp f603 (G.c f189) f867 (G.c f1255) f633
  have f1374 : G.Pos (G.R d) (G.R (G.R e)) a := G.gpp f492 (G.c f189) f568 (G.c f1262) f858
  have f1377 : G.Pos a (G.R a) (G.R (G.R f)) := G.gpq hab.t1 (G.d f1327) (G.d f86) (G.d f190) (G.d f91)
  have f1378 : G.Pos a (G.R b) (G.R (G.R f)) := G.gpq (G.d f60) (G.d f1327) f1377 (G.d f1207) (G.d f190)
  have f1380 : G.Pos a (G.R v) (G.R (G.R f)) := G.gpq (G.d f187) (G.d f1327) f1377 (G.d f942) (G.d f190)
  have f1382 : G.Pos a (G.R f) (G.R (G.R f)) := G.gpq (G.d f215) (G.d f1327) f1377 (G.d f1006) (G.d f190)
  have f1383 : G.Pos (G.R a) (G.R (G.R f)) u := G.gpq (G.d f764) (G.d cu.c2) f195 (G.c f1377) f190
  have f1385 : G.Pos (G.R a) (G.R (G.R f)) e := G.gpq (G.d f764) (G.d ce.d3) (G.c f40) (G.c f1377) f190
  have f1387 : G.Pos (G.R e) (G.R (G.R f)) u := G.gpp f1327 (G.c f195) f764 (G.d f214) (G.c f190)
  have f1395 : G.Pos (G.R v) (G.R (G.R e)) b := G.gpp (G.c f1364) (G.d f115) f507 (G.d ruv.u1) (G.c f192)
  have f1399 : G.Pos (G.R v) (G.R w) (G.R (G.R e)) := G.gpn f507 f384 (G.c f1364) f406 (G.c f192)
  have f1402 : G.Pos (G.R v) (G.R f) (G.R (G.R e)) := G.gpn f507 f385 (G.c f1364) f407 (G.c f192)
  have f1404 : G.Pos (G.R w) (G.R (G.R e)) b := G.gpp (G.c f1366) (G.d f117) f516 (G.d ruw.u1) (G.c f193)
  have f1405 : G.Pos (G.R w) (G.R b) (G.R (G.R e)) := G.gpn f516 f423 (G.c f1366) (G.d f103) (G.c f193)
  have f1413 : G.Pos (G.R d) (G.R (G.R e)) b := G.gpp (G.c f1369) (G.d f119) f568 (G.d rud.u1) (G.c f194)
  have f1416 : G.Pos u (G.R b) (G.R (G.R f)) := G.gpq (G.d f77) (G.d f1387) (G.d f1383) f1065 (G.d f195)
  have f1422 : G.Pos a e (G.R (G.R f)) := G.gpq f57 f1380 (G.d f86) (G.d f196) (G.d f84)
  have f1423 : G.Pos a u (G.R (G.R f)) := G.gpq lue.u0 f1380 f1422 f211 (G.d f196)
  have f1429 : G.Pos (G.R (G.R b)) a (G.R (G.R f)) := G.rotP rfl (G.cube a).symm rfl f199
  have f1432 : G.Pos f (G.R (G.R e)) b := G.gpm (G.c f142) buef.v2 (G.d f1360) (G.d ruf.v0) f200
  have f1433 : G.Pos f (G.R b) (G.R (G.R e)) := G.gpq (G.c f155) (G.d f1360) buef.v2 (G.d f151) f200
  have f1436 : G.Pos (G.R (G.R b)) (G.R (G.R f)) b := G.rotP rfl rfl (G.cube b).symm f205
  have f1437 : G.Pos (G.R b) (G.R (G.R e)) b := G.gpp (G.c f1362) (G.d cf.d2) (G.c f1433) (G.c f894) (G.c f206)
  have f1439 : G.Pos (G.R b) (G.R (G.R f)) v := G.gpp (G.c f1416) (G.c f207) f1243 (G.d f291) (G.c f206)
  have f1441 : G.Pos (G.R b) (G.R (G.R f)) w := G.gpp (G.c f1416) (G.c f208) f1243 (G.d f305) (G.c f206)
  have f1442 : G.Pos u (G.R (G.R e)) a := G.gpm (G.c f71) buef.u2 f1362 (G.d luf.u0) (G.d f206)
  have f1443 : G.Pos u f (G.R (G.R f)) := G.gpq ruf.u0 f1416 ruf.u2 (G.d f206) (G.d f894)
  have f1450 : G.Pos f (G.R (G.R f)) a := G.gpq (G.d f1243) (G.c luf.u0) (G.c f76) (G.c f1443) f206
  have f1451 : G.Pos v (G.R (G.R f)) a := G.gpm (G.c f72) f988 (G.d f1439) (G.d lvf.u0) (G.d f207)
  have f1457 : G.Pos w (G.R (G.R f)) a := G.gpm (G.c f73) f1056 (G.d f1441) (G.d lwf.u0) (G.d f208)
  have f1462 : G.Pos (G.R (G.R a)) (G.R (G.R f)) a := G.rotP rfl rfl (G.cube a).symm f209
  have f1463 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R a) := G.gpp f1462 (G.d f209) (G.c f676) (G.c f161) f908
  have f1464 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R u) := G.gpp f1463 (G.d f326) (G.c f676) (G.d f93) (G.d f209)
  have f1468 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpq cu.c2 (G.d f1374) (G.d f1442) (G.d f189) f213
  have f1469 : G.Pos a (G.R b) (G.R (G.R e)) := G.gpq f71 (G.d f1374) (G.d f1442) (G.d f1101) f213
  have f1470 : G.Pos a (G.R e) (G.R (G.R e)) := G.gpq f214 (G.d f1374) (G.d f1442) (G.c f959) f213
  have f1471 : G.Pos a (G.R f) (G.R (G.R e)) := G.gpq f218 (G.d f1374) (G.d f1442) (G.d f1005) f213
  have f1476 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R (G.R u)) := G.rotP rfl rfl rfl f217
  have f1481 : G.Pos (G.R (G.R d)) a (G.R (G.R u)) := G.rotP rfl (G.cube a).symm rfl f223
  have f1482 : G.Pos (G.R (G.R u)) (G.R (G.R d)) (G.R a) := G.gpp (G.d f1481) (G.d f224) (G.c f264) (G.d f993) (G.c f958)
  have f1485 : G.Pos (G.R (G.R u)) (G.R (G.R d)) (G.R u) := G.gpp f1482 (G.d f263) (G.c f264) (G.d f1094) (G.d f224)
  have f1488 : G.Pos (G.R (G.R u)) (G.R (G.R b)) b := G.gpn (G.c f1167) (G.c f576) (G.c f573) (G.d f923) (G.d f233)
  have f1489 : G.Pos (G.R (G.R u)) (G.R (G.R d)) b := G.gpn (G.c f1167) (G.c f264) (G.c f573) (G.d f1476) (G.d f233)
  have f1490 : G.Pos (G.R (G.R u)) (G.R (G.R b)) u := G.gpn (G.c f1272) (G.c f576) (G.c f1105) (G.d f923) (G.d f233)
  have f1491 : G.Pos (G.R (G.R u)) (G.R (G.R b)) v := G.gpn (G.c f1186) (G.c f576) (G.c f578) (G.d f923) (G.d f233)
  have f1497 : G.Pos (G.R (G.R u)) (G.R (G.R d)) u := G.gpn (G.c f1272) (G.c f264) (G.c f1105) (G.d f1476) (G.d f233)
  have f1498 : G.Pos (G.R (G.R u)) (G.R (G.R d)) v := G.gpn (G.c f1186) (G.c f264) (G.c f578) (G.d f1476) (G.d f233)
  have f1504 : G.Pos (G.R (G.R a)) (G.R (G.R f)) v := G.gpp f1462 (G.c f237) f1464 (G.d f994) f903
  have f1505 : G.Pos (G.R (G.R a)) (G.R (G.R f)) b := G.gpp f1504 (G.d f125) f1464 (G.c f1176) (G.c f237)
  have f1512 : G.Pos (G.R (G.R a)) (G.R (G.R f)) u := G.gpp f1462 (G.c f241) (G.c f1104) (G.d f995) f906
  have f1514 : G.Pos b (G.R (G.R u)) u := G.gpq (G.d f242) cu.c3 (G.d f64) (G.d f1488) f968
  have f1517 : G.Pos b (G.R (G.R u)) (G.R (G.R e)) := G.gpq (G.d f242) (G.d f1345) f121 (G.d f1488) f968
  have f1518 : G.Pos b (G.R (G.R u)) (G.R (G.R f)) := G.gpq (G.d f242) (G.d f1436) f123 (G.d f1488) f968
  have f1533 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl f243
  have f1534 : G.Pos u v (G.R (G.R u)) := G.gpq ruv.u0 (G.d f1000) (G.d f1514) f244 ruw.u1
  have f1536 : G.Pos (G.R (G.R b)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f249
  have f1539 : G.Pos (G.R (G.R d)) (G.R b) (G.R (G.R b)) := G.gpq (G.c f1348) (G.d f1533) (G.c f1204) (G.d f257) (G.c f1489)
  have f1540 : G.Pos b (G.R (G.R v)) (G.R (G.R d)) := G.gpp (G.c f1215) f259 f87 (G.d f1204) (G.d f912)
  have f1543 : G.Pos (G.R (G.R d)) (G.R a) (G.R (G.R b)) := G.gpm (G.c f1204) (G.d f1250) (G.d f260) (G.d f1099) (G.c f259)
  have f1545 : G.Pos (G.R (G.R d)) (G.R u) (G.R (G.R b)) := G.gpm (G.c f1204) (G.d f1252) (G.d rud.v2) (G.d f1099) (G.c f259)
  have f1546 : G.Pos (G.R (G.R d)) (G.R v) (G.R (G.R b)) := G.gpm (G.c f1204) (G.d f1254) (G.c f1288) (G.d f1099) (G.c f259)
  have f1548 : G.Pos (G.R (G.R d)) d (G.R (G.R b)) := G.gpm (G.c f1204) (G.d f1285) (G.c f1297) (G.d f1099) (G.c f259)
  have f1551 : G.Pos (G.R (G.R d)) f (G.R (G.R b)) := G.gpm (G.c f1204) (G.d ldf.u2) (G.c f1342) (G.d f1099) (G.c f259)
  have f1552 : G.Pos (G.R (G.R d)) (G.R f) (G.R (G.R b)) := G.gpm (G.c f1204) (G.d f1264) (G.c f1306) (G.d f1099) (G.c f259)
  have f1565 : G.Pos (G.R (G.R u)) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl f271
  have f1566 : G.Pos (G.R (G.R e)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f272
  have f1567 : G.Pos (G.R u) (G.R (G.R v)) (G.R (G.R d)) := G.gpq (G.d f707) (G.c f1545) f275 (G.c f1220) (G.d f741)
  have f1569 : G.Pos (G.R (G.R d)) (G.R e) (G.R (G.R v)) := G.gpq (G.d f275) (G.d f563) (G.d f1567) (G.c f863) (G.c f865)
  have f1578 : G.Pos (G.R (G.R u)) (G.R (G.R e)) u := G.gpp f1565 (G.c f1322) (G.c f347) f1497 (G.c f277)
  have f1584 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R d)) := G.rotP rfl rfl rfl f290
  have f1585 : G.Pos (G.R (G.R v)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f292
  have f1587 : G.Pos (G.R v) (G.R (G.R v)) (G.R (G.R d)) := G.gpp (G.c f1227) (G.c f294) f566 (G.c f1546) (G.c f924)
  have f1589 : G.Pos (G.R (G.R u)) (G.R (G.R v)) a := G.gpp f1584 (G.c f946) (G.c f391) (G.d f1481) (G.c f296)
  have f1593 : G.Pos (G.R (G.R u)) (G.R (G.R v)) u := G.gpp f1584 (G.c f1242) (G.c f391) f1497 (G.c f296)
  have f1594 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R u) := G.gpp f1584 (G.d f301) (G.c f391) f1485 (G.c f296)
  have f1600 : G.Pos (G.R (G.R d)) (G.R b) (G.R (G.R v)) := G.gpq (G.d f1289) (G.d f1584) (G.d f1587) (G.d f257) (G.d f296)
  have f1620 : G.Pos (G.R (G.R u)) (G.R (G.R f)) (G.R (G.R d)) := G.rotP rfl rfl rfl f318
  have f1621 : G.Pos (G.R (G.R f)) u (G.R (G.R d)) := G.rotP rfl (G.cube u).symm rfl f319
  have f1622 : G.Pos (G.R f) (G.R (G.R d)) (G.R b) := G.gpq (G.c f1552) (G.d f450) (G.c f205) (G.c f321) (G.d f916)
  have f1625 : G.Pos (G.R (G.R u)) (G.R (G.R f)) u := G.gpp f1620 (G.c f1007) (G.c f460) f1497 (G.c f323)
  have f1626 : G.Pos (G.R (G.R u)) (G.R (G.R f)) v := G.gpp f1620 (G.c f413) (G.c f460) f1498 (G.c f323)
  have f1631 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl f338
  have f1632 : G.Pos (G.R (G.R b)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f339
  have f1639 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R e)) := G.rotP rfl rfl rfl f352
  have f1640 : G.Pos (G.R (G.R v)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f353
  have f1641 : G.Pos (G.R (G.R e)) (G.R v) (G.R (G.R b)) := G.gpq (G.c f1395) (G.d f1631) (G.c f1345) (G.d f357) (G.d f1517)
  have f1642 : G.Pos (G.R (G.R e)) (G.R w) (G.R (G.R b)) := G.gpq (G.d f1399) (G.d f1631) f1641 (G.d f364) (G.d f357)
  have f1643 : G.Pos (G.R (G.R e)) (G.R f) (G.R (G.R b)) := G.gpq (G.d f1402) (G.d f1631) f1641 (G.d f371) (G.d f357)
  have f1646 : G.Pos (G.R w) (G.R (G.R v)) (G.R (G.R e)) := G.gpp (G.c f1230) (G.c f362) (G.c f401) (G.c f1642) (G.c f925)
  have f1648 : G.Pos (G.R (G.R e)) (G.R u) (G.R (G.R b)) := G.gpq (G.d rue.v2) f1642 (G.c f1345) (G.d f362) (G.c f1404)
  have f1649 : G.Pos (G.R (G.R e)) (G.R b) (G.R (G.R v)) := G.gpq (G.d f1405) (G.d f1639) (G.d f1646) (G.d f342) (G.d f364)
  have f1654 : G.Pos (G.R (G.R f)) u (G.R (G.R e)) := G.rotP rfl (G.cube u).symm rfl f367
  have f1659 : G.Pos (G.R f) (G.R (G.R e)) (G.R b) := G.gpq (G.c f1643) (G.d f450) (G.c f205) (G.c f369) (G.d f916)
  have f1661 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R u) := G.gpn (G.c f635) (G.c f788) (G.d f378) (G.d f603) (G.d f538)
  have f1669 : G.Pos (G.R (G.R v)) (G.R (G.R u)) (G.R (G.R f)) := G.gpm (G.d f603) (G.d f386) (G.d f636) (G.c f788) (G.d f538)
  have f1670 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R (G.R d)) := G.gpn (G.c f1584) (G.c f788) (G.d f1600) f1669 (G.d f386)
  have f1672 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R (G.R e)) := G.gpn (G.c f1639) (G.c f788) (G.d f1649) f1669 (G.d f386)
  have f1684 : G.Pos (G.R (G.R v)) (G.R (G.R f)) (G.R w) := G.gpp f1661 (G.c f771) (G.c f788) (G.d f401) (G.d f378)
  have f1686 : G.Pos (G.R (G.R v)) (G.R (G.R f)) a := G.gpn (G.c f1589) f1684 (G.d f1035) f1669 (G.d f403)
  have f1711 : G.Pos (G.R (G.R u)) (G.R (G.R b)) (G.R (G.R f)) := G.rotP rfl rfl rfl f450
  have f1712 : G.Pos (G.R (G.R b)) u (G.R (G.R f)) := G.rotP rfl (G.cube u).symm rfl f451
  have f1713 : G.Pos (G.R (G.R f)) (G.R b) (G.R (G.R b)) := G.gpq (G.d f1163) (G.d f1711) (G.c f1436) (G.d f456) (G.d f1518)
  have f1718 : G.Pos (G.R (G.R e)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f464
  have f1719 : G.Pos (G.R (G.R d)) (G.R (G.R a)) (G.R (G.R v)) := G.gpm f1569 (G.c f1275) (G.d f466) (G.d f1585) (G.c f1325)
  have f1722 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f467
  have f1723 : G.Pos (G.R (G.R d)) b (G.R (G.R e)) := G.rotP rfl (G.cube b).symm rfl f470
  have f1724 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R b) := G.gpp (G.d f1723) (G.d f476) (G.c f492) (G.c f1437) (G.c f1413)
  have f1728 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R a) := G.gpp f1345 (G.c f567) (G.c f477) (G.d f968) (G.c f1155)
  have f1729 : G.Pos (G.R (G.R b)) (G.R (G.R e)) d := G.gpp f1345 (G.c f495) (G.c f477) (G.d f936) (G.c f1155)
  have f1731 : G.Pos (G.R (G.R b)) (G.R (G.R e)) f := G.gpp f1345 (G.c f657) (G.c f477) (G.d f964) (G.c f1155)
  have f1736 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R a) := G.gpn (G.c f1728) (G.c f492) (G.c f568) (G.d f1722) (G.d f477)
  have f1739 : G.Pos (G.R (G.R e)) (G.R (G.R d)) (G.R u) := G.gpn f1648 (G.c f492) (G.c f577) (G.d f1722) (G.d f477)
  have f1754 : G.Pos (G.R (G.R b)) (G.R (G.R f)) e := G.gpp f1436 (G.c f480) (G.c f655) (G.d f937) (G.c f1155)
  have f1758 : G.Pos (G.R (G.R b)) (G.R (G.R f)) d := G.gpp f1754 (G.c f495) (G.c f655) (G.c f1118) (G.c f480)
  have f1759 : G.Pos (G.R (G.R e)) (G.R (G.R a)) (G.R (G.R v)) := G.gpm f1649 (G.c f1354) (G.d f482) (G.d f1640) (G.d f1362)
  have f1768 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R a) := G.gpp f1758 (G.c f567) (G.c f655) (G.c f1107) (G.c f495)
  have f1770 : G.Pos (G.R (G.R v)) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl f500
  have f1772 : G.Pos (G.R (G.R v)) a (G.R (G.R e)) := G.gpp (G.d f1031) (G.c f503) (G.d f1255) f1640 (G.d f1365)
  have f1774 : G.Pos (G.R (G.R e)) (G.R (G.R f)) a := G.gpm (G.d f1772) (G.d f521) (G.d f1672) (G.c f1374) (G.d f503)
  have f1776 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R d)) := G.gpm (G.d f1770) (G.d f521) (G.d f1672) (G.c f492) (G.d f503)
  have f1778 : G.Pos (G.R (G.R f)) (G.R (G.R d)) e := G.rotP rfl rfl (G.cube e).symm f520
  have f1779 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R a) := G.gpp f1778 (G.c f867) (G.c f669) (G.c f1385) (G.c f524)
  have f1780 : G.Pos (G.R (G.R f)) (G.R (G.R d)) (G.R b) := G.gpp f1778 (G.d f653) (G.c f669) (G.d ref.v2) (G.c f524)
  have f1786 : G.Pos (G.R (G.R v)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f528
  have f1787 : G.Pos (G.R (G.R b)) (G.R (G.R d)) v := G.rotP rfl rfl (G.cube v).symm f538
  have f1788 : G.Pos (G.R (G.R d)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f539
  have f1800 : G.Pos (G.R (G.R d)) (G.R (G.R f)) a := G.gpm (G.d f1786) (G.d f669) (G.d f1670) (G.d f1262) (G.d f563)
  have f1804 : G.Pos (G.R (G.R f)) (G.R (G.R d)) v := G.rotP rfl rfl (G.cube v).symm f598
  have f1807 : G.Pos (G.R (G.R f)) (G.R (G.R d)) b := G.gpp f1804 (G.c f1156) (G.c f669) (G.d rvf.u2) (G.c f605)
  have f1817 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R f)) := G.rotP rfl rfl rfl f651
  have f1818 : G.Pos (G.R b) (G.R f) (G.R (G.R f)) := G.gpq f651 (G.c f1713) f653 f205 f138
  have f1819 : G.Pos (G.R (G.R b)) (G.R (G.R f)) f := G.gpp f1436 (G.c f657) (G.c f655) (G.d f964) (G.c f1155)
  have f1823 : G.Pos (G.R (G.R b)) (G.R (G.R e)) v := G.rotP rfl rfl (G.cube v).symm f682
  have f1824 : G.Pos (G.R (G.R e)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f686
  have f1831 : G.Pos (G.R (G.R f)) (G.R (G.R e)) v := G.rotP rfl rfl (G.cube v).symm f722
  have f1834 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R a) := G.gpp f1831 (G.c f764) (G.c f763) f1164 (G.c f725)
  have f1835 : G.Pos (G.R (G.R f)) (G.R (G.R e)) b := G.gpp f1831 (G.d f1159) (G.c f763) (G.d rvf.u2) (G.c f725)
  have f1836 : G.Pos (G.R (G.R f)) (G.R (G.R e)) (G.R b) := G.gpp f1831 (G.d f756) (G.c f763) (G.c f1439) (G.c f725)
  have f1847 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R f)) := G.rotP rfl rfl rfl f754
  have f1850 : G.Pos (G.R (G.R b)) v (G.R (G.R f)) := G.rotP rfl (G.cube v).symm rfl f787
  have f1851 : G.Pos (G.R (G.R b)) w (G.R (G.R f)) := G.rotP rfl (G.cube w).symm rfl f803
  have f1852 : G.Pos (G.R (G.R y)) y (G.R (G.R a)) := G.rotP rfl (G.cube y).symm rfl f812
  have f1853 : G.Pos (G.R (G.R y)) y a := G.rotP rfl (G.cube y).symm (G.cube a).symm f813
  have f1854 : G.Pos (G.R (G.R y)) y (G.R a) := G.rotP rfl (G.cube y).symm rfl f814
  have f1855 : G.Pos (G.R (G.R y)) y (G.R (G.R b)) := G.rotP rfl (G.cube y).symm rfl f815
  have f1856 : G.Pos (G.R (G.R y)) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm f816
  have f1857 : G.Pos (G.R (G.R y)) y (G.R b) := G.rotP rfl (G.cube y).symm rfl f817
  have f1858 : G.Pos (G.R (G.R y)) y (G.R (G.R u)) := G.rotP rfl (G.cube y).symm rfl f818
  have f1859 : G.Pos (G.R (G.R y)) y u := G.rotP rfl (G.cube y).symm (G.cube u).symm f819
  have f1860 : G.Pos (G.R (G.R y)) y (G.R u) := G.rotP rfl (G.cube y).symm rfl f820
  have f1862 : G.Pos (G.R (G.R y)) y v := G.rotP rfl (G.cube y).symm (G.cube v).symm f822
  have f1865 : G.Pos (G.R (G.R y)) y w := G.rotP rfl (G.cube y).symm (G.cube w).symm f825
  have f1867 : G.Pos (G.R (G.R y)) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl f827
  have f1868 : G.Pos (G.R (G.R y)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f828
  have f1869 : G.Pos (G.R (G.R y)) y (G.R d) := G.rotP rfl (G.cube y).symm rfl f829
  have f1870 : G.Pos (G.R (G.R y)) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl f830
  have f1871 : G.Pos (G.R (G.R y)) y e := G.rotP rfl (G.cube y).symm (G.cube e).symm f831
  have f1873 : G.Pos (G.R (G.R y)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f833
  have f1874 : G.Pos (G.R (G.R y)) y f := G.rotP rfl (G.cube y).symm (G.cube f).symm f834
  have f1875 : G.Pos (G.R (G.R y)) y (G.R f) := G.rotP rfl (G.cube y).symm rfl f835
  rcases G.gp ma (G.memR ma) my (rne01 na) (Dis.n00 disay) (Dis.n10 disay) with h | h
  · have h1876 := h
    have f1877 : G.Pos (G.R a) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl h1876
    have f1878 : G.Pos (G.R (G.R a)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f1877
    have g1879 : G.Pos a u y := by
      rcases G.gp ma mu my (Dis.n00 disau) (Dis.n00 disay) (Dis.n00 disuy) with h | h
      · exact h
      · exfalso
        have f10784 : G.Pos (G.R a) (G.R y) (G.R u) := G.rotP rfl rfl rfl h
        have f10785 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f995 (G.d f161) h cu.c2
        have f10786 : G.Pos a y b := G.gpn hab.t1 h cu.c1 h1876 cu.c2
        have f10789 : G.Pos a (G.R u) y := G.gpm h1876 f210 (G.d f186) h cu.c2
        have f10791 : G.Pos a y v := G.gpn cv.c2 h luv.u0 h1876 cu.c2
        have f10794 : G.Pos a y w := G.gpn cw.c2 h luw.u0 h1876 cu.c2
        have f10803 : G.Pos a y f := G.gpn cf.d3 h luf.u0 h1876 cu.c2
        have f10826 : G.Pos (G.R a) a (G.R y) := G.gpm f1877 f186 f161 f10784 f93
        have f10840 : G.Pos (G.R a) (G.R u) y := G.gpn (G.d ta.t1) f186 (G.c h1876) f10784 f10826
        have f10880 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f10785) ta.t2 (G.c f10786) ta.t0
        have f10887 : G.Pos b u y := G.gpq f1175 (G.d f10786) (G.c f10880) (G.c cu.c1) (G.c f1128)
        have f10889 : G.Pos b v y := G.gpq f1176 (G.d f10786) (G.c f10880) (G.c cv.c1) (G.c f1128)
        have f10891 : G.Pos b w y := G.gpq f1177 (G.d f10786) (G.c f10880) (G.c cw.c1) (G.c f1128)
        have f10938 : G.Pos (G.R u) y v := G.gpp (G.c f10789) (G.d luv.v1) (G.c f10840) (G.d luv.u1) (G.c f186)
        have f10940 : G.Pos (G.R u) y w := G.gpp (G.c f10789) (G.d luw.v1) (G.c f10840) (G.d luw.u1) (G.c f186)
        have f10946 : G.Pos (G.R u) y f := G.gpp (G.c f10789) (G.d luf.v1) (G.c f10840) (G.d luf.u1) (G.c f186)
        have f10949 : G.Pos y v (G.R a) := G.gpp (G.c f10791) (G.d f10840) (G.c f10938) (G.d h1876) (G.d f10789)
        have f10951 : G.Pos y w (G.R a) := G.gpp (G.c f10794) (G.d f10840) (G.c f10940) (G.d h1876) (G.d f10789)
        have f10957 : G.Pos y f (G.R a) := G.gpp (G.c f10803) (G.d f10840) (G.c f10946) (G.d h1876) (G.d f10789)
        have f10966 : G.Pos v u y := G.gpq luv.v0 (G.d f10791) (G.c f10949) (G.c luv.u0) (G.c cv.c2)
        have f10968 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.c f10949) (G.d f10791) (G.d lvw.v0) (G.c cv.c2)
        have f10974 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.c f10949) (G.d f10791) (G.d lvf.v0) (G.c cv.c2)
        have f10979 : G.Pos y w u := G.gpp (G.c f10968) (G.c h) (G.c f10794) (G.d f10966) (G.c f10791)
        have f10980 : G.Pos y f u := G.gpp (G.c f10974) (G.c h) (G.c f10803) (G.d f10966) (G.c f10791)
        have f11030 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.c f10951) (G.d f10794) (G.d lwf.v0) (G.c cw.c2)
        have f11077 : G.Pos f y b := G.gpm (G.c f58) (G.c f10957) (G.d f10803) (G.d cf.d1) (G.c cf.d3)
        exact G.no7 ma my mb mf mw mv mu
          ⟨f10786, f10803, f10794, f10791, h, (G.d f58), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.c f11077), (G.d f10891), (G.d f10889), (G.d f10887), (G.c f11030), (G.c f10974), f10980, (G.c f10968), f10979, (G.d f10966), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f1880 : G.Pos (G.R a) (G.R u) (G.R y) := G.rotP rfl rfl rfl g1879
    have f1881 : G.Pos (G.R (G.R a)) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1880
    have g1882 : G.Pos a v y := by
      rcases G.gp ma mv my (Dis.n00 disav) (Dis.n00 disay) (Dis.n00 disvy) with h | h
      · exact h
      · exfalso
        have f10306 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f994 (G.d f161) h cv.c2
        have f10307 : G.Pos a y b := G.gpn hab.t1 h cv.c1 h1876 cv.c2
        have f10309 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f929 f992 h cv.c2
        have f10318 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 ldv.u2 f1250 h cv.c2
        have f10320 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 lev.u2 f1468 h cv.c2
        have f10323 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1451) f1377 h cv.c2
        have f10397 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f10306) ta.t2 (G.c f10307) ta.t0
        have f10400 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1166) (G.d f10307) (G.c f10397) (G.d f912) (G.c f1128)
        have f10407 : G.Pos b (G.R (G.R d)) y := G.gpq (G.d f1270) (G.d f10307) (G.c f10397) f259 (G.c f1128)
        have f10408 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1355) (G.d f10307) (G.c f10397) f92 (G.c f1128)
        have f10430 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f10309) (G.c cu.c3) (G.c f10400) (G.d f927) f912
        have f10431 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f10309) f1204 (G.c f10400) f1099 f912
        have f10432 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f10309) f1345 (G.c f10400) f1331 f912
        have f10433 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f10309) f1436 (G.c f10400) f1429 f912
        have f10513 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f10318) (G.d rud.u2) (G.c f10407) (G.d f1286) (G.c f259)
        have f10514 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f10407) (G.d f1718) (G.c f10318) f1723 (G.c f259)
        have f10515 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f10407) f1800 (G.c f10318) (G.c f1807) (G.c f259)
        have f10524 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f10514) (G.d f10320) (G.c f10513) (G.d f10318)
        have f10525 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f10515) (G.d f10323) (G.c f10513) (G.d f10318)
        have f10528 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f10408) f1774 (G.c f10320) (G.c f1835) (G.c f92)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1286, (G.d f1442), f1423, f927, g1879, (G.c f1718), (G.d f1800), (G.c f1099), f10318, (G.d f1774), (G.c f1331), f10320, (G.c f1429), f10323, f10309, (G.c f1566), (G.c f1621), (G.c f1536), (G.d f10513), (G.c f1654), (G.c f1632), (G.c f10524), (G.c f1712), (G.c f10525), (G.d f10430), (G.d f1776), (G.c f1722), f10514, (G.c f1817), f10515, (G.d f10431), (G.c f1847), f10528, (G.d f10432), (G.d f10433)⟩
    have f1883 : G.Pos (G.R a) (G.R v) (G.R y) := G.rotP rfl rfl rfl g1882
    have f1884 : G.Pos a d y := G.gpq ldv.u0 h1876 g1882 cd.d3 cv.c2
    have f1886 : G.Pos (G.R (G.R a)) (G.R (G.R v)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1883
    have f1887 : G.Pos (G.R a) (G.R d) (G.R y) := G.gpq f527 f1877 f1883 f160 f99
    have f1888 : G.Pos (G.R a) (G.R e) (G.R y) := G.gpq (G.d f504) f1877 f1883 f184 f99
    have f1889 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.c f1719) f1878 f1886 f1247 f1010
    have f1890 : G.Pos (G.R (G.R a)) (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.c f1759) f1878 f1886 f1351 f1010
    have g1891 : G.Pos a w y := by
      rcases G.gp ma mw my (Dis.n00 disaw) (Dis.n00 disay) (Dis.n00 diswy) with h | h
      · exact h
      · exfalso
        have f9842 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1029 (G.d f161) h cw.c2
        have f9843 : G.Pos a y b := G.gpn hab.t1 h cw.c1 h1876 cw.c2
        have f9845 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f930 f992 h cw.c2
        have f9853 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 ldw.u2 f1250 h cw.c2
        have f9855 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 lew.u2 f1468 h cw.c2
        have f9858 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1457) f1377 h cw.c2
        have f9941 : G.Pos y b (G.R (G.R a)) := G.gpq tb.t0 (G.d f9842) ta.t2 (G.c f9843) ta.t0
        have f9943 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1166) (G.d f9843) (G.c f9941) (G.d f912) (G.c f1128)
        have f9950 : G.Pos b (G.R (G.R d)) y := G.gpq (G.d f1270) (G.d f9843) (G.c f9941) f259 (G.c f1128)
        have f9951 : G.Pos b (G.R (G.R e)) y := G.gpq (G.d f1355) (G.d f9843) (G.c f9941) f92 (G.c f1128)
        have f9967 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f9845) (G.c cu.c3) (G.c f9943) (G.d f927) f912
        have f9969 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f9845) f1204 (G.c f9943) f1099 f912
        have f9970 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f9845) f1345 (G.c f9943) f1331 f912
        have f9971 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f9845) f1436 (G.c f9943) f1429 f912
        have f10054 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f9853) (G.d rud.u2) (G.c f9950) (G.d f1286) (G.c f259)
        have f10055 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.c f9950) (G.d f1718) (G.c f9853) f1723 (G.c f259)
        have f10056 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.c f9950) f1800 (G.c f9853) (G.c f1807) (G.c f259)
        have f10063 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f10055) (G.d f9855) (G.c f10054) (G.d f9853)
        have f10064 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f10056) (G.d f9858) (G.c f10054) (G.d f9853)
        have f10068 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f9951) f1774 (G.c f9855) (G.c f1835) (G.c f92)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1286, (G.d f1442), f1423, f927, g1879, (G.c f1718), (G.d f1800), (G.c f1099), f9853, (G.d f1774), (G.c f1331), f9855, (G.c f1429), f9858, f9845, (G.c f1566), (G.c f1621), (G.c f1536), (G.d f10054), (G.c f1654), (G.c f1632), (G.c f10063), (G.c f1712), (G.c f10064), (G.d f9967), (G.d f1776), (G.c f1722), f10055, (G.c f1817), f10056, (G.d f9969), (G.c f1847), f10068, (G.d f9970), (G.d f9971)⟩
    have g1894 : G.Pos a (G.R (G.R y)) (G.R d) := by
      rcases G.gp ma (G.memR md) (G.memR (G.memR my)) (Dis.n01 disad) (Dis.n02 disay) (Dis.n12 disdy) with h | h
      · exfalso
        have f9266 : G.Pos (G.R a) (G.R (G.R d)) y := G.rotP rfl rfl (G.cube y).symm h
        have f9267 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f189) (G.c f1878) (G.d f161) h (G.c f906)
        have f9274 : G.Pos a (G.R d) y := G.gpq (G.d f189) (G.d f1853) h1876 h f9267
        have f9276 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f897) (G.c f1208) (G.c f1878) (G.c f906)
        have f9280 : G.Pos a (G.R (G.R y)) (G.R (G.R v)) := G.gpq h (G.d f1010) f1255 (G.c f1878) (G.c f906)
        have f9284 : G.Pos a (G.R (G.R y)) (G.R (G.R d)) := G.gpq h (G.d f1247) f1262 (G.c f1878) (G.c f906)
        have f9286 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := G.gpq h (G.d f1351) (G.d f1374) (G.c f1878) (G.c f906)
        have f9288 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1462) (G.d f1373) (G.c f1878) (G.c f906)
        have f9289 : G.Pos a (G.R y) (G.R d) := G.gpn f9274 (G.d f814) h (G.d ta.t0) (G.d f1853)
        have f9290 : G.Pos (G.R d) (G.R a) (G.R (G.R y)) := G.gpm (G.d f827) (G.c f189) (G.c f1887) (G.c h) (G.d f9289)
        have f9300 : G.Pos (G.R a) (G.R (G.R a)) y := G.gpp (G.d f1248) (G.c h1876) f161 f9266 (G.c f1250)
        have f9303 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.c f1543) (G.c h1876) (G.c f992) f9266 (G.c f1250)
        have f9304 : G.Pos (G.R a) y u := G.gpq f9266 (G.d cu.c2) f1267 (G.c h1876) (G.c f1250)
        have f9314 : G.Pos (G.R a) (G.R d) y := G.gpp (G.d f858) (G.c h1876) f189 f9266 (G.c f1250)
        have f9317 : G.Pos (G.R a) (G.R (G.R e)) y := G.gpp (G.d f1736) (G.c h1876) (G.c f1468) f9266 (G.c f1250)
        have f9320 : G.Pos (G.R a) (G.R (G.R f)) y := G.gpp (G.d f1779) (G.c h1876) (G.c f1377) f9266 (G.c f1250)
        have f9322 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c f9290) f9266 (G.d f1854) (G.d f858) f9314
        have f9323 : G.Pos (G.R (G.R d)) y a := G.gpn (G.d f9284) (G.c f9266) (G.d f1250) (G.d f1867) (G.d f9322)
        have f9325 : G.Pos y u (G.R (G.R d)) := G.gpq (G.d g1879) (G.d f9266) (G.c f9323) (G.c f9304) (G.d h1876)
        have f9343 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f9290) (G.c f992) (G.c f9267) (G.d f567) f189
        have f9415 : G.Pos a (G.R (G.R a)) y := G.gpq (G.c f906) (G.d f9323) f9274 (G.d f1247) f1262
        have f9447 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f9276) (G.c f9303) (G.d f992) (G.d f1855) (G.d f9343)
        have f9500 : G.Pos a (G.R (G.R v)) y := G.gpq f9280 (G.d f9447) (G.d f1853) (G.c f1210) f9276
        have f9501 : G.Pos a (G.R (G.R e)) y := G.gpq f9286 f9500 (G.d f1853) (G.c f1772) f9280
        have f9523 : G.Pos (G.R (G.R e)) (G.R (G.R a)) y := G.gpm (G.d f1870) (G.c f1351) (G.c f1890) (G.c f9501) (G.d f9286)
        have f9526 : G.Pos a (G.R (G.R f)) y := G.gpq f9288 (G.d f9447) (G.d f1853) (G.c f1429) f9276
        have f9589 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f9415) (G.c f185) (G.c f9300) (G.d f995) (G.c f161)
        have f9602 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c f9304) (G.d f9523) (G.c f9589) (G.d f9317) (G.d f9300)
        have f9685 : G.Pos (G.R (G.R b)) y u := G.gpp f9447 (G.d f1058) (G.c f9303) (G.d f927) (G.d f992)
        have f9686 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f9447 (G.d f1543) (G.c f9303) f1099 (G.d f992)
        have f9687 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f9447 f1728 (G.c f9303) f1331 (G.d f992)
        have f9688 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f9447 f1768 (G.c f9303) f1429 (G.d f992)
        have f9689 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c f9304) (G.c f9688) (G.c f9685) (G.d f9320) (G.d f9303)
        have f9722 : G.Pos (G.R (G.R e)) y (G.R (G.R d)) := G.gpp (G.c f9501) f1736 (G.c f9317) f1718 (G.d f1468)
        have f9723 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.c f9317) f1774 (G.c f9501) (G.c f1834) (G.d f1468)
        have f9724 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpq (G.d f9266) (G.d f9723) (G.d f9320) (G.c f9722) (G.d f9317)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1286, (G.d f1442), f1423, f927, g1879, (G.c f1718), (G.d f1800), (G.c f1099), (G.d f9323), (G.d f1774), (G.c f1331), f9501, (G.c f1429), f9526, (G.d f9447), (G.c f1566), (G.c f1621), (G.c f1536), (G.c f9325), (G.c f1654), (G.c f1632), (G.c f9602), (G.c f1712), (G.c f9689), (G.d f9685), (G.d f1776), (G.c f1722), (G.d f9722), (G.c f1817), (G.c f9724), (G.d f9686), (G.c f1847), f9723, (G.d f9687), (G.d f9688)⟩
      · exact h
    have f1895 : G.Pos (G.R a) y (G.R (G.R d)) := G.rotP rfl (G.cube y).symm rfl g1894
    have f1896 : G.Pos (G.R (G.R a)) (G.R y) d := G.rotP rfl rfl (G.cube d).symm f1895
    have g1897 : G.Pos a (G.R (G.R y)) (G.R e) := by
      rcases G.gp ma (G.memR me) (G.memR (G.memR my)) (Dis.n01 disae) (Dis.n02 disay) (Dis.n12 disey) with h | h
      · exfalso
        have f8688 : G.Pos (G.R a) (G.R (G.R e)) y := G.rotP rfl rfl (G.cube y).symm h
        have f8689 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f190) (G.c f1878) (G.d f161) h (G.c f907)
        have f8695 : G.Pos a (G.R e) y := G.gpq (G.d f190) (G.d f1853) h1876 h f8689
        have f8697 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f897) (G.c f1212) (G.c f1878) (G.c f907)
        have f8707 : G.Pos a (G.R (G.R y)) (G.R (G.R e)) := G.gpq h (G.d f1351) f1470 (G.c f1878) (G.c f907)
        have f8709 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1462) (G.d f1327) (G.c f1878) (G.c f907)
        have f8710 : G.Pos a (G.R y) (G.R e) := G.gpn f8695 (G.d f814) h (G.d ta.t0) (G.d f1853)
        have f8711 : G.Pos (G.R e) (G.R a) (G.R (G.R y)) := G.gpm (G.d f830) (G.c f190) (G.c f1888) (G.c h) (G.d f8710)
        have f8725 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.d f1728) (G.c h1876) (G.c f992) f8688 (G.c f1468)
        have f8726 : G.Pos (G.R a) y u := G.gpq f8688 (G.d cu.c2) (G.c f1361) (G.c h1876) (G.c f1468)
        have f8738 : G.Pos (G.R a) (G.R e) y := G.gpp (G.d f497) (G.c h1876) f190 f8688 (G.c f1468)
        have f8741 : G.Pos (G.R a) (G.R (G.R f)) y := G.gpp (G.d f1834) (G.c h1876) (G.c f1377) f8688 (G.c f1468)
        have f8743 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c f8711) f8688 (G.d f1854) (G.d f497) f8738
        have f8744 : G.Pos (G.R (G.R e)) y a := G.gpn (G.d f8707) (G.c f8688) (G.d f1468) (G.d f1870) (G.d f8743)
        have f8746 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f8688) (G.c f8744) (G.c f8726) (G.d h1876)
        have f8752 : G.Pos y (G.R (G.R d)) (G.R (G.R e)) := G.gpq td.t2 (G.d f8688) te.t2 (G.c f1895) ta.t1
        have f8763 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f8711) (G.c f992) (G.c f8689) (G.d f737) f190
        have f8831 : G.Pos a (G.R (G.R d)) y := G.gpq f1263 (G.d f8744) f8695 (G.c f1718) f1470
        have f8860 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f8697) (G.c f8725) (G.d f992) (G.d f1855) (G.d f8763)
        have f8946 : G.Pos a (G.R (G.R f)) y := G.gpq f8709 (G.d f8860) (G.d f1853) (G.c f1429) f8697
        have f9109 : G.Pos (G.R (G.R b)) y u := G.gpp f8860 (G.d f1058) (G.c f8725) (G.d f927) (G.d f992)
        have f9110 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f8860 (G.d f1543) (G.c f8725) f1099 (G.d f992)
        have f9111 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f8860 f1728 (G.c f8725) f1331 (G.d f992)
        have f9112 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f8860 f1768 (G.c f8725) f1429 (G.d f992)
        have f9113 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c f8726) (G.c f9112) (G.c f9109) (G.d f8741) (G.d f8725)
        have f9114 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpp (G.c f1895) (G.c f9112) (G.c f9110) (G.d f8741) (G.d f8725)
        have f9118 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1267) (G.d f9109) (G.d f8726) (G.c f1536) f1058
        have f9150 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpp (G.c f8946) f1834 (G.c f8741) (G.c f1774) (G.d f1377)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1286, (G.d f1442), f1423, f927, g1879, (G.c f1718), (G.d f1800), (G.c f1099), f8831, (G.d f1774), (G.c f1331), (G.d f8744), (G.c f1429), f8946, (G.d f8860), (G.c f1566), (G.c f1621), (G.c f1536), f9118, (G.c f1654), (G.c f1632), (G.c f8746), (G.c f1712), (G.c f9113), (G.d f9109), (G.d f1776), (G.c f1722), (G.c f8752), (G.c f1817), (G.c f9114), (G.d f9110), (G.c f1847), (G.d f9150), (G.d f9111), (G.d f9112)⟩
      · exact h
    have f1898 : G.Pos (G.R a) y (G.R (G.R e)) := G.rotP rfl (G.cube y).symm rfl g1897
    have f1899 : G.Pos (G.R (G.R a)) (G.R y) e := G.rotP rfl rfl (G.cube e).symm f1898
    have g1900 : G.Pos a f y := by
      rcases G.gp ma mf my (Dis.n00 disaf) (Dis.n00 disay) (Dis.n00 disfy) with h | h
      · exact h
      · exfalso
        have f8204 : G.Pos a (G.R (G.R a)) y := G.gpm h1876 f1130 (G.d f161) h cf.d3
        have f8205 : G.Pos a y b := G.gpn hab.t1 h (G.d f58) h1876 cf.d3
        have f8207 : G.Pos a (G.R (G.R b)) y := G.gpm h1876 f933 f992 h cf.d3
        have f8215 : G.Pos a (G.R (G.R d)) y := G.gpm h1876 ldf.u2 f1250 h cf.d3
        have f8217 : G.Pos a (G.R (G.R e)) y := G.gpm h1876 lef.u2 f1468 h cf.d3
        have f8219 : G.Pos a (G.R (G.R f)) y := G.gpm h1876 (G.d f1450) f1377 h cf.d3
        have f8223 : G.Pos y f (G.R (G.R a)) := G.gpq tf.t0 (G.d f8204) ta.t2 (G.c h) ta.t0
        have f8293 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f8204) (G.d f142) (G.d f8223) (G.d f1128) (G.d f1130)
        have f8304 : G.Pos (G.R (G.R a)) y (G.R (G.R d)) := G.gpn f1889 (G.c f8204) f1247 (G.d f1852) f1878
        have f8305 : G.Pos (G.R (G.R a)) y (G.R (G.R e)) := G.gpn f1890 (G.c f8204) f1351 (G.d f1852) f1878
        have f8313 : G.Pos y b (G.R (G.R d)) := G.gpp (G.c f8205) (G.c f8304) (G.c f8293) (G.d f8215) (G.d f8204)
        have f8314 : G.Pos y b (G.R (G.R e)) := G.gpp (G.c f8205) (G.c f8305) (G.c f8293) (G.d f8217) (G.d f8204)
        have f8315 : G.Pos b (G.R (G.R b)) y := G.gpq (G.d f1166) (G.d f8205) (G.d f8293) (G.d f912) (G.c f1128)
        have f8335 : G.Pos (G.R (G.R b)) y u := G.gpp (G.c f8207) (G.c cu.c3) (G.c f8315) (G.d f927) f912
        have f8338 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f8207) f1204 (G.c f8315) f1099 f912
        have f8339 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f8207) f1345 (G.c f8315) f1331 f912
        have f8340 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f8207) f1436 (G.c f8315) f1429 f912
        have f8423 : G.Pos (G.R (G.R d)) y u := G.gpp (G.c f8215) (G.d rud.u2) (G.d f8313) (G.d f1286) (G.c f259)
        have f8424 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f8313) (G.d f1718) (G.c f8215) f1723 (G.c f259)
        have f8425 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f8313) f1800 (G.c f8215) (G.c f1807) (G.c f259)
        have f8433 : G.Pos y u (G.R (G.R e)) := G.gpq (G.d g1879) (G.d f8424) (G.d f8217) (G.c f8423) (G.d f8215)
        have f8434 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f8425) (G.d f8219) (G.c f8423) (G.d f8215)
        have f8449 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d f8314) f1774 (G.c f8217) (G.c f1835) (G.c f92)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1286, (G.d f1442), f1423, f927, g1879, (G.c f1718), (G.d f1800), (G.c f1099), f8215, (G.d f1774), (G.c f1331), f8217, (G.c f1429), f8219, f8207, (G.c f1566), (G.c f1621), (G.c f1536), (G.d f8423), (G.c f1654), (G.c f1632), (G.c f8433), (G.c f1712), (G.c f8434), (G.d f8335), (G.d f1776), (G.c f1722), f8424, (G.c f1817), f8425, (G.d f8338), (G.c f1847), f8449, (G.d f8339), (G.d f8340)⟩
    have f1901 : G.Pos (G.R a) (G.R f) (G.R y) := G.rotP rfl rfl rfl g1900
    have f1902 : G.Pos (G.R (G.R a)) (G.R (G.R f)) (G.R (G.R y)) := G.rotP rfl rfl rfl f1901
    have g1903 : G.Pos a (G.R (G.R y)) (G.R f) := by
      rcases G.gp ma (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disaf) (Dis.n02 disay) (Dis.n12 disfy) with h | h
      · exfalso
        have f7634 : G.Pos (G.R a) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm h
        have f7635 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f215) (G.c f1878) (G.d f161) h (G.c f908)
        have f7640 : G.Pos a (G.R f) y := G.gpq (G.d f215) (G.d f1853) h1876 h f7635
        have f7642 : G.Pos a (G.R (G.R y)) (G.R (G.R b)) := G.gpq h (G.d f897) f1001 (G.c f1878) (G.c f908)
        have f7654 : G.Pos a (G.R (G.R y)) (G.R (G.R f)) := G.gpq h (G.d f1462) f1382 (G.c f1878) (G.c f908)
        have f7655 : G.Pos a (G.R y) (G.R f) := G.gpn f7640 (G.d f814) h (G.d ta.t0) (G.d f1853)
        have f7656 : G.Pos (G.R f) (G.R a) (G.R (G.R y)) := G.gpm (G.d f833) (G.c f215) (G.c f1901) (G.c h) (G.d f7655)
        have f7671 : G.Pos (G.R a) (G.R (G.R b)) y := G.gpp (G.d f1768) (G.c h1876) (G.c f992) f7634 (G.c f1377)
        have f7672 : G.Pos (G.R a) y u := G.gpq f7634 (G.d cu.c2) f1383 (G.c h1876) (G.c f1377)
        have f7686 : G.Pos (G.R a) (G.R f) y := G.gpp (G.d f675) (G.c h1876) f215 f7634 (G.c f1377)
        have f7688 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R f)) := G.gpp (G.c f7656) f7634 (G.d f1854) (G.d f675) f7686
        have f7689 : G.Pos (G.R (G.R f)) y a := G.gpn (G.d f7654) (G.c f7634) (G.d f1377) (G.d f1873) (G.d f7688)
        have f7691 : G.Pos y u (G.R (G.R f)) := G.gpq (G.d g1879) (G.d f7634) (G.c f7689) (G.c f7672) (G.d h1876)
        have f7698 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpq td.t2 (G.d f7634) tf.t2 (G.c f1895) ta.t1
        have f7699 : G.Pos y (G.R (G.R e)) (G.R (G.R f)) := G.gpq te.t2 (G.d f7634) tf.t2 (G.c f1898) ta.t1
        have f7707 : G.Pos (G.R a) (G.R (G.R y)) (G.R (G.R b)) := G.gpp (G.c f7656) (G.c f992) (G.c f7635) f901 f215
        have f7771 : G.Pos a (G.R (G.R d)) y := G.gpq f1264 (G.d f7689) f7640 (G.d f1800) f1382
        have f7774 : G.Pos a (G.R (G.R e)) y := G.gpq f1471 (G.d f7689) f7640 (G.d f1774) f1382
        have f7807 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f7642) (G.c f7671) (G.d f992) (G.d f1855) (G.d f7707)
        have f8042 : G.Pos (G.R (G.R b)) y u := G.gpp f7807 (G.d f1058) (G.c f7671) (G.d f927) (G.d f992)
        have f8045 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f7807 (G.d f1543) (G.c f7671) f1099 (G.d f992)
        have f8046 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f7807 f1728 (G.c f7671) f1331 (G.d f992)
        have f8047 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f7807 f1768 (G.c f7671) f1429 (G.d f992)
        have f8051 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1267) (G.d f8042) (G.d f7672) (G.c f1536) f1058
        have f8052 : G.Pos u (G.R (G.R e)) y := G.gpq f1361 (G.d f8042) (G.d f7672) (G.c f1632) f1058
        have f8095 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.d f1776) (G.c f7771) (G.d f1718) (G.c f7698) f1800
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1286, (G.d f1442), f1423, f927, g1879, (G.c f1718), (G.d f1800), (G.c f1099), f7771, (G.d f1774), (G.c f1331), f7774, (G.c f1429), (G.d f7689), (G.d f7807), (G.c f1566), (G.c f1621), (G.c f1536), f8051, (G.c f1654), (G.c f1632), f8052, (G.c f1712), (G.c f7691), (G.d f8042), (G.d f1776), (G.c f1722), f8095, (G.c f1817), (G.c f7698), (G.d f8045), (G.c f1847), (G.c f7699), (G.d f8046), (G.d f8047)⟩
      · exact h
    have f1904 : G.Pos (G.R a) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl g1903
    have f1905 : G.Pos (G.R (G.R a)) (G.R y) f := G.rotP rfl rfl (G.cube f).symm f1904
    have g1906 : G.Pos b y u := by
      rcases G.gp mb mu my (Dis.n00 disbu) (Dis.n00 disby) (Dis.n00 disuy) with h | h
      · exfalso
        have f7168 : G.Pos u (G.R a) y := G.gpn (G.c h) (G.c cu.c2) (G.c g1879) (G.c f64) (G.d cu.c1)
        have f7171 : G.Pos u (G.R (G.R b)) y := G.gpn (G.c h) (G.c f927) (G.c g1879) (G.d cu.c3) (G.d cu.c1)
        have f7179 : G.Pos u (G.R (G.R d)) y := G.gpn (G.c h) (G.c f1286) (G.c g1879) rud.u2 (G.d cu.c1)
        have f7181 : G.Pos u (G.R (G.R e)) y := G.gpn (G.c h) f1442 (G.c g1879) rue.u2 (G.d cu.c1)
        have f7183 : G.Pos u (G.R (G.R f)) y := G.gpn (G.c h) (G.c f1423) (G.c g1879) ruf.u2 (G.d cu.c1)
        have f7188 : G.Pos y b (G.R (G.R b)) := G.gpq tb.t0 (G.d f7171) tb.t2 (G.d h) tu.t0
        have f7196 : G.Pos y b (G.R (G.R d)) := G.gpq tb.t0 (G.d f7179) td.t2 (G.d h) tu.t0
        have f7198 : G.Pos y b (G.R (G.R e)) := G.gpq tb.t0 (G.d f7181) te.t2 (G.d h) tu.t0
        have f7244 : G.Pos y a (G.R (G.R d)) := G.gpp (G.d g1879) (G.c f1895) (G.d h1876) (G.d f7179) (G.d f7168)
        have f7245 : G.Pos y a (G.R (G.R e)) := G.gpp (G.d g1879) (G.c f1898) (G.d h1876) (G.d f7181) (G.d f7168)
        have f7246 : G.Pos y a (G.R (G.R f)) := G.gpp (G.d g1879) (G.c f1904) (G.d h1876) (G.d f7183) (G.d f7168)
        have f7263 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.c f7171) f1204 (G.d f7188) f1536 (G.c cu.c3)
        have f7264 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.c f7171) f1345 (G.d f7188) f1632 (G.c cu.c3)
        have f7265 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f7171) f1436 (G.d f7188) f1712 (G.c cu.c3)
        have f7266 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f7171) tb.t2 (G.d g1879) tu.t0
        have f7307 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpn (G.d f7196) (G.d f1566) (G.c f7179) f1723 (G.d rud.u2)
        have f7308 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpn (G.d f7196) (G.d f1621) (G.c f7179) (G.c f1807) (G.d rud.u2)
        have f7333 : G.Pos (G.R (G.R e)) (G.R (G.R f)) y := G.gpn (G.d f7198) (G.d f1654) (G.c f7181) (G.c f1835) (G.d rue.u2)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1286, (G.d f1442), f1423, f927, g1879, (G.c f1718), (G.d f1800), (G.c f1099), (G.c f7244), (G.d f1774), (G.c f1331), (G.c f7245), (G.c f1429), (G.c f7246), (G.c f7266), (G.c f1566), (G.c f1621), (G.c f1536), f7179, (G.c f1654), (G.c f1632), f7181, (G.c f1712), f7183, f7171, (G.d f1776), (G.c f1722), f7307, (G.c f1817), f7308, (G.d f7263), (G.c f1847), f7333, (G.d f7264), (G.d f7265)⟩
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
        have f6713 : G.Pos b (G.R a) y := G.gpp (G.d f65) (G.d f1913) (G.c hab.t1) h (G.c cv.c1)
        have f6716 : G.Pos b (G.R (G.R b)) y := G.gpp cv.c3 (G.d f1913) (G.d f912) h (G.c cv.c1)
        have f6730 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c rvf.u2) (G.d f1913) f86 h (G.c cv.c1)
        have f6735 : G.Pos v (G.R (G.R b)) y := G.gpn (G.c h) (G.c f929) (G.c g1882) (G.d cv.c3) (G.d cv.c1)
        have f6787 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f64 (G.c f6713) (G.d cu.c2) (G.d hab.t1)
        have f6794 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f6730) (G.d f6713)
        have f6795 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f6787) (G.d f6730) (G.d f6713)
        have f6811 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6735) f1436 (G.c f6716) f1850 (G.c cv.c3)
        have f6812 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f6716) tb.t2 f1913 tb.t0
        have f6813 : G.Pos y u (G.R (G.R b)) := G.gpq tu.t0 (G.d f6716) tb.t2 (G.c g1906) tb.t0
        have f6877 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpp (G.d f6794) f1807 (G.c f6730) (G.c f1800) (G.c f86)
        have f6878 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpp (G.d f6794) f1835 (G.c f6730) (G.c f1774) (G.c f86)
        have f6917 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp (G.d f6812) f1787 (G.c f6735) f1099 (G.d f929)
        have f6918 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp (G.d f6812) f1823 (G.c f6735) f1331 (G.d f929)
        have f7118 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1267) (G.c f6813) (G.d f6787) (G.c f1536) f1058
        have f7119 : G.Pos u (G.R (G.R e)) y := G.gpq f1361 (G.c f6813) (G.d f6787) (G.c f1632) f1058
        have f7120 : G.Pos y a (G.R (G.R d)) := G.gpp (G.d g1879) (G.c f1895) (G.d h1876) (G.d f7118) (G.c f6787)
        have f7121 : G.Pos y a (G.R (G.R e)) := G.gpp (G.d g1879) (G.c f1898) (G.d h1876) (G.d f7119) (G.c f6787)
        have f7141 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.d f1776) (G.d f7120) (G.d f1718) (G.d f6877) f1800
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1286, (G.d f1442), f1423, f927, g1879, (G.c f1718), (G.d f1800), (G.c f1099), (G.c f7120), (G.d f1774), (G.c f1331), (G.c f7121), (G.c f1429), (G.c f6794), (G.c f6812), (G.c f1566), (G.c f1621), (G.c f1536), f7118, (G.c f1654), (G.c f1632), f7119, (G.c f1712), (G.c f6795), (G.c f6813), (G.d f1776), (G.c f1722), f7141, (G.c f1817), (G.d f6877), (G.d f6917), (G.c f1847), (G.d f6878), (G.d f6918), (G.d f6811)⟩
      · exact h
    have f1928 : G.Pos (G.R b) (G.R y) (G.R v) := G.rotP rfl rfl rfl g1927
    have f1929 : G.Pos b y (G.R (G.R d)) := G.gpp g1927 f259 (G.d f1913) (G.c f1788) (G.c cv.c1)
    have f1930 : G.Pos b y (G.R (G.R e)) := G.gpp g1927 f92 (G.d f1913) (G.c f1824) (G.c cv.c1)
    have f1933 : G.Pos v y (G.R (G.R e)) := G.gpn (G.d f1824) (G.c g1882) (G.c lev.u2) (G.d g1927) (G.d cv.c1)
    have f1934 : G.Pos v f y := G.gpm (G.d g1927) (G.d lvf.u0) rvf.u0 (G.c g1882) (G.d cv.c1)
    have f1935 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R v)) := G.rotP rfl rfl rfl f1928
    have f1936 : G.Pos (G.R b) (G.R y) d := G.gpp f1928 (G.c f61) (G.d f1920) (G.c rdv.v1) (G.c f95)
    have f1950 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R d) := G.gpp f1935 (G.d f569) (G.d f1926) (G.c f539) f918
    have f1966 : G.Pos (G.R d) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f477 (G.d g1894) (G.d f1950) f1374 (G.d f1208)
    have f1967 : G.Pos (G.R d) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f655 (G.d g1894) (G.d f1950) f1373 (G.d f1208)
    have g1972 : G.Pos b y w := by
      rcases G.gp mb mw my (Dis.n00 disbw) (Dis.n00 disby) (Dis.n00 diswy) with h | h
      · exfalso
        have f6249 : G.Pos b (G.R a) y := G.gpp (G.d f66) (G.d f1913) (G.c hab.t1) h (G.c cw.c1)
        have f6252 : G.Pos b (G.R (G.R b)) y := G.gpp cw.c3 (G.d f1913) (G.d f912) h (G.c cw.c1)
        have f6265 : G.Pos b (G.R (G.R f)) y := G.gpp (G.c rwf.u2) (G.d f1913) f86 h (G.c cw.c1)
        have f6270 : G.Pos w (G.R (G.R b)) y := G.gpn (G.c h) (G.c f930) (G.c g1891) (G.d cw.c3) (G.d cw.c1)
        have f6321 : G.Pos (G.R a) y u := G.gpp (G.c h1876) f64 (G.c f6249) (G.d cu.c2) (G.d hab.t1)
        have f6331 : G.Pos y a (G.R (G.R f)) := G.gpp f1913 (G.c f1904) (G.d h1876) (G.d f6265) (G.d f6249)
        have f6332 : G.Pos y u (G.R (G.R f)) := G.gpp (G.c g1906) (G.c f1904) (G.c f6321) (G.d f6265) (G.d f6249)
        have f6336 : G.Pos y (G.R (G.R d)) (G.R (G.R f)) := G.gpp (G.c f1929) (G.c f1904) (G.c f1895) (G.d f6265) (G.d f6249)
        have f6337 : G.Pos y (G.R (G.R e)) (G.R (G.R f)) := G.gpp (G.c f1930) (G.c f1904) (G.c f1898) (G.d f6265) (G.d f6249)
        have f6355 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp (G.c f6270) f1436 (G.c f6252) f1851 (G.c cw.c3)
        have f6356 : G.Pos y a (G.R (G.R b)) := G.gpq ta.t0 (G.d f6252) tb.t2 f1913 tb.t0
        have f6357 : G.Pos y u (G.R (G.R b)) := G.gpq tu.t0 (G.d f6252) tb.t2 (G.c g1906) tb.t0
        have f6359 : G.Pos y (G.R (G.R d)) (G.R (G.R b)) := G.gpq td.t2 (G.d f6252) tb.t2 (G.c f1929) tb.t0
        have f6360 : G.Pos y (G.R (G.R e)) (G.R (G.R b)) := G.gpq te.t2 (G.d f6252) tb.t2 (G.c f1930) tb.t0
        have f6666 : G.Pos u (G.R (G.R d)) y := G.gpq (G.d f1267) (G.c f6357) (G.d f6321) (G.c f1536) f1058
        have f6667 : G.Pos u (G.R (G.R e)) y := G.gpq f1361 (G.c f6357) (G.d f6321) (G.c f1632) f1058
        have f6668 : G.Pos y a (G.R (G.R d)) := G.gpp (G.d g1879) (G.c f1895) (G.d h1876) (G.d f6666) (G.c f6321)
        have f6669 : G.Pos y a (G.R (G.R e)) := G.gpp (G.d g1879) (G.c f1898) (G.d h1876) (G.d f6667) (G.c f6321)
        have f6675 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpp (G.d f1776) (G.d f6668) (G.d f1718) (G.c f6336) f1800
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1286, (G.d f1442), f1423, f927, g1879, (G.c f1718), (G.d f1800), (G.c f1099), (G.c f6668), (G.d f1774), (G.c f1331), (G.c f6669), (G.c f1429), (G.c f6331), (G.c f6356), (G.c f1566), (G.c f1621), (G.c f1536), f6666, (G.c f1654), (G.c f1632), f6667, (G.c f1712), (G.c f6332), (G.c f6357), (G.d f1776), (G.c f1722), f6675, (G.c f1817), (G.c f6336), (G.c f6359), (G.c f1847), (G.c f6337), (G.c f6360), (G.d f6355)⟩
      · exact h
    have f1974 : G.Pos w f y := G.gpm (G.d g1972) (G.d lwf.u0) rwf.u0 (G.c g1891) (G.d cw.c1)
    have g1978 : G.Pos b (G.R d) (G.R y) := by
      rcases G.gp mb (G.memR md) (G.memR my) (Dis.n01 disbd) (Dis.n01 disby) (Dis.n11 disdy) with h | h
      · exact h
      · exfalso
        have f5676 : G.Pos (G.R b) (G.R (G.R y)) (G.R (G.R d)) := G.rotP rfl rfl rfl h
        have f5677 : G.Pos (G.R d) a (G.R y) := G.gpp (G.c f90) (G.c f1887) (G.c f189) (G.d h) (G.d f119)
        have f5679 : G.Pos (G.R d) v (G.R y) := G.gpq (G.d ldv.u1) (G.d h) f5677 (G.d f976) (G.c f90)
        have f5681 : G.Pos (G.R d) b (G.R (G.R y)) := G.gpq (G.c f90) (G.d f827) (G.d g1894) (G.d h) f5677
        have f5695 : G.Pos (G.R d) y b := G.gpn f5681 (G.d td.t1) (G.d h) (G.d f1869) (G.d f827)
        have f5705 : G.Pos (G.R (G.R b)) y d := G.rotP rfl (G.cube y).symm (G.cube d).symm f5676
        have f5706 : G.Pos (G.R (G.R d)) a (G.R (G.R y)) := G.gpp (G.d f1251) (G.c f1889) (G.c f1247) (G.d f5676) (G.d f910)
        have f5708 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R b)) := G.gpm f1539 f5706 (G.d f5676) (G.d f1099) (G.d f1251)
        have f5709 : G.Pos (G.R (G.R d)) u (G.R (G.R y)) := G.gpq (G.d f1286) (G.d f5676) f5706 (G.c f1347) (G.d f1251)
        have f5719 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R e)) := G.gpm (G.c f1724) f5706 (G.d f5676) (G.d f1718) (G.d f1251)
        have f5721 : G.Pos (G.R (G.R d)) (G.R (G.R y)) (G.R (G.R f)) := G.gpm (G.c f1780) f5706 (G.d f5676) f1800 (G.d f1251)
        have f5726 : G.Pos (G.R (G.R y)) (G.R (G.R b)) (G.R b) := G.gpq f1855 (G.c f5676) f1857 (G.c f5708) f1867
        have f5736 : G.Pos a (G.R d) y := G.gpm (G.d f1853) (G.c f5677) g1894 (G.d ta.t0) (G.d f814)
        have f5739 : G.Pos (G.R d) y v := G.gpp (G.c f5736) f5679 (G.d td.t1) (G.d ldv.u1) f5677
        have f5816 : G.Pos (G.R d) y (G.R (G.R b)) := G.gpn (G.d f1950) f5695 f1155 (G.d f1869) f5681
        have f5820 : G.Pos (G.R d) y (G.R (G.R e)) := G.gpn f1966 f5695 f1413 (G.d f1869) f5681
        have f5821 : G.Pos (G.R d) y (G.R (G.R f)) := G.gpn f1967 f5695 f1156 (G.d f1869) f5681
        have f5978 : G.Pos (G.R (G.R b)) y a := G.gpn f1208 f5705 (G.d f931) (G.d f5816) (G.c f495)
        have f5979 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f5978 (G.d f1548) f5705 f1099 (G.d f931)
        have f5981 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f5978 f1729 f5705 f1331 (G.d f931)
        have f5983 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.gpp f5978 f1758 f5705 f1429 (G.d f931)
        have f5987 : G.Pos (G.R (G.R b)) y u := G.gpn f1209 f5705 (G.d f1067) (G.d f5816) (G.c f495)
        have f5989 : G.Pos (G.R (G.R b)) y v := G.gpn (G.c f541) f5705 (G.d f975) (G.d f5816) (G.c f495)
        have f6011 : G.Pos (G.R (G.R d)) y a := G.gpm (G.d f1099) (G.d f1867) (G.d f5979) f5706 f5708
        have f6014 : G.Pos (G.R (G.R y)) (G.R (G.R b)) a := G.gpq f1926 (G.d f5706) (G.d f1878) (G.c f5708) (G.d f1889)
        have f6017 : G.Pos (G.R (G.R y)) (G.R (G.R e)) a := G.gpq (G.d f1890) (G.d f5706) (G.d f1878) (G.c f5719) (G.d f1889)
        have f6018 : G.Pos (G.R (G.R y)) (G.R (G.R f)) a := G.gpq (G.d f1902) (G.d f5706) (G.d f1878) (G.c f5721) (G.d f1889)
        have f6034 : G.Pos (G.R (G.R b)) u (G.R (G.R y)) := G.gpq (G.d f927) (G.d f5708) (G.c f6014) f1536 f1099
        have f6035 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R y)) := G.gpq (G.d f1543) (G.c f5726) (G.d f5708) (G.c f839) (G.d f1539)
        have f6037 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R y)) := G.gpq f1722 f6035 (G.d f5708) f1728 (G.d f1543)
        have f6039 : G.Pos (G.R (G.R b)) (G.R (G.R f)) (G.R (G.R y)) := G.gpq f1817 f6035 (G.d f5708) f1768 (G.d f1543)
        have f6045 : G.Pos (G.R (G.R d)) y u := G.gpm (G.d f1536) (G.d f1867) (G.d f5979) f5709 f5708
        have f6048 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpq f5719 (G.d f5979) (G.d f1867) (G.c f1722) f5708
        have f6049 : G.Pos (G.R (G.R d)) (G.R (G.R f)) y := G.gpq f5721 (G.d f5979) (G.d f1867) (G.c f1817) f5708
        have f6052 : G.Pos (G.R (G.R y)) (G.R (G.R e)) u := G.gpq (G.d f6037) (G.d f5709) (G.d f6034) (G.c f5719) (G.c f5708)
        have f6053 : G.Pos (G.R (G.R y)) (G.R (G.R f)) u := G.gpq (G.d f6039) (G.d f5709) (G.d f6034) (G.c f5721) (G.c f5708)
        have f6117 : G.Pos (G.R (G.R e)) y a := G.gpn (G.c f6017) (G.c f6048) f1718 (G.d f1870) (G.d f5719)
        have f6120 : G.Pos (G.R (G.R e)) y u := G.gpn (G.c f6052) (G.c f6048) f1566 (G.d f1870) (G.d f5719)
        have f6125 : G.Pos (G.R (G.R f)) y a := G.gpn (G.c f6018) (G.c f6049) (G.c f1800) (G.d f1873) (G.d f5721)
        have f6127 : G.Pos (G.R (G.R f)) y u := G.gpn (G.c f6053) (G.c f6049) f1621 (G.d f1873) (G.d f5721)
        have f6179 : G.Pos v (G.R (G.R f)) y := G.gpq (G.d f605) (G.d f5989) (G.d f5739) (G.c f1850) (G.d f541)
        have f6182 : G.Pos y (G.R (G.R e)) (G.R (G.R f)) := G.gpp (G.c f1933) (G.c f5821) (G.c f5820) (G.d f6179) (G.c f5739)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1286, (G.d f1442), f1423, f927, g1879, (G.c f1718), (G.d f1800), (G.c f1099), (G.d f6011), (G.d f1774), (G.c f1331), (G.d f6117), (G.c f1429), (G.d f6125), (G.d f5978), (G.c f1566), (G.c f1621), (G.c f1536), (G.d f6045), (G.c f1654), (G.c f1632), (G.d f6120), (G.c f1712), (G.d f6127), (G.d f5987), (G.d f1776), (G.c f1722), f6048, (G.c f1817), f6049, (G.d f5979), (G.c f1847), (G.c f6182), (G.d f5981), (G.d f5983)⟩
    have f1979 : G.Pos (G.R b) (G.R (G.R d)) (G.R (G.R y)) := G.rotP rfl rfl rfl g1978
    have f1981 : G.Pos (G.R (G.R b)) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm f1979
    have g1990 : G.Pos b f (G.R y) := by
      rcases G.gp mb mf (G.memR my) (Dis.n00 disbf) (Dis.n01 disby) (Dis.n01 disfy) with h | h
      · exact h
      · exfalso
        have f5233 : G.Pos (G.R b) (G.R (G.R y)) (G.R f) := G.rotP rfl rfl rfl h
        have f5234 : G.Pos b a (G.R y) := G.gpm g1978 f58 f90 h (G.d f647)
        have f5237 : G.Pos b (G.R y) (G.R a) := G.gpn f119 h cf.d1 g1978 (G.d f647)
        have f5238 : G.Pos b (G.R (G.R a)) (G.R y) := G.gpm g1978 f142 (G.d f256) h (G.d f647)
        have f5239 : G.Pos b (G.R (G.R d)) (G.R y) := G.gpm f5238 (G.d f1342) (G.d f1270) h f142
        have f5240 : G.Pos b (G.R (G.R e)) (G.R y) := G.gpm f5238 (G.d f1432) (G.d f1355) h f142
        have f5243 : G.Pos b u (G.R y) := G.gpm g1978 (G.c ruf.u0) (G.c rud.u1) h (G.d f647)
        have f5244 : G.Pos b (G.R y) (G.R u) := G.gpn rud.v1 h ruf.v0 g1978 (G.d f647)
        have f5253 : G.Pos f a (G.R y) := G.gpq (G.c f1130) (G.d h) (G.d f1905) (G.c f58) (G.c f142)
        have f5270 : G.Pos (G.R (G.R b)) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl f5233
        have f5313 : G.Pos (G.R y) (G.R a) a := G.gpp (G.c f5237) (G.c ta.t0) (G.c ta.t1) (G.d f5234) (G.c tb.t0)
        have f5314 : G.Pos (G.R y) (G.R u) a := G.gpp (G.c f5244) (G.c ta.t0) (G.c tu.t1) (G.d f5234) (G.c tb.t0)
        have f5365 : G.Pos (G.R a) u (G.R y) := G.gpq (G.d cu.c2) (G.d f5237) (G.c f5313) f64 (G.d hab.t1)
        have f5373 : G.Pos (G.R a) (G.R (G.R d)) (G.R y) := G.gpq (G.d f1248) (G.d f5237) f1877 (G.c f260) f81
        have f5374 : G.Pos (G.R a) (G.R (G.R e)) (G.R y) := G.gpq (G.d f1352) (G.d f5237) f1877 (G.c f121) f81
        have f5380 : G.Pos (G.R y) (G.R u) u := G.gpq (G.d f1880) (G.d f5243) (G.d f5365) (G.c f5244) (G.c f5237)
        have f5387 : G.Pos (G.R y) (G.R u) (G.R (G.R d)) := G.gpq (G.d f1880) (G.d f5239) (G.d f5373) (G.c f5244) (G.c f5237)
        have f5388 : G.Pos (G.R y) (G.R u) (G.R (G.R e)) := G.gpq (G.d f1880) (G.d f5240) (G.d f5374) (G.c f5244) (G.c f5237)
        have f5402 : G.Pos (G.R (G.R d)) (G.R u) y := G.gpm (G.d f1929) (G.d f5387) (G.d rud.v2) (G.d td.t2) (G.c f5239)
        have f5407 : G.Pos (G.R (G.R e)) (G.R u) y := G.gpm (G.d f1930) (G.d f5388) (G.d rue.v2) (G.d te.t2) (G.c f5240)
        have f5414 : G.Pos u (G.R u) y := G.gpm (G.d g1906) (G.d f5380) (G.d f126) (G.d tu.t0) (G.c f5243)
        have f5439 : G.Pos a (G.R u) y := G.gpm g1900 (G.d f5314) luf.u1 (G.d ta.t0) (G.c f5253)
        have f5442 : G.Pos (G.R (G.R b)) y a := G.gpn (G.d f931) f5270 f1429 f1981 f1758
        have f5443 : G.Pos (G.R (G.R b)) y (G.R (G.R d)) := G.gpp f5442 f1817 f5270 f1099 f1429
        have f5444 : G.Pos (G.R (G.R b)) y (G.R (G.R e)) := G.gpp f5442 f1847 f5270 f1331 f1429
        have f5452 : G.Pos (G.R (G.R b)) y u := G.gpn (G.d f1067) f5270 f1712 f1981 f1758
        have f5461 : G.Pos (G.R (G.R f)) y a := G.gpm (G.d f1429) (G.d f1904) (G.d f5270) (G.d f1377) (G.c f1768)
        have f5462 : G.Pos (G.R (G.R f)) y u := G.gpq (G.d f5270) (G.d f1423) (G.d f1712) f5461 (G.d f1429)
        have f5465 : G.Pos (G.R (G.R f)) y (G.R (G.R d)) := G.gpq (G.d f5270) (G.c f1800) (G.d f1817) f5461 (G.d f1429)
        have f5466 : G.Pos (G.R (G.R f)) y (G.R (G.R e)) := G.gpq (G.d f5270) (G.c f1774) (G.d f1847) f5461 (G.d f1429)
        have f5594 : G.Pos (G.R (G.R d)) y a := G.gpm (G.d f1099) f5402 (G.d f5443) (G.d f1252) f1545
        have f5601 : G.Pos (G.R (G.R d)) y u := G.gpm (G.d f1536) f5402 (G.d f5443) (G.d f1349) f1545
        have f5604 : G.Pos (G.R (G.R d)) (G.R (G.R e)) y := G.gpq (G.c f1739) (G.d f5443) f5402 (G.c f1722) f1545
        have f5605 : G.Pos y a (G.R (G.R e)) := G.gpp (G.c f5594) (G.d f5407) (G.d f5439) (G.d f5604) (G.d f5402)
        have f5606 : G.Pos y u (G.R (G.R e)) := G.gpp (G.c f5601) (G.d f5407) (G.d f5414) (G.d f5604) (G.d f5402)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) my
          ⟨f1286, (G.d f1442), f1423, f927, g1879, (G.c f1718), (G.d f1800), (G.c f1099), (G.d f5594), (G.d f1774), (G.c f1331), (G.c f5605), (G.c f1429), (G.d f5461), (G.d f5442), (G.c f1566), (G.c f1621), (G.c f1536), (G.d f5601), (G.c f1654), (G.c f1632), (G.c f5606), (G.c f1712), (G.d f5462), (G.d f5452), (G.d f1776), (G.c f1722), f5604, (G.c f1817), (G.d f5465), (G.d f5443), (G.c f1847), (G.d f5466), (G.d f5444), (G.d f5270)⟩
    have f1991 : G.Pos (G.R b) (G.R f) (G.R (G.R y)) := G.rotP rfl rfl rfl g1990
    have f1992 : G.Pos b (G.R b) (G.R y) := G.gpq cf.d2 g1978 g1990 (G.d f882) (G.d f647)
    have f1996 : G.Pos (G.R y) b (G.R (G.R a)) := G.gpp (G.d g1990) (G.c ta.t2) (G.c tb.t0) (G.c f1905) (G.c tf.t0)
    have f1997 : G.Pos (G.R (G.R b)) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm f1991
    have f2002 : G.Pos (G.R (G.R y)) (G.R b) a := G.gpq f1857 (G.c g1903) f1853 (G.d f1991) f1875
    have f2003 : G.Pos (G.R (G.R b)) b y := G.gpq f1436 f1981 f1997 (G.d f936) f1758
    have f2007 : G.Pos y (G.R (G.R b)) (G.R a) := G.gpq tb.t2 (G.c f1904) ta.t1 (G.d f1997) tf.t2
    have g2008 : G.Pos b (G.R (G.R y)) f := by
      rcases G.gp mb mf (G.memR (G.memR my)) (Dis.n00 disbf) (Dis.n02 disby) (Dis.n02 disfy) with h | h
      · exfalso
        have f4757 : G.Pos b y f := G.gpn h (G.d tb.t0) g1990 (G.d f1856) (G.d f817)
        have f4758 : G.Pos f a (G.R (G.R y)) := G.gpn (G.d f1874) (G.c f58) (G.c h) (G.c g1900) (G.d f4757)
        have f4763 : G.Pos f u (G.R (G.R y)) := G.gpn (G.d f1874) (G.d ruf.u0) (G.c h) (G.c f1912) (G.d f4757)
        have f4764 : G.Pos f v (G.R (G.R y)) := G.gpn (G.d f1874) (G.d rvf.u0) (G.c h) (G.c f1934) (G.d f4757)
        have f4765 : G.Pos f w (G.R (G.R y)) := G.gpn (G.d f1874) (G.d rwf.u0) (G.c h) (G.c f1974) (G.d f4757)
        have f4772 : G.Pos (G.R (G.R y)) b a := G.gpq f1856 (G.d f4758) f1853 (G.d h) f1874
        have f4774 : G.Pos (G.R (G.R y)) b u := G.gpq f1856 (G.d f4763) f1859 (G.d h) f1874
        have f4775 : G.Pos (G.R (G.R y)) b v := G.gpq f1856 (G.d f4764) f1862 (G.d h) f1874
        have f4776 : G.Pos (G.R (G.R y)) b w := G.gpq f1856 (G.d f4765) f1865 (G.d h) f1874
        have f4878 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f4758) (G.d f161) (G.c f1878) cf.d3 f1130
        have f4879 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f4758) cu.c2 f4878 luf.u0 cf.d3
        have f4880 : G.Pos a (G.R (G.R y)) v := G.gpp (G.c f4758) cv.c2 f4878 lvf.u0 cf.d3
        have f4881 : G.Pos a (G.R (G.R y)) w := G.gpp (G.c f4758) cw.c2 f4878 lwf.u0 cf.d3
        have f4900 : G.Pos u (G.R (G.R y)) v := G.gpq (G.d f4879) buvf.u0 (G.d luv.u0) (G.c f4763) (G.d luf.u0)
        have f4901 : G.Pos u (G.R (G.R y)) w := G.gpq (G.d f4879) buwf.u0 (G.d luw.u0) (G.c f4763) (G.d luf.u0)
        have f4904 : G.Pos v (G.R (G.R y)) w := G.gpq (G.d f4880) bvwf.u0 (G.d lvw.u0) (G.c f4764) (G.d lvf.u0)
        exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
          ⟨(G.d f4772), (G.c f4758), f4881, f4880, f4879, (G.d f58), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d h), f4776, f4775, f4774, (G.d f4765), (G.d f4764), (G.d f4763), (G.c f4904), (G.c f4901), (G.c f4900), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f2009 : G.Pos (G.R b) y (G.R f) := G.rotP rfl (G.cube y).symm rfl g2008
    have f2010 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl f2009
    have g2011 : G.Pos b (G.R (G.R y)) (G.R f) := by
      rcases G.gp mb (G.memR mf) (G.memR (G.memR my)) (Dis.n01 disbf) (Dis.n02 disby) (Dis.n12 disfy) with h | h
      · exfalso
        have f4194 : G.Pos (G.R b) (G.R (G.R f)) y := G.rotP rfl rfl (G.cube y).symm h
        have f4195 : G.Pos b a (G.R (G.R y)) := G.gpm h f58 f85 g2008 (G.d f875)
        have f4229 : G.Pos (G.R (G.R b)) f (G.R y) := G.rotP rfl (G.cube f).symm rfl f4194
        have f4230 : G.Pos (G.R b) a y := G.gpm f4194 (G.d f1042) (G.c f1378) f2009 f1818
        have f4231 : G.Pos (G.R b) (G.R a) y := G.gpm f4194 f656 f658 f2009 f1818
        have f4232 : G.Pos (G.R b) (G.R y) (G.R (G.R f)) := G.gpn f4194 (G.d f1920) f658 (G.d tb.t1) f4231
        have f4235 : G.Pos (G.R b) u y := G.gpm f4194 (G.d f1043) (G.c f1416) f2009 f1818
        have f4246 : G.Pos (G.R b) (G.R (G.R d)) y := G.gpm f4194 (G.d f1622) (G.d f1780) f2009 f1818
        have f4249 : G.Pos (G.R b) (G.R (G.R e)) y := G.gpm f4194 (G.d f1659) (G.d f1836) f2009 f1818
        have f4251 : G.Pos (G.R (G.R f)) a y := G.gpp (G.d f1377) (G.c f4194) (G.d f1378) (G.d f1904) (G.c f658)
        have f4259 : G.Pos (G.R (G.R f)) u y := G.gpp (G.c f1383) (G.c f4194) (G.d f1416) (G.d f1904) (G.c f658)
        have f4262 : G.Pos (G.R (G.R f)) (G.R (G.R d)) y := G.gpp f1779 (G.c f4194) f1780 (G.d f1904) (G.c f658)
        have f4264 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpp (G.c f4195) (G.d f161) (G.c f1878) hab.t1 f1128
        have f4265 : G.Pos a (G.R (G.R y)) u := G.gpp (G.c f4195) cu.c2 f4264 cu.c1 hab.t1
        have f4268 : G.Pos a (G.R (G.R y)) d := G.gpp (G.c f4195) cd.d3 f4264 f56 hab.t1
        have f4531 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpn (G.d f933) f2010 f1429 f4229 f1819
        have f4535 : G.Pos (G.R (G.R b)) (G.R y) u := G.gpn (G.d f1184) f2010 f1712 f4229 f1819
        have f4546 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn (G.d f1551) f2010 f1817 f4229 f1819
        have f4549 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn f1731 f2010 f1847 f4229 f1819
        have f4551 : G.Pos f (G.R y) a := G.gpq (G.d f1905) (G.c f933) (G.c f1130) (G.c f4229) (G.d f1170)
        have f4557 : G.Pos f (G.R y) (G.R (G.R f)) := G.gpp (G.c f4229) f1450 f4551 (G.d f1819) (G.c f933)
        have f4564 : G.Pos a y (G.R (G.R b)) := G.gpq h1876 (G.c f915) f992 (G.c f4230) (G.d f60)
        have f4565 : G.Pos a y (G.R (G.R d)) := G.gpq h1876 f1251 f1250 (G.c f4230) (G.d f60)
        have f4566 : G.Pos a y (G.R (G.R e)) := G.gpq h1876 f1469 f1468 (G.c f4230) (G.d f60)
        have f4567 : G.Pos a (G.R b) (G.R y) := G.gpq (G.c f4230) (G.d f4531) (G.d ta.t0) (G.c f915) f4564
        have f4570 : G.Pos y (G.R (G.R d)) u := G.gpq (G.d f4246) (G.d g1879) (G.d f4235) (G.c f4565) (G.d f4230)
        have f4571 : G.Pos y (G.R (G.R e)) u := G.gpq (G.d f4249) (G.d g1879) (G.d f4235) (G.c f4566) (G.d f4230)
        have f4579 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpm (G.d f1429) (G.d f4232) (G.d f2010) (G.d f1378) f1713
        have f4587 : G.Pos (G.R (G.R f)) (G.R y) u := G.gpm (G.d f1712) (G.d f4232) (G.d f2010) (G.d f1416) f1713
        have f4590 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpm (G.d f1817) (G.d f4232) (G.d f2010) f1780 f1713
        have f4591 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpm (G.d f1847) (G.d f4232) (G.d f2010) f1836 f1713
        have f4595 : G.Pos (G.R (G.R f)) d (G.R y) := G.gpq (G.d f1245) (G.d f4232) (G.d f4557) (G.d rdf.v2) (G.c f1243)
        have f4601 : G.Pos (G.R y) a d := G.gpp (G.c f4579) (G.c f1936) (G.d f4567) (G.d f4595) (G.c f4232)
        have f4661 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpq (G.d f1895) (G.c f1724) (G.c f1736) (G.c f4246) (G.d f533)
        have f4671 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq f4565 (G.d f4579) (G.d ta.t0) (G.d f1800) (G.c f4251)
        have f4673 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq f4566 (G.d f4579) (G.d ta.t0) (G.d f1774) (G.c f4251)
        have f4680 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq (G.d f4570) (G.d f4587) (G.d tu.t0) (G.c f1621) (G.c f4259)
        have f4682 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq (G.d f4571) (G.d f4587) (G.d tu.t0) (G.c f1654) (G.c f4259)
        have f4701 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpq f4661 (G.d f4590) (G.d td.t2) (G.d f1776) (G.c f4262)
        have f4712 : G.Pos a u (G.R y) := G.gpm (G.c f4601) f4265 lud.u0 (G.d f814) f4268
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1286, (G.d f1442), f1423, f927, f4712, (G.c f1718), (G.d f1800), (G.c f1099), f4671, (G.d f1774), (G.c f1331), f4673, (G.c f1429), (G.d f4579), (G.d f4531), (G.c f1566), (G.c f1621), (G.c f1536), f4680, (G.c f1654), (G.c f1632), f4682, (G.c f1712), (G.d f4587), (G.d f4535), (G.d f1776), (G.c f1722), f4701, (G.c f1817), (G.d f4590), (G.d f4546), (G.c f1847), (G.d f4591), (G.d f4549), (G.d f2010)⟩
      · exact h
    have f2012 : G.Pos (G.R b) y (G.R (G.R f)) := G.rotP rfl (G.cube y).symm rfl g2011
    have f2013 : G.Pos b (G.R (G.R y)) (G.R b) := G.gpp g2008 (G.d f884) g2011 cf.d2 (G.d f875)
    have f2017 : G.Pos (G.R (G.R b)) (G.R y) f := G.rotP rfl rfl (G.cube f).symm f2012
    have f2018 : G.Pos (G.R b) y (G.R (G.R b)) := G.gpp f2009 (G.c f1713) f2012 f205 f1818
    have f2023 : G.Pos (G.R b) v (G.R (G.R y)) := G.gpq (G.d f72) (G.d f2013) (G.c f2002) (G.c f895) (G.c f14)
    have f2026 : G.Pos (G.R (G.R b)) (G.R y) b := G.gpp f2010 (G.d f964) f2017 f1436 f1819
    have f2030 : G.Pos (G.R (G.R b)) (G.R u) y := G.gpq (G.d f898) (G.d f2018) (G.c f2007) (G.c f841) (G.c f839)
    have f2035 : G.Pos b (G.R (G.R v)) (G.R y) := G.gpq (G.c f1140) (G.d f2026) (G.c f1996) (G.c f1215) (G.d f1166)
    have g2038 : G.Pos b (G.R (G.R f)) (G.R y) := by
      rcases G.gp mb (G.memR (G.memR mf)) (G.memR my) (Dis.n02 disbf) (Dis.n01 disby) (Dis.n21 disfy) with h | h
      · exact h
      · exfalso
        have f3644 : G.Pos b (G.R y) a := G.gpq (G.c f1996) f86 (G.c f1128) h (G.d f1505)
        have f3645 : G.Pos b (G.R y) u := G.gpp h (G.c cu.c1) f3644 (G.c ruf.u2) f86
        have f3648 : G.Pos b (G.R y) (G.R (G.R d)) := G.gpp h f259 f3644 (G.d f1807) f86
        have f3649 : G.Pos b (G.R y) (G.R (G.R e)) := G.gpp h f92 f3644 (G.d f1835) f86
        have f3657 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpm (G.d f1429) (G.d h) (G.d f2010) (G.c f86) (G.c f1436)
        have f3674 : G.Pos (G.R (G.R f)) (G.R y) u := G.gpm (G.d f1712) (G.d h) (G.d f2010) (G.d ruf.u2) (G.c f1436)
        have f3677 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpm (G.d f1817) (G.d h) (G.d f2010) f1807 (G.c f1436)
        have f3678 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpm (G.d f1847) (G.d h) (G.d f2010) f1835 (G.c f1436)
        have f3720 : G.Pos a u (G.R y) := G.gpq cu.c1 (G.d f3657) (G.d f3644) f1423 (G.d f86)
        have f3725 : G.Pos a (G.R (G.R v)) (G.R y) := G.gpq (G.d f87) (G.d f3657) (G.d f3644) (G.d f1686) (G.d f86)
        have f3731 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq (G.d f259) (G.d f3657) (G.d f3644) (G.d f1800) (G.d f86)
        have f3734 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq (G.d f92) (G.d f3657) (G.d f3644) (G.d f1774) (G.d f86)
        have f3757 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.c f3644) (G.c tb.t2) (G.c ta.t0) (G.c f2026) (G.c tb.t0)
        have f3761 : G.Pos (G.R y) u (G.R (G.R v)) := G.gpq (G.d f3720) (G.d f2035) (G.d f3725) (G.c f3645) (G.c f3644)
        have f3825 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq rud.u2 (G.c f3761) (G.d f3645) (G.c f1585) ruv.u2
        have f3826 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq rue.u2 (G.c f3761) (G.d f3645) (G.c f1640) ruv.u2
        have f3827 : G.Pos (G.R y) u (G.R (G.R b)) := G.gpq (G.d f3720) (G.c f2026) f3757 (G.c f3645) (G.c f3644)
        have f3830 : G.Pos (G.R y) (G.R (G.R d)) (G.R (G.R b)) := G.gpq (G.d f3825) (G.c f2026) f3827 (G.c f3648) (G.c f3645)
        have f3831 : G.Pos (G.R y) (G.R (G.R e)) (G.R (G.R b)) := G.gpq (G.d f3826) (G.c f2026) f3827 (G.c f3649) (G.c f3645)
        have f3837 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpq f1723 (G.c f3830) (G.d f3648) (G.c f1722) (G.c f1204)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1286, (G.d f1442), f1423, f927, f3720, (G.c f1718), (G.d f1800), (G.c f1099), f3731, (G.d f1774), (G.c f1331), f3734, (G.c f1429), (G.d f3657), (G.c f3757), (G.c f1566), (G.c f1621), (G.c f1536), f3825, (G.c f1654), (G.c f1632), f3826, (G.c f1712), (G.d f3674), (G.c f3827), (G.d f1776), (G.c f1722), f3837, (G.c f1817), (G.d f3677), (G.c f3830), (G.c f1847), (G.d f3678), (G.c f3831), (G.d f2010)⟩
    have f2039 : G.Pos (G.R b) f (G.R (G.R y)) := G.rotP rfl (G.cube f).symm rfl g2038
    have g2041 : G.Pos u (G.R u) y := by
      rcases G.gp mu (G.memR mu) my (rne01 nu) (Dis.n00 disuy) (Dis.n10 disuy) with h | h
      · exact h
      · exfalso
        have f3134 : G.Pos (G.R u) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl h
        have f3136 : G.Pos u y (G.R b) := G.gpp h (G.c f71) (G.c g1879) (G.d f227) (G.c f210)
        have f3137 : G.Pos u y (G.R (G.R b)) := G.gpp h (G.c f927) (G.c g1879) f1066 (G.c f210)
        have f3138 : G.Pos u y (G.R (G.R u)) := G.gpp h (G.c f998) (G.c g1879) (G.d f346) (G.c f210)
        have f3152 : G.Pos (G.R u) (G.R a) y := G.gpm (G.d h) (G.c f898) (G.c f191) (G.c f2030) (G.c f1066)
        have f3153 : G.Pos (G.R u) v y := G.gpq (G.d quv.t1) f3152 (G.d h) (G.d luv.v1) (G.c f191)
        have f3157 : G.Pos (G.R u) d y := G.gpq (G.d qud.t1) f3152 (G.d h) (G.d lud.v1) (G.c f191)
        have f3159 : G.Pos (G.R u) e y := G.gpq (G.d que.t1) f3152 (G.d h) (G.d lue.v1) (G.c f191)
        have f3161 : G.Pos (G.R u) f y := G.gpq (G.d quf.t1) f3152 (G.d h) (G.d luf.v1) (G.c f191)
        have f3164 : G.Pos (G.R u) b y := G.gpm (G.d h) (G.c f935) (G.c f126) (G.c f2030) (G.c f1066)
        have f3169 : G.Pos (G.R (G.R u)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f3134
        have f3216 : G.Pos (G.R b) (G.R a) y := G.gpm (G.d f3136) f839 (G.c f77) f2018 (G.c f1061)
        have f3217 : G.Pos (G.R b) v y := G.gpq (G.d f291) f3216 (G.d f3136) (G.c f78) (G.c f77)
        have f3223 : G.Pos (G.R b) f y := G.gpq (G.c f206) f3216 (G.d f3136) (G.c f63) (G.c f77)
        have f3225 : G.Pos (G.R b) b y := G.gpm (G.d f3136) f840 (G.c f894) f2018 (G.c f1061)
        have f3264 : G.Pos u (G.R (G.R b)) (G.R (G.R y)) := G.gpm (G.d f3169) f3137 (G.d f1490) (G.d f1859) f3138
        have f3269 : G.Pos u (G.R (G.R y)) d := G.gpn f1067 (G.d f1859) f1910 f3264 f3137
        have f3480 : G.Pos v y d := G.gpp (G.c f3153) (G.c ldv.u0) (G.c g1882) budv.v0 (G.c luv.u1)
        have f3481 : G.Pos v y e := G.gpp (G.c f3153) (G.c lev.u0) (G.c g1882) buev.v0 (G.c luv.u1)
        have f3482 : G.Pos v (G.R (G.R y)) (G.R u) := G.gpp (G.d f1862) (G.d f250) (G.c f2023) (G.c f3153) (G.c f3217)
        have f3483 : G.Pos y d b := G.gpq (G.d f3157) (G.c g1927) (G.d f3164) (G.c f3480) (G.d f3153)
        have f3484 : G.Pos y e b := G.gpq (G.d f3159) (G.c g1927) (G.d f3164) (G.c f3481) (G.d f3153)
        have f3487 : G.Pos y d f := G.gpq (G.d f3157) (G.d f1934) (G.d f3161) (G.c f3480) (G.d f3153)
        have f3488 : G.Pos y e f := G.gpq (G.d f3159) (G.d f1934) (G.d f3161) (G.c f3481) (G.d f3153)
        have f3498 : G.Pos (G.R u) d (G.R (G.R y)) := G.gpp (G.c budv.v0) (G.d f1860) f3157 (G.d f3482) f3153
        have f3499 : G.Pos d e y := G.gpn (G.c f1884) (G.d bude.v0) (G.c f3157) (G.d lde.u0) (G.c lud.u1)
        have f3502 : G.Pos (G.R u) e (G.R (G.R y)) := G.gpp (G.c buev.v0) (G.d f1860) f3159 (G.d f3482) f3153
        have f3505 : G.Pos f b y := G.gpn (G.c g1900) (G.d ruf.v0) (G.c f3161) (G.c f58) (G.c luf.u1)
        have f3506 : G.Pos f (G.R (G.R y)) (G.R u) := G.gpq (G.d g2008) (G.c f3161) (G.d ruf.v0) (G.d f1874) f3505
        have f3509 : G.Pos b (G.R (G.R y)) (G.R u) := G.gpp (G.d f1856) (G.c f94) f2013 (G.c f3164) (G.c f3225)
        have f3613 : G.Pos f (G.R (G.R y)) d := G.gpp (G.d f1874) (G.d rdf.v0) (G.c f2039) (G.d f3487) (G.c f3223)
        have f3614 : G.Pos f (G.R (G.R y)) e := G.gpp (G.d f1874) (G.d ref.v0) (G.c f2039) (G.d f3488) (G.c f3223)
        have f3617 : G.Pos b (G.R (G.R y)) d := G.gpp (G.d f1856) cd.d2 f2013 (G.d f3483) (G.c f3225)
        have f3618 : G.Pos b (G.R (G.R y)) e := G.gpp (G.d f1856) ce.d2 f2013 (G.d f3484) (G.c f3225)
        have f3633 : G.Pos d e (G.R (G.R y)) := G.gpq (G.d bude.u0) (G.d f3617) (G.d f3269) (G.c rde.u0) (G.d rud.u0)
        exact G.no7 mb (G.memR (G.memR my)) my (G.memR mu) md me mf
          ⟨(G.d f1856), f3509, f3617, f3618, g2008, (G.c f3164), (G.d f3483), (G.d f3484), (G.c f3505), rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, f1860, f1868, f1871, f1874, (G.d f3498), (G.d f3502), (G.c f3506), (G.d f3633), (G.c f3613), (G.c f3614), (G.d f3157), (G.d f3159), (G.d f3161), (G.d f3499), f3487, f3488, (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
    have f2042 : G.Pos (G.R u) (G.R (G.R u)) (G.R y) := G.rotP rfl rfl rfl g2041
    have f2044 : G.Pos (G.R u) y a := G.gpp (G.c f2030) (G.d f210) (G.c g2041) (G.c f928) (G.c f1066)
    have f2048 : G.Pos (G.R u) (G.R (G.R a)) (G.R y) := G.gpp (G.d f1013) (G.c f1880) (G.c f93) f2042 (G.c f1094)
    have g2056 : G.Pos u (G.R u) (G.R y) := by
      rcases G.gp mu (G.memR mu) (G.memR my) (rne01 nu) (Dis.n01 disuy) (Dis.n11 disuy) with h | h
      · exact h
      · exfalso
        have f2956 : G.Pos u a (G.R y) := G.gpm (G.d tu.t0) (G.c f210) (G.c g1879) h g2041
        have f2958 : G.Pos u (G.R y) b := G.gpn (G.d g1906) h (G.d f126) (G.d tu.t0) g2041
        have f2959 : G.Pos u (G.R y) v := G.gpn f1908 h quv.t1 (G.d tu.t0) g2041
        have f2960 : G.Pos u (G.R y) w := G.gpn f1909 h quw.t1 (G.d tu.t0) g2041
        have f2963 : G.Pos u (G.R y) f := G.gpn f1912 h quf.t1 (G.d tu.t0) g2041
        have f2990 : G.Pos a (G.R y) b := G.gpn (G.c f1913) (G.c f2956) cu.c1 (G.d ta.t0) g1879
        have f2991 : G.Pos a (G.R y) v := G.gpn g1882 (G.c f2956) luv.u0 (G.d ta.t0) g1879
        have f2992 : G.Pos a (G.R y) w := G.gpn g1891 (G.c f2956) luw.u0 (G.d ta.t0) g1879
        have f2995 : G.Pos a (G.R y) f := G.gpn g1900 (G.c f2956) luf.u0 (G.d ta.t0) g1879
        have f3003 : G.Pos b v (G.R y) := G.gpq f1176 (G.d f2958) (G.c f1996) (G.c ruv.u0) f1175
        have f3004 : G.Pos b w (G.R y) := G.gpq f1177 (G.d f2958) (G.c f1996) (G.c ruw.u0) f1175
        have f3007 : G.Pos v (G.R y) w := G.gpq (G.d f2959) rvw.u0 (G.d buvw.u0) (G.c f3003) (G.d ruv.u0)
        have f3010 : G.Pos v (G.R y) f := G.gpq (G.d f2959) rvf.u0 (G.d buvf.u0) (G.c f3003) (G.d ruv.u0)
        have f3013 : G.Pos w (G.R y) f := G.gpq (G.d f2960) rwf.u0 (G.d buwf.u0) (G.c f3004) (G.d ruw.u0)
        exact G.no7 ma (G.memR my) mb mf mw mv mu
          ⟨f2990, f2995, f2992, f2991, (G.c f2956), (G.d f58), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g1990), (G.d f3004), (G.d f3003), (G.c f2958), (G.c f3013), (G.c f3010), (G.c f2963), (G.c f3007), (G.c f2960), (G.c f2959), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f2057 : G.Pos (G.R u) (G.R (G.R u)) (G.R (G.R y)) := G.rotP rfl rfl rfl g2056
    have f2058 : G.Pos u (G.R (G.R y)) (G.R u) := G.gpn g2056 (G.d f1859) g2041 (G.d f820) (G.d tu.t0)
    have f2059 : G.Pos (G.R u) (G.R y) b := G.gpp (G.c g2056) (G.c f113) (G.c f1880) (G.c f126) (G.c f191)
    have f2060 : G.Pos (G.R u) (G.R y) v := G.gpp (G.c g2056) (G.d luv.v1) (G.c f1880) (G.d quv.t1) (G.c f191)
    have f2061 : G.Pos (G.R u) (G.R y) w := G.gpp (G.c g2056) (G.d luw.v1) (G.c f1880) (G.d quw.t1) (G.c f191)
    have f2062 : G.Pos (G.R u) (G.R y) d := G.gpp (G.c g2056) (G.d lud.v1) (G.c f1880) (G.d qud.t1) (G.c f191)
    have f2063 : G.Pos (G.R u) (G.R y) e := G.gpp (G.c g2056) (G.d lue.v1) (G.c f1880) (G.d que.t1) (G.c f191)
    have f2064 : G.Pos (G.R u) (G.R y) f := G.gpp (G.c g2056) (G.d luf.v1) (G.c f1880) (G.d quf.t1) (G.c f191)
    have f2065 : G.Pos (G.R y) u (G.R (G.R a)) := G.gpp (G.d g2056) (G.c ta.t2) (G.c tu.t0) (G.d f2048) (G.c tu.t1)
    have f2067 : G.Pos (G.R y) u (G.R (G.R u)) := G.gpp (G.d g2056) (G.c tu.t2) (G.c tu.t0) (G.d f2042) (G.c tu.t1)
    have f2073 : G.Pos (G.R (G.R u)) u y := G.rotP rfl (G.cube u).symm (G.cube y).symm f2057
    have f2074 : G.Pos (G.R u) a (G.R (G.R y)) := G.gpq (G.c f999) (G.d f2058) f2057 (G.d f210) f346
    have f2075 : G.Pos (G.R u) (G.R (G.R v)) (G.R (G.R y)) := G.gpq (G.d f1594) f2074 f2057 (G.c f1032) (G.c f999)
    have f2093 : G.Pos (G.R u) y (G.R (G.R v)) := G.gpn f2075 (G.c g2041) (G.c f1069) (G.d f1860) (G.d f2058)
    have f2096 : G.Pos b (G.R v) (G.R y) := G.gpq ruv.v1 (G.c f1996) (G.d f2059) f139 f125
    have f2098 : G.Pos b d (G.R y) := G.gpq rud.v0 (G.c f1996) (G.d f2059) f124 f125
    have f2099 : G.Pos b e (G.R y) := G.gpq rue.v0 (G.c f1996) (G.d f2059) f141 f125
    have f2100 : G.Pos b (G.R (G.R y)) (G.R u) := G.gpn (G.d f2059) f2013 (G.c f94) (G.d f817) f1992
    have f2103 : G.Pos (G.R u) d (G.R (G.R y)) := G.gpq f2062 (G.d f2100) (G.d f818) (G.c rud.v0) f2059
    have f2104 : G.Pos (G.R u) e (G.R (G.R y)) := G.gpq f2063 (G.d f2100) (G.d f818) (G.c rue.v0) f2059
    have f2105 : G.Pos (G.R u) f (G.R (G.R y)) := G.gpq f2064 (G.d f2100) (G.d f818) (G.c ruf.v0) f2059
    have f2110 : G.Pos (G.R y) v (G.R (G.R a)) := G.gpp (G.c f2060) (G.c ta.t2) (G.c tv.t0) (G.d f2048) (G.c tu.t1)
    have f2113 : G.Pos (G.R y) v (G.R (G.R u)) := G.gpp (G.c f2060) (G.c tu.t2) (G.c tv.t0) (G.d f2042) (G.c tu.t1)
    have f2118 : G.Pos (G.R y) w (G.R (G.R a)) := G.gpp (G.c f2061) (G.c ta.t2) (G.c tw.t0) (G.d f2048) (G.c tu.t1)
    have f2126 : G.Pos d (G.R y) e := G.gpm f131 (G.d f2062) (G.d f1896) (G.d bude.v0) f128
    have f2127 : G.Pos d (G.R y) f := G.gpm f132 (G.d f2062) (G.d f1896) (G.d budf.v0) f128
    have f2130 : G.Pos e (G.R y) f := G.gpm f177 (G.d f2063) (G.d f1899) (G.d buef.v0) f174
    have f2134 : G.Pos (G.R (G.R u)) v y := G.gpm f2073 (G.d f2113) (G.d f1534) (G.d tu.t2) (G.d f2067)
    have f2140 : G.Pos u y (G.R (G.R b)) := G.gpp (G.c f2073) (G.c f927) (G.c g1879) (G.d f1490) (G.c f998)
    have f2141 : G.Pos u y (G.R (G.R v)) := G.gpp (G.c f2073) (G.c f1031) (G.c g1879) (G.d f1593) (G.c f998)
    have f2143 : G.Pos u y (G.R (G.R d)) := G.gpp (G.c f2073) (G.c f1286) (G.c g1879) (G.d f1497) (G.c f998)
    have f2144 : G.Pos u y (G.R (G.R e)) := G.gpp (G.c f2073) f1442 (G.c g1879) (G.d f1578) (G.c f998)
    have f2145 : G.Pos u y (G.R (G.R f)) := G.gpp (G.c f2073) (G.c f1423) (G.c g1879) (G.d f1625) (G.c f998)
    have f2184 : G.Pos (G.R (G.R v)) b y := G.gpq (G.d ruv.u2) (G.d f2093) (G.d f2141) (G.d ruv.v2) (G.d f1069)
    have f2190 : G.Pos (G.R (G.R v)) (G.R (G.R d)) y := G.gpq f1585 (G.d f2093) (G.d f2141) (G.c f1567) (G.d f1069)
    have f2201 : G.Pos b (G.R (G.R y)) (G.R v) := G.gpn f2096 f2013 (G.c f102) (G.d f817) f1992
    have f2202 : G.Pos b (G.R (G.R y)) d := G.gpn f2098 f2201 rdv.u1 (G.d f817) f2096
    have f2203 : G.Pos b (G.R (G.R y)) e := G.gpn f2099 f2201 rev.u1 (G.d f817) f2096
    have f2213 : G.Pos d e (G.R (G.R y)) := G.gpq f2126 (G.d f2202) (G.d f829) (G.c rde.u0) (G.c f2098)
    have f2214 : G.Pos d f (G.R (G.R y)) := G.gpq f2127 (G.d f2202) (G.d f829) (G.c rdf.u0) (G.c f2098)
    have f2217 : G.Pos e f (G.R (G.R y)) := G.gpq f2130 (G.d f2203) (G.d f832) (G.c ref.u0) (G.c f2099)
    have f2218 : G.Pos v y (G.R (G.R b)) := G.gpp (G.c f2134) (G.c f929) (G.c g1882) (G.d f1491) (G.c luv.u2)
    have f2219 : G.Pos v y (G.R (G.R f)) := G.gpp (G.c f2134) f1451 (G.c g1882) (G.d f1626) (G.c luv.u2)
    have f2224 : G.Pos (G.R (G.R b)) (G.R (G.R d)) y := G.gpq f1536 (G.c f2007) (G.d f2140) (G.d f1543) (G.d f1058)
    have f2225 : G.Pos (G.R (G.R b)) (G.R (G.R e)) y := G.gpq f1632 (G.c f2007) (G.d f2140) f1728 (G.d f1058)
    have f2226 : G.Pos (G.R (G.R b)) (G.R y) u := G.gpn (G.d f2140) f2026 (G.c cu.c3) (G.d tb.t2) f2003
    have f2229 : G.Pos u (G.R (G.R d)) (G.R y) := G.gpq f2143 (G.d f2226) (G.d tu.t0) (G.c f1536) f2140
    have f2230 : G.Pos u (G.R (G.R e)) (G.R y) := G.gpq f2144 (G.d f2226) (G.d tu.t0) (G.c f1632) f2140
    have f2231 : G.Pos u (G.R (G.R f)) (G.R y) := G.gpq f2145 (G.d f2226) (G.d tu.t0) (G.c f1712) f2140
    have f2232 : G.Pos (G.R (G.R d)) y (G.R (G.R e)) := G.gpm (G.c f1736) (G.d f2143) (G.d f1895) (G.d f1566) (G.c f1267)
    have f2233 : G.Pos (G.R (G.R d)) y (G.R (G.R f)) := G.gpm (G.c f1779) (G.d f2143) (G.d f1895) (G.d f1621) (G.c f1267)
    have f2234 : G.Pos (G.R (G.R e)) y (G.R (G.R f)) := G.gpm (G.c f1834) (G.d f2144) (G.d f1898) (G.d f1654) (G.d f1361)
    have f2254 : G.Pos (G.R (G.R v)) (G.R y) (G.R (G.R d)) := G.gpn f2190 (G.c f2035) (G.c f1540) (G.d tv.t2) f2184
    have f2256 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpq f2232 (G.d f2254) (G.d td.t2) (G.c f1770) (G.c f2190)
    have f2261 : G.Pos (G.R (G.R b)) (G.R y) v := G.gpn (G.d f2218) f2026 (G.c cv.c3) (G.d tb.t2) f2003
    have f2262 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpn f2224 f2261 f1787 (G.d tb.t2) (G.d f2218)
    have f2263 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpn f2225 f2261 f1823 (G.d tb.t2) (G.d f2218)
    have f2264 : G.Pos v (G.R (G.R f)) (G.R y) := G.gpq f2219 (G.d f2261) (G.d tv.t0) (G.c f1850) f2218
    have f2265 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpn (G.d f2233) (G.c f2264) f1804 (G.d tf.t2) (G.d f2219)
    have f2266 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpn (G.d f2234) (G.c f2264) f1831 (G.d tf.t2) (G.d f2219)
    have g2269 : G.Pos u (G.R y) v := by
      rcases G.gp mu mv (G.memR my) (Dis.n00 disuv) (Dis.n01 disuy) (Dis.n01 disvy) with h | h
      · exfalso
        have f2840 : G.Pos u (G.R y) a := G.gpm (G.c f995) h (G.c f2065) (G.d luv.u0) f1182
        have f2874 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.c f2840) (G.c tb.t2) (G.c ta.t0) (G.c f2226) (G.c tu.t0)
        have f2877 : G.Pos (G.R y) a (G.R (G.R d)) := G.gpp (G.c f2840) (G.c td.t2) (G.c ta.t0) (G.d f2229) (G.c tu.t0)
        have f2878 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.c f2840) (G.c te.t2) (G.c ta.t0) (G.d f2230) (G.c tu.t0)
        have f2879 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.c f2840) (G.c tf.t2) (G.c ta.t0) (G.d f2231) (G.c tu.t0)
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
          ⟨f1286, (G.d f1442), f1423, f927, (G.d f2840), (G.c f1718), (G.d f1800), (G.c f1099), (G.c f2877), (G.d f1774), (G.c f1331), (G.c f2878), (G.c f1429), (G.c f2879), (G.c f2874), (G.c f1566), (G.c f1621), (G.c f1536), f2229, (G.c f1654), (G.c f1632), f2230, (G.c f1712), f2231, (G.d f2226), (G.d f1776), (G.c f1722), f2256, (G.c f1817), (G.d f2265), (G.d f2262), (G.c f1847), (G.d f2266), (G.d f2263), (G.d f2010)⟩
      · exact h
    have f2271 : G.Pos u (G.R y) b := G.gpn (G.d f1175) g2269 ruv.u0 (G.c f2065) f1182
    have f2272 : G.Pos u (G.R y) w := G.gpn f1183 g2269 buvw.u0 (G.c f2065) f1182
    have f2273 : G.Pos u (G.R y) f := G.gpn (G.c f1179) g2269 buvf.u0 (G.c f2065) f1182
    have f2274 : G.Pos v (G.R y) b := G.gpm (G.d ruv.u0) (G.c f2110) (G.d g2269) (G.d f1176) (G.c f1182)
    have f2275 : G.Pos v (G.R y) w := G.gpm (G.d buvw.u0) (G.c f2110) (G.d g2269) f1189 (G.c f1182)
    have f2278 : G.Pos v (G.R y) f := G.gpm (G.d buvf.u0) (G.c f2110) (G.d g2269) (G.c f1180) (G.c f1182)
    have f2288 : G.Pos b w (G.R y) := G.gpq f1177 (G.d f2271) (G.c f1996) (G.c ruw.u0) f1175
    have f2297 : G.Pos w (G.R y) f := G.gpm (G.d buwf.u0) (G.c f2118) (G.d f2272) (G.c f1181) (G.c f1183)
    have g2374 : G.Pos u (G.R (G.R y)) (G.R (G.R d)) := by
      rcases G.gp mu (G.memR (G.memR md)) (G.memR (G.memR my)) (Dis.n02 disud) (Dis.n02 disuy) (Dis.n22 disdy) with h | h
      · exfalso
        have f2567 : G.Pos (G.R u) d y := G.rotP rfl (G.cube d).symm (G.cube y).symm h
        have f2597 : G.Pos (G.R u) b y := G.gpm f2567 (G.c f114) (G.c rud.v0) f2044 (G.d lud.u1)
        have f2599 : G.Pos (G.R u) v y := G.gpm f2567 (G.d luv.u1) (G.c budv.v0) f2044 (G.d lud.u1)
        have f2604 : G.Pos (G.R u) e y := G.gpm f2567 (G.d lue.u1) (G.c bude.v0) f2044 (G.d lud.u1)
        have f2606 : G.Pos (G.R u) f y := G.gpm f2567 (G.d luf.u1) (G.c budf.v0) f2044 (G.d lud.u1)
        have f2609 : G.Pos d b y := G.gpn (G.c f1884) (G.d rud.v0) (G.c f2567) (G.d f56) (G.c lud.u1)
        have f2616 : G.Pos d e y := G.gpn (G.c f1884) (G.d bude.v0) (G.c f2567) (G.d lde.u0) (G.c lud.u1)
        have f2618 : G.Pos d f y := G.gpn (G.c f1884) (G.d budf.v0) (G.c f2567) (G.d ldf.u0) (G.c lud.u1)
        have f2728 : G.Pos b y e := G.gpp (G.c f2597) (G.c f57) (G.d f1913) rue.v0 f114
        have f2730 : G.Pos b y f := G.gpp (G.c f2597) f58 (G.d f1913) ruf.v0 f114
        have f2768 : G.Pos v y e := G.gpp (G.c f2599) (G.c lev.u0) (G.c g1882) buev.v0 (G.c luv.u1)
        have f2770 : G.Pos y e f := G.gpq (G.d f2604) (G.d f1934) (G.d f2606) (G.c f2768) (G.d f2599)
        exact G.no7 mb (G.memR (G.memR my)) my (G.memR mu) md me mf
          ⟨(G.d f1856), f2100, f2202, f2203, g2008, (G.c f2597), (G.c f2609), f2728, f2730, rud.v0, rue.v0, ruf.v0, rde.u0, rdf.u0, ref.u0, f1860, f1868, f1871, f1874, (G.d f2103), (G.d f2104), (G.d f2105), (G.d f2213), (G.d f2214), (G.d f2217), (G.d f2567), (G.d f2604), (G.d f2606), (G.d f2616), (G.d f2618), f2770, (G.c bude.v0), (G.c budf.v0), (G.c buef.v0), (G.c bdef.u0)⟩
      · exact h
    have f2376 : G.Pos (G.R (G.R d)) a (G.R (G.R y)) := G.gpp (G.d f1286) (G.c f1889) (G.c f1247) (G.d g2374) (G.c f1275)
    have g2380 : G.Pos a (G.R a) (G.R y) := by
      rcases G.gp ma (G.memR ma) (G.memR my) (rne01 na) (Dis.n01 disay) (Dis.n11 disay) with h | h
      · exact h
      · exfalso
        have f2524 : G.Pos a (G.R y) b := G.gpn (G.c f1913) h hab.t1 (G.d ta.t0) h1876
        have f2525 : G.Pos a (G.R y) u := G.gpn g1879 h cu.c2 (G.d ta.t0) h1876
        have f2526 : G.Pos a (G.R y) v := G.gpn g1882 h cv.c2 (G.d ta.t0) h1876
        have f2527 : G.Pos a (G.R y) w := G.gpn g1891 h cw.c2 (G.d ta.t0) h1876
        have f2530 : G.Pos a (G.R y) f := G.gpn g1900 h cf.d3 (G.d ta.t0) h1876
        exact G.no7 ma (G.memR my) mb mf mw mv mu
          ⟨f2524, f2530, f2527, f2526, f2525, (G.d f58), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g1990), (G.d f2288), (G.c f2274), (G.c f2271), (G.c f2297), (G.c f2278), (G.c f2273), (G.c f2275), (G.c f2272), (G.c g2269), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f2382 : G.Pos a (G.R u) (G.R y) := G.gpq (G.d f186) (G.d ta.t0) g2380 (G.d f2044) h1876
    have f2383 : G.Pos a (G.R (G.R y)) (G.R a) := G.gpn g2380 (G.c f2074) (G.d f186) (G.d f814) f2382
    have f2389 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpm g2380 (G.c f2376) f1250 (G.d f814) f2383
    have f2425 : G.Pos (G.R y) a (G.R (G.R b)) := G.gpp (G.d f2389) (G.c tb.t2) (G.c ta.t0) (G.c f2262) (G.c td.t2)
    have f2428 : G.Pos (G.R y) a (G.R (G.R e)) := G.gpp (G.d f2389) (G.c te.t2) (G.c ta.t0) (G.d f2256) (G.c td.t2)
    have f2429 : G.Pos (G.R y) a (G.R (G.R f)) := G.gpp (G.d f2389) (G.c tf.t2) (G.c ta.t0) (G.c f2265) (G.c td.t2)
    have g2455 : G.Pos a (G.R y) b := by
      rcases G.gp ma mb (G.memR my) (Dis.n00 disab) (Dis.n01 disay) (Dis.n01 disby) with h | h
      · exfalso
        have f2483 : G.Pos a u (G.R y) := G.gpq cu.c1 g2380 h cu.c2 hab.t1
        have f2484 : G.Pos a v (G.R y) := G.gpq cv.c1 g2380 h cv.c2 hab.t1
        have f2485 : G.Pos a w (G.R y) := G.gpq cw.c1 g2380 h cw.c2 hab.t1
        have f2488 : G.Pos a f (G.R y) := G.gpq (G.d f58) g2380 h cf.d3 hab.t1
        exact G.no7 ma mb mf mw mv mu (G.memR my)
          ⟨(G.d f58), cw.c1, cv.c1, cu.c1, h, lwf.u0, lvf.u0, luf.u0, f2488, lvw.u0, luw.u0, f2485, luv.u0, f2484, f2483, (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), g1990, (G.c rvw.u0), (G.c ruw.u0), f2288, (G.c ruv.u0), (G.d f2274), (G.d f2271), (G.c bvwf.u0), (G.c buwf.u0), (G.d f2297), (G.c buvf.u0), (G.d f2278), (G.d f2273), (G.c buvw.u0), (G.d f2275), (G.d f2272), (G.d g2269)⟩
      · exact h
    rcases G.gp ma mu (G.memR my) (Dis.n00 disau) (Dis.n01 disay) (Dis.n01 disuy) with h | h
    · exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my)
        ⟨f1286, (G.d f1442), f1423, f927, h, (G.c f1718), (G.d f1800), (G.c f1099), f2389, (G.d f1774), (G.c f1331), (G.c f2428), (G.c f1429), (G.c f2429), (G.c f2425), (G.c f1566), (G.c f1621), (G.c f1536), f2229, (G.c f1654), (G.c f1632), f2230, (G.c f1712), f2231, (G.d f2226), (G.d f1776), (G.c f1722), f2256, (G.c f1817), (G.d f2265), (G.d f2262), (G.c f1847), (G.d f2266), (G.d f2263), (G.d f2010)⟩
    · have f2466 : G.Pos a (G.R y) v := G.gpn cv.c2 h luv.u0 g2380 cu.c2
      have f2467 : G.Pos a (G.R y) w := G.gpn cw.c2 h luw.u0 g2380 cu.c2
      have f2470 : G.Pos a (G.R y) f := G.gpn cf.d3 h luf.u0 g2380 cu.c2
      exact G.no7 ma (G.memR my) mb mf mw mv mu
        ⟨g2455, f2470, f2467, f2466, h, (G.d f58), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g1990), (G.d f2288), (G.c f2274), (G.c f2271), (G.c f2297), (G.c f2278), (G.c f2273), (G.c f2275), (G.c f2272), (G.c g2269), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
  · have h11356 := h
    have f11357 : G.Pos (G.R a) (G.R y) (G.R (G.R a)) := G.rotP rfl rfl rfl h11356
    have f11358 : G.Pos (G.R (G.R a)) (G.R (G.R y)) a := G.rotP rfl rfl (G.cube a).symm f11357
    have g11359 : G.Pos a (G.R (G.R b)) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR (G.memR mb)) (G.memR (G.memR my)) (Dis.n02 disab) (Dis.n02 disay) (Dis.n22 disby) with h | h
      · exact h
      · exfalso
        have f16148 : G.Pos (G.R a) y b := G.rotP rfl (G.cube y).symm (G.cube b).symm h
        have f16149 : G.Pos a (G.R a) (G.R (G.R y)) := G.gpp (G.d f161) h f992 (G.d f11358) (G.d f897)
        have f16150 : G.Pos a b (G.R (G.R y)) := G.gpp hab.t1 h (G.c f912) f16149 f992
        have f16151 : G.Pos a u (G.R (G.R y)) := G.gpp cu.c2 h f927 f16149 f992
        have f16152 : G.Pos a v (G.R (G.R y)) := G.gpp cv.c2 h f929 f16149 f992
        have f16153 : G.Pos a w (G.R (G.R y)) := G.gpp cw.c2 h f930 f16149 f992
        have f16156 : G.Pos a f (G.R (G.R y)) := G.gpp cf.d3 h f933 f16149 f992
        have f16168 : G.Pos (G.R (G.R y)) (G.R (G.R b)) b := G.gpq f1855 (G.d f16150) f1856 (G.c h) f1853
        have f16183 : G.Pos (G.R (G.R a)) (G.R y) (G.R b) := G.rotP rfl rfl rfl f16148
        have f16184 : G.Pos (G.R a) (G.R (G.R a)) y := G.gpp f161 f16148 f81 (G.d h11356) (G.d hab.t1)
        have f16200 : G.Pos (G.R a) b (G.R y) := G.gpm (G.d ta.t1) f81 f16148 f11357 f16184
        have f16201 : G.Pos y b a := G.gpq tb.t0 (G.c h11356) ta.t0 (G.c f16148) ta.t1
        have f16218 : G.Pos a y u := G.gpn f16151 h11356 cu.c2 (G.d f1853) f16149
        have f16219 : G.Pos a y v := G.gpn f16152 h11356 cv.c2 (G.d f1853) f16149
        have f16220 : G.Pos a y w := G.gpn f16153 h11356 cw.c2 (G.d f1853) f16149
        have f16223 : G.Pos a y f := G.gpn f16156 h11356 cf.d3 (G.d f1853) f16149
        have f16227 : G.Pos b (G.R (G.R y)) u := G.gpp (G.d f16168) (G.c cu.c1) (G.c f16150) cu.c3 (G.d f912)
        have f16228 : G.Pos b (G.R (G.R y)) v := G.gpp (G.d f16168) (G.c cv.c1) (G.c f16150) cv.c3 (G.d f912)
        have f16229 : G.Pos b (G.R (G.R y)) w := G.gpp (G.d f16168) (G.c cw.c1) (G.c f16150) cw.c3 (G.d f912)
        have f16233 : G.Pos b u y := G.gpq f16227 (G.c f16201) (G.d f1856) (G.c cu.c1) (G.c f16150)
        have f16234 : G.Pos b v y := G.gpq f16228 (G.c f16201) (G.d f1856) (G.c cv.c1) (G.c f16150)
        have f16235 : G.Pos b w y := G.gpq f16229 (G.c f16201) (G.d f1856) (G.c cw.c1) (G.c f16150)
        have f16236 : G.Pos u v (G.R (G.R y)) := G.gpm (G.d f16227) (G.d luv.u0) ruv.u0 (G.c f16151) (G.d cu.c1)
        have f16237 : G.Pos u w (G.R (G.R y)) := G.gpm (G.d f16227) (G.d luw.u0) ruw.u0 (G.c f16151) (G.d cu.c1)
        have f16240 : G.Pos u f (G.R (G.R y)) := G.gpm (G.d f16227) (G.d luf.u0) ruf.u0 (G.c f16151) (G.d cu.c1)
        have f16242 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f1859) (G.d f16218) f16236 (G.c f16151)
        have f16243 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f1859) (G.d f16218) f16237 (G.c f16151)
        have f16246 : G.Pos u y f := G.gpm (G.d luf.u0) (G.d f1859) (G.d f16218) f16240 (G.c f16151)
        have f16247 : G.Pos v w (G.R (G.R y)) := G.gpm (G.d f16228) (G.d lvw.u0) rvw.u0 (G.c f16152) (G.d cv.c1)
        have f16250 : G.Pos v f (G.R (G.R y)) := G.gpm (G.d f16228) (G.d lvf.u0) rvf.u0 (G.c f16152) (G.d cv.c1)
        have f16252 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f1862) (G.d f16219) f16247 (G.c f16152)
        have f16255 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.d f1862) (G.d f16219) f16250 (G.c f16152)
        have f16258 : G.Pos w f (G.R (G.R y)) := G.gpm (G.d f16229) (G.d lwf.u0) rwf.u0 (G.c f16153) (G.d cw.c1)
        have f16262 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.d f1865) (G.d f16220) f16258 (G.c f16153)
        have f16336 : G.Pos (G.R (G.R a)) b (G.R y) := G.gpp (G.c f81) f16183 (G.c f82) (G.d f11357) (G.d f70)
        have f16441 : G.Pos b (G.R y) f := G.gpp (G.c f16200) f142 (G.c f16336) cf.d1 (G.d f81)
        have f16444 : G.Pos b f y := G.gpm (G.d f16148) f16441 cf.d1 (G.d tb.t0) (G.c f16200)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.d f16201), f16223, f16220, f16219, f16218, (G.d f58), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f16444), (G.d f16235), (G.d f16234), (G.d f16233), (G.c f16262), (G.c f16255), (G.c f16246), (G.c f16252), (G.c f16243), (G.c f16242), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have f11360 : G.Pos (G.R a) b y := G.rotP rfl (G.cube b).symm (G.cube y).symm g11359
    have f11364 : G.Pos a (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1247) g11359 (G.d f11358) (G.c f1099) (G.d f897)
    have f11365 : G.Pos a (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1351) g11359 (G.d f11358) (G.c f1331) (G.d f897)
    have f11366 : G.Pos a (G.R (G.R f)) (G.R (G.R y)) := G.gpq (G.d f1462) g11359 (G.d f11358) (G.c f1429) (G.d f897)
    have f11367 : G.Pos (G.R (G.R a)) (G.R b) (G.R y) := G.rotP rfl rfl rfl f11360
    have f11373 : G.Pos (G.R a) f y := G.gpq (G.d cf.d3) f11360 (G.d h11356) (G.c cf.d1) (G.d hab.t1)
    have f11374 : G.Pos (G.R (G.R a)) (G.R u) (G.R y) := G.gpq (G.d f93) f11367 (G.d f11357) (G.d f236) (G.d f70)
    have f11375 : G.Pos (G.R (G.R a)) (G.R v) (G.R y) := G.gpq (G.d f99) f11367 (G.d f11357) (G.c f148) (G.d f70)
    have f11376 : G.Pos (G.R (G.R a)) (G.R w) (G.R y) := G.gpq (G.d f108) f11367 (G.d f11357) (G.c f149) (G.d f70)
    have g11380 : G.Pos a y (G.R u) := by
      rcases G.gp ma (G.memR mu) my (Dis.n01 disau) (Dis.n00 disay) (Dis.n10 disuy) with h | h
      · exfalso
        have f15550 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f161) (G.c f903) h11356 (G.d f186)
        have f15551 : G.Pos a y b := G.gpn (G.d f114) h11356 hab.t1 h (G.d f186)
        have f15554 : G.Pos a y u := G.gpn f210 h11356 cu.c2 h (G.d f186)
        have f15556 : G.Pos a y v := G.gpn luv.u1 h11356 cv.c2 h (G.d f186)
        have f15559 : G.Pos a y w := G.gpn luw.u1 h11356 cw.c2 h (G.d f186)
        have f15568 : G.Pos a y f := G.gpn luf.u1 h11356 cf.d3 h (G.d f186)
        have f15571 : G.Pos a (G.R u) (G.R (G.R y)) := G.gpp (G.c f903) (G.d f1853) h (G.d f11358) f15550
        have f15572 : G.Pos a (G.R y) (G.R u) := G.gpn h (G.d f814) f15571 (G.d ta.t0) (G.d f1853)
        have f15573 : G.Pos (G.R u) (G.R (G.R a)) y := G.gpn (G.d tu.t1) (G.d f903) (G.c h) (G.c f11374) (G.d f15572)
        have f15575 : G.Pos y b (G.R u) := G.gpq tb.t0 (G.d h) tu.t1 (G.c f15551) ta.t0
        have f15627 : G.Pos (G.R (G.R a)) y (G.R a) := G.gpp (G.c f15550) (G.d f93) (G.c f15573) (G.c f161) f903
        have f15628 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f15550) (G.c f168) f15627 (G.d f994) (G.c f161)
        have f15629 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f15550) (G.c f170) f15627 (G.d f1029) (G.c f161)
        have f15634 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f15550) (G.d f125) (G.c f15573) (G.d f1128) f903
        have f15636 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f15550) (G.d f911) (G.c f15573) (G.d f995) f903
        have f15691 : G.Pos b u y := G.gpq f1175 (G.d f15551) (G.d f15634) (G.c cu.c1) (G.c f1128)
        have f15693 : G.Pos b v y := G.gpq f1176 (G.d f15551) (G.d f15634) (G.c cv.c1) (G.c f1128)
        have f15695 : G.Pos b w y := G.gpq f1177 (G.d f15551) (G.d f15634) (G.c cw.c1) (G.c f1128)
        have f15703 : G.Pos b f y := G.gpq ruf.v0 (G.d f15551) (G.c f15575) f58 f114
        have f15755 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f15636) (G.d f15554) f1182 (G.c f995)
        have f15756 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f15636) (G.d f15554) f1183 (G.c f995)
        have f15759 : G.Pos u y f := G.gpm (G.d luf.u0) (G.d f15636) (G.d f15554) (G.c f1179) (G.c f995)
        have f15762 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f15628) (G.d f15556) f1189 (G.c f994)
        have f15763 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.d f15628) (G.d f15556) (G.c f1180) (G.c f994)
        have f15782 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.d f15629) (G.d f15559) (G.c f1181) (G.c f1029)
        exact G.no7 ma my mb mf mw mv mu
          ⟨f15551, f15568, f15559, f15556, f15554, (G.d f58), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f15703), (G.d f15695), (G.d f15693), (G.d f15691), (G.c f15782), (G.c f15763), (G.c f15759), (G.c f15762), (G.c f15756), (G.c f15755), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11381 : G.Pos (G.R a) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl g11380
    have f11382 : G.Pos (G.R (G.R a)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f11381
    have g11383 : G.Pos a y (G.R v) := by
      rcases G.gp ma (G.memR mv) my (Dis.n01 disav) (Dis.n00 disay) (Dis.n10 disvy) with h | h
      · exfalso
        have f14981 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f161) (G.c f904) h11356 (G.d f187)
        have f14982 : G.Pos a y b := G.gpn (G.d f84) h11356 hab.t1 h (G.d f187)
        have f14985 : G.Pos a y u := G.gpn f211 h11356 cu.c2 h (G.d f187)
        have f14987 : G.Pos a y v := G.gpn (G.d f20) h11356 cv.c2 h (G.d f187)
        have f14989 : G.Pos a y w := G.gpn lvw.u1 h11356 cw.c2 h (G.d f187)
        have f14998 : G.Pos a y f := G.gpn lvf.u1 h11356 cf.d3 h (G.d f187)
        have f15001 : G.Pos a (G.R v) (G.R (G.R y)) := G.gpp (G.c f904) (G.d f1853) h (G.d f11358) f14981
        have f15002 : G.Pos a (G.R y) (G.R v) := G.gpn h (G.d f814) f15001 (G.d ta.t0) (G.d f1853)
        have f15003 : G.Pos (G.R v) (G.R (G.R a)) y := G.gpn (G.d tv.t1) (G.d f904) (G.c h) (G.c f11375) (G.d f15002)
        have f15005 : G.Pos y b (G.R v) := G.gpq tb.t0 (G.d h) tv.t1 (G.c f14982) ta.t0
        have f15056 : G.Pos (G.R (G.R a)) y (G.R a) := G.gpp (G.c f14981) (G.d f99) (G.c f15003) (G.c f161) f904
        have f15057 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f14981) (G.c f170) f15056 (G.d f1029) (G.c f161)
        have f15062 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f14981) (G.d f139) (G.c f15003) (G.d f1128) f904
        have f15064 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f14981) (G.c f375) (G.c f15003) (G.d f995) f904
        have f15066 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f14981) (G.c f380) (G.c f15003) (G.d f994) f904
        have f15117 : G.Pos b u y := G.gpq f1175 (G.d f14982) (G.d f15062) (G.c cu.c1) (G.c f1128)
        have f15119 : G.Pos b v y := G.gpq f1176 (G.d f14982) (G.d f15062) (G.c cv.c1) (G.c f1128)
        have f15121 : G.Pos b w y := G.gpq f1177 (G.d f14982) (G.d f15062) (G.c cw.c1) (G.c f1128)
        have f15127 : G.Pos b f y := G.gpq rvf.v0 (G.d f14982) (G.c f15005) f58 f84
        have f15167 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f15064) (G.d f14985) f1182 (G.c f995)
        have f15168 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f15064) (G.d f14985) f1183 (G.c f995)
        have f15171 : G.Pos u y f := G.gpm (G.d luf.u0) (G.d f15064) (G.d f14985) (G.c f1179) (G.c f995)
        have f15177 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f15066) (G.d f14987) f1189 (G.c f994)
        have f15178 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.d f15066) (G.d f14987) (G.c f1180) (G.c f994)
        have f15194 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.d f15057) (G.d f14989) (G.c f1181) (G.c f1029)
        exact G.no7 ma my mb mf mw mv mu
          ⟨f14982, f14998, f14989, f14987, f14985, (G.d f58), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f15127), (G.d f15121), (G.d f15119), (G.d f15117), (G.c f15194), (G.c f15178), (G.c f15171), (G.c f15177), (G.c f15168), (G.c f15167), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11384 : G.Pos (G.R a) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl g11383
    have f11385 : G.Pos (G.R (G.R a)) (G.R (G.R y)) v := G.rotP rfl rfl (G.cube v).symm f11384
    have g11386 : G.Pos a y (G.R w) := by
      rcases G.gp ma (G.memR mw) my (Dis.n01 disaw) (Dis.n00 disay) (Dis.n10 diswy) with h | h
      · exfalso
        have f14394 : G.Pos a (G.R (G.R a)) y := G.gpm h (G.d f161) (G.c f905) h11356 (G.d f188)
        have f14395 : G.Pos a y b := G.gpn (G.d f88) h11356 hab.t1 h (G.d f188)
        have f14398 : G.Pos a y u := G.gpn f212 h11356 cu.c2 h (G.d f188)
        have f14400 : G.Pos a y v := G.gpn (G.d f97) h11356 cv.c2 h (G.d f188)
        have f14402 : G.Pos a y w := G.gpn (G.d f24) h11356 cw.c2 h (G.d f188)
        have f14410 : G.Pos a y f := G.gpn lwf.u1 h11356 cf.d3 h (G.d f188)
        have f14413 : G.Pos a (G.R w) (G.R (G.R y)) := G.gpp (G.c f905) (G.d f1853) h (G.d f11358) f14394
        have f14414 : G.Pos a (G.R y) (G.R w) := G.gpn h (G.d f814) f14413 (G.d ta.t0) (G.d f1853)
        have f14415 : G.Pos (G.R w) (G.R (G.R a)) y := G.gpn (G.d tw.t1) (G.d f905) (G.c h) (G.c f11376) (G.d f14414)
        have f14417 : G.Pos y b (G.R w) := G.gpq tb.t0 (G.d h) tw.t1 (G.c f14395) ta.t0
        have f14472 : G.Pos (G.R (G.R a)) y b := G.gpp (G.c f14394) (G.d f140) (G.c f14415) (G.d f1128) f905
        have f14474 : G.Pos (G.R (G.R a)) y u := G.gpp (G.c f14394) (G.c f416) (G.c f14415) (G.d f995) f905
        have f14476 : G.Pos (G.R (G.R a)) y v := G.gpp (G.c f14394) (G.c f424) (G.c f14415) (G.d f994) f905
        have f14480 : G.Pos (G.R (G.R a)) y w := G.gpp (G.c f14394) (G.c f425) (G.c f14415) (G.d f1029) f905
        have f14523 : G.Pos b u y := G.gpq f1175 (G.d f14395) (G.d f14472) (G.c cu.c1) (G.c f1128)
        have f14525 : G.Pos b v y := G.gpq f1176 (G.d f14395) (G.d f14472) (G.c cv.c1) (G.c f1128)
        have f14527 : G.Pos b w y := G.gpq f1177 (G.d f14395) (G.d f14472) (G.c cw.c1) (G.c f1128)
        have f14533 : G.Pos b f y := G.gpq rwf.v0 (G.d f14395) (G.c f14417) f58 f88
        have f14573 : G.Pos u y v := G.gpm (G.d luv.u0) (G.d f14474) (G.d f14398) f1182 (G.c f995)
        have f14574 : G.Pos u y w := G.gpm (G.d luw.u0) (G.d f14474) (G.d f14398) f1183 (G.c f995)
        have f14577 : G.Pos u y f := G.gpm (G.d luf.u0) (G.d f14474) (G.d f14398) (G.c f1179) (G.c f995)
        have f14584 : G.Pos v y w := G.gpm (G.d lvw.u0) (G.d f14476) (G.d f14400) f1189 (G.c f994)
        have f14585 : G.Pos v y f := G.gpm (G.d lvf.u0) (G.d f14476) (G.d f14400) (G.c f1180) (G.c f994)
        have f14602 : G.Pos w y f := G.gpm (G.d lwf.u0) (G.d f14480) (G.d f14402) (G.c f1181) (G.c f1029)
        exact G.no7 ma my mb mf mw mv mu
          ⟨f14395, f14410, f14402, f14400, f14398, (G.d f58), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f14533), (G.d f14527), (G.d f14525), (G.d f14523), (G.c f14602), (G.c f14585), (G.c f14577), (G.c f14584), (G.c f14574), (G.c f14573), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11387 : G.Pos (G.R a) (G.R y) (G.R (G.R w)) := G.rotP rfl rfl rfl g11386
    have f11388 : G.Pos (G.R (G.R a)) (G.R (G.R y)) w := G.rotP rfl rfl (G.cube w).symm f11387
    have g11389 : G.Pos b y (G.R u) := by
      rcases G.gp mb (G.memR mu) my (Dis.n01 disbu) (Dis.n00 disby) (Dis.n10 disuy) with h | h
      · exfalso
        have f13939 : G.Pos b a y := G.gpm h (G.c hab.t1) f114 (G.c f11360) (G.d f113)
        have f13943 : G.Pos b u y := G.gpq f126 f13939 h (G.c cu.c1) f114
        have f13945 : G.Pos b v y := G.gpq ruv.v0 f13939 h (G.c cv.c1) f114
        have f13948 : G.Pos b w y := G.gpq ruw.v0 f13939 h (G.c cw.c1) f114
        have f13957 : G.Pos b f y := G.gpq ruf.v0 f13939 h f58 f114
        have f14016 : G.Pos a y u := G.gpp (G.c f13939) cu.c2 h11356 cu.c1 hab.t1
        have f14017 : G.Pos a y v := G.gpp (G.c f13939) cv.c2 h11356 cv.c1 hab.t1
        have f14018 : G.Pos a y w := G.gpp (G.c f13939) cw.c2 h11356 cw.c1 hab.t1
        have f14021 : G.Pos a y f := G.gpp (G.c f13939) cf.d3 h11356 (G.d f58) hab.t1
        have f14056 : G.Pos u y v := G.gpq (G.d f14016) ruv.u0 (G.d luv.u0) (G.c f13943) (G.d cu.c1)
        have f14057 : G.Pos u y w := G.gpq (G.d f14016) ruw.u0 (G.d luw.u0) (G.c f13943) (G.d cu.c1)
        have f14060 : G.Pos u y f := G.gpq (G.d f14016) ruf.u0 (G.d luf.u0) (G.c f13943) (G.d cu.c1)
        have f14065 : G.Pos v y w := G.gpq (G.d f14017) rvw.u0 (G.d lvw.u0) (G.c f13945) (G.d cv.c1)
        have f14068 : G.Pos v y f := G.gpq (G.d f14017) rvf.u0 (G.d lvf.u0) (G.c f13945) (G.d cv.c1)
        have f14107 : G.Pos w y f := G.gpq (G.d f14018) rwf.u0 (G.d lwf.u0) (G.c f13948) (G.d cw.c1)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.c f13939), f14021, f14018, f14017, f14016, (G.d f58), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f13957), (G.d f13948), (G.d f13945), (G.d f13943), (G.c f14107), (G.c f14068), (G.c f14060), (G.c f14065), (G.c f14057), (G.c f14056), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11390 : G.Pos (G.R b) (G.R y) (G.R (G.R u)) := G.rotP rfl rfl rfl g11389
    have f11397 : G.Pos (G.R (G.R b)) (G.R (G.R y)) u := G.rotP rfl rfl (G.cube u).symm f11390
    have f11407 : G.Pos u (G.R (G.R d)) (G.R (G.R y)) := G.gpq (G.d f1275) (G.d f11397) (G.d f11382) (G.c f1536) (G.d f1271)
    have f11408 : G.Pos u (G.R (G.R e)) (G.R (G.R y)) := G.gpq (G.d f1354) (G.d f11397) (G.d f11382) (G.c f1632) (G.d f1271)
    have f11409 : G.Pos u (G.R (G.R f)) (G.R (G.R y)) := G.gpq (G.d f1512) (G.d f11397) (G.d f11382) (G.c f1712) (G.d f1271)
    have g11410 : G.Pos b y (G.R v) := by
      rcases G.gp mb (G.memR mv) my (Dis.n01 disbv) (Dis.n00 disby) (Dis.n10 disvy) with h | h
      · exfalso
        have f13493 : G.Pos b a y := G.gpm h (G.c hab.t1) f84 (G.c f11360) f115
        have f13497 : G.Pos b u y := G.gpq (G.c ruv.u1) f13493 h (G.c cu.c1) f84
        have f13499 : G.Pos b v y := G.gpq f96 f13493 h (G.c cv.c1) f84
        have f13501 : G.Pos b w y := G.gpq rvw.v0 f13493 h (G.c cw.c1) f84
        have f13508 : G.Pos b f y := G.gpq rvf.v0 f13493 h f58 f84
        have f13568 : G.Pos a y u := G.gpp (G.c f13493) cu.c2 h11356 cu.c1 hab.t1
        have f13569 : G.Pos a y v := G.gpp (G.c f13493) cv.c2 h11356 cv.c1 hab.t1
        have f13570 : G.Pos a y w := G.gpp (G.c f13493) cw.c2 h11356 cw.c1 hab.t1
        have f13573 : G.Pos a y f := G.gpp (G.c f13493) cf.d3 h11356 (G.d f58) hab.t1
        have f13612 : G.Pos u y v := G.gpq (G.d f13568) ruv.u0 (G.d luv.u0) (G.c f13497) (G.d cu.c1)
        have f13613 : G.Pos u y w := G.gpq (G.d f13568) ruw.u0 (G.d luw.u0) (G.c f13497) (G.d cu.c1)
        have f13616 : G.Pos u y f := G.gpq (G.d f13568) ruf.u0 (G.d luf.u0) (G.c f13497) (G.d cu.c1)
        have f13625 : G.Pos v y w := G.gpq (G.d f13569) rvw.u0 (G.d lvw.u0) (G.c f13499) (G.d cv.c1)
        have f13628 : G.Pos v y f := G.gpq (G.d f13569) rvf.u0 (G.d lvf.u0) (G.c f13499) (G.d cv.c1)
        have f13638 : G.Pos w y f := G.gpq (G.d f13570) rwf.u0 (G.d lwf.u0) (G.c f13501) (G.d cw.c1)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.c f13493), f13573, f13570, f13569, f13568, (G.d f58), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d f13508), (G.d f13501), (G.d f13499), (G.d f13497), (G.c f13638), (G.c f13628), (G.c f13616), (G.c f13625), (G.c f13613), (G.c f13612), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11411 : G.Pos (G.R b) (G.R y) (G.R (G.R v)) := G.rotP rfl rfl rfl g11410
    have f11418 : G.Pos (G.R (G.R b)) (G.R (G.R y)) v := G.rotP rfl rfl (G.cube v).symm f11411
    have f11432 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R d)) := G.gpp (G.c g11359) f1787 f11418 f1099 (G.d f929)
    have f11433 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R e)) := G.gpp (G.c g11359) f1823 f11418 f1331 (G.d f929)
    have f11447 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R (G.R y)) := G.gpp (G.c f1722) (G.c f11364) (G.d f1718) (G.d f11432) (G.d f1099)
    have f11448 : G.Pos (G.R (G.R d)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp (G.c f1817) (G.c f11364) f1800 (G.d f11432) (G.d f1099)
    have f11451 : G.Pos (G.R (G.R e)) (G.R (G.R f)) (G.R (G.R y)) := G.gpp (G.c f1847) (G.c f11365) f1774 (G.d f11433) (G.d f1331)
    have g11467 : G.Pos b y f := by
      rcases G.gp mb mf my (Dis.n00 disbf) (Dis.n00 disby) (Dis.n00 disfy) with h | h
      · exfalso
        have f13029 : G.Pos b a y := G.gpm h (G.c hab.t1) f58 (G.c f11360) cf.d1
        have f13033 : G.Pos b u y := G.gpq (G.c ruf.u0) f13029 h (G.c cu.c1) f58
        have f13035 : G.Pos b v y := G.gpq (G.c rvf.u0) f13029 h (G.c cv.c1) f58
        have f13037 : G.Pos b w y := G.gpq (G.c rwf.u0) f13029 h (G.c cw.c1) f58
        have f13046 : G.Pos f a y := G.gpn (G.c f11373) (G.c f58) (G.c h) (G.c cf.d3) (G.d cf.d1)
        have f13050 : G.Pos f u y := G.gpp (G.c luf.u0) (G.c h) (G.d ruf.u0) f13046 (G.c f58)
        have f13052 : G.Pos f v y := G.gpp (G.c lvf.u0) (G.c h) (G.d rvf.u0) f13046 (G.c f58)
        have f13054 : G.Pos f w y := G.gpp (G.c lwf.u0) (G.c h) (G.d rwf.u0) f13046 (G.c f58)
        have f13098 : G.Pos a y u := G.gpp (G.c f13029) cu.c2 h11356 cu.c1 hab.t1
        have f13099 : G.Pos a y v := G.gpp (G.c f13029) cv.c2 h11356 cv.c1 hab.t1
        have f13100 : G.Pos a y w := G.gpp (G.c f13029) cw.c2 h11356 cw.c1 hab.t1
        have f13130 : G.Pos u y v := G.gpq (G.d f13098) ruv.u0 (G.d luv.u0) (G.c f13033) (G.d cu.c1)
        have f13131 : G.Pos u y w := G.gpq (G.d f13098) ruw.u0 (G.d luw.u0) (G.c f13033) (G.d cu.c1)
        have f13160 : G.Pos v y w := G.gpq (G.d f13099) rvw.u0 (G.d lvw.u0) (G.c f13035) (G.d cv.c1)
        exact G.no7 ma my mb mf mw mv mu
          ⟨(G.c f13029), (G.c f13046), f13100, f13099, f13098, (G.d f58), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d h), (G.d f13037), (G.d f13035), (G.d f13033), (G.d f13054), (G.d f13052), (G.d f13050), (G.c f13160), (G.c f13131), (G.c f13130), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
      · exact h
    have f11468 : G.Pos (G.R b) (G.R y) (G.R f) := G.rotP rfl rfl rfl g11467
    have f11469 : G.Pos (G.R (G.R b)) (G.R (G.R y)) (G.R (G.R f)) := G.rotP rfl rfl rfl f11468
    have g11470 : G.Pos b f (G.R (G.R y)) := by
      rcases G.gp mb mf (G.memR (G.memR my)) (Dis.n00 disbf) (Dis.n02 disby) (Dis.n02 disfy) with h | h
      · exact h
      · exfalso
        have f12567 : G.Pos (G.R b) y (G.R f) := G.rotP rfl (G.cube y).symm rfl h
        have f12568 : G.Pos b (G.R (G.R y)) (G.R a) := G.gpp (G.d f1856) cf.d1 h (G.c f11360) g11467
        have f12581 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl f12567
        have f12595 : G.Pos (G.R a) a (G.R (G.R y)) := G.gpp (G.d hab.t1) (G.d f1854) (G.d h11356) (G.d f12568) f11360
        have f12668 : G.Pos (G.R (G.R b)) (G.R y) a := G.gpp (G.d f816) f1429 f12581 (G.c g11359) f11469
        have f12672 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R d)) := G.gpp (G.d f816) f1817 f12581 f11432 f11469
        have f12673 : G.Pos (G.R (G.R b)) (G.R y) (G.R (G.R e)) := G.gpp (G.d f816) f1847 f12581 f11433 f11469
        have f12675 : G.Pos (G.R (G.R f)) (G.R y) a := G.gpq (G.d f12581) (G.c f11366) (G.d f1429) (G.d f834) (G.d f11469)
        have f12679 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R d)) := G.gpq (G.d f12581) (G.c f11448) (G.d f1817) (G.d f834) (G.d f11469)
        have f12680 : G.Pos (G.R (G.R f)) (G.R y) (G.R (G.R e)) := G.gpq (G.d f12581) (G.c f11451) (G.d f1847) (G.d f834) (G.d f11469)
        have f12765 : G.Pos a (G.R a) (G.R y) := G.gpm (G.d ta.t0) (G.c f12595) h11356 (G.d f814) (G.d f1853)
        have f12876 : G.Pos a (G.R (G.R d)) (G.R y) := G.gpq f1250 (G.d f12668) f12765 (G.c f1099) f992
        have f12878 : G.Pos a (G.R (G.R e)) (G.R y) := G.gpq f1468 (G.d f12668) f12765 (G.c f1331) f992
        have f12948 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R y) := G.gpp (G.c f1722) (G.c f12876) (G.d f1718) (G.d f12672) (G.d f1099)
        exact G.no7 ma (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR my) (G.memR (G.memR my))
          ⟨(G.c f1718), (G.d f1800), (G.c f1099), f12876, f11364, (G.d f1774), (G.c f1331), f12878, f11365, (G.c f1429), (G.d f12675), f11366, (G.d f12668), g11359, (G.d f814), (G.d f1776), (G.c f1722), f12948, f11447, (G.c f1817), (G.d f12679), f11448, (G.d f12672), (G.d f11432), (G.d f828), (G.c f1847), (G.d f12680), f11451, (G.d f12673), (G.d f11433), (G.d f831), (G.d f12581), (G.d f11469), (G.d f834), (G.d f816)⟩
    have g11473 : G.Pos b y (G.R f) := by
      rcases G.gp mb (G.memR mf) my (Dis.n01 disbf) (Dis.n00 disby) (Dis.n10 disfy) with h | h
      · exfalso
        have f12136 : G.Pos (G.R b) (G.R (G.R f)) (G.R y) := G.rotP rfl rfl rfl h
        have f12137 : G.Pos b a y := G.gpm h (G.c hab.t1) f85 (G.c f11360) f122
        have f12165 : G.Pos (G.R (G.R b)) f (G.R (G.R y)) := G.rotP rfl (G.cube f).symm rfl f12136
        have f12194 : G.Pos a y u := G.gpp (G.c f12137) cu.c2 h11356 cu.c1 hab.t1
        have f12199 : G.Pos a y f := G.gpp (G.c f12137) cf.d3 h11356 (G.d f58) hab.t1
        have f12365 : G.Pos f (G.R (G.R y)) a := G.gpp (G.c f12165) (G.c f58) (G.c g11470) (G.c f933) (G.c f964)
        have f12493 : G.Pos a u (G.R (G.R y)) := G.gpm (G.d f12365) f12194 luf.u0 (G.d f1853) f12199
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨f1286, (G.d f1442), f1423, f927, f12493, (G.c f1718), (G.d f1800), (G.c f1099), f11364, (G.d f1774), (G.c f1331), f11365, (G.c f1429), f11366, g11359, (G.c f1566), (G.c f1621), (G.c f1536), f11407, (G.c f1654), (G.c f1632), f11408, (G.c f1712), f11409, (G.d f11397), (G.d f1776), (G.c f1722), f11447, (G.c f1817), f11448, (G.d f11432), (G.c f1847), f11451, (G.d f11433), (G.d f11469)⟩
      · exact h
    have f11474 : G.Pos (G.R b) (G.R y) (G.R (G.R f)) := G.rotP rfl rfl rfl g11473
    have f11475 : G.Pos b y (G.R b) := G.gpp (G.c f11360) (G.d f884) g11473 hab.t2 f122
    have f11485 : G.Pos (G.R (G.R b)) (G.R (G.R y)) f := G.rotP rfl rfl (G.cube f).symm f11474
    have f11496 : G.Pos b (G.R b) (G.R (G.R y)) := G.gpm g11470 f11475 cf.d2 (G.d f1856) g11467
    have f11505 : G.Pos (G.R (G.R b)) (G.R (G.R y)) b := G.gpp (G.c g11359) (G.d f964) f11485 f912 (G.d f933)
    have f11523 : G.Pos b (G.R (G.R a)) (G.R (G.R y)) := G.gpq (G.d f82) (G.d f11505) f11496 (G.d f1166) (G.d f840)
    have g11776 : G.Pos u (G.R (G.R y)) v := by
      rcases G.gp mu mv (G.memR (G.memR my)) (Dis.n00 disuv) (Dis.n02 disuy) (Dis.n02 disvy) with h | h
      · exfalso
        have f12048 : G.Pos u (G.R (G.R y)) a := G.gpm (G.c f995) h (G.d f11382) (G.d luv.u0) f1182
        exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
          ⟨f1286, (G.d f1442), f1423, f927, (G.d f12048), (G.c f1718), (G.d f1800), (G.c f1099), f11364, (G.d f1774), (G.c f1331), f11365, (G.c f1429), f11366, g11359, (G.c f1566), (G.c f1621), (G.c f1536), f11407, (G.c f1654), (G.c f1632), f11408, (G.c f1712), f11409, (G.d f11397), (G.d f1776), (G.c f1722), f11447, (G.c f1817), f11448, (G.d f11432), (G.c f1847), f11451, (G.d f11433), (G.d f11469)⟩
      · exact h
    have f11778 : G.Pos u (G.R (G.R y)) b := G.gpn (G.d f1175) g11776 ruv.u0 (G.d f11382) f1182
    have f11779 : G.Pos u (G.R (G.R y)) w := G.gpn f1183 g11776 buvw.u0 (G.d f11382) f1182
    have f11780 : G.Pos u (G.R (G.R y)) f := G.gpn (G.c f1179) g11776 buvf.u0 (G.d f11382) f1182
    have f11781 : G.Pos v (G.R (G.R y)) b := G.gpm (G.d ruv.u0) (G.d f11385) (G.d g11776) (G.d f1176) (G.c f1182)
    have f11782 : G.Pos v (G.R (G.R y)) w := G.gpm (G.d buvw.u0) (G.d f11385) (G.d g11776) f1189 (G.c f1182)
    have f11785 : G.Pos v (G.R (G.R y)) f := G.gpm (G.d buvf.u0) (G.d f11385) (G.d g11776) (G.c f1180) (G.c f1182)
    have f11795 : G.Pos b w (G.R (G.R y)) := G.gpq f1177 (G.d f11778) f11523 (G.c ruw.u0) f1175
    have f11804 : G.Pos w (G.R (G.R y)) f := G.gpm (G.d buwf.u0) (G.d f11388) (G.d f11779) (G.c f1181) (G.c f1183)
    have g11887 : G.Pos a (G.R a) (G.R (G.R y)) := by
      rcases G.gp ma (G.memR ma) (G.memR (G.memR my)) (rne01 na) (Dis.n02 disay) (Dis.n12 disay) with h | h
      · exact h
      · exfalso
        have f12004 : G.Pos a (G.R (G.R y)) b := G.gpn f1128 h hab.t1 (G.d f11358) (G.d f161)
        have f12005 : G.Pos a (G.R (G.R y)) u := G.gpn f995 h cu.c2 (G.d f11358) (G.d f161)
        have f12006 : G.Pos a (G.R (G.R y)) v := G.gpn f994 h cv.c2 (G.d f11358) (G.d f161)
        have f12007 : G.Pos a (G.R (G.R y)) w := G.gpn f1029 h cw.c2 (G.d f11358) (G.d f161)
        have f12010 : G.Pos a (G.R (G.R y)) f := G.gpn f1130 h cf.d3 (G.d f11358) (G.d f161)
        exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
          ⟨f12004, f12010, f12007, f12006, f12005, (G.d f58), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g11470), (G.d f11795), (G.c f11781), (G.c f11778), (G.c f11804), (G.c f11785), (G.c f11780), (G.c f11782), (G.c f11779), (G.c g11776), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩
    have g11935 : G.Pos a (G.R (G.R y)) b := by
      rcases G.gp ma mb (G.memR (G.memR my)) (Dis.n00 disab) (Dis.n02 disay) (Dis.n02 disby) with h | h
      · exfalso
        have f11963 : G.Pos a u (G.R (G.R y)) := G.gpq cu.c1 g11887 h cu.c2 hab.t1
        have f11964 : G.Pos a v (G.R (G.R y)) := G.gpq cv.c1 g11887 h cv.c2 hab.t1
        have f11965 : G.Pos a w (G.R (G.R y)) := G.gpq cw.c1 g11887 h cw.c2 hab.t1
        have f11968 : G.Pos a f (G.R (G.R y)) := G.gpq (G.d f58) g11887 h cf.d3 hab.t1
        exact G.no7 ma mb mf mw mv mu (G.memR (G.memR my))
          ⟨(G.d f58), cw.c1, cv.c1, cu.c1, h, lwf.u0, lvf.u0, luf.u0, f11968, lvw.u0, luw.u0, f11965, luv.u0, f11964, f11963, (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), g11470, (G.c rvw.u0), (G.c ruw.u0), f11795, (G.c ruv.u0), (G.d f11781), (G.d f11778), (G.c bvwf.u0), (G.c buwf.u0), (G.d f11804), (G.c buvf.u0), (G.d f11785), (G.d f11780), (G.c buvw.u0), (G.d f11782), (G.d f11779), (G.d g11776)⟩
      · exact h
    rcases G.gp ma mu (G.memR (G.memR my)) (Dis.n00 disau) (Dis.n02 disay) (Dis.n02 disuy) with h | h
    · exact G.no7 ma mu (G.memR (G.memR md)) (G.memR (G.memR me)) (G.memR (G.memR mf)) (G.memR (G.memR mb)) (G.memR (G.memR my))
        ⟨f1286, (G.d f1442), f1423, f927, h, (G.c f1718), (G.d f1800), (G.c f1099), f11364, (G.d f1774), (G.c f1331), f11365, (G.c f1429), f11366, g11359, (G.c f1566), (G.c f1621), (G.c f1536), f11407, (G.c f1654), (G.c f1632), f11408, (G.c f1712), f11409, (G.d f11397), (G.d f1776), (G.c f1722), f11447, (G.c f1817), f11448, (G.d f11432), (G.c f1847), f11451, (G.d f11433), (G.d f11469)⟩
    · have f11946 : G.Pos a (G.R (G.R y)) v := G.gpn cv.c2 h luv.u0 g11887 cu.c2
      have f11947 : G.Pos a (G.R (G.R y)) w := G.gpn cw.c2 h luw.u0 g11887 cu.c2
      have f11950 : G.Pos a (G.R (G.R y)) f := G.gpn cf.d3 h luf.u0 g11887 cu.c2
      exact G.no7 ma (G.memR (G.memR my)) mb mf mw mv mu
        ⟨g11935, f11950, f11947, f11946, h, (G.d f58), cw.c1, cv.c1, cu.c1, lwf.u0, lvf.u0, luf.u0, lvw.u0, luw.u0, luv.u0, (G.d g11470), (G.d f11795), (G.c f11781), (G.c f11778), (G.c f11804), (G.c f11785), (G.c f11780), (G.c f11782), (G.c f11779), (G.c g11776), (G.c rwf.u0), (G.c rvf.u0), (G.c ruf.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bvwf.u0), (G.c buwf.u0), (G.c buvf.u0), (G.c buvw.u0)⟩

end ErdosSzekeres.CapOrbit
