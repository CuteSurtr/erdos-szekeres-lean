import Es7NearMiss.CheckSound
import ErdosSzekeres.Basic
import ErdosSzekeres.OrientationGeometry
import ErdosSzekeres.Suk.TriangleMembership

/-!
# From the check to the definitions of the project library

`exact_of_check`: a record whose check evaluates to `true` is in general position
(`ErdosSzekeres.GeneralPosition`), and its seven-point subsets in convex position
(`ErdosSzekeres.ConvexPosition`, real plane) are exactly the listed ones.
-/

namespace NearMiss

open ErdosSzekeres

/-! ## The statement -/

/-- The point of the real plane with the given integer coordinates. -/
def toPoint (q : ℤ × ℤ) : Point := ![(q.1 : ℝ), (q.2 : ℝ)]

/-- The points of a record, as a finite set of points of the real plane. -/
noncomputable def pointSet (r : Record) : Finset Point := by
  classical exact (r.rows.map toPoint).toFinset

/-- The points of a record with the given zero-based row numbers. -/
noncomputable def polySet (r : Record) (h : List ℕ) : Finset Point := by
  classical exact (h.map fun i => toPoint (r.rows.getD i (0, 0))).toFinset

/-- The meaning of a successful check: the rows are different points in general position, and the
seven-point subsets in convex position are exactly the listed ones, each listed once. -/
structure Exact (r : Record) : Prop where
  card : (pointSet r).card = r.rows.length
  general : GeneralPosition (pointSet r)
  index : ∀ h ∈ r.polys, h.length = 7 ∧ ∀ i ∈ h, i < r.rows.length
  heptagons : ∀ T : Finset Point,
    (T ⊆ pointSet r ∧ T.card = 7 ∧ ConvexPosition T) ↔ ∃ h ∈ r.polys, T = polySet r h
  number : Set.ncard {T : Finset Point | T ⊆ pointSet r ∧ T.card = 7 ∧ ConvexPosition T} =
    r.polys.length

/-! ## The translation -/

/-- A translated lattice point as a point of the plane. -/
def phi (s : ℕ) (q : NP) : Point := ![(q.1 : ℝ) - s, (q.2 : ℝ) - s]

theorem phi_shiftPt {s : ℕ} {q : ℤ × ℤ} (h : q.1.natAbs ≤ s ∧ q.2.natAbs ≤ s) :
    phi s (shiftPt s q) = toPoint q := by
  obtain ⟨n1, hn1⟩ : ∃ n : ℕ, (q.1 + (s : ℤ)).toNat = n := ⟨_, rfl⟩
  obtain ⟨n2, hn2⟩ : ∃ n : ℕ, (q.2 + (s : ℤ)).toNat = n := ⟨_, rfl⟩
  have h1 : (n1 : ℤ) = q.1 + s := by omega
  have h2 : (n2 : ℤ) = q.2 + s := by omega
  have e1 : (n1 : ℝ) = (q.1 : ℝ) + s := by exact_mod_cast h1
  have e2 : (n2 : ℝ) = (q.2 : ℝ) + s := by exact_mod_cast h2
  unfold phi shiftPt toPoint
  dsimp only
  rw [hn1, hn2, e1, e2, add_sub_cancel_right, add_sub_cancel_right]

theorem orient_phi (s : ℕ) (a b c : NP) :
    orient (phi s a) (phi s b) (phi s c) = (oz a b c : ℝ) := by
  have h0 : ∀ q : NP, phi s q 0 = (q.1 : ℝ) - s := fun _ => rfl
  have h1 : ∀ q : NP, phi s q 1 = (q.2 : ℝ) - s := fun _ => rfl
  simp only [orient, oz, h0, h1]
  push_cast
  ring

theorem phi_inj {s : ℕ} {a b : NP} (h : phi s a = phi s b) : a = b := by
  have h0 : (a.1 : ℝ) - s = (b.1 : ℝ) - s := congrFun h 0
  have h1 : (a.2 : ℝ) - s = (b.2 : ℝ) - s := congrFun h 1
  exact Prod.ext (by exact_mod_cast sub_left_inj.mp h0) (by exact_mod_cast sub_left_inj.mp h1)

theorem oz_ne_zero_of_comparable {L : List NP} (h : Comparable L) {a b c : NP} (ha : a ∈ L)
    (hb : b ∈ L) (hc : c ∈ L) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : oz a b c ≠ 0 := by
  rcases h a ha b hb c hc hab hac hbc with h1 | h1
  · rw [opos_iff] at h1; omega
  · rw [opos_iff, oz_swap23] at h1; omega

