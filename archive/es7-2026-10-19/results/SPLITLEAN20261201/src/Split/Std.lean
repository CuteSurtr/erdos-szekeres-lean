import Split.Frame
import Mathlib.Analysis.Convex.Combination
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# The split theorem and the gluing in the standard frame
-/

namespace Split

open ErdosSzekeres

/-- Two points with different `x` form a cap and a cup. -/
theorem cap_pair (a b : Point) : Cap {a, b} := by
  intro p hp q hq r hr hpq hqr
  simp only [Finset.mem_insert, Finset.mem_singleton] at hp hq hr
  exfalso
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> rcases hr with rfl | rfl <;> linarith

theorem cup_pair (a b : Point) : Cup {a, b} := by
  intro p hp q hq r hr hpq hqr
  simp only [Finset.mem_insert, Finset.mem_singleton] at hp hq hr
  exfalso
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> rcases hr with rfl | rfl <;> linarith

theorem exists_cap_two {X : Finset Point} (h : 2 ≤ X.card) : ∃ C ⊆ X, C.card = 2 ∧ Cap C := by
  classical
  obtain ⟨t, ht, ht2⟩ := Finset.exists_subset_card_eq h
  obtain ⟨a, b, -, rfl⟩ := Finset.card_eq_two.1 ht2
  exact ⟨_, ht, ht2, cap_pair a b⟩

theorem exists_cup_two {X : Finset Point} (h : 2 ≤ X.card) : ∃ C ⊆ X, C.card = 2 ∧ Cup C := by
  classical
  obtain ⟨t, ht, ht2⟩ := Finset.exists_subset_card_eq h
  obtain ⟨a, b, -, rfl⟩ := Finset.card_eq_two.1 ht2
  exact ⟨_, ht, ht2, cup_pair a b⟩

/-- A set with no 3-cap is a cup. -/
theorem cup_of_no_cap {X : Finset Point} (hgp : GeneralPosition X) (h : ∀ C ⊆ X, C.card = 3 → ¬Cap C) : Cup X := by
  classical
  rw [← reflect_cap]
  refine cap_of_no_cup (reflect_gp hgp) ?_
  intro C hC hC3 hcup
  obtain ⟨D, hD, rfl⟩ := Finset.subset_image_iff.1 hC
  exact h D hD (by rwa [Finset.card_image_of_injective _ Suk.reflectY.injective] at hC3) (reflect_cup.1 hcup)

/-- No 4-cup and no convex 7-gon, at most 16 points. -/
theorem card_le_16_cup {X : Finset Point} (hx : Set.InjOn (fun p : Point => p 0) X) (hgp : GeneralPosition X)
    (hcup : ∀ C ⊆ X, C.card = 4 → ¬Cup C) (h7 : ¬HasConvexNGon 7 X) : X.card ≤ 16 := by
  classical
  rw [← Finset.card_image_of_injective X Suk.reflectY.injective]
  refine card_le_16 (reflect_injOn hx) (reflect_gp hgp) ?_ fun h => h7 (Suk.hasConvexNGon_of_reflectY h)
  intro C hC hC4 hcap
  obtain ⟨D, hD, rfl⟩ := Finset.subset_image_iff.1 hC
  exact hcup D hD (by rwa [Finset.card_image_of_injective _ Suk.reflectY.injective] at hC4) (reflect_cap.1 hcap)

