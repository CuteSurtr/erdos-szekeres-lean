import N66L16.Sem

/-!
# N66L16.Reverse: N5, the reversal (x, y) -> (-x, y)

The points are renumbered from the right, so x stays increasing; the orientation changes its sign twice (reflection, exchange
of the first and the third point), so every triple keeps its colour.
-/

namespace N66L16
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks N66E15 N66G15

/-- Reflection in the vertical axis. -/
def reflectX : Point ≃ₗ[ℝ] Point where
  toFun p := ![-p 0, p 1]
  invFun p := ![-p 0, p 1]
  left_inv p := by ext i; fin_cases i <;> simp
  right_inv p := by ext i; fin_cases i <;> simp
  map_add' p q := by ext i; fin_cases i <;> simp [add_comm]
  map_smul' r p := by ext i; fin_cases i <;> simp

theorem reflectX_x (p : Point) : reflectX p 0 = -p 0 := rfl
theorem reflectX_y (p : Point) : reflectX p 1 = p 1 := rfl
theorem reflectX_reflectX (p : Point) : reflectX (reflectX p) = p := by
  ext i; fin_cases i <;> simp [reflectX_x, reflectX_y]

theorem orient_reflectX (a b c : Point) : orient (reflectX c) (reflectX b) (reflectX a) = orient a b c := by
  simp only [orient, reflectX_x, reflectX_y]
  ring

variable {n : ℕ}

/-- The reversed configuration. -/
noncomputable def reverseConf (c : Configuration n) : Configuration n where
  point := fun i => reflectX (c.point i.rev)
  xOrder := fun i j h => by
    have := c.xOrder (Fin.rev_lt_rev.2 h)
    simp only [reflectX_x] at this ⊢
    exact neg_lt_neg this
  generalPosition := fun i j k hij hjk => by
    rw [orient_reflectX]
    exact c.generalPosition _ _ _ (Fin.rev_lt_rev.2 hjk) (Fin.rev_lt_rev.2 hij)

theorem reverse_cup (c : Configuration n) : Reversed n c.cup (reverseConf c).cup := by
  intro i j k hij hjk hk
  have hi : i < n := by omega
  have hj : j < n := by omega
  have e1 : (reverseConf c).cup i j k = (reverseConf c).cup (⟨i, hi⟩ : Fin n) (⟨j, hj⟩ : Fin n) (⟨k, hk⟩ : Fin n) := rfl
  have e2 : c.cup (n - 1 - k) (n - 1 - j) (n - 1 - i) =
      c.cup (Fin.rev ⟨k, hk⟩ : Fin n) (Fin.rev ⟨j, hj⟩ : Fin n) (Fin.rev ⟨i, hi⟩ : Fin n) := by
    simp only [Fin.val_rev]
    congr 1 <;> omega
  rw [e1, e2]
  apply Bool.eq_iff_iff.2
  rw [Configuration.cup_true_iff, Configuration.cup_true_iff]
  change 0 < orient (reflectX _) (reflectX _) (reflectX _) ↔ _
  rw [orient_reflectX]

theorem rev_mono {k : ℕ} {f : Fin k → Fin n} (hf : StrictMono f) : StrictMono fun i : Fin k => (f i.rev).rev :=
  fun _ _ h => Fin.rev_lt_rev.2 (hf (Fin.rev_lt_rev.2 h))

theorem reverse_noCap {c : Configuration n} {k : ℕ} (h : ¬ c.HasCap k) : ¬ (reverseConf c).HasCap k := by
  rintro ⟨f, hf, hcap⟩
  refine h ⟨fun i => (f i.rev).rev, rev_mono hf, fun i j l hij hjl => ?_⟩
  have := hcap l.rev j.rev i.rev (Fin.rev_lt_rev.2 hjl) (Fin.rev_lt_rev.2 hij)
  change orient (reflectX _) (reflectX _) (reflectX _) < 0 at this
  rwa [orient_reflectX] at this

theorem reverse_noCup {c : Configuration n} {k : ℕ} (h : ¬ c.HasCup k) : ¬ (reverseConf c).HasCup k := by
  rintro ⟨f, hf, hcup⟩
  refine h ⟨fun i => (f i.rev).rev, rev_mono hf, fun i j l hij hjl => ?_⟩
  have := hcup l.rev j.rev i.rev (Fin.rev_lt_rev.2 hjl) (Fin.rev_lt_rev.2 hij)
  change 0 < orient (reflectX _) (reflectX _) (reflectX _) at this
  rwa [orient_reflectX] at this

theorem reverse_noOct {c : Configuration n} (h : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    ¬ HasConvexNGon 8 (Finset.univ.image (reverseConf c).point) := by
  classical
  intro hc
  apply h
  have h1 := hc.linearEquiv reflectX
  have : (Finset.univ.image (reverseConf c).point).image reflectX = Finset.univ.image c.point := by
    ext p
    simp only [Finset.mem_image, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨q, ⟨i, rfl⟩, rfl⟩
      exact ⟨i.rev, (reflectX_reflectX _).symm⟩
    · rintro ⟨i, rfl⟩
      refine ⟨_, ⟨i.rev, rfl⟩, ?_⟩
      change reflectX (reflectX (c.point i.rev.rev)) = _
      rw [reflectX_reflectX, Fin.rev_rev]
  rwa [this] at h1

/-- **N5.** -/
theorem reverse_holds : ∀ n (c : Configuration n), InClass c →
    ∃ c' : Configuration n, InClass c' ∧ Reversed n c.cup c'.cup := fun _ c hc =>
  ⟨reverseConf c, ⟨reverse_noCap hc.1, reverse_noCup hc.2.1, reverse_noOct hc.2.2⟩, reverse_cup c⟩

end N66L16

#print axioms N66L16.reverse_holds
