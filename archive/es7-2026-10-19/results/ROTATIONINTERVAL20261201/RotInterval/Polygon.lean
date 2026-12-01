import RotInterval.Polar

/-!
# A convex `⌊5k/2⌋`-gon on four orbits (Lemma 3 of the written proof)
-/

namespace ErdosSzekeres.RotationInterval

open Function

/-- `T` is the orbit of a point other than `c` under the rotation by `2π/k` about `c`. -/
def IsOrbit (c : Point) (k : ℕ) (T : Finset Point) : Prop :=
  ∃ p, p ≠ c ∧ T = orbitFS (rotAbout c (2 * Real.pi / k)) k p

theorem iterate_rot_self {c : Point} {k : ℕ} (hk : 0 < k) {p : Point} (hp : p ≠ c) :
    (rotAbout c (2 * Real.pi / k))^[k] p = p := by
  have h := iterate_minimalPeriod (f := rotAbout c (2 * Real.pi / k)) (x := p)
  rwa [minimalPeriod_rotAbout hk hp] at h

theorem IsOrbit.card {c : Point} {k : ℕ} (hk : 0 < k) {T : Finset Point} (h : IsOrbit c k T) :
    T.card = k := by
  obtain ⟨p, hp, rfl⟩ := h
  exact card_orbitFS_of_minimalPeriod (minimalPeriod_rotAbout hk hp)

theorem IsOrbit.polar {c : Point} {k : ℕ} {T : Finset Point} (h : IsOrbit c k T) :
    ∃ r θ, 0 < r ∧ T = orb c k r θ := by
  obtain ⟨p, hp, rfl⟩ := h
  obtain ⟨r, θ, hr, rfl⟩ := exists_polar c p hp
  exact ⟨r, θ, hr, orbitFS_polar c r θ⟩

theorem isOrbit_orb {c : Point} {k : ℕ} {r : ℝ} (hr : 0 < r) (θ : ℝ) : IsOrbit c k (orb c k r θ) :=
  ⟨RotationInterval.polar c r θ, polar_ne_center hr θ, (orbitFS_polar c r θ).symm⟩

theorem IsOrbit.disjoint {c : Point} {k : ℕ} (hk : 0 < k) {T U : Finset Point} (hT : IsOrbit c k T)
    (hU : IsOrbit c k U) (hne : T ≠ U) : Disjoint T U := by
  obtain ⟨p, hp, rfl⟩ := hT
  obtain ⟨q, hq, rfl⟩ := hU
  by_contra hcon
  apply hne
  have hfp := iterate_rot_self hk hp
  have hfq := iterate_rot_self hk hq
  apply Finset.Subset.antisymm
  · have h1 := mem_orbitFS_of_not_disjoint hk hfq hfp (fun h => hcon h.symm)
    exact orbitFS_subset (orbitFS_invariant hk hfq) h1
  · have h1 := mem_orbitFS_of_not_disjoint hk hfp hfq hcon
    exact orbitFS_subset (orbitFS_invariant hk hfp) h1

theorem orbitFamily_of_isOrbit {c : Point} {k : ℕ} (hk : 0 < k) {O : Finset (Finset Point)}
    (h : ∀ T ∈ O, IsOrbit c k T) : OrbitFamily (rotAff c (2 * Real.pi / k)) O where
  inj := rotAbout_injective c _
  inv := by
    intro T hT
    obtain ⟨p, hp, rfl⟩ := h T hT
    exact orbitFS_invariant hk (iterate_rot_self hk hp)
  trans := by
    intro T hT p hpT q hqT
    obtain ⟨x, hx, rfl⟩ := h T hT
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hpT
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hqT
    refine ⟨j + (k - i), ?_⟩
    show (rotAbout c (2 * Real.pi / k))^[j + (k - i)] ((rotAbout c (2 * Real.pi / k))^[i] x) = _
    rw [iterate_add_apply, ← iterate_add_apply _ (k - i) i,
      Nat.sub_add_cancel (Finset.mem_range.1 hi).le, iterate_rot_self hk hx]
  nonempty := by
    intro T hT
    obtain ⟨x, _, rfl⟩ := h T hT
    exact ⟨x, mem_orbitFS_self hk x⟩
  disj := fun T hT U hU hne => (h T hT).disjoint hk (h U hU) hne

