import Tree.ModelDefs

/-! Written by `gentab.py`. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.B5M

theorem colour5_23 : ColourT R5 [2, 3] := by unfold ColourT; decide +kernel
theorem colour5_24 : ColourT R5 [2, 4] := by unfold ColourT; decide +kernel
theorem colour5_25 : ColourT R5 [2, 5] := by unfold ColourT; decide +kernel
theorem colour5_26 : ColourT R5 [2, 6] := by unfold ColourT; decide +kernel
theorem colour5_34 : ColourT R5 [3, 4] := by unfold ColourT; decide +kernel
theorem colour5_35 : ColourT R5 [3, 5] := by unfold ColourT; decide +kernel
theorem colour5_36 : ColourT R5 [3, 6] := by unfold ColourT; decide +kernel
theorem colour5_45 : ColourT R5 [4, 5] := by unfold ColourT; decide +kernel
theorem colour5_46 : ColourT R5 [4, 6] := by unfold ColourT; decide +kernel
theorem colour5_56 : ColourT R5 [5, 6] := by unfold ColourT; decide +kernel

theorem colour_table5 : ∀ D ∈ Ds, ColourT R5 D := by
  simp only [Ds, List.forall_mem_cons]
  exact ⟨colour5_23, colour5_24, colour5_25, colour5_26, colour5_34, colour5_35, colour5_36, colour5_45, colour5_46, colour5_56, by simp⟩

end TwoCase.B5M
