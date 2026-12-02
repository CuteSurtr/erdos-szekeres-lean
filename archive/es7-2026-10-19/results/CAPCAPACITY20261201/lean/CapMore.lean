import CapMain

/-!
# Arbitrary centre, restricted size, parent phase, conditional saturation
-/

namespace ErdosSzekeres.CapOrbit

open ErdosSzekeres

/-! ### Statements for an arbitrary point set with a rotation about the origin -/

/-- **Restricted size.** If all points of the set are the centre, points of the two selected orbits or external points,
there are at most thirty-one points. -/
theorem restricted_size (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, T.R p ∈ P) (h7 : ¬ HasConvexNGon 7 P) {a b : Point} (ha : a ∈ P) (hb : b ∈ P)
    (hab : b ∉ H1 T a) (hba : a ∉ H1 T b)
    (hall : ∀ p ∈ P, p = 0 ∨ p ∈ orbF T a ∨ p ∈ orbF T b ∨ External T a b p) : P.card ≤ 31 := by
  classical
  have h24 := external_points_le T P hgp hR h7 ha hb hab hba
  have hsub : P ⊆ ({0} ∪ orbF T a) ∪ (orbF T b ∪ P.filter (fun x => External T a b x)) := by
    intro p hp
    simp only [Finset.mem_union, Finset.mem_singleton, Finset.mem_filter]
    rcases hall p hp with h | h | h | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr h)
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr ⟨hp, h⟩)
  have c1 : (orbF T a).card ≤ 3 := Finset.card_le_three
  have c2 : (orbF T b).card ≤ 3 := Finset.card_le_three
  have u1 := Finset.card_le_card hsub
  have u2 := Finset.card_union_le ({0} ∪ orbF T a) (orbF T b ∪ P.filter (fun x => External T a b x))
  have u3 := Finset.card_union_le ({0} : Finset Point) (orbF T a)
  have u4 := Finset.card_union_le (orbF T b) (P.filter (fun x => External T a b x))
  have u5 : ({0} : Finset Point).card = 1 := Finset.card_singleton 0
  have e : (P.filter (fun x => External T a b x)).card ≤ 24 := by
    convert h24
  omega

open Classical in
/-- The number of orbits of `P` external to the pair `a, b`. -/
noncomputable def externalCount (T : TriRot) (P : Finset Point) (a b : Point) : ℕ :=
  ((P.filter (fun x => External T a b x)).image (orbF T)).card

/-- Named hypothesis (not proved here; in the notes it rests on thirty-five sign cores): if eight orbits are
external to an incomparable pair, the set has no further noncentral orbit. -/
def EightSaturation (T : TriRot) (P : Finset Point) : Prop :=
  ∀ a ∈ P, ∀ b ∈ P, b ∉ H1 T a → a ∉ H1 T b → externalCount T P a b = 8 →
    ∀ p ∈ P, p = 0 ∨ p ∈ orbF T a ∨ p ∈ orbF T b ∨ External T a b p

/-- **Conditional on `EightSaturation`.** A set with at least thirty-two points has at most seven external orbits
for every incomparable pair. -/
theorem external_le_seven_of_saturation (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, T.R p ∈ P) (h7 : ¬ HasConvexNGon 7 P) (hsat : EightSaturation T P) (hcard : 32 ≤ P.card)
    {a b : Point} (ha : a ∈ P) (hb : b ∈ P) (hab : b ∉ H1 T a) (hba : a ∉ H1 T b) :
    externalCount T P a b ≤ 7 := by
  have h8 : externalCount T P a b ≤ 8 := external_orbits_le_eight T P hgp hR h7 ha hb hab hba
  by_contra hn
  have he : externalCount T P a b = 8 := by omega
  have h31 := restricted_size T P hgp hR h7 ha hb hab hba (hsat a ha b hb hab hba he)
  omega

/-! ### Antichains and the hull-intersection lemma in the plane -/