/-- If the orbit `X` is not contained in the hull of the orbit `Z`, all points of `X` are extreme in
the hull of the two orbits. -/
theorem extreme_pair {c : Point} {k : ℕ} (hk : 0 < k) {X Z : Finset Point} (hX : IsOrbit c k X)
    (hZ : IsOrbit c k Z) (hne : X ≠ Z) (hXZ : ¬ (X : Set Point) ⊆ convexHull ℝ (Z : Set Point))
    {p : Point} (hp : p ∈ X) :
    p ∈ (convexHull ℝ ((X : Set Point) ∪ (Z : Set Point))).extremePoints ℝ := by
  have hfam : OrbitFamily (rotAff c (2 * Real.pi / k)) ({X, Z} : Finset (Finset Point)) := by
    apply orbitFamily_of_isOrbit hk
    intro T hT
    rcases Finset.mem_insert.1 hT with rfl | hT
    · exact hX
    · rw [Finset.mem_singleton.1 hT]
      exact hZ
  have hXex : X ∈ exOrb ({X, Z} : Finset (Finset Point)) := by
    refine mem_exOrb.2 ⟨Finset.mem_insert_self _ _, ?_⟩
    rw [Finset.erase_insert (by simpa using hne), hull_singleton]
    exact hXZ
  have := extreme_of_mem_hullVerts (hfam.mem_hullVerts_of_exOrb hXex hp)
  simpa using this

/-- An extreme point of a convex set is not in the convex hull of other points of the set. -/
theorem not_mem_hull_of_extreme {H S : Set Point} (hH : Convex ℝ H) {p : Point}
    (hp : p ∈ H.extremePoints ℝ) (hS : S ⊆ H) (hpS : p ∉ S) : p ∉ convexHull ℝ S := by
  intro hmem
  exact hpS (extremePoints_convexHull_subset
    (inter_extremePoints_subset_extremePoints_of_subset (convexHull_min hS hH) ⟨hmem, hp⟩))

/-- A supporting line through two points separates each of them from the others. -/
theorem not_mem_hull_of_support {S : Set Point} {p q : Point} (d : ℝ) (hpq : p ≠ q)
    (h : ∀ r ∈ S, r = q ∨ 0 < d * orient p q r) : p ∉ convexHull ℝ S := by
  intro hmem
  have hsub : S ⊆ insert q {r : Point | 0 < d * orient p q r} := fun r hr => h r hr
  rcases convexHull_min hsub (Suk.convex_insert_scaled_orient_positive p q d) hmem with h' | h'
  · exact hpq h'
  · have : orient p q p = 0 := orient_self_left p q
    simp [this] at h'

/-- Two incomparable orbits have different phases. -/
theorem exists_gap_phase {c : Point} {k : ℕ} (hk : 2 ≤ k) {Z : Finset Point} (hZ : IsOrbit c k Z)
    {x θ : ℝ} (hx : 0 < x)
    (h1 : ¬ (Z : Set Point) ⊆ convexHull ℝ (orb c k x θ : Set Point))
    (h2 : ¬ (orb c k x θ : Set Point) ⊆ convexHull ℝ (Z : Set Point)) :
    ∃ z φ, 0 < z ∧ θ < φ ∧ φ < θ + 2 * Real.pi / k ∧ Z = orb c k z φ := by
  obtain ⟨z, φ₀, hz, rfl⟩ := hZ.polar
  obtain ⟨φ, h3, h4, h5⟩ := exists_phase (by omega : 0 < k) c z θ φ₀
  refine ⟨z, φ, hz, lt_of_le_of_ne h3 ?_, h4, h5⟩
  rintro rfl
  rw [h5] at h1 h2
  rcases le_total z x with hzx | hzx
  · exact h1 (nested_of_phase_eq hk c hz hzx)
  · exact h2 (nested_of_phase_eq hk c hx hzx)

