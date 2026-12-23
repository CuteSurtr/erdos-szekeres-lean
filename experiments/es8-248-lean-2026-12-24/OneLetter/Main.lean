import OneLetter.Build
import ErdosSzekeres.ConvexCycleCuts
import ErdosSzekeres.Omission.Realization
import ErdosSzekeres.Suk.HorizontalCounting

/-! # Theorem K6 for point configurations -/

open ErdosSzekeres ErdosSzekeres.Omission L13.WordDeletion

namespace OneLetter

variable {n : ℕ}

theorem orient_swap12 (a b c : Point) : orient b a c = -orient a b c := by unfold orient; ring

theorem orient_ne_zero (c : Configuration n) {x y z : Fin n} (h1 : x ≠ y) (h2 : y ≠ z) (h3 : x ≠ z) :
    orient (c.point x) (c.point y) (c.point z) ≠ 0 := by
  have g := c.generalPosition
  have s12 := orient_swap12
  have s23 := fun a b d : Point => orient_swap a b d
  rcases lt_or_gt_of_ne h1 with a | a <;> rcases lt_or_gt_of_ne h2 with b | b <;> rcases lt_or_gt_of_ne h3 with d | d
  · exact g x y z a b
  · exact absurd (a.trans b) d.not_gt
  · have := g x z y d b; rw [s23]; simpa using this
  · have := g z x y d a; rw [s23, s12]; simpa using this
  · have := g y x z a d; rw [s12]; simpa using this
  · have := g y z x b d; rw [s12, s23]; simpa using this
  · exact absurd (b.trans a) d.not_gt
  · have := g z y x b a; rw [s12, s23, s12]; simpa using this

/-- The orientation of the points of a configuration obeys the rules used in the window theorem. -/
theorem orientation (c : Configuration n) : Orientation (fun x y z : Fin n => c.cup x y z) where
  swap12 := by
    intro x y z h1 h2 h3
    have h := orient_ne_zero c h1 h2 h3
    have e := orient_swap12 (c.point x) (c.point y) (c.point z)
    have i1 := c.cup_true_iff x y z
    have i2 := c.cup_true_iff y x z
    rw [e] at i2
    rcases lt_or_gt_of_ne h with h | h
    · have a : c.cup x y z = false := by rw [← Bool.not_eq_true, i1]; exact h.not_gt
      have b : c.cup y x z = true := i2.mpr (by linarith)
      simp [a, b]
    · have a : c.cup x y z = true := i1.mpr h
      have b : c.cup y x z = false := by rw [← Bool.not_eq_true, i2]; linarith
      simp [a, b]
  swap23 := by
    intro x y z h1 h2 h3
    have h := orient_ne_zero c h1 h2 h3
    have e := orient_swap (c.point x) (c.point y) (c.point z)
    have i1 := c.cup_true_iff x y z
    have i2 := c.cup_true_iff x z y
    rw [e] at i2
    rcases lt_or_gt_of_ne h with h | h
    · have a : c.cup x y z = false := by rw [← Bool.not_eq_true, i1]; exact h.not_gt
      have b : c.cup x z y = true := i2.mpr (by linarith)
      simp [a, b]
    · have a : c.cup x y z = true := i1.mpr h
      have b : c.cup x z y = false := by rw [← Bool.not_eq_true, i2]; linarith
      simp [a, b]
  sig := by
    intro w x y z wx xy yz
    have pos := Suk.horizontal_positive_transitive c.point c.xOrder w x y z wx xy yz
    have neg := Suk.horizontal_nonpositive_transitive c.point c.xOrder w x y z wx xy yz
    have id : orient (c.point w) (c.point x) (c.point y) - orient (c.point w) (c.point x) (c.point z) +
        orient (c.point w) (c.point y) (c.point z) - orient (c.point x) (c.point y) (c.point z) = 0 := by
      unfold orient; ring
    have i1 := c.cup_true_iff w x y
    have i2 := c.cup_true_iff w x z
    have i3 := c.cup_true_iff w y z
    have i4 := c.cup_true_iff x y z
    dsimp only at pos neg
    generalize orient (c.point w) (c.point x) (c.point y) = o1 at *
    generalize orient (c.point w) (c.point x) (c.point z) = o2 at *
    generalize orient (c.point w) (c.point y) (c.point z) = o3 at *
    generalize orient (c.point x) (c.point y) (c.point z) = o4 at *
    generalize c.cup w x y = b1 at *
    generalize c.cup w x z = b2 at *
    generalize c.cup w y z = b3 at *
    generalize c.cup x y z = b4 at *
    have alt1 : ¬ (0 < o1 ∧ ¬ 0 < o2 ∧ 0 < o3 ∧ ¬ 0 < o4) := by
      rintro ⟨h1, h2, h3, h4⟩; linarith
    have alt2 : ¬ (¬ 0 < o1 ∧ 0 < o2 ∧ ¬ 0 < o3 ∧ 0 < o4) := by
      rintro ⟨h1, h2, h3, h4⟩; linarith
    rw [← i1, ← i2, ← i3, ← i4] at alt1 alt2
    rw [← i1, ← i4, ← i2, ← i3] at pos neg
    clear i1 i2 i3 i4 id
    revert pos neg alt1 alt2
    cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> simp [sigOk]

/-- Eight points whose ordered triples are all positive are a convex octagon. -/
theorem octagon_of_hasOct (c : Configuration n) (h : Sys.HasOct (fun x y z : Fin n => c.cup x y z)) :
    HasConvexNGon 8 (Finset.univ.image c.point) := by
  obtain ⟨e, inj, pos⟩ := h
  have hp : Function.Injective c.point := fun _ _ eq => c.xOrder.injective (congrArg (· 0) eq)
  exact hasConvexNGon_of_positive_cycle (by omega) c.point hp ⟨e, inj⟩
    (fun i => Finset.mem_image_of_mem c.point (Finset.mem_univ (e i)))
    (fun i j l ij jl => (c.cup_true_iff _ _ _).mp (pos i j l ij jl))

/-- **Theorem K6.**  Let `c` be a configuration without convex octagon and `w` an admissible system of words with `A`
entries `true` and `B` entries `false` (the outgoing words of the root box, a face, incoming words, ...).  Every
one-letter window contains the words of at most 22 points, for every number `k` of rows and every position. -/
theorem oneLetter_card_le {A B k a : ℕ} {D : Finset ℕ} (c : Configuration n)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) {w : Fin n → List Bool} {f : Fin n → Fin n → ℕ × ℕ}
    (adm : Admissible (· < ·) (fun u v z : Fin n => c.cup u v z = false) (fun u v z : Fin n => c.cup u v z = true)
      w A B f)
    (hw : IsWindow (A + B) D a k) (Y : Finset (Fin n)) (hY : ∀ v ∈ Y, InWindow (A + B) D a k (letters (w v))) :
    Y.card ≤ 22 :=
  window_card_le (orientation c) hw adm (fun h => noOct (octagon_of_hasOct c h)) Y hY

end OneLetter

#print axioms OneLetter.oneLetter_card_le
