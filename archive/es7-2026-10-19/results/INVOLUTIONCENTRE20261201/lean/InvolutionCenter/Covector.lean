import InvolutionCenter.Chirotope

/-!
# Acyclicity by cocircuits

A check of the definition of acyclicity.  On a finite ground set, a chirotope of rank three has
no positive circuit if and only if every element lies in a nonnegative cocircuit, that is, if and
only if the all-positive sign vector is a composition of cocircuits.  (This file is not used in
the proof of the theorem.)
-/

namespace InvolutionCenter

variable {E : Type*} {M : Chirotope3 E}

namespace Chirotope3

private theorem v1 : ∀ p q r t : SignType, Bal4 p q r t → 0 ≤ p → 0 ≤ q → 0 ≤ r → 0 ≤ t →
    p = 0 ∧ q = 0 ∧ r = 0 ∧ t = 0 := by decide
private theorem v2 : ∀ x y : SignType, 0 ≤ x → 0 ≤ y → 0 ≤ x * y := by decide
private theorem v3 : ∀ x : SignType, 0 ≤ x → x ≠ 0 → x = 1 := by decide

/-- If every element lies in a nonnegative cocircuit, there is no positive circuit. -/
theorem acyclic_of_nonneg_cocircuits
    (h : ∀ e, ∃ X, M.IsCocircuit X ∧ (∀ f, 0 ≤ X f) ∧ X e = 1) : M.Acyclic := by
  rintro C ⟨⟨e, he⟩, a, b, c, d, hab, hac, had, hbc, hbd, hcd, rfl⟩ hpos
  obtain ⟨X, ⟨-, p, q, rfl⟩, hX, hXe⟩ := h e
  have o := M.orth4 p q a b c d
  have ea := M.circuitVec_a a b c d
  have eb := M.circuitVec_b b c d hab
  have ec := M.circuitVec_c b c d hac hbc
  have ed := M.circuitVec_d b c d had hbd hcd
  rw [← mul_neg, ← mul_neg, ← ea, ← eb, ← ec, ← ed] at o
  obtain ⟨o1, o2, o3, o4⟩ := v1 _ _ _ _ o (v2 _ _ (hX a) (hpos a)) (v2 _ _ (hX b) (hpos b))
    (v2 _ _ (hX c) (hpos c)) (v2 _ _ (hX d) (hpos d))
  have hC : M.circuitVec a b c d e = 1 := v3 _ (hpos e) he
  have contra : M.χ p q e * M.circuitVec a b c d e ≠ 0 := by rw [hXe, hC]; decide
  by_cases h1 : e = a
  · rw [h1] at contra; exact contra o1
  by_cases h2 : e = b
  · rw [h2] at contra; exact contra o2
  by_cases h3 : e = c
  · rw [h3] at contra; exact contra o3
  by_cases h4 : e = d
  · rw [h4] at contra; exact contra o4
  exact he (circuitVec_other M h1 h2 h3 h4)

private theorem v4 : ∀ D p q r : SignType, Bal4 D (-q) (-r) (-p) → 0 ≤ p → 0 ≤ q → 0 ≤ r →
    D ≠ 1 → p = 0 ∧ q = 0 ∧ r = 0 := by decide
private theorem v5 : ∀ T2 T3 T4 : SignType, Bal4 (-1) (-T2) (-T3) (-T4) → 0 ≤ T2 → 0 ≤ T3 →
    ¬ 0 ≤ T4 := by decide

/-- Seen from an element `y` strictly beyond a line which has the set `S` on its nonnegative side,
the set `S` is acyclic. -/
private theorem rank_two_acyclic (ha : M.Acyclic) {S : List E} {p q y : E}
    (hS : ∀ x, x ∈ S → 0 ≤ M.χ p q x) (hy : M.χ p q y = -1) {x₁ x₂ x₃ : E} (h1 : x₁ ∈ S)
    (h2 : x₂ ∈ S) (h3 : x₃ ∈ S) (h12 : 0 ≤ M.χ y x₁ x₂) (h23 : 0 ≤ M.χ y x₂ x₃)
    (h31 : 0 ≤ M.χ y x₃ x₁) :
    M.χ y x₁ x₂ = 0 ∧ M.χ y x₂ x₃ = 0 ∧ M.χ y x₃ x₁ = 0 := by
  have t := ha.bal4 y x₁ x₂ x₃
  rw [M.swap23 y x₃ x₁] at t
  refine v4 _ _ _ _ t h12 h23 h31 ?_
  intro hD
  have o := M.orth4 p q y x₁ x₂ x₃
  rw [hy, hD, mul_one, M.swap23 y x₃ x₁, mul_neg] at o
  exact v5 _ _ _ o (v2 _ _ (hS _ h1) h23) (v2 _ _ (hS _ h2) h31) (v2 _ _ (hS _ h3) h12)

