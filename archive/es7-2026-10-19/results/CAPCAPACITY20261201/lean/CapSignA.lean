import CapSignBase

/-!
# Sign derivations (generated)

Every lemma below is a chain of three-term Grassmann-Pluecker steps (`gpp`, `gpq`) and rotations (`rotP`)
written out as explicit terms. The generator only searches; the kernel checks every step.
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- All points of both orbits lie on or to the left of the edges of their hexagon. -/
theorem hx_support (G : Geo Pt) {x z : Pt}
    (nx : G.Pos G.O x (G.R x))
    (nz : G.Pos G.O z (G.R z))
    (h : Hx G x z) :
    G.Pos x z (G.R z) ∧ G.Pos x z (G.R (G.R x)) ∧ G.Pos x z (G.R (G.R z)) ∧ G.Pos z (G.R x) (G.R (G.R x)) ∧ G.Pos z (G.R x) (G.R (G.R z)) := by
  have f0 : G.Pos z (G.R z) x := G.gpq h.t2 (G.d h.o1) (G.c h.t1) (G.c nz) (G.c h.o2)
  have f1 : G.Pos (G.R x) (G.R z) (G.R (G.R x)) := G.rotP rfl rfl rfl h.t1
  have f2 : G.Pos (G.R (G.R x)) (G.R (G.R z)) x := G.rotP rfl rfl (G.cube x).symm f1
  have f3 : G.Pos (G.R z) (G.R (G.R x)) (G.R (G.R z)) := G.rotP rfl rfl rfl h.t2
  have f4 : G.Pos (G.R (G.R z)) x z := G.rotP rfl (G.cube x).symm (G.cube z).symm f3
  have f5 : G.Pos G.O (G.R x) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl nx
  have f6 : G.Pos G.O (G.R (G.R x)) x := G.rotP G.RO.symm rfl (G.cube x).symm f5
  have f7 : G.Pos G.O (G.R z) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl h.o2
  have f8 : G.Pos G.O (G.R (G.R z)) x := G.rotP G.RO.symm rfl (G.cube x).symm f7
  have f9 : G.Pos x z (G.R (G.R x)) := G.gpp (G.c h.o1) (G.d f2) (G.c f4) (G.d f6) (G.d f8)
  have f10 : G.Pos G.O (G.R x) (G.R z) := G.rotP G.RO.symm rfl rfl h.o1
  have f11 : G.Pos (G.R x) (G.R (G.R x)) z := G.gpq f1 (G.d h.o2) (G.c h.t2) (G.c f5) (G.c f10)
  have f12 : G.Pos G.O (G.R (G.R x)) (G.R (G.R z)) := G.rotP G.RO.symm rfl rfl f10
  have f13 : G.Pos (G.R (G.R x)) (G.R (G.R z)) (G.R x) := G.gpp (G.c f12) (G.d f1) (G.c f3) (G.d f5) (G.d f7)
  have f14 : G.Pos (G.R x) (G.R (G.R x)) x := G.gpp (G.c f5) (G.d h.t1) f11 (G.d nx) (G.d h.o2)
  have f15 : G.Pos x (G.R x) (G.R (G.R z)) := G.gpq h.t1 (G.d f2) (G.c f4) (G.d f14) f9
  have f16 : G.Pos (G.R x) (G.R (G.R z)) z := G.gpq (G.d f13) (G.d h.t1) f11 (G.c f15) f14
  exact ⟨(G.d f0), f9, (G.c f4), (G.d f11), (G.d f16)⟩

/-- Angular position of a point of the first cap. -/
theorem ccap_sector (G : Geo Pt) {a b x : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (hab : Hx G a b)
    (hx : Ccap G a b x) :
    G.Pos G.O a x ∧ G.Pos G.O x b := by
  have f0 : G.Pos a x G.O := G.gpq hx.c1 (G.c na) (G.c hab.o1) hx.c2 hab.t1
  have f1 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f2 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f1
  have f3 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f4 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f3
  have f5 : G.Pos b G.O x := G.gpp (G.d f2) (G.c hx.c1) (G.d hab.o1) hx.c3 (G.d f4)
  exact ⟨(G.d f0), (G.c f5)⟩

/-- Angular position of a point of the second cap. -/
theorem dcap_sector (G : Geo Pt) {a b x : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (hab : Hx G a b)
    (hx : Dcap G a b x) :
    G.Pos G.O b x ∧ G.Pos G.O x (G.R a) := by
  have f0 : G.Pos b x G.O := G.gpq hx.d1 (G.c nb) (G.c hab.o2) hx.d2 hab.t2
  have f1 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c hx.d1) (G.d hab.o2) (G.d hx.d3) (G.d hab.t1)
  exact ⟨(G.d f0), (G.c f1)⟩

/-- Pair hull with the first hull orbit. -/
theorem ccap_hx_a (G : Geo Pt) {a b x : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (hab : Hx G a b)
    (hx : Ccap G a b x) :
    Hx G a x := by
  have f0 : G.Pos a x G.O := G.gpq hx.c1 (G.c na) (G.c hab.o1) hx.c2 hab.t1
  have f1 : G.Pos (G.R a) (G.R b) (G.R x) := G.rotP rfl rfl rfl hx.c1
  have f2 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f3 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f4 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl hx.c2
  have f5 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f6 : G.Pos (G.R a) (G.R x) G.O := G.gpq f1 (G.c f2) (G.c f3) f4 f5
  have f7 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f8 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f7
  have f9 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f10 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f5
  have f11 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f12 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f3
  have f13 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f8) (G.d f9) (G.c f10) (G.d f11) (G.d f12)
  have f14 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f9 (G.d f3) (G.c f5) (G.c f11) (G.c f7)
  have f15 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f11) (G.d hab.t2) f14 (G.d nb) (G.d f3)
  have f16 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f17 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f9
  have f18 : G.Pos b (G.R b) x := G.gpp (G.d f15) (G.c hx.c1) f16 hx.c3 (G.d f17)
  have f19 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f3) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f20 : G.Pos a x (G.R b) := G.gpq hx.c1 (G.d f19) (G.d f16) hx.c2 hab.t1
  have f21 : G.Pos (G.R b) (G.R (G.R b)) x := G.gpp (G.d f13) (G.c f18) f15 (G.d f20) (G.c f16)
  have f22 : G.Pos (G.R b) x (G.R a) := G.gpq f21 (G.d hab.t2) f14 (G.c f18) f15
  have f23 : G.Pos (G.R a) (G.R x) a := G.gpq f1 (G.d na) f19 f6 (G.c f3)
  have f24 : G.Pos (G.R a) (G.R x) x := G.gpq f1 (G.d hx.c2) (G.d f22) f23 f19
  have f25 : G.Pos (G.R a) G.O x := G.gpq f6 (G.d hx.c2) f24 (G.d na) f23
  exact ⟨(G.d f0), (G.c f25), hx.c2, (G.d f24)⟩

