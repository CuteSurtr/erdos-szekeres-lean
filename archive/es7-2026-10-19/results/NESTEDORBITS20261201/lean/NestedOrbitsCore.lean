import ErdosSzekeres.Suk.TriangleMembership
import Mathlib.Analysis.Convex.Join
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.NormedSpace.HahnBanach.Separation
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Three strictly nested threefold orbits: three chosen pairs are never in convex position

Definitions (rotation by a third of a turn, orbits, triangles, strict nesting) and the main lemma
`no_three_pairs`: if the orbit triangles of `a`, `b`, `c` about `o` are strictly nested
(`T_c ⊂ int T_b`, `T_b ⊂ int T_a`) and `c ≠ o`, then no set in convex position contains
`a, Ra, b, Rb, c, Rc`, where `R` is the rotation by `2π/3` about `o`.

No general-position assumption is made anywhere in this file.
-/

namespace ErdosSzekeres.NestedOrbits

/-! ## 1. The rotation by a third of a turn -/

/-- Rotation about `o` by the angle `θ` (counterclockwise), in coordinates. -/
noncomputable def rotAbout (o : Point) (θ : ℝ) (p : Point) : Point :=
  ![o 0 + Real.cos θ * (p 0 - o 0) - Real.sin θ * (p 1 - o 1),
    o 1 + Real.sin θ * (p 0 - o 0) + Real.cos θ * (p 1 - o 1)]

/-- Rotation about `o` by a third of a turn. -/
noncomputable def rot (o p : Point) : Point := rotAbout o (2 * Real.pi / 3) p

theorem vec_zero (a b : ℝ) : (![a, b] : Point) 0 = a := rfl

theorem vec_one (a b : ℝ) : (![a, b] : Point) 1 = b := rfl

theorem point_ext {p q : Point} (h0 : p 0 = q 0) (h1 : p 1 = q 1) : p = q :=
  funext (Fin.forall_fin_two.2 ⟨h0, h1⟩)

theorem cos_third : Real.cos (2 * Real.pi / 3) = -(1 / 2) := by
  have h : 2 * Real.pi / 3 = Real.pi - Real.pi / 3 := by ring
  rw [h, Real.cos_pi_sub, Real.cos_pi_div_three]

theorem sin_third : Real.sin (2 * Real.pi / 3) = √3 / 2 := by
  have h : 2 * Real.pi / 3 = Real.pi - Real.pi / 3 := by ring
  rw [h, Real.sin_pi_sub, Real.sin_pi_div_three]

theorem sqrt_three_mul_self : √3 * √3 = (3 : ℝ) := Real.mul_self_sqrt (by norm_num)

theorem sqrt_three_pos : (0 : ℝ) < √3 := Real.sqrt_pos.2 (by norm_num)

theorem rot_zero (o p : Point) :
    rot o p 0 = o 0 - (p 0 - o 0) / 2 - √3 / 2 * (p 1 - o 1) := by
  unfold rot rotAbout
  rw [vec_zero, cos_third, sin_third]
  ring

theorem rot_one (o p : Point) :
    rot o p 1 = o 1 + √3 / 2 * (p 0 - o 0) - (p 1 - o 1) / 2 := by
  unfold rot rotAbout
  rw [vec_one, cos_third, sin_third]
  ring

theorem rot_centre (o : Point) : rot o o = o := by
  apply point_ext
  · rw [rot_zero]; ring
  · rw [rot_one]; ring

theorem rot_rot_rot (o p : Point) : rot o (rot o (rot o p)) = p := by
  have hs := sqrt_three_mul_self
  apply point_ext
  · simp only [rot_zero, rot_one]
    linear_combination (3 / 8 * (p 0 - o 0) + √3 / 8 * (p 1 - o 1)) * hs
  · simp only [rot_zero, rot_one]
    linear_combination (3 / 8 * (p 1 - o 1) - √3 / 8 * (p 0 - o 0)) * hs

theorem rot_injective (o : Point) : Function.Injective (rot o) := by
  intro x y h
  have h3 := congrArg (fun z => rot o (rot o z)) h
  simpa only [rot_rot_rot] using h3

theorem rot_ne_centre {o p : Point} (h : p ≠ o) : rot o p ≠ o := by
  intro hp
  apply h
  apply rot_injective o
  rw [hp, rot_centre]

/-- The rotation preserves the signed area. -/
theorem orient_rot (o x y z : Point) :
    orient (rot o x) (rot o y) (rot o z) = orient x y z := by
  have hs := sqrt_three_mul_self
  simp only [orient, rot_zero, rot_one]
  linear_combination (((y 0 - x 0) * (z 1 - x 1) - (y 1 - x 1) * (z 0 - x 0)) / 4) * hs

theorem orient_rot_centre (o x y : Point) : orient o (rot o x) (rot o y) = orient o x y := by
  have h := orient_rot o o x y
  rwa [rot_centre] at h

/-- The centre is the average of every orbit. -/
theorem orient_sum (o a b y : Point) :
    orient a b y + orient a b (rot o y) + orient a b (rot o (rot o y)) = 3 * orient a b o := by
  have hs := sqrt_three_mul_self
  simp only [orient, rot_zero, rot_one]
  linear_combination
    (-(((b 0 - a 0) * (y 1 - o 1) - (b 1 - a 1) * (y 0 - o 0)) / 4)) * hs

theorem sq_pos_of_ne {o x : Point} (hx : x ≠ o) : 0 < (x 0 - o 0) ^ 2 + (x 1 - o 1) ^ 2 := by
  by_contra hle
  push_neg at hle
  have h0 : (x 0 - o 0) ^ 2 = 0 :=
    le_antisymm (by linarith [sq_nonneg (x 1 - o 1)]) (sq_nonneg _)
  have h1 : (x 1 - o 1) ^ 2 = 0 :=
    le_antisymm (by linarith [sq_nonneg (x 0 - o 0)]) (sq_nonneg _)
  exact hx (point_ext (sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h0))
    (sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h1)))

