import SymAll.ReductionThreeClasses
import ErdosSzekeres.OrientationConvexity
import ErdosSzekeres.Suk.OrientationClique
import ErdosSzekeres.Suk.Reflection
import Mathlib.Data.Prod.Lex
import Mathlib.Order.Lattice

/-!
# Splits in the standard frame (RESULTS row C9, record `ES7SPLIT`)

Points with the `x`-order; caps and cups; `B` deep below `A`.
-/

namespace Split

open ErdosSzekeres

/-! ## Orientation signs decide convex position -/

theorem sign_pos_iff {x y : ℝ} (h : SignType.sign x = SignType.sign y) : 0 < x ↔ 0 < y := by
  rw [← sign_eq_one_iff, ← sign_eq_one_iff, h]

/-- A convex polygon of the image of a set under an injective map that keeps all orientation signs comes from one of the set. -/
theorem hasConvexNGon_of_image {S : Finset Point} {f : Point → Point} (hinj : Set.InjOn f S) (hgp : GeneralPosition S)
    (hor : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, SignType.sign (orient (f a) (f b) (f c)) = SignType.sign (orient a b c)) {n : ℕ} (hn : 4 ≤ n)
    (h : HasConvexNGon n (S.image f)) : HasConvexNGon n S := by
  classical
  obtain ⟨T, hT, hcard, hconv⟩ := h
  set U := S.filter (fun p => f p ∈ T) with hU
  have hUS : U ⊆ S := Finset.filter_subset _ _
  have himg : U.image f = T := by
    ext y
    constructor
    · intro hy
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hy
      exact (Finset.mem_filter.1 hx).2
    · intro hy
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 (hT hy)
      exact Finset.mem_image_of_mem f (Finset.mem_filter.2 ⟨hx, hy⟩)
  have hUcard : U.card = n := by
    rw [← hcard, ← himg, Finset.card_image_of_injOn (hinj.mono (by exact_mod_cast hUS))]
  refine ⟨U, hUS, hUcard, ?_⟩
  apply Suk.convexPosition_of_four_subsets (by omega)
  intro t ht ht4
  obtain ⟨a, t', hat', rfl, ht3⟩ := Finset.card_eq_succ.1 ht4
  obtain ⟨b, c, d, hbc, hbd, hcd, rfl⟩ := Finset.card_eq_three.1 ht3
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hat'
  obtain ⟨hab, hac, had⟩ := hat'
  have mem : ∀ x ∈ ({a, b, c, d} : Finset Point), x ∈ S := fun x hx => hUS (ht hx)
  have ha : a ∈ S := mem a (by simp)
  have hb : b ∈ S := mem b (by simp)
  have hc : c ∈ S := mem c (by simp)
  have hd : d ∈ S := mem d (by simp)
  have hne := (generalPosition_iff_orient_ne_zero S).1 hgp
  have hne' : ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, x ≠ y → x ≠ z → y ≠ z → orient (f x) (f y) (f z) ≠ 0 := by
    intro x hx y hy z hz hxy hxz hyz h0
    have := hor x hx y hy z hz
    rw [h0, sign_zero, eq_comm, sign_eq_zero_iff] at this
    exact hne x hx y hy z hz hxy hxz hyz this
  have hconv4 : ConvexPosition ({f a, f b, f c, f d} : Finset Point) := by
    refine hconv.mono ?_
    rw [← himg]
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · exact Finset.mem_image_of_mem f (ht (by simp))
    · exact Finset.mem_image_of_mem f (ht (by simp))
    · exact Finset.mem_image_of_mem f (ht (by simp))
    · exact Finset.mem_image_of_mem f (ht (by simp))
  rw [convexPosition_four_iff_signs (f a) (f b) (f c) (f d) (hne' a ha b hb c hc hab hac hbc) (hne' a ha b hb d hd hab had hbd)
    (hne' a ha c hc d hd hac had hcd) (hne' b hb c hc d hd hbc hbd hcd)] at hconv4
  rw [convexPosition_four_iff_signs a b c d (hne a ha b hb c hc hab hac hbc) (hne a ha b hb d hd hab had hbd)
    (hne a ha c hc d hd hac had hcd) (hne b hb c hc d hd hbc hbd hcd)]
  simpa only [sign_pos_iff (hor a ha b hb c hc), sign_pos_iff (hor a ha b hb d hd), sign_pos_iff (hor a ha c hc d hd),
    sign_pos_iff (hor b hb c hc d hd)] using hconv4