/-- **Hull-intersection lemma.** For pairwise incomparable orbits `a, b, x` of a heptagon-free set with
`x ∈ H(a,b)`, every point of the set in `H(a,x) ∩ H(b,x)` lies in the triangle of `x`. -/
theorem hull_intersection_plane (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, T.R p ∈ P) (h7 : ¬ HasConvexNGon 7 P) {a b x y : Point} (ha : a ∈ P) (hb : b ∈ P)
    (hx : x ∈ P) (hy : y ∈ P) (hab : b ∉ H1 T a) (hba : a ∉ H1 T b) (hax : x ∉ H1 T a) (hxa : a ∉ H1 T x)
    (hbx : x ∉ H1 T b) (hxb : b ∉ H1 T x) (hin : x ∈ H2 T a b) (h1 : y ∈ H2 T a x) (h2 : y ∈ H2 T b x) :
    y ∈ H1 T x := by
  have na : a ≠ 0 := fun e => hba (by rw [e]; exact zero_mem_H1 b)
  have nb : b ≠ 0 := fun e => hab (by rw [e]; exact zero_mem_H1 a)
  have nx : x ≠ 0 := fun e => hax (by rw [e]; exact zero_mem_H1 a)
  exact hull_intersection_general (G := hullGeo T P hgp hR h7) (a := a) (b := b) (x := x) (y := y) ha hb hx hy
    (T.pos a na) (T.pos b nb) (T.pos x nx) ⟨hab, hba⟩ ⟨hax, hxa⟩ ⟨hbx, hxb⟩ hin h1 h2

/-- **Linear betweenness of antichains.** Pairwise incomparable noncentral orbits of a heptagon-free set carry a
strict linear order in which the middle one of three lies in the hull of the outer two. -/
theorem antichain_betweenness (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, T.R p ∈ P) (h7 : ¬ HasConvexNGon 7 P) (S : Finset Point) (hS : S ⊆ P)
    (h0 : (0 : Point) ∉ S) (hinc : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → y ∉ H1 T x) :
    ∃ lt : Point → Point → Prop, (∀ x ∈ S, ¬ lt x x) ∧
      (∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, lt x y → lt y z → lt x z) ∧
      (∀ x ∈ S, ∀ y ∈ S, x ≠ y → lt x y ∨ lt y x) ∧
      (∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, lt x y → lt y z → y ∈ H2 T x z) := by
  obtain ⟨lt, k1, k2, k3, k4⟩ := antichain_linear_order (G := hullGeo T P hgp hR h7) S.toList
    (fun x hx => by
      have hx' := Finset.mem_toList.mp hx
      exact ⟨hS hx', T.pos x (fun e => h0 (by rw [← e]; exact hx'))⟩)
    (by
      refine List.Pairwise.imp_of_mem (R := (· ≠ ·)) ?_ S.nodup_toList
      intro x y hx hy hne
      have hx' := Finset.mem_toList.mp hx
      have hy' := Finset.mem_toList.mp hy
      exact ⟨hinc x hx' y hy' hne, hinc y hy' x hx' (Ne.symm hne)⟩)
  have m : ∀ {x}, x ∈ S → x ∈ S.toList := fun h => Finset.mem_toList.mpr h
  exact ⟨lt, fun x hx => k1 x (m hx), fun x hx y hy z hz => k2 x (m hx) y (m hy) z (m hz),
    fun x hx y hy => k3 x (m hx) y (m hy), fun x hx y hy z hz p q => k4 x (m hx) y (m hy) z (m hz) p q⟩

/-! ### Statements about the two caps of a fixed pair -/

