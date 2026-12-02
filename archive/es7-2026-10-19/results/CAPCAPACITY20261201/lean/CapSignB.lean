import CapSignBase

/-!
# Sign derivations (generated)

Every lemma below is a chain of three-term Grassmann-Pluecker steps (`gpp`, `gpq`) and rotations (`rotP`)
written out as explicit terms. The generator only searches; the kernel checks every step.
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type}

/-- Visibility of a nested pair in one cap. Heptagon: a0, b0, a1, c1, d1, d2, b2. -/
theorem visPC (G : Geo Pt) {a b c d : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nd : G.Pos G.O d (G.R d))
    (hab : Hx G a b)
    (hc : Ccap G a b c)
    (hd : Ccap G a b d)
    (ht : Tri G c d)
    (hv : G.Pos c d (G.R d)) :
    Hept G a b (G.R a) (G.R c) (G.R d) (G.R (G.R d)) (G.R (G.R b)) := by
  have f0 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f1 : G.Pos (G.R a) (G.R b) (G.R c) := G.rotP rfl rfl rfl hc.c1
  have f2 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f3 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f2) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f4 : G.Pos (G.R b) b (G.R c) := G.rotP rfl (G.cube b).symm rfl hc.c3
  have f5 : G.Pos (G.R b) a (G.R c) := G.gpp (G.c f0) (G.c f1) (G.c f3) f4 (G.d hab.t2)
  have f6 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f7 : G.Pos (G.R a) (G.R c) (G.R (G.R a)) := G.rotP rfl rfl rfl hc.c2
  have f8 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f9 : G.Pos (G.R a) (G.R c) G.O := G.gpq f1 (G.c f6) (G.c f2) f7 f8
  have f10 : G.Pos (G.R a) (G.R c) a := G.gpq f1 (G.d na) f3 f9 (G.c f2)
  have f11 : G.Pos a b (G.R c) := G.gpp hab.t1 (G.c f5) (G.d f0) (G.d f10) (G.d f3)
  have f12 : G.Pos (G.R a) (G.R b) (G.R d) := G.rotP rfl rfl rfl hd.c1
  have f13 : G.Pos (G.R b) b (G.R d) := G.rotP rfl (G.cube b).symm rfl hd.c3
  have f14 : G.Pos (G.R b) a (G.R d) := G.gpp (G.c f0) (G.c f12) (G.c f3) f13 (G.d hab.t2)
  have f15 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl hd.c2
  have f16 : G.Pos (G.R a) (G.R d) G.O := G.gpq f12 (G.c f6) (G.c f2) f15 f8
  have f17 : G.Pos (G.R a) (G.R d) a := G.gpq f12 (G.d na) f3 f16 (G.c f2)
  have f18 : G.Pos a b (G.R d) := G.gpp hab.t1 (G.c f14) (G.d f0) (G.d f17) (G.d f3)
  have f19 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f20 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f19
  have f21 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl f12
  have f22 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f8
  have f23 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f24 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f23
  have f25 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R d)) := G.rotP rfl rfl rfl f13
  have f26 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f27 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f26 (G.d f2) (G.c f8) (G.c f23) (G.c f19)
  have f28 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f23) (G.d hab.t2) f27 (G.d nb) (G.d f2)
  have f29 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f8 (G.d hab.o2) (G.c hab.t2) (G.c f6) (G.c f2)
  have f30 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f2
  have f31 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f30) (G.d f8) (G.c f26) (G.d f6) (G.d f19)
  have f32 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f26
  have f33 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f6
  have f34 : G.Pos a b (G.R (G.R a)) := G.gpp (G.c hab.o1) (G.d f22) (G.c f32) (G.d f33) (G.d f20)
  have f35 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f6) (G.d hab.t1) f29 (G.d na) (G.d hab.o2)
  have f36 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f22 (G.c f29) f31 (G.d f34) (G.c f35)
  have f37 : G.Pos (G.R (G.R b)) b (G.R (G.R d)) := G.gpp (G.c f28) (G.c f21) (G.c f36) f25 (G.d f26)
  have f38 : G.Pos (G.R (G.R b)) G.O (G.R (G.R d)) := G.gpq (G.c f24) f25 f37 (G.d f23) (G.c f28)
  have f39 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.gpp (G.c f20) (G.c f21) (G.c f22) f38 (G.d f30)
  have f40 : G.Pos a d G.O := G.gpq hd.c1 (G.c na) (G.c hab.o1) hd.c2 hab.t1
  have f41 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f42 : G.Pos G.O (G.R (G.R d)) d := G.rotP G.RO.symm rfl (G.cube d).symm f41
  have f43 : G.Pos b G.O d := G.gpp (G.d f24) (G.c hd.c1) (G.d hab.o1) hd.c3 (G.d f32)
  have f44 : G.Pos G.O (G.R (G.R b)) d := G.gpp f20 (G.c f43) f24 (G.d f40) hab.o1
  have f45 : G.Pos G.O (G.R (G.R d)) a := G.gpp (G.c f38) (G.d f40) f42 f20 f44
  have f46 : G.Pos a b (G.R (G.R d)) := G.gpp (G.c hab.o1) (G.c f39) (G.c f32) (G.d f45) (G.d f20)
  have f47 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq hab.t1 (G.d f22) (G.c f32) (G.d f35) f34
  have f48 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpp (G.c na) (G.c f39) f47 (G.d f45) (G.d f20)
  have f49 : G.Pos (G.R c) (G.R d) (G.R (G.R d)) := G.rotP rfl rfl rfl hv
  have f50 : G.Pos a c (G.R b) := G.gpq hc.c1 (G.d f3) (G.d f0) hc.c2 hab.t1
  have f51 : G.Pos a c (G.R c) := G.gpp hc.c2 (G.c f5) f50 (G.d f10) (G.d f3)
  have f52 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f15
  have f53 : G.Pos (G.R (G.R a)) (G.R (G.R d)) G.O := G.gpq f21 (G.c f33) (G.c f30) f52 f22
  have f54 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R b) := G.gpq f21 (G.d f19) (G.c f26) f53 (G.c f30)
  have f55 : G.Pos (G.R b) G.O (G.R c) := G.gpp (G.d nb) (G.c f1) (G.d f2) f4 (G.d hab.t2)
  have f56 : G.Pos (G.R b) (G.R (G.R a)) (G.R c) := G.gpp (G.c f19) (G.c f1) (G.c f8) f55 (G.d f2)
  have f57 : G.Pos G.O (G.R b) (G.R (G.R d)) := G.gpp f19 (G.c f38) f23 (G.d f53) f30
  have f58 : G.Pos (G.R b) (G.R (G.R d)) (G.R c) := G.gpq (G.d f54) f55 f56 (G.c f57) (G.c f19)
  have f59 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f22 (G.d f8) (G.c f26) (G.c f35) f31
  have f60 : G.Pos (G.R (G.R a)) a (G.R c) := G.gpp (G.c f35) (G.c f56) f59 (G.d f7) (G.d f8)
  have f61 : G.Pos a (G.R c) (G.R (G.R b)) := G.gpq (G.d f10) (G.d f22) f47 (G.c f60) (G.d f35)
  have f62 : G.Pos (G.R a) (G.R c) (G.R (G.R b)) := G.gpq f1 (G.d f31) (G.d f27) f7 f8
  have f63 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R d)) := G.gpp (G.c f27) (G.c f21) (G.c f31) f25 (G.d f26)
  have f64 : G.Pos (G.R b) (G.R (G.R b)) (G.R c) := G.gpp (G.c f23) (G.c f1) f27 f55 (G.d f2)
  have f65 : G.Pos (G.R (G.R b)) (G.R c) (G.R (G.R d)) := G.gpq (G.d f62) f25 f63 (G.c f64) (G.c f27)
  have f66 : G.Pos (G.R c) (G.R (G.R d)) a := G.gpq (G.d f58) (G.c f61) (G.d f5) (G.c f65) (G.d f64)
  have f67 : G.Pos (G.R c) (G.R d) a := G.gpp f49 (G.d f51) (G.c ht.t1) f66 (G.c ht.t2)
  have f68 : G.Pos (G.R b) G.O (G.R d) := G.gpp (G.d nb) (G.c f12) (G.d f2) f13 (G.d hab.t2)
  have f69 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.gpp (G.c f19) (G.c f12) (G.c f8) f68 (G.d f2)
  have f70 : G.Pos (G.R b) (G.R (G.R d)) (G.R d) := G.gpq (G.d f54) f68 f69 (G.c f57) (G.c f19)
  have f71 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f35) (G.c f69) f59 (G.d f15) (G.d f8)
  have f72 : G.Pos a (G.R d) (G.R (G.R b)) := G.gpq (G.d f17) (G.d f22) f47 (G.c f71) (G.d f35)
  have f73 : G.Pos (G.R a) (G.R d) (G.R (G.R b)) := G.gpq f12 (G.d f31) (G.d f27) f15 f8
  have f74 : G.Pos (G.R b) (G.R (G.R b)) (G.R d) := G.gpp (G.c f23) (G.c f12) f27 f68 (G.d f2)
  have f75 : G.Pos (G.R (G.R b)) (G.R d) (G.R (G.R d)) := G.gpq (G.d f73) f25 f63 (G.c f74) (G.c f27)
  have f76 : G.Pos (G.R d) (G.R (G.R d)) a := G.gpq (G.d f70) (G.c f72) (G.d f14) (G.c f75) (G.d f74)
  have f77 : G.Pos (G.R a) (G.R c) b := G.gpq f1 (G.d hab.o2) (G.c hab.t2) f9 (G.c f2)
  have f78 : G.Pos (G.R a) (G.R d) b := G.gpq f12 (G.d hab.o2) (G.c hab.t2) f16 (G.c f2)
  have f79 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpq f21 (G.c f35) f31 f52 f22
  have f80 : G.Pos (G.R a) (G.R (G.R b)) b := G.gpq (G.d f31) (G.d hab.t1) f29 (G.c f47) f35
  have f81 : G.Pos (G.R a) (G.R (G.R d)) b := G.gpq (G.d f79) f80 f29 (G.c f63) (G.d f31)
  have f82 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R c)) := G.rotP rfl rfl rfl f1
  have f83 : G.Pos G.O (G.R c) (G.R (G.R a)) := G.gpq (G.d f9) f19 f6 (G.c f55) f2
  have f84 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R c) := G.gpp f31 (G.c f56) (G.c f26) (G.d f7) (G.d f8)
  have f85 : G.Pos (G.R (G.R a)) (G.R (G.R c)) a := G.rotP rfl rfl (G.cube a).symm f7
  have f86 : G.Pos (G.R (G.R a)) (G.R (G.R c)) G.O := G.gpq f82 (G.c f33) (G.c f30) f85 f22
  have f87 : G.Pos (G.R (G.R a)) (G.R (G.R c)) (G.R c) := G.gpq f82 (G.d f83) f84 f86 (G.c f30)
  have f88 : G.Pos (G.R c) (G.R (G.R c)) (G.R d) := G.rotP rfl rfl rfl ht.t0
  have f89 : G.Pos (G.R (G.R a)) (G.R (G.R c)) (G.R b) := G.gpq f82 (G.d f19) (G.c f26) f86 (G.c f30)
  have f90 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R c)) := G.rotP rfl rfl rfl f4
  have f91 : G.Pos (G.R (G.R b)) b (G.R (G.R c)) := G.gpp (G.c f28) (G.c f82) (G.c f36) f90 (G.d f26)
  have f92 : G.Pos (G.R (G.R b)) G.O (G.R (G.R c)) := G.gpq (G.c f24) f90 f91 (G.d f23) (G.c f28)
  have f93 : G.Pos G.O (G.R b) (G.R (G.R c)) := G.gpp f19 (G.c f92) f23 (G.d f86) f30
  have f94 : G.Pos (G.R b) (G.R (G.R c)) (G.R c) := G.gpq (G.d f89) f55 f56 (G.c f93) (G.c f19)
  have f95 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R c)) := G.gpp (G.c f27) (G.c f82) (G.c f31) f90 (G.d f26)
  have f96 : G.Pos (G.R (G.R b)) (G.R c) (G.R (G.R c)) := G.gpq (G.d f62) f90 f95 (G.c f64) (G.c f27)
  have f97 : G.Pos (G.R c) (G.R (G.R c)) a := G.gpq (G.d f94) (G.c f61) (G.d f5) (G.c f96) (G.d f64)
  have f98 : G.Pos (G.R c) (G.R (G.R a)) (G.R d) := G.gpp (G.d f87) f67 (G.d f60) f88 f97
  have f99 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f19) (G.d hab.t2) (G.c f8) (G.d nb) (G.d f2)
  have f100 : G.Pos (G.R (G.R a)) b (G.R c) := G.gpp (G.c f29) (G.c f56) (G.c f99) (G.d f7) (G.d f8)
  have f101 : G.Pos (G.R c) (G.R d) b := G.gpq f98 (G.d f11) (G.d f100) f67 (G.d f60)
  have f102 : G.Pos b (G.R c) (G.R (G.R b)) := G.gpp (G.c f4) (G.d f32) (G.c f11) (G.d f28) f0
  have f103 : G.Pos (G.R c) (G.R (G.R d)) b := G.gpq (G.d f58) (G.c f102) (G.d f4) (G.c f65) (G.d f64)
  have f104 : G.Pos G.O b (G.R d) := G.gpp hab.o2 (G.c f68) nb (G.d f16) f2
  have f105 : G.Pos (G.R d) (G.R (G.R d)) b := G.gpq (G.d f70) (G.d f104) (G.d f13) (G.c f41) (G.d f68)
  have f106 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpp (G.c f13) (G.d f32) (G.c f18) (G.d f28) f0
  have f107 : G.Pos (G.R c) (G.R d) (G.R a) := G.gpq f98 (G.c f77) (G.c f7) f101 (G.d f100)
  have f108 : G.Pos (G.R a) (G.R c) (G.R (G.R d)) := G.gpp f7 (G.c f63) f62 (G.d f79) (G.d f31)
  have f109 : G.Pos G.O (G.R d) (G.R (G.R a)) := G.gpq (G.d f16) f19 f6 (G.c f68) f2
  have f110 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R d) := G.gpp f31 (G.c f69) (G.c f26) (G.d f15) (G.d f8)
  have f111 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R d) := G.gpq f21 (G.d f109) f110 f53 (G.c f30)
  have f112 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq (G.d f111) (G.c f16) (G.c f15) (G.c f41) (G.c f109)
  have f113 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R c) := G.gpq f21 (G.d f83) f84 f53 (G.c f30)
  have f114 : G.Pos (G.R c) (G.R d) (G.R (G.R b)) := G.gpq f98 (G.c f65) (G.d f84) f49 (G.d f113)
  exact ⟨hab.t1, f11, f18, f46, (G.c f32), (G.d f10), (G.d f17), f48, f47, (G.d f67), (G.d f66), f61, (G.d f76), f72, (G.c f39), (G.d f77), (G.d f78), (G.d f81), (G.d f80), (G.d f101), (G.d f103), f102, (G.d f105), f106, (G.c f37), (G.d f107), f108, f62, (G.d f112), f73, (G.c f63), f49, f114, (G.c f65), (G.c f75)⟩

