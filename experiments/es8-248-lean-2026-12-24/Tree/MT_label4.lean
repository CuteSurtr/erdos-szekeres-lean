import Tree.ModelDefs

/-! Written by `gentab.py`. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.B5M

theorem label4_23 : LabelT R4 [2, 3] := by unfold LabelT; decide +kernel
theorem label4_24 : LabelT R4 [2, 4] := by unfold LabelT; decide +kernel
theorem label4_25 : LabelT R4 [2, 5] := by unfold LabelT; decide +kernel
theorem label4_26 : LabelT R4 [2, 6] := by unfold LabelT; decide +kernel
theorem label4_34 : LabelT R4 [3, 4] := by unfold LabelT; decide +kernel
theorem label4_35 : LabelT R4 [3, 5] := by unfold LabelT; decide +kernel
theorem label4_36 : LabelT R4 [3, 6] := by unfold LabelT; decide +kernel
theorem label4_45 : LabelT R4 [4, 5] := by unfold LabelT; decide +kernel
theorem label4_46 : LabelT R4 [4, 6] := by unfold LabelT; decide +kernel
theorem label4_56 : LabelT R4 [5, 6] := by unfold LabelT; decide +kernel

theorem label_table4 : ∀ D ∈ Ds, LabelT R4 D := by
  simp only [Ds, List.forall_mem_cons]
  exact ⟨label4_23, label4_24, label4_25, label4_26, label4_34, label4_35, label4_36, label4_45, label4_46, label4_56, by simp⟩

end TwoCase.B5M
