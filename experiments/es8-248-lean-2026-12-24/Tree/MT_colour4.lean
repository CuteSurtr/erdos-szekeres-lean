import Tree.ModelDefs

/-! Written by `gentab.py`. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.B5M

theorem colour4_23 : ColourT R4 [2, 3] := by unfold ColourT; decide +kernel
theorem colour4_24 : ColourT R4 [2, 4] := by unfold ColourT; decide +kernel
theorem colour4_25 : ColourT R4 [2, 5] := by unfold ColourT; decide +kernel
theorem colour4_26 : ColourT R4 [2, 6] := by unfold ColourT; decide +kernel
theorem colour4_34 : ColourT R4 [3, 4] := by unfold ColourT; decide +kernel
theorem colour4_35 : ColourT R4 [3, 5] := by unfold ColourT; decide +kernel
theorem colour4_36 : ColourT R4 [3, 6] := by unfold ColourT; decide +kernel
theorem colour4_45 : ColourT R4 [4, 5] := by unfold ColourT; decide +kernel
theorem colour4_46 : ColourT R4 [4, 6] := by unfold ColourT; decide +kernel
theorem colour4_56 : ColourT R4 [5, 6] := by unfold ColourT; decide +kernel

theorem colour_table4 : ∀ D ∈ Ds, ColourT R4 D := by
  simp only [Ds, List.forall_mem_cons]
  exact ⟨colour4_23, colour4_24, colour4_25, colour4_26, colour4_34, colour4_35, colour4_36, colour4_45, colour4_46, colour4_56, by simp⟩

end TwoCase.B5M
