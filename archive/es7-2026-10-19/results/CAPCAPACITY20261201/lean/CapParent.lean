import CapParentCalls

/-!
# Parent width seven without named hypotheses

`ParentCapFour` and `ParentThreeThree` are proved by the case trees; one orbit triangle contains at most seven pairwise
incomparable orbits.
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type} {G : HullGeo Pt} {a b : Pt}

/-- An orbit whose triangle contains a hull orbit is noncentral. -/
theorem Config.parent_npos (K : Config G a b) {y : Pt} (ia : G.In1 y a) : G.Pos G.O y (G.R y) := by
  apply G.npos
  intro e
  subst e
  have h1 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl K.na
  have h2 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm h1
  have hO : ¬ G.Pos G.O (G.R (G.R a)) G.O := fun k => G.not13 k
  have := G.half1 (p := G.R (G.R a)) (q := G.O) (x := G.O) (z := a) hO (by rw [G.RO]; exact hO)
    (by rw [G.RO, G.RO]; exact hO) ia
  exact this h2

theorem Config.cmpCD (K : Config G a b) {x z : Pt} (hx : InC G a b x) (hz : InD G a b z) :
    Prec G a b x z ∨ Prec G a b z x := by
  rcases K.trich (Or.inl hx) (Or.inr hz) (K.neCD hx hz) with k | k | k | k
  · exact ((K.opposite hx hz).2 k.2).elim
  · exact ((K.opposite hx hz).1 k.2).elim
  · exact Or.inl k
  · exact Or.inr k

/-- Two hull orbits, four incomparable orbits of one cap and an orbit containing all six force a convex heptagon. -/
theorem parentCapFour (G : HullGeo Pt) : ParentCapFour G := by
  intro a b c1 c2 c3 c4 y K h1 h2 h3 h4 p12 p23 p34 my ia ib i1 i2 i3 i4
  exact no_parent4 K h1 h2 h3 h4 p12 p23 p34 my (K.parent_npos ia) ia ib i1 i2 i3 i4

