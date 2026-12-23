import Tree.ModelDefs

/-! Written by `gentab.py`. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.B5M

theorem cap4_23 : CapT R4 [2, 3] := by unfold CapT; decide +kernel
theorem cap4_24 : CapT R4 [2, 4] := by unfold CapT; decide +kernel
theorem cap4_25 : CapT R4 [2, 5] := by unfold CapT; decide +kernel
theorem cap4_26 : CapT R4 [2, 6] := by unfold CapT; decide +kernel
theorem cap4_34 : CapT R4 [3, 4] := by unfold CapT; decide +kernel
theorem cap4_35 : CapT R4 [3, 5] := by unfold CapT; decide +kernel
theorem cap4_36 : CapT R4 [3, 6] := by unfold CapT; decide +kernel
theorem cap4_45 : CapT R4 [4, 5] := by unfold CapT; decide +kernel
theorem cap4_46 : CapT R4 [4, 6] := by unfold CapT; decide +kernel
theorem cap4_56 : CapT R4 [5, 6] := by unfold CapT; decide +kernel

theorem cap_table4 : ∀ D ∈ Ds, CapT R4 D := by
  simp only [Ds, List.forall_mem_cons]
  exact ⟨cap4_23, cap4_24, cap4_25, cap4_26, cap4_34, cap4_35, cap4_36, cap4_45, cap4_46, cap4_56, by simp⟩

end TwoCase.B5M
