import RotInterval.Base

/-!
# Orbits in polar form and the supporting edges of pairs of orbits

`vtx c k r θ j` (`j ∈ ℤ`) are the points of the orbit of `polar c r θ` under the rotation by `2π/k`,
in angular order.  The two main facts (`edge_pos`, and `cross_fwd`, `cross_bwd` for the polygon on four
orbits) only use signs of `2 × 2` and `3 × 3` determinants; no local-to-global convexity theorem is
needed.
-/

namespace ErdosSzekeres.RotationInterval

open Function

/-- Vertex number `j` of the orbit of `polar c r θ` under the rotation by `2π/k`. -/
noncomputable def vtx (c : Point) (k : ℕ) (r θ : ℝ) (j : ℤ) : Point :=
  polar c r (θ + j * (2 * Real.pi / k))

/-- The orbit of `polar c r θ`. -/
noncomputable def orb (c : Point) (k : ℕ) (r θ : ℝ) : Finset Point :=
  (Finset.range k).image fun j : ℕ => vtx c k r θ j

theorem k_mul_ang {k : ℕ} (hk : 0 < k) : (k : ℝ) * (2 * Real.pi / k) = 2 * Real.pi := by
  have : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  field_simp

theorem ang_pos {k : ℕ} (hk : 0 < k) : 0 < 2 * Real.pi / k := by
  have : (0 : ℝ) < k := by exact_mod_cast hk
  have := Real.pi_pos
  positivity

theorem ang_le_pi {k : ℕ} (hk : 2 ≤ k) : 2 * Real.pi / k ≤ Real.pi := by
  have h2 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  rw [div_le_iff₀ (by linarith)]
  nlinarith [Real.pi_pos]

theorem vtx_add_mul {k : ℕ} (hk : 0 < k) (c : Point) (r θ : ℝ) (j n : ℤ) :
    vtx c k r θ (j + n * k) = vtx c k r θ j := by
  unfold vtx
  rw [← polar_add_int c r (θ + j * (2 * Real.pi / k)) n]
  congr 1
  push_cast
  linear_combination (n : ℝ) * k_mul_ang hk

theorem vtx_add_k {k : ℕ} (hk : 0 < k) (c : Point) (r θ : ℝ) (j : ℤ) :
    vtx c k r θ (j + k) = vtx c k r θ j := by
  have := vtx_add_mul hk c r θ j 1
  rwa [one_mul] at this

theorem vtx_shift (c : Point) (k : ℕ) (r θ : ℝ) (n j : ℤ) :
    vtx c k r (θ + n * (2 * Real.pi / k)) j = vtx c k r θ (j + n) := by
  unfold vtx
  congr 1
  push_cast
  ring

theorem mem_orb {k : ℕ} (hk : 0 < k) {c : Point} {r θ : ℝ} {p : Point} :
    p ∈ orb c k r θ ↔ ∃ j : ℤ, p = vtx c k r θ j := by
  unfold orb
  rw [Finset.mem_image]
  constructor
  · rintro ⟨j, _, rfl⟩
    exact ⟨j, rfl⟩
  · rintro ⟨j, rfl⟩
    have hkz : (0 : ℤ) < k := by exact_mod_cast hk
    have h0 := Int.emod_nonneg j hkz.ne'
    have h1 := Int.emod_lt_of_pos j hkz
    refine ⟨(j % k).toNat, Finset.mem_range.2 ((Int.toNat_lt h0).2 h1), ?_⟩
    have h2 : (((j % (k : ℤ)).toNat : ℕ) : ℤ) = j % k := Int.toNat_of_nonneg h0
    have h3 : j = j % k + (j / k) * k := by
      rw [mul_comm]
      exact (Int.emod_add_mul_ediv j k).symm
    rw [h2]
    calc vtx c k r θ (j % k) = vtx c k r θ (j % k + (j / k) * k) := (vtx_add_mul hk c r θ _ _).symm
      _ = vtx c k r θ j := by rw [← h3]

theorem vtx_mem_orb {k : ℕ} (hk : 0 < k) (c : Point) (r θ : ℝ) (j : ℤ) :
    vtx c k r θ j ∈ orb c k r θ := (mem_orb hk).2 ⟨j, rfl⟩

theorem orb_shift {k : ℕ} (hk : 0 < k) (c : Point) (r θ : ℝ) (n : ℤ) :
    orb c k r (θ + n * (2 * Real.pi / k)) = orb c k r θ := by
  ext p
  rw [mem_orb hk, mem_orb hk]
  constructor
  · rintro ⟨j, rfl⟩
    exact ⟨j + n, vtx_shift c k r θ n j⟩
  · rintro ⟨j, rfl⟩
    refine ⟨j - n, ?_⟩
    rw [vtx_shift, sub_add_cancel]