theorem orient_centre_rot_pos {o x : Point} (hx : x ≠ o) : 0 < orient o x (rot o x) := by
  have e : orient o x (rot o x) = √3 / 2 * ((x 0 - o 0) ^ 2 + (x 1 - o 1) ^ 2) := by
    simp only [orient, rot_zero, rot_one]
    ring
  rw [e]
  exact mul_pos (half_pos sqrt_three_pos) (sq_pos_of_ne hx)

/-- The triangle of an orbit other than the centre is positively oriented. -/
theorem orient_orbit (o p : Point) :
    orient p (rot o p) (rot o (rot o p)) = 3 * orient o p (rot o p) := by
  have h := orient_sum o p (rot o p) p
  have h1 : orient p (rot o p) p = 0 := by unfold orient; ring
  have h2 : orient p (rot o p) (rot o p) = 0 := by unfold orient; ring
  have h3 : orient p (rot o p) o = orient o p (rot o p) := by unfold orient; ring
  rw [h1, h2, h3] at h
  linarith

/-! ## 2. Orbits, their triangles and strict nesting -/

/-- The orbit of `p` under the rotation by a third of a turn about `o`.  It has three points when
`p ≠ o`, and is `{o}` when `p = o`. -/
noncomputable def orbit3 (o p : Point) : Finset Point := {p, rot o p, rot o (rot o p)}

/-- The closed triangle spanned by the orbit of `p`. -/
noncomputable def tri (o p : Point) : Set Point := convexHull ℝ (orbit3 o p : Set Point)

/-- The triangle of `q` lies in the topological interior of the triangle of `p`. -/
def StrictlyNested (o p q : Point) : Prop := tri o q ⊆ interior (tri o p)

theorem mem_orbit3 {o p x : Point} :
    x ∈ orbit3 o p ↔ x = p ∨ x = rot o p ∨ x = rot o (rot o p) := by
  simp [orbit3]

theorem self_mem_orbit3 (o p : Point) : p ∈ orbit3 o p := mem_orbit3.2 (Or.inl rfl)

theorem rot_mem_orbit3 (o p : Point) : rot o p ∈ orbit3 o p := mem_orbit3.2 (Or.inr (Or.inl rfl))

theorem rot_rot_mem_orbit3 (o p : Point) : rot o (rot o p) ∈ orbit3 o p :=
  mem_orbit3.2 (Or.inr (Or.inr rfl))

theorem coe_orbit3 (o p : Point) :
    (orbit3 o p : Set Point) = {p, rot o p, rot o (rot o p)} := by
  simp [orbit3]

theorem orbit3_rot (o p : Point) : orbit3 o (rot o p) = orbit3 o p := by
  ext x
  simp only [mem_orbit3, rot_rot_rot]
  tauto

theorem orbit3_eq_of_mem {o p x : Point} (hx : x ∈ orbit3 o p) : orbit3 o x = orbit3 o p := by
  rcases mem_orbit3.1 hx with h | h | h
  · rw [h]
  · rw [h, orbit3_rot]
  · rw [h, orbit3_rot, orbit3_rot]

theorem rot_mem_of_mem {o p x : Point} (hx : x ∈ orbit3 o p) : rot o x ∈ orbit3 o p := by
  rw [← orbit3_eq_of_mem hx]
  exact rot_mem_orbit3 o x

theorem ne_centre_of_mem {o p x : Point} (hp : p ≠ o) (hx : x ∈ orbit3 o p) : x ≠ o := by
  rcases mem_orbit3.1 hx with h | h | h
  · rw [h]; exact hp
  · rw [h]; exact rot_ne_centre hp
  · rw [h]; exact rot_ne_centre (rot_ne_centre hp)

theorem StrictlyNested.trans {o a b c : Point} (hab : StrictlyNested o a b)
    (hbc : StrictlyNested o b c) : StrictlyNested o a c :=
  fun _ hx => hab (interior_subset (hbc hx))

/-- Strict nesting depends only on the two orbits. -/
theorem StrictlyNested.congr {o p q p' q' : Point} (h : StrictlyNested o p q)
    (hp : p' ∈ orbit3 o p) (hq : q' ∈ orbit3 o q) : StrictlyNested o p' q' := by
  unfold StrictlyNested tri at *
  rw [orbit3_eq_of_mem hp, orbit3_eq_of_mem hq]
  exact h

theorem exists_step {K : Set Point} {x : Point} (hx : x ∈ interior K) (v : Point) :
    ∃ t : ℝ, 0 < t ∧ x + t • v ∈ K := by
  have hc : Continuous (fun t : ℝ => x + t • v) :=
    continuous_const.add (continuous_id.smul continuous_const)
  have hopen : IsOpen ((fun t : ℝ => x + t • v) ⁻¹' interior K) := isOpen_interior.preimage hc
  have h0 : (0 : ℝ) ∈ (fun t : ℝ => x + t • v) ⁻¹' interior K := by
    simpa using hx
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hopen 0 h0
  have hmem : ε / 2 ∈ Metric.ball (0 : ℝ) ε := by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (half_pos hε)]
    exact half_lt_self hε
  have h2 : x + (ε / 2) • v ∈ interior K := hball hmem
  exact ⟨ε / 2, half_pos hε, interior_subset h2⟩

/-- The triangle of the centre is a point and has empty interior. -/
theorem ne_centre_of_mem_interior {o p x : Point} (hx : x ∈ interior (tri o p)) : p ≠ o := by
  intro hpo
  have htri : tri o p = {o} := by
    unfold tri
    rw [hpo, coe_orbit3, rot_centre, rot_centre]
    simp
  have hxo : x = o := by
    have h := interior_subset hx
    rw [htri] at h
    exact h
  obtain ⟨t, ht, htK⟩ := exists_step hx (![1, 0] : Point)
  rw [htri, hxo] at htK
  have h := congrFun (Set.mem_singleton_iff.1 htK) 0
  rw [Pi.add_apply, Pi.smul_apply, vec_zero, smul_eq_mul] at h
  linarith