/-- Visibility of a nested pair in one cap. Heptagon: a0, b0, a1, d1, d2, c2, b2. -/
theorem visMC (G : Geo Pt) {a b c d : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nc : G.Pos G.O c (G.R c))
    (nd : G.Pos G.O d (G.R d))
    (hab : Hx G a b)
    (hc : Ccap G a b c)
    (hd : Ccap G a b d)
    (ht : Tri G c d)
    (hv : G.Pos c (G.R (G.R d)) d) :
    Hept G a b (G.R a) (G.R d) (G.R (G.R d)) (G.R (G.R c)) (G.R (G.R b)) := by
  have f0 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f1 : G.Pos (G.R a) (G.R b) (G.R d) := G.rotP rfl rfl rfl hd.c1
  have f2 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f3 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f2) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f4 : G.Pos (G.R b) b (G.R d) := G.rotP rfl (G.cube b).symm rfl hd.c3
  have f5 : G.Pos (G.R b) a (G.R d) := G.gpp (G.c f0) (G.c f1) (G.c f3) f4 (G.d hab.t2)
  have f6 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f7 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl hd.c2
  have f8 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f9 : G.Pos (G.R a) (G.R d) G.O := G.gpq f1 (G.c f6) (G.c f2) f7 f8
  have f10 : G.Pos (G.R a) (G.R d) a := G.gpq f1 (G.d na) f3 f9 (G.c f2)
  have f11 : G.Pos a b (G.R d) := G.gpp hab.t1 (G.c f5) (G.d f0) (G.d f10) (G.d f3)
  have f12 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f13 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f12
  have f14 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl f1
  have f15 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f8
  have f16 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f17 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f16
  have f18 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R d)) := G.rotP rfl rfl rfl f4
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
  have f30 : G.Pos (G.R (G.R b)) b (G.R (G.R d)) := G.gpp (G.c f21) (G.c f14) (G.c f29) f18 (G.d f19)
  have f31 : G.Pos (G.R (G.R b)) G.O (G.R (G.R d)) := G.gpq (G.c f17) f18 f30 (G.d f16) (G.c f21)
  have f32 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.gpp (G.c f13) (G.c f14) (G.c f15) f31 (G.d f23)
  have f33 : G.Pos a d G.O := G.gpq hd.c1 (G.c na) (G.c hab.o1) hd.c2 hab.t1
  have f34 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f35 : G.Pos G.O (G.R (G.R d)) d := G.rotP G.RO.symm rfl (G.cube d).symm f34
  have f36 : G.Pos b G.O d := G.gpp (G.d f17) (G.c hd.c1) (G.d hab.o1) hd.c3 (G.d f25)
  have f37 : G.Pos G.O (G.R (G.R b)) d := G.gpp f13 (G.c f36) f17 (G.d f33) hab.o1
  have f38 : G.Pos G.O (G.R (G.R d)) a := G.gpp (G.c f31) (G.d f33) f35 f13 f37
  have f39 : G.Pos a b (G.R (G.R d)) := G.gpp (G.c hab.o1) (G.c f32) (G.c f25) (G.d f38) (G.d f13)
  have f40 : G.Pos (G.R a) (G.R b) (G.R c) := G.rotP rfl rfl rfl hc.c1
  have f41 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R c)) := G.rotP rfl rfl rfl f40
  have f42 : G.Pos (G.R b) b (G.R c) := G.rotP rfl (G.cube b).symm rfl hc.c3
  have f43 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R c)) := G.rotP rfl rfl rfl f42
  have f44 : G.Pos (G.R (G.R b)) b (G.R (G.R c)) := G.gpp (G.c f21) (G.c f41) (G.c f29) f43 (G.d f19)
  have f45 : G.Pos (G.R (G.R b)) G.O (G.R (G.R c)) := G.gpq (G.c f17) f43 f44 (G.d f16) (G.c f21)
  have f46 : G.Pos (G.R (G.R b)) a (G.R (G.R c)) := G.gpp (G.c f13) (G.c f41) (G.c f15) f45 (G.d f23)
  have f47 : G.Pos a c G.O := G.gpq hc.c1 (G.c na) (G.c hab.o1) hc.c2 hab.t1
  have f48 : G.Pos G.O (G.R c) (G.R (G.R c)) := G.rotP G.RO.symm rfl rfl nc
  have f49 : G.Pos G.O (G.R (G.R c)) c := G.rotP G.RO.symm rfl (G.cube c).symm f48
  have f50 : G.Pos b G.O c := G.gpp (G.d f17) (G.c hc.c1) (G.d hab.o1) hc.c3 (G.d f25)
  have f51 : G.Pos G.O (G.R (G.R b)) c := G.gpp f13 (G.c f50) f17 (G.d f47) hab.o1
  have f52 : G.Pos G.O (G.R (G.R c)) a := G.gpp (G.c f45) (G.d f47) f49 f13 f51
  have f53 : G.Pos a b (G.R (G.R c)) := G.gpp (G.c hab.o1) (G.c f46) (G.c f25) (G.d f52) (G.d f13)
  have f54 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq hab.t1 (G.d f15) (G.c f25) (G.d f28) f27
  have f55 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpp (G.c na) (G.c f32) f54 (G.d f38) (G.d f13)
  have f56 : G.Pos a (G.R a) (G.R (G.R c)) := G.gpp (G.c na) (G.c f46) f54 (G.d f52) (G.d f13)
  have f57 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f7
  have f58 : G.Pos (G.R (G.R a)) (G.R (G.R d)) G.O := G.gpq f14 (G.c f26) (G.c f23) f57 f15
  have f59 : G.Pos G.O (G.R b) (G.R (G.R d)) := G.gpp f12 (G.c f31) f16 (G.d f58) f23
  have f60 : G.Pos (G.R b) a (G.R c) := G.gpp (G.c f0) (G.c f40) (G.c f3) f42 (G.d hab.t2)
  have f61 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f13) (G.d f19) (G.c f15) (G.d f16) (G.d f23)
  have f62 : G.Pos b (G.R b) c := G.gpp (G.d f21) (G.c hc.c1) f0 hc.c3 (G.d f25)
  have f63 : G.Pos a c (G.R b) := G.gpq hc.c1 (G.d f3) (G.d f0) hc.c2 hab.t1
  have f64 : G.Pos (G.R b) (G.R (G.R b)) c := G.gpp (G.d f61) (G.c f62) f21 (G.d f63) (G.c f0)
  have f65 : G.Pos (G.R b) G.O (G.R c) := G.gpp (G.d nb) (G.c f40) (G.d f2) f42 (G.d hab.t2)
  have f66 : G.Pos (G.R b) (G.R (G.R b)) (G.R c) := G.gpp (G.c f16) (G.c f40) f20 f65 (G.d f2)
  have f67 : G.Pos (G.R b) c (G.R c) := G.gpq f64 f42 f66 (G.c f62) f21
  have f68 : G.Pos a d (G.R b) := G.gpq hd.c1 (G.d f3) (G.d f0) hd.c2 hab.t1
  have f69 : G.Pos (G.R a) (G.R c) (G.R (G.R a)) := G.rotP rfl rfl rfl hc.c2
  have f70 : G.Pos (G.R a) (G.R c) G.O := G.gpq f40 (G.c f6) (G.c f2) f69 f8
  have f71 : G.Pos (G.R a) (G.R c) a := G.gpq f40 (G.d na) f3 f70 (G.c f2)
  have f72 : G.Pos a d (G.R c) := G.gpp hd.c2 (G.c f60) f68 (G.d f71) (G.d f3)
  have f73 : G.Pos a c (G.R c) := G.gpp hc.c2 (G.c f60) f63 (G.d f71) (G.d f3)
  have f74 : G.Pos (G.R c) d (G.R d) := G.rotP rfl (G.cube d).symm rfl hv
  have f75 : G.Pos (G.R c) a (G.R d) := G.gpp (G.d f72) (G.c ht.t1) (G.d f73) f74 (G.c ht.t0)
  have f76 : G.Pos (G.R c) (G.R b) (G.R d) := G.gpp (G.d f60) (G.c ht.t1) (G.d f67) f75 (G.d f73)
  have f77 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R b) := G.gpq f14 (G.d f12) (G.c f19) f58 (G.c f23)
  have f78 : G.Pos (G.R b) (G.R (G.R a)) (G.R c) := G.gpp (G.c f12) (G.c f40) (G.c f8) f65 (G.d f2)
  have f79 : G.Pos (G.R b) (G.R (G.R d)) (G.R c) := G.gpq (G.d f77) f65 f78 (G.c f59) (G.c f12)
  have f80 : G.Pos (G.R b) G.O (G.R d) := G.gpp (G.d nb) (G.c f1) (G.d f2) f4 (G.d hab.t2)
  have f81 : G.Pos (G.R b) (G.R (G.R d)) (G.R d) := G.gpp (G.c f59) (G.c f76) f79 f80 f65
  have f82 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.gpp (G.c f12) (G.c f1) (G.c f8) f80 (G.d f2)
  have f83 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f15 (G.d f8) (G.c f19) (G.c f28) f24
  have f84 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f28) (G.c f82) f83 (G.d f7) (G.d f8)
  have f85 : G.Pos a (G.R d) (G.R (G.R b)) := G.gpq (G.d f10) (G.d f15) f54 (G.c f84) (G.d f28)
  have f86 : G.Pos (G.R a) (G.R d) (G.R (G.R b)) := G.gpq f1 (G.d f24) (G.d f20) f7 f8
  have f87 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R d)) := G.gpp (G.c f20) (G.c f14) (G.c f24) f18 (G.d f19)
  have f88 : G.Pos (G.R b) (G.R (G.R b)) (G.R d) := G.gpp (G.c f16) (G.c f1) f20 f80 (G.d f2)
  have f89 : G.Pos (G.R (G.R b)) (G.R d) (G.R (G.R d)) := G.gpq (G.d f86) f18 f87 (G.c f88) (G.c f20)
  have f90 : G.Pos (G.R d) (G.R (G.R d)) a := G.gpq (G.d f81) (G.c f85) (G.d f5) (G.c f89) (G.d f88)
  have f91 : G.Pos (G.R (G.R a)) (G.R (G.R c)) a := G.rotP rfl rfl (G.cube a).symm f69
  have f92 : G.Pos (G.R (G.R a)) (G.R (G.R c)) G.O := G.gpq f41 (G.c f26) (G.c f23) f91 f15
  have f93 : G.Pos G.O (G.R b) (G.R (G.R c)) := G.gpp f12 (G.c f45) f16 (G.d f92) f23
  have f94 : G.Pos (G.R (G.R a)) (G.R (G.R c)) (G.R b) := G.gpq f41 (G.d f12) (G.c f19) f92 (G.c f23)
  have f95 : G.Pos (G.R b) (G.R (G.R c)) (G.R c) := G.gpq (G.d f94) f65 f78 (G.c f93) (G.c f12)
  have f96 : G.Pos (G.R b) (G.R (G.R c)) (G.R d) := G.gpp (G.c f93) (G.c f76) f95 f80 f65
  have f97 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R c)) := G.gpp (G.c f20) (G.c f41) (G.c f24) f43 (G.d f19)
  have f98 : G.Pos (G.R (G.R b)) (G.R d) (G.R (G.R c)) := G.gpq (G.d f86) f43 f97 (G.c f88) (G.c f20)
  have f99 : G.Pos (G.R d) (G.R (G.R c)) a := G.gpq (G.d f96) (G.c f85) (G.d f5) (G.c f98) (G.d f88)
  have f100 : G.Pos a c (G.R (G.R b)) := G.gpq hc.c1 (G.d f13) (G.c f25) f47 (G.c hab.o1)
  have f101 : G.Pos a c (G.R (G.R c)) := G.gpp f47 (G.c f46) f100 (G.d f52) (G.d f13)
  have f102 : G.Pos (G.R c) (G.R (G.R c)) (G.R (G.R d)) := G.rotP rfl rfl rfl ht.t1
  have f103 : G.Pos (G.R (G.R a)) a (G.R c) := G.gpp (G.c f28) (G.c f78) f83 (G.d f69) (G.d f8)
  have f104 : G.Pos a (G.R c) (G.R (G.R b)) := G.gpq (G.d f71) (G.d f15) f54 (G.c f103) (G.d f28)
  have f105 : G.Pos (G.R a) (G.R c) (G.R (G.R b)) := G.gpq f40 (G.d f24) (G.d f20) f69 f8
  have f106 : G.Pos (G.R (G.R b)) (G.R c) (G.R (G.R c)) := G.gpq (G.d f105) f43 f97 (G.c f66) (G.c f20)
  have f107 : G.Pos (G.R c) (G.R (G.R c)) a := G.gpq (G.d f95) (G.c f104) (G.d f60) (G.c f106) (G.d f66)
  have f108 : G.Pos (G.R c) (G.R (G.R c)) (G.R d) := G.rotP rfl rfl rfl ht.t0
  have f109 : G.Pos (G.R (G.R c)) c (G.R (G.R d)) := G.rotP rfl (G.cube c).symm rfl f108
  have f110 : G.Pos (G.R c) (G.R (G.R c)) c := G.gpq (G.d f95) (G.d nc) (G.d f67) (G.c f48) (G.d f65)
  have f111 : G.Pos (G.R (G.R c)) a (G.R (G.R d)) := G.gpp (G.d f101) (G.c f102) (G.c f107) f109 (G.c f110)
  have f112 : G.Pos (G.R a) (G.R d) b := G.gpq f1 (G.d hab.o2) (G.c hab.t2) f9 (G.c f2)
  have f113 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R a) := G.gpq f14 (G.c f28) f24 f57 f15
  have f114 : G.Pos (G.R a) (G.R (G.R b)) b := G.gpq (G.d f24) (G.d hab.t1) f22 (G.c f54) f28
  have f115 : G.Pos (G.R a) (G.R (G.R d)) b := G.gpq (G.d f113) f114 f22 (G.c f87) (G.d f24)
  have f116 : G.Pos (G.R (G.R a)) (G.R (G.R c)) (G.R a) := G.gpq f41 (G.c f28) f24 f91 f15
  have f117 : G.Pos (G.R a) (G.R (G.R c)) b := G.gpq (G.d f116) f114 f22 (G.c f97) (G.d f24)
  have f118 : G.Pos G.O b (G.R d) := G.gpp hab.o2 (G.c f80) nb (G.d f9) f2
  have f119 : G.Pos (G.R d) (G.R (G.R d)) b := G.gpq (G.d f81) (G.d f118) (G.d f4) (G.c f34) (G.d f80)
  have f120 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpp (G.c f4) (G.d f25) (G.c f11) (G.d f21) f0
  have f121 : G.Pos (G.R d) (G.R (G.R c)) b := G.gpq (G.d f96) (G.c f120) (G.d f4) (G.c f98) (G.d f88)
  have f122 : G.Pos b (G.R (G.R c)) c := G.gpp (G.c f44) (G.c hc.c1) (G.c f53) hc.c3 (G.d f25)
  have f123 : G.Pos (G.R (G.R c)) (G.R d) (G.R (G.R d)) := G.rotP rfl rfl rfl f74
  have f124 : G.Pos (G.R c) (G.R (G.R c)) d := G.rotP rfl rfl (G.cube d).symm ht.t2
  have f125 : G.Pos (G.R (G.R c)) c (G.R d) := G.rotP rfl (G.cube c).symm rfl f124
  have f126 : G.Pos (G.R (G.R c)) b (G.R (G.R d)) := G.gpq (G.c f122) f123 f109 (G.c f121) f125
  have f127 : G.Pos G.O (G.R d) (G.R (G.R a)) := G.gpq (G.d f9) f12 f6 (G.c f80) f2
  have f128 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R d) := G.gpp f24 (G.c f82) (G.c f19) (G.d f7) (G.d f8)
  have f129 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R d) := G.gpq f14 (G.d f127) f128 f58 (G.c f23)
  have f130 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq (G.d f129) (G.c f9) (G.c f7) (G.c f34) (G.c f127)
  have f131 : G.Pos (G.R a) (G.R d) (G.R (G.R c)) := G.gpp f7 (G.c f97) f86 (G.d f116) (G.d f24)
  have f132 : G.Pos (G.R (G.R b)) c (G.R a) := G.gpp (G.c hc.c3) (G.c f20) (G.c f64) (G.c f114) (G.c f21)
  have f133 : G.Pos (G.R b) c (G.R a) := G.gpq f64 (G.d hab.t2) f20 (G.c f62) f21
  have f134 : G.Pos (G.R a) (G.R (G.R a)) c := G.gpq f8 (G.d f132) (G.d f133) (G.d f24) (G.d f20)
  have f135 : G.Pos (G.R a) (G.R (G.R c)) c := G.gpq (G.d f116) (G.d f132) f134 (G.c f97) (G.d f24)
  have f136 : G.Pos (G.R (G.R c)) (G.R a) (G.R (G.R d)) := G.gpq (G.c f135) f123 f109 (G.d f131) f125
  have f137 : G.Pos (G.R (G.R b)) c (G.R (G.R c)) := G.gpq (G.d f100) f45 f46 (G.c f51) (G.c f13)
  have f138 : G.Pos (G.R (G.R c)) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.d f137) (G.c f102) (G.d f106) f109 (G.c f110)
  exact ⟨hab.t1, f11, f39, f53, (G.c f25), (G.d f10), f55, f56, f54, (G.d f90), (G.d f99), f85, (G.c f111), (G.c f32), (G.c f46), (G.d f112), (G.d f115), (G.d f117), (G.d f114), (G.d f119), (G.d f121), f120, (G.c f126), (G.c f30), (G.c f44), (G.d f130), f131, f86, (G.c f136), (G.c f87), (G.c f97), (G.c f123), (G.c f89), (G.c f98), (G.d f138)⟩

/-- Three nested orbits in one cap. Heptagon: a0, c0, d0, e0, e2, c2, b2. -/
theorem heightPC (G : Geo Pt) {a b c d e : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nc : G.Pos G.O c (G.R c))
    (nd : G.Pos G.O d (G.R d))
    (ne : G.Pos G.O e (G.R e))
    (hab : Hx G a b)
    (hc : Ccap G a b c)
    (hd : Ccap G a b d)
    (he : Ccap G a b e)
    (tcd : Tri G c d)
    (tde : Tri G d e)
    (tce : Tri G c e)
    (vcd1 : G.Pos c (G.R d) d)
    (vcd2 : G.Pos c d (G.R (G.R d)))
    (vce1 : G.Pos c (G.R e) e)
    (vce2 : G.Pos c e (G.R (G.R e)))
    (vde1 : G.Pos d (G.R e) e)
    (vde2 : G.Pos d e (G.R (G.R e)))
    (hs : G.Pos c d e) :
    Hept G a c d e (G.R (G.R e)) (G.R (G.R c)) (G.R (G.R b)) := by
  have f0 : G.Pos a c G.O := G.gpq hc.c1 (G.c na) (G.c hab.o1) hc.c2 hab.t1
  have f1 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f2 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f1
  have f3 : G.Pos (G.R a) (G.R b) (G.R c) := G.rotP rfl rfl rfl hc.c1
  have f4 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R c)) := G.rotP rfl rfl rfl f3
  have f5 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f6 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f5
  have f7 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f8 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f7
  have f9 : G.Pos (G.R b) b (G.R c) := G.rotP rfl (G.cube b).symm rfl hc.c3
  have f10 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R c)) := G.rotP rfl rfl rfl f9
  have f11 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f12 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f13 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f11 (G.d f12) (G.c f5) (G.c f7) (G.c f1)
  have f14 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f7) (G.d hab.t2) f13 (G.d nb) (G.d f12)
  have f15 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f16 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f5 (G.d hab.o2) (G.c hab.t2) (G.c f15) (G.c f12)
  have f17 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f12
  have f18 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f17) (G.d f5) (G.c f11) (G.d f15) (G.d f1)
  have f19 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f11
  have f20 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f15
  have f21 : G.Pos a b (G.R (G.R a)) := G.gpp (G.c hab.o1) (G.d f6) (G.c f19) (G.d f20) (G.d f2)
  have f22 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f15) (G.d hab.t1) f16 (G.d na) (G.d hab.o2)
  have f23 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f6 (G.c f16) f18 (G.d f21) (G.c f22)
  have f24 : G.Pos (G.R (G.R b)) b (G.R (G.R c)) := G.gpp (G.c f14) (G.c f4) (G.c f23) f10 (G.d f11)
  have f25 : G.Pos (G.R (G.R b)) G.O (G.R (G.R c)) := G.gpq (G.c f8) f10 f24 (G.d f7) (G.c f14)
  have f26 : G.Pos (G.R (G.R b)) a (G.R (G.R c)) := G.gpp (G.c f2) (G.c f4) (G.c f6) f25 (G.d f17)
  have f27 : G.Pos a c (G.R (G.R b)) := G.gpq hc.c1 (G.d f2) (G.c f19) f0 (G.c hab.o1)
  have f28 : G.Pos G.O (G.R c) (G.R (G.R c)) := G.rotP G.RO.symm rfl rfl nc
  have f29 : G.Pos G.O (G.R (G.R c)) c := G.rotP G.RO.symm rfl (G.cube c).symm f28
  have f30 : G.Pos b G.O c := G.gpp (G.d f8) (G.c hc.c1) (G.d hab.o1) hc.c3 (G.d f19)
  have f31 : G.Pos G.O (G.R (G.R b)) c := G.gpp f2 (G.c f30) f8 (G.d f0) hab.o1
  have f32 : G.Pos G.O (G.R (G.R c)) a := G.gpp (G.c f25) (G.d f0) f29 f2 f31
  have f33 : G.Pos a c (G.R (G.R c)) := G.gpp f0 (G.c f26) f27 (G.d f32) (G.d f2)
  have f34 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f35 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f12) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f36 : G.Pos (G.R b) a (G.R c) := G.gpp (G.c f34) (G.c f3) (G.c f35) f9 (G.d hab.t2)
  have f37 : G.Pos a c (G.R b) := G.gpq hc.c1 (G.d f35) (G.d f34) hc.c2 hab.t1
  have f38 : G.Pos (G.R a) (G.R c) (G.R (G.R a)) := G.rotP rfl rfl rfl hc.c2
  have f39 : G.Pos (G.R a) (G.R c) G.O := G.gpq f3 (G.c f15) (G.c f12) f38 f5
  have f40 : G.Pos (G.R a) (G.R c) a := G.gpq f3 (G.d na) f35 f39 (G.c f12)
  have f41 : G.Pos a c (G.R c) := G.gpp hc.c2 (G.c f36) f37 (G.d f40) (G.d f35)
  have f42 : G.Pos (G.R c) (G.R (G.R c)) (G.R (G.R d)) := G.rotP rfl rfl rfl tcd.t1
  have f43 : G.Pos (G.R (G.R c)) c d := G.rotP rfl (G.cube c).symm (G.cube d).symm f42
  have f44 : G.Pos (G.R (G.R a)) (G.R (G.R c)) a := G.rotP rfl rfl (G.cube a).symm f38
  have f45 : G.Pos (G.R (G.R a)) (G.R (G.R c)) G.O := G.gpq f4 (G.c f20) (G.c f17) f44 f6
  have f46 : G.Pos (G.R (G.R a)) (G.R (G.R c)) (G.R b) := G.gpq f4 (G.d f1) (G.c f11) f45 (G.c f17)
  have f47 : G.Pos (G.R b) G.O (G.R c) := G.gpp (G.d nb) (G.c f3) (G.d f12) f9 (G.d hab.t2)
  have f48 : G.Pos (G.R b) (G.R (G.R a)) (G.R c) := G.gpp (G.c f1) (G.c f3) (G.c f5) f47 (G.d f12)
  have f49 : G.Pos G.O (G.R b) (G.R (G.R c)) := G.gpp f1 (G.c f25) f7 (G.d f45) f17
  have f50 : G.Pos (G.R b) (G.R (G.R c)) (G.R c) := G.gpq (G.d f46) f47 f48 (G.c f49) (G.c f1)
  have f51 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f2) (G.d f11) (G.c f6) (G.d f7) (G.d f17)
  have f52 : G.Pos b (G.R b) c := G.gpp (G.d f14) (G.c hc.c1) f34 hc.c3 (G.d f19)
  have f53 : G.Pos (G.R b) (G.R (G.R b)) c := G.gpp (G.d f51) (G.c f52) f14 (G.d f37) (G.c f34)
  have f54 : G.Pos (G.R b) (G.R (G.R b)) (G.R c) := G.gpp (G.c f7) (G.c f3) f13 f47 (G.d f12)
  have f55 : G.Pos (G.R b) c (G.R c) := G.gpq f53 f9 f54 (G.c f52) f14
  have f56 : G.Pos (G.R c) (G.R (G.R c)) c := G.gpq (G.d f50) (G.d nc) (G.d f55) (G.c f28) (G.d f47)
  have f57 : G.Pos c d a := G.gpq tcd.t0 (G.c f33) (G.c f41) (G.c f43) (G.d f56)
  have f58 : G.Pos (G.R c) (G.R (G.R c)) (G.R e) := G.rotP rfl rfl rfl tce.t0
  have f59 : G.Pos (G.R (G.R c)) c (G.R (G.R e)) := G.rotP rfl (G.cube c).symm rfl f58
  have f60 : G.Pos (G.R d) (G.R (G.R d)) (G.R e) := G.rotP rfl rfl rfl tde.t0
  have f61 : G.Pos c (G.R d) (G.R (G.R d)) := G.gpq tcd.t1 vcd2 tcd.t2 vcd1 tcd.t0
  have f62 : G.Pos (G.R d) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl tde.t1
  have f63 : G.Pos c d (G.R (G.R e)) := G.gpq tcd.t0 vce2 tce.t2 hs tce.t0
  have f64 : G.Pos c (G.R d) (G.R (G.R e)) := G.gpq tcd.t1 f63 tce.t2 vcd1 tcd.t0
  have f65 : G.Pos (G.R d) (G.R (G.R d)) d := G.gpp f62 (G.c vcd1) (G.c f61) (G.c tde.t2) (G.c f64)
  have f66 : G.Pos (G.R d) (G.R e) c := G.gpq f60 (G.c vcd1) (G.c f61) (G.c tde.t1) f65
  have f67 : G.Pos (G.R c) (G.R (G.R c)) d := G.rotP rfl rfl (G.cube d).symm tcd.t2
  have f68 : G.Pos (G.R (G.R c)) c (G.R d) := G.rotP rfl (G.cube c).symm rfl f67
  have f69 : G.Pos c (G.R e) (G.R (G.R e)) := G.gpq tce.t1 vce2 tce.t2 vce1 tce.t0
  have f70 : G.Pos c (G.R e) (G.R (G.R c)) := G.gpq (G.d f66) (G.c f59) (G.c f68) f69 f64
  have f71 : G.Pos c e (G.R (G.R c)) := G.gpq vce1 (G.c f59) f70 vce2 f69
  have f72 : G.Pos c e a := G.gpq tce.t0 (G.c f33) (G.c f41) f71 (G.d f56)
  have f73 : G.Pos (G.R a) (G.R b) (G.R e) := G.rotP rfl rfl rfl he.c1
  have f74 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl f73
  have f75 : G.Pos (G.R b) b (G.R e) := G.rotP rfl (G.cube b).symm rfl he.c3
  have f76 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R e)) := G.rotP rfl rfl rfl f75
  have f77 : G.Pos (G.R (G.R b)) b (G.R (G.R e)) := G.gpp (G.c f14) (G.c f74) (G.c f23) f76 (G.d f11)
  have f78 : G.Pos (G.R (G.R b)) G.O (G.R (G.R e)) := G.gpq (G.c f8) f76 f77 (G.d f7) (G.c f14)
  have f79 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.gpp (G.c f2) (G.c f74) (G.c f6) f78 (G.d f17)
  have f80 : G.Pos a e G.O := G.gpq he.c1 (G.c na) (G.c hab.o1) he.c2 hab.t1
  have f81 : G.Pos G.O (G.R e) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl ne
  have f82 : G.Pos G.O (G.R (G.R e)) e := G.rotP G.RO.symm rfl (G.cube e).symm f81
  have f83 : G.Pos b G.O e := G.gpp (G.d f8) (G.c he.c1) (G.d hab.o1) he.c3 (G.d f19)
  have f84 : G.Pos G.O (G.R (G.R b)) e := G.gpp f2 (G.c f83) f8 (G.d f80) hab.o1
  have f85 : G.Pos G.O (G.R (G.R e)) a := G.gpp (G.c f78) (G.d f80) f82 f2 f84
  have f86 : G.Pos a c (G.R (G.R e)) := G.gpp f0 (G.c f79) f27 (G.d f85) (G.d f2)
  have f87 : G.Pos (G.R c) (G.R d) d := G.rotP rfl rfl (G.cube d).symm vcd2
  have f88 : G.Pos d (G.R e) (G.R (G.R e)) := G.gpq tde.t1 vde2 tde.t2 vde1 tde.t0
  have f89 : G.Pos (G.R c) (G.R (G.R e)) (G.R e) := G.rotP rfl rfl rfl vce1
  have f90 : G.Pos (G.R (G.R e)) d (G.R c) := G.gpq (G.d f63) (G.c f89) (G.d tce.t2) (G.d f88) (G.d f69)
  have f91 : G.Pos d (G.R c) (G.R e) := G.gpp (G.d f87) f88 (G.c f90) tde.t1 tde.t2
  have f92 : G.Pos d (G.R c) e := G.gpp f91 vde2 (G.c f90) vde1 f88
  have f93 : G.Pos a d G.O := G.gpq hd.c1 (G.c na) (G.c hab.o1) hd.c2 hab.t1
  have f94 : G.Pos a d (G.R (G.R b)) := G.gpq hd.c1 (G.d f2) (G.c f19) f93 (G.c hab.o1)
  have f95 : G.Pos a d (G.R (G.R c)) := G.gpp f93 (G.c f26) f94 (G.d f32) (G.d f2)
  have f96 : G.Pos a d (G.R b) := G.gpq hd.c1 (G.d f35) (G.d f34) hd.c2 hab.t1
  have f97 : G.Pos a d (G.R c) := G.gpp hd.c2 (G.c f36) f96 (G.d f40) (G.d f35)
  have f98 : G.Pos (G.R c) (G.R (G.R d)) (G.R d) := G.rotP rfl rfl rfl vcd1
  have f99 : G.Pos (G.R (G.R c)) d (G.R (G.R d)) := G.rotP rfl (G.cube d).symm rfl f98
  have f100 : G.Pos (G.R (G.R d)) d (G.R (G.R e)) := G.rotP rfl (G.cube d).symm rfl f60
  have f101 : G.Pos (G.R (G.R d)) d (G.R c) := G.gpq (G.d vcd2) (G.c f98) (G.d tcd.t2) (G.c f65) (G.d f61)
  have f102 : G.Pos d (G.R e) (G.R (G.R d)) := G.gpq f91 (G.c f100) (G.c f101) f88 (G.c f90)
  have f103 : G.Pos d e (G.R (G.R d)) := G.gpq vde1 (G.c f100) f102 vde2 f88
  have f104 : G.Pos d e (G.R (G.R c)) := G.gpq f92 (G.c f99) (G.d f67) f103 (G.c f101)
  have f105 : G.Pos d e a := G.gpq f92 (G.c f95) (G.c f97) f104 (G.d f67)
  have f106 : G.Pos a d (G.R (G.R e)) := G.gpp f93 (G.c f79) f94 (G.d f85) (G.d f2)
  have f107 : G.Pos a e (G.R (G.R b)) := G.gpq he.c1 (G.d f2) (G.c f19) f80 (G.c hab.o1)
  have f108 : G.Pos a e (G.R (G.R e)) := G.gpp f80 (G.c f79) f107 (G.d f85) (G.d f2)
  have f109 : G.Pos a e (G.R (G.R c)) := G.gpp f80 (G.c f26) f107 (G.d f32) (G.d f2)
  have f110 : G.Pos (G.R (G.R c)) (G.R (G.R d)) (G.R d) := G.rotP rfl rfl rfl f87
  have f111 : G.Pos (G.R d) (G.R (G.R e)) (G.R e) := G.rotP rfl rfl rfl vde1
  have f112 : G.Pos c (G.R d) e := G.gpq tcd.t1 hs tce.t0 vcd1 tcd.t0
  have f113 : G.Pos (G.R d) (G.R e) e := G.rotP rfl rfl (G.cube e).symm vde2
  have f114 : G.Pos (G.R d) (G.R (G.R e)) e := G.gpp f111 (G.c f112) (G.c f64) f113 f66
  have f115 : G.Pos (G.R a) (G.R b) (G.R d) := G.rotP rfl rfl rfl hd.c1
  have f116 : G.Pos (G.R b) b (G.R d) := G.rotP rfl (G.cube b).symm rfl hd.c3
  have f117 : G.Pos (G.R b) G.O (G.R d) := G.gpp (G.d nb) (G.c f115) (G.d f12) f116 (G.d hab.t2)
  have f118 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.gpp (G.c f1) (G.c f115) (G.c f5) f117 (G.d f12)
  have f119 : G.Pos (G.R b) (G.R (G.R c)) (G.R d) := G.gpq (G.d f46) f117 f118 (G.c f49) (G.c f1)
  have f120 : G.Pos (G.R c) (G.R (G.R c)) (G.R d) := G.rotP rfl rfl rfl tcd.t0
  have f121 : G.Pos (G.R c) (G.R e) e := G.rotP rfl rfl (G.cube e).symm vce2
  have f122 : G.Pos (G.R c) (G.R (G.R c)) e := G.rotP rfl rfl (G.cube e).symm tce.t2
  have f123 : G.Pos (G.R c) (G.R d) (G.R e) := G.rotP rfl rfl rfl hs
  have f124 : G.Pos (G.R c) (G.R d) e := G.gpq f120 f121 f122 f123 f58
  have f125 : G.Pos a e (G.R b) := G.gpq he.c1 (G.d f35) (G.d f34) he.c2 hab.t1
  have f126 : G.Pos a e (G.R c) := G.gpp he.c2 (G.c f36) f125 (G.d f40) (G.d f35)
  have f127 : G.Pos (G.R b) a (G.R e) := G.gpp (G.c f34) (G.c f73) (G.c f35) f75 (G.d hab.t2)
  have f128 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl he.c2
  have f129 : G.Pos (G.R a) (G.R e) G.O := G.gpq f73 (G.c f15) (G.c f12) f128 f5
  have f130 : G.Pos (G.R a) (G.R e) a := G.gpq f73 (G.d na) f35 f129 (G.c f12)
  have f131 : G.Pos a e (G.R e) := G.gpp he.c2 (G.c f127) f125 (G.d f130) (G.d f35)
  have f132 : G.Pos e (G.R c) G.O := G.gpp (G.d f121) (G.c f80) (G.c f126) (G.c ne) (G.c f131)
  have f133 : G.Pos e (G.R d) G.O := G.gpq (G.d f124) (G.c ne) f132 (G.d f113) (G.d f121)
  have f134 : G.Pos b (G.R b) e := G.gpp (G.d f14) (G.c he.c1) f34 he.c3 (G.d f19)
  have f135 : G.Pos (G.R b) (G.R (G.R b)) e := G.gpp (G.d f51) (G.c f134) f14 (G.d f125) (G.c f34)
  have f136 : G.Pos (G.R b) (G.R (G.R b)) (G.R d) := G.gpp (G.c f7) (G.c f115) f13 f117 (G.d f12)
  have f137 : G.Pos (G.R b) e (G.R d) := G.gpq f135 f116 f136 (G.c f134) f14
  have f138 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f139 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl f115
  have f140 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl hd.c2
  have f141 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f140
  have f142 : G.Pos (G.R (G.R a)) (G.R (G.R d)) G.O := G.gpq f139 (G.c f20) (G.c f17) f141 f6
  have f143 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R b) := G.gpq f139 (G.d f1) (G.c f11) f142 (G.c f17)
  have f144 : G.Pos G.O (G.R (G.R d)) d := G.rotP G.RO.symm rfl (G.cube d).symm f138
  have f145 : G.Pos (G.R (G.R d)) G.O (G.R c) := G.gpq (G.c f144) (G.c f98) f101 (G.d f138) (G.c f65)
  have f146 : G.Pos G.O (G.R c) (G.R (G.R a)) := G.gpq (G.d f39) f1 f15 (G.c f47) f12
  have f147 : G.Pos G.O (G.R b) (G.R (G.R d)) := G.gpq (G.c f47) (G.d f142) (G.c f145) f1 f146
  have f148 : G.Pos (G.R b) (G.R (G.R d)) (G.R d) := G.gpq (G.d f143) f117 f118 (G.c f147) (G.c f1)
  have f149 : G.Pos (G.R d) (G.R (G.R c)) G.O := G.gpq (G.d f119) (G.c f138) (G.d f117) (G.d f110) (G.d f148)
  have f150 : G.Pos (G.R d) (G.R (G.R c)) e := G.gpq (G.d f119) (G.c f133) (G.d f137) f149 (G.d f117)
  have f151 : G.Pos (G.R d) (G.R (G.R d)) e := G.rotP rfl rfl (G.cube e).symm tde.t2
  have f152 : G.Pos (G.R d) (G.R (G.R c)) (G.R (G.R e)) := G.gpp (G.d f110) f114 f150 f62 f151
  have f153 : G.Pos (G.R a) (G.R d) G.O := G.gpq f115 (G.c f15) (G.c f12) f140 f5
  have f154 : G.Pos (G.R a) (G.R d) a := G.gpq f115 (G.d na) f35 f153 (G.c f12)
  have f155 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq hab.t1 (G.d f6) (G.c f19) (G.d f22) f21
  have f156 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f6 (G.d f5) (G.c f11) (G.c f22) f18
  have f157 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f22) (G.c f118) f156 (G.d f140) (G.d f5)
  have f158 : G.Pos a (G.R d) (G.R (G.R b)) := G.gpq (G.d f154) (G.d f6) f155 (G.c f157) (G.d f22)
  have f159 : G.Pos (G.R b) a (G.R d) := G.gpp (G.c f34) (G.c f115) (G.c f35) f116 (G.d hab.t2)
  have f160 : G.Pos (G.R a) (G.R d) (G.R (G.R b)) := G.gpq f115 (G.d f18) (G.d f13) f140 f5
  have f161 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R c)) := G.gpp (G.c f13) (G.c f4) (G.c f18) f10 (G.d f11)
  have f162 : G.Pos (G.R (G.R b)) (G.R d) (G.R (G.R c)) := G.gpq (G.d f160) f10 f161 (G.c f136) (G.c f13)
  have f163 : G.Pos (G.R d) (G.R (G.R c)) a := G.gpq (G.d f119) (G.c f158) (G.d f159) (G.c f162) (G.d f136)
  have f164 : G.Pos (G.R (G.R c)) a (G.R (G.R e)) := G.gpp (G.d f33) (G.c f152) (G.c f163) f59 f68
  have f165 : G.Pos (G.R (G.R b)) c (G.R (G.R c)) := G.gpq (G.d f27) f25 f26 (G.c f31) (G.c f2)
  have f166 : G.Pos c d (G.R (G.R b)) := G.gpp (G.c f43) (G.c f27) f57 (G.c f165) (G.c f33)
  have f167 : G.Pos c e (G.R (G.R b)) := G.gpq hs (G.c f165) f166 f71 (G.c f43)
  have f168 : G.Pos (G.R (G.R b)) c (G.R (G.R e)) := G.gpq (G.d f27) f78 f79 (G.c f31) (G.c f2)
  have f169 : G.Pos b G.O d := G.gpp (G.d f8) (G.c hd.c1) (G.d hab.o1) hd.c3 (G.d f19)
  have f170 : G.Pos G.O (G.R (G.R b)) d := G.gpp f2 (G.c f169) f8 (G.d f93) hab.o1
  have f171 : G.Pos (G.R (G.R b)) d (G.R (G.R e)) := G.gpq (G.d f94) f78 f79 (G.c f170) (G.c f2)
  have f172 : G.Pos b (G.R b) d := G.gpp (G.d f14) (G.c hd.c1) f34 hd.c3 (G.d f19)
  have f173 : G.Pos (G.R b) (G.R (G.R b)) d := G.gpp (G.d f51) (G.c f172) f14 (G.d f96) (G.c f34)
  have f174 : G.Pos a b (G.R c) := G.gpp hab.t1 (G.c f36) (G.d f34) (G.d f40) (G.d f35)
  have f175 : G.Pos b (G.R c) (G.R (G.R b)) := G.gpp (G.c f9) (G.d f19) (G.c f174) (G.d f14) f34
  have f176 : G.Pos (G.R (G.R b)) d (G.R c) := G.gpp (G.c hd.c3) (G.c f54) (G.c f173) (G.d f175) (G.c f14)
  have f177 : G.Pos d e (G.R (G.R b)) := G.gpq f92 (G.c f171) (G.c f176) vde2 (G.c f90)
  have f178 : G.Pos d (G.R (G.R e)) (G.R (G.R c)) := G.gpq (G.c f90) (G.c f99) (G.d f67) (G.c f100) (G.c f101)
  have f179 : G.Pos (G.R (G.R b)) d (G.R (G.R c)) := G.gpq (G.d f94) f25 f26 (G.c f170) (G.c f2)
  have f180 : G.Pos (G.R (G.R c)) e (G.R (G.R e)) := G.rotP rfl (G.cube e).symm rfl f89
  have f181 : G.Pos (G.R (G.R b)) e (G.R (G.R e)) := G.gpq (G.d f107) f78 f79 (G.c f84) (G.c f2)
  have f182 : G.Pos (G.R (G.R b)) e (G.R (G.R c)) := G.gpq (G.d f107) f25 f26 (G.c f84) (G.c f2)
  have f183 : G.Pos (G.R (G.R c)) (G.R (G.R b)) (G.R (G.R e)) := G.gpp (G.d f165) (G.c f152) (G.d f162) f59 f68
  exact ⟨(G.d f57), (G.d f72), f86, f33, f27, (G.d f105), f106, f95, f94, f108, f109, f107, (G.c f164), (G.c f79), (G.c f26), hs, f63, (G.c f43), f166, vce2, f71, f167, (G.c f59), (G.c f168), (G.c f165), vde2, f104, f177, f178, (G.c f171), (G.c f179), (G.c f180), (G.c f181), (G.c f182), (G.d f183)⟩

