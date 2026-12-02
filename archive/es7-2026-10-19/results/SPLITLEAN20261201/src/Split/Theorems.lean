import Split.Main
import Mathlib.Order.Filter.AtTopBot.Finite

/-!
# RESULTS row C9: the split theorem and the equivalence with `N(7,5,7) ≥ 27`
-/

namespace Split

open ErdosSzekeres

theorem sign_neg_iff {x y : ℝ} (h : SignType.sign x = SignType.sign y) : x < 0 ↔ y < 0 := by
  rw [← sign_eq_neg_one_iff, ← sign_eq_neg_one_iff, h]

theorem orient_ne_iff {x y : ℝ} (h : SignType.sign x = SignType.sign y) : x ≠ 0 ↔ y ≠ 0 := by
  have h1 := sign_eq_zero_iff (a := x)
  have h2 := sign_eq_zero_iff (a := y)
  rw [h] at h1
  rw [not_iff_not, ← h1, h2]

/-- What a split looks like in the standard frame. -/
theorem split_frame {z : Far} {S A B : Finset Point} (gp : GeneralPosition S) (h7 : ¬HasConvexNGon 7 S) (hz : z.Outside S)
    (h : ZSplit z S A B) (hA : A.Nonempty) (hB : B.Nonempty) :
    ∃ f : Point → Point, Set.InjOn f S ∧
      (∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, SignType.sign (orient (f a) (f b) (f c)) = SignType.sign (orient a b c)) ∧
      (∀ p ∈ S, ∀ q ∈ S, f p 0 < f q 0 ↔ z.orientH p q < 0) ∧
      Disjoint (A.image f) (B.image f) ∧ Set.InjOn (fun p : Point => p 0) (A.image f : Finset Point) ∧
      Set.InjOn (fun p : Point => p 0) (B.image f : Finset Point) ∧ GeneralPosition (A.image f) ∧ GeneralPosition (B.image f) ∧
      Deep (A.image f) (B.image f) ∧ ¬HasConvexNGon 7 (A.image f ∪ B.image f) := by
  classical
  have hAS : A ⊆ S := by rw [← h.union]; exact Finset.subset_union_left
  have hBS : B ⊆ S := by rw [← h.union]; exact Finset.subset_union_right
  obtain ⟨f, hinj, hor, hx⟩ := exists_frame hz
  have hlt : ∀ p ∈ S, ∀ q ∈ S, f p 0 < f q 0 ↔ z.orientH p q < 0 := by
    intro p hp q hq
    rw [← sub_pos, ← sign_eq_one_iff, hx p hp q hq, ← sign_eq_neg_one_iff, neg_eq_iff_eq_neg]
  have hgpS := (generalPosition_iff_orient_ne_zero S).1 gp
  have hgpim : ∀ T ⊆ S, GeneralPosition (T.image f) := by
    intro T hT
    rw [generalPosition_iff_orient_ne_zero]
    intro p hp q hq r hr hpq hpr hqr
    obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
    obtain ⟨q', hq', rfl⟩ := Finset.mem_image.1 hq
    obtain ⟨r', hr', rfl⟩ := Finset.mem_image.1 hr
    rw [orient_ne_iff (hor p' (hT hp') q' (hT hq') r' (hT hr'))]
    exact hgpS p' (hT hp') q' (hT hq') r' (hT hr') (fun e => hpq (by rw [e])) (fun e => hpr (by rw [e])) (fun e => hqr (by rw [e]))
  have hzero : ∀ p ∈ S, ∀ q ∈ S, f p 0 = f q 0 → z.orientH p q = 0 := by
    intro p hp q hq he
    have := hx p hp q hq
    rw [he, sub_self, sign_zero, eq_comm] at this
    have h0 : SignType.sign (z.orientH p q) = 0 := by
      revert this
      generalize SignType.sign (z.orientH p q) = s
      revert s
      decide
    exact sign_eq_zero_iff.1 h0
  refine ⟨f, hinj, hor, hlt, ?_, ?_, ?_, hgpim A hAS, hgpim B hBS, ⟨?_, ?_⟩, ?_⟩
  · rw [Finset.disjoint_left]
    intro x hxA hxB
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hxA
    obtain ⟨b, hb, hab⟩ := Finset.mem_image.1 hxB
    have := hinj (hBS hb) (hAS ha) hab
    subst this
    exact Finset.disjoint_left.1 h.disj ha hb
  · intro x hxA y hyA hxy
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hxA
    obtain ⟨a', ha', rfl⟩ := Finset.mem_image.1 hyA
    by_contra hne
    obtain ⟨b, hb⟩ := hB
    have h0 := hzero a (hAS ha) a' (hAS ha') hxy
    have := h.s1 a ha a' ha' (fun e => hne (by rw [e])) b hb
    rw [h0, mul_zero] at this
    exact lt_irrefl _ this
  · intro x hxB y hyB hxy
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.1 hxB
    obtain ⟨b', hb', rfl⟩ := Finset.mem_image.1 hyB
    by_contra hne
    obtain ⟨a, ha⟩ := hA
    have h0 := hzero b (hBS hb) b' (hBS hb') hxy
    have := h.s2 b hb b' hb' (fun e => hne (by rw [e])) a ha
    rw [h0, mul_zero] at this
    exact lt_irrefl _ this
  · intro x hxA y hyA hxy w hwB
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hxA
    obtain ⟨a', ha', rfl⟩ := Finset.mem_image.1 hyA
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.1 hwB
    have hneg := (hlt a (hAS ha) a' (hAS ha')).1 hxy
    have hne : a ≠ a' := fun e => by rw [e] at hxy; exact lt_irrefl _ hxy
    have := h.s1 a ha a' ha' hne b hb
    rw [sign_neg_iff (hor a (hAS ha) a' (hAS ha') b (hBS hb))]
    nlinarith
  · intro x hxB y hyB hxy w hwA
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.1 hxB
    obtain ⟨b', hb', rfl⟩ := Finset.mem_image.1 hyB
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hwA
    have hneg := (hlt b (hBS hb) b' (hBS hb')).1 hxy
    have hne : b ≠ b' := fun e => by rw [e] at hxy; exact lt_irrefl _ hxy
    have := h.s2 b hb b' hb' hne a ha
    rw [sign_pos_iff (hor b (hBS hb) b' (hBS hb') a (hAS ha))]
    nlinarith
  · intro hc
    rw [← Finset.image_union, h.union] at hc
    exact h7 (hasConvexNGon_of_image hinj gp hor (by norm_num) hc)

