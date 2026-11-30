import AngularClauses
import ErdosSzekeres.Suk.Reflection

namespace HistoricalSixfoldAngles

open ErdosSzekeres ErdosSzekeres.SixfoldEncoding HistoricalSixfoldOrbits
open HistoricalSixfoldBackward HistoricalSixfoldGeometry HistoricalSixfoldNesting

abbrev RingIndex := Fin 11
abbrev SectorIndex := Fin 6

private def ringOf (a : Vertex) : RingIndex := ⟨a.val / 6, by have := a.isLt; omega⟩
private def sectorOf (a : Vertex) : SectorIndex := ⟨a.val % 6, Nat.mod_lt _ (by decide)⟩

@[simp] private theorem ring_label (i : RingIndex) (k : SectorIndex) : ringOf (label i k) = i := by
  apply Fin.ext
  change (6 * i.val + k.val) / 6 = i.val
  have := k.isLt
  omega

@[simp] private theorem sector_label (i : RingIndex) (k : SectorIndex) : sectorOf (label i k) = k := by
  apply Fin.ext
  change (6 * i.val + k.val) % 6 = k.val
  have := k.isLt
  omega

@[simp] private theorem label_parts (a : Vertex) : label (ringOf a) (sectorOf a) = a := by
  apply Fin.ext
  change 6 * (a.val / 6) + a.val % 6 = a.val
  omega

private theorem point_at_label (o : Point) (r θ : Nat → ℝ) (i : RingIndex) (k : SectorIndex) :
    point o r θ (label i k).val = hexVertex o (r i.val) (θ i.val) k := by
  change hexVertex o (r (ringOf (label i k)).val) (θ (ringOf (label i k)).val) (sectorOf (label i k)) = _
  simp

/-- Equal phase angles on different rings give a collinear triple with an antipodal pair. -/
theorem unequal_ring_phases (f : Rings) {i j : RingIndex} (same : f.phase i.val = f.phase j.val) : i = j := by
  by_contra different
  have sep : ∀ k l : SectorIndex, label i k ≠ label j l := by
    intro k l eq
    exact different (by simpa using congrArg ringOf eq)
  have antipodal : label i 0 ≠ label i 3 := by
    intro eq
    have bad : (0 : SectorIndex) = 3 := by simpa using congrArg sectorOf eq
    exact (by decide : (0 : SectorIndex) ≠ 3) bad
  have nonzero := (generalPosition_iff_orient_ne_zero f.points).mp f.general
    _ (f.belongs (label i 0)) _ (f.belongs (label i 3)) _ (f.belongs (label j 0))
    (f.injective.ne antipodal) (f.injective.ne (sep 0 0)) (f.injective.ne (sep 3 0))
  apply nonzero
  rw [point_at_label, point_at_label, point_at_label, ← same]
  simp only [hexVertex, Fin.val_zero, Nat.cast_zero, zero_mul, add_zero,
    show (3 : SectorIndex).val = 3 by decide, Nat.cast_ofNat, orient_polar, sub_self, Real.sin_zero]
  rw [show f.phase i.val + 3 * (Real.pi / 3) - f.phase i.val = Real.pi by ring,
      show f.phase i.val - (f.phase i.val + 3 * (Real.pi / 3)) = -Real.pi by ring]
  simp

private noncomputable def spin (θ : ℝ) (p : Point) : Point :=
  ![Real.cos θ * p 0 - Real.sin θ * p 1, Real.sin θ * p 0 + Real.cos θ * p 1]

private theorem spin_inverse (θ : ℝ) (p : Point) : spin (-θ) (spin θ p) = p := by
  ext i
  fin_cases i <;> simp [spin]
  · linear_combination p 0 * Real.sin_sq_add_cos_sq θ
  · linear_combination p 1 * Real.sin_sq_add_cos_sq θ

noncomputable def frameRotation (θ : ℝ) : Point ≃ₗ[ℝ] Point where
  toFun := spin θ
  invFun := spin (-θ)
  left_inv := spin_inverse θ
  right_inv p := by simpa only [neg_neg] using spin_inverse (-θ) p
  map_add' p q := by ext i; fin_cases i <;> simp [spin] <;> ring
  map_smul' r p := by ext i; fin_cases i <;> simp [spin] <;> ring

