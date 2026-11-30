import HexagonNormalization
import Mathlib.Analysis.Convex.KreinMilman
import Mathlib.Data.Fin.Tuple.Sort

namespace HistoricalSixfoldAngles

open Set ErdosSzekeres ErdosSzekeres.SixfoldEncoding

private theorem finite_hull_generated {U : Set Point} (finite : U.Finite) :
    convexHull ℝ ((convexHull ℝ U).extremePoints ℝ) = convexHull ℝ U := by
  have extFinite : ((convexHull ℝ U).extremePoints ℝ).Finite := finite.subset (extremePoints_convexHull_subset)
  have result := closure_convexHull_extremePoints finite.isCompact_convexHull (convex_convexHull ℝ U)
  rwa [extFinite.isClosed_convexHull.closure_eq] at result

private theorem extreme_moves (e : Point ≃ᵃ[ℝ] Point) {C : Set Point} (conv : Convex ℝ C)
    (stable : e '' C = C) {x : Point} (hx : x ∈ C.extremePoints ℝ) : e x ∈ C.extremePoints ℝ := by
  obtain ⟨mem, removed⟩ := conv.mem_extremePoints_iff_convex_diff.mp hx
  apply conv.mem_extremePoints_iff_convex_diff.mpr
  constructor
  · rw [← stable]
    exact Set.mem_image_of_mem _ mem
  · have image := removed.affine_image e.toAffineMap
    change Convex ℝ (e '' (C \ {x})) at image
    rwa [Set.image_diff e.injective, Set.image_singleton, stable] at image

private theorem cyclic_range (e : Point ≃ᵃ[ℝ] Point) (a : SectorIndex → Point)
    (step : ∀ k, e (a k) = a (k+1)) : e '' range a = range a := by
  ext x
  constructor
  · rintro ⟨_, ⟨k,rfl⟩, rfl⟩
    exact ⟨k+1, (step k).symm⟩
  · rintro ⟨k,rfl⟩
    exact ⟨a (k-1), ⟨k-1,rfl⟩, by simpa only [sub_add_cancel] using step (k-1)⟩

private theorem orbit_membership (P : SectorIndex → Prop) (step : ∀ k, P k → P (k+1)) :
    (∀ k, P k) ∨ (∀ k, ¬ P k) := by
  by_cases some : ∃ j, P j
  · obtain ⟨j, start⟩ := some
    have walk (n : Nat) : P (advanceSector j n) := by
      induction n with
      | zero => exact start
      | succ n ih => exact step _ ih
    have cover : ∀ u v : SectorIndex, ∃ k : SectorIndex, advanceSector u k.val = v := by decide
    left
    intro k
    obtain ⟨n, hits⟩ := cover j k
    simpa only [hits] using walk n.val
  · exact Or.inr (not_exists.mp some)

open scoped Classical in
noncomputable def orbitPoints (a : SectorIndex → Point) : Finset Point := Finset.univ.image a

@[simp] private theorem coe_orbitPoints (a : SectorIndex → Point) : (orbitPoints a : Set Point) = range a := by
  classical
  ext x
  simp [orbitPoints]

