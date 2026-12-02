import CapGeneral

/-!
# Further consequences

The hull-intersection lemma for an arbitrary triple of incomparable orbits, the linear betweenness order of every
antichain, exchange of the two cap families, and implications from four named statements (`ParentCapFour`,
`ParentThreeThree`, `CoreChainTwo`, `CoreAntichainThree`). The first two are proved in `CapParent`, the last two in
`CapCore`.
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type} {G : HullGeo Pt} {a b : Pt}

theorem dis_of_not_rot {x y : Pt} (h : ¬ Rot G.toGeo x y) : Dis G.toGeo y x := by
  refine ⟨fun e => h (Or.inl e), fun e => h (Or.inr (Or.inr ?_)), fun e => h (Or.inr (Or.inl ?_))⟩
  · rw [← e, G.cube]
  · rw [← e, G.cube]

namespace Config

theorem dis_ab (K : Config G a b) : Dis G.toGeo a b := by
  refine ⟨fun e => ?_, fun e => ?_, fun e => ?_⟩
  · have := K.hab.o1; rw [e] at this; exact G.not23 this
  · have := K.hab.o2; rw [e] at this; exact G.not23 this
  · have h1 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl K.na
    have h2 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm h1
    rw [e] at h2
    exact G.absurd h2 K.hab.o1

/-- The first hull orbit is not inside the hull of the second one and an external orbit. -/
theorem not_in2_bxa (K : Config G a b) {x : Pt} (h : Ext G a b x) : ¬ G.In2 b x a := by
  intro hh
  have da : Dis G.toGeo a x := (K.dis_a h).symm
  rcases h with h | h
  · have s := sup_of_in2 G h.1 K.hb K.ha (K.next (Or.inl h)) K.nb
      (ccap_hx_b G.toGeo K.na K.nb K.hab h.2) da K.dis_ab (G.in2_swap hh)
    exact G.absurd s.u0 (G.d h.2.c1)
  · have s := sup_of_in2 G K.hb h.1 K.ha K.nb (K.next (Or.inr h))
      (dcap_hx_b G.toGeo K.na K.nb K.hab h.2) K.dis_ab da hh
    exact G.absurd s.u1 h.2.d1

/-- The second hull orbit is not inside the hull of the first one and an external orbit. -/
theorem not_in2_axb (K : Config G a b) {x : Pt} (h : Ext G a b x) : ¬ G.In2 a x b := by
  intro hh
  have db : Dis G.toGeo b x := (K.dis_b h).symm
  have s := sup_of_in2 G K.ha (K.memE h) K.hb K.na (K.next h) (K.hxa h) K.dis_ab.symm db hh
  rcases h with h | h
  · exact G.absurd s.u0 h.2.c1
  · exact G.absurd s.v0 (G.d h.2.d1)

end Config