/-- The whole orbit lies strictly inside the outer hexagon. -/
theorem ccap_sup (G : Geo Pt) {a b x : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nx : G.Pos G.O x (G.R x))
    (hab : Hx G a b)
    (hx : Ccap G a b x) :
    Sup G a b x := by
  have f0 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f1 : G.Pos (G.R a) (G.R b) (G.R x) := G.rotP rfl rfl rfl hx.c1
  have f2 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f3 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f2) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f4 : G.Pos (G.R b) b (G.R x) := G.rotP rfl (G.cube b).symm rfl hx.c3
  have f5 : G.Pos (G.R b) a (G.R x) := G.gpp (G.c f0) (G.c f1) (G.c f3) f4 (G.d hab.t2)
  have f6 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f7 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl hx.c2
  have f8 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f9 : G.Pos (G.R a) (G.R x) G.O := G.gpq f1 (G.c f6) (G.c f2) f7 f8
  have f10 : G.Pos (G.R a) (G.R x) a := G.gpq f1 (G.d na) f3 f9 (G.c f2)
  have f11 : G.Pos a b (G.R x) := G.gpp hab.t1 (G.c f5) (G.d f0) (G.d f10) (G.d f3)
  have f12 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f13 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f12
  have f14 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R x)) := G.rotP rfl rfl rfl f1
  have f15 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f8
  have f16 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f17 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f16
  have f18 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R x)) := G.rotP rfl rfl rfl f4
  have f19 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f20 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f19 (G.d f2) (G.c f8) (G.c f16) (G.c f12)
  have f21 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f16) (G.d hab.t2) f20 (G.d nb) (G.d f2)
  have f22 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f8 (G.d hab.o2) (G.c hab.t2) (G.c f6) (G.c f2)
  have f23 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f2
  have f24 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f23) (G.d f8) (G.c f19) (G.d f6) (G.d f12)
  have f25 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f19
  have f26 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f6
  have f27 : G.Pos a b (G.R (G.R a)) := G.gpp (G.c hab.o1) (G.d f15) (G.c f25) (G.d f26) (G.d f13)
  have f28 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f6) (G.d hab.t1) f22 (G.d na) (G.d hab.o2)
  have f29 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f15 (G.c f22) f24 (G.d f27) (G.c f28)
  have f30 : G.Pos (G.R (G.R b)) b (G.R (G.R x)) := G.gpp (G.c f21) (G.c f14) (G.c f29) f18 (G.d f19)
  have f31 : G.Pos (G.R (G.R b)) G.O (G.R (G.R x)) := G.gpq (G.c f17) f18 f30 (G.d f16) (G.c f21)
  have f32 : G.Pos (G.R (G.R b)) a (G.R (G.R x)) := G.gpp (G.c f13) (G.c f14) (G.c f15) f31 (G.d f23)
  have f33 : G.Pos a x G.O := G.gpq hx.c1 (G.c na) (G.c hab.o1) hx.c2 hab.t1
  have f34 : G.Pos G.O (G.R x) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl nx
  have f35 : G.Pos G.O (G.R (G.R x)) x := G.rotP G.RO.symm rfl (G.cube x).symm f34
  have f36 : G.Pos b G.O x := G.gpp (G.d f17) (G.c hx.c1) (G.d hab.o1) hx.c3 (G.d f25)
  have f37 : G.Pos G.O (G.R (G.R b)) x := G.gpp f13 (G.c f36) f17 (G.d f33) hab.o1
  have f38 : G.Pos G.O (G.R (G.R x)) a := G.gpp (G.c f31) (G.d f33) f35 f13 f37
  have f39 : G.Pos a b (G.R (G.R x)) := G.gpp (G.c hab.o1) (G.c f32) (G.c f25) (G.d f38) (G.d f13)
  have f40 : G.Pos (G.R a) (G.R x) b := G.gpq f1 (G.d hab.o2) (G.c hab.t2) f9 (G.c f2)
  have f41 : G.Pos (G.R b) G.O (G.R x) := G.gpp (G.d nb) (G.c f1) (G.d f2) f4 (G.d hab.t2)
  have f42 : G.Pos G.O b (G.R x) := G.gpp hab.o2 (G.c f41) nb (G.d f9) f2
  have f43 : G.Pos b (G.R x) x := G.gpp (G.c f42) (G.c hx.c1) (G.c f11) f36 (G.d hab.o1)
  have f44 : G.Pos b (G.R a) x := G.gpp (G.d f40) (G.c hx.c1) (G.c hab.t1) f43 (G.c f11)
  have f45 : G.Pos (G.R (G.R a)) (G.R (G.R x)) a := G.rotP rfl rfl (G.cube a).symm f7
  have f46 : G.Pos (G.R (G.R a)) (G.R (G.R x)) (G.R a) := G.gpq f14 (G.c f28) f24 f45 f15
  have f47 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq hab.t1 (G.d f15) (G.c f25) (G.d f28) f27
  have f48 : G.Pos (G.R a) (G.R (G.R b)) b := G.gpq (G.d f24) (G.d hab.t1) f22 (G.c f47) f28
  have f49 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R x)) := G.gpp (G.c f20) (G.c f14) (G.c f24) f18 (G.d f19)
  have f50 : G.Pos (G.R a) (G.R (G.R x)) b := G.gpq (G.d f46) f48 f22 (G.c f49) (G.d f24)
  exact ⟨hx.c1, f11, f39, f44, (G.d f40), (G.d f50)⟩

/-- Pair hull with the first hull orbit. -/
theorem dcap_hx_a (G : Geo Pt) {a b x : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (hab : Hx G a b)
    (hx : Dcap G a b x) :
    Hx G a x := by
  have f0 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c hx.d1) (G.d hab.o2) (G.d hx.d3) (G.d hab.t1)
  have f1 : G.Pos b x G.O := G.gpq hx.d1 (G.c nb) (G.c hab.o2) hx.d2 hab.t2
  have f2 : G.Pos G.O a x := G.gpp hab.o1 (G.c f0) na (G.d f1) hab.o2
  have f3 : G.Pos (G.R b) (G.R (G.R a)) (G.R x) := G.rotP rfl rfl rfl hx.d1
  have f4 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f5 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f6 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f7 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f8 : G.Pos (G.R b) (G.R x) (G.R (G.R b)) := G.rotP rfl rfl rfl hx.d2
  have f9 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f10 : G.Pos (G.R b) (G.R x) G.O := G.gpq f3 (G.c f6) (G.c f7) f8 f9
  have f11 : G.Pos (G.R b) (G.R x) (G.R a) := G.gpq f3 (G.d f4) (G.c f5) f10 (G.c f7)
  have f12 : G.Pos (G.R a) (G.R b) x := G.gpp (G.c f4) (G.c hx.d1) (G.c hab.t2) f0 (G.d hab.o2)
  have f13 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f14 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f5 (G.d hab.o2) (G.c hab.t2) (G.c f13) (G.c f4)
  have f15 : G.Pos (G.R a) (G.R (G.R a)) x := G.gpp (G.c f13) (G.c hx.d1) f14 f0 (G.d hab.o2)
  have f16 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f13) (G.d hx.d3) f15 (G.d na) f0
  have f17 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f4) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f18 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl hx.d3
  have f19 : G.Pos (G.R a) (G.R x) a := G.gpq (G.d f11) f16 f17 f18 f5
  have f20 : G.Pos (G.R a) (G.R x) x := G.gpq (G.d f11) (G.d hx.d3) f12 f19 f17
  exact ⟨f2, (G.c f0), hx.d3, (G.d f20)⟩

/-- The whole orbit lies strictly inside the outer hexagon. -/
theorem dcap_sup (G : Geo Pt) {a b x : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nx : G.Pos G.O x (G.R x))
    (hab : Hx G a b)
    (hx : Dcap G a b x) :
    Sup G a b x := by
  have f0 : G.Pos b x G.O := G.gpq hx.d1 (G.c nb) (G.c hab.o2) hx.d2 hab.t2
  have f1 : G.Pos b x a := G.gpq hx.d1 (G.d hab.o1) (G.c hab.t1) f0 (G.c hab.o2)
  have f2 : G.Pos (G.R b) (G.R (G.R a)) (G.R x) := G.rotP rfl rfl rfl hx.d1
  have f3 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f4 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f5 : G.Pos (G.R b) (G.R x) (G.R (G.R b)) := G.rotP rfl rfl rfl hx.d2
  have f6 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f7 : G.Pos (G.R b) (G.R x) G.O := G.gpq f2 (G.c f3) (G.c f4) f5 f6
  have f8 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f9 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f10 : G.Pos (G.R b) (G.R x) (G.R a) := G.gpq f2 (G.d f8) (G.c f9) f7 (G.c f4)
  have f11 : G.Pos (G.R b) (G.R x) b := G.gpp f7 (G.d hab.t2) f10 (G.d nb) (G.d f8)
  have f12 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f6
  have f13 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f14 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f4
  have f15 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f9
  have f16 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f8
  have f17 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f14) (G.d f6) (G.c f15) (G.d f3) (G.d f16)
  have f18 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f19 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl hx.d3
  have f20 : G.Pos (G.R (G.R a)) G.O (G.R x) := G.gpp (G.d f18) (G.c f2) (G.d f4) (G.d f19) (G.d f9)
  have f21 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R x) := G.gpp (G.c f16) (G.c f2) (G.c f6) f20 (G.d f4)
  have f22 : G.Pos (G.R (G.R b)) a (G.R x) := G.gpp f17 (G.c f21) (G.c f15) (G.d f5) (G.d f6)
  have f23 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f6 (G.d f8) (G.c f9) (G.c f3) (G.c f4)
  have f24 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f3) (G.d hab.t2) f23 (G.d nb) (G.d f8)
  have f25 : G.Pos (G.R (G.R b)) b (G.R x) := G.gpq f12 (G.d f5) f22 (G.c f24) f17
  have f26 : G.Pos b (G.R x) a := G.gpq (G.d f11) (G.d f12) f13 (G.c f25) (G.d f24)
  have f27 : G.Pos (G.R (G.R b)) a (G.R (G.R x)) := G.rotP rfl (G.cube a).symm rfl f2
  have f28 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f18
  have f29 : G.Pos (G.R (G.R a)) (G.R (G.R x)) a := G.rotP rfl rfl (G.cube a).symm f19
  have f30 : G.Pos a G.O (G.R (G.R x)) := G.gpp (G.d f28) (G.c f27) (G.d f14) (G.d f29) (G.d f15)
  have f31 : G.Pos a b (G.R (G.R x)) := G.gpp (G.c hab.o1) (G.c f27) (G.c f12) f30 (G.d f14)
  have f32 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f9 (G.d hab.o2) (G.c hab.t2) (G.c f18) (G.c f8)
  have f33 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c hx.d1) (G.d hab.o2) (G.d hx.d3) (G.d hab.t1)
  have f34 : G.Pos (G.R a) (G.R (G.R a)) x := G.gpp (G.c f18) (G.c hx.d1) f32 f33 (G.d hab.o2)
  have f35 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f18) (G.d hx.d3) f34 (G.d na) f33
  have f36 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f8) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f37 : G.Pos (G.R a) (G.R x) a := G.gpq (G.d f10) f35 f36 f19 f9
  have f38 : G.Pos (G.R a) (G.R x) b := G.gpq (G.d f10) (G.d hab.t1) (G.c hab.t2) f37 f36
  have f39 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f3
  have f40 : G.Pos (G.R (G.R b)) (G.R (G.R x)) b := G.rotP rfl rfl (G.cube b).symm f5
  have f41 : G.Pos (G.R (G.R b)) (G.R (G.R x)) G.O := G.gpq f27 (G.c f39) (G.c f14) f40 f12
  have f42 : G.Pos (G.R (G.R b)) (G.R (G.R x)) (G.R (G.R a)) := G.gpq f27 (G.d f16) (G.c f15) f41 (G.c f14)
  have f43 : G.Pos G.O (G.R x) (G.R (G.R b)) := G.gpq (G.d f7) f16 f3 (G.c f20) f4
  have f44 : G.Pos (G.R (G.R b)) (G.R (G.R x)) (G.R x) := G.gpp f41 (G.c f21) f42 (G.d f43) (G.d f16)
  have f45 : G.Pos G.O (G.R a) (G.R x) := G.gpp f8 (G.c f20) f18 (G.d f7) f4
  have f46 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f16) (G.d f9) (G.c f6) (G.d f18) (G.d f4)
  have f47 : G.Pos (G.R a) (G.R x) (G.R (G.R b)) := G.gpq (G.d f10) (G.d f46) (G.d f23) f19 f9
  have f48 : G.Pos G.O (G.R x) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl nx
  have f49 : G.Pos (G.R x) (G.R (G.R x)) (G.R a) := G.gpq (G.d f44) (G.d f45) (G.c f47) (G.c f48) (G.c f43)
  have f50 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp (G.c hab.o2) (G.d f12) (G.c hab.t1) (G.d f39) (G.d hab.o1)
  have f51 : G.Pos (G.R (G.R b)) a (G.R a) := G.gpp f12 (G.c f23) f17 (G.d f50) (G.c f24)
  have f52 : G.Pos a (G.R a) (G.R (G.R x)) := G.gpp (G.c na) (G.c f27) (G.c f51) f30 (G.d f14)
  have f53 : G.Pos (G.R a) (G.R (G.R x)) b := G.gpq (G.d f49) (G.d hab.t1) f38 (G.c f52) f37
  exact ⟨(G.d f1), (G.d f26), f31, hx.d1, (G.d f38), (G.d f53)⟩

