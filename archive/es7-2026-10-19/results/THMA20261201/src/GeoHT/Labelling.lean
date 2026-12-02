import GeoHT.HullEdge

/-!
# The symmetric sorted labelling of a centrally symmetric set

`exists_labelling`: a centrally symmetric set of `n ≥ 2` points in general position without a convex `k`-gon has an
invertible linear image whose points, sorted by `x`, satisfy: the half-turn reverses the order, and the first two
points span a hull edge with every other point strictly to its right.
-/

namespace HT.Geo
open ErdosSzekeres ErdosSzekeres.Omission Filter Topology

/-- The half-turn about `c` (as in `SymReduction`). -/
def halfTurn (c p : Point) : Point := ![2 * c 0 - p 0, 2 * c 1 - p 1]

/-- `f` maps `S` into itself (as in `SymReduction`). -/
def Invariant (f : Point → Point) (S : Finset Point) : Prop := ∀ p ∈ S, f p ∈ S

theorem halfTurn_map (e : Point ≃ₗ[ℝ] Point) (c p : Point) : e (halfTurn c p) = halfTurn (e c) (e p) := by
  have h : ∀ a b : Point, halfTurn a b = (2 : ℝ) • a - b := by
    intro a b; ext i; fin_cases i <;> simp [halfTurn]
  rw [h, h, map_sub, map_smul]

theorem orient_halfTurn (c x y z : Point) : orient (halfTurn c x) (halfTurn c y) (halfTurn c z) = orient x y z := by
  simp [orient, halfTurn]; ring