/-- For two six-point orbits of the same affine rotation, incomparable hulls put every vertex
of both orbits in convex position. -/
theorem orbit_hull_alternatives (e : Point ≃ᵃ[ℝ] Point) (a b : SectorIndex → Point)
    (aStep : ∀ k, e (a k) = a (k+1)) (bStep : ∀ k, e (b k) = b (k+1)) :
    convexHull ℝ (range a) ⊆ convexHull ℝ (range b) ∨
    convexHull ℝ (range b) ⊆ convexHull ℝ (range a) ∨
    ConvexPosition (orbitPoints a ∪ orbitPoints b) := by
  classical
  let U := range a ∪ range b
  let C := convexHull ℝ U
  let E := C.extremePoints ℝ
  have boundary : E ⊆ U := extremePoints_convexHull_subset
  have generated : convexHull ℝ E = C := finite_hull_generated ((finite_range a).union (finite_range b))
  have stableU : e '' U = U := by
    rw [show U = range a ∪ range b from rfl, Set.image_union, cyclic_range e a aStep, cyclic_range e b bStep]
  have stable : e '' C = C :=
    (e.toAffineMap.image_convexHull U).trans (congrArg (convexHull ℝ) stableU)
  have steps (x : SectorIndex → Point) (moves : ∀ k, e (x k) = x (k+1)) :
      (∀ k, x k ∈ E) ∨ (∀ k, x k ∉ E) :=
    orbit_membership _ (fun k hk => moves k ▸ extreme_moves e (convex_convexHull ℝ U) stable hk)
  rcases steps a aStep with aAll | aNone
  · rcases steps b bStep with bAll | bNone
    · right; right
      have vertices : (↑(orbitPoints a ∪ orbitPoints b) : Set Point) = E := by
        rw [Finset.coe_union, coe_orbitPoints, coe_orbitPoints]
        refine Set.Subset.antisymm ?_ boundary
        rintro x (⟨k,rfl⟩ | ⟨k,rfl⟩)
        · exact aAll k
        · exact bAll k
      unfold ConvexPosition
      rw [vertices]
      exact (convex_convexHull ℝ U).convexIndependent_extremePoints
    · right; left
      have onlyA : E ⊆ range a := by
        intro x hx
        rcases boundary hx with ha | ⟨k,rfl⟩
        · exact ha
        · exact (bNone k hx).elim
      calc
        convexHull ℝ (range b) ⊆ C := convexHull_mono (Set.subset_union_right : range b ⊆ U)
        _ = convexHull ℝ E := generated.symm
        _ ⊆ _ := convexHull_mono onlyA
  · left
    have onlyB : E ⊆ range b := by
      intro x hx
      rcases boundary hx with ⟨k,rfl⟩ | hb
      · exact (aNone k hx).elim
      · exact hb
    calc
      convexHull ℝ (range a) ⊆ C := convexHull_mono (Set.subset_union_left : range a ⊆ U)
      _ = convexHull ℝ E := generated.symm
      _ ⊆ _ := convexHull_mono onlyB

private noncomputable def turnAbout (o : Point) : Point ≃ᵃ[ℝ] Point :=
  let rot := frameRotation (Real.pi / 3)
  rot.toAffineEquiv.trans (AffineEquiv.constVAdd ℝ Point (o - rot o))

private theorem turn_hex (o : Point) (r θ : ℝ) (k : SectorIndex) :
    turnAbout o (hexVertex o r θ k) = hexVertex o r θ (k+1) := by
  let β := Real.pi / 3
  have x (q : Point) : frameRotation β q 0 = Real.cos β * q 0 - Real.sin β * q 1 := rfl
  have y (q : Point) : frameRotation β q 1 = Real.sin β * q 0 + Real.cos β * q 1 := rfl
  rw [next_hex_vertex]
  change (o - frameRotation β o) + frameRotation β (hexVertex o r θ k) = hexVertex o r (θ + β) k
  ext i
  fin_cases i
  · change o 0 - frameRotation β o 0 + frameRotation β (hexVertex o r θ k) 0 = _
    rw [x,x]
    simp [hexVertex, polar, Real.cos_add, Real.sin_add]; ring
  · change o 1 - frameRotation β o 1 + frameRotation β (hexVertex o r θ k) 1 = _
    rw [y,y]
    simp [hexVertex, polar, Real.cos_add, Real.sin_add]; ring

theorem two_hexagon_hulls (o : Point) (r s θ φ : ℝ) :
    let a := hexVertex o r θ
    let b := hexVertex o s φ
    convexHull ℝ (range a) ⊆ convexHull ℝ (range b) ∨
    convexHull ℝ (range b) ⊆ convexHull ℝ (range a) ∨ ConvexPosition (orbitPoints a ∪ orbitPoints b) :=
  orbit_hull_alternatives (turnAbout o) _ _ (turn_hex o r θ) (turn_hex o s φ)

/-- A finite chain of possibly equal sets can be enumerated from largest to smallest.
The number of sets containing each set is a finite ranking that also handles ties. -/
theorem sort_nested_hulls {X : Type*} (H : RingIndex → Set X) (total : ∀ i j, H i ⊆ H j ∨ H j ⊆ H i) :
    ∃ e : RingIndex ≃ RingIndex, ∀ i j, i < j → H (e j) ⊆ H (e i) := by
  classical
  let containers (i : RingIndex) := Finset.univ.filter (fun k : RingIndex => H i ⊆ H k)
  let degree (i : RingIndex) := (containers i).card
  have mem (i j : RingIndex) : j ∈ containers i ↔ H i ⊆ H j := by simp [containers]
  have refines (i j : RingIndex) (le : degree i ≤ degree j) : H j ⊆ H i := by
    by_contra no
    have opposite := (total i j).resolve_right no
    have sub : containers j ⊆ containers i := fun k hk => (mem i k).2 (opposite.trans ((mem j k).1 hk))
    have diff : containers j ≠ containers i := by
      intro eq
      have self : i ∈ containers j := eq.symm ▸ (mem i i).2 Set.Subset.rfl
      exact no ((mem j i).1 self)
    exact (Nat.not_lt_of_le le) (Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨sub,diff⟩))
  exact ⟨Tuple.sort degree, fun i j ij => refines _ _ (Tuple.monotone_sort degree ij.le)⟩

