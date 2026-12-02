import GeoAng.Exists
import ErdosSzekeres.OrientationConvexity
import Mathlib.Topology.Algebra.Order.LiminfLimsup

/-!
# A generic symmetric perturbation of a threefold set

`exists_generic`: a set in general position that is invariant under the rotation by `2π/3` about the origin can be replaced
by one with the same orientations in which no two points are collinear with the origin.
-/

namespace Ang.Geo
open ErdosSzekeres Real Filter Topology

/-- Convex polygons depend on the orientations only. -/
theorem hasConvexNGon_of_same_orient {k : ℕ} (hk : 4 ≤ k) {S : Finset Point} (f : Point → Point)
    (hinj : Set.InjOn f (S : Set Point)) (hgp : GeneralPosition S)
    (hpos : ∀ a ∈ S, ∀ b ∈ S, ∀ d ∈ S, 0 < orient a b d → 0 < orient (f a) (f b) (f d))
    (hneg : ∀ a ∈ S, ∀ b ∈ S, ∀ d ∈ S, orient a b d < 0 → orient (f a) (f b) (f d) < 0)
    (h : HasConvexNGon k (S.image f)) : HasConvexNGon k S := by
  classical
  obtain ⟨T, hT, hcard, hconv⟩ := h
  obtain ⟨U, hUS, hUT⟩ := Finset.subset_image_iff.mp hT
  have hUS' : U ⊆ S := fun x hx => hUS hx
  have hUcard : U.card = k := by
    rw [← Finset.card_image_of_injOn (hinj.mono (fun x hx => hUS hx)), hUT]
    exact hcard
  have hg := (generalPosition_iff_orient_ne_zero S).1 hgp
  refine ⟨U, hUS', hUcard, ?_⟩
  apply Suk.convexPosition_of_four_subsets (by omega)
  intro V hVU hV
  obtain ⟨p, q, r, s, hpq, hpr, hps, hqr, hqs, hrs, rfl⟩ := Finset.card_eq_four.mp hV
  have hp := hUS' (hVU (show p ∈ ({p, q, r, s} : Finset Point) by simp))
  have hq := hUS' (hVU (show q ∈ ({p, q, r, s} : Finset Point) by simp))
  have hr := hUS' (hVU (show r ∈ ({p, q, r, s} : Finset Point) by simp))
  have hs := hUS' (hVU (show s ∈ ({p, q, r, s} : Finset Point) by simp))
  have key : ∀ {a b d : Point}, a ∈ S → b ∈ S → d ∈ S → orient a b d ≠ 0 →
      (decide (0 < orient (f a) (f b) (f d)) = decide (0 < orient a b d)) ∧ orient (f a) (f b) (f d) ≠ 0 := by
    intro a b d ha hb hd hne
    rcases lt_or_gt_of_ne hne with h | h
    · have := hneg a ha b hb d hd h
      refine ⟨?_, this.ne⟩
      rw [decide_eq_false (not_lt.2 this.le), decide_eq_false (not_lt.2 h.le)]
    · have := hpos a ha b hb d hd h
      refine ⟨?_, this.ne'⟩
      rw [decide_eq_true this, decide_eq_true h]
  have k1 := key hp hq hr (hg p hp q hq r hr hpq hpr hqr)
  have k2 := key hp hq hs (hg p hp q hq s hs hpq hps hqs)
  have k3 := key hp hr hs (hg p hp r hr s hs hpr hps hrs)
  have k4 := key hq hr hs (hg q hq r hr s hs hqr hqs hrs)
  rw [convexPosition_four_iff_signs p q r s (hg p hp q hq r hr hpq hpr hqr) (hg p hp q hq s hs hpq hps hqs)
    (hg p hp r hr s hs hpr hps hrs) (hg q hq r hr s hs hqr hqs hrs), ← k1.1, ← k2.1, ← k3.1, ← k4.1,
    ← convexPosition_four_iff_signs (f p) (f q) (f r) (f s) k1.2 k2.2 k3.2 k4.2]
  refine hconv.mono ?_
  intro x hx
  rw [← hUT]
  simp only [Finset.mem_insert, Finset.mem_singleton] at hx
  rcases hx with rfl | rfl | rfl | rfl
  · exact Finset.mem_image_of_mem f (hVU (by simp))
  · exact Finset.mem_image_of_mem f (hVU (by simp))
  · exact Finset.mem_image_of_mem f (hVU (by simp))
  · exact Finset.mem_image_of_mem f (hVU (by simp))

/-- The rotation by `2π/3`. -/
noncomputable def R3 (p : Point) : Point := rotP (2 * π / 3) p