/-- Pair hull with the second hull orbit. -/
theorem ccap_hx_b (G : Geo Pt) {a b x : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (hab : Hx G a b)
    (hx : Ccap G a b x) :
    Hx G x b := by
  have f0 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f1 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f0
  have f2 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f3 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f2
  have f4 : G.Pos b G.O x := G.gpp (G.d f1) (G.c hx.c1) (G.d hab.o1) hx.c3 (G.d f3)
  have f5 : G.Pos (G.R a) (G.R b) (G.R x) := G.rotP rfl rfl rfl hx.c1
  have f6 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f7 : G.Pos (G.R b) b (G.R x) := G.rotP rfl (G.cube b).symm rfl hx.c3
  have f8 : G.Pos (G.R b) G.O (G.R x) := G.gpp (G.d nb) (G.c f5) (G.d f6) f7 (G.d hab.t2)
  have f9 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f10 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl hx.c2
  have f11 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f12 : G.Pos (G.R a) (G.R x) G.O := G.gpq f5 (G.c f9) (G.c f6) f10 f11
  have f13 : G.Pos G.O b (G.R x) := G.gpp hab.o2 (G.c f8) nb (G.d f12) f6
  have f14 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f15 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f6) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f16 : G.Pos (G.R b) a (G.R x) := G.gpp (G.c f14) (G.c f5) (G.c f15) f7 (G.d hab.t2)
  have f17 : G.Pos (G.R a) (G.R x) a := G.gpq f5 (G.d na) f15 f12 (G.c f6)
  have f18 : G.Pos a b (G.R x) := G.gpp hab.t1 (G.c f16) (G.d f14) (G.d f17) (G.d f15)
  have f19 : G.Pos b (G.R x) x := G.gpp (G.c f13) (G.c hx.c1) (G.c f18) f4 (G.d hab.o1)
  exact ⟨(G.c f4), f13, (G.d f19), (G.c f7)⟩

/-- Pair hull with the second hull orbit, shifted. -/
theorem ccap_hx_b2 (G : Geo Pt) {a b x : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (hab : Hx G a b)
    (hx : Ccap G a b x) :
    Hx G b (G.R x) := by
  have f0 : G.Pos (G.R a) (G.R b) (G.R x) := G.rotP rfl rfl rfl hx.c1
  have f1 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f2 : G.Pos (G.R b) b (G.R x) := G.rotP rfl (G.cube b).symm rfl hx.c3
  have f3 : G.Pos (G.R b) G.O (G.R x) := G.gpp (G.d nb) (G.c f0) (G.d f1) f2 (G.d hab.t2)
  have f4 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f5 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl hx.c2
  have f6 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f7 : G.Pos (G.R a) (G.R x) G.O := G.gpq f0 (G.c f4) (G.c f1) f5 f6
  have f8 : G.Pos G.O b (G.R x) := G.gpp hab.o2 (G.c f3) nb (G.d f7) f1
  have f9 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R x)) := G.rotP rfl rfl rfl f0
  have f10 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f11 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f12 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f4
  have f13 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f1
  have f14 : G.Pos (G.R (G.R a)) (G.R (G.R x)) a := G.rotP rfl rfl (G.cube a).symm f5
  have f15 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f6
  have f16 : G.Pos (G.R (G.R a)) (G.R (G.R x)) G.O := G.gpq f9 (G.c f12) (G.c f13) f14 f15
  have f17 : G.Pos (G.R (G.R a)) (G.R (G.R x)) (G.R b) := G.gpq f9 (G.d f10) (G.c f11) f16 (G.c f13)
  have f18 : G.Pos (G.R b) (G.R (G.R a)) (G.R x) := G.gpp (G.c f10) (G.c f0) (G.c f6) f3 (G.d f1)
  have f19 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f20 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f19
  have f21 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R x)) := G.rotP rfl rfl rfl f2
  have f22 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f11 (G.d f1) (G.c f6) (G.c f19) (G.c f10)
  have f23 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f19) (G.d hab.t2) f22 (G.d nb) (G.d f1)
  have f24 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f6 (G.d hab.o2) (G.c hab.t2) (G.c f4) (G.c f1)
  have f25 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f13) (G.d f6) (G.c f11) (G.d f4) (G.d f10)
  have f26 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f11
  have f27 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f10
  have f28 : G.Pos a b (G.R (G.R a)) := G.gpp (G.c hab.o1) (G.d f15) (G.c f26) (G.d f12) (G.d f27)
  have f29 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f4) (G.d hab.t1) f24 (G.d na) (G.d hab.o2)
  have f30 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f15 (G.c f24) f25 (G.d f28) (G.c f29)
  have f31 : G.Pos (G.R (G.R b)) b (G.R (G.R x)) := G.gpp (G.c f23) (G.c f9) (G.c f30) f21 (G.d f11)
  have f32 : G.Pos (G.R (G.R b)) G.O (G.R (G.R x)) := G.gpq (G.c f20) f21 f31 (G.d f19) (G.c f23)
  have f33 : G.Pos G.O (G.R b) (G.R (G.R x)) := G.gpp f10 (G.c f32) f19 (G.d f16) f13
  have f34 : G.Pos (G.R b) (G.R (G.R x)) (G.R x) := G.gpq (G.d f17) f3 f18 (G.c f33) (G.c f10)
  exact ⟨f8, (G.c f3), (G.c f2), (G.d f34)⟩

/-- Pair hull with the second hull orbit. -/
theorem dcap_hx_b (G : Geo Pt) {a b x : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (hab : Hx G a b)
    (hx : Dcap G a b x) :
    Hx G b x := by
  have f0 : G.Pos b x G.O := G.gpq hx.d1 (G.c nb) (G.c hab.o2) hx.d2 hab.t2
  have f1 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f2 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c hx.d1) (G.d hab.o2) (G.d hx.d3) (G.d hab.t1)
  have f3 : G.Pos G.O x (G.R b) := G.gpq (G.d f0) f1 nb (G.c f2) hab.o2
  have f4 : G.Pos (G.R b) (G.R (G.R a)) (G.R x) := G.rotP rfl rfl rfl hx.d1
  have f5 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f6 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f7 : G.Pos (G.R b) (G.R x) (G.R (G.R b)) := G.rotP rfl rfl rfl hx.d2
  have f8 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f9 : G.Pos (G.R b) (G.R x) G.O := G.gpq f4 (G.c f5) (G.c f6) f7 f8
  have f10 : G.Pos (G.R a) (G.R b) x := G.gpp (G.c f1) (G.c hx.d1) (G.c hab.t2) f2 (G.d hab.o2)
  have f11 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f12 : G.Pos (G.R b) (G.R x) (G.R a) := G.gpq f4 (G.d f1) (G.c f11) f9 (G.c f6)
  have f13 : G.Pos (G.R b) (G.R x) x := G.gpp f9 (G.c f10) f12 (G.d f3) (G.d f1)
  exact ⟨(G.d f0), f3, hx.d2, (G.d f13)⟩

/-- Angular order in the sector of a is transitive. -/
theorem sector_trans (G : Geo Pt) {a u v w : Pt}
    (u1 : G.Pos G.O a u)
    (v1 : G.Pos G.O a v)
    (w1 : G.Pos G.O a w)
    (huv : G.Pos G.O u v)
    (hvw : G.Pos G.O v w) :
    G.Pos G.O u w := by
  have f0 : G.Pos G.O u w := G.gpq u1 hvw w1 huv v1
  exact f0

