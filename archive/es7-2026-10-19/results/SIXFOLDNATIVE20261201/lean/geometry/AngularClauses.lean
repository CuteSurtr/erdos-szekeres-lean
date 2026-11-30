import AngularRays

namespace HistoricalSixfoldAngles

open HistoricalSixfoldOrbits HistoricalSixfoldBackward HistoricalSixfoldGeometry
open ErdosSzekeres Std.Sat ArchivedResearchCNF Erdos810.SixteenCertificate

/-- The phases are in one sector and different rings have different directions.
The outermost ring has the earliest phase in this labeling. -/
structure Normalized (c : Configuration) : Prop where
  bounds : ∀ a : Vertex, 0 ≤ c.phase (a.val / 6) ∧ c.phase (a.val / 6) < Real.pi / 3
  distinct : ∀ a b : Vertex, c.phase (a.val / 6) = c.phase (b.val / 6) → a.val / 6 = b.val / 6
  outer : ∀ a : Vertex, a.val / 6 ≠ 0 → c.phase 0 < c.phase (a.val / 6)

private def admissible (labels : Slot → Vertex) (order : Slot → Slot) : Prop :=
  ∀ i j, (order i = order j ↔ ringAt labels i = ringAt labels j) ∧
    (ringAt labels i = 0 → ringAt labels j ≠ 0 → order i < order j)

private instance (labels : Slot → Vertex) (order : Slot → Slot) : Decidable (admissible labels order) := by
  unfold admissible
  infer_instance

private theorem actual_order (c : Configuration) (norm : Normalized c) (labels : Slot → Vertex) :
    admissible labels (rank (phases c labels)) := by
  intro i j
  constructor
  · rw [rank_eq_iff]
    exact ⟨norm.distinct _ _, congrArg c.phase⟩
  · intro first nonzero
    rw [rank_lt_iff]
    unfold phases
    rw [first]
    exact norm.outer _ nonzero

private def inner (n : Nat) : Fin 10 := ⟨(n - 1) % 10, Nat.mod_lt _ (by decide)⟩
private def slot (n : Nat) : Slot := ⟨n % 3, Nat.mod_lt _ (by decide)⟩
private def ray (n : Nat) : Ray := ⟨slot n, decide (n % 6 ≥ 3)⟩
private def vertexAt (n : Nat) : Vertex := ⟨n % 66, Nat.mod_lt _ (by decide)⟩

private def table : Array Nat := ((include_str "AngularWitnesses.txt").splitOn " ").toArray.map String.toNat!
private def entry (n k : Nat) : Nat := table[28*n+k]?.getD 0
private def labelsAt (n : Nat) : Slot → Vertex :=
  let packed := entry n 0
  ![vertexAt (packed / 4356), vertexAt (packed / 66), vertexAt packed]
private def codeAt (n : Nat) (ord : Slot → Slot) := entry n (1 + (ord 0).val*9 + (ord 1).val*3 + (ord 2).val)

private def phaseHit (labels : Slot → Vertex) (ord : Slot → Slot) (row : CNF.Clause Nat) (i j : Slot) : Prop :=
  let a := ringAt labels i
  let b := ringAt labels j
  0 < a ∧ a < b ∧ (HistoricalSixfoldOrder.index (inner a) (inner b), decide (ord i < ord j)) ∈ row

private def turnHit (labels : Slot → Vertex) (ord : Slot → Slot) (row : CNF.Clause Nat) (a b d : Ray) : Prop :=
  let x := labels a.slot
  let y := labels b.slot
  let z := labels d.slot
  x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ (surrounding labels ord a b d ∨ outerMiddle labels ord a b d) ∧
    (dimacsVariable x y z - 1, literalPolarity x y z) ∈ row

private instance (l o r i j) : Decidable (phaseHit l o r i j) := by unfold phaseHit; infer_instance
private instance (l o r a b d) : Decidable (turnHit l o r a b d) := by unfold turnHit; infer_instance

