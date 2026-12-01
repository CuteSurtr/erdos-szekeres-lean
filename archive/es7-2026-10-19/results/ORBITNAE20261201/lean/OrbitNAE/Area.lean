import OrbitNAE.Family
import Mathlib.Tactic.LinearCombination

/-!
# Geometric rotations: balanced signed areas

For an actual linear map `R` of order three (trace `-1`, determinant `1`; for instance the rotation by 120 degrees
about the origin) the three determinants of a phase have the sum zero. This is the identity from which the clauses
were first derived. The main theorem does not use it and holds without such a map.
-/

namespace OrbitNAE

open ErdosSzekeres (orient)

/-- **Balanced areas.** `R` is linear with trace `-1` and determinant `1`. For all vectors `a, b, c` and every
`s = 0, 1, 2` the sum of the determinants of `a, R^j b, R^(s-j) c` over `j = 0, 1, 2` is zero. -/
theorem area_balance (α β γ δ : ℝ) (htr : α + δ = -1) (hdet : α * δ - β * γ = 1) (a b c : Point) :
    let R := affineMap α β γ δ 0 0
    orient a b c + orient a (R b) (R (R c)) + orient a (R (R b)) (R c) = 0 ∧
    orient a b (R c) + orient a (R b) c + orient a (R (R b)) (R (R c)) = 0 ∧
    orient a b (R (R c)) + orient a (R b) (R c) + orient a (R (R b)) c = 0 := by
  intro R
  have h0 : ∀ t : Point, R t 0 = α * t 0 + β * t 1 := fun t => by
    show α * t 0 + β * t 1 + 0 = _
    ring
  have h1 : ∀ t : Point, R t 1 = γ * t 0 + δ * t 1 := fun t => by
    show γ * t 0 + δ * t 1 + 0 = _
    ring
  -- `R ∘ R = -id - R`
  have r0 : ∀ t : Point, R (R t) 0 = -t 0 - R t 0 := fun t => by
    rw [h0 (R t), h0 t, h1 t]
    linear_combination (α * t 0 + β * t 1) * htr - t 0 * hdet
  have r1 : ∀ t : Point, R (R t) 1 = -t 1 - R t 1 := fun t => by
    rw [h1 (R t), h0 t, h1 t]
    linear_combination (γ * t 0 + δ * t 1) * htr - t 1 * hdet
  -- the determinant and the trace
  have e1 : R b 0 * R c 1 - R b 1 * R c 0 = b 0 * c 1 - b 1 * c 0 := by
    rw [h0, h0, h1, h1]
    linear_combination (b 0 * c 1 - b 1 * c 0) * hdet
  have e2 : (R b 0 * c 1 - R b 1 * c 0) + (b 0 * R c 1 - b 1 * R c 0) = -(b 0 * c 1 - b 1 * c 0) := by
    rw [h0, h0, h1, h1]
    linear_combination (b 0 * c 1 - b 1 * c 0) * htr
  unfold orient
  refine ⟨?_, ?_, ?_⟩
  · rw [r0 b, r0 c, r1 b, r1 c]
    linear_combination (-2) * e1 - e2
  · rw [r0 b, r0 c, r1 b, r1 c]
    linear_combination e1 + 2 * e2
  · rw [r0 b, r0 c, r1 b, r1 c]
    linear_combination e1 - e2

end OrbitNAE
