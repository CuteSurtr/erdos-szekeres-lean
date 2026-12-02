import CapSignBase

/-!
# Sign derivations (generated)

Every lemma below is a chain of three-term Grassmann-Pluecker steps (`gpp`, `gpq`) and rotations (`rotP`)
written out as explicit terms. The generator only searches; the kernel checks every step.
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Width four. Heptagon: b0, y0, x0, w0, v0, u0, a0. -/
theorem sg_no_CCCCC (G : Geo Pt) {a b u v w x y : Pt}
    (cu : Ccap G a b u)
    (cv : Ccap G a b v)
    (cw : Ccap G a b w)
    (cx : Ccap G a b x)
    (cy : Ccap G a b y)
    (luv : Sup G a v u)
    (ruv : Sup G u b v)
    (buvw : Sup G u w v)
    (buvx : Sup G u x v)
    (buvy : Sup G u y v)
    (luw : Sup G a w u)
    (ruw : Sup G u b w)
    (buwx : Sup G u x w)
    (buwy : Sup G u y w)
    (lux : Sup G a x u)
    (rux : Sup G u b x)
    (buxy : Sup G u y x)
    (luy : Sup G a y u)
    (ruy : Sup G u b y)
    (lvw : Sup G a w v)
    (rvw : Sup G v b w)
    (bvwx : Sup G v x w)
    (bvwy : Sup G v y w)
    (lvx : Sup G a x v)
    (rvx : Sup G v b x)
    (bvxy : Sup G v y x)
    (lvy : Sup G a y v)
    (rvy : Sup G v b y)
    (lwx : Sup G a x w)
    (rwx : Sup G w b x)
    (bwxy : Sup G w y x)
    (lwy : Sup G a y w)
    (rwy : Sup G w b y)
    (lxy : Sup G a y x)
    (rxy : Sup G x b y) :
    Hept G b y x w v u a := by
  exact ⟨(G.c rxy.u0), (G.c rwy.u0), (G.c rvy.u0), (G.c ruy.u0), (G.c cy.c1), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c cx.c1), (G.c rvw.u0), (G.c ruw.u0), (G.c cw.c1), (G.c ruv.u0), (G.c cv.c1), (G.c cu.c1), (G.c bwxy.u0), (G.c bvxy.u0), (G.c buxy.u0), (G.c lxy.u0), (G.c bvwy.u0), (G.c buwy.u0), (G.c lwy.u0), (G.c buvy.u0), (G.c lvy.u0), (G.c luy.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c lwx.u0), (G.c buvx.u0), (G.c lvx.u0), (G.c lux.u0), (G.c buvw.u0), (G.c lvw.u0), (G.c luw.u0), (G.c luv.u0)⟩

/-- Width four. Cap families exchanged. Heptagon: a1, y0, x0, w0, v0, u0, b0. -/
theorem sg_no_DDDDD (G : Geo Pt) {a b u v w x y : Pt}
    (cu : Dcap G a b u)
    (cv : Dcap G a b v)
    (cw : Dcap G a b w)
    (cx : Dcap G a b x)
    (cy : Dcap G a b y)
    (lyx : Sup G a x y)
    (ryx : Sup G b y x)
    (byxw : Sup G w y x)
    (byxv : Sup G v y x)
    (byxu : Sup G u y x)
    (lyw : Sup G a w y)
    (ryw : Sup G b y w)
    (bywv : Sup G v y w)
    (bywu : Sup G u y w)
    (lyv : Sup G a v y)
    (ryv : Sup G b y v)
    (byvu : Sup G u y v)
    (lyu : Sup G a u y)
    (ryu : Sup G b y u)
    (lxw : Sup G a w x)
    (rxw : Sup G b x w)
    (bxwv : Sup G v x w)
    (bxwu : Sup G u x w)
    (lxv : Sup G a v x)
    (rxv : Sup G b x v)
    (bxvu : Sup G u x v)
    (lxu : Sup G a u x)
    (rxu : Sup G b x u)
    (lwv : Sup G a v w)
    (rwv : Sup G b w v)
    (bwvu : Sup G u w v)
    (lwu : Sup G a u w)
    (rwu : Sup G b w u)
    (lvu : Sup G a u v)
    (rvu : Sup G b v u) :
    Hept G (G.R a) y x w v u b := by
  exact ⟨(G.c lyx.v0), (G.c lyw.v0), (G.c lyv.v0), (G.c lyu.v0), (G.c cy.d1), (G.c lxw.v0), (G.c lxv.v0), (G.c lxu.v0), (G.c cx.d1), (G.c lwv.v0), (G.c lwu.v0), (G.c cw.d1), (G.c lvu.v0), (G.c cv.d1), (G.c cu.d1), (G.c byxw.u0), (G.c byxv.u0), (G.c byxu.u0), (G.c ryx.u0), (G.c bywv.u0), (G.c bywu.u0), (G.c ryw.u0), (G.c byvu.u0), (G.c ryv.u0), (G.c ryu.u0), (G.c bxwv.u0), (G.c bxwu.u0), (G.c rxw.u0), (G.c bxvu.u0), (G.c rxv.u0), (G.c rxu.u0), (G.c bwvu.u0), (G.c rwv.u0), (G.c rwu.u0), (G.c rvu.u0)⟩