/-- Three nested orbits in one cap. Heptagon: a0, c0, e0, e2, d2, c2, b2. -/
theorem heightMC (G : Geo Pt) {a b c d e : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nc : G.Pos G.O c (G.R c))
    (nd : G.Pos G.O d (G.R d))
    (ne : G.Pos G.O e (G.R e))
    (hab : Hx G a b)
    (hc : Ccap G a b c)
    (hd : Ccap G a b d)
    (he : Ccap G a b e)
    (tcd : Tri G c d)
    (tde : Tri G d e)
    (tce : Tri G c e)
    (vcd1 : G.Pos c (G.R d) d)
    (vcd2 : G.Pos c d (G.R (G.R d)))
    (vce1 : G.Pos c (G.R e) e)
    (vce2 : G.Pos c e (G.R (G.R e)))
    (vde1 : G.Pos d (G.R e) e)
    (vde2 : G.Pos d e (G.R (G.R e)))
    (hs : G.Pos c e d) :
    Hept G a c e (G.R (G.R e)) (G.R (G.R d)) (G.R (G.R c)) (G.R (G.R b)) := by
  have f0 : G.Pos a c G.O := G.gpq hc.c1 (G.c na) (G.c hab.o1) hc.c2 hab.t1
  have f1 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f2 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f1
  have f3 : G.Pos (G.R a) (G.R b) (G.R c) := G.rotP rfl rfl rfl hc.c1
  have f4 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R c)) := G.rotP rfl rfl rfl f3
  have f5 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f6 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f5
  have f7 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f8 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f7
  have f9 : G.Pos (G.R b) b (G.R c) := G.rotP rfl (G.cube b).symm rfl hc.c3
  have f10 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R c)) := G.rotP rfl rfl rfl f9
  have f11 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f12 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f13 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f11 (G.d f12) (G.c f5) (G.c f7) (G.c f1)
  have f14 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f7) (G.d hab.t2) f13 (G.d nb) (G.d f12)
  have f15 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f16 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f5 (G.d hab.o2) (G.c hab.t2) (G.c f15) (G.c f12)
  have f17 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f12
  have f18 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f17) (G.d f5) (G.c f11) (G.d f15) (G.d f1)
  have f19 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f11
  have f20 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f15
  have f21 : G.Pos a b (G.R (G.R a)) := G.gpp (G.c hab.o1) (G.d f6) (G.c f19) (G.d f20) (G.d f2)
  have f22 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f15) (G.d hab.t1) f16 (G.d na) (G.d hab.o2)
  have f23 : G.Pos (G.R (G.R a)) (G.R (G.R b)) b := G.gpp f6 (G.c f16) f18 (G.d f21) (G.c f22)
  have f24 : G.Pos (G.R (G.R b)) b (G.R (G.R c)) := G.gpp (G.c f14) (G.c f4) (G.c f23) f10 (G.d f11)
  have f25 : G.Pos (G.R (G.R b)) G.O (G.R (G.R c)) := G.gpq (G.c f8) f10 f24 (G.d f7) (G.c f14)
  have f26 : G.Pos (G.R (G.R b)) a (G.R (G.R c)) := G.gpp (G.c f2) (G.c f4) (G.c f6) f25 (G.d f17)
  have f27 : G.Pos a c (G.R (G.R b)) := G.gpq hc.c1 (G.d f2) (G.c f19) f0 (G.c hab.o1)
  have f28 : G.Pos G.O (G.R c) (G.R (G.R c)) := G.rotP G.RO.symm rfl rfl nc
  have f29 : G.Pos G.O (G.R (G.R c)) c := G.rotP G.RO.symm rfl (G.cube c).symm f28
  have f30 : G.Pos b G.O c := G.gpp (G.d f8) (G.c hc.c1) (G.d hab.o1) hc.c3 (G.d f19)
  have f31 : G.Pos G.O (G.R (G.R b)) c := G.gpp f2 (G.c f30) f8 (G.d f0) hab.o1
  have f32 : G.Pos G.O (G.R (G.R c)) a := G.gpp (G.c f25) (G.d f0) f29 f2 f31
  have f33 : G.Pos a c (G.R (G.R c)) := G.gpp f0 (G.c f26) f27 (G.d f32) (G.d f2)
  have f34 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f35 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f12) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f36 : G.Pos (G.R b) a (G.R c) := G.gpp (G.c f34) (G.c f3) (G.c f35) f9 (G.d hab.t2)
  have f37 : G.Pos a c (G.R b) := G.gpq hc.c1 (G.d f35) (G.d f34) hc.c2 hab.t1
  have f38 : G.Pos (G.R a) (G.R c) (G.R (G.R a)) := G.rotP rfl rfl rfl hc.c2
  have f39 : G.Pos (G.R a) (G.R c) G.O := G.gpq f3 (G.c f15) (G.c f12) f38 f5
  have f40 : G.Pos (G.R a) (G.R c) a := G.gpq f3 (G.d na) f35 f39 (G.c f12)
  have f41 : G.Pos a c (G.R c) := G.gpp hc.c2 (G.c f36) f37 (G.d f40) (G.d f35)
  have f42 : G.Pos (G.R c) (G.R (G.R c)) (G.R (G.R e)) := G.rotP rfl rfl rfl tce.t1
  have f43 : G.Pos (G.R (G.R c)) c e := G.rotP rfl (G.cube c).symm (G.cube e).symm f42
  have f44 : G.Pos (G.R (G.R a)) (G.R (G.R c)) a := G.rotP rfl rfl (G.cube a).symm f38
  have f45 : G.Pos (G.R (G.R a)) (G.R (G.R c)) G.O := G.gpq f4 (G.c f20) (G.c f17) f44 f6
  have f46 : G.Pos (G.R (G.R a)) (G.R (G.R c)) (G.R b) := G.gpq f4 (G.d f1) (G.c f11) f45 (G.c f17)
  have f47 : G.Pos (G.R b) G.O (G.R c) := G.gpp (G.d nb) (G.c f3) (G.d f12) f9 (G.d hab.t2)
  have f48 : G.Pos (G.R b) (G.R (G.R a)) (G.R c) := G.gpp (G.c f1) (G.c f3) (G.c f5) f47 (G.d f12)
  have f49 : G.Pos G.O (G.R b) (G.R (G.R c)) := G.gpp f1 (G.c f25) f7 (G.d f45) f17
  have f50 : G.Pos (G.R b) (G.R (G.R c)) (G.R c) := G.gpq (G.d f46) f47 f48 (G.c f49) (G.c f1)
  have f51 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f2) (G.d f11) (G.c f6) (G.d f7) (G.d f17)
  have f52 : G.Pos b (G.R b) c := G.gpp (G.d f14) (G.c hc.c1) f34 hc.c3 (G.d f19)
  have f53 : G.Pos (G.R b) (G.R (G.R b)) c := G.gpp (G.d f51) (G.c f52) f14 (G.d f37) (G.c f34)
  have f54 : G.Pos (G.R b) (G.R (G.R b)) (G.R c) := G.gpp (G.c f7) (G.c f3) f13 f47 (G.d f12)
  have f55 : G.Pos (G.R b) c (G.R c) := G.gpq f53 f9 f54 (G.c f52) f14
  have f56 : G.Pos (G.R c) (G.R (G.R c)) c := G.gpq (G.d f50) (G.d nc) (G.d f55) (G.c f28) (G.d f47)
  have f57 : G.Pos c e a := G.gpq tce.t0 (G.c f33) (G.c f41) (G.c f43) (G.d f56)
  have f58 : G.Pos (G.R a) (G.R b) (G.R e) := G.rotP rfl rfl rfl he.c1
  have f59 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R e)) := G.rotP rfl rfl rfl f58
  have f60 : G.Pos (G.R b) b (G.R e) := G.rotP rfl (G.cube b).symm rfl he.c3
  have f61 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R e)) := G.rotP rfl rfl rfl f60
  have f62 : G.Pos (G.R (G.R b)) b (G.R (G.R e)) := G.gpp (G.c f14) (G.c f59) (G.c f23) f61 (G.d f11)
  have f63 : G.Pos (G.R (G.R b)) G.O (G.R (G.R e)) := G.gpq (G.c f8) f61 f62 (G.d f7) (G.c f14)
  have f64 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.gpp (G.c f2) (G.c f59) (G.c f6) f63 (G.d f17)
  have f65 : G.Pos a e G.O := G.gpq he.c1 (G.c na) (G.c hab.o1) he.c2 hab.t1
  have f66 : G.Pos G.O (G.R e) (G.R (G.R e)) := G.rotP G.RO.symm rfl rfl ne
  have f67 : G.Pos G.O (G.R (G.R e)) e := G.rotP G.RO.symm rfl (G.cube e).symm f66
  have f68 : G.Pos b G.O e := G.gpp (G.d f8) (G.c he.c1) (G.d hab.o1) he.c3 (G.d f19)
  have f69 : G.Pos G.O (G.R (G.R b)) e := G.gpp f2 (G.c f68) f8 (G.d f65) hab.o1
  have f70 : G.Pos G.O (G.R (G.R e)) a := G.gpp (G.c f63) (G.d f65) f67 f2 f69
  have f71 : G.Pos a c (G.R (G.R e)) := G.gpp f0 (G.c f64) f27 (G.d f70) (G.d f2)
  have f72 : G.Pos (G.R a) (G.R b) (G.R d) := G.rotP rfl rfl rfl hd.c1
  have f73 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R (G.R d)) := G.rotP rfl rfl rfl f72
  have f74 : G.Pos (G.R b) b (G.R d) := G.rotP rfl (G.cube b).symm rfl hd.c3
  have f75 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R d)) := G.rotP rfl rfl rfl f74
  have f76 : G.Pos (G.R (G.R b)) b (G.R (G.R d)) := G.gpp (G.c f14) (G.c f73) (G.c f23) f75 (G.d f11)
  have f77 : G.Pos (G.R (G.R b)) G.O (G.R (G.R d)) := G.gpq (G.c f8) f75 f76 (G.d f7) (G.c f14)
  have f78 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.gpp (G.c f2) (G.c f73) (G.c f6) f77 (G.d f17)
  have f79 : G.Pos a d G.O := G.gpq hd.c1 (G.c na) (G.c hab.o1) hd.c2 hab.t1
  have f80 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f81 : G.Pos G.O (G.R (G.R d)) d := G.rotP G.RO.symm rfl (G.cube d).symm f80
  have f82 : G.Pos b G.O d := G.gpp (G.d f8) (G.c hd.c1) (G.d hab.o1) hd.c3 (G.d f19)
  have f83 : G.Pos G.O (G.R (G.R b)) d := G.gpp f2 (G.c f82) f8 (G.d f79) hab.o1
  have f84 : G.Pos G.O (G.R (G.R d)) a := G.gpp (G.c f77) (G.d f79) f81 f2 f83
  have f85 : G.Pos a c (G.R (G.R d)) := G.gpp f0 (G.c f78) f27 (G.d f84) (G.d f2)
  have f86 : G.Pos a e (G.R (G.R b)) := G.gpq he.c1 (G.d f2) (G.c f19) f65 (G.c hab.o1)
  have f87 : G.Pos a e (G.R (G.R e)) := G.gpp f65 (G.c f64) f86 (G.d f70) (G.d f2)
  have f88 : G.Pos a e (G.R (G.R d)) := G.gpp f65 (G.c f78) f86 (G.d f84) (G.d f2)
  have f89 : G.Pos a e (G.R (G.R c)) := G.gpp f65 (G.c f26) f86 (G.d f32) (G.d f2)
  have f90 : G.Pos a d (G.R (G.R b)) := G.gpq hd.c1 (G.d f2) (G.c f19) f79 (G.c hab.o1)
  have f91 : G.Pos a d (G.R (G.R d)) := G.gpp f79 (G.c f78) f90 (G.d f84) (G.d f2)
  have f92 : G.Pos (G.R d) (G.R (G.R d)) (G.R e) := G.rotP rfl rfl rfl tde.t0
  have f93 : G.Pos (G.R (G.R d)) d (G.R (G.R e)) := G.rotP rfl (G.cube d).symm rfl f92
  have f94 : G.Pos (G.R c) (G.R (G.R d)) (G.R d) := G.rotP rfl rfl rfl vcd1
  have f95 : G.Pos (G.R c) (G.R (G.R c)) (G.R (G.R d)) := G.rotP rfl rfl rfl tcd.t1
  have f96 : G.Pos (G.R c) (G.R d) d := G.rotP rfl rfl (G.cube d).symm vcd2
  have f97 : G.Pos (G.R c) (G.R (G.R c)) d := G.rotP rfl rfl (G.cube d).symm tcd.t2
  have f98 : G.Pos (G.R c) (G.R (G.R c)) (G.R d) := G.rotP rfl rfl rfl tcd.t0
  have f99 : G.Pos (G.R c) (G.R (G.R d)) d := G.gpq f95 f96 f97 f94 f98
  have f100 : G.Pos (G.R d) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl tde.t1
  have f101 : G.Pos (G.R d) (G.R (G.R d)) e := G.rotP rfl rfl (G.cube e).symm tde.t2
  have f102 : G.Pos c (G.R d) (G.R (G.R d)) := G.gpq tcd.t1 vcd2 tcd.t2 vcd1 tcd.t0
  have f103 : G.Pos (G.R c) (G.R e) e := G.rotP rfl rfl (G.cube e).symm vce2
  have f104 : G.Pos c (G.R e) d := G.gpq tce.t1 hs tcd.t0 vce1 tce.t0
  have f105 : G.Pos (G.R e) d (G.R c) := G.gpq (G.c vde1) (G.d tce.t1) (G.c f103) (G.c f104) (G.c vce1)
  have f106 : G.Pos d (G.R e) (G.R (G.R e)) := G.gpq tde.t1 vde2 tde.t2 vde1 tde.t0
  have f107 : G.Pos (G.R c) (G.R e) (G.R d) := G.rotP rfl rfl rfl hs
  have f108 : G.Pos (G.R c) (G.R (G.R e)) (G.R e) := G.rotP rfl rfl rfl vce1
  have f109 : G.Pos (G.R c) (G.R (G.R c)) (G.R e) := G.rotP rfl rfl rfl tce.t0
  have f110 : G.Pos (G.R c) (G.R (G.R e)) (G.R d) := G.gpq f42 f107 f98 f108 f109
  have f111 : G.Pos (G.R c) (G.R (G.R e)) d := G.gpq f42 f96 f97 f110 f98
  have f112 : G.Pos d (G.R e) (G.R (G.R d)) := G.gpq (G.c f105) (G.c f93) (G.d f99) f106 (G.d f111)
  have f113 : G.Pos d e (G.R (G.R d)) := G.gpq vde1 (G.c f93) f112 vde2 f106
  have f114 : G.Pos c e (G.R (G.R d)) := G.gpq tce.t0 vcd2 tcd.t2 hs tcd.t0
  have f115 : G.Pos (G.R (G.R d)) d (G.R d) := G.gpq (G.d vcd2) (G.c f101) (G.d f102) (G.d f113) (G.d f114)
  have f116 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R c) := G.gpq f93 (G.c f94) (G.c f99) (G.c f100) f115
  have f117 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl hd.c2
  have f118 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f117
  have f119 : G.Pos (G.R (G.R a)) (G.R (G.R d)) G.O := G.gpq f73 (G.c f20) (G.c f17) f118 f6
  have f120 : G.Pos (G.R (G.R a)) (G.R (G.R d)) (G.R b) := G.gpq f73 (G.d f1) (G.c f11) f119 (G.c f17)
  have f121 : G.Pos G.O (G.R b) (G.R (G.R d)) := G.gpp f1 (G.c f77) f7 (G.d f119) f17
  have f122 : G.Pos (G.R b) (G.R (G.R d)) (G.R c) := G.gpq (G.d f120) f47 f48 (G.c f121) (G.c f1)
  have f123 : G.Pos a (G.R a) (G.R (G.R b)) := G.gpq hab.t1 (G.d f6) (G.c f19) (G.d f22) f21
  have f124 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f6 (G.d f5) (G.c f11) (G.c f22) f18
  have f125 : G.Pos (G.R (G.R a)) a (G.R c) := G.gpp (G.c f22) (G.c f48) f124 (G.d f38) (G.d f5)
  have f126 : G.Pos a (G.R c) (G.R (G.R b)) := G.gpq (G.d f40) (G.d f6) f123 (G.c f125) (G.d f22)
  have f127 : G.Pos (G.R a) (G.R c) (G.R (G.R b)) := G.gpq f3 (G.d f18) (G.d f13) f38 f5
  have f128 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R d)) := G.gpp (G.c f13) (G.c f73) (G.c f18) f75 (G.d f11)
  have f129 : G.Pos (G.R (G.R b)) (G.R c) (G.R (G.R d)) := G.gpq (G.d f127) f75 f128 (G.c f54) (G.c f13)
  have f130 : G.Pos (G.R c) (G.R (G.R d)) a := G.gpq (G.d f122) (G.c f126) (G.d f36) (G.c f129) (G.d f54)
  have f131 : G.Pos (G.R (G.R d)) a (G.R (G.R e)) := G.gpp (G.d f91) f116 (G.c f130) f93 (G.c f99)
  have f132 : G.Pos (G.R (G.R c)) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl f107
  have f133 : G.Pos (G.R (G.R b)) (G.R a) (G.R (G.R c)) := G.gpp (G.c f13) (G.c f4) (G.c f18) f10 (G.d f11)
  have f134 : G.Pos (G.R (G.R b)) (G.R c) (G.R (G.R c)) := G.gpq (G.d f127) f10 f133 (G.c f54) (G.c f13)
  have f135 : G.Pos (G.R c) (G.R (G.R c)) a := G.gpq (G.d f50) (G.c f126) (G.d f36) (G.c f134) (G.d f54)
  have f136 : G.Pos (G.R (G.R c)) c (G.R (G.R d)) := G.rotP rfl (G.cube c).symm rfl f98
  have f137 : G.Pos (G.R (G.R c)) a (G.R (G.R d)) := G.gpp (G.d f33) (G.c f95) (G.c f135) f136 (G.c f56)
  have f138 : G.Pos (G.R (G.R c)) c (G.R (G.R e)) := G.rotP rfl (G.cube c).symm rfl f109
  have f139 : G.Pos (G.R (G.R c)) a (G.R (G.R e)) := G.gpp (G.d f33) f132 f137 f138 f136
  have f140 : G.Pos (G.R d) (G.R e) e := G.rotP rfl rfl (G.cube e).symm vde2
  have f141 : G.Pos (G.R d) (G.R (G.R e)) (G.R e) := G.rotP rfl rfl rfl vde1
  have f142 : G.Pos c (G.R e) (G.R (G.R e)) := G.gpq tce.t1 vce2 tce.t2 vce1 tce.t0
  have f143 : G.Pos (G.R (G.R e)) c (G.R d) := G.gpp (G.d f142) (G.c f110) (G.d tce.t2) (G.c f141) (G.c f108)
  have f144 : G.Pos (G.R d) (G.R e) c := G.gpq f141 (G.c vcd1) (G.d f143) (G.c tde.t1) (G.c tde.t2)
  have f145 : G.Pos (G.R d) e c := G.gpq f140 (G.c vcd1) f144 (G.c tde.t0) (G.c tde.t1)
  have f146 : G.Pos (G.R (G.R b)) c (G.R (G.R c)) := G.gpq (G.d f27) f25 f26 (G.c f31) (G.c f2)
  have f147 : G.Pos (G.R b) G.O (G.R d) := G.gpp (G.d nb) (G.c f72) (G.d f12) f74 (G.d hab.t2)
  have f148 : G.Pos (G.R b) (G.R (G.R b)) (G.R d) := G.gpp (G.c f7) (G.c f72) f13 f147 (G.d f12)
  have f149 : G.Pos (G.R b) a (G.R d) := G.gpp (G.c f34) (G.c f72) (G.c f35) f74 (G.d hab.t2)
  have f150 : G.Pos (G.R a) (G.R d) G.O := G.gpq f72 (G.c f15) (G.c f12) f117 f5
  have f151 : G.Pos (G.R a) (G.R d) a := G.gpq f72 (G.d na) f35 f150 (G.c f12)
  have f152 : G.Pos a b (G.R d) := G.gpp hab.t1 (G.c f149) (G.d f34) (G.d f151) (G.d f35)
  have f153 : G.Pos b (G.R d) (G.R (G.R b)) := G.gpp (G.c f74) (G.d f19) (G.c f152) (G.d f14) f34
  have f154 : G.Pos (G.R (G.R b)) c (G.R d) := G.gpp (G.c hc.c3) (G.c f148) (G.c f53) (G.d f153) (G.c f14)
  have f155 : G.Pos (G.R (G.R c)) c (G.R d) := G.rotP rfl (G.cube c).symm rfl f97
  have f156 : G.Pos c e (G.R (G.R b)) := G.gpq (G.d f145) (G.c f146) (G.c f154) (G.c f43) (G.c f155)
  have f157 : G.Pos (G.R (G.R c)) d (G.R (G.R d)) := G.rotP rfl (G.cube d).symm rfl f94
  have f158 : G.Pos (G.R (G.R d)) c (G.R (G.R e)) := G.gpq (G.d f136) f93 (G.d f132) (G.d vcd2) (G.d f157)
  have f159 : G.Pos (G.R (G.R b)) c (G.R (G.R e)) := G.gpq (G.d f27) f63 f64 (G.c f31) (G.c f2)
  have f160 : G.Pos (G.R (G.R b)) c (G.R (G.R d)) := G.gpq (G.d f27) f77 f78 (G.c f31) (G.c f2)
  have f161 : G.Pos (G.R (G.R d)) e (G.R (G.R e)) := G.rotP rfl (G.cube e).symm rfl f141
  have f162 : G.Pos (G.R (G.R c)) e (G.R (G.R e)) := G.rotP rfl (G.cube e).symm rfl f108
  have f163 : G.Pos (G.R (G.R b)) e (G.R (G.R e)) := G.gpq (G.d f86) f63 f64 (G.c f69) (G.c f2)
  have f164 : G.Pos (G.R (G.R c)) e (G.R (G.R d)) := G.gpq f43 f132 f136 f162 f138
  have f165 : G.Pos (G.R (G.R b)) e (G.R (G.R d)) := G.gpq (G.d f86) f77 f78 (G.c f69) (G.c f2)
  have f166 : G.Pos (G.R (G.R b)) e (G.R (G.R c)) := G.gpq (G.d f86) f25 f26 (G.c f69) (G.c f2)
  have f167 : G.Pos (G.R (G.R b)) d (G.R (G.R d)) := G.gpq (G.d f90) f77 f78 (G.c f83) (G.c f2)
  have f168 : G.Pos (G.R (G.R d)) (G.R (G.R b)) (G.R (G.R e)) := G.gpp (G.d f167) f116 (G.d f129) f93 (G.c f99)
  have f169 : G.Pos (G.R (G.R c)) (G.R (G.R b)) (G.R (G.R d)) := G.gpp (G.d f146) (G.c f95) (G.d f134) f136 (G.c f56)
  have f170 : G.Pos (G.R (G.R c)) (G.R (G.R b)) (G.R (G.R e)) := G.gpp (G.d f146) f132 f169 f138 f136
  exact ⟨(G.d f57), f71, f85, f33, f27, f87, f88, f89, f86, (G.c f131), (G.c f139), (G.c f64), (G.c f137), (G.c f78), (G.c f26), vce2, f114, (G.c f43), f156, (G.c f158), (G.c f138), (G.c f159), (G.c f136), (G.c f160), (G.c f146), (G.c f161), (G.c f162), (G.c f163), (G.c f164), (G.c f165), (G.c f166), (G.c f132), (G.d f168), (G.d f170), (G.d f169)⟩

