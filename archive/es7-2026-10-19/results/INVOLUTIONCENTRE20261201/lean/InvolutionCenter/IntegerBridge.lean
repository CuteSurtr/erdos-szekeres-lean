import InvolutionCenter.IntegerForm
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Logic.Equiv.Option
import Mathlib.Logic.ExistsUnique
import Mathlib.Algebra.Group.End

/-!
# The integer form with vectors of four signs

`IsAcyclic` of `IntegerForm.lean` written with the vector `![χ b c d, -χ a c d, χ a b d, -χ a b c]`,
as in the file from which the definitions are restated, and the theorem of `IntegerForm.lean` for
permutations.
-/

namespace InvolutionCenter

namespace IntegerForm

variable {E : Type*}

/-- Signs of the linear dependence of four elements, in the order `a, b, c, d`. -/
def circuit (χ : E → E → E → ℤ) (a b c d : E) : Fin 4 → ℤ :=
  ![χ b c d, -χ a c d, χ a b d, -χ a b c]

theorem isAcyclic_iff_circuit {χ : E → E → E → ℤ} : IsAcyclic χ ↔
    ∀ a b c d, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      (∃ i, 0 < circuit χ a b c d i) ∧ ∃ i, circuit χ a b c d i < 0 := by
  have key : ∀ (v : Fin 4 → ℤ) (P : ℤ → Prop),
      (∃ i, P (v i)) ↔ P (v 0) ∨ P (v 1) ∨ P (v 2) ∨ P (v 3) := by
    intro v P
    constructor
    · rintro ⟨i, hi⟩
      fin_cases i
      · exact Or.inl hi
      · exact Or.inr (Or.inl hi)
      · exact Or.inr (Or.inr (Or.inl hi))
      · exact Or.inr (Or.inr (Or.inr hi))
    · rintro (h | h | h | h)
      · exact ⟨0, h⟩
      · exact ⟨1, h⟩
      · exact ⟨2, h⟩
      · exact ⟨3, h⟩
  constructor
  · intro h a b c d h1 h2 h3 h4 h5 h6
    have e := h a b c d h1 h2 h3 h4 h5 h6
    exact ⟨(key _ (fun x => 0 < x)).mpr e.1, (key _ (fun x => x < 0)).mpr e.2⟩
  · intro h a b c d h1 h2 h3 h4 h5 h6
    have e := h a b c d h1 h2 h3 h4 h5 h6
    exact ⟨(key _ (fun x => 0 < x)).mp e.1, (key _ (fun x => x < 0)).mp e.2⟩

/-- **Existence and uniqueness, uniform case, integer form, for permutations.** -/
theorem existsUnique_fixed_extension {χ : E → E → E → ℤ} (hχ : IsChirotope χ) (hu : IsUniform χ)
    (ha : IsAcyclic χ) (h : Equiv.Perm E) (hinv : h * h = 1) (hne : h ≠ 1)
    (hpres : ∀ a b c, χ (h a) (h b) (h c) = χ a b c) :
    ∃! ψ : Option E → Option E → Option E → ℤ, IsChirotope ψ ∧ IsAcyclic ψ ∧
      (∀ a b c, ψ (some a) (some b) (some c) = χ a b c) ∧
      ∀ x y z, ψ (Equiv.optionCongr h x) (Equiv.optionCongr h y) (Equiv.optionCongr h z) =
        ψ x y z := by
  have hinv' : ∀ e, h (h e) = e := fun e => by
    have : (h * h) e = e := by rw [hinv]; rfl
    exact this
  have hne' : ∃ e, h e ≠ e := by
    by_contra hcon
    apply hne
    ext e
    by_contra he
    exact hcon ⟨e, he⟩
  obtain ⟨ψ, h1, h2, -⟩ := exists_unique_fixed_extension hχ hu ha hinv' hne' hpres
  exact ⟨ψ, h1, fun ψ' h' => h2 ψ' h'⟩

end IntegerForm

end InvolutionCenter