/-- **The split theorem (Theorem 5) in the standard frame.** -/
theorem split_std {A B : Finset Point} (hAB : Disjoint A B) (hxA : Set.InjOn (fun p : Point => p 0) A) (hxB : Set.InjOn (fun p : Point => p 0) B)
    (gpA : GeneralPosition A) (gpB : GeneralPosition B) (hdeep : Deep A B) (h7 : ¬HasConvexNGon 7 (A ∪ B)) (hcard : 33 ≤ A.card + B.card)
    (hA : 2 ≤ A.card) (hB : 2 ≤ B.card) :
    (Cap B ∧ B.card ≤ 6 ∧ A.card + B.card - 6 ≤ A.card ∧ ∀ C ⊆ A, C.card = 5 → ¬Cap C) ∨
    (Cup A ∧ A.card ≤ 6 ∧ A.card + B.card - 6 ≤ B.card ∧ ∀ D ⊆ B, D.card = 5 → ¬Cup D) := by
  classical
  have h7A : ¬HasConvexNGon 7 A := fun h => h7 (h.mono Finset.subset_union_left)
  have h7B : ¬HasConvexNGon 7 B := fun h => h7 (h.mono Finset.subset_union_right)
  -- a cap of `A` and a cup of `B` with seven points together are excluded
  have hno : ∀ C ⊆ A, ∀ D ⊆ B, Cap C → Cup D → C.card + D.card = 7 → False := by
    intro C hC D hD hcap hcup h
    have hh := convex_of_cap_cup hAB hxA hxB hdeep hC hD hcap hcup (by omega)
    rw [h] at hh
    exact h7 hh
  have hA5 : ∀ C ⊆ A, C.card = 5 → ¬Cap C := fun C hC h5 hcap => by
    obtain ⟨D, hD, hD2, hcup⟩ := exists_cup_two hB
    exact hno C hC D hD hcap hcup (by omega)
  have hB5 : ∀ D ⊆ B, D.card = 5 → ¬Cup D := fun D hD h5 hcup => by
    obtain ⟨C, hC, hC2, hcap⟩ := exists_cap_two hA
    exact hno C hC D hD hcap hcup (by omega)
  by_cases hA4 : ∃ C ⊆ A, C.card = 4 ∧ Cap C
  · obtain ⟨C, hC, hC4, hcap⟩ := hA4
    left
    have hcapB : Cap B := cap_of_no_cup gpB fun D hD hD3 hcup => hno C hC D hD hcap hcup (by omega)
    have hB6 : B.card ≤ 6 := by
      by_contra h
      exact h7B (cap_convex hxB hcapB (by norm_num) (by omega))
    exact ⟨hcapB, hB6, by omega, hA5⟩
  · by_cases hB4 : ∃ D ⊆ B, D.card = 4 ∧ Cup D
    · obtain ⟨D, hD, hD4, hcup⟩ := hB4
      right
      have hcupA : Cup A := cup_of_no_cap gpA fun C hC hC3 hcap => hno C hC D hD hcap hcup (by omega)
      have hA6 : A.card ≤ 6 := by
        by_contra h
        exact h7A (cup_convex hxA hcupA (by norm_num) (by omega))
      exact ⟨hcupA, hA6, by omega, hB5⟩
    · exfalso
      have h1 := card_le_16 hxA gpA (fun C hC hC4 hcap => hA4 ⟨C, hC, hC4, hcap⟩) h7A
      have h2 := card_le_16_cup hxB gpB (fun D hD hD4 hcup => hB4 ⟨D, hD, hD4, hcup⟩) h7B
      omega

/-! ## Convex subsets of a split (Lemma 2) -/

/-- `q` is strictly inside the triangle `p, r, s` (a combination with positive weights). -/
theorem not_convex_of_comb {P : Finset Point} (hP : ConvexPosition P) {p q r s : Point} (hp : p ∈ P) (hq : q ∈ P) (hr : r ∈ P) (hs : s ∈ P)
    (hqp : p ≠ q) (hqr : r ≠ q) (hqs : s ≠ q) {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hsum : a + b + c = 1)
    (h : q = a • p + b • r + c • s) : False := by
  have hmem := (convexPosition_iff P).1 hP q hq
  apply hmem
  have hconv := convex_convexHull ℝ ((P : Set Point) \ {q})
  have h' := hconv.sum_mem (t := Finset.univ) (w := ![a, b, c]) (z := ![p, r, s])
    (by intro i _; fin_cases i <;> simp <;> assumption) (by simp [Fin.sum_univ_three]; linarith)
    (by
      intro i _
      fin_cases i <;> simp
      · exact subset_convexHull ℝ _ ⟨hp, hqp⟩
      · exact subset_convexHull ℝ _ ⟨hr, hqr⟩
      · exact subset_convexHull ℝ _ ⟨hs, hqs⟩)
  have e : a • p + b • r + c • s ∈ convexHull ℝ ((P : Set Point) \ {q}) := by simpa [Fin.sum_univ_three] using h'
  rwa [← h] at e

/-- The weights of a point in a triangle are quotients of orientations. -/
theorem bary (p q r s : Point) (h : orient p r s ≠ 0) :
    q = (orient q r s / orient p r s) • p + (orient p q s / orient p r s) • r + (orient p r q / orient p r s) • s := by
  funext i
  fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Pi.add_apply, Pi.smul_apply, smul_eq_mul] <;> field_simp <;> simp only [orient] <;> ring

