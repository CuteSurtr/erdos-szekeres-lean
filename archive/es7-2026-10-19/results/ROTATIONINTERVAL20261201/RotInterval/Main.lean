import RotInterval.Polygon

/-!
# The interval theorem for rotationally symmetric point sets (Theorem 1 of the written proof)
-/

namespace ErdosSzekeres.RotationInterval

open Function

/-- The orbits of the points of `P` other than the centre `c` under the rotation by `2π/k` about `c`.
Every one of them has exactly `k` points (`IsOrbit.card`). -/
noncomputable def orbits (c : Point) (k : ℕ) (P : Finset Point) : Finset (Finset Point) :=
  (P.erase c).image (orbitFS (rotAbout c (2 * Real.pi / k)) k)

theorem isOrbit_of_mem_orbits {c : Point} {k : ℕ} {P : Finset Point} {T : Finset Point}
    (h : T ∈ orbits c k P) : IsOrbit c k T := by
  obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 h
  exact ⟨p, Finset.ne_of_mem_erase hp, rfl⟩

theorem subset_of_mem_orbits {c : Point} {k : ℕ} {P : Finset Point}
    (inv : Invariant (rotAbout c (2 * Real.pi / k)) P) {T : Finset Point}
    (h : T ∈ orbits c k P) : T ⊆ P := by
  obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 h
  exact orbitFS_subset inv (Finset.mem_of_mem_erase hp)

/-- Two different extreme members of a family are incomparable. -/
theorem not_subset_of_exOrb {S : Finset (Finset Point)} {U V : Finset Point} (hU : U ∈ exOrb S)
    (hV : V ∈ S) (hne : U ≠ V) : ¬ (U : Set Point) ⊆ convexHull ℝ (V : Set Point) := by
  have hUS := exOrb_subset S hU
  have hsub : ({U, V} : Finset (Finset Point)) ⊆ S :=
    Finset.insert_subset hUS (Finset.singleton_subset_iff.2 hV)
  have h := (mem_exOrb.1 (exOrb_heritage hsub hU (Finset.mem_insert_self _ _))).2
  rwa [Finset.erase_insert (by simpa using hne), hull_singleton] at h

/-- The hypotheses of Lemma 3 on four members `A, B, X, Y` (see `four_orbit_polygon`). -/
structure Obstruction (A B X Y : Finset Point) : Prop where
  dAB : A ≠ B
  dAX : A ≠ X
  dAY : A ≠ Y
  dBX : B ≠ X
  dBY : B ≠ Y
  dXY : X ≠ Y
  iAB : ¬ (A : Set Point) ⊆ convexHull ℝ (B : Set Point)
  iBA : ¬ (B : Set Point) ⊆ convexHull ℝ (A : Set Point)
  iAX : ¬ (A : Set Point) ⊆ convexHull ℝ (X : Set Point)
  iXA : ¬ (X : Set Point) ⊆ convexHull ℝ (A : Set Point)
  iBX : ¬ (B : Set Point) ⊆ convexHull ℝ (X : Set Point)
  iXB : ¬ (X : Set Point) ⊆ convexHull ℝ (B : Set Point)
  hXAB : (X : Set Point) ⊆ convexHull ℝ ((A : Set Point) ∪ (B : Set Point))
  hYAX : (Y : Set Point) ⊆ convexHull ℝ ((A : Set Point) ∪ (X : Set Point))
  hYBX : (Y : Set Point) ⊆ convexHull ℝ ((B : Set Point) ∪ (X : Set Point))
  hYX : ¬ (Y : Set Point) ⊆ convexHull ℝ (X : Set Point)

