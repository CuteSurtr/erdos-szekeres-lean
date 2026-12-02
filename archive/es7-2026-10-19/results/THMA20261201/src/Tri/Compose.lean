import Tri.Sound2
import Tri.Inst
import Ang.Compose

/-!
# Composition for the threefold instance (Std-only)
-/

namespace Tri
open EncB HT Ang

theorem tri_ok : ParOk tri33 where
  tpos := by decide
  nt := by decide
  knShift := by
    have h : ∀ a < 33, ∀ b < 33, tri33.kn ((a + tri33.t) % tri33.n) ((b + tri33.t) % tri33.n) = tri33.kn a b := by
      decide +kernel
    exact fun a b ha hb => h a ha b hb
  knSwap := by
    have h : ∀ a < 33, ∀ b < 33, a ≠ b → tri33.kn b a = (tri33.kn a b).map (!·) := by decide +kernel
    exact fun a b ha hb hab => h a ha b hb hab
  knIrrefl := by
    have h : ∀ a < 33, tri33.kn a a = some false := by decide +kernel
    exact h
  odd := by
    intro a b ha hb
    change 2 * ((b + 33 - a) % 33) ≠ 33
    omega

/-- The reflection axis of a hull shape. -/
def axis (L : List Nat) : Nat := L.getD 1 0

/-- The image of a layer under the reflection `x ↦ a - x`. -/
def reflL (a : Nat) (L : List Nat) : List Nat := (L.map fun x => (a + 11 - x) % 11).foldr Ang.insSort []

/-- The canonical hull shapes. -/
def canonHull : List (List Nat) := [[0], [0, 1], [0, 2], [0, 3], [0, 4], [0, 5]]

/-- The second layers that are not larger than their reflections. -/
def canonSecond (L : List Nat) : List (List Nat) := (layersOf L).filter fun L₂ => Ang.lexLe L₂ (reflL (axis L) L₂)

theorem layersOf_lt {U L : List Nat} (h : L ∈ layersOf U) : ∀ x ∈ L, x < tri33.t := by
  intro x hx
  simp only [layersOf, List.mem_filter, List.mem_append] at h
  rcases h.1 with h | h
  · exact ((mem_combos h).2.1 x hx).2
  · exact ((mem_combos h).2.1 x hx).2

theorem hullShapes_lt : ∀ L ∈ hullShapes, ∀ x ∈ L, x < tri33.t := by decide +kernel

/-- All layers of a list hold, each on the points outside the orbits used before. -/
def Sem.Layers (S : Sem tri33 3) : List Nat → List (List Nat) → Prop
  | _, [] => True
  | U, L :: Ls => S.Layer U L ∧ S.Layers (U ++ L) Ls

section
variable (S : Sem tri33 3)

theorem tri_base (U : List Nat) : ∀ cl ∈ triBase, ∃ x ∈ cl, CodeLitHolds (S.tau U) x :=
  base_holds tri_ok (by decide) (by decide) (by decide) S U

theorem units_hold (V : List Nat) : ∀ (Ls : List (List Nat)) (U : List Nat), S.Layers U Ls →
    ∀ cl ∈ unitsOf U Ls, ∃ x ∈ cl, CodeLitHolds (S.tau V) x
  | [], U, _, cl, hcl => by simp [unitsOf] at hcl
  | L :: Ls, U, h, cl, hcl => by
    rw [unitsOf, List.mem_append] at hcl
    rcases hcl with hcl | hcl
    · exact layerUnits_hold S U V L h.1 cl hcl
    · exact units_hold V Ls (U ++ L) h.2 cl hcl

/-- The hull shape. -/
theorem hull_shape (h : TextUnsat (textT triBound topCover)) (hex : ∃ x y, S.Edge [] x y)
    (hnext : ∀ w x, S.Edge [] w x → ∃ y, S.Edge [] x y) (hst : ∃ w, S.Edge [] 0 w) :
    ∃ L ∈ hullShapes, S.Layer [] L := by
  refine layer_of_cover tri_ok (by decide) S [] (triBase ++ tri33.edgeCl [] ++ tri33.startCl) hullShapes
    (fun L hL => layerEdges_lt tri_ok (by decide) (hullShapes_lt L hL)) ?_ h
  intro cl hcl
  rw [List.mem_append, List.mem_append] at hcl
  rcases hcl with (hcl | hcl) | hcl
  · exact tri_base S [] cl hcl
  · exact edge_holds tri_ok (by decide) S [] hex hnext cl hcl
  · exact start_holds tri_ok (by decide) S hst cl hcl

