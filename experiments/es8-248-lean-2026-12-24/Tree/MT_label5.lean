import Tree.ModelDefs

/-! Written by `gentab.py`. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.B5M

theorem label5_23 : LabelT R5 [2, 3] := by unfold LabelT; decide +kernel
theorem label5_24 : LabelT R5 [2, 4] := by unfold LabelT; decide +kernel
theorem label5_25 : LabelT R5 [2, 5] := by unfold LabelT; decide +kernel
theorem label5_26 : LabelT R5 [2, 6] := by unfold LabelT; decide +kernel
theorem label5_34 : LabelT R5 [3, 4] := by unfold LabelT; decide +kernel
theorem label5_35 : LabelT R5 [3, 5] := by unfold LabelT; decide +kernel
theorem label5_36 : LabelT R5 [3, 6] := by unfold LabelT; decide +kernel
theorem label5_45 : LabelT R5 [4, 5] := by unfold LabelT; decide +kernel
theorem label5_46 : LabelT R5 [4, 6] := by unfold LabelT; decide +kernel
theorem label5_56 : LabelT R5 [5, 6] := by unfold LabelT; decide +kernel

theorem label_table5 : ∀ D ∈ Ds, LabelT R5 D := by
  simp only [Ds, List.forall_mem_cons]
  exact ⟨label5_23, label5_24, label5_25, label5_26, label5_34, label5_35, label5_36, label5_45, label5_46, label5_56, by simp⟩

end TwoCase.B5M
