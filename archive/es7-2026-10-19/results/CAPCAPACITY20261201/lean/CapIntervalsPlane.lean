import CapParentPlane
import CapIntervals

/-!
# Linear order and hull membership of an antichain in the plane
-/

namespace ErdosSzekeres.CapOrbit

open ErdosSzekeres

/-- **Linear order and hull membership.** Pairwise incomparable noncentral orbits of a heptagon-free set carry a strict linear
order such that the middle one of three lies in the hull of the outer two; and a point of the set that lies in some member of
the antichain lies in the hull of two members `x, z` exactly when it lies in `x`, in `z` or in a member between them. If `S`
represents all maximal orbits, every point of the set lies in some member. -/
theorem antichain_hull_membership (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, T.R p ∈ P) (h7 : ¬ HasConvexNGon 7 P) (S : Finset Point) (hS : S ⊆ P)
    (h0 : (0 : Point) ∉ S) (hinc : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → y ∉ H1 T x) :
    ∃ lt : Point → Point → Prop, (∀ x ∈ S, ¬ lt x x) ∧
      (∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, lt x y → lt y z → lt x z) ∧
      (∀ x ∈ S, ∀ y ∈ S, x ≠ y → lt x y ∨ lt y x) ∧
      (∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, lt x y → lt y z → y ∈ H2 T x z) ∧
      ∀ x ∈ S, ∀ z ∈ S, lt x z → ∀ w ∈ P, (∃ m ∈ S, w ∈ H1 T m) →
        (w ∈ H2 T x z ↔ ∃ y ∈ S, (y = x ∨ y = z ∨ (lt x y ∧ lt y z)) ∧ w ∈ H1 T y) := by
  have hm : ∀ x ∈ S.toList, (hullGeo T P hgp hR h7).mem x ∧
      (hullGeo T P hgp hR h7).Pos (hullGeo T P hgp hR h7).O x ((hullGeo T P hgp hR h7).R x) := by
    intro x hx
    have hx' := Finset.mem_toList.mp hx
    exact ⟨hS hx', T.pos x (fun e => h0 (by rw [← e]; exact hx'))⟩
  have hp : S.toList.Pairwise (Incomp (hullGeo T P hgp hR h7)) := by
    refine List.Pairwise.imp_of_mem (R := (· ≠ ·)) ?_ S.nodup_toList
    intro x y hx hy hne
    have hx' := Finset.mem_toList.mp hx
    have hy' := Finset.mem_toList.mp hy
    exact ⟨hinc x hx' y hy' hne, hinc y hy' x hx' (Ne.symm hne)⟩
  obtain ⟨lt, k1, k2, k3, k4⟩ := antichain_linear_order (G := hullGeo T P hgp hR h7) S.toList hm hp
  have mS : ∀ {x}, x ∈ S → x ∈ S.toList := fun h => Finset.mem_toList.mpr h
  refine ⟨lt, fun x hx => k1 x (mS hx), fun x hx y hy z hz => k2 x (mS hx) y (mS hy) z (mS hz),
    fun x hx y hy => k3 x (mS hx) y (mS hy), fun x hx y hy z hz p q => k4 x (mS hx) y (mS hy) z (mS hz) p q, ?_⟩
  intro x hx z hz hxz w hw hmw
  obtain ⟨m, hmS, hwm⟩ := hmw
  have h := hull_membership (G := hullGeo T P hgp hR h7) S.toList hm hp lt k3 k1 k2 k4 (x := x) (z := z) (w := w)
    (mS hx) (mS hz) hxz hw ⟨m, mS hmS, hwm⟩
  constructor
  · intro hh
    obtain ⟨y, hy, hc, hyw⟩ := h.1 hh
    exact ⟨y, Finset.mem_toList.mp hy, hc, hyw⟩
  · rintro ⟨y, hy, hc, hyw⟩
    exact h.2 ⟨y, mS hy, hc, hyw⟩

#print axioms antichain_hull_membership

end ErdosSzekeres.CapOrbit
