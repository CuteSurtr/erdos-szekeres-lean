import NestedOrbitsCore

/-!
# At most `h + 2` points in convex position on `h` strictly nested threefold orbits

`card_le_represented_add_two`: a set in convex position whose points lie on strictly nested orbits
has at most two points more than the number of orbits that it meets.  `card_le_add_two` is the
weaker bound by the total number of orbits, `no_convex_hexagon` the case of three orbits.

No general-position assumption is made.  The innermost orbit may be the centre itself.
-/

namespace ErdosSzekeres.NestedOrbits

/-! ## 1. Points of one orbit -/

theorem card_orbit3_le (o p : Point) : (orbit3 o p).card ≤ 3 := Finset.card_le_three

theorem rot_ne_self {o p : Point} (hp : p ≠ o) : rot o p ≠ p := by
  intro h
  have h1 := orient_centre_rot_pos hp
  rw [h] at h1
  have e : orient o p p = 0 := by unfold orient; ring
  rw [e] at h1
  exact lt_irrefl _ h1

theorem card_orbit3 {o p : Point} (hp : p ≠ o) : (orbit3 o p).card = 3 := by
  have h1 : p ≠ rot o p := (rot_ne_self hp).symm
  have h2 : rot o p ≠ rot o (rot o p) := (rot_ne_self (rot_ne_centre hp)).symm
  have h3 : p ≠ rot o (rot o p) := by
    intro h
    have h4 := congrArg (rot o) h
    rw [rot_rot_rot] at h4
    exact h1 h4.symm
  exact Finset.card_eq_three.2 ⟨p, rot o p, rot o (rot o p), h1, h3, h2, rfl⟩

/-- Two points of an orbit have the form `x, Rx`. -/
theorem exists_pair {o p : Point} {T : Finset Point} (h : 2 ≤ (T ∩ orbit3 o p).card) :
    p ≠ o ∧ ∃ x ∈ orbit3 o p, x ∈ T ∧ rot o x ∈ T := by
  obtain ⟨x, hx, y, hy, hxy⟩ := Finset.one_lt_card.1 (show 1 < (T ∩ orbit3 o p).card by omega)
  obtain ⟨hxT, hxo⟩ := Finset.mem_inter.1 hx
  obtain ⟨hyT, hyo⟩ := Finset.mem_inter.1 hy
  constructor
  · intro hpo
    have hz : ∀ z ∈ orbit3 o p, z = o := by
      intro z hz
      rcases mem_orbit3.1 hz with h | h | h
      · rw [h, hpo]
      · rw [h, hpo, rot_centre]
      · rw [h, hpo, rot_centre, rot_centre]
    exact hxy ((hz x hxo).trans (hz y hyo).symm)
  · rcases mem_orbit3.1 hxo with hx' | hx' | hx' <;> rcases mem_orbit3.1 hyo with hy' | hy' | hy'
    · exact absurd (hx'.trans hy'.symm) hxy
    · rw [hx'] at hxT; rw [hy'] at hyT
      exact ⟨p, self_mem_orbit3 o p, hxT, hyT⟩
    · rw [hx'] at hxT; rw [hy'] at hyT
      exact ⟨_, rot_rot_mem_orbit3 o p, hyT, by rw [rot_rot_rot]; exact hxT⟩
    · rw [hx'] at hxT; rw [hy'] at hyT
      exact ⟨p, self_mem_orbit3 o p, hyT, hxT⟩
    · exact absurd (hx'.trans hy'.symm) hxy
    · rw [hx'] at hxT; rw [hy'] at hyT
      exact ⟨_, rot_mem_orbit3 o p, hxT, hyT⟩
    · rw [hx'] at hxT; rw [hy'] at hyT
      exact ⟨_, rot_rot_mem_orbit3 o p, hxT, by rw [rot_rot_rot]; exact hyT⟩
    · rw [hx'] at hxT; rw [hy'] at hyT
      exact ⟨_, rot_mem_orbit3 o p, hyT, hxT⟩
    · exact absurd (hx'.trans hy'.symm) hxy