/-- **Hull-intersection lemma, general form.** If `a, b, x` are pairwise incomparable, `x ⊂ H(a,b)`, then every
orbit of the set inside `H(a,x)` and `H(b,x)` is inside the triangle of `x`. -/
theorem hull_intersection_general {a b x y : Pt} (ma : G.mem a) (mb : G.mem b) (mx : G.mem x) (my : G.mem y)
    (na : G.Pos G.O a (G.R a)) (nb : G.Pos G.O b (G.R b)) (nx : G.Pos G.O x (G.R x))
    (hab : Incomp G a b) (hax : Incomp G a x) (hbx : Incomp G b x) (hx : G.In2 a b x)
    (h1 : G.In2 a x y) (h2 : G.In2 b x y) : G.In1 x y := by
  obtain ⟨b', hr, K⟩ := config_of_incomp ma mb na nb hab
  obtain ⟨x', hrx, hxE⟩ := ext_of_external K mx (hr.symm.in2_r hx) hax.1 (hbx.rot hr (Rot.refl _ x)).1
  have k1 : G.In2 a x' y := hrx.symm.in2_r h1
  have k2 : G.In2 b' x' y := hr.symm.in2_l (hrx.symm.in2_r h2)
  have nx' := hrx.npos nx
  by_cases e : Rot G.toGeo x' y
  · exact hrx.in1_l (e.symm.in1_z (in1_self nx'))
  · by_cases ea : Rot G.toGeo a y
    · exact (K.not_in2_bxa hxE (ea.in2_z k2)).elim
    · by_cases eb : Rot G.toGeo b' y
      · exact (K.not_in2_axb hxE (eb.in2_z k1)).elim
      · exact hrx.in1_l (K.hull_intersection my hxE (dis_of_not_rot ea) (dis_of_not_rot eb)
          (dis_of_not_rot e) k1 k2)

/-- **Linear betweenness.** The members of an antichain of orbits carry a strict linear order such that the middle
one of three members lies in the hull of the outer two. -/
theorem antichain_linear_order (F : List Pt) (hm : ∀ x ∈ F, G.mem x ∧ G.Pos G.O x (G.R x))
    (hp : F.Pairwise (Incomp G)) :
    ∃ lt : Pt → Pt → Prop, (∀ x ∈ F, ¬ lt x x) ∧
      (∀ x ∈ F, ∀ y ∈ F, ∀ z ∈ F, lt x y → lt y z → lt x z) ∧
      (∀ x ∈ F, ∀ y ∈ F, x ≠ y → lt x y ∨ lt y x) ∧
      (∀ x ∈ F, ∀ y ∈ F, ∀ z ∈ F, lt x y → lt y z → G.In2 x z y) := by
  by_cases hl : 2 ≤ F.length
  · obtain ⟨a, b, ha, hb, hab, hall⟩ := extreme_pair F hm hp hl
    obtain ⟨b', hr, K⟩ := config_of_incomp (hm a ha).1 (hm b hb).1 (hm a ha).2 (hm b hb).2 hab
    have inc : ∀ {x y}, x ∈ F → y ∈ F → x ≠ y → Incomp G x y := fun hx hy hne =>
      pw_mem (fun h => h.symm) hp hx hy hne
    -- representatives of the members other than a, b
    have ex : ∀ x ∈ F, x ≠ a → x ≠ b → ∃ x', Rot G.toGeo x x' ∧ Ext G a b' x' := by
      intro x hx xa xb
      exact ext_of_external K (hm x hx).1 (hr.symm.in2_r (hall x hx)) (inc ha hx xa.symm).1
        ((inc hb hx xb.symm).rot hr (Rot.refl _ x)).1
    -- a and b are first and last
    have na : ∀ {x}, x ∈ F → x ≠ a → ¬ G.In2 b x a := by
      intro x hx xa h
      by_cases xb : x = b
      · rw [xb] at h
        exact (inc ha hb (by rw [← xb]; exact xa.symm)).2 (G.in2_self h)
      · obtain ⟨x', rx, hxE⟩ := ex x hx xa xb
        exact K.not_in2_bxa hxE (hr.symm.in2_l (rx.symm.in2_r h))
    have nb : ∀ {x}, x ∈ F → x ≠ b → ¬ G.In2 a x b := by
      intro x hx xb h
      by_cases xa : x = a
      · rw [xa] at h
        exact (inc ha hb (by rw [← xa]; exact xb)).1 (G.in2_self h)
      · obtain ⟨x', rx, hxE⟩ := ex x hx xa xb
        exact K.not_in2_axb hxE (hr.symm.in2_z (rx.symm.in2_r h))
    -- transfer to representatives
    have toR : ∀ {x y x' y'}, Rot G.toGeo x x' → Rot G.toGeo y y' → x' ≠ y' → G.In2 a y x → G.In2 b x y →
        Prec G a b' x' y' := by
      intro x y x' y' rx ry hne h1 h2
      exact ⟨hne, ry.symm.in2_r (rx.symm.in2_z h1), hr.symm.in2_l (rx.symm.in2_r (ry.symm.in2_z h2))⟩
    have neR : ∀ {x y x' y'}, x ∈ F → y ∈ F → x ≠ y → Rot G.toGeo x x' → Rot G.toGeo y y' → x' ≠ y' := by
      intro x y x' y' hx hy hne rx ry e
      have h1 := (inc hx hy hne).rot rx ry
      rw [e] at h1
      exact h1.1 (in1_self (ry.npos (hm y hy).2))
    have tr : ∀ {x y z}, G.In2 a y x → G.In2 a z y → G.In2 a z x := fun h1 h2 =>
      G.in2_mono (G.in2_left a _) h2 h1
    have tr' : ∀ {x y z}, G.In2 b y x → G.In2 b z y → G.In2 b z x := fun h1 h2 =>
      G.in2_mono (G.in2_left b _) h2 h1
    refine ⟨fun x y => x ≠ y ∧ G.In2 a y x ∧ G.In2 b x y, fun x _ h => h.1 rfl, ?_, ?_, ?_⟩
    · -- transitivity
      intro x hx y hy z hz p q
      refine ⟨?_, tr p.2.1 q.2.1, tr' q.2.2 p.2.2⟩
      intro e
      subst e
      by_cases xa : x = a
      · subst xa
        exact na hy p.1.symm q.2.2
      · by_cases ya : y = a
        · subst ya
          exact na hx p.1 p.2.2
        · by_cases xb : x = b
          · subst xb
            exact nb hy p.1.symm p.2.1
          · by_cases yb : y = b
            · subst yb
              exact nb hx p.1 q.2.1
            · obtain ⟨x', rx, hxE⟩ := ex x hx xa xb
              obtain ⟨y', ry, hyE⟩ := ex y hy ya yb
              have hne := neR hx hy p.1 rx ry
              exact hne (K.antisymm_l hxE hyE (toR rx ry hne p.2.1 p.2.2).2.1
                (toR ry rx hne.symm q.2.1 q.2.2).2.1)
    · -- totality
      intro x hx y hy hne
      by_cases xa : x = a
      · subst xa
        exact Or.inl ⟨hne, G.in2_left _ _, G.in2_swap (hall y hy)⟩
      · by_cases ya : y = a
        · subst ya
          exact Or.inr ⟨hne.symm, G.in2_left _ _, G.in2_swap (hall x hx)⟩
        · by_cases xb : x = b
          · subst xb
            exact Or.inr ⟨hne.symm, hall y hy, G.in2_left _ _⟩
          · by_cases yb : y = b
            · subst yb
              exact Or.inl ⟨hne, hall x hx, G.in2_left _ _⟩
            · obtain ⟨x', rx, hxE⟩ := ex x hx xa xb
              obtain ⟨y', ry, hyE⟩ := ex y hy ya yb
              have hne' := neR hx hy hne rx ry
              have hi := (inc hx hy hne).rot rx ry
              rcases K.trich hxE hyE hne' with s | s | s | s
              · exact (hi.2 s.2).elim
              · exact (hi.1 s.2).elim
              · exact Or.inl ⟨hne, ry.in2_r (rx.in2_z s.2.1), hr.in2_l (rx.in2_r (ry.in2_z s.2.2))⟩
              · exact Or.inr ⟨hne.symm, rx.in2_r (ry.in2_z s.2.1), hr.in2_l (ry.in2_r (rx.in2_z s.2.2))⟩
    · -- betweenness
      intro x hx y hy z hz p q
      by_cases xa : x = a
      · subst xa
        exact q.2.1
      · by_cases zb : z = b
        · subst zb
          exact G.in2_swap p.2.2
        · by_cases ya : y = a
          · subst ya
            exact (na hx xa p.2.2).elim
          · by_cases za : z = a
            · subst za
              exact (na hy ya q.2.2).elim
            · by_cases xb : x = b
              · subst xb
                exact (nb hy p.1.symm p.2.1).elim
              · by_cases yb : y = b
                · subst yb
                  exact (nb hz zb q.2.1).elim
                · obtain ⟨x', rx, hxE⟩ := ex x hx xa xb
                  obtain ⟨y', ry, hyE⟩ := ex y hy ya yb
                  obtain ⟨z', rz, hzE⟩ := ex z hz za zb
                  have h := K.btw_in2 hxE hyE hzE (toR rx ry (neR hx hy p.1 rx ry) p.2.1 p.2.2)
                    (toR ry rz (neR hy hz q.1 ry rz) q.2.1 q.2.2)
                  exact rx.in2_l (rz.in2_r (ry.in2_z h))
  · refine ⟨fun _ _ => False, fun _ _ h => h, fun _ _ _ _ _ _ h _ => h, ?_, fun _ _ _ _ _ _ h _ => h.elim⟩
    intro x hx y hy hne
    exfalso
    match F, hx, hy, hl with
    | [], hx, _, _ => simp at hx
    | [u], hx, hy, _ =>
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx hy
      exact hne (hx.trans hy.symm)
    | _ :: _ :: _, _, _, hl => exact hl (by simp)

/-- The members of an antichain containing a given orbit are consecutive: `y` between `x` and `z` contains every orbit
contained in both. -/
theorem below_interval {x y z w : Pt} (mx : G.mem x) (my : G.mem y) (mz : G.mem z) (mw : G.mem w)
    (nx : G.Pos G.O x (G.R x)) (ny : G.Pos G.O y (G.R y)) (nz : G.Pos G.O z (G.R z)) (xy : Incomp G x y)
    (xz : Incomp G x z) (yz : Incomp G y z) (hb : G.In2 x z y) (h1 : G.In1 x w) (h2 : G.In1 z w) : G.In1 y w :=
  hull_intersection_general mx mz my mw nx nz ny xz xy yz.symm hb (G.in1_in2 h1) (G.in1_in2 h2)

/-- The members of an antichain contained in a given orbit are consecutive. -/
theorem above_interval {x y z w : Pt} (hb : G.In2 x z y) (h1 : G.In1 w x) (h2 : G.In1 w z) : G.In1 w y :=
  G.in2_self (G.in2_mono (G.in1_in2 h1) (G.in1_in2 h2) hb)

/-! ### Exchange of the two cap families -/

/-- Replacing `(a, b)` by `(b, R a)` exchanges the cap families. -/
theorem Config.relabel (K : Config G a b) : Config G b (G.R a) :=
  ⟨K.hb, G.memR K.ha, K.hab.o2, G.rotP G.RO.symm rfl rfl K.hab.o1, K.hab.t2, G.rotP rfl rfl rfl K.hab.t1⟩

theorem InD.relabel {x : Pt} (h : InD G a b x) : InC G b (G.R a) x :=
  ⟨h.1, h.2.d1, h.2.d2, by
    have e : G.R (G.R (G.R a)) = a := G.cube a
    rw [e]
    exact G.c (G.c h.2.d3)⟩

theorem Prec.relabel {x y : Pt} (p : Prec G a b x y) : Prec G b (G.R a) y x :=
  ⟨p.1.symm, p.2.2, Config.in2_rot'.2 p.2.1⟩

/-! ### Conditional statements -/

/-- Named statement (proved in `CapParent`; in the notes it rests on the sign core `parent_cap4`, 4,092 clauses): two hull
orbits, four incomparable orbits in one cap, and an orbit whose triangle contains all six force a convex heptagon. -/
def ParentCapFour (G : HullGeo Pt) : Prop :=
  ∀ a b c1 c2 c3 c4 y : Pt, Config G a b → InC G a b c1 → InC G a b c2 → InC G a b c3 → InC G a b c4 →
    Prec G a b c1 c2 → Prec G a b c2 c3 → Prec G a b c3 c4 → G.mem y → G.In1 y a → G.In1 y b →
    G.In1 y c1 → G.In1 y c2 → G.In1 y c3 → G.In1 y c4 → False

/-- Named statement (proved in `CapParent`; in the notes it rests on the sign core `parent-antichain8-33`): two hull
orbits, three incomparable orbits in each cap, and an orbit whose triangle contains all eight force a convex
heptagon. -/
def ParentThreeThree (G : HullGeo Pt) : Prop :=
  ∀ a b c1 c2 c3 d1 d2 d3 y : Pt, Config G a b → InC G a b c1 → InC G a b c2 → InC G a b c3 →
    InD G a b d1 → InD G a b d2 → InD G a b d3 →
    Prec G a b c1 c2 → Prec G a b c2 c3 → Prec G a b d1 d2 → Prec G a b d2 d3 → G.mem y →
    G.In1 y a → G.In1 y b → G.In1 y c1 → G.In1 y c2 → G.In1 y c3 → G.In1 y d1 → G.In1 y d2 → G.In1 y d3 → False

/-- **Parent width seven, from the two named statements.** Under them one orbit triangle contains at most seven
pairwise incomparable orbits. -/
theorem parent_width_le_seven (h4 : ParentCapFour G) (h33 : ParentThreeThree G) (F : List Pt)
    (hm : ∀ x ∈ F, G.mem x ∧ G.Pos G.O x (G.R x)) (hp : F.Pairwise (Incomp G)) {y : Pt} (my : G.mem y)
    (hy : ∀ x ∈ F, G.In1 y x) : F.length ≤ 7 := by
  by_cases h8 : 8 ≤ F.length
  · exfalso
    obtain ⟨a, b, K, ha, ⟨b0, hb0, hrb⟩, L, hn, hlen, hns, hL⟩ := antichain_reps F hm hp (by omega)
    have ya : G.In1 y a := hy a ha
    have yb : G.In1 y b := hrb.symm.in1_z (hy b0 hb0)
    have yL : ∀ u ∈ L, G.In1 y u.1 := by
      intro u hu
      obtain ⟨x, hx, hrx⟩ := hL u hu
      exact hrx.symm.in1_z (hy x hx)
    have cmp : ∀ u ∈ L, ∀ v ∈ L, u ≠ v → (capSys K).prec u v ∨ (capSys K).prec v u := by
      intro u hu v hv hne
      rcases (capSys K).trich hne with k | k | k | k
      · exact (hns u hu v hv k).elim
      · exact (hns v hv u hu k).elim
      · exact Or.inl k
      · exact Or.inr k
    -- sorted colour classes
    have srt : ∀ k : Bool, ∃ B : List {x : Pt // Ext G a b x}, B.length = ((capSys K).colour L k).length ∧
        (∀ x, x ∈ B ↔ x ∈ L ∧ (capSys K).col x = k) ∧ B.Pairwise (capSys K).prec := by
      intro k
      obtain ⟨B, b1, b2, b3⟩ := (capSys K).sort_anti ((capSys K).colour L k) (hn.filter _) (by
        intro u hu v hv hne
        exact cmp u (List.mem_filter.1 hu).1 v (List.mem_filter.1 hv).1 hne)
      refine ⟨B, b1, fun x => ?_, b3⟩
      rw [b2]
      simp only [Sys.colour, List.mem_filter, beq_iff_eq]
    have total : L.length = ((capSys K).colour L true).length + ((capSys K).colour L false).length := by
      have h1 := Sys.length_split (fun x => (capSys K).col x == true) L
      have h2 : (L.filter (fun x => !((capSys K).col x == true))) = (capSys K).colour L false := by
        apply List.filter_congr
        intro x _
        cases (capSys K).col x <;> rfl
      rw [h2] at h1
      exact h1
    obtain ⟨A, a1, a2, a3⟩ := srt true
    obtain ⟨B, b1, b2, b3⟩ := srt false
    have cA : ∀ {u}, u ∈ A → InC G a b u.1 ∧ G.In1 y u.1 := fun hu =>
      ⟨capCol_true ((a2 _).1 hu).2, yL _ ((a2 _).1 hu).1⟩
    have cB : ∀ {u}, u ∈ B → InD G a b u.1 ∧ G.In1 y u.1 := fun hu =>
      ⟨capCol_false ((b2 _).1 hu).2, yL _ ((b2 _).1 hu).1⟩
    have hc : 4 ≤ A.length ∨ 4 ≤ B.length ∨ (3 ≤ A.length ∧ 3 ≤ B.length) := by omega
    rcases hc with h | h | ⟨h, h'⟩
    · obtain ⟨u, v, w, x, hu, hv, hw, hx, r1, r2, r3⟩ := Sys.get4 a3 h
      exact h4 a b u.1 v.1 w.1 x.1 y K (cA hu).1 (cA hv).1 (cA hw).1 (cA hx).1 r1 r2 r3 my ya yb
        (cA hu).2 (cA hv).2 (cA hw).2 (cA hx).2
    · obtain ⟨u, v, w, x, hu, hv, hw, hx, r1, r2, r3⟩ := Sys.get4 b3 h
      exact h4 b (G.R a) x.1 w.1 v.1 u.1 y K.relabel (cB hx).1.relabel (cB hw).1.relabel (cB hv).1.relabel
        (cB hu).1.relabel (Prec.relabel r3) (Prec.relabel r2) (Prec.relabel r1) my yb (G.in1_R ya)
        (cB hx).2 (cB hw).2 (cB hv).2 (cB hu).2
    · obtain ⟨u, v, w, hu, hv, hw, r1, r2⟩ := Sys.get3 a3 h
      obtain ⟨d, e, f, hd, he, hf, q1, q2⟩ := Sys.get3 b3 h'
      exact h33 a b u.1 v.1 w.1 d.1 e.1 f.1 y K (cA hu).1 (cA hv).1 (cA hw).1 (cB hd).1 (cB he).1 (cB hf).1
        r1 r2 q1 q2 my ya yb (cA hu).2 (cA hv).2 (cA hw).2 (cB hd).2 (cB he).2 (cB hf).2
  · omega

/-- Named statement (proved in `CapCore`; in the notes it rests on the sign core `width4_innerchain2_11_basic`, 2,462
clauses): no nested pair of orbits is contained in all of `a, b, c, d`, one orbit `c` and one orbit `d` in opposite caps. -/
def CoreChainTwo (G : HullGeo Pt) : Prop :=
  ∀ a b c d e f : Pt, Config G a b → InC G a b c → InD G a b d → G.mem e → G.mem f →
    G.Pos G.O e (G.R e) → G.Pos G.O f (G.R f) → ¬ Rot G.toGeo e f → G.In1 e f →
    G.In1 a e → G.In1 b e → G.In1 c e → G.In1 d e → False

/-- Named statement (proved in `CapCore`; in the notes it rests on the sign core `width4_innerantichain3_11_basic`, 4,979
clauses): no three pairwise incomparable orbits are contained in all of `a, b, c, d`. -/
def CoreAntichainThree (G : HullGeo Pt) : Prop :=
  ∀ a b c d e f g : Pt, Config G a b → InC G a b c → InD G a b d → G.mem e → G.mem f → G.mem g →
    G.Pos G.O e (G.R e) → G.Pos G.O f (G.R f) → G.Pos G.O g (G.R g) →
    Incomp G e f → Incomp G e g → Incomp G f g →
    (∀ z, z = e ∨ z = f ∨ z = g → G.In1 a z ∧ G.In1 b z ∧ G.In1 c z ∧ G.In1 d z) → False

/-- **Common core of a mixed four-antichain, from the two named statements.** Under them at most two orbits lie in
all four triangles, and two such orbits are incomparable. -/
theorem common_core_le_two (h2 : CoreChainTwo G) (h3 : CoreAntichainThree G) {a b c d : Pt} (K : Config G a b)
    (hc : InC G a b c) (hd : InD G a b d) (E : List Pt)
    (hm : ∀ x ∈ E, G.mem x ∧ G.Pos G.O x (G.R x)) (ho : E.Pairwise (fun x y => ¬ Rot G.toGeo x y))
    (hin : ∀ x ∈ E, G.In1 a x ∧ G.In1 b x ∧ G.In1 c x ∧ G.In1 d x) :
    E.Pairwise (Incomp G) ∧ E.length ≤ 2 := by
  have hp : E.Pairwise (Incomp G) := by
    refine List.Pairwise.imp_of_mem ?_ ho
    intro x y hx hy hne
    refine ⟨fun h => ?_, fun h => ?_⟩
    · exact h2 a b c d x y K hc hd (hm x hx).1 (hm y hy).1 (hm x hx).2 (hm y hy).2 hne h (hin x hx).1
        (hin x hx).2.1 (hin x hx).2.2.1 (hin x hx).2.2.2
    · exact h2 a b c d y x K hc hd (hm y hy).1 (hm x hx).1 (hm y hy).2 (hm x hx).2
        (fun r => hne r.symm) h (hin y hy).1 (hin y hy).2.1 (hin y hy).2.2.1 (hin y hy).2.2.2
  refine ⟨hp, ?_⟩
  match E, hm, hp, hin with
  | [], _, _, _ => simp
  | [_], _, _, _ => simp
  | [_, _], _, _, _ => simp
  | x :: y :: z :: t, hm, hp, hin =>
    exfalso
    have p1 := List.pairwise_cons.1 hp
    have p2 := List.pairwise_cons.1 p1.2
    refine h3 a b c d x y z K hc hd (hm x (by simp)).1 (hm y (by simp)).1 (hm z (by simp)).1
      (hm x (by simp)).2 (hm y (by simp)).2 (hm z (by simp)).2 (p1.1 y (by simp)) (p1.1 z (by simp))
      (p2.1 z (by simp)) ?_
    rintro w (rfl | rfl | rfl)
    · exact hin _ (by simp)
    · exact hin _ (by simp)
    · exact hin _ (by simp)

#print axioms hull_intersection_general
#print axioms antichain_linear_order
#print axioms parent_width_le_seven
#print axioms common_core_le_two

end ErdosSzekeres.CapOrbit