section Transfer

variable {z : Far} {S : Finset Point} {f : Point → Point}

theorem zcap_of_cap (hor : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, SignType.sign (orient (f a) (f b) (f c)) = SignType.sign (orient a b c))
    (hlt : ∀ p ∈ S, ∀ q ∈ S, f p 0 < f q 0 ↔ z.orientH p q < 0) {X : Finset Point} (hX : X ⊆ S) : Cap (X.image f) ↔ ZCap z X := by
  classical
  constructor
  · intro h p hp q hq r hr hpq hqr
    have h1 := (hlt p (hX hp) q (hX hq)).2 hpq
    have h2 := (hlt q (hX hq) r (hX hr)).2 hqr
    have h3 := (hlt p (hX hp) r (hX hr)).1 (h1.trans h2)
    have h4 := h (f p) (Finset.mem_image_of_mem f hp) (f q) (Finset.mem_image_of_mem f hq) (f r) (Finset.mem_image_of_mem f hr) h1 h2
    rw [sign_neg_iff (hor p (hX hp) q (hX hq) r (hX hr))] at h4
    have e : orient p r q = -orient p q r := by simp only [orient]; ring
    rw [e]
    nlinarith
  · intro h x hx y hy w hw hxy hyw
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hx
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hy
    obtain ⟨r, hr, rfl⟩ := Finset.mem_image.1 hw
    have h1 := (hlt p (hX hp) q (hX hq)).1 hxy
    have h2 := (hlt q (hX hq) r (hX hr)).1 hyw
    have h3 := (hlt p (hX hp) r (hX hr)).1 (hxy.trans hyw)
    have h4 := h p hp q hq r hr h1 h2
    rw [sign_neg_iff (hor p (hX hp) q (hX hq) r (hX hr))]
    have e : orient p r q = -orient p q r := by simp only [orient]; ring
    rw [e] at h4
    nlinarith

theorem zcup_of_cup (hor : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, SignType.sign (orient (f a) (f b) (f c)) = SignType.sign (orient a b c))
    (hlt : ∀ p ∈ S, ∀ q ∈ S, f p 0 < f q 0 ↔ z.orientH p q < 0) {X : Finset Point} (hX : X ⊆ S) : Cup (X.image f) ↔ ZCup z X := by
  classical
  constructor
  · intro h p hp q hq r hr hpq hqr
    have h1 := (hlt p (hX hp) q (hX hq)).2 hpq
    have h2 := (hlt q (hX hq) r (hX hr)).2 hqr
    have h3 := (hlt p (hX hp) r (hX hr)).1 (h1.trans h2)
    have h4 := h (f p) (Finset.mem_image_of_mem f hp) (f q) (Finset.mem_image_of_mem f hq) (f r) (Finset.mem_image_of_mem f hr) h1 h2
    rw [sign_pos_iff (hor p (hX hp) q (hX hq) r (hX hr))] at h4
    have e : orient p r q = -orient p q r := by simp only [orient]; ring
    rw [e]
    nlinarith
  · intro h x hx y hy w hw hxy hyw
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hx
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hy
    obtain ⟨r, hr, rfl⟩ := Finset.mem_image.1 hw
    have h1 := (hlt p (hX hp) q (hX hq)).1 hxy
    have h2 := (hlt q (hX hq) r (hX hr)).1 hyw
    have h3 := (hlt p (hX hp) r (hX hr)).1 (hxy.trans hyw)
    have h4 := h p hp q hq r hr h1 h2
    rw [sign_pos_iff (hor p (hX hp) q (hX hq) r (hX hr))]
    have e : orient p r q = -orient p q r := by simp only [orient]; ring
    rw [e] at h4
    nlinarith

