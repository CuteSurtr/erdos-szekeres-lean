import Mirror910.Cert958
import Mirror910.Cert1059
import Mirror910.Cert959
import Mirror910.Cert10510

/-!
# Improved zero-SAT upper bounds for `N_mirror(9)`, `N_mirror(10)`, and open ETV cases in Lean 4

Unconditional Lean-checked theorems (standard axioms `[propext, Classical.choice, Quot.sound]`, zero SAT verdicts,
zero hypotheses):
- `Mirror910.etv_9_5_8`: `N(9, 5, 8) ≤ 79` (prior `84`, −5)
- `Mirror910.etv_10_5_9`: `N(10, 5, 9) ≤ 114` (prior `120`, −6)
- `Mirror910.etv_9_5_9`: `N(9, 5, 9) ≤ 103` (prior `113`, −10)
- `Mirror910.etv_10_5_10`: `N(10, 5, 10) ≤ 145` (prior `157`, −12)
- `Mirror910.mirror_9_le_206`: `∀ m ∈ MirrorGen.mirrorSizes 9, m ≤ 206` (prior `226`, −20)
- `Mirror910.mirror_10_le_292`: `∀ m ∈ MirrorGen.mirrorSizes 10, m ≤ 292` (prior `316`, −24)
- `Mirror910.mirror_9`: every mirror-symmetric general-position set with `207 ≤ S.card` has a convex 9-gon
- `Mirror910.mirror_10`: every mirror-symmetric general-position set with `293 ≤ S.card` has a convex 10-gon
-/

namespace Mirror910
open ErdosSzekeres MirrorGen

/-- **`N(9, 5, 8) ≤ 79`** (prior `84`). -/
theorem etv_9_5_8 (X : Finset Point) (hX : ETV 9 5 8 X) : X.card ≤ 79 := cert958_bound X hX

/-- **`N(10, 5, 9) ≤ 114`** (prior `120`). -/
theorem etv_10_5_9 (X : Finset Point) (hX : ETV 10 5 9 X) : X.card ≤ 114 := cert1059_bound X hX

/-- **`N(9, 5, 9) ≤ 103`** (prior `113`). -/
theorem etv_9_5_9 (X : Finset Point) (hX : ETV 9 5 9 X) : X.card ≤ 103 := cert959_bound X hX

/-- **`N(10, 5, 10) ≤ 145`** (prior `157`). -/
theorem etv_10_5_10 (X : Finset Point) (hX : ETV 10 5 10 X) : X.card ≤ 145 := cert10510_bound X hX

/-- **`N_mirror(9) ≤ 206`** (prior `226`, improvement −20), via `MirrorGen.mirror_odd` (`j = 5`). -/
theorem mirror_9_le_206 : ∀ m ∈ mirrorSizes 9, m ≤ 206 := by
  obtain ⟨v, hvE, hvM⟩ := mirror_odd (j := 5) (by omega)
  have hv103 : v ≤ 103 := by
    obtain ⟨X, hX, rfl⟩ := hvE.1
    exact etv_9_5_9 X hX
  intro m hm
  have hle : m ≤ 2 * v := hvM.2 hm
  omega

/-- **`N_mirror(10) ≤ 292`** (prior `316`, improvement −24), via `MirrorGen.mirror_even` (`j = 5`). -/
theorem mirror_10_le_292 : ∀ m ∈ mirrorSizes 10, m ≤ 292 := by
  obtain ⟨v, hvE, hvM⟩ := mirror_even (j := 5) (by omega)
  have hv145 : v ≤ 145 := by
    obtain ⟨X, hX, rfl⟩ := hvE.1
    exact etv_10_5_10 X hX
  intro m hm
  have hle : m ≤ 2 * v + 2 := hvM.2 hm
  omega

/-- Every set of at least 207 points in general position invariant under a line reflection contains a convex 9-gon. -/
theorem mirror_9 (S : Finset Point) (n0 n1 c : ℝ) (hn : n0 ^ 2 + n1 ^ 2 = 1)
    (hgp : GeneralPosition S) (hinv : ∀ p ∈ S, MirrorOdd.lineRefl n0 n1 c p ∈ S)
    (hcard : 207 ≤ S.card) : HasConvexNGon 9 S := by
  by_contra hno
  have hle := mirror_9_le_206 S.card ⟨S, hgp, ⟨n0, n1, c, hn, hinv⟩, hno, rfl⟩
  omega

/-- Every set of at least 293 points in general position invariant under a line reflection contains a convex 10-gon. -/
theorem mirror_10 (S : Finset Point) (n0 n1 c : ℝ) (hn : n0 ^ 2 + n1 ^ 2 = 1)
    (hgp : GeneralPosition S) (hinv : ∀ p ∈ S, MirrorOdd.lineRefl n0 n1 c p ∈ S)
    (hcard : 293 ≤ S.card) : HasConvexNGon 10 S := by
  by_contra hno
  have hle := mirror_10_le_292 S.card ⟨S, hgp, ⟨n0, n1, c, hn, hinv⟩, hno, rfl⟩
  omega

end Mirror910
