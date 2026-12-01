import NestedOrbitsBound

/-!
# Strictness of the nesting is not needed

For three-point orbits whose closed triangles are only weakly nested, `T_j ⊆ T_i` for `i < j`
(common boundary points and even equal triangles are allowed), the bound `h + 2` and the hexagon
theorem still hold: shrinking the `i`-th orbit by the factor `(1 - s)^i` makes the nesting strict,
and for small `s` a set in convex position stays in convex position.
-/

namespace ErdosSzekeres.NestedOrbits

open Filter Topology

/-! ## 1. Homotheties -/

/-- The homothety with centre `o` and factor `c`. -/
noncomputable def scale (o : Point) (c : ℝ) (x : Point) : Point := o + c • (x - o)

theorem scale_zero (o : Point) (c : ℝ) (x : Point) :
    scale o c x 0 = o 0 + c * (x 0 - o 0) := rfl

theorem scale_one (o : Point) (c : ℝ) (x : Point) :
    scale o c x 1 = o 1 + c * (x 1 - o 1) := rfl

theorem rot_scale (o : Point) (c : ℝ) (x : Point) :
    rot o (scale o c x) = scale o c (rot o x) := by
  apply point_ext
  · simp only [rot_zero, scale_zero, scale_one]
    ring
  · simp only [rot_one, scale_zero, scale_one]
    ring

theorem scale_mem_orbit3 {o p x : Point} {c : ℝ} (hx : x ∈ orbit3 o p) :
    scale o c x ∈ orbit3 o (scale o c p) := by
  rcases mem_orbit3.1 hx with h | h | h
  · rw [h]; exact self_mem_orbit3 _ _
  · rw [h, ← rot_scale]; exact rot_mem_orbit3 _ _
  · rw [h, ← rot_scale, ← rot_scale]; exact rot_rot_mem_orbit3 _ _

theorem orient_scale (o a b z : Point) (c d : ℝ) :
    orient (scale o c a) (scale o c b) (scale o d z) =
      c * (c - d) * orient o a b + c * d * orient a b z := by
  simp only [orient, scale_zero, scale_one]
  ring

/-- If `q` is in the closed triangle of `p`, a smaller copy of the orbit of `q` is strictly inside
a larger copy of the triangle of `p`. -/
theorem nested_scale {o p q : Point} (hpo : p ≠ o) (hq : q ∈ tri o p) {c d : ℝ} (hd : 0 ≤ d)
    (hdc : d < c) : StrictlyNested o (scale o c p) (scale o d q) := by
  have hc : 0 < c := lt_of_le_of_lt hd hdc
  have e1 : tri o (rot o p) = tri o p := by
    unfold tri
    rw [orbit3_rot]
  have e2 : tri o (rot o (rot o p)) = tri o p := by
    unfold tri
    rw [orbit3_rot, orbit3_rot]
  have k0 := orient_centre_rot_pos hpo
  have k1 := orient_centre_rot_pos (rot_ne_centre hpo)
  have k2 := orient_centre_rot_pos (rot_ne_centre (rot_ne_centre hpo))
  rw [rot_rot_rot] at k2
  have n0 := orient_nonneg_of_mem_tri hpo hq
  have n1 := orient_nonneg_of_mem_tri (p := rot o p) (rot_ne_centre hpo) (by rw [e1]; exact hq)
  have n2 := orient_nonneg_of_mem_tri (p := rot o (rot o p)) (rot_ne_centre (rot_ne_centre hpo))
    (by rw [e2]; exact hq)
  rw [rot_rot_rot] at n2
  have pos : ∀ a b : Point, 0 < orient o a b → 0 ≤ orient a b q →
      0 < orient (scale o c a) (scale o c b) (scale o d q) := by
    intro a b h1 h2
    rw [orient_scale]
    exact add_pos_of_pos_of_nonneg (mul_pos (mul_pos hc (sub_pos.2 hdc)) h1)
      (mul_nonneg (mul_nonneg hc.le hd) h2)
  rw [strictlyNested_iff_orient, rot_scale, rot_scale]
  exact ⟨pos _ _ k0 n0, pos _ _ k1 n1, pos _ _ k2 n2⟩

/-! ## 2. Convex position is an open condition -/