theorem R3_three (p : Point) : R3 (R3 (R3 p)) = p := by
  unfold R3
  rw [rotP_add, rotP_add]
  have : 2 * π / 3 + 2 * π / 3 + 2 * π / 3 = 2 * π := by ring
  rw [this, rotP_two_pi]

/-- A number attached to the orbit of a point. -/
noncomputable def orb (e : Point → ℝ) (p : Point) : ℝ := min (e p) (min (e (R3 p)) (e (R3 (R3 p))))

theorem orb_R3 (e : Point → ℝ) (p : Point) : orb e (R3 p) = orb e p := by
  unfold orb
  rw [R3_three, ← min_assoc, min_comm]

theorem orb_eq {e : Point → ℝ} {S : Finset Point} (he : Set.InjOn e (S : Set Point)) (hR : ∀ p ∈ S, R3 p ∈ S)
    {p q : Point} (hp : p ∈ S) (hq : q ∈ S) (h : orb e p = orb e q) : q = p ∨ q = R3 p ∨ q = R3 (R3 p) := by
  have mem : ∀ x : Point, orb e x = e x ∨ orb e x = e (R3 x) ∨ orb e x = e (R3 (R3 x)) := by
    intro x
    unfold orb
    rcases min_choice (e x) (min (e (R3 x)) (e (R3 (R3 x)))) with h1 | h1
    · exact Or.inl h1
    · rcases min_choice (e (R3 x)) (e (R3 (R3 x))) with h2 | h2
      · exact Or.inr (Or.inl (by rw [h1, h2]))
      · exact Or.inr (Or.inr (by rw [h1, h2]))
  have hp1 := hR p hp
  have hp2 := hR _ hp1
  have hq1 := hR q hq
  have hq2 := hR _ hq1
  have inj : ∀ {x y : Point}, R3 x = R3 y → x = y := by
    intro x y hxy
    have := congrArg (fun z => R3 (R3 z)) hxy
    simpa only [R3_three] using this
  rcases mem p with h1 | h1 | h1 <;> rcases mem q with h2 | h2 | h2 <;> rw [h1, h2] at h
  · exact Or.inl (he hq hp h.symm)
  · refine Or.inr (Or.inr ?_)
    have := he hp hq1 h
    rw [this, R3_three]
  · refine Or.inr (Or.inl ?_)
    have := he hp hq2 h
    rw [this, R3_three]
  · exact Or.inr (Or.inl (he hp1 hq h).symm)
  · exact Or.inl (inj (he hp1 hq1 h)).symm
  · refine Or.inr (Or.inr ?_)
    have := he hp1 hq2 h
    rw [this, R3_three]
  · exact Or.inr (Or.inr (he hp2 hq h).symm)
  · exact Or.inr (Or.inl (inj (he hp2 hq1 h)).symm)
  · exact Or.inl (inj (inj (he hp2 hq2 h))).symm

theorem rotP_continuous (p : Point) (a : ℝ) (i : Fin 2) : Continuous (fun ε : ℝ => rotP (ε * a) p i) := by
  fin_cases i
  · change Continuous (fun ε : ℝ => cos (ε * a) * p 0 - sin (ε * a) * p 1)
    fun_prop
  · change Continuous (fun ε : ℝ => sin (ε * a) * p 0 + cos (ε * a) * p 1)
    fun_prop

theorem br_rotP {p q : Point} (α β : ℝ) :
    br (rotP α p) (rotP β q) = nrm p * nrm q * sin (dir q - dir p + (β - α)) := by
  rw [rotP_eq, rotP_eq, br_pol]
  congr 2
  ring