theorem pairData_of_incomparable {c : Point} {k : ℕ} (hk : 2 ≤ k) {x z θ φ : ℝ} (hx : 0 < x)
    (hz : 0 < z) (lo : θ < φ) (hi : φ < θ + 2 * Real.pi / k)
    (hne : orb c k x θ ≠ orb c k z φ)
    (h1 : ¬ (orb c k z φ : Set Point) ⊆ convexHull ℝ (orb c k x θ : Set Point))
    (h2 : ¬ (orb c k x θ : Set Point) ⊆ convexHull ℝ (orb c k z φ : Set Point)) :
    PairData c k x z θ φ
      (convexHull ℝ ((orb c k x θ : Set Point) ∪ (orb c k z φ : Set Point))) where
  hk := hk
  hx := hx
  hz := hz
  lo := lo
  hi := hi
  conv := convex_convexHull ℝ _
  center := convexHull_mono Set.subset_union_left (center_mem_hull_orb hk c x θ)
  extX := fun j => extreme_pair (by omega) (isOrbit_orb hx θ) (isOrbit_orb hz φ) hne h2
    (vtx_mem_orb (by omega) c x θ j)
  extZ := fun j => by
    rw [Set.union_comm]
    exact extreme_pair (by omega) (isOrbit_orb hz φ) (isOrbit_orb hx θ) (Ne.symm hne) h1
      (vtx_mem_orb (by omega) c z φ j)