private theorem orient_rotation (θ : ℝ) (a b c : Point) :
    orient (frameRotation θ a) (frameRotation θ b) (frameRotation θ c) = orient a b c := by
  change orient (spin θ a) (spin θ b) (spin θ c) = _
  simp only [orient, spin, Matrix.cons_val_zero, Matrix.cons_val_one]
  linear_combination ((b 0 - a 0) * (c 1 - a 1) - (b 1 - a 1) * (c 0 - a 0)) * Real.sin_sq_add_cos_sq θ

private theorem general_rotation (θ : ℝ) {S : Finset Point} (h : GeneralPosition S) :
    GeneralPosition (S.image (frameRotation θ)) := by
  classical
  rw [generalPosition_iff_orient_ne_zero] at h ⊢
  intro a ha b hb c hc hab hac hbc
  obtain ⟨a', ha', rfl⟩ := Finset.mem_image.mp ha
  obtain ⟨b', hb', rfl⟩ := Finset.mem_image.mp hb
  obtain ⟨c', hc', rfl⟩ := Finset.mem_image.mp hc
  rw [orient_rotation]
  exact h _ ha' _ hb' _ hc' (fun eq => hab (congrArg _ eq)) (fun eq => hac (congrArg _ eq))
    (fun eq => hbc (congrArg _ eq))

private theorem rotation_hex (α : ℝ) (o : Point) (r θ : ℝ) (k : SectorIndex) :
    frameRotation α (hexVertex o r θ k) = hexVertex (frameRotation α o) r (θ + α) k := by
  change spin α (hexVertex o r θ k) = hexVertex (spin α o) r (θ + α) k
  ext i
  fin_cases i <;> simp [hexVertex, polar, spin, Real.cos_add, Real.sin_add] <;> ring

private noncomputable def width : ℝ := Real.pi / 3
private theorem width_pos : 0 < width := by unfold width; positivity

/-- Moving the starting vertex by any integer number of sectors permutes the same six vertices. -/
theorem permute_hex_sectors (θ : ℝ) (m : ℤ) :
    ∃ e : SectorIndex ≃ SectorIndex, ∀ o r j, hexVertex o r (θ + m * width) j = hexVertex o r θ (e j) := by
  induction m using Int.induction_on with
  | zero => exact ⟨Equiv.refl _, by simp⟩
  | succ n ih =>
    obtain ⟨e,he⟩ := ih
    refine ⟨(Equiv.addRight (1 : SectorIndex)).trans e, ?_⟩
    intro o r j
    change hexVertex o r (θ + (↑(n+1 : ℤ) : ℝ) * width) j = hexVertex o r θ (e (j+1))
    rw [show θ + (↑(n+1 : ℤ) : ℝ) * width = (θ + n * width) + Real.pi / 3 by
      push_cast; unfold width; ring, ← next_hex_vertex]
    exact he o r (j+1)
  | pred n ih =>
    obtain ⟨e,he⟩ := ih
    let back : SectorIndex ≃ SectorIndex := ⟨fun j => j-1, fun j => j+1,
      fun j => sub_add_cancel _ _, fun j => add_sub_cancel_right _ _⟩
    refine ⟨back.trans e, ?_⟩
    intro o r j
    let φ := θ + (↑(-(n : ℤ)-1) : ℝ) * width
    have angle : φ + Real.pi / 3 = θ + (↑(-(n : ℤ)) : ℝ) * width := by dsimp [φ, width]; push_cast; ring
    have step := next_hex_vertex o r φ (j-1)
    rw [sub_add_cancel, angle] at step
    change hexVertex o r φ j = hexVertex o r θ (e (j-1))
    exact step.trans (he o r (j-1))

private noncomputable def turns (x : ℝ) : ℤ := ⌊x / width⌋
private noncomputable def sectorPhase (x : ℝ) : ℝ := x - (turns x : ℝ) * width

private theorem sector_bounds (x : ℝ) : 0 ≤ sectorPhase x ∧ sectorPhase x < Real.pi / 3 := by
  have lo := (le_div_iff₀ width_pos).mp (Int.floor_le (x / width))
  have hi := (div_lt_iff₀ width_pos).mp (Int.lt_floor_add_one (x / width))
  change 0 ≤ x - (⌊x / width⌋ : ℤ) * width ∧ x - (⌊x / width⌋ : ℤ) * width < width
  constructor <;> linarith