/-- End insertion. Heptagon: a0, b0, d0, x0, w0, v0, u0. -/
theorem sg_no_CCCCD (G : Geo Pt) {a b u v w x d : Pt}
    (nb : G.Pos G.O b (G.R b))
    (hab : Hx G a b)
    (cu : Ccap G a b u)
    (cv : Ccap G a b v)
    (cw : Ccap G a b w)
    (cx : Ccap G a b x)
    (cd : Dcap G a b d)
    (luv : Sup G a v u)
    (ruv : Sup G u b v)
    (buvw : Sup G u w v)
    (buvx : Sup G u x v)
    (buvd : Sup G u d v)
    (luw : Sup G a w u)
    (ruw : Sup G u b w)
    (buwx : Sup G u x w)
    (buwd : Sup G u d w)
    (lux : Sup G a x u)
    (rux : Sup G u b x)
    (buxd : Sup G u d x)
    (lud : Sup G a d u)
    (rud : Sup G u b d)
    (lvw : Sup G a w v)
    (rvw : Sup G v b w)
    (bvwx : Sup G v x w)
    (bvwd : Sup G v d w)
    (lvx : Sup G a x v)
    (rvx : Sup G v b x)
    (bvxd : Sup G v d x)
    (lvd : Sup G a d v)
    (rvd : Sup G v b d)
    (lwx : Sup G a x w)
    (rwx : Sup G w b x)
    (bwxd : Sup G w d x)
    (lwd : Sup G a d w)
    (rwd : Sup G w b d)
    (lxd : Sup G a d x)
    (rxd : Sup G x b d) :
    Hept G a b d x w v u := by
  have f0 : G.Pos b d G.O := G.gpq cd.d1 (G.c nb) (G.c hab.o2) cd.d2 hab.t2
  have f1 : G.Pos b d a := G.gpq cd.d1 (G.d hab.o1) (G.c hab.t1) f0 (G.c hab.o2)
  exact ⟨(G.d f1), cx.c1, cw.c1, cv.c1, cu.c1, lxd.u0, lwd.u0, lvd.u0, lud.u0, lwx.u0, lvx.u0, lux.u0, lvw.u0, luw.u0, luv.u0, (G.c rxd.u0), (G.c rwd.u0), (G.c rvd.u0), (G.c rud.u0), (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c rvw.u0), (G.c ruw.u0), (G.c ruv.u0), (G.c bwxd.u0), (G.c bvxd.u0), (G.c buxd.u0), (G.c bvwd.u0), (G.c buwd.u0), (G.c buvd.u0), (G.c bvwx.u0), (G.c buwx.u0), (G.c buvx.u0), (G.c buvw.u0)⟩

