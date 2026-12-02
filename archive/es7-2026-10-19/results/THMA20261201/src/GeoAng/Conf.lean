import GeoHT.Chains
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan

/-!
# Points sorted by angle about the origin

`Conf n t m`: points `P q` (`q : ℤ`) in polar form with strictly increasing angles, invariant under the rotation
`q ↦ q + t` by `2π/m` (`n = m t`), in general position. Brackets, the three-term and four-term identities.
-/

namespace Ang.Geo
open ErdosSzekeres Real

/-- The point with polar coordinates `r, θ`. -/
noncomputable def pol (r θ : ℝ) : Point := ![r * cos θ, r * sin θ]

theorem pol_fst (r θ : ℝ) : pol r θ 0 = r * cos θ := rfl
theorem pol_snd (r θ : ℝ) : pol r θ 1 = r * sin θ := rfl

/-- The bracket of two points: the determinant of their position vectors. -/
def br (u v : Point) : ℝ := u 0 * v 1 - u 1 * v 0

theorem br_pol (r θ s φ : ℝ) : br (pol r θ) (pol s φ) = r * s * sin (φ - θ) := by
  simp only [br, pol_fst, pol_snd, sin_sub]; ring

theorem br_swap (u v : Point) : br v u = -br u v := by unfold br; ring

theorem orient_eq (u v w : Point) : orient u v w = br u v + br v w + br w u := by
  unfold orient br; ring

/-- Three-term relation anchored at `a` (with the centre as fifth point). -/
theorem gp_identity (a b d e : Point) :
    br a b * orient a d e - br a d * orient a b e + br a e * orient a b d = 0 := by
  unfold orient br; ring

/-- Four-term relation. -/
theorem acyc_identity (a b d e : Point) :
    orient a b d - orient a b e + orient a d e - orient b d e = 0 := by
  unfold orient; ring

/-- A configuration of points sorted by angle, invariant under a rotation. -/
structure Conf (n t m : ℕ) where
  θ : ℤ → ℝ
  r : ℤ → ℝ
  rpos : ∀ q, 0 < r q
  mono : StrictMono θ
  θt : ∀ q, θ (q + t) = θ q + 2 * π / m
  rt : ∀ q, r (q + t) = r q
  nt : n = m * t
  mpos : 0 < m
  tpos : 0 < t
  gp : ∀ a b d : ℕ, a < n → b < n → d < n → a ≠ b → a ≠ d → b ≠ d →
    orient (pol (r a) (θ a)) (pol (r b) (θ b)) (pol (r d) (θ d)) ≠ 0

namespace Conf
variable {n t m : ℕ} (C : Conf n t m)

/-- The points. -/
noncomputable def P (q : ℤ) : Point := pol (C.r q) (C.θ q)

include C in
theorem npos : 0 < n := by
  have h := C.nt
  have := Nat.mul_pos C.mpos C.tpos
  omega

include C in
theorem n_cast : (n : ℤ) = (m : ℤ) * t := by exact_mod_cast C.nt

theorem θ_mul (q : ℤ) : ∀ k : ℕ, C.θ (q + k * t) = C.θ q + k * (2 * π / m)
  | 0 => by simp
  | k + 1 => by
    have e : q + ((k + 1 : ℕ) : ℤ) * t = (q + k * t) + t := by push_cast; ring
    rw [e, C.θt, θ_mul q k]
    push_cast
    ring

theorem r_mul (q : ℤ) : ∀ k : ℕ, C.r (q + k * t) = C.r q
  | 0 => by simp
  | k + 1 => by
    have e : q + ((k + 1 : ℕ) : ℤ) * t = (q + k * t) + t := by push_cast; ring
    rw [e, C.rt, r_mul q k]

theorem θ_add_n (q : ℤ) : C.θ (q + n) = C.θ q + 2 * π := by
  have h := C.θ_mul q m
  rw [C.n_cast, h]
  have : (m : ℝ) ≠ 0 := by exact_mod_cast C.mpos.ne'
  field_simp

theorem r_add_n (q : ℤ) : C.r (q + n) = C.r q := by
  have h := C.r_mul q m
  rw [C.n_cast, h]

theorem P_add_n (q : ℤ) : C.P (q + n) = C.P q := by
  unfold P
  rw [C.θ_add_n, C.r_add_n]
  ext i
  fin_cases i
  · simp [pol, cos_add_two_pi]
  · simp [pol, sin_add_two_pi]

theorem P_add_mul_n (q : ℤ) : ∀ k : ℕ, C.P (q + k * n) = C.P q
  | 0 => by simp
  | k + 1 => by
    have e : q + ((k + 1 : ℕ) : ℤ) * n = (q + k * n) + n := by push_cast; ring
    rw [e, C.P_add_n, P_add_mul_n q k]