/-- If every subfamily has at most two extreme members, a failure of the Square Property is an
obstruction. -/
theorem square_or_obstruction {f : Point →ᵃ[ℝ] Point} {O : Finset (Finset Point)}
    (hfam : OrbitFamily f O) (hcard2 : ∀ S, S ⊆ O → (exOrb S).card ≤ 2)
    {S : Finset (Finset Point)} {a b x d : Finset Point} (hS : S ⊆ O) (hab : a ≠ b) (hax : a ≠ x)
    (hbx : b ≠ x) (e1 : exOrb S = {a, b}) (e2 : exOrb (S.erase a) = {x, b})
    (e3 : exOrb ((S.erase a).erase b) = {x, d}) :
    (exOrb (S.erase b) = {a, d} ∨ exOrb (S.erase b) = {a}) ∨
      (a ∈ O ∧ b ∈ O ∧ x ∈ O ∧ d ∈ O ∧ Obstruction a b x d) := by
  by_contra hcon
  rw [not_or, not_or] at hcon
  obtain ⟨⟨hcon1, hcon2⟩, hcon3⟩ := hcon
  apply hcon3
  have haS : a ∈ S := exOrb_subset S (by rw [e1]; simp)
  have hbS : b ∈ S := exOrb_subset S (by rw [e1]; simp)
  have hSb : S.erase b ⊆ O := (Finset.erase_subset _ _).trans hS
  have hSa : S.erase a ⊆ O := (Finset.erase_subset _ _).trans hS
  have haSb : a ∈ S.erase b := Finset.mem_erase.2 ⟨hab, haS⟩
  have ha : a ∈ exOrb (S.erase b) :=
    exOrb_heritage (Finset.erase_subset _ _) (by rw [e1]; simp) haSb
  obtain ⟨e, he, hea⟩ : ∃ e ∈ exOrb (S.erase b), e ≠ a := by
    by_contra hh
    push_neg at hh
    apply hcon2
    ext z
    rw [Finset.mem_singleton]
    exact ⟨fun hz => hh z hz, fun hz => hz ▸ ha⟩
  have hexb : exOrb (S.erase b) = {a, e} := by
    symm
    apply Finset.eq_of_subset_of_card_le
    · intro z hz
      rcases Finset.mem_insert.1 hz with rfl | hz
      · exact ha
      · rw [Finset.mem_singleton.1 hz]
        exact he
    · rw [Finset.card_pair (Ne.symm hea)]
      exact hcard2 _ hSb
  have heSb := exOrb_subset _ he
  have heab : e ∈ (S.erase a).erase b := by
    rw [Finset.mem_erase] at heSb ⊢
    exact ⟨heSb.1, Finset.mem_erase.2 ⟨hea, heSb.2⟩⟩
  have hsubab : (S.erase a).erase b ⊆ S.erase b :=
    Finset.erase_subset_erase b (Finset.erase_subset _ _)
  have he3 : e ∈ exOrb ((S.erase a).erase b) := exOrb_heritage hsubab he heab
  have hed : e ≠ d := by
    rintro rfl
    exact hcon1 hexb
  have hex : e = x := by
    rw [e3] at he3
    rcases Finset.mem_insert.1 he3 with h | h
    · exact h
    · exact absurd (Finset.mem_singleton.1 h) hed
  subst hex
  have hd3 : d ∈ exOrb ((S.erase a).erase b) := by rw [e3]; simp
  have hdab := exOrb_subset _ hd3
  obtain ⟨hdb, hdSa⟩ := Finset.mem_erase.1 hdab
  obtain ⟨hda, hdS⟩ := Finset.mem_erase.1 hdSa
  have heS : e ∈ S := (Finset.mem_erase.1 heSb).2
  have heSa : e ∈ S.erase a := Finset.mem_erase.2 ⟨hea, heS⟩
  have hbSa : b ∈ S.erase a := Finset.mem_erase.2 ⟨Ne.symm hab, hbS⟩
  have hdSb : d ∈ S.erase b := Finset.mem_erase.2 ⟨hdb, hdS⟩
  have a1 : a ∈ exOrb S := by rw [e1]; simp
  have b1 : b ∈ exOrb S := by rw [e1]; simp
  have x2 : e ∈ exOrb (S.erase a) := by rw [e2]; simp
  have b2 : b ∈ exOrb (S.erase a) := by rw [e2]; simp
  refine ⟨hS haS, hS hbS, hS heS, hS hdS, ?_⟩
  exact
    { dAB := hab
      dAX := Ne.symm hea
      dAY := Ne.symm hda
      dBX := hbx
      dBY := Ne.symm hdb
      dXY := hed
      iAB := not_subset_of_exOrb a1 hbS hab
      iBA := not_subset_of_exOrb b1 haS (Ne.symm hab)
      iAX := not_subset_of_exOrb ha (exOrb_subset _ he) (Ne.symm hea)
      iXA := not_subset_of_exOrb he haSb hea
      iBX := not_subset_of_exOrb b2 heSa hbx
      iXB := not_subset_of_exOrb x2 hbSa (Ne.symm hbx)
      hXAB := by
        rw [← hull_pair, ← e1]
        exact (subset_hull heS).trans (hfam.mono hS).hull_subset_exOrb
      hYAX := by
        rw [← hull_pair, ← hexb]
        exact (subset_hull hdSb).trans (hfam.mono hSb).hull_subset_exOrb
      hYBX := by
        rw [Set.union_comm, ← hull_pair, ← e2]
        exact (subset_hull hdSa).trans (hfam.mono hSa).hull_subset_exOrb
      hYX := not_subset_of_exOrb hd3 heab (Ne.symm hed) }