/-- End insertion. Cap families exchanged. Heptagon: b0, a1, d1, x0, w0, v0, u0. -/
theorem sg_no_CDDDD (G : Geo Pt) {a b u v w x d : Pt}
    (na : G.Pos G.O a (G.R a))
    (hab : Hx G a b)
    (cu : Dcap G a b u)
    (cv : Dcap G a b v)
    (cw : Dcap G a b w)
    (cx : Dcap G a b x)
    (cd : Ccap G a b d)
    (ldx : Sup G a x d)
    (rdx : Sup G d b x)
    (bdxw : Sup G d w x)
    (bdxv : Sup G d v x)
    (bdxu : Sup G d u x)
    (ldw : Sup G a w d)
    (rdw : Sup G d b w)
    (bdwv : Sup G d v w)
    (bdwu : Sup G d u w)
    (ldv : Sup G a v d)
    (rdv : Sup G d b v)
    (bdvu : Sup G d u v)
    (ldu : Sup G a u d)
    (rdu : Sup G d b u)
    (lxw : Sup G a w x)
    (rxw : Sup G b x w)
    (bxwv : Sup G v x w)
    (bxwu : Sup G u x w)
    (lxv : Sup G a v x)
    (rxv : Sup G b x v)
    (bxvu : Sup G u x v)
    (lxu : Sup G a u x)
    (rxu : Sup G b x u)
    (lwv : Sup G a v w)
    (rwv : Sup G b w v)
    (bwvu : Sup G u w v)
    (lwu : Sup G a u w)
    (rwu : Sup G b w u)
    (lvu : Sup G a u v)
    (rvu : Sup G b v u) :
    Hept G b (G.R a) (G.R d) x w v u := by
  have f0 : G.Pos (G.R a) (G.R b) (G.R d) := G.rotP rfl rfl rfl cd.c1
  have f1 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f2 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c cx.d1) (G.d hab.o2) (G.d cx.d3) (G.d hab.t1)
  have f3 : G.Pos (G.R a) (G.R b) x := G.gpp (G.c f1) (G.c cx.d1) (G.c hab.t2) f2 (G.d hab.o2)
  have f4 : G.Pos (G.R a) (G.R d) b := G.gpq f0 (G.c cx.d1) (G.c hab.t2) (G.c ldx.v1) f3
  exact ⟨(G.d f4), cx.d1, cw.d1, cv.d1, cu.d1, rdx.v0, rdw.v0, rdv.v0, rdu.v0, rxw.u0, rxv.u0, rxu.u0, rwv.u0, rwu.u0, rvu.u0, (G.c ldx.v1), (G.c ldw.v1), (G.c ldv.v1), (G.c ldu.v1), (G.c lxw.v0), (G.c lxv.v0), (G.c lxu.v0), (G.c lwv.v0), (G.c lwu.v0), (G.c lvu.v0), (G.c bdxw.v0), (G.c bdxv.v0), (G.c bdxu.v0), (G.c bdwv.v0), (G.c bdwu.v0), (G.c bdvu.v0), (G.c bxwv.u0), (G.c bxwu.u0), (G.c bxvu.u0), (G.c bwvu.u0)⟩