/-- **A generic perturbation.** -/
theorem exists_generic {k : ℕ} (hk : 4 ≤ k) {S : Finset Point} (hgp : GeneralPosition S) (h0 : ∀ p ∈ S, p ≠ 0)
    (hR : ∀ p ∈ S, R3 p ∈ S) (hno : ¬HasConvexNGon k S) :
    ∃ S' : Finset Point, S'.card = S.card ∧ GeneralPosition S' ∧ (∀ p ∈ S', p ≠ 0) ∧ (∀ p ∈ S', R3 p ∈ S') ∧
      (∀ p ∈ S', ∀ q ∈ S', p ≠ q → br p q ≠ 0) ∧ ¬HasConvexNGon k S' := by
  classical
  -- an injective real labelling
  obtain ⟨e, he⟩ : ∃ e : Point → ℝ, Set.InjOn e (S : Set Point) := by
    refine ⟨fun p => if h : p ∈ S then ((S.equivFin ⟨p, h⟩ : ℕ) : ℝ) else 0, ?_⟩
    intro p hp q hq h
    have hp' : p ∈ S := hp
    have hq' : q ∈ S := hq
    simp only [hp', hq', dif_pos] at h
    have h1 : (S.equivFin ⟨p, hp'⟩ : ℕ) = S.equivFin ⟨q, hq'⟩ := by exact_mod_cast h
    have h2 := S.equivFin.injective (Fin.ext h1)
    exact congrArg Subtype.val h2
  let f : ℝ → Point → Point := fun ε p => rotP (ε * orb e p) p
  have hf0 : ∀ p, f 0 p = p := fun p => by simp [f, rotP_zero]
  have hfc : ∀ p i, Continuous (fun ε => f ε p i) := fun p i => rotP_continuous p (orb e p) i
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
    have hbr : ∀ ε, br (f ε p) (f ε q) = nrm p * nrm q * sin (dir q - dir p + ε * (orb e q - orb e p)) := by
      intro ε
      rw [br_rotP]
      congr 2
      ring
    by_cases ho : orb e p = orb e q
    · -- the same orbit: the bracket is constant and not zero
      refine Eventually.of_forall fun ε _ => ?_
      rw [hbr, ho, sub_self, mul_zero, add_zero]
      have hb0 : br p q = nrm p * nrm q * sin (dir q - dir p) := by
        have := br_rotP (p := p) (q := q) 0 0
        rwa [rotP_zero, rotP_zero, sub_self, add_zero] at this
      rw [← hb0]
      have hs3 : sin (2 * π / 3) ≠ 0 := by
        have : 0 < sin (2 * π / 3) := sin_pos_of_pos_of_lt_pi (by positivity) (by linarith [pi_pos])
        exact this.ne'
      have hnz : p 0 ^ 2 + p 1 ^ 2 ≠ 0 := by
        intro h
        apply h0 p hp
        have e0 : p 0 = 0 := by nlinarith [sq_nonneg (p 0), sq_nonneg (p 1)]
        have e1 : p 1 = 0 := by nlinarith [sq_nonneg (p 0), sq_nonneg (p 1)]
        ext i
        fin_cases i
        · exact e0
        · exact e1
      rcases orb_eq he hR hp hq ho with rfl | rfl | rfl
      · exact absurd rfl hpq
      · have : br p (R3 p) = (p 0 ^ 2 + p 1 ^ 2) * sin (2 * π / 3) := by
          unfold br R3 rotP
          simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
          ring
        rw [this]
        exact mul_ne_zero hnz hs3
      · have : br p (R3 (R3 p)) = (p 0 ^ 2 + p 1 ^ 2) * sin (2 * π / 3 + 2 * π / 3) := by
          unfold R3
          rw [rotP_add]
          unfold br rotP
          simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
          ring
        rw [this]
        refine mul_ne_zero hnz ?_
        have e4 : sin (2 * π / 3 + 2 * π / 3) = -sin (2 * π / 3 + 2 * π / 3 - π) := by rw [sin_sub_pi, neg_neg]
        rw [e4, neg_ne_zero]
        have : 0 < sin (2 * π / 3 + 2 * π / 3 - π) :=
          sin_pos_of_pos_of_lt_pi (by linarith [pi_pos]) (by linarith [pi_pos])
        exact this.ne'
    · by_cases hs : sin (dir q - dir p) = 0
      · -- collinear with the origin: a small rotation separates them
        obtain ⟨j, hj⟩ := sin_eq_zero_iff.1 hs
        set d := orb e q - orb e p with hd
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
          · have := sin_neg_of_neg_of_neg_pi_lt h h1.1
            exact this.ne
          · exact (sin_pos_of_pos_of_lt_pi h h1.2).ne'
        refine mul_ne_zero (mul_ne_zero np.ne' nq.ne') (mul_ne_zero ?_ hsin)
        exact zpow_ne_zero _ (by norm_num)
      · have hc : ContinuousAt (fun ε : ℝ => nrm p * nrm q * sin (dir q - dir p + ε * (orb e q - orb e p))) 0 := by
          fun_prop
        have hev : ∀ᶠ ε : ℝ in 𝓝 0, nrm p * nrm q * sin (dir q - dir p + ε * (orb e q - orb e p)) ≠ 0 := by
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
    refine Finset.mem_image.2 ⟨R3 a, hR a ha, ?_⟩
    simp only [f, orb_R3]
    unfold R3
    rw [rotP_add, rotP_add, add_comm]
  · intro p hp q hq hpq
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hq
    exact h3 a ha b hb (fun h => hpq (by rw [h]))
  · intro h
    exact hno (hasConvexNGon_of_same_orient hk (f ε) hinj hgp h1 h2 h)

end Ang.Geo