/-- The properties used by the representation theorem hold if every subfamily has at most two extreme
members and there is no obstruction. -/
theorem isTwoChoice_of_no_obstruction {f : Point →ᵃ[ℝ] Point} {O : Finset (Finset Point)}
    (hfam : OrbitFamily f O) (hcard2 : ∀ S, S ⊆ O → (exOrb S).card ≤ 2)
    (hno : ∀ A ∈ O, ∀ B ∈ O, ∀ X ∈ O, ∀ Y ∈ O, ¬ Obstruction A B X Y) : IsTwoChoice O exOrb where
  subset := fun S _ => exOrb_subset S
  nonempty := fun _ hS hne => (hfam.mono hS).exOrb_nonempty hne
  heritage := fun _ _ _ hTS _ hx hxT => exOrb_heritage hTS hx hxT
  outcast := fun _ _ hS hTS hex => (hfam.mono hS).exOrb_outcast hTS hex
  card_le := hcard2
  square := by
    intro S a b x d hS hab hax hbx e1 e2 e3
    rcases square_or_obstruction hfam hcard2 hS hab hax hbx e1 e2 e3 with h | h
    · exact h
    · exact absurd h.2.2.2.2 (hno a h.1 b h.2.1 x h.2.2.1 d h.2.2.2.1)

/-- The properties of the extreme members used by the representation theorem, as long as no four
orbits contain a convex `⌊5k/2⌋`-gon. -/
theorem isTwoChoice_of_no_polygon {k : ℕ} (hk : 2 ≤ k) {c : Point} {O : Finset (Finset Point)}
    (hO : ∀ T ∈ O, IsOrbit c k T)
    (hno : ¬ ∃ F, F ⊆ O ∧ F.card ≤ 4 ∧ HasConvexNGon (5 * k / 2) (F.biUnion id)) :
    IsTwoChoice O exOrb := by
  have hk0 : 0 < k := by omega
  have hfam := orbitFamily_of_isOrbit hk0 hO
  apply isTwoChoice_of_no_obstruction hfam
  · intro S hS
    by_contra hcon
    obtain ⟨F, hFS, hF3, hF⟩ := (hfam.mono hS).three_extreme
      (fun T hT => (hO T (hS hT)).card hk0) (by omega)
    exact hno ⟨F, hFS.trans hS, by omega, hF⟩
  · intro A hA B hB X hX Y hY ob
    have key : HasConvexNGon (5 * k / 2) (A ∪ B ∪ X ∪ Y) :=
      four_orbit_polygon hk (hO A hA) (hO B hB) (hO X hX) (hO Y hY) ob.dAB ob.dAX ob.dAY ob.dBX
        ob.dBY ob.dXY ob.iAB ob.iBA ob.iAX ob.iXA ob.iBX ob.iXB ob.hXAB ob.hYAX ob.hYBX ob.hYX
    apply hno
    refine ⟨{A, B, X, Y}, ?_, Finset.card_le_four, ?_⟩
    · intro T hT
      simp only [Finset.mem_insert, Finset.mem_singleton] at hT
      rcases hT with rfl | rfl | rfl | rfl
      · exact hA
      · exact hB
      · exact hX
      · exact hY
    · refine key.mono ?_
      intro p hp
      simp only [Finset.mem_union] at hp
      simp only [Finset.mem_biUnion, Finset.mem_insert, Finset.mem_singleton, id]
      rcases hp with ((hp | hp) | hp) | hp
      · exact ⟨A, Or.inl rfl, hp⟩
      · exact ⟨B, Or.inr (Or.inl rfl), hp⟩
      · exact ⟨X, Or.inr (Or.inr (Or.inl rfl)), hp⟩
      · exact ⟨Y, Or.inr (Or.inr (Or.inr rfl)), hp⟩

