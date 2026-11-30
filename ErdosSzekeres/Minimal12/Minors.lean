import ErdosSzekeres.Minimal12.Projective
import ErdosSzekeres.Minimal12.Combinatorics

/-! Explicit determinant representations for the restrictions of every
contraction. A rank-three uniform sign table has independent contraction
prefixes of length zero, one, two or three. After a basis is contracted,
every remaining element is a loop. -/

namespace ErdosSzekeres.Minimal12

/-- An ordered basis for the contracted set, with the remaining labels kept
in any subset. The order fixes the sign convention of a contraction. -/
inductive ContractedBasis where
  | empty
  | one (a : Vertex)
  | two (a b : Vertex) (hab : a ≠ b)
  | three (a b c : Vertex) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)

/-- Integer representations of the contracted bracket table in ranks 3, 2,
1 and 0. In rank zero the empty determinant is 1 and its orientation is a
single global sign. -/
def IntegralMinor (s : Set Vertex) : ContractedBasis → Prop
  | .empty => ∃ p : Vertex → Fin 3 → ℤ, ∀ a ∈ s, ∀ b ∈ s, ∀ c ∈ s,
      (bracket₃ (p a) (p b) (p c)).sign = chi ⟨a,b,c⟩
  | .one a => ∃ p : Vertex → ℤ × ℤ, ∀ b ∈ s, ∀ c ∈ s, (det₂ (p b) (p c)).sign = chi ⟨a,b,c⟩
  | .two a b _ => ∃ p : Vertex → ℤ, ∀ c ∈ s, (p c).sign = chi ⟨a,b,c⟩
  | .three a b c _ _ _ => ∃ orientation : ℤ,
      (orientation = 1 ∨ orientation = -1) ∧ orientation * (1 : ℤ) = chi ⟨a,b,c⟩

private theorem homogenize (p q r : Fin 2 → ℤ) :
    bracket₃ ![1,p 0,p 1] ![1,q 0,q 1] ![1,r 0,r 1] = orient p q r := by
  simp [bracket₃,orient]
  ring

private theorem sign_entry : ∀ a b c : Vertex, (chi ⟨a,b,c⟩).sign = chi ⟨a,b,c⟩ := by decide +kernel

/-- Every proper minor has an integral determinant representation. This
allows every deletion set after a contraction and every proper restriction
when no point is contracted. -/
theorem proper_minors_integral (s : Set Vertex) (basis : ContractedBasis)
    (proper : basis = .empty → s ≠ Set.univ) : IntegralMinor s basis := by
  cases basis with
  | empty =>
    obtain ⟨v,hv⟩ : ∃ v : Vertex, v ∉ s := by
      by_contra! h; exact proper rfl (Set.eq_univ_of_forall h)
    have other {i : Vertex} (hi : i ∈ s) : i ≠ v := fun h => hv (h ▸ hi)
    refine ⟨fun i => ![1,deletionPoint v i 0,deletionPoint v i 1],?_⟩
    intro a ha b hb c hc
    rw [homogenize]
    exact deletion_determinants v a b c (other ha) (other hb) (other hc)
  | one a => exact ⟨contractionVector a,fun b _ c _ => contractions_realized a b c⟩
  | two a b _ => exact ⟨fun c => chi ⟨a,b,c⟩,fun c _ => sign_entry a b c⟩
  | three a b c ab ac bc =>
    refine ⟨chi ⟨a,b,c⟩,?_,mul_one _⟩
    simp [chi,ab,ac,bc]

end ErdosSzekeres.Minimal12
