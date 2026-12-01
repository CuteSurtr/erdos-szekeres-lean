import InvolutionCenter.Planar
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Prod
import Mathlib.GroupTheory.Perm.Basic

/-!
# Examples

Two small point configurations show that the hypotheses of the theorem can be satisfied, and a
third one that the theorem is false for the identity permutation.
-/

namespace InvolutionCenter

/-- A square. -/
def square : Fin 4 → ℤ × ℤ := ![(1, 0), (0, 1), (-1, 0), (0, -1)]

/-- The half-turn of the square. -/
def squareTurn : Equiv.Perm (Fin 4) := Equiv.swap 0 2 * Equiv.swap 1 3

theorem square_spans : ∃ a b c, area (square a) (square b) (square c) ≠ 0 :=
  ⟨0, 1, 2, by decide⟩

/-- The hypotheses of the uniform theorem hold for the square and its half-turn. -/
theorem square_hypotheses : (planar square square_spans).Uniform ∧
    (planar square square_spans).Acyclic ∧ squareTurn * squareTurn = 1 ∧ squareTurn ≠ 1 ∧
    (planar square square_spans).Preserves squareTurn := by
  refine ⟨?_, planar_acyclic _ _, by decide, by decide, ?_⟩
  · unfold Chirotope3.Uniform
    decide
  · refine planar_preserves _ _ (0, 0) _ ?_
    decide

/-- Six points, four of them on one line through the centre. -/
def cross : Fin 6 → ℤ × ℤ := ![(1, 0), (2, 0), (0, 1), (-1, 0), (-2, 0), (0, -1)]

/-- The half-turn of the six points. -/
def crossTurn : Equiv.Perm (Fin 6) := Equiv.swap 0 3 * (Equiv.swap 1 4 * Equiv.swap 2 5)

theorem cross_spans : ∃ a b c, area (cross a) (cross b) (cross c) ≠ 0 := ⟨0, 1, 2, by decide⟩

/-- The hypotheses of the simple theorem hold for six points which are not in general position. -/
theorem cross_hypotheses : (planar cross cross_spans).Simple ∧
    ¬ (planar cross cross_spans).Uniform ∧ (planar cross cross_spans).Acyclic ∧
    crossTurn * crossTurn = 1 ∧ (∀ e, crossTurn e ≠ e) ∧
    (planar cross cross_spans).Preserves crossTurn := by
  refine ⟨?_, ?_, planar_acyclic _ _, by decide, by decide, ?_⟩
  · unfold Chirotope3.Simple
    decide
  · intro hu
    exact hu 0 1 3 (by decide) (by decide) (by decide) (by decide)
  · refine planar_preserves _ _ (0, 0) _ ?_
    decide

/-- A triangle. -/
def triangle : Fin 3 → ℤ × ℤ := ![(0, 0), (1, 0), (0, 1)]

theorem triangle_spans : ∃ a b c, area (triangle a) (triangle b) (triangle c) ≠ 0 :=
  ⟨0, 1, 2, by decide⟩

/-- The theorem is false for the identity: the triangle has at least two acyclic extensions in
which the identity fixes the new element. -/
theorem identity_not_unique :
    ¬ ∃! N : Chirotope3 (Option (Fin 3)),
      IsFixedExtension (planar triangle triangle_spans) 1 N := by
  intro hN
  have fixed : ∀ z, IsFixedExtension (planar triangle triangle_spans) 1
      ((planar triangle triangle_spans).parallelCopy z) := fun z =>
    ⟨Chirotope3.parallelCopy_extends _ z, Chirotope3.parallelCopy_acyclic (planar_acyclic _ _) z,
      Or.inl (Chirotope3.parallelCopy_preserves (planar_acyclic _ _) (fun _ _ _ => rfl)
        (fun x => Chirotope3.self12 _ z x))⟩
  have e := hN.unique (fixed 0) (fixed 2)
  have e' : (planar triangle triangle_spans).χ 0 1 0 = (planar triangle triangle_spans).χ 0 1 2 :=
    congrArg (fun N : Chirotope3 (Option (Fin 3)) => N.χ (some 0) (some 1) none) e
  exact absurd e' (by decide)

end InvolutionCenter