theorem full_of_card {o p : Point} {T : Finset Point} (h : (T ∩ orbit3 o p).card = 3) :
    orbit3 o p ⊆ T := by
  have e : T ∩ orbit3 o p = orbit3 o p :=
    Finset.eq_of_subset_of_card_le Finset.inter_subset_right
      ((card_orbit3_le o p).trans h.ge)
  exact Finset.inter_eq_right.1 e

/-! ## 2. Full orbits -/

/-- A set in convex position that contains a full orbit contains no point of an inner orbit. -/
theorem full_outer {o a b : Point} (hab : StrictlyNested o a b) {T : Finset Point}
    (hT : ConvexPosition T) (hfull : orbit3 o a ⊆ T) {y : Point} (hy : y ∈ orbit3 o b)
    (hyT : y ∈ T) : False := by
  have hin : y ∈ interior (tri o a) := hab (subset_convexHull ℝ _ (Finset.mem_coe.2 hy))
  have hmem : y ∈ convexHull ℝ (orbit3 o a : Set Point) := interior_subset hin
  refine (convexPosition_iff T).1 hT y (Finset.mem_coe.2 hyT) (convexHull_mono ?_ hmem)
  intro z hz
  have hza := Finset.mem_coe.1 hz
  exact ⟨Finset.mem_coe.2 (hfull hza),
    ne_left ((hab.congr hza hy).orient_pos (self_mem_orbit3 o y))⟩

theorem orient_edge_centre_pos {o x : Point} (hx : x ≠ o) : 0 < orient x (rot o x) o := by
  have e : orient x (rot o x) o = orient o x (rot o x) := by unfold orient; ring
  rw [e]
  exact orient_centre_rot_pos hx

theorem centre_mem_tri {o b : Point} (hb : b ≠ o) : o ∈ tri o b := by
  have hpos : 0 < orient b (rot o b) (rot o (rot o b)) := by
    rw [orient_orbit]
    linarith [orient_centre_rot_pos hb]
  have h1 := orient_edge_centre_pos hb
  have h2 := orient_edge_centre_pos (rot_ne_centre hb)
  have h3 := orient_edge_centre_pos (rot_ne_centre (rot_ne_centre hb))
  rw [rot_rot_rot] at h3
  unfold tri
  rw [coe_orbit3]
  exact (Suk.mem_triangle_iff_of_orient_pos _ _ _ _ hpos).2 ⟨h1.le, h2.le, h3.le⟩

/-- A set in convex position does not contain a full orbit and two points of an outer orbit. -/
theorem full_inner {o a b : Point} (hab : StrictlyNested o a b) {T : Finset Point}
    (hT : ConvexPosition T) (hfull : orbit3 o b ⊆ T) (hb : b ≠ o) (ha1 : a ∈ T)
    (ha2 : rot o a ∈ T) : False := by
  have hao := hab.ne_centre
  have ho : o ∈ convexHull ℝ (T : Set Point) :=
    convexHull_mono (Finset.coe_subset.2 hfull) (centre_mem_tri hb)
  rcases exists_sector o a b with h | h | h
  · exact sector_contra hT ho ha1 ha2 (hfull (self_mem_orbit3 o b)) hao hb
      (hab.orient_pos (self_mem_orbit3 o b)) h.1 h.2
  · exact sector_contra hT ho ha1 ha2 (hfull (rot_mem_orbit3 o b)) hao (rot_ne_centre hb)
      (hab.orient_pos (rot_mem_orbit3 o b)) h.1 h.2
  · exact sector_contra hT ho ha1 ha2 (hfull (rot_rot_mem_orbit3 o b)) hao
      (rot_ne_centre (rot_ne_centre hb)) (hab.orient_pos (rot_rot_mem_orbit3 o b)) h.1 h.2

/-! ## 3. Configurations of nested orbits -/

/-- The union of the orbits of `p 0, …, p (h-1)` about `o`. -/
noncomputable def config (o : Point) {h : ℕ} (p : Fin h → Point) : Finset Point :=
  Finset.univ.biUnion (fun i => orbit3 o (p i))

