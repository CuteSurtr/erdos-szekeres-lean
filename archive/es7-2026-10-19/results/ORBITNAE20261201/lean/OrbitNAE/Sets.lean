import OrbitNAE.Family
import ErdosSzekeres.OrientationGeometry

/-!
# Finite sets in general position

The order-three theorem for a finite set of points, with the definition `ErdosSzekeres.GeneralPosition`
(no three different points of the set are collinear in the sense of Mathlib).
-/

namespace OrbitNAE

open ErdosSzekeres (orient GeneralPosition)

/-- The points of this development are the points of the library. -/
theorem point_eq : Point = ErdosSzekeres.Point := rfl

/-- **Finite sets.** `S` is a finite set of points of the plane in general position (no three on a line) and
`τ` a self-map of `S` without fixed points, with `τ ∘ τ ∘ τ = id`, which preserves all orientation signs.
Then every three different orbits satisfy the three not-all-equal conditions. -/
theorem order_three_set (S : Finset ErdosSzekeres.Point) (hS : GeneralPosition S) (τ : S → S)
    (h3 : ∀ x, τ (τ (τ x)) = x) (hfree : ∀ x, τ x ≠ x)
    (hτ : ∀ x y z : S, SignType.sign (orient (τ x : Point) (τ y : Point) (τ z : Point)) =
      SignType.sign (orient (x : Point) (y : Point) (z : Point)))
    {x y z : S} (hxy : ∀ n : ℕ, τ^[n] x ≠ y) (hxz : ∀ n : ℕ, τ^[n] x ≠ z)
    (hyz : ∀ n : ℕ, τ^[n] y ≠ z) (s : ZMod 3) :
    ¬ ∃ ε : SignType, ∀ j : ZMod 3,
      SignType.sign (orient (x : Point) (τ^[j.val] y : Point) (τ^[(s - j).val] z : Point)) = ε := by
  rw [ErdosSzekeres.generalPosition_iff_orient_ne_zero] at hS
  refine order_three_nae (fun x : S => (x : Point)) ?_ τ h3 hfree hτ hxy hxz hyz s
  intro u v t huv hut hvt
  exact hS u u.2 v v.2 t t.2 (fun h => huv (Subtype.ext h)) (fun h => hut (Subtype.ext h))
    (fun h => hvt (Subtype.ext h))

end OrbitNAE
