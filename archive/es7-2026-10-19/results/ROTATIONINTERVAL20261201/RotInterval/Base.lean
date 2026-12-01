import ErdosSzekeres.Basic
import ErdosSzekeres.OrientationGeometry
import ErdosSzekeres.Suk.PairSupports
import ErdosSzekeres.Suk.TriangleMembership
import Mathlib.Analysis.Convex.Independent
import Mathlib.Analysis.Convex.KreinMilman
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Dynamics.PeriodicPts.Defs
import RotInterval.Order

/-!
# Orbits, rotations, hull vertices

The definitions `orbitFS`, `Invariant`, `hullVerts`, `rotAbout`, `polar` and the basic lemmas about
them are copied verbatim from the public file `LayerLemma.lean` of the project (record LAYERLEAN) and
from the polar helper lemmas of the sixfold formalization (record ENCBLEAN); those files are not
importable modules.  New material starts with the section "Whole-orbit hulls".
-/

namespace ErdosSzekeres.RotationInterval

open Function Complex

/-! ## 1. Orbits of a map with a fixed period (from `SYMLEAN`) -/

section Orbits

variable {α : Type*} [DecidableEq α]

/-- The forward orbit `{x, f x, …, f^[p-1] x}` as a finset. -/
def orbitFS (f : α → α) (p : ℕ) (x : α) : Finset α :=
  (Finset.range p).image (fun i => f^[i] x)

