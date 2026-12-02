import ErdosSzekeres.LowerBound.Construction
import Mathlib.Combinatorics.Enumerative.Catalan
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Algebra.Order.Field

/-!
# The tree clusters (RESULTS row D7, record `CATALAN20261110`, Lemmas R1 to R4)

`s 0 < s 1 < …` are slopes. The cluster `T(h, a; c)` is one point if `h = 1` or `a = 1`; otherwise it is `T(h, a-1; c)` with a copy of `T(h-1, min a h; c+1)` far away in a
direction whose slope lies between `s c` and `s (c+1)` and below all slopes inside the two parts.
-/

namespace CatalanSets

open ErdosSzekeres ErdosSzekeres.LowerBound

/-- All slopes are smaller than `s`. -/
def SlopeLT (s : ℝ) (T : Finset Point) : Prop := ∀ p ∈ T, ∀ q ∈ T, p 0 < q 0 → q 1 - p 1 < s * (q 0 - p 0)

/-- All slopes are larger than `s`. -/
def SlopeGT (s : ℝ) (T : Finset Point) : Prop := ∀ p ∈ T, ∀ q ∈ T, p 0 < q 0 → s * (q 0 - p 0) < q 1 - p 1

/-- A cup with all slopes smaller than `s` has at most `n` points. -/
def CupB (s : ℝ) (n : ℕ) (C : Finset Point) : Prop := ∀ T ⊆ C, IsChain 1 T → SlopeLT s T → T.card ≤ n

/-- A cap with all slopes larger than `s` has at most `n` points. -/
def CapB (s : ℝ) (n : ℕ) (C : Finset Point) : Prop := ∀ T ⊆ C, IsChain (-1) T → SlopeGT s T → T.card ≤ n

theorem SlopeLT.mono {s : ℝ} {T U : Finset Point} (h : SlopeLT s U) (hT : T ⊆ U) : SlopeLT s T :=
  fun p hp q hq hpq => h p (hT hp) q (hT hq) hpq

theorem SlopeGT.mono {s : ℝ} {T U : Finset Point} (h : SlopeGT s U) (hT : T ⊆ U) : SlopeGT s T :=
  fun p hp q hq hpq => h p (hT hp) q (hT hq) hpq

theorem SlopeLT.le {s s' : ℝ} (hs : s ≤ s') {T : Finset Point} (h : SlopeLT s T) : SlopeLT s' T :=
  fun p hp q hq hpq => (h p hp q hq hpq).trans_le (mul_le_mul_of_nonneg_right hs (sub_nonneg.2 hpq.le))

theorem SlopeGT.le {s s' : ℝ} (hs : s' ≤ s) {T : Finset Point} (h : SlopeGT s T) : SlopeGT s' T :=
  fun p hp q hq hpq => (mul_le_mul_of_nonneg_right hs (sub_nonneg.2 hpq.le)).trans_lt (h p hp q hq hpq)

theorem CupB.le {s : ℝ} {n n' : ℕ} (hn : n ≤ n') {C : Finset Point} (h : CupB s n C) : CupB s n' C :=
  fun T hT h1 h2 => (h T hT h1 h2).trans hn

theorem CapB.le {s : ℝ} {n n' : ℕ} (hn : n ≤ n') {C : Finset Point} (h : CapB s n C) : CapB s n' C :=
  fun T hT h1 h2 => (h T hT h1 h2).trans hn

section Translate

variable {s : ℝ} {n : ℕ} {v : Point} {C : Finset Point}

theorem slopeLT_translate (h : SlopeLT s C) : SlopeLT s (translate v C) := by
  classical
  intro p hp q hq hpq
  obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
  obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hq
  simp only [Pi.add_apply] at hpq ⊢
  have := h p' hp' q' hq' (by linarith)
  linarith

theorem slopeGT_translate (h : SlopeGT s C) : SlopeGT s (translate v C) := by
  classical
  intro p hp q hq hpq
  obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
  obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hq
  simp only [Pi.add_apply] at hpq ⊢
  have := h p' hp' q' hq' (by linarith)
  linarith

theorem orient_translate (a b c v : Point) : orient (a + v) (b + v) (c + v) = orient a b c := by
  simp only [orient, Pi.add_apply]; ring