/-- Points in convex position satisfy the four-point sign condition. -/
theorem convexSigns_of_convexPosition {s : ℕ} {L U : List NP} (hcomp : Comparable L)
    (hUL : ∀ x ∈ U, x ∈ L) {T : Finset Point} (hT : ∀ x ∈ U, phi s x ∈ T)
    (hconv : ConvexPosition T) : ConvexSigns U := by
  intro p hp a ha b hb c hc h1 h2 h3
  by_contra hneg
  have hpa := (ne_of_opos h1).1
  have hpb := (ne_of_opos h1).2.1
  have hab := (ne_of_opos h1).2.2
  have hac := (ne_of_opos h2).2.2
  have hbc := (ne_of_opos h3).2.2
  rw [opos_iff] at h1 h2 h3
  have hneg' : oz a b c < 0 := by
    rw [opos_iff, not_lt] at hneg
    exact lt_of_le_of_ne hneg
      (oz_ne_zero_of_comparable hcomp (hUL a ha) (hUL b hb) (hUL c hc) hab hac hbc)
  have hpac : orient (phi s p) (phi s a) (phi s c) ≠ 0 := by
    rw [orient_phi]; exact_mod_cast h2.ne'
  have hmem : phi s b ∈ convexHull ℝ ({phi s p, phi s a, phi s c} : Set Point) := by
    rw [Suk.mem_triangle_iff_orient_products _ _ _ _ hpac, orient_phi, orient_phi, orient_phi,
      orient_phi]
    have q1 : (0 : ℝ) < oz p a c := by exact_mod_cast h2
    have q2 : (0 : ℝ) < oz p a b := by exact_mod_cast h1
    have q3 : (0 : ℝ) < oz a c b := by rw [oz_swap23]; exact_mod_cast neg_pos.mpr hneg'
    have q4 : (0 : ℝ) < oz c p b := by
      rw [show oz c p b = oz p b c by rw [oz_cycle, oz_cycle]]; exact_mod_cast h3
    refine ⟨?_, ?_, ?_⟩ <;> positivity
  have hsub : ({phi s p, phi s a, phi s c} : Set Point) ⊆ (T : Set Point) \ {phi s b} := by
    intro x hx
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx
    rcases hx with rfl | rfl | rfl
    · exact ⟨hT p hp, fun h => hpb (phi_inj h)⟩
    · exact ⟨hT a ha, fun h => hab (phi_inj h)⟩
    · exact ⟨hT c hc, fun h => hbc (phi_inj h).symm⟩
  exact (convexPosition_iff _).mp hconv (phi s b) (hT b hb) (convexHull_mono hsub hmem)

/-! ## The theorem -/

section
variable {r : Record} {a : Aux}

theorem map_toPoint (F : CheckFacts r a) :
    r.rows.map toPoint = (r.rows.map (shiftPt a.s)).map (phi a.s) := by
  rw [List.map_map]
  exact List.map_congr_left fun q hq => (phi_shiftPt (F.rows q hq)).symm

theorem mem_pointSet (F : CheckFacts r a) (x : Point) :
    x ∈ pointSet r ↔ ∃ y ∈ a.L, phi a.s y = x := by
  unfold pointSet
  rw [List.mem_toFinset, map_toPoint F, List.mem_map]
  simp only [F.perm.mem_iff]

theorem card_pointSet (F : CheckFacts r a) : (pointSet r).card = r.rows.length := by
  classical
  unfold pointSet
  rw [map_toPoint F, List.toFinset_card_of_nodup, List.length_map, List.length_map]
  exact (F.perm.nodup_iff.mp F.nodup).map fun _ _ h => phi_inj h

theorem general_pointSet (F : CheckFacts r a) : GeneralPosition (pointSet r) := by
  rw [generalPosition_iff_orient_ne_zero]
  intro x hx y hy z hz hxy hxz hyz
  rw [mem_pointSet F] at hx hy hz
  obtain ⟨u, hu, rfl⟩ := hx
  obtain ⟨v, hv, rfl⟩ := hy
  obtain ⟨t, ht, rfl⟩ := hz
  rw [orient_phi]
  exact_mod_cast oz_ne_zero_of_comparable F.comp hu hv ht (fun h => hxy (congrArg _ h))
    (fun h => hxz (congrArg _ h)) (fun h => hyz (congrArg _ h))

/-- The vertices of a listed polygon as translated lattice points. -/
def polyNP (r : Record) (a : Aux) (h : List ℕ) : List NP :=
  h.map fun i => (r.rows.map (shiftPt a.s)).getD i (0, 0)

theorem polyPts_eq : polyPts (r.rows.map (shiftPt a.s)) r.polys = r.polys.map (polyNP r a) := rfl