private def certifies (l : Slot → Vertex) (ord : Slot → Slot) (r : CNF.Clause Nat) (code : Nat) : Bool :=
  if admissible l ord then
    if code < 10 then decide (phaseHit l ord r (slot ((code-1)/3)) (slot (code-1)))
    else
      let k := code - 10
      decide (turnHit l ord r (ray (k/36)) (ray (k/6)) (ray k))
  else true

private theorem literal_true {f : Nat → Bool} {r : CNF.Clause Nat} {i : Nat} {s : Bool}
    (mem : (i,s) ∈ r) (value : f i = s) : r.eval f = true :=
  List.any_eq_true.mpr ⟨(i,s),mem,by simpa using value⟩

private theorem inner_val (labels : Slot → Vertex) (i : Slot) (pos : 0 < ringAt labels i) :
    (inner (ringAt labels i)).val + 1 = ringAt labels i := by
  have bound := (labels i).isLt
  change ((labels i).val / 6 - 1) % 10 + 1 = (labels i).val / 6
  unfold ringAt at pos
  omega

private theorem phase_sound (c : Configuration) (rest : Nat → Bool) (l : Slot → Vertex)
    (row : CNF.Clause Nat) (i j : Slot) (h : phaseHit l (rank (phases c l)) row i j) :
    row.eval (model c rest) = true := by
  obtain ⟨pos, lt, mem⟩ := h
  have ia := inner_val l i pos
  have jb := inner_val l j (pos.trans lt)
  have ij : inner (ringAt l i) < inner (ringAt l j) := by
    change (inner (ringAt l i)).val < (inner (ringAt l j)).val
    omega
  apply literal_true mem
  rw [model_phase_pair c rest ij, ia, jb]
  exact decide_eq_decide.mpr (rank_lt_iff (phases c l) i j).symm

private theorem turn_sound (c : Configuration) (norm : Normalized c) (rest : Nat → Bool)
    (l : Slot → Vertex) (row : CNF.Clause Nat) (a b d : Ray) (h : turnHit l (rank (phases c l)) row a b d) :
    row.eval (model c rest) = true := by
  obtain ⟨xy, xz, yz, turn, mem⟩ := h
  apply literal_true mem
  apply (model_positive_turn c rest _ _ _ xy xz yz).2
  exact positive_of_circle_order c l (fun i => norm.bounds (l i)) a b d turn

private theorem certifies_sound (c : Configuration) (norm : Normalized c) (rest : Nat → Bool)
    (l : Slot → Vertex) (row : CNF.Clause Nat) (code : Nat)
    (h : certifies l (rank (phases c l)) row code = true) : row.eval (model c rest) = true := by
  unfold certifies at h
  rw [if_pos (actual_order c norm l)] at h
  split at h
  · exact phase_sound c rest l row _ _ (of_decide_eq_true h)
  · exact turn_sound c norm rest l row _ _ _ (of_decide_eq_true h)

def covered (n : Nat) (row : CNF.Clause Nat) : Bool :=
  decide (∀ a b d : Slot, let ord := ![a,b,d]
          certifies (labelsAt n) ord row (codeAt n ord) = true)

private theorem covered_sound (c : Configuration) (norm : Normalized c) (rest : Nat → Bool) (n : Nat)
    (row : CNF.Clause Nat) (ok : covered n row = true) : row.eval (model c rest) = true := by
  let ord := rank (phases c (labelsAt n))
  have complete : ∀ a b d : Slot, let order := ![a,b,d]
      certifies (labelsAt n) order row (codeAt n order) = true := of_decide_eq_true ok
  have found := complete (ord 0) (ord 1) (ord 2)
  have eta : ![ord 0, ord 1, ord 2] = ord := by funext i; fin_cases i <;> rfl
  dsimp only at found
  rw [eta] at found
  exact certifies_sound c norm rest _ row _ found

private def coveredRows (n : Nat) : CNF Nat → Bool
  | [] => true
  | r :: rs => covered n r && coveredRows (n+1) rs

private theorem coveredRows_sound (c : Configuration) (norm : Normalized c) (rest : Nat → Bool) (n : Nat)
    (rows : CNF Nat) (ok : coveredRows n rows = true) : CNF.eval (model c rest) rows = true := by
  induction rows generalizing n with
  | nil => rfl
  | cons row rows ih =>
    obtain ⟨left, right⟩ := Bool.and_eq_true_iff.mp ok
    exact Bool.and_eq_true_iff.mpr ⟨covered_sound c norm rest n row left, ih (n+1) right⟩

