import ErdosSzekeres.LowerBound.Construction
import Central.Main
import Mathlib.Data.Nat.Choose.Sum

/-!
# Centrally symmetric sets of `2^(k-2)` points without a convex `k`-gon for every `k ≥ 3` except `4` (RESULTS row C10)

`k = 2j - 1`: `A ∪ -A`, where `A` is the first half of the Erdős–Szekeres construction (no `j`-cap), moved far up and to the left. `k = 2j ≥ 6`:
`A ∪ M ∪ -A` with a thin symmetric middle block `M`. A convex subset that meets `A` and `-A` and has two points of `M` is `{a, p, q, -a}`, because the
line through `a` and `-b` with `b ≠ a` has all of `M` on one side. (The proof is not the one of `SYMEVEN`.)
-/

namespace Central

open ErdosSzekeres ErdosSzekeres.LowerBound

/-! ## Linear images -/

/-- Convex position of the image under an injective linear map implies convex position. -/
theorem convexPosition_of_linear (f : Point →ₗ[ℝ] Point) (hf : Function.Injective f) {T : Finset Point} (h : ConvexPosition (T.image f)) :
    ConvexPosition T := by
  classical
  rw [convexPosition_iff] at h ⊢
  intro p hp hmem
  refine h (f p) (Finset.mem_image_of_mem f hp) ?_
  have hm : f p ∈ f '' convexHull ℝ ((T : Set Point) \ {p}) := Set.mem_image_of_mem f hmem
  rw [f.image_convexHull] at hm
  refine convexHull_mono ?_ hm
  rintro _ ⟨q, ⟨hq, hqp⟩, rfl⟩
  refine ⟨Finset.mem_coe.2 (Finset.mem_image_of_mem f hq), fun he => hqp ?_⟩
  exact Set.mem_singleton_iff.2 (hf (Set.mem_singleton_iff.1 he))

theorem convexBound_linear (f : Point →ₗ[ℝ] Point) (hf : Function.Injective f) {c : ℕ} {S : Finset Point} (h : ConvexBound c S) :
    ConvexBound c (S.image f) := by
  classical
  intro T hT hc
  obtain ⟨U, hU, rfl⟩ := Finset.subset_image_iff.1 hT
  rw [Finset.card_image_of_injective _ hf]
  exact h U (by exact_mod_cast hU) (convexPosition_of_linear f hf hc)

/-- The point reflection. -/
def negL : Point →ₗ[ℝ] Point := -LinearMap.id

theorem negL_apply (p : Point) : negL p = -p := rfl

theorem negL_injective : Function.Injective negL := fun p q h => by
  rw [negL_apply, negL_apply] at h
  exact neg_injective h

/-- The reflected set. -/
noncomputable def ng (S : Finset Point) : Finset Point := by
  classical exact S.image negL

/-- Shrinking the `x`-coordinates. -/
def thinL (ε : ℝ) : Point →ₗ[ℝ] Point where
  toFun p := ![ε * p 0, p 1]
  map_add' p q := by
    funext i
    fin_cases i
    · change ε * (p 0 + q 0) = ε * p 0 + ε * q 0
      ring
    · rfl
  map_smul' r p := by
    funext i
    fin_cases i
    · change ε * (r * p 0) = r * (ε * p 0)
      ring
    · rfl

theorem thinL_x (ε : ℝ) (p : Point) : thinL ε p 0 = ε * p 0 := rfl
theorem thinL_y (ε : ℝ) (p : Point) : thinL ε p 1 = p 1 := rfl

theorem thinL_injective {ε : ℝ} (hε : 0 < ε) : Function.Injective (thinL ε) := by
  intro p q h
  have h0 : ε * p 0 = ε * q 0 := congrFun h 0
  have h1 : p 1 = q 1 := congrFun h 1
  funext i
  fin_cases i
  · exact mul_left_cancel₀ hε.ne' h0
  · exact h1

theorem orient_neg (p q r : Point) : orient (-p) (-q) (-r) = orient p q r := by
  simp only [orient, Pi.neg_apply]; ring

theorem orient_thin (ε : ℝ) (p q r : Point) : orient (thinL ε p) (thinL ε q) (thinL ε r) = ε * orient p q r := by
  simp only [orient, thinL_x, thinL_y]; ring

section Neg

variable {S A B : Finset Point} {σ : ℝ}

theorem mem_ng {p : Point} : p ∈ ng S ↔ -p ∈ S := by
  classical
  constructor
  · intro h
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 h
    rw [negL_apply, neg_neg]
    exact hq
  · intro h
    exact Finset.mem_image.2 ⟨-p, h, by rw [negL_apply, neg_neg]⟩

theorem neg_mem_ng {p : Point} (h : p ∈ S) : -p ∈ ng S := mem_ng.2 (by rwa [neg_neg])

theorem card_ng : (ng S).card = S.card := by
  classical
  exact Finset.card_image_of_injective _ negL_injective

theorem gp_ng (h : GeneralPosition S) : GeneralPosition (ng S) := by
  rw [generalPosition_iff_orient_ne_zero] at h ⊢
  intro p hp q hq r hr hpq hpr hqr
  rw [← orient_neg]
  exact h _ (mem_ng.1 hp) _ (mem_ng.1 hq) _ (mem_ng.1 hr) (fun e => hpq (neg_injective e)) (fun e => hpr (neg_injective e))
    (fun e => hqr (neg_injective e))