theorem polySet_eq (F : CheckFacts r a) {h : List ℕ} (hh : h ∈ r.polys) (x : Point) :
    x ∈ polySet r h ↔ ∃ v ∈ polyNP r a h, phi a.s v = x := by
  unfold polySet polyNP
  rw [List.mem_toFinset]
  simp only [List.mem_map, exists_exists_and_eq_and]
  refine exists_congr fun i => and_congr_right fun hi => ?_
  have hlt := F.index h hh i hi
  have e : phi a.s ((r.rows.map (shiftPt a.s)).getD i (0, 0)) =
      toPoint (r.rows.getD i (0, 0)) := by
    have hlt' : i < (r.rows.map (shiftPt a.s)).length := by rw [List.length_map]; exact hlt
    rw [List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlt',
      List.getElem?_eq_getElem hlt, Option.getD_some, Option.getD_some, List.getElem_map]
    exact phi_shiftPt (F.rows _ (List.getElem_mem hlt))
  rw [e]

theorem polySet_eq_toFinset (F : CheckFacts r a) {h : List ℕ} (hh : h ∈ r.polys) [DecidableEq Point] :
    polySet r h = ((polyNP r a h).map (phi a.s)).toFinset := by
  ext x
  rw [polySet_eq F hh, List.mem_toFinset, List.mem_map]

theorem polyFacts (F : CheckFacts r a) {h : List ℕ} (hh : h ∈ r.polys) :
    PolyFacts a.L (polyNP r a h) :=
  F.polys _ (by rw [polyPts_eq]; exact List.mem_map_of_mem hh)

theorem polySet_spec (F : CheckFacts r a) {h : List ℕ} (hh : h ∈ r.polys) :
    polySet r h ⊆ pointSet r ∧ (polySet r h).card = 7 ∧ ConvexPosition (polySet r h) := by
  classical
  have P := polyFacts F hh
  refine ⟨?_, ?_, ?_⟩
  · intro x hx
    rw [polySet_eq F hh] at hx
    obtain ⟨v, hv, rfl⟩ := hx
    rw [mem_pointSet F]
    exact ⟨v, P.mem v hv, rfl⟩
  · rw [polySet_eq_toFinset F hh, List.toFinset_card_of_nodup (P.nodup.map fun _ _ h => phi_inj h),
      List.length_map, P.size]
  · apply Suk.convexPosition_of_strict_supports
    intro x hx
    rw [polySet_eq F hh] at hx
    obtain ⟨v, hv, rfl⟩ := hx
    obtain ⟨b, c, hbc⟩ := P.support v hv
    refine ⟨phi a.s v + phi a.s c - phi a.s b, ?_⟩
    intro y hy hne
    rw [polySet_eq F hh] at hy
    obtain ⟨u, hu, rfl⟩ := hy
    rw [Suk.orient_support_sum, orient_phi, orient_phi]
    exact_mod_cast hbc u hu fun h => hne (congrArg _ h)

theorem eq_polySet (F : CheckFacts r a) {T : Finset Point} (hT : T ⊆ pointSet r) (hcard : T.card = 7)
    (hconv : ConvexPosition T) : ∃ h ∈ r.polys, T = polySet r h := by
  classical
  set U : List NP := a.L.filter fun y => decide (phi a.s y ∈ T) with hU
  have hmemU : ∀ y, y ∈ U ↔ y ∈ a.L ∧ phi a.s y ∈ T := fun y => by
    rw [hU, List.mem_filter, decide_eq_true_iff]
  have hnd : U.Nodup := F.nodup.filter _
  have himg : (U.map (phi a.s)).toFinset = T := by
    ext x
    rw [List.mem_toFinset, List.mem_map]
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ((hmemU y).mp hy).2
    · intro hx
      obtain ⟨y, hy, rfl⟩ := (mem_pointSet F x).mp (hT hx)
      exact ⟨y, (hmemU y).mpr ⟨hy, hx⟩, rfl⟩
  have hlen : U.length = 7 := by
    have h1 := congrArg Finset.card himg
    rw [List.toFinset_card_of_nodup (hnd.map fun _ _ h => phi_inj h), List.length_map, hcard] at h1
    exact h1
  have hUL : ∀ x ∈ U, x ∈ a.L := fun x hx => ((hmemU x).mp hx).1
  have hsigns : ConvexSigns U :=
    convexSigns_of_convexPosition F.comp hUL (fun x hx => ((hmemU x).mp hx).2) hconv
  obtain ⟨H, hH, hHU⟩ := F.complete U hnd hUL hsigns hlen
  rw [polyPts_eq, List.mem_map] at hH
  obtain ⟨h, hh, rfl⟩ := hH
  refine ⟨h, hh, ?_⟩
  have hsub : polySet r h ⊆ T := by
    intro x hx
    rw [polySet_eq F hh] at hx
    obtain ⟨v, hv, rfl⟩ := hx
    exact ((hmemU v).mp (hHU v hv)).2
  exact (Finset.eq_of_subset_of_card_le hsub (by rw [hcard, (polySet_spec F hh).2.1])).symm

