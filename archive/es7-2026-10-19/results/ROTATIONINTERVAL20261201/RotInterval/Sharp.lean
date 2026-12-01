import RotInterval.Main

/-!
# Sharpness of the threshold `⌊5k/2⌋` (Theorem 2 of the written proof)

For every `k ≥ 2` four orbits on `4k` equally spaced rays, with radii `1, r, 1, s`, are in general
position, have a whole-orbit closure that is not interval-representable, and have no convex subset with
more than `⌊5k/2⌋` points.
-/

namespace ErdosSzekeres.RotationInterval

open Function

/-! ## The rays -/

/-- The angle `π/(2k)` between neighbouring rays. -/
noncomputable def qa (k : ℕ) : ℝ := Real.pi / (2 * k)

theorem qa_pos {k : ℕ} (hk : 2 ≤ k) : 0 < qa k := by
  have h2 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  exact div_pos Real.pi_pos (by linarith)

theorem qa_le {k : ℕ} (hk : 2 ≤ k) : qa k ≤ Real.pi / 4 := by
  have h2 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  unfold qa
  exact div_le_div_of_nonneg_left Real.pi_pos.le (by norm_num) (by linarith)

theorem two_k_qa {k : ℕ} (hk : 2 ≤ k) : 2 * (k : ℝ) * qa k = Real.pi := by
  have h2 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have : (k : ℝ) ≠ 0 := by linarith
  unfold qa
  field_simp

theorem four_qa {k : ℕ} (hk : 2 ≤ k) : 2 * Real.pi / k = 4 * qa k := by
  have h2 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have : (k : ℝ) ≠ 0 := by linarith
  rw [← two_k_qa hk, div_eq_iff this]
  ring

/-- The point at distance `ρ` from the origin on ray number `n`. -/
noncomputable def ray (k : ℕ) (ρ : ℝ) (n : ℕ) : Point := polar 0 ρ (n * qa k)

theorem vtx_eq_ray {k : ℕ} (hk : 2 ≤ k) (ρ : ℝ) (t j : ℕ) :
    vtx 0 k ρ ((t : ℝ) * qa k) (j : ℤ) = ray k ρ (4 * j + t) := by
  unfold vtx ray
  congr 1
  rw [four_qa hk]
  push_cast
  ring

theorem mem_orb_ray {k : ℕ} (hk : 2 ≤ k) {ρ : ℝ} {t : ℕ} {p : Point} :
    p ∈ orb 0 k ρ ((t : ℝ) * qa k) ↔ ∃ j, j < k ∧ p = ray k ρ (4 * j + t) := by
  unfold orb
  rw [Finset.mem_image]
  constructor
  · rintro ⟨j, hj, rfl⟩
    exact ⟨j, Finset.mem_range.1 hj, vtx_eq_ray hk ρ t j⟩
  · rintro ⟨j, hj, rfl⟩
    exact ⟨j, Finset.mem_range.2 hj, vtx_eq_ray hk ρ t j⟩

theorem ray_mem_orb {k : ℕ} (hk : 2 ≤ k) (ρ : ℝ) (t j : ℕ) :
    ray k ρ (4 * j + t) ∈ orb 0 k ρ ((t : ℝ) * qa k) := by
  rw [← vtx_eq_ray hk]
  exact vtx_mem_orb (by omega) 0 ρ _ _

theorem ray_add_period {k : ℕ} (hk : 2 ≤ k) (ρ : ℝ) (n : ℕ) : ray k ρ (n + 4 * k) = ray k ρ n := by
  unfold ray
  rw [← polar_add_int 0 ρ (n * qa k) 1]
  congr 1
  push_cast
  linear_combination 2 * two_k_qa hk

theorem ray_ne {k : ℕ} (hk : 2 ≤ k) {ρ σ : ℝ} (hρ : 0 < ρ) (hσ : 0 < σ) {n m : ℕ} (h1 : n < m)
    (h2 : m < n + 4 * k) : ray k ρ n ≠ ray k σ m := by
  have hq := qa_pos hk
  have h2k := two_k_qa hk
  have a1 : (n : ℝ) + 1 ≤ m := by exact_mod_cast h1
  have a2 : (m : ℝ) + 1 ≤ n + 4 * k := by exact_mod_cast h2
  have m1 := mul_le_mul_of_nonneg_right a1 hq.le
  have m2 := mul_le_mul_of_nonneg_right a2 hq.le
  refine polar_ne hρ hσ ?_ ?_ <;> linarith

/-! ## Three triangles -/

theorem tri_sym {q ρ : ℝ} (hq0 : 0 < q) (hq1 : 2 * q < Real.pi) (hρ : 0 ≤ ρ)
    (hρC : ρ ≤ Real.cos q) (φ : ℝ) :
    polar 0 ρ φ ∈ convexHull ℝ ({0, polar 0 1 (φ - q), polar 0 1 (φ + q)} : Set Point) := by
  have hs : 0 < Real.sin q := Real.sin_pos_of_pos_of_lt_pi hq0 (by linarith)
  have h2 : 0 < Real.sin (2 * q) := Real.sin_pos_of_pos_of_lt_pi (by linarith) hq1
  have h : 0 < orient 0 (polar 0 1 (φ - q)) (polar 0 1 (φ + q)) := by
    rw [orient_center_polar, show φ + q - (φ - q) = 2 * q by ring]
    linarith
  rw [Suk.mem_triangle_iff_of_orient_pos _ _ _ _ h]
  refine ⟨?_, ?_, ?_⟩
  · rw [orient_center_polar, show φ - (φ - q) = q by ring]
    positivity
  · rw [orient_polar, show φ + q - (φ - q) = 2 * q by ring, show φ - (φ + q) = -q by ring,
      show φ - q - φ = -q by ring, Real.sin_neg, Real.sin_two_mul]
    nlinarith [mul_nonneg hs.le (sub_nonneg.2 hρC)]
  · rw [← orient_cycle, orient_center_polar, show φ + q - φ = q by ring]
    positivity

theorem tri_left {q r s : ℝ} (hq0 : 0 < q) (hq1 : 3 * q < Real.pi) (hr : 0 < r) (hs : 0 ≤ s)
    (hF : s * (Real.sin q + r * Real.sin (2 * q)) ≤ r * Real.sin (3 * q)) (φ : ℝ) :
    polar 0 s φ ∈ convexHull ℝ ({0, polar 0 r (φ - 2 * q), polar 0 1 (φ + q)} : Set Point) := by
  have s1 : 0 < Real.sin q := Real.sin_pos_of_pos_of_lt_pi hq0 (by linarith)
  have s2 : 0 < Real.sin (2 * q) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have s3 : 0 < Real.sin (3 * q) := Real.sin_pos_of_pos_of_lt_pi (by linarith) hq1
  have h : 0 < orient 0 (polar 0 r (φ - 2 * q)) (polar 0 1 (φ + q)) := by
    rw [orient_center_polar, show φ + q - (φ - 2 * q) = 3 * q by ring]
    positivity
  rw [Suk.mem_triangle_iff_of_orient_pos _ _ _ _ h]
  refine ⟨?_, ?_, ?_⟩
  · rw [orient_center_polar, show φ - (φ - 2 * q) = 2 * q by ring]
    positivity
  · rw [orient_polar, show φ + q - (φ - 2 * q) = 3 * q by ring, show φ - (φ + q) = -q by ring,
      show φ - 2 * q - φ = -(2 * q) by ring, Real.sin_neg, Real.sin_neg]
    nlinarith
  · rw [← orient_cycle, orient_center_polar, show φ + q - φ = q by ring]
    positivity

theorem tri_right {q r s : ℝ} (hq0 : 0 < q) (hq1 : 3 * q < Real.pi) (hr : 0 < r) (hs : 0 ≤ s)
    (hF : s * (Real.sin q + r * Real.sin (2 * q)) ≤ r * Real.sin (3 * q)) (φ : ℝ) :
    polar 0 s φ ∈ convexHull ℝ ({0, polar 0 1 (φ - q), polar 0 r (φ + 2 * q)} : Set Point) := by
  have s1 : 0 < Real.sin q := Real.sin_pos_of_pos_of_lt_pi hq0 (by linarith)
  have s2 : 0 < Real.sin (2 * q) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have s3 : 0 < Real.sin (3 * q) := Real.sin_pos_of_pos_of_lt_pi (by linarith) hq1
  have h : 0 < orient 0 (polar 0 1 (φ - q)) (polar 0 r (φ + 2 * q)) := by
    rw [orient_center_polar, show φ + 2 * q - (φ - q) = 3 * q by ring]
    positivity
  rw [Suk.mem_triangle_iff_of_orient_pos _ _ _ _ h]
  refine ⟨?_, ?_, ?_⟩
  · rw [orient_center_polar, show φ - (φ - q) = q by ring]
    positivity
  · rw [orient_polar, show φ + 2 * q - (φ - q) = 3 * q by ring,
      show φ - (φ + 2 * q) = -(2 * q) by ring, show φ - q - φ = -q by ring, Real.sin_neg,
      Real.sin_neg]
    nlinarith
  · rw [← orient_cycle, orient_center_polar, show φ + 2 * q - φ = 2 * q by ring]
    positivity

/-! ## A functional that separates a point from an orbit -/

