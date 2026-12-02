import SymAll.ReductionThreeClasses
import LeanLB.Statement
import Mathlib.NumberTheory.FermatPsp
import Mathlib.FieldTheory.Finite.Basic

/-!
# The sizes `2^(m-1)` that an `m`-fold symmetric set can have (RESULTS row D6, size rule)
-/

namespace SizeRule

open ErdosSzekeres ErdosSzekeres.SymReduction

/-- Every point other than the centre has an orbit of `m` points, so `m` divides the number of points other than the centre. -/
theorem dvd_erase {m : ℕ} (hm : 2 ≤ m) {c : Point} {S : Finset Point} (hinv : LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / m)) S) : m ∣ (S.erase c).card := by
  classical
  set w := Complex.exp (((2 * Real.pi / m : ℝ) : ℂ) * Complex.I) with hw
  have hprim : IsPrimitiveRoot w m := by
    have h := Complex.isPrimitiveRoot_exp m (by omega)
    rw [hw]
    convert h using 2
    push_cast
    ring
  have hi : Invariant (crot (toC c) w) S := by
    have h : Invariant (rotAbout c (2 * Real.pi / m)) S := hinv
    rw [rotAbout_eq_crot] at h
    exact h
  have hw0 : w ≠ 0 := hprim.ne_zero (by omega)
  have hw1 : w ≠ 1 := hprim.ne_one (by omega)
  have hinv₀ : ∀ y ∈ S.erase c, crot (toC c) w y ∈ S.erase c := by
    intro y hy
    rw [Finset.mem_erase] at hy ⊢
    refine ⟨fun h => hy.1 ?_, hi y hy.2⟩
    apply crot_injective (c := toC c) hw0
    rw [h]
    exact ((crot_eq_self_iff hw1 c).2 rfl).symm
  have hmin : ∀ y ∈ S.erase c, Function.minimalPeriod (crot (toC c) w) y = m := by
    intro y hy
    have hyc : toC y ≠ toC c := fun h => (Finset.mem_erase.1 hy).1 (toC_injective h)
    have hper : Function.IsPeriodicPt (crot (toC c) w) m y := by
      change (crot (toC c) w)^[m] y = y
      rw [crot_iterate, hprim.pow_eq_one, crot_one]
      rfl
    refine Nat.dvd_antisymm hper.minimalPeriod_dvd (hprim.dvd_of_pow_eq_one _ ?_)
    by_contra hne
    have h2 : (crot (toC c) w)^[Function.minimalPeriod (crot (toC c) w) y] y = y := Function.iterate_minimalPeriod
    rw [crot_iterate, crot_eq_self_iff hne] at h2
    exact hyc h2
  exact (orbit_select_minimalPeriod (by omega) (S.erase c) hinv₀ (crot_injective hw0).injOn hmin).1

/-- A point of the plane in polar form. -/
noncomputable def pt (r : ℕ) (m k : ℕ) : Point := ![r * Real.cos (k * (2 * Real.pi / m)), r * Real.sin (k * (2 * Real.pi / m))]

theorem rot_pt (r m k : ℕ) : LeanLB.rotAbout 0 (2 * Real.pi / m) (pt r m k) = pt r m (k + 1) := by
  have e : ((k + 1 : ℕ) : ℝ) * (2 * Real.pi / m) = k * (2 * Real.pi / m) + 2 * Real.pi / m := by
    push_cast
    ring
  funext i
  unfold pt
  rw [e, Real.cos_add, Real.sin_add]
  fin_cases i
  · change (0 : ℝ) + Real.cos (2 * Real.pi / m) * (r * Real.cos (k * (2 * Real.pi / m)) - 0) - Real.sin (2 * Real.pi / m) * (r * Real.sin (k * (2 * Real.pi / m)) - 0) =
      r * (Real.cos (k * (2 * Real.pi / m)) * Real.cos (2 * Real.pi / m) - Real.sin (k * (2 * Real.pi / m)) * Real.sin (2 * Real.pi / m))
    ring
  · change (0 : ℝ) + Real.sin (2 * Real.pi / m) * (r * Real.cos (k * (2 * Real.pi / m)) - 0) + Real.cos (2 * Real.pi / m) * (r * Real.sin (k * (2 * Real.pi / m)) - 0) =
      r * (Real.sin (k * (2 * Real.pi / m)) * Real.cos (2 * Real.pi / m) + Real.cos (k * (2 * Real.pi / m)) * Real.sin (2 * Real.pi / m))
    ring

theorem pt_per {m : ℕ} (hm : 1 ≤ m) (r : ℕ) : pt r m m = pt r m 0 := by
  have hm0 : (m : ℝ) ≠ 0 := by
    have : 0 < m := hm
    exact_mod_cast this.ne'
  unfold pt
  rw [mul_div_cancel₀ _ hm0, Nat.cast_zero, zero_mul, Real.cos_two_pi, Real.sin_two_pi, Real.cos_zero, Real.sin_zero]