/-- End insertion. Heptagon: a0, b0, x0, w0, v0, u0, d2. -/
theorem sg_no_DCCCC (G : Geo Pt) {a b u v w x d : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nu : G.Pos G.O u (G.R u))
    (hab : Hx G a b)
    (cu : Ccap G a b u)
    (cv : Ccap G a b v)
    (cw : Ccap G a b w)
    (cx : Ccap G a b x)
    (cd : Dcap G a b d)
    (ldu : Sup G a u d)
    (rdu : Sup G b d u)
    (qdu : Hx G u d)
    (bduv : Sup G v d u)
    (bduw : Sup G w d u)
    (bdux : Sup G x d u)
    (ldv : Sup G a v d)
    (rdv : Sup G b d v)
    (qdv : Hx G v d)
    (bdvw : Sup G w d v)
    (bdvx : Sup G x d v)
    (ldw : Sup G a w d)
    (rdw : Sup G b d w)
    (bdwx : Sup G x d w)
    (ldx : Sup G a x d)
    (rdx : Sup G b d x)
    (qdx : Hx G x d)
    (luv : Sup G a v u)
    (ruv : Sup G u b v)
    (buvw : Sup G u w v)
    (buvx : Sup G u x v)
    (luw : Sup G a w u)
    (ruw : Sup G u b w)
    (buwx : Sup G u x w)
    (lux : Sup G a x u)
    (rux : Sup G u b x)
    (lvw : Sup G a w v)
    (rvw : Sup G v b w)
    (bvwx : Sup G v x w)
    (lvx : Sup G a x v)
    (rvx : Sup G v b x)
    (lwx : Sup G a x w)
    (rwx : Sup G w b x) :
    Hept G a b x w v u (G.R (G.R d)) := by
  have f0 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl cd.d1
  have f1 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f0
  have f2 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f3 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f2
  have f4 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl cd.d3
  have f5 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f4
  have f6 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f7 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f8 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f9 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f7 (G.d hab.o2) (G.c hab.t2) (G.c f6) (G.c f8)
  have f10 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c cd.d1) (G.d hab.o2) (G.d cd.d3) (G.d hab.t1)
  have f11 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp (G.c f6) (G.c cd.d1) f9 f10 (G.d hab.o2)
  have f12 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f6) (G.d cd.d3) f11 (G.d na) f10
  have f13 : G.Pos a u G.O := G.gpq cu.c1 (G.c na) (G.c hab.o1) cu.c2 hab.t1
  have f14 : G.Pos a d G.O := G.gpq ldu.u0 (G.c na) f13 cd.d3 cu.c2
  have f15 : G.Pos a b d := G.gpp cu.c1 f14 (G.c hab.o1) ldu.u0 f13
  have f16 : G.Pos b (G.R u) a := G.gpq rdu.u1 (G.c cv.c1) (G.c f15) ruv.v0 rdv.u0
  have f17 : G.Pos b (G.R v) a := G.gpq rdv.u1 (G.c cu.c1) (G.c f15) (G.c ruv.u1) rdu.u0
  have f18 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f19 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f18
  have f20 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f7
  have f21 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f22 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f8
  have f23 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f19) (G.d f2) (G.c f20) (G.d f21) (G.d f22)
  have f24 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f25 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f8) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f26 : G.Pos a d (G.R b) := G.gpq f15 (G.d f25) (G.d f24) cd.d3 hab.t1
  have f27 : G.Pos (G.R b) b (G.R v) := G.rotP rfl (G.cube b).symm rfl cv.c3
  have f28 : G.Pos (G.R b) a (G.R v) := G.gpp (G.c f24) (G.c rdv.v1) (G.d f26) f27 (G.d cd.d2)
  have f29 : G.Pos a (G.R v) (G.R (G.R b)) := G.gpq (G.d f17) (G.c f23) (G.c f3) (G.c f28) (G.d f24)
  have f30 : G.Pos d (G.R v) a := G.gpp (G.c qdv.o2) (G.d ldu.u0) bduv.v0 (G.c f14) (G.d qdu.o1)
  have f31 : G.Pos (G.R v) a (G.R u) := G.gpp (G.c f17) (G.c bduv.v1) (G.c f30) (G.d ruv.v1) (G.d rdv.u1)
  have f32 : G.Pos a (G.R u) (G.R (G.R b)) := G.gpq (G.d f16) f29 (G.c f3) (G.c f31) (G.d f17)
  have f33 : G.Pos (G.R a) (G.R u) (G.R d) := G.rotP rfl rfl rfl ldu.u0
  have f34 : G.Pos G.O u (G.R a) := G.gpq (G.d f13) (G.c f10) na qdu.o1 (G.d f14)
  have f35 : G.Pos u (G.R a) (G.R u) := G.gpp ldu.v0 (G.c nu) (G.c f34) qdu.t1 (G.c qdu.o1)
  have f36 : G.Pos b (G.R a) u := G.gpp cd.d1 (G.c cu.c1) (G.c hab.t1) rdu.u0 (G.c f15)
  have f37 : G.Pos (G.R a) (G.R (G.R a)) u := G.gpp f11 (G.c f36) f9 (G.c ldu.v0) (G.c cd.d1)
  have f38 : G.Pos (G.R a) (G.R d) a := G.gpp f4 (G.d cu.c2) (G.c ldu.v1) f12 f37
  have f39 : G.Pos (G.R a) (G.R u) a := G.gpp f33 (G.d cu.c2) (G.c f35) f38 (G.c ldu.v1)
  have f40 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq hab.t1 f32 (G.c f3) (G.d f39) (G.d f16)
  have f41 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpp (G.d f12) (G.c f1) f40 (G.d f5) (G.d f20)
  have f42 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f6
  have f43 : G.Pos a G.O (G.R (G.R d)) := G.gpq (G.c na) (G.d f5) f41 (G.d f42) (G.d f12)
  have f44 : G.Pos a b (G.R (G.R d)) := G.gpp (G.c hab.o1) (G.c f1) (G.c f3) f43 (G.d f19)
  have f45 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R x)) := G.rotP rfl rfl rfl rdx.v1
  have f46 : G.Pos (G.R (G.R d)) b x := G.rotP rfl (G.cube b).symm (G.cube x).symm f45
  have f47 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R w)) := G.rotP rfl rfl rfl rdw.v1
  have f48 : G.Pos (G.R (G.R d)) b w := G.rotP rfl (G.cube b).symm (G.cube w).symm f47
  have f49 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R v)) := G.rotP rfl rfl rfl rdv.v1
  have f50 : G.Pos (G.R (G.R d)) b v := G.rotP rfl (G.cube b).symm (G.cube v).symm f49
  have f51 : G.Pos (G.R d) (G.R (G.R b)) (G.R (G.R u)) := G.rotP rfl rfl rfl rdu.v1
  have f52 : G.Pos (G.R (G.R d)) b u := G.rotP rfl (G.cube b).symm (G.cube u).symm f51
  have f53 : G.Pos (G.R d) (G.R (G.R x)) (G.R (G.R w)) := G.rotP rfl rfl rfl bdwx.v1
  have f54 : G.Pos (G.R (G.R d)) x w := G.rotP rfl (G.cube x).symm (G.cube w).symm f53
  have f55 : G.Pos (G.R d) (G.R (G.R x)) (G.R (G.R v)) := G.rotP rfl rfl rfl bdvx.v1
  have f56 : G.Pos (G.R (G.R d)) x v := G.rotP rfl (G.cube x).symm (G.cube v).symm f55
  have f57 : G.Pos (G.R d) (G.R (G.R x)) (G.R (G.R u)) := G.rotP rfl rfl rfl bdux.v1
  have f58 : G.Pos (G.R (G.R d)) x u := G.rotP rfl (G.cube x).symm (G.cube u).symm f57
  have f59 : G.Pos v w (G.R x) := G.gpq rvw.u0 (G.d bdvx.v0) rvx.u1 (G.d bdvw.u0) (G.d rdv.u0)
  have f60 : G.Pos (G.R d) (G.R (G.R w)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduw.v1
  have f61 : G.Pos (G.R (G.R d)) w u := G.rotP rfl (G.cube w).symm (G.cube u).symm f60
  have f62 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f8) (G.c cd.d1) (G.c hab.t2) f10 (G.d hab.o2)
  have f63 : G.Pos (G.R a) (G.R u) (G.R (G.R a)) := G.rotP rfl rfl rfl cu.c2
  have f64 : G.Pos (G.R a) (G.R u) d := G.gpp f63 (G.c ldu.v0) (G.c f35) f11 f37
  have f65 : G.Pos d (G.R a) (G.R x) := G.gpp (G.d f62) bdux.v1 (G.d f64) rdx.v1 rdu.v1
  have f66 : G.Pos b (G.R x) a := G.gpq rdx.u1 (G.c cu.c1) (G.c f15) (G.c rux.u1) rdu.u0
  have f67 : G.Pos b (G.R a) (G.R x) := G.gpp cd.d1 f66 (G.c hab.t1) rdx.u1 (G.c f15)
  have f68 : G.Pos (G.R x) (G.R u) (G.R a) := G.gpq (G.d rux.v1) (G.d f65) (G.d f67) (G.c bdux.v1) (G.d rdx.u1)
  have f69 : G.Pos u v (G.R x) := G.gpq ruv.u0 (G.d bdux.v0) rux.u1 (G.d bduv.u0) (G.d rdu.u0)
  have f70 : G.Pos v (G.R a) (G.R x) := G.gpp ldv.v0 (G.c f69) luv.v0 (G.d bdvx.v0) bduv.u0
  have f71 : G.Pos (G.R a) (G.R x) (G.R d) := G.gpp (G.d f68) (G.c ldv.v1) (G.c f70) f33 (G.c luv.v1)
  have f72 : G.Pos u w (G.R x) := G.gpq ruw.u0 (G.d bdux.v0) rux.u1 (G.d bduw.u0) (G.d rdu.u0)
  have f73 : G.Pos w (G.R a) (G.R x) := G.gpp ldw.v0 (G.c f72) luw.v0 (G.d bdwx.v0) bduw.u0
  have f74 : G.Pos (G.R a) (G.R x) a := G.gpp f71 (G.d cw.c2) (G.c f73) f38 (G.c ldw.v1)
  have f75 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f18) (G.d hab.t2) (G.c f7) (G.d nb) (G.d f8)
  have f76 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f75 (G.c f62) (G.c f7) (G.d cd.d2) (G.d hab.t2)
  have f77 : G.Pos (G.R b) b (G.R x) := G.rotP rfl (G.cube b).symm rfl cx.c3
  have f78 : G.Pos (G.R b) (G.R (G.R a)) (G.R x) := G.gpp f75 (G.c rdx.v1) f76 f77 (G.d cd.d2)
  have f79 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f22) (G.d f7) (G.c f2) (G.d f6) (G.d f18)
  have f80 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f20 (G.d f7) (G.c f2) (G.c f12) f79
  have f81 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl cx.c2
  have f82 : G.Pos (G.R (G.R a)) a (G.R x) := G.gpp (G.c f12) (G.c f78) f80 (G.d f81) (G.d f7)
  have f83 : G.Pos a (G.R x) (G.R (G.R d)) := G.gpq (G.d f74) (G.d f5) f41 (G.c f82) (G.d f12)
  have f84 : G.Pos d (G.R u) a := G.gpp (G.c qdu.o2) (G.d ldu.u0) (G.c qdu.t1) (G.c f14) (G.d qdu.o1)
  have f85 : G.Pos a d (G.R (G.R b)) := G.gpq f15 f29 (G.c f3) (G.d f30) (G.d f17)
  have f86 : G.Pos (G.R b) b (G.R u) := G.rotP rfl (G.cube b).symm rfl cu.c3
  have f87 : G.Pos (G.R b) (G.R (G.R a)) (G.R u) := G.gpp f75 (G.c rdu.v1) f76 f86 (G.d cd.d2)
  have f88 : G.Pos (G.R (G.R a)) a (G.R u) := G.gpp (G.c f12) (G.c f87) f80 (G.d f63) (G.d f7)
  have f89 : G.Pos a (G.R u) (G.R (G.R d)) := G.gpq (G.d f39) (G.d f5) f41 (G.c f88) (G.d f12)
  have f90 : G.Pos a d (G.R (G.R d)) := G.gpp (G.d f84) (G.c f1) f85 f89 f32
  have f91 : G.Pos d (G.R x) a := G.gpp (G.c qdx.o2) (G.d ldu.u0) bdux.v0 (G.c f14) (G.d qdu.o1)
  have f92 : G.Pos (G.R a) (G.R u) (G.R (G.R d)) := G.rotP rfl rfl rfl ldu.u1
  have f93 : G.Pos (G.R u) (G.R (G.R d)) d := G.gpp (G.c f89) (G.c f64) (G.c f92) (G.c f84) (G.c f39)
  have f94 : G.Pos d (G.R x) (G.R (G.R d)) := G.gpp bdux.v1 (G.c f90) f91 (G.d f93) f84
  have f95 : G.Pos w (G.R x) a := G.gpq (G.d bdwx.v0) (G.c luw.u0) (G.c ldw.u0) (G.c f72) bduw.u0
  have f96 : G.Pos (G.R x) (G.R (G.R d)) w := G.gpp (G.c f83) (G.c bdwx.v0) (G.c f94) (G.c f95) (G.c f91)
  have f97 : G.Pos w v (G.R (G.R d)) := G.gpq (G.c f59) (G.c f61) (G.d f96) (G.c buvw.u0) (G.c f72)
  have f98 : G.Pos (G.R d) (G.R (G.R v)) (G.R (G.R u)) := G.rotP rfl rfl rfl bduv.v1
  have f99 : G.Pos (G.R (G.R d)) v u := G.rotP rfl (G.cube v).symm (G.cube u).symm f98
  exact ⟨cx.c1, cw.c1, cv.c1, cu.c1, f44, lwx.u0, lvx.u0, lux.u0, ldx.u2, lvw.u0, luw.u0, ldw.u2, luv.u0, ldv.u2, ldu.u2, (G.c rwx.u0), (G.c rvx.u0), (G.c rux.u0), (G.c f46), (G.c rvw.u0), (G.c ruw.u0), (G.c f48), (G.c ruv.u0), (G.c f50), (G.c f52), (G.c bvwx.u0), (G.c buwx.u0), (G.c f54), (G.c buvx.u0), (G.c f56), (G.c f58), (G.c buvw.u0), f97, (G.c f61), (G.c f99)⟩

