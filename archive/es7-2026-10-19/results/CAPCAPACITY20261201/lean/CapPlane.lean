import CapOrder
import ErdosSzekeres.ConvexCycleCuts
import ErdosSzekeres.OrientationGeometry
import ErdosSzekeres.Suk.TriangleMembership
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases

/-!
# The plane with a rotation of order three is an instance of `HullGeo`

`Point`, `orient`, `GeneralPosition`, `HasConvexNGon` are the definitions of the main library;
hulls are Mathlib's `convexHull`.
-/

namespace ErdosSzekeres.CapOrbit

open ErdosSzekeres

/-- A linear map of the plane with the properties of the positive rotation of order three about the origin. -/
structure TriRot where
  R : Point →ₗ[ℝ] Point
  cube : ∀ x, R (R (R x)) = x
  sum : ∀ x, x + R x + R (R x) = 0
  ori : ∀ x y z, orient (R x) (R y) (R z) = orient x y z
  pos : ∀ x, x ≠ 0 → 0 < orient 0 x (R x)

/-- Three-term Grassmann–Pluecker relation. -/
theorem orient_gp (x p q r s : Point) :
    orient x p r * orient x q s = orient x p q * orient x r s + orient x p s * orient x q r := by
  unfold orient; ring

theorem orient_swap12 (x y z : Point) : orient y x z = -orient x y z := by unfold orient; ring

theorem orient_zero_sum (x y z : Point) :
    orient x y z = orient 0 x y + orient 0 y z + orient 0 z x := by
  simp only [orient, Pi.zero_apply]; ring

theorem rot_orient0 (T : TriRot) (x y : Point) : orient 0 (T.R x) (T.R y) = orient 0 x y := by
  have h := T.ori 0 x y
  rwa [map_zero] at h

