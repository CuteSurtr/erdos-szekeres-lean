import HexagonNesting
import PhaseOrder
import ErdosSzekeres.Orientation

namespace HistoricalSixfoldNesting

open ErdosSzekeres ErdosSzekeres.SixfoldEncoding Std.Sat ArchivedResearchCNF Erdos810.SixteenCertificate

abbrev Ring := Fin 11
abbrev Sector := Fin 6
abbrev Entry := Ring × Ring × Sector

def entries : List Entry := (List.finRange 11).flatMap fun i =>
  ((List.finRange 11).filter (fun j => i < j)).flatMap fun j =>
    (List.finRange 6).map (fun k => (i, j, k))

/-- The first three variables with this outermost ring describe triples on
the ring itself. The following variables list inner vertices in sector order. -/
def variableIndex (t : Entry) : Nat :=
  let remaining := 11 - t.1.val
  let orbits := ((6 * remaining).choose 3 + 4 * remaining) / 6
  7634 - orbits + 3 + 6 * (t.2.1.val - t.1.val - 1) + t.2.2.val

private def entryAt (v : Nat) := entries.find? (fun t => variableIndex t == v)

private theorem layout : ∀ t : Entry, t ∈ entries →
    t.1 < t.2.1 ∧ variableIndex t < 7634 ∧ entryAt (variableIndex t) = some t := by native_decide

private def units (off : Nat) : CNF Nat := entries.map (fun t => [(off + variableIndex t, true)])

private def sliceMatches (off : Nat) : List String → Bool
  | first :: second :: _ =>
    let front := readDimacs first ++ readDimacs second
    decide (10657 ≤ front.length ∧ (front.drop 10327).take 330 = units off)
  | _ => false

private theorem slice_stable {α : Type*} (front rest : List α) (enough : 10657 ≤ front.length) :
    ((front ++ rest).drop 10327).take 330 = (front.drop 10327).take 330 := by
  rw [List.drop_append_of_le_length (by omega : 10327 ≤ front.length), List.take_append_of_le_length]
  rw [List.length_drop]
  omega

private theorem slice_correct (off : Nat) (pages : List String) (h : sliceMatches off pages = true) :
    ((pages.flatMap readDimacs).drop 10327).take 330 = units off := by
  cases pages with
  | nil => contradiction
  | cons first more =>
    cases more with
    | nil => contradiction
    | cons second rest =>
      have valid : 10657 ≤ (readDimacs first ++ readDimacs second).length ∧
          ((readDimacs first ++ readDimacs second).drop 10327).take 330 = units off :=
        of_decide_eq_true h
      rw [List.flatMap_cons, List.flatMap_cons, ← List.append_assoc, slice_stable _ _ valid.1, valid.2]

private theorem fileA : sliceMatches 0 ArchivedBase542c8a3a2c4484a7d60b.pages.toList = true := by native_decide

private theorem fileB : sliceMatches 45 ArchivedBase479e31a9e8d58d752c86.pages.toList = true := by native_decide

noncomputable def vertex (o : Point) (r θ : Ring → ℝ) (p : Ring × Sector) : Point :=
  hexVertex o (r p.1) (θ p.1) p.2

def edgeSign (o : Point) (r θ : Ring → ℝ) (t : Entry) : Prop :=
  0 < orient (vertex o r θ (t.1, 0)) (vertex o r θ (t.1, 1)) (vertex o r θ t.2)

open scoped Classical in
noncomputable def nestAssign (o : Point) (r θ : Ring → ℝ) (off : Nat) (rest : Nat → Bool) (v : Nat) : Bool :=
  if off ≤ v then
    match entryAt (v - off) with
    | some t => decide (edgeSign o r θ t)
    | none => rest v
  else rest v

private theorem assigned (o : Point) (r θ : Ring → ℝ) (off : Nat) (rest : Nat → Bool)
    {t : Entry} (mem : t ∈ entries) (pos : edgeSign o r θ t) :
    nestAssign o r θ off rest (off + variableIndex t) = true := by
  simp [nestAssign, (layout t mem).2.2, pos]