/-- Visibility of a nested pair in one cap. Heptagon: b0, a1, b1, c1, d1, d2, a0. -/
theorem visPD (G : Geo Pt) {a b c d : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nc : G.Pos G.O c (G.R c))
    (nd : G.Pos G.O d (G.R d))
    (hab : Hx G a b)
    (hc : Dcap G a b c)
    (hd : Dcap G a b d)
    (ht : Tri G c d)
    (hv : G.Pos c d (G.R d)) :
    Hept G b (G.R a) (G.R b) (G.R c) (G.R d) (G.R (G.R d)) a := by
  have f0 : G.Pos (G.R b) (G.R (G.R a)) (G.R c) := G.rotP rfl rfl rfl hc.d1
  have f1 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f2 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f3 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f4 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f5 : G.Pos (G.R b) (G.R c) (G.R (G.R b)) := G.rotP rfl rfl rfl hc.d2
  have f6 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f7 : G.Pos (G.R b) (G.R c) G.O := G.gpq f0 (G.c f3) (G.c f4) f5 f6
  have f8 : G.Pos (G.R b) (G.R c) (G.R a) := G.gpq f0 (G.d f1) (G.c f2) f7 (G.c f4)
  have f9 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f10 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f2 (G.d hab.o2) (G.c hab.t2) (G.c f9) (G.c f1)
  have f11 : G.Pos (G.R a) G.O c := G.gpp (G.d na) (G.c hc.d1) (G.d hab.o2) (G.d hc.d3) (G.d hab.t1)
  have f12 : G.Pos (G.R a) (G.R (G.R a)) c := G.gpp (G.c f9) (G.c hc.d1) f10 f11 (G.d hab.o2)
  have f13 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f9) (G.d hc.d3) f12 (G.d na) f11
  have f14 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f1) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f15 : G.Pos (G.R a) (G.R c) (G.R (G.R a)) := G.rotP rfl rfl rfl hc.d3
  have f16 : G.Pos (G.R a) (G.R c) a := G.gpq (G.d f8) f13 f14 f15 f2
  have f17 : G.Pos (G.R a) (G.R c) b := G.gpq (G.d f8) (G.d hab.t1) (G.c hab.t2) f16 f14
  have f18 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl hd.d1
  have f19 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl hd.d2
  have f20 : G.Pos (G.R b) (G.R d) G.O := G.gpq f18 (G.c f3) (G.c f4) f19 f6
  have f21 : G.Pos (G.R b) (G.R d) (G.R a) := G.gpq f18 (G.d f1) (G.c f2) f20 (G.c f4)
  have f22 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl hd.d3
  have f23 : G.Pos (G.R a) (G.R d) a := G.gpq (G.d f21) f13 f14 f22 f2
  have f24 : G.Pos (G.R a) (G.R d) b := G.gpq (G.d f21) (G.d hab.t1) (G.c hab.t2) f23 f14
  have f25 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f18
  have f26 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f6
  have f27 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f6 (G.d f1) (G.c f2) (G.c f3) (G.c f4)
  have f28 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f4
  have f29 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f2
  have f30 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f1
  have f31 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f28) (G.d f6) (G.c f29) (G.d f3) (G.d f30)
  have f32 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f3
  have f33 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp (G.c hab.o2) (G.d f26) (G.c hab.t1) (G.d f32) (G.d hab.o1)
  have f34 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f3) (G.d hab.t2) f27 (G.d nb) (G.d f1)
  have f35 : G.Pos (G.R (G.R b)) a (G.R a) := G.gpp f26 (G.c f27) f31 (G.d f33) (G.c f34)
  have f36 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f9
  have f37 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f22
  have f38 : G.Pos a G.O (G.R (G.R d)) := G.gpp (G.d f36) (G.c f25) (G.d f28) (G.d f37) (G.d f29)
  have f39 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpp (G.c na) (G.c f25) (G.c f35) f38 (G.d f28)
  have f40 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f30) (G.d f2) (G.c f6) (G.d f9) (G.d f4)
  have f41 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f19
  have f42 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R b) := G.gpq f25 (G.c f34) f31 f41 f26
  have f43 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R a) := G.gpp f41 (G.c f27) f42 (G.d f33) (G.c f34)
  have f44 : G.Pos (G.R a) (G.R (G.R a)) (G.R (G.R d)) := G.gpp (G.d f40) (G.c f39) f13 (G.d f43) (G.d f35)
  have f45 : G.Pos (G.R a) (G.R c) (G.R (G.R d)) := G.gpp f15 (G.c f39) f16 f44 f13
  have f46 : G.Pos (G.R a) (G.R (G.R d)) b := G.gpq f45 (G.d hab.t1) f17 (G.c f39) f16
  have f47 : G.Pos (G.R b) (G.R c) b := G.gpp f7 (G.d hab.t2) f8 (G.d nb) (G.d f1)
  have f48 : G.Pos (G.R b) (G.R d) b := G.gpp f20 (G.d hab.t2) f21 (G.d nb) (G.d f1)
  have f49 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f29 (G.d f2) (G.c f6) (G.c f13) f40
  have f50 : G.Pos (G.R (G.R a)) a (G.R c) := G.gpp (G.c f13) (G.c f0) f49 (G.d f15) (G.d f2)
  have f51 : G.Pos a (G.R c) (G.R (G.R d)) := G.gpq (G.d f16) (G.d f37) f39 (G.c f50) (G.d f13)
  have f52 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f53 : G.Pos (G.R (G.R a)) G.O (G.R c) := G.gpp (G.d f9) (G.c f0) (G.d f4) (G.d f15) (G.d f2)
  have f54 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R c) := G.gpp (G.c f30) (G.c f0) (G.c f6) f53 (G.d f4)
  have f55 : G.Pos (G.R (G.R b)) a (G.R c) := G.gpp f31 (G.c f54) (G.c f29) (G.d f5) (G.d f6)
  have f56 : G.Pos (G.R (G.R b)) b (G.R c) := G.gpq f26 (G.d f5) f55 (G.c f34) f31
  have f57 : G.Pos b (G.R c) a := G.gpq (G.d f47) (G.d f26) f52 (G.c f56) (G.d f34)
  have f58 : G.Pos (G.R c) (G.R (G.R d)) b := G.gpp (G.c f51) (G.c f17) (G.c f45) (G.c f57) (G.c f16)
  have f59 : G.Pos b (G.R b) (G.R (G.R d)) := G.gpq hab.t2 (G.d f58) (G.d f46) (G.d f47) (G.d f17)
  have f60 : G.Pos (G.R c) (G.R d) (G.R (G.R d)) := G.rotP rfl rfl rfl hv
  have f61 : G.Pos (G.R a) (G.R b) c := G.gpp (G.c f1) (G.c hc.d1) (G.c hab.t2) f11 (G.d hab.o2)
  have f62 : G.Pos b c G.O := G.gpq hc.d1 (G.c nb) (G.c hab.o2) hc.d2 hab.t2
  have f63 : G.Pos G.O c (G.R b) := G.gpq (G.d f62) f1 nb (G.c f11) hab.o2
  have f64 : G.Pos (G.R b) (G.R c) c := G.gpp f7 (G.c f61) f8 (G.d f63) (G.d f1)
  have f65 : G.Pos c (G.R c) b := G.gpq (G.d f64) (G.c f62) (G.c hc.d2) (G.c nc) (G.c f63)
  have f66 : G.Pos (G.R c) (G.R d) b := G.gpp f60 (G.c f65) (G.c ht.t1) f58 (G.c ht.t2)
  have f67 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f13) (G.c f18) f49 (G.d f22) (G.d f2)
  have f68 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f23) (G.d f37) f39 (G.c f67) (G.d f13)
  have f69 : G.Pos (G.R (G.R b)) (G.R (G.R d)) G.O := G.gpq f25 (G.c f32) (G.c f28) f41 f26
  have f70 : G.Pos (G.R (G.R a)) G.O (G.R d) := G.gpp (G.d f9) (G.c f18) (G.d f4) (G.d f22) (G.d f2)
  have f71 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R d) := G.gpp (G.c f30) (G.c f18) (G.c f6) f70 (G.d f4)
  have f72 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R a)) := G.gpq f25 (G.d f30) (G.c f29) f69 (G.c f28)
  have f73 : G.Pos G.O (G.R d) (G.R (G.R b)) := G.gpq (G.d f20) f30 f3 (G.c f70) f4
  have f74 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R d) := G.gpp f69 (G.c f71) f72 (G.d f73) (G.d f30)
  have f75 : G.Pos G.O (G.R a) (G.R d) := G.gpp f1 (G.c f70) f9 (G.d f20) f4
  have f76 : G.Pos (G.R a) (G.R d) (G.R (G.R b)) := G.gpq (G.d f21) (G.d f40) (G.d f27) f22 f2
  have f77 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f78 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq (G.d f74) (G.d f75) (G.c f76) (G.c f77) (G.c f73)
  have f79 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f31 (G.c f71) (G.c f29) (G.d f19) (G.d f6)
  have f80 : G.Pos (G.R (G.R b)) b (G.R d) := G.gpq f26 (G.d f19) f79 (G.c f34) f31
  have f81 : G.Pos b (G.R d) a := G.gpq (G.d f48) (G.d f26) f52 (G.c f80) (G.d f34)
  have f82 : G.Pos (G.R d) (G.R (G.R d)) b := G.gpp (G.c f68) (G.c f24) f78 (G.c f81) (G.c f23)
  have f83 : G.Pos a b (G.R (G.R d)) := G.gpp (G.c hab.o1) (G.c f25) (G.c f26) f38 (G.d f28)
  have f84 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp (G.d f8) (G.c f39) f14 f45 f16
  have f85 : G.Pos (G.R c) (G.R (G.R c)) (G.R d) := G.rotP rfl rfl rfl ht.t0
  have f86 : G.Pos (G.R a) (G.R c) c := G.gpq (G.d f8) (G.d hc.d3) f61 f16 f14
  have f87 : G.Pos G.O (G.R c) (G.R (G.R c)) := G.rotP G.RO.symm rfl rfl nc
  have f88 : G.Pos (G.R (G.R b)) a (G.R (G.R c)) := G.rotP rfl (G.cube a).symm rfl f0
  have f89 : G.Pos (G.R (G.R b)) (G.R (G.R c)) b := G.rotP rfl rfl (G.cube b).symm f5
  have f90 : G.Pos (G.R (G.R b)) (G.R (G.R c)) G.O := G.gpq f88 (G.c f32) (G.c f28) f89 f26
  have f91 : G.Pos (G.R (G.R b)) (G.R (G.R c)) (G.R (G.R a)) := G.gpq f88 (G.d f30) (G.c f29) f90 (G.c f28)
  have f92 : G.Pos G.O (G.R c) (G.R (G.R b)) := G.gpq (G.d f7) f30 f3 (G.c f53) f4
  have f93 : G.Pos (G.R (G.R b)) (G.R (G.R c)) (G.R c) := G.gpp f90 (G.c f54) f91 (G.d f92) (G.d f30)
  have f94 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c hd.d1) (G.d hab.o2) (G.d hd.d3) (G.d hab.t1)
  have f95 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f1) (G.c hd.d1) (G.c hab.t2) f94 (G.d hab.o2)
  have f96 : G.Pos b d G.O := G.gpq hd.d1 (G.c nb) (G.c hab.o2) hd.d2 hab.t2
  have f97 : G.Pos G.O d (G.R b) := G.gpq (G.d f96) f1 nb (G.c f94) hab.o2
  have f98 : G.Pos (G.R b) (G.R c) d := G.gpp f7 (G.c f95) f8 (G.d f97) (G.d f1)
  have f99 : G.Pos (G.R c) (G.R (G.R c)) d := G.rotP rfl rfl (G.cube d).symm ht.t2
  have f100 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f4) (G.d hab.t2) (G.c f2) (G.d nb) (G.d f1)
  have f101 : G.Pos (G.R (G.R a)) b (G.R c) := G.gpp (G.c f10) (G.c f0) (G.c f100) (G.d f15) (G.d f2)
  have f102 : G.Pos b d (G.R (G.R a)) := G.gpq hd.d1 (G.d f100) (G.d f10) hd.d2 hab.t2
  have f103 : G.Pos b d (G.R c) := G.gpp hd.d2 (G.c f101) f102 (G.d f47) (G.d f100)
  have f104 : G.Pos (G.R c) (G.R (G.R b)) d := G.gpp (G.d f56) (G.c f98) (G.c f5) (G.d f103) (G.c f47)
  have f105 : G.Pos (G.R c) (G.R (G.R c)) (G.R b) := G.gpq (G.d f93) (G.c f98) (G.c f5) f99 f104
  have f106 : G.Pos G.O (G.R a) (G.R c) := G.gpp f1 (G.c f53) f9 (G.d f7) f4
  have f107 : G.Pos (G.R c) (G.R (G.R c)) (G.R a) := G.gpp (G.c f87) (G.c f8) f105 (G.d f106) (G.c f7)
  have f108 : G.Pos (G.R c) (G.R (G.R c)) c := G.gpp f99 (G.c f64) f105 (G.c ht.t0) (G.c f98)
  have f109 : G.Pos (G.R c) (G.R d) (G.R a) := G.gpq f85 (G.c f86) f107 (G.c ht.t1) f108
  have f110 : G.Pos (G.R a) (G.R c) (G.R (G.R b)) := G.gpq (G.d f8) (G.d f40) (G.d f27) f15 f2
  have f111 : G.Pos (G.R c) (G.R (G.R b)) (G.R d) := G.gpp (G.d f93) f109 (G.c f110) f85 f107
  have f112 : G.Pos (G.R c) (G.R d) (G.R b) := G.gpq f111 (G.c f47) (G.c f5) f66 (G.d f56)
  have f113 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R c) := G.gpp f69 (G.c f54) f72 (G.d f92) (G.d f30)
  have f114 : G.Pos G.O a c := G.gpp hab.o1 (G.c f11) na (G.d f62) hab.o2
  have f115 : G.Pos b c a := G.gpq hc.d1 (G.d hab.o1) (G.c hab.t1) f62 (G.c hab.o2)
  have f116 : G.Pos a c (G.R b) := G.gpq (G.d f115) (G.d f14) (G.d f52) hc.d3 hab.t1
  have f117 : G.Pos c (G.R c) a := G.gpq (G.d f64) (G.d f114) (G.c f116) (G.c nc) (G.c f63)
  have f118 : G.Pos (G.R b) (G.R c) a := G.gpq f0 (G.d f31) (G.d f49) f5 f6
  have f119 : G.Pos (G.R c) (G.R (G.R b)) c := G.gpp (G.d f55) (G.c f64) (G.c f5) (G.c f117) (G.c f118)
  have f120 : G.Pos (G.R c) (G.R (G.R d)) (G.R b) := G.gpq (G.d f113) (G.c f64) (G.c f5) (G.c ht.t2) f119
  have f121 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq (G.d f74) (G.c f20) (G.c f19) (G.c f77) (G.c f73)
  have f122 : G.Pos (G.R b) (G.R d) a := G.gpq f18 (G.d f31) (G.d f49) f19 f6
  have f123 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq (G.d f14) f51 f39 (G.d f118) (G.d f16)
  have f124 : G.Pos (G.R c) (G.R d) a := G.gpq f111 (G.c f51) (G.d f55) f60 (G.d f113)
  exact ⟨hab.t2, (G.d f17), (G.d f24), (G.d f46), (G.c hab.t1), (G.d f47), (G.d f48), f59, f52, (G.d f66), (G.d f58), f57, (G.d f82), f81, (G.c f83), (G.d f8), (G.d f21), f84, f14, (G.d f109), f45, f16, (G.d f78), f23, (G.c f39), (G.d f112), (G.d f120), f118, (G.d f121), f122, (G.c f123), f60, f124, (G.c f51), (G.c f68)⟩

