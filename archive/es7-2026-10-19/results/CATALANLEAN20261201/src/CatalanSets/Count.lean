import CatalanSets.Cluster

/-!
# The number of points (Lemma R3): `leaves h (h+1) = Cat(h+1) - Cat(h)`
-/

namespace CatalanSets

/-- The closed form. -/
theorem leaves_closed (k b : ℕ) (hb : b ≤ k + 1) : leaves (k + 1) (b + 1) + (k + b).choose (k + 3) = (k + b).choose k := by
  induction k generalizing b with
  | zero =>
    rw [leaves_one (Or.inl (by omega)), Nat.choose_zero_right, Nat.choose_eq_zero_of_lt (by omega)]
  | succ k ihk =>
    induction b with
    | zero => rw [leaves_one (Or.inr (by omega)), Nat.add_zero, Nat.choose_self, Nat.choose_eq_zero_of_lt (by omega)]
    | succ b ihb =>
      have h1 : leaves (k + 2) (b + 1) + (k + b + 1).choose (k + 4) = (k + b + 1).choose (k + 1) := by
        have := ihb (by omega)
        rwa [show k + 1 + b = k + b + 1 by omega] at this
      have hs : leaves (k + 2) (b + 2) = leaves (k + 2) (b + 1) + leaves (k + 1) (min (b + 2) (k + 2)) := leaves_step (by omega) (by omega)
      rw [show k + 1 + (b + 1) = k + b + 2 by omega]
      change leaves (k + 2) (b + 2) + (k + b + 2).choose (k + 4) = (k + b + 2).choose (k + 1)
      rw [hs]
      rcases Nat.lt_or_ge k b with hkb | hkb
      · -- `b = k + 1`
        obtain rfl : b = k + 1 := by omega
        have h2 : leaves (k + 1) (k + 2) + (2 * k + 1).choose (k + 3) = (2 * k + 1).choose k := by
          have := ihk (k + 1) (by omega)
          rwa [show k + (k + 1) = 2 * k + 1 by omega] at this
        rw [show k + (k + 1) + 1 = 2 * k + 2 by omega] at h1
        rw [show min (k + 1 + 2) (k + 2) = k + 2 by omega, show k + (k + 1) + 2 = 2 * k + 3 by omega]
        have p1 : (2 * k + 3).choose (k + 4) = (2 * k + 2).choose (k + 3) + (2 * k + 2).choose (k + 4) := Nat.choose_succ_succ _ _
        have p2 : (2 * k + 3).choose (k + 1) = (2 * k + 2).choose k + (2 * k + 2).choose (k + 1) := Nat.choose_succ_succ _ _
        have p3 : (2 * k + 2).choose (k + 3) = (2 * k + 1).choose (k + 2) + (2 * k + 1).choose (k + 3) := Nat.choose_succ_succ _ _
        have p4 : (2 * k + 2).choose (k + 2) = (2 * k + 1).choose (k + 1) + (2 * k + 1).choose (k + 2) := Nat.choose_succ_succ _ _
        have p5 : (2 * k + 1).choose (k + 1) = (2 * k + 1).choose k := Nat.choose_symm_half k
        have p6 : (2 * k + 2).choose k = (2 * k + 2).choose (k + 2) := by
          rw [← Nat.choose_symm (show k ≤ 2 * k + 2 by omega)]
          congr 1
          omega
        omega
      · rw [show min (b + 2) (k + 2) = b + 2 by omega]
        have h2 : leaves (k + 1) (b + 2) + (k + b + 1).choose (k + 3) = (k + b + 1).choose k := ihk (b + 1) (by omega)
        have p1 : (k + b + 2).choose (k + 4) = (k + b + 1).choose (k + 3) + (k + b + 1).choose (k + 4) := Nat.choose_succ_succ _ _
        have p2 : (k + b + 2).choose (k + 1) = (k + b + 1).choose k + (k + b + 1).choose (k + 1) := Nat.choose_succ_succ _ _
        omega

