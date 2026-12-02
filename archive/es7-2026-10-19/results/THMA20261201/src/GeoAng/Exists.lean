import GeoAng.Conf
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Angle
import Mathlib.Data.Finset.Sort

/-!
# Existence of the angular labelling

`exists_conf`: a finite set of `m t` points in general position, invariant under the rotation by `2π/m` about the origin,
with pairwise different directions, is the point set of an angular configuration that starts at a given point.
-/

namespace Ang.Geo
open ErdosSzekeres Real

/-- The norm of a point. -/
noncomputable def nrm (p : Point) : ℝ := ‖(⟨p 0, p 1⟩ : ℂ)‖

/-- The direction of a point. -/
noncomputable def dir (p : Point) : ℝ := Complex.arg ⟨p 0, p 1⟩

theorem pol_nrm_dir (p : Point) : pol (nrm p) (dir p) = p := by
  ext i
  fin_cases i
  · change nrm p * cos (dir p) = p 0
    exact Complex.norm_mul_cos_arg ⟨p 0, p 1⟩
  · change nrm p * sin (dir p) = p 1
    exact Complex.norm_mul_sin_arg ⟨p 0, p 1⟩

theorem nrm_pos {p : Point} (h : p ≠ 0) : 0 < nrm p := by
  refine lt_of_le_of_ne (norm_nonneg _) (Ne.symm ?_)
  intro h0
  apply h
  have := norm_eq_zero.1 h0
  have e0 : p 0 = 0 := congrArg Complex.re this
  have e1 : p 1 = 0 := congrArg Complex.im this
  ext i
  fin_cases i
  · exact e0
  · exact e1

/-- Polar coordinates are unique up to full turns. -/
theorem pol_eq {r s θ φ : ℝ} (hr : 0 < r) (hs : 0 < s) (h : pol r θ = pol s φ) :
    r = s ∧ ∃ k : ℤ, θ = φ + 2 * π * k := by
  have h0 : r * cos θ = s * cos φ := congrFun h 0
  have h1 : r * sin θ = s * sin φ := congrFun h 1
  have hrs : r = s := by
    have e : r ^ 2 = s ^ 2 := by
      have a := sin_sq_add_cos_sq θ
      have b := sin_sq_add_cos_sq φ
      have : (r * cos θ) ^ 2 + (r * sin θ) ^ 2 = (s * cos φ) ^ 2 + (s * sin φ) ^ 2 := by rw [h0, h1]
      nlinarith
    nlinarith [sq_nonneg (r - s), sq_nonneg (r + s)]
  subst hrs
  refine ⟨rfl, ?_⟩
  have hc : cos θ = cos φ := mul_left_cancel₀ hr.ne' h0
  have hsn : sin θ = sin φ := mul_left_cancel₀ hr.ne' h1
  have hA : (θ : Real.Angle) = φ := Real.Angle.cos_sin_inj hc hsn
  obtain ⟨k, hk⟩ := Real.Angle.angle_eq_iff_two_pi_dvd_sub.1 hA
  exact ⟨k, by linarith⟩

/-- The rotation about the origin. -/
noncomputable def rotP (α : ℝ) (p : Point) : Point := ![cos α * p 0 - sin α * p 1, sin α * p 0 + cos α * p 1]

theorem rotP_pol (α r θ : ℝ) : rotP α (pol r θ) = pol r (θ + α) := by
  ext i
  fin_cases i
  · change cos α * (r * cos θ) - sin α * (r * sin θ) = r * cos (θ + α)
    rw [cos_add]; ring
  · change sin α * (r * cos θ) + cos α * (r * sin θ) = r * sin (θ + α)
    rw [sin_add]; ring

theorem rotP_eq (α : ℝ) (p : Point) : rotP α p = pol (nrm p) (dir p + α) := by
  conv_lhs => rw [← pol_nrm_dir p]
  rw [rotP_pol]

theorem rotP_add (α β : ℝ) (p : Point) : rotP α (rotP β p) = rotP (α + β) p := by
  rw [rotP_eq β p, rotP_pol, rotP_eq, add_assoc, add_comm β α]

theorem rotP_two_pi (p : Point) : rotP (2 * π) p = p := by
  ext i
  fin_cases i <;> simp [rotP]