/-- Signs in the plane. -/
def geo (T : TriRot) : Geo Point where
  Pos := fun x y z => 0 < orient x y z
  R := fun x => T.R x
  O := 0
  c := by
    intro x y z h
    change 0 < orient y z x
    rw [orient_cycle]; exact h
  absurd := by
    intro x y z h h'
    change 0 < orient x y z at h
    change 0 < orient x z y at h'
    rw [orient_swap] at h'
    linarith
  gpp := by
    intro x p q r s h1 h2 h3 h4 h5
    change 0 < orient x p r
    have h := orient_gp x p q r s
    have h6 : 0 < orient x p r * orient x q s := by
      rw [h]; exact add_pos (mul_pos h1 h2) (mul_pos h3 h4)
    exact pos_of_mul_pos_left h6 (le_of_lt h5)
  gpq := by
    intro x p q r s h1 h2 h3 h4 h5
    change 0 < orient x q s
    have h := orient_gp x p q r s
    have h6 : 0 < orient x p r * orient x q s := by
      rw [h]; exact add_pos (mul_pos h1 h2) (mul_pos h3 h4)
    exact pos_of_mul_pos_right h6 (le_of_lt h5)
  gpn := by
    intro x p q r s h1 h2 h3 h4 h5
    have h := orient_gp x p q r s
    have h6 : 0 < -orient x p r * -orient x q s := by
      rw [neg_mul_neg, h]; exact add_pos (mul_pos h1 h2) (mul_pos h3 h4)
    have h5' : 0 < -orient x q s := by rw [← orient_swap x q s]; exact h5
    have h7 : 0 < -orient x p r := pos_of_mul_pos_left h6 (le_of_lt h5')
    change 0 < orient x r p
    rw [orient_swap x p r]; exact h7
  gpm := by
    intro x p q r s h1 h2 h3 h4 h5
    have h := orient_gp x p q r s
    have h6 : 0 < -orient x p r * -orient x q s := by
      rw [neg_mul_neg, h]; exact add_pos (mul_pos h1 h2) (mul_pos h3 h4)
    have h5' : 0 < -orient x p r := by rw [← orient_swap x p r]; exact h5
    have h7 : 0 < -orient x q s := pos_of_mul_pos_right h6 (le_of_lt h5')
    change 0 < orient x s q
    rw [orient_swap x q s]; exact h7
  cube := T.cube
  RO := map_zero T.R
  rot := by
    intro x y z h
    change 0 < orient (T.R x) (T.R y) (T.R z)
    rw [T.ori]; exact h

/-- Seven points with all ordered triples counterclockwise form a convex heptagon. -/
theorem hasConvex7 {P : Finset Point} (v : Fin 7 → Point) (hm : ∀ i, v i ∈ P)
    (h : ∀ i j k : Fin 7, i < j → j < k → 0 < orient (v i) (v j) (v k)) : HasConvexNGon 7 P := by
  have hinj : Function.Injective v := by
    have key : ∀ i j : Fin 7, i < j → v i ≠ v j := by
      intro i j hij he
      by_cases hj : j < 6
      · have h1 := h i j 6 hij hj
        rw [he] at h1; simp [orient] at h1
      · have hj6 : j = 6 := by omega
        by_cases hi : 0 < i
        · have h1 := h 0 i j hi hij
          rw [he] at h1; simp [orient] at h1
          nlinarith [h1]
        · have hi0 : i = 0 := by omega
          subst hi0; subst hj6
          have h1 := h 0 1 6 (by decide) (by decide)
          rw [he] at h1; simp [orient] at h1
    intro i j he
    rcases lt_trichotomy i j with hl | hl | hl
    · exact _root_.absurd he (key i j hl)
    · exact hl
    · exact _root_.absurd he.symm (key j i hl)
  exact hasConvexNGon_of_positive_cycle (by norm_num) v hinj (Function.Embedding.refl _) hm
    (fun i j k hij hjk => h i j k hij hjk)

theorem hept_convex (T : TriRot) {P : Finset Point} {v0 v1 v2 v3 v4 v5 v6 : Point}
    (m0 : v0 ∈ P) (m1 : v1 ∈ P) (m2 : v2 ∈ P) (m3 : v3 ∈ P) (m4 : v4 ∈ P) (m5 : v5 ∈ P)
    (m6 : v6 ∈ P) (H : Hept (geo T) v0 v1 v2 v3 v4 v5 v6) : HasConvexNGon 7 P := by
  obtain ⟨h012, h013, h014, h015, h016, h023, h024, h025, h026, h034, h035, h036, h045, h046, h056,
    h123, h124, h125, h126, h134, h135, h136, h145, h146, h156, h234, h235, h236, h245, h246, h256,
    h345, h346, h356, h456⟩ := H
  apply hasConvex7 ![v0, v1, v2, v3, v4, v5, v6]
  · intro i; fin_cases i <;> assumption
  · intro i j k hij hjk
    fin_cases i <;> fin_cases j <;>
      first
      | exact _root_.absurd hij (by decide)
      | (fin_cases k <;> first | exact _root_.absurd hjk (by decide) | assumption)

/-! ### Hulls of orbits -/

/-- The three points of the orbit of `x`. -/
def orb (T : TriRot) (x : Point) : Set Point := {x, T.R x, T.R (T.R x)}

/-- The triangle of one orbit. -/
def H1 (T : TriRot) (x : Point) : Set Point := convexHull ℝ (orb T x)

/-- The hull of two orbits. -/
def H2 (T : TriRot) (x y : Point) : Set Point := convexHull ℝ (orb T x ∪ orb T y)

variable {T : TriRot}

theorem mem_orb_self (x : Point) : x ∈ orb T x := by simp [orb]

theorem orb_R (x : Point) : orb T (T.R x) = orb T x := by
  ext p; simp only [orb, T.cube, Set.mem_insert_iff, Set.mem_singleton_iff]; tauto

theorem H1_R (x : Point) : H1 T (T.R x) = H1 T x := by unfold H1; rw [orb_R]

theorem H2_comm (x y : Point) : H2 T x y = H2 T y x := by unfold H2; rw [Set.union_comm]

theorem H2_R_left (x y : Point) : H2 T (T.R x) y = H2 T x y := by
  unfold H2; rw [orb_R]

theorem convex_H1 (x : Point) : Convex ℝ (H1 T x) := convex_convexHull ℝ _
theorem convex_H2 (x y : Point) : Convex ℝ (H2 T x y) := convex_convexHull ℝ _

theorem orb_subset_H1 (x : Point) : orb T x ⊆ H1 T x := subset_convexHull ℝ _
theorem orb_subset_H2_left (x y : Point) : orb T x ⊆ H2 T x y :=
  Set.subset_union_left.trans (subset_convexHull ℝ _)
theorem orb_subset_H2_right (x y : Point) : orb T y ⊆ H2 T x y :=
  Set.subset_union_right.trans (subset_convexHull ℝ _)

theorem H1_subset_H2_left (x y : Point) : H1 T x ⊆ H2 T x y :=
  convexHull_min (orb_subset_H2_left x y) (convex_H2 x y)

theorem R_mem_hull {S : Set Point} (hS : ∀ s ∈ S, T.R s ∈ S) {z : Point}
    (hz : z ∈ convexHull ℝ S) : T.R z ∈ convexHull ℝ S := by
  have h : convexHull ℝ S ⊆ T.R ⁻¹' (convexHull ℝ S) :=
    convexHull_min (fun s hs => subset_convexHull ℝ S (hS s hs))
      ((convex_convexHull ℝ S).linear_preimage T.R)
  exact h hz

theorem orb_inv (x : Point) : ∀ s ∈ orb T x, T.R s ∈ orb T x := by
  intro s hs
  simp only [orb, Set.mem_insert_iff, Set.mem_singleton_iff] at hs ⊢
  rcases hs with rfl | rfl | rfl
  · simp
  · simp
  · simp [T.cube]

theorem R_mem_H1 {x z : Point} (hz : z ∈ H1 T x) : T.R z ∈ H1 T x :=
  R_mem_hull (orb_inv x) hz

theorem R_mem_H2 {x y z : Point} (hz : z ∈ H2 T x y) : T.R z ∈ H2 T x y := by
  apply R_mem_hull _ hz
  intro s hs
  rcases hs with hs | hs
  · exact Or.inl (orb_inv x s hs)
  · exact Or.inr (orb_inv y s hs)

theorem orb_subset_of_mem_H2 {x y z : Point} (hz : z ∈ H2 T x y) : orb T z ⊆ H2 T x y := by
  intro s hs
  simp only [orb, Set.mem_insert_iff, Set.mem_singleton_iff] at hs
  rcases hs with rfl | rfl | rfl
  · exact hz
  · exact R_mem_H2 hz
  · exact R_mem_H2 (R_mem_H2 hz)

theorem H2_subset {u v x y : Point} (hu : u ∈ H2 T x y) (hv : v ∈ H2 T x y) :
    H2 T u v ⊆ H2 T x y :=
  convexHull_min (Set.union_subset (orb_subset_of_mem_H2 hu) (orb_subset_of_mem_H2 hv))
    (convex_H2 x y)

theorem self_mem_H2_left (x y : Point) : x ∈ H2 T x y := orb_subset_H2_left x y (mem_orb_self x)
theorem self_mem_H2_right (x y : Point) : y ∈ H2 T x y := orb_subset_H2_right x y (mem_orb_self y)
theorem self_mem_H1 (x : Point) : x ∈ H1 T x := orb_subset_H1 x (mem_orb_self x)

theorem zero_mem_H1 (x : Point) : (0 : Point) ∈ H1 T x := by
  have h1 : x ∈ H1 T x := self_mem_H1 x
  have h2 : T.R x ∈ H1 T x := R_mem_H1 h1
  have h3 : T.R (T.R x) ∈ H1 T x := R_mem_H1 h2
  have hw : (1 / 2 : ℝ) • T.R x + (1 / 2 : ℝ) • T.R (T.R x) ∈ H1 T x :=
    convex_H1 x h2 h3 (by norm_num) (by norm_num) (by norm_num)
  have h := convex_H1 x h1 hw (a := 1 / 3) (b := 2 / 3) (by norm_num) (by norm_num) (by norm_num)
  have e : (1 / 3 : ℝ) • x + (2 / 3 : ℝ) • ((1 / 2 : ℝ) • T.R x + (1 / 2 : ℝ) • T.R (T.R x)) =
      (1 / 3 : ℝ) • (x + T.R x + T.R (T.R x)) := by
    rw [smul_add, smul_smul, smul_smul, smul_add, smul_add, ← add_assoc]
    norm_num
  rw [e, T.sum, smul_zero] at h
  exact h

theorem zero_mem_H2 (x y : Point) : (0 : Point) ∈ H2 T x y := H1_subset_H2_left x y (zero_mem_H1 x)

theorem nonneg_of_mem {S : Set Point} {p q x : Point} (hS : ∀ s ∈ S, 0 ≤ orient p q s)
    (hx : x ∈ convexHull ℝ S) : 0 ≤ orient p q x :=
  convexHull_min (t := {r : Point | 0 ≤ orient p q r}) hS (Suk.convex_orient_nonnegative p q) hx

theorem pos_of_mem {S : Set Point} {p q x : Point} (hS : ∀ s ∈ S, 0 < orient p q s)
    (hx : x ∈ convexHull ℝ S) : 0 < orient p q x :=
  convexHull_min (t := {r : Point | 0 < orient p q r}) hS (Suk.convex_orient_positive p q) hx

/-- Barycentric membership in a triangle. -/
theorem mem_of_tri {H : Set Point} (hH : Convex ℝ H) {p q r x : Point} (hp : p ∈ H) (hq : q ∈ H)
    (hr : r ∈ H) (h : 0 < orient p q r) (h1 : 0 ≤ orient q r x) (h2 : 0 ≤ orient r p x)
    (h3 : 0 ≤ orient p q x) : x ∈ H := by
  have hx : x ∈ convexHull ℝ ({p, q, r} : Set Point) :=
    (Suk.mem_triangle_iff_of_orient_pos p q r x h).mpr ⟨h3, h1, h2⟩
  refine convexHull_min ?_ hH hx
  intro s hs
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hs
  rcases hs with rfl | rfl | rfl <;> assumption

/-! ### The interface facts -/

theorem tpos_plane (T : TriRot) {x : Point} (h : 0 < orient 0 x (T.R x)) :
    0 < orient x (T.R x) (T.R (T.R x)) := by
  have h1 := rot_orient0 T x (T.R x)
  have h2 := rot_orient0 T (T.R x) (T.R (T.R x))
  rw [T.cube] at h2
  have e := orient_zero_sum x (T.R x) (T.R (T.R x))
  linarith

theorem tri_zero {H : Set Point} (hH : Convex ℝ H) {u v x : Point} (h0 : (0 : Point) ∈ H) (hu : u ∈ H)
    (hv : v ∈ H) (h : 0 < orient 0 u v) (h1 : ¬ 0 < orient 0 x u) (h2 : ¬ 0 < orient 0 v x)
    (h3 : ¬ 0 < orient v u x) : x ∈ H := by
  have e1 : orient 0 x u = -orient 0 u x := orient_swap 0 u x
  have e2 : orient v 0 x = -orient 0 v x := orient_swap12 0 v x
  have e3 : orient v u x = -orient u v x := orient_swap12 u v x
  rw [not_lt] at h1 h2 h3
  exact mem_of_tri hH h0 hu hv h (by linarith) (by linarith) (by linarith)

theorem tri_three (T : TriRot) {y x : Point} (h : 0 < orient 0 y (T.R y))
    (h1 : ¬ 0 < orient (T.R y) y x) (h2 : ¬ 0 < orient (T.R y) y (T.R x))
    (h3 : ¬ 0 < orient (T.R y) y (T.R (T.R x))) : x ∈ H1 T y := by
  have e1 := orient_swap12 y (T.R y) x
  have e2 := orient_swap12 y (T.R y) (T.R x)
  have e3 := orient_swap12 y (T.R y) (T.R (T.R x))
  rw [not_lt] at h1 h2 h3
  have k1 : orient (T.R y) (T.R (T.R y)) x = orient y (T.R y) (T.R (T.R x)) := by
    have := T.ori y (T.R y) (T.R (T.R x))
    rwa [T.cube] at this
  have k2 : orient (T.R (T.R y)) y x = orient y (T.R y) (T.R x) := by
    have a1 := T.ori (T.R y) (T.R (T.R y)) (T.R (T.R x))
    rw [T.cube, T.cube] at a1
    rw [a1, T.ori]
  have hy : y ∈ H1 T y := self_mem_H1 y
  refine mem_of_tri (convex_H1 y) hy (R_mem_H1 hy) (R_mem_H1 (R_mem_H1 hy)) (tpos_plane T h) ?_ ?_ ?_
  · rw [k1]; linarith
  · rw [k2]; linarith
  · linarith

theorem orb_cases {x : Point} {Q : Point → Prop} (h0 : Q x) (h1 : Q (T.R x)) (h2 : Q (T.R (T.R x))) :
    ∀ s ∈ orb T x, Q s := by
  intro s hs
  simp only [orb, Set.mem_insert_iff, Set.mem_singleton_iff] at hs
  rcases hs with rfl | rfl | rfl <;> assumption

theorem nonneg_flip {p q s : Point} (h : ¬ 0 < orient q p s) : 0 ≤ orient p q s := by
  have e := orient_swap12 p q s
  rw [not_lt] at h
  linarith

theorem flip_nonneg {p q s : Point} (h : 0 ≤ orient p q s) : ¬ 0 < orient q p s := by
  have e := orient_swap12 p q s
  rw [not_lt]
  linarith

theorem ray_plane (T : TriRot) {c x y : Point} (xc : 0 < orient 0 x (T.R c))
    (yc : 0 < orient 0 y (T.R c)) (h1 : ¬ 0 < orient 0 x y) (h2 : ¬ 0 < orient 0 y x) :
    x ∈ H1 T y ∨ y ∈ H1 T x := by
  have e : orient 0 y x = -orient 0 x y := orient_swap 0 x y
  have h0 : orient 0 x y = 0 := by rw [not_lt] at h1 h2; linarith
  have main : ∀ {x y : Point}, orient 0 x y = 0 → 0 < orient 0 x (T.R c) → 0 < orient 0 y (T.R c) →
      orient 0 x (T.R c) ≤ orient 0 y (T.R c) → x ∈ H1 T y := by
    intro x y h0 xc yc hle
    have hD : orient 0 y (T.R c) ≠ 0 := ne_of_gt yc
    have hx : x = (orient 0 x (T.R c) / orient 0 y (T.R c)) • y := by
      have hh : x 0 * y 1 - x 1 * y 0 = 0 := by
        have := h0
        simp only [orient, Pi.zero_apply] at this
        linarith
      funext i
      rw [Pi.smul_apply, smul_eq_mul, div_mul_eq_mul_div, eq_div_iff hD]
      fin_cases i
      · change x 0 * orient 0 y (T.R c) = orient 0 x (T.R c) * y 0
        simp only [orient, Pi.zero_apply]
        linear_combination (-(T.R c 0)) * hh
      · change x 1 * orient 0 y (T.R c) = orient 0 x (T.R c) * y 1
        simp only [orient, Pi.zero_apply]
        linear_combination (-(T.R c 1)) * hh
    have ht1 : orient 0 x (T.R c) / orient 0 y (T.R c) ≤ 1 := (div_le_one yc).mpr hle
    have ht0 : 0 ≤ orient 0 x (T.R c) / orient 0 y (T.R c) := div_nonneg xc.le yc.le
    have hmem := convex_H1 (T := T) y (self_mem_H1 y) (zero_mem_H1 y) ht0 (sub_nonneg.mpr ht1)
      (by ring)
    rw [smul_zero, add_zero, ← hx] at hmem
    exact hmem
  rcases le_total (orient 0 x (T.R c)) (orient 0 y (T.R c)) with hl | hl
  · exact Or.inl (main h0 xc yc hl)
  · exact Or.inr (main (by rw [e, h0, neg_zero]) yc xc hl)

theorem orient_next (T : TriRot) (c v : Point) :
    orient 0 c (T.R v) = orient 0 v (T.R c) - orient 0 c v := by
  have s0 : v 0 + T.R v 0 + T.R (T.R v) 0 = 0 := by
    have := congrFun (T.sum v) 0; simpa using this
  have s1 : v 1 + T.R v 1 + T.R (T.R v) 1 = 0 := by
    have := congrFun (T.sum v) 1; simpa using this
  have r1 : orient 0 (T.R c) v = orient 0 c (T.R (T.R v)) := by
    have := rot_orient0 T c (T.R (T.R v))
    rwa [T.cube] at this
  have k : orient 0 c v + orient 0 c (T.R v) + orient 0 c (T.R (T.R v)) = 0 := by
    simp only [orient, Pi.zero_apply]
    linear_combination c 0 * s1 - c 1 * s0
  have k2 : orient 0 (T.R c) v = -orient 0 v (T.R c) := orient_swap 0 v (T.R c)
  linarith

theorem orient_basis (c v w d : Point) :
    orient 0 c d * orient 0 v w = orient 0 v d * orient 0 c w - orient 0 c v * orient 0 w d := by
  simp only [orient, Pi.zero_apply]; ring

/-- Every noncentral orbit has a representative in the half-open sector from `c` to `R c`. -/
theorem sect_plane (T : TriRot) {c x : Point} (hc : 0 < orient 0 c (T.R c)) (hx : 0 < orient 0 x (T.R x)) :
    ∃ x', (x' = x ∨ x' = T.R x ∨ x' = T.R (T.R x)) ∧ ¬ 0 < orient 0 x' c ∧ 0 < orient 0 x' (T.R c) := by
  have n0 := orient_next T c x
  have n1 := orient_next T c (T.R x)
  have n2 := orient_next T c (T.R (T.R x))
  rw [T.cube] at n2
  have b1 := orient_basis c x (T.R x) (T.R c)
  have w0 : orient 0 x c = -orient 0 c x := orient_swap 0 c x
  have w1 : orient 0 (T.R x) c = -orient 0 c (T.R x) := orient_swap 0 c (T.R x)
  have w2 : orient 0 (T.R (T.R x)) c = -orient 0 c (T.R (T.R x)) := orient_swap 0 c (T.R (T.R x))
  have hsum : orient 0 c x + orient 0 c (T.R x) + orient 0 c (T.R (T.R x)) = 0 := by
    have r1 : orient 0 (T.R c) x = orient 0 c (T.R (T.R x)) := by
      have := rot_orient0 T c (T.R (T.R x))
      rwa [T.cube] at this
    have k2 : orient 0 (T.R c) x = -orient 0 x (T.R c) := orient_swap 0 x (T.R c)
    linarith
  have hprod : 0 < orient 0 c (T.R c) * orient 0 x (T.R x) := mul_pos hc hx
  by_cases h2 : orient 0 c (T.R (T.R x)) < 0
  · by_cases h0 : 0 ≤ orient 0 c x
    · exact ⟨x, Or.inl rfl, by rw [w0, not_lt]; linarith, by linarith⟩
    · rw [not_le] at h0
      exact ⟨T.R x, Or.inr (Or.inl rfl), by rw [w1, not_lt]; linarith, by linarith⟩
  · rw [not_lt] at h2
    by_cases h1 : orient 0 c (T.R x) < 0
    · exact ⟨T.R (T.R x), Or.inr (Or.inr rfl), by rw [w2, not_lt]; linarith, by linarith⟩
    · rw [not_lt] at h1
      by_cases h0 : orient 0 c x < 0
      · exact ⟨T.R x, Or.inr (Or.inl rfl), by rw [w1, not_lt]; linarith, by linarith⟩
      · rw [not_lt] at h0
        exfalso
        have z0 : orient 0 c x = 0 := by linarith
        have z1 : orient 0 c (T.R x) = 0 := by linarith
        rw [z0, z1, mul_zero, zero_mul, sub_zero] at b1
        rw [b1] at hprod
        exact lt_irrefl 0 hprod

theorem next_plane (T : TriRot) {c v w : Point} (hc : 0 < orient 0 c (T.R c))
    (cv : 0 < orient 0 c v) (vc : 0 < orient 0 v (T.R c)) (wc : 0 < orient 0 w (T.R c))
    (vw : 0 < orient 0 v w) : 0 < orient 0 w (T.R v) := by
  have s0 : v 0 + T.R v 0 + T.R (T.R v) 0 = 0 := by
    have := congrFun (T.sum v) 0; simpa using this
  have s1 : v 1 + T.R v 1 + T.R (T.R v) 1 = 0 := by
    have := congrFun (T.sum v) 1; simpa using this
  have r1 : orient 0 (T.R c) v = orient 0 c (T.R (T.R v)) := by
    have := rot_orient0 T c (T.R (T.R v))
    rwa [T.cube] at this
  have e1 : orient 0 c (T.R v) = orient 0 v (T.R c) - orient 0 c v := by
    have k : orient 0 c v + orient 0 c (T.R v) + orient 0 c (T.R (T.R v)) = 0 := by
      simp only [orient, Pi.zero_apply]
      linear_combination c 0 * s1 - c 1 * s0
    have k2 : orient 0 (T.R c) v = -orient 0 v (T.R c) := orient_swap 0 v (T.R c)
    linarith
  have e2 : orient 0 (T.R c) (T.R v) = orient 0 c v := rot_orient0 T c v
  have e3 : orient 0 c (T.R c) * orient 0 w (T.R v) =
      orient 0 w (T.R c) * orient 0 c (T.R v) + orient 0 c w * orient 0 (T.R c) (T.R v) := by
    simp only [orient, Pi.zero_apply]; ring
  have e4 : orient 0 c (T.R c) * orient 0 v w =
      orient 0 v (T.R c) * orient 0 c w - orient 0 c v * orient 0 w (T.R c) := by
    simp only [orient, Pi.zero_apply]; ring
  rw [e1, e2] at e3
  generalize orient 0 c (T.R c) = N at *
  generalize orient 0 w (T.R v) = t at *
  generalize orient 0 v (T.R c) = α at *
  generalize orient 0 c v = β at *
  generalize orient 0 w (T.R c) = γ at *
  generalize orient 0 c w = δ at *
  generalize orient 0 v w = m at *
  have e5 : α * N * t = γ * (α * α - α * β + β * β) + β * (N * m) := by
    rw [e4]
    linear_combination α * e3
  have p1 : 0 < α * α - α * β + β * β := by nlinarith [sq_nonneg (α - β), mul_pos vc cv]
  have p2 : 0 < α * N * t := by
    rw [e5]
    exact add_pos (mul_pos wc p1) (mul_pos cv (mul_pos hc vw))
  exact pos_of_mul_pos_right p2 (le_of_lt (mul_pos vc hc))

/-- An orbit inside the triangle `0, a, b` cannot contain a point that is outside the triangles of `a` and `b`. -/
theorem opp_plane (T : TriRot) {a b x y : Point} (h1 : 0 < orient 0 a x) (h2 : 0 < orient 0 x b)
    (h3 : 0 < orient a b x) (h4 : 0 < orient a y (T.R a)) (h5 : 0 < orient b y (T.R b)) :
    0 < orient x y (T.R x) := by
  have Qn : ∀ z : Point, 0 ≤ orient 0 z (T.R z) := by
    intro z
    by_cases hz : z = 0
    · subst hz
      simp [orient]
    · exact (T.pos z hz).le
  obtain ⟨q, hq⟩ : ∃ q, q = orient 0 a x := ⟨_, rfl⟩
  obtain ⟨p, hp⟩ : ∃ p, p = orient 0 x b := ⟨_, rfl⟩
  obtain ⟨r, hr⟩ : ∃ r, r = orient a b x := ⟨_, rfl⟩
  have x0 : (p + q + r) * x 0 = p * a 0 + q * b 0 := by
    rw [hp, hq, hr]; simp only [orient, Pi.zero_apply]; ring
  have x1 : (p + q + r) * x 1 = p * a 1 + q * b 1 := by
    rw [hp, hq, hr]; simp only [orient, Pi.zero_apply]; ring
  have xv : (p + q + r) • x = p • a + q • b := by
    funext i
    fin_cases i
    · simpa using x0
    · simpa using x1
  have Rv : (p + q + r) • T.R x = p • T.R a + q • T.R b := by
    rw [← map_smul, xv, map_add, map_smul, map_smul]
  have rx0 : (p + q + r) * T.R x 0 = p * T.R a 0 + q * T.R b 0 := by
    have := congrFun Rv 0; simpa using this
  have rx1 : (p + q + r) * T.R x 1 = p * T.R a 1 + q * T.R b 1 := by
    have := congrFun Rv 1; simpa using this
  have hab := Qn (a - b)
  have ha := Qn a
  have hb := Qn b
  rw [map_sub] at hab
  rw [← hq] at h1
  rw [← hp] at h2
  rw [← hr] at h3
  have hD : 0 < p + q + r := by linarith
  have key : (p + q + r) * (p + q + r) * orient x y (T.R x) =
      (p + q + r) * (p * orient a y (T.R a) + q * orient b y (T.R b)) +
      r * (p * orient 0 a (T.R a) + q * orient 0 b (T.R b)) +
      p * q * orient 0 (a - b) (T.R a - T.R b) := by
    have e : (p + q + r) * (p + q + r) * orient x y (T.R x) =
        ((p + q + r) * y 0 - (p + q + r) * x 0) * ((p + q + r) * T.R x 1 - (p + q + r) * x 1) -
        ((p + q + r) * y 1 - (p + q + r) * x 1) * ((p + q + r) * T.R x 0 - (p + q + r) * x 0) := by
      unfold orient; ring
    rw [e, x0, x1, rx0, rx1]
    simp only [orient, Pi.zero_apply, Pi.sub_apply]
    ring
  have hpos : 0 < (p + q + r) * (p + q + r) * orient x y (T.R x) := by
    rw [key]
    have t1 : 0 < (p + q + r) * (p * orient a y (T.R a) + q * orient b y (T.R b)) :=
      mul_pos hD (add_pos (mul_pos h2 h4) (mul_pos h1 h5))
    have t2 : 0 ≤ r * (p * orient 0 a (T.R a) + q * orient 0 b (T.R b)) :=
      mul_nonneg h3.le (add_nonneg (mul_nonneg h2.le ha) (mul_nonneg h1.le hb))
    have t3 : 0 ≤ p * q * orient 0 (a - b) (T.R a - T.R b) :=
      mul_nonneg (mul_nonneg h2.le h1.le) hab
    linarith
  exact pos_of_mul_pos_right hpos (mul_pos hD hD).le

/-- The plane, a finite invariant set in general position without convex heptagon, as a `HullGeo`. -/
def hullGeo (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P) (hR : ∀ p ∈ P, T.R p ∈ P)
    (h7 : ¬ HasConvexNGon 7 P) : HullGeo Point where
  toGeo := geo T
  mem := fun x => x ∈ P
  memR := fun h => hR _ h
  gp := by
    intro x y z hx hy hz n1 n2 n3
    have hne := (generalPosition_iff_orient_ne_zero P).mp hgp x hx y hy z hz n1 n2 n3
    rcases lt_or_gt_of_ne hne with h | h
    · right
      change 0 < orient x z y
      rw [orient_swap]; linarith
    · left; exact h
  no7 := by
    intro v0 v1 v2 v3 v4 v5 v6 m0 m1 m2 m3 m4 m5 m6 H
    exact h7 (hept_convex T m0 m1 m2 m3 m4 m5 m6 H)
  npos := fun h => T.pos _ h
  tpos := fun h => tpos_plane T h
  In1 := fun x z => z ∈ H1 T x
  In2 := fun x y z => z ∈ H2 T x y
  in1_R := fun h => R_mem_H1 h
  in2_R := fun h => R_mem_H2 h
  in2_left := fun x y => self_mem_H2_left x y
  in2_right := fun x y => self_mem_H2_right x y
  in2_swap := fun {x y z} h => by
    change z ∈ H2 T y x
    rw [H2_comm]; exact h
  in2_mono := fun hu hv hz => H2_subset hu hv hz
  in2_rot := fun {x y z} h => by
    change z ∈ H2 T (T.R x) y at h
    rw [H2_R_left] at h; exact h
  in1_rot := fun {x z} h => by
    change z ∈ H1 T (T.R x) at h
    rw [H1_R] at h; exact h
  in2_self := fun {x z} h => by
    change z ∈ H2 T x x at h
    unfold H2 at h
    rw [Set.union_self] at h
    exact h
  in1_in2 := fun h => H1_subset_H2_left _ _ h
  tri2 := fun {u v _} h h1 h2 h3 =>
    tri_zero (convex_H2 u v) (zero_mem_H2 u v) (self_mem_H2_left u v) (self_mem_H2_right u v) h h1 h2 h3
  tri1 := fun {y _} h h1 h2 h3 =>
    tri_zero (convex_H1 y) (zero_mem_H1 y) (self_mem_H1 y) (R_mem_H1 (self_mem_H1 y)) h h1 h2 h3
  tri3 := fun h h1 h2 h3 => tri_three T h h1 h2 h3
  half2 := by
    intro p q x y z h1 h2 h3 h4 h5 h6 hz
    refine flip_nonneg (nonneg_of_mem (S := orb T x ∪ orb T y) ?_ hz)
    intro s hs
    rcases hs with hs | hs
    · exact orb_cases (T := T) (Q := fun s => 0 ≤ orient p q s) (nonneg_flip h1) (nonneg_flip h2) (nonneg_flip h3) s hs
    · exact orb_cases (T := T) (Q := fun s => 0 ≤ orient p q s) (nonneg_flip h4) (nonneg_flip h5) (nonneg_flip h6) s hs
  half2s := by
    intro p q x y z h1 h2 h3 h4 h5 h6 hz
    refine pos_of_mem (S := orb T x ∪ orb T y) ?_ hz
    intro s hs
    rcases hs with hs | hs
    · exact orb_cases (T := T) (Q := fun s => 0 < orient p q s) h1 h2 h3 s hs
    · exact orb_cases (T := T) (Q := fun s => 0 < orient p q s) h4 h5 h6 s hs
  half1 := by
    intro p q x z h1 h2 h3 hz
    refine flip_nonneg (nonneg_of_mem (S := orb T x) ?_ hz)
    exact orb_cases (T := T) (Q := fun s => 0 ≤ orient p q s) (nonneg_flip h1) (nonneg_flip h2) (nonneg_flip h3)
  ray := fun xc yc h1 h2 => ray_plane T xc yc h1 h2
  sect := fun hc hx => sect_plane T hc hx
  next := fun hc cv vc _ wc vw => next_plane T hc cv vc wc vw
  opp := fun h1 h2 h3 h4 h5 => opp_plane T h1 h2 h3 h4 h5

#print axioms hullGeo

end ErdosSzekeres.CapOrbit