end Transfer

/-! ## Small parts -/

theorem convex_pair {a b : Point} (hab : a ≠ b) : ConvexPosition ({a, b} : Finset Point) := by
  classical
  have key : ∀ x y : Point, x ≠ y → x ∉ convexHull ℝ ((({x, y} : Finset Point) : Set Point) \ {x}) := by
    intro x y hxy hmem
    have e : (({x, y} : Finset Point) : Set Point) \ {x} = {y} := by
      ext w
      simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_diff, Set.mem_insert_iff, Set.mem_singleton_iff]
      constructor
      · rintro ⟨h | h, hne⟩
        · exact absurd h hne
        · exact h
      · rintro rfl
        exact ⟨Or.inr rfl, fun h => hxy h.symm⟩
    rw [e, convexHull_singleton] at hmem
    exact hxy hmem
  rw [convexPosition_iff]
  intro x hx
  rcases Finset.mem_insert.1 hx with rfl | hx
  · exact key _ b hab
  · rw [Finset.mem_singleton] at hx
    subst hx
    rw [Finset.pair_comm]
    exact key _ a hab.symm

/-- A set that is a cap (or a cup) in the standard frame and has at least two points is in convex position. -/
theorem convex_of_frame {f : Point → Point} {X : Finset Point} (hinj : Set.InjOn f X) (gp : GeneralPosition X)
    (hor : ∀ a ∈ X, ∀ b ∈ X, ∀ c ∈ X, SignType.sign (orient (f a) (f b) (f c)) = SignType.sign (orient a b c))
    (hx : Set.InjOn (fun p : Point => p 0) (X.image f : Finset Point)) (h2 : 2 ≤ X.card) (h : Cap (X.image f) ∨ Cup (X.image f)) :
    ConvexPosition X := by
  classical
  have hc : (X.image f).card = X.card := Finset.card_image_of_injOn hinj
  rcases lt_or_ge X.card 4 with h4 | h4
  · rcases (by omega : X.card = 2 ∨ X.card = 3) with h' | h'
    · obtain ⟨a, b, hab, rfl⟩ := Finset.card_eq_two.1 h'
      exact convex_pair hab
    · exact convexPosition_of_card_three gp h'
  · have hg : HasConvexNGon X.card (X.image f) := by
      rcases h with h | h
      · exact cap_convex hx h h4 hc.ge
      · exact cup_convex hx h h4 hc.ge
    obtain ⟨T, hT, hTc, hconv⟩ := hasConvexNGon_of_image hinj gp hor h4 hg
    rwa [Finset.eq_of_subset_of_card_le hT hTc.ge] at hconv

/-- No three points form a cap and a cup. -/
theorem card_le_two_of_cap_cup {X : Finset Point} (hx : Set.InjOn (fun p : Point => p 0) X) (h1 : Cap X) (h2 : Cup X) : X.card ≤ 2 := by
  by_contra hgt
  rw [not_le] at hgt
  have hm : ∀ i, MirrorOdd.sortPt X hx i ∈ X := MirrorOdd.sortPt_mem X hx
  have hmono := MirrorOdd.sortPt_strictMono X hx
  have h01 := hmono (show (⟨0, by omega⟩ : Fin X.card) < ⟨1, by omega⟩ from Fin.mk_lt_mk.2 (by omega))
  have h12 := hmono (show (⟨1, by omega⟩ : Fin X.card) < ⟨2, hgt⟩ from Fin.mk_lt_mk.2 (by omega))
  exact lt_asymm (h1 _ (hm _) _ (hm _) _ (hm _) h01 h12) (h2 _ (hm _) _ (hm _) _ (hm _) h01 h12)