/-- **Local form of the interval theorem.** For a finite family of orbits of the rotation by `2π/k`
about `c`, `k ≥ 2`: either the whole-orbit closure is interval-representable, or at most four of the
orbits contain a convex `⌊5k/2⌋`-gon.  General position is not used. -/
theorem representable_or_polygon {k : ℕ} (hk : 2 ≤ k) {c : Point} {O : Finset (Finset Point)}
    (hO : ∀ T ∈ O, IsOrbit c k T) :
    IntervalRepresentable O ∨
      ∃ F, F ⊆ O ∧ F.card ≤ 4 ∧ HasConvexNGon (5 * k / 2) (F.biUnion id) := by
  by_cases hno : ∃ F, F ⊆ O ∧ F.card ≤ 4 ∧ HasConvexNGon (5 * k / 2) (F.biUnion id)
  · exact Or.inr hno
  · left
    obtain ⟨l, r, h⟩ := (isTwoChoice_of_no_polygon hk hO hno).exists_rep
    exact intervalRepresentable_of_rep h

/-- **Theorem 1, local form.** If the whole-orbit closure of a finite set `P` that is invariant under
the rotation by `2π/k` about `c` (`k ≥ 2`) is not interval-representable, at most four of its orbits
contain a convex `⌊5k/2⌋`-gon. -/
theorem four_orbits_of_not_representable {k : ℕ} (hk : 2 ≤ k) {c : Point} {P : Finset Point}
    (hnot : ¬ IntervalRepresentable (orbits c k P)) :
    ∃ F, F ⊆ orbits c k P ∧ F.card ≤ 4 ∧ HasConvexNGon (5 * k / 2) (F.biUnion id) :=
  (representable_or_polygon hk fun _ hT => isOrbit_of_mem_orbits hT).resolve_left hnot

/-- **Theorem 1.** Let `k ≥ 2` and let `P` be a finite set of points in the plane that is mapped into
itself by the rotation by `2π/k` about `c`.  If `P` contains no convex `⌊5k/2⌋`-gon, the whole-orbit
closure of its orbits (other than the centre) is interval-representable. -/
theorem interval_theorem {k : ℕ} (hk : 2 ≤ k) {c : Point} {P : Finset Point}
    (inv : Invariant (rotAbout c (2 * Real.pi / k)) P) (hno : ¬ HasConvexNGon (5 * k / 2) P) :
    IntervalRepresentable (orbits c k P) := by
  by_contra hnot
  obtain ⟨F, hF, -, hpoly⟩ := four_orbits_of_not_representable hk hnot
  refine hno (hpoly.mono ?_)
  intro p hp
  obtain ⟨T, hT, hpT⟩ := Finset.mem_biUnion.1 hp
  exact subset_of_mem_orbits inv (hF hT) hpT

/-- The statement with the hypothesis of general position, as in the written theorem (the hypothesis
is not used). -/
theorem interval_theorem_generalPosition {k : ℕ} (hk : 2 ≤ k) {c : Point} {P : Finset Point}
    (_gp : GeneralPosition P) (inv : Invariant (rotAbout c (2 * Real.pi / k)) P)
    (hno : ¬ HasConvexNGon (5 * k / 2) P) : IntervalRepresentable (orbits c k P) :=
  interval_theorem hk inv hno

/-- **Theorem 1, interval form.** Under the hypotheses of `interval_theorem` the whole-orbit closure is
represented by closed real intervals and ordinary convex hulls on the line. -/
theorem interval_theorem_intervals {k : ℕ} (hk : 2 ≤ k) {c : Point} {P : Finset Point}
    (inv : Invariant (rotAbout c (2 * Real.pi / k)) P) (hno : ¬ HasConvexNGon (5 * k / 2) P) :
    RepresentableByIntervals (orbits c k P) :=
  (interval_theorem hk inv hno).byIntervals

