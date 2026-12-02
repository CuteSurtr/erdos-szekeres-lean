import CapExtra
import CapPlane
import Mathlib.Data.Real.Sqrt
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# At most eight external orbits: statements for actual planar point sets

`T120` is the rotation through one third of a turn about the origin. All statements are first proved for an arbitrary
`TriRot` (a linear map with the listed properties) and then specialised.
-/

namespace ErdosSzekeres.CapOrbit

open ErdosSzekeres

/-! ### The rotation through a third of a turn -/

/-- The rotation through 120 degrees about the origin, with matrix rows `(-1/2, -√3/2)` and `(√3/2, -1/2)`. -/
noncomputable def rot120 : Point →ₗ[ℝ] Point where
  toFun p := ![-(1 / 2) * p 0 - (√3 / 2) * p 1, (√3 / 2) * p 0 - (1 / 2) * p 1]
  map_add' := by
    intro p q
    funext i
    fin_cases i
    · change -(1 / 2) * (p 0 + q 0) - (√3 / 2) * (p 1 + q 1) =
        (-(1 / 2) * p 0 - (√3 / 2) * p 1) + (-(1 / 2) * q 0 - (√3 / 2) * q 1)
      ring
    · change (√3 / 2) * (p 0 + q 0) - (1 / 2) * (p 1 + q 1) =
        ((√3 / 2) * p 0 - (1 / 2) * p 1) + ((√3 / 2) * q 0 - (1 / 2) * q 1)
      ring
  map_smul' := by
    intro c p
    funext i
    fin_cases i
    · change -(1 / 2) * (c * p 0) - (√3 / 2) * (c * p 1) = c * (-(1 / 2) * p 0 - (√3 / 2) * p 1)
      ring
    · change (√3 / 2) * (c * p 0) - (1 / 2) * (c * p 1) = c * ((√3 / 2) * p 0 - (1 / 2) * p 1)
      ring

theorem rot120_zero (p : Point) : rot120 p 0 = -(1 / 2) * p 0 - (√3 / 2) * p 1 := rfl
theorem rot120_one (p : Point) : rot120 p 1 = (√3 / 2) * p 0 - (1 / 2) * p 1 := rfl

theorem sqrt3_sq : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)

/-- The rotation through 120 degrees as a `TriRot`. -/
noncomputable def T120 : TriRot where
  R := rot120
  cube := by
    intro x
    have h3 := sqrt3_sq
    funext i
    fin_cases i
    · change rot120 (rot120 (rot120 x)) 0 = x 0
      simp only [rot120_zero, rot120_one]
      linear_combination (3 / 8 * x 0 + √3 / 8 * x 1) * h3
    · change rot120 (rot120 (rot120 x)) 1 = x 1
      simp only [rot120_zero, rot120_one]
      linear_combination (-(√3 / 8) * x 0 + 3 / 8 * x 1) * h3
  sum := by
    intro x
    have h3 := sqrt3_sq
    funext i
    fin_cases i
    · change x 0 + rot120 x 0 + rot120 (rot120 x) 0 = 0
      simp only [rot120_zero, rot120_one]
      linear_combination (-(1 / 4) * x 0) * h3
    · change x 1 + rot120 x 1 + rot120 (rot120 x) 1 = 0
      simp only [rot120_zero, rot120_one]
      linear_combination (-(1 / 4) * x 1) * h3
  ori := by
    intro x y z
    have h3 := sqrt3_sq
    simp only [orient, rot120_zero, rot120_one]
    linear_combination (1 / 4 * ((y 0 - x 0) * (z 1 - x 1) - (y 1 - x 1) * (z 0 - x 0))) * h3
  pos := by
    intro x hx
    have hs : 0 < √3 := Real.sqrt_pos.mpr (by norm_num)
    have e : orient 0 x (rot120 x) = √3 / 2 * (x 0 * x 0 + x 1 * x 1) := by
      simp only [orient, Pi.zero_apply, rot120_zero, rot120_one]
      ring
    rw [e]
    apply mul_pos (by linarith)
    by_contra hn
    rw [not_lt] at hn
    apply hx
    have h0 : x 0 * x 0 = 0 := by nlinarith [mul_self_nonneg (x 0), mul_self_nonneg (x 1)]
    have h1 : x 1 * x 1 = 0 := by nlinarith [mul_self_nonneg (x 0), mul_self_nonneg (x 1)]
    funext i
    fin_cases i
    · exact mul_self_eq_zero.mp h0
    · exact mul_self_eq_zero.mp h1

