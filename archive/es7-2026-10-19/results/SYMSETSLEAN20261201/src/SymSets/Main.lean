import SymSets.Check.C0
import SymSets.Check.C1
import SymSets.Check.C2
import SymSets.Check.C3
import SymSets.Check.C4
import SymSets.Check.C5
import SymSets.Check.C6
import Mathlib.Data.List.GetD

/-!
# RESULTS row D8: at least 49 order types of fivefold 16-point sets without a convex hexagon
-/

namespace SymSets

open ErdosSzekeres LeanLB

/-- The 49 sets. -/
def dats : List Dat := chunk0 ++ chunk1 ++ chunk2 ++ chunk3 ++ chunk4 ++ chunk5 ++ chunk6

/-- Their invariants, and those of their mirror images. -/
def vals : List (ℕ × ℕ) := vals0 ++ vals1 ++ vals2 ++ vals3 ++ vals4 ++ vals5 ++ vals6

/-- The two invariants of a set. -/
def val (d : Dat) : ℕ × ℕ := (invL d.op d.L, invL d.on d.L)

theorem dats_len : dats.length = 49 := rfl

theorem dats_ok : ∀ d ∈ dats, d.ok 16 4 = true := by
  intro d hd
  unfold dats at hd
  simp only [List.mem_append] at hd
  rcases hd with (((((h | h) | h) | h) | h) | h) | h
  · exact List.all_eq_true.1 ok0 d h
  · exact List.all_eq_true.1 ok1 d h
  · exact List.all_eq_true.1 ok2 d h
  · exact List.all_eq_true.1 ok3 d h
  · exact List.all_eq_true.1 ok4 d h
  · exact List.all_eq_true.1 ok5 d h
  · exact List.all_eq_true.1 ok6 d h

theorem dats_val : dats.map val = vals := by
  have h : ∀ l : List Dat, l.map val = l.map fun d => (invL d.op d.L, invL d.on d.L) := fun _ => rfl
  unfold dats vals
  simp only [List.map_append, h]
  rw [val0, val1, val2, val3, val4, val5, val6]

/-- Different sets have different invariants, also against mirror images. -/
theorem vals_distinct : ∀ i j : Fin 49, i ≠ j →
    (vals.getD i (0, 0)).1 ≠ (vals.getD j (0, 0)).1 ∧ (vals.getD i (0, 0)).1 ≠ (vals.getD j (0, 0)).2 := by decide +kernel

/-- An empty entry. -/
def dd : Dat := ⟨[], [], 0, 0, 0, 0⟩

theorem val_getD (i : ℕ) : val (dats.getD i dd) = vals.getD i (0, 0) := by
  rw [← dats_val, show ((0, 0) : ℕ × ℕ) = val dd from rfl, List.getD_map]

theorem getD_mem (i : Fin 49) : dats.getD i dd ∈ dats := by
  have h : (i : ℕ) < dats.length := by rw [dats_len]; exact i.isLt
  rw [List.getD_eq_getElem _ _ h]
  exact List.getElem_mem h

/-- **RESULTS row D8.** There are 49 sets of 16 points in general position, invariant under the rotation by `2π/5`, without
six points in convex position, of pairwise different order types (also up to reflection). -/
theorem fortyNine : ∃ F : Fin 49 → Finset Point,
    (∀ i, (F i).card = 16 ∧ GeneralPosition (F i) ∧ Invariant (rotAbout 0 (2 * Real.pi / 5)) (F i) ∧ ¬ HasConvexNGon 6 (F i)) ∧
    ∀ i j, i ≠ j → ¬ SameOrderType (F i) (F j) := by
  have hok : ∀ i : Fin 49, (dats.getD i dd).ok 16 4 = true := fun i => dats_ok _ (getD_mem i)
  refine ⟨fun i => (dats.getD i dd).set, fun i => Dat.sound (hok i) (by norm_num) (by norm_num), fun i j hij => ?_⟩
  have hi := val_getD i
  have hj := val_getD j
  obtain ⟨h1, h2⟩ := vals_distinct i j hij
  refine not_same ?_ ?_
  · rw [Dat.inv_pos (hok i) (by norm_num) (by norm_num), Dat.inv_pos (hok j) (by norm_num) (by norm_num)]
    rw [← hi, ← hj] at h1
    exact h1
  · rw [Dat.inv_pos (hok i) (by norm_num) (by norm_num), Dat.inv_neg (hok j) (by norm_num) (by norm_num)]
    rw [← hi, ← hj] at h2
    exact h2

end SymSets