/-- Visibility of a nested pair in one cap. Heptagon: b0, a1, b1, d1, d2, c2, a0. -/
theorem visMD (G : Geo Pt) {a b c d : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nc : G.Pos G.O c (G.R c))
    (nd : G.Pos G.O d (G.R d))
    (hab : Hx G a b)
    (hc : Dcap G a b c)
    (hd : Dcap G a b d)
    (ht : Tri G c d)
    (hv : G.Pos c (G.R (G.R d)) d) :
    Hept G b (G.R a) (G.R b) (G.R d) (G.R (G.R d)) (G.R (G.R c)) a := by
  have f0 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl hd.d1
  have f1 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f2 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f3 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f4 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f5 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl hd.d2
  have f6 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f7 : G.Pos (G.R b) (G.R d) G.O := G.gpq f0 (G.c f3) (G.c f4) f5 f6
  have f8 : G.Pos (G.R b) (G.R d) (G.R a) := G.gpq f0 (G.d f1) (G.c f2) f7 (G.c f4)
  have f9 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f10 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f2 (G.d hab.o2) (G.c hab.t2) (G.c f9) (G.c f1)
  have f11 : G.Pos (G.R a) G.O c := G.gpp (G.d na) (G.c hc.d1) (G.d hab.o2) (G.d hc.d3) (G.d hab.t1)
  have f12 : G.Pos (G.R a) (G.R (G.R a)) c := G.gpp (G.c f9) (G.c hc.d1) f10 f11 (G.d hab.o2)
  have f13 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f9) (G.d hc.d3) f12 (G.d na) f11
  have f14 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f1) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f15 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl hd.d3
  have f16 : G.Pos (G.R a) (G.R d) a := G.gpq (G.d f8) f13 f14 f15 f2
  have f17 : G.Pos (G.R a) (G.R d) b := G.gpq (G.d f8) (G.d hab.t1) (G.c hab.t2) f16 f14
  have f18 : G.Pos (G.R a) (G.R c) (G.R (G.R a)) := G.rotP rfl rfl rfl hc.d3
  have f19 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f0
  have f20 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f6
  have f21 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f6 (G.d f1) (G.c f2) (G.c f3) (G.c f4)
  have f22 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f4
  have f23 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f2
  have f24 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f1
  have f25 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f22) (G.d f6) (G.c f23) (G.d f3) (G.d f24)
  have f26 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f3
  have f27 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp (G.c hab.o2) (G.d f20) (G.c hab.t1) (G.d f26) (G.d hab.o1)
  have f28 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f3) (G.d hab.t2) f21 (G.d nb) (G.d f1)
  have f29 : G.Pos (G.R (G.R b)) a (G.R a) := G.gpp f20 (G.c f21) f25 (G.d f27) (G.c f28)
  have f30 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f9
  have f31 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f15
  have f32 : G.Pos a G.O (G.R (G.R d)) := G.gpp (G.d f30) (G.c f19) (G.d f22) (G.d f31) (G.d f23)
  have f33 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpp (G.c na) (G.c f19) (G.c f29) f32 (G.d f22)
  have f34 : G.Pos (G.R b) (G.R (G.R a)) (G.R c) := G.rotP rfl rfl rfl hc.d1
  have f35 : G.Pos (G.R b) (G.R c) (G.R (G.R b)) := G.rotP rfl rfl rfl hc.d2
  have f36 : G.Pos (G.R b) (G.R c) G.O := G.gpq f34 (G.c f3) (G.c f4) f35 f6
  have f37 : G.Pos (G.R b) (G.R c) (G.R a) := G.gpq f34 (G.d f1) (G.c f2) f36 (G.c f4)
  have f38 : G.Pos (G.R a) (G.R c) a := G.gpq (G.d f37) f13 f14 f18 f2
  have f39 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f24) (G.d f2) (G.c f6) (G.d f9) (G.d f4)
  have f40 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f5
  have f41 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R b) := G.gpq f19 (G.c f28) f25 f40 f20
  have f42 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R a) := G.gpp f40 (G.c f21) f41 (G.d f27) (G.c f28)
  have f43 : G.Pos (G.R a) (G.R (G.R a)) (G.R (G.R d)) := G.gpp (G.d f39) (G.c f33) f13 (G.d f42) (G.d f29)
  have f44 : G.Pos (G.R a) (G.R c) (G.R (G.R d)) := G.gpp f18 (G.c f33) f38 f43 f13
  have f45 : G.Pos (G.R a) (G.R c) b := G.gpq (G.d f37) (G.d hab.t1) (G.c hab.t2) f38 f14
  have f46 : G.Pos (G.R a) (G.R (G.R d)) b := G.gpq f44 (G.d hab.t1) f45 (G.c f33) f38
  have f47 : G.Pos G.O (G.R c) (G.R (G.R c)) := G.rotP G.RO.symm rfl rfl nc
  have f48 : G.Pos (G.R (G.R b)) a (G.R (G.R c)) := G.rotP rfl (G.cube a).symm rfl f34
  have f49 : G.Pos (G.R (G.R b)) (G.R (G.R c)) b := G.rotP rfl rfl (G.cube b).symm f35
  have f50 : G.Pos (G.R (G.R b)) (G.R (G.R c)) G.O := G.gpq f48 (G.c f26) (G.c f22) f49 f20
  have f51 : G.Pos (G.R (G.R a)) G.O (G.R c) := G.gpp (G.d f9) (G.c f34) (G.d f4) (G.d f18) (G.d f2)
  have f52 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R c) := G.gpp (G.c f24) (G.c f34) (G.c f6) f51 (G.d f4)
  have f53 : G.Pos (G.R (G.R b)) (G.R (G.R c)) (G.R (G.R a)) := G.gpq f48 (G.d f24) (G.c f23) f50 (G.c f22)
  have f54 : G.Pos G.O (G.R c) (G.R (G.R b)) := G.gpq (G.d f36) f24 f3 (G.c f51) f4
  have f55 : G.Pos (G.R (G.R b)) (G.R (G.R c)) (G.R c) := G.gpp f50 (G.c f52) f53 (G.d f54) (G.d f24)
  have f56 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c hd.d1) (G.d hab.o2) (G.d hd.d3) (G.d hab.t1)
  have f57 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f1) (G.c hd.d1) (G.c hab.t2) f56 (G.d hab.o2)
  have f58 : G.Pos b d G.O := G.gpq hd.d1 (G.c nb) (G.c hab.o2) hd.d2 hab.t2
  have f59 : G.Pos G.O d (G.R b) := G.gpq (G.d f58) f1 nb (G.c f56) hab.o2
  have f60 : G.Pos (G.R b) (G.R c) d := G.gpp f36 (G.c f57) f37 (G.d f59) (G.d f1)
  have f61 : G.Pos (G.R c) (G.R (G.R c)) d := G.rotP rfl rfl (G.cube d).symm ht.t2
  have f62 : G.Pos (G.R (G.R b)) a (G.R c) := G.gpp f25 (G.c f52) (G.c f23) (G.d f35) (G.d f6)
  have f63 : G.Pos (G.R (G.R b)) b (G.R c) := G.gpq f20 (G.d f35) f62 (G.c f28) f25
  have f64 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f4) (G.d hab.t2) (G.c f2) (G.d nb) (G.d f1)
  have f65 : G.Pos (G.R (G.R a)) b (G.R c) := G.gpp (G.c f10) (G.c f34) (G.c f64) (G.d f18) (G.d f2)
  have f66 : G.Pos b d (G.R (G.R a)) := G.gpq hd.d1 (G.d f64) (G.d f10) hd.d2 hab.t2
  have f67 : G.Pos (G.R b) (G.R c) b := G.gpp f36 (G.d hab.t2) f37 (G.d nb) (G.d f1)
  have f68 : G.Pos b d (G.R c) := G.gpp hd.d2 (G.c f65) f66 (G.d f67) (G.d f64)
  have f69 : G.Pos (G.R c) (G.R (G.R b)) d := G.gpp (G.d f63) (G.c f60) (G.c f35) (G.d f68) (G.c f67)
  have f70 : G.Pos (G.R c) (G.R (G.R c)) (G.R b) := G.gpq (G.d f55) (G.c f60) (G.c f35) f61 f69
  have f71 : G.Pos G.O (G.R a) (G.R c) := G.gpp f1 (G.c f51) f9 (G.d f36) f4
  have f72 : G.Pos (G.R c) (G.R (G.R c)) (G.R a) := G.gpp (G.c f47) (G.c f37) f70 (G.d f71) (G.c f36)
  have f73 : G.Pos (G.R (G.R a)) (G.R (G.R c)) a := G.rotP rfl rfl (G.cube a).symm f18
  have f74 : G.Pos a G.O (G.R (G.R c)) := G.gpp (G.d f30) (G.c f48) (G.d f22) (G.d f73) (G.d f23)
  have f75 : G.Pos a (G.R a) (G.R (G.R c)) := G.gpp (G.c na) (G.c f48) (G.c f29) f74 (G.d f22)
  have f76 : G.Pos (G.R a) (G.R (G.R c)) b := G.gpq (G.d f72) (G.d hab.t1) f45 (G.c f75) f38
  have f77 : G.Pos (G.R b) (G.R d) b := G.gpp f7 (G.d hab.t2) f8 (G.d nb) (G.d f1)
  have f78 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f23 (G.d f2) (G.c f6) (G.c f13) f39
  have f79 : G.Pos (G.R (G.R a)) a (G.R c) := G.gpp (G.c f13) (G.c f34) f78 (G.d f18) (G.d f2)
  have f80 : G.Pos a (G.R c) (G.R (G.R d)) := G.gpq (G.d f38) (G.d f31) f33 (G.c f79) (G.d f13)
  have f81 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f82 : G.Pos b (G.R c) a := G.gpq (G.d f67) (G.d f20) f81 (G.c f63) (G.d f28)
  have f83 : G.Pos (G.R c) (G.R (G.R d)) b := G.gpp (G.c f80) (G.c f45) (G.c f44) (G.c f82) (G.c f38)
  have f84 : G.Pos b (G.R b) (G.R (G.R d)) := G.gpq hab.t2 (G.d f83) (G.d f46) (G.d f67) (G.d f45)
  have f85 : G.Pos a (G.R c) (G.R (G.R c)) := G.gpq (G.d f38) (G.d f73) f75 (G.c f79) (G.d f13)
  have f86 : G.Pos (G.R c) (G.R (G.R c)) b := G.gpp (G.c f85) (G.c f45) f72 (G.c f82) (G.c f38)
  have f87 : G.Pos b (G.R b) (G.R (G.R c)) := G.gpq hab.t2 (G.d f86) (G.d f76) (G.d f67) (G.d f45)
  have f88 : G.Pos (G.R a) (G.R (G.R a)) d := G.gpp f13 (G.c hd.d1) f10 (G.d hd.d3) (G.d hab.t1)
  have f89 : G.Pos (G.R b) (G.R (G.R a)) d := G.gpp f64 (G.c f57) (G.c f2) (G.d hd.d2) (G.d hab.t2)
  have f90 : G.Pos (G.R (G.R a)) d (G.R c) := G.gpp (G.c f88) (G.c f34) (G.c f89) (G.d f18) (G.d f2)
  have f91 : G.Pos (G.R a) (G.R b) c := G.gpp (G.c f1) (G.c hc.d1) (G.c hab.t2) f11 (G.d hab.o2)
  have f92 : G.Pos (G.R b) (G.R (G.R a)) c := G.gpp f64 (G.c f91) (G.c f2) (G.d hc.d2) (G.d hab.t2)
  have f93 : G.Pos (G.R (G.R a)) c (G.R c) := G.gpp (G.c f12) (G.c f34) (G.c f92) (G.d f18) (G.d f2)
  have f94 : G.Pos (G.R c) d (G.R d) := G.rotP rfl (G.cube d).symm rfl hv
  have f95 : G.Pos (G.R c) (G.R (G.R a)) (G.R d) := G.gpp (G.d f90) (G.c ht.t1) (G.d f93) f94 (G.c ht.t0)
  have f96 : G.Pos (G.R b) (G.R d) d := G.gpp f7 (G.c f57) f8 (G.d f59) (G.d f1)
  have f97 : G.Pos G.O a d := G.gpp hab.o1 (G.c f56) na (G.d f58) hab.o2
  have f98 : G.Pos b d a := G.gpq hd.d1 (G.d hab.o1) (G.c hab.t1) f58 (G.c hab.o2)
  have f99 : G.Pos a d (G.R b) := G.gpq (G.d f98) (G.d f14) (G.d f81) hd.d3 hab.t1
  have f100 : G.Pos d (G.R d) a := G.gpq (G.d f96) (G.d f97) (G.c f99) (G.c nd) (G.c f59)
  have f101 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f13) (G.c f0) f78 (G.d f15) (G.d f2)
  have f102 : G.Pos (G.R (G.R a)) d (G.R d) := G.gpp (G.c f88) (G.c f0) (G.c f89) (G.d f15) (G.d f2)
  have f103 : G.Pos (G.R d) (G.R c) a := G.gpp (G.d f95) (G.c f100) (G.d f94) (G.d f101) (G.d f102)
  have f104 : G.Pos a (G.R d) (G.R (G.R d)) := G.gpq (G.d f16) f80 f33 (G.d f103) (G.d f38)
  have f105 : G.Pos (G.R (G.R b)) (G.R (G.R d)) G.O := G.gpq f19 (G.c f26) (G.c f22) f40 f20
  have f106 : G.Pos (G.R (G.R a)) G.O (G.R d) := G.gpp (G.d f9) (G.c f0) (G.d f4) (G.d f15) (G.d f2)
  have f107 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R d) := G.gpp (G.c f24) (G.c f0) (G.c f6) f106 (G.d f4)
  have f108 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R a)) := G.gpq f19 (G.d f24) (G.c f23) f105 (G.c f22)
  have f109 : G.Pos G.O (G.R d) (G.R (G.R b)) := G.gpq (G.d f7) f24 f3 (G.c f106) f4
  have f110 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R d) := G.gpp f105 (G.c f107) f108 (G.d f109) (G.d f24)
  have f111 : G.Pos G.O (G.R a) (G.R d) := G.gpp f1 (G.c f106) f9 (G.d f7) f4
  have f112 : G.Pos (G.R a) (G.R d) (G.R (G.R b)) := G.gpq (G.d f8) (G.d f39) (G.d f21) f15 f2
  have f113 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f114 : G.Pos (G.R d) (G.R (G.R d)) (G.R a) := G.gpq (G.d f110) (G.d f111) (G.c f112) (G.c f113) (G.c f109)
  have f115 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f25 (G.c f107) (G.c f23) (G.d f5) (G.d f6)
  have f116 : G.Pos (G.R (G.R b)) b (G.R d) := G.gpq f20 (G.d f5) f115 (G.c f28) f25
  have f117 : G.Pos b (G.R d) a := G.gpq (G.d f77) (G.d f20) f81 (G.c f116) (G.d f28)
  have f118 : G.Pos (G.R d) (G.R (G.R d)) b := G.gpp (G.c f104) (G.c f17) f114 (G.c f117) (G.c f16)
  have f119 : G.Pos a (G.R d) (G.R (G.R c)) := G.gpq (G.d f16) f85 f75 (G.d f103) (G.d f38)
  have f120 : G.Pos (G.R (G.R b)) (G.R (G.R c)) (G.R b) := G.gpq f48 (G.c f28) f25 f49 f20
  have f121 : G.Pos (G.R (G.R b)) (G.R (G.R c)) (G.R a) := G.gpp f49 (G.c f21) f120 (G.d f27) (G.c f28)
  have f122 : G.Pos (G.R a) (G.R (G.R a)) (G.R (G.R c)) := G.gpp (G.d f39) (G.c f75) f13 (G.d f121) (G.d f29)
  have f123 : G.Pos (G.R a) (G.R d) (G.R (G.R c)) := G.gpp f15 (G.c f75) f16 f122 f13
  have f124 : G.Pos (G.R d) (G.R (G.R c)) b := G.gpp (G.c f119) (G.c f17) (G.c f123) (G.c f117) (G.c f16)
  have f125 : G.Pos b c G.O := G.gpq hc.d1 (G.c nb) (G.c hab.o2) hc.d2 hab.t2
  have f126 : G.Pos G.O c (G.R b) := G.gpq (G.d f125) f1 nb (G.c f11) hab.o2
  have f127 : G.Pos (G.R b) (G.R c) c := G.gpp f36 (G.c f91) f37 (G.d f126) (G.d f1)
  have f128 : G.Pos c (G.R c) b := G.gpq (G.d f127) (G.c f125) (G.c hc.d2) (G.c nc) (G.c f126)
  have f129 : G.Pos b c (G.R (G.R c)) := G.gpq hc.d1 (G.d f86) (G.d f76) (G.d f128) (G.d f45)
  have f130 : G.Pos (G.R c) (G.R (G.R c)) (G.R (G.R d)) := G.rotP rfl rfl rfl ht.t1
  have f131 : G.Pos (G.R c) (G.R (G.R c)) (G.R d) := G.rotP rfl rfl rfl ht.t0
  have f132 : G.Pos (G.R (G.R c)) c (G.R (G.R d)) := G.rotP rfl (G.cube c).symm rfl f131
  have f133 : G.Pos (G.R c) (G.R (G.R c)) c := G.gpp f61 (G.c f127) f70 (G.c ht.t0) (G.c f60)
  have f134 : G.Pos (G.R (G.R c)) b (G.R (G.R d)) := G.gpp (G.d f129) (G.c f130) (G.c f86) f132 (G.c f133)
  have f135 : G.Pos a b (G.R (G.R d)) := G.gpp (G.c hab.o1) (G.c f19) (G.c f20) f32 (G.d f22)
  have f136 : G.Pos a b (G.R (G.R c)) := G.gpp (G.c hab.o1) (G.c f48) (G.c f20) f74 (G.d f22)
  have f137 : G.Pos (G.R a) (G.R b) (G.R (G.R d)) := G.gpp (G.d f37) (G.c f33) f14 f44 f38
  have f138 : G.Pos (G.R a) (G.R b) (G.R (G.R c)) := G.gpp (G.d f37) (G.c f75) f14 (G.d f72) f38
  have f139 : G.Pos (G.R a) (G.R c) c := G.gpq (G.d f37) (G.d hc.d3) f91 f38 f14
  have f140 : G.Pos (G.R a) (G.R (G.R c)) c := G.gpq (G.d f72) (G.d hc.d3) f139 (G.c f75) f38
  have f141 : G.Pos (G.R (G.R c)) (G.R d) (G.R (G.R d)) := G.rotP rfl rfl rfl f94
  have f142 : G.Pos (G.R (G.R c)) c (G.R d) := G.rotP rfl (G.cube c).symm rfl f61
  have f143 : G.Pos (G.R (G.R c)) (G.R a) (G.R (G.R d)) := G.gpq (G.c f140) f141 f132 (G.d f123) f142
  have f144 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq (G.d f110) (G.c f7) (G.c f5) (G.c f113) (G.c f109)
  have f145 : G.Pos (G.R (G.R b)) (G.R (G.R c)) (G.R d) := G.gpp f50 (G.c f107) f53 (G.d f109) (G.d f24)
  have f146 : G.Pos (G.R b) (G.R d) c := G.gpp f7 (G.c f91) f8 (G.d f126) (G.d f1)
  have f147 : G.Pos (G.R (G.R a)) b (G.R d) := G.gpp (G.c f10) (G.c f0) (G.c f64) (G.d f15) (G.d f2)
  have f148 : G.Pos b c (G.R (G.R a)) := G.gpq hc.d1 (G.d f64) (G.d f10) hc.d2 hab.t2
  have f149 : G.Pos b c (G.R d) := G.gpp hc.d2 (G.c f147) f148 (G.d f77) (G.d f64)
  have f150 : G.Pos (G.R d) (G.R (G.R b)) c := G.gpp (G.d f116) (G.c f146) (G.c f5) (G.d f149) (G.c f77)
  have f151 : G.Pos (G.R d) (G.R (G.R c)) (G.R b) := G.gpq (G.d f145) (G.c f146) (G.c f5) (G.d f142) f150
  have f152 : G.Pos (G.R b) (G.R d) a := G.gpq f0 (G.d f25) (G.d f78) f5 f6
  have f153 : G.Pos c (G.R b) (G.R (G.R c)) := G.gpq (G.d f91) (G.d f133) (G.d f140) (G.d f127) (G.d f139)
  have f154 : G.Pos (G.R (G.R c)) (G.R b) (G.R (G.R d)) := G.gpq (G.d f153) f141 f132 (G.c f151) f142
  have f155 : G.Pos (G.R b) (G.R c) a := G.gpq f34 (G.d f25) (G.d f78) f35 f6
  have f156 : G.Pos a (G.R b) (G.R (G.R d)) := G.gpq (G.d f14) f80 f33 (G.d f155) (G.d f38)
  have f157 : G.Pos a (G.R b) (G.R (G.R c)) := G.gpq (G.d f14) f85 f75 (G.d f155) (G.d f38)
  have f158 : G.Pos G.O a c := G.gpp hab.o1 (G.c f11) na (G.d f125) hab.o2
  have f159 : G.Pos (G.R b) (G.R (G.R b)) c := G.gpp (G.c f3) (G.c f91) f21 (G.d f126) (G.d f1)
  have f160 : G.Pos b c a := G.gpq hc.d1 (G.d hab.o1) (G.c hab.t1) f125 (G.c hab.o2)
  have f161 : G.Pos b c (G.R (G.R b)) := G.gpp f125 (G.d f20) f160 (G.d f26) (G.d hab.o1)
  have f162 : G.Pos (G.R (G.R b)) a c := G.gpp f20 (G.c f159) f25 (G.d f161) (G.c f28)
  have f163 : G.Pos a c (G.R (G.R c)) := G.gpp (G.c f158) (G.c f48) (G.c f162) f74 (G.d f22)
  have f164 : G.Pos (G.R (G.R c)) a (G.R (G.R d)) := G.gpp (G.d f163) (G.c f130) (G.d f85) f132 (G.c f133)
  exact ⟨hab.t2, (G.d f17), (G.d f46), (G.d f76), (G.c hab.t1), (G.d f77), f84, f87, f81, (G.d f118), (G.d f124), f117, (G.c f134), (G.c f135), (G.c f136), (G.d f8), f137, f138, f14, (G.d f114), f123, f16, (G.c f143), (G.c f33), (G.c f75), (G.d f144), (G.d f151), f152, (G.c f154), (G.c f156), (G.c f157), (G.c f141), (G.c f104), (G.c f119), (G.d f164)⟩