/-- Three orbits, none in the hull of the other two, give nine points in convex position. Heptagon: u0, v0, w0, u1, v1, w1, u2. -/
theorem nine (G : Geo Pt) {u v w : Pt}
    (nu : G.Pos G.O u (G.R u))
    (nv : G.Pos G.O v (G.R v))
    (nw : G.Pos G.O w (G.R w))
    (h0 : G.Pos G.O u v)
    (h1 : G.Pos G.O v w)
    (h2 : G.Pos G.O w (G.R u))
    (h3 : G.Pos G.O u w)
    (h4 : G.Pos G.O v (G.R u))
    (h5 : G.Pos G.O w (G.R v))
    (h6 : G.Pos u v w)
    (h7 : G.Pos v w (G.R u))
    (h8 : G.Pos w (G.R u) (G.R v)) :
    Hept G u v w (G.R u) (G.R v) (G.R w) (G.R (G.R u)) := by
  have f0 : G.Pos v (G.R u) u := G.gpq h7 (G.d h0) (G.c h6) (G.c h4) (G.c h1)
  have f1 : G.Pos G.O (G.R u) (G.R v) := G.rotP G.RO.symm rfl rfl h0
  have f2 : G.Pos (G.R u) (G.R v) v := G.gpp (G.c f1) (G.d h7) (G.c h8) (G.d h4) (G.d h2)
  have f3 : G.Pos v (G.R v) u := G.gpq (G.d f2) (G.d h0) f0 (G.c nv) (G.c h4)
  have f4 : G.Pos (G.R v) (G.R w) (G.R (G.R u)) := G.rotP rfl rfl rfl h7
  have f5 : G.Pos (G.R (G.R v)) (G.R (G.R w)) u := G.rotP rfl rfl (G.cube u).symm f4
  have f6 : G.Pos G.O (G.R (G.R u)) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl f1
  have f7 : G.Pos (G.R u) (G.R v) (G.R w) := G.rotP rfl rfl rfl h6
  have f8 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R (G.R w)) := G.rotP rfl rfl rfl f7
  have f9 : G.Pos G.O (G.R v) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl h4
  have f10 : G.Pos G.O (G.R (G.R v)) u := G.rotP G.RO.symm rfl (G.cube u).symm f9
  have f11 : G.Pos G.O (G.R v) (G.R w) := G.rotP G.RO.symm rfl rfl h1
  have f12 : G.Pos G.O (G.R (G.R v)) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl f11
  have f13 : G.Pos (G.R (G.R v)) u (G.R (G.R u)) := G.gpq f5 (G.d f6) (G.c f8) (G.c f10) (G.c f12)
  have f14 : G.Pos G.O (G.R w) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl h2
  have f15 : G.Pos G.O (G.R u) (G.R w) := G.gpq h2 f11 nw f1 h5
  have f16 : G.Pos (G.R w) (G.R (G.R u)) (G.R u) := G.gpp (G.c f14) (G.d f7) (G.c f4) (G.d f15) (G.d f11)
  have f17 : G.Pos (G.R w) (G.R (G.R u)) (G.R (G.R v)) := G.rotP rfl rfl rfl h8
  have f18 : G.Pos (G.R v) (G.R (G.R u)) (G.R u) := G.gpq f4 (G.d f1) (G.c f7) (G.c f9) (G.c f11)
  have f19 : G.Pos w (G.R u) u := G.gpp (G.c h2) (G.d h6) (G.c h7) (G.d h3) (G.d h1)
  have f20 : G.Pos (G.R u) (G.R v) u := G.gpp (G.c f1) (G.c f19) (G.c h8) (G.d nu) (G.d h2)
  have f21 : G.Pos G.O (G.R u) (G.R (G.R u)) := G.rotP G.RO.symm rfl rfl nu
  have f22 : G.Pos (G.R u) (G.R (G.R u)) u := G.gpq (G.d f18) (G.d nu) f20 (G.c f21) (G.c f1)
  have f23 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R u) := G.gpp (G.c f6) (G.c f16) (G.c f17) (G.d f21) (G.d f14)
  have f24 : G.Pos (G.R (G.R u)) u (G.R w) := G.gpq (G.d f13) (G.c f16) (G.c f17) (G.c f22) f23
  have f25 : G.Pos G.O (G.R (G.R w)) u := G.rotP G.RO.symm rfl (G.cube u).symm f14
  have f26 : G.Pos G.O (G.R w) (G.R (G.R w)) := G.rotP G.RO.symm rfl rfl nw
  have f27 : G.Pos G.O (G.R w) (G.R (G.R v)) := G.rotP G.RO.symm rfl rfl h5
  have f28 : G.Pos G.O (G.R (G.R u)) (G.R (G.R w)) := G.gpq f14 f12 f26 f6 f27
  have f29 : G.Pos (G.R (G.R w)) u (G.R (G.R u)) := G.gpp (G.c f25) (G.d f8) (G.c f5) (G.d f28) (G.d f12)
  have f30 : G.Pos (G.R (G.R w)) u v := G.rotP rfl (G.cube u).symm (G.cube v).symm f17
  have f31 : G.Pos G.O (G.R (G.R u)) u := G.rotP G.RO.symm rfl (G.cube u).symm f21
  have f32 : G.Pos u v (G.R (G.R u)) := G.gpp (G.c h0) (G.c f29) (G.c f30) (G.d f31) (G.d f25)
  have f33 : G.Pos (G.R u) (G.R w) u := G.gpq f7 (G.d nu) f20 (G.c f15) (G.c f1)
  have f34 : G.Pos u v (G.R w) := G.gpp (G.d f0) (G.c f24) f32 (G.d f33) (G.d f22)
  have f35 : G.Pos w (G.R v) u := G.gpq h8 (G.d h3) f19 (G.c h5) (G.c h2)
  have f36 : G.Pos (G.R u) (G.R w) w := G.gpq f7 (G.d h2) (G.c h8) (G.c f15) (G.c f1)
  have f37 : G.Pos w (G.R w) u := G.gpq (G.d f36) (G.d h3) f19 (G.c nw) (G.c h2)
  have f38 : G.Pos u w (G.R (G.R u)) := G.gpq h6 (G.d f22) f32 (G.d f19) (G.d f0)
  have f39 : G.Pos (G.R (G.R u)) (G.R (G.R v)) (G.R v) := G.gpp (G.c f6) (G.d f4) (G.c f17) (G.d f9) (G.d f14)
  have f40 : G.Pos (G.R (G.R u)) u (G.R v) := G.gpq (G.d f13) (G.c f18) f39 (G.c f22) f23
  have f41 : G.Pos (G.R v) (G.R w) u := G.gpp f4 (G.c f20) (G.c f7) (G.d f40) f18
  have f42 : G.Pos w (G.R v) v := G.gpq h8 (G.d h1) (G.c h7) (G.c h5) (G.c h2)
  have f43 : G.Pos (G.R v) (G.R w) w := G.gpp (G.c f11) (G.d h8) (G.c f7) (G.d h5) (G.d f1)
  have f44 : G.Pos w (G.R w) v := G.gpq (G.d f43) (G.d h6) f42 f37 f35
  have f45 : G.Pos (G.R u) (G.R (G.R u)) v := G.gpq (G.d f18) (G.c f0) f2 f22 f20
  have f46 : G.Pos v w (G.R (G.R u)) := G.gpp h7 (G.c f32) (G.c h6) (G.d f45) f0
  have f47 : G.Pos (G.R u) (G.R w) v := G.gpq f7 (G.d h4) f2 (G.c f15) (G.c f1)
  have f48 : G.Pos (G.R v) (G.R w) v := G.gpp (G.c f11) (G.c f2) (G.c f7) (G.d nv) (G.d f1)
  have f49 : G.Pos (G.R v) (G.R (G.R u)) v := G.gpq f4 (G.d nv) f48 (G.c f9) (G.c f11)
  have f50 : G.Pos G.O (G.R (G.R w)) v := G.rotP G.RO.symm rfl (G.cube v).symm f27
  have f51 : G.Pos (G.R (G.R w)) v (G.R (G.R v)) := G.gpq f30 (G.d f12) (G.c f5) (G.c f50) (G.c f25)
  have f52 : G.Pos (G.R (G.R w)) v (G.R (G.R u)) := G.gpp (G.c f50) (G.d f8) f51 (G.d f28) (G.d f12)
  have f53 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R w) := G.gpq f8 (G.d f14) (G.c f17) (G.c f28) (G.c f6)
  have f54 : G.Pos (G.R (G.R u)) (G.R (G.R w)) (G.R v) := G.gpq f8 (G.d f9) f39 (G.c f28) (G.c f6)
  have f55 : G.Pos (G.R (G.R u)) v (G.R w) := G.gpq (G.d f52) (G.d f4) f53 (G.c f49) f54
  have f56 : G.Pos (G.R u) (G.R (G.R u)) w := G.gpq (G.d f18) (G.d h7) (G.c h8) f45 f2
  have f57 : G.Pos (G.R v) (G.R (G.R u)) w := G.gpq f4 (G.d h5) f43 (G.c f9) (G.c f11)
  have f58 : G.Pos (G.R w) (G.R (G.R u)) w := G.gpp (G.c f14) (G.c f43) (G.c f4) (G.d nw) (G.d f11)
  exact ⟨h6, (G.d f0), (G.d f3), f34, f32, (G.d f19), (G.d f35), (G.d f37), f38, (G.d f20), (G.d f33), (G.d f22), (G.d f41), (G.c f40), (G.c f24), h7, (G.d f42), (G.d f44), f46, (G.d f2), (G.d f47), (G.d f45), (G.d f48), (G.d f49), (G.c f55), h8, (G.d f36), (G.d f56), (G.d f43), (G.d f57), (G.d f58), f7, (G.d f18), (G.d f16), f4⟩

