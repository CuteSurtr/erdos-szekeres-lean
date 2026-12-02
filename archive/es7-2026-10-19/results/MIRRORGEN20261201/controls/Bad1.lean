import MirrorGen.Theorem
open ErdosSzekeres MirrorGen
-- must fail: without the two axis points (`N_mirror(2j) = 2N`)
example (j : ℕ) (hj : 2 ≤ j) : ∃ v, IsGreatest (etvSizes (2 * j) j (2 * j)) v ∧ IsGreatest (mirrorSizes (2 * j)) (2 * v) := by
  obtain ⟨v, h1, h2⟩ := mirror_even j hj
  exact ⟨v, h1, h2⟩
