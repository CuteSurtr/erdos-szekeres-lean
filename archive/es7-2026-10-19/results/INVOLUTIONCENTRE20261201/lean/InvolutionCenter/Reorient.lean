import InvolutionCenter.General

/-!
# Acyclicity of the extension cannot be dropped

Reorienting the new element of a fixed extension gives another extension in which the involution
fixes the new element and preserves all signs.  It is not acyclic.
-/

namespace InvolutionCenter

variable {E : Type*} {M : Chirotope3 E} {h : E → E}

/-- The sign change at the new element. -/
def flip : Option E → SignType
  | none => -1
  | some _ => 1

private theorem flip_ne_zero (a : Option E) : flip a ≠ 0 := by
  rcases a with _ | a
  · exact (by decide : (-1 : SignType) ≠ 0)
  · exact (by decide : (1 : SignType) ≠ 0)

private theorem r1 : ∀ F p p₁ p₂ p₃ : SignType, F ≠ 0 → (0 ≤ p₁ → 0 ≤ p₂ → 0 ≤ p₃ → 0 ≤ p) →
    (0 ≤ -p₁ → 0 ≤ -p₂ → 0 ≤ -p₃ → 0 ≤ -p) → 0 ≤ F * p₁ → 0 ≤ F * p₂ → 0 ≤ F * p₃ →
    0 ≤ F * p := by
  intro F p p₁ p₂ p₃ hF h1 h2
  rcases sign_cases F with rfl | rfl | rfl
  · exact absurd rfl hF
  · rw [mul_comm 1 p₁, mul_comm 1 p₂, mul_comm 1 p₃, mul_comm 1 p, mul_one, mul_one, mul_one,
      mul_one]
    exact h1
  · have k : ∀ x : SignType, -1 * x = -x := by decide
    rw [k, k, k, k]
    exact h2

/-- The chirotope with the new element reoriented. -/
def Chirotope3.reorient (N : Chirotope3 (Option E)) : Chirotope3 (Option E) where
  χ a b c := flip a * flip b * flip c * N.χ a b c
  nonzero := by
    obtain ⟨a, b, c, habc⟩ := N.nonzero
    exact ⟨a, b, c, mul_ne_zero (mul_ne_zero (mul_ne_zero (flip_ne_zero a) (flip_ne_zero b))
      (flip_ne_zero c)) habc⟩
  swap12 a b c := by
    rw [N.swap12 a b c, mul_neg, mul_comm (flip b) (flip a)]
  swap23 a b c := by
    rw [N.swap23 a b c, mul_neg, mul_assoc (flip a), mul_comm (flip c), ← mul_assoc]
  exchange x₁ x₂ x₃ y₁ y₂ y₃ := by
    have e1 := N.exchange x₁ x₂ x₃ y₁ y₂ y₃
    have e2 := N.exchange x₁ x₃ x₂ y₁ y₂ y₃
    rw [N.swap23 y₁ x₂ x₃, N.swap23 y₂ x₂ x₃, N.swap23 y₃ x₂ x₃, N.swap23 x₁ x₂ x₃, neg_mul,
      neg_mul, neg_mul, neg_mul] at e2
    have F0 : flip x₁ * flip x₂ * flip x₃ * (flip y₁ * flip y₂ * flip y₃) ≠ 0 :=
      mul_ne_zero (mul_ne_zero (mul_ne_zero (flip_ne_zero _) (flip_ne_zero _)) (flip_ne_zero _))
        (mul_ne_zero (mul_ne_zero (flip_ne_zero _) (flip_ne_zero _)) (flip_ne_zero _))
    have key := r1 _ _ _ _ _ F0 e1 e2
    have c1 : flip y₁ * flip x₂ * flip x₃ * N.χ y₁ x₂ x₃ * (flip x₁ * flip y₂ * flip y₃ *
        N.χ x₁ y₂ y₃) = flip x₁ * flip x₂ * flip x₃ * (flip y₁ * flip y₂ * flip y₃) *
        (N.χ y₁ x₂ x₃ * N.χ x₁ y₂ y₃) := by ac_rfl
    have c2 : flip y₂ * flip x₂ * flip x₃ * N.χ y₂ x₂ x₃ * (flip y₁ * flip x₁ * flip y₃ *
        N.χ y₁ x₁ y₃) = flip x₁ * flip x₂ * flip x₃ * (flip y₁ * flip y₂ * flip y₃) *
        (N.χ y₂ x₂ x₃ * N.χ y₁ x₁ y₃) := by ac_rfl
    have c3 : flip y₃ * flip x₂ * flip x₃ * N.χ y₃ x₂ x₃ * (flip y₁ * flip y₂ * flip x₁ *
        N.χ y₁ y₂ x₁) = flip x₁ * flip x₂ * flip x₃ * (flip y₁ * flip y₂ * flip y₃) *
        (N.χ y₃ x₂ x₃ * N.χ y₁ y₂ x₁) := by ac_rfl
    have c4 : flip x₁ * flip x₂ * flip x₃ * N.χ x₁ x₂ x₃ * (flip y₁ * flip y₂ * flip y₃ *
        N.χ y₁ y₂ y₃) = flip x₁ * flip x₂ * flip x₃ * (flip y₁ * flip y₂ * flip y₃) *
        (N.χ x₁ x₂ x₃ * N.χ y₁ y₂ y₃) := by ac_rfl
    rw [c1, c2, c3, c4]
    exact key