theorem polySets_nodup (F : CheckFacts r a) : (r.polys.map (polySet r)).Nodup := by
  have hd := F.distinct
  rw [polyPts_eq, List.pairwise_map] at hd
  rw [List.Nodup, List.pairwise_map]
  refine hd.imp_of_mem fun {h k} hh hk hhk heq => ?_
  obtain ⟨v, hv, hvk⟩ := hhk
  have hx : phi a.s v ∈ polySet r h := (polySet_eq F hh _).mpr ⟨v, hv, rfl⟩
  rw [heq, polySet_eq F hk] at hx
  obtain ⟨u, hu, huv⟩ := hx
  exact hvk (phi_inj huv ▸ hu)

end

/-- **Soundness of the check.** -/
theorem exact_of_check {r : Record} {a : Aux} (h : check r a = true) : Exact r := by
  classical
  have F := check_sound h
  have hiff : ∀ T : Finset Point,
      (T ⊆ pointSet r ∧ T.card = 7 ∧ ConvexPosition T) ↔ ∃ h ∈ r.polys, T = polySet r h := by
    intro T
    constructor
    · rintro ⟨h1, h2, h3⟩
      exact eq_polySet F h1 h2 h3
    · rintro ⟨h, hh, rfl⟩
      exact polySet_spec F hh
  refine ⟨card_pointSet F, general_pointSet F, fun p hp => ⟨?_, F.index p hp⟩, hiff, ?_⟩
  · have := (polyFacts F hp).size
    rwa [polyNP, List.length_map] at this
  · have hset : {T : Finset Point | T ⊆ pointSet r ∧ T.card = 7 ∧ ConvexPosition T} =
        ((r.polys.map (polySet r)).toFinset : Set (Finset Point)) := by
      ext T
      rw [Set.mem_setOf_eq, hiff, Finset.mem_coe, List.mem_toFinset, List.mem_map]
      exact ⟨fun ⟨h, hh, e⟩ => ⟨h, hh, e.symm⟩, fun ⟨h, hh, e⟩ => ⟨h, hh, e.symm⟩⟩
    rw [hset, Set.ncard_coe_finset, List.toFinset_card_of_nodup (polySets_nodup F),
      List.length_map]

/-! ## Consequences -/

/-- One listed polygon: exactly one seven-point subset in convex position. -/
theorem Exact.existsUnique {r : Record} (E : Exact r) {h : List ℕ} (hr : r.polys = [h]) :
    ∃! T : Finset Point, T ⊆ pointSet r ∧ T.card = 7 ∧ ConvexPosition T := by
  refine ⟨polySet r h, (E.heptagons _).mpr ⟨h, by rw [hr]; simp, rfl⟩, fun T hT => ?_⟩
  obtain ⟨k, hk, rfl⟩ := (E.heptagons T).mp hT
  rw [hr, List.mem_singleton] at hk
  rw [hk]

/-- One listed polygon: no eight points in convex position. -/
theorem Exact.no_octagon {r : Record} (E : Exact r) {h : List ℕ} (hr : r.polys = [h]) :
    ¬ HasConvexNGon 8 (pointSet r) := by
  classical
  rintro ⟨T, hT, hcard, hconv⟩
  obtain ⟨K, hK, huniq⟩ := E.existsUnique hr
  have herase : ∀ x ∈ T, T.erase x = K := fun x hx => huniq _
    ⟨(Finset.erase_subset x T).trans hT, by rw [Finset.card_erase_of_mem hx, hcard],
      hconv.mono (Finset.erase_subset x T)⟩
  obtain ⟨x, hx, y, hy, hxy⟩ := Finset.one_lt_card.mp (show 1 < T.card by omega)
  have h1 : y ∈ T.erase x := Finset.mem_erase.mpr ⟨hxy.symm, hy⟩
  rw [herase x hx, ← herase y hy] at h1
  exact (Finset.mem_erase.mp h1).1 rfl

/-- One listed polygon: without one of its vertices there is no convex heptagon left. -/
theorem Exact.erase_vertex {r : Record} (E : Exact r) {h : List ℕ} (hr : r.polys = [h]) {v : Point}
    (hv : v ∈ polySet r h) [DecidableEq Point] : ¬ HasConvexNGon 7 ((pointSet r).erase v) := by
  rintro ⟨T, hT, hcard, hconv⟩
  obtain ⟨K, _, huniq⟩ := E.existsUnique hr
  have h1 := huniq T ⟨hT.trans (Finset.erase_subset _ _), hcard, hconv⟩
  have h2 := huniq (polySet r h) ((E.heptagons _).mpr ⟨h, by rw [hr]; simp, rfl⟩)
  rw [← h1.trans h2.symm] at hv
  exact (Finset.mem_erase.mp (hT hv)).1 rfl

end NearMiss
