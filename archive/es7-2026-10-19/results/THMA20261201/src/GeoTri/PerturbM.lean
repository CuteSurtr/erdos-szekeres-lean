import GeoTri.Perturb

/-!
# A generic symmetric perturbation for a rotation of odd order

`exists_generic_odd`: as `exists_generic`, for the rotation by `2π/m`, `m` odd.
-/

namespace Ang.Geo
open ErdosSzekeres Real Filter Topology

/-- The `j`-th power of the rotation by `2π/m`. -/
noncomputable def rotJ (m j : ℕ) (p : Point) : Point := rotP (2 * π * j / m) p

theorem rotJ_add (m i j : ℕ) (p : Point) : rotJ m i (rotJ m j p) = rotJ m (i + j) p := by
  unfold rotJ
  rw [rotP_add]
  congr 1
  push_cast
  ring

theorem rotJ_m {m : ℕ} (hm : 0 < m) (p : Point) : rotJ m m p = p := by
  unfold rotJ
  have hm' : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
  rw [mul_div_assoc, div_self hm', mul_one, rotP_two_pi]

theorem rotJ_zero (m : ℕ) (p : Point) : rotJ m 0 p = p := by
  unfold rotJ
  simp [rotP_zero]

theorem rotJ_mod {m : ℕ} (hm : 0 < m) (j : ℕ) (p : Point) : rotJ m (j % m) p = rotJ m j p := by
  have key : ∀ k i, rotJ m (i + k * m) p = rotJ m i p := by
    intro k
    induction k with
    | zero => intro i; simp
    | succ k ih =>
      intro i
      rw [show i + (k + 1) * m = (i + k * m) + m by ring, ← rotJ_add, rotJ_m hm, ih]
  have h := key (j / m) (j % m)
  rw [← h]
  congr 1
  have := Nat.mod_add_div j m
  rw [Nat.mul_comm] at this
  exact this

/-- A number attached to the orbit of a point. -/
noncomputable def orbM (m : ℕ) (hm : 0 < m) (e : Point → ℝ) (p : Point) : ℝ :=
  (Finset.range m).inf' ⟨0, Finset.mem_range.2 hm⟩ (fun j => e (rotJ m j p))

theorem orbM_mem {m : ℕ} (hm : 0 < m) (e : Point → ℝ) (p : Point) : ∃ j < m, orbM m hm e p = e (rotJ m j p) := by
  obtain ⟨j, hj, h⟩ := Finset.exists_mem_eq_inf' (s := Finset.range m) ⟨0, Finset.mem_range.2 hm⟩
    (fun j => e (rotJ m j p))
  exact ⟨j, Finset.mem_range.1 hj, h⟩

theorem orbM_rot {m : ℕ} (hm : 0 < m) (e : Point → ℝ) (p : Point) : orbM m hm e (rotJ m 1 p) = orbM m hm e p := by
  apply le_antisymm
  · apply Finset.le_inf'
    intro j hj
    rw [Finset.mem_range] at hj
    -- `rotJ j p = rotJ ((j + m - 1) % m) (rotJ 1 p)`
    have h : rotJ m j p = rotJ m ((j + (m - 1)) % m) (rotJ m 1 p) := by
      rw [rotJ_mod hm, rotJ_add, show j + (m - 1) + 1 = j + m by omega, ← rotJ_add, rotJ_m hm]
    rw [h]
    exact Finset.inf'_le (f := fun j => e (rotJ m j (rotJ m 1 p))) (Finset.mem_range.2 (Nat.mod_lt _ hm))
  · apply Finset.le_inf'
    intro j _
    have h : rotJ m j (rotJ m 1 p) = rotJ m ((j + 1) % m) p := by rw [rotJ_mod hm, rotJ_add]
    rw [h]
    exact Finset.inf'_le (f := fun j => e (rotJ m j p)) (Finset.mem_range.2 (Nat.mod_lt _ hm))

theorem rotJ_mem {m : ℕ} {S : Finset Point} (hR : ∀ p ∈ S, rotJ m 1 p ∈ S) : ∀ j, ∀ p ∈ S, rotJ m j p ∈ S
  | 0, p, hp => by rw [rotJ_zero]; exact hp
  | j + 1, p, hp => by
    have := rotJ_mem hR j _ (hR p hp)
    rwa [rotJ_add] at this

theorem orbM_eq {m : ℕ} (hm : 0 < m) {e : Point → ℝ} {S : Finset Point} (he : Set.InjOn e (S : Set Point))
    (hR : ∀ p ∈ S, rotJ m 1 p ∈ S) {p q : Point} (hp : p ∈ S) (hq : q ∈ S) (h : orbM m hm e p = orbM m hm e q) :
    ∃ j < m, q = rotJ m j p := by
  obtain ⟨i, hi, h1⟩ := orbM_mem hm e p
  obtain ⟨k, hk, h2⟩ := orbM_mem hm e q
  rw [h1, h2] at h
  have hE : rotJ m i p = rotJ m k q := he (rotJ_mem hR i p hp) (rotJ_mem hR k q hq) h
  refine ⟨((m - k) + i) % m, Nat.mod_lt _ hm, ?_⟩
  rw [rotJ_mod hm, ← rotJ_add, hE, rotJ_add, Nat.sub_add_cancel hk.le, rotJ_m hm]

/-- **A generic perturbation for odd orders.** -/
theorem exists_generic_odd {k m : ℕ} (hk : 4 ≤ k) (hm : 0 < m) (hodd : Odd m) {S : Finset Point} (hgp : GeneralPosition S)
    (h0 : ∀ p ∈ S, p ≠ 0) (hR : ∀ p ∈ S, rotJ m 1 p ∈ S) (hno : ¬HasConvexNGon k S) :
    ∃ S' : Finset Point, S'.card = S.card ∧ GeneralPosition S' ∧ (∀ p ∈ S', p ≠ 0) ∧ (∀ p ∈ S', rotJ m 1 p ∈ S') ∧
      (∀ p ∈ S', ∀ q ∈ S', p ≠ q → br p q ≠ 0) ∧ ¬HasConvexNGon k S' := by
  classical
  obtain ⟨e, he⟩ : ∃ e : Point → ℝ, Set.InjOn e (S : Set Point) := by
    refine ⟨fun p => if h : p ∈ S then ((S.equivFin ⟨p, h⟩ : ℕ) : ℝ) else 0, ?_⟩
    intro p hp q hq h
    have hp' : p ∈ S := hp
    have hq' : q ∈ S := hq
    simp only [hp', hq', dif_pos] at h
    have h1 : (S.equivFin ⟨p, hp'⟩ : ℕ) = S.equivFin ⟨q, hq'⟩ := by exact_mod_cast h
    have h2 := S.equivFin.injective (Fin.ext h1)
    exact congrArg Subtype.val h2
  let f : ℝ → Point → Point := fun ε p => rotP (ε * orbM m hm e p) p
  have hf0 : ∀ p, f 0 p = p := fun p => by simp [f, rotP_zero]
  have hfc : ∀ p i, Continuous (fun ε => f ε p i) := fun p i => rotP_continuous p (orbM m hm e p) i
  have hoc : ∀ a b d, Continuous (fun ε => orient (f ε a) (f ε b) (f ε d)) := by
    intro a b d
    unfold orient
    have := hfc a 0
    have := hfc a 1
    have := hfc b 0
    have := hfc b 1
    have := hfc d 0
    have := hfc d 1
    fun_prop
  have hpos : ∀ᶠ ε : ℝ in 𝓝[>] 0, ∀ a ∈ S, ∀ b ∈ S, ∀ d ∈ S, 0 < orient a b d → 0 < orient (f ε a) (f ε b) (f ε d) := by
    rw [eventually_all_finset]; intro a _
    rw [eventually_all_finset]; intro b _
    rw [eventually_all_finset]; intro d _
    by_cases h : 0 < orient a b d
    · have hev : ∀ᶠ ε : ℝ in 𝓝 0, 0 < orient (f ε a) (f ε b) (f ε d) := by
        refine (hoc a b d).continuousAt.eventually (lt_mem_nhds ?_)
        simp only [hf0]
        exact h
      filter_upwards [hev.filter_mono nhdsWithin_le_nhds] with ε hε _
      exact hε
    · exact Eventually.of_forall fun ε h' => absurd h' h
  have hneg : ∀ᶠ ε : ℝ in 𝓝[>] 0, ∀ a ∈ S, ∀ b ∈ S, ∀ d ∈ S, orient a b d < 0 → orient (f ε a) (f ε b) (f ε d) < 0 := by
    rw [eventually_all_finset]; intro a _
    rw [eventually_all_finset]; intro b _
    rw [eventually_all_finset]; intro d _
    by_cases h : orient a b d < 0
    · have hev : ∀ᶠ ε : ℝ in 𝓝 0, orient (f ε a) (f ε b) (f ε d) < 0 := by
        refine (hoc a b d).continuousAt.eventually (gt_mem_nhds ?_)
        simp only [hf0]
        exact h
      filter_upwards [hev.filter_mono nhdsWithin_le_nhds] with ε hε _
      exact hε
    · exact Eventually.of_forall fun ε h' => absurd h' h
  have hgen : ∀ᶠ ε : ℝ in 𝓝[>] 0, ∀ p ∈ S, ∀ q ∈ S, p ≠ q → br (f ε p) (f ε q) ≠ 0 := by
    rw [eventually_all_finset]; intro p hp
    rw [eventually_all_finset]; intro q hq
    by_cases hpq : p = q
    · exact Eventually.of_forall fun ε h' => absurd hpq h'
    have np := nrm_pos (h0 p hp)
    have nq := nrm_pos (h0 q hq)
    have hbr : ∀ ε, br (f ε p) (f ε q) = nrm p * nrm q * sin (dir q - dir p + ε * (orbM m hm e q - orbM m hm e p)) := by
      intro ε
      rw [br_rotP]
      congr 2
      ring
    by_cases ho : orbM m hm e p = orbM m hm e q
    · -- the same orbit: the bracket is constant and not zero
      refine Eventually.of_forall fun ε _ => ?_
      rw [hbr, ho, sub_self, mul_zero, add_zero]
      have hb0 : br p q = nrm p * nrm q * sin (dir q - dir p) := by
        have := br_rotP (p := p) (q := q) 0 0
        rwa [rotP_zero, rotP_zero, sub_self, add_zero] at this
      rw [← hb0]
      have hnz : p 0 ^ 2 + p 1 ^ 2 ≠ 0 := by
        intro h
        apply h0 p hp
        have e0 : p 0 = 0 := by nlinarith [sq_nonneg (p 0), sq_nonneg (p 1)]
        have e1 : p 1 = 0 := by nlinarith [sq_nonneg (p 0), sq_nonneg (p 1)]
        ext i
        fin_cases i
        · exact e0
        · exact e1
      obtain ⟨j, hj, rfl⟩ := orbM_eq hm he hR hp hq ho
      have hj0 : j ≠ 0 := by
        rintro rfl
        exact hpq (rotJ_zero m p).symm
      have hb : br p (rotJ m j p) = (p 0 ^ 2 + p 1 ^ 2) * sin (2 * π * j / m) := by
        unfold br rotJ rotP
        simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
        ring
      rw [hb]
      refine mul_ne_zero hnz ?_
      intro hs
      obtain ⟨i, hi⟩ := sin_eq_zero_iff.1 hs
      have hmR : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
      have h2 : (i : ℝ) * m = 2 * j := by
        have hpi := pi_pos.ne'
        have h3 : (i : ℝ) * π * m = 2 * π * j := by
          rw [hi]
          field_simp
        have h4 : ((i : ℝ) * m - 2 * j) * π = 0 := by linear_combination h3
        linarith [(mul_eq_zero.1 h4).resolve_right hpi]
      have h2' : i * (m : ℤ) = 2 * j := by exact_mod_cast h2
      -- `m` is odd, so it divides `j`
      obtain ⟨c, hc⟩ := hodd
      have hdvd : (m : ℤ) ∣ j := by
        have hcop : IsCoprime (m : ℤ) 2 := by
          refine ⟨1, -(c : ℤ), ?_⟩
          rw [hc]; push_cast; ring
        refine hcop.dvd_of_dvd_mul_left ?_
        rw [← h2']
        exact Dvd.intro_left i rfl
      have := Nat.le_of_dvd (by omega) (by exact_mod_cast hdvd : m ∣ j)
      omega
    · by_cases hs : sin (dir q - dir p) = 0
      · obtain ⟨j, hj⟩ := sin_eq_zero_iff.1 hs
        set d := orbM m hm e q - orbM m hm e p with hd
        have hdne : d ≠ 0 := sub_ne_zero.2 (Ne.symm ho)
        have hsmall : ∀ᶠ ε : ℝ in 𝓝[>] 0, |ε * d| < π := by
          have hc : ContinuousAt (fun ε : ℝ => |ε * d|) 0 := by fun_prop
          have : ∀ᶠ ε : ℝ in 𝓝 0, |ε * d| < π := by
            refine hc.eventually (gt_mem_nhds ?_)
            simp [pi_pos]
          exact this.filter_mono nhdsWithin_le_nhds
        filter_upwards [hsmall, eventually_mem_nhdsWithin] with ε h1 h2 _
        have hε : 0 < ε := h2
        rw [hbr, ← hj, add_comm, sin_add_int_mul_pi]
        have hne : ε * d ≠ 0 := mul_ne_zero hε.ne' hdne
        have hsin : sin (ε * d) ≠ 0 := by
          rw [abs_lt] at h1
          rcases lt_or_gt_of_ne hne with h | h
          · exact (sin_neg_of_neg_of_neg_pi_lt h h1.1).ne
          · exact (sin_pos_of_pos_of_lt_pi h h1.2).ne'
        refine mul_ne_zero (mul_ne_zero np.ne' nq.ne') (mul_ne_zero ?_ hsin)
        exact zpow_ne_zero _ (by norm_num)
      · have hc : ContinuousAt (fun ε : ℝ => nrm p * nrm q * sin (dir q - dir p + ε * (orbM m hm e q - orbM m hm e p))) 0 := by
          fun_prop
        have hev : ∀ᶠ ε : ℝ in 𝓝 0, nrm p * nrm q * sin (dir q - dir p + ε * (orbM m hm e q - orbM m hm e p)) ≠ 0 := by
          refine hc.eventually_ne ?_
          simp only [zero_mul, add_zero]
          exact mul_ne_zero (mul_ne_zero np.ne' nq.ne') hs
        filter_upwards [hev.filter_mono nhdsWithin_le_nhds] with ε hε _
        rw [hbr]
        exact hε
  obtain ⟨ε, h1, h2, h3⟩ := (hpos.and (hneg.and hgen)).exists
  have hinj : Set.InjOn (f ε) (S : Set Point) := by
    intro p hp q hq hpq
    by_contra hne
    apply h3 p hp q hq hne
    rw [hpq]
    unfold br; ring
  have hg := (generalPosition_iff_orient_ne_zero S).1 hgp
  refine ⟨S.image (f ε), Finset.card_image_of_injOn hinj, ?_, ?_, ?_, ?_, ?_⟩
  · rw [generalPosition_iff_orient_ne_zero]
    intro u hu v hv w hw huv huw hvw
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hv
    obtain ⟨d, hd, rfl⟩ := Finset.mem_image.mp hw
    have hne := hg a ha b hb d hd (fun h => huv (by rw [h])) (fun h => huw (by rw [h])) (fun h => hvw (by rw [h]))
    rcases lt_or_gt_of_ne hne with h | h
    · exact (h2 a ha b hb d hd h).ne
    · exact (h1 a ha b hb d hd h).ne'
  · intro p hp
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hp
    exact nrm_rotP (h0 a ha) _
  · intro p hp
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hp
    refine Finset.mem_image.2 ⟨rotJ m 1 a, hR a ha, ?_⟩
    simp only [f, orbM_rot]
    unfold rotJ
    rw [rotP_add, rotP_add, add_comm]
  · intro p hp q hq hpq
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hq
    exact h3 a ha b hb (fun h => hpq (by rw [h]))
  · intro h
    exact hno (hasConvexNGon_of_same_orient hk (f ε) hinj hgp h1 h2 h)

end Ang.Geo