theorem Chirotope3.reorient_extends {N : Chirotope3 (Option E)} (hN : N.Extends M) :
    N.reorient.Extends M := by
  intro a b c
  show (1 : SignType) * 1 * 1 * N.χ (some a) (some b) (some c) = M.χ a b c
  rw [hN, mul_one, mul_one, mul_comm, mul_one]

theorem Chirotope3.reorient_preserves {N : Chirotope3 (Option E)}
    (hfix : N.Preserves (Option.map h)) : N.reorient.Preserves (Option.map h) := by
  have e : ∀ a : Option E, flip (Option.map h a) = flip a := fun a => by
    rcases a with _ | a <;> rfl
  intro a b c
  show flip (Option.map h a) * flip (Option.map h b) * flip (Option.map h c) *
    N.χ (Option.map h a) (Option.map h b) (Option.map h c) = _
  rw [e, e, e, hfix]
  rfl

/-- Without acyclicity of the extension, the fixed extension is never unique: besides the fixed
extension of the theorem there is another extension of `M` in which the involution fixes the new
element and preserves all signs, and it is not acyclic. -/
theorem SignInvolution.not_unique_without_acyclicity (H : SignInvolution M h)
    (hm : ∃ p q, M.χ p (h p) q ≠ 0) : ∃ N N' : Chirotope3 (Option E), N ≠ N' ∧
      (N.Extends M ∧ N.Preserves (Option.map h) ∧ N.Acyclic) ∧
      (N'.Extends M ∧ N'.Preserves (Option.map h) ∧ ¬ N'.Acyclic) := by
  obtain ⟨N, n1, n2, n3, n4⟩ := H.exists_extension hm
  have hne : N ≠ N.reorient := by
    intro e
    obtain ⟨p, q, hpq⟩ := hm
    have e' : N.χ none (some p) (some q) =
        -1 * 1 * 1 * N.χ none (some p) (some q) :=
      congrArg (fun K : Chirotope3 (Option E) => K.χ none (some p) (some q)) e
    have k : ∀ x : SignType, x = -1 * 1 * 1 * x → x = 0 := by decide
    have z := k _ e'
    rw [← N.cyc none (some p) (some q), H.sign_formula ⟨p, q, hpq⟩ n1 n2 n3] at z
    rw [swap_image M h, z, neg_zero] at hpq
    exact hpq rfl
  refine ⟨N, N.reorient, hne, ⟨n1, n3, n2⟩, Chirotope3.reorient_extends n1,
    Chirotope3.reorient_preserves n3, fun hac => hne ?_⟩
  exact (n4 N.reorient (Chirotope3.reorient_extends n1) hac
    (Or.inl (Chirotope3.reorient_preserves n3))).symm

end InvolutionCenter