/-- If the points `φ x₀ i`, `i ∈ T`, are different and in convex position, so are the points
`φ x i` for all `x` near `x₀`. -/
theorem convexPosition_eventually {X ι : Type*} [TopologicalSpace X] {x₀ : X} {T : Finset ι}
    {φ : X → ι → Point} (hinj : Set.InjOn (φ x₀) (T : Set ι))
    (hT : ConvexPosition (T.image (φ x₀))) (hc : ∀ i ∈ T, ContinuousAt (fun x => φ x i) x₀) :
    ∀ᶠ x in 𝓝 x₀, Set.InjOn (φ x) (T : Set ι) ∧ ConvexPosition (T.image (φ x)) := by
  have hsep : ∀ i ∈ T, ∃ (f : Point →L[ℝ] ℝ) (u : ℝ), f (φ x₀ i) < u ∧
      ∀ j ∈ T, j ≠ i → u < f (φ x₀ j) := by
    intro i hi
    have hmem : φ x₀ i ∈ ((T.image (φ x₀) : Finset Point) : Set Point) :=
      Finset.mem_coe.2 (Finset.mem_image_of_mem _ hi)
    have hnot := (convexPosition_iff _).1 hT (φ x₀ i) hmem
    have hfin : (((T.image (φ x₀) : Finset Point) : Set Point) \ {φ x₀ i}).Finite :=
      (T.image (φ x₀)).finite_toSet.subset Set.diff_subset
    obtain ⟨f, u, h1, h2⟩ := geometric_hahn_banach_point_closed
      (convex_convexHull ℝ _) hfin.isClosed_convexHull hnot
    refine ⟨f, u, h1, fun j hj hji => h2 _ (subset_convexHull ℝ _ ⟨?_, ?_⟩)⟩
    · exact Finset.mem_coe.2 (Finset.mem_image_of_mem _ hj)
    · intro h
      exact hji (hinj (Finset.mem_coe.2 hj) (Finset.mem_coe.2 hi) (Set.mem_singleton_iff.1 h))
  choose! f u hfu hfy using hsep
  have hev1 : ∀ᶠ x in 𝓝 x₀, ∀ i ∈ T, f i (φ x i) < u i := by
    rw [Filter.eventually_all_finset]
    intro i hi
    have hcont : ContinuousAt (fun x => f i (φ x i)) x₀ :=
      (f i).continuous.continuousAt.comp (hc i hi)
    exact hcont.eventually_lt continuousAt_const (hfu i hi)
  have hev2 : ∀ᶠ x in 𝓝 x₀, ∀ i ∈ T, ∀ j ∈ T, j ≠ i → u i < f i (φ x j) := by
    rw [Filter.eventually_all_finset]
    intro i hi
    rw [Filter.eventually_all_finset]
    intro j hj
    by_cases hji : j = i
    · exact Filter.Eventually.of_forall (fun x h => absurd hji h)
    · have hcont : ContinuousAt (fun x => f i (φ x j)) x₀ :=
        (f i).continuous.continuousAt.comp (hc j hj)
      filter_upwards [continuousAt_const.eventually_lt hcont (hfy i hi j hj hji)] with x hx _
        using hx
  filter_upwards [hev1, hev2] with x hx1 hx2
  constructor
  · intro i hi j hj hij
    by_contra hne
    have h1 := hx1 i (Finset.mem_coe.1 hi)
    have h2 := hx2 i (Finset.mem_coe.1 hi) j (Finset.mem_coe.1 hj) (Ne.symm hne)
    rw [hij] at h1
    exact lt_asymm h1 h2
  · rw [convexPosition_iff]
    intro z hz hmem
    obtain ⟨i, hi, hiz⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hz)
    have hsub : ((T.image (φ x) : Finset Point) : Set Point) \ {z} ⊆ {w | u i < f i w} := by
      rintro w ⟨hw, hwz⟩
      obtain ⟨j, hj, hjw⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hw)
      show u i < f i w
      rw [← hjw]
      refine hx2 i hi j hj ?_
      intro h
      apply hwz
      rw [Set.mem_singleton_iff, ← hjw, ← hiz, h]
    have hconv : Convex ℝ {w : Point | u i < f i w} :=
      convex_halfSpace_gt (f i).toLinearMap.isLinear (u i)
    have h3 : u i < f i z := convexHull_min hsub hconv hmem
    rw [← hiz] at h3
    exact lt_asymm (hx1 i hi) h3

/-! ## 3. Weakly nested orbits -/

