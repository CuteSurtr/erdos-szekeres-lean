import LemmaZ

/-! Eighteen geometric octagon obstructions inside the seventy N66 states. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks

set_option maxRecDepth 100000
set_option maxHeartbeats 12000000

namespace OmissionN66Partial

/-- The archived cycle orders, with the original 2,685-row catalog numbering recorded in the replay receipt. -/
private def cycles : List (List (Fin 252)) :=
  [[1, 7, 13, 22, 34, 25, 17, 11],
    [1, 7, 20, 31, 46, 35, 26, 11],
    [4, 7, 40, 55, 75, 47, 35, 25],
    [5, 13, 20, 31, 46, 35, 26, 17],
    [5, 13, 29, 57, 77, 62, 36, 17],
    [6, 22, 31, 43, 79, 63, 49, 11],
    [9, 20, 29, 73, 94, 78, 36, 26],
    [10, 22, 42, 57, 96, 80, 49, 17],
    [14, 20, 29, 73, 94, 78, 48, 35],
    [15, 22, 42, 57, 96, 80, 63, 25],
    [16, 31, 42, 57, 96, 80, 49, 26],
    [16, 31, 42, 73, 115, 97, 49, 26],
    [21, 29, 40, 90, 112, 78, 62, 47],
    [32, 42, 55, 108, 151, 97, 80, 47],
    [33, 43, 57, 73, 115, 97, 63, 48],
    [33, 43, 72, 90, 153, 116, 63, 48],
    [44, 57, 72, 108, 170, 116, 80, 62],
    [58, 73, 90, 108, 187, 116, 97, 78]]

/-- A bounded transversal chooses a vertex of the first cycle and removes the cycles containing it. -/
private def hitsWithin : Nat → List (List (Fin 252)) → Bool
  | 0, rows => rows.isEmpty
  | _ + 1, [] => true
  | k + 1, r :: rs => r.any fun i => hitsWithin k (rs.filter fun q => !(q.contains i))