/-- **Theorem 1, local form, for representations by intervals.** -/
theorem four_orbits_of_not_byIntervals {k : ℕ} (hk : 2 ≤ k) {c : Point} {P : Finset Point}
    (hnot : ¬ RepresentableByIntervals (orbits c k P)) :
    ∃ F, F ⊆ orbits c k P ∧ F.card ≤ 4 ∧ HasConvexNGon (5 * k / 2) (F.biUnion id) :=
  four_orbits_of_not_representable hk fun h => hnot h.byIntervals

/-- The case `k = 2`: a half-turn and no convex pentagon. -/
theorem interval_theorem_halfTurn {c : Point} {P : Finset Point}
    (inv : Invariant (rotAbout c Real.pi) P) (hno : ¬ HasConvexNGon 5 P) :
    IntervalRepresentable (orbits c 2 P) := by
  have e : 2 * Real.pi / ((2 : ℕ) : ℝ) = Real.pi := by
    push_cast
    ring
  refine interval_theorem (le_refl 2) ?_ hno
  rw [e]
  exact inv

/-- The case `k = 3`: a rotation by `2π/3` and no convex heptagon. -/
theorem interval_theorem_threefold {c : Point} {P : Finset Point}
    (inv : Invariant (rotAbout c (2 * Real.pi / 3)) P) (hno : ¬ HasConvexNGon 7 P) :
    IntervalRepresentable (orbits c 3 P) := by
  have e : 2 * Real.pi / ((3 : ℕ) : ℝ) = 2 * Real.pi / 3 := by norm_num
  refine interval_theorem (by norm_num) ?_ hno
  rw [e]
  exact inv

/-! ## Any rotation of order `k` -/

theorem rotAbout_add_nat_mul_two_pi (c : Point) (θ : ℝ) (n : ℕ) :
    rotAbout c (θ + n * (2 * Real.pi)) = rotAbout c θ := by
  funext p
  simp only [rotAbout, Real.cos_add_nat_mul_two_pi, Real.sin_add_nat_mul_two_pi]

/-- The rotations by `2πm/k` with `m` coprime to `k` are the rotations of order `k`; the rotation by
`2π/k` is one of their powers. -/
theorem exists_iterate_eq {k m : ℕ} (hk : 2 ≤ k) (hm : Nat.Coprime m k) (c : Point) :
    ∃ n : ℕ, (rotAbout c (2 * Real.pi * m / k))^[n] = rotAbout c (2 * Real.pi / k) := by
  obtain ⟨n, hn⟩ := Nat.exists_mul_emod_eq_one_of_coprime hm (by omega)
  refine ⟨n, ?_⟩
  rw [rotAbout_iterate]
  have hkR : (k : ℝ) ≠ 0 := by
    have : k ≠ 0 := by omega
    exact_mod_cast this
  have hdiv : m * n = 1 + k * (m * n / k) := by
    have := Nat.mod_add_div (m * n) k
    omega
  have hcast : (m : ℝ) * n = 1 + k * ((m * n / k : ℕ) : ℝ) := by exact_mod_cast hdiv
  have e : (n : ℝ) * (2 * Real.pi * m / k) =
      2 * Real.pi / k + ((m * n / k : ℕ) : ℝ) * (2 * Real.pi) := by
    have h1 : (n : ℝ) * (2 * Real.pi * m / k) = 2 * Real.pi / k * (m * n) := by ring
    have h2 : 2 * Real.pi / k * (k * ((m * n / k : ℕ) : ℝ)) =
        ((m * n / k : ℕ) : ℝ) * (k * (2 * Real.pi / k)) := by ring
    rw [h1, hcast, mul_add, mul_one, h2, k_mul_ang (by omega)]
  rw [e, rotAbout_add_nat_mul_two_pi]

theorem invariant_of_coprime {k m : ℕ} (hk : 2 ≤ k) (hm : Nat.Coprime m k) {c : Point}
    {P : Finset Point} (inv : Invariant (rotAbout c (2 * Real.pi * m / k)) P) :
    Invariant (rotAbout c (2 * Real.pi / k)) P := by
  obtain ⟨n, hn⟩ := exists_iterate_eq hk hm c
  intro p hp
  rw [← hn]
  exact iterate_mem inv hp n