theorem orient_step (p q x : Point) (t : ℝ) :
    orient p q (x + t • (![q 1 - p 1, -(q 0 - p 0)] : Point)) =
      orient p q x - t * ((q 0 - p 0) ^ 2 + (q 1 - p 1) ^ 2) := by
  simp only [orient, Pi.add_apply, Pi.smul_apply, vec_zero, vec_one, smul_eq_mul]
  ring

theorem orient_nonneg_of_mem_tri {o p x : Point} (hpo : p ≠ o) (hx : x ∈ tri o p) :
    0 ≤ orient p (rot o p) x := by
  have hK := orient_centre_rot_pos hpo
  have hsub : tri o p ⊆ {z : Point | 0 ≤ orient p (rot o p) z} := by
    refine convexHull_min ?_ (Suk.convex_orient_nonnegative p (rot o p))
    intro z hz
    have hz' := mem_orbit3.1 (Finset.mem_coe.1 hz)
    show 0 ≤ orient p (rot o p) z
    rcases hz' with h | h | h
    · have e : orient p (rot o p) p = 0 := by unfold orient; ring
      rw [h]
      exact e.symm.le
    · have e : orient p (rot o p) (rot o p) = 0 := by unfold orient; ring
      rw [h]
      exact e.symm.le
    · rw [h, orient_orbit]
      linarith
  exact hsub hx

theorem orient_pos_of_mem_interior {o p x : Point} (hx : x ∈ interior (tri o p)) :
    0 < orient p (rot o p) x := by
  have hs := sqrt_three_mul_self
  have hpo := ne_centre_of_mem_interior hx
  obtain ⟨t, ht, htK⟩ := exists_step hx (![rot o p 1 - p 1, -(rot o p 0 - p 0)] : Point)
  have h1 := orient_nonneg_of_mem_tri hpo htK
  have h3 : (rot o p 0 - p 0) ^ 2 + (rot o p 1 - p 1) ^ 2 =
      3 * ((p 0 - o 0) ^ 2 + (p 1 - o 1) ^ 2) := by
    rw [rot_zero, rot_one]
    linear_combination (((p 0 - o 0) ^ 2 + (p 1 - o 1) ^ 2) / 4) * hs
  have h4 := mul_pos ht (mul_pos (by norm_num : (0 : ℝ) < 3) (sq_pos_of_ne hpo))
  rw [orient_step, h3] at h1
  linarith

/-- Every point of the inner orbit is strictly to the left of every edge of the outer triangle. -/
theorem StrictlyNested.orient_pos {o p q x : Point} (h : StrictlyNested o p q)
    (hx : x ∈ orbit3 o q) : 0 < orient p (rot o p) x :=
  orient_pos_of_mem_interior (h (subset_convexHull ℝ _ (Finset.mem_coe.2 hx)))

theorem StrictlyNested.ne_centre {o p q : Point} (h : StrictlyNested o p q) : p ≠ o :=
  ne_centre_of_mem_interior (h (subset_convexHull ℝ _ (Finset.mem_coe.2 (self_mem_orbit3 o q))))

theorem inside_rot {o p q : Point} (h0 : 0 < orient p (rot o p) q)
    (h1 : 0 < orient (rot o p) (rot o (rot o p)) q) (h2 : 0 < orient (rot o (rot o p)) p q) :
    0 < orient p (rot o p) (rot o q) ∧ 0 < orient (rot o p) (rot o (rot o p)) (rot o q) ∧
      0 < orient (rot o (rot o p)) p (rot o q) := by
  have e0 := orient_rot o (rot o (rot o p)) p q
  rw [rot_rot_rot] at e0
  have e1 := orient_rot o p (rot o p) q
  have e2 := orient_rot o (rot o p) (rot o (rot o p)) q
  rw [rot_rot_rot] at e2
  exact ⟨by rw [e0]; exact h2, by rw [e1]; exact h0, by rw [e2]; exact h1⟩

/-- Strict nesting in coordinates: it is enough that one point of the inner orbit is strictly to
the left of the three edges of the outer triangle. -/
theorem strictlyNested_iff_orient {o p q : Point} :
    StrictlyNested o p q ↔ 0 < orient p (rot o p) q ∧
      0 < orient (rot o p) (rot o (rot o p)) q ∧ 0 < orient (rot o (rot o p)) p q := by
  constructor
  · intro h
    have h1 := (h.congr (rot_mem_orbit3 o p) (self_mem_orbit3 o q)).orient_pos
      (self_mem_orbit3 o q)
    have h2 := (h.congr (rot_rot_mem_orbit3 o p) (self_mem_orbit3 o q)).orient_pos
      (self_mem_orbit3 o q)
    rw [rot_rot_rot] at h2
    exact ⟨h.orient_pos (self_mem_orbit3 o q), h1, h2⟩
  · rintro ⟨h0, h1, h2⟩
    have hpo : p ≠ o := by
      intro hpo
      rw [hpo, rot_centre] at h0
      have e : orient o o q = 0 := by unfold orient; ring
      rw [e] at h0
      exact lt_irrefl _ h0
    have hpos : 0 < orient p (rot o p) (rot o (rot o p)) := by
      rw [orient_orbit]
      linarith [orient_centre_rot_pos hpo]
    have hcont : ∀ a b : Point, Continuous (fun z : Point => orient a b z) := by
      intro a b
      unfold orient
      fun_prop
    let V : Set Point := {z | 0 < orient p (rot o p) z} ∩
      ({z | 0 < orient (rot o p) (rot o (rot o p)) z} ∩ {z | 0 < orient (rot o (rot o p)) p z})
    have hVopen : IsOpen V :=
      (isOpen_lt continuous_const (hcont _ _)).inter
        ((isOpen_lt continuous_const (hcont _ _)).inter (isOpen_lt continuous_const (hcont _ _)))
    have hVtri : V ⊆ tri o p := by
      intro z hz
      obtain ⟨hz0, hz1, hz2⟩ := hz
      unfold tri
      rw [coe_orbit3]
      exact (Suk.mem_triangle_iff_of_orient_pos p (rot o p) (rot o (rot o p)) z hpos).2
        ⟨le_of_lt hz0, le_of_lt hz1, le_of_lt hz2⟩
    have hVconv : Convex ℝ V :=
      (Suk.convex_orient_positive _ _).inter
        ((Suk.convex_orient_positive _ _).inter (Suk.convex_orient_positive _ _))
    have hq1 := inside_rot h0 h1 h2
    have hq2 := inside_rot hq1.1 hq1.2.1 hq1.2.2
    have hqV : tri o q ⊆ V := by
      refine convexHull_min ?_ hVconv
      intro z hz
      rcases mem_orbit3.1 (Finset.mem_coe.1 hz) with h | h | h
      · rw [h]; exact ⟨h0, h1, h2⟩
      · rw [h]; exact hq1
      · rw [h]; exact hq2
    exact fun z hz => interior_maximal hVtri hVopen (hqV hz)

