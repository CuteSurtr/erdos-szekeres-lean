import OrbitNAE.Main
import OrbitNAE.Sets
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Set.Finite.Basic

/-!
# From a point set with a sign automorphism of order three to a labelled family

A fixed-point-free self-map `τ` with `τ ∘ τ ∘ τ = id` of a finite set with `3m` elements has `m` orbits of three
elements, so the set can be indexed by `Fin m × ZMod 3` with `τ` as the shift of the second index
(`orbit_equiv`). For point sets this gives a family to which the theorems on families apply (`set_family`,
`thirty_three_points`).
-/

namespace OrbitNAE

open ErdosSzekeres (orient GeneralPosition)

section Iterates

variable {ι : Type*} {τ : ι → ι}

theorem iter_succ (h3 : ∀ x, τ (τ (τ x)) = x) (w : ι) (i : ZMod 3) :
    τ^[(i + 1).val] w = τ (τ^[i.val] w) := by
  rcases zmod3_cases i with rfl | rfl | rfl
  · rfl
  · rfl
  · exact (h3 w).symm

theorem iter_add (h3 : ∀ x, τ (τ (τ x)) = x) (w : ι) (i j : ZMod 3) :
    τ^[i.val] (τ^[j.val] w) = τ^[(i + j).val] w := by
  rcases zmod3_cases i with rfl | rfl | rfl
  · rw [zero_add]; rfl
  · rw [add_comm, iter_succ h3]; rfl
  · have e : (2 : ZMod 3) + j = j + 1 + 1 := by rw [zmod3_11, add_comm]
    rw [e, iter_succ h3, iter_succ h3]; rfl