/-- All rotations of order `k` about `c` have the same orbits. -/
theorem orbitFS_coprime {k m : ℕ} (hk : 2 ≤ k) (hm : Nat.Coprime m k) {c p : Point} (hp : p ≠ c) :
    orbitFS (rotAbout c (2 * Real.pi * m / k)) k p = orbitFS (rotAbout c (2 * Real.pi / k)) k p := by
  have hk0 : 0 < k := by omega
  have hR : rotAbout c (2 * Real.pi * m / k) = (rotAbout c (2 * Real.pi / k))^[m] := by
    rw [rotAbout_iterate]
    congr 1
    ring
  have hfix := iterate_rot_self hk0 hp
  have hfix' : (rotAbout c (2 * Real.pi * m / k))^[k] p = p := by
    rw [hR, ← iterate_mul, Nat.mul_comm m k, iterate_mul]
    exact iterate_fixed hfix m
  obtain ⟨n, hn⟩ := exists_iterate_eq hk hm c
  apply Finset.Subset.antisymm
  · apply orbitFS_subset (f := rotAbout c (2 * Real.pi * m / k)) _ (mem_orbitFS_self hk0 p)
    intro y hy
    rw [hR]
    exact iterate_mem (orbitFS_invariant hk0 hfix) hy m
  · apply orbitFS_subset (f := rotAbout c (2 * Real.pi / k)) _ (mem_orbitFS_self hk0 p)
    intro y hy
    rw [← hn]
    exact iterate_mem (orbitFS_invariant hk0 hfix') hy n

theorem orbits_coprime {k m : ℕ} (hk : 2 ≤ k) (hm : Nat.Coprime m k) (c : Point)
    (P : Finset Point) :
    (P.erase c).image (orbitFS (rotAbout c (2 * Real.pi * m / k)) k) = orbits c k P :=
  Finset.image_congr fun _ hp => orbitFS_coprime hk hm (Finset.ne_of_mem_erase (Finset.mem_coe.1 hp))

/-- **Theorem 1 for an arbitrary rotation of order `k`** (by `2πm/k` with `m` coprime to `k`), with the
orbits of that rotation. -/
theorem interval_theorem_order {k m : ℕ} (hk : 2 ≤ k) (hm : Nat.Coprime m k) {c : Point}
    {P : Finset Point} (inv : Invariant (rotAbout c (2 * Real.pi * m / k)) P)
    (hno : ¬ HasConvexNGon (5 * k / 2) P) :
    IntervalRepresentable ((P.erase c).image (orbitFS (rotAbout c (2 * Real.pi * m / k)) k)) := by
  rw [orbits_coprime hk hm]
  exact interval_theorem hk (invariant_of_coprime hk hm inv) hno

/-! ## The obstruction used for sharpness -/

/-- The hypotheses of Lemma 3 exclude a representation by intervals. -/
theorem not_byIntervals_of_obstruction {O : Finset (Finset Point)} {A B X Y : Finset Point}
    (hA : A ∈ O) (hB : B ∈ O) (hX : X ∈ O) (hY : Y ∈ O)
    (iXA : ¬ (X : Set Point) ⊆ convexHull ℝ (A : Set Point))
    (iXB : ¬ (X : Set Point) ⊆ convexHull ℝ (B : Set Point))
    (hXAB : (X : Set Point) ⊆ convexHull ℝ ((A : Set Point) ∪ (B : Set Point)))
    (hYAX : (Y : Set Point) ⊆ convexHull ℝ ((A : Set Point) ∪ (X : Set Point)))
    (hYBX : (Y : Set Point) ⊆ convexHull ℝ ((B : Set Point) ∪ (X : Set Point)))
    (hYX : ¬ (Y : Set Point) ⊆ convexHull ℝ (X : Set Point)) : ¬ RepresentableByIntervals O := by
  rintro ⟨a, b, hab, h⟩
  have single : ∀ U ∈ O, ∀ T ∈ O,
      ((T : Set Point) ⊆ convexHull ℝ (U : Set Point) ↔ a U ≤ a T ∧ b T ≤ b U) := by
    intro U hU T hT
    have key := h {U} (Finset.singleton_subset_iff.2 hU) (Finset.singleton_nonempty U) T hT
    have e : (⋃ V ∈ ({U} : Finset (Finset Point)), Set.Icc (a V) (b V)) = Set.Icc (a U) (b U) := by
      simp
    rw [mem_orbitClosure, hull_singleton, e, (convex_Icc (a U) (b U)).convexHull_eq,
      Set.Icc_subset_Icc_iff (hab T hT)] at key
    rw [← key]
    exact ⟨fun hh => ⟨hT, hh⟩, fun hh => hh.2⟩
  have pair : ∀ U ∈ O, ∀ V ∈ O, ∀ T ∈ O,
      (T : Set Point) ⊆ convexHull ℝ ((U : Set Point) ∪ (V : Set Point)) →
        (a U ≤ a T ∨ a V ≤ a T) ∧ (b T ≤ b U ∨ b T ≤ b V) := by
    intro U hU V hV T hT hsub
    have hUV : ({U, V} : Finset (Finset Point)) ⊆ O :=
      Finset.insert_subset hU (Finset.singleton_subset_iff.2 hV)
    have hne : ({U, V} : Finset (Finset Point)).Nonempty := Finset.insert_nonempty _ _
    have hT' := (h {U, V} hUV hne T hT).1 (mem_orbitClosure.2 ⟨hT, by rw [hull_pair]; exact hsub⟩)
    have hsub2 : convexHull ℝ (⋃ W ∈ ({U, V} : Finset (Finset Point)), Set.Icc (a W) (b W)) ⊆
        Set.Icc (min (a U) (a V)) (max (b U) (b V)) := by
      refine convexHull_min ?_ (convex_Icc _ _)
      intro x hx
      simp only [Set.mem_iUnion] at hx
      obtain ⟨W, hW, hx⟩ := hx
      rcases Finset.mem_insert.1 hW with rfl | hW
      · exact ⟨(min_le_left _ _).trans hx.1, hx.2.trans (le_max_left _ _)⟩
      · rw [Finset.mem_singleton.1 hW] at hx
        exact ⟨(min_le_right _ _).trans hx.1, hx.2.trans (le_max_right _ _)⟩
    have h3 := (Set.Icc_subset_Icc_iff (hab T hT)).1 (hT'.trans hsub2)
    exact ⟨min_le_iff.1 h3.1, le_max_iff.1 h3.2⟩
  rw [single A hA X hX] at iXA
  rw [single B hB X hX] at iXB
  rw [single X hX Y hY] at hYX
  obtain ⟨h1l, h1r⟩ := pair A hA B hB X hX hXAB
  obtain ⟨h2l, h2r⟩ := pair A hA X hX Y hY hYAX
  obtain ⟨h3l, h3r⟩ := pair B hB X hX Y hY hYBX
  rcases h1l with u | u <;> rcases h1r with v | v
  · exact iXA ⟨u, v⟩
  · have h4 : a X < a B := by
      by_contra hh
      exact iXB ⟨not_lt.1 hh, v⟩
    have h5 : b A < b X := by
      by_contra hh
      exact iXA ⟨u, not_lt.1 hh⟩
    refine hYX ⟨?_, ?_⟩
    · rcases h3l with w | w
      · linarith
      · exact w
    · rcases h2r with w | w
      · linarith
      · exact w
  · have h4 : a X < a A := by
      by_contra hh
      exact iXA ⟨not_lt.1 hh, v⟩
    have h5 : b B < b X := by
      by_contra hh
      exact iXB ⟨u, not_lt.1 hh⟩
    refine hYX ⟨?_, ?_⟩
    · rcases h2l with w | w
      · linarith
      · exact w
    · rcases h3r with w | w
      · linarith
      · exact w
  · exact iXB ⟨u, v⟩

/-- A representation by intervals allows at most two extreme members. -/
theorem card_exOrb_le_two_of_byIntervals {O : Finset (Finset Point)}
    (h : RepresentableByIntervals O) {S : Finset (Finset Point)} (hS : S ⊆ O) :
    (exOrb S).card ≤ 2 := by
  obtain ⟨a, b, hab, h⟩ := h
  by_contra hcon
  have hne : (exOrb S).Nonempty := Finset.card_pos.1 (by omega)
  obtain ⟨u, hu, hua⟩ := Finset.exists_min_image (exOrb S) a hne
  obtain ⟨v, hv, hvb⟩ := Finset.exists_max_image (exOrb S) b hne
  have hlt : ({u, v} : Finset (Finset Point)).card < (exOrb S).card :=
    lt_of_le_of_lt Finset.card_le_two (by omega)
  obtain ⟨w, hw, hwuv⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
  rw [Finset.mem_insert, Finset.mem_singleton, not_or] at hwuv
  have huS := exOrb_subset S hu
  have hvS := exOrb_subset S hv
  obtain ⟨hwS, hwH⟩ := mem_exOrb.1 hw
  have huv : ({u, v} : Finset (Finset Point)) ⊆ O :=
    Finset.insert_subset (hS huS) (Finset.singleton_subset_iff.2 (hS hvS))
  have hle : a u ≤ b v := (hab u (hS huS)).trans (hvb u hu)
  have hIcc : Set.Icc (a w) (b w) ⊆
      convexHull ℝ (⋃ U ∈ ({u, v} : Finset (Finset Point)), Set.Icc (a U) (b U)) := by
    refine (Set.Icc_subset_Icc (hua w hw) (hvb w hw)).trans ?_
    rw [← segment_eq_Icc hle]
    refine (convex_convexHull ℝ _).segment_subset ?_ ?_
    · exact subset_convexHull ℝ _ (Set.mem_iUnion₂.2
        ⟨u, Finset.mem_insert_self _ _, le_refl _, hab u (hS huS)⟩)
    · exact subset_convexHull ℝ _ (Set.mem_iUnion₂.2
        ⟨v, Finset.mem_insert_of_mem (Finset.mem_singleton_self _), hab v (hS hvS), le_refl _⟩)
  have hcl := (mem_orbitClosure.1
    ((h {u, v} huv (Finset.insert_nonempty _ _) w (hS hwS)).2 hIcc)).2
  apply hwH
  refine hcl.trans (hull_mono ?_)
  intro T hT
  rcases Finset.mem_insert.1 hT with rfl | hT
  · exact Finset.mem_erase.2 ⟨fun hh => hwuv.1 hh.symm, huS⟩
  · rw [Finset.mem_singleton.1 hT]
    exact Finset.mem_erase.2 ⟨fun hh => hwuv.2 hh.symm, hvS⟩

/-- **The two formulations agree:** for a finite family of orbits, a representation by two strict
rankings exists exactly when a representation by closed real intervals (equal endpoints allowed)
exists. -/
theorem intervalRepresentable_iff_byIntervals {k : ℕ} (hk : 0 < k) {c : Point}
    {O : Finset (Finset Point)} (hO : ∀ T ∈ O, IsOrbit c k T) :
    IntervalRepresentable O ↔ RepresentableByIntervals O := by
  refine ⟨fun h => h.byIntervals, fun h => ?_⟩
  have hfam := orbitFamily_of_isOrbit hk hO
  obtain ⟨l, r, hrep⟩ := (isTwoChoice_of_no_obstruction hfam
    (fun S hS => card_exOrb_le_two_of_byIntervals h hS)
    (fun A hA B hB X hX Y hY ob => not_byIntervals_of_obstruction hA hB hX hY ob.iXA ob.iXB ob.hXAB
      ob.hYAX ob.hYBX ob.hYX h)).exists_rep
  exact intervalRepresentable_of_rep hrep

/-- In particular the containment order of the orbit hulls is the intersection of two linear orders
(order dimension at most two). -/
theorem IntervalRepresentable.containment {O : Finset (Finset Point)}
    (h : IntervalRepresentable O) : ∃ l r : Finset Point → ℕ, Set.InjOn l O ∧ Set.InjOn r O ∧
      ∀ T ∈ O, ∀ U ∈ O,
        ((T : Set Point) ⊆ convexHull ℝ (U : Set Point) ↔ l T ≤ l U ∧ r T ≤ r U) := by
  obtain ⟨l, r, hl, hr, h⟩ := h
  refine ⟨l, r, hl.injOn, hr.injOn, ?_⟩
  intro T hT U hU
  have key := h {U} (Finset.singleton_subset_iff.2 hU) (Finset.singleton_nonempty U) T hT
  rw [mem_orbitClosure, hull_singleton, Finset.sup_singleton, Finset.sup_singleton] at key
  rw [← key]
  exact ⟨fun hh => ⟨hT, hh⟩, fun hh => hh.2⟩

end ErdosSzekeres.RotationInterval