/-- The next layer. -/
theorem next_shape {Ls : List (List Nat)} (h : TextUnsat (textT triBound (nextCover Ls))) (hL : S.Layers [] Ls)
    (hex : ∃ x y, S.Edge Ls.flatten x y) (hnext : ∀ w x, S.Edge Ls.flatten w x → ∃ y, S.Edge Ls.flatten x y) :
    ∃ L ∈ layersOf Ls.flatten, S.Layer Ls.flatten L := by
  refine layer_of_cover tri_ok (by decide) S Ls.flatten (triBase ++ unitsOf [] Ls ++ tri33.edgeCl Ls.flatten)
    (layersOf Ls.flatten) (fun L hL => layerEdges_lt tri_ok (by decide) (layersOf_lt hL)) ?_ h
  intro cl hcl
  rw [List.mem_append, List.mem_append] at hcl
  rcases hcl with (hcl | hcl) | hcl
  · exact tri_base S _ cl hcl
  · exact units_hold S _ Ls [] hL cl hcl
  · exact edge_holds tri_ok (by decide) S _ hex hnext cl hcl

/-- A refuted list of layers. -/
theorem no_node {Ls : List (List Nat)} (h : TextUnsat (textT triBound (node Ls))) (hL : S.Layers [] Ls) : False := by
  refine no_model_of_textT h (S.tau []) (tau_one S []) ?_
  intro cl hcl
  rw [node, List.mem_append] at hcl
  rcases hcl with hcl | hcl
  · exact tri_base S _ cl hcl
  · exact units_hold S _ Ls [] hL cl hcl

end

/-- The edges of `L'`, shifted by `s`, are edges of `L` (up to rotations). -/
def matchShift (s : Nat) (L L' : List Nat) : Bool :=
  (tri33.layerEdges L').all fun e => (tri33.layerEdges L).any fun e' => (List.range 3).any fun j =>
    (e'.1 + 11 * j) % 33 == (e.1 + s) % 33 && (e'.2 + 11 * j) % 33 == (e.2 + s) % 33

/-- The reflected edges of `L'` are edges of `L` (up to rotations). -/
def matchRefl (a : Nat) (L L' : List Nat) : Bool :=
  (tri33.layerEdges L').all fun e => decide (e.1 ≤ 33) && decide (e.2 ≤ 33) && (tri33.layerEdges L).any fun e' =>
    (List.range 3).any fun j =>
      (e'.1 + 11 * j) % 33 == (a + 33 - e.2) % 33 && (e'.2 + 11 * j) % 33 == (a + 33 - e.1) % 33

/-! ### Finite checks (kernel) -/

theorem canon_shift : ∀ L ∈ hullShapes, ∃ s ∈ List.range 11, ∃ L' ∈ canonHull, matchShift s L L' = true := by
  decide +kernel

theorem canon_refl : ∀ L ∈ canonHull, ∀ L₂ ∈ layersOf L, L₂ ∈ canonSecond L ∨
    (reflL (axis L) L₂ ∈ canonSecond L ∧ matchRefl (axis L) L₂ (reflL (axis L) L₂) = true) := by
  decide +kernel

theorem hull_refl : ∀ L ∈ canonHull, matchRefl (axis L) L L = true := by decide +kernel

theorem free_refl : ∀ L ∈ canonHull, ∀ z < 33, (z ∈ tri33.free L ↔ (axis L + 33 - z) % 33 ∈ tri33.free L) := by
  decide +kernel

theorem free_refl_nil : ∀ L ∈ canonHull, ∀ z < 33, (z ∈ tri33.free [] ↔ (axis L + 33 - z) % 33 ∈ tri33.free []) := by
  decide +kernel

theorem canonHull_lt : ∀ L ∈ canonHull, ∀ x ∈ L, x < tri33.t := by decide

/-- The verdicts needed for a list of layers: either the node itself, or (if `deep` says so) the cover of the next layer
and the verdicts of all next layers; `d` bounds the depth. -/
def Need (deep : List (List Nat) → Bool) : Nat → List (List Nat) → Prop
  | 0, Ls => TextUnsat (textT triBound (node Ls))
  | d + 1, Ls =>
    if deep Ls && decide (3 ≤ (tri33.free Ls.flatten).length) then TextUnsat (textT triBound (nextCover Ls)) ∧ ∀ L ∈ layersOf Ls.flatten, Need deep d (Ls ++ [L])
    else TextUnsat (textT triBound (node Ls))

/-- **The verdict hypotheses of the threefold theorem.** -/
structure TriVerdicts (deep : List (List Nat) → Bool) (d : Nat) : Prop where
  top : TextUnsat (textT triBound topCover)
  cover : ∀ L ∈ canonHull, TextUnsat (textT triBound (nextCover [L]))
  second : ∀ L ∈ canonHull, ∀ L₂ ∈ canonSecond L, Need deep d [L, L₂]

end Tri