/-! ## Caps and cups -/

/-- Every middle point of three points in `x`-order lies above the chord. -/
def Cap (X : Finset Point) : Prop := ∀ p ∈ X, ∀ q ∈ X, ∀ r ∈ X, p 0 < q 0 → q 0 < r 0 → orient p q r < 0

/-- Every middle point of three points in `x`-order lies below the chord. -/
def Cup (X : Finset Point) : Prop := ∀ p ∈ X, ∀ q ∈ X, ∀ r ∈ X, p 0 < q 0 → q 0 < r 0 → 0 < orient p q r

theorem Cap.mono {X Y : Finset Point} (h : Cap Y) (hXY : X ⊆ Y) : Cap X :=
  fun p hp q hq r hr => h p (hXY hp) q (hXY hq) r (hXY hr)

theorem Cup.mono {X Y : Finset Point} (h : Cup Y) (hXY : X ⊆ Y) : Cup X :=
  fun p hp q hq r hr => h p (hXY hp) q (hXY hq) r (hXY hr)

/-- `B` below every line of two points of `A`, `A` above every line of two points of `B`. -/
structure Deep (A B : Finset Point) : Prop where
  below : ∀ a ∈ A, ∀ a' ∈ A, a 0 < a' 0 → ∀ b ∈ B, orient a a' b < 0
  above : ∀ b ∈ B, ∀ b' ∈ B, b 0 < b' 0 → ∀ a ∈ A, 0 < orient b b' a

theorem orient_rot (a b c : Point) : orient b c a = orient a b c := by simp only [orient]; ring
theorem orient_rev (a b c : Point) : orient c b a = -orient a b c := by simp only [orient]; ring

/-- The order of the polygon of a cap above and a cup below: the cup from left to right, then the cap from right to left. -/
noncomputable def key (D : Finset Point) (p : Point) : ℕ ×ₗ ℝ := by
  classical exact if p ∈ D then toLex (0, p 0) else toLex (1, -p 0)

