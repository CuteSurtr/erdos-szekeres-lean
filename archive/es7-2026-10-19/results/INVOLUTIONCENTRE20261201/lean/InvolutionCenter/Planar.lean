import InvolutionCenter.Main
import Mathlib.Data.Sign.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Point configurations in the plane

A check of the definitions, not used in the proof of the theorem.  The orientation signs of a
planar point configuration (not all points on a line) form an acyclic chirotope in the sense of
`Chirotope.lean`.  If the configuration is centrally symmetric, then the extension of the theorem
is the configuration together with its centre of symmetry.
-/

namespace InvolutionCenter

section Planar

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {E : Type*}

/-- Twice the signed area of the triangle `A B C`. -/
def area (A B C : R × R) : R := (B.1 - A.1) * (C.2 - A.2) - (B.2 - A.2) * (C.1 - A.1)

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem area_swap12 (A B C : R × R) : area B A C = -area A B C := by unfold area; ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem area_swap23 (A B C : R × R) : area A C B = -area A B C := by unfold area; ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem area_sum (A B C D : R × R) :
    area B C D + -area A C D + area A B D + -area A B C = 0 := by unfold area; ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem area_exchange (x₁ x₂ x₃ y₁ y₂ y₃ : R × R) :
    area x₁ x₂ x₃ * area y₁ y₂ y₃ = area y₁ x₂ x₃ * area x₁ y₂ y₃ +
      area y₂ x₂ x₃ * area y₁ x₁ y₃ + area y₃ x₂ x₃ * area y₁ y₂ x₁ := by
  unfold area; ring

/-- The chirotope of a planar point configuration, not all of whose points lie on a line. -/
def planar (P : E → R × R) (hP : ∃ a b c, area (P a) (P b) (P c) ≠ 0) : Chirotope3 E where
  χ a b c := SignType.sign (area (P a) (P b) (P c))
  nonzero := by
    obtain ⟨a, b, c, h⟩ := hP
    exact ⟨a, b, c, sign_ne_zero.mpr h⟩
  swap12 a b c := by rw [area_swap12, Left.sign_neg]
  swap23 a b c := by rw [area_swap23, Left.sign_neg]
  exchange x₁ x₂ x₃ y₁ y₂ y₃ h1 h2 h3 := by
    rw [← sign_mul, sign_nonneg_iff] at h1 h2 h3 ⊢
    rw [area_exchange]
    exact add_nonneg (add_nonneg h1 h2) h3

theorem bal4_sign {x y z w : R} (h : x + y + z + w = 0) :
    Bal4 (SignType.sign x) (SignType.sign y) (SignType.sign z) (SignType.sign w) := by
  unfold Bal4
  simp only [sign_eq_one_iff, sign_eq_neg_one_iff, sign_eq_zero_iff]
  by_cases h1 : 0 < x ∨ 0 < y ∨ 0 < z ∨ 0 < w
  · by_cases h2 : x < 0 ∨ y < 0 ∨ z < 0 ∨ w < 0
    · exact Or.inr ⟨h1, h2⟩
    · exfalso
      simp only [not_or, not_lt] at h2
      obtain ⟨hx, hy, hz, hw⟩ := h2
      rcases h1 with h1 | h1 | h1 | h1 <;> linarith
  · simp only [not_or, not_lt] at h1
    obtain ⟨hx, hy, hz, hw⟩ := h1
    exact Or.inl ⟨by linarith, by linarith, by linarith, by linarith⟩

theorem planar_acyclic (P : E → R × R) (hP : ∃ a b c, area (P a) (P b) (P c) ≠ 0) :
    (planar P hP).Acyclic := by
  refine Chirotope3.acyclic_of_bal4 fun a b c d _ _ _ _ _ _ => ?_
  show Bal4 (SignType.sign (area (P b) (P c) (P d))) (-SignType.sign (area (P a) (P c) (P d)))
    (SignType.sign (area (P a) (P b) (P d))) (-SignType.sign (area (P a) (P b) (P c)))
  rw [← Left.sign_neg, ← Left.sign_neg]
  exact bal4_sign (area_sum _ _ _ _)