theorem iter_inj (h3 : ∀ x, τ (τ (τ x)) = x) (hfree : ∀ x, τ x ≠ x) (w : ι) (i j : ZMod 3)
    (h : τ^[i.val] w = τ^[j.val] w) : i = j := by
  have h2ne : ∀ w, τ (τ w) ≠ w := fun w h => hfree w (by
    have h' := congrArg τ h
    rw [h3] at h'
    exact h'.symm)
  have key : ∀ k : ZMod 3, τ^[k.val] w = w → k = 0 := by
    intro k hk
    rcases zmod3_cases k with rfl | rfl | rfl
    · rfl
    · exact absurd (show τ w = w from hk) (hfree w)
    · exact absurd (show τ (τ w) = w from hk) (h2ne w)
  have h' := congrArg (τ^[(-j).val]) h
  rw [iter_add h3, iter_add h3, neg_add_cancel] at h'
  have h0 := key (-j + i) h'
  have : i = j := by
    have := congrArg (fun t => j + t) h0
    simpa using this
  exact this

/-- **Orbits of size three.** -/
theorem orbit_equiv [Fintype ι] (h3 : ∀ x, τ (τ (τ x)) = x) (hfree : ∀ x, τ x ≠ x) {m : ℕ}
    (hcard : Fintype.card ι = 3 * m) :
    ∃ e : Fin m × ZMod 3 ≃ ι, ∀ a i, e (a, i + 1) = τ (e (a, i)) := by
  classical
  let r : Setoid ι :=
    { r := fun x y => ∃ j : ZMod 3, τ^[j.val] x = y
      iseqv :=
        { refl := fun x => ⟨0, rfl⟩
          symm := fun {x y} h => by
            obtain ⟨j, hj⟩ := h
            refine ⟨-j, ?_⟩
            rw [← hj, iter_add h3, neg_add_cancel]
            rfl
          trans := fun {x y z} h h' => by
            obtain ⟨j, hj⟩ := h
            obtain ⟨k, hk⟩ := h'
            refine ⟨k + j, ?_⟩
            rw [← hk, ← hj]
            exact (iter_add h3 x k j).symm } }
  let f : Quotient r × ZMod 3 → ι := fun x => τ^[x.2.val] x.1.out
  have hf : Function.Bijective f := by
    constructor
    · rintro ⟨q, i⟩ ⟨q', j⟩ h
      have h' : τ^[i.val] q.out = τ^[j.val] q'.out := h
      have hq : q = q' := by
        rw [← Quotient.out_eq q, ← Quotient.out_eq q']
        apply Quotient.sound
        show ∃ k : ZMod 3, τ^[k.val] q.out = q'.out
        refine ⟨-j + i, ?_⟩
        rw [← iter_add h3, h', iter_add h3, neg_add_cancel]
        rfl
      subst hq
      rw [iter_inj h3 hfree _ i j h']
    · intro y
      obtain ⟨j, hj⟩ : ∃ j : ZMod 3, τ^[j.val] (Quotient.mk r y).out = y := Quotient.mk_out (s := r) y
      exact ⟨(Quotient.mk r y, j), hj⟩
  let E : Quotient r × ZMod 3 ≃ ι := Equiv.ofBijective f hf
  have hQ : Fintype.card (Quotient r) = m := by
    have h1 := Fintype.card_congr E
    rw [Fintype.card_prod, ZMod.card, hcard] at h1
    omega
  let g : Fin m ≃ Quotient r := (Fintype.equivFinOfCardEq hQ).symm
  refine ⟨(g.prodCongr (Equiv.refl (ZMod 3))).trans E, fun a i => ?_⟩
  show τ^[(i + 1).val] (g a).out = τ (τ^[i.val] (g a).out)
  exact iter_succ h3 _ i

end Iterates

/-- **Point sets.** A finite set of `3m` points in general position with a fixed-point-free self-map `τ`,
`τ ∘ τ ∘ τ = id`, that preserves all orientation signs is, in a suitable order, a family
`p : Fin m → ZMod 3 → Point` in general position with shift-invariant signs, where `τ` is the shift. -/
theorem set_family {m : ℕ} (S : Finset ErdosSzekeres.Point) (hS : GeneralPosition S)
    (hcard : S.card = 3 * m) (τ : S → S) (h3 : ∀ x, τ (τ (τ x)) = x) (hfree : ∀ x, τ x ≠ x)
    (hτ : ∀ x y z : S, SignType.sign (orient (τ x : Point) (τ y : Point) (τ z : Point)) =
      SignType.sign (orient (x : Point) (y : Point) (z : Point))) :
    ∃ p : Fin m → ZMod 3 → Point, GenPos p ∧ ShiftInvariant p ∧
      Function.Injective (fun x : Fin m × ZMod 3 => p x.1 x.2) ∧
      Set.range (fun x : Fin m × ZMod 3 => p x.1 x.2) = (S : Set Point) ∧
      ∀ a i, ∃ h : p a i ∈ S, p a (i + 1) = τ ⟨p a i, h⟩ := by
  obtain ⟨e, he⟩ := orbit_equiv (ι := S) h3 hfree (m := m) (by rw [Fintype.card_coe, hcard])
  rw [ErdosSzekeres.generalPosition_iff_orient_ne_zero] at hS
  have hinj : Function.Injective (fun x : Fin m × ZMod 3 => ((e (x.1, x.2) : S) : Point)) := by
    intro x y h
    have h1 : e (x.1, x.2) = e (y.1, y.2) := Subtype.ext h
    exact e.injective h1
  refine ⟨fun a i => (e (a, i) : Point), ?_, ?_, hinj, ?_, ?_⟩
  · intro x y z hxy hxz hyz
    exact hS _ (e (x.1, x.2)).2 _ (e (y.1, y.2)).2 _ (e (z.1, z.2)).2 (fun h => hxy (hinj h))
      (fun h => hxz (hinj h)) (fun h => hyz (hinj h))
  · intro a b c i j k
    show SignType.sign (orient (e (a, i + 1) : Point) (e (b, j + 1) : Point) (e (c, k + 1) : Point)) = _
    rw [he, he, he]
    exact hτ _ _ _
  · ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact (e (y.1, y.2)).2
    · intro hx
      refine ⟨e.symm ⟨x, hx⟩, ?_⟩
      show ((e (e.symm ⟨x, hx⟩) : S) : Point) = x
      rw [Equiv.apply_symm_apply]
  · intro a i
    refine ⟨(e (a, i)).2, ?_⟩
    exact congrArg (fun t : S => (t : Point)) (he a i)

/-- **33 points.** For a set of 33 points in general position with a fixed-point-free orientation-preserving
self-map of order three there is a labelling (orbits `0, …, 10`, the map is the rotation of the labels) such
that every assignment that reads the orientations satisfies the 990 clauses of the file. -/
theorem thirty_three_points (S : Finset ErdosSzekeres.Point) (hS : GeneralPosition S)
    (hcard : S.card = 33) (τ : S → S) (h3 : ∀ x, τ (τ (τ x)) = x) (hfree : ∀ x, τ x ≠ x)
    (hτ : ∀ x y z : S, SignType.sign (orient (τ x : Point) (τ y : Point) (τ z : Point)) =
      SignType.sign (orient (x : Point) (y : Point) (z : Point))) :
    ∃ p : Fin 11 → ZMod 3 → Point,
      Set.range (fun x : Fin 11 × ZMod 3 => p x.1 x.2) = (S : Set Point) ∧
      (∀ a i, ∃ h : p a i ∈ S, p a (i + 1) = τ ⟨p a i, h⟩) ∧
      Reads p (geoVal p) ∧
      ∀ val : ℕ → Prop, Reads p val → ∀ cl ∈ clauses 11, ∃ l ∈ cl, LitTrue val l := by
  obtain ⟨p, hgp, hinv, -, hrange, hp⟩ := set_family (m := 11) S hS hcard τ h3 hfree hτ
  exact ⟨p, hrange, hp, geoVal_reads hgp hinv, clauses_true hgp hinv⟩

end OrbitNAE
