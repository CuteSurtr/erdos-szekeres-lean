import SymSets.Main
import LeanLB.Main

/-!
# RESULTS row D6: `(k-1)`-fold symmetric sets of `2^(k-2)` points without a convex `k`-gon for `k = 3, 4, 5, 6, 8`

`k = 6` is one of the sets of `SymSets.Main`, `k = 8` is `LeanLB.sevenfold64`; the others are small.
-/

namespace SymSets

open ErdosSzekeres LeanLB Real

/-! ## k = 4: a triangle and its centre -/

/-- The rows `1, ω, ω², 0`. -/
def rows4 : List (List ℤ) := [[1, 0, 0], [0, 1, 0], [0, 0, 1], [0, 0, 0]]
/-- Their lattice coordinates, translated by `(1, 1)`. -/
def nat4 : List NP := [(2, 1), (1, 2), (0, 0), (1, 1)]

theorem set4 : ((rows4.map (cycPoint 3)).toFinset).card = 4 ∧ GeneralPosition (rows4.map (cycPoint 3)).toFinset ∧
    Invariant (rotAbout 0 (2 * Real.pi / 3)) (rows4.map (cycPoint 3)).toFinset ∧
    ¬ HasConvexNGon 4 (rows4.map (cycPoint 3)).toFinset := by
  have hlink : rows4.map (cycPoint 3) = nat4.map (embed (1, 0) (-1 / 2, Real.sqrt 3 / 2) (1, 1)) :=
    map_eq_of_link (lat := lat3) (g := unshift (1, 1)) _ _ cycPoint_three (fun _ => rfl) (by decide +kernel)
  obtain ⟨hc, hg, hn⟩ := lowerBound_of_check (B := 2) (L := nat4) (by norm_num) (by decide) (by decide +kernel)
    (by decide +kernel) (embed_scaling (1, 0) (-1 / 2, Real.sqrt 3 / 2) (1, 1)
      (by simp only [one_mul, zero_mul, sub_zero]; positivity))
  have hinv := invariant_of_rows (f := rotAbout 0 (2 * π / 3)) (P := cycPoint 3) (R := mulOmega) rows4
    (fun w => by rw [cycPoint_three, cycPoint_three, rot_three, lat3_mulOmega])
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hlink, hc]; decide
  · rw [hlink]; exact hg
  · intro p hp
    rw [List.mem_toFinset, List.mem_map] at hp ⊢
    obtain ⟨w, hw, rfl⟩ := hp
    have key : ∀ w ∈ rows4, ∃ v ∈ rows4, lat3 v = lat3 (mulOmega w) := by decide +kernel
    obtain ⟨v, hv, hvw⟩ := key w hw
    refine ⟨v, hv, ?_⟩
    rw [cycPoint_three, cycPoint_three, rot_three, hvw, lat3_mulOmega]
  · rw [hlink]; exact hn

/-! ## k = 5: two squares -/

/-- The rows of the orbits of `i` and `-3 - i`. -/
def rows5 : List (List ℤ) := [[0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1], [1, 0, 0, 0],
  [-3, -1, 0, 0], [0, -3, -1, 0], [0, 0, -3, -1], [-1, 0, 0, -3]]
/-- Their lattice coordinates, translated by `(3, 3)`. -/
def nat5 : List NP := [(3, 4), (2, 3), (3, 2), (4, 3), (0, 2), (4, 0), (6, 4), (2, 6)]

theorem set5 : ((rows5.map (cycPoint 4)).toFinset).card = 8 ∧ GeneralPosition (rows5.map (cycPoint 4)).toFinset ∧
    Invariant (rotAbout 0 (2 * Real.pi / 4)) (rows5.map (cycPoint 4)).toFinset ∧
    ¬ HasConvexNGon 5 (rows5.map (cycPoint 4)).toFinset := by
  have hlink : rows5.map (cycPoint 4) = nat5.map (embed (1, 0) (0, 1) (3, 3)) :=
    map_eq_of_link (lat := lat4) (g := unshift (3, 3)) _ _ cycPoint_four (fun _ => rfl) (by decide +kernel)
  obtain ⟨hc, hg, hn⟩ := lowerBound_of_check (B := 3) (L := nat5) (by norm_num) (by decide) (by decide +kernel)
    (by decide +kernel) (embed_scaling (1, 0) (0, 1) (3, 3) (by norm_num))
  have hinv := invariant_of_rows (f := rotAbout 0 (2 * π / 4)) (P := cycPoint 4) (R := shift4) rows5
    (fun w => by rw [cycPoint_four, cycPoint_four, rot_four, lat4_shift4]) (by decide +kernel)
  refine ⟨?_, ?_, hinv, ?_⟩
  · rw [hlink, hc]; decide
  · rw [hlink]; exact hg
  · rw [hlink]; exact hn