theorem nested_edge_signs (o : Point) (r θ : Ring → ℝ) {S : Finset Point}
    (gp : GeneralPosition S) (inside : ∀ p, vertex o r θ p ∈ S) (inj : Function.Injective (vertex o r θ))
    (radii : ∀ i, 0 < r i) (nested : ∀ i j (k : Sector), i < j →
      vertex o r θ (j, k) ∈ convexHull ℝ (Set.range (hexVertex o (r i) (θ i)))) :
    ∀ t ∈ entries, edgeSign o r θ t := by
  rintro ⟨i, j, k⟩ mem
  have ij : i < j := (layout _ mem).1
  apply nested_hexagon_edge (radii i) (nested i j k ij)
  exact (generalPosition_iff_orient_ne_zero S).mp gp _ (inside (i, 0)) _ (inside (i, 1)) _ (inside (j, k))
    (inj.ne (by simp)) (inj.ne (fun e => ij.ne (congrArg Prod.fst e)))
    (inj.ne (fun e => ij.ne (congrArg Prod.fst e)))

private theorem valid_slice (off : Nat) (pages : Array String) (h : sliceMatches off pages.toList = true)
    (valuation : Nat → Bool) (ok : ∀ t ∈ entries, valuation (off + variableIndex t) = true) :
    CNF.eval valuation (((formula pages).drop 10327).take 330) = true := by
  unfold formula
  rw [slice_correct _ _ h]
  apply List.all_eq_true.mpr
  intro c hc
  obtain ⟨t, ht, rfl⟩ := List.mem_map.mp hc
  simp [ok t ht]

noncomputable def model (o : Point) (r θ : Ring → ℝ) (phaseOff nestOff : Nat) (rest : Nat → Bool) :=
  HistoricalSixfoldOrder.assign (fun i : Fin 10 => θ i.succ) phaseOff (nestAssign o r θ nestOff rest)

theorem archived_B_nesting (valuation : Nat → Bool)
    (signs : ∀ t ∈ entries, valuation (45 + variableIndex t) = true) :
    CNF.eval valuation (((formula ArchivedBase479e31a9e8d58d752c86.pages).drop 10327).take 330) = true :=
  valid_slice 45 _ fileB valuation signs

def satisfiesOrderAndNesting (v : Nat → Bool) (pages : Array String) : Prop :=
  CNF.eval v ((formula pages).take 240) = true ∧
  CNF.eval v (((formula pages).drop 10327).take 330) = true

/-- A single assignment per historical encoder satisfies all 240 phase-order
clauses and all 330 nesting units for an injectively labeled family of nested
regular hexagons in general position. -/
theorem historical_order_and_nesting (o : Point) (r θ : Ring → ℝ) (rest : Nat → Bool)
    {S : Finset Point} (gp : GeneralPosition S) (inside : ∀ p, vertex o r θ p ∈ S)
    (inj : Function.Injective (vertex o r θ)) (radii : ∀ i, 0 < r i)
    (nested : ∀ i j (k : Sector), i < j →
      vertex o r θ (j, k) ∈ convexHull ℝ (Set.range (hexVertex o (r i) (θ i)))) :
    satisfiesOrderAndNesting (model o r θ 7634 0 rest) ArchivedBase542c8a3a2c4484a7d60b.pages ∧
    satisfiesOrderAndNesting (model o r θ 0 45 rest) ArchivedBase479e31a9e8d58d752c86.pages := by
  have signs := nested_edge_signs o r θ gp inside inj radii nested
  constructor
  · refine ⟨(HistoricalSixfoldOrder.historical_order_clauses _ _).1, valid_slice 0 _ fileA _ ?_⟩
    intro t ht
    unfold model
    rw [HistoricalSixfoldOrder.assign_outside _ _ _ (Or.inl (by simpa using (layout t ht).2.1))]
    exact assigned o r θ 0 rest ht (signs t ht)
  · refine ⟨(HistoricalSixfoldOrder.historical_order_clauses _ _).2, valid_slice 45 _ fileB _ ?_⟩
    intro t ht
    unfold model
    rw [HistoricalSixfoldOrder.assign_outside _ _ _ (Or.inr (by omega))]
    exact assigned o r θ 45 rest ht (signs t ht)

end HistoricalSixfoldNesting