/-- Hull-intersection lemma, x in the first cap. Heptagon: a0, x0, a1, x1, y0, x2, b2. -/
theorem bowtieC (G : Geo Pt) {a b x y : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nx : G.Pos G.O x (G.R x))
    (hab : Hx G a b)
    (hx : Ccap G a b x)
    (h1 : Sup G a x y)
    (h2 : Sup G x b y)
    (hr : G.Pos (G.R x) y (G.R (G.R x))) :
    Hept G a x (G.R a) (G.R x) y (G.R (G.R x)) (G.R (G.R b)) := by
  have f0 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f1 : G.Pos (G.R a) (G.R b) (G.R x) := G.rotP rfl rfl rfl hx.c1
  have f2 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f3 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f2) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f4 : G.Pos (G.R b) b (G.R x) := G.rotP rfl (G.cube b).symm rfl hx.c3
  have f5 : G.Pos (G.R b) a (G.R x) := G.gpp (G.c f0) (G.c f1) (G.c f3) f4 (G.d hab.t2)
  have f6 : G.Pos a x (G.R b) := G.gpq hx.c1 (G.d f3) (G.d f0) hx.c2 hab.t1
  have f7 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f8 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl hx.c2
  have f9 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f10 : G.Pos (G.R a) (G.R x) G.O := G.gpq f1 (G.c f7) (G.c f2) f8 f9
  have f11 : G.Pos (G.R a) (G.R x) a := G.gpq f1 (G.d na) f3 f10 (G.c f2)
  have f12 : G.Pos a x (G.R x) := G.gpp hx.c2 (G.c f5) f6 (G.d f11) (G.d f3)
  have f13 : G.Pos a x G.O := G.gpq hx.c1 (G.c na) (G.c hab.o1) hx.c2 hab.t1
  have f14 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f15 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f14
  have f16 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R x)) := G.rotP rfl rfl rfl f1
  have f17 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f9
  have f18 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f19 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f18
  have f20 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R x)) := G.rotP rfl rfl rfl f4
  have f21 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f22 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f21 (G.d f2) (G.c f9) (G.c f18) (G.c f14)
  have f23 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f18) (G.d hab.t2) f22 (G.d nb) (G.d f2)
  have f24 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f9 (G.d hab.o2) (G.c hab.t2) (G.c f7) (G.c f2)
  have f25 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f2
  have f26 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f25) (G.d f9) (G.c f21) (G.d f7) (G.d f14)
  have f27 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f21
  have f28 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f7
  have f29 : G.Pos a b (G.R (G.R a)) := G.gpp (G.c hab.o1) (G.d f17) (G.c f27) (G.d f28) (G.d f15)
  have f30 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f7) (G.d hab.t1) f24 (G.d na) (G.d hab.o2)
  have f31 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f17 (G.c f24) f26 (G.d f29) (G.c f30)
  have f32 : G.Pos (G.R (G.R b)) b (G.R (G.R x)) := G.gpp (G.c f23) (G.c f16) (G.c f31) f20 (G.d f21)
  have f33 : G.Pos (G.R (G.R b)) G.O (G.R (G.R x)) := G.gpq (G.c f19) f20 f32 (G.d f18) (G.c f23)
  have f34 : G.Pos (G.R (G.R b)) a (G.R (G.R x)) := G.gpp (G.c f15) (G.c f16) (G.c f17) f33 (G.d f25)
  have f35 : G.Pos a x (G.R (G.R b)) := G.gpq hx.c1 (G.d f15) (G.c f27) f13 (G.c hab.o1)
  have f36 : G.Pos G.O (G.R x) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl nx
  have f37 : G.Pos G.O (G.R (G.R x)) x := G.rotP G.RO.symm rfl (G.cube x).symm f36
  have f38 : G.Pos b G.O x := G.gpp (G.d f19) (G.c hx.c1) (G.d hab.o1) hx.c3 (G.d f27)
  have f39 : G.Pos G.O (G.R (G.R b)) x := G.gpp f15 (G.c f38) f19 (G.d f13) hab.o1
  have f40 : G.Pos G.O (G.R (G.R x)) a := G.gpp (G.c f33) (G.d f13) f37 f15 f39
  have f41 : G.Pos a x (G.R (G.R x)) := G.gpp f13 (G.c f34) f35 (G.d f40) (G.d f15)
  have f42 : G.Pos (G.R x) (G.R b) y := G.rotP rfl rfl (G.cube y).symm h2.u2
  have f43 : G.Pos (G.R a) (G.R x) (G.R (G.R b)) := G.gpq f1 (G.d f26) (G.d f22) f8 f9
  have f44 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R x)) := G.gpp (G.c f22) (G.c f16) (G.c f26) f20 (G.d f21)
  have f45 : G.Pos (G.R b) G.O (G.R x) := G.gpp (G.d nb) (G.c f1) (G.d f2) f4 (G.d hab.t2)
  have f46 : G.Pos (G.R b) (G.R (G.R b)) (G.R x) := G.gpp (G.c f18) (G.c f1) f22 f45 (G.d f2)
  have f47 : G.Pos (G.R (G.R b)) (G.R x) (G.R (G.R x)) := G.gpq (G.d f43) f20 f44 (G.c f46) (G.c f22)
  have f48 : G.Pos (G.R (G.R a)) (G.R (G.R x)) a := G.rotP rfl rfl (G.cube a).symm f8
  have f49 : G.Pos (G.R (G.R a)) (G.R (G.R x)) G.O := G.gpq f16 (G.c f28) (G.c f25) f48 f17
  have f50 : G.Pos (G.R (G.R a)) (G.R (G.R x)) (G.R b) := G.gpq f16 (G.d f14) (G.c f21) f49 (G.c f25)
  have f51 : G.Pos (G.R b) (G.R (G.R a)) (G.R x) := G.gpp (G.c f14) (G.c f1) (G.c f9) f45 (G.d f2)
  have f52 : G.Pos G.O (G.R b) (G.R (G.R x)) := G.gpp f14 (G.c f33) f18 (G.d f49) f25
  have f53 : G.Pos (G.R b) (G.R (G.R x)) (G.R x) := G.gpq (G.d f50) f45 f51 (G.c f52) (G.c f14)
  have f54 : G.Pos (G.R x) y (G.R (G.R b)) := G.gpq f42 (G.c f47) (G.d f46) hr (G.d f53)
  have f55 : G.Pos a b (G.R x) := G.gpp hab.t1 (G.c f5) (G.d f0) (G.d f11) (G.d f3)
  have f56 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq hab.t1 (G.d f17) (G.c f27) (G.d f30) f29
  have f57 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f17 (G.d f9) (G.c f21) (G.c f30) f26
  have f58 : G.Pos (G.R (G.R a)) a (G.R x) := G.gpp (G.c f30) (G.c f51) f57 (G.d f8) (G.d f9)
  have f59 : G.Pos a (G.R x) (G.R (G.R b)) := G.gpq (G.d f11) (G.d f17) f56 (G.c f58) (G.d f30)
  have f60 : G.Pos b (G.R x) (G.R (G.R b)) := G.gpp (G.c f4) (G.d f27) (G.c f55) (G.d f23) f0
  have f61 : G.Pos (G.R x) y a := G.gpp f54 (G.d f55) (G.c h2.v0) (G.c f59) (G.c f60)
  have f62 : G.Pos a (G.R a) y := G.gpq hx.c2 (G.d f61) h1.u0 (G.d f11) f12
  have f63 : G.Pos a (G.R a) (G.R (G.R x)) := G.gpp (G.c na) (G.c f34) f56 (G.d f40) (G.d f15)
  have f64 : G.Pos (G.R x) (G.R (G.R x)) a := G.gpq (G.d f53) (G.c f59) (G.d f5) (G.c f47) (G.d f46)
  have f65 : G.Pos (G.R x) (G.R (G.R a)) (G.R (G.R y)) := G.rotP rfl rfl rfl h1.v1
  have f66 : G.Pos (G.R (G.R x)) a y := G.rotP rfl (G.cube a).symm (G.cube y).symm f65
  have f67 : G.Pos (G.R x) (G.R (G.R a)) y := G.rotP rfl rfl (G.cube y).symm h1.v2
  have f68 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R x) := G.gpp f26 (G.c f51) (G.c f21) (G.d f8) (G.d f9)
  have f69 : G.Pos (G.R a) (G.R x) (G.R (G.R y)) := G.rotP rfl rfl rfl h1.u1
  have f70 : G.Pos (G.R (G.R a)) (G.R (G.R x)) y := G.rotP rfl rfl (G.cube y).symm f69
  have f71 : G.Pos G.O (G.R x) (G.R (G.R a)) := G.gpq (G.d f10) f14 f7 (G.c f45) f2
  have f72 : G.Pos (G.R (G.R a)) (G.R (G.R x)) (G.R x) := G.gpq f16 (G.d f71) f68 f49 (G.c f25)
  have f73 : G.Pos (G.R (G.R a)) (G.R (G.R b)) y := G.gpp f16 (G.c f67) f68 f70 f72
  have f74 : G.Pos (G.R (G.R b)) a y := G.gpp (G.d f59) (G.c f73) (G.c f17) (G.d f54) (G.c f68)
  have f75 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f15) (G.d f21) (G.c f17) (G.d f18) (G.d f25)
  have f76 : G.Pos b (G.R b) x := G.gpp (G.d f23) (G.c hx.c1) f0 hx.c3 (G.d f27)
  have f77 : G.Pos (G.R b) (G.R (G.R b)) x := G.gpp (G.d f75) (G.c f76) f23 (G.d f6) (G.c f0)
  have f78 : G.Pos (G.R b) x (G.R a) := G.gpq f77 (G.d hab.t2) f22 (G.c f76) f23
  have f79 : G.Pos (G.R a) (G.R x) x := G.gpq f1 (G.d hx.c2) (G.d f78) f11 f3
  have f80 : G.Pos (G.R (G.R a)) (G.R (G.R x)) (G.R a) := G.gpq f16 (G.c f30) f26 f48 f17
  have f81 : G.Pos (G.R a) (G.R (G.R b)) b := G.gpq (G.d f26) (G.d hab.t1) f24 (G.c f56) f30
  have f82 : G.Pos (G.R (G.R b)) x (G.R a) := G.gpp (G.c hx.c3) (G.c f22) (G.c f77) (G.c f81) (G.c f23)
  have f83 : G.Pos (G.R a) (G.R (G.R a)) x := G.gpq f9 (G.d f82) (G.d f78) (G.d f26) (G.d f22)
  have f84 : G.Pos (G.R a) (G.R (G.R x)) x := G.gpq (G.d f80) (G.d f82) f83 (G.c f44) (G.d f26)
  have f85 : G.Pos (G.R b) x (G.R x) := G.gpq f77 f4 f46 (G.c f76) f23
  have f86 : G.Pos (G.R x) (G.R (G.R a)) x := G.gpq (G.d f51) (G.d f12) (G.d f85) (G.d f58) (G.d f5)
  have f87 : G.Pos (G.R x) y G.O := G.gpq f42 (G.c f36) (G.d f45) hr (G.d f53)
  have f88 : G.Pos (G.R x) y x := G.gpq f67 (G.d nx) f86 f87 (G.c f71)
  have f89 : G.Pos (G.R x) (G.R (G.R x)) x := G.gpq (G.d f53) (G.d nx) (G.d f85) (G.c f36) (G.d f45)
  have f90 : G.Pos (G.R (G.R b)) x (G.R x) := G.gpp (G.c hx.c3) (G.c f46) (G.c f77) (G.d f60) (G.c f23)
  have f91 : G.Pos (G.R (G.R x)) (G.R y) x := G.rotP rfl rfl (G.cube x).symm hr
  have f92 : G.Pos x (G.R (G.R y)) (G.R x) := G.rotP (G.cube x).symm rfl rfl f91
  have f93 : G.Pos (G.R x) (G.R b) (G.R (G.R y)) := G.rotP rfl rfl rfl h2.u1
  have f94 : G.Pos (G.R x) G.O (G.R (G.R y)) := G.gpq (G.d f45) (G.d f92) f93 (G.d nx) (G.d f85)
  have f95 : G.Pos (G.R x) (G.R (G.R x)) (G.R (G.R y)) := G.gpq (G.d f53) f94 f93 (G.c f36) (G.d f45)
  have f96 : G.Pos (G.R a) (G.R x) (G.R y) := G.rotP rfl rfl rfl h1.u0
  have f97 : G.Pos (G.R (G.R a)) (G.R (G.R x)) (G.R (G.R y)) := G.rotP rfl rfl rfl f96
  have f98 : G.Pos (G.R (G.R x)) (G.R (G.R y)) y := G.gpp (G.c f95) (G.c f70) (G.c f97) (G.d hr) (G.c f72)
  have f99 : G.Pos x (G.R (G.R y)) (G.R (G.R x)) := G.gpp f92 (G.c f41) (G.c h1.u2) (G.d f89) (G.c f12)
  have f100 : G.Pos (G.R x) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl h1.v0
  have f101 : G.Pos (G.R (G.R x)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f100
  have f102 : G.Pos (G.R (G.R x)) x y := G.gpq (G.d f41) f98 f66 (G.d f99) f101
  have f103 : G.Pos (G.R b) (G.R (G.R x)) (G.R (G.R y)) := G.rotP rfl rfl rfl h2.v1
  have f104 : G.Pos (G.R (G.R b)) x y := G.rotP rfl (G.cube x).symm (G.cube y).symm f103
  have f105 : G.Pos (G.R (G.R b)) x (G.R (G.R x)) := G.gpq (G.d f35) f33 f34 (G.c f39) (G.c f15)
  have f106 : G.Pos (G.R a) (G.R x) y := G.rotP rfl rfl (G.cube y).symm h1.u2
  have f107 : G.Pos (G.R x) (G.R (G.R x)) (G.R a) := G.gpq (G.d f72) (G.c f10) (G.c f8) (G.c f36) (G.c f71)
  have f108 : G.Pos (G.R (G.R x)) (G.R a) y := G.gpp (G.c f107) (G.c f70) (G.c f80) (G.d hr) (G.c f72)
  have f109 : G.Pos (G.R (G.R b)) (G.R a) y := G.gpq f82 (G.d f54) f104 (G.d f43) f90
  have f110 : G.Pos (G.R (G.R x)) (G.R (G.R b)) y := G.rotP rfl rfl (G.cube y).symm f93
  exact ⟨hx.c2, f12, h1.u0, f41, f35, (G.d f11), f62, f63, f56, (G.d f61), (G.d f64), f59, (G.c f66), (G.c f74), (G.c f34), (G.d f79), h1.v0, (G.d f84), (G.c f82), (G.d f88), (G.d f89), (G.c f90), (G.c f102), (G.c f104), (G.c f105), f106, (G.d f107), f43, (G.c f108), (G.c f109), (G.c f44), hr, f54, (G.c f47), (G.d f110)⟩

/-- Hull-intersection lemma, x in the second cap. Heptagon: b0, x0, b1, x1, y0, x2, a0. -/
theorem bowtieD (G : Geo Pt) {a b x y : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nx : G.Pos G.O x (G.R x))
    (hab : Hx G a b)
    (hx : Dcap G a b x)
    (h1 : Sup G a x y)
    (h2 : Sup G b x y)
    (hr : G.Pos (G.R x) y (G.R (G.R x))) :
    Hept G b x (G.R b) (G.R x) y (G.R (G.R x)) a := by
  have f0 : G.Pos (G.R b) (G.R (G.R a)) (G.R x) := G.rotP rfl rfl rfl hx.d1
  have f1 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f2 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f3 : G.Pos (G.R b) (G.R x) (G.R (G.R b)) := G.rotP rfl rfl rfl hx.d2
  have f4 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f5 : G.Pos (G.R b) (G.R x) G.O := G.gpq f0 (G.c f1) (G.c f2) f3 f4
  have f6 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f7 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c hx.d1) (G.d hab.o2) (G.d hx.d3) (G.d hab.t1)
  have f8 : G.Pos (G.R a) (G.R b) x := G.gpp (G.c f6) (G.c hx.d1) (G.c hab.t2) f7 (G.d hab.o2)
  have f9 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f10 : G.Pos (G.R b) (G.R x) (G.R a) := G.gpq f0 (G.d f6) (G.c f9) f5 (G.c f2)
  have f11 : G.Pos b x G.O := G.gpq hx.d1 (G.c nb) (G.c hab.o2) hx.d2 hab.t2
  have f12 : G.Pos G.O x (G.R b) := G.gpq (G.d f11) f6 nb (G.c f7) hab.o2
  have f13 : G.Pos (G.R b) (G.R x) x := G.gpp f5 (G.c f8) f10 (G.d f12) (G.d f6)
  have f14 : G.Pos x (G.R x) b := G.gpq (G.d f13) (G.c f11) (G.c hx.d2) (G.c nx) (G.c f12)
  have f15 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f16 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f9 (G.d hab.o2) (G.c hab.t2) (G.c f15) (G.c f6)
  have f17 : G.Pos (G.R a) (G.R (G.R a)) x := G.gpp (G.c f15) (G.c hx.d1) f16 f7 (G.d hab.o2)
  have f18 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f15) (G.d hx.d3) f17 (G.d na) f7
  have f19 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f6) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f20 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl hx.d3
  have f21 : G.Pos (G.R a) (G.R x) a := G.gpq (G.d f10) f18 f19 f20 f9
  have f22 : G.Pos (G.R (G.R a)) (G.R (G.R x)) a := G.rotP rfl rfl (G.cube a).symm f20
  have f23 : G.Pos (G.R (G.R b)) a (G.R (G.R x)) := G.rotP rfl (G.cube a).symm rfl f0
  have f24 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f4
  have f25 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f4 (G.d f6) (G.c f9) (G.c f1) (G.c f2)
  have f26 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f2
  have f27 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f9
  have f28 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f6
  have f29 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f26) (G.d f4) (G.c f27) (G.d f1) (G.d f28)
  have f30 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f1
  have f31 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp (G.c hab.o2) (G.d f24) (G.c hab.t1) (G.d f30) (G.d hab.o1)
  have f32 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f1) (G.d hab.t2) f25 (G.d nb) (G.d f6)
  have f33 : G.Pos (G.R (G.R b)) a (G.R a) := G.gpp f24 (G.c f25) f29 (G.d f31) (G.c f32)
  have f34 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f15
  have f35 : G.Pos a G.O (G.R (G.R x)) := G.gpp (G.d f34) (G.c f23) (G.d f26) (G.d f22) (G.d f27)
  have f36 : G.Pos a (G.R a) (G.R (G.R x)) := G.gpp (G.c na) (G.c f23) (G.c f33) f35 (G.d f26)
  have f37 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f28) (G.d f9) (G.c f4) (G.d f15) (G.d f2)
  have f38 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f27 (G.d f9) (G.c f4) (G.c f18) f37
  have f39 : G.Pos (G.R (G.R a)) a (G.R x) := G.gpp (G.c f18) (G.c f0) f38 (G.d f20) (G.d f9)
  have f40 : G.Pos a (G.R x) (G.R (G.R x)) := G.gpq (G.d f21) (G.d f22) f36 (G.c f39) (G.d f18)
  have f41 : G.Pos (G.R a) (G.R x) b := G.gpq (G.d f10) (G.d hab.t1) (G.c hab.t2) f21 f19
  have f42 : G.Pos (G.R (G.R b)) (G.R (G.R x)) b := G.rotP rfl rfl (G.cube b).symm f3
  have f43 : G.Pos (G.R (G.R b)) (G.R (G.R x)) G.O := G.gpq f23 (G.c f30) (G.c f26) f42 f24
  have f44 : G.Pos (G.R (G.R a)) G.O (G.R x) := G.gpp (G.d f15) (G.c f0) (G.d f2) (G.d f20) (G.d f9)
  have f45 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R x) := G.gpp (G.c f28) (G.c f0) (G.c f4) f44 (G.d f2)
  have f46 : G.Pos (G.R (G.R b)) (G.R (G.R x)) (G.R (G.R a)) := G.gpq f23 (G.d f28) (G.c f27) f43 (G.c f26)
  have f47 : G.Pos G.O (G.R x) (G.R (G.R b)) := G.gpq (G.d f5) f28 f1 (G.c f44) f2
  have f48 : G.Pos (G.R (G.R b)) (G.R (G.R x)) (G.R x) := G.gpp f43 (G.c f45) f46 (G.d f47) (G.d f28)
  have f49 : G.Pos G.O (G.R a) (G.R x) := G.gpp f6 (G.c f44) f15 (G.d f5) f2
  have f50 : G.Pos (G.R a) (G.R x) (G.R (G.R b)) := G.gpq (G.d f10) (G.d f37) (G.d f25) f20 f9
  have f51 : G.Pos G.O (G.R x) (G.R (G.R x)) := G.rotP G.RO.symm rfl rfl nx
  have f52 : G.Pos (G.R x) (G.R (G.R x)) (G.R a) := G.gpq (G.d f48) (G.d f49) (G.c f50) (G.c f51) (G.c f47)
  have f53 : G.Pos (G.R b) (G.R x) b := G.gpp f5 (G.d hab.t2) f10 (G.d nb) (G.d f6)
  have f54 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f55 : G.Pos (G.R (G.R b)) a (G.R x) := G.gpp f29 (G.c f45) (G.c f27) (G.d f3) (G.d f4)
  have f56 : G.Pos (G.R (G.R b)) b (G.R x) := G.gpq f24 (G.d f3) f55 (G.c f32) f29
  have f57 : G.Pos b (G.R x) a := G.gpq (G.d f53) (G.d f24) f54 (G.c f56) (G.d f32)
  have f58 : G.Pos (G.R x) (G.R (G.R x)) b := G.gpp (G.c f40) (G.c f41) f52 (G.c f57) (G.c f21)
  have f59 : G.Pos (G.R a) (G.R (G.R x)) b := G.gpq (G.d f52) (G.d hab.t1) f41 (G.c f36) f21
  have f60 : G.Pos b x (G.R (G.R x)) := G.gpq hx.d1 (G.d f58) (G.d f59) (G.d f14) (G.d f41)
  have f61 : G.Pos b x a := G.gpq hx.d1 (G.d hab.o1) (G.c hab.t1) f11 (G.c hab.o2)
  have f62 : G.Pos (G.R a) (G.R x) y := G.rotP rfl rfl (G.cube y).symm h1.u2
  have f63 : G.Pos (G.R a) (G.R x) x := G.gpq (G.d f10) (G.d hx.d3) f8 f21 f19
  have f64 : G.Pos (G.R a) y b := G.gpq f62 (G.c hx.d1) f41 (G.c h1.v0) f63
  have f65 : G.Pos (G.R b) (G.R x) y := G.rotP rfl rfl (G.cube y).symm h2.u2
  have f66 : G.Pos (G.R x) y a := G.gpp hr (G.c f21) (G.c f62) (G.c f40) f52
  have f67 : G.Pos (G.R x) y b := G.gpp f66 (G.c f41) (G.c f62) (G.c f57) (G.c f21)
  have f68 : G.Pos (G.R a) (G.R b) y := G.gpp (G.d f10) (G.c h1.v0) f8 f62 f63
  have f69 : G.Pos y b (G.R b) := G.gpp (G.c f64) (G.d f65) (G.c f67) (G.d f68) (G.d f62)
  have f70 : G.Pos b (G.R b) (G.R (G.R x)) := G.gpq hab.t2 (G.d f58) (G.d f59) (G.d f53) (G.d f41)
  have f71 : G.Pos (G.R x) (G.R (G.R b)) (G.R (G.R y)) := G.rotP rfl rfl rfl h2.v1
  have f72 : G.Pos (G.R (G.R x)) b y := G.rotP rfl (G.cube b).symm (G.cube y).symm f71
  have f73 : G.Pos (G.R x) (G.R (G.R a)) y := G.rotP rfl rfl (G.cube y).symm h1.v2
  have f74 : G.Pos (G.R a) (G.R x) (G.R (G.R y)) := G.rotP rfl rfl rfl h1.u1
  have f75 : G.Pos (G.R (G.R a)) (G.R (G.R x)) y := G.rotP rfl rfl (G.cube y).symm f74
  have f76 : G.Pos (G.R (G.R b)) (G.R (G.R x)) (G.R b) := G.gpq f23 (G.c f32) f29 f42 f24
  have f77 : G.Pos (G.R (G.R b)) (G.R (G.R x)) (G.R a) := G.gpp f42 (G.c f25) f76 (G.d f31) (G.c f32)
  have f78 : G.Pos (G.R a) (G.R (G.R a)) (G.R (G.R x)) := G.gpp (G.d f37) (G.c f36) f18 (G.d f77) (G.d f33)
  have f79 : G.Pos (G.R (G.R a)) (G.R (G.R x)) (G.R x) := G.gpq (G.d f46) (G.d f20) f45 (G.c f78) f37
  have f80 : G.Pos (G.R (G.R a)) (G.R (G.R b)) y := G.gpp (G.d f46) (G.c f73) f45 f75 f79
  have f81 : G.Pos (G.R b) (G.R x) (G.R (G.R y)) := G.rotP rfl rfl rfl h2.u1
  have f82 : G.Pos (G.R (G.R b)) (G.R (G.R x)) y := G.rotP rfl rfl (G.cube y).symm f81
  have f83 : G.Pos (G.R (G.R b)) a y := G.gpp f23 (G.c f80) (G.c f27) f82 f46
  have f84 : G.Pos (G.R b) (G.R (G.R b)) x := G.gpp (G.c f1) (G.c f8) f25 (G.d f12) (G.d f6)
  have f85 : G.Pos b x (G.R (G.R b)) := G.gpp f11 (G.d f24) f61 (G.d f30) (G.d hab.o1)
  have f86 : G.Pos (G.R (G.R b)) a x := G.gpp f24 (G.c f84) f29 (G.d f85) (G.c f32)
  have f87 : G.Pos a b y := G.gpp (G.d f61) (G.c f83) (G.c f24) h1.u0 (G.c f86)
  have f88 : G.Pos a b (G.R (G.R x)) := G.gpp (G.c hab.o1) (G.c f23) (G.c f24) f35 (G.d f26)
  have f89 : G.Pos (G.R x) (G.R (G.R x)) x := G.gpp (G.c f51) (G.c f63) f52 (G.d nx) (G.d f49)
  have f90 : G.Pos (G.R a) (G.R (G.R x)) x := G.gpq (G.d f52) (G.d hx.d3) f63 (G.c f36) f21
  have f91 : G.Pos x (G.R b) (G.R (G.R x)) := G.gpq (G.d f8) (G.d f89) (G.d f90) (G.d f13) (G.d f63)
  have f92 : G.Pos a x (G.R b) := G.gpq (G.d f61) (G.d f19) (G.d f54) hx.d3 hab.t1
  have f93 : G.Pos (G.R x) (G.R (G.R b)) y := G.rotP rfl rfl (G.cube y).symm h2.v2
  have f94 : G.Pos G.O a x := G.gpp hab.o1 (G.c f7) na (G.d f11) hab.o2
  have f95 : G.Pos x (G.R x) a := G.gpq (G.d f13) (G.d f94) (G.c f92) (G.c nx) (G.c f12)
  have f96 : G.Pos (G.R b) (G.R x) a := G.gpq f0 (G.d f29) (G.d f38) f3 f4
  have f97 : G.Pos (G.R x) (G.R (G.R b)) x := G.gpp (G.d f55) (G.c f13) (G.c f3) (G.c f95) (G.c f96)
  have f98 : G.Pos (G.R x) y G.O := G.gpp hr (G.d f49) (G.c f62) (G.c f51) f52
  have f99 : G.Pos (G.R x) y x := G.gpq f93 (G.d nx) f97 f98 (G.c f47)
  have f100 : G.Pos a x (G.R (G.R x)) := G.gpp (G.c f94) (G.c f23) (G.c f86) f35 (G.d f26)
  have f101 : G.Pos (G.R (G.R x)) (G.R y) x := G.rotP rfl rfl (G.cube x).symm hr
  have f102 : G.Pos x (G.R (G.R y)) (G.R x) := G.rotP (G.cube x).symm rfl rfl f101
  have f103 : G.Pos (G.R x) (G.R (G.R a)) (G.R (G.R y)) := G.rotP rfl rfl rfl h1.v1
  have f104 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f2) (G.d hab.t2) (G.c f9) (G.d nb) (G.d f6)
  have f105 : G.Pos (G.R b) (G.R (G.R a)) x := G.gpp f104 (G.c f8) (G.c f9) (G.d hx.d2) (G.d hab.t2)
  have f106 : G.Pos (G.R (G.R a)) x (G.R x) := G.gpp (G.c f17) (G.c f0) (G.c f105) (G.d f20) (G.d f9)
  have f107 : G.Pos (G.R x) G.O (G.R (G.R y)) := G.gpq (G.d f44) (G.d f102) f103 (G.d nx) (G.d f106)
  have f108 : G.Pos (G.R x) (G.R (G.R x)) (G.R (G.R y)) := G.gpp (G.c f51) (G.c f74) f52 f107 (G.d f49)
  have f109 : G.Pos (G.R a) (G.R x) (G.R y) := G.rotP rfl rfl rfl h1.u0
  have f110 : G.Pos (G.R (G.R a)) (G.R (G.R x)) (G.R (G.R y)) := G.rotP rfl rfl rfl f109
  have f111 : G.Pos (G.R (G.R x)) (G.R (G.R y)) y := G.gpp (G.c f108) (G.c f75) (G.c f110) (G.d hr) (G.c f79)
  have f112 : G.Pos (G.R (G.R x)) a y := G.rotP rfl (G.cube a).symm (G.cube y).symm f103
  have f113 : G.Pos x (G.R (G.R y)) (G.R (G.R x)) := G.gpq h1.v2 (G.d f89) (G.d f90) f102 (G.d f63)
  have f114 : G.Pos (G.R x) (G.R (G.R a)) (G.R y) := G.rotP rfl rfl rfl h1.v0
  have f115 : G.Pos (G.R (G.R x)) a (G.R (G.R y)) := G.rotP rfl (G.cube a).symm rfl f114
  have f116 : G.Pos (G.R (G.R x)) x y := G.gpq (G.d f100) f111 f112 (G.d f113) f115
  have f117 : G.Pos (G.R x) (G.R (G.R x)) (G.R b) := G.gpq (G.d f48) (G.c f5) (G.c f3) (G.c f51) (G.c f47)
  have f118 : G.Pos (G.R (G.R a)) (G.R (G.R x)) (G.R b) := G.gpq (G.d f46) (G.d f9) (G.c f4) (G.c f78) f37
  have f119 : G.Pos (G.R (G.R x)) (G.R b) y := G.gpp (G.c f117) (G.c f75) (G.c f118) (G.d hr) (G.c f79)
  have f120 : G.Pos a (G.R b) y := G.gpp (G.d f96) (G.c f83) (G.c f29) (G.d f66) (G.c f55)
  have f121 : G.Pos a (G.R b) (G.R (G.R x)) := G.gpq (G.d f19) f40 f36 (G.d f96) (G.d f21)
  exact ⟨hx.d2, (G.d f14), h2.u0, f60, f61, (G.d f53), (G.c f69), f70, f54, (G.d f67), (G.d f58), f57, (G.c f72), (G.c f87), (G.c f88), (G.d f13), h2.v0, f91, (G.c f92), (G.d f99), (G.d f89), f95, (G.c f116), (G.c h1.u0), (G.c f100), f65, (G.d f117), f96, (G.c f119), (G.c f120), (G.c f121), hr, f66, (G.c f40), (G.d f112)⟩