omit [DecidableEq α] in
theorem iterate_mem {f : α → α} {S : Finset α} (hinv : ∀ y ∈ S, f y ∈ S) {x : α}
    (hx : x ∈ S) : ∀ i, f^[i] x ∈ S
  | 0 => hx
  | i + 1 => by
    rw [iterate_succ_apply']
    exact hinv _ (iterate_mem hinv hx i)

theorem mem_orbitFS_self {f : α → α} {p : ℕ} (hp : 0 < p) (x : α) : x ∈ orbitFS f p x :=
  Finset.mem_image.2 ⟨0, Finset.mem_range.2 hp, rfl⟩

theorem orbitFS_subset {f : α → α} {p : ℕ} {S : Finset α} (hinv : ∀ y ∈ S, f y ∈ S) {x : α}
    (hx : x ∈ S) : orbitFS f p x ⊆ S := by
  intro y hy
  obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hy
  exact iterate_mem hinv hx i

theorem orbitFS_invariant {f : α → α} {p : ℕ} (hp : 0 < p) {x : α} (hper : f^[p] x = x) :
    ∀ y ∈ orbitFS f p x, f y ∈ orbitFS f p x := by
  intro y hy
  obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hy
  rw [Finset.mem_range] at hi
  rw [← iterate_succ_apply' f i x]
  by_cases h : i + 1 < p
  · exact Finset.mem_image.2 ⟨i + 1, Finset.mem_range.2 h, rfl⟩
  · have hip : i.succ = p := by omega
    rw [hip, hper]
    exact mem_orbitFS_self hp x

theorem card_orbitFS_of_minimalPeriod {f : α → α} {p : ℕ} {x : α}
    (hmin : minimalPeriod f x = p) : (orbitFS f p x).card = p := by
  unfold orbitFS
  rw [Finset.card_image_of_injOn, Finset.card_range]
  intro i hi j hj hij
  have hinj := iterate_injOn_Iio_minimalPeriod (f := f) (x := x)
  rw [hmin] at hinj
  exact hinj (by simpa using hi) (by simpa using hj) hij

/-- Two orbits of points of period `p` are equal or disjoint: a point of `orbitFS f p x` that lies
in the orbit of `y` forces `y` into the orbit of `x`. -/
theorem mem_orbitFS_of_not_disjoint {f : α → α} {p : ℕ} (hp : 0 < p) {x y : α}
    (hx : f^[p] x = x) (hy : f^[p] y = y)
    (h : ¬ Disjoint (orbitFS f p x) (orbitFS f p y)) : y ∈ orbitFS f p x := by
  obtain ⟨z, hzx, hzy⟩ := Finset.not_disjoint_iff.1 h
  obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hzy
  rw [Finset.mem_range] at hj
  have hback : f^[p - j] (f^[j] y) = y := by
    rw [← iterate_add_apply, Nat.sub_add_cancel hj.le, hy]
  rw [← hback]
  exact iterate_mem (orbitFS_invariant hp hx) hzx (p - j)

end Orbits

/-- `f` maps `S` into itself. -/
def Invariant (f : Point → Point) (S : Finset Point) : Prop := ∀ p ∈ S, f p ∈ S

/-! ## 2. Vertices of the convex hull of a finite set -/

open scoped Classical in
/-- The vertices of `conv S`: the points of `S` that are not in the convex hull of the others. -/
noncomputable def hullVerts (S : Finset Point) : Finset Point :=
  S.filter (fun x => x ∉ convexHull ℝ ((S : Set Point) \ {x}))

theorem mem_hullVerts {S : Finset Point} {x : Point} :
    x ∈ hullVerts S ↔ x ∈ S ∧ x ∉ convexHull ℝ ((S : Set Point) \ {x}) := by
  simp only [hullVerts, Finset.mem_filter]

theorem hullVerts_subset (S : Finset Point) : hullVerts S ⊆ S := fun _ hx => (mem_hullVerts.1 hx).1

/-- The hull vertices are in convex position. -/
theorem convexPosition_hullVerts (S : Finset Point) : ConvexPosition (hullVerts S) := by
  unfold ConvexPosition
  rw [convexIndependent_set_iff_notMem_convexHull_diff]
  intro x hx hmem
  have hx' := mem_hullVerts.1 hx
  refine hx'.2 (convexHull_mono ?_ hmem)
  exact Set.diff_subset_diff_left (by exact_mod_cast hullVerts_subset S)

/-- Every extreme point of `conv S` is a hull vertex. -/
theorem extreme_mem_hullVerts {S : Finset Point} {x : Point}
    (hx : x ∈ (convexHull ℝ (S : Set Point)).extremePoints ℝ) : x ∈ hullVerts S := by
  have hxS : x ∈ (S : Set Point) := extremePoints_convexHull_subset hx
  rw [(convex_convexHull ℝ _).mem_extremePoints_iff_convex_diff] at hx
  refine mem_hullVerts.2 ⟨hxS, fun hmem => ?_⟩
  have hsub : convexHull ℝ ((S : Set Point) \ {x}) ⊆ convexHull ℝ (S : Set Point) \ {x} :=
    convexHull_min (Set.diff_subset_diff_left (subset_convexHull ℝ _)) hx.2
  exact (hsub hmem).2 rfl

theorem hullVerts_nonempty {S : Finset Point} (hS : S.Nonempty) : (hullVerts S).Nonempty := by
  have hcomp : IsCompact (convexHull ℝ (S : Set Point)) := S.finite_toSet.isCompact_convexHull
  have hne : (convexHull ℝ (S : Set Point)).Nonempty := convexHull_nonempty_iff.2 hS
  obtain ⟨e, he⟩ := hcomp.extremePoints_nonempty hne
  exact ⟨e, extreme_mem_hullVerts he⟩

/-- Every point of `S` lies in the convex hull of the hull vertices (Krein–Milman). -/
theorem subset_convexHull_hullVerts (S : Finset Point) :
    (S : Set Point) ⊆ convexHull ℝ (hullVerts S : Set Point) := by
  have hcomp : IsCompact (convexHull ℝ (S : Set Point)) := S.finite_toSet.isCompact_convexHull
  have hKM := closure_convexHull_extremePoints hcomp (convex_convexHull ℝ (S : Set Point))
  have hclosed : IsClosed (convexHull ℝ (hullVerts S : Set Point)) :=
    (hullVerts S).finite_toSet.isCompact_convexHull.isClosed
  have hext : (convexHull ℝ (S : Set Point)).extremePoints ℝ ⊆ (hullVerts S : Set Point) :=
    fun _ he => extreme_mem_hullVerts he
  calc (S : Set Point) ⊆ convexHull ℝ (S : Set Point) := subset_convexHull ℝ _
    _ = closure (convexHull ℝ ((convexHull ℝ (S : Set Point)).extremePoints ℝ)) := hKM.symm
    _ ⊆ closure (convexHull ℝ (hullVerts S : Set Point)) := closure_mono (convexHull_mono hext)
    _ = convexHull ℝ (hullVerts S : Set Point) := hclosed.closure_eq

/-! ## 3. Invariance under an injective affine map -/

/-- An injective affine map that sends `S` into itself sends hull vertices to hull vertices. -/
theorem map_mem_hullVerts {f : Point →ᵃ[ℝ] Point} (hf : Injective f) {S : Finset Point}
    (hinv : ∀ y ∈ S, f y ∈ S) {x : Point} (hx : x ∈ hullVerts S) : f x ∈ hullVerts S := by
  have hx' := mem_hullVerts.1 hx
  have himg : S.image f = S :=
    Finset.eq_of_subset_of_card_le (fun y hy => by
      obtain ⟨z, hz, rfl⟩ := Finset.mem_image.1 hy
      exact hinv z hz) (by rw [Finset.card_image_of_injective _ hf])
  refine mem_hullVerts.2 ⟨hinv x hx'.1, fun hmem => hx'.2 ?_⟩
  have hsub : (S : Set Point) \ {f x} ⊆ f '' ((S : Set Point) \ {x}) := by
    rintro y ⟨hyS, hyx⟩
    have hyS' : y ∈ S.image f := by rw [himg]; exact hyS
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.1 hyS'
    refine ⟨z, ⟨hz, fun hzx => hyx ?_⟩, rfl⟩
    rw [Set.mem_singleton_iff.1 hzx]
    rfl
  have h2 : f x ∈ f '' convexHull ℝ ((S : Set Point) \ {x}) := by
    rw [AffineMap.image_convexHull]
    exact convexHull_mono hsub hmem
  obtain ⟨y, hy, hyx⟩ := h2
  rw [hf hyx] at hy
  exact hy


/-! ## Rotations -/

/-- Complex coordinate of a point. -/
def toC (p : Point) : ℂ := ⟨p 0, p 1⟩

/-- The point with complex coordinate `z`. -/
def ofC (z : ℂ) : Point := ![z.re, z.im]

@[simp] theorem toC_re (p : Point) : (toC p).re = p 0 := rfl
@[simp] theorem toC_im (p : Point) : (toC p).im = p 1 := rfl
@[simp] theorem ofC_zero (z : ℂ) : ofC z 0 = z.re := rfl
@[simp] theorem ofC_one (z : ℂ) : ofC z 1 = z.im := rfl

@[simp] theorem toC_ofC (z : ℂ) : toC (ofC z) = z := by
  apply Complex.ext <;> rfl

@[simp] theorem ofC_toC (p : Point) : ofC (toC p) = p := by
  funext i
  fin_cases i <;> rfl

theorem toC_injective : Function.Injective toC := fun p q h => by
  rw [← ofC_toC p, h, ofC_toC]

/-- Rotation about `c` by the complex factor `w` (a rotation when `|w| = 1`). -/
def crot (c w : ℂ) (p : Point) : Point := ofC (c + w * (toC p - c))

@[simp] theorem toC_crot (c w : ℂ) (p : Point) : toC (crot c w p) = c + w * (toC p - c) :=
  toC_ofC _

theorem crot_one (c : ℂ) : crot c 1 = id := by
  funext p
  apply toC_injective
  simp

theorem crot_comp (c w v : ℂ) (p : Point) : crot c w (crot c v p) = crot c (w * v) p := by
  apply toC_injective
  simp only [toC_crot]
  ring

theorem crot_iterate (c w : ℂ) : ∀ k : ℕ, (crot c w)^[k] = crot c (w ^ k)
  | 0 => by simp [crot_one]
  | k + 1 => by
    funext p
    rw [iterate_succ_apply', crot_iterate c w k, crot_comp, pow_succ']

theorem crot_eq_self_iff {c w : ℂ} (hw : w ≠ 1) (p : Point) : crot c w p = p ↔ toC p = c := by
  constructor
  · intro h
    have h' := congrArg toC h
    rw [toC_crot] at h'
    have h2 : (w - 1) * (toC p - c) = 0 := by linear_combination h'
    rcases mul_eq_zero.1 h2 with h1 | h1
    · exact absurd (sub_eq_zero.1 h1) hw
    · exact sub_eq_zero.1 h1
  · intro h
    apply toC_injective
    rw [toC_crot, h]
    ring

theorem crot_injective {c w : ℂ} (hw : w ≠ 0) : Function.Injective (crot c w) := by
  intro p q h
  have h' := congrArg toC h
  simp only [toC_crot] at h'
  apply toC_injective
  have h2 : w * (toC p - toC q) = 0 := by linear_combination h'
  rcases mul_eq_zero.1 h2 with h1 | h1
  · exact absurd h1 hw
  · exact sub_eq_zero.1 h1

/-- Rotation about `c` by the angle `θ`, in coordinates. -/
noncomputable def rotAbout (c : Point) (θ : ℝ) (p : Point) : Point :=
  ![c 0 + Real.cos θ * (p 0 - c 0) - Real.sin θ * (p 1 - c 1),
    c 1 + Real.sin θ * (p 0 - c 0) + Real.cos θ * (p 1 - c 1)]

theorem rotAbout_eq_crot (c : Point) (θ : ℝ) :
    rotAbout c θ = crot (toC c) (Complex.exp (θ * Complex.I)) := by
  funext p
  apply toC_injective
  rw [toC_crot]
  apply Complex.ext <;>
    simp [rotAbout, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im] <;> ring

/-- `rotAbout c θ` as an affine map (its linear part is the rotation matrix). -/
noncomputable def rotAff (c : Point) (θ : ℝ) : Point →ᵃ[ℝ] Point where
  toFun := rotAbout c θ
  linear := Matrix.toLin' !![Real.cos θ, -Real.sin θ; Real.sin θ, Real.cos θ]
  map_vadd' p v := by
    funext i
    fin_cases i <;>
      simp [rotAbout, Matrix.toLin'_apply, dotProduct, Fin.sum_univ_two] <;> ring

theorem rotAbout_injective (c : Point) (θ : ℝ) : Injective (rotAbout c θ) := by
  rw [rotAbout_eq_crot]
  exact crot_injective (Complex.exp_ne_zero _)

/-- Removing the centre keeps a rotation-invariant set invariant, so the layer lemma applies to
`S.erase c` when the centre belongs to `S`. -/
theorem invariant_erase_centre {S : Finset Point} {c : Point} {θ : ℝ}
    (hinv : Invariant (rotAbout c θ) S) : Invariant (rotAbout c θ) (S.erase c) := by
  intro p hp
  obtain ⟨hpc, hpS⟩ := Finset.mem_erase.1 hp
  refine Finset.mem_erase.2 ⟨fun h => hpc ?_, hinv p hpS⟩
  have hcc : rotAbout c θ c = c := by
    funext i
    fin_cases i <;> simp [rotAbout]
  exact rotAbout_injective c θ (h.trans hcc.symm)

/-- Every point other than the centre has minimal period `m` under the rotation by `2π/m`. -/
theorem minimalPeriod_rotAbout {c : Point} {m : ℕ} (hm : 0 < m) {y : Point} (hy : y ≠ c) :
    minimalPeriod (rotAbout c (2 * Real.pi / m)) y = m := by
  set w : ℂ := Complex.exp (((2 * Real.pi / m : ℝ) : ℂ) * Complex.I) with hwdef
  have hw : w = Complex.exp (2 * Real.pi * Complex.I / m) := by
    rw [hwdef]
    congr 1
    push_cast
    ring
  have hprim : IsPrimitiveRoot w m := by
    rw [hw]
    exact Complex.isPrimitiveRoot_exp m hm.ne'
  have hyc : toC y ≠ toC c := fun h => hy (toC_injective h)
  rw [rotAbout_eq_crot]
  have hpm : IsPeriodicPt (crot (toC c) w) m y := by
    show (crot (toC c) w)^[m] y = y
    rw [crot_iterate, hprim.pow_eq_one, crot_one]
    rfl
  have hle := hpm.minimalPeriod_le hm
  have hpos := hpm.minimalPeriod_pos hm
  by_contra hne
  have hlt : minimalPeriod (crot (toC c) w) y < m := lt_of_le_of_ne hle hne
  have hfix : (crot (toC c) w)^[minimalPeriod (crot (toC c) w) y] y = y := iterate_minimalPeriod
  rw [crot_iterate] at hfix
  exact hyc ((crot_eq_self_iff (hprim.pow_ne_one_of_pos_of_lt hpos.ne' hlt) y).1 hfix)

theorem rotAbout_iterate (c : Point) (α : ℝ) (j : ℕ) :
    (rotAbout c α)^[j] = rotAbout c (j * α) := by
  rw [rotAbout_eq_crot, crot_iterate, rotAbout_eq_crot, ← Complex.exp_nat_mul]
  push_cast
  ring_nf

/-- The point at distance `r` from `c` in direction `θ`. -/
noncomputable def polar (c : Point) (r θ : ℝ) : Point := ![c 0 + r * Real.cos θ, c 1 + r * Real.sin θ]

/-- **Polar orientation formula.** -/
theorem orient_polar (c : Point) (ra rb rd α β δ : ℝ) :
    orient (polar c ra α) (polar c rb β) (polar c rd δ) =
      ra * rb * Real.sin (β - α) + rb * rd * Real.sin (δ - β) + rd * ra * Real.sin (α - δ) := by
  simp only [orient, polar, Matrix.cons_val_zero, Matrix.cons_val_one, Real.sin_sub]
  ring

theorem rotAbout_polar (c : Point) (r θ φ : ℝ) :
    rotAbout c φ (polar c r θ) = polar c r (θ + φ) := by
  funext i
  fin_cases i <;> simp [rotAbout, polar, Real.cos_add, Real.sin_add] <;> ring

theorem polar_add_int (c : Point) (r θ : ℝ) (n : ℤ) :
    polar c r (θ + n * (2 * Real.pi)) = polar c r θ := by
  simp only [polar, Real.cos_add_int_mul_two_pi, Real.sin_add_int_mul_two_pi]

/-! ## Every point other than the centre has a polar form -/

/-- Every point `p ≠ c` is `polar c r θ` with `r > 0` (take `r = |p - c|`, `θ = arg (p - c)`). -/
theorem exists_polar (c p : Point) (hp : p ≠ c) : ∃ r θ : ℝ, 0 < r ∧ p = polar c r θ := by
  set z : ℂ := ⟨p 0 - c 0, p 1 - c 1⟩
  have hz : z ≠ 0 := by
    intro h
    apply hp
    have h0 : p 0 - c 0 = 0 := congrArg Complex.re h
    have h1 : p 1 - c 1 = 0 := congrArg Complex.im h
    funext i
    fin_cases i
    · simpa using sub_eq_zero.1 h0
    · simpa using sub_eq_zero.1 h1
  refine ⟨‖z‖, Complex.arg z, norm_pos_iff.2 hz, ?_⟩
  have e0 := Complex.norm_mul_cos_arg z
  have e1 := Complex.norm_mul_sin_arg z
  funext i
  fin_cases i
  · simp only [polar, Fin.zero_eta, Matrix.cons_val_zero]
    rw [e0]
    simp [z]
  · simp only [polar, Fin.mk_one, Matrix.cons_val_one]
    rw [e1]
    simp [z]


/-! ## Whole-orbit hulls -/

/-- Hull vertices are extreme points of the convex hull. -/
theorem extreme_of_mem_hullVerts {S : Finset Point} {x : Point} (hx : x ∈ hullVerts S) :
    x ∈ (convexHull ℝ (S : Set Point)).extremePoints ℝ := by
  by_contra hcon
  obtain ⟨hxS, hxH⟩ := mem_hullVerts.1 hx
  have hcomp : IsCompact (convexHull ℝ (S : Set Point)) := S.finite_toSet.isCompact_convexHull
  have hKM := closure_convexHull_extremePoints hcomp (convex_convexHull ℝ (S : Set Point))
  have hfin : ((S : Set Point) \ {x}).Finite := S.finite_toSet.subset Set.diff_subset
  have hclosed : IsClosed (convexHull ℝ ((S : Set Point) \ {x})) :=
    hfin.isCompact_convexHull.isClosed
  have hext : (convexHull ℝ (S : Set Point)).extremePoints ℝ ⊆ (S : Set Point) \ {x} := by
    intro e he
    refine ⟨extremePoints_convexHull_subset he, fun hex => hcon ?_⟩
    rw [Set.mem_singleton_iff] at hex
    rw [← hex]
    exact he
  apply hxH
  have h1 : x ∈ closure (convexHull ℝ ((convexHull ℝ (S : Set Point)).extremePoints ℝ)) := by
    rw [hKM]
    exact subset_convexHull ℝ _ hxS
  have h2 := closure_mono (convexHull_mono (𝕜 := ℝ) hext) h1
  rwa [hclosed.closure_eq] at h2

/-- The convex hull of the union of a family of point sets. -/
def hull (S : Finset (Finset Point)) : Set Point :=
  convexHull ℝ ((S.biUnion id : Finset Point) : Set Point)

open scoped Classical in
/-- Whole-orbit closure in the family `O`: the members of `O` that lie in the hull of `S`. -/
noncomputable def orbitClosure (O S : Finset (Finset Point)) : Finset (Finset Point) :=
  O.filter fun T => (T : Set Point) ⊆ hull S

open scoped Classical in
/-- The extreme members of `S`: those that do not lie in the hull of the others. -/
noncomputable def exOrb (S : Finset (Finset Point)) : Finset (Finset Point) :=
  S.filter fun T => ¬ (T : Set Point) ⊆ hull (S.erase T)

theorem mem_orbitClosure {O S : Finset (Finset Point)} {T : Finset Point} :
    T ∈ orbitClosure O S ↔ T ∈ O ∧ (T : Set Point) ⊆ hull S := by
  simp only [orbitClosure, Finset.mem_filter]

theorem mem_exOrb {S : Finset (Finset Point)} {T : Finset Point} :
    T ∈ exOrb S ↔ T ∈ S ∧ ¬ (T : Set Point) ⊆ hull (S.erase T) := by
  simp only [exOrb, Finset.mem_filter]

theorem hull_mono {S T : Finset (Finset Point)} (h : S ⊆ T) : hull S ⊆ hull T :=
  convexHull_mono (Finset.coe_subset.2 (Finset.biUnion_subset_biUnion_of_subset_left id h))

theorem subset_hull {S : Finset (Finset Point)} {T : Finset Point} (h : T ∈ S) :
    (T : Set Point) ⊆ hull S :=
  (Finset.coe_subset.2 (Finset.subset_biUnion_of_mem id h)).trans (subset_convexHull ℝ _)

theorem convex_hull (S : Finset (Finset Point)) : Convex ℝ (hull S) := convex_convexHull ℝ _

/-- If every member of `S` lies in the hull of `T`, then so does the hull of `S`. -/
theorem hull_le {S T : Finset (Finset Point)} (h : ∀ U ∈ S, (U : Set Point) ⊆ hull T) :
    hull S ⊆ hull T := by
  refine convexHull_min ?_ (convex_hull T)
  intro p hp
  obtain ⟨U, hU, hpU⟩ := Finset.mem_biUnion.1 (Finset.mem_coe.1 hp)
  exact h U hU hpU

theorem hull_singleton (T : Finset Point) : hull {T} = convexHull ℝ (T : Set Point) := by
  simp [hull]

theorem hull_pair (T U : Finset Point) :
    hull {T, U} = convexHull ℝ ((T : Set Point) ∪ (U : Set Point)) := by
  simp [hull]

/-- A finite family of disjoint nonempty point sets, each permuted transitively by the injective
affine map `f`. -/
structure OrbitFamily (f : Point →ᵃ[ℝ] Point) (O : Finset (Finset Point)) : Prop where
  inj : Injective f
  inv : ∀ T ∈ O, ∀ p ∈ T, f p ∈ T
  trans : ∀ T ∈ O, ∀ p ∈ T, ∀ q ∈ T, ∃ n : ℕ, f^[n] p = q
  nonempty : ∀ T ∈ O, T.Nonempty
  disj : ∀ T ∈ O, ∀ U ∈ O, T ≠ U → Disjoint T U

theorem OrbitFamily.mono {f : Point →ᵃ[ℝ] Point} {O S : Finset (Finset Point)}
    (h : OrbitFamily f O) (hS : S ⊆ O) : OrbitFamily f S where
  inj := h.inj
  inv T hT := h.inv T (hS hT)
  trans T hT := h.trans T (hS hT)
  nonempty T hT := h.nonempty T (hS hT)
  disj T hT U hU := h.disj T (hS hT) U (hS hU)

/-- The hull of a family is the hull of its extreme members. -/
theorem OrbitFamily.hull_subset_exOrb {f : Point →ᵃ[ℝ] Point} {S : Finset (Finset Point)}
    (h : OrbitFamily f S) : hull S ⊆ hull (exOrb S) := by
  have hV : (hullVerts (S.biUnion id) : Set Point) ⊆
      ((exOrb S).biUnion id : Finset Point) := by
    intro p hp
    obtain ⟨hpS, hpH⟩ := mem_hullVerts.1 (Finset.mem_coe.1 hp)
    obtain ⟨T, hT, hpT⟩ := Finset.mem_biUnion.1 hpS
    refine Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨T, mem_exOrb.2 ⟨hT, fun hsub => hpH ?_⟩, hpT⟩)
    refine convexHull_mono ?_ (hsub hpT)
    intro q hq
    obtain ⟨U, hU, hqU⟩ := Finset.mem_biUnion.1 (Finset.mem_coe.1 hq)
    obtain ⟨hUT, hUS⟩ := Finset.mem_erase.1 hU
    refine ⟨Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨U, hUS, hqU⟩), fun hqp => ?_⟩
    rw [Set.mem_singleton_iff] at hqp
    exact Finset.disjoint_left.1 (h.disj U hUS T hT hUT) hqU (hqp ▸ hpT)
  refine convexHull_min ?_ (convex_hull _)
  exact (subset_convexHull_hullVerts _).trans (convexHull_mono hV)

theorem exOrb_subset (S : Finset (Finset Point)) : exOrb S ⊆ S := fun _ hT => (mem_exOrb.1 hT).1

/-- All points of an extreme member are vertices of the planar hull. -/
theorem OrbitFamily.mem_hullVerts_of_exOrb {f : Point →ᵃ[ℝ] Point} {S : Finset (Finset Point)}
    (h : OrbitFamily f S) {T : Finset Point} (hT : T ∈ exOrb S) {p : Point} (hp : p ∈ T) :
    p ∈ hullVerts (S.biUnion id) := by
  obtain ⟨hTS, hTH⟩ := mem_exOrb.1 hT
  by_contra hcon
  have hinv : ∀ y ∈ S.biUnion id, f y ∈ S.biUnion id := by
    intro y hy
    obtain ⟨U, hU, hyU⟩ := Finset.mem_biUnion.1 hy
    exact Finset.mem_biUnion.2 ⟨U, hU, h.inv U hU y hyU⟩
  have hV : (hullVerts (S.biUnion id) : Set Point) ⊆
      ((S.erase T).biUnion id : Finset Point) := by
    intro q hq
    have hq' := Finset.mem_coe.1 hq
    obtain ⟨U, hU, hqU⟩ := Finset.mem_biUnion.1 (hullVerts_subset _ hq')
    refine Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨U, Finset.mem_erase.2 ⟨fun hUT => ?_, hU⟩, hqU⟩)
    have hqT : q ∈ T := hUT ▸ hqU
    obtain ⟨n, hn⟩ := h.trans T hTS q hqT p hp
    apply hcon
    rw [← hn]
    exact iterate_mem (fun z hz => map_mem_hullVerts h.inj hinv hz) hq' n
  apply hTH
  refine (Finset.coe_subset.2 (Finset.subset_biUnion_of_mem id hTS)).trans ?_
  exact (subset_convexHull_hullVerts _).trans (convexHull_mono hV)

theorem exOrb_heritage {S T : Finset (Finset Point)} (hTS : T ⊆ S) {U : Finset Point}
    (hU : U ∈ exOrb S) (hUT : U ∈ T) : U ∈ exOrb T := by
  refine mem_exOrb.2 ⟨hUT, fun hsub => (mem_exOrb.1 hU).2 (hsub.trans (hull_mono ?_))⟩
  exact Finset.erase_subset_erase U hTS

theorem OrbitFamily.exOrb_outcast {f : Point →ᵃ[ℝ] Point} {S T : Finset (Finset Point)}
    (h : OrbitFamily f S) (hTS : T ⊆ S) (hex : exOrb S ⊆ T) : exOrb T = exOrb S := by
  apply Finset.Subset.antisymm
  · intro U hU
    by_contra hcon
    obtain ⟨hUT, hUH⟩ := mem_exOrb.1 hU
    apply hUH
    refine (subset_hull (hTS hUT)).trans (h.hull_subset_exOrb.trans (hull_mono ?_))
    intro W hW
    exact Finset.mem_erase.2 ⟨fun hWU => hcon (hWU ▸ hW), hex hW⟩
  · intro U hU
    exact exOrb_heritage hTS hU (hex hU)

theorem OrbitFamily.exOrb_nonempty {f : Point →ᵃ[ℝ] Point} {S : Finset (Finset Point)}
    (h : OrbitFamily f S) (hS : S.Nonempty) : (exOrb S).Nonempty := by
  by_contra hcon
  rw [Finset.not_nonempty_iff_eq_empty] at hcon
  obtain ⟨T, hT⟩ := hS
  obtain ⟨p, hp⟩ := h.nonempty T hT
  have := h.hull_subset_exOrb (subset_hull hT hp)
  rw [hcon] at this
  simp [hull] at this

/-- **Anti-exchange.** Whole-orbit closure is a finite convex geometry: if `U ≠ V` lie outside the
closure of `S` and `U` lies in the closure of `S ∪ {V}`, then `V` does not lie in the closure of
`S ∪ {U}`.  (Not needed for the interval theorem below; stated because it is part of the written
proof.) -/
theorem OrbitFamily.anti_exchange {f : Point →ᵃ[ℝ] Point} {O S : Finset (Finset Point)}
    (h : OrbitFamily f O) (hS : S ⊆ O) {U V : Finset Point} (hU : U ∈ O) (hV : V ∈ O) (hUV : U ≠ V)
    (hUS : ¬ (U : Set Point) ⊆ hull S) (hsub : (U : Set Point) ⊆ hull (insert V S)) :
    ¬ (V : Set Point) ⊆ hull (insert U S) := by
  intro hsub2
  have hUnot : U ∉ S := fun hh => hUS (subset_hull hh)
  have hVnot : V ∉ S := by
    intro hh
    rw [Finset.insert_eq_of_mem hh] at hsub
    exact hUS hsub
  have hFO : insert U (insert V S) ⊆ O :=
    Finset.insert_subset hU (Finset.insert_subset hV hS)
  have hex : exOrb (insert U (insert V S)) ⊆ S := by
    intro T hT
    obtain ⟨hTF, hTH⟩ := mem_exOrb.1 hT
    rcases Finset.mem_insert.1 hTF with rfl | hTF
    · exfalso
      apply hTH
      refine hsub.trans (hull_mono ?_)
      intro W hW
      refine Finset.mem_erase.2 ⟨?_, Finset.mem_insert_of_mem hW⟩
      rintro rfl
      rcases Finset.mem_insert.1 hW with hh | hh
      · exact hUV hh
      · exact hUnot hh
    · rcases Finset.mem_insert.1 hTF with rfl | hTF
      · exfalso
        apply hTH
        refine hsub2.trans (hull_mono ?_)
        intro W hW
        rcases Finset.mem_insert.1 hW with rfl | hW
        · exact Finset.mem_erase.2 ⟨hUV, Finset.mem_insert_self _ _⟩
        · refine Finset.mem_erase.2 ⟨?_, Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hW)⟩
          rintro rfl
          exact hVnot hW
      · exact hTF
  apply hUS
  exact (subset_hull (Finset.mem_insert_self _ _)).trans
    ((h.mono hFO).hull_subset_exOrb.trans (hull_mono hex))

/-- **Three extreme orbits.** If some subfamily has three extreme members and every member has `k`
points, three members contain a convex `⌊5k/2⌋`-gon (in fact `3k` points in convex position). -/
theorem OrbitFamily.three_extreme {f : Point →ᵃ[ℝ] Point} {S : Finset (Finset Point)}
    (h : OrbitFamily f S) {k : ℕ} (hcard : ∀ T ∈ S, T.card = k) (h3 : 3 ≤ (exOrb S).card) :
    ∃ F, F ⊆ S ∧ F.card = 3 ∧ HasConvexNGon (5 * k / 2) (F.biUnion id) := by
  obtain ⟨F, hF, hF3⟩ := Finset.exists_subset_card_eq h3
  have hFS : F ⊆ S := hF.trans (exOrb_subset S)
  refine ⟨F, hFS, hF3, ?_⟩
  have hconv : ConvexPosition (F.biUnion id) := by
    refine (convexPosition_hullVerts (S.biUnion id)).mono ?_
    intro p hp
    obtain ⟨T, hT, hpT⟩ := Finset.mem_biUnion.1 hp
    exact h.mem_hullVerts_of_exOrb (hF hT) hpT
  have hdis : (F : Set (Finset Point)).PairwiseDisjoint id :=
    fun T hT U hU hTU => h.disj T (hFS hT) U (hFS hU) hTU
  have hs : ∑ U ∈ F, (id U : Finset Point).card = ∑ _U ∈ F, k :=
    Finset.sum_congr rfl fun T hT => hcard T (hFS hT)
  have hc : (F.biUnion id).card = 3 * k := by
    rw [Finset.card_biUnion hdis, hs, Finset.sum_const, hF3, smul_eq_mul]
  exact hconv.hasConvexNGon (by rw [hc]; omega)

/-! ## Interval representability -/

/-- **Interval representability** of the whole-orbit closure of the family `O`: there are two strict
rankings `l`, `r` of `O` by `1, …, |O|` such that for every nonempty subfamily `S`, a member `T` of `O`
lies in the closure of `S` exactly when `l T ≤ max l(S)` and `r T ≤ max r(S)`. -/
def IntervalRepresentable (O : Finset (Finset Point)) : Prop :=
  ∃ l r : Finset Point → ℕ,
    Set.BijOn l O (Finset.Icc 1 O.card : Finset ℕ) ∧
    Set.BijOn r O (Finset.Icc 1 O.card : Finset ℕ) ∧
    ∀ S, S ⊆ O → S.Nonempty → ∀ T ∈ O,
      (T ∈ orbitClosure O S ↔ l T ≤ S.sup l ∧ r T ≤ S.sup r)

theorem le_sup_iff_exists {S : Finset (Finset Point)} (hS : S.Nonempty) (l : Finset Point → ℕ)
    (n : ℕ) : n ≤ S.sup l ↔ ∃ U ∈ S, n ≤ l U := by
  constructor
  · intro h
    obtain ⟨U, hU, hUs⟩ := Finset.exists_mem_eq_sup S hS l
    exact ⟨U, hU, hUs ▸ h⟩
  · rintro ⟨U, hU, h⟩
    exact h.trans (Finset.le_sup hU)

/-- Two orders that describe the extreme members give an interval representation. -/
theorem intervalRepresentable_of_rep {O : Finset (Finset Point)} {l r : Finset Point → ℤ}
    (h : Rep O exOrb l r) : IntervalRepresentable O := by
  obtain ⟨l', hl', hle⟩ := exists_rank O l h.1
  obtain ⟨r', hr', hre⟩ := exists_rank O r h.2.1
  refine ⟨l', r', hl', hr', ?_⟩
  intro S hS hne T hT
  rw [le_sup_iff_exists hne, le_sup_iff_exists hne, mem_orbitClosure]
  by_cases hTS : T ∈ S
  · exact ⟨fun _ => ⟨⟨T, hTS, le_refl _⟩, ⟨T, hTS, le_refl _⟩⟩, fun _ => ⟨hT, subset_hull hTS⟩⟩
  · have hins : insert T S ⊆ O := Finset.insert_subset hT hS
    have hkey := h.2.2 (insert T S) hins T (Finset.mem_insert_self _ _)
    rw [mem_exOrb, Finset.erase_insert hTS] at hkey
    have hnl : ∀ U ∈ S, l U ≠ l T := fun U hU heq => hTS (h.1 (hS hU) hT heq ▸ hU)
    have hnr : ∀ U ∈ S, r U ≠ r T := fun U hU heq => hTS (h.2.1 (hS hU) hT heq ▸ hU)
    constructor
    · rintro ⟨-, hsub⟩
      have hno : ¬ ((∀ y ∈ insert T S, l y ≤ l T) ∨ (∀ y ∈ insert T S, r y ≤ r T)) := by
        intro hor
        exact (hkey.2 hor).2 hsub
      rw [not_or] at hno
      push_neg at hno
      obtain ⟨⟨y, hy, hyl⟩, ⟨z, hz, hzr⟩⟩ := hno
      have hyS : y ∈ S := by
        rcases Finset.mem_insert.1 hy with rfl | hy
        · exact absurd hyl (lt_irrefl _)
        · exact hy
      have hzS : z ∈ S := by
        rcases Finset.mem_insert.1 hz with rfl | hz
        · exact absurd hzr (lt_irrefl _)
        · exact hz
      exact ⟨⟨y, hyS, (hle T hT y (hS hyS)).2 hyl.le⟩, ⟨z, hzS, (hre T hT z (hS hzS)).2 hzr.le⟩⟩
    · rintro ⟨⟨y, hyS, hy⟩, ⟨z, hzS, hz⟩⟩
      refine ⟨hT, ?_⟩
      by_contra hsub
      have hor := hkey.1 ⟨Finset.mem_insert_self _ _, hsub⟩
      have hyl : l T < l y :=
        lt_of_le_of_ne ((hle T hT y (hS hyS)).1 hy) (Ne.symm (hnl y hyS))
      have hzr : r T < r z :=
        lt_of_le_of_ne ((hre T hT z (hS hzS)).1 hz) (Ne.symm (hnr z hzS))
      rcases hor with hor | hor
      · exact absurd (hor y (Finset.mem_insert_of_mem hyS)) (not_le.2 hyl)
      · exact absurd (hor z (Finset.mem_insert_of_mem hzS)) (not_le.2 hzr)

/-- The closed interval `[-l T, r T]` attached to `T`. -/
def ivl (l r : Finset Point → ℕ) (T : Finset Point) : Set ℝ := Set.Icc (-(l T : ℝ)) (r T : ℝ)

/-- The rank formulation is literally containment of intervals: `J_T ⊆ conv (⋃_{U ∈ S} J_U)` for
`J_T = [-l T, r T]`. -/
theorem ivl_subset_iff {S : Finset (Finset Point)} (hS : S.Nonempty) (l r : Finset Point → ℕ)
    (T : Finset Point) :
    ivl l r T ⊆ convexHull ℝ (⋃ U ∈ S, ivl l r U) ↔ l T ≤ S.sup l ∧ r T ≤ S.sup r := by
  have hhull : convexHull ℝ (⋃ U ∈ S, ivl l r U) =
      Set.Icc (-((S.sup l : ℕ) : ℝ)) ((S.sup r : ℕ) : ℝ) := by
    apply Set.Subset.antisymm
    · refine convexHull_min ?_ (convex_Icc _ _)
      intro x hx
      simp only [Set.mem_iUnion] at hx
      obtain ⟨U, hU, hx⟩ := hx
      have h1 : (l U : ℝ) ≤ ((S.sup l : ℕ) : ℝ) := by exact_mod_cast Finset.le_sup hU
      have h2 : (r U : ℝ) ≤ ((S.sup r : ℕ) : ℝ) := by exact_mod_cast Finset.le_sup hU
      exact ⟨by linarith [hx.1], by linarith [hx.2]⟩
    · obtain ⟨U, hU, hUl⟩ := Finset.exists_mem_eq_sup S hS l
      obtain ⟨V, hV, hVr⟩ := Finset.exists_mem_eq_sup S hS r
      have hle : (-((S.sup l : ℕ) : ℝ)) ≤ ((S.sup r : ℕ) : ℝ) := by
        have h1 : (0 : ℝ) ≤ ((S.sup l : ℕ) : ℝ) := Nat.cast_nonneg _
        have h2 : (0 : ℝ) ≤ ((S.sup r : ℕ) : ℝ) := Nat.cast_nonneg _
        linarith
      rw [← segment_eq_Icc hle]
      refine (convex_convexHull ℝ _).segment_subset ?_ ?_
      · refine subset_convexHull ℝ _ (Set.mem_iUnion₂.2 ⟨U, hU, ?_⟩)
        rw [hUl]
        exact ⟨le_refl _, (neg_nonpos.2 (Nat.cast_nonneg _)).trans (Nat.cast_nonneg _)⟩
      · refine subset_convexHull ℝ _ (Set.mem_iUnion₂.2 ⟨V, hV, ?_⟩)
        rw [hVr]
        exact ⟨(neg_nonpos.2 (Nat.cast_nonneg _)).trans (Nat.cast_nonneg _), le_refl _⟩
  rw [hhull]
  unfold ivl
  have hT : (-(l T : ℝ)) ≤ (r T : ℝ) :=
    (neg_nonpos.2 (Nat.cast_nonneg _)).trans (Nat.cast_nonneg _)
  rw [Set.Icc_subset_Icc_iff hT, neg_le_neg_iff, Nat.cast_le, Nat.cast_le]

/-- Representation by arbitrary nonempty closed real intervals `[a T, b T]` (equal endpoints allowed):
`T` lies in the closure of `S` exactly when `[a T, b T]` lies in the convex hull of the intervals of
`S`. -/
def RepresentableByIntervals (O : Finset (Finset Point)) : Prop :=
  ∃ a b : Finset Point → ℝ, (∀ T ∈ O, a T ≤ b T) ∧
    ∀ S, S ⊆ O → S.Nonempty → ∀ T ∈ O,
      (T ∈ orbitClosure O S ↔
        Set.Icc (a T) (b T) ⊆ convexHull ℝ (⋃ U ∈ S, Set.Icc (a U) (b U)))

/-- Two strict rankings give a representation by intervals. -/
theorem IntervalRepresentable.byIntervals {O : Finset (Finset Point)}
    (h : IntervalRepresentable O) : RepresentableByIntervals O := by
  obtain ⟨l, r, -, -, h⟩ := h
  refine ⟨fun T => -(l T : ℝ), fun T => (r T : ℝ), fun T _ =>
    (neg_nonpos.2 (Nat.cast_nonneg _)).trans (Nat.cast_nonneg _), ?_⟩
  intro S hS hne T hT
  rw [h S hS hne T hT]
  exact (ivl_subset_iff hne l r T).symm

end ErdosSzekeres.RotationInterval
