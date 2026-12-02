import MirrorGen.Theorem
open ErdosSzekeres MirrorGen Split

-- the identities as equations between the two maxima
example (j : ℕ) (hj : 2 ≤ j) (v w : ℕ) (hv : IsGreatest (etvSizes (2 * j) j (2 * j)) v) (hw : IsGreatest (mirrorSizes (2 * j)) w) : w = 2 * v + 2 := by
  obtain ⟨v', h1, h2⟩ := mirror_even j hj
  rw [hv.unique h1]
  exact hw.unique h2

example (j : ℕ) (hj : 2 ≤ j) (v w : ℕ) (hv : IsGreatest (etvSizes (2 * j - 1) j (2 * j - 1)) v) (hw : IsGreatest (mirrorSizes (2 * j - 1)) w) : w = 2 * v := by
  obtain ⟨v', h1, h2⟩ := mirror_odd j hj
  rw [hv.unique h1]
  exact hw.unique h2

-- the definitions are not vacuous: `N(4, 2, 4) = 1` and so `N_mirror(4) = 4`
theorem n424 : IsGreatest (etvSizes 4 2 4) 1 := by
  classical
  constructor
  · refine ⟨{0}, ⟨?_, ?_, ?_, ?_, ?_⟩, Finset.card_singleton _⟩
    · intro a ha b hb d hd hab
      rw [Finset.mem_singleton] at ha hb
      exact absurd (ha.trans hb.symm) hab
    · intro a ha b hb _
      rw [Finset.mem_coe, Finset.mem_singleton] at ha hb
      rw [ha, hb]
    · rintro ⟨T, hT, hc, -⟩
      have := Finset.card_le_card hT
      rw [Finset.card_singleton] at this
      omega
    · intro C hC hc
      have := Finset.card_le_card hC
      rw [Finset.card_singleton] at this
      omega
    · intro C hC hc
      have := Finset.card_le_card hC
      rw [Finset.card_singleton] at this
      omega
  · rintro m ⟨X, hX, rfl⟩
    by_contra hgt
    obtain ⟨C, hC, hC2, hcap⟩ := exists_cap_two (X := X) (by omega)
    exact hX.noCap C hC hC2 hcap

example : IsGreatest (mirrorSizes 4) 4 := by
  obtain ⟨v, h1, h2⟩ := mirror_even 2 le_rfl
  have hv : v = 1 := h1.unique n424
  subst hv
  exact h2

-- the statement of `Bad1` is false for every `j`
example (j : ℕ) (hj : 2 ≤ j) : ¬∃ v, IsGreatest (etvSizes (2 * j) j (2 * j)) v ∧ IsGreatest (mirrorSizes (2 * j)) (2 * v) := by
  rintro ⟨v, hv, hw⟩
  obtain ⟨v', h1, h2⟩ := mirror_even j hj
  have e1 := hv.unique h1
  have e2 := hw.unique h2
  omega