/-- A small tilt `ε > 0` keeps the hull edge at the left end and separates all first coordinates. -/
theorem exists_tilt (S : Finset Point) (u v : Point) (huv : u ≠ v)
    (hedge : ∀ q ∈ S, q ≠ u → q ≠ v → orient u v q < 0) :
    ∃ ε : ℝ, 0 < ε ∧
      (∀ q ∈ S, q ≠ u → q ≠ v →
        ε * ((v 0 - u 0) ^ 2 + (v 1 - u 1) ^ 2) <
          -orient u v q + ε * ((v 0 - u 0) * (q 0 - u 0) + (v 1 - u 1) * (q 1 - u 1))) ∧
      ∀ p ∈ S, ∀ q ∈ S, p ≠ q →
        ((v 1 - u 1) * p 0 - (v 0 - u 0) * p 1 + ε * ((v 0 - u 0) * p 0 + (v 1 - u 1) * p 1)) ≠
        ((v 1 - u 1) * q 0 - (v 0 - u 0) * q 1 + ε * ((v 0 - u 0) * q 0 + (v 1 - u 1) * q 1)) := by
  classical
  have h1 : ∀ᶠ ε : ℝ in 𝓝[>] 0, 0 < ε := eventually_mem_nhdsWithin
  have h2 : ∀ᶠ ε : ℝ in 𝓝[>] 0, ∀ q ∈ S, q ≠ u → q ≠ v →
      ε * ((v 0 - u 0) ^ 2 + (v 1 - u 1) ^ 2) <
        -orient u v q + ε * ((v 0 - u 0) * (q 0 - u 0) + (v 1 - u 1) * (q 1 - u 1)) := by
    rw [eventually_all_finset]
    intro q hq
    by_cases hqu : q = u
    · exact Eventually.of_forall fun ε h => absurd hqu h
    by_cases hqv : q = v
    · exact Eventually.of_forall fun ε _ h => absurd hqv h
    have hpos := hedge q hq hqu hqv
    have hc : ContinuousAt (fun ε : ℝ => -orient u v q +
        ε * ((v 0 - u 0) * (q 0 - u 0) + (v 1 - u 1) * (q 1 - u 1)) -
        ε * ((v 0 - u 0) ^ 2 + (v 1 - u 1) ^ 2)) 0 := by fun_prop
    have hev : ∀ᶠ ε : ℝ in 𝓝 0, 0 < -orient u v q +
        ε * ((v 0 - u 0) * (q 0 - u 0) + (v 1 - u 1) * (q 1 - u 1)) -
        ε * ((v 0 - u 0) ^ 2 + (v 1 - u 1) ^ 2) := by
      refine hc.eventually (lt_mem_nhds ?_)
      simpa using hpos
    filter_upwards [hev.filter_mono nhdsWithin_le_nhds] with ε hε _ _
    linarith
  have h3 : ∀ᶠ ε : ℝ in 𝓝[>] 0, ∀ p ∈ S, ∀ q ∈ S, p ≠ q →
      ((v 1 - u 1) * p 0 - (v 0 - u 0) * p 1 + ε * ((v 0 - u 0) * p 0 + (v 1 - u 1) * p 1)) ≠
      ((v 1 - u 1) * q 0 - (v 0 - u 0) * q 1 + ε * ((v 0 - u 0) * q 0 + (v 1 - u 1) * q 1)) := by
    rw [eventually_all_finset]
    intro p _
    rw [eventually_all_finset]
    intro q _
    by_cases hpq : p = q
    · exact Eventually.of_forall fun ε h => absurd hpq h
    set A : ℝ := (v 1 - u 1) * (p 0 - q 0) - (v 0 - u 0) * (p 1 - q 1) with hA
    set B : ℝ := (v 0 - u 0) * (p 0 - q 0) + (v 1 - u 1) * (p 1 - q 1) with hB
    by_cases hA0 : A = 0
    · have hB0 : B ≠ 0 := by
        intro hB0
        have hd : (v 0 - u 0) ^ 2 + (v 1 - u 1) ^ 2 ≠ 0 := by
          intro hd
          apply huv
          have h0 : v 0 - u 0 = 0 := by nlinarith [sq_nonneg (v 0 - u 0), sq_nonneg (v 1 - u 1)]
          have h1 : v 1 - u 1 = 0 := by nlinarith [sq_nonneg (v 0 - u 0), sq_nonneg (v 1 - u 1)]
          ext i; fin_cases i
          · change u 0 = v 0; linarith
          · change u 1 = v 1; linarith
        apply hpq
        have e0 : ((v 0 - u 0) ^ 2 + (v 1 - u 1) ^ 2) * (p 0 - q 0) = 0 := by
          rw [hA] at hA0; rw [hB] at hB0
          linear_combination (v 1 - u 1) * hA0 + (v 0 - u 0) * hB0
        have e1 : ((v 0 - u 0) ^ 2 + (v 1 - u 1) ^ 2) * (p 1 - q 1) = 0 := by
          rw [hA] at hA0; rw [hB] at hB0
          linear_combination (v 1 - u 1) * hB0 - (v 0 - u 0) * hA0
        ext i; fin_cases i
        · change p 0 = q 0; exact sub_eq_zero.1 ((mul_eq_zero.1 e0).resolve_left hd)
        · change p 1 = q 1; exact sub_eq_zero.1 ((mul_eq_zero.1 e1).resolve_left hd)
      filter_upwards [h1] with ε hε _ heq
      have : ε * B = 0 := by rw [hA] at hA0; rw [hB]; linarith
      rcases mul_eq_zero.1 this with h | h
      · exact hε.ne' h
      · exact hB0 h
    · have hc : ContinuousAt (fun ε : ℝ => A + ε * B) 0 := by fun_prop
      have hev : ∀ᶠ ε : ℝ in 𝓝 0, A + ε * B ≠ 0 := by
        refine hc.eventually_ne ?_
        simpa using hA0
      filter_upwards [hev.filter_mono nhdsWithin_le_nhds] with ε hε _ heq
      apply hε
      rw [hA, hB]; linarith
  obtain ⟨ε, hε⟩ := (h1.and (h2.and h3)).exists
  exact ⟨ε, hε.1, hε.2.1, hε.2.2⟩

/-- Polygons of a linear image come from the original set. -/
theorem hasConvexNGon_of_image {n : ℕ} {S : Finset Point} (e : Point ≃ₗ[ℝ] Point)
    (h : HasConvexNGon n (S.image e)) : HasConvexNGon n S := by
  classical
  have h' := h.linearEquiv e.symm
  have hS : (S.image e).image e.symm = S := by
    ext x
    simp
  rwa [hS] at h'

/-- A strictly decreasing self-map of `Fin n` is the reversal. -/
theorem eq_rev_of_strictAnti {n : ℕ} (g : Fin n → Fin n) (hg : StrictAnti g) (i : Fin n) : g i = Fin.rev i := by
  have hmono : StrictMono (fun i => g (Fin.rev i)) := fun a b hab => hg (Fin.rev_lt_rev.2 hab)
  have hid : (fun i => g (Fin.rev i)) = id := by
    refine (hmono.range_inj strictMono_id).1 ?_
    rw [Set.range_id, Set.range_eq_univ]
    exact Finite.surjective_of_injective hmono.injective
  have := congrFun hid (Fin.rev i)
  simpa using this

