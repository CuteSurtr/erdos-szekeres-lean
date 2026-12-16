import ErdosSzekeres.Omission.Realization
import ErdosSzekeres.Suk.Reflection

/-!
# Definitions and symmetry lemmas for `ES301ROWS20261216`

Defines the exact population bounds `N66Bound`, `N857Bound`, `N875Bound`, proves `N857Bound C ↔ N875Bound C`
by vertical reflection `ErdosSzekeres.Suk.reflectY`, and provides small list-decomposition helpers.
-/

open ErdosSzekeres ErdosSzekeres.Omission

namespace ES301Rows

/-- `N(8, 6, 6) ≤ B` as a population bound on ordered real configurations (definitionally identical to
`OmissionZRow.N66Bound`). -/
def N66Bound (B : ℕ) : Prop :=
  ∀ n : ℕ, ∀ c : Configuration n, ¬ c.HasCap 6 → ¬ c.HasCup 6 →
    ¬ HasConvexNGon 8 (Finset.univ.image c.point) → n ≤ B

/-- `N(8, 5, 7) ≤ C` as a population bound on ordered real configurations (no 5-cap, no 7-cup, no 8-gon). -/
def N857Bound (C : ℕ) : Prop :=
  ∀ n : ℕ, ∀ c : Configuration n, ¬ c.HasCap 5 → ¬ c.HasCup 7 →
    ¬ HasConvexNGon 8 (Finset.univ.image c.point) → n ≤ C

/-- `N(8, 7, 5) ≤ C` as a population bound on ordered real configurations (no 7-cap, no 5-cup, no 8-gon). -/
def N875Bound (C : ℕ) : Prop :=
  ∀ n : ℕ, ∀ c : Configuration n, ¬ c.HasCap 7 → ¬ c.HasCup 5 →
    ¬ HasConvexNGon 8 (Finset.univ.image c.point) → n ≤ C

/-- Vertical reflection of an ordered configuration preserves x-order, preserves convex polygons,
and exchanges caps and cups. -/
def reflectConfig {n : ℕ} (c : Configuration n) : Configuration n where
  point i := Suk.reflectY (c.point i)
  xOrder := by
    intro i j hij
    simpa [Suk.reflectY_x] using c.xOrder hij
  generalPosition := by
    intro i j k hij hjk
    simpa [Suk.orient_reflectY, neg_ne_zero] using c.generalPosition i j k hij hjk

theorem reflectConfig_hasCap_iff {n k : ℕ} (c : Configuration n) :
    (reflectConfig c).HasCap k ↔ c.HasCup k := by
  constructor
  · rintro ⟨f, hf, hneg⟩
    refine ⟨f, hf, fun i j l hij hjl => ?_⟩
    have h := hneg i j l hij hjl
    simp only [reflectConfig, Suk.orient_reflectY] at h
    linarith
  · rintro ⟨f, hf, hpos⟩
    refine ⟨f, hf, fun i j l hij hjl => ?_⟩
    have h := hpos i j l hij hjl
    simp only [reflectConfig, Suk.orient_reflectY]
    linarith

theorem reflectConfig_hasCup_iff {n k : ℕ} (c : Configuration n) :
    (reflectConfig c).HasCup k ↔ c.HasCap k := by
  constructor
  · rintro ⟨f, hf, hpos⟩
    refine ⟨f, hf, fun i j l hij hjl => ?_⟩
    have h := hpos i j l hij hjl
    simp only [reflectConfig, Suk.orient_reflectY] at h
    linarith
  · rintro ⟨f, hf, hneg⟩
    refine ⟨f, hf, fun i j l hij hjl => ?_⟩
    have h := hneg i j l hij hjl
    simp only [reflectConfig, Suk.orient_reflectY]
    linarith

theorem reflectConfig_no_gon {n G : ℕ} (c : Configuration n)
    (hno : ¬ HasConvexNGon G (Finset.univ.image c.point)) :
    ¬ HasConvexNGon G (Finset.univ.image (reflectConfig c).point) := by
  classical
  intro h
  have himg : Finset.univ.image (reflectConfig c).point =
      (Finset.univ.image c.point).image Suk.reflectY := by
    ext p
    simp [reflectConfig]
  rw [himg] at h
  exact hno (Suk.hasConvexNGon_of_reflectY h)

/-- Cap/cup reflection symmetry: `N(8, 5, 7) ≤ C → N(8, 7, 5) ≤ C`. -/
theorem n875_of_n857 {C : ℕ} (h : N857Bound C) : N875Bound C := by
  intro n c noCap7 noCup5 noOct
  exact h n (reflectConfig c)
    (fun h5 => noCup5 ((reflectConfig_hasCap_iff c).mp h5))
    (fun h7 => noCap7 ((reflectConfig_hasCup_iff c).mp h7))
    (reflectConfig_no_gon c noOct)

/-- Cap/cup reflection symmetry: `N(8, 7, 5) ≤ C → N(8, 5, 7) ≤ C`. -/
theorem n857_of_n875 {C : ℕ} (h : N875Bound C) : N857Bound C := by
  intro n c noCap5 noCup7 noOct
  exact h n (reflectConfig c)
    (fun h7 => noCup7 ((reflectConfig_hasCap_iff c).mp h7))
    (fun h5 => noCap5 ((reflectConfig_hasCup_iff c).mp h5))
    (reflectConfig_no_gon c noOct)

theorem five_list {xs : List ℕ} (len : xs.length = 5) :
    ∃ p1 p2 p3 p4 p5, xs = [p1, p2, p3, p4, p5] := by
  rcases xs with _ | ⟨p1, _ | ⟨p2, _ | ⟨p3, _ | ⟨p4, _ | ⟨p5, _ | ⟨p6, xs⟩⟩⟩⟩⟩⟩ <;>
    simp at len
  exact ⟨p1, p2, p3, p4, p5, rfl⟩

theorem six_list {xs : List ℕ} (len : xs.length = 6) :
    ∃ p1 p2 p3 p4 p5 p6, xs = [p1, p2, p3, p4, p5, p6] := by
  rcases xs with _ | ⟨p1, _ | ⟨p2, _ | ⟨p3, _ | ⟨p4, _ | ⟨p5, _ | ⟨p6, _ | ⟨p7, xs⟩⟩⟩⟩⟩⟩⟩ <;>
    simp at len
  exact ⟨p1, p2, p3, p4, p5, p6, rfl⟩

theorem seven_list {xs : List ℕ} (len : xs.length = 7) :
    ∃ p1 p2 p3 p4 p5 p6 p7, xs = [p1, p2, p3, p4, p5, p6, p7] := by
  rcases xs with _ | ⟨p1, _ | ⟨p2, _ | ⟨p3, _ | ⟨p4, _ | ⟨p5, _ | ⟨p6, _ | ⟨p7, _ | ⟨p8, xs⟩⟩⟩⟩⟩⟩⟩⟩ <;>
    simp at len
  exact ⟨p1, p2, p3, p4, p5, p6, p7, rfl⟩

end ES301Rows