/-! ### Opposite caps (no convexity hypothesis on the set) -/

/-- **Opposite caps are incomparable.** No point set and no exclusion of heptagons is involved. -/
theorem opposite_caps_incomparable (T : TriRot) {a b x y : Point} (na : a ≠ 0) (nb : b ≠ 0)
    (hab : Hx (geo T) a b) (hx : Ccap (geo T) a b x) (hy : Dcap (geo T) a b y) :
    y ∉ H1 T x ∧ x ∉ H1 T y := by
  have sx := ccap_sector (geo T) (T.pos a na) (T.pos b nb) hab hx
  have sy := dcap_sector (geo T) (T.pos a na) (T.pos b nb) hab hy
  have xz : x ≠ 0 := by
    intro e; have h := sx.1; rw [e] at h; simp [geo, orient] at h
  have yz : y ≠ 0 := by
    intro e; have h := sy.1; rw [e] at h; simp [geo, orient] at h
  have out : ∀ {u w : Point}, u ≠ 0 → 0 < orient u w (T.R u) → w ∉ H1 T u := by
    intro u w hu h hw
    have tp := tpos_plane T (T.pos u hu)
    have k : 0 ≤ orient u (T.R u) w := by
      refine nonneg_of_mem (S := orb T u) ?_ hw
      refine orb_cases (T := T) (Q := fun s => 0 ≤ orient u (T.R u) s) ?_ ?_ tp.le
      · exact le_of_eq (by unfold orient; ring)
      · exact le_of_eq (by unfold orient; ring)
    rw [orient_swap] at h
    linarith
  constructor
  · exact out xz (opp_plane T sx.1 sx.2 hx.c1 hy.d3 hy.d2)
  · have h1 : 0 < orient b (T.R x) (T.R b) :=
      (geo T).c ((geo T).rotP rfl ((geo T).cube b).symm rfl hx.c3 :
        (geo T).Pos ((geo T).R b) b ((geo T).R x))
    have h2 : 0 < orient (T.R a) (T.R x) (T.R (T.R a)) := (geo T).rotP rfl rfl rfl hx.c2
    have h3 := opp_plane T (a := b) (b := T.R a) (x := y) (y := T.R x) sy.1 sy.2 hy.d1 h1 h2
    exact fun h => out yz h3 (R_mem_H1 h)

/-! ### The main theorem -/

open Classical in
/-- The orbit of `x` as a finite set. -/
noncomputable def orbF (T : TriRot) (x : Point) : Finset Point := {x, T.R x, T.R (T.R x)}

theorem orbF_rot (T : TriRot) {x x' : Point} (h : Rot (geo T) x x') : orbF T x = orbF T x' := by
  classical
  rcases h with rfl | rfl | rfl
  · rfl
  · change orbF T x = orbF T (T.R x)
    ext p
    simp only [orbF, T.cube, Finset.mem_insert, Finset.mem_singleton]
    tauto
  · change orbF T x = orbF T (T.R (T.R x))
    ext p
    simp only [orbF, T.cube, Finset.mem_insert, Finset.mem_singleton]
    tauto

/-- `x` is external to the orbit triangles of `a` and `b`: inside the hull of the two orbits, in neither triangle. -/
def External (T : TriRot) (a b x : Point) : Prop := x ∈ H2 T a b ∧ x ∉ H1 T a ∧ x ∉ H1 T b

