import Split.Std
import Mathlib.Order.Filter.AtTopBot.Finite

/-!
# Mirror-symmetric sets and the Erdős–Tuza–Valtr function (RESULTS row C8, all `j`)

Theorem B of `MIRRORETV` (the far-flat construction): `R` is a copy of `X` far above the axis, `S = R ∪ μ(R)`, with two axis points for even `k`.
The parts `R` and `μ(R) ∪ A` are a split (`Split.Deep`), so a convex subset that meets both meets `R` in a cap.
-/

namespace MirrorGen

open ErdosSzekeres Split

/-! ## General position of a split -/

theorem Deep.mono {A B A' B' : Finset Point} (h : Deep A B) (hA : A' ⊆ A) (hB : B' ⊆ B) : Deep A' B' :=
  ⟨fun a ha a' ha' hlt b hb => h.below a (hA ha) a' (hA ha') hlt b (hB hb),
   fun b hb b' hb' hlt a ha => h.above b (hB hb) b' (hB hb') hlt a (hA ha)⟩

section Union

variable {A B : Finset Point} (hdeep : Deep A B) (hxA : Set.InjOn (fun p : Point => p 0) A) (hxB : Set.InjOn (fun p : Point => p 0) B)

include hdeep hxA in
theorem ne_AAB : ∀ a ∈ A, ∀ a' ∈ A, a ≠ a' → ∀ b ∈ B, orient a a' b ≠ 0 := by
  intro a ha a' ha' hne b hb
  rcases lt_or_gt_of_ne (fun h => hne (hxA ha ha' h) : a 0 ≠ a' 0) with hlt | hlt
  · exact (hdeep.below a ha a' ha' hlt b hb).ne
  · have := hdeep.below a' ha' a ha hlt b hb
    rw [show orient a a' b = -orient a' a b by simp only [orient]; ring]
    exact (neg_pos.2 this).ne'

include hdeep hxB in
theorem ne_BBA : ∀ b ∈ B, ∀ b' ∈ B, b ≠ b' → ∀ a ∈ A, orient b b' a ≠ 0 := by
  intro b hb b' hb' hne a ha
  rcases lt_or_gt_of_ne (fun h => hne (hxB hb hb' h) : b 0 ≠ b' 0) with hlt | hlt
  · exact (hdeep.above b hb b' hb' hlt a ha).ne'
  · have := hdeep.above b' hb' b hb hlt a ha
    rw [show orient b b' a = -orient b' b a by simp only [orient]; ring]
    exact (neg_lt_zero.2 this).ne

include hdeep hxA hxB in
/-- A split of two sets in general position is in general position. -/
theorem gp_union (gpA : GeneralPosition A) (gpB : GeneralPosition B) : GeneralPosition (A ∪ B) := by
  classical
  have hneA := (generalPosition_iff_orient_ne_zero A).1 gpA
  have hneB := (generalPosition_iff_orient_ne_zero B).1 gpB
  have hAAB := ne_AAB hdeep hxA
  have hBBA := ne_BBA hdeep hxB
  rw [generalPosition_iff_orient_ne_zero]
  intro p hp q hq r hr hpq hpr hqr
  rcases Finset.mem_union.1 hp with hp | hp <;> rcases Finset.mem_union.1 hq with hq | hq <;> rcases Finset.mem_union.1 hr with hr | hr
  · exact hneA p hp q hq r hr hpq hpr hqr
  · exact hAAB p hp q hq hpq r hr
  · rw [show orient p q r = -orient p r q by simp only [orient]; ring, neg_ne_zero]
    exact hAAB p hp r hr hpr q hq
  · rw [show orient p q r = orient q r p by simp only [orient]; ring]
    exact hBBA q hq r hr hqr p hp
  · rw [show orient p q r = orient q r p by simp only [orient]; ring]
    exact hAAB q hq r hr hqr p hp
  · rw [show orient p q r = -orient p r q by simp only [orient]; ring, neg_ne_zero]
    exact hBBA p hp r hr hpr q hq
  · exact hBBA p hp q hq hpq r hr
  · exact hneB p hp q hq r hr hpq hpr hqr

end Union

/-! ## The construction -/

/-- The points of `X`, moved up by `H`. -/
noncomputable def up (H : ℝ) (p : Point) : Point := ![p 0, p 1 + H]

/-- The mirror image of `up H p`. -/
noncomputable def down (H : ℝ) (p : Point) : Point := ![p 0, -(p 1 + H)]

/-- The axis points. -/
noncomputable def ax (W : ℝ) (i : Fin 2) : Point := ![W + 1 + (i : ℕ), 0]

@[simp] theorem up_x (H : ℝ) (p : Point) : up H p 0 = p 0 := rfl
@[simp] theorem down_x (H : ℝ) (p : Point) : down H p 0 = p 0 := rfl
@[simp] theorem ax_x (W : ℝ) (i : Fin 2) : ax W i 0 = W + 1 + ((i : ℕ) : ℝ) := rfl

theorem up_orient (H : ℝ) (p q r : Point) : orient (up H p) (up H q) (up H r) = orient p q r := by
  simp only [orient, up, Matrix.cons_val_zero, Matrix.cons_val_one]; ring

theorem reflect_up (H : ℝ) (p : Point) : Suk.reflectY (up H p) = down H p := rfl
theorem reflect_down (H : ℝ) (p : Point) : Suk.reflectY (down H p) = up H p := by
  funext i
  fin_cases i
  · rfl
  · change -(-(p 1 + H)) = p 1 + H
    ring
theorem reflect_ax (W : ℝ) (i : Fin 2) : Suk.reflectY (ax W i) = ax W i := by
  funext j
  fin_cases j
  · rfl
  · change -(0 : ℝ) = 0
    ring

theorem up_injective (H : ℝ) : Function.Injective (up H) := by
  intro p q h
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  simp only [up, Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
  funext i
  fin_cases i
  · exact h0
  · change p 1 = q 1
    linarith

theorem eventually_pos {α β : ℝ} (hα : 0 < α) : ∀ᶠ M : ℝ in Filter.atTop, 0 < α * M + β := by
  filter_upwards [Filter.eventually_gt_atTop (-β / α)] with M hM
  rw [div_lt_iff₀ hα] at hM
  linarith

/-- For all large `H` the upper copy and the lower copy with the axis points are a split. -/
theorem exists_height (X : Finset Point) (W : ℝ) (hW : ∀ p ∈ X, p 0 ≤ W) :
    ∃ H : ℝ, Deep (X.image (up H)) (X.image (down H) ∪ Finset.univ.image (ax W)) := by
  classical
  -- the six families of inequalities
  have h1 : ∀ᶠ H : ℝ in Filter.atTop, ∀ p ∈ X, ∀ p' ∈ X, p 0 < p' 0 → ∀ q ∈ X, orient (up H p) (up H p') (down H q) < 0 := by
    rw [Filter.eventually_all_finset]; intro p _
    rw [Filter.eventually_all_finset]; intro p' _
    by_cases hlt : p 0 < p' 0
    · have : ∀ q ∈ X, ∀ᶠ H : ℝ in Filter.atTop, orient (up H p) (up H p') (down H q) < 0 := by
        intro q _
        filter_upwards [eventually_pos (α := 2 * (p' 0 - p 0)) (β := (p' 0 - p 0) * (q 1 + p 1) + (p' 1 - p 1) * (q 0 - p 0)) (by linarith)] with H hH
        have e : orient (up H p) (up H p') (down H q) = -(2 * (p' 0 - p 0) * H + ((p' 0 - p 0) * (q 1 + p 1) + (p' 1 - p 1) * (q 0 - p 0))) := by
          simp only [orient, up, down, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
        rw [e]; linarith
      filter_upwards [(Filter.eventually_all_finset X).2 this] with H hH _ q hq
      exact hH q hq
    · exact Filter.Eventually.of_forall fun H h => absurd h hlt
  have h2 : ∀ᶠ H : ℝ in Filter.atTop, ∀ p ∈ X, ∀ p' ∈ X, p 0 < p' 0 → ∀ i, orient (up H p) (up H p') (ax W i) < 0 := by
    rw [Filter.eventually_all_finset]; intro p _
    rw [Filter.eventually_all_finset]; intro p' _
    by_cases hlt : p 0 < p' 0
    · have : ∀ i : Fin 2, ∀ᶠ H : ℝ in Filter.atTop, orient (up H p) (up H p') (ax W i) < 0 := by
        intro i
        filter_upwards [eventually_pos (α := p' 0 - p 0) (β := (p' 0 - p 0) * p 1 + (p' 1 - p 1) * (W + 1 + ((i : ℕ) : ℝ) - p 0)) (by linarith)] with H hH
        have e : orient (up H p) (up H p') (ax W i) = -((p' 0 - p 0) * H + ((p' 0 - p 0) * p 1 + (p' 1 - p 1) * (W + 1 + ((i : ℕ) : ℝ) - p 0))) := by
          simp only [orient, up, ax, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
        rw [e]; linarith
      filter_upwards [Filter.eventually_all.2 this] with H hH _ i
      exact hH i
    · exact Filter.Eventually.of_forall fun H h => absurd h hlt
  have h3 : ∀ᶠ H : ℝ in Filter.atTop, ∀ q ∈ X, ∀ q' ∈ X, q 0 < q' 0 → ∀ p ∈ X, 0 < orient (down H q) (down H q') (up H p) := by
    rw [Filter.eventually_all_finset]; intro q _
    rw [Filter.eventually_all_finset]; intro q' _
    by_cases hlt : q 0 < q' 0
    · have : ∀ p ∈ X, ∀ᶠ H : ℝ in Filter.atTop, 0 < orient (down H q) (down H q') (up H p) := by
        intro p _
        filter_upwards [eventually_pos (α := 2 * (q' 0 - q 0)) (β := (q' 0 - q 0) * (p 1 + q 1) + (q' 1 - q 1) * (p 0 - q 0)) (by linarith)] with H hH
        have e : orient (down H q) (down H q') (up H p) = 2 * (q' 0 - q 0) * H + ((q' 0 - q 0) * (p 1 + q 1) + (q' 1 - q 1) * (p 0 - q 0)) := by
          simp only [orient, up, down, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
        rw [e]; linarith
      filter_upwards [(Filter.eventually_all_finset X).2 this] with H hH _ p hp
      exact hH p hp
    · exact Filter.Eventually.of_forall fun H h => absurd h hlt
  have h4 : ∀ᶠ H : ℝ in Filter.atTop, ∀ q ∈ X, ∀ i, ∀ p ∈ X, 0 < orient (down H q) (ax W i) (up H p) := by
    rw [Filter.eventually_all_finset]; intro q hq
    rw [Filter.eventually_all]; intro i
    have : ∀ p ∈ X, ∀ᶠ H : ℝ in Filter.atTop, 0 < orient (down H q) (ax W i) (up H p) := by
      intro p hp
      have hi : (0 : ℝ) ≤ ((i : ℕ) : ℝ) := Nat.cast_nonneg _
      filter_upwards [eventually_pos (α := 2 * (W + 1 + ((i : ℕ) : ℝ) - q 0) - (p 0 - q 0))
        (β := (W + 1 + ((i : ℕ) : ℝ) - q 0) * (p 1 + q 1) - q 1 * (p 0 - q 0)) (by linarith [hW p hp, hW q hq])] with H hH
      have e : orient (down H q) (ax W i) (up H p) = (2 * (W + 1 + ((i : ℕ) : ℝ) - q 0) - (p 0 - q 0)) * H +
          ((W + 1 + ((i : ℕ) : ℝ) - q 0) * (p 1 + q 1) - q 1 * (p 0 - q 0)) := by
        simp only [orient, up, down, ax, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
      rw [e]; linarith
    filter_upwards [(Filter.eventually_all_finset X).2 this] with H hH p hp
    exact hH p hp
  have h5 : ∀ᶠ H : ℝ in Filter.atTop, ∀ p ∈ X, 0 < orient (ax W 0) (ax W 1) (up H p) := by
    rw [Filter.eventually_all_finset]; intro p _
    filter_upwards [eventually_pos (α := 1) (β := p 1) one_pos] with H hH
    have e : orient (ax W 0) (ax W 1) (up H p) = 1 * H + p 1 := by
      simp only [orient, up, ax, Matrix.cons_val_zero, Matrix.cons_val_one]
      norm_num
      ring
    rw [e]; exact hH
  obtain ⟨H, hH1, hH2, hH3, hH4, hH5⟩ := (h1.and (h2.and (h3.and (h4.and h5)))).exists
  refine ⟨H, ?_, ?_⟩
  · intro a ha a' ha' hlt b hb
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 ha'
    rcases Finset.mem_union.1 hb with hb | hb
    · obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hb
      exact hH1 p hp p' hp' hlt q hq
    · obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hb
      exact hH2 p hp p' hp' hlt i
  · intro b hb b' hb' hlt a ha
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 ha
    rcases Finset.mem_union.1 hb with hb | hb <;> rcases Finset.mem_union.1 hb' with hb' | hb'
    · obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hb
      obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hb'
      exact hH3 q hq q' hq' hlt p hp
    · obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hb
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hb'
      exact hH4 q hq i p hp
    · obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hb
      obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hb'
      simp only [ax_x, down_x] at hlt
      have hi : (0 : ℝ) ≤ ((i : ℕ) : ℝ) := Nat.cast_nonneg _
      linarith [hW q' hq']
    · obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hb
      obtain ⟨i', -, rfl⟩ := Finset.mem_image.1 hb'
      simp only [ax_x] at hlt
      have hii : ((i : ℕ) : ℝ) < ((i' : ℕ) : ℝ) := by linarith
      have hii' : (i : ℕ) < (i' : ℕ) := by exact_mod_cast hii
      have h0 : i = 0 := Fin.ext (by have := i'.isLt; simp; omega)
      have h1' : i' = 1 := Fin.ext (by have := i'.isLt; simp; omega)
      subst h0 h1'
      exact hH5 p hp

/-! ## No convex polygon -/

/-- No `j`-cap. -/
def NoCap (j : ℕ) (X : Finset Point) : Prop := ∀ C ⊆ X, C.card = j → ¬Cap C

theorem card_lt_of_cap {j : ℕ} {X C : Finset Point} (h : NoCap j X) (hC : C ⊆ X) (hcap : Cap C) : C.card < j := by
  by_contra hge
  obtain ⟨D, hD, hDj⟩ := Finset.exists_subset_card_eq (not_lt.1 hge)
  exact h D (hD.trans hC) hDj (hcap.mono hD)

theorem cap_up {X : Finset Point} (H : ℝ) : Cap (X.image (up H)) ↔ Cap X := by
  classical
  constructor
  · intro h p hp q hq r hr hpq hqr
    have := h _ (Finset.mem_image_of_mem _ hp) _ (Finset.mem_image_of_mem _ hq) _ (Finset.mem_image_of_mem _ hr) hpq hqr
    rwa [up_orient] at this
  · intro h p hp q hq r hr hpq hqr
    obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
    obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hq
    obtain ⟨r', hr', rfl⟩ := Finset.mem_image.1 hr
    rw [up_orient]
    exact h p' hp' q' hq' r' hr' hpq hqr

theorem noCap_up {j : ℕ} {X : Finset Point} (H : ℝ) (h : NoCap j X) : NoCap j (X.image (up H)) := by
  classical
  intro C hC hCj hcap
  obtain ⟨D, hD, rfl⟩ := Finset.subset_image_iff.1 hC
  exact h D hD (by rwa [Finset.card_image_of_injective _ (up_injective H)] at hCj) ((cap_up H).1 hcap)

theorem gp_up {X : Finset Point} (H : ℝ) (h : GeneralPosition X) : GeneralPosition (X.image (up H)) := by
  classical
  rw [generalPosition_iff_orient_ne_zero] at h ⊢
  intro p hp q hq r hr hpq hpr hqr
  obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
  obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hq
  obtain ⟨r', hr', rfl⟩ := Finset.mem_image.1 hr
  rw [up_orient]
  exact h p' hp' q' hq' r' hr' (fun e => hpq (by rw [e])) (fun e => hpr (by rw [e])) (fun e => hqr (by rw [e]))

theorem noGon_up {X : Finset Point} (H : ℝ) (gp : GeneralPosition X) {n : ℕ} (hn : 4 ≤ n) (h : ¬HasConvexNGon n X) :
    ¬HasConvexNGon n (X.image (up H)) := fun hc =>
  h (hasConvexNGon_of_image (up_injective H).injOn gp (fun a _ b _ c _ => by rw [up_orient]) hn hc)

theorem down_image (X : Finset Point) (H : ℝ) : (X.image (up H)).image Suk.reflectY = X.image (down H) := by
  classical
  rw [Finset.image_image]
  rfl

section Main

variable {X : Finset Point} {W H : ℝ}

/-- The set for odd `k`. -/
noncomputable def oddSet (X : Finset Point) (H : ℝ) : Finset Point := by
  classical exact X.image (up H) ∪ X.image (down H)

/-- The set for even `k`. -/
noncomputable def evenSet (X : Finset Point) (W H : ℝ) : Finset Point := by
  classical exact X.image (up H) ∪ (X.image (down H) ∪ Finset.univ.image (ax W))

theorem x_up (hx : Set.InjOn (fun p : Point => p 0) X) : Set.InjOn (fun p : Point => p 0) (X.image (up H) : Finset Point) := by
  classical
  intro p hp q hq h
  obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
  obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hq
  rw [hx hp' hq' h]

theorem x_low (hx : Set.InjOn (fun p : Point => p 0) X) (hW : ∀ p ∈ X, p 0 ≤ W) :
    Set.InjOn (fun p : Point => p 0) (X.image (down H) ∪ Finset.univ.image (ax W) : Finset Point) := by
  classical
  intro p hp q hq h
  simp only at h
  rw [Finset.mem_coe, Finset.mem_union] at hp hq
  rcases hp with hp | hp <;> rcases hq with hq | hq
  · obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
    obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hq
    rw [hx hp' hq' h]
  · obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hq
    simp only [down_x, ax_x] at h
    have hi : (0 : ℝ) ≤ ((i : ℕ) : ℝ) := Nat.cast_nonneg _
    linarith [hW p' hp']
  · obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hp
    obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hq
    simp only [down_x, ax_x] at h
    have hi : (0 : ℝ) ≤ ((i : ℕ) : ℝ) := Nat.cast_nonneg _
    linarith [hW q' hq']
  · obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hp
    obtain ⟨i', -, rfl⟩ := Finset.mem_image.1 hq
    simp only [ax_x] at h
    have : ((i : ℕ) : ℝ) = ((i' : ℕ) : ℝ) := by linarith
    rw [Fin.ext (by exact_mod_cast this : (i : ℕ) = (i' : ℕ))]

theorem ax_gp : GeneralPosition (Finset.univ.image (ax W)) := by
  classical
  intro a ha b hb c hc hab hac hbc
  exfalso
  have h3 : ({a, b, c} : Finset Point).card = 3 := Finset.card_eq_three.2 ⟨a, b, c, hab, hac, hbc, rfl⟩
  have hsub : ({a, b, c} : Finset Point) ⊆ Finset.univ.image (ax W) := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl <;> assumption
  have h := (Finset.card_le_card hsub).trans Finset.card_image_le
  rw [h3, Finset.card_univ, Fintype.card_fin] at h
  omega

theorem ax_card : (Finset.univ.image (ax W)).card = 2 := by
  classical
  rw [Finset.card_image_of_injective, Finset.card_univ, Fintype.card_fin]
  intro i j h
  have := congrFun h 0
  simp only [ax_x] at this
  exact Fin.ext (by exact_mod_cast (by linarith : ((i : ℕ) : ℝ) = ((j : ℕ) : ℝ)))

/-- The lower copy with the axis points is in general position: it is the mirror image of the upper copy with the axis points. -/
theorem low_gp (hx : Set.InjOn (fun p : Point => p 0) X) (gp : GeneralPosition X) (hW : ∀ p ∈ X, p 0 ≤ W)
    (hdeep : Deep (X.image (up H)) (X.image (down H) ∪ Finset.univ.image (ax W))) :
    GeneralPosition (X.image (down H) ∪ Finset.univ.image (ax W)) := by
  classical
  have hd' : Deep (X.image (up H)) (Finset.univ.image (ax W)) := Deep.mono hdeep (Finset.Subset.refl _) Finset.subset_union_right
  have hxax : Set.InjOn (fun p : Point => p 0) (Finset.univ.image (ax W) : Finset Point) :=
    (x_low (H := H) hx hW).mono (by exact_mod_cast Finset.subset_union_right)
  have h := reflect_gp (gp_union hd' (x_up hx) hxax (gp_up H gp) ax_gp)
  rw [Finset.image_union, down_image] at h
  have e : (Finset.univ.image (ax W)).image Suk.reflectY = Finset.univ.image (ax W) := by
    rw [Finset.image_image]
    exact Finset.image_congr fun i _ => reflect_ax W i
  rwa [e] at h

/-- The upper and the lower copy are disjoint when the points of the upper one lie above the axis. -/
theorem disj_up_low (hdeep : Deep (X.image (up H)) (X.image (down H) ∪ Finset.univ.image (ax W))) :
    Disjoint (X.image (up H)) (X.image (down H) ∪ Finset.univ.image (ax W)) := by
  classical
  have hpos : ∀ p ∈ X, 0 < p 1 + H := by
    intro p hp
    have h := hdeep.above (ax W 0) (Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_univ _))) (ax W 1)
      (Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_univ _))) (by simp) (up H p) (Finset.mem_image_of_mem _ hp)
    have e : orient (ax W 0) (ax W 1) (up H p) = p 1 + H := by
      simp only [orient, up, ax, Matrix.cons_val_zero, Matrix.cons_val_one]
      norm_num
    rwa [e] at h
  rw [Finset.disjoint_left]
  intro x hxu hxl
  obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hxu
  rcases Finset.mem_union.1 hxl with h | h
  · obtain ⟨q, hq, hqp⟩ := Finset.mem_image.1 h
    have h1 : -(q 1 + H) = p 1 + H := congrFun hqp 1
    linarith [hpos p hp, hpos q hq]
  · obtain ⟨i, -, hi⟩ := Finset.mem_image.1 h
    have h1 : (0 : ℝ) = p 1 + H := congrFun hi 1
    linarith [hpos p hp]

/-- **The set for even `k = 2j` has no convex `2j`-gon.** -/
theorem even_noGon {j : ℕ} (hj : 2 ≤ j) (gp : GeneralPosition X) (hx : Set.InjOn (fun p : Point => p 0) X) (hW : ∀ p ∈ X, p 0 ≤ W)
    (hcap : NoCap j X) (hgon : ¬HasConvexNGon (2 * j) X) (hdeep : Deep (X.image (up H)) (X.image (down H) ∪ Finset.univ.image (ax W))) :
    ¬HasConvexNGon (2 * j) (evenSet X W H) := by
  classical
  set R := X.image (up H) with hR
  set M := X.image (down H) with hM
  set A := Finset.univ.image (ax W) with hA
  have hMR : R.image Suk.reflectY = M := down_image X H
  have hgpR := gp_up H gp
  have hlow := low_gp hx gp hW hdeep
  have hgpM : GeneralPosition M := hlow.mono Finset.subset_union_left
  -- the mirrored split
  have hdeep' : Deep (R ∪ A) M := by
    have hrefl : ∀ p ∈ R ∪ A, Suk.reflectY p ∈ M ∪ A := by
      intro p hp
      rcases Finset.mem_union.1 hp with h | h
      · obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 h
        exact Finset.mem_union_left _ (Finset.mem_image_of_mem _ hq)
      · obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 h
        rw [reflect_ax]
        exact Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_univ _))
    have hreflM : ∀ p ∈ M, Suk.reflectY p ∈ R := by
      intro p hp
      obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hp
      rw [reflect_down]
      exact Finset.mem_image_of_mem _ hq
    constructor
    · intro a ha a' ha' hlt b hb
      have h := hdeep.above _ (hrefl a ha) _ (hrefl a' ha') hlt _ (hreflM b hb)
      rw [reflect_orient] at h
      linarith
    · intro b hb b' hb' hlt a ha
      have h := hdeep.below _ (hreflM b hb) _ (hreflM b' hb') hlt _ (hrefl a ha)
      rw [reflect_orient] at h
      linarith
  have hcapM : ∀ C ⊆ M, Cup C → C.card < j := by
    intro C hC hcup
    have h := card_lt_of_cap (noCap_up H hcap) (C := C.image Suk.reflectY) ?_ (reflect_cap.2 hcup)
    · rwa [Finset.card_image_of_injective _ Suk.reflectY.injective] at h
    · intro x hx'
      obtain ⟨y, hy, rfl⟩ := Finset.mem_image.1 hx'
      obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 (hC hy)
      rw [reflect_down]
      exact Finset.mem_image_of_mem _ hq
  rintro ⟨P, hPS, hcard, hP⟩
  have hPS' : P ⊆ R ∪ (M ∪ A) := hPS
  have hsum : P.card ≤ (P.filter (· ∈ R)).card + (P.filter (· ∈ M)).card + (P.filter (· ∈ A)).card := by
    have hsub : P ⊆ P.filter (· ∈ R) ∪ (P.filter (· ∈ M) ∪ P.filter (· ∈ A)) := by
      intro x hx'
      rcases Finset.mem_union.1 (hPS' hx') with h | h
      · exact Finset.mem_union_left _ (Finset.mem_filter.2 ⟨hx', h⟩)
      · rcases Finset.mem_union.1 h with h | h
        · exact Finset.mem_union_right _ (Finset.mem_union_left _ (Finset.mem_filter.2 ⟨hx', h⟩))
        · exact Finset.mem_union_right _ (Finset.mem_union_right _ (Finset.mem_filter.2 ⟨hx', h⟩))
    have h1 := (Finset.card_le_card hsub).trans (Finset.card_union_le _ _)
    have h2 := Finset.card_union_le (P.filter (· ∈ M)) (P.filter (· ∈ A))
    omega
  have hA2 : (P.filter (· ∈ A)).card ≤ 2 := by
    have : P.filter (· ∈ A) ⊆ A := fun x hx' => (Finset.mem_filter.1 hx').2
    exact (Finset.card_le_card this).trans (by rw [hA, ax_card])
  have hRsub : P.filter (· ∈ R) ⊆ R := fun x hx' => (Finset.mem_filter.1 hx').2
  have hMsub : P.filter (· ∈ M) ⊆ M := fun x hx' => (Finset.mem_filter.1 hx').2
  -- a part is a cap or a cup as soon as another part is met
  have capR : ∀ b ∈ P, b ∈ M ∪ A → (P.filter (· ∈ R)).card < j := fun b hb hbB =>
    card_lt_of_cap (noCap_up H hcap) hRsub (cap_of_convex hdeep hP hgpR hb hbB)
  have cupM : ∀ a ∈ P, a ∈ R ∪ A → (P.filter (· ∈ M)).card < j := fun a ha haA =>
    hcapM _ hMsub (cup_of_convex hdeep' hP hgpM ha haA)
  by_cases hRe : P.filter (· ∈ R) = ∅
  · by_cases hMe : P.filter (· ∈ M) = ∅
    · rw [hRe, hMe, Finset.card_empty] at hsum
      omega
    · by_cases hAe : P.filter (· ∈ A) = ∅
      · -- inside the lower copy
        have hPM : P ⊆ M := by
          intro x hx'
          rcases Finset.mem_union.1 (hPS' hx') with h | h
          · exact absurd (Finset.mem_filter.2 ⟨hx', h⟩) (by rw [hRe]; exact Finset.notMem_empty x)
          · rcases Finset.mem_union.1 h with h | h
            · exact h
            · exact absurd (Finset.mem_filter.2 ⟨hx', h⟩) (by rw [hAe]; exact Finset.notMem_empty x)
        refine noGon_up H gp (by omega) hgon (Suk.hasConvexNGon_of_reflectY ?_)
        rw [hMR]
        exact ⟨P, hPM, hcard, hP⟩
      · obtain ⟨a, ha⟩ := Finset.nonempty_iff_ne_empty.2 hAe
        rw [Finset.mem_filter] at ha
        have := cupM a ha.1 (Finset.mem_union_right _ ha.2)
        rw [hRe, Finset.card_empty] at hsum
        omega
  · obtain ⟨r, hr⟩ := Finset.nonempty_iff_ne_empty.2 hRe
    rw [Finset.mem_filter] at hr
    by_cases hMe : P.filter (· ∈ M) = ∅
    · by_cases hAe : P.filter (· ∈ A) = ∅
      · have hPR : P ⊆ R := by
          intro x hx'
          rcases Finset.mem_union.1 (hPS' hx') with h | h
          · exact h
          · rcases Finset.mem_union.1 h with h | h
            · exact absurd (Finset.mem_filter.2 ⟨hx', h⟩) (by rw [hMe]; exact Finset.notMem_empty x)
            · exact absurd (Finset.mem_filter.2 ⟨hx', h⟩) (by rw [hAe]; exact Finset.notMem_empty x)
        exact noGon_up H gp (by omega) hgon ⟨P, hPR, hcard, hP⟩
      · obtain ⟨a, ha⟩ := Finset.nonempty_iff_ne_empty.2 hAe
        rw [Finset.mem_filter] at ha
        have := capR a ha.1 (Finset.mem_union_right _ ha.2)
        rw [hMe, Finset.card_empty] at hsum
        omega
    · obtain ⟨s, hs⟩ := Finset.nonempty_iff_ne_empty.2 hMe
      rw [Finset.mem_filter] at hs
      have h1 := capR s hs.1 (Finset.mem_union_left _ hs.2)
      have h2 := cupM r hr.1 (Finset.mem_union_left _ hr.2)
      -- at most one axis point
      have h3 : (P.filter (· ∈ A)).card ≤ 1 := by
        by_contra hgt
        have hAP : ∀ i, ax W i ∈ P := by
          have heq : P.filter (· ∈ A) = A := Finset.eq_of_subset_of_card_le (fun x hx' => (Finset.mem_filter.1 hx').2)
            (by have hA' : A.card = 2 := ax_card; omega)
          intro i
          have : ax W i ∈ P.filter (· ∈ A) := by rw [heq]; exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
          exact (Finset.mem_filter.1 this).1
        obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hs.2
        have hcup := cup_of_convex hdeep hP hlow hr.1 hr.2
        have hmem : ∀ x ∈ P, x ∈ M ∪ A → x ∈ P.filter (· ∈ M ∪ A) := fun x hx' hxM => Finset.mem_filter.2 ⟨hx', hxM⟩
        have hax : ∀ i, ax W i ∈ M ∪ A := fun i => Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_univ _))
        have h := hcup _ (hmem _ hs.1 (Finset.mem_union_left _ hs.2)) _ (hmem _ (hAP 0) (hax 0)) _ (hmem _ (hAP 1) (hax 1))
          (by simp only [down_x, ax_x]; have := hW q hq; norm_num; linarith) (by simp)
        have hpos : 0 < q 1 + H := by
          have hh := hdeep.above (ax W 0) (hax 0) (ax W 1) (hax 1) (by simp) (up H q) (Finset.mem_image_of_mem _ hq)
          have e : orient (ax W 0) (ax W 1) (up H q) = q 1 + H := by
            simp only [orient, up, ax, Matrix.cons_val_zero, Matrix.cons_val_one]
            norm_num
          rwa [e] at hh
        have e : orient (down H q) (ax W 0) (ax W 1) = -(q 1 + H) := by
          simp only [orient, down, ax, Matrix.cons_val_zero, Matrix.cons_val_one]
          norm_num
          ring
        rw [e] at h
        linarith
      omega

/-- **The set for odd `k = 2j - 1` has no convex `(2j-1)`-gon.** -/
theorem odd_noGon {j : ℕ} (hj : 2 ≤ j) (gp : GeneralPosition X) (hcap : NoCap j X) (hgon : j = 2 ∨ ¬HasConvexNGon (2 * j - 1) X)
    (hdeep : Deep (X.image (up H)) (X.image (down H) ∪ Finset.univ.image (ax W))) (hj2 : j = 2 → X.card ≤ 1) :
    ¬HasConvexNGon (2 * j - 1) (oddSet X H) := by
  classical
  set R := X.image (up H) with hR
  set M := X.image (down H) with hM
  have hMR : R.image Suk.reflectY = M := down_image X H
  have hgpR := gp_up H gp
  have hgpM : GeneralPosition M := by rw [← hMR]; exact reflect_gp hgpR
  have hd : Deep R M := Deep.mono hdeep (Finset.Subset.refl _) Finset.subset_union_left
  rintro ⟨P, hPS, hcard, hP⟩
  have hPS' : P ⊆ R ∪ M := hPS
  have hRsub : P.filter (· ∈ R) ⊆ R := fun x hx' => (Finset.mem_filter.1 hx').2
  have hMsub : P.filter (· ∈ M) ⊆ M := fun x hx' => (Finset.mem_filter.1 hx').2
  have hsum : P.card ≤ (P.filter (· ∈ R)).card + (P.filter (· ∈ M)).card := by
    have hsub : P ⊆ P.filter (· ∈ R) ∪ P.filter (· ∈ M) := by
      intro x hx'
      rcases Finset.mem_union.1 (hPS' hx') with h | h
      · exact Finset.mem_union_left _ (Finset.mem_filter.2 ⟨hx', h⟩)
      · exact Finset.mem_union_right _ (Finset.mem_filter.2 ⟨hx', h⟩)
    exact (Finset.card_le_card hsub).trans (Finset.card_union_le _ _)
  rcases eq_or_ne j 2 with h2 | h2
  · -- at most one point in each copy
    have h1 := hj2 h2
    have hRc : (P.filter (· ∈ R)).card ≤ 1 := (Finset.card_le_card hRsub).trans (Finset.card_image_le.trans h1)
    have hMc : (P.filter (· ∈ M)).card ≤ 1 := (Finset.card_le_card hMsub).trans (Finset.card_image_le.trans h1)
    subst h2
    omega
  · have hgon' : ¬HasConvexNGon (2 * j - 1) X := hgon.resolve_left h2
    by_cases hRe : P.filter (· ∈ R) = ∅
    · have hPM : P ⊆ M := by
        intro x hx'
        rcases Finset.mem_union.1 (hPS' hx') with h | h
        · exact absurd (Finset.mem_filter.2 ⟨hx', h⟩) (by rw [hRe]; exact Finset.notMem_empty x)
        · exact h
      refine noGon_up H gp (by omega) hgon' (Suk.hasConvexNGon_of_reflectY ?_)
      rw [hMR]
      exact ⟨P, hPM, hcard, hP⟩
    · by_cases hMe : P.filter (· ∈ M) = ∅
      · have hPR : P ⊆ R := by
          intro x hx'
          rcases Finset.mem_union.1 (hPS' hx') with h | h
          · exact h
          · exact absurd (Finset.mem_filter.2 ⟨hx', h⟩) (by rw [hMe]; exact Finset.notMem_empty x)
        exact noGon_up H gp (by omega) hgon' ⟨P, hPR, hcard, hP⟩
      · obtain ⟨r, hr⟩ := Finset.nonempty_iff_ne_empty.2 hRe
        obtain ⟨s, hs⟩ := Finset.nonempty_iff_ne_empty.2 hMe
        rw [Finset.mem_filter] at hr hs
        have h1 := card_lt_of_cap (noCap_up H hcap) hRsub (cap_of_convex hd hP hgpR hs.1 hs.2)
        have hcup := cup_of_convex hd hP hgpM hr.1 hr.2
        have h3 := card_lt_of_cap (noCap_up H hcap) (C := (P.filter (· ∈ M)).image Suk.reflectY) (by
          intro x hx'
          obtain ⟨y, hy, rfl⟩ := Finset.mem_image.1 hx'
          obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 (hMsub hy)
          rw [reflect_down]
          exact Finset.mem_image_of_mem _ hq) (reflect_cap.2 hcup)
        rw [Finset.card_image_of_injective _ Suk.reflectY.injective] at h3
        omega

end Main

end MirrorGen