/-- The indices of the orbits that `T` meets. -/
noncomputable def represented (o : Point) {h : ℕ} (p : Fin h → Point) (T : Finset Point) :
    Finset (Fin h) :=
  Finset.univ.filter (fun i => (T ∩ orbit3 o (p i)).Nonempty)

/-- Nesting of consecutive triangles gives nesting of all pairs. -/
theorem nested_of_consecutive {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ (i : ℕ) (hi : i + 1 < h),
      StrictlyNested o (p ⟨i, Nat.lt_of_succ_lt hi⟩) (p ⟨i + 1, hi⟩)) :
    ∀ i j, i < j → StrictlyNested o (p i) (p j) := by
  have key : ∀ (d i : ℕ) (hd : i + d + 1 < h) (hi : i < h),
      StrictlyNested o (p ⟨i, hi⟩) (p ⟨i + d + 1, hd⟩) := by
    intro d
    induction d with
    | zero => intro i hd hi; exact hp i hd
    | succ d ih =>
      intro i hd hi
      exact (ih i (by omega) hi).trans (hp (i + d + 1) hd)
  rintro ⟨i, hi⟩ ⟨j, hj⟩ hij
  have hij' : i < j := hij
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hij'
  exact key d i hj hi

/-- At most two orbits contain two or more points of a set in convex position. -/
theorem three_doubles {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) {T : Finset Point} (hT : ConvexPosition T)
    {i j k : Fin h} (hij : i < j) (hjk : j < k) (hi : 2 ≤ (T ∩ orbit3 o (p i)).card)
    (hj : 2 ≤ (T ∩ orbit3 o (p j)).card) (hk : 2 ≤ (T ∩ orbit3 o (p k)).card) : False := by
  obtain ⟨_, x, hx, hxT, hxT'⟩ := exists_pair hi
  obtain ⟨_, y, hy, hyT, hyT'⟩ := exists_pair hj
  obtain ⟨hko, z, hz, hzT, hzT'⟩ := exists_pair hk
  exact no_three_pairs ((hp i j hij).congr hx hy) ((hp j k hjk).congr hy hz)
    (ne_centre_of_mem hko hz) hT hxT hxT' hyT hyT' hzT hzT'

/-- If two orbits contain two or more points, they contain exactly two each. -/
theorem two_doubles {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) {T : Finset Point} (hT : ConvexPosition T)
    {i j : Fin h} (hij : i < j) (hi : 2 ≤ (T ∩ orbit3 o (p i)).card)
    (hj : 2 ≤ (T ∩ orbit3 o (p j)).card) :
    (T ∩ orbit3 o (p i)).card = 2 ∧ (T ∩ orbit3 o (p j)).card = 2 := by
  have hi3 : (T ∩ orbit3 o (p i)).card ≤ 3 :=
    (Finset.card_le_card Finset.inter_subset_right).trans (card_orbit3_le o (p i))
  have hj3 : (T ∩ orbit3 o (p j)).card ≤ 3 :=
    (Finset.card_le_card Finset.inter_subset_right).trans (card_orbit3_le o (p j))
  constructor
  · by_contra hne
    have h3 : (T ∩ orbit3 o (p i)).card = 3 := by omega
    obtain ⟨_, y, hy, hyT, _⟩ := exists_pair hj
    exact full_outer (hp i j hij) hT (full_of_card h3) hy hyT
  · by_contra hne
    have h3 : (T ∩ orbit3 o (p j)).card = 3 := by omega
    obtain ⟨_, x, hx, hxT, hxT'⟩ := exists_pair hi
    obtain ⟨hjo, _⟩ := exists_pair hj
    exact full_inner ((hp i j hij).congr hx (self_mem_orbit3 o (p j))) hT (full_of_card h3)
      hjo hxT hxT'