theorem not_convex_of_signs {P : Finset Point} (hP : ConvexPosition P) {p q r s : Point} (hp : p ∈ P) (hq : q ∈ P) (hr : r ∈ P) (hs : s ∈ P)
    (h0 : orient p r s ≠ 0) (h1 : 0 < orient q r s / orient p r s) (h2 : 0 < orient p q s / orient p r s) (h3 : 0 < orient p r q / orient p r s) :
    False := by
  have hne1 : p ≠ q := fun e => by
    subst e
    rw [show orient p p s = 0 by simp only [orient]; ring, zero_div] at h2
    exact lt_irrefl _ h2
  have hne2 : r ≠ q := fun e => by
    subst e
    rw [show orient r r s = 0 by simp only [orient]; ring, zero_div] at h1
    exact lt_irrefl _ h1
  have hne3 : s ≠ q := fun e => by
    subst e
    rw [show orient s r s = 0 by simp only [orient]; ring, zero_div] at h1
    exact lt_irrefl _ h1
  refine not_convex_of_comb hP hp hq hr hs hne1 hne2 hne3 h1.le h2.le h3.le ?_ (bary p q r s h0)
  rw [← add_div, ← add_div, div_eq_one_iff_eq h0]
  simp only [orient]
  ring

/-- **Lemma 2.** A convex subset that meets both parts meets the upper part in a cap and the lower part in a cup. -/
theorem cap_of_convex {A B P : Finset Point} (hdeep : Deep A B) (hP : ConvexPosition P) (gpA : GeneralPosition A) {b : Point} (hb : b ∈ P) (hbB : b ∈ B) :
    Cap (P.filter (· ∈ A)) := by
  classical
  intro p hp q hq r hr hpq hqr
  rw [Finset.mem_filter] at hp hq hr
  by_contra hge
  rw [not_lt] at hge
  have hpq' : p ≠ q := fun e => by rw [e] at hpq; exact lt_irrefl _ hpq
  have hqr' : q ≠ r := fun e => by rw [e] at hqr; exact lt_irrefl _ hqr
  have hpr' : p ≠ r := fun e => by rw [e] at hpq; exact lt_irrefl _ (hpq.trans hqr)
  have hne := (generalPosition_iff_orient_ne_zero A).1 gpA p hp.2 q hq.2 r hr.2 hpq' hpr' hqr'
  have hpos := lt_of_le_of_ne hge hne.symm
  -- `q` lies in the triangle `p, r, b`
  have e1 := hdeep.below p hp.2 q hq.2 hpq b hbB
  have e2 := hdeep.below q hq.2 r hr.2 hqr b hbB
  have e3 := hdeep.below p hp.2 r hr.2 (hpq.trans hqr) b hbB
  refine not_convex_of_signs hP hp.1 hq.1 hr.1 hb e3.ne ?_ ?_ ?_
  · exact div_pos_of_neg_of_neg e2 e3
  · exact div_pos_of_neg_of_neg e1 e3
  · rw [show orient p r q = -orient p q r by simp only [orient]; ring]
    exact div_pos_of_neg_of_neg (by linarith) e3

theorem cup_of_convex {A B P : Finset Point} (hdeep : Deep A B) (hP : ConvexPosition P) (gpB : GeneralPosition B) {a : Point} (ha : a ∈ P) (haA : a ∈ A) :
    Cup (P.filter (· ∈ B)) := by
  classical
  intro p hp q hq r hr hpq hqr
  rw [Finset.mem_filter] at hp hq hr
  by_contra hge
  rw [not_lt] at hge
  have hpq' : p ≠ q := fun e => by rw [e] at hpq; exact lt_irrefl _ hpq
  have hqr' : q ≠ r := fun e => by rw [e] at hqr; exact lt_irrefl _ hqr
  have hpr' : p ≠ r := fun e => by rw [e] at hpq; exact lt_irrefl _ (hpq.trans hqr)
  have hne := (generalPosition_iff_orient_ne_zero B).1 gpB p hp.2 q hq.2 r hr.2 hpq' hpr' hqr'
  have hneg := lt_of_le_of_ne hge hne
  have e1 := hdeep.above p hp.2 q hq.2 hpq a haA
  have e2 := hdeep.above q hq.2 r hr.2 hqr a haA
  have e3 := hdeep.above p hp.2 r hr.2 (hpq.trans hqr) a haA
  refine not_convex_of_signs hP hp.1 hq.1 hr.1 ha e3.ne' (div_pos e2 e3) (div_pos e1 e3) ?_
  rw [show orient p r q = -orient p q r by simp only [orient]; ring]
  exact div_pos (by linarith) e3

