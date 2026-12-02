import CapParent
import CapCoreA
import CapCoreB
import CapCoreC
import CapCoreD

/-!
# Common core of a mixed four-antichain, without named hypotheses

`CoreChainTwo` and `CoreAntichainThree` are proved by the clause proofs; at most two orbits lie in all four triangles.
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type} {G : HullGeo Pt} {a b : Pt}

theorem in1_trans' {x y z : Pt} (h1 : G.In1 x y) (h2 : G.In1 y z) : G.In1 x z :=
  G.in2_self (G.in2_mono (G.in1_in2 h1) (G.in1_in2 h1) (G.in1_in2 (y := y) h2))

/-- An orbit inside both hull triangles is different from the hull orbits and from the external orbits. -/
theorem Config.dis_core (K : Config G a b) {o z : Pt}
    (ho : o = a ∨ o = b ∨ InC G a b o ∨ InD G a b o) (ia : G.In1 a z)
    (ib : G.In1 b z) : Dis G.toGeo z o := by
  apply dis_of_not_rot
  intro r
  have oa : G.In1 a o := r.in1_z ia
  have ob : G.In1 b o := r.in1_z ib
  rcases ho with rfl | rfl | ho | ho
  · exact K.incompar.2 ob
  · exact K.incompar.1 oa
  · exact (external_of_ext K (Or.inl ho)).1 oa
  · exact (external_of_ext K (Or.inr ho)).1 oa