open Classical in
/-- **Both caps together.** For a pair in normal form the two cap families have at most eight orbits in total
(each orbit has exactly one representative counted here). In particular the populations `8+1`, `7+2`, `6+3`, `5+4`
and their exchanges do not occur. -/
theorem cap_pair_count (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P) (hR : ∀ p ∈ P, T.R p ∈ P)
    (h7 : ¬ HasConvexNGon 7 P) {a b : Point} (K : Config (hullGeo T P hgp hR h7) a b) :
    (P.filter (fun x => Ccap (geo T) a b x)).card + (P.filter (fun x => Dcap (geo T) a b x)).card ≤ 8 := by
  have hdis : Disjoint (P.filter (fun x => Ccap (geo T) a b x)) (P.filter (fun x => Dcap (geo T) a b x)) := by
    rw [Finset.disjoint_left]
    intro x hx hy
    obtain ⟨hxP, hxC⟩ := Finset.mem_filter.mp hx
    obtain ⟨_, hxD⟩ := Finset.mem_filter.mp hy
    exact K.neCD (x := x) (y := x) ⟨hxP, hxC⟩ ⟨hxP, hxD⟩ rfl
  rw [← Finset.card_union_of_disjoint hdis]
  have h := ext_list_le_eight K
    (P.filter (fun x => Ccap (geo T) a b x) ∪ P.filter (fun x => Dcap (geo T) a b x)).toList
    (Finset.nodup_toList _) (fun x hx => by
      have hx' := Finset.mem_toList.mp hx
      rcases Finset.mem_union.mp hx' with k | k
      · obtain ⟨hxP, hxC⟩ := Finset.mem_filter.mp k
        exact Or.inl ⟨hxP, hxC⟩
      · obtain ⟨hxP, hxD⟩ := Finset.mem_filter.mp k
        exact Or.inr ⟨hxP, hxD⟩)
  rwa [Finset.length_toList] at h

/-- **Height two.** Three nested orbit triangles cannot occupy one cap. -/
theorem cap_height_two (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P) (hR : ∀ p ∈ P, T.R p ∈ P)
    (h7 : ¬ HasConvexNGon 7 P) {a b x y z : Point} (K : Config (hullGeo T P hgp hR h7) a b)
    (hx : x ∈ P) (hy : y ∈ P) (hz : z ∈ P) (cx : Ccap (geo T) a b x) (cy : Ccap (geo T) a b y)
    (cz : Ccap (geo T) a b z) (nzy : z ≠ y) (nyx : y ≠ x) (hzy : z ∈ H1 T y) (hyx : y ∈ H1 T x) : False :=
  K.heightC ⟨hx, cx⟩ ⟨hy, cy⟩ ⟨hz, cz⟩ ⟨nzy, hzy⟩ ⟨nyx, hyx⟩

/-- **Width four.** Pairwise incomparable orbits of one cap: at most four. -/
theorem cap_width_four (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P) (hR : ∀ p ∈ P, T.R p ∈ P)
    (h7 : ¬ HasConvexNGon 7 P) {a b : Point} (K : Config (hullGeo T P hgp hR h7) a b) (S : Finset Point)
    (hS : ∀ x ∈ S, x ∈ P ∧ Ccap (geo T) a b x) (hinc : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → y ∉ H1 T x) : S.card ≤ 4 := by
  obtain ⟨L, hL⟩ := lift_list (p := Ext (hullGeo T P hgp hR h7) a b) S.toList (fun x hx => by
    exact Or.inl (hS x (Finset.mem_toList.mp hx)))
  have hmem : ∀ u ∈ L, u.1 ∈ S := by
    intro u hu
    have : u.1 ∈ S.toList := by rw [← hL]; exact List.mem_map.2 ⟨u, hu, rfl⟩
    exact Finset.mem_toList.mp this
  have hn : L.Nodup := nodup_of_map_val (by rw [hL]; exact S.nodup_toList)
  have h := (capSys K).no_five (A := L) (k := true) hn
    (fun u hu => by
      have hC : InC (hullGeo T P hgp hR h7) a b u.1 := hS u.1 (hmem u hu)
      cases hc : (capSys K).col u
      · have hD : InD (hullGeo T P hgp hR h7) a b u.1 := capCol_false hc
        exact (K.neCD hC hD rfl).elim
      · rfl)
    (fun u hu v hv hne => by
      rcases (capSys K).trich hne with k | k | k | k
      · exact (hinc v.1 (hmem v hv) u.1 (hmem u hu) (fun e => hne (Subtype.ext e.symm)) k.2).elim
      · exact (hinc u.1 (hmem u hu) v.1 (hmem v hv) (fun e => hne (Subtype.ext e)) k.2).elim
      · exact Or.inl k
      · exact Or.inr k)
  have e : L.length = S.card := by
    rw [← Finset.length_toList, ← hL, List.length_map]
  omega

