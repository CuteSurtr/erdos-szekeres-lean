import SixfoldExtremal

/-! # The rotation of this development and the rotation of the public records

`sixtyDegreeTurn o` (this development) equals `rotAbout o (2π/6)` (records LAYERLEAN and ENCBLEAN/geo, theorem
`EncB.Geo.sixfold_es8`), and a finite set that is closed under the rotation of order six in one direction is closed
under the other one. New file of 1 December 2026; standard axioms only. -/

set_option autoImplicit false

namespace HistoricalSixfoldAngles
open ErdosSzekeres

/-- Rotation about `c` by the angle `θ`, in coordinates. Verbatim the definition of LAYERLEAN and ENCBLEAN/geo. -/
noncomputable def rotAbout (c : Point) (θ : ℝ) (p : Point) : Point :=
  ![c 0 + Real.cos θ * (p 0 - c 0) - Real.sin θ * (p 1 - c 1),
    c 1 + Real.sin θ * (p 0 - c 0) + Real.cos θ * (p 1 - c 1)]

theorem sixtyDegreeTurn_eq_rotAbout (o : Point) : sixtyDegreeTurn o = rotAbout o (2 * Real.pi / 6) := by
  have h : 2 * Real.pi / 6 = Real.pi / 3 := by ring
  funext p
  simp only [sixtyDegreeTurn, rotAbout, h]

theorem rotAbout_five_sixths (o p : Point) :
    rotAbout o (2 * Real.pi / 6) (rotAbout o (2 * Real.pi * 5 / 6) p) = p := by
  have a : 2 * Real.pi / 6 = Real.pi / 3 := by ring
  have b : 2 * Real.pi * 5 / 6 = 2 * Real.pi - Real.pi / 3 := by ring
  have h : Real.sin (Real.pi/3) ^ 2 + Real.cos (Real.pi/3) ^ 2 = 1 := Real.sin_sq_add_cos_sq _
  ext i
  fin_cases i
  · simp only [rotAbout, a, b, Real.cos_two_pi_sub, Real.sin_two_pi_sub, Fin.zero_eta, Fin.isValue,
      Matrix.cons_val_zero, Matrix.cons_val_one]
    linear_combination (p 0 - o 0) * h
  · simp only [rotAbout, a, b, Real.cos_two_pi_sub, Real.sin_two_pi_sub, Fin.mk_one, Fin.isValue,
      Matrix.cons_val_zero, Matrix.cons_val_one]
    linear_combination (p 1 - o 1) * h

/-- A finite set closed under `f` is closed under a left inverse of `f`. -/
theorem closed_under_inverse {S : Finset Point} {f g : Point → Point} (hf : ∀ p ∈ S, f p ∈ S)
    (hgf : ∀ p, g (f p) = p) : ∀ p ∈ S, g p ∈ S := by
  classical
  have inj : Function.Injective f := Function.LeftInverse.injective hgf
  have img : S.image f = S := Finset.eq_of_subset_of_card_le
    (fun y hy => by obtain ⟨z, hz, rfl⟩ := Finset.mem_image.1 hy; exact hf z hz)
    (by rw [Finset.card_image_of_injective _ inj])
  intro p hp
  rw [← img] at hp
  obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hp
  rw [hgf]
  exact hq

/-- Closed under a rotation of order six in either direction (by `2π/6` or by `2π·5/6`). -/
def ClosedOfOrderSix (S : Finset Point) (o : Point) : Prop :=
  (∀ p ∈ S, rotAbout o (2 * Real.pi / 6) p ∈ S) ∨ (∀ p ∈ S, rotAbout o (2 * Real.pi * 5 / 6) p ∈ S)

theorem closed_of_order_six {S : Finset Point} {o : Point} (h : ClosedOfOrderSix S o) :
    ∀ p ∈ S, sixtyDegreeTurn o p ∈ S := by
  rw [sixtyDegreeTurn_eq_rotAbout]
  rcases h with h | h
  · exact h
  · exact closed_under_inverse h (rotAbout_five_sixths o)

/-- Sizes of octagon-free general-position sets invariant under some rotation of order six. -/
def orderSixAvoidingSizes : Set Nat :=
  {n | ∃ (S : Finset Point) (o : Point), S.card = n ∧ GeneralPosition S ∧ ClosedOfOrderSix S o ∧ ¬ HasConvexNGon 8 S}

theorem orderSixAvoidingSizes_eq : orderSixAvoidingSizes = sixfoldAvoidingSizes := by
  ext n
  constructor
  · rintro ⟨S, o, size, gp, closed, no⟩
    exact ⟨S, o, size, gp, closed_of_order_six closed, no⟩
  · rintro ⟨S, o, size, gp, closed, no⟩
    refine ⟨S, o, size, gp, Or.inl ?_, no⟩
    rw [← sixtyDegreeTurn_eq_rotAbout]
    exact closed

end HistoricalSixfoldAngles