/-- If eleven concentric regular hexagons have no convex octagon, their hulls form a chain.
Two incomparable hulls would put all twelve of their distinct vertices in convex position. -/
theorem hulls_comparable_of_no_octagon (o : Point) (r θ : RingIndex → ℝ)
    (distinct : Function.Injective (fun p : RingIndex × SectorIndex => hexVertex o (r p.1) (θ p.1) p.2))
    (no : ¬ HasConvexNGon 8 (hexagonVertices o r θ)) (i j : RingIndex) :
    let H (a : RingIndex) := convexHull ℝ (range (hexVertex o (r a) (θ a)))
    H i ⊆ H j ∨ H j ⊆ H i := by
  classical
  by_cases equal : i = j
  · subst j; exact Or.inl Set.Subset.rfl
  let h (a : RingIndex) := hexVertex o (r a) (θ a)
  have mem (a : RingIndex) (x : Point) : x ∈ orbitPoints (h a) ↔ ∃ k, h a k = x := by simp [orbitPoints]
  have each (a : RingIndex) : (orbitPoints (h a)).card = 6 := by
    have inj : Function.Injective (h a) := by
      intro k l eq
      exact congrArg Prod.snd (distinct (a₁ := (a,k)) (a₂ := (a,l)) eq)
    rw [orbitPoints, Finset.card_image_of_injective _ inj]
    decide
  have apart : Disjoint (orbitPoints (h i)) (orbitPoints (h j)) := by
    apply Finset.disjoint_left.mpr
    intro x hx hy
    obtain ⟨k,rfl⟩ := (mem i x).1 hx
    obtain ⟨l,eq⟩ := (mem j _).1 hy
    exact equal (congrArg Prod.fst (distinct (a₁ := (i,k)) (a₂ := (j,l)) eq.symm))
  have contained (a : RingIndex) : orbitPoints (h a) ⊆ hexagonVertices o r θ := by
    intro x hx
    obtain ⟨k,rfl⟩ := (mem a x).1 hx
    exact Finset.mem_image.mpr ⟨(a,k), Finset.mem_univ _, rfl⟩
  rcases two_hexagon_hulls o (r i) (r j) (θ i) (θ j) with ij | ji | extreme
  · exact Or.inl ij
  · exact Or.inr ji
  · have count : 8 ≤ (orbitPoints (h i) ∪ orbitPoints (h j)).card := by
      rw [Finset.card_union_of_disjoint apart, each, each]
      decide
    exact (no ((extreme.hasConvexNGon count).mono (Finset.union_subset (contained i) (contained j)))).elim

private theorem reorder_vertices (o : Point) (r θ : RingIndex → ℝ) (e : RingIndex ≃ RingIndex) :
    hexagonVertices o (r ∘ e) (θ ∘ e) = hexagonVertices o r θ := by
  classical
  ext x
  constructor
  · intro hx
    obtain ⟨⟨i,k⟩, _, rfl⟩ := Finset.mem_image.mp hx
    exact Finset.mem_image.mpr ⟨(e i,k), Finset.mem_univ _, rfl⟩
  · intro hx
    obtain ⟨⟨i,k⟩, _, rfl⟩ := Finset.mem_image.mp hx
    exact Finset.mem_image.mpr ⟨(e.symm i,k), Finset.mem_univ _, by simp⟩

