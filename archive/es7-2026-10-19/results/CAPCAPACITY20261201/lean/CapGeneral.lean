import CapSystem

/-!
# Normal form, external orbits, antichains

From an arbitrary incomparable pair to the alternating hexagon with chosen phases; every external orbit has a
representative in one of the two caps; every antichain of orbits has at most eight members.
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type} {G : HullGeo Pt}

/-- `x'` is a point of the orbit of `x`. -/
def Rot (G : Geo Pt) (x x' : Pt) : Prop := x' = x ∨ x' = G.R x ∨ x' = G.R (G.R x)

theorem Rot.refl (G : Geo Pt) (x : Pt) : Rot G x x := Or.inl rfl

theorem Rot.symm {G : Geo Pt} {x x' : Pt} (h : Rot G x x') : Rot G x' x := by
  rcases h with rfl | rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr (Or.inr (G.cube x).symm)
  · exact Or.inr (Or.inl (G.cube x).symm)

theorem Rot.trans {G : Geo Pt} {x y z : Pt} (h : Rot G x y) (h' : Rot G y z) : Rot G x z := by
  rcases h with rfl | rfl | rfl <;> rcases h' with rfl | rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)
  · exact Or.inl (G.cube x)
  · exact Or.inr (Or.inr rfl)
  · exact Or.inl (G.cube x)
  · exact Or.inr (Or.inl (G.cube _))

theorem Rot.in2_l {x x' y z : Pt} (h : Rot G.toGeo x x') (k : G.In2 x' y z) : G.In2 x y z := by
  rcases h with rfl | rfl | rfl
  · exact k
  · exact G.in2_rot k
  · exact G.in2_rot (G.in2_rot k)

theorem Rot.in2_r {x y y' z : Pt} (h : Rot G.toGeo y y') (k : G.In2 x y' z) : G.In2 x y z :=
  G.in2_swap (h.in2_l (G.in2_swap k))

theorem Rot.in2_z {x y z z' : Pt} (h : Rot G.toGeo z z') (k : G.In2 x y z') : G.In2 x y z := by
  rcases h.symm with rfl | rfl | rfl
  · exact k
  · exact G.in2_R k
  · exact G.in2_R (G.in2_R k)

theorem Rot.in1_l {x x' z : Pt} (h : Rot G.toGeo x x') (k : G.In1 x' z) : G.In1 x z := by
  rcases h with rfl | rfl | rfl
  · exact k
  · exact G.in1_rot k
  · exact G.in1_rot (G.in1_rot k)

theorem Rot.in1_z {x z z' : Pt} (h : Rot G.toGeo z z') (k : G.In1 x z') : G.In1 x z := by
  rcases h.symm with rfl | rfl | rfl
  · exact k
  · exact G.in1_R k
  · exact G.in1_R (G.in1_R k)

theorem Rot.mem {x x' : Pt} (h : Rot G.toGeo x x') (m : G.mem x) : G.mem x' := by
  rcases h with rfl | rfl | rfl
  · exact m
  · exact G.memR m
  · exact G.memR (G.memR m)

theorem Rot.npos {x x' : Pt} (h : Rot G.toGeo x x') (n : G.Pos G.O x (G.R x)) :
    G.Pos G.O x' (G.R x') := by
  rcases h with rfl | rfl | rfl
  · exact n
  · exact G.rotP G.RO.symm rfl rfl n
  · exact G.rotP G.RO.symm rfl rfl (G.rotP G.RO.symm rfl rfl n : G.Pos G.O (G.R x) (G.R (G.R x)))

theorem in1_self {x : Pt} (h : G.Pos G.O x (G.R x)) : G.In1 x x :=
  G.tri1 h (fun k => G.not23 k) (G.flipO h) (fun k => G.not23 k)

/-- Neither orbit triangle contains the other orbit. -/
def Incomp (G : HullGeo Pt) (x y : Pt) : Prop := ¬ G.In1 x y ∧ ¬ G.In1 y x

theorem Incomp.symm {x y : Pt} (h : Incomp G x y) : Incomp G y x := ⟨h.2, h.1⟩

theorem Incomp.rot {x x' y y' : Pt} (hx : Rot G.toGeo x x') (hy : Rot G.toGeo y y') (h : Incomp G x y) :
    Incomp G x' y' :=
  ⟨fun k => h.1 (hx.in1_l (hy.in1_z k)), fun k => h.2 (hy.in1_l (hx.in1_z k))⟩

theorem dis_of_not_in1 {x y : Pt} (nx : G.Pos G.O x (G.R x)) (h : ¬ G.In1 x y) : Dis G.toGeo y x := by
  have hs : G.In1 x x := in1_self nx
  refine ⟨fun e => h (by rw [e]; exact hs), fun e => ?_, fun e => ?_⟩
  · exact h (Config.in1_rotz (by rw [e]; exact hs))
  · exact h (Config.in1_rotz (Config.in1_rotz (by rw [e]; exact hs)))

/-- The alternating hexagon of an incomparable pair whose second phase is already in the sector of the first. -/
theorem hx_of_incomp' {a b : Pt} (ma : G.mem a) (mb : G.mem b) (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b)) (o1 : G.Pos G.O a b) (o2 : G.Pos G.O b (G.R a)) (h : Incomp G a b) :
    Hx G.toGeo a b := by
  have hne : a ≠ b := fun e => by rw [e] at o1; exact G.not23 o1
  have aR : a ≠ G.R a := fun e => by rw [← e] at na; exact G.not23 na
  have bR : b ≠ G.R b := fun e => by rw [← e] at nb; exact G.not23 nb
  have bRa : b ≠ G.R a := fun e => by rw [← e] at o2; exact G.not23 o2
  have ro : G.Pos G.O (G.R a) (G.R b) := G.rotP G.RO.symm rfl rfl o1
  refine ⟨o1, o2, ?_, ?_⟩
  · rcases G.gp ma mb (G.memR ma) hne aR bRa with g | g
    · exact g
    · exact (h.1 (G.tri1 na (G.flipO o1) (G.flipO o2) (G.flip g))).elim
  · rcases G.gp mb (G.memR ma) (G.memR mb) bRa bR (fun e => hne (G.Rinj e)) with g | g
    · exact g
    · have k := G.tri1 nb (G.flipO o2) (G.flipO ro) (G.flip g)
      exact (h.2 (Config.in1_rotz k)).elim

/-- A representative of an incomparable orbit in the open sector of `a`. -/
theorem sector_rep {a b : Pt} (na : G.Pos G.O a (G.R a)) (nb : G.Pos G.O b (G.R b)) (h : Incomp G a b) :
    ∃ b', Rot G.toGeo b b' ∧ G.Pos G.O a b' ∧ G.Pos G.O b' (G.R a) := by
  obtain ⟨b', hr, s1, s2⟩ := G.sect na nb
  have hr' : Rot G.toGeo b b' := hr
  refine ⟨b', hr', ?_, s2⟩
  by_cases o : G.Pos G.O a b'
  · exact o
  · rcases G.ray na s2 o s1 with k | k
    · exact (h.2 (hr'.in1_l k)).elim
    · exact (h.1 (hr'.in1_z k)).elim

/-- **Normal form of an incomparable pair.** -/
theorem config_of_incomp {a b : Pt} (ma : G.mem a) (mb : G.mem b) (na : G.Pos G.O a (G.R a))
    (nb : G.Pos G.O b (G.R b)) (h : Incomp G a b) : ∃ b', Rot G.toGeo b b' ∧ Config G a b' := by
  obtain ⟨b', hr, o1, o2⟩ := sector_rep na nb h
  exact ⟨b', hr, ma, hr.mem mb, hx_of_incomp' ma (hr.mem mb) na (hr.npos nb) o1 o2
    (h.rot (Rot.refl _ a) hr)⟩

/-- A point outside the triangle of `a` has a rotation strictly beyond the edge `a, R a`. -/
theorem beyond {a x : Pt} (na : G.Pos G.O a (G.R a)) (h : ¬ G.In1 a x) :
    ∃ x', Rot G.toGeo x x' ∧ G.Pos a x' (G.R a) := by
  have conv : ∀ {w : Pt}, G.Pos (G.R a) a w → G.Pos a w (G.R a) := fun k => G.c k
  by_cases h0 : G.Pos (G.R a) a x
  · exact ⟨x, Or.inl rfl, conv h0⟩
  · by_cases h1 : G.Pos (G.R a) a (G.R x)
    · exact ⟨G.R x, Or.inr (Or.inl rfl), conv h1⟩
    · by_cases h2 : G.Pos (G.R a) a (G.R (G.R x))
      · exact ⟨G.R (G.R x), Or.inr (Or.inr rfl), conv h2⟩
      · exact (h (G.tri3 na h0 h1 h2)).elim

/-- **Cap decomposition.** An orbit inside the hexagon and inside neither endpoint triangle has a representative
in one of the two open caps. -/
theorem ext_of_external {a b x : Pt} (K : Config G a b) (mx : G.mem x) (h2 : G.In2 a b x)
    (ha : ¬ G.In1 a x) (hb : ¬ G.In1 b x) : ∃ x', Rot G.toGeo x x' ∧ Ext G a b x' := by
  have da := dis_of_not_in1 K.na ha
  have db := dis_of_not_in1 K.nb hb
  have s0 := sup_of_in2 G K.ha K.hb mx K.na K.nb K.hab da db h2
  obtain ⟨y, hr, hy⟩ := beyond K.na ha
  have my := hr.mem mx
  have sy : Sup G.toGeo a b y := by
    rcases hr with rfl | rfl | rfl
    · exact s0
    · exact s0.rot
    · exact s0.rot.rot
  have hby : ¬ G.In1 b y := fun k => hb (hr.in1_z k)
  have hear := ear G.toGeo K.na K.nb K.hab sy hy
  refine ⟨y, hr, ?_⟩
  by_cases k0 : G.Pos (G.R b) b y
  · exact Or.inr ⟨my, sy.v0, G.c k0, hy⟩
  · by_cases k1 : G.Pos (G.R b) b (G.R y)
    · left
      refine ⟨my, sy.u0, hy, ?_⟩
      have r1 : G.Pos (G.R (G.R b)) (G.R b) (G.R (G.R y)) := G.rotP rfl rfl rfl k1
      have r2 : G.Pos b (G.R (G.R b)) y := G.rotP (G.cube b).symm rfl (G.cube y).symm r1
      exact r2
    · by_cases k2 : G.Pos (G.R b) b (G.R (G.R y))
      · have r1 : G.Pos (G.R (G.R b)) (G.R b) y := G.rotP rfl rfl (G.cube y).symm k2
        exact (G.flip hear r1).elim
      · exact (hby (G.tri3 K.nb k0 k1 k2)).elim

/-- Conversely a cap representative is external. -/
theorem external_of_ext {a b x : Pt} (K : Config G a b) (h : Ext G a b x) : ¬ G.In1 a x ∧ ¬ G.In1 b x := by
  have out : ∀ {u w : Pt}, G.Pos G.O u (G.R u) → G.Pos u w (G.R u) → ¬ G.In1 u w := by
    intro u w nu h hw
    have tp := G.tpos nu
    have := G.half1 (p := u) (q := G.R u) (fun k => G.not23 k) (fun k => G.not13 k) (G.flip tp) hw
    exact this (G.d h)
  rcases h with h | h
  · refine ⟨out K.na h.2.c2, fun k => ?_⟩
    have h1 : G.Pos b (G.R x) (G.R b) := G.c (G.rotP rfl (G.cube b).symm rfl h.2.c3 : G.Pos (G.R b) b (G.R x))
    exact out K.nb h1 (G.in1_R k)
  · exact ⟨out K.na h.2.d3, out K.nb h.2.d2⟩

/-- Of three pairwise incomparable orbits one lies in the hull of the other two. -/
theorem three_any {u v w : Pt} (mu : G.mem u) (mv : G.mem v) (mw : G.mem w)
    (nu : G.Pos G.O u (G.R u)) (nv : G.Pos G.O v (G.R v)) (nw : G.Pos G.O w (G.R w))
    (uv : Incomp G u v) (uw : Incomp G u w) (vw : Incomp G v w) :
    G.In2 u w v ∨ G.In2 u v w ∨ G.In2 v w u := by
  obtain ⟨v', hv, v1, v2⟩ := sector_rep nu nv uv
  obtain ⟨w', hw, w1, w2⟩ := sector_rep nu nw uw
  have vw' := vw.rot hv hw
  have mv' := hv.mem mv
  have mw' := hw.mem mw
  have nv' := hv.npos nv
  have nw' := hw.npos nw
  have back : G.In2 u w' v' ∨ G.In2 u v' w' ∨ G.In2 v' w' u → G.In2 u w v ∨ G.In2 u v w ∨ G.In2 v w u := by
    rintro (h | h | h)
    · exact Or.inl (hw.in2_r (hv.in2_z h))
    · exact Or.inr (Or.inl (hv.in2_r (hw.in2_z h)))
    · exact Or.inr (Or.inr (hv.in2_l (hw.in2_r h)))
  apply back
  by_cases o : G.Pos G.O v' w'
  · exact three_hull G mu mv' mw' nu nv' nw' v1 o w2 w1 v2 (G.next nu v1 v2 w1 w2 o)
  · by_cases o' : G.Pos G.O w' v'
    · rcases three_hull G mu mw' mv' nu nw' nv' w1 o' v2 v1 w2 (G.next nu w1 w2 v1 v2 o') with h | h | h
      · exact Or.inr (Or.inl h)
      · exact Or.inl h
      · exact Or.inr (Or.inr (G.in2_swap h))
    · rcases G.ray v2 w2 o o' with k | k
      · exact (vw'.2 k).elim
      · exact (vw'.1 k).elim

/-- A pair of members whose hull contains all members of an antichain. -/
theorem extreme_pair : ∀ (F : List Pt), (∀ x ∈ F, G.mem x ∧ G.Pos G.O x (G.R x)) →
    F.Pairwise (Incomp G) → 2 ≤ F.length →
    ∃ a b, a ∈ F ∧ b ∈ F ∧ Incomp G a b ∧ ∀ x ∈ F, G.In2 a b x
  | [], _, _, h => by simp at h
  | [_], _, _, h => by simp at h
  | [x, y], _, hp, _ => by
    have hp' := List.pairwise_cons.1 hp
    refine ⟨x, y, by simp, by simp, hp'.1 y (by simp), ?_⟩
    intro z hz
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl
    · exact G.in2_left _ _
    · exact G.in2_right _ _
  | x :: y :: z :: t, hm, hp, _ => by
    have hp' := List.pairwise_cons.1 hp
    obtain ⟨a, b, ha, hb, hab, hall⟩ := extreme_pair (y :: z :: t)
      (fun w hw => hm w (List.mem_cons_of_mem _ hw)) hp'.2 (by simp)
    have ha' : a ∈ x :: y :: z :: t := List.mem_cons_of_mem _ ha
    have hb' : b ∈ x :: y :: z :: t := List.mem_cons_of_mem _ hb
    have hx : x ∈ x :: y :: z :: t := List.mem_cons_self
    have xa := hp'.1 a ha
    have xb := hp'.1 b hb
    rcases three_any (hm a ha').1 (hm b hb').1 (hm x hx).1 (hm a ha').2 (hm b hb').2 (hm x hx).2
        hab xa.symm xb.symm with h | h | h
    · -- b inside the hull of a, x
      refine ⟨a, x, ha', hx, xa.symm, ?_⟩
      intro w hw
      rcases List.mem_cons.1 hw with rfl | hw
      · exact G.in2_right _ _
      · exact G.in2_mono (G.in2_left a x) h (hall w hw)
    · refine ⟨a, b, ha', hb', hab, ?_⟩
      intro w hw
      rcases List.mem_cons.1 hw with rfl | hw
      · exact h
      · exact hall w hw
    · -- a inside the hull of b, x
      refine ⟨b, x, hb', hx, xb.symm, ?_⟩
      intro w hw
      rcases List.mem_cons.1 hw with rfl | hw
      · exact G.in2_right _ _
      · exact G.in2_mono h (G.in2_left b x) (hall w hw)

theorem pw_mem {r : Pt → Pt → Prop} (hs : ∀ {x y}, r x y → r y x) : ∀ {F : List Pt}, F.Pairwise r →
    ∀ {x y : Pt}, x ∈ F → y ∈ F → x ≠ y → r x y
  | [], _, _, _, hx, _, _ => by simp at hx
  | z :: t, hp, x, y, hx, hy, hne => by
    have hp' := List.pairwise_cons.1 hp
    rcases List.mem_cons.1 hx with ex | hx
    · rcases List.mem_cons.1 hy with ey | hy
      · exact (hne (ex.trans ey.symm)).elim
      · rw [ex]; exact hp'.1 y hy
    · rcases List.mem_cons.1 hy with ey | hy
      · rw [ey]; exact hs (hp'.1 x hx)
      · exact pw_mem hs hp'.2 hx hy hne

theorem two_le {a b : Pt} : ∀ {L : List Pt}, L.Nodup → (∀ x ∈ L, x = a ∨ x = b) → L.length ≤ 2
  | [], _, _ => by simp
  | [_], _, _ => by simp
  | [_, _], _, _ => by simp
  | x :: y :: z :: t, hn, h => by
    exfalso
    have h1 := List.nodup_cons.1 hn
    have h2 := List.nodup_cons.1 h1.2
    have xy : x ≠ y := fun e => h1.1 (by rw [e]; simp)
    have xz : x ≠ z := fun e => h1.1 (by rw [e]; simp)
    have yz : y ≠ z := fun e => h2.1 (by rw [e]; simp)
    rcases h x (by simp) with ex | ex <;> rcases h y (by simp) with ey | ey <;>
      rcases h z (by simp) with ez | ez
    · exact xy (ex.trans ey.symm)
    · exact xy (ex.trans ey.symm)
    · exact xz (ex.trans ez.symm)
    · exact yz (ey.trans ez.symm)
    · exact yz (ey.trans ez.symm)
    · exact xz (ex.trans ez.symm)
    · exact xy (ex.trans ey.symm)
    · exact xy (ex.trans ey.symm)

/-- Representatives of an antichain with respect to a pair of its members that spans the hull. -/
theorem antichain_reps (F : List Pt) (hm : ∀ x ∈ F, G.mem x ∧ G.Pos G.O x (G.R x))
    (hp : F.Pairwise (Incomp G)) (hl : 2 ≤ F.length) :
    ∃ a b : Pt, ∃ K : Config G a b, a ∈ F ∧ (∃ b0 ∈ F, Rot G.toGeo b0 b) ∧
      ∃ L' : List {x : Pt // Ext G a b x}, L'.Nodup ∧ F.length ≤ L'.length + 2 ∧
        (∀ u ∈ L', ∀ v ∈ L', ¬ (capSys K).sub u v) ∧ ∀ u ∈ L', ∃ x ∈ F, Rot G.toGeo x u.1 := by
  obtain ⟨a, b, ha, hb, hab, hall⟩ := extreme_pair F hm hp hl
  obtain ⟨b', hr, K⟩ := config_of_incomp (hm a ha).1 (hm b hb).1 (hm a ha).2 (hm b hb).2 hab
  have hnd : F.Nodup := List.Pairwise.imp_of_mem (R := Incomp G)
    (fun {x y} hx _ h e => h.1 (by rw [← e]; exact in1_self (hm x hx).2)) hp
  let p : Pt → Bool := fun x => @decide (x = a ∨ x = b) (Classical.propDecidable _)
  have pt : ∀ {x}, p x = true → x = a ∨ x = b := fun h => @of_decide_eq_true _ (Classical.propDecidable _) h
  have pf : ∀ {x}, p x = false → ¬ (x = a ∨ x = b) := fun h => @of_decide_eq_false _ (Classical.propDecidable _) h
  have hlen := Sys.length_split p F
  have h2 : (F.filter p).length ≤ 2 := two_le (a := a) (b := b) (hnd.filter _)
    (fun x hx => pt (List.mem_filter.1 hx).2)
  -- representatives of the others
  have ex : ∀ x, x ∈ F.filter (fun x => !p x) → ∃ x', Rot G.toGeo x x' ∧ Ext G a b' x' := by
    intro x hx
    have hx' := List.mem_filter.1 hx
    have hnp : p x = false := by
      have := hx'.2
      cases h : p x
      · rfl
      · rw [h] at this; simp at this
    have hne := pf hnp
    have xa : Incomp G x a := pw_mem (fun h => h.symm) hp hx'.1 ha (fun e => hne (Or.inl e))
    have xb : Incomp G x b := pw_mem (fun h => h.symm) hp hx'.1 hb (fun e => hne (Or.inr e))
    have xb' : Incomp G x b' := xb.rot (Rot.refl _ x) hr
    exact ext_of_external K (hm x hx'.1).1 (hr.symm.in2_r (hall x hx'.1)) xa.2 xb'.2
  let f : Pt → Pt := fun x => @dite _ (∃ x', Rot G.toGeo x x' ∧ Ext G a b' x') (Classical.propDecidable _)
    (fun h => Classical.choose h) (fun _ => x)
  have fs : ∀ x, x ∈ F.filter (fun x => !p x) → Rot G.toGeo x (f x) ∧ Ext G a b' (f x) := by
    intro x hx
    have h := ex x hx
    have e : f x = Classical.choose h := dif_pos h
    rw [e]
    exact Classical.choose_spec h
  obtain ⟨L', hL'⟩ := lift_list (p := Ext G a b') ((F.filter (fun x => !p x)).map f) (by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hy
    exact (fs x hx).2)
  have inc : ∀ x, x ∈ F.filter (fun x => !p x) → ∀ y, y ∈ F.filter (fun x => !p x) → x ≠ y →
      Incomp G (f x) (f y) := by
    intro x hx y hy hne
    exact (pw_mem (fun h => h.symm) hp (List.mem_filter.1 hx).1 (List.mem_filter.1 hy).1 hne).rot
      (fs x hx).1 (fs y hy).1
  have hself : ∀ x, x ∈ F.filter (fun x => !p x) → G.In1 (f x) (f x) := by
    intro x hx
    exact in1_self ((fs x hx).1.npos (hm x (List.mem_filter.1 hx).1).2)
  have nd' : ((F.filter (fun x => !p x)).map f).Nodup := by
    apply List.pairwise_map.2
    refine List.Pairwise.imp_of_mem (R := (· ≠ ·)) ?_ (hnd.filter _)
    intro x y hx hy hne e
    exact (inc x hx y hy hne).1 (by rw [← e]; exact hself x hx)
  have back : ∀ u ∈ L', ∃ x ∈ F.filter (fun x => !p x), f x = u.1 := by
    intro u hu
    have hu' : u.1 ∈ (F.filter (fun x => !p x)).map f := by
      rw [← hL']; exact List.mem_map.2 ⟨u, hu, rfl⟩
    obtain ⟨x, hx, ex⟩ := List.mem_map.1 hu'
    exact ⟨x, hx, ex⟩
  refine ⟨a, b', K, ha, ⟨b, hb, hr⟩, L', nodup_of_map_val (by rw [hL']; exact nd'), ?_, ?_, ?_⟩
  · have h3 : ((F.filter (fun x => !p x)).map f).length = L'.length := by rw [← hL', List.length_map]
    rw [List.length_map] at h3
    omega
  · intro u hu v hv s
    obtain ⟨x, hx, ex⟩ := back u hu
    obtain ⟨y, hy, ey⟩ := back v hv
    have hs : G.In1 v.1 u.1 := s.2
    rw [← ex, ← ey] at hs
    by_cases e : x = y
    · exact s.1 (by rw [← ex, ← ey, e])
    · exact (inc x hx y hy e).2 hs
  · intro u hu
    obtain ⟨x, hx, ex⟩ := back u hu
    exact ⟨x, (List.mem_filter.1 hx).1, by rw [← ex]; exact (fs x hx).1⟩

/-- **Antichains of orbits have at most eight members.** -/
theorem antichain_le_eight (F : List Pt) (hm : ∀ x ∈ F, G.mem x ∧ G.Pos G.O x (G.R x))
    (hp : F.Pairwise (Incomp G)) : F.length ≤ 8 := by
  by_cases hl : 2 ≤ F.length
  · obtain ⟨a, b, K, _, _, L', hn, hlen, hns, _⟩ := antichain_reps F hm hp hl
    have h6 := (capSys K).antichain_le_six L' hn hns
    omega
  · omega

#print axioms antichain_le_eight
#print axioms config_of_incomp
#print axioms ext_of_external

end ErdosSzekeres.CapOrbit
