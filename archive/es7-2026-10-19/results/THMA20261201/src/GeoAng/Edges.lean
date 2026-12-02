import GeoAng.SemOf2

/-!
# Hull edges of the points outside some orbits

* `sum_free_eq_zero`: the points outside some orbits sum to zero.
* `pos_of_support`: a supporting edge has a positive bracket.
* `exists_edge`, `exists_next_edge`: hull edges exist and every hull edge has a successor.
-/

namespace Ang.Geo
open ErdosSzekeres Real HT.Geo
open ErdosSzekeres.Omission EncB Filter Topology

/-- Extreme point in angular order around `x`, for points in an open half-plane. -/
theorem exists_next (A : Finset Point) (hA : A.Nonempty) (x d : Point)
    (hd : ∀ z ∈ A, 0 < d 0 * (z 0 - x 0) + d 1 * (z 1 - x 1))
    (hgp : ∀ y ∈ A, ∀ z ∈ A, y ≠ z → orient x y z ≠ 0) :
    ∃ y ∈ A, ∀ z ∈ A, z ≠ y → 0 < orient x y z := by
  obtain ⟨y, hy, hmin⟩ := Finset.exists_min_image A
    (fun z => (d 0 * (z 1 - x 1) - d 1 * (z 0 - x 0)) / (d 0 * (z 0 - x 0) + d 1 * (z 1 - x 1))) hA
  refine ⟨y, hy, fun z hz hzy => ?_⟩
  have gy := hd y hy
  have gz := hd z hz
  have h := hmin z hz
  rw [div_le_div_iff₀ gy gz] at h
  have hid : (d 0 * (z 1 - x 1) - d 1 * (z 0 - x 0)) * (d 0 * (y 0 - x 0) + d 1 * (y 1 - x 1)) -
      (d 0 * (y 1 - x 1) - d 1 * (y 0 - x 0)) * (d 0 * (z 0 - x 0) + d 1 * (z 1 - x 1)) =
      (d 0 ^ 2 + d 1 ^ 2) * orient x y z := by
    unfold orient; ring
  have hge : 0 ≤ (d 0 ^ 2 + d 1 ^ 2) * orient x y z := by rw [← hid]; linarith
  have hdpos : 0 < d 0 ^ 2 + d 1 ^ 2 := by
    by_contra hn
    have h0 : d 0 = 0 := by nlinarith [sq_nonneg (d 0), sq_nonneg (d 1)]
    have h1 : d 1 = 0 := by nlinarith [sq_nonneg (d 0), sq_nonneg (d 1)]
    rw [h0, h1] at gy
    simp at gy
  have hge' : 0 ≤ orient x y z := by
    by_contra hn
    have := mul_neg_of_pos_of_neg hdpos (not_le.1 hn)
    linarith
  exact lt_of_le_of_ne hge' (Ne.symm (hgp y hy z hz (Ne.symm hzy)))

/-- A direction that is positive on all points left of the directed line `w x` and on `w` itself, seen from `x`. -/
theorem exists_direction (A : Finset Point) (w x : Point) (hwx : w ≠ x)
    (hA : ∀ z ∈ A, z ≠ w → 0 < orient w x z) :
    ∃ d : Point, ∀ z ∈ A, 0 < d 0 * (z 0 - x 0) + d 1 * (z 1 - x 1) := by
  classical
  have h1 : ∀ᶠ ε : ℝ in 𝓝[>] 0, 0 < ε := eventually_mem_nhdsWithin
  have h2 : ∀ᶠ ε : ℝ in 𝓝[>] 0, ∀ z ∈ A, z ≠ w →
      0 < orient w x z + ε * ((w 0 - x 0) * (z 0 - x 0) + (w 1 - x 1) * (z 1 - x 1)) := by
    rw [eventually_all_finset]
    intro z hz
    by_cases hzw : z = w
    · exact Eventually.of_forall fun ε h => absurd hzw h
    have hc : ContinuousAt (fun ε : ℝ => orient w x z +
        ε * ((w 0 - x 0) * (z 0 - x 0) + (w 1 - x 1) * (z 1 - x 1))) 0 := by fun_prop
    have hev : ∀ᶠ ε : ℝ in 𝓝 0, 0 < orient w x z +
        ε * ((w 0 - x 0) * (z 0 - x 0) + (w 1 - x 1) * (z 1 - x 1)) := by
      refine hc.eventually (lt_mem_nhds ?_)
      simpa using hA z hz hzw
    filter_upwards [hev.filter_mono nhdsWithin_le_nhds] with ε hε _
    exact hε
  obtain ⟨ε, hε, hz⟩ := (h1.and h2).exists
  refine ⟨![-(x 1 - w 1) + ε * (w 0 - x 0), (x 0 - w 0) + ε * (w 1 - x 1)], ?_⟩
  intro z hzA
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
  by_cases hzw : z = w
  · subst hzw
    have hpos : 0 < (z 0 - x 0) ^ 2 + (z 1 - x 1) ^ 2 := by
      by_contra hn
      apply hwx
      have h0 : z 0 - x 0 = 0 := by nlinarith [sq_nonneg (z 0 - x 0), sq_nonneg (z 1 - x 1)]
      have h1 : z 1 - x 1 = 0 := by nlinarith [sq_nonneg (z 0 - x 0), sq_nonneg (z 1 - x 1)]
      ext i
      fin_cases i
      · change z 0 = x 0; linarith
      · change z 1 = x 1; linarith
    have := mul_pos hε hpos
    nlinarith
  · have h := hz z hzA hzw
    unfold orient at h
    nlinarith

