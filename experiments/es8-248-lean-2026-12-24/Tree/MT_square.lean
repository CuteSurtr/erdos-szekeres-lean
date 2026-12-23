import Tree.ModelDefs

/-! Written by `gentab.py`. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.B5M

theorem square_23 : SquareT [2, 3] := by unfold SquareT; decide +kernel
theorem square_24 : SquareT [2, 4] := by unfold SquareT; decide +kernel
theorem square_25 : SquareT [2, 5] := by unfold SquareT; decide +kernel
theorem square_26 : SquareT [2, 6] := by unfold SquareT; decide +kernel
theorem square_34 : SquareT [3, 4] := by unfold SquareT; decide +kernel
theorem square_35 : SquareT [3, 5] := by unfold SquareT; decide +kernel
theorem square_36 : SquareT [3, 6] := by unfold SquareT; decide +kernel
theorem square_45 : SquareT [4, 5] := by unfold SquareT; decide +kernel
theorem square_46 : SquareT [4, 6] := by unfold SquareT; decide +kernel
theorem square_56 : SquareT [5, 6] := by unfold SquareT; decide +kernel

theorem square_table : ∀ D ∈ Ds, SquareT D := by
  simp only [Ds, List.forall_mem_cons]
  exact ⟨square_23, square_24, square_25, square_26, square_34, square_35, square_36, square_45, square_46, square_56, by simp⟩

end TwoCase.B5M
