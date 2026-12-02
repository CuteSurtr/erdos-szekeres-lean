import CapPatterns
import CapCount

/-!
# External orbits of a pair form a system in the sense of `CapCount`

This joins the polygon exclusions with the counting theorem: at most eight external orbits.
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type} {G : HullGeo Pt} {a b : Pt}

/-- The colour of an external representative: `true` for the first cap family. -/
noncomputable def capCol (G : HullGeo Pt) (a b : Pt) (x : {x : Pt // Ext G a b x}) : Bool :=
  @decide (InC G a b x.1) (Classical.propDecidable _)

theorem capCol_true {x : {x : Pt // Ext G a b x}} (h : capCol G a b x = true) : InC G a b x.1 :=
  @of_decide_eq_true _ (Classical.propDecidable _) h

theorem capCol_false {x : {x : Pt // Ext G a b x}} (h : capCol G a b x = false) : InD G a b x.1 := by
  have hn : ¬ InC G a b x.1 := @of_decide_eq_false _ (Classical.propDecidable _) h
  rcases x.2 with k | k
  · exact (hn k).elim
  · exact k

theorem capCol_ne_true {d u : {x : Pt // Ext G a b x}} (h : capCol G a b d ≠ capCol G a b u)
    (e : capCol G a b u = true) : InD G a b d.1 := by
  apply capCol_false
  cases hd : capCol G a b d
  · rfl
  · exact (h (hd.trans e.symm)).elim

theorem capCol_ne_false {d u : {x : Pt // Ext G a b x}} (h : capCol G a b d ≠ capCol G a b u)
    (e : capCol G a b u = false) : InC G a b d.1 := by
  apply capCol_true
  cases hd : capCol G a b d
  · exact (h (hd.trans e.symm)).elim
  · rfl

theorem capCol_sub (K : Config G a b) {x y : {x : Pt // Ext G a b x}} (s : Sub G x.1 y.1) :
    capCol G a b x = capCol G a b y := by
  cases hx : capCol G a b x <;> cases hy : capCol G a b y
  · rfl
  · exact ((K.opposite (capCol_true hy) (capCol_false hx)).1 s.2).elim
  · exact ((K.opposite (capCol_true hx) (capCol_false hy)).2 s.2).elim
  · rfl

/-- The system of external orbits. -/
noncomputable def capSys (K : Config G a b) : Sys {x : Pt // Ext G a b x} where
  col := capCol G a b
  prec := fun x y => Prec G a b x.1 y.1
  sub := fun x y => Sub G x.1 y.1
  ptrans := fun {x y z} h1 h2 => K.prec_trans x.2 y.2 z.2 h1 h2
  pirr := fun h => h.1 rfl
  trich := fun {x y} h => K.trich x.2 y.2 (fun e => h (Subtype.ext e))
  opp := fun s => capCol_sub K s
  inhl := by
    intro c p z s hz h
    have hp := capCol_sub K s
    cases hc : capCol G a b c
    · exact K.inherit_lDC (capCol_false hc) (capCol_false (hp.symm.trans hc)) (capCol_ne_false hz hc) s h
    · exact K.inherit_lCD (capCol_true hc) (capCol_true (hp.symm.trans hc)) (capCol_ne_true hz hc) s h
  inhr := by
    intro c p z s hz h
    have hp := capCol_sub K s
    cases hc : capCol G a b c
    · exact K.inherit_rDC (capCol_false hc) (capCol_false (hp.symm.trans hc)) (capCol_ne_false hz hc) s h
    · exact K.inherit_rCD (capCol_true hc) (capCol_true (hp.symm.trans hc)) (capCol_ne_true hz hc) s h
  p3 := by
    intro x y z s1 s2
    have e1 := capCol_sub K s1
    have e2 := capCol_sub K s2
    cases hz : capCol G a b z
    · exact K.heightD (capCol_false (e2.symm.trans (e1.symm.trans hz))) (capCol_false (e1.symm.trans hz))
        (capCol_false hz) s1 s2
    · exact K.heightC (capCol_true (e2.symm.trans (e1.symm.trans hz))) (capCol_true (e1.symm.trans hz))
        (capCol_true hz) s1 s2
  p5 := by
    intro u v w x y hv hw hx hy p q r s
    cases hu : capCol G a b u
    · exact no_DDDDD K (capCol_false (hy.trans hu)) (capCol_false (hx.trans hu)) (capCol_false (hw.trans hu))
        (capCol_false (hv.trans hu)) (capCol_false hu) p q r s
    · exact no_CCCCC K (capCol_true hu) (capCol_true (hv.trans hu)) (capCol_true (hw.trans hu))
        (capCol_true (hx.trans hu)) (capCol_true (hy.trans hu)) p q r s
  p41 := by
    intro u v w x d hv hw hx hd p q r s
    cases hu : capCol G a b u
    · exact no_DDDDC K (capCol_false (hx.trans hu)) (capCol_false (hw.trans hu)) (capCol_false (hv.trans hu))
        (capCol_false hu) (capCol_ne_false hd hu) p q r s
    · exact no_CCCCD K (capCol_true hu) (capCol_true (hv.trans hu)) (capCol_true (hw.trans hu))
        (capCol_true (hx.trans hu)) (capCol_ne_true hd hu) p q r s
  p14 := by
    intro u v w x d hv hw hx hd p q r s
    cases hu : capCol G a b u
    · exact no_CDDDD K (capCol_false (hx.trans hu)) (capCol_false (hw.trans hu)) (capCol_false (hv.trans hu))
        (capCol_false hu) (capCol_ne_false hd hu) p q r s
    · exact no_DCCCC K (capCol_true hu) (capCol_true (hv.trans hu)) (capCol_true (hw.trans hu))
        (capCol_true (hx.trans hu)) (capCol_ne_true hd hu) p q r s
  p31 := by
    intro u v w d e hv hw hd s p q r
    have he := capCol_sub K s
    cases hu : capCol G a b u
    · have hdC := capCol_ne_false hd hu
      have heC := capCol_ne_false (fun h => hd (he.symm.trans h)) hu
      exact no_DDDCs K (capCol_false (hw.trans hu)) (capCol_false (hv.trans hu)) (capCol_false hu) hdC heC p q r s
    · have hdC := capCol_ne_true hd hu
      have heC := capCol_ne_true (fun h => hd (he.symm.trans h)) hu
      exact no_CCCDs K (capCol_true hu) (capCol_true (hv.trans hu)) (capCol_true (hw.trans hu)) hdC heC p q r s
  p13 := by
    intro u v w d e hv hw hd s p q r
    have he := capCol_sub K s
    cases hu : capCol G a b u
    · have hdC := capCol_ne_false hd hu
      have heC := capCol_ne_false (fun h => hd (he.symm.trans h)) hu
      exact no_CsDDD K (capCol_false (hw.trans hu)) (capCol_false (hv.trans hu)) (capCol_false hu) hdC heC p q r s
    · have hdC := capCol_ne_true hd hu
      have heC := capCol_ne_true (fun h => hd (he.symm.trans h)) hu
      exact no_DsCCC K (capCol_true hu) (capCol_true (hv.trans hu)) (capCol_true (hw.trans hu)) hdC heC p q r s
  p131 := by
    intro x y d e f hy hd he hf p q r s
    cases hx : capCol G a b x
    · exact no_DCCCD K (capCol_false (hy.trans hx)) (capCol_false hx) (capCol_ne_false hf hx)
        (capCol_ne_false he hx) (capCol_ne_false hd hx) p q r s
    · exact no_CDDDC K (capCol_true hx) (capCol_true (hy.trans hx)) (capCol_ne_true hd hx)
        (capCol_ne_true he hx) (capCol_ne_true hf hx) p q r s
  pA := by
    intro x y z d e hy hd he s p q r
    have hz := capCol_sub K s
    cases hx : capCol G a b x
    · -- `x ≺ d ≺ e ≺ y` with `x` active, second family
      exact no_DsCCD K (capCol_false (hy.trans hx)) (capCol_false hx) (capCol_false (hz.trans hx))
        (capCol_ne_false he hx) (capCol_ne_false hd hx) p q r s
    · exact no_CsDDC K (capCol_true hx) (capCol_true (hy.trans hx)) (capCol_true (hz.trans hx))
        (capCol_ne_true hd hx) (capCol_ne_true he hx) p q r s
  pB := by
    intro x y z d e hy hd he s p q r
    have hz := capCol_sub K s
    cases hx : capCol G a b x
    · exact no_DCCDs K (capCol_false (hy.trans hx)) (capCol_false hx) (capCol_false (hz.trans (hy.trans hx)))
        (capCol_ne_false he hx) (capCol_ne_false hd hx) p q r s
    · exact no_CDDCs K (capCol_true hx) (capCol_true (hy.trans hx)) (capCol_true (hz.trans (hy.trans hx)))
        (capCol_ne_true hd hx) (capCol_ne_true he hx) p q r s
  pC := by
    intro x y z w d hy hd s1 s2 p q
    have hz := capCol_sub K s1
    have hw := capCol_sub K s2
    cases hx : capCol G a b x
    · exact no_DsCDs K (capCol_false (hy.trans hx)) (capCol_false hx) (capCol_false (hw.trans (hy.trans hx)))
        (capCol_false (hz.trans hx)) (capCol_ne_false hd hx) p q s2 s1
    · exact no_CsDCs K (capCol_true hx) (capCol_true (hy.trans hx)) (capCol_true (hz.trans hx))
        (capCol_true (hw.trans (hy.trans hx))) (capCol_ne_true hd hx) p q s1 s2

theorem lift_list {p : Pt → Prop} : ∀ L : List Pt, (∀ x ∈ L, p x) →
    ∃ L' : List {x : Pt // p x}, L'.map Subtype.val = L
  | [], _ => ⟨[], rfl⟩
  | x :: t, h => by
    obtain ⟨t', ht'⟩ := lift_list t (fun y hy => h y (List.mem_cons_of_mem _ hy))
    exact ⟨⟨x, h x (by simp)⟩ :: t', by simp [ht']⟩

theorem nodup_of_map_val {p : Pt → Prop} {L : List {x : Pt // p x}} (h : (L.map Subtype.val).Nodup) :
    L.Nodup := by
  have h' := List.pairwise_map.1 h
  exact h'.imp fun hne e => hne (by rw [e])

/-- **At most eight external orbits** (abstract form: a list of distinct external representatives). -/
theorem ext_list_le_eight (K : Config G a b) (L : List Pt) (hn : L.Nodup)
    (hE : ∀ x ∈ L, Ext G a b x) : L.length ≤ 8 := by
  obtain ⟨L', hL'⟩ := lift_list L hE
  have h1 : L'.Nodup := nodup_of_map_val (by rw [hL']; exact hn)
  have h2 := (capSys K).card_le L' h1
  have h3 : L.length = L'.length := by rw [← hL', List.length_map]
  omega

#print axioms ext_list_le_eight

end ErdosSzekeres.CapOrbit