namespace Conf
variable {n t m : ℕ} (C : Conf n t m)

theorem P_inj (hn : 3 ≤ n) {a b : ℕ} (ha : a < n) (hb : b < n) (h : C.P a = C.P b) : a = b := by
  by_contra hab
  obtain ⟨d, hd, hda, hdb⟩ : ∃ d, d < n ∧ d ≠ a ∧ d ≠ b := by
    by_cases h0 : 0 ≠ a ∧ 0 ≠ b
    · exact ⟨0, by omega, h0.1, h0.2⟩
    · by_cases h1 : 1 ≠ a ∧ 1 ≠ b
      · exact ⟨1, by omega, h1.1, h1.2⟩
      · exact ⟨2, by omega, by omega, by omega⟩
  apply C.gp' ha hb hd hab (Ne.symm hda) (Ne.symm hdb)
  rw [h]
  unfold orient; ring

/-- The rotation applied to a point of the configuration. -/
theorem P_add_t (q : ℤ) : C.P (q + t) = ![cos (2 * π / m) * C.P q 0 - sin (2 * π / m) * C.P q 1,
    sin (2 * π / m) * C.P q 0 + cos (2 * π / m) * C.P q 1] := by
  unfold P
  rw [C.θt, C.rt]
  ext i
  fin_cases i
  · change C.r q * cos (C.θ q + 2 * π / m) = cos (2 * π / m) * (C.r q * cos (C.θ q)) - sin (2 * π / m) * (C.r q * sin (C.θ q))
    rw [cos_add]; ring
  · change C.r q * sin (C.θ q + 2 * π / m) = sin (2 * π / m) * (C.r q * cos (C.θ q)) + cos (2 * π / m) * (C.r q * sin (C.θ q))
    rw [sin_add]; ring