theorem rotP_zero (p : Point) : rotP 0 p = p := by
  ext i
  fin_cases i <;> simp [rotP]

theorem nrm_rotP {p : Point} (hp : p ≠ 0) (α : ℝ) : rotP α p ≠ 0 := by
  intro h
  apply hp
  have := rotP_add (-α) α p
  rw [h, neg_add_cancel, rotP_zero] at this
  rw [← this]
  ext i
  fin_cases i <;> simp [rotP]

/-- The position of a direction after a start direction, as a fraction of the full turn. -/
noncomputable def turn (v p : Point) : ℝ := Int.fract ((dir p - dir v) / (2 * π))

theorem turn_nonneg (v p : Point) : 0 ≤ turn v p := Int.fract_nonneg _
theorem turn_lt_one (v p : Point) : turn v p < 1 := Int.fract_lt_one _
theorem turn_self (v : Point) : turn v v = 0 := by simp [turn]

/-- The direction from the turn. -/
theorem dir_eq_turn (v p : Point) : ∃ k : ℤ, dir p = dir v + 2 * π * turn v p + 2 * π * k := by
  refine ⟨⌊(dir p - dir v) / (2 * π)⌋, ?_⟩
  have h := Int.floor_add_fract ((dir p - dir v) / (2 * π))
  have h2 : (2 * π) * ((dir p - dir v) / (2 * π)) = dir p - dir v := mul_div_cancel₀ _ two_pi_pos.ne'
  unfold turn
  have : dir p - dir v = 2 * π * ((⌊(dir p - dir v) / (2 * π)⌋ : ℝ) + Int.fract ((dir p - dir v) / (2 * π))) := by
    rw [h, h2]
  linarith

theorem turn_rotP (v : Point) {p : Point} (hp : p ≠ 0) (α : ℝ) :
    turn v (rotP α p) = Int.fract (turn v p + α / (2 * π)) := by
  have hq := nrm_rotP hp α
  have h1 : pol (nrm (rotP α p)) (dir (rotP α p)) = pol (nrm p) (dir p + α) := by rw [pol_nrm_dir, rotP_eq]
  obtain ⟨-, k, hk⟩ := pol_eq (nrm_pos hq) (nrm_pos hp) h1
  obtain ⟨j, hj⟩ := dir_eq_turn v p
  have e : (dir (rotP α p) - dir v) / (2 * π) = turn v p + α / (2 * π) + ((j + k : ℤ) : ℝ) := by
    rw [hk, hj]
    push_cast
    field_simp
    ring
  rw [show turn v (rotP α p) = Int.fract ((dir (rotP α p) - dir v) / (2 * π)) from rfl, e, Int.fract_add_intCast]

theorem turn_inj {v p q : Point} (hd : dir p = dir q → p = q) (h : turn v p = turn v q) : p = q := by
  apply hd
  obtain ⟨j, hj⟩ := dir_eq_turn v p
  obtain ⟨k, hk⟩ := dir_eq_turn v q
  have hp := Complex.arg_mem_Ioc ⟨p 0, p 1⟩
  have hq := Complex.arg_mem_Ioc ⟨q 0, q 1⟩
  have e : dir p - dir q = 2 * π * ((j - k : ℤ) : ℝ) := by
    rw [hj, hk, h]; push_cast; ring
  have hlt : |dir p - dir q| < 2 * π := by
    rw [abs_lt]
    constructor
    · have h1 : -π < dir p := hp.1
      have h2 : dir q ≤ π := hq.2
      linarith
    · have h1 : dir p ≤ π := hp.2
      have h2 : -π < dir q := hq.1
      linarith
  have hjk : j - k = 0 := by
    by_contra hne
    have h1 : (1 : ℝ) ≤ |((j - k : ℤ) : ℝ)| := by
      rw [← Int.cast_abs]
      exact_mod_cast Int.one_le_abs hne
    rw [e, abs_mul, abs_of_pos two_pi_pos] at hlt
    nlinarith [two_pi_pos]
  rw [hjk] at e
  simp at e
  linarith

