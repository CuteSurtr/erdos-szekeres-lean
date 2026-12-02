import Ang.Sound
import Ang.Half

/-!
# Composition of covers and pieces (Std-only)
-/

namespace Ang
open EncB HT

variable {p : Par} {s : Nat}

/-- A negated layer clause holds if the layer does not. -/
theorem notLayer_holds (hp : ParOk p) (hK : 0 < p.K) (S : Sem p s) (U L : List Nat)
    (hlt : ∀ e ∈ p.layerEdges L, e.1 < p.n ∧ e.2 < p.n) (h : ¬S.Layer U L) :
    ∃ x ∈ p.notLayer L, CodeLitHolds (S.tau U) x := by
  refine Classical.byContradiction fun hn => h fun e he => Classical.byContradiction fun hE => hn ?_
  refine ⟨-(p.eLit e.1 e.2), List.mem_map.2 ⟨e, he, rfl⟩, ?_⟩
  rw [holds_neg (eLit_ne e.1 e.2), holds_e hp hK S U (hlt e he).1 (hlt e he).2]
  exact hE

/-- The units of a layer that holds. -/
theorem layerUnits_hold (hp : ParOk p) (S : Sem p s) (U U' L : List Nat) (h : S.Layer U L) :
    ∀ cl ∈ p.layerUnits U L, ∃ x ∈ cl, CodeLitHolds (S.tau U') x := by
  intro cl hcl
  simp only [Par.layerUnits, List.mem_flatMap, List.mem_map, List.mem_filter, Bool.and_eq_true, bne_iff_ne,
    ne_eq] at hcl
  obtain ⟨e, he, z, ⟨hz, hz1, hz2⟩, rfl⟩ := hcl
  obtain ⟨h1, h2, h3, h4⟩ := h e he
  have hne : e.1 ≠ e.2 := by
    intro hee
    rw [hee, hp.posIrrefl e.2 (mem_free.1 h2).1] at h3
    exact absurd h3 (by simp)
  exact ⟨_, List.mem_singleton.2 rfl, (holds_tri hp S U' ⟨(mem_free.1 h1).1, (mem_free.1 h2).1, (mem_free.1 hz).1, hne,
    Ne.symm hz1, Ne.symm hz2⟩).2 (h4 z hz hz1 hz2)⟩

/-- **A cover**: if the cover text is unsatisfiable and the other clauses hold, some layer of the list holds. -/
theorem layer_of_cover {bound : Nat} (hp : ParOk p) (hK : 0 < p.K) (S : Sem p s) (U : List Nat) (pre : List (List Int))
    (Ls : List (List Nat)) (hlt : ∀ L ∈ Ls, ∀ e ∈ p.layerEdges L, e.1 < p.n ∧ e.2 < p.n)
    (hpre : ∀ cl ∈ pre, ∃ x ∈ cl, CodeLitHolds (S.tau U) x)
    (h : TextUnsat (textOf bound (pre ++ Ls.map p.notLayer))) : ∃ L ∈ Ls, S.Layer U L := by
  refine Classical.byContradiction fun hn => no_model_of_text h (S.tau U) ?_
  intro cl hcl
  rw [List.mem_append] at hcl
  rcases hcl with hcl | hcl
  · exact hpre cl hcl
  · obtain ⟨L, hL, rfl⟩ := List.mem_map.1 hcl
    exact notLayer_holds hp hK S U L (hlt L hL) fun hl => hn ⟨L, hL, hl⟩

/-! ## The half-turn instance -/

theorem half_ok : ParOk half where
  tpos := by decide
  nt := by decide
  posShift := by
    have h : ∀ a < 34, ∀ b < 34, half.pos ((a + half.t) % half.n) ((b + half.t) % half.n) = half.pos a b := by
      decide +kernel
    exact fun a b ha hb => h a ha b hb
  posIrrefl := by
    have h : ∀ a < 34, half.pos a a = false := by decide +kernel
    exact h

/-- The edges of a layer with entries below `t`, first entry below `t`. -/
theorem layerEdges_lt (hp : ParOk p) (hm : 2 ≤ p.m) {L : List Nat} (h : ∀ x ∈ L, x < p.t) :
    ∀ e ∈ p.layerEdges L, e.1 < p.n ∧ e.2 < p.n := by
  have h2t : 2 * p.t ≤ p.n := by rw [hp.nt]; exact Nat.mul_le_mul_right _ hm
  have ht := hp.tpos
  intro e he
  simp only [Par.layerEdges, List.mem_map, List.mem_range] at he
  obtain ⟨i, hi, rfl⟩ := he
  have hhead : L.headD 0 < p.t := by
    cases L with
    | nil => exact ht
    | cons a L => exact h a (by simp)
  have hval : ∀ j, (L ++ [L.headD 0 + p.t]).getD j 0 < p.n := by
    intro j
    rw [List.getD_eq_getElem?_getD]
    cases hj : (L ++ [L.headD 0 + p.t])[j]? with
    | none => simp; omega
    | some v =>
      have hv := List.mem_of_getElem? hj
      rw [List.mem_append, List.mem_singleton] at hv
      rcases hv with hv | hv
      · have := h v hv
        simp; omega
      · simp; omega
  exact ⟨hval i, hval (i + 1)⟩

theorem hullShapes_lt : ∀ L ∈ hullShapes, ∀ x ∈ L, x < half.t := by decide +kernel

theorem secondLayers_lt (a : Nat) : ∀ L ∈ secondLayers a, ∀ x ∈ L, x < half.t := by
  intro L hL x hx
  simp only [secondLayers, List.mem_filter, List.mem_append] at hL
  rcases hL.1 with h | h
  · exact ((mem_combos h).2.1 x hx).2
  · exact ((mem_combos h).2.1 x hx).2

section Half
variable (S : Sem half 4)

theorem half_base (U : List Nat) : ∀ cl ∈ halfBase, ∃ x ∈ cl, CodeLitHolds (S.tau U) x :=
  base2_holds half_ok (by decide) (by decide) (by decide) S U 4

/-- The hull shape. -/
theorem hull_shape (h : TextUnsat (textOf halfBound topCover)) (hex : ∃ x y, S.Edge [] x y)
    (hnext : ∀ w x, S.Edge [] w x → ∃ y, S.Edge [] x y) (hst : ∃ w, S.Edge [] 0 w) :
    ∃ L ∈ hullShapes, S.Layer [] L := by
  refine layer_of_cover half_ok (by decide) S [] (halfBase ++ half.edgeCl [] ++ half.startCl) hullShapes
    (fun L hL => layerEdges_lt half_ok (by decide) (hullShapes_lt L hL)) ?_ h
  intro cl hcl
  rw [List.mem_append, List.mem_append] at hcl
  rcases hcl with (hcl | hcl) | hcl
  · exact half_base S [] cl hcl
  · exact edge_holds half_ok (by decide) S [] hex hnext cl hcl
  · exact start_holds half_ok (by decide) S hst cl hcl

/-- The second layer inside a parallelogram hull. -/
theorem second_shape {a : Nat} (h : TextUnsat (textOf halfBound (secondCover a))) (hL : S.Layer [] [0, a])
    (hex : ∃ x y, S.Edge [0, a] x y) (hnext : ∀ w x, S.Edge [0, a] w x → ∃ y, S.Edge [0, a] x y) :
    ∃ L ∈ secondLayers a, S.Layer [0, a] L := by
  refine layer_of_cover half_ok (by decide) S [0, a] (halfBase ++ half.layerUnits [] [0, a] ++ half.edgeCl [0, a])
    (secondLayers a) (fun L hL => layerEdges_lt half_ok (by decide) (secondLayers_lt a L hL)) ?_ h
  intro cl hcl
  rw [List.mem_append, List.mem_append] at hcl
  rcases hcl with (hcl | hcl) | hcl
  · exact half_base S _ cl hcl
  · exact layerUnits_hold half_ok S [] _ _ hL cl hcl
  · exact edge_holds half_ok (by decide) S _ hex hnext cl hcl

/-- A refuted second layer. -/
theorem no_second {a : Nat} {L : List Nat} (h : TextUnsat (textOf halfBound (secondPiece a L)))
    (hL : S.Layer [] [0, a]) (hL2 : S.Layer [0, a] L) : False := by
  refine no_model_of_text h (S.tau []) ?_
  intro cl hcl
  rw [secondPiece, List.mem_append, List.mem_append] at hcl
  rcases hcl with (hcl | hcl) | hcl
  · exact half_base S _ cl hcl
  · exact layerUnits_hold half_ok S [] _ _ hL cl hcl
  · exact layerUnits_hold half_ok S [0, a] _ _ hL2 cl hcl

/-- A refuted hexagonal hull. -/
theorem no_hex {L : List Nat} (h : TextUnsat (textOf halfBound (hexPiece L))) (hL : S.Layer [] L) : False := by
  refine no_model_of_text h (S.tau []) ?_
  intro cl hcl
  rw [hexPiece, List.mem_append] at hcl
  rcases hcl with hcl | hcl
  · exact half_base S _ cl hcl
  · exact layerUnits_hold half_ok S [] _ _ hL cl hcl

end Half

/-! ## The canonical pieces -/

/-- Insert into a sorted list. -/
def insSort (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: l => if x ≤ y then x :: y :: l else y :: insSort x l

/-- The image of a second layer under the reflection `x ↦ a - x`. -/
def reflL (a : Nat) (L : List Nat) : List Nat := (L.map fun x => (a + 17 - x) % 17).foldr insSort []

/-- Lexicographic order of lists. -/
def lexLe : List Nat → List Nat → Bool
  | [], _ => true
  | _ :: _, [] => false
  | x :: l, y :: l' => decide (x < y) || (decide (x = y) && lexLe l l')

/-- The second layers that are not larger than their reflections. -/
def canonSecond (a : Nat) : List (List Nat) := (secondLayers a).filter fun L => lexLe L (reflL a L)

/-- The hexagonal hulls whose first gap is the smallest (the first of equal ones). -/
def canonHex : List (List Nat) :=
  (hullShapes.filter fun L => L.length = 3).filter fun L =>
    let a := L.getD 1 0
    let b := L.getD 2 0
    decide (a ≤ b - a) && decide (a < 17 - b)

/-- **The verdict hypotheses of the half-turn theorem.** -/
structure HalfVerdicts : Prop where
  top : TextUnsat (textOf halfBound topCover)
  cover : ∀ a ∈ rng 1 9, TextUnsat (textOf halfBound (secondCover a))
  piece : ∀ a ∈ rng 1 9, ∀ L ∈ canonSecond a, TextUnsat (textOf halfBound (secondPiece a L))
  hex : ∀ L ∈ canonHex, TextUnsat (textOf halfBound (hexPiece L))

end Ang