private theorem sector_zero : sectorPhase 0 = 0 := by simp [sectorPhase, turns]

private def relabel (e : RingIndex → SectorIndex ≃ SectorIndex) (a : Vertex) : Vertex :=
  label (ringOf a) (e (ringOf a) (sectorOf a))

private theorem relabel_injective (e : RingIndex → SectorIndex ≃ SectorIndex) : Function.Injective (relabel e) := by
  apply Function.LeftInverse.injective (g := relabel (fun i => (e i).symm))
  intro a
  simp [relabel]

/-- A general-position point set containing eleven nested concentric regular hexagons.
Each ring can be supplied with any phase angle and any starting vertex. -/
structure NestedFamily extends Rings where
  hulls : ∀ i j : RingIndex, ∀ k : SectorIndex, i < j →
    point centre radius phase (label j k).val ∈ convexHull ℝ (Set.range (hexVertex centre (radius i.val) (phase i.val)))

/-- Rotate to the outer phase, then cyclically relabel each ring. These operations preserve
its vertices, its convex hull, and the point set up to one linear equivalence. -/
theorem normalized_family (f : NestedFamily) :
    ∃ n : NormalizedFamily, n.points = f.points.image (frameRotation (-f.phase 0)) := by
  classical
  let α := -f.phase 0
  let rot := frameRotation α
  let ψ (i : Nat) := sectorPhase (f.phase i + α)
  have shift (i : RingIndex) :
      ∃ e : SectorIndex ≃ SectorIndex, ∀ o r k,
        hexVertex o r (ψ i.val) k = hexVertex o r (f.phase i.val + α) (e k) := by
    obtain ⟨e, he⟩ := permute_hex_sectors (f.phase i.val + α) (-(turns (f.phase i.val + α)))
    refine ⟨e, ?_⟩
    simpa only [ψ, sectorPhase, Int.cast_neg, neg_mul, ← sub_eq_add_neg] using he
  choose e perm using shift
  have vertices (i : RingIndex) (k : SectorIndex) :
      hexVertex (rot f.centre) (f.radius i.val) (ψ i.val) k =
        rot (hexVertex f.centre (f.radius i.val) (f.phase i.val) (e i k)) :=
    (perm i _ _ k).trans (rotation_hex α _ _ _ _).symm
  have labels (a : Vertex) :
      point (rot f.centre) f.radius ψ a.val = rot (point f.centre f.radius f.phase (relabel e a).val) := by
    unfold relabel
    rw [point_at_label]
    exact vertices (ringOf a) (sectorOf a)
  have ranges (i : RingIndex) :
      Set.range (hexVertex (rot f.centre) (f.radius i.val) (ψ i.val)) =
        rot '' Set.range (hexVertex f.centre (f.radius i.val) (f.phase i.val)) := by
    ext x
    constructor
    · rintro ⟨k, rfl⟩
      exact ⟨_, ⟨_, rfl⟩, (vertices i k).symm⟩
    · rintro ⟨_, ⟨k, rfl⟩, rfl⟩
      exact ⟨(e i).symm k, by simpa only [Equiv.apply_symm_apply] using vertices i ((e i).symm k)⟩
  let u : Rings :=
    { points := f.points.image rot
      centre := rot f.centre
      radius := f.radius
      phase := ψ
      general := general_rotation α f.general
      belongs := fun a => by
        rw [labels]
        exact Finset.mem_image_of_mem _ (f.belongs (relabel e a))
      injective := by
        intro a b eq
        change point (rot f.centre) f.radius ψ a.val = point (rot f.centre) f.radius ψ b.val at eq
        rw [labels a, labels b] at eq
        exact relabel_injective e (f.injective (rot.injective eq))
      positive := f.positive
      nested := f.nested }
  have bounds (a : Vertex) : 0 ≤ u.phase (a.val / 6) ∧ u.phase (a.val / 6) < Real.pi / 3 :=
    sector_bounds _
  have apart (a b : Vertex) (eq : u.phase (a.val / 6) = u.phase (b.val / 6)) :
      a.val / 6 = b.val / 6 :=
    congrArg Fin.val (unequal_ring_phases u (i := ringOf a) (j := ringOf b) eq)
  have zero : u.phase 0 = 0 := by
    change sectorPhase (f.phase 0 + -f.phase 0) = 0
    rw [add_neg_cancel, sector_zero]
  have first (a : Vertex) (different : a.val / 6 ≠ 0) : u.phase 0 < u.phase (a.val / 6) := by
    rw [zero]
    apply lt_of_le_of_ne (bounds a).1
    intro eq
    exact different (congrArg Fin.val (unequal_ring_phases u (i := ringOf a) (j := 0) (eq.symm.trans zero.symm)))
  have contained (i j : RingIndex) (k : SectorIndex) (ij : i < j) :
      point u.centre u.radius u.phase (label j k).val ∈
        convexHull ℝ (Set.range (hexVertex u.centre (u.radius i.val) (u.phase i.val))) := by
    change point (rot f.centre) f.radius ψ (label j k).val ∈
      convexHull ℝ (Set.range (hexVertex (rot f.centre) (f.radius i.val) (ψ i.val)))
    rw [point_at_label, vertices, ranges]
    change rot _ ∈ convexHull ℝ (rot.toLinearMap '' _)
    rw [← rot.toLinearMap.image_convexHull]
    have inside := f.hulls i j (e j k) ij
    rw [point_at_label] at inside
    exact Set.mem_image_of_mem _ inside
  exact ⟨⟨u, bounds, apart, first, contained⟩, rfl⟩

