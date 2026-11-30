import ErdosSzekeres.HalfTurn.ChainData32
import ErdosSzekeres.HalfTurn.ConvexChains
import ErdosSzekeres.IntegerCertificates

/-! The integer point set archived in `SYM2` is closed under negation and has no convex
heptagon. Chain heights bound every convex subset of its image in the real plane. -/

set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 8000000

namespace ErdosSzekeres.HalfTurn.Witness32
open ConvexChains

private def parseRow (line : String) : Option (Int × Int) := do
  let [x, y] := line.splitOn " " | none
  return (← x.toInt?, ← y.toInt?)

/-- The concrete data used below are exactly the archived coordinate pairs, in order. -/
theorem archived_coordinates :
    (((include_str "../../archive/es7-2026-10-19/results/SYM2/sym7_32points.txt").splitOn "\n").filterMap
      parseRow).toArray = Data32.points := by native_decide

private def coord (i : Nat) : Fin 2 → ℤ :=
  let (x, y) := Data32.points[i]?.getD (0, 0)
  ![x, y]

private def realPoint (i : Fin 32) := integerToReal (coord i)

noncomputable def points : Finset Point := Finset.univ.image realPoint

private def entry (data : Array Nat) (i : Nat) : Nat :=
  (data[i / 15]?.getD 0 >>> (4 * (i % 15))) % 16

private def rank (i j k : Nat) := k * (k - 1) * (k - 2) / 6 + j * (j - 1) / 2 + i
private def sign (i j k : Nat) := entry Data32.signs (rank i j k) == 1
private def height (v : Bool) (h i j : Nat) :=
  if h = i then 2 else entry Data32.heights (2 * rank h i j + v.toNat)
private def endpoint (v : Bool) (h j : Nat) := entry Data32.ends (2 * (32 * h + j) + v.toNat)

private def every (n : Nat) (p : Nat → Bool) := (List.range n).all p

private theorem every_of_lt {n i : Nat} {p : Nat → Bool} (h : every n p = true) (hi : i < n) : p i = true :=
  List.all_eq_true.mp h i (List.mem_range.mpr hi)

private def matching (i j k : Nat) : Bool :=
  let d := orient (coord i) (coord j) (coord k)
  if sign i j k then decide (0 < d) else decide (d < 0)

private theorem signs_checked : every 32 (fun k ↦ every k fun j ↦ every j fun i ↦ matching i j k) = true := by
  native_decide

private theorem x_checked : ∀ i j : Fin 32, i < j → coord i 0 < coord j 0 := by decide +kernel

private theorem increasing : StrictMono fun i : Fin 32 ↦ realPoint i 0 := by
  intro i j ij
  change ((coord i 0 : ℤ) : ℝ) < ((coord j 0 : ℤ) : ℝ)
  exact_mod_cast x_checked i j ij

private theorem orientation {i j k : Fin 32} (ij : i < j) (jk : j < k) :
    orient (realPoint i) (realPoint j) (realPoint k) ≠ 0 ∧
    turn (realPoint i) (realPoint j) (realPoint k) = sign i j k := by
  have hm := every_of_lt (every_of_lt (every_of_lt signs_checked k.isLt) jk) ij
  unfold matching at hm
  simp only [realPoint, turn, orient_integerToReal]
  cases e : sign i j k with
  | true =>
    simp [e] at hm
    have h : (0 : ℝ) < (orient (coord i) (coord j) (coord k) : ℤ) := by exact_mod_cast hm
    exact ⟨h.ne', decide_eq_true h⟩
  | false =>
    simp [e] at hm
    have h : ((orient (coord i) (coord j) (coord k) : ℤ) : ℝ) < 0 := by exact_mod_cast hm
    exact ⟨h.ne, decide_eq_false h.not_gt⟩