/-- Any representative of an orbit may be replaced by one whose angle lies in a given half-open
window of length `2π/k`. -/
theorem exists_phase {k : ℕ} (hk : 0 < k) (c : Point) (r θ φ₀ : ℝ) :
    ∃ φ, θ ≤ φ ∧ φ < θ + 2 * Real.pi / k ∧ orb c k r φ₀ = orb c k r φ := by
  have hα := ang_pos hk
  refine ⟨toIcoMod hα θ φ₀, (toIcoMod_mem_Ico hα θ φ₀).1, (toIcoMod_mem_Ico hα θ φ₀).2, ?_⟩
  have h := toIcoMod_add_toIcoDiv_zsmul hα θ φ₀
  rw [zsmul_eq_mul] at h
  conv_lhs => rw [← h]
  exact orb_shift hk c r _ _

theorem orbitFS_polar {k : ℕ} (c : Point) (r θ : ℝ) :
    orbitFS (rotAbout c (2 * Real.pi / k)) k (polar c r θ) = orb c k r θ := by
  unfold orbitFS orb
  refine Finset.image_congr fun j _ => ?_
  show (rotAbout c (2 * Real.pi / k))^[j] (polar c r θ) = vtx c k r θ j
  rw [rotAbout_iterate, rotAbout_polar]
  unfold vtx
  rw [Int.cast_natCast]

theorem polar_ne {c : Point} {r s θ φ : ℝ} (hr : 0 < r) (hs : 0 < s) (h0 : 0 < φ - θ)
    (h1 : φ - θ < 2 * Real.pi) : polar c r θ ≠ polar c s φ := by
  intro h
  have hx : r * Real.cos θ = s * Real.cos φ := by
    have := congrFun h 0
    simpa [polar] using this
  have hy : r * Real.sin θ = s * Real.sin φ := by
    have := congrFun h 1
    simpa [polar] using this
  have e1 := Real.sin_sq_add_cos_sq θ
  have e2 := Real.sin_sq_add_cos_sq φ
  have hsq : r ^ 2 = s ^ 2 := by
    calc r ^ 2 = (r * Real.cos θ) ^ 2 + (r * Real.sin θ) ^ 2 := by
          linear_combination (-(r ^ 2)) * e1
      _ = (s * Real.cos φ) ^ 2 + (s * Real.sin φ) ^ 2 := by rw [hx, hy]
      _ = s ^ 2 := by linear_combination (s ^ 2) * e2
  have hrs : r = s := by
    have h2 : (r - s) * (r + s) = 0 := by linear_combination hsq
    rcases mul_eq_zero.1 h2 with h3 | h3
    · linarith
    · linarith
  subst hrs
  have hc := mul_left_cancel₀ hr.ne' hx
  have hsn := mul_left_cancel₀ hr.ne' hy
  have hone : Real.cos (φ - θ) = 1 := by
    rw [Real.cos_sub, hc, hsn]
    linear_combination e2
  have := (Real.cos_eq_one_iff_of_lt_of_lt (by linarith [Real.pi_pos]) h1).1 hone
  linarith

theorem polar_ne_center {c : Point} {r : ℝ} (hr : 0 < r) (θ : ℝ) : polar c r θ ≠ c := by
  intro h
  have hx : r * Real.cos θ = 0 := by
    have := congrFun h 0
    simpa [polar] using this
  have hy : r * Real.sin θ = 0 := by
    have := congrFun h 1
    simpa [polar] using this
  have hc : Real.cos θ = 0 := (mul_eq_zero.1 hx).resolve_left hr.ne'
  have hsn : Real.sin θ = 0 := (mul_eq_zero.1 hy).resolve_left hr.ne'
  have := Real.sin_sq_add_cos_sq θ
  rw [hc, hsn] at this
  norm_num at this

/-! ## The centre lies in the hull of every orbit -/

theorem sum_exp_zero {k : ℕ} (hk : 2 ≤ k) (θ : ℝ) :
    ∑ j ∈ Finset.range k,
      Complex.exp ((θ + (j : ℝ) * (2 * Real.pi / k) : ℝ) * Complex.I) = 0 := by
  have hprim := Complex.isPrimitiveRoot_exp k (by omega : k ≠ 0)
  have hsum := hprim.geom_sum_eq_zero (by omega)
  have hterm : ∀ j ∈ Finset.range k,
      Complex.exp ((θ + (j : ℝ) * (2 * Real.pi / k) : ℝ) * Complex.I) =
        Complex.exp (θ * Complex.I) * (Complex.exp (2 * Real.pi * Complex.I / k)) ^ j := by
    intro j _
    rw [← Complex.exp_nat_mul, ← Complex.exp_add]
    congr 1
    push_cast
    ring
  rw [Finset.sum_congr rfl hterm, ← Finset.mul_sum, hsum, mul_zero]

theorem sum_cos_zero {k : ℕ} (hk : 2 ≤ k) (θ : ℝ) :
    ∑ j ∈ Finset.range k, Real.cos (θ + (j : ℝ) * (2 * Real.pi / k)) = 0 := by
  have h := congrArg Complex.re (sum_exp_zero hk θ)
  rw [Complex.re_sum] at h
  simpa only [Complex.exp_ofReal_mul_I_re, Complex.zero_re] using h