/-! ## 3. Convex position -/

theorem ne_left {a b x : Point} (h : 0 < orient a b x) : a ≠ x := by
  intro hax
  rw [← hax] at h
  have e : orient a b a = 0 := by unfold orient; ring
  rw [e] at h
  exact lt_irrefl _ h

theorem ne_right {a b x : Point} (h : 0 < orient a b x) : b ≠ x := by
  intro hbx
  rw [← hbx] at h
  have e : orient a b b = 0 := by unfold orient; ring
  rw [e] at h
  exact lt_irrefl _ h

/-- A point of a set in convex position is not in a triangle spanned by three others. -/
theorem not_mem_triangle {T : Finset Point} (hT : ConvexPosition T) {a b c x : Point}
    (hx : x ∈ T) (ha : a ∈ T) (hb : b ∈ T) (hc : c ∈ T) (hax : a ≠ x) (hbx : b ≠ x) (hcx : c ≠ x)
    (habc : 0 < orient a b c) (h1 : 0 ≤ orient a b x) (h2 : 0 ≤ orient b c x)
    (h3 : 0 ≤ orient c a x) : False := by
  have hmem := (Suk.mem_triangle_iff_of_orient_pos a b c x habc).2 ⟨h1, h2, h3⟩
  refine (convexPosition_iff T).1 hT x (Finset.mem_coe.2 hx) (convexHull_mono ?_ hmem)
  intro z hz
  rcases hz with h | h | h
  · rw [h]; exact ⟨Finset.mem_coe.2 ha, hax⟩
  · rw [h]; exact ⟨Finset.mem_coe.2 hb, hbx⟩
  · rw [Set.mem_singleton_iff.1 h]; exact ⟨Finset.mem_coe.2 hc, hcx⟩

