import Tree.ModelDefs

/-! Written by `gentab.py`. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.B5M

theorem word_23 : WordT [2, 3] := by unfold WordT; decide +kernel
theorem word_24 : WordT [2, 4] := by unfold WordT; decide +kernel
theorem word_25 : WordT [2, 5] := by unfold WordT; decide +kernel
theorem word_26 : WordT [2, 6] := by unfold WordT; decide +kernel
theorem word_34 : WordT [3, 4] := by unfold WordT; decide +kernel
theorem word_35 : WordT [3, 5] := by unfold WordT; decide +kernel
theorem word_36 : WordT [3, 6] := by unfold WordT; decide +kernel
theorem word_45 : WordT [4, 5] := by unfold WordT; decide +kernel
theorem word_46 : WordT [4, 6] := by unfold WordT; decide +kernel
theorem word_56 : WordT [5, 6] := by unfold WordT; decide +kernel

theorem word_table : ∀ D ∈ Ds, WordT D := by
  simp only [Ds, List.forall_mem_cons]
  exact ⟨word_23, word_24, word_25, word_26, word_34, word_35, word_36, word_45, word_46, word_56, by simp⟩

end TwoCase.B5M
