import GeoAng.Conf
import ErdosSzekeres.HMPT.Projective

/-!
# Convex polygons of an angular configuration

* `cycle_edge_support`, `cycle_convex`: a closed chain around the centre with gaps below `π` and left turns is in convex
  position.
* `window_polygon`: a far chain and a near chain with common ends in an open half-turn form a convex polygon.
-/

namespace Ang.Geo
open ErdosSzekeres Real

/-- The local identity of three vectors of the plane. -/
theorem br_identity (d u v w : Point) : br u w * br d v = br v w * br d u + br u v * br d w := by
  unfold br; ring

/-- Four angles in a full turn cannot have the sine signs `+, ≤ 0, +, ≤ 0`. -/
theorem sin_pattern {u₀ u₁ u₂ u₃ : ℝ} (h01 : u₀ < u₁) (h12 : u₁ < u₂) (h23 : u₂ < u₃) (h3 : u₃ < u₀ + 2 * π)
    (s0 : 0 < sin u₀) (s1 : sin u₁ ≤ 0) (s2 : 0 < sin u₂) (s3 : sin u₃ ≤ 0) : False := by
  -- reduce `u₀` to `(0, π)`
  obtain ⟨k, hk⟩ : ∃ k : ℤ, u₀ - k * (2 * π) ∈ Set.Ico 0 (2 * π) := by
    refine ⟨⌊u₀ / (2 * π)⌋, ?_, ?_⟩
    · have := Int.floor_le (u₀ / (2 * π))
      rw [le_div_iff₀ two_pi_pos] at this
      linarith
    · have := Int.lt_floor_add_one (u₀ / (2 * π))
      rw [div_lt_iff₀ two_pi_pos] at this
      linarith
  have hs : ∀ x : ℝ, sin (x - k * (2 * π)) = sin x := fun x => sin_sub_int_mul_two_pi x k
  rw [← hs] at s0 s1 s2 s3
  set v₀ := u₀ - k * (2 * π)
  have e1 : u₁ - k * (2 * π) = v₀ + (u₁ - u₀) := by simp only [v₀]; ring
  have e2 : u₂ - k * (2 * π) = v₀ + (u₂ - u₀) := by simp only [v₀]; ring
  have e3 : u₃ - k * (2 * π) = v₀ + (u₃ - u₀) := by simp only [v₀]; ring
  set v₁ := u₁ - k * (2 * π)
  set v₂ := u₂ - k * (2 * π)
  set v₃ := u₃ - k * (2 * π)
  have neg_of : ∀ {x : ℝ}, π ≤ x → x ≤ 2 * π → sin x ≤ 0 := by
    intro x h1 h2
    have e : sin x = -sin (x - π) := by rw [sin_sub_pi, neg_neg]
    rw [e, neg_nonpos]
    exact sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  have pos_of : ∀ {x : ℝ}, 0 < x → x < π → 0 < sin x := fun h1 h2 => sin_pos_of_pos_of_lt_pi h1 h2
  have pos_of' : ∀ {x : ℝ}, 2 * π < x → x < 3 * π → 0 < sin x := by
    intro x h1 h2
    have e : sin x = sin (x - 2 * π) := (sin_sub_two_pi x).symm
    rw [e]
    exact pos_of (by linarith) (by linarith)
  have h0π : v₀ < π := by
    by_contra h
    have := neg_of (not_lt.1 h) hk.2.le
    linarith
  have h0 : 0 < v₀ := by
    rcases hk.1.lt_or_eq with h | h
    · exact h
    · rw [← h, sin_zero] at s0; exact absurd s0 (lt_irrefl 0)
  have h1π : π ≤ v₁ := by
    by_contra h
    have := pos_of (show 0 < v₁ by linarith) (not_le.1 h)
    linarith
  have h2π : 2 * π < v₂ := by
    by_contra h
    have := neg_of (show π ≤ v₂ by linarith) (not_lt.1 h)
    linarith
  have h3π : 3 * π ≤ v₃ := by
    by_contra h
    have := pos_of' (show 2 * π < v₃ by linarith) (not_le.1 h)
    linarith
  linarith

namespace Conf
variable {n t m : ℕ} (C : Conf n t m)

/-- Any nonzero vector has a polar form. -/
theorem exists_polar (d : Point) : ∃ ρ φ : ℝ, 0 ≤ ρ ∧ d = pol ρ φ := by
  refine ⟨‖(⟨d 0, d 1⟩ : ℂ)‖, Complex.arg ⟨d 0, d 1⟩, norm_nonneg _, ?_⟩
  ext i
  fin_cases i
  · change d 0 = _ * cos _
    rw [Complex.norm_mul_cos_arg]
  · change d 1 = _ * sin _
    rw [Complex.norm_mul_sin_arg]

