import Tree.ModelDefs

/-! Written by `gentab.py`. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.B5M

theorem cap5_23 : CapT R5 [2, 3] := by unfold CapT; decide +kernel
theorem cap5_24 : CapT R5 [2, 4] := by unfold CapT; decide +kernel
theorem cap5_25 : CapT R5 [2, 5] := by unfold CapT; decide +kernel
theorem cap5_26 : CapT R5 [2, 6] := by unfold CapT; decide +kernel
theorem cap5_34 : CapT R5 [3, 4] := by unfold CapT; decide +kernel
theorem cap5_35 : CapT R5 [3, 5] := by unfold CapT; decide +kernel
theorem cap5_36 : CapT R5 [3, 6] := by unfold CapT; decide +kernel
theorem cap5_45 : CapT R5 [4, 5] := by unfold CapT; decide +kernel
theorem cap5_46 : CapT R5 [4, 6] := by unfold CapT; decide +kernel
theorem cap5_56 : CapT R5 [5, 6] := by unfold CapT; decide +kernel

theorem cap_table5 : ∀ D ∈ Ds, CapT R5 D := by
  simp only [Ds, List.forall_mem_cons]
  exact ⟨cap5_23, cap5_24, cap5_25, cap5_26, cap5_34, cap5_35, cap5_36, cap5_45, cap5_46, cap5_56, by simp⟩

end TwoCase.B5M