private def front := (ArchivedBase479e31a9e8d58d752c86.pages.toList.take 2).flatMap readDimacs

private theorem archive_matches : 10327 ≤ front.length ∧ table.size = 28 * 10087 ∧
    coveredRows 0 ((front.drop 240).take 10087) = true := by native_decide

private theorem same_slice : ((formula ArchivedBase479e31a9e8d58d752c86.pages).drop 240).take 10087 =
    (front.drop 240).take 10087 := by
  have split : formula ArchivedBase479e31a9e8d58d752c86.pages =
      front ++ (ArchivedBase479e31a9e8d58d752c86.pages.toList.drop 2).flatMap readDimacs := by
    unfold formula front
    rw [← List.flatMap_append, List.take_append_drop]
  have enough := archive_matches.1
  rw [split, List.drop_append_of_le_length (by omega : 240 ≤ front.length), List.take_append_of_le_length]
  rw [List.length_drop]
  omega

/-- The same assignment used by the chain and nesting proofs satisfies every actual angular
clause, including both the 2,347 unconditional and the 7,740 phase-dependent cases. -/
theorem historical_angular_clauses (c : Configuration) (norm : Normalized c) (rest : Nat → Bool) :
    CNF.eval (model c rest) (((formula ArchivedBase479e31a9e8d58d752c86.pages).drop 240).take 10087) = true := by
  rw [same_slice]
  exact coveredRows_sound c norm rest 0 _ archive_matches.2.2

theorem geometric_model (c : Configuration) (norm : Normalized c) (nested : nestedHexagons c) (rest : Nat → Bool) :
    CNF.eval (model c rest) (formula ArchivedBase479e31a9e8d58d752c86.pages) = true := by
  let rows := formula ArchivedBase479e31a9e8d58d752c86.pages
  have outside := outside_angular_block c nested rest
  change CNF.eval (model c rest) (rows.take 240 ++ rows.drop 10327) = true at outside
  rw [CNF.eval_append, Bool.and_eq_true_iff] at outside
  change CNF.eval (model c rest) rows = true
  rw [← List.take_append_drop 240 rows, CNF.eval_append, outside.1, Bool.true_and]
  rw [← List.take_append_drop 10087 (rows.drop 240), CNF.eval_append, List.drop_drop, outside.2]
  simpa using historical_angular_clauses c norm rest

/-- Eleven concentric regular hexagons in the normalized labeling used by the historical encoder. -/
structure NormalizedFamily extends Rings where
  sectorBounds : ∀ a : Vertex, 0 ≤ phase (a.val / 6) ∧ phase (a.val / 6) < Real.pi / 3
  distinctPhases : ∀ a b : Vertex, phase (a.val / 6) = phase (b.val / 6) → a.val / 6 = b.val / 6
  outerFirst : ∀ a : Vertex, a.val / 6 ≠ 0 → phase 0 < phase (a.val / 6)
  hulls : ∀ i j : HistoricalSixfoldNesting.Ring, ∀ k : HistoricalSixfoldNesting.Sector, i < j →
    point centre radius phase (label j k).val ∈
      convexHull ℝ (Set.range (ErdosSzekeres.SixfoldEncoding.hexVertex centre (radius i.val) (phase i.val)))

theorem convex_octagon_of_refutation (f : NormalizedFamily)
    (refuted : CNF.Unsat (formula ArchivedBase479e31a9e8d58d752c86.pages)) : HasConvexNGon 8 f.points := by
  by_contra avoids
  let c : Configuration := ⟨f.toRings, avoids⟩
  have normalized : Normalized c := ⟨f.sectorBounds, f.distinctPhases, f.outerFirst⟩
  have satisfies := geometric_model c normalized f.hulls (fun _ => false)
  exact (by decide : true ≠ false) (satisfies.symm.trans (refuted (model c (fun _ => false))))

end HistoricalSixfoldAngles