/-- In the first cap the hull order agrees with the angular order. -/
theorem angC (G : Geo Pt) {a b x y : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (hab : Hx G a b)
    (hx : Ccap G a b x)
    (h1 : Sup G a y x)
    (h2 : Sup G x b y)
    (ho : G.Pos G.O y x) :
    False := by
  have f0 : G.Pos (G.R a) (G.R b) (G.R x) := G.rotP rfl rfl rfl hx.c1
  have f1 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f2 : G.Pos (G.R b) b (G.R x) := G.rotP rfl (G.cube b).symm rfl hx.c3
  have f3 : G.Pos (G.R b) G.O (G.R x) := G.gpp (G.d nb) (G.c f0) (G.d f1) f2 (G.d hab.t2)
  have f4 : G.Pos (G.R a) (G.R y) (G.R x) := G.rotP rfl rfl rfl h1.u0
  have f5 : G.Pos (G.R x) (G.R b) (G.R y) := G.rotP rfl rfl rfl h2.u0
  have f6 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f7 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl hx.c2
  have f8 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f9 : G.Pos (G.R a) (G.R x) G.O := G.gpq f0 (G.c f6) (G.c f1) f7 f8
  have f10 : G.Pos G.O (G.R y) (G.R x) := G.rotP G.RO.symm rfl rfl ho
  have fx : G.Pos (G.R x) (G.R b) (G.R a) := G.gpp (G.d f3) (G.d f4) f5 (G.c f9) (G.d f10)
  exact G.absurd fx (G.d f0)

/-- In the second cap the hull order is opposite to the angular order. -/
theorem angD (G : Geo Pt) {a b x y : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (hab : Hx G a b)
    (hx : Dcap G a b x)
    (h1 : Sup G a y x)
    (h2 : Sup G b x y)
    (ho : G.Pos G.O x y) :
    False := by
  have f0 : G.Pos b x G.O := G.gpq hx.d1 (G.c nb) (G.c hab.o2) hx.d2 hab.t2
  have f1 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c hx.d1) (G.d hab.o2) (G.d hx.d3) (G.d hab.t1)
  have fx : G.Pos x (G.R a) b := G.gpq (G.d h1.v0) (G.c f0) (G.c h2.u0) (G.d f1) (G.c ho)
  exact G.absurd fx (G.d hx.d1)

/-- A point beyond the edge a, R a of the first triangle is on the inner side of the opposite edge of the second. -/
theorem ear (G : Geo Pt) {a b x : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (hab : Hx G a b)
    (hs : Sup G a b x)
    (hx : G.Pos a x (G.R a)) :
    G.Pos (G.R b) (G.R (G.R b)) x := by
  have f0 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f1 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f2 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f1) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f3 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f4 : G.Pos a x (G.R b) := G.gpq hs.u0 (G.d f2) (G.d f3) hx hab.t1
  have f5 : G.Pos (G.R b) (G.R (G.R a)) x := G.rotP rfl rfl (G.cube x).symm hs.v2
  have f6 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f7 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f6
  have f8 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f9 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f8
  have f10 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f11 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f1
  have f12 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f7) (G.d f0) (G.c f9) (G.d f10) (G.d f11)
  have f13 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f14 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f8 (G.d hab.o2) (G.c hab.t2) (G.c f13) (G.c f1)
  have f15 : G.Pos (G.R a) G.O x := G.gpp (G.d na) (G.c hs.v0) (G.d hab.o2) (G.d hx) (G.d hab.t1)
  have f16 : G.Pos (G.R a) (G.R (G.R a)) x := G.gpp (G.c f13) (G.c hs.v0) f14 f15 (G.d hab.o2)
  have f17 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f13) (G.d hx) f16 (G.d na) f15
  have f18 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f11) (G.d f8) (G.c f0) (G.d f13) (G.d f6)
  have f19 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f9 (G.d f8) (G.c f0) (G.c f17) f18
  have f20 : G.Pos (G.R b) (G.R (G.R b)) x := G.gpq f0 (G.d f4) f5 (G.d f12) (G.d f19)
  exact f20

