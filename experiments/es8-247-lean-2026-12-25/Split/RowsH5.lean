import B5Text.H5
import Typed.Interval
import Wide.Interval

/-!
# Interval rows may use capacities that need rule H5

`XSys c T g`: the points of `T` with the words `g` are a labelled system for some labels that obey H5. A family with `ValidH 1` may be used
in every such system (`ValidH.countX`). `interval_rowX` is `interval_row` (`Typed.Interval`) for weights that are bounded under the rule
(`WValidX`). In a row every label is the root label of the edge in `X`, whatever the kill sets are, so `Wide.real_h5` supplies the rule. The
words `w` of `Fits` are arbitrary; the proof uses the labels and colours only.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets ES301Rows ES8H3

namespace TwoCase.Tree

variable {n : ℕ} {c : Configuration n} {T : Finset (Fin n)} {g : Fin n → List ℕ}

def XSys (c : Configuration n) (T : Finset (Fin n)) (g : Fin n → List ℕ) : Prop :=
  ∃ f, LSys (restrict c T) 5 6 (fun v => g (T.orderEmbOfFin rfl v)) f ∧ H5 (restrict c T) f

theorem sum_fin (T : Finset (Fin n)) (h : Fin n → ℕ) : ∑ v ∈ T, h v = ∑ i : Fin T.card, h (T.orderEmbOfFin rfl i) := by
  classical
  conv_lhs => rw [← Finset.image_orderEmbOfFin_univ T rfl]
  exact Finset.sum_image fun _ _ _ _ e => (T.orderEmbOfFin rfl).injective e

/-- **A capacity under H5 holds in every subset of `X` with the labels of `X`.** -/
theorem _root_.TwoCase.ValidH.countX {F : List ℕ → Bool} {m : ℕ} (V : ValidH 1 5 6 F m)
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (S : XSys c T g) : (T.filter fun v => F (g v) = true).card ≤ m := by
  obtain ⟨f, S, H⟩ := S
  have := V.count (restrict_no_octagon c T oct) S H
  rwa [Finset.card_filter, sum_fin, ← Finset.card_filter]

/-- In every system that obeys H5 the weights of the words sum to at most `C`. -/
def WValidX (p : List ℕ → ℕ) (C : ℕ) : Prop :=
  ∀ (n : ℕ) (c : Configuration n) (T : Finset (Fin n)) (g : Fin n → List ℕ),
    ¬ HasConvexNGon 8 (Finset.univ.image c.point) → XSys c T g → ∑ v ∈ T, p (g v) ≤ C

end TwoCase.Tree

open ErdosSzekeres.Omission.ResidualRanks

namespace TwoCase.Typed

variable {n : ℕ} {c : Configuration n}

/-- **`interval_row` for weights that need H5** -/
theorem interval_rowX {τ ε : Type*} {ty : Fin n → τ} {cl : Fin n → Fin n → ε} {V Y : ε → τ → Prop} {lb : ε → ℕ × ℕ}
    (H : Classes c ty cl V Y lb) (h5 : H5 c fun u v => lb (cl u v)) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (KV KY : ε → Prop)
    {a : List ℕ → ℕ} {m : ℕ} (ha : Tree.WValidX a m) {g : Fin n → ℕ} (hg : ∀ v, Gives V Y lb KV KY a (ty v) (g v)) : ∑ v, g v ≤ m := by
  classical
  let T : Finset (Fin n) := Finset.univ.filter fun v => g v ≠ 0
  have h (v) (hv : v ∈ T) : ¬ Dead V Y KV KY (ty v) ∧ ∃ w, Fits V Y lb KV KY (ty v) w ∧ g v ≤ a w :=
    (hg v).resolve_left (Finset.mem_filter.mp hv).2
  let w : Fin n → List ℕ := fun v => if hv : v ∈ T then (h v hv).2.choose else []
  have hw (v) (hv : v ∈ T) : Fits V Y lb KV KY (ty v) (w v) ∧ g v ≤ a (w v) := by
    simp only [w, dif_pos hv]; exact (h v hv).2.choose_spec
  calc ∑ v, g v = ∑ v ∈ T, g v := (Finset.sum_filter_ne_zero _).symm
    _ ≤ ∑ v ∈ T, a (w v) := Finset.sum_le_sum fun v hv => (hw v hv).2
    _ ≤ m := ha n c T w oct ⟨_, interval_system H KV KY T w (fun v hv => (h v hv).1) fun v hv => (hw v hv).1, H5.restrict h5 T⟩

/-- `weight_of_valid` under the rule -/
theorem weight_of_validX {F : List ℕ → Bool} {m : ℕ} (h : ValidH 1 5 6 F m) : Tree.WValidX (fun w => bif F w then 1 else 0) m := by
  classical
  intro n c T g oct S
  refine le_trans (le_of_eq ?_) (h.countX oct S)
  rw [Finset.card_filter]
  exact Finset.sum_congr rfl fun v _ => by cases hF : F (g v) <;> simp [hF]

/-- **The root labels `(5 - p, 7 - q)` of every configuration obey H5** (`H5.outLabel` in the form of the edge classes). -/
theorem root_h5 (c : Configuration n) :
    H5 c fun u v => (5 - (rank n c.cup false u v - 1), 7 - (rank n c.cup true u v - 1)) := by
  have := H5.outLabel c
  simp only [H5, outLabel] at this ⊢
  intro x y z xy yz
  have h := this x y z xy yz
  have r1 := rank_two (cup := c.cup) (col := true) (show x.val < z.val from xy.trans yz) z.isLt
  have r2 := rank_two (cup := c.cup) (col := true) (show y.val < z.val from yz) z.isLt
  exact ⟨fun e => by have := h.1 e; omega, fun e => by have := h.2 e; omega⟩

theorem _root_.TwoCase.Wide.real_h5 (c : Configuration n) (kd kd' : Fin n → Kind) : H5 c fun u v => (Wide.cls c kd kd' u v).lb := root_h5 c

end TwoCase.Typed

#print axioms TwoCase.Typed.interval_rowX
#print axioms TwoCase.Wide.real_h5