/-- The archived refutation applies to eleven arbitrary concentric regular hexagons. Neither
a direction for the outermost ring nor a nesting hypothesis is required in the inputs. -/
theorem regular_hexagons_of_refutation (o : Point) (r θ : RingIndex → ℝ)
    (positive : ∀ i, 0 < r i)
    (distinct : Function.Injective (fun p : RingIndex × SectorIndex => hexVertex o (r p.1) (θ p.1) p.2))
    (gp : GeneralPosition (hexagonVertices o r θ))
    (refuted : Std.Sat.CNF.Unsat (ArchivedResearchCNF.formula ArchivedBase479e31a9e8d58d752c86.pages)) :
    HasConvexNGon 8 (hexagonVertices o r θ) := by
  classical
  by_contra no
  let H (i : RingIndex) := convexHull ℝ (range (hexVertex o (r i) (θ i)))
  obtain ⟨e, sorted⟩ := sort_nested_hulls H (hulls_comparable_of_no_octagon o r θ distinct no)
  have same := reorder_vertices o r θ e
  let nested : ConcentricHexagons := {
    centre := o, radius := r ∘ e, phase := θ ∘ e
    positive := fun i => positive (e i)
    general := same.symm ▸ gp
    distinct := by
      rintro ⟨i,k⟩ ⟨j,l⟩ eq
      have pairs : (e i,k) = (e j,l) := distinct eq
      obtain ⟨rings, sectors⟩ := Prod.mk.inj pairs
      exact Prod.ext (e.injective rings) sectors
    hulls := sorted }
  have inside := concentric_octagon_of_refutation nested refuted
  change HasConvexNGon 8 (hexagonVertices o (r ∘ e) (θ ∘ e)) at inside
  exact no (same ▸ inside)

open scoped Classical in
noncomputable def orbitFamilyVertices {m : Nat} (o : Point) (r θ : Fin m → ℝ) : Finset Point :=
  Finset.univ.image (fun p : Fin m × SectorIndex => hexVertex o (r p.1) (θ p.1) p.2)

/-- Select eleven complete orbits from a larger family and transport the resulting polygon
to the full set of vertices. -/
theorem many_hexagons_of_refutation {m : Nat} (enough : 11 ≤ m) (o : Point) (r θ : Fin m → ℝ)
    (positive : ∀ i, 0 < r i)
    (distinct : Function.Injective (fun p : Fin m × SectorIndex => hexVertex o (r p.1) (θ p.1) p.2))
    (gp : GeneralPosition (orbitFamilyVertices o r θ))
    (refuted : Std.Sat.CNF.Unsat (ArchivedResearchCNF.formula ArchivedBase479e31a9e8d58d752c86.pages)) :
    HasConvexNGon 8 (orbitFamilyVertices o r θ) := by
  classical
  let index (i : RingIndex) : Fin m := Fin.castLE enough i
  have included : hexagonVertices o (r ∘ index) (θ ∘ index) ⊆ orbitFamilyVertices o r θ := by
    intro x hx
    obtain ⟨⟨i,k⟩, _, rfl⟩ := Finset.mem_image.mp hx
    exact Finset.mem_image.mpr ⟨(index i,k), Finset.mem_univ _,rfl⟩
  have injective : Function.Injective (fun p : RingIndex × SectorIndex =>
      hexVertex o ((r ∘ index) p.1) ((θ ∘ index) p.1) p.2) := by
    rintro ⟨i,k⟩ ⟨j,l⟩ eq
    have pairs : (index i,k) = (index j,l) := distinct eq
    obtain ⟨rings,sectors⟩ := Prod.mk.inj pairs
    have same : i = j := Fin.ext (congrArg (fun u : Fin m => u.val) rings)
    exact Prod.ext same sectors
  exact (regular_hexagons_of_refutation o _ _ (fun i => positive (index i)) injective (gp.mono included) refuted).mono included

theorem sixty_vertices_of_no_octagon {m : Nat} (o : Point) (r θ : Fin m → ℝ)
    (positive : ∀ i, 0 < r i)
    (distinct : Function.Injective (fun p : Fin m × SectorIndex => hexVertex o (r p.1) (θ p.1) p.2))
    (gp : GeneralPosition (orbitFamilyVertices o r θ))
    (no : ¬ HasConvexNGon 8 (orbitFamilyVertices o r θ))
    (refuted : Std.Sat.CNF.Unsat (ArchivedResearchCNF.formula ArchivedBase479e31a9e8d58d752c86.pages)) :
    m ≤ 10 ∧ (orbitFamilyVertices o r θ).card ≤ 60 := by
  classical
  have bound : m ≤ 10 := by
    by_contra! large
    exact no (many_hexagons_of_refutation large o r θ positive distinct gp refuted)
  have size : (orbitFamilyVertices o r θ).card = m * 6 := by
    rw [orbitFamilyVertices, Finset.card_image_of_injective _ distinct]
    simp [SectorIndex]
  exact ⟨bound, by rw [size]; omega⟩

end HistoricalSixfoldAngles