open Classical in
/-- **At most eight external orbits.** Let `P` be a finite set in general position, invariant under `T` and without
convex heptagon, and let the orbits of `a, b ∈ P` be incomparable (neither point lies in the triangle of the other
orbit). Then at most eight orbits of `P` are external to the two triangles. -/
theorem external_orbits_le_eight (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, T.R p ∈ P) (h7 : ¬ HasConvexNGon 7 P) {a b : Point} (ha : a ∈ P) (hb : b ∈ P)
    (hab : b ∉ H1 T a) (hba : a ∉ H1 T b) :
    ((P.filter (fun x => External T a b x)).image (orbF T)).card ≤ 8 := by
  have na : a ≠ 0 := fun e => hba (by rw [e]; exact zero_mem_H1 b)
  have nb : b ≠ 0 := fun e => hab (by rw [e]; exact zero_mem_H1 a)
  obtain ⟨b', hr, K⟩ := config_of_incomp (G := hullGeo T P hgp hR h7) (a := a) (b := b) ha hb
    (T.pos a na) (T.pos b nb) ⟨hab, hba⟩
  let E : Finset Point := P.filter (fun x => Ext (hullGeo T P hgp hR h7) a b' x)
  have hE : E.card ≤ 8 := by
    have h := ext_list_le_eight K E.toList E.nodup_toList (fun x hx => by
      have hx' : x ∈ E := by simpa using hx
      exact (Finset.mem_filter.mp hx').2)
    simpa using h
  have hsub : (P.filter (fun x => External T a b x)).image (orbF T) ⊆ E.image (orbF T) := by
    intro o ho
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp ho
    obtain ⟨hxP, h2, hxa, hxb⟩ := Finset.mem_filter.mp hx
    have h2' : (hullGeo T P hgp hR h7).In2 a b' x := hr.symm.in2_r h2
    have hxb' : ¬ (hullGeo T P hgp hR h7).In1 b' x := fun k => hxb (hr.in1_l k)
    obtain ⟨x', hrx, hxE⟩ := ext_of_external K hxP h2' hxa hxb'
    refine Finset.mem_image.mpr ⟨x', Finset.mem_filter.mpr ⟨K.memE hxE, hxE⟩, ?_⟩
    exact (orbF_rot T hrx).symm
  exact (Finset.card_le_card hsub).trans (Finset.card_image_le.trans hE)

open Classical in
/-- Point form: at most twenty-four points are external. -/
theorem external_points_le (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, T.R p ∈ P) (h7 : ¬ HasConvexNGon 7 P) {a b : Point} (ha : a ∈ P) (hb : b ∈ P)
    (hab : b ∉ H1 T a) (hba : a ∉ H1 T b) :
    (P.filter (fun x => External T a b x)).card ≤ 24 := by
  have h8 := external_orbits_le_eight T P hgp hR h7 ha hb hab hba
  have hsub : P.filter (fun x => External T a b x) ⊆
      ((P.filter (fun x => External T a b x)).image (orbF T)).biUnion id := by
    intro x hx
    refine Finset.mem_biUnion.mpr ⟨orbF T x, Finset.mem_image_of_mem _ hx, ?_⟩
    simp [orbF]
  have h3 : ∀ o ∈ (P.filter (fun x => External T a b x)).image (orbF T), (id o).card ≤ 3 := by
    intro o ho
    obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp ho
    exact Finset.card_le_three
  have h := (Finset.card_le_card hsub).trans (Finset.card_biUnion_le_card_mul _ _ 3 h3)
  omega

/-- **Antichains.** A family of pairwise incomparable noncentral orbits of a heptagon-free set has at most eight
members (`S` contains one point of each orbit). -/
theorem antichain_orbits_le_eight (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, T.R p ∈ P) (h7 : ¬ HasConvexNGon 7 P) (S : Finset Point) (hS : S ⊆ P)
    (h0 : (0 : Point) ∉ S) (hinc : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → y ∉ H1 T x) : S.card ≤ 8 := by
  have hl := antichain_le_eight (G := hullGeo T P hgp hR h7) S.toList
    (fun x hx => by
      have hx' : x ∈ S := by simpa using hx
      exact ⟨hS hx', T.pos x (fun e => h0 (by rw [← e]; exact hx'))⟩)
    (by
      refine List.Pairwise.imp_of_mem (R := (· ≠ ·)) ?_ S.nodup_toList
      intro x y hx hy hne
      have hx' : x ∈ S := by simpa using hx
      have hy' : y ∈ S := by simpa using hy
      exact ⟨hinc x hx' y hy' hne, hinc y hy' x hx' (Ne.symm hne)⟩)
  simpa using hl

open Classical in
/-- The main theorem for the rotation through 120 degrees about the origin. -/
theorem external_orbits_rot120 (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, rot120 p ∈ P) (h7 : ¬ HasConvexNGon 7 P) {a b : Point} (ha : a ∈ P) (hb : b ∈ P)
    (hab : b ∉ H1 T120 a) (hba : a ∉ H1 T120 b) :
    ((P.filter (fun x => External T120 a b x)).image (orbF T120)).card ≤ 8 :=
  external_orbits_le_eight T120 P hgp hR h7 ha hb hab hba

#print axioms hullGeo
#print axioms T120
#print axioms opposite_caps_incomparable
#print axioms external_orbits_le_eight
#print axioms external_points_le
#print axioms antichain_orbits_le_eight
#print axioms external_orbits_rot120

end ErdosSzekeres.CapOrbit