/-- Three nested orbits in one cap. Heptagon: b0, c0, d0, e0, e2, c2, a0. -/
theorem heightPD (G : Geo Pt) {a b c d e : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nc : G.Pos G.O c (G.R c))
    (nd : G.Pos G.O d (G.R d))
    (hab : Hx G a b)
    (hc : Dcap G a b c)
    (hd : Dcap G a b d)
    (he : Dcap G a b e)
    (tcd : Tri G c d)
    (tde : Tri G d e)
    (tce : Tri G c e)
    (vcd1 : G.Pos c (G.R d) d)
    (vcd2 : G.Pos c d (G.R (G.R d)))
    (vce1 : G.Pos c (G.R e) e)
    (vce2 : G.Pos c e (G.R (G.R e)))
    (vde1 : G.Pos d (G.R e) e)
    (vde2 : G.Pos d e (G.R (G.R e)))
    (hs : G.Pos c d e) :
    Hept G b c d e (G.R (G.R e)) (G.R (G.R c)) a := by
  have f0 : G.Pos (G.R b) (G.R (G.R a)) (G.R c) := G.rotP rfl rfl rfl hc.d1
  have f1 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f2 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f3 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f4 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f5 : G.Pos (G.R b) (G.R c) (G.R (G.R b)) := G.rotP rfl rfl rfl hc.d2
  have f6 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f7 : G.Pos (G.R b) (G.R c) G.O := G.gpq f0 (G.c f3) (G.c f4) f5 f6
  have f8 : G.Pos (G.R b) (G.R c) (G.R a) := G.gpq f0 (G.d f1) (G.c f2) f7 (G.c f4)
  have f9 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f10 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f2 (G.d hab.o2) (G.c hab.t2) (G.c f9) (G.c f1)
  have f11 : G.Pos (G.R a) G.O c := G.gpp (G.d na) (G.c hc.d1) (G.d hab.o2) (G.d hc.d3) (G.d hab.t1)
  have f12 : G.Pos (G.R a) (G.R (G.R a)) c := G.gpp (G.c f9) (G.c hc.d1) f10 f11 (G.d hab.o2)
  have f13 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f9) (G.d hc.d3) f12 (G.d na) f11
  have f14 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f1) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f15 : G.Pos (G.R a) (G.R c) (G.R (G.R a)) := G.rotP rfl rfl rfl hc.d3
  have f16 : G.Pos (G.R a) (G.R c) a := G.gpq (G.d f8) f13 f14 f15 f2
  have f17 : G.Pos (G.R (G.R a)) (G.R (G.R c)) a := G.rotP rfl rfl (G.cube a).symm f15
  have f18 : G.Pos (G.R (G.R b)) a (G.R (G.R c)) := G.rotP rfl (G.cube a).symm rfl f0
  have f19 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f6
  have f20 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f6 (G.d f1) (G.c f2) (G.c f3) (G.c f4)
  have f21 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f4
  have f22 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f2
  have f23 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f1
  have f24 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f21) (G.d f6) (G.c f22) (G.d f3) (G.d f23)
  have f25 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f3
  have f26 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp (G.c hab.o2) (G.d f19) (G.c hab.t1) (G.d f25) (G.d hab.o1)
  have f27 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f3) (G.d hab.t2) f20 (G.d nb) (G.d f1)
  have f28 : G.Pos (G.R (G.R b)) a (G.R a) := G.gpp f19 (G.c f20) f24 (G.d f26) (G.c f27)
  have f29 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f9
  have f30 : G.Pos a G.O (G.R (G.R c)) := G.gpp (G.d f29) (G.c f18) (G.d f21) (G.d f17) (G.d f22)
  have f31 : G.Pos a (G.R a) (G.R (G.R c)) := G.gpp (G.c na) (G.c f18) (G.c f28) f30 (G.d f21)
  have f32 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f23) (G.d f2) (G.c f6) (G.d f9) (G.d f4)
  have f33 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f22 (G.d f2) (G.c f6) (G.c f13) f32
  have f34 : G.Pos (G.R (G.R a)) a (G.R c) := G.gpp (G.c f13) (G.c f0) f33 (G.d f15) (G.d f2)
  have f35 : G.Pos a (G.R c) (G.R (G.R c)) := G.gpq (G.d f16) (G.d f17) f31 (G.c f34) (G.d f13)
  have f36 : G.Pos (G.R a) (G.R c) b := G.gpq (G.d f8) (G.d hab.t1) (G.c hab.t2) f16 f14
  have f37 : G.Pos (G.R c) (G.R (G.R c)) e := G.rotP rfl rfl (G.cube e).symm tce.t2
  have f38 : G.Pos (G.R (G.R b)) (G.R (G.R c)) b := G.rotP rfl rfl (G.cube b).symm f5
  have f39 : G.Pos (G.R (G.R b)) (G.R (G.R c)) G.O := G.gpq f18 (G.c f25) (G.c f21) f38 f19
  have f40 : G.Pos (G.R (G.R a)) G.O (G.R c) := G.gpp (G.d f9) (G.c f0) (G.d f4) (G.d f15) (G.d f2)
  have f41 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R c) := G.gpp (G.c f23) (G.c f0) (G.c f6) f40 (G.d f4)
  have f42 : G.Pos (G.R (G.R b)) (G.R (G.R c)) (G.R (G.R a)) := G.gpq f18 (G.d f23) (G.c f22) f39 (G.c f21)
  have f43 : G.Pos G.O (G.R c) (G.R (G.R b)) := G.gpq (G.d f7) f23 f3 (G.c f40) f4
  have f44 : G.Pos (G.R (G.R b)) (G.R (G.R c)) (G.R c) := G.gpp f39 (G.c f41) f42 (G.d f43) (G.d f23)
  have f45 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c hd.d1) (G.d hab.o2) (G.d hd.d3) (G.d hab.t1)
  have f46 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f1) (G.c hd.d1) (G.c hab.t2) f45 (G.d hab.o2)
  have f47 : G.Pos b d G.O := G.gpq hd.d1 (G.c nb) (G.c hab.o2) hd.d2 hab.t2
  have f48 : G.Pos G.O d (G.R b) := G.gpq (G.d f47) f1 nb (G.c f45) hab.o2
  have f49 : G.Pos (G.R b) (G.R c) d := G.gpp f7 (G.c f46) f8 (G.d f48) (G.d f1)
  have f50 : G.Pos (G.R c) (G.R (G.R c)) d := G.rotP rfl rfl (G.cube d).symm tcd.t2
  have f51 : G.Pos (G.R (G.R b)) a (G.R c) := G.gpp f24 (G.c f41) (G.c f22) (G.d f5) (G.d f6)
  have f52 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl hd.d1
  have f53 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl hd.d2
  have f54 : G.Pos (G.R b) (G.R d) G.O := G.gpq f52 (G.c f3) (G.c f4) f53 f6
  have f55 : G.Pos (G.R b) (G.R d) (G.R a) := G.gpq f52 (G.d f1) (G.c f2) f54 (G.c f4)
  have f56 : G.Pos (G.R b) (G.R d) d := G.gpp f54 (G.c f46) f55 (G.d f48) (G.d f1)
  have f57 : G.Pos G.O a d := G.gpp hab.o1 (G.c f45) na (G.d f47) hab.o2
  have f58 : G.Pos b d a := G.gpq hd.d1 (G.d hab.o1) (G.c hab.t1) f47 (G.c hab.o2)
  have f59 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f60 : G.Pos a d (G.R b) := G.gpq (G.d f58) (G.d f14) (G.d f59) hd.d3 hab.t1
  have f61 : G.Pos d (G.R d) a := G.gpq (G.d f56) (G.d f57) (G.c f60) (G.c nd) (G.c f48)
  have f62 : G.Pos (G.R c) (G.R d) d := G.rotP rfl rfl (G.cube d).symm vcd2
  have f63 : G.Pos d (G.R c) a := G.gpq (G.d f49) f61 (G.c f60) (G.d f62) (G.d f56)
  have f64 : G.Pos (G.R b) (G.R c) a := G.gpq f0 (G.d f24) (G.d f33) f5 f6
  have f65 : G.Pos (G.R c) (G.R (G.R b)) d := G.gpp (G.d f51) (G.c f49) (G.c f5) (G.c f63) (G.c f64)
  have f66 : G.Pos (G.R c) (G.R (G.R c)) (G.R b) := G.gpq (G.d f44) (G.c f49) (G.c f5) f50 f65
  have f67 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c he.d1) (G.d hab.o2) (G.d he.d3) (G.d hab.t1)
  have f68 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f1) (G.c he.d1) (G.c hab.t2) f67 (G.d hab.o2)
  have f69 : G.Pos (G.R a) (G.R c) e := G.gpq (G.d f8) (G.d he.d3) f68 f16 f14
  have f70 : G.Pos b e G.O := G.gpq he.d1 (G.c nb) (G.c hab.o2) he.d2 hab.t2
  have f71 : G.Pos G.O e (G.R b) := G.gpq (G.d f70) f1 nb (G.c f67) hab.o2
  have f72 : G.Pos (G.R b) (G.R c) e := G.gpp f7 (G.c f68) f8 (G.d f71) (G.d f1)
  have f73 : G.Pos (G.R c) (G.R (G.R c)) (G.R a) := G.gpp f37 (G.c f8) f66 (G.c f69) (G.c f72)
  have f74 : G.Pos (G.R b) (G.R c) b := G.gpp f7 (G.d hab.t2) f8 (G.d nb) (G.d f1)
  have f75 : G.Pos (G.R (G.R b)) b (G.R c) := G.gpq f19 (G.d f5) f51 (G.c f27) f24
  have f76 : G.Pos b (G.R c) a := G.gpq (G.d f74) (G.d f19) f59 (G.c f75) (G.d f27)
  have f77 : G.Pos (G.R c) (G.R (G.R c)) b := G.gpp (G.c f35) (G.c f36) f73 (G.c f76) (G.c f16)
  have f78 : G.Pos (G.R a) (G.R (G.R c)) b := G.gpq (G.d f73) (G.d hab.t1) f36 (G.c f31) f16
  have f79 : G.Pos (G.R a) (G.R b) c := G.gpp (G.c f1) (G.c hc.d1) (G.c hab.t2) f11 (G.d hab.o2)
  have f80 : G.Pos b c G.O := G.gpq hc.d1 (G.c nb) (G.c hab.o2) hc.d2 hab.t2
  have f81 : G.Pos G.O c (G.R b) := G.gpq (G.d f80) f1 nb (G.c f11) hab.o2
  have f82 : G.Pos (G.R b) (G.R c) c := G.gpp f7 (G.c f79) f8 (G.d f81) (G.d f1)
  have f83 : G.Pos c (G.R c) b := G.gpq (G.d f82) (G.c f80) (G.c hc.d2) (G.c nc) (G.c f81)
  have f84 : G.Pos b c (G.R (G.R c)) := G.gpq hc.d1 (G.d f77) (G.d f78) (G.d f83) (G.d f36)
  have f85 : G.Pos (G.R c) (G.R (G.R c)) (G.R (G.R d)) := G.rotP rfl rfl rfl tcd.t1
  have f86 : G.Pos (G.R (G.R c)) c d := G.rotP rfl (G.cube c).symm (G.cube d).symm f85
  have f87 : G.Pos (G.R c) (G.R (G.R c)) c := G.gpp f50 (G.c f82) f66 (G.c tcd.t0) (G.c f49)
  have f88 : G.Pos c d b := G.gpq tcd.t0 (G.c f84) f83 (G.c f86) (G.d f87)
  have f89 : G.Pos (G.R c) (G.R (G.R c)) (G.R e) := G.rotP rfl rfl rfl tce.t0
  have f90 : G.Pos (G.R (G.R c)) c (G.R (G.R e)) := G.rotP rfl (G.cube c).symm rfl f89
  have f91 : G.Pos (G.R d) (G.R (G.R d)) (G.R e) := G.rotP rfl rfl rfl tde.t0
  have f92 : G.Pos c (G.R d) (G.R (G.R d)) := G.gpq tcd.t1 vcd2 tcd.t2 vcd1 tcd.t0
  have f93 : G.Pos (G.R d) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl tde.t1
  have f94 : G.Pos c d (G.R (G.R e)) := G.gpq tcd.t0 vce2 tce.t2 hs tce.t0
  have f95 : G.Pos c (G.R d) (G.R (G.R e)) := G.gpq tcd.t1 f94 tce.t2 vcd1 tcd.t0
  have f96 : G.Pos (G.R d) (G.R (G.R d)) d := G.gpp f93 (G.c vcd1) (G.c f92) (G.c tde.t2) (G.c f95)
  have f97 : G.Pos (G.R d) (G.R e) c := G.gpq f91 (G.c vcd1) (G.c f92) (G.c tde.t1) f96
  have f98 : G.Pos (G.R (G.R c)) c (G.R d) := G.rotP rfl (G.cube c).symm rfl f50
  have f99 : G.Pos c (G.R e) (G.R (G.R e)) := G.gpq tce.t1 vce2 tce.t2 vce1 tce.t0
  have f100 : G.Pos c (G.R e) (G.R (G.R c)) := G.gpq (G.d f97) (G.c f90) (G.c f98) f99 f95
  have f101 : G.Pos c e (G.R (G.R c)) := G.gpq vce1 (G.c f90) f100 vce2 f99
  have f102 : G.Pos c e b := G.gpq tce.t0 (G.c f84) f83 f101 (G.d f87)
  have f103 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl he.d3
  have f104 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f103
  have f105 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl he.d1
  have f106 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f105
  have f107 : G.Pos a G.O (G.R (G.R e)) := G.gpp (G.d f29) (G.c f106) (G.d f21) (G.d f104) (G.d f22)
  have f108 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpp (G.c na) (G.c f106) (G.c f28) f107 (G.d f21)
  have f109 : G.Pos a (G.R c) (G.R (G.R e)) := G.gpq (G.d f16) (G.d f104) f108 (G.c f34) (G.d f13)
  have f110 : G.Pos (G.R c) (G.R (G.R e)) (G.R e) := G.rotP rfl rfl rfl vce1
  have f111 : G.Pos d (G.R e) (G.R (G.R e)) := G.gpq tde.t1 vde2 tde.t2 vde1 tde.t0
  have f112 : G.Pos (G.R (G.R e)) d (G.R c) := G.gpq (G.d f94) (G.c f110) (G.d tce.t2) (G.d f111) (G.d f99)
  have f113 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl he.d2
  have f114 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f113
  have f115 : G.Pos (G.R (G.R b)) (G.R (G.R e)) G.O := G.gpq f106 (G.c f25) (G.c f21) f114 f19
  have f116 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R a)) := G.gpq f106 (G.d f23) (G.c f22) f115 (G.c f21)
  have f117 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R c) := G.gpp f115 (G.c f41) f116 (G.d f43) (G.d f23)
  have f118 : G.Pos G.O a c := G.gpp hab.o1 (G.c f11) na (G.d f80) hab.o2
  have f119 : G.Pos b c a := G.gpq hc.d1 (G.d hab.o1) (G.c hab.t1) f80 (G.c hab.o2)
  have f120 : G.Pos a c (G.R b) := G.gpq (G.d f119) (G.d f14) (G.d f59) hc.d3 hab.t1
  have f121 : G.Pos c (G.R c) a := G.gpq (G.d f82) (G.d f118) (G.c f120) (G.c nc) (G.c f81)
  have f122 : G.Pos (G.R c) (G.R (G.R b)) c := G.gpp (G.d f51) (G.c f82) (G.c f5) (G.c f121) (G.c f64)
  have f123 : G.Pos (G.R c) (G.R (G.R e)) (G.R b) := G.gpq (G.d f117) (G.c f82) (G.c f5) (G.c tce.t2) f122
  have f124 : G.Pos (G.R a) (G.R c) d := G.gpq (G.d f8) (G.d hd.d3) f46 f16 f14
  have f125 : G.Pos (G.R c) (G.R (G.R e)) (G.R a) := G.gpp (G.d f112) (G.c f8) f123 (G.c f124) (G.c f49)
  have f126 : G.Pos (G.R c) (G.R (G.R e)) b := G.gpp (G.c f109) (G.c f36) f125 (G.c f76) (G.c f16)
  have f127 : G.Pos (G.R a) (G.R (G.R e)) b := G.gpq (G.d f125) (G.d hab.t1) f36 (G.c f108) f16
  have f128 : G.Pos b c (G.R (G.R e)) := G.gpq hc.d1 (G.d f126) (G.d f127) (G.d f83) (G.d f36)
  have f129 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f4) (G.d hab.t2) (G.c f2) (G.d nb) (G.d f1)
  have f130 : G.Pos (G.R (G.R a)) b (G.R c) := G.gpp (G.c f10) (G.c f0) (G.c f129) (G.d f15) (G.d f2)
  have f131 : G.Pos b d (G.R (G.R a)) := G.gpq hd.d1 (G.d f129) (G.d f10) hd.d2 hab.t2
  have f132 : G.Pos b d (G.R c) := G.gpp hd.d2 (G.c f130) f131 (G.d f74) (G.d f129)
  have f133 : G.Pos b d (G.R (G.R c)) := G.gpq hd.d1 (G.d f77) (G.d f78) f132 (G.d f36)
  have f134 : G.Pos d (G.R d) b := G.gpq (G.d f56) (G.c f47) (G.c hd.d2) (G.c nd) (G.c f48)
  have f135 : G.Pos d (G.R c) (G.R e) := G.gpp (G.d f62) f111 (G.c f112) tde.t1 tde.t2
  have f136 : G.Pos d (G.R c) e := G.gpp f135 vde2 (G.c f112) vde1 f111
  have f137 : G.Pos (G.R c) (G.R (G.R d)) (G.R d) := G.rotP rfl rfl rfl vcd1
  have f138 : G.Pos (G.R (G.R c)) d (G.R (G.R d)) := G.rotP rfl (G.cube d).symm rfl f137
  have f139 : G.Pos (G.R (G.R d)) d (G.R (G.R e)) := G.rotP rfl (G.cube d).symm rfl f91
  have f140 : G.Pos (G.R (G.R d)) d (G.R c) := G.gpq (G.d vcd2) (G.c f137) (G.d tcd.t2) (G.c f96) (G.d f92)
  have f141 : G.Pos d (G.R e) (G.R (G.R d)) := G.gpq f135 (G.c f139) (G.c f140) f111 (G.c f112)
  have f142 : G.Pos d e (G.R (G.R d)) := G.gpq vde1 (G.c f139) f141 vde2 f111
  have f143 : G.Pos d e (G.R (G.R c)) := G.gpq f136 (G.c f138) (G.d f50) f142 (G.c f140)
  have f144 : G.Pos d (G.R d) (G.R (G.R c)) := G.gpq (G.d f62) (G.c f138) (G.d f50) (G.d f96) (G.c f140)
  have f145 : G.Pos d e b := G.gpq tde.t0 (G.c f133) f134 f143 f144
  have f146 : G.Pos b d (G.R (G.R e)) := G.gpq hd.d1 (G.d f126) (G.d f127) f132 (G.d f36)
  have f147 : G.Pos b e (G.R (G.R a)) := G.gpq he.d1 (G.d f129) (G.d f10) he.d2 hab.t2
  have f148 : G.Pos b e (G.R c) := G.gpp he.d2 (G.c f130) f147 (G.d f74) (G.d f129)
  have f149 : G.Pos b e (G.R (G.R e)) := G.gpq he.d1 (G.d f126) (G.d f127) f148 (G.d f36)
  have f150 : G.Pos b e (G.R (G.R c)) := G.gpq he.d1 (G.d f77) (G.d f78) f148 (G.d f36)
  have f151 : G.Pos b e a := G.gpq he.d1 (G.d hab.o1) (G.c hab.t1) f70 (G.c hab.o2)
  have f152 : G.Pos (G.R (G.R c)) (G.R (G.R d)) (G.R d) := G.rotP rfl rfl rfl f62
  have f153 : G.Pos (G.R d) (G.R (G.R e)) (G.R e) := G.rotP rfl rfl rfl vde1
  have f154 : G.Pos c (G.R d) e := G.gpq tcd.t1 hs tce.t0 vcd1 tcd.t0
  have f155 : G.Pos (G.R d) (G.R e) e := G.rotP rfl rfl (G.cube e).symm vde2
  have f156 : G.Pos (G.R d) (G.R (G.R e)) e := G.gpp f153 (G.c f154) (G.c f95) f155 f97
  have f157 : G.Pos (G.R b) (G.R d) e := G.gpp f54 (G.c f68) f55 (G.d f71) (G.d f1)
  have f158 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl hd.d3
  have f159 : G.Pos (G.R (G.R a)) G.O (G.R d) := G.gpp (G.d f9) (G.c f52) (G.d f4) (G.d f158) (G.d f2)
  have f160 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R d) := G.gpp (G.c f23) (G.c f52) (G.c f6) f159 (G.d f4)
  have f161 : G.Pos G.O (G.R d) (G.R (G.R b)) := G.gpq (G.d f54) f23 f3 (G.c f159) f4
  have f162 : G.Pos (G.R (G.R b)) (G.R (G.R c)) (G.R d) := G.gpp f39 (G.c f160) f42 (G.d f161) (G.d f23)
  have f163 : G.Pos (G.R b) (G.R d) c := G.gpp f54 (G.c f79) f55 (G.d f81) (G.d f1)
  have f164 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f24 (G.c f160) (G.c f22) (G.d f53) (G.d f6)
  have f165 : G.Pos G.O (G.R d) (G.R (G.R d)) := G.rotP G.RO.symm rfl rfl nd
  have f166 : G.Pos (G.R d) G.O c := G.gpq (G.c f165) (G.c vcd1) (G.c f92) (G.d nd) f96
  have f167 : G.Pos c (G.R d) a := G.gpq (G.d f163) (G.d f118) (G.c f120) (G.d f166) (G.c f81)
  have f168 : G.Pos (G.R b) (G.R d) a := G.gpq f52 (G.d f24) (G.d f33) f53 f6
  have f169 : G.Pos (G.R d) (G.R (G.R b)) c := G.gpp (G.d f164) (G.c f163) (G.c f53) (G.c f167) (G.c f168)
  have f170 : G.Pos (G.R d) (G.R (G.R c)) (G.R b) := G.gpq (G.d f162) (G.c f163) (G.c f53) (G.d f98) f169
  have f171 : G.Pos (G.R d) (G.R (G.R d)) e := G.rotP rfl rfl (G.cube e).symm tde.t2
  have f172 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f52
  have f173 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f53
  have f174 : G.Pos (G.R (G.R b)) (G.R (G.R d)) G.O := G.gpq f172 (G.c f25) (G.c f21) f173 f19
  have f175 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R a)) := G.gpq f172 (G.d f23) (G.c f22) f174 (G.c f21)
  have f176 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R d) := G.gpp f174 (G.c f160) f175 (G.d f161) (G.d f23)
  have f177 : G.Pos (G.R d) (G.R (G.R d)) (G.R b) := G.gpq (G.d f176) (G.c f163) (G.c f53) (G.c f92) f169
  have f178 : G.Pos (G.R d) (G.R (G.R c)) e := G.gpp (G.d f152) (G.c f157) f170 f171 f177
  have f179 : G.Pos (G.R d) (G.R (G.R c)) (G.R (G.R e)) := G.gpp (G.d f152) f156 f178 f93 f171
  have f180 : G.Pos (G.R a) (G.R d) a := G.gpq (G.d f55) f13 f14 f158 f2
  have f181 : G.Pos (G.R (G.R a)) a (G.R d) := G.gpp (G.c f13) (G.c f52) f33 (G.d f158) (G.d f2)
  have f182 : G.Pos a (G.R d) (G.R (G.R c)) := G.gpq (G.d f180) (G.d f17) f31 (G.c f181) (G.d f13)
  have f183 : G.Pos (G.R a) (G.R d) b := G.gpq (G.d f55) (G.d hab.t1) (G.c hab.t2) f180 f14
  have f184 : G.Pos (G.R a) (G.R d) d := G.gpq (G.d f55) (G.d hd.d3) f46 f180 f14
  have f185 : G.Pos (G.R d) (G.R (G.R c)) (G.R a) := G.gpp (G.c f144) (G.c f55) f170 (G.c f184) (G.c f56)
  have f186 : G.Pos (G.R b) (G.R d) b := G.gpp f54 (G.d hab.t2) f55 (G.d nb) (G.d f1)
  have f187 : G.Pos (G.R (G.R b)) b (G.R d) := G.gpq f19 (G.d f53) f164 (G.c f27) f24
  have f188 : G.Pos b (G.R d) a := G.gpq (G.d f186) (G.d f19) f59 (G.c f187) (G.d f27)
  have f189 : G.Pos (G.R d) (G.R (G.R c)) b := G.gpp (G.c f182) (G.c f183) f185 (G.c f188) (G.c f180)
  have f190 : G.Pos (G.R (G.R c)) b (G.R (G.R e)) := G.gpp (G.d f84) (G.c f179) (G.c f189) f90 f98
  have f191 : G.Pos a b (G.R (G.R e)) := G.gpp (G.c hab.o1) (G.c f106) (G.c f19) f107 (G.d f21)
  have f192 : G.Pos a b (G.R (G.R c)) := G.gpp (G.c hab.o1) (G.c f18) (G.c f19) f30 (G.d f21)
  have f193 : G.Pos (G.R a) (G.R c) c := G.gpq (G.d f8) (G.d hc.d3) f79 f16 f14
  have f194 : G.Pos (G.R a) (G.R (G.R c)) c := G.gpq (G.d f73) (G.d hc.d3) f193 (G.c f31) f16
  have f195 : G.Pos c (G.R a) d := G.gpp (G.d f193) (G.c f86) (G.d f194) tcd.t0 (G.d f87)
  have f196 : G.Pos (G.R b) (G.R (G.R b)) c := G.gpp (G.c f3) (G.c f79) f20 (G.d f81) (G.d f1)
  have f197 : G.Pos b c (G.R (G.R b)) := G.gpp f80 (G.d f19) f119 (G.d f25) (G.d hab.o1)
  have f198 : G.Pos (G.R (G.R b)) a c := G.gpp f19 (G.c f196) f24 (G.d f197) (G.c f27)
  have f199 : G.Pos a c (G.R (G.R c)) := G.gpp (G.c f118) (G.c f18) (G.c f198) f30 (G.d f21)
  have f200 : G.Pos c d a := G.gpq f195 (G.c f199) (G.c hc.d3) (G.c f86) (G.d f194)
  have f201 : G.Pos c e a := G.gpq hs (G.c f199) f200 f101 (G.c f86)
  have f202 : G.Pos a c (G.R (G.R e)) := G.gpp (G.c f118) (G.c f106) (G.c f198) f107 (G.d f21)
  have f203 : G.Pos (G.R b) (G.R (G.R b)) d := G.gpp (G.c f3) (G.c f46) f20 (G.d f48) (G.d f1)
  have f204 : G.Pos b d (G.R (G.R b)) := G.gpp f47 (G.d f19) f58 (G.d f25) (G.d hab.o1)
  have f205 : G.Pos (G.R (G.R b)) a d := G.gpp f19 (G.c f203) f24 (G.d f204) (G.c f27)
  have f206 : G.Pos a d (G.R (G.R c)) := G.gpp (G.c f57) (G.c f18) (G.c f205) f30 (G.d f21)
  have f207 : G.Pos d e a := G.gpq f136 (G.c f206) f63 f143 (G.d f50)
  have f208 : G.Pos d (G.R (G.R e)) (G.R (G.R c)) := G.gpq (G.c f112) (G.c f138) (G.d f50) (G.c f139) (G.c f140)
  have f209 : G.Pos a d (G.R (G.R e)) := G.gpp (G.c f57) (G.c f106) (G.c f205) f107 (G.d f21)
  have f210 : G.Pos (G.R (G.R c)) e (G.R (G.R e)) := G.rotP rfl (G.cube e).symm rfl f110
  have f211 : G.Pos G.O a e := G.gpp hab.o1 (G.c f67) na (G.d f70) hab.o2
  have f212 : G.Pos (G.R b) (G.R (G.R b)) e := G.gpp (G.c f3) (G.c f68) f20 (G.d f71) (G.d f1)
  have f213 : G.Pos b e (G.R (G.R b)) := G.gpp f70 (G.d f19) f151 (G.d f25) (G.d hab.o1)
  have f214 : G.Pos (G.R (G.R b)) a e := G.gpp f19 (G.c f212) f24 (G.d f213) (G.c f27)
  have f215 : G.Pos a e (G.R (G.R e)) := G.gpp (G.c f211) (G.c f106) (G.c f214) f107 (G.d f21)
  have f216 : G.Pos a e (G.R (G.R c)) := G.gpp (G.c f211) (G.c f18) (G.c f214) f30 (G.d f21)
  have f217 : G.Pos (G.R (G.R c)) a (G.R (G.R e)) := G.gpp (G.d f199) (G.c f179) (G.d f182) f90 f98
  exact ⟨(G.d f88), (G.d f102), f128, f84, f119, (G.d f145), f146, f133, f58, f149, f150, f151, (G.c f190), (G.c f191), (G.c f192), hs, f94, (G.c f86), f200, vce2, f101, f201, (G.c f90), (G.c f202), (G.c f199), vde2, f143, f207, f208, (G.c f209), (G.c f206), (G.c f210), (G.c f215), (G.c f216), (G.d f217)⟩

