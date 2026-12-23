import TwoCase.Window
import OneLetter.Final

/-! # The window theorems of `OneLetter` give `WindowCap`

`windowCap_22` (Theorem K6) needs no verdict; `windowCap_cap` (Theorem F) needs the four verdicts `OneLetter.LabelVerdicts`.

The two developments number the letters in opposite directions; one-letter windows are symmetric under `l ↦ S + 1 - l`. -/

open ErdosSzekeres ErdosSzekeres.Omission L13.WordDeletion

namespace TwoCase

theorem letters_reflect (s : List Bool) :
    OneLetter.letters s = (letters s).image fun l => s.length + 1 - l := by
  ext l
  simp only [OneLetter.letters, letters, Finset.mem_image, Finset.mem_filter, Finset.mem_Icc]
  constructor
  · rintro ⟨h, e⟩
    exact ⟨s.length + 1 - l, ⟨by omega, by rwa [show s.length - (s.length + 1 - l) = l - 1 by omega]⟩, by omega⟩
  · rintro ⟨m, ⟨h, e⟩, rfl⟩
    exact ⟨by omega, by rwa [show s.length + 1 - m - 1 = s.length - m by omega]⟩

theorem inRow_reflect {S : ℕ} {C W : Finset ℕ} (hC : C ⊆ Finset.Icc 2 (S - 1)) (hW : W ⊆ Finset.Icc 1 S)
    (h : InRow S C W) :
    OneLetter.InRow S (C.image fun l => S + 1 - l) (W.image fun l => S + 1 - l) := by
  have b (c) (hc : c ∈ C) := Finset.mem_Icc.mp (hC hc)
  rcases h with ⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩
  · have hx' := Finset.mem_Icc.mp (hW (Finset.mem_insert_self x C))
    refine Or.inl ⟨S + 1 - x, Finset.mem_Icc.mpr (by omega), fun h => ?_, by rw [Finset.image_insert]⟩
    obtain ⟨c, hc, e⟩ := Finset.mem_image.mp h
    have := b c hc
    exact hx ((show c = x by omega) ▸ hc)
  · refine Or.inr ⟨S + 1 - y, Finset.mem_image_of_mem _ hy, ?_⟩
    have := b y hy
    ext l
    simp only [Finset.mem_image, Finset.mem_erase, Finset.mem_insert]
    constructor
    · rintro ⟨m, ⟨h1, h2⟩, rfl⟩
      have hm : 1 ≤ m ∧ m ≤ S := by
        rcases h2 with rfl | rfl | h2
        · omega
        · omega
        · have := b m h2; omega
      refine ⟨by omega, ?_⟩
      rcases h2 with rfl | rfl | h2
      · right; left; omega
      · left; omega
      · exact Or.inr (Or.inr ⟨m, h2, rfl⟩)
    · rintro ⟨h1, rfl | rfl | ⟨m, h2, rfl⟩⟩
      · exact ⟨S, ⟨by omega, by simp⟩, by omega⟩
      · exact ⟨1, ⟨by omega, by simp⟩, by omega⟩
      · exact ⟨m, ⟨fun e => h1 (by rw [e]), Or.inr (Or.inr h2)⟩, rfl⟩

/-- The window in the other numbering. -/
theorem window_reflect {A B n a k : ℕ} {s : Fin n → List Bool} {D : Finset ℕ} (hk : 1 ≤ k)
    (len : ∀ v, (s v).length = A + B) (hD : D ⊆ Finset.Icc 2 (A + B - 1))
    (hF : Finset.Ico a (a + k) ⊆ Finset.Icc 2 (A + B - 1)) (hdis : Disjoint D (Finset.Ico a (a + k)))
    (hin : ∀ v, ∃ y ∈ Finset.Ico a (a + k), InRow (A + B) (insert y D) (letters (s v))) :
    ∃ D' a', OneLetter.IsWindow (A + B) D' a' k ∧ ∀ v, OneLetter.InWindow (A + B) D' a' k (OneLetter.letters (s v)) := by
  have m (d) (hd : d ∈ D) := Finset.mem_Icc.mp (hD hd)
  have lo := Finset.mem_Icc.mp (hF (Finset.mem_Ico.mpr ⟨le_refl a, by omega⟩))
  have hi := Finset.mem_Icc.mp (hF (Finset.mem_Ico.mpr ⟨show a ≤ a + k - 1 by omega, by omega⟩))
  refine ⟨D.image fun l => A + B + 1 - l, A + B + 2 - (a + k),
    ⟨hk, by omega, by omega, fun d hd => ?_, fun d hd h => ?_⟩, fun v => ?_⟩
  · obtain ⟨e, he, rfl⟩ := Finset.mem_image.mp hd; have := m e he; omega
  · obtain ⟨e, he, rfl⟩ := Finset.mem_image.mp hd
    have := m e he
    exact Finset.disjoint_left.mp hdis he (Finset.mem_Ico.mpr (by omega))
  · obtain ⟨y, hy, h⟩ := hin v
    have hy' := Finset.mem_Ico.mp hy
    refine ⟨A + B + 1 - y, Finset.mem_Ico.mpr (by omega), ?_⟩
    have := inRow_reflect (Finset.insert_subset (hF hy) hD)
      (fun l hl => by rw [← len v]; exact (Finset.mem_filter.mp hl).1) h
    rwa [Finset.image_insert, ← len v, ← letters_reflect, len v] at this

theorem length_eq {A B n : ℕ} {c : Configuration n} {s : Fin n → List Bool} {f}
    (adm : Admissible (· < ·) (fun u v z : Fin n => c.cup u v z = false) (fun u v z : Fin n => c.cup u v z = true) s A B f)
    (v : Fin n) : (s v).length = A + B := by
  have := adm.counts v
  rw [← OneLetter.count_bits (s v)]
  omega

/-- Theorem K6, no verdict. -/
theorem windowCap_22 {k : ℕ} (hk : 1 ≤ k) : WindowCap k 22 := by
  intro A B n c s f _ oct adm D a _ hD hF hdis hin
  obtain ⟨D', a', w, h⟩ := window_reflect hk (length_eq adm) hD hF hdis hin
  simpa using OneLetter.oneLetter_card_le c oct adm w Finset.univ fun v _ => h v

/-- Theorem F, modulo the four verdicts. -/
theorem windowCap_cap (V : OneLetter.LabelVerdicts) {k : ℕ} (hk : 1 ≤ k) : WindowCap k (OneLetter.cap k) := by
  intro A B n c s f _ oct adm D a _ hD hF hdis hin
  obtain ⟨D', a', w, h⟩ := window_reflect hk (length_eq adm) hD hF hdis hin
  simpa using OneLetter.oneLetter_card_le_cap c oct adm w V Finset.univ fun v _ => h v

end TwoCase

#print axioms TwoCase.windowCap_22
#print axioms TwoCase.windowCap_cap