theorem pt_inj {m : ℕ} {r r' k k' : ℕ} (hr' : 1 ≤ r') (hk : k < m) (hk' : k' < m) (h : pt r m k = pt r' m k') : r = r' ∧ k = k' := by
  have hm0 : (0 : ℝ) < m := by
    have : 0 < m := by omega
    exact_mod_cast this
  have h0 : (r : ℝ) * Real.cos (k * (2 * Real.pi / m)) = r' * Real.cos (k' * (2 * Real.pi / m)) := congrFun h 0
  have h1 : (r : ℝ) * Real.sin (k * (2 * Real.pi / m)) = r' * Real.sin (k' * (2 * Real.pi / m)) := congrFun h 1
  have hsq : (r : ℝ) ^ 2 = (r' : ℝ) ^ 2 := by
    have e1 := Real.sin_sq_add_cos_sq (k * (2 * Real.pi / m))
    have e2 := Real.sin_sq_add_cos_sq (k' * (2 * Real.pi / m))
    have a1 : (r : ℝ) ^ 2 = (r * Real.cos (k * (2 * Real.pi / m))) ^ 2 + (r * Real.sin (k * (2 * Real.pi / m))) ^ 2 := by
      linear_combination -(r : ℝ) ^ 2 * e1
    have a2 : (r' : ℝ) ^ 2 = (r' * Real.cos (k' * (2 * Real.pi / m))) ^ 2 + (r' * Real.sin (k' * (2 * Real.pi / m))) ^ 2 := by
      linear_combination -(r' : ℝ) ^ 2 * e2
    rw [a1, a2, h0, h1]
  have hrr : (r : ℝ) = r' := by
    have hp1 : (0 : ℝ) ≤ r := Nat.cast_nonneg r
    have hp2 : (0 : ℝ) ≤ r' := Nat.cast_nonneg r'
    exact (pow_left_inj₀ hp1 hp2 two_ne_zero).1 hsq
  have hr0 : (r' : ℝ) ≠ 0 := by
    have : 0 < r' := hr'
    exact_mod_cast this.ne'
  rw [hrr] at h0 h1
  have hc := mul_left_cancel₀ hr0 h0
  have hs := mul_left_cancel₀ hr0 h1
  refine ⟨by exact_mod_cast hrr, ?_⟩
  -- equal sines and cosines
  have hprim := Complex.isPrimitiveRoot_exp m (by omega)
  refine hprim.pow_inj hk hk' ?_
  rw [← Complex.exp_nat_mul, ← Complex.exp_nat_mul]
  have key : ∀ j : ℕ, Complex.exp (j * (2 * Real.pi * Complex.I / m)) = ((Real.cos (j * (2 * Real.pi / m)) : ℝ) : ℂ) + ((Real.sin (j * (2 * Real.pi / m)) : ℝ) : ℂ) * Complex.I := by
    intro j
    rw [show ((j : ℂ) * (2 * Real.pi * Complex.I / m)) = ((j * (2 * Real.pi / m) : ℝ) : ℂ) * Complex.I by push_cast; ring, Complex.exp_mul_I, ← Complex.ofReal_cos,
      ← Complex.ofReal_sin]
  rw [key, key, hc, hs]

/-- `t` orbits, with or without the centre. -/
theorem exists_set {m : ℕ} (hm : 2 ≤ m) (t : ℕ) (b : Bool) :
    ∃ S : Finset Point, S.card = m * t + (if b then 1 else 0) ∧ LeanLB.Invariant (LeanLB.rotAbout 0 (2 * Real.pi / m)) S := by
  classical
  set A := (Finset.range t ×ˢ Finset.range m).image fun x => pt (x.1 + 1) m x.2 with hA
  have hcard : A.card = m * t := by
    rw [hA, Finset.card_image_of_injOn, Finset.card_product, Finset.card_range, Finset.card_range, Nat.mul_comm]
    intro x hx y hy he
    rw [Finset.mem_coe, Finset.mem_product, Finset.mem_range, Finset.mem_range] at hx hy
    obtain ⟨h1, h2⟩ := pt_inj (by omega) hx.2 hy.2 he
    exact Prod.ext (by omega) h2
  have hinvA : ∀ p ∈ A, LeanLB.rotAbout 0 (2 * Real.pi / m) p ∈ A := by
    intro p hp
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hp
    rw [Finset.mem_product, Finset.mem_range, Finset.mem_range] at hx
    rw [rot_pt]
    by_cases hlast : x.2 + 1 < m
    · exact Finset.mem_image.2 ⟨(x.1, x.2 + 1), Finset.mem_product.2 ⟨Finset.mem_range.2 hx.1, Finset.mem_range.2 hlast⟩, rfl⟩
    · rw [show x.2 + 1 = m by omega, pt_per (by omega)]
      exact Finset.mem_image.2 ⟨(x.1, 0), Finset.mem_product.2 ⟨Finset.mem_range.2 hx.1, Finset.mem_range.2 (by omega)⟩, rfl⟩
  have h0 : (0 : Point) ∉ A := by
    intro h
    obtain ⟨x, -, he⟩ := Finset.mem_image.1 h
    have e0 : ((x.1 + 1 : ℕ) : ℝ) * Real.cos (x.2 * (2 * Real.pi / m)) = 0 := congrFun he 0
    have e1 : ((x.1 + 1 : ℕ) : ℝ) * Real.sin (x.2 * (2 * Real.pi / m)) = 0 := congrFun he 1
    have hr : ((x.1 + 1 : ℕ) : ℝ) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero x.1
    have c0 := (mul_eq_zero.1 e0).resolve_left hr
    have s0 := (mul_eq_zero.1 e1).resolve_left hr
    have := Real.sin_sq_add_cos_sq (x.2 * (2 * Real.pi / m))
    rw [c0, s0] at this
    norm_num at this
  cases b with
  | false => exact ⟨A, by simpa using hcard, hinvA⟩
  | true =>
    refine ⟨insert 0 A, by rw [Finset.card_insert_of_notMem h0, hcard]; simp, ?_⟩
    intro p hp
    rcases Finset.mem_insert.1 hp with rfl | hp
    · have : LeanLB.rotAbout 0 (2 * Real.pi / m) (0 : Point) = 0 := by
        funext i
        fin_cases i
        · change (0 : ℝ) + Real.cos (2 * Real.pi / m) * (0 - 0) - Real.sin (2 * Real.pi / m) * (0 - 0) = 0
          ring
        · change (0 : ℝ) + Real.sin (2 * Real.pi / m) * (0 - 0) + Real.cos (2 * Real.pi / m) * (0 - 0) = 0
          ring
      rw [this]
      exact Finset.mem_insert_self _ _
    · exact Finset.mem_insert_of_mem (hinvA p hp)

/-- **RESULTS row D6, size rule.** For `m ≥ 2` there is a set of `2^(m-1)` points that is invariant under a rotation of order `m` exactly when `m` is a power of two, an odd prime or an odd
base-2 Fermat pseudoprime. -/
theorem size_rule (m : ℕ) (hm : 2 ≤ m) : (∃ (c : Point) (S : Finset Point), S.card = 2 ^ (m - 1) ∧ LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / m)) S) ↔
    (∃ j, m = 2 ^ j) ∨ (Odd m ∧ (m.Prime ∨ Nat.FermatPsp m 2)) := by
  classical
  have hpos : 1 ≤ 2 ^ (m - 1) := Nat.one_le_two_pow
  constructor
  · rintro ⟨c, S, hcard, hinv⟩
    have hdvd := dvd_erase hm hinv
    by_cases hc : c ∈ S
    · rw [Finset.card_erase_of_mem hc, hcard] at hdvd
      right
      have hodd : Odd m := by
        rw [← Nat.not_even_iff_odd]
        intro he
        have h2 : 2 ∣ 2 ^ (m - 1) - 1 := (even_iff_two_dvd.1 he).trans hdvd
        have h3 : 2 ∣ 2 ^ (m - 1) := dvd_pow_self 2 (by omega)
        omega
      refine ⟨hodd, ?_⟩
      by_cases hp : m.Prime
      · exact Or.inl hp
      · exact Or.inr ⟨hdvd, hp, by omega⟩
    · rw [Finset.erase_eq_of_notMem hc, hcard] at hdvd
      obtain ⟨j, -, hj⟩ := (Nat.dvd_prime_pow Nat.prime_two).1 hdvd
      exact Or.inl ⟨j, hj⟩
  · rintro (⟨j, rfl⟩ | ⟨hodd, h⟩)
    · have hj : j ≤ 2 ^ j - 1 := Nat.le_sub_one_of_lt Nat.lt_two_pow_self
      obtain ⟨t, ht⟩ : 2 ^ j ∣ 2 ^ (2 ^ j - 1) := pow_dvd_pow 2 hj
      obtain ⟨S, h1, h2⟩ := exists_set hm t false
      exact ⟨0, S, by rw [h1, ht]; simp, h2⟩
    · have hdvd : m ∣ 2 ^ (m - 1) - 1 := by
        rcases h with hp | hp
        · have hne : m ≠ 2 := by
            rintro rfl
            exact absurd hodd (by decide)
          haveI : Fact m.Prime := ⟨hp⟩
          have hcop : (2 : ZMod m) ≠ 0 := by
            intro h0
            have : m ∣ 2 := by
              have := (ZMod.natCast_eq_zero_iff 2 m).1 (by exact_mod_cast h0)
              exact this
            exact hne ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).1 this)
          have h1 := ZMod.pow_card_sub_one_eq_one hcop
          have h2 : ((2 ^ (m - 1) - 1 : ℕ) : ZMod m) = 0 := by
            rw [Nat.cast_sub hpos]
            push_cast
            rw [h1]
            ring
          exact (ZMod.natCast_eq_zero_iff _ _).1 h2
        · exact hp.1
      obtain ⟨t, ht⟩ := hdvd
      obtain ⟨S, h1, h2⟩ := exists_set hm t true
      refine ⟨0, S, ?_, h2⟩
      rw [h1, ← ht]
      simp only [if_true]
      omega

end SizeRule
