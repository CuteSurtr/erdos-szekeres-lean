import BackwardClauses
import NestingClauses

namespace HistoricalSixfoldGeometry

open ErdosSzekeres ErdosSzekeres.SixfoldEncoding HistoricalSixfoldOrbits HistoricalSixfoldBackward
open HistoricalSixfoldNesting Std.Sat ArchivedResearchCNF

def label (i : Ring) (k : Sector) : Vertex :=
  ⟨6 * i.val + k.val, by have := i.isLt; have := k.isLt; omega⟩

theorem label_point (c : Configuration) (i : Ring) (k : Sector) :
    c.vertex (label i k) = hexVertex c.centre (c.radius i.val) (c.phase i.val) k := by
  have hk := k.isLt
  have ringIndex : (label i k).val / 6 = i.val := by change (6 * i.val + k.val) / 6 = i.val; omega
  have sectorIndex : (label i k).val % 6 = k.val := by change (6 * i.val + k.val) % 6 = k.val; omega
  unfold Configuration.vertex point
  rw [ringIndex]
  exact congrArg (hexVertex _ _ _) (Fin.ext sectorIndex)

private def phases (c : Configuration) (i : Fin 10) : ℝ := c.phase (i.val + 1)

private noncomputable def phaseValues (c : Configuration) (rest : Nat → Bool) (v : Nat) : Bool :=
  HistoricalSixfoldOrder.assign (phases c) 0 rest (v - 1)

/-- The original phase, signed orientation and chain variables all use this same valuation. -/
noncomputable def model (c : Configuration) (rest : Nat → Bool) : Nat → Bool :=
  c.assignment (phaseValues c rest)

private theorem phase_value (c : Configuration) (rest : Nat → Bool) (v : Nat) (range : v < 45) :
    model c rest v = HistoricalSixfoldOrder.assign (phases c) 0 rest v := by
  have out : ¬ auxiliary v := by unfold auxiliary; omega
  have below : v + 1 < 46 := by omega
  unfold model Configuration.assignment
  rw [if_neg out, other_variables _ _ _ _ _ (Or.inl below)]
  simp [phaseValues]

private theorem phase_fixed (c : Configuration) (rest : Nat → Bool) :
    HistoricalSixfoldOrder.assign (phases c) 0 (model c rest) = model c rest := by
  funext v
  by_cases h : v < 45
  · cases pair : HistoricalSixfoldOrder.pairOf v with
    | none => simp [HistoricalSixfoldOrder.assign, pair]
    | some ij => simp [HistoricalSixfoldOrder.assign, phase_value c rest v h, pair]
  · exact HistoricalSixfoldOrder.assign_outside _ _ _ (Or.inr (by omega))

theorem model_phase_clauses (c : Configuration) (rest : Nat → Bool) :
    CNF.eval (model c rest) ((formula ArchivedBase479e31a9e8d58d752c86.pages).take 240) = true := by
  have h := (HistoricalSixfoldOrder.historical_order_clauses (phases c) (model c rest)).2
  rwa [phase_fixed] at h

private theorem phase_indices_bounded : ∀ i j : Fin 10, i < j → HistoricalSixfoldOrder.index i j < 45 := by
  native_decide

theorem model_phase_pair (c : Configuration) (rest : Nat → Bool) {i j : Fin 10} (ij : i < j) :
    model c rest (HistoricalSixfoldOrder.index i j) = decide (c.phase (i.val + 1) < c.phase (j.val + 1)) := by
  rw [phase_value c rest _ (phase_indices_bounded i j ij)]
  simpa [phases] using HistoricalSixfoldOrder.assign_pair (phases c) 0 rest ij

def nestedHexagons (c : Configuration) : Prop :=
  ∀ i j : Ring, ∀ k : Sector, i < j → c.vertex (label j k) ∈
    convexHull ℝ (Set.range (hexVertex c.centre (c.radius i.val) (c.phase i.val)))

private theorem nesting_layout : ∀ t : Entry, t ∈ entries →
    let a := label t.1 0
    let b := label t.1 1
    let d := label t.2.1 t.2.2
    t.1 < t.2.1 ∧ a ≠ b ∧ a ≠ d ∧ b ≠ d ∧
      dimacsVariable a b d - 1 = 45 + variableIndex t ∧ literalPolarity a b d = true := by
  native_decide