/-- A linear functional cannot have the signs `+, ≤ 0, +, ≤ 0` at four points within one turn. -/
theorem no_alternation (d : Point) {a b e f : ℤ} (hab : a < b) (hbe : b < e) (hef : e < f) (hf : f < a + n)
    (s0 : 0 < br d (C.P a)) (s1 : br d (C.P b) ≤ 0) (s2 : 0 < br d (C.P e)) (s3 : br d (C.P f) ≤ 0) : False := by
  obtain ⟨ρ, φ, hρ, rfl⟩ := exists_polar d
  unfold P at s0 s1 s2 s3
  rw [br_pol] at s0 s1 s2 s3
  have hρ' : 0 < ρ := by
    rcases hρ.lt_or_eq with h | h
    · exact h
    · rw [← h] at s0; simp at s0
  have hpos : ∀ q, 0 < ρ * C.r q := fun q => mul_pos hρ' (C.rpos q)
  have hf' : C.θ f < C.θ a + 2 * π := by rw [← C.θ_add_n]; exact C.mono hf
  refine sin_pattern (u₀ := C.θ a - φ) (u₁ := C.θ b - φ) (u₂ := C.θ e - φ) (u₃ := C.θ f - φ) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · have := C.mono hab; linarith
  · have := C.mono hbe; linarith
  · have := C.mono hef; linarith
  · linarith
  · exact (pos_iff_pos_of_mul_pos s0).1 (hpos a)
  · by_contra h
    have := mul_pos (hpos b) (not_le.1 h)
    linarith
  · exact (pos_iff_pos_of_mul_pos s2).1 (hpos e)
  · by_contra h
    have := mul_pos (hpos f) (not_le.1 h)
    linarith

/-- A periodic closed chain around the centre: `x (i + k) = x i + n`, increasing, gaps below `π`, left turns. -/
structure Cycle (x : ℕ → ℤ) (k : ℕ) : Prop where
  k3 : 3 ≤ k
  mono : StrictMono x
  per : ∀ i, x (i + k) = x i + n
  gap : ∀ i, 0 < br (C.P (x i)) (C.P (x (i + 1)))
  turn : ∀ i, 0 < orient (C.P (x i)) (C.P (x (i + 1))) (C.P (x (i + 2)))

/-- A local minimum of a linear functional on a closed chain is not positive. -/
theorem Cycle.local_min {x : ℕ → ℤ} {k : ℕ} (h : C.Cycle x k) (d : Point) (j : ℕ)
    (h1 : br d (C.P (x (j + 1))) ≤ br d (C.P (x j))) (h2 : br d (C.P (x (j + 1))) ≤ br d (C.P (x (j + 2)))) :
    br d (C.P (x (j + 1))) ≤ 0 := by
  by_contra hpos
  rw [not_le] at hpos
  have hid := br_identity d (C.P (x j)) (C.P (x (j + 1))) (C.P (x (j + 2)))
  have g1 := h.gap j
  have g2 := h.gap (j + 1)
  have ht := h.turn j
  rw [orient_eq, br_swap (C.P (x j)) (C.P (x (j + 2)))] at ht
  have hle : (br (C.P (x (j + 1))) (C.P (x (j + 2))) + br (C.P (x j)) (C.P (x (j + 1)))) * br d (C.P (x (j + 1))) ≤
      br (C.P (x j)) (C.P (x (j + 2))) * br d (C.P (x (j + 1))) := by
    rw [hid, add_mul]
    exact add_le_add (mul_le_mul_of_nonneg_left h1 g2.le) (mul_le_mul_of_nonneg_left h2 g1.le)
  have := le_of_mul_le_mul_right hle hpos
  linarith