/-- **Theorem 5.** A heptagon-free set of at least 33 points: every split with two parts of at least two points has `(cap_z(A), cup_z(B)) = (4, 2)` or
`(2, 4)`. In the first case the lower part is a `z`-cap of at most 6 points in convex position, and the upper part has at least `|S| - 6` points, a
`z`-4-cap and no `z`-5-cap; the second case is the mirror image. -/
theorem split_theorem {z : Far} {S A B : Finset Point} (gp : GeneralPosition S) (h7 : ¬HasConvexNGon 7 S) (hS : 33 ≤ S.card)
    (hz : z.Outside S) (h : ZSplit z S A B) (hA : 2 ≤ A.card) (hB : 2 ≤ B.card) :
    (ZCap z B ∧ B.card ≤ 6 ∧ ConvexPosition B ∧ (∀ D ⊆ B, D.card = 3 → ¬ZCup z D) ∧
      S.card - 6 ≤ A.card ∧ (∃ C ⊆ A, C.card = 4 ∧ ZCap z C) ∧ ∀ C ⊆ A, C.card = 5 → ¬ZCap z C) ∨
    (ZCup z A ∧ A.card ≤ 6 ∧ ConvexPosition A ∧ (∀ C ⊆ A, C.card = 3 → ¬ZCap z C) ∧
      S.card - 6 ≤ B.card ∧ (∃ D ⊆ B, D.card = 4 ∧ ZCup z D) ∧ ∀ D ⊆ B, D.card = 5 → ¬ZCup z D) := by
  classical
  have hAS : A ⊆ S := by rw [← h.union]; exact Finset.subset_union_left
  have hBS : B ⊆ S := by rw [← h.union]; exact Finset.subset_union_right
  have hcard : A.card + B.card = S.card := by rw [← h.union, Finset.card_union_of_disjoint h.disj]
  obtain ⟨f, hinj, hor, hlt, hdisj, hxA, hxB, gpA, gpB, hdeep, h7'⟩ :=
    split_frame gp h7 hz h (Finset.card_pos.1 (by omega)) (Finset.card_pos.1 (by omega))
  have hcA : (A.image f).card = A.card := Finset.card_image_of_injOn (hinj.mono (by exact_mod_cast hAS))
  have hcB : (B.image f).card = B.card := Finset.card_image_of_injOn (hinj.mono (by exact_mod_cast hBS))
  have hc : ∀ X ⊆ S, (X.image f).card = X.card := fun X hX => Finset.card_image_of_injOn (hinj.mono (by exact_mod_cast hX))
  have horX : ∀ X ⊆ S, ∀ a ∈ X, ∀ b ∈ X, ∀ c ∈ X, SignType.sign (orient (f a) (f b) (f c)) = SignType.sign (orient a b c) :=
    fun X hX a ha b hb c hc => hor a (hX ha) b (hX hb) c (hX hc)
  rcases split_std hdisj hxA hxB gpA gpB hdeep h7' (by omega) (by omega) (by omega) with ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩
  · left
    refine ⟨(zcap_of_cap hor hlt hBS).1 h1, by omega,
      convex_of_frame (hinj.mono (by exact_mod_cast hBS)) (gp.mono hBS) (horX B hBS) hxB hB (Or.inl h1), fun D hD hD3 hcup => ?_, by omega, ?_,
      fun C hC hC5 hcap => ?_⟩
    · have h5 := card_le_two_of_cap_cup (hxB.mono (by exact_mod_cast Finset.image_subset_image hD))
        (h1.mono (Finset.image_subset_image hD)) ((zcup_of_cup hor hlt (hD.trans hBS)).2 hcup)
      rw [hc D (hD.trans hBS)] at h5
      omega
    · by_contra hno
      have h5 := card_le_16 hxA gpA (fun C hC hC4 hcap => hno ?_) (fun hg => h7' (hg.mono Finset.subset_union_left))
      · omega
      · obtain ⟨D, hD, rfl⟩ := Finset.subset_image_iff.1 hC
        have hD' : D ⊆ A := by exact_mod_cast hD
        exact ⟨D, hD', by rw [← hc D (hD'.trans hAS)]; exact hC4, (zcap_of_cap hor hlt (hD'.trans hAS)).1 hcap⟩
    · refine h4 (C.image f) (Finset.image_subset_image hC) ?_ ((zcap_of_cap hor hlt (hC.trans hAS)).2 hcap)
      rw [hc C (hC.trans hAS), hC5]
  · right
    refine ⟨(zcup_of_cup hor hlt hAS).1 h1, by omega,
      convex_of_frame (hinj.mono (by exact_mod_cast hAS)) (gp.mono hAS) (horX A hAS) hxA hA (Or.inr h1), fun C hC hC3 hcap => ?_, by omega, ?_,
      fun D hD hD5 hcup => ?_⟩
    · have h5 := card_le_two_of_cap_cup (hxA.mono (by exact_mod_cast Finset.image_subset_image hC))
        ((zcap_of_cap hor hlt (hC.trans hAS)).2 hcap) (h1.mono (Finset.image_subset_image hC))
      rw [hc C (hC.trans hAS)] at h5
      omega
    · by_contra hno
      have h5 := card_le_16_cup hxB gpB (fun C hC hC4 hcup => hno ?_) (fun hg => h7' (hg.mono Finset.subset_union_right))
      · omega
      · obtain ⟨D, hD, rfl⟩ := Finset.subset_image_iff.1 hC
        have hD' : D ⊆ B := by exact_mod_cast hD
        exact ⟨D, hD', by rw [← hc D (hD'.trans hBS)]; exact hC4, (zcup_of_cup hor hlt (hD'.trans hBS)).1 hcup⟩
    · refine h4 (D.image f) (Finset.image_subset_image hD) ?_ ((zcup_of_cup hor hlt (hD.trans hBS)).2 hcup)
      rw [hc D (hD.trans hBS), hD5]

/-! ## The equivalence -/

/-- Some heptagon-free set of 33 points has a split with two parts of at least two points. -/
def SplitExists : Prop := ∃ S : Finset Point, S.card = 33 ∧ GeneralPosition S ∧ ¬HasConvexNGon 7 S ∧
  ∃ (z : Far) (A B : Finset Point), z.Outside S ∧ ZSplit z S A B ∧ 2 ≤ A.card ∧ 2 ≤ B.card

/-- `N(7,5,7) ≥ 27`: some 27 points in general position with distinct `x`-coordinates contain no 5-cap and no convex 7-gon. -/
def Etv757 : Prop := ∃ X : Finset Point, X.card = 27 ∧ GeneralPosition X ∧ Set.InjOn (fun p : Point => p 0) X ∧
  (∀ C ⊆ X, C.card = 5 → ¬Cap C) ∧ ¬HasConvexNGon 7 X

/-- A split of a heptagon-free set of at least 33 points gives the 27 points. -/
theorem etv_of_split_ge {z : Far} {S A B : Finset Point} (gp : GeneralPosition S) (h7 : ¬HasConvexNGon 7 S) (hS : 33 ≤ S.card)
    (hz : z.Outside S) (hsp : ZSplit z S A B) (hA : 2 ≤ A.card) (hB : 2 ≤ B.card) : Etv757 := by
  classical
  have hAS : A ⊆ S := by rw [← hsp.union]; exact Finset.subset_union_left
  have hBS : B ⊆ S := by rw [← hsp.union]; exact Finset.subset_union_right
  have hcard : A.card + B.card = S.card := by rw [← hsp.union, Finset.card_union_of_disjoint hsp.disj]
  obtain ⟨f, hinj, hor, hlt, hdisj, hxA, hxB, gpA, gpB, hdeep, h7'⟩ :=
    split_frame gp h7 hz hsp (Finset.card_pos.1 (by omega)) (Finset.card_pos.1 (by omega))
  have hcA : (A.image f).card = A.card := Finset.card_image_of_injOn (hinj.mono (by exact_mod_cast hAS))
  have hcB : (B.image f).card = B.card := Finset.card_image_of_injOn (hinj.mono (by exact_mod_cast hBS))
  rcases split_std hdisj hxA hxB gpA gpB hdeep h7' (by omega) (by omega) (by omega) with ⟨-, -, h3, h4⟩ | ⟨-, -, h3, h4⟩
  · obtain ⟨X, hX, hX27⟩ := Finset.exists_subset_card_eq (n := 27) (s := A.image f) (by omega)
    exact ⟨X, hX27, gpA.mono hX, hxA.mono (by exact_mod_cast hX), fun C hC => h4 C (hC.trans hX),
      fun hc => h7' ((hc.mono hX).mono Finset.subset_union_left)⟩
  · obtain ⟨Y, hY, hY27⟩ := Finset.exists_subset_card_eq (n := 27) (s := B.image f) (by omega)
    refine ⟨Y.image Suk.reflectY, ?_, reflect_gp (gpB.mono hY), reflect_injOn (hxB.mono (by exact_mod_cast hY)), ?_, ?_⟩
    · rw [Finset.card_image_of_injective _ Suk.reflectY.injective, hY27]
    · intro C hC hC5 hcap
      obtain ⟨D, hD, rfl⟩ := Finset.subset_image_iff.1 hC
      exact h4 D (hD.trans hY) (by rwa [Finset.card_image_of_injective _ Suk.reflectY.injective] at hC5) (reflect_cap.1 hcap)
    · intro hc
      exact h7' (((Suk.hasConvexNGon_of_reflectY hc).mono hY).mono Finset.subset_union_right)

theorem etv_of_split (h : SplitExists) : Etv757 := by
  obtain ⟨S, hS, gp, h7, z, A, B, hz, hsp, hA, hB⟩ := h
  exact etv_of_split_ge gp h7 hS.ge hz hsp hA hB

/-- The last sentence of Theorem 5: if `N(7,5,7) ≤ 26`, a heptagon-free set of at least 33 points has no split with two parts of at least two points. -/
theorem no_split (hN : ¬Etv757) {z : Far} {S A B : Finset Point} (gp : GeneralPosition S) (h7 : ¬HasConvexNGon 7 S) (hS : 33 ≤ S.card)
    (hz : z.Outside S) (hsp : ZSplit z S A B) : A.card < 2 ∨ B.card < 2 := by
  by_contra hcon
  rw [not_or, not_lt, not_lt] at hcon
  exact hN (etv_of_split_ge gp h7 hS hz hsp hcon.1 hcon.2)

/-! ### The gluing -/

/-- Six points of a cap, moved down by `M`. -/
noncomputable def low (M : ℝ) (i : Fin 6) : Point := ![(i : ℕ), -((i : ℕ) : ℝ) ^ 2 - M]

theorem eventually_pos {α β : ℝ} (hα : 0 < α) : ∀ᶠ M : ℝ in Filter.atTop, 0 < α * M + β := by
  filter_upwards [Filter.eventually_gt_atTop (-β / α)] with M hM
  rw [div_lt_iff₀ hα] at hM
  linarith

theorem exists_low (X : Finset Point) :
    ∃ M : ℝ, (∀ a ∈ X, ∀ a' ∈ X, a 0 < a' 0 → ∀ i, orient a a' (low M i) < 0) ∧
      ∀ i j : Fin 6, i < j → ∀ a ∈ X, 0 < orient (low M i) (low M j) a := by
  have h1 : ∀ᶠ M : ℝ in Filter.atTop, ∀ a ∈ X, ∀ a' ∈ X, a 0 < a' 0 → ∀ i, orient a a' (low M i) < 0 := by
    rw [Filter.eventually_all_finset]
    intro a ha
    rw [Filter.eventually_all_finset]
    intro a' ha'
    by_cases hlt : a 0 < a' 0
    · have : ∀ i : Fin 6, ∀ᶠ M : ℝ in Filter.atTop, orient a a' (low M i) < 0 := by
        intro i
        filter_upwards [eventually_pos (α := a' 0 - a 0) (β := (a' 0 - a 0) * (((i : ℕ) : ℝ) ^ 2 + a 1) + (a' 1 - a 1) * (((i : ℕ) : ℝ) - a 0)) (by linarith)] with M hM
        have e : orient a a' (low M i) = -((a' 0 - a 0) * M + ((a' 0 - a 0) * (((i : ℕ) : ℝ) ^ 2 + a 1) + (a' 1 - a 1) * (((i : ℕ) : ℝ) - a 0))) := by
          simp only [orient, low, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
        rw [e]; linarith
      filter_upwards [Filter.eventually_all.2 this] with M hM _ i
      exact hM i
    · exact Filter.Eventually.of_forall fun M h => absurd h hlt
  have h2 : ∀ᶠ M : ℝ in Filter.atTop, ∀ i j : Fin 6, i < j → ∀ a ∈ X, 0 < orient (low M i) (low M j) a := by
    rw [Filter.eventually_all]
    intro i
    rw [Filter.eventually_all]
    intro j
    by_cases hij : i < j
    · have hij' : ((i : ℕ) : ℝ) < ((j : ℕ) : ℝ) := by exact_mod_cast hij
      have : ∀ a ∈ X, ∀ᶠ M : ℝ in Filter.atTop, 0 < orient (low M i) (low M j) a := by
        intro a _
        filter_upwards [eventually_pos (α := ((j : ℕ) : ℝ) - ((i : ℕ) : ℝ))
          (β := (((j : ℕ) : ℝ) - ((i : ℕ) : ℝ)) * (a 1 + ((i : ℕ) : ℝ) ^ 2) - (-((j : ℕ) : ℝ) ^ 2 + ((i : ℕ) : ℝ) ^ 2) * (a 0 - ((i : ℕ) : ℝ))) (by linarith)] with M hM
        have e : orient (low M i) (low M j) a = (((j : ℕ) : ℝ) - ((i : ℕ) : ℝ)) * M +
            ((((j : ℕ) : ℝ) - ((i : ℕ) : ℝ)) * (a 1 + ((i : ℕ) : ℝ) ^ 2) - (-((j : ℕ) : ℝ) ^ 2 + ((i : ℕ) : ℝ) ^ 2) * (a 0 - ((i : ℕ) : ℝ))) := by
          simp only [orient, low, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
        rw [e]; exact hM
      filter_upwards [(Filter.eventually_all_finset X).2 this] with M hM _ a ha
      exact hM a ha
    · exact Filter.Eventually.of_forall fun M h => absurd h hij
  obtain ⟨M, hM1, hM2⟩ := (h1.and h2).exists
  exact ⟨M, hM1, hM2⟩

theorem low_orient (M : ℝ) {i j l : Fin 6} (hij : i < j) (hjl : j < l) : orient (low M i) (low M j) (low M l) < 0 := by
  have h1 : ((i : ℕ) : ℝ) < ((j : ℕ) : ℝ) := by exact_mod_cast hij
  have h2 : ((j : ℕ) : ℝ) < ((l : ℕ) : ℝ) := by exact_mod_cast hjl
  have e : orient (low M i) (low M j) (low M l) = -((((j : ℕ) : ℝ) - ((i : ℕ) : ℝ)) * (((l : ℕ) : ℝ) - ((i : ℕ) : ℝ)) * (((l : ℕ) : ℝ) - ((j : ℕ) : ℝ))) := by
    simp only [orient, low, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
  rw [e, neg_lt_zero]
  exact mul_pos (mul_pos (by linarith) (by linarith)) (by linarith)

theorem low_injective (M : ℝ) : Function.Injective (low M) := by
  intro i j h
  have := congrFun h 0
  simp only [low, Matrix.cons_val_zero] at this
  exact Fin.ext (by exact_mod_cast this)

theorem split_of_etv (h : Etv757) : SplitExists := by
  classical
  obtain ⟨A, hA27, gpA, hxA, h5, h7⟩ := h
  obtain ⟨M, hM1, hM2⟩ := exists_low A
  set B : Finset Point := Finset.univ.image (low M) with hB
  have hBmem : ∀ b ∈ B, ∃ i, b = low M i := fun b hb => by
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hb
    exact ⟨i, rfl⟩
  have hB6 : B.card = 6 := by rw [hB, Finset.card_image_of_injective _ (low_injective M), Finset.card_univ, Fintype.card_fin]
  have hx_low : ∀ i : Fin 6, low M i 0 = ((i : ℕ) : ℝ) := fun i => by simp [low]
  have hlowlt : ∀ i j : Fin 6, low M i 0 < low M j 0 ↔ i < j := fun i j => by
    rw [hx_low, hx_low]
    exact_mod_cast Iff.rfl
  have hxB : Set.InjOn (fun p : Point => p 0) B := by
    intro p hp q hq hpq
    obtain ⟨i, rfl⟩ := hBmem p hp
    obtain ⟨j, rfl⟩ := hBmem q hq
    simp only [hx_low] at hpq
    rw [show i = j from Fin.ext (by exact_mod_cast hpq)]
  have hdeep : Deep A B := by
    constructor
    · intro a ha a' ha' haa b hb
      obtain ⟨i, rfl⟩ := hBmem b hb
      exact hM1 a ha a' ha' haa i
    · intro b hb b' hb' hbb a ha
      obtain ⟨i, rfl⟩ := hBmem b hb
      obtain ⟨j, rfl⟩ := hBmem b' hb'
      exact hM2 i j ((hlowlt i j).1 hbb) a ha
  have hcapB : Cap B := by
    intro p hp q hq r hr hpq hqr
    obtain ⟨i, rfl⟩ := hBmem p hp
    obtain ⟨j, rfl⟩ := hBmem q hq
    obtain ⟨l, rfl⟩ := hBmem r hr
    exact low_orient M ((hlowlt i j).1 hpq) ((hlowlt j l).1 hqr)
  -- orientations of mixed triples
  have hAAB : ∀ a ∈ A, ∀ a' ∈ A, a ≠ a' → ∀ b ∈ B, orient a a' b ≠ 0 ∧ 0 < orient a a' b * (a 0 - a' 0) := by
    intro a ha a' ha' hne b hb
    rcases lt_or_gt_of_ne (fun h => hne (hxA ha ha' h) : a 0 ≠ a' 0) with hlt | hlt
    · have := hdeep.below a ha a' ha' hlt b hb
      exact ⟨this.ne, mul_pos_of_neg_of_neg this (by linarith)⟩
    · have := hdeep.below a' ha' a ha hlt b hb
      have e : orient a a' b = -orient a' a b := by simp only [orient]; ring
      rw [e]
      exact ⟨(neg_pos.2 this).ne', mul_pos (neg_pos.2 this) (by linarith)⟩
  have hBBA : ∀ b ∈ B, ∀ b' ∈ B, b ≠ b' → ∀ a ∈ A, orient b b' a ≠ 0 ∧ orient b b' a * (b 0 - b' 0) < 0 := by
    intro b hb b' hb' hne a ha
    rcases lt_or_gt_of_ne (fun h => hne (hxB hb hb' h) : b 0 ≠ b' 0) with hlt | hlt
    · have := hdeep.above b hb b' hb' hlt a ha
      exact ⟨this.ne', mul_neg_of_pos_of_neg this (by linarith)⟩
    · have := hdeep.above b' hb' b hb hlt a ha
      have e : orient b b' a = -orient b' b a := by simp only [orient]; ring
      rw [e]
      exact ⟨(neg_lt_zero.2 this).ne, mul_neg_of_neg_of_pos (neg_lt_zero.2 this) (by linarith)⟩
  have hBne : ∀ p ∈ B, ∀ q ∈ B, ∀ r ∈ B, p ≠ q → p ≠ r → q ≠ r → orient p q r ≠ 0 := by
    intro p hp q hq r hr hpq hpr hqr
    obtain ⟨i, rfl⟩ := hBmem p hp
    obtain ⟨j, rfl⟩ := hBmem q hq
    obtain ⟨l, rfl⟩ := hBmem r hr
    have hij : i ≠ j := fun h => hpq (by rw [h])
    have hil : i ≠ l := fun h => hpr (by rw [h])
    have hjl : j ≠ l := fun h => hqr (by rw [h])
    rcases lt_or_gt_of_ne hij with h1 | h1 <;> rcases lt_or_gt_of_ne hil with h2 | h2 <;> rcases lt_or_gt_of_ne hjl with h3 | h3
    · exact (low_orient M h1 h3).ne
    · have := low_orient M h2 h3
      rw [show orient (low M i) (low M j) (low M l) = -orient (low M i) (low M l) (low M j) by simp only [orient]; ring]
      exact (neg_pos.2 this).ne'
    · omega
    · have := low_orient M h2 h1
      rw [show orient (low M i) (low M j) (low M l) = orient (low M l) (low M i) (low M j) by simp only [orient]; ring]
      exact this.ne
    · have := low_orient M h1 h2
      rw [show orient (low M i) (low M j) (low M l) = -orient (low M j) (low M i) (low M l) by simp only [orient]; ring]
      exact (neg_pos.2 this).ne'
    · omega
    · have := low_orient M h3 h2
      rw [show orient (low M i) (low M j) (low M l) = orient (low M j) (low M l) (low M i) by simp only [orient]; ring]
      exact this.ne
    · have := low_orient M h3 h1
      rw [show orient (low M i) (low M j) (low M l) = -orient (low M l) (low M j) (low M i) by simp only [orient]; ring]
      exact (neg_pos.2 this).ne'
  have hdisj : Disjoint A B := by
    rw [Finset.disjoint_left]
    intro x hxa hxb
    obtain ⟨a', ha', hne⟩ : ∃ a' ∈ A, a' ≠ x := by
      by_contra hcon
      push_neg at hcon
      have : A ⊆ {x} := fun y hy => Finset.mem_singleton.2 (hcon y hy)
      have := Finset.card_le_card this
      rw [Finset.card_singleton] at this
      omega
    have := (hAAB x hxa a' ha' hne.symm x hxb).1
    apply this
    simp only [orient]; ring
  have hneA := (generalPosition_iff_orient_ne_zero A).1 gpA
  have gpS : GeneralPosition (A ∪ B) := by
    rw [generalPosition_iff_orient_ne_zero]
    intro p hp q hq r hr hpq hpr hqr
    rcases Finset.mem_union.1 hp with hp | hp <;> rcases Finset.mem_union.1 hq with hq | hq <;> rcases Finset.mem_union.1 hr with hr | hr
    · exact hneA p hp q hq r hr hpq hpr hqr
    · exact (hAAB p hp q hq hpq r hr).1
    · rw [show orient p q r = -orient p r q by simp only [orient]; ring, neg_ne_zero]
      exact (hAAB p hp r hr hpr q hq).1
    · rw [show orient p q r = orient q r p by simp only [orient]; ring]
      exact (hBBA q hq r hr hqr p hp).1
    · rw [show orient p q r = orient q r p by simp only [orient]; ring]
      exact (hAAB q hq r hr hqr p hp).1
    · rw [show orient p q r = -orient p r q by simp only [orient]; ring, neg_ne_zero]
      exact (hBBA p hp r hr hpr q hq).1
    · exact (hBBA p hp q hq hpq r hr).1
    · exact hBne p hp q hq r hr hpq hpr hqr
  have gpB : GeneralPosition B := gpS.mono Finset.subset_union_right
  have horH : ∀ a b : Point, (Far.dir ![0, -1]).orientH a b = a 0 - b 0 := by
    intro a b
    simp only [Far.orientH, Matrix.cons_val_zero, Matrix.cons_val_one]
    ring
  refine ⟨A ∪ B, by rw [Finset.card_union_of_disjoint hdisj, hA27, hB6], gpS,
    no_seven_union hdeep hxB gpA gpB h7 h5 hcapB hB6.le, Far.dir ![0, -1], A, B, ?_, ⟨rfl, hdisj, ?_, ?_⟩, by omega, by omega⟩
  · intro h0
    have := congrFun h0 1
    norm_num at this
  · intro a ha a' ha' hne b hb
    rw [horH]
    exact (hAAB a ha a' ha' hne b hb).2
  · intro b hb b' hb' hne a ha
    rw [horH]
    exact (hBBA b hb b' hb' hne a ha).2

/-- **Theorem 6.** A heptagon-free set of 33 points with a split into two parts of at least two points exists if and only if `N(7,5,7) ≥ 27`. -/
theorem split_iff_etv : SplitExists ↔ Etv757 := ⟨etv_of_split, split_of_etv⟩

end Split