theorem model_positive_turn (c : Configuration) (rest : Nat → Bool) (a b d : Vertex)
    (ab : a ≠ b) (ad : a ≠ d) (bd : b ≠ d) :
    model c rest (dimacsVariable a b d - 1) = literalPolarity a b d ↔ c.left a b d := by
  have range := dimacs_range a b d ab ad bd
  have out : ¬ auxiliary (dimacsVariable a b d - 1) := by unfold auxiliary; omega
  have adjust : dimacsVariable a b d - 1 + 1 = dimacsVariable a b d := by omega
  unfold model Configuration.assignment
  rw [if_neg out, adjust]
  exact all_literals_in_general_position _ _ _ _ c.general c.belongs c.injective a b d ab ad bd

private theorem label_radius (c : Configuration) (i : Ring) : 0 < c.radius i.val := by
  have pos := c.positive (label i 0)
  have same : (label i 0).val / 6 = i.val := by unfold label; simp
  rwa [same] at pos

theorem model_nesting_clauses (c : Configuration) (nested : nestedHexagons c) (rest : Nat → Bool) :
    CNF.eval (model c rest) (((formula ArchivedBase479e31a9e8d58d752c86.pages).drop 10327).take 330) = true := by
  apply archived_B_nesting
  intro t mem
  let a := label t.1 0
  let b := label t.1 1
  let d := label t.2.1 t.2.2
  obtain ⟨ij, ab, ad, bd, index, sign⟩ := nesting_layout t mem
  have distinct := (generalPosition_iff_orient_ne_zero c.points).mp c.general
    _ (c.belongs a) _ (c.belongs b) _ (c.belongs d) (c.injective.ne ab) (c.injective.ne ad) (c.injective.ne bd)
  change orient (c.vertex a) (c.vertex b) (c.vertex d) ≠ 0 at distinct
  have turn : c.left a b d := by
    unfold Configuration.left
    dsimp only [a, b] at distinct ⊢
    rw [label_point, label_point] at distinct ⊢
    exact nested_hexagon_edge (label_radius c t.1) (nested t.1 t.2.1 t.2.2 ij) distinct
  rw [← index, ← sign]
  exact (model_positive_turn c rest a b d ab ad bd).2 turn

/-- The 240 order clauses and every clause after the angular block hold simultaneously.
This combines the actual 330 nesting units and 2,376,426 backward clauses without changing assignments. -/
theorem outside_angular_block (c : Configuration) (nested : nestedHexagons c) (rest : Nat → Bool) :
    let rows := formula ArchivedBase479e31a9e8d58d752c86.pages
    CNF.eval (model c rest) (rows.take 240 ++ rows.drop 10327) = true := by
  dsimp only
  rw [CNF.eval_append, model_phase_clauses, Bool.true_and]
  let rows := formula ArchivedBase479e31a9e8d58d752c86.pages
  change CNF.eval _ (rows.drop 10327) = true
  rw [← List.take_append_drop 330 (rows.drop 10327), CNF.eval_append, List.drop_drop]
  have suffix := historical_backward_clauses c (phaseValues c rest)
  exact Bool.and_eq_true_iff.mpr ⟨model_nesting_clauses c nested rest, suffix⟩

/-- The separately certified finite refutation places any remaining geometric obligation in
the exact 10,087 angular rows of the original file. -/
theorem angular_block_of_refutation (c : Configuration) (nested : nestedHexagons c) (rest : Nat → Bool)
    (refuted : CNF.Unsat (formula ArchivedBase479e31a9e8d58d752c86.pages)) :
    CNF.eval (model c rest) (((formula ArchivedBase479e31a9e8d58d752c86.pages).drop 240).take 10087) = false := by
  let rows := formula ArchivedBase479e31a9e8d58d752c86.pages
  let f := model c rest
  change CNF.eval f ((rows.drop 240).take 10087) = false
  have outside : CNF.eval f (rows.take 240 ++ rows.drop 10327) = true := outside_angular_block c nested rest
  rw [CNF.eval_append, Bool.and_eq_true_iff] at outside
  have impossible : CNF.eval f rows = false := refuted f
  rw [← List.take_append_drop 240 rows, CNF.eval_append, outside.1, Bool.true_and] at impossible
  rw [← List.take_append_drop 10087 (rows.drop 240), CNF.eval_append, List.drop_drop, outside.2] at impossible
  simpa using impossible

end HistoricalSixfoldGeometry