/-! ### Parent phase -/

theorem Config.incomp {Pt : Type} {G : HullGeo Pt} {a b : Pt} (K : Config G a b) : Incomp G a b := by
  have out : ∀ {u w : Pt}, G.Pos G.O u (G.R u) → G.Pos u w (G.R u) → ¬ G.In1 u w := by
    intro u w nu h hw
    have tp := G.tpos nu
    have := G.half1 (p := u) (q := G.R u) (fun k => G.not23 k) (fun k => G.not13 k) (G.flip tp) hw
    exact this (G.d h)
  exact ⟨out K.na K.hab.t1, fun h => out K.nb K.hab.t2 (G.in1_R h)⟩

/-- **Parent phase.** If the triangle of an orbit `t` contains the hull orbits `a, b` and the point `t` lies in the
closed angular sector from `a` to `b`, then no four incomparable orbits lie in the cap between `a` and `b`. -/
theorem parent_phase (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P) (hR : ∀ p ∈ P, T.R p ∈ P)
    (h7 : ¬ HasConvexNGon 7 P) {a b c1 c2 c3 c4 t : Point} (K : Config (hullGeo T P hgp hR h7) a b)
    (h1 : InC (hullGeo T P hgp hR h7) a b c1) (h2 : InC (hullGeo T P hgp hR h7) a b c2)
    (h3 : InC (hullGeo T P hgp hR h7) a b c3) (h4 : InC (hullGeo T P hgp hR h7) a b c4)
    (p12 : Prec (hullGeo T P hgp hR h7) a b c1 c2) (p23 : Prec (hullGeo T P hgp hR h7) a b c2 c3)
    (p34 : Prec (hullGeo T P hgp hR h7) a b c3 c4) (ht : t ∈ P) (hta : a ∈ H1 T t) (htb : b ∈ H1 T t)
    {l m : ℝ} (hl : 0 ≤ l) (hm : 0 ≤ m) (e : t = l • a + m • b) : False := by
  let G := hullGeo T P hgp hR h7
  have E := fun {x : Point} (h : InC G a b x) => K.extC h
  have p13 := K.prec_trans (E h1) (E h2) (E h3) p12 p23
  have p24 := K.prec_trans (E h2) (E h3) (E h4) p23 p34
  have p14 := K.prec_trans (E h1) (E h2) (E h4) p12 p24
  -- t is noncentral and its orbit is different from those of a and b
  have tz : t ≠ 0 := by
    intro h0
    have ha0 : a ∈ H1 T (0 : Point) := by rw [← h0]; exact hta
    have : a = 0 := by
      have hs : orb T (0 : Point) ⊆ {0} := by
        intro s hs
        simpa [orb] using hs
      have := convexHull_min hs (convex_singleton (0 : Point)) ha0
      simpa using this
    have na := K.na
    rw [this] at na
    exact G.not12 na
  have nt : G.Pos G.O t (G.R t) := T.pos t tz
  have inc := K.incomp
  have hta' : G.In1 t a := hta
  have htb' : G.In1 t b := htb
  have dta : Dis G.toGeo a t := by
    apply dis_of_not_rot
    intro r
    exact inc.1 (r.symm.in1_l htb')
  have dtb : Dis G.toGeo b t := by
    apply dis_of_not_rot
    intro r
    exact inc.2 (r.symm.in1_l hta')
  have ta := tri_of_in1 G ht K.ha nt dta hta'
  have tb := tri_of_in1 G ht K.hb nt dtb htb'
  have tnot : ¬ G.In2 a b t := fun h =>
    G.not13 (G.half2s (p := t) (q := G.R t) ta.t0 ta.t1 ta.t2 tb.t0 tb.t1 tb.t2 h)
  have hlm : 1 < l + m := by
    by_contra hn
    rw [not_lt] at hn
    apply tnot
    change t ∈ H2 T a b
    have ha2 : a ∈ H2 T a b := self_mem_H2_left a b
    have hb2 : b ∈ H2 T a b := self_mem_H2_right a b
    have h02 : (0 : Point) ∈ H2 T a b := zero_mem_H2 a b
    by_cases hz : l + m = 0
    · have l0 : l = 0 := by linarith
      have m0 : m = 0 := by linarith
      rw [e, l0, m0, zero_smul, zero_smul, add_zero]
      exact h02
    · have hp : 0 < l + m := lt_of_le_of_ne (add_nonneg hl hm) (Ne.symm hz)
      have hw : (l / (l + m)) • a + (m / (l + m)) • b ∈ H2 T a b :=
        convex_H2 a b ha2 hb2 (div_nonneg hl hp.le) (div_nonneg hm hp.le) (by rw [← add_div, div_self hz])
      have h := convex_H2 a b hw h02 (a := l + m) (b := 1 - (l + m)) hp.le (by linarith) (by ring)
      rw [smul_zero, add_zero, smul_add, smul_smul, smul_smul, mul_div_cancel₀ _ hz, mul_div_cancel₀ _ hz,
        ← e] at h
      exact h
  -- t is strictly to the right of every chord of the cap chain
  have key : ∀ u v : Point, 0 < orient 0 u v → orient u v a ≤ 0 → orient u v b ≤ 0 → 0 < orient v u t := by
    intro u v h0 hua hub
    have e0 : orient v u t = -(l * orient u v a + m * orient u v b + (1 - l - m) * orient 0 u v) := by
      rw [e]
      simp only [orient, Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul]
      ring
    rw [e0]
    have k1 : l * orient u v a ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hl hua
    have k2 : m * orient u v b ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hm hub
    have k3 : (1 - l - m) * orient 0 u v < 0 := mul_neg_of_neg_of_pos (by linarith) h0
    linarith
  have le_of : ∀ {u v w : Point}, 0 < orient v u w → orient u v w ≤ 0 := by
    intro u v w h
    have := orient_swap12 u v w
    linarith
  have selfa : ∀ u v : Point, orient u v u = 0 := by intro u v; unfold orient; ring
  have selfb : ∀ u v : Point, orient u v v = 0 := by intro u v; unfold orient; ring
  -- chords between cap representatives
  have cc : ∀ {x y : Point}, InC G a b x → InC G a b y → Prec G a b x y →
      (0 < orient y x a) ∧ (0 < orient y x b) ∧ 0 < orient y x t := by
    intro x y hx hy p
    have s1 : 0 < orient a y x := (K.sup_l (E hx) (E hy) p).u0
    have s2 : 0 < orient x b y := (K.sup_rC hx (E hy) p).u0
    have q1 : 0 < orient y x a := by rw [← orient_cycle a y x] at s1; exact s1
    have q2 : 0 < orient y x b := by
      have := orient_cycle x b y
      have h2 := orient_cycle b y x
      rw [← this, ← h2] at s2
      exact s2
    exact ⟨q1, q2, key x y (K.angCC hx hy p) (le_of q1) (le_of q2)⟩
  have ca : ∀ {x : Point}, InC G a b x → 0 < orient x a t := by
    intro x hx
    have c1 : 0 < orient a b x := hx.2.c1
    have o1 : 0 < orient 0 a x := (K.hxa (E hx)).o1
    refine key a x o1 (by rw [selfa]) ?_
    have := orient_swap a b x
    linarith
  have cb : ∀ {x : Point}, InC G a b x → 0 < orient b x t := by
    intro x hx
    have c1 : 0 < orient a b x := hx.2.c1
    have o1 : 0 < orient 0 x b := (ccap_sector (geo T) K.na K.nb K.hab hx.2).2
    refine key x b o1 ?_ (by rw [selfb])
    have h1 := orient_cycle a b x
    have h2 := orient_cycle b x a
    have h3 := orient_swap12 x b a
    have h4 := orient_swap x a b
    have h5 := orient_swap x b a
    linarith
  have ab : 0 < orient b a t := key a b K.hab.o1 (by rw [selfa]) (by rw [selfb])
  have bx : ∀ {x : Point}, InC G a b x → 0 < orient b x a := by
    intro x hx
    have c1 : 0 < orient a b x := hx.2.c1
    rw [orient_cycle]; exact c1
  have rot1 : ∀ {u v w : Point}, 0 < orient u v w → 0 < orient w u v := by
    intro u v w h
    have h1 := orient_cycle u v w
    have h2 := orient_cycle v w u
    linarith
  have bt : ∀ {x y z : Point}, InC G a b x → InC G a b y → InC G a b z → Prec G a b x y → Prec G a b y z →
      0 < orient z y x := by
    intro x y z hx hy hz p q
    have r := K.prec_trans (E hx) (E hy) (E hz) p q
    have s : 0 < orient x z y := (K.btw (E hx) (E hy) (E hz) p q (K.angCC hx hz r)).u0
    have h1 := orient_cycle x z y
    linarith
  have c12 := cc h1 h2 p12
  have c13 := cc h1 h3 p13
  have c14 := cc h1 h4 p14
  have c23 := cc h2 h3 p23
  have c24 := cc h2 h4 p24
  have c34 := cc h3 h4 p34
  have H : Hept (geo T) t b c4 c3 c2 c1 a :=
    ⟨rot1 (cb h4), rot1 (cb h3), rot1 (cb h2), rot1 (cb h1), rot1 ab,
     rot1 c34.2.2, rot1 c24.2.2, rot1 c14.2.2, rot1 (ca h4),
     rot1 c23.2.2, rot1 c13.2.2, rot1 (ca h3),
     rot1 c12.2.2, rot1 (ca h2), rot1 (ca h1),
     rot1 c34.2.1, rot1 c24.2.1, rot1 c14.2.1, bx h4,
     rot1 c23.2.1, rot1 c13.2.1, bx h3,
     rot1 c12.2.1, bx h2, bx h1,
     bt h2 h3 h4 p23 p34, bt h1 h3 h4 p13 p34, c34.1,
     bt h1 h2 h4 p12 p24, c24.1, c14.1,
     bt h1 h2 h3 p12 p23, c23.1, c13.1, c12.1⟩
  exact h7 (hept_convex T ht K.hb h4.1 h3.1 h2.1 h1.1 K.ha H)

/-! ### Arbitrary centre -/

/-- The rotation through 120 degrees about `c`. -/
noncomputable def rotAt (c p : Point) : Point := c + rot120 (p - c)

open Classical in
/-- The orbit of `x` under the rotation about `c`. -/
noncomputable def orbAt (c x : Point) : Finset Point := {x, rotAt c x, rotAt c (rotAt c x)}

/-- `x` is external to the orbit triangles of `a` and `b` with respect to the centre `c`. -/
def ExternalAt (c a b x : Point) : Prop :=
  x ∈ convexHull ℝ ((orbAt c a : Set Point) ∪ (orbAt c b : Set Point)) ∧
    x ∉ convexHull ℝ (orbAt c a : Set Point) ∧ x ∉ convexHull ℝ (orbAt c b : Set Point)

theorem rotAt_sub (c p : Point) : rotAt c p - c = rot120 (p - c) := by
  unfold rotAt; abel

theorem convex_shift {K : Set Point} (hK : Convex ℝ K) (c : Point) : Convex ℝ {z : Point | z - c ∈ K} := by
  intro z hz w hw s t hs ht hst
  have e : s • z + t • w - c = s • (z - c) + t • (w - c) := by
    have h1 : t = 1 - s := by linarith
    subst h1
    funext i
    simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
    ring
  change s • z + t • w - c ∈ K
  rw [e]
  exact hK hz hw hs ht hst

theorem hull_shift {S S' : Set Point} {c z : Point} (hS : ∀ s ∈ S, s - c ∈ S') (h : z ∈ convexHull ℝ S) :
    z - c ∈ convexHull ℝ S' :=
  convexHull_min (t := {z : Point | z - c ∈ convexHull ℝ S'})
    (fun s hs => subset_convexHull ℝ S' (hS s hs)) (convex_shift (convex_convexHull ℝ _) c) h

theorem orbAt_shift (c x : Point) : ∀ s ∈ (orbAt c x : Set Point), s - c ∈ orb T120 (x - c) := by
  intro s hs
  simp only [orbAt, Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff, Set.mem_singleton_iff] at hs
  simp only [orb, Set.mem_insert_iff, Set.mem_singleton_iff]
  rcases hs with rfl | rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr (Or.inl (rotAt_sub c x))
  · refine Or.inr (Or.inr ?_)
    rw [rotAt_sub, rotAt_sub]
    rfl

theorem orb_shift_back (c x : Point) : ∀ s ∈ orb T120 (x - c), s - (-c) ∈ (orbAt c x : Set Point) := by
  intro s hs
  simp only [orb, Set.mem_insert_iff, Set.mem_singleton_iff] at hs
  simp only [orbAt, Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff, Set.mem_singleton_iff]
  have e1 : T120.R (x - c) = rotAt c x - c := (rotAt_sub c x).symm
  have e2 : T120.R (T120.R (x - c)) = rotAt c (rotAt c x) - c := by rw [e1]; exact (rotAt_sub c _).symm
  rcases hs with rfl | rfl | rfl
  · left; abel
  · right; left; rw [e1]; abel
  · right; right; rw [e2]; abel

theorem externalAt_shift {c a b x : Point} (h : ExternalAt c a b x) :
    External T120 (a - c) (b - c) (x - c) := by
  refine ⟨?_, fun k => h.2.1 ?_, fun k => h.2.2 ?_⟩
  · refine hull_shift (S' := orb T120 (a - c) ∪ orb T120 (b - c)) ?_ h.1
    intro s hs
    rcases hs with hs | hs
    · exact Or.inl (orbAt_shift c a s hs)
    · exact Or.inr (orbAt_shift c b s hs)
  · have := hull_shift (orb_shift_back c a) k
    have e : x - c - -c = x := by abel
    rwa [e] at this
  · have := hull_shift (orb_shift_back c b) k
    have e : x - c - -c = x := by abel
    rwa [e] at this

open Classical in
theorem orbAt_image (c x : Point) : (orbAt c x).image (fun p => p - c) = orbF T120 (x - c) := by
  ext p
  simp only [orbAt, orbF, Finset.image_insert, Finset.image_singleton, rotAt_sub]
  rfl

open Classical in
/-- **Main theorem, arbitrary centre.** Let `P` be a finite planar set in general position without convex heptagon,
invariant under the rotation through 120 degrees about `c`. If the orbits of `a, b ∈ P` are incomparable, at most
eight orbits of `P` lie in the hull of the two orbits and in neither of the two triangles. -/
theorem external_orbits_centre (c : Point) (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, rotAt c p ∈ P) (h7 : ¬ HasConvexNGon 7 P) {a b : Point} (ha : a ∈ P) (hb : b ∈ P)
    (hab : b ∉ convexHull ℝ (orbAt c a : Set Point)) (hba : a ∉ convexHull ℝ (orbAt c b : Set Point)) :
    ((P.filter (fun x => ExternalAt c a b x)).image (orbAt c)).card ≤ 8 := by
  let sh : Point → Point := fun p => p - c
  have hinj : Function.Injective sh := fun p q h => sub_left_injective h
  let Q : Finset Point := P.image sh
  have back : ∀ q ∈ Q, q + c ∈ P := by
    intro q hq
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hq
    change p - c + c ∈ P
    rw [sub_add_cancel]; exact hp
  have hgpQ : GeneralPosition Q := by
    rw [generalPosition_iff_orient_ne_zero]
    intro x hx y hy z hz n1 n2 n3 h0
    have key := (generalPosition_iff_orient_ne_zero P).mp hgp (x + c) (back x hx) (y + c) (back y hy)
      (z + c) (back z hz) (fun h => n1 (add_right_cancel h)) (fun h => n2 (add_right_cancel h))
      (fun h => n3 (add_right_cancel h))
    rw [orient_translate] at key
    exact key h0
  have hRQ : ∀ q ∈ Q, T120.R q ∈ Q := by
    intro q hq
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hq
    refine Finset.mem_image.mpr ⟨rotAt c p, hR p hp, ?_⟩
    exact rotAt_sub c p
  have h7Q : ¬ HasConvexNGon 7 Q := by
    rintro ⟨t, ht, hcard, hconv⟩
    apply h7
    have hinj' : Function.Injective (fun q : Point => q + c) := fun p q h => add_right_cancel h
    refine ⟨t.image (fun q => q + c), ?_, ?_, ?_⟩
    · intro p hp
      obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hp
      exact back q (ht hq)
    · rw [Finset.card_image_of_injective _ hinj', hcard]
    · rw [convexPosition_iff] at hconv ⊢
      intro p hp hmem
      obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hp
      apply hconv q hq
      have e : q = (q + c) - c := by abel
      rw [e]
      refine hull_shift ?_ hmem
      rintro s ⟨hs, hne⟩
      obtain ⟨r, hr, rfl⟩ := Finset.mem_image.mp hs
      have e2 : (r + c) - c = r := by abel
      rw [e2, ← e]
      refine ⟨hr, fun h => hne ?_⟩
      have h' : r = q := h
      rw [h']
      exact Set.mem_singleton _
  have hab' : b - c ∉ H1 T120 (a - c) := by
    intro k
    have := hull_shift (orb_shift_back c a) k
    have e : b - c - -c = b := by abel
    rw [e] at this
    exact hab this
  have hba' : a - c ∉ H1 T120 (b - c) := by
    intro k
    have := hull_shift (orb_shift_back c b) k
    have e : a - c - -c = a := by abel
    rw [e] at this
    exact hba this
  have h8 := external_orbits_le_eight T120 Q hgpQ hRQ h7Q (a := a - c) (b := b - c)
    (Finset.mem_image_of_mem sh ha) (Finset.mem_image_of_mem sh hb) hab' hba'
  have hc : ((P.filter (fun x => ExternalAt c a b x)).image (orbAt c)).card =
      (((P.filter (fun x => ExternalAt c a b x)).image (orbAt c)).image (Finset.image sh)).card :=
    (Finset.card_image_of_injective _ (Finset.image_injective hinj)).symm
  rw [hc]
  refine (Finset.card_le_card ?_).trans h8
  intro o ho
  obtain ⟨o', ho', rfl⟩ := Finset.mem_image.mp ho
  obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp ho'
  obtain ⟨hxP, hxE⟩ := Finset.mem_filter.mp hx
  refine Finset.mem_image.mpr ⟨x - c, Finset.mem_filter.mpr ⟨Finset.mem_image_of_mem sh hxP, externalAt_shift hxE⟩, ?_⟩
  exact (orbAt_image c x).symm

#print axioms hull_intersection_plane
#print axioms antichain_betweenness
#print axioms cap_pair_count
#print axioms cap_height_two
#print axioms cap_width_four
#print axioms restricted_size
#print axioms external_le_seven_of_saturation
#print axioms parent_phase
#print axioms external_orbits_centre

end ErdosSzekeres.CapOrbit