/-- **The symmetric sorted labelling.** -/
theorem exists_labelling {n k : ℕ} (hn : 2 ≤ n) {S : Finset Point} {ctr : Point} (hgp : GeneralPosition S)
    (hcard : S.card = n) (hinv : Invariant (halfTurn ctr) S) (hno : ¬HasConvexNGon k S) :
    ∃ (c : Configuration n) (z : Point), (∀ i, c.point (Fin.rev i) = halfTurn z (c.point i)) ∧
      (∀ j : Fin n, 2 ≤ j.val →
        orient (c.point ⟨0, by omega⟩) (c.point ⟨1, by omega⟩) (c.point j) < 0) ∧
      ¬HasConvexNGon k (Finset.univ.image c.point) := by
  classical
  obtain ⟨u, hu, v, hv, huv, hedge⟩ := exists_hull_edge S hgp (by omega)
  obtain ⟨ε, hε, hleft, hdist⟩ := exists_tilt S u v huv hedge
  set d : Point := v - u with hd
  have hd0 : d 0 = v 0 - u 0 := rfl
  have hd1 : d 1 = v 1 - u 1 := rfl
  have hne : d 0 ^ 2 + d 1 ^ 2 ≠ 0 := by
    intro h
    apply huv
    have h0 : d 0 = 0 := by nlinarith [sq_nonneg (d 0), sq_nonneg (d 1)]
    have h1 : d 1 = 0 := by nlinarith [sq_nonneg (d 0), sq_nonneg (d 1)]
    ext i; fin_cases i
    · change u 0 = v 0; linarith
    · change u 1 = v 1; linarith
  have hNpos : 0 < d 0 ^ 2 + d 1 ^ 2 := lt_of_le_of_ne (by positivity) (Ne.symm hne)
  set e := tiltE d hne ε with he
  have hgp' : GeneralPosition (S.image e) := by
    rw [generalPosition_iff_orient_ne_zero] at hgp ⊢
    intro a ha b hb c hc hab hac hbc
    obtain ⟨a', ha', rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨b', hb', rfl⟩ := Finset.mem_image.mp hb
    obtain ⟨c', hc', rfl⟩ := Finset.mem_image.mp hc
    rw [he, orient_tiltE]
    exact mul_ne_zero hne (hgp a' ha' b' hb' c' hc' (fun h => hab (congrArg _ h)) (fun h => hac (congrArg _ h))
      (fun h => hbc (congrArg _ h)))
  have hdx : ∀ a ∈ S.image e, ∀ b ∈ S.image e, a 0 = b 0 → a = b := by
    intro a ha b hb hab
    obtain ⟨a', ha', rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨b', hb', rfl⟩ := Finset.mem_image.mp hb
    by_contra hn
    refine hdist a' ha' b' hb' (fun h => hn (congrArg _ h)) ?_
    rw [he, tiltE_fst, tiltE_fst, hd0, hd1] at hab
    exact hab
  have hcard' : (S.image e).card = n := by rw [Finset.card_image_of_injective _ e.injective, hcard]
  obtain ⟨c, hc⟩ : ∃ c : Configuration n, Finset.univ.image c.point = S.image e := by
    have := exists_configuration (S.image e) hgp' hdx
    rwa [hcard'] at this
  have hmem : ∀ i, c.point i ∈ S.image e := fun i => hc ▸ Finset.mem_image_of_mem _ (Finset.mem_univ i)
  have hsurj : ∀ p ∈ S.image e, ∃ i, c.point i = p := by
    intro p hp
    rw [← hc] at hp
    obtain ⟨i, -, hi⟩ := Finset.mem_image.mp hp
    exact ⟨i, hi⟩
  -- the half-turn reverses the order
  have hinv' : ∀ p ∈ S.image e, halfTurn (e ctr) p ∈ S.image e := by
    intro p hp
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hp
    rw [← halfTurn_map]
    exact Finset.mem_image_of_mem _ (hinv q hq)
  choose g hg using fun i => hsurj _ (hinv' _ (hmem i))
  have hanti : StrictAnti g := by
    intro i j hij
    have h1 := c.xOrder hij
    by_contra hle
    have h2 := c.xOrder.monotone (not_lt.1 hle)
    simp only [hg] at h2
    simp only [halfTurn, Matrix.cons_val_zero] at h2
    simp only at h1
    linarith
  refine ⟨c, e ctr, ?_, ?_, ?_⟩
  · intro i
    rw [← eq_rev_of_strictAnti g hanti i, hg]
  · -- the first two points are `e u` and `e v`
    have hxe : ∀ q, e q 0 - e u 0 = -orient u v q + ε * ((v 0 - u 0) * (q 0 - u 0) + (v 1 - u 1) * (q 1 - u 1)) := by
      intro q
      rw [he, tiltE_fst, tiltE_fst, hd0, hd1]
      unfold orient; ring
    have hxv : e v 0 - e u 0 = ε * ((v 0 - u 0) ^ 2 + (v 1 - u 1) ^ 2) := by
      rw [hxe]; unfold orient; ring
    have hNpos' : 0 < (v 0 - u 0) ^ 2 + (v 1 - u 1) ^ 2 := by rw [← hd0, ← hd1]; exact hNpos
    have huv' : e u 0 < e v 0 := by
      have := mul_pos hε hNpos'
      linarith
    have hvq : ∀ q ∈ S, q ≠ u → q ≠ v → e v 0 < e q 0 := by
      intro q hq hqu hqv
      have := hleft q hq hqu hqv
      have := hxe q
      linarith
    obtain ⟨iu, hiu⟩ := hsurj _ (Finset.mem_image_of_mem e hu)
    obtain ⟨iv, hiv⟩ := hsurj _ (Finset.mem_image_of_mem e hv)
    have hiuv : iu < iv := by
      rw [← c.xOrder.lt_iff_lt]
      simp only [hiu, hiv]
      exact huv'
    have hother : ∀ i, i ≠ iu → i ≠ iv → iv < i := by
      intro i h1 h2
      obtain ⟨q, hq, hqi⟩ := Finset.mem_image.mp (hmem i)
      have hqu : q ≠ u := by
        rintro rfl
        exact h1 (c.xOrder.injective (by simp only [hiu, hqi]))
      have hqv : q ≠ v := by
        rintro rfl
        exact h2 (c.xOrder.injective (by simp only [hiv, hqi]))
      rw [← c.xOrder.lt_iff_lt]
      simp only [hiv, ← hqi]
      exact hvq q hq hqu hqv
    have hiu0 : iu.val = 0 := by
      by_contra h
      have h0 : (⟨0, by omega⟩ : Fin n) ≠ iu := fun h' => h (congrArg Fin.val h'.symm)
      have h0v : (⟨0, by omega⟩ : Fin n) ≠ iv := by
        intro h'
        have := congrArg Fin.val h'
        have := Fin.lt_def.1 hiuv
        simp only at *
        omega
      have := Fin.lt_def.1 (hother _ h0 h0v)
      simp only at this
      omega
    have hiv1 : iv.val = 1 := by
      by_contra h
      have hlt := Fin.lt_def.1 hiuv
      have h0 : (⟨1, by omega⟩ : Fin n) ≠ iu := by
        intro h'
        have := congrArg Fin.val h'
        simp only at this
        omega
      have h0v : (⟨1, by omega⟩ : Fin n) ≠ iv := fun h' => h (congrArg Fin.val h'.symm)
      have := Fin.lt_def.1 (hother _ h0 h0v)
      simp only at this
      omega
    intro j hj
    have e0 : (⟨0, by omega⟩ : Fin n) = iu := Fin.ext hiu0.symm
    have e1 : (⟨1, by omega⟩ : Fin n) = iv := Fin.ext hiv1.symm
    rw [e0, e1, hiu, hiv]
    obtain ⟨q, hq, hqj⟩ := Finset.mem_image.mp (hmem j)
    have hqu : q ≠ u := by
      rintro rfl
      have : j = iu := c.xOrder.injective (by simp only [hiu, hqj])
      rw [this] at hj; omega
    have hqv : q ≠ v := by
      rintro rfl
      have : j = iv := c.xOrder.injective (by simp only [hiv, hqj])
      rw [this] at hj; omega
    rw [← hqj, he, orient_tiltE]
    exact mul_neg_of_pos_of_neg hNpos (hedge q hq hqu hqv)
  · intro h
    rw [hc] at h
    exact hno (hasConvexNGon_of_image e h)

end HT.Geo