/-- Anti-exchange for the convex hull. -/
theorem mem_convexHull_diff_of_centre {E : Type*} [AddCommGroup E] [Module ℝ E] {T : Set E}
    {x o : E} (hxT : x ∈ T) (ho : o ∈ convexHull ℝ T)
    (hx : x ∈ convexHull ℝ (insert o (T \ {x}))) (hxo : x ≠ o) :
    x ∈ convexHull ℝ (T \ {x}) := by
  by_cases hne : (T \ {x}).Nonempty
  · have hT : insert x (T \ {x}) = T := by
      rw [Set.insert_diff_singleton, Set.insert_eq_of_mem hxT]
    rw [← hT, convexHull_insert hne, mem_convexJoin] at ho
    rw [convexHull_insert hne, mem_convexJoin] at hx
    obtain ⟨x', hx', k, hk, α, β, hα, hβ, hαβ, hok⟩ := ho
    obtain ⟨o', ho', k', hk', γ, δ, hγ, hδ, hγδ, hxk⟩ := hx
    rw [Set.mem_singleton_iff.1 hx'] at hok
    rw [Set.mem_singleton_iff.1 ho'] at hxk
    have hα1 : α ≤ 1 := by linarith
    have hγ1 : γ ≤ 1 := by linarith
    have hγα : γ * α ≤ 1 := by nlinarith [mul_nonneg hγ (sub_nonneg.2 hα1)]
    rcases hγα.lt_or_eq with hlt | heq
    · have hd : 0 < 1 - γ * α := by linarith
      have hkey : (1 - γ * α) • x = (γ * β) • k + δ • k' := by
        have h1 : x = γ • (α • x + β • k) + δ • k' := by rw [hok, hxk]
        have h2 : x = (γ * α) • x + (γ * β) • k + δ • k' := by
          calc x = γ • (α • x + β • k) + δ • k' := h1
            _ = (γ * α) • x + (γ * β) • k + δ • k' := by
              rw [smul_add, smul_smul, smul_smul]
        rw [sub_smul, one_smul]
        rw [sub_eq_iff_eq_add]
        calc x = (γ * α) • x + (γ * β) • k + δ • k' := h2
          _ = (γ * β) • k + δ • k' + (γ * α) • x := by abel
      have hx2 : x = ((γ * β) / (1 - γ * α)) • k + (δ / (1 - γ * α)) • k' := by
        calc x = (1 - γ * α)⁻¹ • ((1 - γ * α) • x) := by
              rw [smul_smul, inv_mul_cancel₀ hd.ne', one_smul]
          _ = (1 - γ * α)⁻¹ • ((γ * β) • k + δ • k') := by rw [hkey]
          _ = ((γ * β) / (1 - γ * α)) • k + (δ / (1 - γ * α)) • k' := by
              rw [smul_add, smul_smul, smul_smul, div_eq_inv_mul, div_eq_inv_mul]
      have hone : (γ * β) / (1 - γ * α) + δ / (1 - γ * α) = 1 := by
        rw [← add_div, div_eq_one_iff_eq hd.ne']
        have hβ' : β = 1 - α := by linarith
        have hδ' : δ = 1 - γ := by linarith
        rw [hβ', hδ']
        ring
      have hmem : ((γ * β) / (1 - γ * α)) • k + (δ / (1 - γ * α)) • k' ∈
          convexHull ℝ (T \ {x}) :=
        (convex_convexHull ℝ (T \ {x})) hk hk' (div_nonneg (mul_nonneg hγ hβ) hd.le)
          (div_nonneg hδ hd.le) hone
      rwa [← hx2] at hmem
    · exfalso
      have hγ' : γ = 1 := le_antisymm hγ1 (by nlinarith [mul_nonneg hγ (sub_nonneg.2 hα1)])
      have hδ' : δ = 0 := by linarith
      rw [hγ', hδ', one_smul, zero_smul, add_zero] at hxk
      exact hxo hxk.symm
  · exfalso
    rw [Set.not_nonempty_iff_eq_empty] at hne
    have hT : T = {x} := by
      apply Set.Subset.antisymm
      · intro z hz
        by_contra hzx
        have : z ∈ T \ {x} := ⟨hz, hzx⟩
        rw [hne] at this
        exact this
      · intro z hz
        rw [Set.mem_singleton_iff.1 hz]
        exact hxT
    rw [hT, convexHull_singleton] at ho
    exact hxo (Set.mem_singleton_iff.1 ho).symm

/-- If the centre is in the hull of a set `T` in convex position and `x, Rx ∈ T`, then no other
point of `T` lies in the part of the sector from `x` to `Rx` cut off by the edge `x Rx`. -/
theorem sector_contra {o x y : Point} {T : Finset Point} (hT : ConvexPosition T)
    (ho : o ∈ convexHull ℝ (T : Set Point)) (hx : x ∈ T) (hx' : rot o x ∈ T) (hy : y ∈ T)
    (hxo : x ≠ o) (hyo : y ≠ o) (hin : 0 < orient x (rot o x) y) (h1 : 0 ≤ orient o x y)
    (h2 : 0 ≤ orient o y (rot o x)) : False := by
  have hmem : y ∈ convexHull ℝ ({o, x, rot o x} : Set Point) := by
    rw [Suk.mem_triangle_iff_of_orient_pos o x (rot o x) y (orient_centre_rot_pos hxo)]
    refine ⟨h1, hin.le, ?_⟩
    have e : orient (rot o x) o y = orient o y (rot o x) := by unfold orient; ring
    rw [e]
    exact h2
  refine (convexPosition_iff T).1 hT y (Finset.mem_coe.2 hy)
    (mem_convexHull_diff_of_centre (Finset.mem_coe.2 hy) ho (convexHull_mono ?_ hmem) hyo)
  intro z hz
  rcases hz with h | h | h
  · rw [h]; exact Set.mem_insert _ _
  · rw [h]; exact Set.mem_insert_of_mem _ ⟨Finset.mem_coe.2 hx, ne_left hin⟩
  · rw [Set.mem_singleton_iff.1 h]
    exact Set.mem_insert_of_mem _ ⟨Finset.mem_coe.2 hx', ne_right hin⟩

/-- One of the three rotated copies of `y` lies in the closed sector from `x` to `Rx`. -/
theorem exists_sector (o x y : Point) :
    (0 ≤ orient o x y ∧ 0 ≤ orient o y (rot o x)) ∨
    (0 ≤ orient o x (rot o y) ∧ 0 ≤ orient o (rot o y) (rot o x)) ∨
    (0 ≤ orient o x (rot o (rot o y)) ∧ 0 ≤ orient o (rot o (rot o y)) (rot o x)) := by
  have hsum := orient_sum o o x y
  have h0 : orient o x o = 0 := by unfold orient; ring
  rw [h0] at hsum
  have e1 : orient o (rot o y) (rot o x) = -orient o x y := by
    rw [orient_rot_centre]; unfold orient; ring
  have e2 : orient o (rot o (rot o y)) (rot o x) = -orient o x (rot o y) := by
    rw [orient_rot_centre]; unfold orient; ring
  have e0 : orient o y (rot o x) = -orient o x (rot o (rot o y)) := by
    have h := orient_rot_centre o (rot o (rot o y)) x
    rw [rot_rot_rot] at h
    rw [h]; unfold orient; ring
  rw [e0, e1, e2]
  rcases le_total 0 (orient o x y) with hA | hA <;>
    rcases le_total 0 (orient o x (rot o y)) with hB | hB <;>
    rcases le_total 0 (orient o x (rot o (rot o y))) with hC | hC <;>
    first
      | exact Or.inl ⟨by linarith, by linarith⟩
      | exact Or.inr (Or.inl ⟨by linarith, by linarith⟩)
      | exact Or.inr (Or.inr ⟨by linarith, by linarith⟩)

theorem sector_aux {M N P Q : ℝ} (hM : 0 ≤ M) (hN : 0 ≤ N) (hP : 0 ≤ P) (hQ : 0 ≤ Q)
    (h : 0 ≤ M * Q - N * P) : 0 ≤ P * (M - N) + Q * N := by
  by_contra hneg
  push_neg at hneg
  have h1 : Q < P := by
    by_contra hc
    push_neg at hc
    nlinarith [mul_nonneg hP hM, mul_nonneg hN (sub_nonneg.2 hc)]
  have h2 : M < N := by
    by_contra hc
    push_neg at hc
    nlinarith [mul_nonneg hP (sub_nonneg.2 hc), mul_nonneg hQ hN]
  have hNpos : 0 < N := lt_of_le_of_lt hM h2
  nlinarith [mul_pos hNpos (sub_pos.2 h1), mul_nonneg hQ (sub_nonneg.2 h2.le)]

/-- Two points `b`, `c` of the closed sector from `x` to `Rx` with `c` not before `b`:
then `Rb` is not before `c`. -/
theorem sector_next {o x b c : Point} (hxo : x ≠ o) (hb1 : 0 ≤ orient o x b)
    (hb2 : 0 ≤ orient o b (rot o x)) (hc1 : 0 ≤ orient o x c) (hc2 : 0 ≤ orient o c (rot o x))
    (hbc : 0 ≤ orient o b c) : 0 ≤ orient o c (rot o b) := by
  have hs := sqrt_three_mul_self
  have hK := orient_centre_rot_pos hxo
  have e1 : orient o x (rot o x) * orient o b c =
      orient o b (rot o x) * orient o x c - orient o x b * orient o c (rot o x) := by
    unfold orient; ring
  have e2 : orient o x (rot o x) * orient o c (rot o b) =
      orient o c (rot o x) * (orient o b (rot o x) - orient o x b) +
        orient o x c * orient o x b := by
    simp only [orient, rot_zero, rot_one]
    linear_combination (((c 0 - o 0) * (x 1 - o 1) - (c 1 - o 1) * (x 0 - o 0)) *
      ((b 0 - o 0) * (x 1 - o 1) - (b 1 - o 1) * (x 0 - o 0)) / 4) * hs
  have h1 : 0 ≤ orient o b (rot o x) * orient o x c - orient o x b * orient o c (rot o x) := by
    rw [← e1]
    exact mul_nonneg hK.le hbc
  have h2 := sector_aux hb2 hb1 hc2 hc1 h1
  rw [← e2] at h2
  exact (mul_nonneg_iff_of_pos_left hK).1 h2

/-! ## 4. The centre is not in the hull of three chosen pairs -/

theorem inside_case {o a b c : Point} (hab : StrictlyNested o a b) (hbc : StrictlyNested o b c)
    (hc : c ≠ o) {T : Finset Point} (hT : ConvexPosition T) (ha1 : a ∈ T) (ha2 : rot o a ∈ T)
    (hb1 : b ∈ T) (hb2 : rot o b ∈ T) (hc1 : c ∈ T) (hc2 : rot o c ∈ T)
    (ho : o ∈ convexHull ℝ (T : Set Point)) : False := by
  have hac := hab.trans hbc
  have hao := hab.ne_centre
  have hbo := hbc.ne_centre
  have hVB : 0 ≤ orient o a (rot o (rot o b)) ∧ 0 ≤ orient o (rot o (rot o b)) (rot o a) := by
    rcases exists_sector o a b with h | h | h
    · exact (sector_contra hT ho ha1 ha2 hb1 hao hbo
        (hab.orient_pos (self_mem_orbit3 o b)) h.1 h.2).elim
    · exact (sector_contra hT ho ha1 ha2 hb2 hao (rot_ne_centre hbo)
        (hab.orient_pos (rot_mem_orbit3 o b)) h.1 h.2).elim
    · exact h
  have hVC : 0 ≤ orient o a (rot o (rot o c)) ∧ 0 ≤ orient o (rot o (rot o c)) (rot o a) := by
    rcases exists_sector o a c with h | h | h
    · exact (sector_contra hT ho ha1 ha2 hc1 hao hc
        (hac.orient_pos (self_mem_orbit3 o c)) h.1 h.2).elim
    · exact (sector_contra hT ho ha1 ha2 hc2 hao (rot_ne_centre hc)
        (hac.orient_pos (rot_mem_orbit3 o c)) h.1 h.2).elim
    · exact h
  have turn : ∀ x y : Point, orient o (rot o (rot o x)) y = orient o x (rot o y) := by
    intro x y
    have h1 := orient_rot_centre o x (rot o y)
    have h2 := orient_rot_centre o (rot o x) (rot o (rot o y))
    rw [rot_rot_rot] at h2
    rw [h2, h1]
  rcases le_total 0 (orient o (rot o (rot o b)) (rot o (rot o c))) with h | h
  · have h1 := sector_next hao hVB.1 hVB.2 hVC.1 hVC.2 h
    rw [rot_rot_rot, turn] at h1
    rw [orient_rot_centre, orient_rot_centre] at h
    exact sector_contra hT ho hb1 hb2 hc1 hbo hc (hbc.orient_pos (self_mem_orbit3 o c)) h h1
  · have h' : 0 ≤ orient o (rot o (rot o c)) (rot o (rot o b)) := by
      have e : orient o (rot o (rot o c)) (rot o (rot o b)) =
          -orient o (rot o (rot o b)) (rot o (rot o c)) := by unfold orient; ring
      rw [e]
      linarith
    have h1 := sector_next hao hVC.1 hVC.2 hVB.1 hVB.2 h'
    rw [rot_rot_rot, turn] at h1
    rw [orient_rot_centre] at h'
    exact sector_contra hT ho hb1 hb2 hc2 hbo (rot_ne_centre hc)
      (hbc.orient_pos (rot_mem_orbit3 o c)) h1 h'

/-! ## 5. The centre is not outside the hull of three chosen pairs -/

/-- Two segments `LU` and `lu` cross a common line from its negative to its positive side, and
`l`, `u` are strictly to the left of `LU`.  In convex position, `L` and `U` are then strictly to
the right of `lu`. -/
theorem pair_signs {T : Finset Point} (hT : ConvexPosition T) {L U l u : Point} (hL : L ∈ T)
    (hU : U ∈ T) (hl : l ∈ T) (hu : u ∈ T) (hlu : l ≠ u) {w0 w1 k : ℝ}
    (gL : w0 * L 1 - w1 * L 0 < k) (gU : k < w0 * U 1 - w1 * U 0)
    (gl : w0 * l 1 - w1 * l 0 < k) (gu : k < w0 * u 1 - w1 * u 0)
    (h1 : 0 < orient L U l) (h2 : 0 < orient L U u) :
    orient l u L < 0 ∧ orient l u U < 0 := by
  have hid : (w0 * u 1 - w1 * u 0 - k) * orient L U l +
      (k - (w0 * l 1 - w1 * l 0)) * orient L U u +
      (w0 * U 1 - w1 * U 0 - k) * orient l u L +
      (k - (w0 * L 1 - w1 * L 0)) * orient l u U = 0 := by
    unfold orient; ring
  have hnot : ¬ (0 ≤ orient l u L ∧ 0 ≤ orient l u U) := by
    rintro ⟨h3, h4⟩
    have p1 := mul_pos (sub_pos.2 gu) h1
    have p2 := mul_pos (sub_pos.2 gl) h2
    have p3 := mul_nonneg (sub_pos.2 gU).le h3
    have p4 := mul_nonneg (sub_pos.2 gL).le h4
    linarith
  constructor
  · by_contra hc
    push_neg at hc
    have h4 : orient l u U < 0 := not_le.1 (fun h => hnot ⟨hc, h⟩)
    refine not_mem_triangle hT hl hL hU hu (ne_left h1) (ne_right h1) hlu.symm h2 h1.le ?_ ?_
    · have e : orient U u l = -orient l u U := by unfold orient; ring
      rw [e]
      linarith
    · have e : orient u L l = orient l u L := by unfold orient; ring
      rw [e]
      exact hc
  · by_contra hc
    push_neg at hc
    have h3 : orient l u L < 0 := not_le.1 (fun h => hnot ⟨h, hc⟩)
    refine not_mem_triangle hT hu hL hU hl (ne_left h2) (ne_right h2) hlu h1 h2.le ?_ ?_
    · have e : orient U l u = orient l u U := by unfold orient; ring
      rw [e]
      exact hc
    · have e : orient l L u = -orient l u L := by unfold orient; ring
      rw [e]
      linarith

/-- Three nested segments crossing a common line, with equal orientations of the lower and of the
upper end points, are not in convex position. -/
theorem six_points {T : Finset Point} (hT : ConvexPosition T) {LA UA LB UB LC UC : Point}
    (hLA : LA ∈ T) (hUA : UA ∈ T) (hLB : LB ∈ T) (hUB : UB ∈ T) (hLC : LC ∈ T) (hUC : UC ∈ T)
    {w0 w1 k : ℝ}
    (gLA : w0 * LA 1 - w1 * LA 0 < k) (gUA : k < w0 * UA 1 - w1 * UA 0)
    (gLB : w0 * LB 1 - w1 * LB 0 < k) (gUB : k < w0 * UB 1 - w1 * UB 0)
    (gLC : w0 * LC 1 - w1 * LC 0 < k) (gUC : k < w0 * UC 1 - w1 * UC 0)
    (ab1 : 0 < orient LA UA LB) (ab2 : 0 < orient LA UA UB)
    (ac1 : 0 < orient LA UA LC) (ac2 : 0 < orient LA UA UC)
    (bc1 : 0 < orient LB UB LC) (bc2 : 0 < orient LB UB UC)
    (hD : orient LA LB LC = orient UA UB UC) : False := by
  have hB : LB ≠ UB := by
    intro h
    rw [h] at gLB
    exact lt_asymm gLB gUB
  have hC : LC ≠ UC := by
    intro h
    rw [h] at gLC
    exact lt_asymm gLC gUC
  obtain ⟨b1, b2⟩ := pair_signs hT hLA hUA hLB hUB hB gLA gUA gLB gUB ab1 ab2
  obtain ⟨c1, c2⟩ := pair_signs hT hLA hUA hLC hUC hC gLA gUA gLC gUC ac1 ac2
  obtain ⟨c3, c4⟩ := pair_signs hT hLB hUB hLC hUC hC gLB gUB gLC gUC bc1 bc2
  rcases le_total 0 (orient LA LB LC) with hD0 | hD0
  · -- `LB` is in the hull of the other five points
    rcases lt_or_ge (orient UA UC LB) 0 with h1 | h1
    · have e1 : orient UA UB LB = -orient LB UB UA := by unfold orient; ring
      have e2 : orient UB UC LB = orient LB UB UC := by unfold orient; ring
      have e3 : orient UC UA LB = -orient UA UC LB := by unfold orient; ring
      have e4 := Suk.orient_triangle_sum UA UB UC LB
      refine not_mem_triangle hT hLB hUA hUB hUC (ne_right ab1) hB.symm (ne_left bc2).symm
        ?_ ?_ ?_ ?_
      · rw [← e4]; linarith
      · rw [e1]; linarith
      · rw [e2]; exact bc2.le
      · rw [e3]; linarith
    · rcases le_or_gt 0 (orient UA LC LB) with h2 | h2
      · have e1 : orient LC LA UA = orient LA UA LC := by unfold orient; ring
        have e2 : orient LC LA LB = orient LA LB LC := by unfold orient; ring
        refine not_mem_triangle hT hLB hLC hLA hUA (ne_left bc1).symm (ne_left ab1) (ne_right ab1)
          ?_ ?_ ab1.le h2
        · rw [e1]; exact ac1
        · rw [e2]; exact hD0
      · have e1 : orient LC UA UC = -orient LC UC UA := by unfold orient; ring
        have e2 : orient LC UA LB = -orient UA LC LB := by unfold orient; ring
        have e3 : orient UC LC LB = -orient LC UC LB := by unfold orient; ring
        refine not_mem_triangle hT hLB hLC hUA hUC (ne_left bc1).symm (ne_right ab1)
          (ne_left bc2).symm ?_ ?_ h1 ?_
        · rw [e1]; linarith
        · rw [e2]; linarith
        · rw [e3]; linarith
  · -- `UB` is in the hull of the other five points
    have hD1 : orient UA UB UC ≤ 0 := by rw [← hD]; exact hD0
    rcases lt_or_ge 0 (orient LA LC UB) with h1 | h1
    · have e1 : orient LC LB UB = orient LB UB LC := by unfold orient; ring
      have e2 : orient LB LA UB = -orient LB UB LA := by unfold orient; ring
      have e4 := Suk.orient_triangle_sum LA LC LB UB
      refine not_mem_triangle hT hUB hLA hLC hLB (ne_left ab2) (ne_right bc1).symm hB
        ?_ h1.le ?_ ?_
      · rw [← e4]; linarith
      · rw [e1]; exact bc1.le
      · rw [e2]; linarith
    · rcases le_or_gt (orient LA UC UB) 0 with h2 | h2
      · have e1 : orient UC LA UA = orient LA UA UC := by unfold orient; ring
        have e2 : orient UC LA UB = -orient LA UC UB := by unfold orient; ring
        have e3 : orient UA UC UB = -orient UA UB UC := by unfold orient; ring
        refine not_mem_triangle hT hUB hUC hLA hUA (ne_right bc2).symm (ne_left ab2) (ne_right ab2)
          ?_ ?_ ab2.le ?_
        · rw [e1]; exact ac2
        · rw [e2]; linarith
        · rw [e3]; linarith
      · have e1 : orient UC LC LA = -orient LC UC LA := by unfold orient; ring
        have e2 : orient UC LC UB = -orient LC UC UB := by unfold orient; ring
        have e3 : orient LC LA UB = -orient LA LC UB := by unfold orient; ring
        refine not_mem_triangle hT hUB hUC hLC hLA (ne_right bc2).symm (ne_right bc1).symm
          (ne_left ab2) ?_ ?_ ?_ h2.le
        · rw [e1]; linarith
        · rw [e2]; linarith
        · rw [e3]; linarith

theorem outside_case {o a b c : Point} (hab : StrictlyNested o a b) (hbc : StrictlyNested o b c)
    {T : Finset Point} (hT : ConvexPosition T) (ha1 : a ∈ T) (ha2 : rot o a ∈ T)
    (hb1 : b ∈ T) (hb2 : rot o b ∈ T) (hc1 : c ∈ T) (hc2 : rot o c ∈ T)
    (ho : o ∉ convexHull ℝ (T : Set Point)) : False := by
  have hac := hab.trans hbc
  obtain ⟨f, u, hfo, hfT⟩ := geometric_hahn_banach_point_closed
    (convex_convexHull ℝ (T : Set Point)) T.finite_toSet.isClosed_convexHull ho
  obtain ⟨w0, w1, hf⟩ : ∃ w0 w1 : ℝ, ∀ z : Point, f z = z 0 * w0 + z 1 * w1 := by
    refine ⟨f ![1, 0], f ![0, 1], fun z => ?_⟩
    have hz : z = z 0 • (![1, 0] : Point) + z 1 • (![0, 1] : Point) := by
      apply point_ext
      · rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply, vec_zero, vec_zero, smul_eq_mul,
          smul_eq_mul]
        ring
      · rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply, vec_one, vec_one, smul_eq_mul,
          smul_eq_mul]
        ring
    have h := congrArg f hz
    rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at h
    exact h
  have hpos : ∀ z ∈ T, 0 < w0 * (z 0 - o 0) + w1 * (z 1 - o 1) := by
    intro z hz
    have h1 := hfT z (subset_convexHull ℝ _ (Finset.mem_coe.2 hz))
    have h2 := hfo
    rw [hf] at h1 h2
    linarith
  have hside : ∀ x : Point, x ∈ T → rot o x ∈ T →
      w0 * x 1 - w1 * x 0 < w0 * o 1 - w1 * o 0 ∧
      w0 * o 1 - w1 * o 0 < w0 * rot o x 1 - w1 * rot o x 0 := by
    intro x hx hx'
    have h1 := hpos x hx
    have h2 := hpos _ hx'
    have hs := sqrt_three_pos
    rw [rot_zero, rot_one] at h2
    rw [rot_zero, rot_one]
    have h3 : √3 * (w0 * (x 1 - o 1) - w1 * (x 0 - o 0)) < 0 := by linarith
    have h4 : w0 * (x 1 - o 1) - w1 * (x 0 - o 0) < 0 := by
      by_contra hcon
      push_neg at hcon
      have := mul_nonneg hs.le hcon
      linarith
    have h5 := mul_pos hs h1
    constructor
    · linarith
    · linarith
  obtain ⟨gLA, gUA⟩ := hside a ha1 ha2
  obtain ⟨gLB, gUB⟩ := hside b hb1 hb2
  obtain ⟨gLC, gUC⟩ := hside c hc1 hc2
  exact six_points hT ha1 ha2 hb1 hb2 hc1 hc2 gLA gUA gLB gUB gLC gUC
    (hab.orient_pos (self_mem_orbit3 o b)) (hab.orient_pos (rot_mem_orbit3 o b))
    (hac.orient_pos (self_mem_orbit3 o c)) (hac.orient_pos (rot_mem_orbit3 o c))
    (hbc.orient_pos (self_mem_orbit3 o c)) (hbc.orient_pos (rot_mem_orbit3 o c))
    (orient_rot o a b c).symm

/-- **Main lemma.** For three strictly nested orbits, no set in convex position contains two points
of each orbit (written as `x, Rx`; any two points of an orbit have this form). -/
theorem no_three_pairs {o a b c : Point} (hab : StrictlyNested o a b) (hbc : StrictlyNested o b c)
    (hc : c ≠ o) {T : Finset Point} (hT : ConvexPosition T) (ha1 : a ∈ T) (ha2 : rot o a ∈ T)
    (hb1 : b ∈ T) (hb2 : rot o b ∈ T) (hc1 : c ∈ T) (hc2 : rot o c ∈ T) : False := by
  by_cases ho : o ∈ convexHull ℝ (T : Set Point)
  · exact inside_case hab hbc hc hT ha1 ha2 hb1 hb2 hc1 hc2 ho
  · exact outside_case hab hbc hT ha1 ha2 hb1 hb2 hc1 hc2 ho

end ErdosSzekeres.NestedOrbits