/-- A set of labels invariant under the rotation has coordinate sums zero. -/
theorem sum_eq_zero (hm : 2 ≤ m) (Q : Finset ℕ) (hQ : ∀ z ∈ Q, z < n) (hinv : ∀ z ∈ Q, (z + t) % n ∈ Q) (i : Fin 2) :
    ∑ z ∈ Q, C.P z i = 0 := by
  have hbij : Set.BijOn (fun z => (z + t) % n) (Q : Set ℕ) (Q : Set ℕ) := by
    have hinj : Set.InjOn (fun z => (z + t) % n) (Q : Set ℕ) := by
      intro a ha b hb he
      have ha' := hQ a ha
      have hb' := hQ b hb
      by_contra hne
      rcases Nat.lt_or_gt_of_ne hne with h | h
      · have h1 := Nat.mod_add_div (a + t) n
        have h2 := Nat.mod_add_div (b + t) n
        simp only at he
        rw [he] at h1
        have : n * ((a + t) / n) + (b - a) = n * ((b + t) / n) := by omega
        have hdvd : n ∣ b - a := by
          refine (Nat.dvd_add_right (Dvd.intro ((a + t) / n) rfl)).1 ?_
          rw [this]
          exact Dvd.intro _ rfl
        have := Nat.le_of_dvd (by omega) hdvd
        omega
      · have h1 := Nat.mod_add_div (a + t) n
        have h2 := Nat.mod_add_div (b + t) n
        simp only at he
        rw [he] at h1
        have : n * ((b + t) / n) + (a - b) = n * ((a + t) / n) := by omega
        have hdvd : n ∣ a - b := by
          refine (Nat.dvd_add_right (Dvd.intro ((b + t) / n) rfl)).1 ?_
          rw [this]
          exact Dvd.intro _ rfl
        have := Nat.le_of_dvd (by omega) hdvd
        omega
    refine ⟨fun z hz => hinv z hz, hinj, ?_⟩
    exact Finset.surjOn_of_injOn_of_card_le _ (fun z hz => hinv z hz) hinj le_rfl
  have hsum : ∀ j : Fin 2, ∑ z ∈ Q, C.P ((z + t : ℕ) : ℤ) j = ∑ z ∈ Q, C.P z j := by
    intro j
    refine Finset.sum_nbij (fun z => (z + t) % n) (fun z hz => hinv z hz) hbij.injOn hbij.surjOn ?_
    intro z _
    rw [C.P_mod]
  set α := 2 * π / m with hα
  set X := ∑ z ∈ Q, C.P z 0 with hX
  set Y := ∑ z ∈ Q, C.P z 1 with hY
  have e0 : cos α * X - sin α * Y = X := by
    have := hsum 0
    simp only [Nat.cast_add, C.P_add_t, Matrix.cons_val_zero] at this
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum] at this
    exact this
  have e1 : sin α * X + cos α * Y = Y := by
    have := hsum 1
    simp only [Nat.cast_add, C.P_add_t, Matrix.cons_val_one, Matrix.cons_val_zero] at this
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum] at this
    exact this
  have hcos : cos α < 1 := by
    have hm0 : (0 : ℝ) < m := by exact_mod_cast C.mpos
    have h0 : 0 < α := by rw [hα]; positivity
    have h2 : α ≤ π := by
      rw [hα, div_le_iff₀ hm0]
      have : (2 : ℝ) ≤ m := by exact_mod_cast hm
      nlinarith [pi_pos]
    rw [← cos_zero]
    exact cos_lt_cos_of_nonneg_of_le_pi le_rfl h2 h0
  have hsc := sin_sq_add_cos_sq α
  have hX0 : (2 - 2 * cos α) * X = 0 := by
    linear_combination (cos α - 1) * e0 + sin α * e1 - X * hsc
  have hY0 : (2 - 2 * cos α) * Y = 0 := by
    linear_combination (cos α - 1) * e1 - sin α * e0 - Y * hsc
  have hne : 2 - 2 * cos α ≠ 0 := by linarith
  fin_cases i
  · exact (mul_eq_zero.1 hX0).resolve_left hne
  · exact (mul_eq_zero.1 hY0).resolve_left hne

/-- A supporting edge of an invariant set has a positive bracket. -/
theorem pos_of_support (hm : 2 ≤ m) (Q : Finset ℕ) (hQ : ∀ z ∈ Q, z < n) (hinv : ∀ z ∈ Q, (z + t) % n ∈ Q) {x y z₀ : ℕ}
    (hz₀ : z₀ ∈ Q) (hx₀ : z₀ ≠ x) (hy₀ : z₀ ≠ y)
    (h : ∀ z ∈ Q, z ≠ x → z ≠ y → C.T x y z) : 0 < br (C.P x) (C.P y) := by
  have hsum : ∑ z ∈ Q, orient (C.P x) (C.P y) (C.P z) = Q.card * br (C.P x) (C.P y) := by
    have e : ∀ z : ℕ, orient (C.P x) (C.P y) (C.P z) = br (C.P x) (C.P y) +
        ((C.P y 0 - C.P x 0) * C.P z 1 - (C.P y 1 - C.P x 1) * C.P z 0) := by
      intro z
      unfold orient br; ring
    simp only [e]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
      C.sum_eq_zero hm Q hQ hinv 0, C.sum_eq_zero hm Q hQ hinv 1, Finset.sum_const, nsmul_eq_mul]
    ring
  have hnn : ∀ z ∈ Q, 0 ≤ orient (C.P x) (C.P y) (C.P z) := by
    intro z hz
    by_cases hzx : z = x
    · subst hzx
      have : orient (C.P z) (C.P y) (C.P z) = 0 := by unfold orient; ring
      exact this.ge
    · by_cases hzy : z = y
      · subst hzy
        have : orient (C.P x) (C.P z) (C.P z) = 0 := by unfold orient; ring
        exact this.ge
      · exact (h z hz hzx hzy).le
  have hpos : 0 < ∑ z ∈ Q, orient (C.P x) (C.P y) (C.P z) :=
    Finset.sum_pos' hnn ⟨z₀, hz₀, h z₀ hz₀ hx₀ hy₀⟩
  rw [hsum] at hpos
  exact (pos_iff_pos_of_mul_pos hpos).1 (by exact_mod_cast Finset.card_pos.2 ⟨z₀, hz₀⟩)

end Conf
end Ang.Geo