theorem x_ng (h : DistinctX S) : DistinctX (ng S) := by
  intro p hp q hq hpq
  have hpq' : p 0 = q 0 := hpq
  have := h (Finset.mem_coe.2 (mem_ng.1 hp)) (Finset.mem_coe.2 (mem_ng.1 hq)) (show (-p) 0 = (-q) 0 by simp only [Pi.neg_apply]; rw [hpq'])
  exact neg_injective this

theorem isChain_ng {T : Finset Point} (h : IsChain σ (ng T)) : IsChain (-σ) T := by
  intro a ha b hb c hc hab hbc
  have := h _ (neg_mem_ng hc) _ (neg_mem_ng hb) _ (neg_mem_ng ha) (by simp only [Pi.neg_apply]; linarith) (by simp only [Pi.neg_apply]; linarith)
  rw [orient_neg] at this
  have e : orient c b a = -orient a b c := by simp only [orient]; ring
  rw [e] at this
  linarith

theorem chainBound_ng {m : ℕ} (h : ChainBound σ m S) : ChainBound (-σ) m (ng S) := by
  classical
  intro T hT hc
  obtain ⟨U, hU, rfl⟩ := Finset.subset_image_iff.1 (hT : T ⊆ S.image negL)
  rw [Finset.card_image_of_injective _ negL_injective]
  have := isChain_ng (T := U) hc
  rw [neg_neg] at this
  exact h U (by exact_mod_cast hU) this

theorem convexBound_ng {c : ℕ} (h : ConvexBound c S) : ConvexBound c (ng S) := convexBound_linear negL negL_injective h

theorem stacked_ng (h : Stacked σ A B) : Stacked σ (ng B) (ng A) where
  left_lt := by
    intro b hb a ha
    have := h.left_lt _ (mem_ng.1 ha) _ (mem_ng.1 hb)
    simp only [Pi.neg_apply] at this
    linarith
  pair_left := by
    intro b hb b' hb' a ha hlt
    have := h.pair_right _ (mem_ng.1 ha) _ (mem_ng.1 hb') _ (mem_ng.1 hb) (by simp only [Pi.neg_apply]; linarith)
    rw [orient_neg] at this
    have e : orient b b' a = -orient a b' b := by simp only [orient]; ring
    rw [e]
    linarith
  pair_right := by
    intro b hb a ha a' ha' hlt
    have := h.pair_left _ (mem_ng.1 ha') _ (mem_ng.1 ha) _ (mem_ng.1 hb) (by simp only [Pi.neg_apply]; linarith)
    rw [orient_neg] at this
    have e : orient b a a' = -orient a' a b := by simp only [orient]; ring
    rw [e]
    linarith

end Neg

/-! ## Thin blocks -/

section Thin

variable {S : Finset Point} {ε : ℝ}

/-- The thin image. -/
noncomputable def thin (ε : ℝ) (S : Finset Point) : Finset Point := by
  classical exact S.image (thinL ε)

theorem card_thin (hε : 0 < ε) : (thin ε S).card = S.card := by
  classical
  exact Finset.card_image_of_injective _ (thinL_injective hε)

theorem gp_thin (hε : 0 < ε) (h : GeneralPosition S) : GeneralPosition (thin ε S) := by
  classical
  rw [generalPosition_iff_orient_ne_zero] at h ⊢
  intro p hp q hq r hr hpq hpr hqr
  obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
  obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hq
  obtain ⟨r', hr', rfl⟩ := Finset.mem_image.1 hr
  rw [orient_thin]
  exact mul_ne_zero hε.ne' (h p' hp' q' hq' r' hr' (fun e => hpq (by rw [e])) (fun e => hpr (by rw [e])) (fun e => hqr (by rw [e])))

theorem x_thin (hε : 0 < ε) (h : DistinctX S) : DistinctX (thin ε S) := by
  classical
  intro p hp q hq hpq
  obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hp)
  obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hq)
  have h0 : ε * p' 0 = ε * q' 0 := hpq
  rw [h (Finset.mem_coe.2 hp') (Finset.mem_coe.2 hq') (mul_left_cancel₀ hε.ne' h0)]

theorem chainBound_thin (hε : 0 < ε) {σ : ℝ} {m : ℕ} (h : ChainBound σ m S) : ChainBound σ m (thin ε S) := by
  classical
  intro T hT hc
  obtain ⟨U, hU, rfl⟩ := Finset.subset_image_iff.1 (hT : T ⊆ S.image (thinL ε))
  rw [Finset.card_image_of_injective _ (thinL_injective hε)]
  refine h U (by exact_mod_cast hU) fun a ha b hb c hcU hab hbc => ?_
  have := hc _ (Finset.mem_image_of_mem _ ha) _ (Finset.mem_image_of_mem _ hb) _ (Finset.mem_image_of_mem _ hcU)
    (by rw [thinL_x, thinL_x]; exact mul_lt_mul_of_pos_left hab hε) (by rw [thinL_x, thinL_x]; exact mul_lt_mul_of_pos_left hbc hε)
  rw [orient_thin] at this
  have e : σ * (ε * orient a b c) = ε * (σ * orient a b c) := by ring
  rw [e] at this
  exact (mul_pos_iff_of_pos_left hε).1 this

theorem convexBound_thin (hε : 0 < ε) {c : ℕ} (h : ConvexBound c S) : ConvexBound c (thin ε S) :=
  convexBound_linear (thinL ε) (thinL_injective hε) h

theorem ng_thin (h : ng S = S) : ng (thin ε S) = thin ε S := by
  classical
  ext p
  constructor
  · intro hp
    obtain ⟨q, hq, hqp⟩ := Finset.mem_image.1 (mem_ng.1 hp)
    refine Finset.mem_image.2 ⟨-q, ?_, by rw [map_neg, hqp, neg_neg]⟩
    rw [← h]
    exact neg_mem_ng hq
  · intro hp
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hp
    refine mem_ng.2 (Finset.mem_image.2 ⟨-q, ?_, by rw [map_neg]⟩)
    rw [← h]
    exact neg_mem_ng hq

end Thin

/-! ## Placement -/

theorem eventually_lin {c : ℝ} (hc : 0 < c) (d : ℝ) : ∀ᶠ H : ℝ in Filter.atTop, 0 < c * H + d :=
  (Filter.eventually_gt_atTop (-d / c)).mono fun H hH => by
    rw [div_lt_iff₀ hc] at hH
    linarith

/-- A copy of `R` far up and to the left of a thin block `M`: the stacking signs of `A`, `M`, `-A`, the lines through `a` and `-b` (`b ≠ a`) have all of `M`
on one side, and the line through `a` and `-a` avoids `M`. -/
theorem exists_place (R M : Finset Point) (hM : ∀ m ∈ M, m 0 ≠ 0) (hthin : ∀ a ∈ R, ∀ b ∈ R, a 0 < b 0 → ∀ m ∈ M, 2 * |m 0| < b 0 - a 0) :
    ∃ v : Point, Stacked (-1) (translate v R) M ∧ Stacked (-1) (translate v R) (ng (translate v R)) ∧
      (∀ a ∈ translate v R, ∀ b ∈ translate v R, a 0 < b 0 → ∀ m ∈ M, 0 < orient a (-b) m ∧ orient b (-a) m < 0) ∧
      (∀ a ∈ translate v R, ∀ m ∈ M, orient a (-a) m ≠ 0) := by
  classical
  -- the horizontal shift
  obtain ⟨t, ht1, ht2⟩ : ∃ t : ℝ, (∀ a ∈ R, ∀ m ∈ M, a 0 - t < m 0) ∧ ∀ a ∈ R, ∀ b ∈ R, a 0 - t < -(b 0 - t) := by
    have e1 : ∀ᶠ t : ℝ in Filter.atTop, ∀ a ∈ R, ∀ m ∈ M, a 0 - t < m 0 :=
      (Filter.eventually_all_finset R).2 fun a _ => (Filter.eventually_all_finset M).2 fun m _ =>
        (Filter.eventually_gt_atTop (a 0 - m 0)).mono fun _ h => by linarith
    have e2 : ∀ᶠ t : ℝ in Filter.atTop, ∀ a ∈ R, ∀ b ∈ R, a 0 - t < -(b 0 - t) :=
      (Filter.eventually_all_finset R).2 fun a _ => (Filter.eventually_all_finset R).2 fun b _ =>
        (Filter.eventually_gt_atTop ((a 0 + b 0) / 2)).mono fun _ h => by linarith
    exact (e1.and e2).exists
  -- the height
  have h1 : ∀ᶠ H : ℝ in Filter.atTop, ∀ a ∈ R, ∀ a' ∈ R, ∀ m ∈ M, a 0 < a' 0 → orient (a + ![-t, H]) (a' + ![-t, H]) m < 0 :=
    (Filter.eventually_all_finset R).2 fun a _ => (Filter.eventually_all_finset R).2 fun a' _ => (Filter.eventually_all_finset M).2 fun m _ =>
      Filter.eventually_imp_distrib_left.2 fun hlt => (eventually_lin (sub_pos.2 hlt) (-orient (a + ![-t, 0]) (a' + ![-t, 0]) m)).mono fun H hH => by
        rw [← neg_pos]
        convert hH using 1
        simp only [orient, Pi.add_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
        ring
  have h2 : ∀ᶠ H : ℝ in Filter.atTop, ∀ a ∈ R, ∀ m ∈ M, ∀ m' ∈ M, m 0 < m' 0 → 0 < orient (a + ![-t, H]) m m' :=
    (Filter.eventually_all_finset R).2 fun a _ => (Filter.eventually_all_finset M).2 fun m _ => (Filter.eventually_all_finset M).2 fun m' _ =>
      Filter.eventually_imp_distrib_left.2 fun hlt => (eventually_lin (sub_pos.2 hlt) (orient (a + ![-t, 0]) m m')).mono fun H hH => by
        convert hH using 1
        simp only [orient, Pi.add_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
        ring
  have h3 : ∀ᶠ H : ℝ in Filter.atTop, ∀ a ∈ R, ∀ a' ∈ R, ∀ b ∈ R, a 0 < a' 0 → orient (a + ![-t, H]) (a' + ![-t, H]) (-(b + ![-t, H])) < 0 :=
    (Filter.eventually_all_finset R).2 fun a _ => (Filter.eventually_all_finset R).2 fun a' _ => (Filter.eventually_all_finset R).2 fun b _ =>
      Filter.eventually_imp_distrib_left.2 fun hlt =>
        (eventually_lin (c := 2 * (a' 0 - a 0)) (by linarith) (-orient (a + ![-t, 0]) (a' + ![-t, 0]) (-(b + ![-t, 0])))).mono fun H hH => by
          rw [← neg_pos]
          convert hH using 1
          simp only [orient, Pi.add_apply, Pi.neg_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
          ring
  have h4 : ∀ᶠ H : ℝ in Filter.atTop, ∀ a ∈ R, ∀ b ∈ R, ∀ m ∈ M, a 0 < b 0 →
      0 < orient (a + ![-t, H]) (-(b + ![-t, H])) m ∧ orient (b + ![-t, H]) (-(a + ![-t, H])) m < 0 :=
    (Filter.eventually_all_finset R).2 fun a ha => (Filter.eventually_all_finset R).2 fun b hb => (Filter.eventually_all_finset M).2 fun m hm =>
      Filter.eventually_imp_distrib_left.2 fun hlt => by
        have habs := hthin a ha b hb hlt m hm
        have hu1 := neg_abs_le (m 0)
        have hu2 := le_abs_self (m 0)
        refine ((eventually_lin (c := (b 0 - a 0) + 2 * m 0) (by linarith) (orient (a + ![-t, 0]) (-(b + ![-t, 0])) m)).and
          (eventually_lin (c := (b 0 - a 0) - 2 * m 0) (by linarith) (-orient (b + ![-t, 0]) (-(a + ![-t, 0])) m))).mono fun H hH => ⟨?_, ?_⟩
        · convert hH.1 using 1
          simp only [orient, Pi.add_apply, Pi.neg_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
          ring
        · rw [← neg_pos]
          convert hH.2 using 1
          simp only [orient, Pi.add_apply, Pi.neg_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
          ring
  have h5 : ∀ᶠ H : ℝ in Filter.atTop, ∀ a ∈ R, ∀ m ∈ M, orient (a + ![-t, H]) (-(a + ![-t, H])) m ≠ 0 :=
    (Filter.eventually_all_finset R).2 fun a _ => (Filter.eventually_all_finset M).2 fun m hm => by
      rcases lt_or_gt_of_ne (hM m hm) with h0 | h0
      · refine (eventually_lin (c := -(2 * m 0)) (by linarith) (-orient (a + ![-t, 0]) (-(a + ![-t, 0])) m)).mono fun H hH => ?_
        apply ne_of_lt
        rw [← neg_pos]
        convert hH using 1
        simp only [orient, Pi.add_apply, Pi.neg_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
        ring
      · refine (eventually_lin (c := 2 * m 0) (by linarith) (orient (a + ![-t, 0]) (-(a + ![-t, 0])) m)).mono fun H hH => ?_
        apply ne_of_gt
        convert hH using 1
        simp only [orient, Pi.add_apply, Pi.neg_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
        ring
  obtain ⟨H, hH1, hH2, hH3, hH4, hH5⟩ := (h1.and (h2.and (h3.and (h4.and h5)))).exists
  have hx : ∀ a : Point, (a + ![-t, H]) 0 = a 0 - t := fun a => by
    simp only [Pi.add_apply, Matrix.cons_val_zero]; ring
  refine ⟨![-t, H], ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · intro a ha m hm
    obtain ⟨a', ha', rfl⟩ := Finset.mem_image.1 ha
    rw [hx]
    exact ht1 a' ha' m hm
  · intro a ha a' ha' m hm hlt
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨b', hb', rfl⟩ := Finset.mem_image.1 ha'
    rw [hx, hx] at hlt
    have := hH1 b hb b' hb' m hm (by linarith)
    linarith
  · intro a ha m hm m' hm' hlt
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.1 ha
    have := hH2 b hb m hm m' hm' hlt
    linarith
  · intro a ha b hb
    obtain ⟨a', ha', rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨b', hb', hbe⟩ := Finset.mem_image.1 (mem_ng.1 hb)
    have e : b 0 = -(b' 0 - t) := by
      have := congrFun hbe 0
      rw [hx] at this
      simp only [Pi.neg_apply] at this
      linarith
    rw [hx, e]
    exact ht2 a' ha' b' hb'
  · intro a ha a' ha' b hb hlt
    obtain ⟨c, hc, rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨c', hc', rfl⟩ := Finset.mem_image.1 ha'
    obtain ⟨d, hd, hde⟩ := Finset.mem_image.1 (mem_ng.1 hb)
    rw [hx, hx] at hlt
    have := hH3 c hc c' hc' d hd (by linarith)
    rw [show d + ![-t, H] = -b from hde, neg_neg] at this
    linarith
  · intro a ha b hb b' hb' hlt
    obtain ⟨c, hc, rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨d, hd, hde⟩ := Finset.mem_image.1 (mem_ng.1 hb)
    obtain ⟨d', hd', hde'⟩ := Finset.mem_image.1 (mem_ng.1 hb')
    have hde1 : d + ![-t, H] = -b := hde
    have hde2 : d' + ![-t, H] = -b' := hde'
    have hlt' : d' 0 < d 0 := by
      have e1 := congrFun hde1 0
      have e2 := congrFun hde2 0
      rw [hx] at e1 e2
      simp only [Pi.neg_apply] at e1 e2
      linarith
    have := hH3 d' hd' d hd c hc hlt'
    rw [hde1, hde2, orient_neg] at this
    have e : orient (c + ![-t, H]) b b' = -orient b' b (c + ![-t, H]) := by simp only [orient]; ring
    rw [e]
    linarith
  · intro a ha b hb hlt m hm
    obtain ⟨a', ha', rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨b', hb', rfl⟩ := Finset.mem_image.1 hb
    rw [hx, hx] at hlt
    exact hH4 a' ha' b' hb' m hm (by linarith)
  · intro a ha m hm
    obtain ⟨a', ha', rfl⟩ := Finset.mem_image.1 ha
    exact hH5 a' ha' m hm

/-- A copy of `R` far up and to the left of its point reflection. -/
theorem exists_opposite (R : Finset Point) : ∃ v : Point, Stacked (-1) (translate v R) (ng (translate v R)) := by
  obtain ⟨v, -, h, -⟩ := exists_place R ∅ (fun m hm => absurd hm (Finset.notMem_empty m))
    (fun _ _ _ _ _ m hm => absurd hm (Finset.notMem_empty m))
  exact ⟨v, h⟩

/-! ## Binomial sums -/

theorem sum_odd (m : ℕ) : 2 * ∑ i ∈ Finset.range (m + 1), (2 * m + 1).choose i = 2 ^ (2 * m + 1) := by
  rw [Nat.sum_range_choose_halfway, pow_succ, pow_mul, mul_comm]
  norm_num

theorem sum_even (m : ℕ) : 2 * ∑ i ∈ Finset.range m, (2 * m).choose i + (2 * m).choose m = 2 ^ (2 * m) := by
  have h := Nat.sum_range_choose_halfway m
  rw [Finset.sum_range_succ'] at h
  have e : ∑ i ∈ Finset.range m, (2 * m + 1).choose (i + 1) = ∑ i ∈ Finset.range m, (2 * m).choose i + ∑ i ∈ Finset.range m, (2 * m).choose (i + 1) := by
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => Nat.choose_succ_succ _ _
  rw [e] at h
  have h2 : ∑ i ∈ Finset.range (m + 1), (2 * m).choose i = ∑ i ∈ Finset.range m, (2 * m).choose (i + 1) + (2 * m).choose 0 := Finset.sum_range_succ' _ _
  have h3 : ∑ i ∈ Finset.range (m + 1), (2 * m).choose i = ∑ i ∈ Finset.range m, (2 * m).choose i + (2 * m).choose m := Finset.sum_range_succ _ _
  have h4 : (2 : ℕ) ^ (2 * m) = 4 ^ m := by
    rw [pow_mul]
    norm_num
  simp only [Nat.choose_zero_right] at h h2
  omega

theorem choose_middle (m : ℕ) (hm : 1 ≤ m) : 2 * (2 * m - 1).choose m = (2 * m).choose m := by
  obtain ⟨i, rfl⟩ : ∃ i, m = i + 1 := ⟨m - 1, by omega⟩
  have e1 : 2 * (i + 1) - 1 = 2 * i + 1 := by omega
  have e2 : 2 * (i + 1) = (2 * i + 1) + 1 := by omega
  have h1 := Nat.choose_succ_succ (2 * i + 1) i
  have h2 := Nat.choose_symm_half i
  simp only [Nat.succ_eq_add_one] at h1
  rw [e1, e2]
  omega

/-! ## The two constructions -/

/-- **Odd `k`.** -/
theorem odd (j : ℕ) (hj : 2 ≤ j) : ∃ S : Finset Point, S.card = 2 ^ (2 * j - 1 - 2) ∧ GeneralPosition S ∧ (∀ p ∈ S, -p ∈ S) ∧
    ¬HasConvexNGon (2 * j - 1) S := by
  classical
  obtain ⟨R, hgp, hx, hcard, hcap, hconv⟩ := exists_capChain (2 * j - 1) (by omega) (j - 1) (by omega) (by omega)
  obtain ⟨v, hst⟩ := exists_opposite R
  set A := translate v R with hA
  have gpA : GeneralPosition A := generalPosition_translate hgp
  have xA : DistinctX A := distinctX_translate hx
  have capA : ChainBound (-1) (j - 1) A := chainBound_translate hcap
  have convA : ConvexBound (2 * j - 1 - 1) A := convexBound_translate hconv
  have hcup : ChainBound (-(-1)) (j - 1) (ng A) := chainBound_ng capA
  refine ⟨A ∪ ng A, ?_, hst.generalPosition_union gpA (gp_ng gpA) xA (x_ng xA), ?_, ?_⟩
  · rw [hst.card_union, card_ng, hA, card_translate, hcard]
    obtain ⟨m, rfl⟩ : ∃ m, j = m + 2 := ⟨j - 2, by omega⟩
    have e1 : 2 * (m + 2) - 1 - 2 = 2 * m + 1 := by omega
    have e2 : m + 2 - 1 = m + 1 := by omega
    rw [e1, e2, ← sum_odd m]
    ring
  · intro p hp
    rcases Finset.mem_union.1 hp with h | h
    · exact Finset.mem_union_right _ (neg_mem_ng h)
    · exact Finset.mem_union_left _ (mem_ng.1 h)
  · refine not_hasConvexNGon_of_convexBound ((hst.convexBound_union (by norm_num) gpA (gp_ng gpA) convA (convexBound_ng convA) capA hcup).mono ?_)
      (by omega)
    omega

/-- No three points form a cup and a cap. -/
theorem card_le_two {Q : Finset Point} (hx : DistinctX Q) (h1 : IsChain 1 Q) (h2 : IsChain (-1) Q) : Q.card ≤ 2 := by
  classical
  by_contra hgt
  obtain ⟨t, ht, ht3⟩ := Finset.exists_subset_card_eq (n := 3) (s := Q) (by omega)
  obtain ⟨a, b, c, hab, hac, hbc, rfl⟩ := Finset.card_eq_three.1 ht3
  have ha : a ∈ Q := ht (by simp)
  have hb : b ∈ Q := ht (by simp)
  have hc : c ∈ Q := ht (by simp)
  have key : ∀ p ∈ Q, ∀ q ∈ Q, ∀ r ∈ Q, p 0 < q 0 → q 0 < r 0 → False := by
    intro p hp q hq r hr hpq hqr
    have e1 := h1 p hp q hq r hr hpq hqr
    have e2 := h2 p hp q hq r hr hpq hqr
    linarith
  have xab : a 0 ≠ b 0 := fun h => hab (hx (Finset.mem_coe.2 ha) (Finset.mem_coe.2 hb) h)
  have xac : a 0 ≠ c 0 := fun h => hac (hx (Finset.mem_coe.2 ha) (Finset.mem_coe.2 hc) h)
  have xbc : b 0 ≠ c 0 := fun h => hbc (hx (Finset.mem_coe.2 hb) (Finset.mem_coe.2 hc) h)
  rcases lt_or_gt_of_ne xab with h | h <;> rcases lt_or_gt_of_ne xac with h' | h' <;> rcases lt_or_gt_of_ne xbc with h'' | h''
  · exact key a ha b hb c hc h h''
  · exact key a ha c hc b hb h' h''
  · exact absurd (h.trans h'') (not_lt.2 h'.le)
  · exact key c hc a ha b hb h' h
  · exact key b hb a ha c hc h h'
  · exact absurd (h''.trans h) (not_lt.2 h'.le)
  · exact key b hb c hc a ha h'' h'
  · exact key c hc b hb a ha h'' h

/-- Three stacked blocks and the mixed triples. -/
theorem gp_three {A M B : Finset Point} (h1 : GeneralPosition (A ∪ M)) (h2 : GeneralPosition (M ∪ B)) (h3 : GeneralPosition (A ∪ B))
    (h : ∀ a ∈ A, ∀ b ∈ B, ∀ m ∈ M, orient a b m ≠ 0) : GeneralPosition (A ∪ M ∪ B) := by
  classical
  rw [generalPosition_iff_orient_ne_zero] at *
  have l1 : ∀ {x}, x ∈ A → x ∈ A ∪ M := fun hx => Finset.mem_union_left _ hx
  have l2 : ∀ {x}, x ∈ M → x ∈ A ∪ M := fun hx => Finset.mem_union_right _ hx
  have l3 : ∀ {x}, x ∈ M → x ∈ M ∪ B := fun hx => Finset.mem_union_left _ hx
  have l4 : ∀ {x}, x ∈ B → x ∈ M ∪ B := fun hx => Finset.mem_union_right _ hx
  have l5 : ∀ {x}, x ∈ A → x ∈ A ∪ B := fun hx => Finset.mem_union_left _ hx
  have l6 : ∀ {x}, x ∈ B → x ∈ A ∪ B := fun hx => Finset.mem_union_right _ hx
  have o1 : ∀ x y z : Point, orient x y z = orient y z x := fun x y z => by simp only [orient]; ring
  have o2 : ∀ x y z : Point, orient x y z = -orient y x z := fun x y z => by simp only [orient]; ring
  have m1 : ∀ a ∈ A, ∀ b ∈ B, ∀ m ∈ M, orient b m a ≠ 0 := fun a ha b hb m hm => by rw [← o1]; exact h a ha b hb m hm
  have m2 : ∀ a ∈ A, ∀ b ∈ B, ∀ m ∈ M, orient m a b ≠ 0 := fun a ha b hb m hm => by rw [o1]; exact h a ha b hb m hm
  have m3 : ∀ a ∈ A, ∀ b ∈ B, ∀ m ∈ M, orient b a m ≠ 0 := fun a ha b hb m hm => by rw [o2, neg_ne_zero]; exact h a ha b hb m hm
  have m4 : ∀ a ∈ A, ∀ b ∈ B, ∀ m ∈ M, orient a m b ≠ 0 := fun a ha b hb m hm => by rw [← o1]; exact m3 a ha b hb m hm
  have m5 : ∀ a ∈ A, ∀ b ∈ B, ∀ m ∈ M, orient m b a ≠ 0 := fun a ha b hb m hm => by rw [o1]; exact m3 a ha b hb m hm
  intro p hp q hq r hr hpq hpr hqr
  rw [Finset.mem_union, Finset.mem_union] at hp hq hr
  rcases hp with (hp | hp) | hp <;> rcases hq with (hq | hq) | hq <;> rcases hr with (hr | hr) | hr
  all_goals first
    | exact h1 p (by first | exact l1 hp | exact l2 hp) q (by first | exact l1 hq | exact l2 hq) r (by first | exact l1 hr | exact l2 hr) hpq hpr hqr
    | exact h2 p (by first | exact l3 hp | exact l4 hp) q (by first | exact l3 hq | exact l4 hq) r (by first | exact l3 hr | exact l4 hr) hpq hpr hqr
    | exact h3 p (by first | exact l5 hp | exact l6 hp) q (by first | exact l5 hq | exact l6 hq) r (by first | exact l5 hr | exact l6 hr) hpq hpr hqr
    | exact h p hp q hq r hr
    | exact m1 r hr p hp q hq
    | exact m2 q hq r hr p hp
    | exact m3 q hq p hp r hr
    | exact m4 p hp r hr q hq
    | exact m5 r hr q hq p hp

/-- The symmetric middle block: `C(2j-2, j-1)` points, caps and cups of at most `j` points. -/
theorem exists_middle (j : ℕ) (hj : 3 ≤ j) : ∃ M : Finset Point, GeneralPosition M ∧ DistinctX M ∧ ng M = M ∧ M.card = (2 * j - 2).choose (j - 1) ∧
    ChainBound 1 j M ∧ ChainBound (-1) j M ∧ ConvexBound (2 * j - 2) M := by
  classical
  obtain ⟨X, hgp, hx, hcard, hcup, hcap, hconv⟩ := exists_cupCapFree (j + 1) j (by omega) (by omega)
  obtain ⟨v, hst⟩ := exists_opposite X
  set A := translate v X with hA
  have gpA : GeneralPosition A := generalPosition_translate hgp
  have xA : DistinctX A := distinctX_translate hx
  have capA : ChainBound (-1) (j - 1) A := chainBound_translate hcap
  have cupA : ChainBound 1 (j + 1 - 1) A := chainBound_translate hcup
  have convA : ConvexBound (j + 1 + j - 3) A := convexBound_translate hconv
  have capB : ChainBound (-1) (j + 1 - 1) (ng A) := chainBound_ng cupA
  have cupB : ChainBound (-(-1)) (j - 1) (ng A) := chainBound_ng capA
  have cupA' : ChainBound (-(-1)) (j + 1 - 1) A := by rwa [neg_neg]
  refine ⟨A ∪ ng A, hst.generalPosition_union gpA (gp_ng gpA) xA (x_ng xA), hst.distinctX_union xA (x_ng xA), ?_, ?_, ?_, ?_, ?_⟩
  · ext p
    rw [mem_ng, Finset.mem_union, Finset.mem_union, mem_ng, mem_ng, neg_neg, or_comm]
  · rw [hst.card_union, card_ng, hA, card_translate, hcard]
    have e1 : j + 1 + j - 4 = 2 * (j - 1) - 1 := by omega
    have e2 : j + 1 - 2 = j - 1 := by omega
    have e3 : 2 * j - 2 = 2 * (j - 1) := by omega
    rw [e1, e2, e3, ← choose_middle (j - 1) (by omega)]
    ring
  · have := (hst.chainBound_neg_union xA cupA' cupB).mono (show max (j + 1 - 1) (j - 1 + 1) ≤ j by omega)
    rwa [neg_neg] at this
  · exact (hst.chainBound_union (x_ng xA) capA capB).mono (by omega)
  · exact (hst.convexBound_union (by norm_num) gpA (gp_ng gpA) convA (convexBound_ng convA) capA cupB).mono (by omega)

/-- **Even `k ≥ 6`.** -/
theorem even (j : ℕ) (hj : 3 ≤ j) : ∃ S : Finset Point, S.card = 2 ^ (2 * j - 2) ∧ GeneralPosition S ∧ (∀ p ∈ S, -p ∈ S) ∧
    ¬HasConvexNGon (2 * j) S := by
  classical
  obtain ⟨R, hgp, hx, hcard, hcap, hconv⟩ := exists_capChain (2 * j) (by omega) (j - 1) (by omega) (by omega)
  obtain ⟨M₀, gM₀, xM₀, sM₀, cM₀, cupM₀, capM₀, convM₀⟩ := exists_middle j hj
  -- the thin middle block
  obtain ⟨ε, hε, hthin⟩ : ∃ ε : ℝ, 0 < ε ∧ ∀ a ∈ R, ∀ b ∈ R, a 0 < b 0 → ∀ m ∈ M₀, 2 * |ε * m 0| < b 0 - a 0 := by
    have hev : ∀ᶠ ε : ℝ in nhdsWithin 0 (Set.Ioi 0), ∀ a ∈ R, ∀ b ∈ R, ∀ m ∈ M₀, a 0 < b 0 → 2 * |ε * m 0| < b 0 - a 0 :=
      (Filter.eventually_all_finset R).2 fun a _ => (Filter.eventually_all_finset R).2 fun b _ => (Filter.eventually_all_finset M₀).2 fun m _ =>
        Filter.eventually_imp_distrib_left.2 fun hlt => by
          have hc : Filter.Tendsto (fun ε : ℝ => 2 * |ε * m 0|) (nhdsWithin 0 (Set.Ioi 0)) (nhds (2 * |0 * m 0|)) :=
            ((by fun_prop : Continuous fun ε : ℝ => 2 * |ε * m 0|).tendsto 0).mono_left nhdsWithin_le_nhds
          refine hc.eventually (gt_mem_nhds ?_)
          rw [zero_mul, abs_zero, mul_zero]
          linarith
    obtain ⟨ε, h1, h2⟩ := (hev.and self_mem_nhdsWithin).exists
    exact ⟨ε, h2, fun a ha b hb hlt m hm => h1 a ha b hb m hm hlt⟩
  set M := thin ε M₀ with hMdef
  have gM : GeneralPosition M := gp_thin hε gM₀
  have xM : DistinctX M := x_thin hε xM₀
  have sM : ng M = M := ng_thin sM₀
  have cupM : ChainBound 1 j M := chainBound_thin hε cupM₀
  have capM : ChainBound (-1) j M := chainBound_thin hε capM₀
  have convM : ConvexBound (2 * j - 2) M := convexBound_thin hε convM₀
  have hM0 : ∀ m ∈ M, m 0 ≠ 0 := by
    intro m hm h0
    have hm' : -m ∈ M := by
      rw [← sM]
      exact neg_mem_ng hm
    have e : m = -m := xM (Finset.mem_coe.2 hm) (Finset.mem_coe.2 hm') (show m 0 = (-m) 0 by simp only [Pi.neg_apply]; rw [h0, neg_zero])
    -- then `m = 0`, and three collinear points `0, p, -p` would lie in `M`
    have hz : m = 0 := by
      funext i
      have := congrFun e i
      simp only [Pi.neg_apply] at this
      simp only [Pi.zero_apply]
      linarith
    have hMcard : 1 < M.card := by
      rw [hMdef, card_thin hε, cM₀]
      have e3 : 2 * j - 2 = 2 * (j - 1) := by omega
      rw [e3, ← choose_middle (j - 1) (by omega)]
      have : 0 < (2 * (j - 1) - 1).choose (j - 1) := Nat.choose_pos (by omega)
      omega
    obtain ⟨p, hp, hpm⟩ := Finset.exists_mem_ne hMcard m
    have hp' : -p ∈ M := by
      rw [← sM]
      exact neg_mem_ng hp
    have hpn : p ≠ -p := by
      intro e2
      apply hpm
      rw [hz]
      funext i
      have := congrFun e2 i
      simp only [Pi.neg_apply] at this
      simp only [Pi.zero_apply]
      linarith
    have hne := (generalPosition_iff_orient_ne_zero M).1 gM m hm p hp (-p) hp' hpm.symm
      (fun e2 => hpm (by rw [hz] at e2 ⊢; rw [← neg_neg p, ← e2, neg_zero])) hpn
    apply hne
    rw [hz]
    simp only [orient, Pi.zero_apply, Pi.neg_apply]
    ring
  have hthinM : ∀ a ∈ R, ∀ b ∈ R, a 0 < b 0 → ∀ m ∈ M, 2 * |m 0| < b 0 - a 0 := by
    intro a ha b hb hlt m hm
    obtain ⟨m', hm', rfl⟩ := Finset.mem_image.1 hm
    rw [thinL_x]
    exact hthin a ha b hb hlt m' hm'
  obtain ⟨v, hAM, hAB, hsep, hopp⟩ := exists_place R M hM0 hthinM
  set A := translate v R with hA
  have gpA : GeneralPosition A := generalPosition_translate hgp
  have xA : DistinctX A := distinctX_translate hx
  have capA : ChainBound (-1) (j - 1) A := chainBound_translate hcap
  have convA : ConvexBound (2 * j - 1) A := convexBound_translate hconv
  have cupB : ChainBound 1 (j - 1) (ng A) := by
    have := chainBound_ng capA
    rwa [neg_neg] at this
  have hMB : Stacked (-1) M (ng A) := by
    have := stacked_ng hAM
    rwa [sM] at this
  refine ⟨A ∪ M ∪ ng A, ?_, ?_, ?_, ?_⟩
  · -- the number of points
    have hd : Disjoint (A ∪ M) (ng A) := Finset.disjoint_union_left.2 ⟨hAB.disjoint, hMB.disjoint⟩
    rw [Finset.card_union_of_disjoint hd, hAM.card_union, card_ng, hA, card_translate, hcard, hMdef, card_thin hε, cM₀]
    have e3 : 2 * j - 2 = 2 * (j - 1) := by omega
    rw [e3, ← sum_even (j - 1)]
    ring
  · -- general position
    refine gp_three (hAM.generalPosition_union gpA gM xA xM) (hMB.generalPosition_union gM (gp_ng gpA) xM (x_ng xA))
      (hAB.generalPosition_union gpA (gp_ng gpA) xA (x_ng xA)) ?_
    intro a ha b hb m hm
    have hb' := mem_ng.1 hb
    rcases lt_trichotomy (a 0) ((-b) 0) with h | h | h
    · have := (hsep a ha (-b) hb' h m hm).1
      rw [neg_neg] at this
      exact this.ne'
    · have e : a = -b := xA (Finset.mem_coe.2 ha) (Finset.mem_coe.2 hb') h
      have := hopp a ha m hm
      rwa [show -a = b by rw [e, neg_neg]] at this
    · have := (hsep (-b) hb' a ha h m hm).2
      rw [neg_neg] at this
      exact this.ne
  · -- the symmetry
    intro p hp
    rcases Finset.mem_union.1 hp with h | h
    · rcases Finset.mem_union.1 h with h | h
      · exact Finset.mem_union_right _ (neg_mem_ng h)
      · refine Finset.mem_union_left _ (Finset.mem_union_right _ ?_)
        rw [← sM]
        exact neg_mem_ng h
    · exact Finset.mem_union_left _ (Finset.mem_union_left _ (mem_ng.1 h))
  · -- convex subsets
    rintro ⟨P, hPS, hPc, hP⟩
    have hsum : P.card ≤ (P ∩ A).card + (P ∩ M).card + (P ∩ ng A).card := by
      have hsub : P ⊆ (P ∩ A) ∪ (P ∩ M) ∪ (P ∩ ng A) := by
        intro x hx'
        rcases Finset.mem_union.1 (hPS hx') with h | h
        · rcases Finset.mem_union.1 h with h | h
          · exact Finset.mem_union_left _ (Finset.mem_union_left _ (Finset.mem_inter.2 ⟨hx', h⟩))
          · exact Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_inter.2 ⟨hx', h⟩))
        · exact Finset.mem_union_right _ (Finset.mem_inter.2 ⟨hx', h⟩)
      have h1 := (Finset.card_le_card hsub).trans (Finset.card_union_le _ _)
      have h2 := Finset.card_union_le (P ∩ A) (P ∩ M)
      omega
    have mono : ∀ X, ConvexPosition (P ∩ X) := fun X => hP.mono Finset.inter_subset_left
    have bA := convA _ (Finset.inter_subset_right (s₁ := P)) (mono A)
    have bM := convM _ (Finset.inter_subset_right (s₁ := P)) (mono M)
    have bB := convexBound_ng convA _ (Finset.inter_subset_right (s₁ := P)) (mono (ng A))
    -- caps of `A` and cups of `-A`
    have capPA : ∀ b ∈ P, b ∈ M ∪ ng A → (P ∩ A).card ≤ j - 1 := by
      intro b hb hbX
      rcases Finset.mem_union.1 hbX with h | h
      · exact capA _ Finset.inter_subset_right (hAM.isChain_inter_left (by norm_num) gpA hP hb h)
      · exact capA _ Finset.inter_subset_right (hAB.isChain_inter_left (by norm_num) gpA hP hb h)
    have cupPB : ∀ a ∈ P, a ∈ A ∪ M → (P ∩ ng A).card ≤ j - 1 := by
      intro a ha haX
      rcases Finset.mem_union.1 haX with h | h
      · have := hAB.isChain_inter_right (by norm_num) (gp_ng gpA) hP ha h
        rw [neg_neg] at this
        exact cupB _ Finset.inter_subset_right this
      · have := hMB.isChain_inter_right (by norm_num) (gp_ng gpA) hP ha h
        rw [neg_neg] at this
        exact cupB _ Finset.inter_subset_right this
    have cupPM : ∀ a ∈ P, a ∈ A → IsChain 1 (P ∩ M) := by
      intro a ha haA
      have := hAM.isChain_inter_right (by norm_num) gM hP ha haA
      rwa [neg_neg] at this
    have capPM : ∀ b ∈ P, b ∈ ng A → IsChain (-1) (P ∩ M) := fun b hb hbB => hMB.isChain_inter_left (by norm_num) gM hP hb hbB
    by_cases hAe : (P ∩ A) = ∅
    · by_cases hBe : (P ∩ ng A) = ∅
      · rw [hAe, hBe, Finset.card_empty] at hsum
        omega
      · obtain ⟨b, hb⟩ := Finset.nonempty_iff_ne_empty.2 hBe
        rw [Finset.mem_inter] at hb
        by_cases hMe : (P ∩ M) = ∅
        · rw [hAe, hMe, Finset.card_empty] at hsum
          omega
        · obtain ⟨m, hm⟩ := Finset.nonempty_iff_ne_empty.2 hMe
          rw [Finset.mem_inter] at hm
          have h1 := cupPB m hm.1 (Finset.mem_union_right _ hm.2)
          have h2 := capM _ Finset.inter_subset_right (capPM b hb.1 hb.2)
          rw [hAe, Finset.card_empty] at hsum
          omega
    · obtain ⟨a, ha⟩ := Finset.nonempty_iff_ne_empty.2 hAe
      rw [Finset.mem_inter] at ha
      by_cases hBe : (P ∩ ng A) = ∅
      · by_cases hMe : (P ∩ M) = ∅
        · rw [hBe, hMe, Finset.card_empty] at hsum
          omega
        · obtain ⟨m, hm⟩ := Finset.nonempty_iff_ne_empty.2 hMe
          rw [Finset.mem_inter] at hm
          have h1 := capPA m hm.1 (Finset.mem_union_left _ hm.2)
          have h2 := cupM _ Finset.inter_subset_right (cupPM a ha.1 ha.2)
          rw [hBe, Finset.card_empty] at hsum
          omega
      · obtain ⟨b, hb⟩ := Finset.nonempty_iff_ne_empty.2 hBe
        rw [Finset.mem_inter] at hb
        have h1 := capPA b hb.1 (Finset.mem_union_right _ hb.2)
        have h2 := cupPB a ha.1 (Finset.mem_union_left _ ha.2)
        rcases le_or_gt (P ∩ M).card 1 with hM1 | hM2
        · omega
        · -- two points of the middle block: the other points are `a` and `-a`
          have hchain1 := cupPM a ha.1 ha.2
          have hchain2 := capPM b hb.1 hb.2
          have hM2' := card_le_two (fun x hx' y hy' h => xM (Finset.mem_coe.2 (Finset.mem_inter.1 (Finset.mem_coe.1 hx')).2)
            (Finset.mem_coe.2 (Finset.mem_inter.1 (Finset.mem_coe.1 hy')).2) h) hchain1 hchain2
          obtain ⟨p, hp, q, hq, hpq⟩ := Finset.one_lt_card.1 hM2
          obtain ⟨p, hp, q, hq, hlt⟩ : ∃ p ∈ P ∩ M, ∃ q ∈ P ∩ M, p 0 < q 0 := by
            rcases lt_trichotomy (p 0) (q 0) with h | h | h
            · exact ⟨p, hp, q, hq, h⟩
            · exact absurd (xM (Finset.mem_coe.2 (Finset.mem_inter.1 hp).2) (Finset.mem_coe.2 (Finset.mem_inter.1 hq).2) h) hpq
            · exact ⟨q, hq, p, hp, h⟩
          rw [Finset.mem_inter] at hp hq
          have hopposite : ∀ a ∈ P ∩ A, ∀ s ∈ P ∩ ng A, s = -a := by
            intro a ha s hs
            rw [Finset.mem_inter] at ha hs
            have hs' := mem_ng.1 hs.2
            by_contra hne
            -- `a` lies above the line `pq`, `s` below it
            have o1 := hAM.pair_right a ha.2 p hp.2 q hq.2 hlt
            have o2 := hMB.pair_left p hp.2 q hq.2 s hs.2 hlt
            have e1 : orient a p q = orient q a p := by simp only [orient]; ring
            have hane : ∀ x ∈ M, ∀ y ∈ A, x ≠ y := fun x hx' y hy' e => by
              have := hAM.left_lt y hy' x hx'
              rw [e] at this
              exact lt_irrefl _ this
            have hbne : ∀ x ∈ M, ∀ y ∈ ng A, x ≠ y := fun x hx' y hy' e => by
              have := hMB.left_lt x hx' y hy'
              rw [e] at this
              exact lt_irrefl _ this
            have hpq' : p ≠ q := fun e => by
              rw [e] at hlt
              exact lt_irrefl _ hlt
            rcases lt_trichotomy (a 0) ((-s) 0) with h | h | h
            · -- all of the middle block to the left of the line from `a` to `s`: `p` lies in the triangle `a, s, q`
              have hp1 := (hsep a ha.2 (-s) hs' h p hp.2).1
              have hq1 := (hsep a ha.2 (-s) hs' h q hq.2).1
              rw [neg_neg] at hp1 hq1
              refine hP.not_mem_convexHull_triple ha.1 hs.1 hq.1 hp.1 (hane p hp.2 a ha.2) (hbne p hp.2 s hs.2) hpq'
                (mem_convexHull_of_orient 1 a s q p (by linarith) (by linarith) ?_ ?_)
              · have e : orient s q p = -orient p q s := by simp only [orient]; ring
                rw [e]
                linarith
              · rw [← e1]
                linarith
            · have e : a = -s := xA (Finset.mem_coe.2 ha.2) (Finset.mem_coe.2 hs') h
              exact hne (by rw [e, neg_neg])
            · -- all of the middle block to the right: `q` lies in the triangle `a, s, p`
              have hp1 := (hsep (-s) hs' a ha.2 h p hp.2).2
              have hq1 := (hsep (-s) hs' a ha.2 h q hq.2).2
              rw [neg_neg] at hp1 hq1
              refine hP.not_mem_convexHull_triple ha.1 hs.1 hp.1 hq.1 (hane q hq.2 a ha.2) (hbne q hq.2 s hs.2) hpq'.symm
                (mem_convexHull_of_orient (-1) a s p q (by linarith) (by linarith) ?_ ?_)
              · have e : orient s p q = orient p q s := by simp only [orient]; ring
                rw [e]
                linarith
              · have e : orient p a q = -orient a p q := by simp only [orient]; ring
                rw [e]
                linarith
          have hA1 : (P ∩ A).card ≤ 1 := by
            refine Finset.card_le_one.2 fun x hx' y hy' => ?_
            have hxb := hopposite x hx' b (Finset.mem_inter.2 hb)
            have hyb := hopposite y hy' b (Finset.mem_inter.2 hb)
            exact neg_injective (hxb.symm.trans hyb)
          have hB1 : (P ∩ ng A).card ≤ 1 := by
            refine Finset.card_le_one.2 fun x hx' y hy' => ?_
            rw [hopposite a (Finset.mem_inter.2 ha) x hx', hopposite a (Finset.mem_inter.2 ha) y hy']
          omega

/-! ## Row C10 -/

/-- **RESULTS row C10.** For every `k ≥ 3` except `4` there are `2^(k-2)` points in general position, symmetric about the origin, with no `k` points in
convex position. -/
theorem central (k : ℕ) (hk : 3 ≤ k) (h4 : k ≠ 4) : ∃ S : Finset Point, S.card = 2 ^ (k - 2) ∧ GeneralPosition S ∧
    LeanLB.Invariant (LeanLB.rotAbout 0 (2 * Real.pi / 2)) S ∧ ¬HasConvexNGon k S := by
  have hrot : ∀ S : Finset Point, (∀ p ∈ S, -p ∈ S) → LeanLB.Invariant (LeanLB.rotAbout 0 (2 * Real.pi / 2)) S := by
    intro S hS p hp
    rw [half_turn]
    have e : (![2 * (0 : Point) 0 - p 0, 2 * (0 : Point) 1 - p 1] : Point) = -p := by
      funext i
      fin_cases i
      · change 2 * (0 : ℝ) - p 0 = -p 0
        ring
      · change 2 * (0 : ℝ) - p 1 = -p 1
        ring
    rw [e]
    exact hS p hp
  rcases Nat.even_or_odd' k with ⟨j, rfl | rfl⟩
  · obtain ⟨S, h1, h2, h3, h4⟩ := even j (by omega)
    exact ⟨S, h1, h2, hrot S h3, h4⟩
  · obtain ⟨S, h1, h2, h3, h4⟩ := odd (j + 1) (by omega)
    have e : 2 * (j + 1) - 1 = 2 * j + 1 := by omega
    rw [e] at h1 h4
    exact ⟨S, h1, h2, hrot S h3, h4⟩

/-- The same as an equivalence: such a set exists exactly when `k ≠ 4`. -/
theorem central_iff (k : ℕ) (hk : 3 ≤ k) : (∃ S : Finset Point, S.card = 2 ^ (k - 2) ∧ GeneralPosition S ∧
    LeanLB.Invariant (LeanLB.rotAbout 0 (2 * Real.pi / 2)) S ∧ ¬HasConvexNGon k S) ↔ k ≠ 4 := by
  constructor
  · rintro ⟨S, h1, h2, h3, h4⟩ rfl
    exact h4 (four S 0 (by rw [h1]; norm_num) h2 h3)
  · exact central k hk

end Central
