import Cluster8.Main
open ErdosSzekeres ErdosSzekeres.LowerBound Cluster8
-- the set of 16 · 8 copies itself
example (C : Finset Point) (hcard : C.card = 16) (gp : GeneralPosition C) (hx : DistinctX C)
    (gen : ∀ c ∈ C, ∀ c' ∈ C, c 0 < c' 0 → ∀ e, 1 ≤ e → e ≤ 7 → c' 1 - c 1 ≠ ct 8 e * (c' 0 - c 0)) :
    ∀ᶠ κ : ℝ in nhdsWithin 0 (Set.Ioi 0), HasConvexNGon 9 ((Finset.range 8).biUnion fun j => C.image (bp 8 κ j)) := by
  classical
  filter_upwards [cluster8 C (by omega) gp hx gen] with κ h
  exact h _ fun j hj c hc => Finset.mem_biUnion.2 ⟨j, Finset.mem_range.2 hj, Finset.mem_image_of_mem _ hc⟩
-- the copies: the vertex 0 is (-1, 0), the copy at the vertex j is the copy at the vertex 0 turned by 2πj/8
example (κ : ℝ) (c : Point) : bp 8 κ 0 c = ![-1 + κ * c 0, κ * c 1] := bp_zero 8 κ c
example (κ : ℝ) (j : ℕ) (c : Point) : bp 8 κ j c = CatalanSets.rotP (j * (2 * (Real.pi / (8 : ℕ)))) (bp 8 κ 0 c) := by
  conv_lhs => rw [← Nat.add_zero j]
  exact bp_add 8 κ j 0 c
-- the variables are numbered 1, …, 2338, and a clause of each of some families
example : allVars.length = 2338 := by decide +kernel
example : clause (1, 0, 1, 0, 1) = [3, 4] := by decide +kernel
example : clause (22, 3, 2, 3, 0) = [2 * 2255 + 1, 2 * 2305 + 1] := by decide +kernel