/-- End insertion. Cap families exchanged. Heptagon: b0, a1, x0, w0, v0, u0, d0. -/
theorem sg_no_DDDDC (G : Geo Pt) {a b u v w x d : Pt}
    (na : G.Pos G.O a (G.R a))
    (hab : Hx G a b)
    (cu : Dcap G a b u)
    (cv : Dcap G a b v)
    (cw : Dcap G a b w)
    (cx : Dcap G a b x)
    (cd : Ccap G a b d)
    (lxw : Sup G a w x)
    (rxw : Sup G b x w)
    (bxwv : Sup G v x w)
    (bxwu : Sup G u x w)
    (bxwd : Sup G d x w)
    (lxv : Sup G a v x)
    (rxv : Sup G b x v)
    (bxvu : Sup G u x v)
    (bxvd : Sup G d x v)
    (lxu : Sup G a u x)
    (rxu : Sup G b x u)
    (bxud : Sup G d x u)
    (lxd : Sup G a d x)
    (rxd : Sup G b x d)
    (lwv : Sup G a v w)
    (rwv : Sup G b w v)
    (bwvu : Sup G u w v)
    (bwvd : Sup G d w v)
    (lwu : Sup G a u w)
    (rwu : Sup G b w u)
    (bwud : Sup G d w u)
    (lwd : Sup G a d w)
    (rwd : Sup G b w d)
    (lvu : Sup G a u v)
    (rvu : Sup G b v u)
    (bvud : Sup G d v u)
    (lvd : Sup G a d v)
    (rvd : Sup G b v d)
    (lud : Sup G a d u)
    (rud : Sup G b u d) :
    Hept G b (G.R a) x w v u d := by
  have f0 : G.Pos a d G.O := G.gpq cd.c1 (G.c na) (G.c hab.o1) cd.c2 hab.t1
  have f1 : G.Pos a u G.O := G.gpq lud.u0 (G.c na) f0 cu.d3 cd.c2
  have f2 : G.Pos a b u := G.gpp cd.c1 f1 (G.c hab.o1) lud.u0 f0
  have f3 : G.Pos b (G.R a) d := G.gpp cu.d1 (G.c cd.c1) (G.c hab.t1) rud.u0 (G.c f2)
  exact ⟨cx.d1, cw.d1, cv.d1, cu.d1, f3, rxw.u0, rxv.u0, rxu.u0, rxd.u0, rwv.u0, rwu.u0, rwd.u0, rvu.u0, rvd.u0, rud.u0, (G.c lxw.v0), (G.c lxv.v0), (G.c lxu.v0), (G.c lxd.v0), (G.c lwv.v0), (G.c lwu.v0), (G.c lwd.v0), (G.c lvu.v0), (G.c lvd.v0), (G.c lud.v0), (G.c bxwv.u0), (G.c bxwu.u0), (G.c bxwd.u0), (G.c bxvu.u0), (G.c bxvd.u0), (G.c bxud.u0), (G.c bwvu.u0), (G.c bwvd.u0), (G.c bwud.u0), (G.c bvud.u0)⟩

end ErdosSzekeres.CapOrbit