/-- **Edge support**: every other vertex lies strictly to the left of every edge. -/
theorem Cycle.edge_support {x : ℕ → ℤ} {k : ℕ} (h : C.Cycle x k)
    (hgp : ∀ i j, i + 1 < j → j < i + k → orient (C.P (x i)) (C.P (x (i + 1))) (C.P (x j)) ≠ 0)
    (i j : ℕ) (h1 : i + 1 < j) (h2 : j < i + k) :
    0 < orient (C.P (x i)) (C.P (x (i + 1))) (C.P (x j)) := by
  set a := C.P (x i) with ha
  set b := C.P (x (i + 1)) with hb
  set d : Point := a - b with hd
  have hM : ∀ v, br d v = br a v - br b v := by
    intro v
    simp only [hd, br, Pi.sub_apply]
    ring
  have hL : ∀ v, orient a b v = br a b - br d v := by
    intro v
    rw [orient_eq, hM, br_swap a v]
    ring
  have hak : C.P (x (i + k)) = a := by rw [h.per, C.P_add_n]
  have hA : 0 < br a b := h.gap i
  have mb : br d b = br a b := by rw [hM]; simp [br]; ring
  have ma : br d a = br a b := by rw [hM, br_swap a b]; simp [br]; ring
  by_contra hn
  rw [not_lt] at hn
  have hmj : br a b ≤ br d (C.P (x j)) := by rw [hL] at hn; linarith
  -- strict decrease next to the ends
  have hb2 : br d (C.P (x (i + 2))) < br a b := by
    have := h.turn i
    rw [← ha, ← hb, hL] at this
    linarith
  have hk3 := h.k3
  have ha2 : br d (C.P (x (i + k - 1))) < br a b := by
    have := h.turn (i + k - 1)
    have e1 : i + k - 1 + 1 = i + k := by omega
    have e2 : i + k - 1 + 2 = i + 1 + k := by omega
    rw [e1, e2, hak, h.per (i + 1), C.P_add_n, ← hb, ← orient_cycle, hL] at this
    linarith
  have hj2 : j ≠ i + 2 := by rintro rfl; linarith
  have hjk : j ≠ i + k - 1 := by rintro rfl; linarith
  -- minimum on the left part
  obtain ⟨p, hp, hpm⟩ := Finset.exists_min_image (Finset.Icc (i + 1) j) (fun q => br d (C.P (x q)))
    ⟨j, Finset.mem_Icc.2 ⟨by omega, le_refl _⟩⟩
  rw [Finset.mem_Icc] at hp
  have hpl : br d (C.P (x p)) < br a b := lt_of_le_of_lt (hpm (i + 2) (Finset.mem_Icc.2 ⟨by omega, by omega⟩)) hb2
  have hp1 : p ≠ i + 1 := by rintro rfl; rw [← hb, mb] at hpl; exact lt_irrefl _ hpl
  have hpj : p ≠ j := by rintro rfl; linarith
  have hp0 : br d (C.P (x p)) ≤ 0 := by
    have := h.local_min C d (p - 1)
      (by
        have := hpm (p - 1) (Finset.mem_Icc.2 ⟨by omega, by omega⟩)
        rwa [show p - 1 + 1 = p by omega])
      (by
        have := hpm (p + 1) (Finset.mem_Icc.2 ⟨by omega, by omega⟩)
        rwa [show p - 1 + 1 = p by omega, show p - 1 + 2 = p + 1 by omega])
    rwa [show p - 1 + 1 = p by omega] at this
  -- minimum on the right part
  obtain ⟨q, hq, hqm⟩ := Finset.exists_min_image (Finset.Icc j (i + k)) (fun q => br d (C.P (x q)))
    ⟨j, Finset.mem_Icc.2 ⟨le_refl _, by omega⟩⟩
  rw [Finset.mem_Icc] at hq
  have hql : br d (C.P (x q)) < br a b :=
    lt_of_le_of_lt (hqm (i + k - 1) (Finset.mem_Icc.2 ⟨by omega, by omega⟩)) ha2
  have hq1 : q ≠ i + k := by rintro rfl; rw [hak, ma] at hql; exact lt_irrefl _ hql
  have hqj : q ≠ j := by rintro rfl; linarith
  have hq0 : br d (C.P (x q)) ≤ 0 := by
    have := h.local_min C d (q - 1)
      (by
        have := hqm (q - 1) (Finset.mem_Icc.2 ⟨by omega, by omega⟩)
        rwa [show q - 1 + 1 = q by omega])
      (by
        have := hqm (q + 1) (Finset.mem_Icc.2 ⟨by omega, by omega⟩)
        rwa [show q - 1 + 1 = q by omega, show q - 1 + 2 = q + 1 by omega])
    rwa [show q - 1 + 1 = q by omega] at this
  -- the sign pattern is impossible
  refine C.no_alternation d (a := x (i + 1)) (b := x p) (e := x j) (f := x q) (h.mono (by omega)) (h.mono (by omega))
    (h.mono (by omega)) ?_ ?_ hp0 (lt_of_lt_of_le hA hmj) hq0
  · have e : x (i + 1) + n = x (i + 1 + k) := (h.per (i + 1)).symm
    rw [e]
    exact h.mono (by omega)
  · rw [← hb, mb]; exact hA

end Conf
end Ang.Geo