/-! ## The row -/

/-- Two opposite points. -/
noncomputable def pair : Finset Point := {![1, 0], ![-1, 0]}

theorem pair_ne : (![1, 0] : Point) ≠ ![-1, 0] := fun h => by
  have := congrFun h 0
  norm_num at this

theorem pair_card : pair.card = 2 := Finset.card_pair pair_ne

theorem set3 : pair.card = 2 ∧ GeneralPosition pair ∧ Invariant (rotAbout 0 (2 * Real.pi / 2)) pair ∧
    ¬ HasConvexNGon 3 pair := by
  refine ⟨pair_card, ?_, ?_, ?_⟩
  · intro a ha b hb c hc hab hac hbc
    exfalso
    have h3 : ({a, b, c} : Finset Point).card = 3 := Finset.card_eq_three.2 ⟨a, b, c, hab, hac, hbc, rfl⟩
    have hsub : ({a, b, c} : Finset Point) ⊆ pair := by
      intro x hx
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl | rfl <;> assumption
    have := Finset.card_le_card hsub
    rw [h3, pair_card] at this
    omega
  · intro p hp
    have e : 2 * Real.pi / 2 = Real.pi := by ring
    unfold pair at hp ⊢
    simp only [Finset.mem_insert, Finset.mem_singleton] at hp ⊢
    rcases hp with rfl | rfl
    · right
      funext i
      fin_cases i <;> simp [rotAbout, e]
    · left
      funext i
      fin_cases i <;> simp [rotAbout, e]
  · rintro ⟨T, hT, hcard, -⟩
    have := Finset.card_le_card hT
    rw [hcard, pair_card] at this
    omega

/-- **RESULTS row D6, the sets.** For `k = 3, 4, 5, 6, 8` there are `2^(k-2)` points in general position, invariant under
the rotation by `2π/(k-1)`, with no `k` points in convex position. -/
theorem primeFoldSets : ∀ k ∈ ({3, 4, 5, 6, 8} : Finset ℕ), ∃ S : Finset Point, S.card = 2 ^ (k - 2) ∧
    GeneralPosition S ∧ Invariant (rotAbout 0 (2 * Real.pi / ((k - 1 : ℕ) : ℝ))) S ∧ ¬ HasConvexNGon k S := by
  intro k hk
  simp only [Finset.mem_insert, Finset.mem_singleton] at hk
  rcases hk with rfl | rfl | rfl | rfl | rfl
  · obtain ⟨h1, h2, h3, h4⟩ := set3
    exact ⟨pair, by rw [h1]; norm_num, h2, by norm_num at h3 ⊢; exact h3, h4⟩
  · obtain ⟨h1, h2, h3, h4⟩ := set4
    exact ⟨_, by rw [h1]; norm_num, h2, by norm_num at h3 ⊢; exact h3, h4⟩
  · obtain ⟨h1, h2, h3, h4⟩ := set5
    exact ⟨_, by rw [h1]; norm_num, h2, by norm_num at h3 ⊢; exact h3, h4⟩
  · obtain ⟨F, hF, -⟩ := fortyNine
    obtain ⟨h1, h2, h3, h4⟩ := hF 0
    exact ⟨F 0, by rw [h1]; norm_num, h2, by norm_num at h3 ⊢; exact h3, h4⟩
  · obtain ⟨h1, h2, h3, h4⟩ := sevenfold64
    exact ⟨_, by rw [h1]; norm_num, h2, by norm_num at h3 ⊢; exact h3, h4⟩

end SymSets