/-- **Multiplicities.** A set in convex position has at most one point on every orbit, except for
one orbit with two points, or one full orbit (and then no point on the orbits inside it), or two
orbits with two points each. -/
theorem multiplicities {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) {T : Finset Point}
    (hT : ConvexPosition T) :
    (∀ i, (T ∩ orbit3 o (p i)).card ≤ 1) ∨
    (∃ i, (T ∩ orbit3 o (p i)).card = 2 ∧ ∀ k, k ≠ i → (T ∩ orbit3 o (p k)).card ≤ 1) ∨
    (∃ i, (T ∩ orbit3 o (p i)).card = 3 ∧ (∀ k, i < k → (T ∩ orbit3 o (p k)).card = 0) ∧
      ∀ k, k ≠ i → (T ∩ orbit3 o (p k)).card ≤ 1) ∨
    (∃ i j, i < j ∧ (T ∩ orbit3 o (p i)).card = 2 ∧ (T ∩ orbit3 o (p j)).card = 2 ∧
      ∀ k, k ≠ i → k ≠ j → (T ∩ orbit3 o (p k)).card ≤ 1) := by
  by_cases hE : ∃ i j : Fin h, i < j ∧ 2 ≤ (T ∩ orbit3 o (p i)).card ∧
      2 ≤ (T ∩ orbit3 o (p j)).card
  · obtain ⟨i, j, hij, hi, hj⟩ := hE
    obtain ⟨h1, h2⟩ := two_doubles hp hT hij hi hj
    refine Or.inr (Or.inr (Or.inr ⟨i, j, hij, h1, h2, ?_⟩))
    intro k hki hkj
    by_contra hne
    have hk : 2 ≤ (T ∩ orbit3 o (p k)).card := by omega
    rcases lt_or_gt_of_ne hki with h1 | h1
    · exact three_doubles hp hT h1 hij hk hi hj
    · rcases lt_or_gt_of_ne hkj with h2 | h2
      · exact three_doubles hp hT h1 h2 hi hk hj
      · exact three_doubles hp hT hij h2 hi hj hk
  · by_cases hone : ∃ i, 2 ≤ (T ∩ orbit3 o (p i)).card
    · obtain ⟨i, hi⟩ := hone
      have hothers : ∀ k, k ≠ i → (T ∩ orbit3 o (p k)).card ≤ 1 := by
        intro k hki
        by_contra hne
        have hk : 2 ≤ (T ∩ orbit3 o (p k)).card := by omega
        rcases lt_or_gt_of_ne hki with h1 | h1
        · exact hE ⟨k, i, h1, hk, hi⟩
        · exact hE ⟨i, k, h1, hi, hk⟩
      have hi3 : (T ∩ orbit3 o (p i)).card ≤ 3 :=
        (Finset.card_le_card Finset.inter_subset_right).trans (card_orbit3_le o (p i))
      by_cases h3 : (T ∩ orbit3 o (p i)).card = 3
      · refine Or.inr (Or.inr (Or.inl ⟨i, h3, ?_, hothers⟩))
        intro k hik
        rw [Finset.card_eq_zero, Finset.eq_empty_iff_forall_notMem]
        intro y hy
        obtain ⟨hyT, hyo⟩ := Finset.mem_inter.1 hy
        exact full_outer (hp i k hik) hT (full_of_card h3) hyo hyT
      · exact Or.inr (Or.inl ⟨i, by omega, hothers⟩)
    · left
      intro i
      by_contra hne
      exact hone ⟨i, by omega⟩