theorem general_position : GeneralPosition points := by
  classical
  apply (generalPosition_iff_orient_ne_zero _).2
  intro u hu v hv w hw uv uw vw
  obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hu
  obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hv
  obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hw
  have ij : i ≠ j := fun eq ↦ uv (congrArg realPoint eq)
  have ik : i ≠ k := fun eq ↦ uw (congrArg realPoint eq)
  have jk : j ≠ k := fun eq ↦ vw (congrArg realPoint eq)
  have asc {a b c : Fin 32} (ab : a < b) (bc : b < c) := (orientation ab bc).1
  have rot {a b c : Point} (h : orient a b c ≠ 0) : orient b c a ≠ 0 := by rwa [orient_cycle]
  have flip {a b c : Point} (h : orient a b c ≠ 0) : orient a c b ≠ 0 := by rw [orient_swap]; exact neg_ne_zero.mpr h
  rcases lt_or_gt_of_ne ij with a | a
  · rcases lt_or_gt_of_ne jk with b | b
    · exact asc a b
    · rcases lt_or_gt_of_ne ik with c | c
      · exact flip (asc c b)
      · exact rot (asc c a)
  · rcases lt_or_gt_of_ne ik with c | c
    · exact flip (rot (asc a c))
    · rcases lt_or_gt_of_ne jk with b | b
      · exact rot (rot (asc b c))
      · exact flip (rot (rot (asc b a)))

theorem size : points.card = 32 := by
  classical
  have injective : Function.Injective realPoint := fun _ _ eq ↦ increasing.injective (congrArg (· 0) eq)
  simp [points, Finset.card_image_of_injective _ injective]

private theorem antipode : ∀ i : Fin 32, coord (Fin.rev i) = -coord i := by decide +kernel

theorem closed_under_half_turn {p : Point} (hp : p ∈ points) : -p ∈ points := by
  classical
  obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hp
  refine Finset.mem_image.mpr ⟨Fin.rev i, Finset.mem_univ _, ?_⟩
  ext j
  change ((coord (Fin.rev i) j : ℤ) : ℝ) = -((coord i j : ℤ) : ℝ)
  rw [antipode]
  simp

private def steps (k : Nat) := every k fun j ↦ every j fun i ↦
  let v := sign i j k
  every (i + 1) fun h ↦ decide (height v h i j = 0 ∨ height v h i j + 1 ≤ height v h j k)

private def ends (j : Nat) := every j fun i ↦ every (i + 1) fun h ↦
  decide (height false h i j ≤ endpoint false h j ∧ height true h i j ≤ endpoint true h j)

private theorem steps_checked : every 32 steps = true := by native_decide
private theorem ends_checked : every 32 ends = true := by native_decide
private theorem totals_checked : every 32 (fun e ↦ every e fun h ↦
    decide (endpoint true h e + endpoint false h e ≤ 8)) = true := by decide +kernel

private def bounds : Bounds (n := 32) (fun i j k ↦ sign i j k) 6 where
  height v h i j := height v h i j
  endpoint v h j := endpoint v h j
  pair _ _ _ _ := by simp [height]
  step h i j k hi ij jk v eq pos := by
    subst v
    have row := every_of_lt (every_of_lt (every_of_lt (every_of_lt steps_checked k.isLt) jk) ij) (Nat.lt_succ_of_le hi)
    exact (of_decide_eq_true row).resolve_left (Nat.ne_of_gt pos)
  finish h i j hi ij v := by
    have row := of_decide_eq_true (every_of_lt (every_of_lt (every_of_lt ends_checked j.isLt) ij) (Nat.lt_succ_of_le hi))
    cases v with
    | false => exact row.1
    | true => exact row.2
  total h e he := of_decide_eq_true (every_of_lt (every_of_lt totals_checked e.isLt) he)

theorem no_heptagon : ¬ HasConvexNGon 7 points :=
  LowerBound.not_hasConvexNGon_of_convexBound
    (convex_upper bounds (by decide) increasing general_position (fun _ _ _ ij jk ↦ (orientation ij jk).2)) (by decide)

theorem exists_symmetric_32_without_heptagon : ∃ S : Finset Point,
    S.card = 32 ∧ GeneralPosition S ∧ (∀ p ∈ S, -p ∈ S) ∧ ¬ HasConvexNGon 7 S :=
  ⟨points, size, general_position, fun _ hp ↦ closed_under_half_turn hp, no_heptagon⟩

end ErdosSzekeres.HalfTurn.Witness32