theorem sum_sin_zero {k : ℕ} (hk : 2 ≤ k) (θ : ℝ) :
    ∑ j ∈ Finset.range k, Real.sin (θ + (j : ℝ) * (2 * Real.pi / k)) = 0 := by
  have h := congrArg Complex.im (sum_exp_zero hk θ)
  rw [Complex.im_sum] at h
  simpa only [Complex.exp_ofReal_mul_I_im, Complex.zero_im] using h

theorem center_mem_hull_orb {k : ℕ} (hk : 2 ≤ k) (c : Point) (r θ : ℝ) :
    c ∈ convexHull ℝ (orb c k r θ : Set Point) := by
  have hkR : (k : ℝ) ≠ 0 := by
    have : k ≠ 0 := by omega
    exact_mod_cast this
  have hsum : ∑ j ∈ Finset.range k, (1 / (k : ℝ)) • vtx c k r θ (j : ℤ) = c := by
    funext i
    rw [Finset.sum_apply]
    fin_cases i
    · have e0 : ∀ j ∈ Finset.range k, ((1 / (k : ℝ)) • vtx c k r θ (j : ℤ)) 0 =
          c 0 / k + r / k * Real.cos (θ + (j : ℝ) * (2 * Real.pi / k)) := by
        intro j _
        simp only [vtx, polar, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Int.cast_natCast]
        ring
      show ∑ j ∈ Finset.range k, ((1 / (k : ℝ)) • vtx c k r θ (j : ℤ)) 0 = c 0
      rw [Finset.sum_congr rfl e0, Finset.sum_add_distrib, Finset.sum_const, Finset.card_range,
        ← Finset.mul_sum, sum_cos_zero hk, mul_zero, add_zero, nsmul_eq_mul]
      field_simp
    · have e1 : ∀ j ∈ Finset.range k, ((1 / (k : ℝ)) • vtx c k r θ (j : ℤ)) 1 =
          c 1 / k + r / k * Real.sin (θ + (j : ℝ) * (2 * Real.pi / k)) := by
        intro j _
        simp only [vtx, polar, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_one,
          Matrix.cons_val_zero, Int.cast_natCast]
        ring
      show ∑ j ∈ Finset.range k, ((1 / (k : ℝ)) • vtx c k r θ (j : ℤ)) 1 = c 1
      rw [Finset.sum_congr rfl e1, Finset.sum_add_distrib, Finset.sum_const, Finset.card_range,
        ← Finset.mul_sum, sum_sin_zero hk, mul_zero, add_zero, nsmul_eq_mul]
      field_simp
  have hmem := (convex_convexHull ℝ (orb c k r θ : Set Point)).sum_mem (t := Finset.range k)
    (w := fun _ => 1 / (k : ℝ)) (z := fun j => vtx c k r θ (j : ℤ))
    (fun _ _ => by positivity)
    (by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; field_simp)
    (fun j _ => subset_convexHull ℝ _ (Finset.mem_coe.2 (vtx_mem_orb (by omega) c r θ j)))
  rwa [hsum] at hmem

/-- Orbits with the same phase are nested. -/
theorem nested_of_phase_eq {k : ℕ} (hk : 2 ≤ k) (c : Point) {r s θ : ℝ} (hr : 0 < r) (hrs : r ≤ s) :
    (orb c k r θ : Set Point) ⊆ convexHull ℝ (orb c k s θ : Set Point) := by
  have hk0 : 0 < k := by omega
  have hs : 0 < s := hr.trans_le hrs
  intro p hp
  obtain ⟨j, rfl⟩ := (mem_orb hk0).1 (Finset.mem_coe.1 hp)
  have hc := center_mem_hull_orb hk c s θ
  have hv : vtx c k s θ j ∈ convexHull ℝ (orb c k s θ : Set Point) :=
    subset_convexHull ℝ _ (Finset.mem_coe.2 (vtx_mem_orb hk0 c s θ j))
  have hle : r / s ≤ 1 := (div_le_one hs).2 hrs
  have hcomb := convex_convexHull ℝ (orb c k s θ : Set Point) hc hv
    (sub_nonneg.2 hle) (by positivity : (0 : ℝ) ≤ r / s) (by ring)
  have hdiv : r / s * s = r := div_mul_cancel₀ r hs.ne'
  have heq : (1 - r / s) • c + (r / s) • vtx c k s θ j = vtx c k r θ j := by
    funext i
    fin_cases i
    · simp only [vtx, polar, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.zero_eta,
        Matrix.cons_val_zero]
      linear_combination Real.cos (θ + (j : ℝ) * (2 * Real.pi / k)) * hdiv
    · simp only [vtx, polar, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.mk_one,
        Matrix.cons_val_one, Matrix.cons_val_zero]
      linear_combination Real.sin (θ + (j : ℝ) * (2 * Real.pi / k)) * hdiv
  rwa [heq] at hcomb

/-! ## Signs -/