private theorem v6 : ¬ Bal4 0 (-0) (-1) (-1) := by decide
private theorem v7 : ∀ x : SignType, x ≠ 1 → 0 ≤ -x := by decide
private theorem v8 : ∀ x : SignType, ¬ 0 ≤ x → x = -1 := by decide
private theorem v9 : ∀ x : SignType, x ≠ 0 → x = 1 ∨ -x = 1 := by decide
private theorem one_nonneg' : (0 : SignType) ≤ 1 := by decide
private theorem nonneg_of_eq_zero : ∀ {x : SignType}, x = 0 → 0 ≤ x := by decide

/-- One step of the incremental construction of a nonnegative cocircuit through `e`. -/
private theorem step (ha : M.Acyclic) {e : E} {S : List E} (he : e ∈ S) (y : E)
    (h : ∃ p q, p ∈ S ∧ q ∈ S ∧ M.χ p q e = 1 ∧ ∀ x, x ∈ S → 0 ≤ M.χ p q x) :
    ∃ p q, p ∈ y :: S ∧ q ∈ y :: S ∧ M.χ p q e = 1 ∧ ∀ x, x ∈ y :: S → 0 ≤ M.χ p q x := by
  obtain ⟨p, q, hp, hq, hpq, hS⟩ := h
  by_cases hy : 0 ≤ M.χ p q y
  · refine ⟨p, q, List.mem_cons_of_mem _ hp, List.mem_cons_of_mem _ hq, hpq, fun x hx => ?_⟩
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hy
    · exact hS x hx
  replace hy := v8 _ hy
  have ac : ∀ {x₁ x₂ x₃ : E}, x₁ ∈ S → x₂ ∈ S → x₃ ∈ S → M.χ y x₁ x₂ = 1 → M.χ y x₂ x₃ = 1 →
      M.χ y x₁ x₃ = 1 := by
    intro x₁ x₂ x₃ h1 h2 h3 h12 h23
    by_contra hne
    have h31 : 0 ≤ M.χ y x₃ x₁ := by rw [M.swap23 y x₁ x₃]; exact v7 _ hne
    have := (rank_two_acyclic ha hS hy h1 h2 h3 (by rw [h12]; exact one_nonneg')
      (by rw [h23]; exact one_nonneg') h31).1
    rw [h12] at this
    exact absurd this (by decide)
  -- a first element in angular order around `y`, before `e`
  by_cases hb : ∃ x, x ∈ S ∧ M.χ y x e = 1
  · obtain ⟨x₀, hx₀, hx₀e⟩ := hb
    have hmem : ∀ x, x ∈ S.filter (fun x => decide (M.χ y x e = 1)) ↔
        x ∈ S ∧ M.χ y x e = 1 := by
      intro x
      rw [List.mem_filter]
      simp
    obtain ⟨m, hm, hmin⟩ := list_minimal
      (R := fun u v => (u ∈ S ∧ v ∈ S) ∧ M.χ y u v = 1)
      (fun u hu => by have := hu.2; rw [M.self23] at this; exact absurd this (by decide))
      (fun u v w huv hvw => ⟨⟨huv.1.1, hvw.1.2⟩, ac huv.1.1 huv.1.2 hvw.1.2 huv.2 hvw.2⟩)
      (S.filter (fun x => decide (M.χ y x e = 1)))
      (List.ne_nil_of_mem ((hmem x₀).mpr ⟨hx₀, hx₀e⟩))
    obtain ⟨hmS, hme⟩ := (hmem m).mp hm
    refine ⟨y, m, List.mem_cons_self, List.mem_cons_of_mem _ hmS, hme, fun x hx => ?_⟩
    rcases List.mem_cons.mp hx with rfl | hx
    · exact nonneg_of_eq_zero (M.self13 _ _)
    · by_contra hneg
      have hxm : M.χ y x m = 1 := by rw [M.swap23 y m x, v8 _ hneg]; decide
      exact hmin x ((hmem x).mpr ⟨hx, ac hx hmS he hxm hme⟩) ⟨⟨hx, hmS⟩, hxm⟩
  -- otherwise a last element, after `e`
  · have hb' : ∃ x, x ∈ S ∧ M.χ y e x = 1 := by
      by_contra hcon
      have z : ∀ x, x ∈ S → M.χ y e x = 0 := by
        intro x hx
        by_contra h0
        rcases v9 _ h0 with h1 | h1
        · exact hcon ⟨x, hx, h1⟩
        · exact hb ⟨x, hx, by rw [M.swap23 y e x]; exact h1⟩
      have t := ha.bal4 p q e y
      have zq : M.χ q e y = 0 := by rw [M.swap13 y e q, z q hq, neg_zero]
      have zp : M.χ p e y = 0 := by rw [M.swap13 y e p, z p hp, neg_zero]
      rw [zq, zp, hy, hpq] at t
      exact v6 t
    obtain ⟨x₀, hx₀, hx₀e⟩ := hb'
    have hmem : ∀ x, x ∈ S.filter (fun x => decide (M.χ y e x = 1)) ↔
        x ∈ S ∧ M.χ y e x = 1 := by
      intro x
      rw [List.mem_filter]
      simp
    obtain ⟨m, hm, hmin⟩ := list_minimal
      (R := fun u v => (u ∈ S ∧ v ∈ S) ∧ M.χ y v u = 1)
      (fun u hu => by have := hu.2; rw [M.self23] at this; exact absurd this (by decide))
      (fun u v w huv hvw => ⟨⟨huv.1.1, hvw.1.2⟩, ac hvw.1.2 huv.1.2 huv.1.1 hvw.2 huv.2⟩)
      (S.filter (fun x => decide (M.χ y e x = 1)))
      (List.ne_nil_of_mem ((hmem x₀).mpr ⟨hx₀, hx₀e⟩))
    obtain ⟨hmS, hme⟩ := (hmem m).mp hm
    refine ⟨m, y, List.mem_cons_of_mem _ hmS, List.mem_cons_self, ?_, fun x hx => ?_⟩
    · rw [M.cyc' y e m]; exact hme
    · rw [M.cyc' y x m]
      rcases List.mem_cons.mp hx with rfl | hx
      · exact nonneg_of_eq_zero (M.self12 _ _)
      · by_contra hneg
        have hmx : M.χ y m x = 1 := by rw [M.swap23 y x m, v8 _ hneg]; decide
        exact hmin x ((hmem x).mpr ⟨hx, ac he hmS hx hme hmx⟩) ⟨⟨hx, hmS⟩, hmx⟩

private theorem v10 : ∀ p q r t : SignType, Bal4 p q r t → q = 0 → r = 0 → t = 0 → p = 0 := by
  decide

/-- An acyclic chirotope has no loops. -/
theorem Acyclic.nonloop (ha : M.Acyclic) (e : E) : ∃ p q, M.χ p q e = 1 := by
  have : ∃ u v, M.χ e u v ≠ 0 := by
    by_contra hcon
    have z : ∀ u v, M.χ e u v = 0 := fun u v => by
      by_contra h0
      exact hcon ⟨u, v, h0⟩
    obtain ⟨a, b, c, habc⟩ := M.nonzero
    have t := ha.bal4 e a b c
    exact habc (v10 _ _ _ _ t (by rw [z, neg_zero]) (z _ _) (by rw [z, neg_zero]))
  obtain ⟨u, v, huv⟩ := this
  rcases v9 _ huv with h1 | h1
  · exact ⟨u, v, by rw [M.cyc e u v]; exact h1⟩
  · exact ⟨v, u, by rw [M.swap12 u v e, M.cyc e u v]; exact h1⟩

/-- On a finite ground set, every element of an acyclic chirotope lies in a nonnegative
cocircuit. -/
theorem Acyclic.nonneg_cocircuit (ha : M.Acyclic) (l : List E) (hl : ∀ e, e ∈ l) (e : E) :
    ∃ X, M.IsCocircuit X ∧ (∀ f, 0 ≤ X f) ∧ X e = 1 := by
  obtain ⟨p₀, q₀, h0⟩ := ha.nonloop e
  have all : ∀ l : List E, ∃ p q, p ∈ l ++ [p₀, q₀, e] ∧ q ∈ l ++ [p₀, q₀, e] ∧
      M.χ p q e = 1 ∧ ∀ x, x ∈ l ++ [p₀, q₀, e] → 0 ≤ M.χ p q x := by
    intro l
    induction l with
    | nil =>
      refine ⟨p₀, q₀, by simp, by simp, h0, fun x hx => ?_⟩
      have hx' : x = p₀ ∨ x = q₀ ∨ x = e := by simpa using hx
      rcases hx' with rfl | rfl | rfl
      · exact nonneg_of_eq_zero (M.self13 _ _)
      · exact nonneg_of_eq_zero (M.self23 _ _)
      · rw [h0]; exact one_nonneg'
    | cons y l ih => exact step ha (by simp) y ih
  obtain ⟨p, q, -, -, hpq, hx⟩ := all l
  refine ⟨M.χ p q, ⟨⟨e, by rw [hpq]; decide⟩, p, q, rfl⟩, fun f => ?_, hpq⟩
  exact hx f (List.mem_append_left _ (hl f))

/-- **Acyclicity by cocircuits** on a finite ground set. -/
theorem acyclic_iff_nonneg_cocircuits (l : List E) (hl : ∀ e, e ∈ l) :
    M.Acyclic ↔ ∀ e, ∃ X, M.IsCocircuit X ∧ (∀ f, 0 ≤ X f) ∧ X e = 1 :=
  ⟨fun ha e => ha.nonneg_cocircuit l hl e, acyclic_of_nonneg_cocircuits⟩

end Chirotope3

end InvolutionCenter