/-- Distinct points, not all on a line, form a simple chirotope. -/
theorem planar_simple (P : E → R × R) (hP : ∃ a b c, area (P a) (P b) (P c) ≠ 0)
    (hinj : Function.Injective P) : (planar P hP).Simple := by
  intro a b hab
  by_contra hcon
  have z : ∀ c, area (P a) (P b) (P c) = 0 := fun c => by
    by_contra hc
    exact hcon ⟨c, sign_ne_zero.mpr hc⟩
  obtain ⟨x, y, w, hxyw⟩ := hP
  apply hxyw
  have hne : (P b).1 - (P a).1 ≠ 0 ∨ (P b).2 - (P a).2 ≠ 0 := by
    by_contra hcon'
    simp only [not_or, not_not] at hcon'
    apply hab
    apply hinj
    exact Prod.ext (sub_eq_zero.mp hcon'.1).symm (sub_eq_zero.mp hcon'.2).symm
  have hx := z x
  have hy := z y
  have hw := z w
  unfold area at hx hy hw ⊢
  rcases hne with h | h
  · refine (mul_eq_zero.mp (?_ : ((P b).1 - (P a).1) * _ = 0)).resolve_left h
    linear_combination ((P w).1 - (P y).1) * hx + ((P x).1 - (P w).1) * hy +
      ((P y).1 - (P x).1) * hw
  · refine (mul_eq_zero.mp (?_ : ((P b).2 - (P a).2) * _ = 0)).resolve_left h
    linear_combination ((P w).2 - (P y).2) * hx + ((P x).2 - (P w).2) * hy +
      ((P y).2 - (P x).2) * hw

/-- A permutation realized by the point reflection at `o` preserves the chirotope. -/
theorem planar_preserves (P : E → R × R) (hP : ∃ a b c, area (P a) (P b) (P c) ≠ 0) (o : R × R)
    (h : E → E) (hr : ∀ e, (P (h e)).1 = 2 * o.1 - (P e).1 ∧ (P (h e)).2 = 2 * o.2 - (P e).2) :
    (planar P hP).Preserves h := by
  intro a b c
  have e : area (P (h a)) (P (h b)) (P (h c)) = area (P a) (P b) (P c) := by
    unfold area
    rw [(hr a).1, (hr a).2, (hr b).1, (hr b).2, (hr c).1, (hr c).2]
    ring
  show SignType.sign (area (P (h a)) (P (h b)) (P (h c))) =
    SignType.sign (area (P a) (P b) (P c))
  rw [e]

/-- **The centre of symmetry.**  If the point reflection at `o` induces the permutation `h` of the
points, then the configuration with the point `o` added is a fixed extension, so it is the
extension of the theorem. -/
theorem planar_fixedExtension (P : E → R × R) (hP : ∃ a b c, area (P a) (P b) (P c) ≠ 0)
    (o : R × R) (h : Equiv.Perm E)
    (hr : ∀ e, (P (h e)).1 = 2 * o.1 - (P e).1 ∧ (P (h e)).2 = 2 * o.2 - (P e).2)
    (hP' : ∃ a b c : Option E, area (a.elim o P) (b.elim o P) (c.elim o P) ≠ 0) :
    IsFixedExtension (planar P hP) h (planar (fun e : Option E => e.elim o P) hP') := by
  refine ⟨fun _ _ _ => rfl, planar_acyclic _ _, Or.inl ?_⟩
  refine planar_preserves _ _ o _ fun e => ?_
  rcases e with _ | e
  · constructor
    · show o.1 = 2 * o.1 - o.1
      ring
    · show o.2 = 2 * o.2 - o.2
      ring
  · exact hr e

/-- With the uniqueness theorem: every fixed extension of a centrally symmetric configuration of
distinct points is the configuration with its centre. -/
theorem planar_center (P : E → R × R) (hP : ∃ a b c, area (P a) (P b) (P c) ≠ 0)
    (hinj : Function.Injective P) (o : R × R) (h : Equiv.Perm E)
    (hr : ∀ e, (P (h e)).1 = 2 * o.1 - (P e).1 ∧ (P (h e)).2 = 2 * o.2 - (P e).2)
    (hne : h ≠ 1) {N : Chirotope3 (Option E)} (hN : IsFixedExtension (planar P hP) h N)
    (x y z : Option E) :
    N.χ x y z = SignType.sign (area (x.elim o P) (y.elim o P) (z.elim o P)) := by
  have hP' : ∃ a b c : Option E, area (a.elim o P) (b.elim o P) (c.elim o P) ≠ 0 := by
    obtain ⟨a, b, c, habc⟩ := hP
    exact ⟨some a, some b, some c, habc⟩
  have hinv : h * h = 1 := by
    ext e
    apply hinj
    show P (h (h e)) = P e
    refine Prod.ext ?_ ?_
    · rw [(hr _).1, (hr e).1]; ring
    · rw [(hr _).2, (hr e).2]; ring
  have key := (existsUnique_of_simple (planar P hP) (planar_simple P hP hinj)
    (planar_acyclic P hP) h hinv hne (planar_preserves P hP o h hr)).unique hN
    (planar_fixedExtension P hP o h hr hP')
  rw [key]
  rfl

end Planar

end InvolutionCenter