private theorem hitsWithin_of {k : Nat} {H : Finset (Fin 252)} {rows : List (List (Fin 252))}
    (bound : H.card ≤ k) (hit : ∀ r ∈ rows, ∃ i ∈ r, i ∈ H) : hitsWithin k rows = true := by
  induction k generalizing H rows with
  | zero =>
    have empty : H = ∅ := Finset.card_eq_zero.mp (by omega)
    subst H
    cases rows with
    | nil => rfl
    | cons r rs =>
      obtain ⟨i, _, hi⟩ := hit r (by simp)
      simp at hi
  | succ k ih =>
    cases rows with
    | nil => rfl
    | cons r rs =>
      obtain ⟨x, hxr, hxH⟩ := hit r (by simp)
      apply List.any_eq_true.mpr
      refine ⟨x, hxr, ih (H := H.erase x) (by rw [Finset.card_erase_of_mem hxH]; omega) ?_⟩
      intro q hq
      obtain ⟨hq', hn⟩ := List.mem_filter.mp hq
      have absent : x ∉ q := by simpa using hn
      obtain ⟨y, hy, hyH⟩ := hit q (by simp [hq'])
      exact ⟨y, hy, Finset.mem_erase.mpr ⟨fun hyx => absent (hyx ▸ hy), hyH⟩⟩

private theorem geometricChecks : ∀ r ∈ cycles,
    CycleValid r ∧ r.length = 8 ∧ ∀ i ∈ r, i.val ∈ OmissionZRow.zIndices := by
  decide +kernel

private theorem transversalCheck : hitsWithin 5 cycles = false := by
  decide +kernel

/-- In every balanced octagon-free configuration, at least six of the seventy Z states are absent. -/
theorem six_z_holes {n : ℕ} (c : Configuration n) (noCap : ¬ c.HasCap 7)
    (noCup : ¬ c.HasCup 7) (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    6 ≤ (OmissionZRow.Z \ c.occupied noCap noCup).card := by
  by_contra! small
  have hit : ∀ r ∈ cycles, ∃ i ∈ r, i ∈ OmissionZRow.Z \ c.occupied noCap noCup := by
    intro r hr
    obtain ⟨valid, len, inside⟩ := geometricChecks r hr
    have holes := c.list_cycle_hole_bound noCap noCup noOct r valid
    rw [len] at holes
    obtain ⟨i, hi⟩ := Finset.card_pos.mp (show 0 < (r.toFinset \ c.occupied noCap noCup).card by omega)
    obtain ⟨hrow, hmissing⟩ := Finset.mem_sdiff.mp hi
    have hr' : i ∈ r := by simpa using hrow
    exact ⟨i, hr', Finset.mem_sdiff.mpr ⟨(OmissionZRow.Z_eq i).mpr (inside i hr'), hmissing⟩⟩
  have good := hitsWithin_of (k := 5) (by omega) hit
  rw [transversalCheck] at good
  contradiction

/-- With no six-cap and no six-cup, every occupied state is one of the seventy N66 states. -/
private theorem occupied_subset {n : ℕ} (c : Configuration n) (cap6 : ¬ c.HasCap 6)
    (cup6 : ¬ c.HasCup 6) (cap7 : ¬ c.HasCap 7) (cup7 : ¬ c.HasCup 7) :
    c.occupied cap7 cup7 ⊆ OmissionZRow.Z := by
  intro i hi
  obtain ⟨v, _, rfl⟩ := Finset.mem_image.mp hi
  have labels4 : ∀ u < v.val, (labels c.cup u v).1 ≤ 4 ∧ (labels c.cup u v).2 ≤ 4 := by
    intro u hu
    have a := rank_lt_of_avoids n c.cup false 6 (by omega) (c.avoids_of_noCap cap6) u v hu v.isLt
    have b := rank_lt_of_avoids n c.cup true 6 (by omega) (c.avoids_of_noCup cup6) u v hu v.isLt
    simp only [labels]; omega
  have h0 : column c.cup v 0 ≤ 4 := by
    unfold column
    apply Finset.sup_le
    intro u hu
    have h := (labels4 _ (Finset.mem_range.mp hu)).2
    split_ifs <;> omega
  have h4 : column c.cup v 4 = 0 := by
    apply Nat.eq_zero_of_le_zero
    unfold column
    apply Finset.sup_le
    intro u hu
    have h := (labels4 _ (Finset.mem_range.mp hu)).1
    split_ifs <;> omega
  simp only [OmissionZRow.Z, Finset.mem_filter, Finset.mem_univ, true_and]
  rw [OmissionZRow.owner_profile c cap7 cup7 v]
  simpa [OmissionZRow.zProfile, List.ofFn_succ] using And.intro h0 h4

/-- In a real general-position configuration with no six-cap, six-cup or convex octagon, there are at most 64 points. -/
theorem n66_bound_64 : OmissionZRow.N66Bound 64 := by
  intro n c cap6 cup6 noOct
  have cap7 : ¬ c.HasCap 7 := by
    rintro ⟨f, hf, h⟩
    exact cap6 ⟨fun i : Fin 6 => f i.castSucc, hf.comp Fin.strictMono_castSucc,
      fun i j k hij hjk => h i.castSucc j.castSucc k.castSucc hij hjk⟩
  have cup7 : ¬ c.HasCup 7 := by
    rintro ⟨f, hf, h⟩
    exact cup6 ⟨fun i : Fin 6 => f i.castSucc, hf.comp Fin.strictMono_castSucc,
      fun i j k hij hjk => h i.castSucc j.castSucc k.castSucc hij hjk⟩
  have card := Finset.card_sdiff_add_card_eq_card (occupied_subset c cap6 cup6 cap7 cup7)
  rw [c.occupied_card, OmissionZRow.Z_card] at card
  have := six_z_holes c cap7 cup7 noOct
  omega

end OmissionN66Partial

#print axioms OmissionN66Partial.six_z_holes
#print axioms OmissionN66Partial.n66_bound_64