theorem orient_center_polar (c : Point) (r s θ φ : ℝ) :
    orient c (polar c r θ) (polar c s φ) = r * s * Real.sin (φ - θ) := by
  simp only [orient, polar, Matrix.cons_val_zero, Matrix.cons_val_one, Real.sin_sub]
  ring

theorem orient_center_pos {c : Point} {r s θ φ : ℝ} (hr : 0 < r) (hs : 0 < s) (h0 : 0 < φ - θ)
    (h1 : φ - θ < Real.pi) : 0 < orient c (polar c r θ) (polar c s φ) := by
  rw [orient_center_polar]
  exact mul_pos (mul_pos hr hs) (Real.sin_pos_of_pos_of_lt_pi h0 h1)

theorem orient_center_pos' {c : Point} {r s θ φ : ℝ} (hr : 0 < r) (hs : 0 < s)
    (h0 : 0 < φ + 2 * Real.pi - θ) (h1 : φ + 2 * Real.pi - θ < Real.pi) :
    0 < orient c (polar c r θ) (polar c s φ) := by
  rw [orient_center_polar, ← Real.sin_add_two_pi]
  refine mul_pos (mul_pos hr hs) (Real.sin_pos_of_pos_of_lt_pi ?_ ?_) <;> linarith

theorem orient_eq_center (c a b p : Point) :
    orient a b p = orient c a b + orient c b p + orient c p a := by
  simp only [orient]
  ring