/-- A subset of a translate is a translate of a subset, with the same chain and slope conditions. -/
theorem exists_preimage {T : Finset Point} (hT : T ⊆ translate v C) : ∃ U ⊆ C, T = translate v U := by
  classical
  obtain ⟨U, hU, hUT⟩ := Finset.subset_image_iff.1 hT
  exact ⟨U, by exact_mod_cast hU, hUT.symm⟩

theorem isChain_of_translate {σ : ℝ} {U : Finset Point} (h : IsChain σ (translate v U)) : IsChain σ U := by
  classical
  intro a ha b hb c hc hab hbc
  have := h _ (Finset.mem_image_of_mem _ ha) _ (Finset.mem_image_of_mem _ hb) _ (Finset.mem_image_of_mem _ hc)
    (by simp only [Pi.add_apply]; linarith) (by simp only [Pi.add_apply]; linarith)
  rwa [orient_translate] at this

theorem slopeLT_of_translate {U : Finset Point} (h : SlopeLT s (translate v U)) : SlopeLT s U := by
  classical
  intro p hp q hq hpq
  have := h _ (Finset.mem_image_of_mem _ hp) _ (Finset.mem_image_of_mem _ hq) (by simp only [Pi.add_apply]; linarith)
  simp only [Pi.add_apply] at this
  linarith

theorem slopeGT_of_translate {U : Finset Point} (h : SlopeGT s (translate v U)) : SlopeGT s U := by
  classical
  intro p hp q hq hpq
  have := h _ (Finset.mem_image_of_mem _ hp) _ (Finset.mem_image_of_mem _ hq) (by simp only [Pi.add_apply]; linarith)
  simp only [Pi.add_apply] at this
  linarith

theorem cupB_translate (h : CupB s n C) : CupB s n (translate v C) := by
  intro T hT h1 h2
  obtain ⟨U, hU, rfl⟩ := exists_preimage hT
  rw [card_translate]
  exact h U hU (isChain_of_translate h1) (slopeLT_of_translate h2)

theorem capB_translate (h : CapB s n C) : CapB s n (translate v C) := by
  intro T hT h1 h2
  obtain ⟨U, hU, rfl⟩ := exists_preimage hT
  rw [card_translate]
  exact h U hU (isChain_of_translate h1) (slopeGT_of_translate h2)

end Translate

theorem eventually_lin {c : ℝ} (hc : 0 < c) (d : ℝ) : ∀ᶠ L : ℝ in Filter.atTop, 0 < c * L + d :=
  (Filter.eventually_gt_atTop (-d / c)).mono fun L hL => by
    rw [div_lt_iff₀ hc] at hL
    linarith