/-- **Existence of the angular labelling.** -/
theorem exists_conf {S : Finset Point} {m t : ℕ} (hm : 2 ≤ m) (ht : 0 < t) (hcard : S.card = m * t)
    (h0 : ∀ p ∈ S, p ≠ 0) (hrot : ∀ p ∈ S, rotP (2 * π / m) p ∈ S) (hdir : ∀ p ∈ S, ∀ q ∈ S, dir p = dir q → p = q)
    (hgp : GeneralPosition S) {v : Point} (hv : v ∈ S) :
    ∃ C : Conf (m * t) t m, (∀ q : ℕ, C.P q ∈ S) ∧ (∀ p ∈ S, ∃ q < m * t, C.P (q : ℕ) = p) ∧ C.P 0 = v := by
  classical
  have hmR : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by omega)
  -- rotations by multiples
  have hrotj : ∀ j : ℕ, ∀ p ∈ S, rotP (2 * π * j / m) p ∈ S := by
    intro j
    induction j with
    | zero => intro p hp; simpa [rotP_zero] using hp
    | succ j ih =>
      intro p hp
      have := hrot _ (ih p hp)
      rw [rotP_add] at this
      convert this using 2
      push_cast
      field_simp
      ring
  have hturnj : ∀ j : ℕ, ∀ p ∈ S, turn v (rotP (2 * π * j / m) p) = Int.fract (turn v p + j / m) := by
    intro j p hp
    rw [turn_rotP v (h0 p hp)]
    congr 2
    field_simp
  -- the sectors
  let sec : Point → ℕ := fun p => ⌊m * turn v p⌋₊
  have hsec : ∀ p j, sec p = j ↔ (j : ℝ) / m ≤ turn v p ∧ turn v p < (j + 1) / m := by
    intro p j
    have hnn : 0 ≤ m * turn v p := mul_nonneg hmR.le (turn_nonneg v p)
    rw [show sec p = ⌊m * turn v p⌋₊ from rfl, Nat.floor_eq_iff hnn, div_le_iff₀ hmR, lt_div_iff₀ hmR, mul_comm (turn v p)]
  have hsecm : ∀ p, sec p < m := by
    intro p
    have hnn : 0 ≤ m * turn v p := mul_nonneg hmR.le (turn_nonneg v p)
    rw [show sec p = ⌊m * turn v p⌋₊ from rfl, Nat.floor_lt hnn]
    have := mul_lt_mul_of_pos_left (turn_lt_one v p) hmR
    linarith
  let S0 := S.filter (fun p => sec p = 0)
  have toS0 : ∀ p ∈ S, rotP (2 * π * (m - sec p : ℕ) / m) p ∈ S0 ∧
      rotP (2 * π * (sec p : ℕ) / m) (rotP (2 * π * (m - sec p : ℕ) / m) p) = p := by
    intro p hp
    have hle : sec p ≤ m := (hsecm p).le
    obtain ⟨h1, h2⟩ := (hsec p (sec p)).1 rfl
    have hfr : turn v (rotP (2 * π * (m - sec p : ℕ) / m) p) = turn v p - sec p / m := by
      rw [hturnj _ p hp]
      have e : turn v p + ((m - sec p : ℕ) : ℝ) / m = (turn v p - sec p / m) + ((1 : ℤ) : ℝ) := by
        rw [Nat.cast_sub hle]
        push_cast
        field_simp
        ring
      rw [e, Int.fract_add_intCast, Int.fract_eq_self]
      constructor
      · linarith
      · have : (sec p + 1 : ℝ) / m = sec p / m + 1 / m := by ring
        have h3 : (1 : ℝ) / m ≤ 1 := by rw [div_le_one hmR]; exact_mod_cast (show 1 ≤ m by omega)
        linarith
    refine ⟨Finset.mem_filter.2 ⟨hrotj _ p hp, ?_⟩, ?_⟩
    · rw [hsec, hfr]
      push_cast
      constructor
      · simp; linarith
      · have : (sec p + 1 : ℝ) / m = sec p / m + 1 / m := by ring
        simp only [zero_add]
        linarith
    · rw [rotP_add]
      have e : 2 * π * (sec p : ℕ) / m + 2 * π * (m - sec p : ℕ) / m = 2 * π := by
        rw [Nat.cast_sub hle]
        field_simp
        ring
      rw [e, rotP_two_pi]
  have fromS0 : ∀ j < m, ∀ p ∈ S0, sec (rotP (2 * π * j / m) p) = j := by
    intro j hj p hp
    rw [Finset.mem_filter] at hp
    obtain ⟨h1, h2⟩ := (hsec p 0).1 hp.2
    simp only [Nat.cast_zero, zero_add] at h1 h2
    rw [hsec, hturnj j p hp.1]
    have hjm : ((j : ℝ) + 1) / m ≤ 1 := by rw [div_le_one hmR]; exact_mod_cast hj
    have e1 : ((j : ℝ) + 1) / m = j / m + 1 / m := by ring
    have hj0 : (0 : ℝ) ≤ j / m := by positivity
    rw [Int.fract_eq_self.2 ⟨by linarith [turn_nonneg v p], by linarith⟩]
    constructor
    · linarith [turn_nonneg v p]
    · linarith
  have hS0card : S0.card = t := by
    have hfib : ∀ j ∈ Finset.range m, (S.filter (fun p => sec p = j)).card = S0.card := by
      intro j hj
      rw [Finset.mem_range] at hj
      symm
      refine Finset.card_bij (fun p _ => rotP (2 * π * j / m) p) ?_ ?_ ?_
      · intro p hp
        exact Finset.mem_filter.2 ⟨hrotj j p (Finset.mem_filter.1 hp).1, fromS0 j hj p hp⟩
      · intro p _ q _ he
        have := congrArg (rotP (-(2 * π * j / m))) he
        rwa [rotP_add, rotP_add, neg_add_cancel, rotP_zero, rotP_zero] at this
      · intro p hp
        rw [Finset.mem_filter] at hp
        have := toS0 p hp.1
        rw [hp.2] at this
        exact ⟨_, this.1, this.2⟩
    have hsum := Finset.card_eq_sum_card_fiberwise (f := sec) (s := S) (t := Finset.range m)
      (fun p _ => Finset.mem_coe.2 (Finset.mem_range.2 (hsecm p)))
    rw [Finset.sum_congr rfl hfib, Finset.sum_const, Finset.card_range, smul_eq_mul, hcard] at hsum
    exact (Nat.eq_of_mul_eq_mul_left (by omega) hsum).symm
  -- sort the first sector
  have hinj : Set.InjOn (turn v) (S0 : Set Point) := by
    intro p hp q hq he
    rw [Finset.mem_coe, Finset.mem_filter] at hp hq
    exact turn_inj (hdir p hp.1 q hq.1) he
  let X := S0.image (turn v)
  have hX : X.card = t := by rw [Finset.card_image_of_injOn hinj, hS0card]
  let e := X.orderEmbOfFin hX
  have hget (i : Fin t) : ∃ p ∈ S0, turn v p = e i := Finset.mem_image.mp (Finset.orderEmbOfFin_mem X hX i)
  choose b hb he using hget
  have hbS : ∀ i, b i ∈ S := fun i => (Finset.mem_filter.1 (hb i)).1
  have hbturn : ∀ i, 0 ≤ turn v (b i) ∧ turn v (b i) < 1 / m := by
    intro i
    obtain ⟨h1, h2⟩ := (hsec (b i) 0).1 (Finset.mem_filter.1 (hb i)).2
    simp only [Nat.cast_zero, zero_add] at h1 h2
    exact ⟨turn_nonneg _ _, h2⟩
  have hbmono : StrictMono (fun i => turn v (b i)) := by
    intro i j hij
    simp only [he]
    exact e.strictMono hij
  have htZ : (0 : ℤ) < t := by exact_mod_cast ht
  -- indices
  let idx : ℤ → Fin t := fun q => ⟨(q % t).toNat, by
    have h1 := Int.emod_nonneg q htZ.ne'
    have h2 := Int.emod_lt_of_pos q htZ
    omega⟩
  let θ : ℤ → ℝ := fun q => dir v + 2 * π * (turn v (b (idx q)) + ((q / t : ℤ) : ℝ) / m)
  let r : ℤ → ℝ := fun q => nrm (b (idx q))
  have hidx : ∀ q : ℤ, ((idx q).val : ℤ) = q % t := by
    intro q
    exact Int.toNat_of_nonneg (Int.emod_nonneg q htZ.ne')
  have hPj : ∀ (q : ℤ) (j : ℕ), q / t = j → pol (r q) (θ q) = rotP (2 * π * j / m) (b (idx q)) := by
    intro q j hj
    rw [rotP_eq]
    obtain ⟨k, hk⟩ := dir_eq_turn v (b (idx q))
    simp only [r, θ, hj]
    rw [hk]
    have e1 : dir v + 2 * π * turn v (b (idx q)) + 2 * π * (k : ℝ) + 2 * π * j / m =
        dir v + 2 * π * (turn v (b (idx q)) + ((j : ℤ) : ℝ) / m) + k * (2 * π) := by
      push_cast; ring
    rw [e1]
    ext i
    fin_cases i
    · change _ * cos _ = _ * cos _
      rw [cos_add_int_mul_two_pi]
    · change _ * sin _ = _ * sin _
      rw [sin_add_int_mul_two_pi]
  have hPS : ∀ q : ℕ, pol (r q) (θ q) ∈ S := by
    intro q
    rw [hPj q (q / t) (by push_cast; rfl)]
    exact hrotj _ _ (hbS _)
  have hmono : StrictMono θ := by
    apply strictMono_int_of_lt_succ
    intro q
    have hq := Int.emod_add_mul_ediv q t
    have hq1 := Int.emod_add_mul_ediv (q + 1) t
    have h1 := Int.emod_nonneg q htZ.ne'
    have h2 := Int.emod_lt_of_pos q htZ
    have h3 := Int.emod_nonneg (q + 1) htZ.ne'
    have h4 := Int.emod_lt_of_pos (q + 1) htZ
    have hpi := two_pi_pos
    by_cases hlast : q % t + 1 < t
    · -- same sector
      have hd : (q + 1) / t = q / t := by
        have e : q + 1 = (q % t + 1) + t * (q / t) := by omega
        rw [e, Int.add_mul_ediv_left _ _ htZ.ne', Int.ediv_eq_zero_of_lt (by omega) hlast, zero_add]
      have hm' : (q + 1) % t = q % t + 1 := by rw [hd] at hq1; omega
      have hlt : idx q < idx (q + 1) := by
        rw [Fin.lt_def]
        have a1 := hidx q
        have a2 := hidx (q + 1)
        omega
      have := hbmono hlt
      simp only [θ, hd]
      simp only at this
      nlinarith
    · have hd : (q + 1) / t = q / t + 1 := by
        have : q % t + 1 = t := by omega
        have e : q + 1 = t * (q / t + 1) := by rw [mul_add]; omega
        rw [e, Int.mul_ediv_cancel_left _ htZ.ne']
      have b1 := hbturn (idx q)
      have b2 := hbturn (idx (q + 1))
      simp only [θ, hd]
      push_cast
      have e : ((q / t : ℤ) : ℝ) / m + 1 / m = (((q / t : ℤ) : ℝ) + 1) / m := by ring
      rw [← e]
      nlinarith
  have hθt : ∀ q, θ (q + t) = θ q + 2 * π / m := by
    intro q
    have h1 : idx (q + t) = idx q := by
      apply Fin.ext
      have a1 := hidx (q + t)
      have a2 := hidx q
      rw [Int.add_emod_right] at a1
      omega
    simp only [θ, h1]
    rw [Int.add_ediv_of_dvd_right (dvd_refl _), Int.ediv_self htZ.ne']
    push_cast
    ring
  have hrt : ∀ q, r (q + t) = r q := by
    intro q
    have h1 : idx (q + t) = idx q := by
      apply Fin.ext
      have a1 := hidx (q + t)
      have a2 := hidx q
      rw [Int.add_emod_right] at a1
      omega
    simp only [r, h1]
  have hrpos : ∀ q, 0 < r q := fun q => nrm_pos (h0 _ (hbS _))
  have hθn : ∀ q : ℤ, θ (q + (m * t : ℕ)) = θ q + 2 * π := by
    have : ∀ (k : ℕ) (q : ℤ), θ (q + k * t) = θ q + k * (2 * π / m) := by
      intro k
      induction k with
      | zero => intro q; simp
      | succ k ih =>
        intro q
        have e : q + ((k + 1 : ℕ) : ℤ) * t = (q + k * t) + t := by push_cast; ring
        rw [e, hθt, ih]
        push_cast; ring
    intro q
    have h := this m q
    push_cast
    rw [h]
    field_simp
  -- distinct labels give distinct points
  have hne : ∀ a b' : ℕ, a < b' → b' < m * t → pol (r a) (θ a) ≠ pol (r b') (θ b') := by
    intro a b' hab hb' hE
    obtain ⟨-, k, hk⟩ := pol_eq (hrpos _) (hrpos _) hE
    have l1 : θ a < θ b' := hmono (by exact_mod_cast hab)
    have l2 : θ b' < θ a + 2 * π := by
      rw [← hθn]
      apply hmono
      push_cast
      have : b' < a + m * t := by omega
      exact_mod_cast this
    have k1 : (k : ℝ) < 0 := by nlinarith [two_pi_pos]
    have k2 : (-1 : ℝ) < k := by nlinarith [two_pi_pos]
    have k1' : k < 0 := by exact_mod_cast k1
    have k2' : -1 < k := by exact_mod_cast k2
    omega
  have hne' : ∀ a b' : ℕ, a < m * t → b' < m * t → a ≠ b' → pol (r a) (θ a) ≠ pol (r b') (θ b') := by
    intro a b' ha hb' hab
    rcases Nat.lt_or_gt_of_ne hab with h | h
    · exact hne a b' h hb'
    · exact (hne b' a h ha).symm
  refine ⟨⟨θ, r, hrpos, hmono, hθt, hrt, rfl, by omega, ht, ?_⟩, hPS, ?_, ?_⟩
  · intro a b' d ha hb' hd hab had hbd
    rw [generalPosition_iff_orient_ne_zero] at hgp
    exact hgp _ (hPS a) _ (hPS b') _ (hPS d) (hne' a b' ha hb' hab) (hne' a d ha hd had) (hne' b' d hb' hd hbd)
  · intro p hp
    obtain ⟨h1, h2⟩ := toS0 p hp
    set p0 := rotP (2 * π * (m - sec p : ℕ) / m) p with hp0
    have hmem : turn v p0 ∈ X := Finset.mem_image_of_mem _ h1
    obtain ⟨i, hi⟩ : ∃ i, e i = turn v p0 := by
      have : turn v p0 ∈ Set.range e := by rw [Finset.range_orderEmbOfFin]; exact hmem
      exact this
    have hbi : b i = p0 := hinj (hb i) h1 (by rw [he, hi])
    refine ⟨i + sec p * t, ?_, ?_⟩
    · have h3 := hsecm p
      have h4 := i.isLt
      calc i.val + sec p * t < t + sec p * t := by omega
        _ = (sec p + 1) * t := by ring
        _ ≤ m * t := Nat.mul_le_mul_right _ h3
    · change pol (r _) (θ _) = p
      have hdiv : (((i.val + sec p * t : ℕ) : ℤ)) / t = (sec p : ℕ) := by
        push_cast
        rw [Int.add_mul_ediv_right _ _ htZ.ne', Int.ediv_eq_zero_of_lt (by omega) (by exact_mod_cast i.isLt), zero_add]
      have hix : idx ((i.val + sec p * t : ℕ) : ℤ) = i := by
        apply Fin.ext
        have a1 := hidx ((i.val + sec p * t : ℕ) : ℤ)
        push_cast at a1
        rw [Int.add_mul_emod_self_right, Int.emod_eq_of_lt (by omega) (by exact_mod_cast i.isLt)] at a1
        exact_mod_cast a1
      rw [hPj _ _ hdiv, hix, hbi, h2]
  · change pol (r 0) (θ 0) = v
    rw [hPj 0 0 (by simp)]
    have hv0 : v ∈ S0 := by
      refine Finset.mem_filter.2 ⟨hv, ?_⟩
      rw [hsec, turn_self]
      simp
      omega
    have hbv : b (idx 0) = v := by
      apply hinj (hb _) hv0
      rw [turn_self, he]
      have hz : idx 0 = ⟨0, ht⟩ := by
        apply Fin.ext
        simp [idx]
      rw [hz]
      have := Finset.orderEmbOfFin_zero hX ht
      rw [show e ⟨0, ht⟩ = X.orderEmbOfFin hX ⟨0, ht⟩ from rfl, this]
      apply le_antisymm
      · apply Finset.min'_le
        rw [← turn_self v]
        exact Finset.mem_image_of_mem _ hv0
      · apply Finset.le_min'
        intro y hy
        obtain ⟨p, -, rfl⟩ := Finset.mem_image.mp hy
        exact turn_nonneg v p
    rw [hbv]
    simp [rotP_zero]

end Ang.Geo