theorem opp_pos {c : Point} {ra rb rp φa φb φp : ℝ} (ha : 0 < ra) (hb : 0 < rb) (hp : 0 < rp)
    (hab : 0 < φb - φa) (hab' : φb - φa < Real.pi) (h1 : φa + Real.pi ≤ φp)
    (h2 : φp ≤ φb + Real.pi) : 0 < orient (polar c ra φa) (polar c rb φb) (polar c rp φp) := by
  rw [orient_eq_center c]
  have e1 := orient_center_pos (c := c) ha hb hab hab'
  have e2 : 0 ≤ orient c (polar c rb φb) (polar c rp φp) := by
    rw [orient_center_polar]
    refine mul_nonneg (mul_nonneg hb.le hp.le) (Real.sin_nonneg_of_nonneg_of_le_pi ?_ ?_) <;> linarith
  have e3 : 0 ≤ orient c (polar c rp φp) (polar c ra φa) := by
    rw [orient_center_polar, ← Real.sin_add_two_pi]
    refine mul_nonneg (mul_nonneg hp.le ha.le) (Real.sin_nonneg_of_nonneg_of_le_pi ?_ ?_) <;> linarith
  linarith

theorem chain_fwd {c a b q p : Point} (h1 : 0 < orient c b q) (h2 : 0 < orient c b p)
    (h3 : 0 < orient c a b) (h4 : 0 < orient a b q) (h5 : 0 ≤ orient b q p) :
    0 < orient a b p := by
  have key : orient a b p * orient c b q =
      orient a b q * orient c b p + orient c a b * orient b q p := by
    simp only [orient]
    ring
  have hpos : 0 < orient a b p * orient c b q := by
    rw [key]
    exact add_pos_of_pos_of_nonneg (mul_pos h4 h2) (mul_nonneg h3.le h5)
  exact (mul_pos_iff_of_pos_right h1).1 hpos

theorem chain_bwd {c a b q p : Point} (h1 : 0 < orient c q a) (h2 : 0 < orient c a b)
    (h3 : 0 < orient c p a) (h4 : 0 < orient q a b) (h5 : 0 ≤ orient p q a) :
    0 < orient p a b := by
  have key : orient p a b * orient c q a =
      orient p q a * orient c a b + orient c p a * orient q a b := by
    simp only [orient]
    ring
  have hpos : 0 < orient p a b * orient c q a := by
    rw [key]
    exact add_pos_of_nonneg_of_pos (mul_nonneg h5 h2.le) (mul_pos h3 h4)
  exact (mul_pos_iff_of_pos_right h1).1 hpos

/-- If `b` lies in the angular sector from `a` to `p` (seen from `c`) but not in the triangle
`c a p`, then `a, b, p` is a left turn. -/
theorem tri_pos {c a b p : Point} (h1 : 0 < orient c a b) (h2 : 0 < orient c b p)
    (h3 : 0 < orient c a p) (hb : b ∉ convexHull ℝ ({c, a, p} : Set Point)) :
    0 < orient a b p := by
  by_contra h
  rw [not_lt] at h
  apply hb
  rw [Suk.mem_triangle_iff_of_orient_pos c a p b h3]
  refine ⟨h1.le, ?_, ?_⟩
  · have : orient a p b = -orient a b p := orient_swap a b p
    linarith
  · have : orient p c b = orient c b p := by
      simp only [orient]
      ring
    linarith

theorem not_mem_triangle_of_extreme {H : Set Point} (hH : Convex ℝ H) {b x y z : Point}
    (hb : b ∈ H.extremePoints ℝ) (hx : x ∈ H) (hy : y ∈ H) (hz : z ∈ H) (hbx : b ≠ x)
    (hby : b ≠ y) (hbz : b ≠ z) : b ∉ convexHull ℝ ({x, y, z} : Set Point) := by
  intro hmem
  have hsub : convexHull ℝ ({x, y, z} : Set Point) ⊆ H := by
    refine convexHull_min ?_ hH
    rintro w (rfl | rfl | rfl)
    · exact hx
    · exact hy
    · exact hz
  have h1 : b ∈ (convexHull ℝ ({x, y, z} : Set Point)).extremePoints ℝ :=
    inter_extremePoints_subset_extremePoints_of_subset hsub ⟨hmem, hb⟩
  rcases extremePoints_convexHull_subset h1 with h | h | h
  · exact hbx h
  · exact hby h
  · exact hbz h

theorem support_hull {S : Set Point} {u v : Point} (h : ∀ w ∈ S, 0 ≤ orient u v w) :
    ∀ w ∈ convexHull ℝ S, 0 ≤ orient u v w := fun _ hw =>
  convexHull_min (t := {r : Point | 0 ≤ orient u v r}) h (Suk.convex_orient_nonnegative u v) hw

/-- **Edges.** Let `a`, `b` be extreme points of the convex set `H ∋ c`, with `b` following `a` in
angle by less than `π`.  Every other point of `H` whose direction is not in the sector from `a` to `b`
lies strictly to the left of `a b`. -/
theorem edge_pos {c : Point} {ra rb rp φa φb φp : ℝ} (ha : 0 < ra) (hb : 0 < rb) (hp : 0 < rp)
    (hab : 0 < φb - φa) (hab' : φb - φa < Real.pi) (hbp : φb < φp) (hpa : φp < φa + 2 * Real.pi)
    {H : Set Point} (hH : Convex ℝ H) (hcH : c ∈ H) (haH : polar c ra φa ∈ H.extremePoints ℝ)
    (hbH : polar c rb φb ∈ H.extremePoints ℝ) (hpH : polar c rp φp ∈ H) :
    0 < orient (polar c ra φa) (polar c rb φb) (polar c rp φp) := by
  have hπ := Real.pi_pos
  have nab : polar c ra φa ≠ polar c rb φb := polar_ne ha hb hab (by linarith)
  have nap : polar c ra φa ≠ polar c rp φp := polar_ne ha hp (by linarith) (by linarith)
  have nbp : polar c rb φb ≠ polar c rp φp := polar_ne hb hp (by linarith) (by linarith)
  rcases lt_or_ge φp (φa + Real.pi) with h | h
  · refine tri_pos (c := c) (orient_center_pos ha hb hab hab')
      (orient_center_pos hb hp (by linarith) (by linarith))
      (orient_center_pos ha hp (by linarith) (by linarith)) ?_
    exact not_mem_triangle_of_extreme hH hbH hcH haH.1 hpH (polar_ne_center hb _) (Ne.symm nab) nbp
  rcases le_or_gt φp (φb + Real.pi) with h' | h'
  · exact opp_pos ha hb hp hab hab' h h'
  · have := tri_pos (c := c) (a := polar c rp φp) (b := polar c ra φa) (p := polar c rb φb)
      (orient_center_pos' hp ha (by linarith) (by linarith))
      (orient_center_pos ha hb hab hab')
      (orient_center_pos' hp hb (by linarith) (by linarith))
      (not_mem_triangle_of_extreme hH haH hcH hpH hbH.1 (polar_ne_center ha _) nap nab)
    rw [← orient_cycle (polar c rp φp) (polar c ra φa) (polar c rb φb)] at this
    exact this

/-! ## Pairs of orbits

`X` has radius `x` and phase `θ`, `Z` has radius `z` and phase `φ` with `θ < φ < θ + 2π/k`: the points
`Z i` lie in the angular gaps from `X i` to `X (i + 1)`. -/

section Pair

variable {c : Point} {k : ℕ} {x z θ φ : ℝ} {H : Set Point}

/-- The data of a pair of orbits all of whose points are extreme in `H`. -/
structure PairData (c : Point) (k : ℕ) (x z θ φ : ℝ) (H : Set Point) : Prop where
  hk : 2 ≤ k
  hx : 0 < x
  hz : 0 < z
  lo : θ < φ
  hi : φ < θ + 2 * Real.pi / k
  conv : Convex ℝ H
  center : c ∈ H
  extX : ∀ j, vtx c k x θ j ∈ H.extremePoints ℝ
  extZ : ∀ j, vtx c k z φ j ∈ H.extremePoints ℝ

theorem mul_ang_mono {k : ℕ} (hk : 0 < k) {m n : ℤ} (h : m ≤ n) :
    (m : ℝ) * (2 * Real.pi / k) ≤ n * (2 * Real.pi / k) :=
  mul_le_mul_of_nonneg_right (by exact_mod_cast h) (ang_pos hk).le

theorem PairData.p1 (h : PairData c k x z θ φ H) (i m : ℤ) (h1 : 1 ≤ m) (h2 : m ≤ k - 1) :
    0 < orient (vtx c k x θ i) (vtx c k z φ i) (vtx c k x θ (i + m)) := by
  have hk0 : 0 < k := by have := h.hk; omega
  have hα := ang_le_pi h.hk
  have hkα := k_mul_ang hk0
  have m1 := mul_ang_mono hk0 h1
  have m2 := mul_ang_mono hk0 h2
  push_cast at m1 m2
  refine edge_pos h.hx h.hz h.hx ?_ ?_ ?_ ?_ h.conv h.center (h.extX i) (h.extZ i) (h.extX (i + m)).1
  · linarith [h.lo]
  · linarith [h.hi]
  · push_cast
    linarith [h.hi]
  · push_cast
    linarith [ang_pos hk0]

theorem PairData.p2 (h : PairData c k x z θ φ H) (i m : ℤ) (h1 : 1 ≤ m) (h2 : m ≤ k - 1) :
    0 < orient (vtx c k x θ i) (vtx c k z φ i) (vtx c k z φ (i + m)) := by
  have hk0 : 0 < k := by have := h.hk; omega
  have hα := ang_le_pi h.hk
  have hkα := k_mul_ang hk0
  have m1 := mul_ang_mono hk0 h1
  have m2 := mul_ang_mono hk0 h2
  push_cast at m1 m2
  refine edge_pos h.hx h.hz h.hz ?_ ?_ ?_ ?_ h.conv h.center (h.extX i) (h.extZ i) (h.extZ (i + m)).1
  · linarith [h.lo]
  · linarith [h.hi]
  · push_cast
    linarith [ang_pos hk0]
  · push_cast
    linarith [h.hi]

theorem PairData.p3 (h : PairData c k x z θ φ H) (i m : ℤ) (h1 : 1 ≤ m) (h2 : m ≤ k - 1) :
    0 < orient (vtx c k z φ i) (vtx c k x θ (i + 1)) (vtx c k x θ (i + 1 + m)) := by
  have hk0 : 0 < k := by have := h.hk; omega
  have hα := ang_le_pi h.hk
  have hkα := k_mul_ang hk0
  have m1 := mul_ang_mono hk0 h1
  have m2 := mul_ang_mono hk0 h2
  push_cast at m1 m2
  refine edge_pos h.hz h.hx h.hx ?_ ?_ ?_ ?_ h.conv h.center (h.extZ i) (h.extX (i + 1))
    (h.extX (i + 1 + m)).1
  · push_cast
    linarith [h.hi]
  · push_cast
    linarith [h.lo]
  · push_cast
    linarith [ang_pos hk0]
  · push_cast
    linarith [h.lo]

theorem PairData.p4 (h : PairData c k x z θ φ H) (i m : ℤ) (h1 : 1 ≤ m) (h2 : m ≤ k - 1) :
    0 < orient (vtx c k z φ i) (vtx c k x θ (i + 1)) (vtx c k z φ (i + m)) := by
  have hk0 : 0 < k := by have := h.hk; omega
  have hα := ang_le_pi h.hk
  have hkα := k_mul_ang hk0
  have m1 := mul_ang_mono hk0 h1
  have m2 := mul_ang_mono hk0 h2
  push_cast at m1 m2
  refine edge_pos h.hz h.hx h.hz ?_ ?_ ?_ ?_ h.conv h.center (h.extZ i) (h.extX (i + 1))
    (h.extZ (i + m)).1
  · push_cast
    linarith [h.hi]
  · push_cast
    linarith [h.lo]
  · push_cast
    linarith [h.lo]
  · push_cast
    linarith [ang_pos hk0]

/-- Every integer is congruent modulo `k` to exactly one of `i, i + 1, …, i + k - 1`. -/
theorem exists_residue {k : ℕ} (hk : 0 < k) (i j : ℤ) :
    ∃ m n : ℤ, 0 ≤ m ∧ m ≤ k - 1 ∧ j = i + m + n * k := by
  have hkz : (0 : ℤ) < k := by exact_mod_cast hk
  refine ⟨(j - i) % k, (j - i) / k, Int.emod_nonneg _ hkz.ne', ?_, ?_⟩
  · have := Int.emod_lt_of_pos (j - i) hkz
    omega
  · have := Int.emod_add_mul_ediv (j - i) k
    rw [mul_comm] at this
    omega

theorem orient_self_left (a b : Point) : orient a b a = 0 := by
  simp only [orient]
  ring

theorem orient_self_right (a b : Point) : orient a b b = 0 := by
  simp only [orient]
  ring

/-- The line `X j, Z j` supports the hull of the pair. -/
theorem PairData.support1 (h : PairData c k x z θ φ H)
    (hH : H = convexHull ℝ ((orb c k x θ : Set Point) ∪ (orb c k z φ : Set Point))) (j : ℤ) :
    ∀ w ∈ H, 0 ≤ orient (vtx c k x θ j) (vtx c k z φ j) w := by
  have hk0 : 0 < k := by have := h.hk; omega
  rw [hH]
  refine support_hull ?_
  rintro w (hw | hw)
  · obtain ⟨n, rfl⟩ := (mem_orb hk0).1 (Finset.mem_coe.1 hw)
    obtain ⟨m, t, hm0, hm1, rfl⟩ := exists_residue hk0 j n
    rw [vtx_add_mul hk0]
    rcases eq_or_lt_of_le hm0 with rfl | hm
    · rw [add_zero, orient_self_left]
    · exact (h.p1 j m (by omega) hm1).le
  · obtain ⟨n, rfl⟩ := (mem_orb hk0).1 (Finset.mem_coe.1 hw)
    obtain ⟨m, t, hm0, hm1, rfl⟩ := exists_residue hk0 j n
    rw [vtx_add_mul hk0]
    rcases eq_or_lt_of_le hm0 with rfl | hm
    · rw [add_zero, orient_self_right]
    · exact (h.p2 j m (by omega) hm1).le

/-- The line `Z j, X (j + 1)` supports the hull of the pair. -/
theorem PairData.support2 (h : PairData c k x z θ φ H)
    (hH : H = convexHull ℝ ((orb c k x θ : Set Point) ∪ (orb c k z φ : Set Point))) (j : ℤ) :
    ∀ w ∈ H, 0 ≤ orient (vtx c k z φ j) (vtx c k x θ (j + 1)) w := by
  have hk0 : 0 < k := by have := h.hk; omega
  rw [hH]
  refine support_hull ?_
  rintro w (hw | hw)
  · obtain ⟨n, rfl⟩ := (mem_orb hk0).1 (Finset.mem_coe.1 hw)
    obtain ⟨m, t, hm0, hm1, rfl⟩ := exists_residue hk0 (j + 1) n
    rw [vtx_add_mul hk0]
    rcases eq_or_lt_of_le hm0 with rfl | hm
    · rw [add_zero, orient_self_right]
    · exact (h.p3 j m (by omega) hm1).le
  · obtain ⟨n, rfl⟩ := (mem_orb hk0).1 (Finset.mem_coe.1 hw)
    obtain ⟨m, t, hm0, hm1, rfl⟩ := exists_residue hk0 j n
    rw [vtx_add_mul hk0]
    rcases eq_or_lt_of_le hm0 with rfl | hm
    · rw [add_zero, orient_self_left]
    · exact (h.p4 j m (by omega) hm1).le

end Pair

/-! ## The polygon on four orbits: the two crossing inequalities

`Y` (radius `y`, phase `η`) is a third orbit in the gaps of `X`, contained in the hull `H` of the pair
`X, Z`, and `X, Y` is itself a pair of incomparable orbits.  Then the edges `X i, Y i` and
`Y i, X (i + 1)` of the pair `X, Y` have every `Z j` in another gap strictly on the left. -/

theorem cross_fwd {c : Point} {k : ℕ} {x z y θ φ η : ℝ} {H K : Set Point}
    (hZ : PairData c k x z θ φ H) (hY : PairData c k x y θ η K)
    (hH : H = convexHull ℝ ((orb c k x θ : Set Point) ∪ (orb c k z φ : Set Point)))
    (hYH : ∀ j, vtx c k y η j ∈ H) (i m : ℤ) (h1 : 1 ≤ m) (h2 : m ≤ k - 1) :
    0 < orient (vtx c k x θ i) (vtx c k y η i) (vtx c k z φ (i + m)) := by
  have hk0 : 0 < k := by have := hZ.hk; omega
  have hα := ang_le_pi hZ.hk
  have hα0 := ang_pos hk0
  have hkα := k_mul_ang hk0
  have m1 := mul_ang_mono hk0 h1
  have m2 := mul_ang_mono hk0 h2
  have hπ := Real.pi_pos
  have a1 := hZ.lo
  have a2 := hZ.hi
  have a3 := hY.lo
  have a4 := hY.hi
  push_cast at m1 m2
  have cxy : 0 < orient c (vtx c k x θ i) (vtx c k y η i) :=
    orient_center_pos hZ.hx hY.hz (by linarith) (by linarith)
  rcases lt_or_ge (φ + ((i + m : ℤ) : ℝ) * (2 * Real.pi / k))
      (θ + (i : ℝ) * (2 * Real.pi / k) + Real.pi) with h | h
  · push_cast at h
    refine chain_fwd (c := c) (q := vtx c k x θ (i + m)) ?_ ?_ cxy (hY.p1 i m h1 h2) ?_
    · refine orient_center_pos hY.hz hZ.hx ?_ ?_ <;> push_cast <;> linarith
    · refine orient_center_pos hY.hz hZ.hz ?_ ?_ <;> push_cast <;> linarith
    · have := hZ.support1 hH (i + m) _ (hYH i)
      rwa [orient_cycle] at this
  rcases le_or_gt (φ + ((i + m : ℤ) : ℝ) * (2 * Real.pi / k))
      (η + (i : ℝ) * (2 * Real.pi / k) + Real.pi) with h' | h'
  · exact opp_pos hZ.hx hY.hz hZ.hz (by linarith) (by linarith) h h'
  · push_cast at h'
    have nxz : vtx c k x θ i ≠ vtx c k z φ (i + m) := by
      refine polar_ne hZ.hx hZ.hz ?_ ?_ <;> push_cast <;> linarith
    have nxy : vtx c k x θ i ≠ vtx c k y η i := by
      refine polar_ne hZ.hx hY.hz ?_ ?_ <;> linarith
    have := tri_pos (c := c) (a := vtx c k z φ (i + m)) (b := vtx c k x θ i) (p := vtx c k y η i)
      (by refine orient_center_pos' hZ.hz hZ.hx ?_ ?_ <;> push_cast <;> linarith)
      cxy
      (by refine orient_center_pos' hZ.hz hY.hz ?_ ?_ <;> push_cast <;> linarith)
      (not_mem_triangle_of_extreme hZ.conv (hZ.extX i) hZ.center (hZ.extZ (i + m)).1 (hYH i)
        (polar_ne_center hZ.hx _) nxz nxy)
    rwa [← orient_cycle (vtx c k z φ (i + m))] at this

theorem cross_bwd {c : Point} {k : ℕ} {x z y θ φ η : ℝ} {H K : Set Point}
    (hZ : PairData c k x z θ φ H) (hY : PairData c k x y θ η K)
    (hH : H = convexHull ℝ ((orb c k x θ : Set Point) ∪ (orb c k z φ : Set Point)))
    (hYH : ∀ j, vtx c k y η j ∈ H) (i m : ℤ) (h1 : 1 ≤ m) (h2 : m ≤ k - 1) :
    0 < orient (vtx c k y η i) (vtx c k x θ (i + 1)) (vtx c k z φ (i + m)) := by
  have hk0 : 0 < k := by have := hZ.hk; omega
  have hα := ang_le_pi hZ.hk
  have hα0 := ang_pos hk0
  have hkα := k_mul_ang hk0
  have m1 := mul_ang_mono hk0 h1
  have m2 := mul_ang_mono hk0 h2
  have hπ := Real.pi_pos
  have a1 := hZ.lo
  have a2 := hZ.hi
  have a3 := hY.lo
  have a4 := hY.hi
  push_cast at m1 m2
  have cyx : 0 < orient c (vtx c k y η i) (vtx c k x θ (i + 1)) := by
    refine orient_center_pos hY.hz hZ.hx ?_ ?_ <;> push_cast <;> linarith
  rcases lt_or_ge (φ + ((i + m : ℤ) : ℝ) * (2 * Real.pi / k))
      (η + (i : ℝ) * (2 * Real.pi / k) + Real.pi) with h | h
  · push_cast at h
    have nxz : vtx c k x θ (i + 1) ≠ vtx c k z φ (i + m) := by
      refine polar_ne hZ.hx hZ.hz ?_ ?_ <;> push_cast <;> linarith
    have nyx : vtx c k y η i ≠ vtx c k x θ (i + 1) := by
      refine polar_ne hY.hz hZ.hx ?_ ?_ <;> push_cast <;> linarith
    exact tri_pos (c := c) cyx
      (by refine orient_center_pos hZ.hx hZ.hz ?_ ?_ <;> push_cast <;> linarith)
      (by refine orient_center_pos hY.hz hZ.hz ?_ ?_ <;> push_cast <;> linarith)
      (not_mem_triangle_of_extreme hZ.conv (hZ.extX (i + 1)) hZ.center (hYH i)
        (hZ.extZ (i + m)).1 (polar_ne_center hZ.hx _) (Ne.symm nyx) nxz)
  rcases le_or_gt (φ + ((i + m : ℤ) : ℝ) * (2 * Real.pi / k))
      (θ + ((i + 1 : ℤ) : ℝ) * (2 * Real.pi / k) + Real.pi) with h' | h'
  · refine opp_pos hY.hz hZ.hx hZ.hz ?_ ?_ h h' <;> push_cast <;> linarith
  · push_cast at h'
    have := chain_bwd (c := c) (a := vtx c k y η i) (b := vtx c k x θ (i + 1))
      (q := vtx c k x θ (i + 1 + m)) (p := vtx c k z φ (i + m))
      (by refine orient_center_pos' hZ.hx hY.hz ?_ ?_ <;> push_cast <;> linarith)
      cyx
      (by refine orient_center_pos' hZ.hz hY.hz ?_ ?_ <;> push_cast <;> linarith)
      (by
        have := hY.p3 i m h1 h2
        rwa [← orient_cycle (vtx c k x θ (i + 1 + m))] )
      (by
        have := hZ.support2 hH (i + m) _ (hYH i)
        have e : i + 1 + m = i + m + 1 := by ring
        rwa [e])
    rwa [← orient_cycle (vtx c k z φ (i + m))] at this

end ErdosSzekeres.RotationInterval