/-- The original finite refutation forces an octagon in the geometric family with arbitrary phases. -/
theorem nested_octagon_of_refutation (f : NestedFamily)
    (refuted : Std.Sat.CNF.Unsat (ArchivedResearchCNF.formula ArchivedBase479e31a9e8d58d752c86.pages)) :
    HasConvexNGon 8 f.points := by
  classical
  obtain ⟨family, points⟩ := normalized_family f
  have hit := convex_octagon_of_refutation family refuted
  rw [points] at hit
  have original := hit.linearEquiv (frameRotation (-f.phase 0)).symm
  simpa [Finset.image_image, Function.comp_def] using original

private noncomputable def projection (θ : ℝ) : Point →ₗ[ℝ] ℝ where
  toFun p := Real.cos θ * p 0 + Real.sin θ * p 1
  map_add' p q := by simp; ring
  map_smul' r p := by simp; ring

private theorem project_hex (o : Point) (r φ θ : ℝ) (k : SectorIndex) :
    projection θ (hexVertex o r φ k) =
      projection θ o + r * Real.cos ((φ + k.val * (Real.pi / 3)) - θ) := by
  simp [projection, hexVertex, polar, Real.cos_sub]
  ring

/-- Supporting the outer circumcircle in the direction of an inner vertex bounds the inner radius. -/
theorem radius_le_of_containment {o : Point} {R r φ θ : ℝ} (outer : 0 ≤ R)
    (inside : hexVertex o r θ 0 ∈ convexHull ℝ (Set.range (hexVertex o R φ))) : r ≤ R := by
  have includes : Set.range (hexVertex o R φ) ⊆ {p : Point | projection θ p ≤ projection θ o + R} := by
    rintro _ ⟨k, rfl⟩
    change projection θ _ ≤ _
    rw [project_hex]
    exact add_le_add_left (mul_le_of_le_one_right outer (Real.cos_le_one _)) _
  have h := convexHull_min includes (convex_halfSpace_le (projection θ).isLinear _) inside
  change projection θ (hexVertex o r θ 0) ≤ projection θ o + R at h
  rw [project_hex] at h
  simpa using h

open scoped Classical in
noncomputable def hexagonVertices (o : Point) (r θ : RingIndex → ℝ) : Finset Point :=
  Finset.univ.image (fun p : RingIndex × SectorIndex => hexVertex o (r p.1) (θ p.1) p.2)