/-- A hull orbit is not inside the hull of the other hull orbit and an external orbit. -/
theorem noaC (G : Geo Pt) {a b x : Pt}
    (hx : Ccap G a b x)
    (hs : Sup G x b a) :
    False := by
  have fx : G.Pos x b a := hs.u0
  exact G.absurd fx (G.d hx.c1)

/-- A hull orbit is not inside the hull of the other hull orbit and an external orbit. -/
theorem noaD (G : Geo Pt) {a b x : Pt}
    (hx : Dcap G a b x)
    (hs : Sup G b x a) :
    False := by
  have fx : G.Pos b x (G.R a) := hs.u1
  exact G.absurd fx hx.d1

/-- A hull orbit is not inside the hull of the other hull orbit and an external orbit. -/
theorem nobC (G : Geo Pt) {a b x : Pt}
    (hx : Ccap G a b x)
    (hs : Sup G a x b) :
    False := by
  have fx : G.Pos a x b := hs.u0
  exact G.absurd fx hx.c1

/-- A hull orbit is not inside the hull of the other hull orbit and an external orbit. -/
theorem nobD (G : Geo Pt) {a b x : Pt}
    (hx : Dcap G a b x)
    (hs : Sup G a x b) :
    False := by
  have fx : G.Pos x (G.R a) b := hs.v0
  exact G.absurd fx (G.d hx.d1)

end ErdosSzekeres.CapOrbit