theorem convex_functional (u v m : ℝ) : Convex ℝ {p : Point | p 0 * u + p 1 * v ≤ m} := by
  intro p hp p' hp' a b ha hb hab
  simp only [Set.mem_setOf_eq, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hp hp' ⊢
  have h1 := mul_le_mul_of_nonneg_left hp ha
  have h2 := mul_le_mul_of_nonneg_left hp' hb
  have h3 : a * m + b * m = m := by rw [← add_mul, hab, one_mul]
  nlinarith

theorem functional_polar (ρ θ φ : ℝ) :
    polar 0 ρ θ 0 * Real.cos φ + polar 0 ρ θ 1 * Real.sin φ = ρ * Real.cos (θ - φ) := by
  simp only [polar, Matrix.cons_val_zero, Matrix.cons_val_one, Pi.zero_apply, Real.cos_sub]
  ring

theorem not_subset_of_functional {U V : Finset Point} (φ m : ℝ) {p : Point} (hp : p ∈ U)
    (h1 : m < p 0 * Real.cos φ + p 1 * Real.sin φ)
    (h2 : ∀ v ∈ V, v 0 * Real.cos φ + v 1 * Real.sin φ ≤ m) :
    ¬ (U : Set Point) ⊆ convexHull ℝ (V : Set Point) := by
  intro hsub
  have := convexHull_min (t := {p : Point | p 0 * Real.cos φ + p 1 * Real.sin φ ≤ m})
    (fun v hv => h2 v (Finset.mem_coe.1 hv)) (convex_functional _ _ m) (hsub (Finset.mem_coe.2 hp))
  exact absurd this (not_le.2 h1)

theorem cos_le_of_far {k : ℕ} (hk : 2 ≤ k) {x : ℝ} (h1 : 2 * qa k ≤ x)
    (h2 : x ≤ 2 * Real.pi - 2 * qa k) : Real.cos x ≤ Real.cos (2 * qa k) := by
  have hq := qa_pos hk
  have hπ := Real.pi_pos
  rcases le_total x Real.pi with h | h
  · exact Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) h h1
  · rw [← Real.cos_two_pi_sub x]
    exact Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) (by linarith) (by linarith)

/-! ## Generic radii -/

/-- The determinant of three points on rays `a, b, c` with radii `u, v, w`. -/
noncomputable def dt (k : ℕ) (u v w : ℝ) (a b c : ℕ) : ℝ :=
  u * v * Real.sin (b * qa k - a * qa k) + v * w * Real.sin (c * qa k - b * qa k) +
    w * u * Real.sin (a * qa k - c * qa k)

theorem orient_ray (k : ℕ) (u v w : ℝ) (a b c : ℕ) :
    orient (ray k u a) (ray k v b) (ray k w c) = dt k u v w a b c := orient_polar _ _ _ _ _ _ _

theorem dt_cyc (k : ℕ) (u v w : ℝ) (a b c : ℕ) : dt k u v w a b c = dt k v w u b c a := by
  unfold dt
  ring

theorem sin_eq_zero_cases {k : ℕ} (hk : 2 ≤ k) {a b : ℕ} (ha : a < 4 * k) (hb : b < 4 * k)
    (hab : a ≠ b) (h : Real.sin (b * qa k - a * qa k) = 0) : b = a + 2 * k ∨ a = b + 2 * k := by
  obtain ⟨t, ht⟩ := Real.sin_eq_zero_iff.1 h
  have hq := qa_pos hk
  rw [← two_k_qa hk] at ht
  have h1 : ((t : ℝ) * (2 * k) - (b - a)) * qa k = 0 := by linear_combination ht
  have h2 : (t : ℝ) * (2 * k) - (b - a) = 0 := (mul_eq_zero.1 h1).resolve_right hq.ne'
  have h3 : (t : ℝ) * (2 * k) = b - a := by linarith
  have h4 : t * (2 * (k : ℤ)) = (b : ℤ) - a := by exact_mod_cast h3
  have hk' : (2 : ℤ) ≤ k := by exact_mod_cast hk
  have ha' : (a : ℤ) < 4 * k := by exact_mod_cast ha
  have hb' : (b : ℤ) < 4 * k := by exact_mod_cast hb
  have ha0 : (0 : ℤ) ≤ a := Int.natCast_nonneg a
  have hb0 : (0 : ℤ) ≤ b := Int.natCast_nonneg b
  have t1 : t < 2 := by
    by_contra hcon
    rw [not_lt] at hcon
    nlinarith
  have t2 : -2 < t := by
    by_contra hcon
    rw [not_lt] at hcon
    nlinarith
  have t3 : t = -1 ∨ t = 0 ∨ t = 1 := by omega
  rcases t3 with rfl | rfl | rfl
  · right; omega
  · exfalso; apply hab; omega
  · left; omega

/-- If rays `b` and `c` are opposite, then `sin (a - c) = sin (b - a) ≠ 0` for any third ray `a`. -/
theorem sin_opposite {k : ℕ} (hk : 2 ≤ k) {a b c : ℕ} (ha : a < 4 * k) (hb : b < 4 * k)
    (hc : c < 4 * k) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (h : Real.sin (c * qa k - b * qa k) = 0) :
    Real.sin (a * qa k - c * qa k) = Real.sin (b * qa k - a * qa k) ∧
      Real.sin (b * qa k - a * qa k) ≠ 0 := by
  have hπ := two_k_qa hk
  have hcases := sin_eq_zero_cases hk hb hc hbc h
  constructor
  · rcases hcases with hh | hh
    · have e : (a : ℝ) * qa k - c * qa k = -(b * qa k - a * qa k) - Real.pi := by
        rw [hh, ← hπ]
        push_cast
        ring
      rw [e, Real.sin_sub_pi, Real.sin_neg, neg_neg]
    · have e : (a : ℝ) * qa k - c * qa k = -(b * qa k - a * qa k) + Real.pi := by
        rw [hh, ← hπ]
        push_cast
        ring
      rw [e, Real.sin_add_pi, Real.sin_neg, neg_neg]
  · intro h0
    rcases sin_eq_zero_cases hk ha hb hab h0 with h1 | h1 <;> rcases hcases with h2 | h2 <;> omega

/-- `sin 2u + sin 2v - sin (2u + 2v) = 4 sin u sin v sin (u + v)`. -/
theorem sin_triple (u v : ℝ) :
    Real.sin (2 * u) + Real.sin (2 * v) - Real.sin (2 * (u + v)) =
      4 * Real.sin u * Real.sin v * Real.sin (u + v) := by
  rw [Real.sin_two_mul, Real.sin_two_mul, Real.sin_two_mul, Real.sin_add, Real.cos_add]
  linear_combination (-2 * Real.sin u * Real.cos u) * Real.sin_sq_add_cos_sq v +
    (-2 * Real.sin v * Real.cos v) * Real.sin_sq_add_cos_sq u

theorem sin_half_ne_zero {k : ℕ} (hk : 2 ≤ k) {a b : ℕ} (ha : a < 4 * k) (hb : b < 4 * k)
    (hab : a ≠ b) : Real.sin ((b * qa k - a * qa k) / 2) ≠ 0 := by
  have hq := qa_pos hk
  have hπ := two_k_qa hk
  have key : ∀ x y : ℕ, x < y → y < 4 * k → 0 < Real.sin ((y * qa k - x * qa k) / 2) := by
    intro x y hxy hy
    have a1 : (x : ℝ) + 1 ≤ y := by exact_mod_cast hxy
    have a2 : (y : ℝ) + 1 ≤ 4 * k := by exact_mod_cast hy
    have a3 : (0 : ℝ) ≤ x := Nat.cast_nonneg x
    have m1 := mul_le_mul_of_nonneg_right a1 hq.le
    have m2 := mul_le_mul_of_nonneg_right a2 hq.le
    have m3 := mul_nonneg a3 hq.le
    refine Real.sin_pos_of_pos_of_lt_pi ?_ ?_ <;> linarith
  rcases lt_or_gt_of_ne hab with h | h
  · exact (key a b h hb).ne'
  · have := key b a h ha
    have e : ((b : ℝ) * qa k - a * qa k) / 2 = -((a * qa k - b * qa k) / 2) := by ring
    rw [e, Real.sin_neg]
    exact (neg_lt_zero.2 this).ne

/-- Three different rays meet a circle in three points that are not collinear. -/
theorem dt_circle {k : ℕ} (hk : 2 ≤ k) {t : ℝ} (ht : 0 < t) {a b c : ℕ} (ha : a < 4 * k)
    (hb : b < 4 * k) (hc : c < 4 * k) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    dt k t t t a b c ≠ 0 := by
  have e1 := sin_half_ne_zero hk ha hb hab
  have e2 := sin_half_ne_zero hk hb hc hbc
  have e3 := sin_half_ne_zero hk ha hc hac
  have hid := sin_triple (((b : ℝ) * qa k - a * qa k) / 2) ((c * qa k - b * qa k) / 2)
  have s1 : 2 * (((b : ℝ) * qa k - a * qa k) / 2) = b * qa k - a * qa k := by ring
  have s2 : 2 * (((c : ℝ) * qa k - b * qa k) / 2) = c * qa k - b * qa k := by ring
  have s3 : ((b : ℝ) * qa k - a * qa k) / 2 + (c * qa k - b * qa k) / 2 =
      (c * qa k - a * qa k) / 2 := by ring
  have s4 : 2 * (((c : ℝ) * qa k - a * qa k) / 2) = -(a * qa k - c * qa k) := by ring
  rw [s1, s2, s3, s4, Real.sin_neg] at hid
  have hdt : dt k t t t a b c = t * t * (4 * Real.sin ((b * qa k - a * qa k) / 2) *
      Real.sin ((c * qa k - b * qa k) / 2) * Real.sin ((c * qa k - a * qa k) / 2)) := by
    rw [← hid]
    unfold dt
    ring
  rw [hdt]
  exact mul_ne_zero (mul_ne_zero ht.ne' ht.ne')
    (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) e1) e2) e3)