/-- No nested pair of orbits lies in all four triangles. -/
theorem coreChainTwo (G : HullGeo Pt) : CoreChainTwo G := by
  intro a b c d e f K hc hd me mf ne nf hrot ief iae ibe ice ide
  have iaf := in1_trans' iae ief
  have ibf := in1_trans' ibe ief
  have icf := in1_trans' ice ief
  have idf := in1_trans' ide ief
  have ma := K.ha
  have mb := K.hb
  have mc := hc.1
  have md := hd.1
  have na := K.na
  have nb := K.nb
  have nc := K.next (Or.inl hc)
  have nd := K.next (Or.inr hd)
  have disab := K.dis_ab
  have disac := (K.dis_a (Or.inl hc)).symm
  have disad := (K.dis_a (Or.inr hd)).symm
  have disbc := (K.dis_b (Or.inl hc)).symm
  have disbd := (K.dis_b (Or.inr hd)).symm
  have discd := K.dis (Or.inl hc) (Or.inr hd) (K.neCD hc hd)
  have dzae : Dis G.toGeo e a := K.dis_core (Or.inl rfl) iae ibe
  have disae := dzae.symm
  have tae := tri_of_in1 G ma me na dzae iae
  have dzbe : Dis G.toGeo e b := K.dis_core (Or.inr (Or.inl rfl)) iae ibe
  have disbe := dzbe.symm
  have tbe := tri_of_in1 G mb me nb dzbe ibe
  have dzce : Dis G.toGeo e c := K.dis_core (Or.inr (Or.inr (Or.inl hc))) iae ibe
  have disce := dzce.symm
  have tce := tri_of_in1 G mc me nc dzce ice
  have dzde : Dis G.toGeo e d := K.dis_core (Or.inr (Or.inr (Or.inr hd))) iae ibe
  have disde := dzde.symm
  have tde := tri_of_in1 G md me nd dzde ide
  have dzaf : Dis G.toGeo f a := K.dis_core (Or.inl rfl) iaf ibf
  have disaf := dzaf.symm
  have taf := tri_of_in1 G ma mf na dzaf iaf
  have dzbf : Dis G.toGeo f b := K.dis_core (Or.inr (Or.inl rfl)) iaf ibf
  have disbf := dzbf.symm
  have tbf := tri_of_in1 G mb mf nb dzbf ibf
  have dzcf : Dis G.toGeo f c := K.dis_core (Or.inr (Or.inr (Or.inl hc))) iaf ibf
  have discf := dzcf.symm
  have tcf := tri_of_in1 G mc mf nc dzcf icf
  have dzdf : Dis G.toGeo f d := K.dis_core (Or.inr (Or.inr (Or.inr hd))) iaf ibf
  have disdf := dzdf.symm
  have tdf := tri_of_in1 G md mf nd dzdf idf
  have dfe : Dis G.toGeo f e := dis_of_not_rot hrot
  have disef := dfe.symm
  have tef := tri_of_in1 G me mf ne dfe ief
  rcases K.cmpCD hc hd with p | p
  · exact core2_cd G ma mb mc md me mf disad disae disaf disbe disbf discd disce discf disde disdf disef na nb nc nd ne nf K.hab hc.2 hd.2 (K.sup_l (Or.inl hc) (Or.inr hd) p) (K.sup_rC hc (Or.inr hd) p) (K.hxp (Or.inl hc) (Or.inr hd) p (K.angCD hc hd)) tae taf tbe tbf tce tcf tde tdf tef
  · exact core2_dc G ma mb mc md me mf disae disaf disbd disbe disbf disce discf disde disdf disef na nb nc nd ne nf K.hab hc.2 hd.2 (K.sup_l (Or.inr hd) (Or.inl hc) p) (K.sup_rD hd (Or.inl hc) p) (K.hxp' (Or.inr hd) (Or.inl hc) p (K.angCD hc hd)) tae taf tbe tbf tce tcf tde tdf tef

theorem core3_main {c d e f g : Pt} (K : Config G a b) (hc : InC G a b c) (hd : InD G a b d)
    (me : G.mem e) (mf : G.mem f) (mg : G.mem g) (ne : G.Pos G.O e (G.R e)) (nf : G.Pos G.O f (G.R f))
    (ng : G.Pos G.O g (G.R g)) (qef : Hx G.toGeo e f) (qeg : Hx G.toGeo e g) (qfg : Hx G.toGeo f g)
    (disef : Dis G.toGeo e f) (diseg : Dis G.toGeo e g) (disfg : Dis G.toGeo f g)
    (iae : G.In1 a e) (ibe : G.In1 b e) (ice : G.In1 c e) (ide : G.In1 d e)
    (iaf : G.In1 a f) (ibf : G.In1 b f) (icf : G.In1 c f) (idf : G.In1 d f)
    (iag : G.In1 a g) (ibg : G.In1 b g) (icg : G.In1 c g) (idg : G.In1 d g) : False := by
  have ma := K.ha
  have mb := K.hb
  have mc := hc.1
  have md := hd.1
  have na := K.na
  have nb := K.nb
  have nc := K.next (Or.inl hc)
  have nd := K.next (Or.inr hd)
  have disab := K.dis_ab
  have disac := (K.dis_a (Or.inl hc)).symm
  have disad := (K.dis_a (Or.inr hd)).symm
  have disbc := (K.dis_b (Or.inl hc)).symm
  have disbd := (K.dis_b (Or.inr hd)).symm
  have discd := K.dis (Or.inl hc) (Or.inr hd) (K.neCD hc hd)
  have dzae : Dis G.toGeo e a := K.dis_core (Or.inl rfl) iae ibe
  have disae := dzae.symm
  have tae := tri_of_in1 G ma me na dzae iae
  have dzbe : Dis G.toGeo e b := K.dis_core (Or.inr (Or.inl rfl)) iae ibe
  have disbe := dzbe.symm
  have tbe := tri_of_in1 G mb me nb dzbe ibe
  have dzce : Dis G.toGeo e c := K.dis_core (Or.inr (Or.inr (Or.inl hc))) iae ibe
  have disce := dzce.symm
  have tce := tri_of_in1 G mc me nc dzce ice
  have dzde : Dis G.toGeo e d := K.dis_core (Or.inr (Or.inr (Or.inr hd))) iae ibe
  have disde := dzde.symm
  have tde := tri_of_in1 G md me nd dzde ide
  have dzaf : Dis G.toGeo f a := K.dis_core (Or.inl rfl) iaf ibf
  have disaf := dzaf.symm
  have taf := tri_of_in1 G ma mf na dzaf iaf
  have dzbf : Dis G.toGeo f b := K.dis_core (Or.inr (Or.inl rfl)) iaf ibf
  have disbf := dzbf.symm
  have tbf := tri_of_in1 G mb mf nb dzbf ibf
  have dzcf : Dis G.toGeo f c := K.dis_core (Or.inr (Or.inr (Or.inl hc))) iaf ibf
  have discf := dzcf.symm
  have tcf := tri_of_in1 G mc mf nc dzcf icf
  have dzdf : Dis G.toGeo f d := K.dis_core (Or.inr (Or.inr (Or.inr hd))) iaf ibf
  have disdf := dzdf.symm
  have tdf := tri_of_in1 G md mf nd dzdf idf
  have dzag : Dis G.toGeo g a := K.dis_core (Or.inl rfl) iag ibg
  have disag := dzag.symm
  have tag := tri_of_in1 G ma mg na dzag iag
  have dzbg : Dis G.toGeo g b := K.dis_core (Or.inr (Or.inl rfl)) iag ibg
  have disbg := dzbg.symm
  have tbg := tri_of_in1 G mb mg nb dzbg ibg
  have dzcg : Dis G.toGeo g c := K.dis_core (Or.inr (Or.inr (Or.inl hc))) iag ibg
  have discg := dzcg.symm
  have tcg := tri_of_in1 G mc mg nc dzcg icg
  have dzdg : Dis G.toGeo g d := K.dis_core (Or.inr (Or.inr (Or.inr hd))) iag ibg
  have disdg := dzdg.symm
  have tdg := tri_of_in1 G md mg nd dzdg idg
  rcases K.cmpCD hc hd with p | p
  · exact core3_cd G ma mb mc md me mf mg disae disaf disag disbc disbe disbf disbg discd disce discf discg disde disdf disdg disef diseg disfg na nb nc nd ne nf ng K.hab hc.2 hd.2 (K.sup_l (Or.inl hc) (Or.inr hd) p) (K.sup_rC hc (Or.inr hd) p) (K.hxp (Or.inl hc) (Or.inr hd) p (K.angCD hc hd)) tae taf tag tbe tbf tbg tce tcf tcg tde tdf tdg qef qeg qfg
  · exact core3_dc G ma mb mc md me mf mg disad disae disaf disag disbd disbe disbf disbg discd disce discf discg disde disdf disdg disef diseg disfg na nb nc nd ne nf ng K.hab hc.2 hd.2 (K.sup_l (Or.inr hd) (Or.inl hc) p) (K.sup_rD hd (Or.inl hc) p) (K.hxp' (Or.inr hd) (Or.inl hc) p (K.angCD hc hd)) tae taf tag tbe tbf tbg tce tcf tcg tde tdf tdg qef qeg qfg

/-- No three pairwise incomparable orbits lie in all four triangles. -/
theorem coreAntichainThree (G : HullGeo Pt) : CoreAntichainThree G := by
  intro a b c d e f g K hc hd me mf mg ne nf ng hef heg hfg hin
  obtain ⟨iae, ibe, ice, ide⟩ := hin e (Or.inl rfl)
  obtain ⟨f', rf, f1, f2⟩ := sector_rep ne nf hef
  obtain ⟨g', rg, g1, g2⟩ := sector_rep ne ng heg
  have F := hin f (Or.inr (Or.inl rfl))
  have Gg := hin g (Or.inr (Or.inr rfl))
  have hfg' := hfg.rot rf rg
  have hef' := hef.rot (Rot.refl _ e) rf
  have heg' := heg.rot (Rot.refl _ e) rg
  have mf' := rf.mem mf
  have mg' := rg.mem mg
  have nf' := rf.npos nf
  have ng' := rg.npos ng
  have tz : ∀ {x z z' : Pt}, Rot G.toGeo z z' → G.In1 x z → G.In1 x z' := fun r k => r.symm.in1_z k
  have qef := hx_of_incomp' me mf' ne nf' f1 f2 hef'
  have qeg := hx_of_incomp' me mg' ne ng' g1 g2 heg'
  have dEF : Dis G.toGeo e f' := (dis_of_not_in1 ne hef'.1).symm
  have dEG : Dis G.toGeo e g' := (dis_of_not_in1 ne heg'.1).symm
  have dFG : Dis G.toGeo f' g' := (dis_of_not_in1 nf' hfg'.1).symm
  by_cases o : G.Pos G.O f' g'
  · have qfg := hx_of_incomp' mf' mg' nf' ng' o (G.next ne f1 f2 g1 g2 o) hfg'
    exact core3_main K hc hd me mf' mg' ne nf' ng' qef qeg qfg dEF dEG dFG iae ibe ice ide
      (tz rf F.1) (tz rf F.2.1) (tz rf F.2.2.1) (tz rf F.2.2.2)
      (tz rg Gg.1) (tz rg Gg.2.1) (tz rg Gg.2.2.1) (tz rg Gg.2.2.2)
  · by_cases o' : G.Pos G.O g' f'
    · have qgf := hx_of_incomp' mg' mf' ng' nf' o' (G.next ne g1 g2 f1 f2 o') hfg'.symm
      exact core3_main K hc hd me mg' mf' ne ng' nf' qeg qef qgf dEG dEF dFG.symm iae ibe ice ide
        (tz rg Gg.1) (tz rg Gg.2.1) (tz rg Gg.2.2.1) (tz rg Gg.2.2.2)
        (tz rf F.1) (tz rf F.2.1) (tz rf F.2.2.1) (tz rf F.2.2.2)
    · rcases G.ray f2 g2 o o' with k | k
      · exact hfg'.2 k
      · exact hfg'.1 k

/-- **Common core.** At most two orbits lie in all four triangles of a mixed four-antichain, and two such orbits are
incomparable. -/
theorem common_core (K : Config G a b) {c d : Pt} (hc : InC G a b c) (hd : InD G a b d) (E : List Pt)
    (hm : ∀ x ∈ E, G.mem x ∧ G.Pos G.O x (G.R x)) (ho : E.Pairwise (fun x y => ¬ Rot G.toGeo x y))
    (hin : ∀ x ∈ E, G.In1 a x ∧ G.In1 b x ∧ G.In1 c x ∧ G.In1 d x) :
    E.Pairwise (Incomp G) ∧ E.length ≤ 2 :=
  common_core_le_two (coreChainTwo G) (coreAntichainThree G) K hc hd E hm ho hin

#print axioms coreChainTwo
#print axioms coreAntichainThree
#print axioms common_core

end ErdosSzekeres.CapOrbit
