import Cluster8.Chain

/-!
# One orbit of tiny clusters cannot give `k = 9` (RESULTS row D6, negative part)
-/

namespace Cluster8

open ErdosSzekeres ErdosSzekeres.LowerBound CatalanSets

/-- **No 15 cluster points.** -/
theorem no_real15 (p : ℕ → Point) : ¬Real15 p := fun hp =>
  refute p hp all_forms all_steps last_step

/-- The points of a finite set, sorted by `x`. -/
theorem exists_sorted (T : Finset Point) (hx : DistinctX T) {n : ℕ} (hn : T.card = n) : ∃ f : ℕ → Point, (∀ i < n, f i ∈ T) ∧ ∀ i j, i < j → j < n → f i 0 < f j 0 := by
  classical
  have hc : (T.image fun q => q 0).card = n := (Finset.card_image_of_injOn hx).trans hn
  have hmem : ∀ i : Fin n, ∃ q ∈ T, q 0 = (T.image fun q => q 0).orderEmbOfFin hc i := fun i => Finset.mem_image.1 (Finset.orderEmbOfFin_mem _ hc i)
  choose g hg1 hg2 using hmem
  have hg3 : ∀ i j : Fin n, i < j → g i 0 < g j 0 := by
    intro i j hij
    rw [hg2, hg2]
    exact (Finset.orderEmbOfFin _ hc).strictMono hij
  refine ⟨fun i => if h : i < n then g ⟨i, h⟩ else 0, ?_, ?_⟩
  · intro i hi
    show (if h : i < n then g ⟨i, h⟩ else 0) ∈ T
    rw [dif_pos hi]
    exact hg1 _
  · intro i j hij hj
    show (if h : i < n then g ⟨i, h⟩ else 0) 0 < (if h : j < n then g ⟨j, h⟩ else 0) 0
    rw [dif_pos hj, dif_pos (hij.trans hj)]
    exact hg3 _ _ (Fin.mk_lt_mk.2 hij)