/-- Eleven concentric regular hexagons with distinct labeled vertices in general position.
Smaller-indexed hulls contain the larger-indexed hulls. -/
structure ConcentricHexagons where
  centre : Point
  radius : RingIndex → ℝ
  phase : RingIndex → ℝ
  positive : ∀ i, 0 < radius i
  general : GeneralPosition (hexagonVertices centre radius phase)
  distinct : Function.Injective (fun p : RingIndex × SectorIndex => hexVertex centre (radius p.1) (phase p.1) p.2)
  hulls : ∀ i j, i < j →
    convexHull ℝ (Set.range (hexVertex centre (radius j) (phase j))) ⊆
    convexHull ℝ (Set.range (hexVertex centre (radius i) (phase i)))

noncomputable abbrev ConcentricHexagons.vertices (f : ConcentricHexagons) : Finset Point :=
  hexagonVertices f.centre f.radius f.phase

theorem ConcentricHexagons.card_vertices (f : ConcentricHexagons) : f.vertices.card = 66 := by
  classical
  rw [ConcentricHexagons.vertices, hexagonVertices, Finset.card_image_of_injective _ f.distinct]
  decide

private theorem vertex_mem (f : ConcentricHexagons) (i : RingIndex) (k : SectorIndex) :
    hexVertex f.centre (f.radius i) (f.phase i) k ∈ f.vertices := by
  classical
  exact Finset.mem_image.mpr ⟨(i,k), Finset.mem_univ _, rfl⟩

private def index11 (n : Nat) : RingIndex := ⟨n % 11, Nat.mod_lt _ (by decide)⟩
@[simp] private theorem index_val (i : RingIndex) : index11 i.val = i := Fin.ext (Nat.mod_eq_of_lt i.isLt)
private theorem index_block (a : Vertex) : index11 (a.val / 6) = ringOf a := index_val (ringOf a)

private noncomputable def asNestedFamily (f : ConcentricHexagons) : NestedFamily := by
  let r (n : Nat) := f.radius (index11 n)
  let θ (n : Nat) := f.phase (index11 n)
  have atVertex (a : Vertex) : point f.centre r θ a.val =
      hexVertex f.centre (f.radius (ringOf a)) (f.phase (ringOf a)) (sectorOf a) := by
    change hexVertex _ (f.radius (index11 (a.val / 6))) (f.phase (index11 (a.val / 6))) (sectorOf a) = _
    rw [index_block]
  have inside (i j : RingIndex) (k : SectorIndex) (lt : i < j) :
      hexVertex f.centre (f.radius j) (f.phase j) k ∈ convexHull ℝ (Set.range (hexVertex f.centre (f.radius i) (f.phase i))) :=
    f.hulls i j lt (subset_convexHull ℝ _ ⟨k, rfl⟩)
  exact {
    points := f.vertices
    centre := f.centre
    radius := r
    phase := θ
    general := f.general
    belongs := fun a => by rw [atVertex]; exact vertex_mem _ _ _
    injective := by
      intro a b eq
      change point f.centre r θ a.val = point f.centre r θ b.val at eq
      rw [atVertex, atVertex] at eq
      have pair : (ringOf a, sectorOf a) = (ringOf b, sectorOf b) := f.distinct eq
      simpa only [label_parts] using congrArg (fun p : RingIndex × SectorIndex => label p.1 p.2) pair
    positive := fun a => f.positive _
    nested := by
      intro a b ab
      change f.radius (index11 (b.val / 6)) ≤ f.radius (index11 (a.val / 6))
      rw [index_block, index_block]
      have ordered : ringOf a ≤ ringOf b := Nat.div_le_div_right ab
      rcases ordered.lt_or_eq with lt | eq
      · exact radius_le_of_containment (f.positive _).le (inside _ _ 0 lt)
      · rw [eq]
    hulls := by
      intro i j k lt
      rw [point_at_label]
      simpa only [r, θ, index_val] using inside i j k lt }

/-- The original finite refutation applies to the 66 vertices of the nested hexagons. -/
theorem concentric_octagon_of_refutation (f : ConcentricHexagons)
    (refuted : Std.Sat.CNF.Unsat (ArchivedResearchCNF.formula ArchivedBase479e31a9e8d58d752c86.pages)) :
    HasConvexNGon 8 f.vertices :=
  nested_octagon_of_refutation (asNestedFamily f) refuted

end HistoricalSixfoldAngles