/-- **Lemma 3.** A cap of the upper part and a cup of the lower part together are in convex position. -/
theorem convex_of_cap_cup {A B C D : Finset Point} (hAB : Disjoint A B) (hxA : Set.InjOn (fun p : Point => p 0) A)
    (hxB : Set.InjOn (fun p : Point => p 0) B) (hdeep : Deep A B) (hC : C ⊆ A) (hD : D ⊆ B) (hcap : Cap C) (hcup : Cup D)
    (h4 : 4 ≤ C.card + D.card) : HasConvexNGon (C.card + D.card) (A ∪ B) := by
  classical
  have hdisj : Disjoint D C := (hAB.mono hC hD).symm
  set ι := {p : Point // p ∈ D ∪ C} with hι
  have hmemC : ∀ p : ι, (p : Point) ∉ D → (p : Point) ∈ C := fun p hp => by
    rcases Finset.mem_union.1 p.2 with h | h
    · exact absurd h hp
    · exact h
  have hkey : Function.Injective fun p : ι => key D p := by
    intro p q hpq
    simp only [key] at hpq
    by_cases hp : (p : Point) ∈ D <;> by_cases hq : (q : Point) ∈ D
    · rw [if_pos hp, if_pos hq] at hpq
      exact Subtype.ext (hxB (hD hp) (hD hq) (Prod.ext_iff.1 (toLex.injective hpq)).2)
    · rw [if_pos hp, if_neg hq] at hpq
      exact absurd (Prod.ext_iff.1 (toLex.injective hpq)).1 (by norm_num)
    · rw [if_neg hp, if_pos hq] at hpq
      exact absurd (Prod.ext_iff.1 (toLex.injective hpq)).1 (by norm_num)
    · rw [if_neg hp, if_neg hq] at hpq
      exact Subtype.ext (hxA (hC (hmemC p hp)) (hC (hmemC q hq)) (neg_injective (Prod.ext_iff.1 (toLex.injective hpq)).2))
  letI : LinearOrder ι := LinearOrder.lift' (fun p : ι => key D p) hkey
  have ltDD : ∀ p q : ι, (p : Point) ∈ D → (q : Point) ∈ D → key D p < key D q → (p : Point) 0 < (q : Point) 0 := by
    intro p q hp hq h
    simp only [key, if_pos hp, if_pos hq, Prod.Lex.toLex_lt_toLex] at h
    rcases h with h | h
    · exact absurd h (lt_irrefl _)
    · exact h.2
  have ltCC : ∀ p q : ι, (p : Point) ∉ D → (q : Point) ∉ D → key D p < key D q → (q : Point) 0 < (p : Point) 0 := by
    intro p q hp hq h
    simp only [key, if_neg hp, if_neg hq, Prod.Lex.toLex_lt_toLex] at h
    rcases h with h | h
    · exact absurd h (lt_irrefl _)
    · linarith [h.2]
  have ltCD : ∀ p q : ι, (p : Point) ∉ D → (q : Point) ∈ D → ¬key D p < key D q := by
    intro p q hp hq h
    simp only [key, if_neg hp, if_pos hq, Prod.Lex.toLex_lt_toLex] at h
    rcases h with h | h
    · exact absurd h (by norm_num)
    · exact absurd h.1 (by norm_num)
  refine ⟨Finset.univ.image (fun p : ι => (p : Point)), ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨p, -, rfl⟩ := Finset.mem_image.1 hx
    rcases Finset.mem_union.1 p.2 with h | h
    · exact Finset.mem_union_right _ (hD h)
    · exact Finset.mem_union_left _ (hC h)
  · rw [Finset.card_image_of_injective _ Subtype.val_injective, Finset.card_univ, Fintype.card_coe, Finset.card_union_of_disjoint hdisj, add_comm]
  · apply Suk.convexPosition_of_positive_triples (fun p : ι => (p : Point)) Subtype.val_injective Finset.univ
      (by rw [Finset.card_univ, Fintype.card_coe, Finset.card_union_of_disjoint hdisj]; omega)
    intro p _ q _ r _ hpq' hqr'
    have hpq : key D p < key D q := hpq'
    have hqr : key D q < key D r := hqr'
    by_cases hr : (r : Point) ∈ D
    · have hq : (q : Point) ∈ D := by_contra fun h => ltCD q r h hr hqr
      have hp : (p : Point) ∈ D := by_contra fun h => ltCD p q h hq hpq
      exact hcup p hp q hq r hr (ltDD p q hp hq hpq) (ltDD q r hq hr hqr)
    · have hrC := hmemC r hr
      by_cases hq : (q : Point) ∈ D
      · have hp : (p : Point) ∈ D := by_contra fun h => ltCD p q h hq hpq
        exact hdeep.above p (hD hp) q (hD hq) (ltDD p q hp hq hpq) r (hC hrC)
      · have hqC := hmemC q hq
        by_cases hp : (p : Point) ∈ D
        · have h := hdeep.below r (hC hrC) q (hC hqC) (ltCC q r hq hr hqr) p (hD hp)
          have e : orient (p : Point) q r = -orient (r : Point) q p := by simp only [orient]; ring
          rw [e]; linarith
        · have hpC := hmemC p hp
          have h := hcap r hrC q hqC p hpC (ltCC q r hq hr hqr) (ltCC p q hp hq hpq)
          rw [orient_rev (r : Point) q p]; linarith

/-! ## Baek's bound and small parts -/

theorem positive_cup {X : Finset Point} (hx : Set.InjOn (fun p : Point => p 0) X) (hcup : Cup X) (h4 : 4 ≤ X.card) : ConvexPosition X := by
  classical
  set ι := {p : Point // p ∈ X}
  have hinj : Function.Injective fun p : ι => (p : Point) 0 := fun p q h => Subtype.ext (hx p.2 q.2 h)
  letI : LinearOrder ι := LinearOrder.lift' (fun p : ι => (p : Point) 0) hinj
  have h := Suk.convexPosition_of_positive_triples (fun p : ι => (p : Point)) Subtype.val_injective Finset.univ
    (by rw [Finset.card_univ, Fintype.card_coe]; exact h4)
    (fun p _ q _ r _ hpq hqr => hcup p p.2 q q.2 r r.2 hpq hqr)
  have e : Finset.univ.image (fun p : ι => (p : Point)) = X := by
    ext x
    simp [ι]
  rwa [e] at h

theorem reflect_orient (a b c : Point) : orient (Suk.reflectY a) (Suk.reflectY b) (Suk.reflectY c) = -orient a b c := by
  simp only [orient]
  change (b 0 - a 0) * (-c 1 - -a 1) - (-b 1 - -a 1) * (c 0 - a 0) = -((b 0 - a 0) * (c 1 - a 1) - (b 1 - a 1) * (c 0 - a 0))
  ring

theorem reflect_x (a : Point) : (Suk.reflectY a) 0 = a 0 := rfl

theorem reflect_injOn {X : Finset Point} (hx : Set.InjOn (fun p : Point => p 0) X) :
    Set.InjOn (fun p : Point => p 0) (X.image Suk.reflectY : Finset Point) := by
  intro p hp q hq h
  rw [Finset.mem_coe, Finset.mem_image] at hp hq
  obtain ⟨p', hp', rfl⟩ := hp
  obtain ⟨q', hq', rfl⟩ := hq
  simp only [reflect_x] at h
  rw [hx hp' hq' h]

theorem reflect_cup {X : Finset Point} : Cup (X.image Suk.reflectY) ↔ Cap X := by
  constructor
  · intro h p hp q hq r hr hpq hqr
    have := h _ (Finset.mem_image_of_mem _ hp) _ (Finset.mem_image_of_mem _ hq) _ (Finset.mem_image_of_mem _ hr) hpq hqr
    rw [reflect_orient] at this
    linarith
  · intro h p hp q hq r hr hpq hqr
    obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
    obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hq
    obtain ⟨r', hr', rfl⟩ := Finset.mem_image.1 hr
    rw [reflect_orient]
    have := h p' hp' q' hq' r' hr' hpq hqr
    linarith

theorem reflect_cap {X : Finset Point} : Cap (X.image Suk.reflectY) ↔ Cup X := by
  constructor
  · intro h p hp q hq r hr hpq hqr
    have := h _ (Finset.mem_image_of_mem _ hp) _ (Finset.mem_image_of_mem _ hq) _ (Finset.mem_image_of_mem _ hr) hpq hqr
    rw [reflect_orient] at this
    linarith
  · intro h p hp q hq r hr hpq hqr
    obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
    obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hq
    obtain ⟨r', hr', rfl⟩ := Finset.mem_image.1 hr
    rw [reflect_orient]
    have := h p' hp' q' hq' r' hr' hpq hqr
    linarith

theorem reflect_gp {X : Finset Point} (hgp : GeneralPosition X) : GeneralPosition (X.image Suk.reflectY) := by
  rw [generalPosition_iff_orient_ne_zero] at hgp ⊢
  intro p hp q hq r hr hpq hpr hqr
  obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
  obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hq
  obtain ⟨r', hr', rfl⟩ := Finset.mem_image.1 hr
  rw [reflect_orient, neg_ne_zero]
  exact hgp p' hp' q' hq' r' hr' (fun h => hpq (by rw [h])) (fun h => hpr (by rw [h])) (fun h => hqr (by rw [h]))

theorem cap_convex {X : Finset Point} (hx : Set.InjOn (fun p : Point => p 0) X) (hcap : Cap X) {n : ℕ} (hn : 4 ≤ n) (hX : n ≤ X.card) :
    HasConvexNGon n X := by
  classical
  apply Suk.hasConvexNGon_of_reflectY
  have hc : (X.image Suk.reflectY).card = X.card := Finset.card_image_of_injective _ Suk.reflectY.injective
  exact (positive_cup (reflect_injOn hx) (reflect_cup.2 hcap) (by rw [hc]; omega)).hasConvexNGon (by rw [hc]; exact hX)

theorem cup_convex {X : Finset Point} (hx : Set.InjOn (fun p : Point => p 0) X) (hcup : Cup X) {n : ℕ} (hn : 4 ≤ n) (hX : n ≤ X.card) :
    HasConvexNGon n X := (positive_cup hx hcup (by omega)).hasConvexNGon hX

/-- No three points form a cup: the set is a cap. -/
theorem cap_of_no_cup {X : Finset Point} (hgp : GeneralPosition X) (h : ∀ C ⊆ X, C.card = 3 → ¬Cup C) : Cap X := by
  classical
  intro p hp q hq r hr hpq hqr
  have hpq' : p ≠ q := fun e => by rw [e] at hpq; exact lt_irrefl _ hpq
  have hqr' : q ≠ r := fun e => by rw [e] at hqr; exact lt_irrefl _ hqr
  have hpr' : p ≠ r := fun e => by rw [e] at hpq; exact lt_irrefl _ (hpq.trans hqr)
  have hne := (generalPosition_iff_orient_ne_zero X).1 hgp p hp q hq r hr hpq' hpr' hqr'
  by_contra hge
  rw [not_lt] at hge
  have hpos := lt_of_le_of_ne hge hne.symm
  refine h {p, q, r} ?_ (Finset.card_eq_three.2 ⟨p, q, r, hpq', hpr', hqr', rfl⟩) ?_
  · intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl <;> assumption
  · intro a ha b hb c hc hab hbc
    simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb hc
    rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;> rcases hc with rfl | rfl | rfl <;>
      first | exact hpos | (exfalso; linarith)

/-- **Baek's bound for `n = 7`:** no 4-cap and no convex 7-gon, at most 16 points. -/
theorem card_le_16 {X : Finset Point} (hx : Set.InjOn (fun p : Point => p 0) X) (hgp : GeneralPosition X)
    (hcap : ∀ C ⊆ X, C.card = 4 → ¬Cap C) (h7 : ¬HasConvexNGon 7 X) : X.card ≤ 16 := by
  classical
  apply MirrorOdd.capacity16 (MirrorOdd.cfg X hx hgp)
  · rintro ⟨f, hf, hneg⟩
    have hm : ∀ i, MirrorOdd.sortPt X hx i ∈ X := MirrorOdd.sortPt_mem X hx
    have hmono := MirrorOdd.sortPt_strictMono X hx
    have hinj := MirrorOdd.sortPt_injective X hx
    refine hcap (Finset.univ.image fun i : Fin 4 => MirrorOdd.sortPt X hx (f i)) ?_ ?_ ?_
    · intro p hp
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hp
      exact hm _
    · have hi : Function.Injective fun i : Fin 4 => MirrorOdd.sortPt X hx (f i) := hinj.comp hf.injective
      rw [Finset.card_image_of_injective _ hi, Finset.card_univ, Fintype.card_fin]
    · intro p hp q hq r hr hpq hqr
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hp
      obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hq
      obtain ⟨l, -, rfl⟩ := Finset.mem_image.1 hr
      have hij : i < j := by
        by_contra hge
        rw [not_lt] at hge
        exact absurd hpq (not_lt.2 (hmono.monotone (hf.monotone hge)))
      have hjl : j < l := by
        by_contra hge
        rw [not_lt] at hge
        exact absurd hqr (not_lt.2 (hmono.monotone (hf.monotone hge)))
      exact hneg i j l hij hjl
  · intro h
    refine h7 (h.mono ?_)
    intro p hp
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hp
    exact MirrorOdd.sortPt_mem X hx i

end Split
