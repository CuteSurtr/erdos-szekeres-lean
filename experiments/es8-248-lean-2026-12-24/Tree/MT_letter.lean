import Tree.ModelDefs

/-! Written by `gentab.py`. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.B5M

theorem letter_23 : LetterT [2, 3] := by unfold LetterT; decide +kernel
theorem letter_24 : LetterT [2, 4] := by unfold LetterT; decide +kernel
theorem letter_25 : LetterT [2, 5] := by unfold LetterT; decide +kernel
theorem letter_26 : LetterT [2, 6] := by unfold LetterT; decide +kernel
theorem letter_34 : LetterT [3, 4] := by unfold LetterT; decide +kernel
theorem letter_35 : LetterT [3, 5] := by unfold LetterT; decide +kernel
theorem letter_36 : LetterT [3, 6] := by unfold LetterT; decide +kernel
theorem letter_45 : LetterT [4, 5] := by unfold LetterT; decide +kernel
theorem letter_46 : LetterT [4, 6] := by unfold LetterT; decide +kernel
theorem letter_56 : LetterT [5, 6] := by unfold LetterT; decide +kernel

theorem letter_table : ∀ D ∈ Ds, LetterT D := by
  simp only [Ds, List.forall_mem_cons]
  exact ⟨letter_23, letter_24, letter_25, letter_26, letter_34, letter_35, letter_36, letter_45, letter_46, letter_56, by simp⟩

end TwoCase.B5M