/-- All but finitely many radii avoid collinear triples with one or two points of the new radius. -/
theorem exists_generic {k : ℕ} (hk : 2 ≤ k) (ρ : ℕ → ℝ) (hρ : ∀ n, 0 < ρ n) {lo hi : ℝ}
    (hlo : 0 ≤ lo) (hlt : lo < hi) :
    ∃ t, lo < t ∧ t < hi ∧ ∀ a b c, a < 4 * k → b < 4 * k → c < 4 * k → a ≠ b → a ≠ c → b ≠ c →
      dt k (ρ a) (ρ b) t a b c ≠ 0 ∧ dt k (ρ a) t t a b c ≠ 0 := by
  classical
  set N : Finset ((ℕ × ℕ) × ℕ) :=
    (Finset.range (4 * k) ×ˢ Finset.range (4 * k)) ×ˢ Finset.range (4 * k) with hN
  set S : ℕ → ℕ → ℝ := fun a b => Real.sin (b * qa k - a * qa k) with hS
  set f₁ : (ℕ × ℕ) × ℕ → ℝ := fun p => -(ρ p.1.1 * ρ p.1.2 * S p.1.1 p.1.2) /
    (ρ p.1.2 * S p.1.2 p.2 + ρ p.1.1 * S p.2 p.1.1) with hf₁
  set f₂ : (ℕ × ℕ) × ℕ → ℝ := fun p => -(ρ p.1.1 * (S p.1.1 p.1.2 + S p.2 p.1.1)) /
    S p.1.2 p.2 with hf₂
  obtain ⟨t, ht, htB⟩ := (Set.Ioo_infinite hlt).exists_notMem_finset (N.image f₁ ∪ N.image f₂)
  have ht0 : 0 < t := lt_of_le_of_lt hlo ht.1
  refine ⟨t, ht.1, ht.2, ?_⟩
  intro a b c ha hb hc hab hac hbc
  have hmem : ((a, b), c) ∈ N := by
    rw [hN, Finset.mem_product, Finset.mem_product]
    exact ⟨⟨Finset.mem_range.2 ha, Finset.mem_range.2 hb⟩, Finset.mem_range.2 hc⟩
  have hB1 : t ≠ f₁ ((a, b), c) := fun h => htB (Finset.mem_union_left _
    (Finset.mem_image.2 ⟨_, hmem, h.symm⟩))
  have hB2 : t ≠ f₂ ((a, b), c) := fun h => htB (Finset.mem_union_right _
    (Finset.mem_image.2 ⟨_, hmem, h.symm⟩))
  constructor
  · intro h0
    have h1 : ρ a * ρ b * S a b + t * (ρ b * S b c + ρ a * S c a) = 0 := by
      rw [← h0]
      simp only [dt, hS]
      ring
    by_cases hβ : ρ b * S b c + ρ a * S c a = 0
    · rw [hβ, mul_zero, add_zero] at h1
      have h2 : S a b = 0 :=
        (mul_eq_zero.1 h1).resolve_left (mul_ne_zero (hρ a).ne' (hρ b).ne')
      obtain ⟨h3, h4⟩ := sin_opposite hk hc ha hb (Ne.symm hac) (Ne.symm hbc) hab h2
      have h3' : S b c = S c a := h3
      have h4' : S c a ≠ 0 := h4
      rw [h3', ← add_mul] at hβ
      rcases mul_eq_zero.1 hβ with h5 | h5
      · linarith [hρ a, hρ b]
      · exact h4' h5
    · apply hB1
      simp only [hf₁]
      rw [eq_div_iff hβ]
      linarith
  · intro h0
    have h1 : t * (ρ a * (S a b + S c a) + t * S b c) = 0 := by
      rw [← h0]
      simp only [dt, hS]
      ring
    have h2 : ρ a * (S a b + S c a) + t * S b c = 0 := (mul_eq_zero.1 h1).resolve_left ht0.ne'
    by_cases hβ : S b c = 0
    · obtain ⟨h3, h4⟩ := sin_opposite hk ha hb hc hab hac hbc hβ
      have h3' : S c a = S a b := h3
      have h4' : S a b ≠ 0 := h4
      rw [hβ, mul_zero, add_zero, h3'] at h2
      rcases mul_eq_zero.1 h2 with h5 | h5
      · exact (hρ a).ne' h5
      · exact h4' (by linarith)
    · apply hB2
      simp only [hf₂]
      rw [eq_div_iff hβ]
      linarith

/-- Adding a class of rays with a generic radius keeps all triples nondegenerate. -/
theorem gp_step {k : ℕ} (hk : 2 ≤ k) {ρ : ℕ → ℝ} {t : ℝ} {F C : ℕ → Prop} [DecidablePred C]
    (ht : 0 < t)
    (h0 : ∀ a b c, a < 4 * k → b < 4 * k → c < 4 * k → a ≠ b → a ≠ c → b ≠ c → F a → F b → F c →
      dt k (ρ a) (ρ b) (ρ c) a b c ≠ 0)
    (hg : ∀ a b c, a < 4 * k → b < 4 * k → c < 4 * k → a ≠ b → a ≠ c → b ≠ c →
      dt k (ρ a) (ρ b) t a b c ≠ 0 ∧ dt k (ρ a) t t a b c ≠ 0) :
    ∀ a b c, a < 4 * k → b < 4 * k → c < 4 * k → a ≠ b → a ≠ c → b ≠ c →
      (F a ∨ C a) → (F b ∨ C b) → (F c ∨ C c) →
      dt k (if C a then t else ρ a) (if C b then t else ρ b) (if C c then t else ρ c) a b c ≠ 0 := by
  intro a b c ha hb hc hab hac hbc oa ob oc
  by_cases ca : C a <;> by_cases cb : C b <;> by_cases cc : C c <;>
    simp only [ca, cb, cc, if_true, if_false]
  · exact dt_circle hk ht ha hb hc hab hac hbc
  · rw [dt_cyc, dt_cyc]
    exact (hg c a b hc ha hb (Ne.symm hac) (Ne.symm hbc) hab).2
  · rw [dt_cyc]
    exact (hg b c a hb hc ha hbc (Ne.symm hab) (Ne.symm hac)).2
  · rw [dt_cyc]
    exact (hg b c a hb hc ha hbc (Ne.symm hab) (Ne.symm hac)).1
  · exact (hg a b c ha hb hc hab hac hbc).2
  · rw [dt_cyc, dt_cyc]
    exact (hg c a b hc ha hb (Ne.symm hac) (Ne.symm hbc) hab).1
  · exact (hg a b c ha hb hc hab hac hbc).1
  · exact h0 a b c ha hb hc hab hac hbc (oa.resolve_right ca) (ob.resolve_right cb)
      (oc.resolve_right cc)

/-! ## The cyclic count -/

set_option maxRecDepth 10000 in
theorem local_ineq : ∀ a' x' b' y' a x b y : Bool,
    (a' && x' && b') = false → (a && x && b) = false → (b' && y' && a) = false →
    (x' && y' && a) = false → (b' && y' && x) = false →
    2 * (a.toNat + x.toNat + b.toNat + y.toNat) +
        y'.toNat * (b'.toNat + a'.toNat * x'.toNat + b'.toNat * x'.toNat) ≤
      5 + y.toNat * (b.toNat + a.toNat * x.toNat + b.toNat * x.toNat) := by
  decide

theorem sum_blocks (f : ℕ → ℕ) (k : ℕ) : ∑ n ∈ Finset.range (4 * k), f n =
    ∑ i ∈ Finset.range k, (f (4 * i) + f (4 * i + 1) + f (4 * i + 2) + f (4 * i + 3)) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, ← ih, show 4 * (k + 1) = 4 * k + 1 + 1 + 1 + 1 by ring,
      Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ]
    ring

theorem sum_shift (f : ℕ → ℕ) (k : ℕ) (h : f k = f 0) :
    ∑ i ∈ Finset.range k, f (i + 1) = ∑ i ∈ Finset.range k, f i := by
  have h1 := Finset.sum_range_succ f k
  have h2 := Finset.sum_range_succ' f k
  omega

/-- The counting argument: a cyclic `0/1` sequence of length `4k` without the four forbidden patterns
has at most `5k/2` ones. -/
theorem cyc_count {k : ℕ} (e : ℕ → Bool) (per : ∀ n, e (n + 4 * k) = e n)
    (f1 : ∀ i, (e (4 * i) && e (4 * i + 1) && e (4 * i + 2)) = false)
    (f2 : ∀ i, (e (4 * i + 2) && e (4 * i + 3) && e (4 * i + 4)) = false)
    (f3 : ∀ i, (e (4 * i + 1) && e (4 * i + 3) && e (4 * i + 4)) = false)
    (f4 : ∀ i, (e (4 * i + 2) && e (4 * i + 3) && e (4 * i + 5)) = false) :
    2 * ∑ n ∈ Finset.range (4 * k), (e n).toNat ≤ 5 * k := by
  set w : ℕ → ℕ := fun i => (e (4 * i)).toNat + (e (4 * i + 1)).toNat + (e (4 * i + 2)).toNat +
    (e (4 * i + 3)).toNat with hw
  set p : ℕ → ℕ := fun i => (e (4 * i + 3)).toNat * ((e (4 * i + 2)).toNat +
    (e (4 * i)).toNat * (e (4 * i + 1)).toNat +
    (e (4 * i + 2)).toNat * (e (4 * i + 1)).toNat) with hp
  have hwper : w k = w 0 := by
    have h0 := per 0
    have h1 := per 1
    have h2 := per 2
    have h3 := per 3
    rw [Nat.add_comm] at h0 h1 h2 h3
    simp only [hw, Nat.mul_zero, Nat.zero_add, h1, h2, h3]
    rw [show 4 * k = 4 * k + 0 by ring, h0]
  have hpper : p k = p 0 := by
    have h0 := per 0
    have h1 := per 1
    have h2 := per 2
    have h3 := per 3
    rw [Nat.add_comm] at h0 h1 h2 h3
    simp only [hp, Nat.mul_zero, Nat.zero_add, h1, h2, h3]
    rw [show 4 * k = 4 * k + 0 by ring, h0]
  have hloc : ∀ i ∈ Finset.range k, 2 * w (i + 1) + p i ≤ 5 + p (i + 1) := by
    intro i _
    have f1' := f1 (i + 1)
    have e0 : 4 * (i + 1) = 4 * i + 4 := by ring
    simp only [hw, hp]
    rw [e0] at f1' ⊢
    exact local_ineq _ _ _ _ _ _ _ _ (f1 i) f1' (f2 i) (f3 i) (f4 i)
  have hsum := Finset.sum_le_sum hloc
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, sum_shift w k hwper,
    sum_shift p k hpper, Finset.sum_const, Finset.card_range, smul_eq_mul] at hsum
  have hb := sum_blocks (fun n => (e n).toNat) k
  have hb' : ∑ n ∈ Finset.range (4 * k), (e n).toNat = ∑ i ∈ Finset.range k, w i := hb
  rw [hb']
  omega

/-! ## The configuration -/

/-- The radius of the point on ray `n`: the orbits `A, X, B, Y` occupy the rays `0, 1, 2, 3` modulo
`4`. -/
noncomputable def rad (r s : ℝ) (n : ℕ) : ℝ := if n % 4 = 3 then s else if n % 4 = 1 then r else 1

/-- The point on ray `n`. -/
noncomputable def pt (k : ℕ) (r s : ℝ) (n : ℕ) : Point := ray k (rad r s n) n

theorem rad_pos {r s : ℝ} (hr : 0 < r) (hs : 0 < s) (n : ℕ) : 0 < rad r s n := by
  unfold rad
  split_ifs
  · exact hs
  · exact hr
  · exact one_pos

theorem rad_zero (r s : ℝ) (j : ℕ) : rad r s (4 * j) = 1 := by
  have h1 : 4 * j % 4 = 0 := by omega
  simp [rad, h1]

theorem rad_one (r s : ℝ) (j : ℕ) : rad r s (4 * j + 1) = r := by
  have h1 : (4 * j + 1) % 4 = 1 := by omega
  simp [rad, h1]

theorem rad_two (r s : ℝ) (j : ℕ) : rad r s (4 * j + 2) = 1 := by
  have h1 : (4 * j + 2) % 4 = 2 := by omega
  simp [rad, h1]

theorem rad_three (r s : ℝ) (j : ℕ) : rad r s (4 * j + 3) = s := by
  have h1 : (4 * j + 3) % 4 = 3 := by omega
  simp [rad, h1]

theorem pt_add_period {k : ℕ} (hk : 2 ≤ k) (r s : ℝ) (n : ℕ) : pt k r s (n + 4 * k) = pt k r s n := by
  unfold pt
  rw [ray_add_period hk]
  have : rad r s (n + 4 * k) = rad r s n := by
    have h : (n + 4 * k) % 4 = n % 4 := by omega
    simp [rad, h]
  rw [this]

/-- The four orbits. -/
noncomputable def orbT (k : ℕ) (ρ : ℝ) (t : ℕ) : Finset Point := orb 0 k ρ ((t : ℝ) * qa k)

/-- The point set with `4k` points. -/
noncomputable def config (k : ℕ) (r s : ℝ) : Finset Point :=
  orbT k 1 0 ∪ orbT k 1 2 ∪ orbT k r 1 ∪ orbT k s 3

theorem mem_config {k : ℕ} (hk : 2 ≤ k) {r s : ℝ} {p : Point} :
    p ∈ config k r s ↔ ∃ n, n < 4 * k ∧ p = pt k r s n := by
  unfold config orbT
  simp only [Finset.mem_union, mem_orb_ray hk]
  constructor
  · rintro (((⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩) | ⟨j, hj, rfl⟩) | ⟨j, hj, rfl⟩)
    · exact ⟨4 * j + 0, by omega, by rw [pt, Nat.add_zero, rad_zero]⟩
    · exact ⟨4 * j + 2, by omega, by rw [pt, rad_two]⟩
    · exact ⟨4 * j + 1, by omega, by rw [pt, rad_one]⟩
    · exact ⟨4 * j + 3, by omega, by rw [pt, rad_three]⟩
  · rintro ⟨n, hn, rfl⟩
    obtain ⟨j, t, ht, rfl⟩ : ∃ j t, t < 4 ∧ n = 4 * j + t := ⟨n / 4, n % 4, by omega, by omega⟩
    have hj : j < k := by omega
    interval_cases t
    · exact Or.inl (Or.inl (Or.inl ⟨j, hj, by rw [pt, Nat.add_zero, rad_zero]⟩))
    · exact Or.inl (Or.inr ⟨j, hj, by rw [pt, rad_one]⟩)
    · exact Or.inl (Or.inl (Or.inr ⟨j, hj, by rw [pt, rad_two]⟩))
    · exact Or.inr ⟨j, hj, by rw [pt, rad_three]⟩

theorem pt_inj {k : ℕ} (hk : 2 ≤ k) {r s : ℝ} (hr : 0 < r) (hs : 0 < s) {n m : ℕ}
    (hn : n < 4 * k) (hm : m < 4 * k) (h : pt k r s n = pt k r s m) : n = m := by
  rcases lt_trichotomy n m with hlt | heq | hlt
  · exact absurd h (ray_ne hk (rad_pos hr hs n) (rad_pos hr hs m) hlt (by omega))
  · exact heq
  · exact absurd h.symm (ray_ne hk (rad_pos hr hs m) (rad_pos hr hs n) hlt (by omega))

/-- The conditions on the two radii. -/
structure Good (k : ℕ) (r s : ℝ) : Prop where
  r0 : 0 < r
  s0 : 0 < s
  rC : r ≤ Real.cos (qa k)
  sC : s ≤ Real.cos (qa k)
  cr : Real.cos (2 * qa k) < r * Real.cos (qa k)
  rs : r * Real.cos (2 * qa k) < s
  F : s * (Real.sin (qa k) + r * Real.sin (2 * qa k)) ≤ r * Real.sin (3 * qa k)
  r1 : r < 1
  c1 : Real.cos (2 * qa k) < 1

theorem exists_good {k : ℕ} (hk : 2 ≤ k) : ∃ r s, Good k r s ∧ GeneralPosition (config k r s) := by
  have hq := qa_pos hk
  have hq4 := qa_le hk
  have hπ := Real.pi_pos
  set q := qa k with hqdef
  have s1 : 0 < Real.sin q := Real.sin_pos_of_pos_of_lt_pi hq (by linarith)
  have s2 : 0 < Real.sin (2 * q) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have s3 : 0 < Real.sin (3 * q) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have C0 : 0 < Real.cos q := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have c0 : 0 ≤ Real.cos (2 * q) :=
    Real.cos_nonneg_of_mem_Icc ⟨by linarith, by linarith⟩
  have hsq := Real.sin_sq_add_cos_sq q
  have hC1 : Real.cos q < 1 := by
    have := Real.cos_lt_cos_of_nonneg_of_le_pi (le_refl 0) (by linarith : q ≤ Real.pi) hq
    rwa [Real.cos_zero] at this
  have hCC : Real.cos q ^ 2 < 1 := by nlinarith
  have hc2 : Real.cos (2 * q) = 2 * Real.cos q ^ 2 - 1 := Real.cos_two_mul q
  have hcC : Real.cos (2 * q) < Real.cos q ^ 2 := by linarith
  have hc1 : Real.cos (2 * q) < 1 := by linarith
  have hlt : Real.cos (2 * q) / Real.cos q < Real.cos q := by
    rw [div_lt_iff₀ C0]
    nlinarith
  obtain ⟨r, hr1, hr2, hrg⟩ := exists_generic hk (fun _ => 1) (fun _ => one_pos)
    (div_nonneg c0 C0.le) hlt
  have r0 : 0 < r := lt_of_le_of_lt (div_nonneg c0 C0.le) hr1
  have hcr : Real.cos (2 * q) < r * Real.cos q := (div_lt_iff₀ C0).1 hr1
  have hden : 0 < Real.sin q + r * Real.sin (2 * q) := by positivity
  have hsin3 : Real.sin (3 * q) = Real.sin (2 * q) * Real.cos q + Real.cos (2 * q) * Real.sin q := by
    rw [← Real.sin_add]
    congr 1
    ring
  have hrc : r * Real.cos (2 * q) < Real.cos q := by
    have := mul_le_mul_of_nonneg_left hc1.le r0.le
    linarith
  have hlt2 : r * Real.cos (2 * q) <
      min (r * Real.sin (3 * q) / (Real.sin q + r * Real.sin (2 * q))) (Real.cos q) := by
    refine lt_min ?_ hrc
    rw [lt_div_iff₀ hden, hsin3]
    have h1 : 0 < r * Real.sin (2 * q) * (Real.cos q - r * Real.cos (2 * q)) :=
      mul_pos (mul_pos r0 s2) (sub_pos.2 hrc)
    nlinarith
  set ρ₁ : ℕ → ℝ := fun n => if n % 4 = 1 then r else 1 with hρ₁
  have hρ₁pos : ∀ n, 0 < ρ₁ n := by
    intro n
    simp only [hρ₁]
    split_ifs
    · exact r0
    · exact one_pos
  obtain ⟨s, hs1, hs2, hsg⟩ := exists_generic hk ρ₁ hρ₁pos (mul_nonneg r0.le c0) hlt2
  have s0 : 0 < s := lt_of_le_of_lt (mul_nonneg r0.le c0) hs1
  have hsF : s < r * Real.sin (3 * q) / (Real.sin q + r * Real.sin (2 * q)) :=
    lt_of_lt_of_le hs2 (min_le_left _ _)
  have hsC : s < Real.cos q := lt_of_lt_of_le hs2 (min_le_right _ _)
  refine ⟨r, s, ⟨r0, s0, hr2.le, hsC.le, hcr, hs1, ((lt_div_iff₀ hden).1 hsF).le, by linarith, hc1⟩,
    ?_⟩
  -- general position
  have g1 := gp_step hk (ρ := fun _ => (1 : ℝ)) (t := r) (F := fun n => n % 2 = 0)
    (C := fun n => n % 4 = 1) r0
    (fun a b c ha hb hc hab hac hbc _ _ _ => dt_circle hk one_pos ha hb hc hab hac hbc) hrg
  have g2 := gp_step hk (ρ := ρ₁) (t := s) (F := fun n => n % 2 = 0 ∨ n % 4 = 1)
    (C := fun n => n % 4 = 3) s0
    (fun a b c ha hb hc hab hac hbc oa ob oc => g1 a b c ha hb hc hab hac hbc oa ob oc) hsg
  rw [generalPosition_iff_orient_ne_zero]
  intro p hp p' hp' p'' hp'' h1 h2 h3
  obtain ⟨a, ha, rfl⟩ := (mem_config hk).1 hp
  obtain ⟨b, hb, rfl⟩ := (mem_config hk).1 hp'
  obtain ⟨c, hc, rfl⟩ := (mem_config hk).1 hp''
  have all : ∀ n : ℕ, (n % 2 = 0 ∨ n % 4 = 1) ∨ n % 4 = 3 := by
    intro n
    omega
  have := g2 a b c ha hb hc (fun h => h1 (by rw [h])) (fun h => h2 (by rw [h]))
    (fun h => h3 (by rw [h])) (all a) (all b) (all c)
  unfold pt
  rw [orient_ray]
  exact this

/-- The structural facts about the four orbits. -/
theorem config_facts {k : ℕ} (hk : 2 ≤ k) {r s : ℝ} (h : Good k r s) :
    (¬ (orbT k 1 0 : Set Point) ⊆ convexHull ℝ (orbT k 1 2 : Set Point)) ∧
    (¬ (orbT k 1 2 : Set Point) ⊆ convexHull ℝ (orbT k 1 0 : Set Point)) ∧
    (¬ (orbT k 1 0 : Set Point) ⊆ convexHull ℝ (orbT k r 1 : Set Point)) ∧
    (¬ (orbT k r 1 : Set Point) ⊆ convexHull ℝ (orbT k 1 0 : Set Point)) ∧
    (¬ (orbT k 1 2 : Set Point) ⊆ convexHull ℝ (orbT k r 1 : Set Point)) ∧
    (¬ (orbT k r 1 : Set Point) ⊆ convexHull ℝ (orbT k 1 2 : Set Point)) ∧
    ((orbT k r 1 : Set Point) ⊆
      convexHull ℝ ((orbT k 1 0 : Set Point) ∪ (orbT k 1 2 : Set Point))) ∧
    ((orbT k s 3 : Set Point) ⊆
      convexHull ℝ ((orbT k 1 0 : Set Point) ∪ (orbT k r 1 : Set Point))) ∧
    ((orbT k s 3 : Set Point) ⊆
      convexHull ℝ ((orbT k 1 2 : Set Point) ∪ (orbT k r 1 : Set Point))) ∧
    (¬ (orbT k s 3 : Set Point) ⊆ convexHull ℝ (orbT k r 1 : Set Point)) := by
  have hk0 : 0 < k := by omega
  have hq := qa_pos hk
  have hq4 := qa_le hk
  have hπ := Real.pi_pos
  have h2k := two_k_qa hk
  have hr0 := h.r0
  have mem0 : ∀ (ρ : ℝ) (t : ℕ), ray k ρ t ∈ orbT k ρ t := by
    intro ρ t
    have := ray_mem_orb hk ρ t 0
    simpa [orbT] using this
  -- bounds for the functionals
  have bound : ∀ (j : ℕ), j < k → ∀ m : ℝ, 2 ≤ m → m ≤ 4 * k - 2 →
      Real.cos (m * qa k) ≤ Real.cos (2 * qa k) := by
    intro j _ m hm1 hm2
    have m1 := mul_le_mul_of_nonneg_right hm1 hq.le
    have m2 := mul_le_mul_of_nonneg_right hm2 hq.le
    refine cos_le_of_far hk m1 ?_
    linarith
  have far : ∀ (j : ℕ), j < k → ∀ m : ℝ, (m = 4 * j + 2 ∨ m = 4 * j - 2) →
      Real.cos (m * qa k) ≤ Real.cos (2 * qa k) := by
    intro j hj m hm
    have hjR : (j : ℝ) + 1 ≤ k := by exact_mod_cast hj
    have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg j
    rcases hm with rfl | rfl
    · exact bound j hj _ (by linarith) (by linarith)
    · rcases Nat.eq_zero_or_pos j with rfl | hjp
      · have e : ((4 : ℝ) * ((0 : ℕ) : ℝ) - 2) * qa k = -(2 * qa k) := by
          push_cast
          ring
        rw [e, Real.cos_neg]
      · have hj1 : (1 : ℝ) ≤ j := by exact_mod_cast hjp
        exact bound j hj _ (by linarith) (by linarith)
  -- separation of two orbits: the point `ray ρ t` and the orbit `ray σ u`
  have sep : ∀ (ρ σ φ m : ℝ) (t u : ℕ),
      m < ρ * Real.cos (t * qa k - φ) →
      (∀ j, j < k → σ * Real.cos (((4 * j + u : ℕ) : ℝ) * qa k - φ) ≤ m) →
      ¬ (orbT k ρ t : Set Point) ⊆ convexHull ℝ (orbT k σ u : Set Point) := by
    intro ρ σ φ m t u h1 h2
    refine not_subset_of_functional φ m (mem0 ρ t) ?_ ?_
    · unfold ray
      rw [functional_polar]
      exact h1
    · intro v hv
      obtain ⟨j, hj, rfl⟩ := (mem_orb_ray hk).1 hv
      unfold ray
      rw [functional_polar]
      exact h2 j hj
  -- hulls
  have tri_hull : ∀ {U V : Finset Point} {a b p : Point}, (0 : Point) ∈ convexHull ℝ (U : Set Point) →
      a ∈ U ∪ V → b ∈ U ∪ V → p ∈ convexHull ℝ ({0, a, b} : Set Point) →
      p ∈ convexHull ℝ ((U : Set Point) ∪ (V : Set Point)) := by
    intro U V a b p h0 ha hb hp
    refine convexHull_min ?_ (convex_convexHull ℝ _) hp
    rintro w (rfl | rfl | rfl)
    · exact convexHull_mono Set.subset_union_left h0
    · exact subset_convexHull ℝ _ (by simpa using ha)
    · exact subset_convexHull ℝ _ (by simpa using hb)
  have centre : ∀ (ρ : ℝ) (t : ℕ), (0 : Point) ∈ convexHull ℝ (orbT k ρ t : Set Point) :=
    fun ρ t => center_mem_hull_orb hk 0 ρ _
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine sep 1 1 0 (Real.cos (2 * qa k)) 0 2 ?_ ?_
    · simpa using h.c1
    · intro j hj
      have := far j hj (4 * j + 2) (Or.inl rfl)
      rw [one_mul, sub_zero]
      push_cast
      exact this
  · refine sep 1 1 (2 * qa k) (Real.cos (2 * qa k)) 2 0 ?_ ?_
    · simpa using h.c1
    · intro j hj
      have := far j hj (4 * j - 2) (Or.inr rfl)
      rw [one_mul, show ((4 * j + 0 : ℕ) : ℝ) * qa k - 2 * qa k = (4 * (j : ℝ) - 2) * qa k by
        push_cast; ring]
      exact this
  · refine sep 1 r 0 r 0 1 ?_ ?_
    · simpa using h.r1
    · intro j _
      have := Real.cos_le_one (((4 * j + 1 : ℕ) : ℝ) * qa k - 0)
      nlinarith
  · refine sep r 1 (2 * qa k) (Real.cos (2 * qa k)) 1 0 ?_ ?_
    · rw [show ((1 : ℕ) : ℝ) * qa k - 2 * qa k = -(qa k) by push_cast; ring, Real.cos_neg]
      exact h.cr
    · intro j hj
      have := far j hj (4 * j - 2) (Or.inr rfl)
      rw [one_mul, show ((4 * j + 0 : ℕ) : ℝ) * qa k - 2 * qa k = (4 * (j : ℝ) - 2) * qa k by
        push_cast; ring]
      exact this
  · refine sep 1 r (2 * qa k) r 2 1 ?_ ?_
    · simpa using h.r1
    · intro j _
      have := Real.cos_le_one (((4 * j + 1 : ℕ) : ℝ) * qa k - 2 * qa k)
      nlinarith
  · refine sep r 1 0 (Real.cos (2 * qa k)) 1 2 ?_ ?_
    · rw [show ((1 : ℕ) : ℝ) * qa k - 0 = qa k by push_cast; ring]
      exact h.cr
    · intro j hj
      have := far j hj (4 * j + 2) (Or.inl rfl)
      rw [one_mul, sub_zero]
      push_cast
      exact this
  · intro p hp
    obtain ⟨j, hj, rfl⟩ := (mem_orb_ray hk).1 (Finset.mem_coe.1 hp)
    have ht := tri_sym hq (by linarith) h.r0.le h.rC (((4 * j + 1 : ℕ) : ℝ) * qa k)
    rw [show ((4 * j + 1 : ℕ) : ℝ) * qa k - qa k = ((4 * j + 0 : ℕ) : ℝ) * qa k by push_cast; ring,
      show ((4 * j + 1 : ℕ) : ℝ) * qa k + qa k = ((4 * j + 2 : ℕ) : ℝ) * qa k by push_cast; ring]
      at ht
    exact tri_hull (centre 1 0) (Finset.mem_union_left _ (ray_mem_orb hk 1 0 j))
      (Finset.mem_union_right _ (ray_mem_orb hk 1 2 j)) ht
  · intro p hp
    obtain ⟨j, hj, rfl⟩ := (mem_orb_ray hk).1 (Finset.mem_coe.1 hp)
    have ht := tri_left hq (by linarith) h.r0 h.s0.le h.F (((4 * j + 3 : ℕ) : ℝ) * qa k)
    rw [show ((4 * j + 3 : ℕ) : ℝ) * qa k - 2 * qa k = ((4 * j + 1 : ℕ) : ℝ) * qa k by
        push_cast; ring,
      show ((4 * j + 3 : ℕ) : ℝ) * qa k + qa k = ((4 * (j + 1) + 0 : ℕ) : ℝ) * qa k by
        push_cast; ring] at ht
    exact tri_hull (centre 1 0) (Finset.mem_union_right _ (ray_mem_orb hk r 1 j))
      (Finset.mem_union_left _ (ray_mem_orb hk 1 0 (j + 1))) ht
  · intro p hp
    obtain ⟨j, hj, rfl⟩ := (mem_orb_ray hk).1 (Finset.mem_coe.1 hp)
    have ht := tri_right hq (by linarith) h.r0 h.s0.le h.F (((4 * j + 3 : ℕ) : ℝ) * qa k)
    rw [show ((4 * j + 3 : ℕ) : ℝ) * qa k - qa k = ((4 * j + 2 : ℕ) : ℝ) * qa k by
        push_cast; ring,
      show ((4 * j + 3 : ℕ) : ℝ) * qa k + 2 * qa k = ((4 * (j + 1) + 1 : ℕ) : ℝ) * qa k by
        push_cast; ring] at ht
    exact tri_hull (centre 1 2) (Finset.mem_union_left _ (ray_mem_orb hk 1 2 j))
      (Finset.mem_union_right _ (ray_mem_orb hk r 1 (j + 1))) ht
  · refine sep s r (3 * qa k) (r * Real.cos (2 * qa k)) 3 1 ?_ ?_
    · simpa using h.rs
    · intro j hj
      have := far j hj (4 * j - 2) (Or.inr rfl)
      rw [show ((4 * j + 1 : ℕ) : ℝ) * qa k - 3 * qa k = (4 * (j : ℝ) - 2) * qa k by
        push_cast; ring]
      exact mul_le_mul_of_nonneg_left this h.r0.le

/-- Two opposite points have the centre in their hull. -/
theorem zero_mem_of_opposite {k : ℕ} (hk : 2 ≤ k) {ρ σ : ℝ} (hρ : 0 < ρ) (hσ : 0 < σ) {n : ℕ}
    {H : Set Point} (hH : Convex ℝ H) (h1 : ray k ρ n ∈ H) (h2 : ray k σ (n + 2 * k) ∈ H) :
    (0 : Point) ∈ H := by
  have hpos : 0 < ρ + σ := by linarith
  have hcomb := hH h1 h2 (by positivity : (0 : ℝ) ≤ σ / (ρ + σ)) (by positivity : 0 ≤ ρ / (ρ + σ))
    (by rw [← add_div, add_comm σ ρ, div_self hpos.ne'])
  have hang : ((n + 2 * k : ℕ) : ℝ) * qa k = n * qa k + Real.pi := by
    rw [← two_k_qa hk]
    push_cast
    ring
  have heq : (σ / (ρ + σ)) • ray k ρ n + (ρ / (ρ + σ)) • ray k σ (n + 2 * k) = 0 := by
    unfold ray
    rw [hang]
    funext i
    fin_cases i
    · simp only [polar, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.zero_eta, Matrix.cons_val_zero,
        Pi.zero_apply, Real.cos_add_pi]
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_zero_iff]
      left
      ring
    · simp only [polar, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.mk_one, Matrix.cons_val_one,
        Matrix.cons_val_zero, Pi.zero_apply, Real.sin_add_pi]
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_zero_iff]
      left
      ring
  rwa [heq] at hcomb

/-- **Upper bound.** Every subset of the configuration in convex position has at most `⌊5k/2⌋`
points. -/
theorem config_bound {k : ℕ} (hk : 2 ≤ k) {r s : ℝ} (h : Good k r s) {S : Finset Point}
    (hS : S ⊆ config k r s) (hconv : ConvexPosition S) : S.card ≤ 5 * k / 2 := by
  have hq := qa_pos hk
  have hq4 := qa_le hk
  have hπ := Real.pi_pos
  set e : ℕ → Bool := fun n => decide (pt k r s n ∈ S) with he
  have he' : ∀ n, e n = true ↔ pt k r s n ∈ S := fun n => by simp [he]
  set I : Finset ℕ := (Finset.range (4 * k)).filter fun n => pt k r s n ∈ S with hI
  have hSI : S = I.image (pt k r s) := by
    ext p
    rw [Finset.mem_image]
    constructor
    · intro hp
      obtain ⟨n, hn, rfl⟩ := (mem_config hk).1 (hS hp)
      exact ⟨n, Finset.mem_filter.2 ⟨Finset.mem_range.2 hn, hp⟩, rfl⟩
    · rintro ⟨n, hn, rfl⟩
      exact (Finset.mem_filter.1 hn).2
  have hinj : Set.InjOn (pt k r s) (I : Set ℕ) := by
    intro n hn m hm hnm
    have hn' := Finset.mem_range.1 (Finset.mem_filter.1 (Finset.mem_coe.1 hn)).1
    have hm' := Finset.mem_range.1 (Finset.mem_filter.1 (Finset.mem_coe.1 hm)).1
    exact pt_inj hk h.r0 h.s0 hn' hm' hnm
  have hcard : S.card = I.card := by
    conv_lhs => rw [hSI]
    exact Finset.card_image_of_injOn hinj
  by_cases hanti : ∃ n, pt k r s n ∈ S ∧ pt k r s (n + 2 * k) ∈ S
  · -- the centre lies in the hull of `S`
    obtain ⟨n, hn1, hn2⟩ := hanti
    set H := convexHull ℝ (S : Set Point) with hH
    have hHc : Convex ℝ H := convex_convexHull ℝ _
    have hSH : ∀ p ∈ S, p ∈ H := fun p hp => subset_convexHull ℝ _ (Finset.mem_coe.2 hp)
    have h0 : (0 : Point) ∈ H := zero_mem_of_opposite hk (rad_pos h.r0 h.s0 n)
      (rad_pos h.r0 h.s0 (n + 2 * k)) hHc (hSH _ hn1) (hSH _ hn2)
    have hext : ∀ p ∈ S, p ∈ H.extremePoints ℝ := by
      intro p hp
      apply extreme_of_mem_hullVerts
      exact mem_hullVerts.2 ⟨hp, (convexPosition_iff S).1 hconv p (Finset.mem_coe.2 hp)⟩
    -- no selected point lies in a triangle formed by the centre and two other selected points
    have forbid : ∀ a b c : ℕ, a < b → b < c → c < a + 4 * k →
        pt k r s b ∈ convexHull ℝ ({0, pt k r s a, pt k r s c} : Set Point) →
        (e a && e b && e c) = false := by
      intro a b c hab hbc hca htri
      rw [Bool.eq_false_iff]
      intro hall
      rw [Bool.and_eq_true, Bool.and_eq_true, he', he', he'] at hall
      obtain ⟨⟨ha, hb⟩, hc⟩ := hall
      refine not_mem_triangle_of_extreme hHc (hext _ hb) h0 (hSH _ ha) (hSH _ hc) ?_ ?_ ?_ htri
      · exact polar_ne_center (rad_pos h.r0 h.s0 b) _
      · exact (ray_ne hk (rad_pos h.r0 h.s0 a) (rad_pos h.r0 h.s0 b) hab (by omega)).symm
      · exact ray_ne hk (rad_pos h.r0 h.s0 b) (rad_pos h.r0 h.s0 c) hbc (by omega)
    have hk8 : 8 ≤ 4 * k := by omega
    have pA : ∀ i, pt k r s (4 * i) = ray k 1 (4 * i) := fun i => by rw [pt, rad_zero]
    have pX : ∀ i, pt k r s (4 * i + 1) = ray k r (4 * i + 1) := fun i => by rw [pt, rad_one]
    have pB : ∀ i, pt k r s (4 * i + 2) = ray k 1 (4 * i + 2) := fun i => by rw [pt, rad_two]
    have pY : ∀ i, pt k r s (4 * i + 3) = ray k s (4 * i + 3) := fun i => by rw [pt, rad_three]
    have pA' : ∀ i, pt k r s (4 * i + 4) = ray k 1 (4 * i + 4) := fun i => by
      rw [show 4 * i + 4 = 4 * (i + 1) by ring, pA]
    have pX' : ∀ i, pt k r s (4 * i + 5) = ray k r (4 * i + 5) := fun i => by
      rw [show 4 * i + 5 = 4 * (i + 1) + 1 by ring, pX]
    have f1 : ∀ i, (e (4 * i) && e (4 * i + 1) && e (4 * i + 2)) = false := by
      intro i
      refine forbid _ _ _ (by omega) (by omega) (by omega) ?_
      rw [pA, pX, pB]
      have ht := tri_sym hq (by linarith) h.r0.le h.rC (((4 * i + 1 : ℕ) : ℝ) * qa k)
      rw [show ((4 * i + 1 : ℕ) : ℝ) * qa k - qa k = ((4 * i : ℕ) : ℝ) * qa k by push_cast; ring,
        show ((4 * i + 1 : ℕ) : ℝ) * qa k + qa k = ((4 * i + 2 : ℕ) : ℝ) * qa k by
          push_cast; ring] at ht
      exact ht
    have f2 : ∀ i, (e (4 * i + 2) && e (4 * i + 3) && e (4 * i + 4)) = false := by
      intro i
      refine forbid _ _ _ (by omega) (by omega) (by omega) ?_
      rw [pB, pY, pA']
      have ht := tri_sym hq (by linarith) h.s0.le h.sC (((4 * i + 3 : ℕ) : ℝ) * qa k)
      rw [show ((4 * i + 3 : ℕ) : ℝ) * qa k - qa k = ((4 * i + 2 : ℕ) : ℝ) * qa k by
          push_cast; ring,
        show ((4 * i + 3 : ℕ) : ℝ) * qa k + qa k = ((4 * i + 4 : ℕ) : ℝ) * qa k by
          push_cast; ring] at ht
      exact ht
    have f3 : ∀ i, (e (4 * i + 1) && e (4 * i + 3) && e (4 * i + 4)) = false := by
      intro i
      refine forbid _ _ _ (by omega) (by omega) (by omega) ?_
      rw [pX, pY, pA']
      have ht := tri_left hq (by linarith) h.r0 h.s0.le h.F (((4 * i + 3 : ℕ) : ℝ) * qa k)
      rw [show ((4 * i + 3 : ℕ) : ℝ) * qa k - 2 * qa k = ((4 * i + 1 : ℕ) : ℝ) * qa k by
          push_cast; ring,
        show ((4 * i + 3 : ℕ) : ℝ) * qa k + qa k = ((4 * i + 4 : ℕ) : ℝ) * qa k by
          push_cast; ring] at ht
      exact ht
    have f4 : ∀ i, (e (4 * i + 2) && e (4 * i + 3) && e (4 * i + 5)) = false := by
      intro i
      refine forbid _ _ _ (by omega) (by omega) (by omega) ?_
      rw [pB, pY, pX']
      have ht := tri_right hq (by linarith) h.r0 h.s0.le h.F (((4 * i + 3 : ℕ) : ℝ) * qa k)
      rw [show ((4 * i + 3 : ℕ) : ℝ) * qa k - qa k = ((4 * i + 2 : ℕ) : ℝ) * qa k by
          push_cast; ring,
        show ((4 * i + 3 : ℕ) : ℝ) * qa k + 2 * qa k = ((4 * i + 5 : ℕ) : ℝ) * qa k by
          push_cast; ring] at ht
      exact ht
    have per : ∀ n, e (n + 4 * k) = e n := by
      intro n
      simp only [he, pt_add_period hk]
    have hcount := cyc_count e per f1 f2 f3 f4
    have hIcard : I.card = ∑ n ∈ Finset.range (4 * k), (e n).toNat := by
      rw [hI, Finset.card_filter]
      refine Finset.sum_congr rfl fun n _ => ?_
      by_cases hn : pt k r s n ∈ S
      · simp [he, hn]
      · simp [he, hn]
    rw [hcard, hIcard]
    omega
  · -- at most one point of each pair of opposite rays
    have hle : I.card ≤ (Finset.range (2 * k)).card := by
      refine Finset.card_le_card_of_injOn (fun n => n % (2 * k)) ?_ ?_
      · intro n _
        exact Finset.mem_coe.2 (Finset.mem_range.2 (Nat.mod_lt _ (by omega)))
      · intro n hn m hm hnm
        obtain ⟨hn1, hn2⟩ := Finset.mem_filter.1 (Finset.mem_coe.1 hn)
        obtain ⟨hm1, hm2⟩ := Finset.mem_filter.1 (Finset.mem_coe.1 hm)
        rw [Finset.mem_range] at hn1 hm1
        have key : ∀ x y : ℕ, x < 4 * k → y < 4 * k → x % (2 * k) = y % (2 * k) → x < y →
            y = x + 2 * k := by
          intro x y hx hy hxy hlt
          have h1 := Nat.mod_add_div x (2 * k)
          have h2 := Nat.mod_add_div y (2 * k)
          have dx : x / (2 * k) < 2 := Nat.div_lt_of_lt_mul (by omega)
          have dy : y / (2 * k) < 2 := Nat.div_lt_of_lt_mul (by omega)
          have mx := Nat.mod_lt x (by omega : 0 < 2 * k)
          rw [hxy] at h1
          interval_cases hdx : x / (2 * k) <;> interval_cases hdy : y / (2 * k) <;> omega
        rcases lt_trichotomy n m with hlt | heq | hlt
        · have := key n m hn1 hm1 hnm hlt
          exact absurd ⟨n, hn2, this ▸ hm2⟩ hanti
        · exact heq
        · have := key m n hm1 hn1 hnm.symm hlt
          exact absurd ⟨m, hm2, this ▸ hn2⟩ hanti
    rw [Finset.card_range] at hle
    rw [hcard]
    omega

theorem orbT_ne {k : ℕ} (hk : 2 ≤ k) {ρ σ : ℝ} (hρ : 0 < ρ) (hσ : 0 < σ) {t u : ℕ} (htu : t < u)
    (hu : u < 4) : orbT k ρ t ≠ orbT k σ u := by
  intro heq
  have h0 : ray k ρ t ∈ orbT k ρ t := by
    have := ray_mem_orb hk ρ t 0
    simpa [orbT] using this
  rw [heq] at h0
  obtain ⟨j, hj, hjr⟩ := (mem_orb_ray hk).1 h0
  exact ray_ne hk hρ hσ (by omega) (by omega) hjr

theorem isOrbit_orbT {k : ℕ} {ρ : ℝ} (hρ : 0 < ρ) (t : ℕ) : IsOrbit 0 k (orbT k ρ t) :=
  isOrbit_orb hρ _

/-- Everything except general position, for an arbitrary pair of good radii. -/
theorem config_properties {k : ℕ} (hk : 2 ≤ k) {r s : ℝ} (hg : Good k r s) :
    (config k r s).card = 4 * k ∧
      Invariant (rotAbout 0 (2 * Real.pi / k)) (config k r s) ∧
      (orbits 0 k (config k r s)).card = 4 ∧
      ¬ RepresentableByIntervals (orbits 0 k (config k r s)) ∧
      ¬ IntervalRepresentable (orbits 0 k (config k r s)) ∧
      HasConvexNGon (5 * k / 2) (config k r s) ∧
      (∀ S, S ⊆ config k r s → ConvexPosition S → S.card ≤ 5 * k / 2) ∧
      ¬ HasConvexNGon (5 * k / 2 + 1) (config k r s) := by
  have hk0 : 0 < k := by omega
  have oA := isOrbit_orbT (k := k) one_pos 0
  have oB := isOrbit_orbT (k := k) one_pos 2
  have oX := isOrbit_orbT (k := k) hg.r0 1
  have oY := isOrbit_orbT (k := k) hg.s0 3
  have nAB : orbT k 1 0 ≠ orbT k 1 2 := orbT_ne hk one_pos one_pos (by omega) (by omega)
  have nAX : orbT k 1 0 ≠ orbT k r 1 := orbT_ne hk one_pos hg.r0 (by omega) (by omega)
  have nAY : orbT k 1 0 ≠ orbT k s 3 := orbT_ne hk one_pos hg.s0 (by omega) (by omega)
  have nBX : orbT k 1 2 ≠ orbT k r 1 := (orbT_ne hk hg.r0 one_pos (by omega) (by omega)).symm
  have nBY : orbT k 1 2 ≠ orbT k s 3 := orbT_ne hk one_pos hg.s0 (by omega) (by omega)
  have nXY : orbT k r 1 ≠ orbT k s 3 := orbT_ne hk hg.r0 hg.s0 (by omega) (by omega)
  obtain ⟨f1, f2, f3, f4, f5, f6, f7, f8, f9, f10⟩ := config_facts hk hg
  obtain ⟨O, hO⟩ : ∃ O : Finset (Finset Point),
      O = {orbT k 1 0, orbT k 1 2, orbT k r 1, orbT k s 3} := ⟨_, rfl⟩
  have mA : orbT k 1 0 ∈ O := by
    rw [hO]
    exact Finset.mem_insert_self _ _
  have mB : orbT k 1 2 ∈ O := by
    rw [hO]
    exact Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
  have mX : orbT k r 1 ∈ O := by
    rw [hO]
    exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))
  have mY : orbT k s 3 ∈ O := by
    rw [hO]
    exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
      (Finset.mem_insert_of_mem (Finset.mem_singleton_self _)))
  have casesO : ∀ T ∈ O, T = orbT k 1 0 ∨ T = orbT k 1 2 ∨ T = orbT k r 1 ∨ T = orbT k s 3 := by
    intro T hT
    rw [hO, Finset.mem_insert, Finset.mem_insert, Finset.mem_insert, Finset.mem_singleton] at hT
    exact hT
  have hOorb : ∀ T ∈ O, IsOrbit 0 k T := by
    intro T hT
    rcases casesO T hT with h | h | h | h
    · rw [h]
      exact oA
    · rw [h]
      exact oB
    · rw [h]
      exact oX
    · rw [h]
      exact oY
  have hmemP : ∀ p, p ∈ config k r s ↔ ∃ T ∈ O, p ∈ T := by
    intro p
    unfold config
    rw [Finset.mem_union, Finset.mem_union, Finset.mem_union]
    constructor
    · rintro (((h | h) | h) | h)
      · exact ⟨_, mA, h⟩
      · exact ⟨_, mB, h⟩
      · exact ⟨_, mX, h⟩
      · exact ⟨_, mY, h⟩
    · rintro ⟨T, hT, hp⟩
      rcases casesO T hT with h | h | h | h
      · rw [h] at hp
        exact Or.inl (Or.inl (Or.inl hp))
      · rw [h] at hp
        exact Or.inl (Or.inl (Or.inr hp))
      · rw [h] at hp
        exact Or.inl (Or.inr hp)
      · rw [h] at hp
        exact Or.inr hp
  have hfam := orbitFamily_of_isOrbit hk0 hOorb
  have hinv : Invariant (rotAbout 0 (2 * Real.pi / k)) (config k r s) := by
    intro p hp
    obtain ⟨T, hT, hpT⟩ := (hmemP p).1 hp
    exact (hmemP _).2 ⟨T, hT, hfam.inv T hT p hpT⟩
  have horb : orbits 0 k (config k r s) = O := by
    ext T
    constructor
    · intro hT
      obtain ⟨p, hp, hpT⟩ := Finset.mem_image.1 hT
      obtain ⟨U, hU, hpU⟩ := (hmemP p).1 (Finset.mem_of_mem_erase hp)
      have hTorb := isOrbit_of_mem_orbits hT
      have hTU : T = U := by
        by_contra hcon
        refine Finset.disjoint_left.1 (hTorb.disjoint hk0 (hOorb U hU) hcon) ?_ hpU
        rw [← hpT]
        exact mem_orbitFS_self hk0 p
      rw [hTU]
      exact hU
    · intro hT
      obtain ⟨p, hp, hpT⟩ := hOorb T hT
      refine Finset.mem_image.2 ⟨p, Finset.mem_erase.2 ⟨hp, (hmemP p).2 ⟨T, hT, ?_⟩⟩, hpT.symm⟩
      rw [hpT]
      exact mem_orbitFS_self hk0 p
  have hOcard : O.card = 4 := by
    rw [hO, Finset.card_insert_of_notMem, Finset.card_insert_of_notMem, Finset.card_pair nXY]
    · simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      exact ⟨nBX, nBY⟩
    · simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      exact ⟨nAB, nAX, nAY⟩
  have hPcard : (config k r s).card = 4 * k := by
    have himg : config k r s = (Finset.range (4 * k)).image (pt k r s) := by
      ext p
      rw [mem_config hk, Finset.mem_image]
      constructor
      · rintro ⟨n, hn, rfl⟩
        exact ⟨n, Finset.mem_range.2 hn, rfl⟩
      · rintro ⟨n, hn, rfl⟩
        exact ⟨n, Finset.mem_range.1 hn, rfl⟩
    rw [himg, Finset.card_image_of_injOn, Finset.card_range]
    intro n hn m hm hnm
    exact pt_inj hk hg.r0 hg.s0 (Finset.mem_range.1 (Finset.mem_coe.1 hn))
      (Finset.mem_range.1 (Finset.mem_coe.1 hm)) hnm
  have hbound : ∀ S, S ⊆ config k r s → ConvexPosition S → S.card ≤ 5 * k / 2 :=
    fun S hS hc => config_bound hk hg hS hc
  have hnot : ¬ RepresentableByIntervals (orbits 0 k (config k r s)) := by
    rw [horb]
    exact not_byIntervals_of_obstruction (A := orbT k 1 0) (B := orbT k 1 2) (X := orbT k r 1)
      (Y := orbT k s 3) mA mB mX mY f4 f6 f7 f8 f9 f10
  refine ⟨hPcard, hinv, by rw [horb, hOcard], hnot, fun h => hnot h.byIntervals, ?_, hbound, ?_⟩
  · exact four_orbit_polygon hk oA oB oX oY nAB nAX nAY nBX nBY nXY f1 f2 f3 f4 f5 f6 f7 f8 f9 f10
  · rintro ⟨S, hS, hcard, hc⟩
    have := hbound S hS hc
    omega

/-- **Theorem 2 (sharpness).** For every `k ≥ 2` there is a set of `4k` points in general position that
consists of four orbits of the rotation by `2π/k` about the origin, whose whole-orbit closure is not
interval-representable, and whose largest subset in convex position has exactly `⌊5k/2⌋` points. -/
theorem sharpness {k : ℕ} (hk : 2 ≤ k) :
    ∃ P : Finset Point, P.card = 4 * k ∧ GeneralPosition P ∧
      Invariant (rotAbout 0 (2 * Real.pi / k)) P ∧ (orbits 0 k P).card = 4 ∧
      ¬ RepresentableByIntervals (orbits 0 k P) ∧ ¬ IntervalRepresentable (orbits 0 k P) ∧
      HasConvexNGon (5 * k / 2) P ∧
      (∀ S, S ⊆ P → ConvexPosition S → S.card ≤ 5 * k / 2) ∧
      ¬ HasConvexNGon (5 * k / 2 + 1) P := by
  obtain ⟨r, s, hg, gp⟩ := exists_good hk
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := config_properties hk hg
  exact ⟨config k r s, h1, gp, h2, h3, h4, h5, h6, h7, h8⟩

/-- **The threshold in Theorem 1 is optimal for every `k ≥ 2`:** the hypothesis "no convex
`⌊5k/2⌋`-gon" cannot be replaced by "no convex `(⌊5k/2⌋ + 1)`-gon", even for sets in general
position. -/
theorem threshold_optimal {k : ℕ} (hk : 2 ≤ k) :
    ¬ ∀ (c : Point) (P : Finset Point), GeneralPosition P →
        Invariant (rotAbout c (2 * Real.pi / k)) P → ¬ HasConvexNGon (5 * k / 2 + 1) P →
        IntervalRepresentable (orbits c k P) := by
  intro h
  obtain ⟨P, -, gp, inv, -, -, hnot, -, -, hno⟩ := sharpness hk
  exact hnot (h 0 P gp inv hno)

end ErdosSzekeres.RotationInterval