/-- Two hull orbits, three incomparable orbits in each cap and an orbit containing all eight force a convex heptagon. -/
theorem parentThreeThree (G : HullGeo Pt) : ParentThreeThree G := by
  intro a b c1 c2 c3 d1 d2 d3 y K hc1 hc2 hc3 hd1 hd2 hd3 pc12 pc23 pd12 pd23 my ia ib i1 i2 i3 j1 j2 j3
  have ny := K.parent_npos ia
  have Ec1 : Ext G a b c1 := Or.inl hc1
  have Ec2 : Ext G a b c2 := Or.inl hc2
  have Ec3 : Ext G a b c3 := Or.inl hc3
  have Ed1 : Ext G a b d1 := Or.inr hd1
  have Ed2 : Ext G a b d2 := Or.inr hd2
  have Ed3 : Ext G a b d3 := Or.inr hd3
  have tr : ∀ {x m z : Pt}, Ext G a b x → Ext G a b m → Ext G a b z → Prec G a b x m → Prec G a b m z →
      Prec G a b x z := fun hx hm hz p q => K.prec_trans hx hm hz p q
  have pc13 := tr Ec1 Ec2 Ec3 pc12 pc23
  have slot : ∀ {d : Pt}, InD G a b d → Prec G a b d c1 ∨ (Prec G a b c1 d ∧ Prec G a b d c2) ∨
      (Prec G a b c2 d ∧ Prec G a b d c3) ∨ Prec G a b c3 d := by
    intro d hd
    rcases K.cmpCD hc1 hd with k1 | k1
    · rcases K.cmpCD hc2 hd with k2 | k2
      · rcases K.cmpCD hc3 hd with k3 | k3
        · exact Or.inr (Or.inr (Or.inr k3))
        · exact Or.inr (Or.inr (Or.inl ⟨k2, k3⟩))
      · exact Or.inr (Or.inl ⟨k1, k2⟩)
    · exact Or.inl k1
  rcases slot hd1 with b1 | ⟨a1, b1⟩ | ⟨a1, b1⟩ | a1 <;> rcases slot hd2 with b2 | ⟨a2, b2⟩ | ⟨a2, b2⟩ | a2 <;> rcases slot hd3 with b3 | ⟨a3, b3⟩ | ⟨a3, b3⟩ | a3
  · exact no_parent33_DDDCCC K hc1 hc2 hc3 hd1 hd2 hd3 pd12 pd23 b3 pc12 pc23 my ny ia ib i1 i2 i3 j1 j2 j3
  · exact no_parent33_DDCDCC K hc1 hc2 hc3 hd1 hd2 hd3 pd12 b2 a3 b3 pc23 my ny ia ib i1 i2 i3 j1 j2 j3
  · exact no_parent33_DDCCDC K hc1 hc2 hc3 hd1 hd2 hd3 pd12 b2 pc12 a3 b3 my ny ia ib i1 i2 i3 j1 j2 j3
  · exact no_DCCCD K hd3 hd1 hc3 hc2 hc1 b1 pc12 pc23 a3
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec1 Ed2 b3 a2) pd23).1 rfl).elim
  · exact no_parent33_DCDDCC K hc1 hc2 hc3 hd1 hd2 hd3 b1 a2 pd23 b3 pc23 my ny ia ib i1 i2 i3 j1 j2 j3
  · exact no_parent33_DCDCDC K hc1 hc2 hc3 hd1 hd2 hd3 b1 a2 b2 a3 b3 my ny ia ib i1 i2 i3 j1 j2 j3
  · exact no_DCCCD K hd3 hd1 hc3 hc2 hc1 b1 pc12 pc23 a3
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec2 Ed2 (tr Ed3 Ec1 Ec2 b3 pc12) a2) pd23).1 rfl).elim
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec2 Ed2 b3 a2) pd23).1 rfl).elim
  · exact no_parent33_DCCDDC K hc1 hc2 hc3 hd1 hd2 hd3 b1 pc12 a2 pd23 b3 my ny ia ib i1 i2 i3 j1 j2 j3
  · exact no_DCCCD K hd3 hd1 hc3 hc2 hc1 b1 pc12 pc23 a3
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec3 Ed2 (tr Ed3 Ec1 Ec3 b3 pc13) a2) pd23).1 rfl).elim
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec3 Ed2 (tr Ed3 Ec2 Ec3 b3 pc23) a2) pd23).1 rfl).elim
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec3 Ed2 b3 a2) pd23).1 rfl).elim
  · exact no_DCCCD K hd3 hd1 hc3 hc2 hc1 b1 pc12 pc23 a3
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec1 Ed1 b2 a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec1 Ed1 b2 a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec1 Ed1 b2 a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec1 Ed1 b2 a1) pd12).1 rfl).elim
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec1 Ed2 b3 a2) pd23).1 rfl).elim
  · exact no_CDDDC K hc1 hc3 hd1 hd2 hd3 a1 pd12 pd23 (tr Ed3 Ec2 Ec3 b3 pc23)
  · exact no_CDDDC K hc1 hc3 hd1 hd2 hd3 a1 pd12 pd23 b3
  · exact no_parent33_CDDCCD K hc1 hc2 hc3 hd1 hd2 hd3 a1 pd12 b2 pc23 a3 my ny ia ib i1 i2 i3 j1 j2 j3
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec2 Ed2 (tr Ed3 Ec1 Ec2 b3 pc12) a2) pd23).1 rfl).elim
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec2 Ed2 b3 a2) pd23).1 rfl).elim
  · exact no_CDDDC K hc1 hc3 hd1 hd2 hd3 a1 pd12 pd23 b3
  · exact no_parent33_CDCDCD K hc1 hc2 hc3 hd1 hd2 hd3 a1 b1 a2 b2 a3 my ny ia ib i1 i2 i3 j1 j2 j3
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec3 Ed2 (tr Ed3 Ec1 Ec3 b3 pc13) a2) pd23).1 rfl).elim
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec3 Ed2 (tr Ed3 Ec2 Ec3 b3 pc23) a2) pd23).1 rfl).elim
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec3 Ed2 b3 a2) pd23).1 rfl).elim
  · exact no_parent33_CDCCDD K hc1 hc2 hc3 hd1 hd2 hd3 a1 b1 pc23 a2 pd23 my ny ia ib i1 i2 i3 j1 j2 j3
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec2 Ed1 (tr Ed2 Ec1 Ec2 b2 pc12) a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec2 Ed1 (tr Ed2 Ec1 Ec2 b2 pc12) a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec2 Ed1 (tr Ed2 Ec1 Ec2 b2 pc12) a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec2 Ed1 (tr Ed2 Ec1 Ec2 b2 pc12) a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec2 Ed1 b2 a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec2 Ed1 b2 a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec2 Ed1 b2 a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec2 Ed1 b2 a1) pd12).1 rfl).elim
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec2 Ed2 (tr Ed3 Ec1 Ec2 b3 pc12) a2) pd23).1 rfl).elim
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec2 Ed2 b3 a2) pd23).1 rfl).elim
  · exact no_CDDDC K hc1 hc3 hd1 hd2 hd3 (tr Ec1 Ec2 Ed1 pc12 a1) pd12 pd23 b3
  · exact no_parent33_CCDDCD K hc1 hc2 hc3 hd1 hd2 hd3 pc12 a1 pd12 b2 a3 my ny ia ib i1 i2 i3 j1 j2 j3
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec3 Ed2 (tr Ed3 Ec1 Ec3 b3 pc13) a2) pd23).1 rfl).elim
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec3 Ed2 (tr Ed3 Ec2 Ec3 b3 pc23) a2) pd23).1 rfl).elim
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec3 Ed2 b3 a2) pd23).1 rfl).elim
  · exact no_parent33_CCDCDD K hc1 hc2 hc3 hd1 hd2 hd3 pc12 a1 b1 a2 pd23 my ny ia ib i1 i2 i3 j1 j2 j3
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec3 Ed1 (tr Ed2 Ec1 Ec3 b2 pc13) a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec3 Ed1 (tr Ed2 Ec1 Ec3 b2 pc13) a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec3 Ed1 (tr Ed2 Ec1 Ec3 b2 pc13) a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec3 Ed1 (tr Ed2 Ec1 Ec3 b2 pc13) a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec3 Ed1 (tr Ed2 Ec2 Ec3 b2 pc23) a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec3 Ed1 (tr Ed2 Ec2 Ec3 b2 pc23) a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec3 Ed1 (tr Ed2 Ec2 Ec3 b2 pc23) a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec3 Ed1 (tr Ed2 Ec2 Ec3 b2 pc23) a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec3 Ed1 b2 a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec3 Ed1 b2 a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec3 Ed1 b2 a1) pd12).1 rfl).elim
  · exact ((tr Ed2 Ed1 Ed2 (tr Ed2 Ec3 Ed1 b2 a1) pd12).1 rfl).elim
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec3 Ed2 (tr Ed3 Ec1 Ec3 b3 pc13) a2) pd23).1 rfl).elim
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec3 Ed2 (tr Ed3 Ec2 Ec3 b3 pc23) a2) pd23).1 rfl).elim
  · exact ((tr Ed3 Ed2 Ed3 (tr Ed3 Ec3 Ed2 b3 a2) pd23).1 rfl).elim
  · exact no_parent33_CCCDDD K hc1 hc2 hc3 hd1 hd2 hd3 pc12 pc23 a1 pd12 pd23 my ny ia ib i1 i2 i3 j1 j2 j3

/-- **Parent width seven.** One orbit triangle contains at most seven pairwise incomparable orbits. -/
theorem parent_width (F : List Pt) (hm : ∀ x ∈ F, G.mem x ∧ G.Pos G.O x (G.R x)) (hp : F.Pairwise (Incomp G))
    {y : Pt} (my : G.mem y) (hy : ∀ x ∈ F, G.In1 y x) : F.length ≤ 7 :=
  parent_width_le_seven (parentCapFour G) (parentThreeThree G) F hm hp my hy

#print axioms parentCapFour
#print axioms parentThreeThree
#print axioms parent_width

end ErdosSzekeres.CapOrbit