/-- The point depends on the residue only (natural labels). -/
theorem P_mod (q : ℕ) : C.P ((q % n : ℕ) : ℤ) = C.P q := by
  have h := C.P_add_mul_n ((q % n : ℕ) : ℤ) (q / n)
  rw [← h]
  congr 1
  have := Nat.mod_add_div q n
  rw [Nat.mul_comm] at this
  exact_mod_cast this

theorem br_P (p q : ℤ) : br (C.P p) (C.P q) = C.r p * C.r q * sin (C.θ q - C.θ p) := br_pol _ _ _ _

theorem br_pos_of (p q : ℤ) (hpq : p < q) (h : C.θ q - C.θ p < π) : 0 < br (C.P p) (C.P q) := by
  rw [br_P]
  have h0 : 0 < C.θ q - C.θ p := sub_pos.2 (C.mono hpq)
  exact mul_pos (mul_pos (C.rpos p) (C.rpos q)) (sin_pos_of_pos_of_lt_pi h0 h)

/-- For `p < q < p + n`: a positive bracket means a gap below `π`. -/
theorem gap_lt_pi (p q : ℤ) (hq : q < p + n) (h : 0 < br (C.P p) (C.P q)) : C.θ q - C.θ p < π := by
  by_contra hge
  rw [not_lt] at hge
  have h2 : C.θ q - C.θ p < 2 * π := by
    have := C.mono hq
    rw [C.θ_add_n] at this
    linarith
  rw [br_P] at h
  have hs : sin (C.θ q - C.θ p) ≤ 0 := by
    have e : sin (C.θ q - C.θ p) = -sin (C.θ q - C.θ p - π) := by rw [sin_sub_pi, neg_neg]
    rw [e, neg_nonpos]
    exact sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  have := mul_nonpos_of_nonneg_of_nonpos (mul_pos (C.rpos p) (C.rpos q)).le hs
  linarith

/-- Orientations are invariant under the rotation. -/
theorem orient_add_t (a b d : ℤ) :
    orient (C.P (a + t)) (C.P (b + t)) (C.P (d + t)) = orient (C.P a) (C.P b) (C.P d) := by
  rw [orient_eq, orient_eq]
  simp only [br_P, C.θt, C.rt]
  congr 1
  · congr 1
    · congr 2; ring
    · congr 2; ring
  · congr 2; ring

/-- General position for natural labels. -/
theorem gp' {a b d : ℕ} (ha : a < n) (hb : b < n) (hd : d < n) (hab : a ≠ b) (had : a ≠ d) (hbd : b ≠ d) :
    orient (C.P a) (C.P b) (C.P d) ≠ 0 := C.gp a b d ha hb hd hab had hbd

/-- The counterclockwise predicate on labels. -/
def T (a b d : ℕ) : Prop := 0 < orient (C.P a) (C.P b) (C.P d)

theorem T_mod {a b d : ℕ} : C.T (a % n) (b % n) (d % n) ↔ C.T a b d := by
  unfold T
  rw [C.P_mod, C.P_mod, C.P_mod]

theorem T_cyc {a b d : ℕ} (h : C.T a b d) : C.T b d a := by
  unfold T at *
  rwa [orient_cycle]

theorem not_T_iff {a b d : ℕ} (ha : a < n) (hb : b < n) (hd : d < n) (hab : a ≠ b) (had : a ≠ d) (hbd : b ≠ d) :
    ¬C.T a b d ↔ orient (C.P a) (C.P b) (C.P d) < 0 := by
  have := C.gp' ha hb hd hab had hbd
  unfold T
  rw [not_lt]
  exact ⟨fun h => lt_of_le_of_ne h this, fun h => h.le⟩

theorem T_swap {a b d : ℕ} (ha : a < n) (hb : b < n) (hd : d < n) (hab : a ≠ b) (had : a ≠ d) (hbd : b ≠ d) :
    C.T b a d ↔ ¬C.T a b d := by
  rw [C.not_T_iff ha hb hd hab had hbd]
  have : orient (C.P b) (C.P a) (C.P d) = -orient (C.P a) (C.P b) (C.P d) := by unfold orient; ring
  unfold T
  rw [this, neg_pos]

theorem T_shift {a b d : ℕ} : C.T ((a + t) % n) ((b + t) % n) ((d + t) % n) ↔ C.T a b d := by
  rw [C.T_mod]
  unfold T
  push_cast
  rw [C.orient_add_t]

end Conf
end Ang.Geo