/-- The second block far away in a direction of slope `θ`. -/
theorem exists_far {lo hi : ℝ} {A B : Finset Point} {θ : ℝ} (h1 : lo < θ) (h2 : θ < hi) (hA : SlopeGT θ A) (hB : SlopeGT θ B) :
    ∃ v : Point, Stacked (-1) A (translate v B) ∧ ∀ a ∈ A, ∀ b ∈ translate v B, lo * (b 0 - a 0) < b 1 - a 1 ∧ b 1 - a 1 < hi * (b 0 - a 0) := by
  classical
  have e1 : ∀ᶠ L : ℝ in Filter.atTop, ∀ a ∈ A, ∀ b ∈ B, a 0 < b 0 + L :=
    (Filter.eventually_all_finset A).2 fun a _ => (Filter.eventually_all_finset B).2 fun b _ =>
      (Filter.eventually_gt_atTop (a 0 - b 0)).mono fun _ h => by linarith
  have e2 : ∀ᶠ L : ℝ in Filter.atTop, ∀ a ∈ A, ∀ a' ∈ A, ∀ b ∈ B, a 0 < a' 0 → orient a a' (b + ![L, θ * L]) < 0 :=
    (Filter.eventually_all_finset A).2 fun a ha => (Filter.eventually_all_finset A).2 fun a' ha' => (Filter.eventually_all_finset B).2 fun b _ =>
      Filter.eventually_imp_distrib_left.2 fun hlt => by
        have hs := hA a ha a' ha' hlt
        refine (eventually_lin (c := (a' 1 - a 1) - θ * (a' 0 - a 0)) (by linarith) (-orient a a' b)).mono fun L hL => ?_
        rw [← neg_pos]
        convert hL using 1
        simp only [orient, Pi.add_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
        ring
  have e3 : ∀ᶠ L : ℝ in Filter.atTop, ∀ a ∈ A, ∀ b ∈ B, ∀ b' ∈ B, b 0 < b' 0 → 0 < orient a (b + ![L, θ * L]) (b' + ![L, θ * L]) :=
    (Filter.eventually_all_finset A).2 fun a _ => (Filter.eventually_all_finset B).2 fun b hb => (Filter.eventually_all_finset B).2 fun b' hb' =>
      Filter.eventually_imp_distrib_left.2 fun hlt => by
        have hs := hB b hb b' hb' hlt
        refine (eventually_lin (c := (b' 1 - b 1) - θ * (b' 0 - b 0)) (by linarith) (orient a b b')).mono fun L hL => ?_
        convert hL using 1
        simp only [orient, Pi.add_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
        ring
  have e4 : ∀ᶠ L : ℝ in Filter.atTop, ∀ a ∈ A, ∀ b ∈ B, lo * ((b + ![L, θ * L]) 0 - a 0) < (b + ![L, θ * L]) 1 - a 1 ∧
      (b + ![L, θ * L]) 1 - a 1 < hi * ((b + ![L, θ * L]) 0 - a 0) :=
    (Filter.eventually_all_finset A).2 fun a _ => (Filter.eventually_all_finset B).2 fun b _ => by
      refine ((eventually_lin (c := θ - lo) (by linarith) (b 1 - a 1 - lo * (b 0 - a 0))).and
        (eventually_lin (c := hi - θ) (by linarith) (hi * (b 0 - a 0) - (b 1 - a 1)))).mono fun L hL => ⟨?_, ?_⟩
      · rw [← sub_pos]
        convert hL.1 using 1
        simp only [Pi.add_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
        ring
      · rw [← sub_pos]
        convert hL.2 using 1
        simp only [Pi.add_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
        ring
  obtain ⟨L, hL1, hL2, hL3, hL4⟩ := (e1.and (e2.and (e3.and e4))).exists
  have hx : ∀ b : Point, (b + ![L, θ * L]) 0 = b 0 + L := fun b => by simp only [Pi.add_apply, Matrix.cons_val_zero]
  refine ⟨![L, θ * L], ⟨?_, ?_, ?_⟩, ?_⟩
  · intro a ha b hb
    obtain ⟨b', hb', rfl⟩ := Finset.mem_image.1 hb
    rw [hx]
    exact hL1 a ha b' hb'
  · intro a ha a' ha' b hb hlt
    obtain ⟨b', hb', rfl⟩ := Finset.mem_image.1 hb
    have := hL2 a ha a' ha' b' hb' hlt
    linarith
  · intro a ha b hb b' hb' hlt
    obtain ⟨d, hd, rfl⟩ := Finset.mem_image.1 hb
    obtain ⟨d', hd', rfl⟩ := Finset.mem_image.1 hb'
    rw [hx, hx] at hlt
    have := hL3 a ha d hd d' hd' (by linarith)
    linarith
  · intro a ha b hb
    obtain ⟨b', hb', rfl⟩ := Finset.mem_image.1 hb
    exact hL4 a ha b' hb'

/-! ## The number of points -/

/-- The number of points of `T(h, a; c)`. -/
def leaves (h a : ℕ) : ℕ := if h ≤ 1 ∨ a ≤ 1 then 1 else leaves h (a - 1) + leaves (h - 1) (min a h)
termination_by h + a
decreasing_by all_goals omega

theorem leaves_one {h a : ℕ} (hh : h ≤ 1 ∨ a ≤ 1) : leaves h a = 1 := by
  rw [leaves, if_pos hh]

theorem leaves_step {h a : ℕ} (hh : 2 ≤ h) (ha : 2 ≤ a) : leaves h a = leaves h (a - 1) + leaves (h - 1) (min a h) := by
  rw [leaves, if_neg (by omega)]

/-! ## The clusters -/

/-- The properties of the cluster `T(h, a; c)`. -/
structure Good (s : ℕ → ℝ) (h a c : ℕ) (C : Finset Point) : Prop where
  gp : GeneralPosition C
  dx : DistinctX C
  card : C.card = leaves h a
  gt : SlopeGT (s c) C
  lt : SlopeLT (s (c + h - 1)) C
  gen : ∀ p ∈ C, ∀ q ∈ C, p 0 < q 0 → ∀ e, q 1 - p 1 ≠ s e * (q 0 - p 0)
  cup : ∀ e, c + 1 ≤ e → CupB (s e) (min (e - c + 1) h) C
  cap : ∀ t, t ≤ c → CapB (s t) a C
  cap' : ∀ t, c + 1 ≤ t → t ≤ c + h → CapB (s t) (h + 1 + c - t) C
  conv : ConvexBound (2 * h - 1) C

/-- All caps. -/
theorem Good.caps {s : ℕ → ℝ} {h a c : ℕ} {C : Finset Point} (hC : Good s h a c C) : ChainBound (-1) a C :=
  fun T hT hch => hC.cap c le_rfl T hT hch (hC.gt.mono hT)

/-- All cups. -/
theorem Good.cups {s : ℕ → ℝ} {h a c : ℕ} {C : Finset Point} (hC : Good s h a c C) (hh : 1 ≤ h) : ChainBound 1 h C := by
  intro T hT hch
  rcases Nat.lt_or_ge 1 h with h2 | h2
  · refine (hC.cup (c + h - 1) (by omega) T hT hch (hC.lt.mono hT)).trans ?_
    exact min_le_right _ _
  · have h1 := Finset.card_le_card hT
    rw [hC.card, leaves_one (Or.inl h2)] at h1
    omega

theorem card_le_one_of_singleton {p : Point} {T : Finset Point} (hT : T ⊆ {p}) : T.card ≤ 1 :=
  (Finset.card_le_card hT).trans (Finset.card_singleton p).le

/-- **The clusters exist** (Lemmas R1, R2, R4). -/
theorem exists_good (s : ℕ → ℝ) (hs : StrictMono s) (h a c : ℕ) (hh : 1 ≤ h) (ha : 1 ≤ a) (hah : a ≤ h + 1) : ∃ C, Good s h a c C := by
  classical
  by_cases hone : h ≤ 1 ∨ a ≤ 1
  · refine ⟨{0}, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
    · intro x hx y hy z _ hxy
      rw [Finset.mem_singleton] at hx hy
      exact absurd (hx.trans hy.symm) hxy
    · intro x hx y hy _
      rw [Finset.mem_coe, Finset.mem_singleton] at hx hy
      rw [hx, hy]
    · rw [leaves_one hone, Finset.card_singleton]
    · intro p hp q hq hpq
      rw [Finset.mem_singleton] at hp hq
      rw [hp, hq] at hpq
      exact absurd hpq (lt_irrefl _)
    · intro p hp q hq hpq
      rw [Finset.mem_singleton] at hp hq
      rw [hp, hq] at hpq
      exact absurd hpq (lt_irrefl _)
    · intro p hp q hq hpq
      rw [Finset.mem_singleton] at hp hq
      rw [hp, hq] at hpq
      exact absurd hpq (lt_irrefl _)
    · intro e he T hT _ _
      exact (card_le_one_of_singleton hT).trans (by omega)
    · intro t _ T hT _ _
      exact (card_le_one_of_singleton hT).trans ha
    · intro t _ ht T hT _ _
      exact (card_le_one_of_singleton hT).trans (by omega)
    · intro T hT _
      exact (card_le_one_of_singleton hT).trans (by omega)
  · obtain ⟨A, hA⟩ := exists_good s hs h (a - 1) c hh (by omega) (by omega)
    obtain ⟨B, hB⟩ := exists_good s hs (h - 1) (min a h) (c + 1) (by omega) (by omega) (by omega)
    -- the slope of the root
    obtain ⟨θ, hθ1, hθ2, hθA⟩ : ∃ θ, s c < θ ∧ θ < s (c + 1) ∧ SlopeGT θ A := by
      have hev : ∀ᶠ θ : ℝ in nhdsWithin (s c) (Set.Ioi (s c)), ∀ p ∈ A, ∀ q ∈ A, p 0 < q 0 → θ * (q 0 - p 0) < q 1 - p 1 :=
        (Filter.eventually_all_finset A).2 fun p hp => (Filter.eventually_all_finset A).2 fun q hq =>
          Filter.eventually_imp_distrib_left.2 fun hlt => by
            have hc : Filter.Tendsto (fun θ : ℝ => θ * (q 0 - p 0)) (nhdsWithin (s c) (Set.Ioi (s c))) (nhds (s c * (q 0 - p 0))) :=
              ((by fun_prop : Continuous fun θ : ℝ => θ * (q 0 - p 0)).tendsto (s c)).mono_left nhdsWithin_le_nhds
            exact hc.eventually (gt_mem_nhds (hA.gt p hp q hq hlt))
      have hev2 : ∀ᶠ θ : ℝ in nhdsWithin (s c) (Set.Ioi (s c)), θ < s (c + 1) :=
        nhdsWithin_le_nhds (Iio_mem_nhds (hs (Nat.lt_succ_self c)))
      obtain ⟨θ, h1, h2, h3⟩ := (hev.and (hev2.and self_mem_nhdsWithin)).exists
      exact ⟨θ, h3, h2, h1⟩
    obtain ⟨v, hst, hcross⟩ := exists_far (lo := s c) (hi := s (c + 1)) hθ1 hθ2 hθA (hB.gt.le hθ2.le)
    set B' := translate v B with hB'
    have dB : DistinctX B' := distinctX_translate hB.dx
    have hmono := hs.monotone
    refine ⟨A ∪ B', ⟨hst.generalPosition_union hA.gp (generalPosition_translate hB.gp) hA.dx dB, hst.distinctX_union hA.dx dB, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
    · rw [hst.card_union, hB', card_translate, hA.card, hB.card, ← leaves_step (by omega) (by omega)]
    · -- slopes larger than `s c`
      intro p hp q hq hpq
      rcases Finset.mem_union.1 hp with hp | hp <;> rcases Finset.mem_union.1 hq with hq | hq
      · exact hA.gt p hp q hq hpq
      · exact (hcross p hp q hq).1
      · exact absurd (hst.left_lt q hq p hp) (lt_asymm hpq)
      · exact (slopeGT_translate hB.gt).le (hmono (Nat.le_succ c)) p hp q hq hpq
    · -- slopes smaller than `s (c + h - 1)`
      intro p hp q hq hpq
      rcases Finset.mem_union.1 hp with hp | hp <;> rcases Finset.mem_union.1 hq with hq | hq
      · exact hA.lt p hp q hq hpq
      · exact (hcross p hp q hq).2.trans_le (mul_le_mul_of_nonneg_right (hmono (by omega)) (sub_nonneg.2 hpq.le))
      · exact absurd (hst.left_lt q hq p hp) (lt_asymm hpq)
      · have := slopeLT_translate (v := v) hB.lt p hp q hq hpq
        rwa [show c + 1 + (h - 1) - 1 = c + h - 1 by omega] at this
    · -- no slope is one of the `s e`
      intro p hp q hq hpq e
      have hd : 0 < q 0 - p 0 := sub_pos.2 hpq
      rcases Finset.mem_union.1 hp with hp | hp <;> rcases Finset.mem_union.1 hq with hq | hq
      · exact hA.gen p hp q hq hpq e
      · have h1 := hcross p hp q hq
        rcases Nat.lt_or_ge c e with he | he
        · exact (h1.2.trans_le (mul_le_mul_of_nonneg_right (hmono he) hd.le)).ne
        · exact ((mul_le_mul_of_nonneg_right (hmono he) hd.le).trans_lt h1.1).ne'
      · exact absurd (hst.left_lt q hq p hp) (lt_asymm hpq)
      · obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
        obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hq
        have hpq' : p' 0 < q' 0 := by
          simp only [Pi.add_apply] at hpq
          linarith
        have h1 := hB.gen p' hp' q' hq' hpq' e
        intro heq
        apply h1
        simp only [Pi.add_apply] at heq
        linarith
    · -- cups
      intro e he T hT hch hsl
      have hTs : T.card ≤ (T ∩ A).card + (T ∩ B').card := by
        calc T.card = (T ∩ A ∪ T ∩ B').card := by rw [← Finset.inter_union_distrib_left, Finset.inter_eq_left.2 hT]
          _ ≤ _ := Finset.card_union_le _ _
      by_cases hd : Disjoint T B'
      · have hTA : T ⊆ A := fun x hx => (Finset.mem_union.1 (hT hx)).resolve_right (Finset.disjoint_left.1 hd hx)
        exact hA.cup e he T hTA hch hsl
      · obtain ⟨b, hbT, hbB⟩ := Finset.not_disjoint_iff.1 hd
        have h1 := hst.card_inter_left_le_one hA.dx (by rwa [neg_neg] : IsChain (-(-1)) T) hbT hbB
        have hTB : (T ∩ B').card ≤ if e = c + 1 then 1 else min (e - c) (h - 1) := by
          split_ifs with hec
          · -- all slopes of `B'` are larger than `s (c + 1)`
            by_contra hgt
            obtain ⟨x, hx, y, hy, hxy⟩ := Finset.one_lt_card.1 (not_le.1 hgt)
            rw [Finset.mem_inter] at hx hy
            have hg := slopeGT_translate (v := v) hB.gt
            rcases lt_trichotomy (x 0) (y 0) with h' | h' | h'
            · have e1 := hg x hx.2 y hy.2 h'
              have e2 := hsl x hx.1 y hy.1 h'
              rw [hec] at e2
              linarith
            · exact hxy (dB (Finset.mem_coe.2 hx.2) (Finset.mem_coe.2 hy.2) h')
            · have e1 := hg y hy.2 x hx.2 h'
              have e2 := hsl y hy.1 x hx.1 h'
              rw [hec] at e2
              linarith
          · refine (cupB_translate (hB.cup e (by omega)) _ Finset.inter_subset_right (hch.mono Finset.inter_subset_left)
              (hsl.mono Finset.inter_subset_left)).trans (le_of_eq ?_)
            rw [show e - (c + 1) + 1 = e - c by omega]
        split_ifs at hTB <;> omega
    · -- caps, small thresholds
      intro t ht T hT hch hsl
      have hTs : T.card ≤ (T ∩ A).card + (T ∩ B').card := by
        calc T.card = (T ∩ A ∪ T ∩ B').card := by rw [← Finset.inter_union_distrib_left, Finset.inter_eq_left.2 hT]
          _ ≤ _ := Finset.card_union_le _ _
      by_cases hd : Disjoint T A
      · have hTB : T ⊆ B' := fun x hx => (Finset.mem_union.1 (hT hx)).resolve_left (Finset.disjoint_left.1 hd hx)
        exact (capB_translate (hB.cap t (by omega)) T hTB hch hsl).trans (by omega)
      · obtain ⟨x, hxT, hxA⟩ := Finset.not_disjoint_iff.1 hd
        have h1 := hst.card_inter_right_le_one dB hch hxT hxA
        have h2 := hA.cap t ht _ Finset.inter_subset_right (hch.mono Finset.inter_subset_left) (hsl.mono Finset.inter_subset_left)
        omega
    · -- caps, large thresholds
      intro t ht1 ht2 T hT hch hsl
      by_cases hd : Disjoint T A
      · have hTB : T ⊆ B' := fun x hx => (Finset.mem_union.1 (hT hx)).resolve_left (Finset.disjoint_left.1 hd hx)
        rcases Nat.lt_or_ge (c + 1) t with h' | h'
        · exact (capB_translate (hB.cap' t (by omega) (by omega)) T hTB hch hsl).trans (by omega)
        · exact (capB_translate (hB.cap t h') T hTB hch hsl).trans (by omega)
      · obtain ⟨x, hxT, hxA⟩ := Finset.not_disjoint_iff.1 hd
        have hTA : T ⊆ A := by
          intro y hy
          rcases Finset.mem_union.1 (hT hy) with hyA | hyB
          · exact hyA
          · exfalso
            have hxy := hst.left_lt x hxA y hyB
            have e1 := hsl x hxT y hy hxy
            have e2 := (hcross x hxA y hyB).2
            have e3 := mul_le_mul_of_nonneg_right (hmono ht1) (sub_nonneg.2 hxy.le)
            linarith
        exact hA.cap' t ht1 ht2 T hTA hch hsl
    · -- convex subsets
      have cupB : ChainBound (-(-1)) (h - 1) B' := by
        rw [neg_neg]
        exact chainBound_translate (hB.cups (by omega))
      exact (hst.convexBound_union (by norm_num) hA.gp (generalPosition_translate hB.gp) hA.conv (convexBound_translate hB.conv) hA.caps cupB).mono (by omega)
termination_by h + a
decreasing_by all_goals omega

end CatalanSets