/-- **Upper bound for weak nesting.** If the closed triangles of `h` three-point orbits are nested,
`T_j ⊆ T_i` for `i < j`, a set in convex position on these orbits has at most `h + 2` points. -/
theorem card_le_add_two_weak {h : ℕ} {o : Point} {p : Fin h → Point} (h0 : ∀ i, p i ≠ o)
    (hp : ∀ i j, i < j → tri o (p j) ⊆ tri o (p i)) {T : Finset Point}
    (hsub : T ⊆ config o p) (hT : ConvexPosition T) : T.card ≤ h + 2 := by
  have hex : ∀ x ∈ T, ∃ n : ℕ, ∃ hn : n < h, x ∈ orbit3 o (p ⟨n, hn⟩) := by
    intro x hx
    obtain ⟨i, -, hi⟩ := Finset.mem_biUnion.1 (hsub hx)
    exact ⟨i.1, i.2, hi⟩
  choose! idx hidx using hex
  have hid : ∀ x ∈ T, (fun (s : ℝ) x => scale o ((1 - s) ^ (idx x)) x) 0 x = x := by
    intro x _
    apply point_ext
    · simp only [scale_zero, sub_zero, one_pow]
      ring
    · simp only [scale_one, sub_zero, one_pow]
      ring
  have himg : T.image ((fun (s : ℝ) x => scale o ((1 - s) ^ (idx x)) x) 0) = T :=
    (Finset.image_congr (fun x hx => hid x (Finset.mem_coe.1 hx))).trans Finset.image_id
  have hev := convexPosition_eventually (x₀ := (0 : ℝ)) (T := T)
    (φ := fun s x => scale o ((1 - s) ^ (idx x)) x)
    (by
      intro x hx y hy hxy
      have h1 := hid x (Finset.mem_coe.1 hx)
      have h2 := hid y (Finset.mem_coe.1 hy)
      exact h1.symm.trans (hxy.trans h2))
    (by rw [himg]; exact hT)
    (by
      intro x _
      have hcont : Continuous (fun s : ℝ => scale o ((1 - s) ^ (idx x)) x) := by
        unfold scale
        exact continuous_const.add
          (((continuous_const.sub continuous_id).pow _).smul continuous_const)
      exact hcont.continuousAt)
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.1 hev
  obtain ⟨s, hs0, hs1, hsε⟩ : ∃ s : ℝ, 0 < s ∧ s < 1 ∧ dist s 0 < ε := by
    refine ⟨min (ε / 2) (1 / 2), lt_min (half_pos hε) (by norm_num),
      lt_of_le_of_lt (min_le_right _ _) (by norm_num), ?_⟩
    rw [Real.dist_eq, sub_zero, abs_of_pos (lt_min (half_pos hε) (by norm_num))]
    exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
  obtain ⟨hinj, hconv⟩ := hball hsε
  have hp' : ∀ i j : Fin h, i < j → StrictlyNested o (scale o ((1 - s) ^ (i : ℕ)) (p i))
      (scale o ((1 - s) ^ (j : ℕ)) (p j)) := by
    intro i j hij
    refine nested_scale (h0 i)
      (hp i j hij (subset_convexHull ℝ _ (Finset.mem_coe.2 (self_mem_orbit3 o (p j)))))
      (pow_nonneg (by linarith) _) ?_
    exact pow_lt_pow_right_of_lt_one₀ (by linarith) (by linarith) (Fin.lt_def.1 hij)
  have hsub' : T.image (fun x => scale o ((1 - s) ^ (idx x)) x) ⊆
      config o (fun i : Fin h => scale o ((1 - s) ^ (i : ℕ)) (p i)) := by
    intro y hy
    obtain ⟨x, hx, hxy⟩ := Finset.mem_image.1 hy
    obtain ⟨hn, hxo⟩ := hidx x hx
    rw [← hxy]
    exact Finset.mem_biUnion.2 ⟨⟨idx x, hn⟩, Finset.mem_univ _, scale_mem_orbit3 hxo⟩
  have hcard := card_le_add_two hp' hsub' hconv
  rwa [Finset.card_image_of_injOn hinj] at hcard

theorem ne_centre_of_subset {o p q : Point} (hpq : tri o q ⊆ tri o p) (hq : q ≠ o) : p ≠ o := by
  intro hpo
  have htri : tri o p = {o} := by
    unfold tri
    rw [hpo, coe_orbit3, rot_centre, rot_centre]
    simp
  have h := hpq (subset_convexHull ℝ _ (Finset.mem_coe.2 (self_mem_orbit3 o q)))
  rw [htri] at h
  exact hq h

/-- **The hexagon theorem for weak nesting**: if `T_c ⊆ T_b ⊆ T_a` and `c` is not the centre, the
three orbits contain no convex hexagon. -/
theorem no_convex_hexagon_weak {o a b c : Point} (hc : c ≠ o) (hab : tri o b ⊆ tri o a)
    (hbc : tri o c ⊆ tri o b) :
    ¬ HasConvexNGon 6 (orbit3 o a ∪ orbit3 o b ∪ orbit3 o c) := by
  rintro ⟨T, hTS, hcard, hT⟩
  have hb := ne_centre_of_subset hbc hc
  have ha := ne_centre_of_subset hab hb
  have h0 : ∀ i : Fin 3, (![a, b, c] : Fin 3 → Point) i ≠ o := by
    intro i
    fin_cases i
    · exact ha
    · exact hb
    · exact hc
  have hp : ∀ i j : Fin 3, i < j → tri o ((![a, b, c] : Fin 3 → Point) j) ⊆
      tri o ((![a, b, c] : Fin 3 → Point) i) := by
    intro i j hij
    fin_cases i <;> fin_cases j <;>
      first
        | exact hab
        | exact hbc
        | exact hbc.trans hab
        | (exfalso; revert hij; decide)
  have hsub : T ⊆ config o (![a, b, c] : Fin 3 → Point) := by
    intro x hx
    have hx' := hTS hx
    rw [Finset.mem_union, Finset.mem_union] at hx'
    rcases hx' with (h | h) | h
    · exact Finset.mem_biUnion.2 ⟨0, Finset.mem_univ _, h⟩
    · exact Finset.mem_biUnion.2 ⟨1, Finset.mem_univ _, h⟩
    · exact Finset.mem_biUnion.2 ⟨2, Finset.mem_univ _, h⟩
  have h5 := card_le_add_two_weak h0 hp hsub hT
  omega

end ErdosSzekeres.NestedOrbits