/-- Counting: the number of points is at most the number of orbits met plus the excess. -/
theorem card_le_represented_add_excess {h : ℕ} {o : Point} {p : Fin h → Point} {T : Finset Point}
    (hsub : T ⊆ config o p) :
    T.card ≤ (represented o p T).card + ∑ i, ((T ∩ orbit3 o (p i)).card - 1) := by
  have hcard : T.card ≤ ∑ i, (T ∩ orbit3 o (p i)).card := by
    have hT' : T ⊆ Finset.univ.biUnion (fun i => T ∩ orbit3 o (p i)) := by
      intro x hx
      obtain ⟨i, hi, hxi⟩ := Finset.mem_biUnion.1 (hsub hx)
      exact Finset.mem_biUnion.2 ⟨i, hi, Finset.mem_inter.2 ⟨hx, hxi⟩⟩
    exact (Finset.card_le_card hT').trans Finset.card_biUnion_le
  have hsum : ∑ i, (T ∩ orbit3 o (p i)).card =
      (∑ i, if (T ∩ orbit3 o (p i)).Nonempty then 1 else 0) +
        ∑ i, ((T ∩ orbit3 o (p i)).card - 1) := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl ?_
    intro i _
    by_cases hi : (T ∩ orbit3 o (p i)).Nonempty
    · rw [if_pos hi]
      have h1 := Finset.card_pos.2 hi
      omega
    · rw [if_neg hi]
      have h1 := Finset.card_eq_zero.2 (Finset.not_nonempty_iff_eq_empty.1 hi)
      omega
  have hrep : (∑ i, if (T ∩ orbit3 o (p i)).Nonempty then 1 else 0) =
      (represented o p T).card := by
    unfold represented
    rw [Finset.card_filter]
  rw [hsum, hrep] at hcard
  exact hcard

/-- **Upper bound.** Let the orbit triangles of `p 0, p 1, …` about `o` be strictly nested, from
the outermost to the innermost.  A set `T` in convex position consisting of points of these orbits
has at most `r + 2` points, where `r` is the number of orbits that `T` meets. -/
theorem card_le_represented_add_two {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) {T : Finset Point}
    (hsub : T ⊆ config o p) (hT : ConvexPosition T) :
    T.card ≤ (represented o p T).card + 2 := by
  have hcard := card_le_represented_add_excess hsub
  have hex : ∑ i, ((T ∩ orbit3 o (p i)).card - 1) ≤ 2 := by
    rcases multiplicities hp hT with h1 | ⟨i, h1, h2⟩ | ⟨i, h1, -, h2⟩ | ⟨i, j, hij, h1, h2, h3⟩
    · have e : ∑ i, ((T ∩ orbit3 o (p i)).card - 1) = 0 := by
        refine Finset.sum_eq_zero ?_
        intro k _
        have := h1 k
        omega
      rw [e]
      exact Nat.zero_le 2
    · have e : ∑ k, ((T ∩ orbit3 o (p k)).card - 1) = (T ∩ orbit3 o (p i)).card - 1 :=
        Finset.sum_eq_single i (fun k _ hk => by have := h2 k hk; omega)
          (fun hi' => absurd (Finset.mem_univ i) hi')
      rw [e]
      omega
    · have e : ∑ k, ((T ∩ orbit3 o (p k)).card - 1) = (T ∩ orbit3 o (p i)).card - 1 :=
        Finset.sum_eq_single i (fun k _ hk => by have := h2 k hk; omega)
          (fun hi' => absurd (Finset.mem_univ i) hi')
      rw [e]
      omega
    · have e : ∑ k ∈ ({i, j} : Finset (Fin h)), ((T ∩ orbit3 o (p k)).card - 1) =
          ∑ k, ((T ∩ orbit3 o (p k)).card - 1) := by
        refine Finset.sum_subset (Finset.subset_univ _) ?_
        intro k _ hk
        rw [Finset.mem_insert, Finset.mem_singleton, not_or] at hk
        have := h3 k hk.1 hk.2
        omega
      rw [← e, Finset.sum_pair hij.ne]
      omega
  omega

/-- If the bound is attained, the multiplicities are `3, 1, …, 1` with the full orbit innermost, or
`2, 2, 1, …, 1`. -/
theorem multiplicities_of_card_eq {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) {T : Finset Point}
    (hsub : T ⊆ config o p) (hT : ConvexPosition T)
    (hcard : T.card = (represented o p T).card + 2) :
    (∃ i, (T ∩ orbit3 o (p i)).card = 3 ∧ (∀ k, i < k → (T ∩ orbit3 o (p k)).card = 0) ∧
      ∀ k, k ≠ i → (T ∩ orbit3 o (p k)).card ≤ 1) ∨
    (∃ i j, i < j ∧ (T ∩ orbit3 o (p i)).card = 2 ∧ (T ∩ orbit3 o (p j)).card = 2 ∧
      ∀ k, k ≠ i → k ≠ j → (T ∩ orbit3 o (p k)).card ≤ 1) := by
  have hle := card_le_represented_add_excess hsub
  rcases multiplicities hp hT with h1 | ⟨i, h1, h2⟩ | h1 | h1
  · exfalso
    have e : ∑ i, ((T ∩ orbit3 o (p i)).card - 1) = 0 := by
      refine Finset.sum_eq_zero ?_
      intro k _
      have := h1 k
      omega
    omega
  · exfalso
    have e : ∑ k, ((T ∩ orbit3 o (p k)).card - 1) = (T ∩ orbit3 o (p i)).card - 1 :=
      Finset.sum_eq_single i (fun k _ hk => by have := h2 k hk; omega)
        (fun hi' => absurd (Finset.mem_univ i) hi')
    omega
  · exact Or.inl h1
  · exact Or.inr h1

/-- A set in convex position on `h` strictly nested threefold orbits has at most `h + 2` points. -/
theorem card_le_add_two {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) {T : Finset Point}
    (hsub : T ⊆ config o p) (hT : ConvexPosition T) : T.card ≤ h + 2 := by
  have h1 := card_le_represented_add_two hp hsub hT
  have h2 : (represented o p T).card ≤ h := by
    have h3 := Finset.card_le_univ (represented o p T)
    rwa [Fintype.card_fin] at h3
  omega

/-- **Three strictly nested threefold orbits contain no convex hexagon**: if `T_c ⊂ int T_b` and
`T_b ⊂ int T_a`, the union of the three orbits has no six points in convex position. -/
theorem no_convex_hexagon {o a b c : Point} (hab : StrictlyNested o a b)
    (hbc : StrictlyNested o b c) :
    ¬ HasConvexNGon 6 (orbit3 o a ∪ orbit3 o b ∪ orbit3 o c) := by
  rintro ⟨T, hTS, hcard, hT⟩
  have hp : ∀ i j : Fin 3, i < j → StrictlyNested o ((![a, b, c] : Fin 3 → Point) i)
      ((![a, b, c] : Fin 3 → Point) j) := by
    refine nested_of_consecutive ?_
    intro i hi
    rcases i with _ | _ | i
    · exact hab
    · exact hbc
    · omega
  have hsub : T ⊆ config o (![a, b, c] : Fin 3 → Point) := by
    intro x hx
    have hx' := hTS hx
    rw [Finset.mem_union, Finset.mem_union] at hx'
    rcases hx' with (h | h) | h
    · exact Finset.mem_biUnion.2 ⟨0, Finset.mem_univ _, h⟩
    · exact Finset.mem_biUnion.2 ⟨1, Finset.mem_univ _, h⟩
    · exact Finset.mem_biUnion.2 ⟨2, Finset.mem_univ _, h⟩
  have h5 := card_le_add_two hp hsub hT
  omega

/-! ## 4. Any rotation of order three -/

/-- A rotation of order three about `o` (either sense) has the orbits `orbit3 o p`. -/
theorem orbit_of_order_three {o : Point} {θ : ℝ}
    (h3 : ∀ x, rotAbout o θ (rotAbout o θ (rotAbout o θ x)) = x)
    (h1 : ∃ x, rotAbout o θ x ≠ x) (p : Point) :
    ({p, rotAbout o θ p, rotAbout o θ (rotAbout o θ p)} : Finset Point) = orbit3 o p := by
  have hs := sqrt_three_mul_self
  have hcs := Real.sin_sq_add_cos_sq θ
  have e0 : ∀ x, rotAbout o θ x 0 =
      o 0 + Real.cos θ * (x 0 - o 0) - Real.sin θ * (x 1 - o 1) := fun _ => rfl
  have e1 : ∀ x, rotAbout o θ x 1 =
      o 1 + Real.sin θ * (x 0 - o 0) + Real.cos θ * (x 1 - o 1) := fun _ => rfl
  have hc := congrFun (h3 ![o 0 + 1, o 1]) 0
  simp only [e0, e1, vec_zero, vec_one] at hc
  have hfac : (Real.cos θ - 1) * (2 * Real.cos θ + 1) ^ 2 = 0 := by
    linear_combination hc + (3 * Real.cos θ) * hcs
  rcases mul_eq_zero.1 hfac with h | h
  · exfalso
    obtain ⟨x, hx⟩ := h1
    have hcos : Real.cos θ = 1 := by linarith
    have hsin : Real.sin θ = 0 := by
      have h2 : Real.sin θ ^ 2 = 0 := by rw [hcos] at hcs; linarith
      exact pow_eq_zero_iff two_ne_zero |>.1 h2
    apply hx
    apply point_ext
    · rw [e0, hcos, hsin]; ring
    · rw [e1, hcos, hsin]; ring
  · have hcos : Real.cos θ = -(1 / 2) := by
      have h2 := pow_eq_zero_iff two_ne_zero |>.1 h
      linarith
    have hsin : (Real.sin θ - √3 / 2) * (Real.sin θ + √3 / 2) = 0 := by
      rw [hcos] at hcs
      linear_combination hcs - hs / 4
    rcases mul_eq_zero.1 hsin with h2 | h2
    · have hsin' : Real.sin θ = √3 / 2 := by linarith
      have hrot : ∀ x, rotAbout o θ x = rot o x := by
        intro x
        apply point_ext
        · rw [e0, rot_zero, hcos, hsin']; ring
        · rw [e1, rot_one, hcos, hsin']; ring
      rw [hrot, hrot]
      rfl
    · have hsin' : Real.sin θ = -(√3 / 2) := by linarith
      have hrot : ∀ x, rotAbout o θ x = rot o (rot o x) := by
        intro x
        apply point_ext
        · rw [e0, hcos, hsin']
          simp only [rot_zero, rot_one]
          linear_combination ((x 0 - o 0) / 4) * hs
        · rw [e1, hcos, hsin']
          simp only [rot_zero, rot_one]
          linear_combination ((x 1 - o 1) / 4) * hs
      rw [hrot, hrot, rot_rot_rot]
      ext x
      rw [mem_orbit3, Finset.mem_insert, Finset.mem_insert, Finset.mem_singleton]
      tauto

/-- The hexagon theorem for an arbitrary rotation of order three: `R` is the rotation by `θ` about
`o`, `R³` is the identity and `R` is not. -/
theorem no_convex_hexagon_of_order_three {o a b c : Point} {θ : ℝ}
    (h3 : ∀ x, rotAbout o θ (rotAbout o θ (rotAbout o θ x)) = x)
    (h1 : ∃ x, rotAbout o θ x ≠ x)
    (hab : convexHull ℝ
        (({b, rotAbout o θ b, rotAbout o θ (rotAbout o θ b)} : Finset Point) : Set Point) ⊆
      interior (convexHull ℝ
        (({a, rotAbout o θ a, rotAbout o θ (rotAbout o θ a)} : Finset Point) : Set Point)))
    (hbc : convexHull ℝ
        (({c, rotAbout o θ c, rotAbout o θ (rotAbout o θ c)} : Finset Point) : Set Point) ⊆
      interior (convexHull ℝ
        (({b, rotAbout o θ b, rotAbout o θ (rotAbout o θ b)} : Finset Point) : Set Point))) :
    ¬ HasConvexNGon 6 (({a, rotAbout o θ a, rotAbout o θ (rotAbout o θ a)} : Finset Point) ∪
      {b, rotAbout o θ b, rotAbout o θ (rotAbout o θ b)} ∪
      {c, rotAbout o θ c, rotAbout o θ (rotAbout o θ c)}) := by
  rw [orbit_of_order_three h3 h1] at hab hbc
  rw [orbit_of_order_three h3 h1] at hab hbc
  rw [orbit_of_order_three h3 h1, orbit_of_order_three h3 h1, orbit_of_order_three h3 h1]
  exact no_convex_hexagon hab hbc

end ErdosSzekeres.NestedOrbits
