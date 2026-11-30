import HexagonNesting

namespace ErdosSzekeres.SixfoldEncoding

/-- Unwrapped angle of a vertex whose phase lies in the first hexagonal sector. -/
noncomputable def sectorAngle (phase : ℝ) (sector : ℤ) : ℝ := phase + sector * (Real.pi / 3)

private theorem before_next_sector {φ ψ : ℝ} {k l : ℤ}
    (upper : φ < Real.pi / 3) (lower : 0 ≤ ψ) (sectors : k < l) :
    sectorAngle φ k < sectorAngle ψ l := by
  have gap : k + 1 ≤ l := by omega
  have cast : (k : ℝ) + 1 ≤ (l : ℝ) := by exact_mod_cast gap
  have bound := mul_le_mul_of_nonneg_right cast (show 0 ≤ Real.pi / 3 by positivity)
  unfold sectorAngle
  linarith only [upper, lower, bound]

/-- Integer sector order followed by phase order is the exact order of the real rays. -/
theorem sector_angle_lt_iff {φ ψ : ℝ} (hφ : 0 ≤ φ ∧ φ < Real.pi / 3)
    (hψ : 0 ≤ ψ ∧ ψ < Real.pi / 3) (k l : ℤ) :
    sectorAngle φ k < sectorAngle ψ l ↔ k < l ∨ (k = l ∧ φ < ψ) := by
  rcases lt_trichotomy k l with kl | rfl | lk
  · exact ⟨fun _ => Or.inl kl, fun _ => before_next_sector hφ.2 hψ.1 kl⟩
  · simp [sectorAngle]
  · have neg := not_lt_of_gt (before_next_sector hψ.2 hφ.1 lk)
    simp [neg, not_lt_of_gt lk, ne_of_gt lk]

theorem angle_antipode (φ : ℝ) (k : ℤ) : sectorAngle φ (k + 3) = sectorAngle φ k + Real.pi := by
  unfold sectorAngle
  push_cast
  ring

theorem angle_next_turn (φ : ℝ) (k : ℤ) : sectorAngle φ (k + 6) = sectorAngle φ k + 2 * Real.pi := by
  unfold sectorAngle
  push_cast
  ring

theorem polar_next_turn (o : Point) (r θ : ℝ) : polar o r (θ + 2 * Real.pi) = polar o r θ := by
  simp only [polar, Real.cos_add_two_pi, Real.sin_add_two_pi]

/-- Moving every vertex forward by one sector rotates all three points together. -/
theorem next_hex_vertex (o : Point) (r θ : ℝ) (j : Fin 6) :
    hexVertex o r θ (j + 1) = hexVertex o r (θ + Real.pi / 3) j := by
  by_cases last : j.val = 5
  · have atEnd : j = 5 := Fin.ext last
    subst j
    rw [show (5 : Fin 6) + 1 = 0 by decide]
    simp only [hexVertex, Fin.val_zero, show (5 : Fin 6).val = 5 by decide,
      Nat.cast_zero, Nat.cast_ofNat, zero_mul, add_zero]
    rw [show θ + Real.pi / 3 + 5 * (Real.pi / 3) = θ + 2 * Real.pi by ring, polar_next_turn]
  · have bound : j.val + 1 < 6 := by omega
    have step : (j + 1).val = j.val + 1 := by
      change (j.val + 1) % 6 = j.val + 1
      exact Nat.mod_eq_of_lt bound
    simp only [hexVertex, step, Nat.cast_add, Nat.cast_one]
    congr 1
    ring

private theorem turn_one_sector (o : Point) (a b c α β γ : ℝ) (i j k : Fin 6) :
    orient (hexVertex o a α (i + 1)) (hexVertex o b β (j + 1)) (hexVertex o c γ (k + 1)) =
      orient (hexVertex o a α i) (hexVertex o b β j) (hexVertex o c γ k) := by
  rw [next_hex_vertex, next_hex_vertex, next_hex_vertex]
  simp only [hexVertex, orient_polar]
  congr 1 <;> ring_nf

def advanceSector (j : Fin 6) : ℕ → Fin 6
  | 0 => j
  | n + 1 => advanceSector j n + 1

theorem advance_sector_val (j : Fin 6) (n : ℕ) : (advanceSector j n).val = (j.val + n) % 6 := by
  induction n with
  | zero => simp [advanceSector, Nat.mod_eq_of_lt j.isLt]
  | succ n ih =>
    change ((advanceSector j n).val + 1) % 6 = (j.val + (n + 1)) % 6
    rw [ih]
    omega

/-- The orientation of any triple equals that of every rotated representative of its orbit. -/
theorem turn_rotate_sectors (o : Point) (a b c α β γ : ℝ) (i j k : Fin 6) (n : ℕ) :
    orient (hexVertex o a α (advanceSector i n)) (hexVertex o b β (advanceSector j n))
      (hexVertex o c γ (advanceSector k n)) =
      orient (hexVertex o a α i) (hexVertex o b β j) (hexVertex o c γ k) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    exact (turn_one_sector o a b c α β γ (advanceSector i n) (advanceSector j n) (advanceSector k n)).trans ih

/-- Sorting a rotated triple preserves its determinant for the three even
permutations and reverses its sign for the three odd permutations. -/
theorem turn_permutations (a b c : Point) :
    orient b c a = orient a b c ∧ orient c a b = orient a b c ∧
    orient a c b = -orient a b c ∧ orient c b a = -orient a b c ∧ orient b a c = -orient a b c := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> unfold orient <;> ring

end ErdosSzekeres.SixfoldEncoding