/-- **Corollary 4, the bound.** With `A` free of convex 7-gons and 5-caps and `B` a cap of at most six points, the union has no convex 7-gon. -/
theorem no_seven_union {A B : Finset Point} (hdeep : Deep A B) (hxB : Set.InjOn (fun p : Point => p 0) B) (gpA : GeneralPosition A)
    (gpB : GeneralPosition B) (h7 : ¬HasConvexNGon 7 A) (h5 : ∀ C ⊆ A, C.card = 5 → ¬Cap C) (hB : Cap B) (hB6 : B.card ≤ 6) :
    ¬HasConvexNGon 7 (A ∪ B) := by
  classical
  rintro ⟨P, hPS, hcard, hP⟩
  have hsplit : P ⊆ P.filter (· ∈ A) ∪ P.filter (· ∈ B) := by
    intro x hx
    rcases Finset.mem_union.1 (hPS hx) with h | h
    · exact Finset.mem_union_left _ (Finset.mem_filter.2 ⟨hx, h⟩)
    · exact Finset.mem_union_right _ (Finset.mem_filter.2 ⟨hx, h⟩)
  have hle := (Finset.card_le_card hsplit).trans (Finset.card_union_le _ _)
  by_cases hbe : (P.filter (· ∈ B)) = ∅
  · refine h7 ⟨P, ?_, hcard, hP⟩
    intro x hx
    rcases Finset.mem_union.1 (hsplit hx) with h | h
    · exact (Finset.mem_filter.1 h).2
    · rw [hbe] at h; exact absurd h (Finset.notMem_empty x)
  · by_cases hae : (P.filter (· ∈ A)) = ∅
    · have : (P.filter (· ∈ B)).card ≤ 6 :=
        (Finset.card_le_card (fun x hx => (Finset.mem_filter.1 hx).2)).trans hB6
      rw [hae, Finset.card_empty] at hle
      omega
    · obtain ⟨b, hb⟩ := Finset.nonempty_iff_ne_empty.2 hbe
      obtain ⟨a, ha⟩ := Finset.nonempty_iff_ne_empty.2 hae
      rw [Finset.mem_filter] at ha hb
      have hcap := cap_of_convex hdeep hP gpA hb.1 hb.2
      have hcup := cup_of_convex hdeep hP gpB ha.1 ha.2
      have hA4 : (P.filter (· ∈ A)).card ≤ 4 := by
        by_contra hgt
        obtain ⟨C, hC, hC5⟩ := Finset.exists_subset_card_eq (n := 5) (s := P.filter (· ∈ A)) (by omega)
        exact h5 C (fun x hx => (Finset.mem_filter.1 (hC hx)).2) hC5 (hcap.mono hC)
      have hB2 : (P.filter (· ∈ B)).card ≤ 2 := by
        by_contra hgt
        obtain ⟨D, hD, hD3⟩ := Finset.exists_subset_card_eq (n := 3) (s := P.filter (· ∈ B)) (by omega)
        have hDB : D ⊆ B := fun x hx => (Finset.mem_filter.1 (hD hx)).2
        -- three points of `B` in `x`-order would be a cup and a cap
        have hDcup := hcup.mono hD
        have hDcap := hB.mono hDB
        obtain ⟨p, q, r, hpq, hpr, hqr, rfl⟩ := Finset.card_eq_three.1 hD3
        have hxD : Set.InjOn (fun p : Point => p 0) ({p, q, r} : Finset Point) := hxB.mono (by exact_mod_cast hDB)
        have hp : p ∈ ({p, q, r} : Finset Point) := by simp
        have hq : q ∈ ({p, q, r} : Finset Point) := by simp
        have hr : r ∈ ({p, q, r} : Finset Point) := by simp
        have key : ∀ x ∈ ({p, q, r} : Finset Point), ∀ y ∈ ({p, q, r} : Finset Point), ∀ z ∈ ({p, q, r} : Finset Point),
            x 0 < y 0 → y 0 < z 0 → False := fun x hx y hy z hz h1 h2 => by
          have := hDcup x hx y hy z hz h1 h2
          have := hDcap x hx y hy z hz h1 h2
          linarith
        have n1 : p 0 ≠ q 0 := fun h => hpq (hxD hp hq h)
        have n2 : p 0 ≠ r 0 := fun h => hpr (hxD hp hr h)
        have n3 : q 0 ≠ r 0 := fun h => hqr (hxD hq hr h)
        rcases lt_or_gt_of_ne n1 with h1 | h1 <;> rcases lt_or_gt_of_ne n2 with h2 | h2 <;> rcases lt_or_gt_of_ne n3 with h3 | h3
        · exact key p hp q hq r hr h1 h3
        · exact key p hp r hr q hq h2 h3
        · linarith
        · exact key r hr p hp q hq h2 h1
        · exact key q hq p hp r hr h1 h2
        · linarith
        · exact key q hq r hr p hp h3 h2
        · exact key r hr q hq p hp h3 h1
      omega

end Split
