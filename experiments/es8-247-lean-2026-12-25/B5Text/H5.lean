import B5Text.Normal
import Tree.Model
import Tree.Frame

/-!
# Rule H5

`H5 c f`: the labels that enter one point are ordered by the slopes of their edges. `H5m c f`: the mirror form, for the labels that
leave one point. H5 is a property of the labels "7 - longest cap, 8 - longest cup that starts with the edge" of a configuration, not
of labelled systems in general. Here: the labels of a configuration (`H5.outLabel`), subsets, and
capacities that hold for the systems that obey the rule (`ValidH`).
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets ES301Rows ES8H3

namespace TwoCase

variable {n : ℕ}

def H5 (c : Configuration n) (f : Fin n → Fin n → ℕ × ℕ) : Prop :=
  ∀ x y z : Fin n, x < y → y < z →
    (c.cup x y z = true → (f y z).1 ≤ (f x z).1 ∧ (f x z).2 ≤ (f y z).2) ∧
    (c.cup x y z = false → (f x z).1 ≤ (f y z).1 ∧ (f y z).2 ≤ (f x z).2)

def H5m (c : Configuration n) (f : Fin n → Fin n → ℕ × ℕ) : Prop :=
  ∀ x y z : Fin n, x < y → y < z →
    (c.cup x y z = true → (f x z).1 ≤ (f x y).1 ∧ (f x y).2 ≤ (f x z).2) ∧
    (c.cup x y z = false → (f x y).1 ≤ (f x z).1 ∧ (f x z).2 ≤ (f x y).2)

/-- the forms of the rule by number, as in `Opt.h5` -/
def H5form (h : ℕ) (c : Configuration n) (f : Fin n → Fin n → ℕ × ℕ) : Prop := if h = 0 then True else if h = 1 then H5 c f else H5m c f

variable {c : Configuration n} {f : Fin n → Fin n → ℕ × ℕ}

/-! ### Subsets -/

theorem H5.restrict (H : H5 c f) (T : Finset (Fin n)) :
    H5 (Subsets.restrict c T) fun u v => f (T.orderEmbOfFin rfl u) (T.orderEmbOfFin rfl v) := fun x y z xy yz => by
  have m := (T.orderEmbOfFin rfl).strictMono
  rw [restrict_cup]; exact H _ _ _ (m xy) (m yz)

theorem H5m.restrict (H : H5m c f) (T : Finset (Fin n)) :
    H5m (Subsets.restrict c T) fun u v => f (T.orderEmbOfFin rfl u) (T.orderEmbOfFin rfl v) := fun x y z xy yz => by
  have m := (T.orderEmbOfFin rfl).strictMono
  rw [restrict_cup]; exact H _ _ _ (m xy) (m yz)

/-! ### The labels of a configuration -/

section
open ResidualRanks

theorem StartingPath.swap {cup : ℕ → ℕ → ℕ → Bool} {q : Bool} {x y z l : ℕ} (p : StartingPath n cup q x z l) (yz : y < z)
    (h : ∀ w, z < w → w < n → cup x z w = q → cup y z w = q) : StartingPath n cup q y z l := by
  cases p with
  | pair _ zn => exact .pair yz zn
  | step p' _ same => have b := path_bounds p'; exact .step p' yz (h _ b.2.2.1 b.2.2.2 same)

theorem rank_swap {cup : ℕ → ℕ → ℕ → Bool} {q : Bool} {x y z : ℕ} (xz : x < z) (yz : y < z) (zn : z < n)
    (h : ∀ w, z < w → w < n → cup x z w = q → cup y z w = q) : rank n cup q x z ≤ rank n cup q y z :=
  rank_ge (StartingPath.swap (rank_attained n cup q x z xz zn) yz h)

/-- **Rule H5** for the outgoing labels of a configuration -/
theorem H5.outLabel (c : Configuration n) : H5 c fun u v => ((outLabel c u v).1 - 1, (outLabel c u v).2) := by
  intro x y z xy yz
  have sig (w) (zw : z.val < w) (wn : w < n) :
      OneLetter.sigOk (c.cup x y z) (c.cup x y w) (c.cup x z w) (c.cup y z w) = true :=
    (OneLetter.orientation c).sig xy yz (show z < ⟨w, wn⟩ from zw)
  have xz := xy.trans yz
  constructor
  · intro h
    have h1 := rank_swap (cup := c.cup) (q := false) (n := n) xz yz z.isLt fun w zw wn e => by
      have := sig w zw wn; rw [h, e] at this
      revert this; cases c.cup x y w <;> cases c.cup y z w <;> simp [OneLetter.sigOk]
    have h2 := rank_swap (cup := c.cup) (q := true) (n := n) yz xz z.isLt fun w zw wn e => by
      have := sig w zw wn; rw [h, e] at this
      revert this; cases c.cup x y w <;> cases c.cup x z w <;> simp [OneLetter.sigOk]
    simp only [ES8H3.outLabel]; omega
  · intro h
    have h1 := rank_swap (cup := c.cup) (q := false) (n := n) yz xz z.isLt fun w zw wn e => by
      have := sig w zw wn; rw [h, e] at this
      revert this; cases c.cup x y w <;> cases c.cup x z w <;> simp [OneLetter.sigOk]
    have h2 := rank_swap (cup := c.cup) (q := true) (n := n) xz yz z.isLt fun w zw wn e => by
      have := sig w zw wn; rw [h, e] at this
      revert this; cases c.cup x y w <;> cases c.cup y z w <;> simp [OneLetter.sigOk]
    simp only [ES8H3.outLabel]; omega

end

/-! ### Capacities under the rule -/

/-- `Valid` for the systems that obey the form `h` of the rule -/
def ValidH (h A B : ℕ) (F : List ℕ → Bool) (m : ℕ) : Prop :=
  ∀ (n : ℕ) (c : Configuration n) (w : Fin n → List ℕ) (f : Fin n → Fin n → ℕ × ℕ),
    ¬ HasConvexNGon 8 (Finset.univ.image c.point) → LSys c A B w f → H5form h c f → (∀ v, F (w v) = true) → n ≤ m

variable {A B m : ℕ} {F : List ℕ → Bool}

theorem Valid.validH (V : Valid A B F m) (h : ℕ) : ValidH h A B F m := fun n c w f oct S _ hF => V n c w f oct S hF

theorem H5form.restrict {h : ℕ} (H : H5form h c f) (T : Finset (Fin n)) :
    H5form h (Subsets.restrict c T) fun u v => f (T.orderEmbOfFin rfl u) (T.orderEmbOfFin rfl v) := by
  by_cases h0 : h = 0
  · rw [H5form, if_pos h0]; trivial
  · by_cases h1 : h = 1
    · rw [H5form, if_neg h0, if_pos h1] at H ⊢; exact H5.restrict H T
    · rw [H5form, if_neg h0, if_neg h1] at H ⊢; exact H5m.restrict H T

theorem ValidH.count {h : ℕ} (V : ValidH h A B F m) {w : Fin n → List ℕ} (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (S : LSys c A B w f) (H : H5form h c f) : (Finset.univ.filter fun v => F (w v) = true).card ≤ m :=
  V _ _ _ _ (restrict_no_octagon c _ oct) (S.restrict _) (H.restrict _)
    fun v => (Finset.mem_filter.mp (Finset.orderEmbOfFin_mem _ rfl v)).2

end TwoCase

#print axioms TwoCase.H5.outLabel
#print axioms TwoCase.ValidH.count