/-- **RESULTS row D6, negative part.** Let `C` be a finite set of at least 15 points in general position with distinct `x`-coordinates none of whose segments is parallel to a chord of the
regular octagon. For all sufficiently small `κ > 0` the copies of `κ C` at the vertices of the regular octagon, each turned with its vertex, contain 9 points in convex position. (With 16
points these are 128 points: one orbit of tiny generic clusters does not give 128 points without a convex 9-gon.) -/
theorem cluster8 (C : Finset Point) (hcard : 15 ≤ C.card) (gp : GeneralPosition C) (hx : DistinctX C)
    (gen : ∀ c ∈ C, ∀ c' ∈ C, c 0 < c' 0 → ∀ e, 1 ≤ e → e ≤ 7 → c' 1 - c 1 ≠ ct 8 e * (c' 0 - c 0)) :
    ∀ᶠ κ : ℝ in nhdsWithin 0 (Set.Ioi 0), ∀ S : Finset Point, (∀ j < 8, ∀ c ∈ C, bp 8 κ j c ∈ S) → HasConvexNGon 9 S := by
  classical
  obtain ⟨D, hDC, hD⟩ := Finset.exists_subset_card_eq hcard
  have hxD : DistinctX D := fun a ha b hb h => hx (Finset.mem_coe.2 (hDC (Finset.mem_coe.1 ha))) (Finset.mem_coe.2 (hDC (Finset.mem_coe.1 hb))) h
  filter_upwards [ev_blow (by norm_num : 1 ≤ 8) D] with κ hB
  intro S hS
  by_contra hno
  obtain ⟨p, hp1, hp2⟩ := exists_sorted D hxD hD
  have hSD : ∀ j < 8, ∀ c ∈ D, bp 8 κ j c ∈ S := fun j hj c hc => hS j hj c (hDC hc)
  have lt_of : ∀ a b, a < 15 → b < 15 → p a 0 < p b 0 → a < b := by
    intro a b ha hb h
    by_contra hge
    rcases Nat.eq_or_lt_of_le (not_lt.1 hge) with h' | h'
    · rw [h'] at h; exact lt_irrefl _ h
    · exact lt_asymm h (hp2 b a h' ha)
  have inj : ∀ a b, a < 15 → b < 15 → p a = p b → a = b := by
    intro a b ha hb h
    rcases lt_trichotomy a b with h' | h' | h'
    · have := hp2 a b h' hb; rw [h] at this; exact absurd this (lt_irrefl _)
    · exact h'
    · have := hp2 b a h' ha; rw [h] at this; exact absurd this (lt_irrefl _)
  -- a cup and a cap of the cluster give a polygon
  have poly : ∀ x, 1 ≤ x → x ≤ 7 → ∀ Z ⊆ Finset.range 15, ∀ W ⊆ Finset.range 15, CupI p Z → CapI p W → (∀ s ∈ Z, ∀ t ∈ Z, s < t → Bel p (ct 8 x) s t) →
      (∀ s ∈ W, ∀ t ∈ W, s < t → Abo p (ct 8 (8 - x)) s t) → 1 ≤ Z.card → Z.card + W.card ≤ x + 1 := by
    intro x hx1 hx2 Z hZ W hW hcup hcap hZs hWs hZ1
    by_contra hgt
    apply hno
    have rg : ∀ {T : Finset ℕ}, T ⊆ Finset.range 15 → ∀ a ∈ T, a < 15 := fun hT a ha => Finset.mem_range.1 (hT ha)
    have cardI : ∀ T ⊆ Finset.range 15, (T.image p).card = T.card := fun T hT =>
      Finset.card_image_of_injOn fun a ha b hb h => inj a b (rg hT a (Finset.mem_coe.1 ha)) (rg hT b (Finset.mem_coe.1 hb)) h
    have subI : ∀ T ⊆ Finset.range 15, T.image p ⊆ D := by
      intro T hT q hq
      obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hq
      exact hp1 a (rg hT a ha)
    refine polygon (by norm_num) hB hxD hx1 (by omega) (subI Z hZ) (subI W hW) ?_ ?_ ?_ ?_ (by rw [cardI Z hZ]; exact hZ1)
      (by rw [cardI Z hZ, cardI W hW]; omega) hSD
    · intro a ha b hb c hc hab hbc
      obtain ⟨a', ha', rfl⟩ := Finset.mem_image.1 ha
      obtain ⟨b', hb', rfl⟩ := Finset.mem_image.1 hb
      obtain ⟨c', hc', rfl⟩ := Finset.mem_image.1 hc
      rw [one_mul]
      exact hcup a' ha' b' hb' c' hc' (lt_of a' b' (rg hZ a' ha') (rg hZ b' hb') hab) (lt_of b' c' (rg hZ b' hb') (rg hZ c' hc') hbc)
    · intro a ha b hb c hc hab hbc
      obtain ⟨a', ha', rfl⟩ := Finset.mem_image.1 ha
      obtain ⟨b', hb', rfl⟩ := Finset.mem_image.1 hb
      obtain ⟨c', hc', rfl⟩ := Finset.mem_image.1 hc
      have := hcap a' ha' b' hb' c' hc' (lt_of a' b' (rg hW a' ha') (rg hW b' hb') hab) (lt_of b' c' (rg hW b' hb') (rg hW c' hc') hbc)
      linarith
    · intro a ha b hb hab
      obtain ⟨a', ha', rfl⟩ := Finset.mem_image.1 ha
      obtain ⟨b', hb', rfl⟩ := Finset.mem_image.1 hb
      exact hZs a' ha' b' hb' (lt_of a' b' (rg hZ a' ha') (rg hZ b' hb') hab)
    · intro a ha b hb hab
      obtain ⟨a', ha', rfl⟩ := Finset.mem_image.1 ha
      obtain ⟨b', hb', rfl⟩ := Finset.mem_image.1 hb
      exact hWs a' ha' b' hb' (lt_of a' b' (rg hW a' ha') (rg hW b' hb') hab)
  have genD : ∀ i j, i < j → j < 15 → ∀ e, 1 ≤ e → e ≤ 7 → p j 1 - p i 1 ≠ ct 8 e * (p j 0 - p i 0) := fun i j hij hj e h1 h2 =>
    gen _ (hDC (hp1 i (by omega))) _ (hDC (hp1 j hj)) (hp2 i j hij hj) e h1 h2
  have pairD : ∀ i j, i < j → j < 15 → ({i, j} : Finset ℕ) ⊆ Finset.range 15 := fun i j hij hj => pair_sub hij hj
  refine no_real15 p ⟨hp2, ?_, genD, ?_, ?_, poly⟩
  · intro i j k hij hjk hk
    have x1 := hp2 i j hij (by omega)
    have x2 := hp2 j k hjk hk
    refine (generalPosition_iff_orient_ne_zero D).1 (gp.mono hDC) _ (hp1 i (by omega)) _ (hp1 j (by omega)) _ (hp1 k hk) ?_ ?_ ?_
    · intro h; rw [h] at x1; exact lt_irrefl _ x1
    · intro h; rw [h] at x1; exact lt_asymm x1 x2
    · intro h; rw [h] at x2; exact lt_irrefl _ x2
  · -- slopes above `ct 8 1`: a pair with a smaller slope is a cup of two points
    intro i j hij hj
    rcases lt_or_gt_of_ne (genD i j hij hj 1 le_rfl (by norm_num)) with h | h
    · exfalso
      have := poly 1 le_rfl (by norm_num) {i, j} (pairD i j hij hj) {i} (by intro t ht; rw [Finset.mem_singleton] at ht; rw [Finset.mem_range]; omega) (pair_cup hij)
        (by intro a ha b hb c hc; simp only [Finset.mem_singleton] at *; omega)
        (by
          intro s hs t ht hst
          simp only [Finset.mem_insert, Finset.mem_singleton] at hs ht
          obtain rfl : s = i := by omega
          obtain rfl : t = j := by omega
          exact h)
        (by intro s hs t ht; simp only [Finset.mem_singleton] at *; omega) (by rw [Finset.card_pair (by omega)]; norm_num)
      rw [Finset.card_pair (by omega), Finset.card_singleton] at this
      omega
    · exact h
  · -- slopes below `ct 8 7`
    intro i j hij hj
    rcases lt_or_gt_of_ne (genD i j hij hj 7 (by norm_num) le_rfl) with h | h
    · exact h
    · exfalso
      have := poly 1 le_rfl (by norm_num) {i} (by intro t ht; rw [Finset.mem_singleton] at ht; rw [Finset.mem_range]; omega) {i, j} (pairD i j hij hj)
        (by intro a ha b hb c hc; simp only [Finset.mem_singleton] at *; omega) (pair_cap hij)
        (by intro s hs t ht; simp only [Finset.mem_singleton] at *; omega)
        (by
          intro s hs t ht hst
          simp only [Finset.mem_insert, Finset.mem_singleton] at hs ht
          obtain rfl : s = i := by omega
          obtain rfl : t = j := by omega
          exact h)
        (by rw [Finset.card_singleton])
      rw [Finset.card_pair (by omega), Finset.card_singleton] at this
      omega

end Cluster8