/-- Three nested orbits in one cap. Heptagon: b0, c0, e0, e2, d2, c2, a0. -/
theorem heightMD (G : Geo Pt) {a b c d e : Pt}
    (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b))
    (nc : G.Pos G.O c (G.R c))
    (nd : G.Pos G.O d (G.R d))
    (hab : Hx G a b)
    (hc : Dcap G a b c)
    (hd : Dcap G a b d)
    (he : Dcap G a b e)
    (tcd : Tri G c d)
    (tde : Tri G d e)
    (tce : Tri G c e)
    (vcd1 : G.Pos c (G.R d) d)
    (vcd2 : G.Pos c d (G.R (G.R d)))
    (vce1 : G.Pos c (G.R e) e)
    (vce2 : G.Pos c e (G.R (G.R e)))
    (vde1 : G.Pos d (G.R e) e)
    (vde2 : G.Pos d e (G.R (G.R e)))
    (hs : G.Pos c e d) :
    Hept G b c e (G.R (G.R e)) (G.R (G.R d)) (G.R (G.R c)) a := by
  have f0 : G.Pos (G.R b) (G.R (G.R a)) (G.R c) := G.rotP rfl rfl rfl hc.d1
  have f1 : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl hab.o1
  have f2 : G.Pos (G.R a) (G.R b) (G.R (G.R a)) := G.rotP rfl rfl rfl hab.t1
  have f3 : G.Pos G.O (G.R b) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl nb
  have f4 : G.Pos G.O (G.R b) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl hab.o2
  have f5 : G.Pos (G.R b) (G.R c) (G.R (G.R b)) := G.rotP rfl rfl rfl hc.d2
  have f6 : G.Pos (G.R b) (G.R (G.R a)) (G.R (G.R b)) := G.rotP rfl rfl rfl hab.t2
  have f7 : G.Pos (G.R b) (G.R c) G.O := G.gpq f0 (G.c f3) (G.c f4) f5 f6
  have f8 : G.Pos (G.R b) (G.R c) (G.R a) := G.gpq f0 (G.d f1) (G.c f2) f7 (G.c f4)
  have f9 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl na
  have f10 : G.Pos (G.R a) (G.R (G.R a)) b := G.gpq f2 (G.d hab.o2) (G.c hab.t2) (G.c f9) (G.c f1)
  have f11 : G.Pos (G.R a) G.O c := G.gpp (G.d na) (G.c hc.d1) (G.d hab.o2) (G.d hc.d3) (G.d hab.t1)
  have f12 : G.Pos (G.R a) (G.R (G.R a)) c := G.gpp (G.c f9) (G.c hc.d1) f10 f11 (G.d hab.o2)
  have f13 : G.Pos (G.R a) (G.R (G.R a)) a := G.gpp (G.c f9) (G.d hc.d3) f12 (G.d na) f11
  have f14 : G.Pos (G.R a) (G.R b) a := G.gpp (G.c f1) (G.d hab.t1) (G.c hab.t2) (G.d na) (G.d hab.o2)
  have f15 : G.Pos (G.R a) (G.R c) (G.R (G.R a)) := G.rotP rfl rfl rfl hc.d3
  have f16 : G.Pos (G.R a) (G.R c) a := G.gpq (G.d f8) f13 f14 f15 f2
  have f17 : G.Pos (G.R (G.R a)) (G.R (G.R c)) a := G.rotP rfl rfl (G.cube a).symm f15
  have f18 : G.Pos (G.R (G.R b)) a (G.R (G.R c)) := G.rotP rfl (G.cube a).symm rfl f0
  have f19 : G.Pos (G.R (G.R b)) a b := G.rotP rfl (G.cube a).symm (G.cube b).symm f6
  have f20 : G.Pos (G.R b) (G.R (G.R b)) (G.R a) := G.gpq f6 (G.d f1) (G.c f2) (G.c f3) (G.c f4)
  have f21 : G.Pos G.O (G.R (G.R b)) a := G.rotP G.RO.symm rfl (G.cube a).symm f4
  have f22 : G.Pos (G.R (G.R a)) (G.R (G.R b)) a := G.rotP rfl rfl (G.cube a).symm f2
  have f23 : G.Pos G.O (G.R (G.R a)) (G.R (G.R b)) := G.rotP G.RO.symm rfl rfl f1
  have f24 : G.Pos (G.R (G.R b)) a (G.R b) := G.gpp (G.c f21) (G.d f6) (G.c f22) (G.d f3) (G.d f23)
  have f25 : G.Pos G.O (G.R (G.R b)) b := G.rotP G.RO.symm rfl (G.cube b).symm f3
  have f26 : G.Pos b (G.R a) (G.R (G.R b)) := G.gpp (G.c hab.o2) (G.d f19) (G.c hab.t1) (G.d f25) (G.d hab.o1)
  have f27 : G.Pos (G.R b) (G.R (G.R b)) b := G.gpp (G.c f3) (G.d hab.t2) f20 (G.d nb) (G.d f1)
  have f28 : G.Pos (G.R (G.R b)) a (G.R a) := G.gpp f19 (G.c f20) f24 (G.d f26) (G.c f27)
  have f29 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm f9
  have f30 : G.Pos a G.O (G.R (G.R c)) := G.gpp (G.d f29) (G.c f18) (G.d f21) (G.d f17) (G.d f22)
  have f31 : G.Pos a (G.R a) (G.R (G.R c)) := G.gpp (G.c na) (G.c f18) (G.c f28) f30 (G.d f21)
  have f32 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R a) := G.gpp (G.c f23) (G.d f2) (G.c f6) (G.d f9) (G.d f4)
  have f33 : G.Pos (G.R (G.R a)) a (G.R b) := G.gpq f22 (G.d f2) (G.c f6) (G.c f13) f32
  have f34 : G.Pos (G.R (G.R a)) a (G.R c) := G.gpp (G.c f13) (G.c f0) f33 (G.d f15) (G.d f2)
  have f35 : G.Pos a (G.R c) (G.R (G.R c)) := G.gpq (G.d f16) (G.d f17) f31 (G.c f34) (G.d f13)
  have f36 : G.Pos (G.R a) (G.R c) b := G.gpq (G.d f8) (G.d hab.t1) (G.c hab.t2) f16 f14
  have f37 : G.Pos (G.R c) (G.R (G.R c)) e := G.rotP rfl rfl (G.cube e).symm tce.t2
  have f38 : G.Pos (G.R (G.R b)) (G.R (G.R c)) b := G.rotP rfl rfl (G.cube b).symm f5
  have f39 : G.Pos (G.R (G.R b)) (G.R (G.R c)) G.O := G.gpq f18 (G.c f25) (G.c f21) f38 f19
  have f40 : G.Pos (G.R (G.R a)) G.O (G.R c) := G.gpp (G.d f9) (G.c f0) (G.d f4) (G.d f15) (G.d f2)
  have f41 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R c) := G.gpp (G.c f23) (G.c f0) (G.c f6) f40 (G.d f4)
  have f42 : G.Pos (G.R (G.R b)) (G.R (G.R c)) (G.R (G.R a)) := G.gpq f18 (G.d f23) (G.c f22) f39 (G.c f21)
  have f43 : G.Pos G.O (G.R c) (G.R (G.R b)) := G.gpq (G.d f7) f23 f3 (G.c f40) f4
  have f44 : G.Pos (G.R (G.R b)) (G.R (G.R c)) (G.R c) := G.gpp f39 (G.c f41) f42 (G.d f43) (G.d f23)
  have f45 : G.Pos (G.R a) G.O d := G.gpp (G.d na) (G.c hd.d1) (G.d hab.o2) (G.d hd.d3) (G.d hab.t1)
  have f46 : G.Pos (G.R a) (G.R b) d := G.gpp (G.c f1) (G.c hd.d1) (G.c hab.t2) f45 (G.d hab.o2)
  have f47 : G.Pos b d G.O := G.gpq hd.d1 (G.c nb) (G.c hab.o2) hd.d2 hab.t2
  have f48 : G.Pos G.O d (G.R b) := G.gpq (G.d f47) f1 nb (G.c f45) hab.o2
  have f49 : G.Pos (G.R b) (G.R c) d := G.gpp f7 (G.c f46) f8 (G.d f48) (G.d f1)
  have f50 : G.Pos (G.R c) (G.R (G.R c)) d := G.rotP rfl rfl (G.cube d).symm tcd.t2
  have f51 : G.Pos (G.R (G.R b)) a (G.R c) := G.gpp f24 (G.c f41) (G.c f22) (G.d f5) (G.d f6)
  have f52 : G.Pos (G.R b) (G.R (G.R a)) (G.R d) := G.rotP rfl rfl rfl hd.d1
  have f53 : G.Pos (G.R b) (G.R d) (G.R (G.R b)) := G.rotP rfl rfl rfl hd.d2
  have f54 : G.Pos (G.R b) (G.R d) G.O := G.gpq f52 (G.c f3) (G.c f4) f53 f6
  have f55 : G.Pos (G.R b) (G.R d) (G.R a) := G.gpq f52 (G.d f1) (G.c f2) f54 (G.c f4)
  have f56 : G.Pos (G.R b) (G.R d) d := G.gpp f54 (G.c f46) f55 (G.d f48) (G.d f1)
  have f57 : G.Pos G.O a d := G.gpp hab.o1 (G.c f45) na (G.d f47) hab.o2
  have f58 : G.Pos b d a := G.gpq hd.d1 (G.d hab.o1) (G.c hab.t1) f47 (G.c hab.o2)
  have f59 : G.Pos b (G.R b) a := G.gpq hab.t2 (G.d hab.o1) (G.c hab.t1) (G.c nb) (G.c hab.o2)
  have f60 : G.Pos a d (G.R b) := G.gpq (G.d f58) (G.d f14) (G.d f59) hd.d3 hab.t1
  have f61 : G.Pos d (G.R d) a := G.gpq (G.d f56) (G.d f57) (G.c f60) (G.c nd) (G.c f48)
  have f62 : G.Pos (G.R c) (G.R d) d := G.rotP rfl rfl (G.cube d).symm vcd2
  have f63 : G.Pos d (G.R c) a := G.gpq (G.d f49) f61 (G.c f60) (G.d f62) (G.d f56)
  have f64 : G.Pos (G.R b) (G.R c) a := G.gpq f0 (G.d f24) (G.d f33) f5 f6
  have f65 : G.Pos (G.R c) (G.R (G.R b)) d := G.gpp (G.d f51) (G.c f49) (G.c f5) (G.c f63) (G.c f64)
  have f66 : G.Pos (G.R c) (G.R (G.R c)) (G.R b) := G.gpq (G.d f44) (G.c f49) (G.c f5) f50 f65
  have f67 : G.Pos (G.R a) G.O e := G.gpp (G.d na) (G.c he.d1) (G.d hab.o2) (G.d he.d3) (G.d hab.t1)
  have f68 : G.Pos (G.R a) (G.R b) e := G.gpp (G.c f1) (G.c he.d1) (G.c hab.t2) f67 (G.d hab.o2)
  have f69 : G.Pos (G.R a) (G.R c) e := G.gpq (G.d f8) (G.d he.d3) f68 f16 f14
  have f70 : G.Pos b e G.O := G.gpq he.d1 (G.c nb) (G.c hab.o2) he.d2 hab.t2
  have f71 : G.Pos G.O e (G.R b) := G.gpq (G.d f70) f1 nb (G.c f67) hab.o2
  have f72 : G.Pos (G.R b) (G.R c) e := G.gpp f7 (G.c f68) f8 (G.d f71) (G.d f1)
  have f73 : G.Pos (G.R c) (G.R (G.R c)) (G.R a) := G.gpp f37 (G.c f8) f66 (G.c f69) (G.c f72)
  have f74 : G.Pos (G.R b) (G.R c) b := G.gpp f7 (G.d hab.t2) f8 (G.d nb) (G.d f1)
  have f75 : G.Pos (G.R (G.R b)) b (G.R c) := G.gpq f19 (G.d f5) f51 (G.c f27) f24
  have f76 : G.Pos b (G.R c) a := G.gpq (G.d f74) (G.d f19) f59 (G.c f75) (G.d f27)
  have f77 : G.Pos (G.R c) (G.R (G.R c)) b := G.gpp (G.c f35) (G.c f36) f73 (G.c f76) (G.c f16)
  have f78 : G.Pos (G.R a) (G.R (G.R c)) b := G.gpq (G.d f73) (G.d hab.t1) f36 (G.c f31) f16
  have f79 : G.Pos (G.R a) (G.R b) c := G.gpp (G.c f1) (G.c hc.d1) (G.c hab.t2) f11 (G.d hab.o2)
  have f80 : G.Pos b c G.O := G.gpq hc.d1 (G.c nb) (G.c hab.o2) hc.d2 hab.t2
  have f81 : G.Pos G.O c (G.R b) := G.gpq (G.d f80) f1 nb (G.c f11) hab.o2
  have f82 : G.Pos (G.R b) (G.R c) c := G.gpp f7 (G.c f79) f8 (G.d f81) (G.d f1)
  have f83 : G.Pos c (G.R c) b := G.gpq (G.d f82) (G.c f80) (G.c hc.d2) (G.c nc) (G.c f81)
  have f84 : G.Pos b c (G.R (G.R c)) := G.gpq hc.d1 (G.d f77) (G.d f78) (G.d f83) (G.d f36)
  have f85 : G.Pos (G.R c) (G.R (G.R c)) (G.R (G.R e)) := G.rotP rfl rfl rfl tce.t1
  have f86 : G.Pos (G.R (G.R c)) c e := G.rotP rfl (G.cube c).symm (G.cube e).symm f85
  have f87 : G.Pos (G.R c) (G.R (G.R c)) c := G.gpp f50 (G.c f82) f66 (G.c tcd.t0) (G.c f49)
  have f88 : G.Pos c e b := G.gpq tce.t0 (G.c f84) f83 (G.c f86) (G.d f87)
  have f89 : G.Pos (G.R a) (G.R e) (G.R (G.R a)) := G.rotP rfl rfl rfl he.d3
  have f90 : G.Pos (G.R (G.R a)) (G.R (G.R e)) a := G.rotP rfl rfl (G.cube a).symm f89
  have f91 : G.Pos (G.R b) (G.R (G.R a)) (G.R e) := G.rotP rfl rfl rfl he.d1
  have f92 : G.Pos (G.R (G.R b)) a (G.R (G.R e)) := G.rotP rfl (G.cube a).symm rfl f91
  have f93 : G.Pos a G.O (G.R (G.R e)) := G.gpp (G.d f29) (G.c f92) (G.d f21) (G.d f90) (G.d f22)
  have f94 : G.Pos a (G.R a) (G.R (G.R e)) := G.gpp (G.c na) (G.c f92) (G.c f28) f93 (G.d f21)
  have f95 : G.Pos a (G.R c) (G.R (G.R e)) := G.gpq (G.d f16) (G.d f90) f94 (G.c f34) (G.d f13)
  have f96 : G.Pos (G.R c) (G.R e) (G.R d) := G.rotP rfl rfl rfl hs
  have f97 : G.Pos (G.R c) (G.R (G.R c)) (G.R d) := G.rotP rfl rfl rfl tcd.t0
  have f98 : G.Pos (G.R c) (G.R (G.R e)) (G.R e) := G.rotP rfl rfl rfl vce1
  have f99 : G.Pos (G.R c) (G.R (G.R c)) (G.R e) := G.rotP rfl rfl rfl tce.t0
  have f100 : G.Pos (G.R c) (G.R (G.R e)) (G.R d) := G.gpq f85 f96 f97 f98 f99
  have f101 : G.Pos (G.R c) (G.R (G.R e)) d := G.gpq f85 f62 f50 f100 f97
  have f102 : G.Pos (G.R b) (G.R e) (G.R (G.R b)) := G.rotP rfl rfl rfl he.d2
  have f103 : G.Pos (G.R (G.R b)) (G.R (G.R e)) b := G.rotP rfl rfl (G.cube b).symm f102
  have f104 : G.Pos (G.R (G.R b)) (G.R (G.R e)) G.O := G.gpq f92 (G.c f25) (G.c f21) f103 f19
  have f105 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R (G.R a)) := G.gpq f92 (G.d f23) (G.c f22) f104 (G.c f21)
  have f106 : G.Pos (G.R (G.R b)) (G.R (G.R e)) (G.R c) := G.gpp f104 (G.c f41) f105 (G.d f43) (G.d f23)
  have f107 : G.Pos G.O a c := G.gpp hab.o1 (G.c f11) na (G.d f80) hab.o2
  have f108 : G.Pos b c a := G.gpq hc.d1 (G.d hab.o1) (G.c hab.t1) f80 (G.c hab.o2)
  have f109 : G.Pos a c (G.R b) := G.gpq (G.d f108) (G.d f14) (G.d f59) hc.d3 hab.t1
  have f110 : G.Pos c (G.R c) a := G.gpq (G.d f82) (G.d f107) (G.c f109) (G.c nc) (G.c f81)
  have f111 : G.Pos (G.R c) (G.R (G.R b)) c := G.gpp (G.d f51) (G.c f82) (G.c f5) (G.c f110) (G.c f64)
  have f112 : G.Pos (G.R c) (G.R (G.R e)) (G.R b) := G.gpq (G.d f106) (G.c f82) (G.c f5) (G.c tce.t2) f111
  have f113 : G.Pos (G.R a) (G.R c) d := G.gpq (G.d f8) (G.d hd.d3) f46 f16 f14
  have f114 : G.Pos (G.R c) (G.R (G.R e)) (G.R a) := G.gpp f101 (G.c f8) f112 (G.c f113) (G.c f49)
  have f115 : G.Pos (G.R c) (G.R (G.R e)) b := G.gpp (G.c f95) (G.c f36) f114 (G.c f76) (G.c f16)
  have f116 : G.Pos (G.R a) (G.R (G.R e)) b := G.gpq (G.d f114) (G.d hab.t1) f36 (G.c f94) f16
  have f117 : G.Pos b c (G.R (G.R e)) := G.gpq hc.d1 (G.d f115) (G.d f116) (G.d f83) (G.d f36)
  have f118 : G.Pos (G.R a) (G.R d) (G.R (G.R a)) := G.rotP rfl rfl rfl hd.d3
  have f119 : G.Pos (G.R (G.R a)) (G.R (G.R d)) a := G.rotP rfl rfl (G.cube a).symm f118
  have f120 : G.Pos (G.R (G.R b)) a (G.R (G.R d)) := G.rotP rfl (G.cube a).symm rfl f52
  have f121 : G.Pos a G.O (G.R (G.R d)) := G.gpp (G.d f29) (G.c f120) (G.d f21) (G.d f119) (G.d f22)
  have f122 : G.Pos a (G.R a) (G.R (G.R d)) := G.gpp (G.c na) (G.c f120) (G.c f28) f121 (G.d f21)
  have f123 : G.Pos a (G.R c) (G.R (G.R d)) := G.gpq (G.d f16) (G.d f119) f122 (G.c f34) (G.d f13)
  have f124 : G.Pos (G.R c) (G.R (G.R c)) (G.R (G.R d)) := G.rotP rfl rfl rfl tcd.t1
  have f125 : G.Pos (G.R c) (G.R (G.R d)) (G.R d) := G.rotP rfl rfl rfl vcd1
  have f126 : G.Pos (G.R c) (G.R (G.R d)) d := G.gpq f124 f62 f50 f125 f97
  have f127 : G.Pos (G.R (G.R b)) (G.R (G.R d)) b := G.rotP rfl rfl (G.cube b).symm f53
  have f128 : G.Pos (G.R (G.R b)) (G.R (G.R d)) G.O := G.gpq f120 (G.c f25) (G.c f21) f127 f19
  have f129 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R (G.R a)) := G.gpq f120 (G.d f23) (G.c f22) f128 (G.c f21)
  have f130 : G.Pos (G.R (G.R b)) (G.R (G.R d)) (G.R c) := G.gpp f128 (G.c f41) f129 (G.d f43) (G.d f23)
  have f131 : G.Pos (G.R c) (G.R (G.R d)) (G.R b) := G.gpq (G.d f130) (G.c f82) (G.c f5) (G.c tcd.t2) f111
  have f132 : G.Pos (G.R c) (G.R (G.R d)) (G.R a) := G.gpp f126 (G.c f8) f131 (G.c f113) (G.c f49)
  have f133 : G.Pos (G.R c) (G.R (G.R d)) b := G.gpp (G.c f123) (G.c f36) f132 (G.c f76) (G.c f16)
  have f134 : G.Pos (G.R a) (G.R (G.R d)) b := G.gpq (G.d f132) (G.d hab.t1) f36 (G.c f122) f16
  have f135 : G.Pos b c (G.R (G.R d)) := G.gpq hc.d1 (G.d f133) (G.d f134) (G.d f83) (G.d f36)
  have f136 : G.Pos (G.R b) (G.R (G.R a)) b := G.gpp (G.c f4) (G.d hab.t2) (G.c f2) (G.d nb) (G.d f1)
  have f137 : G.Pos (G.R (G.R a)) b (G.R c) := G.gpp (G.c f10) (G.c f0) (G.c f136) (G.d f15) (G.d f2)
  have f138 : G.Pos b e (G.R (G.R a)) := G.gpq he.d1 (G.d f136) (G.d f10) he.d2 hab.t2
  have f139 : G.Pos b e (G.R c) := G.gpp he.d2 (G.c f137) f138 (G.d f74) (G.d f136)
  have f140 : G.Pos b e (G.R (G.R e)) := G.gpq he.d1 (G.d f115) (G.d f116) f139 (G.d f36)
  have f141 : G.Pos b e (G.R (G.R d)) := G.gpq he.d1 (G.d f133) (G.d f134) f139 (G.d f36)
  have f142 : G.Pos b e (G.R (G.R c)) := G.gpq he.d1 (G.d f77) (G.d f78) f139 (G.d f36)
  have f143 : G.Pos b e a := G.gpq he.d1 (G.d hab.o1) (G.c hab.t1) f70 (G.c hab.o2)
  have f144 : G.Pos b d (G.R (G.R a)) := G.gpq hd.d1 (G.d f136) (G.d f10) hd.d2 hab.t2
  have f145 : G.Pos b d (G.R c) := G.gpp hd.d2 (G.c f137) f144 (G.d f74) (G.d f136)
  have f146 : G.Pos b d (G.R (G.R d)) := G.gpq hd.d1 (G.d f133) (G.d f134) f145 (G.d f36)
  have f147 : G.Pos (G.R d) (G.R (G.R d)) (G.R e) := G.rotP rfl rfl rfl tde.t0
  have f148 : G.Pos (G.R (G.R d)) d (G.R (G.R e)) := G.rotP rfl (G.cube d).symm rfl f147
  have f149 : G.Pos (G.R d) (G.R (G.R d)) (G.R (G.R e)) := G.rotP rfl rfl rfl tde.t1
  have f150 : G.Pos (G.R d) (G.R (G.R d)) e := G.rotP rfl rfl (G.cube e).symm tde.t2
  have f151 : G.Pos c (G.R d) (G.R (G.R d)) := G.gpq tcd.t1 vcd2 tcd.t2 vcd1 tcd.t0
  have f152 : G.Pos (G.R c) (G.R e) e := G.rotP rfl rfl (G.cube e).symm vce2
  have f153 : G.Pos c (G.R e) d := G.gpq tce.t1 hs tcd.t0 vce1 tce.t0
  have f154 : G.Pos (G.R e) d (G.R c) := G.gpq (G.c vde1) (G.d tce.t1) (G.c f152) (G.c f153) (G.c vce1)
  have f155 : G.Pos d (G.R e) (G.R (G.R e)) := G.gpq tde.t1 vde2 tde.t2 vde1 tde.t0
  have f156 : G.Pos d (G.R e) (G.R (G.R d)) := G.gpq (G.c f154) (G.c f148) (G.d f126) f155 (G.d f101)
  have f157 : G.Pos d e (G.R (G.R d)) := G.gpq vde1 (G.c f148) f156 vde2 f155
  have f158 : G.Pos c e (G.R (G.R d)) := G.gpq tce.t0 vcd2 tcd.t2 hs tcd.t0
  have f159 : G.Pos (G.R (G.R d)) d (G.R d) := G.gpq (G.d vcd2) (G.c f150) (G.d f151) (G.d f157) (G.d f158)
  have f160 : G.Pos (G.R (G.R d)) (G.R (G.R e)) (G.R c) := G.gpq f148 (G.c f125) (G.c f126) (G.c f149) f159
  have f161 : G.Pos (G.R (G.R d)) b (G.R (G.R e)) := G.gpp (G.d f146) f160 (G.c f133) f148 (G.c f126)
  have f162 : G.Pos (G.R (G.R c)) (G.R (G.R e)) (G.R (G.R d)) := G.rotP rfl rfl rfl f96
  have f163 : G.Pos (G.R (G.R c)) c (G.R (G.R d)) := G.rotP rfl (G.cube c).symm rfl f97
  have f164 : G.Pos (G.R (G.R c)) b (G.R (G.R d)) := G.gpp (G.d f84) (G.c f124) (G.c f77) f163 (G.c f87)
  have f165 : G.Pos (G.R (G.R c)) c (G.R (G.R e)) := G.rotP rfl (G.cube c).symm rfl f99
  have f166 : G.Pos (G.R (G.R c)) b (G.R (G.R e)) := G.gpp (G.d f84) f162 f164 f165 f163
  have f167 : G.Pos a b (G.R (G.R e)) := G.gpp (G.c hab.o1) (G.c f92) (G.c f19) f93 (G.d f21)
  have f168 : G.Pos a b (G.R (G.R d)) := G.gpp (G.c hab.o1) (G.c f120) (G.c f19) f121 (G.d f21)
  have f169 : G.Pos a b (G.R (G.R c)) := G.gpp (G.c hab.o1) (G.c f18) (G.c f19) f30 (G.d f21)
  have f170 : G.Pos (G.R d) (G.R e) e := G.rotP rfl rfl (G.cube e).symm vde2
  have f171 : G.Pos (G.R d) (G.R (G.R e)) (G.R e) := G.rotP rfl rfl rfl vde1
  have f172 : G.Pos c (G.R e) (G.R (G.R e)) := G.gpq tce.t1 vce2 tce.t2 vce1 tce.t0
  have f173 : G.Pos (G.R (G.R e)) c (G.R d) := G.gpp (G.d f172) (G.c f100) (G.d tce.t2) (G.c f171) (G.c f98)
  have f174 : G.Pos (G.R d) (G.R e) c := G.gpq f171 (G.c vcd1) (G.d f173) (G.c tde.t1) (G.c tde.t2)
  have f175 : G.Pos (G.R d) e c := G.gpq f170 (G.c vcd1) f174 (G.c tde.t0) (G.c tde.t1)
  have f176 : G.Pos (G.R b) (G.R (G.R b)) c := G.gpp (G.c f3) (G.c f79) f20 (G.d f81) (G.d f1)
  have f177 : G.Pos b c (G.R (G.R b)) := G.gpp f80 (G.d f19) f108 (G.d f25) (G.d hab.o1)
  have f178 : G.Pos (G.R (G.R b)) a c := G.gpp f19 (G.c f176) f24 (G.d f177) (G.c f27)
  have f179 : G.Pos a c (G.R (G.R c)) := G.gpp (G.c f107) (G.c f18) (G.c f178) f30 (G.d f21)
  have f180 : G.Pos (G.R b) (G.R d) c := G.gpp f54 (G.c f79) f55 (G.d f81) (G.d f1)
  have f181 : G.Pos (G.R (G.R a)) G.O (G.R d) := G.gpp (G.d f9) (G.c f52) (G.d f4) (G.d f118) (G.d f2)
  have f182 : G.Pos (G.R (G.R a)) (G.R (G.R b)) (G.R d) := G.gpp (G.c f23) (G.c f52) (G.c f6) f181 (G.d f4)
  have f183 : G.Pos (G.R (G.R b)) a (G.R d) := G.gpp f24 (G.c f182) (G.c f22) (G.d f53) (G.d f6)
  have f184 : G.Pos (G.R (G.R b)) b (G.R d) := G.gpq f19 (G.d f53) f183 (G.c f27) f24
  have f185 : G.Pos (G.R (G.R a)) b (G.R d) := G.gpp (G.c f10) (G.c f52) (G.c f136) (G.d f118) (G.d f2)
  have f186 : G.Pos b c (G.R (G.R a)) := G.gpq hc.d1 (G.d f136) (G.d f10) hc.d2 hab.t2
  have f187 : G.Pos (G.R b) (G.R d) b := G.gpp f54 (G.d hab.t2) f55 (G.d nb) (G.d f1)
  have f188 : G.Pos b c (G.R d) := G.gpp hc.d2 (G.c f185) f186 (G.d f187) (G.d f136)
  have f189 : G.Pos (G.R d) (G.R (G.R b)) c := G.gpp (G.d f184) (G.c f180) (G.c f53) (G.d f188) (G.c f187)
  have f190 : G.Pos c (G.R d) a := G.gpq (G.d f180) (G.d f178) (G.c f109) (G.d f189) (G.d f176)
  have f191 : G.Pos (G.R (G.R c)) c (G.R d) := G.rotP rfl (G.cube c).symm rfl f50
  have f192 : G.Pos c e a := G.gpq (G.d f175) (G.c f179) f190 (G.c f86) (G.c f191)
  have f193 : G.Pos (G.R (G.R c)) d (G.R (G.R d)) := G.rotP rfl (G.cube d).symm rfl f125
  have f194 : G.Pos (G.R (G.R d)) c (G.R (G.R e)) := G.gpq (G.d f163) f148 (G.d f162) (G.d vcd2) (G.d f193)
  have f195 : G.Pos a c (G.R (G.R e)) := G.gpp (G.c f107) (G.c f92) (G.c f178) f93 (G.d f21)
  have f196 : G.Pos a c (G.R (G.R d)) := G.gpp (G.c f107) (G.c f120) (G.c f178) f121 (G.d f21)
  have f197 : G.Pos (G.R (G.R d)) e (G.R (G.R e)) := G.rotP rfl (G.cube e).symm rfl f171
  have f198 : G.Pos (G.R (G.R c)) e (G.R (G.R e)) := G.rotP rfl (G.cube e).symm rfl f98
  have f199 : G.Pos G.O a e := G.gpp hab.o1 (G.c f67) na (G.d f70) hab.o2
  have f200 : G.Pos (G.R b) (G.R (G.R b)) e := G.gpp (G.c f3) (G.c f68) f20 (G.d f71) (G.d f1)
  have f201 : G.Pos b e (G.R (G.R b)) := G.gpp f70 (G.d f19) f143 (G.d f25) (G.d hab.o1)
  have f202 : G.Pos (G.R (G.R b)) a e := G.gpp f19 (G.c f200) f24 (G.d f201) (G.c f27)
  have f203 : G.Pos a e (G.R (G.R e)) := G.gpp (G.c f199) (G.c f92) (G.c f202) f93 (G.d f21)
  have f204 : G.Pos (G.R (G.R c)) e (G.R (G.R d)) := G.gpq f86 f162 f163 f198 f165
  have f205 : G.Pos a e (G.R (G.R d)) := G.gpp (G.c f199) (G.c f120) (G.c f202) f121 (G.d f21)
  have f206 : G.Pos a e (G.R (G.R c)) := G.gpp (G.c f199) (G.c f18) (G.c f202) f30 (G.d f21)
  have f207 : G.Pos (G.R b) (G.R (G.R b)) d := G.gpp (G.c f3) (G.c f46) f20 (G.d f48) (G.d f1)
  have f208 : G.Pos b d (G.R (G.R b)) := G.gpp f47 (G.d f19) f58 (G.d f25) (G.d hab.o1)
  have f209 : G.Pos (G.R (G.R b)) a d := G.gpp f19 (G.c f207) f24 (G.d f208) (G.c f27)
  have f210 : G.Pos a d (G.R (G.R d)) := G.gpp (G.c f57) (G.c f120) (G.c f209) f121 (G.d f21)
  have f211 : G.Pos (G.R (G.R d)) a (G.R (G.R e)) := G.gpp (G.d f210) f160 (G.d f123) f148 (G.c f126)
  have f212 : G.Pos (G.R (G.R c)) a (G.R (G.R d)) := G.gpp (G.d f179) (G.c f124) (G.d f35) f163 (G.c f87)
  have f213 : G.Pos (G.R (G.R c)) a (G.R (G.R e)) := G.gpp (G.d f179) f162 f212 f165 f163
  exact ⟨(G.d f88), f117, f135, f84, f108, f140, f141, f142, f143, (G.c f161), (G.c f166), (G.c f167), (G.c f164), (G.c f168), (G.c f169), vce2, f158, (G.c f86), f192, (G.c f194), (G.c f165), (G.c f195), (G.c f163), (G.c f196), (G.c f179), (G.c f197), (G.c f198), (G.c f203), (G.c f204), (G.c f205), (G.c f206), (G.c f162), (G.d f211), (G.d f213), (G.d f212)⟩

end ErdosSzekeres.CapOrbit