/-- A formula for the Catalan numbers. -/
theorem catalan_add (n : ℕ) : catalan n + (2 * n).choose (n + 1) = (2 * n).choose n := by
  have h1 := succ_mul_catalan_eq_centralBinom n
  rw [Nat.centralBinom_eq_two_mul_choose] at h1
  have h2 := Nat.choose_succ_right_eq (2 * n) n
  rw [show 2 * n - n = n by omega] at h2
  have h3 : (n + 1) * (catalan n + (2 * n).choose (n + 1)) = (n + 1) * (2 * n).choose n := by
    calc (n + 1) * (catalan n + (2 * n).choose (n + 1)) = (n + 1) * catalan n + (2 * n).choose (n + 1) * (n + 1) := by ring
      _ = (2 * n).choose n + (2 * n).choose n * n := by rw [h1, h2]
      _ = (n + 1) * (2 * n).choose n := by ring
  exact Nat.eq_of_mul_eq_mul_left (Nat.succ_pos n) h3

/-- **Lemma R3.** -/
theorem leaves_catalan (h : ℕ) (hh : 1 ≤ h) : leaves h (h + 1) + catalan h = catalan (h + 1) := by
  obtain ⟨k, rfl⟩ : ∃ k, h = k + 1 := ⟨h - 1, by omega⟩
  change leaves (k + 1) (k + 2) + catalan (k + 1) = catalan (k + 2)
  have h1 : leaves (k + 1) (k + 2) + (2 * k + 1).choose (k + 3) = (2 * k + 1).choose k := by
    have := leaves_closed k (k + 1) le_rfl
    rwa [show k + (k + 1) = 2 * k + 1 by omega] at this
  have c1 : catalan (k + 1) + (2 * k + 2).choose (k + 2) = (2 * k + 2).choose (k + 1) := catalan_add (k + 1)
  have c2 : catalan (k + 2) + (2 * k + 4).choose (k + 3) = (2 * k + 4).choose (k + 2) := catalan_add (k + 2)
  have q1 : (2 * k + 2).choose (k + 1) = (2 * k + 1).choose k + (2 * k + 1).choose (k + 1) := Nat.choose_succ_succ _ _
  have q2 : (2 * k + 2).choose (k + 2) = (2 * k + 1).choose (k + 1) + (2 * k + 1).choose (k + 2) := Nat.choose_succ_succ _ _
  have q3 : (2 * k + 2).choose (k + 3) = (2 * k + 1).choose (k + 2) + (2 * k + 1).choose (k + 3) := Nat.choose_succ_succ _ _
  have r1 : (2 * k + 3).choose (k + 1) = (2 * k + 2).choose k + (2 * k + 2).choose (k + 1) := Nat.choose_succ_succ _ _
  have r2 : (2 * k + 3).choose (k + 2) = (2 * k + 2).choose (k + 1) + (2 * k + 2).choose (k + 2) := Nat.choose_succ_succ _ _
  have r3 : (2 * k + 3).choose (k + 3) = (2 * k + 2).choose (k + 2) + (2 * k + 2).choose (k + 3) := Nat.choose_succ_succ _ _
  have t1 : (2 * k + 4).choose (k + 2) = (2 * k + 3).choose (k + 1) + (2 * k + 3).choose (k + 2) := Nat.choose_succ_succ _ _
  have t2 : (2 * k + 4).choose (k + 3) = (2 * k + 3).choose (k + 2) + (2 * k + 3).choose (k + 3) := Nat.choose_succ_succ _ _
  have p5 : (2 * k + 1).choose (k + 1) = (2 * k + 1).choose k := Nat.choose_symm_half k
  have p6 : (2 * k + 2).choose k = (2 * k + 2).choose (k + 2) := by
    rw [← Nat.choose_symm (show k ≤ 2 * k + 2 by omega)]
    congr 1
    omega
  omega

end CatalanSets