theorem vtx_injOn {c : Point} {k : ℕ} (hk : 0 < k) {r : ℝ} (hr : 0 < r) (θ : ℝ) :
    Set.InjOn (fun j : ℕ => vtx c k r θ (j : ℤ)) (Finset.range k : Set ℕ) := by
  have hα := ang_pos hk
  have hkα := k_mul_ang hk
  have key : ∀ i j : ℕ, i < j → j < k → vtx c k r θ (i : ℤ) ≠ vtx c k r θ (j : ℤ) := by
    intro i j hij hjk
    have h1 : (i : ℝ) + 1 ≤ j := by exact_mod_cast hij
    have h2 : (j : ℝ) + 1 ≤ k := by exact_mod_cast hjk
    have h3 : (0 : ℝ) ≤ i := Nat.cast_nonneg i
    have m1 := mul_le_mul_of_nonneg_right h1 hα.le
    have m2 := mul_le_mul_of_nonneg_right h2 hα.le
    have m3 := mul_nonneg h3 hα.le
    refine polar_ne hr hr ?_ ?_ <;> push_cast <;> linarith
  intro i hi j hj hij
  have hi' : i < k := Finset.mem_range.1 (Finset.mem_coe.1 hi)
  have hj' : j < k := Finset.mem_range.1 (Finset.mem_coe.1 hj)
  rcases lt_trichotomy i j with h | h | h
  · exact absurd hij (key i j h hj')
  · exact h
  · exact absurd hij.symm (key j i h hi')

/-- The gaps in which two points are inserted: the even numbers `0, 2, …, 2⌊k/2⌋ - 2`. -/
def gaps (k : ℕ) : Finset ℕ := (Finset.range (k / 2)).image (2 * ·)

theorem mem_gaps {k j : ℕ} : j ∈ gaps k ↔ ∃ t, t < k / 2 ∧ 2 * t = j := by
  simp [gaps]

theorem card_gaps (k : ℕ) : (gaps k).card = k / 2 := by
  unfold gaps
  rw [Finset.card_image_of_injective _ (fun a b h => by simpa using h), Finset.card_range]

theorem gaps_subset (k : ℕ) : gaps k ⊆ Finset.range k := by
  intro j hj
  obtain ⟨t, ht, rfl⟩ := mem_gaps.1 hj
  rw [Finset.mem_range]
  omega

/-- The vertex set of the polygon: all of `X`, the points of `A` and `B` in the gaps from `gaps k`, the
points of `Y` in the other gaps. -/
noncomputable def polygon (c : Point) (k : ℕ) (a b x y φ ψ θ η : ℝ) : Finset Point :=
  ((Finset.range k).image (fun j : ℕ => vtx c k x θ (j : ℤ)) ∪
    ((gaps k).image (fun j : ℕ => vtx c k a φ (j : ℤ)) ∪
      (gaps k).image (fun j : ℕ => vtx c k b ψ (j : ℤ)))) ∪
    (Finset.range k \ gaps k).image (fun j : ℕ => vtx c k y η (j : ℤ))

theorem mem_polygon {c : Point} {k : ℕ} {a b x y φ ψ θ η : ℝ} {p : Point} :
    p ∈ polygon c k a b x y φ ψ θ η ↔
      (∃ j : ℕ, j < k ∧ p = vtx c k x θ (j : ℤ)) ∨
      (∃ j : ℕ, j ∈ gaps k ∧ p = vtx c k a φ (j : ℤ)) ∨
      (∃ j : ℕ, j ∈ gaps k ∧ p = vtx c k b ψ (j : ℤ)) ∨
      (∃ j : ℕ, j < k ∧ j ∉ gaps k ∧ p = vtx c k y η (j : ℤ)) := by
  simp only [polygon, Finset.mem_union, Finset.mem_image, Finset.mem_sdiff, Finset.mem_range]
  constructor
  · rintro ((⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩) | ⟨j, hj, rfl⟩)
    · exact Or.inl ⟨j, hj, rfl⟩
    · exact Or.inr (Or.inl ⟨j, hj, rfl⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨j, hj, rfl⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨j, hj.1, hj.2, rfl⟩))
  · rintro (⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩ | ⟨j, hj, hj', rfl⟩)
    · exact Or.inl (Or.inl ⟨j, hj, rfl⟩)
    · exact Or.inl (Or.inr (Or.inl ⟨j, hj, rfl⟩))
    · exact Or.inl (Or.inr (Or.inr ⟨j, hj, rfl⟩))
    · exact Or.inr ⟨j, ⟨hj, hj'⟩, rfl⟩

/-- Two indices below `k` in different residue classes differ by `1, …, k - 1` modulo `k`. -/
theorem exists_residue_ne {k : ℕ} (_hk : 0 < k) {i j : ℕ} (hi : i < k) (hj : j < k) (hij : j ≠ i) :
    ∃ m n : ℤ, 1 ≤ m ∧ m ≤ k - 1 ∧ (j : ℤ) = i + m + n * k := by
  rcases lt_or_gt_of_ne hij with h | h
  · exact ⟨(j : ℤ) - i + k, -1, by omega, by omega, by ring⟩
  · exact ⟨(j : ℤ) - i, 0, by omega, by omega, by ring⟩

/-- **Lemma 3.** Let `A, B, X, Y` be four distinct orbits of the rotation by `2π/k` about `c`, `k ≥ 2`.
If `A, B, X` are pairwise incomparable under containment in convex hulls, `X ⊆ H(A, B)`,
`Y ⊆ H(A, X) ∩ H(B, X)` and `Y ⊄ H(X)`, then `A ∪ B ∪ X ∪ Y` contains a convex `⌊5k/2⌋`-gon. -/
theorem four_orbit_polygon {k : ℕ} (hk : 2 ≤ k) {c : Point} {A B X Y : Finset Point}
    (hA : IsOrbit c k A) (hB : IsOrbit c k B) (hX : IsOrbit c k X) (hY : IsOrbit c k Y)
    (dAB : A ≠ B) (dAX : A ≠ X) (dAY : A ≠ Y) (dBX : B ≠ X) (dBY : B ≠ Y) (dXY : X ≠ Y)
    (iAB : ¬ (A : Set Point) ⊆ convexHull ℝ (B : Set Point))
    (iBA : ¬ (B : Set Point) ⊆ convexHull ℝ (A : Set Point))
    (iAX : ¬ (A : Set Point) ⊆ convexHull ℝ (X : Set Point))
    (iXA : ¬ (X : Set Point) ⊆ convexHull ℝ (A : Set Point))
    (iBX : ¬ (B : Set Point) ⊆ convexHull ℝ (X : Set Point))
    (iXB : ¬ (X : Set Point) ⊆ convexHull ℝ (B : Set Point))
    (hXAB : (X : Set Point) ⊆ convexHull ℝ ((A : Set Point) ∪ (B : Set Point)))
    (hYAX : (Y : Set Point) ⊆ convexHull ℝ ((A : Set Point) ∪ (X : Set Point)))
    (hYBX : (Y : Set Point) ⊆ convexHull ℝ ((B : Set Point) ∪ (X : Set Point)))
    (hYX : ¬ (Y : Set Point) ⊆ convexHull ℝ (X : Set Point)) :
    HasConvexNGon (5 * k / 2) (A ∪ B ∪ X ∪ Y) := by
  have hk0 : 0 < k := by omega
  -- `X` is not contained in the hull of `Y`
  have iXY : ¬ (X : Set Point) ⊆ convexHull ℝ (Y : Set Point) := by
    intro hsub
    obtain ⟨p, hp, hXp⟩ := hX
    have hpX : p ∈ X := by
      rw [hXp]
      exact mem_orbitFS_self hk0 p
    have hext := extreme_pair hk0 ⟨p, hp, hXp⟩ hA (Ne.symm dAX) iXA hpX
    have hYH : (Y : Set Point) ⊆ convexHull ℝ ((X : Set Point) ∪ (A : Set Point)) := by
      rw [Set.union_comm]
      exact hYAX
    refine not_mem_hull_of_extreme (convex_convexHull ℝ _) hext hYH (fun hpY => ?_) (hsub hpX)
    exact Finset.disjoint_left.1 (IsOrbit.disjoint hk0 ⟨p, hp, hXp⟩ hY dXY) hpX hpY
  have disjAB := hA.disjoint hk0 hB dAB
  have disjAX := hA.disjoint hk0 hX dAX
  have disjAY := hA.disjoint hk0 hY dAY
  have disjBX := hB.disjoint hk0 hX dBX
  have disjBY := hB.disjoint hk0 hY dBY
  have disjXY := hX.disjoint hk0 hY dXY
  -- extreme points of `H(A, B)`
  have extA : ∀ p ∈ A, p ∈ (convexHull ℝ ((A : Set Point) ∪ (B : Set Point))).extremePoints ℝ :=
    fun p hp => extreme_pair hk0 hA hB dAB iAB hp
  have extB : ∀ p ∈ B, p ∈ (convexHull ℝ ((A : Set Point) ∪ (B : Set Point))).extremePoints ℝ := by
    intro p hp
    rw [Set.union_comm]
    exact extreme_pair hk0 hB hA (Ne.symm dAB) iBA hp
  -- polar forms with phases in the gaps of `X`
  obtain ⟨x, θ, hx, rfl⟩ := hX.polar
  obtain ⟨a, φ, ha, loA, hiA, rfl⟩ := exists_gap_phase hk hA hx iAX iXA
  obtain ⟨b, ψ, hb, loB, hiB, rfl⟩ := exists_gap_phase hk hB hx iBX iXB
  obtain ⟨y, η, hy, loY, hiY, rfl⟩ := exists_gap_phase hk hY hx hYX iXY
  have PA := pairData_of_incomparable hk hx ha loA hiA (Ne.symm dAX) iAX iXA
  have PB := pairData_of_incomparable hk hx hb loB hiB (Ne.symm dBX) iBX iXB
  have PY := pairData_of_incomparable hk hx hy loY hiY dXY hYX iXY
  have yA : ∀ j, vtx c k y η j ∈
      convexHull ℝ ((orb c k x θ : Set Point) ∪ (orb c k a φ : Set Point)) := by
    intro j
    rw [Set.union_comm]
    exact hYAX (Finset.mem_coe.2 (vtx_mem_orb hk0 c y η j))
  have yB : ∀ j, vtx c k y η j ∈
      convexHull ℝ ((orb c k x θ : Set Point) ∪ (orb c k b ψ : Set Point)) := by
    intro j
    rw [Set.union_comm]
    exact hYBX (Finset.mem_coe.2 (vtx_mem_orb hk0 c y η j))
  set Q := polygon c k a b x y φ ψ θ η with hQ
  -- supporting lines
  have E1 : ∀ i : ℕ, i < k → i ∉ gaps k → ∀ r ∈ Q, r ≠ vtx c k x θ i → r ≠ vtx c k y η i →
      0 < orient (vtx c k x θ i) (vtx c k y η i) r := by
    intro i hi hiD r hr hrx hry
    rcases mem_polygon.1 hr with ⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩ | ⟨j, hj, hjD, rfl⟩
    · obtain ⟨m, n, h1, h2, h3⟩ := exists_residue_ne hk0 hi hj (fun h => hrx (by rw [h]))
      rw [h3, vtx_add_mul hk0]
      exact PY.p1 i m h1 h2
    · obtain ⟨m, n, h1, h2, h3⟩ := exists_residue_ne hk0 hi
        (Finset.mem_range.1 (gaps_subset k hj)) (fun h => hiD (h ▸ hj))
      rw [h3, vtx_add_mul hk0]
      exact cross_fwd PA PY rfl yA i m h1 h2
    · obtain ⟨m, n, h1, h2, h3⟩ := exists_residue_ne hk0 hi
        (Finset.mem_range.1 (gaps_subset k hj)) (fun h => hiD (h ▸ hj))
      rw [h3, vtx_add_mul hk0]
      exact cross_fwd PB PY rfl yB i m h1 h2
    · obtain ⟨m, n, h1, h2, h3⟩ := exists_residue_ne hk0 hi hj (fun h => hry (by rw [h]))
      rw [h3, vtx_add_mul hk0]
      exact PY.p2 i m h1 h2
  have E2 : ∀ i : ℕ, i < k → i ∉ gaps k → ∀ r ∈ Q, r ≠ vtx c k y η i →
      r ≠ vtx c k x θ ((i : ℤ) + 1) →
      0 < orient (vtx c k y η i) (vtx c k x θ ((i : ℤ) + 1)) r := by
    intro i hi hiD r hr hry hrx
    rcases mem_polygon.1 hr with ⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩ | ⟨j, hj, hjD, rfl⟩
    · obtain ⟨m, n, h1, h2, h3⟩ := exists_residue hk0 ((i : ℤ) + 1) (j : ℤ)
      rw [h3, vtx_add_mul hk0]
      rcases eq_or_lt_of_le h1 with rfl | hm
      · exfalso
        apply hrx
        rw [h3, vtx_add_mul hk0, add_zero]
      · exact PY.p3 i m (by omega) h2
    · obtain ⟨m, n, h1, h2, h3⟩ := exists_residue_ne hk0 hi
        (Finset.mem_range.1 (gaps_subset k hj)) (fun h => hiD (h ▸ hj))
      rw [h3, vtx_add_mul hk0]
      exact cross_bwd PA PY rfl yA i m h1 h2
    · obtain ⟨m, n, h1, h2, h3⟩ := exists_residue_ne hk0 hi
        (Finset.mem_range.1 (gaps_subset k hj)) (fun h => hiD (h ▸ hj))
      rw [h3, vtx_add_mul hk0]
      exact cross_bwd PB PY rfl yB i m h1 h2
    · obtain ⟨m, n, h1, h2, h3⟩ := exists_residue_ne hk0 hi hj (fun h => hry (by rw [h]))
      rw [h3, vtx_add_mul hk0]
      exact PY.p4 i m h1 h2
  -- membership in the four orbits
  have memX : ∀ j : ℤ, vtx c k x θ j ∈ orb c k x θ := fun j => vtx_mem_orb hk0 c x θ j
  have memA : ∀ j : ℤ, vtx c k a φ j ∈ orb c k a φ := fun j => vtx_mem_orb hk0 c a φ j
  have memB : ∀ j : ℤ, vtx c k b ψ j ∈ orb c k b ψ := fun j => vtx_mem_orb hk0 c b ψ j
  have memY : ∀ j : ℤ, vtx c k y η j ∈ orb c k y η := fun j => vtx_mem_orb hk0 c y η j
  have nXY : ∀ i j : ℤ, vtx c k x θ i ≠ vtx c k y η j := fun i j h =>
    Finset.disjoint_left.1 disjXY (memX i) (h ▸ memY j)
  have hQsub : Q ⊆ orb c k a φ ∪ orb c k b ψ ∪ orb c k x θ ∪ orb c k y η := by
    intro p hp
    simp only [Finset.mem_union]
    rcases mem_polygon.1 hp with ⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩ | ⟨j, hj, hjD, rfl⟩
    · exact Or.inl (Or.inr (memX j))
    · exact Or.inl (Or.inl (Or.inl (memA j)))
    · exact Or.inl (Or.inl (Or.inr (memB j)))
    · exact Or.inr (memY j)
  have hXH : (orb c k x θ : Set Point) ⊆
      convexHull ℝ ((orb c k a φ : Set Point) ∪ (orb c k b ψ : Set Point)) := hXAB
  have hYH : (orb c k y η : Set Point) ⊆
      convexHull ℝ ((orb c k a φ : Set Point) ∪ (orb c k b ψ : Set Point)) := by
    refine hYAX.trans (convexHull_min (Set.union_subset ?_ hXH) (convex_convexHull ℝ _))
    exact Set.subset_union_left.trans (subset_convexHull ℝ _)
  have hQH : (Q : Set Point) ⊆
      convexHull ℝ ((orb c k a φ : Set Point) ∪ (orb c k b ψ : Set Point)) := by
    intro p hp
    have hp' := hQsub (Finset.mem_coe.1 hp)
    simp only [Finset.mem_union] at hp'
    rcases hp' with ((hp' | hp') | hp') | hp'
    · exact subset_convexHull ℝ _ (Or.inl (Finset.mem_coe.2 hp'))
    · exact subset_convexHull ℝ _ (Or.inr (Finset.mem_coe.2 hp'))
    · exact hXH (Finset.mem_coe.2 hp')
    · exact hYH (Finset.mem_coe.2 hp')
  have swap : ∀ u v w : Point, orient v u w = -orient u v w := by
    intro u v w
    simp only [orient]
    ring
  -- convex position
  have hconv : ConvexPosition Q := by
    rw [convexPosition_iff]
    intro p hp
    have hdiff : ((Q : Set Point) \ {p}) ⊆
        convexHull ℝ ((orb c k a φ : Set Point) ∪ (orb c k b ψ : Set Point)) :=
      Set.diff_subset.trans hQH
    have hpn : p ∉ (Q : Set Point) \ {p} := fun h => h.2 rfl
    rcases mem_polygon.1 (Finset.mem_coe.1 hp) with
      ⟨j, hj, hpj⟩ | ⟨j, hj, hpj⟩ | ⟨j, hj, hpj⟩ | ⟨j, hj, hjD, hpj⟩
    · by_cases hjD : j ∈ gaps k
      · -- use the gap before `j`
        obtain ⟨i, hi, hiD, n, hin⟩ : ∃ i : ℕ, i < k ∧ i ∉ gaps k ∧ ∃ n : ℤ,
            ((i : ℤ) + 1) = j + n * k := by
          obtain ⟨t, ht, hjt⟩ := mem_gaps.1 hjD
          rcases Nat.eq_zero_or_pos j with rfl | hj0
          · refine ⟨k - 1, by omega, ?_, 1, by omega⟩
            intro hh
            obtain ⟨s, hs, hks⟩ := mem_gaps.1 hh
            omega
          · refine ⟨j - 1, by omega, ?_, 0, by omega⟩
            intro hh
            obtain ⟨s, hs, hks⟩ := mem_gaps.1 hh
            omega
        have hXi : vtx c k x θ ((i : ℤ) + 1) = p := by rw [hin, vtx_add_mul hk0, hpj]
        refine not_mem_hull_of_support (q := vtx c k y η i) (-1) ?_ ?_
        · rw [hpj]
          exact nXY _ _
        · intro r hr
          by_cases hry : r = vtx c k y η i
          · exact Or.inl hry
          · right
            have hrQ : r ∈ Q := Finset.mem_coe.1 hr.1
            have hrp : r ≠ vtx c k x θ ((i : ℤ) + 1) := by
              rw [hXi]
              exact hr.2
            have := E2 i hi hiD r hrQ hry hrp
            rw [hXi] at this
            rw [swap (vtx c k y η i) p r]
            linarith
      · refine not_mem_hull_of_support (q := vtx c k y η j) 1 ?_ ?_
        · rw [hpj]
          exact nXY _ _
        · intro r hr
          by_cases hry : r = vtx c k y η j
          · exact Or.inl hry
          · right
            have hrQ : r ∈ Q := Finset.mem_coe.1 hr.1
            have hrp : r ≠ vtx c k x θ j := by
              rw [← hpj]
              exact hr.2
            have := E1 j hj hjD r hrQ hrp hry
            rw [hpj]
            linarith
    · exact not_mem_hull_of_extreme (convex_convexHull ℝ _) (extA p (hpj ▸ memA j)) hdiff hpn
    · exact not_mem_hull_of_extreme (convex_convexHull ℝ _) (extB p (hpj ▸ memB j)) hdiff hpn
    · refine not_mem_hull_of_support (q := vtx c k x θ j) (-1) ?_ ?_
      · rw [hpj]
        exact (nXY _ _).symm
      · intro r hr
        by_cases hrx : r = vtx c k x θ j
        · exact Or.inl hrx
        · right
          have hrQ : r ∈ Q := Finset.mem_coe.1 hr.1
          have hrp : r ≠ vtx c k y η j := by
            rw [← hpj]
            exact hr.2
          have := E1 j hj hjD r hrQ hrx hrp
          rw [hpj, swap (vtx c k x θ j) (vtx c k y η j) r]
          linarith
  -- number of vertices
  have subA : (gaps k).image (fun j : ℕ => vtx c k a φ (j : ℤ)) ⊆ orb c k a φ := by
    intro p hp
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.1 hp
    exact memA j
  have subB : (gaps k).image (fun j : ℕ => vtx c k b ψ (j : ℤ)) ⊆ orb c k b ψ := by
    intro p hp
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.1 hp
    exact memB j
  have subX : (Finset.range k).image (fun j : ℕ => vtx c k x θ (j : ℤ)) ⊆ orb c k x θ := by
    intro p hp
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.1 hp
    exact memX j
  have subY : (Finset.range k \ gaps k).image (fun j : ℕ => vtx c k y η (j : ℤ)) ⊆
      orb c k y η := by
    intro p hp
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.1 hp
    exact memY j
  have hgs : (gaps k : Set ℕ) ⊆ (Finset.range k : Set ℕ) := Finset.coe_subset.2 (gaps_subset k)
  have hcard : Q.card = 5 * k / 2 := by
    rw [hQ]
    unfold polygon
    rw [Finset.card_union_of_disjoint, Finset.card_union_of_disjoint, Finset.card_union_of_disjoint,
      Finset.card_image_of_injOn (vtx_injOn hk0 hx θ),
      Finset.card_image_of_injOn ((vtx_injOn hk0 ha φ).mono hgs),
      Finset.card_image_of_injOn ((vtx_injOn hk0 hb ψ).mono hgs),
      Finset.card_image_of_injOn ((vtx_injOn hk0 hy η).mono
        (Finset.coe_subset.2 Finset.sdiff_subset)), Finset.card_range, card_gaps]
    · have h1 := Finset.card_sdiff_add_card_eq_card (gaps_subset k)
      rw [card_gaps, Finset.card_range] at h1
      omega
    · exact Finset.disjoint_of_subset_left subA (Finset.disjoint_of_subset_right subB disjAB)
    · refine Finset.disjoint_union_right.2 ⟨?_, ?_⟩
      · exact Finset.disjoint_of_subset_left subX (Finset.disjoint_of_subset_right subA disjAX.symm)
      · exact Finset.disjoint_of_subset_left subX (Finset.disjoint_of_subset_right subB disjBX.symm)
    · refine Finset.disjoint_union_left.2 ⟨?_, Finset.disjoint_union_left.2 ⟨?_, ?_⟩⟩
      · exact Finset.disjoint_of_subset_left subX (Finset.disjoint_of_subset_right subY disjXY)
      · exact Finset.disjoint_of_subset_left subA (Finset.disjoint_of_subset_right subY disjAY)
      · exact Finset.disjoint_of_subset_left subB (Finset.disjoint_of_subset_right subY disjBY)
  exact ⟨Q, hQsub, hcard, hconv⟩

end ErdosSzekeres.RotationInterval
