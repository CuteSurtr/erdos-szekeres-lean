import HexagonOrbitHulls
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

namespace HistoricalSixfoldAngles

open ErdosSzekeres ErdosSzekeres.SixfoldEncoding

/-- Rotation through sixty degrees counterclockwise about an arbitrary point of the plane. -/
noncomputable def sixtyDegreeTurn (o x : Point) : Point :=
  ![o 0 + Real.cos (Real.pi/3) * (x 0-o 0) - Real.sin (Real.pi/3) * (x 1-o 1),
    o 1 + Real.sin (Real.pi/3) * (x 0-o 0) + Real.cos (Real.pi/3) * (x 1-o 1)]

theorem sixtyDegreeTurn_vertex (o : Point) (r θ : ℝ) (i : SectorIndex) :
    sixtyDegreeTurn o (hexVertex o r θ i) = hexVertex o r θ (i+1) := by
  rw [next_hex_vertex]
  ext d
  fin_cases d <;> simp [sixtyDegreeTurn, hexVertex, polar, Real.cos_add, Real.sin_add] <;> ring

private theorem polar_parameters (o p : Point) (different : p ≠ o) :
    ∃ r θ : ℝ, 0 < r ∧ hexVertex o r θ 0 = p := by
  let z : ℂ := ⟨p 0-o 0, p 1-o 1⟩
  have nz : z ≠ 0 := by
    intro h
    have hx : p 0-o 0 = 0 := congrArg Complex.re h
    have hy : p 1-o 1 = 0 := congrArg Complex.im h
    apply different
    ext i
    fin_cases i
    · exact sub_eq_zero.mp hx
    · exact sub_eq_zero.mp hy
  refine ⟨‖z‖, z.arg, norm_pos_iff.mpr nz, ?_⟩
  ext d
  fin_cases d
  · simp [hexVertex, polar, Complex.norm_mul_cos_arg, z]
  · simp [hexVertex, polar, Complex.norm_mul_sin_arg, z]

private theorem hex_vertex_injective (o : Point) {r : ℝ} (positive : 0 < r) (θ : ℝ) :
    Function.Injective (hexVertex o r θ) := by
  suffices sep : ∀ i j : SectorIndex, i < j → hexVertex o r θ i ≠ hexVertex o r θ j by
    intro i j eq
    exact le_antisymm (le_of_not_gt (fun ji => sep j i ji eq.symm)) (le_of_not_gt (fun ij => sep i j ij eq))
  intro i j lt eq
  let a := θ+(i.val:ℝ)*(Real.pi/3)
  let b := θ+(j.val:ℝ)*(Real.pi/3)
  have step : 0 < Real.pi/3 := by positivity
  have ij : (i.val:ℝ) < j.val := by exact_mod_cast lt
  have ab : a < b := by dsimp [a,b]; linarith only [mul_lt_mul_of_pos_right ij step]
  have j6 : (j.val:ℝ) < 6 := by exact_mod_cast j.isLt
  have i0 : 0 ≤ (i.val:ℝ) := Nat.cast_nonneg _
  have ba : b < a+2*Real.pi := by
    dsimp [a,b]
    linarith only [mul_lt_mul_of_pos_right j6 step, mul_nonneg i0 step.le]
  let c := (b+(a+2*Real.pi))/2
  have positive_turn := polar_same_circle (o:=o) positive ab (show b<c by dsimp [c]; linarith)
      (show c<a+2*Real.pi by dsimp [c]; linarith)
  change 0 < orient (hexVertex o r θ i) (hexVertex o r θ j) (polar o r c) at positive_turn
  rw [eq] at positive_turn
  simp [orient] at positive_turn

private theorem vertex_ne_centre (o : Point) {r : ℝ} (positive : 0 < r) (θ : ℝ) (k : SectorIndex) :
    hexVertex o r θ k ≠ o := by
  intro h
  let α := θ + (k.val:ℝ)*(Real.pi/3)
  have hx : o 0+r*Real.cos α = o 0 := congrFun h 0
  have hy : o 1+r*Real.sin α = o 1 := congrFun h 1
  have cx := (mul_eq_zero.mp (show r*Real.cos α=0 by linarith)).resolve_left positive.ne'
  have sy := (mul_eq_zero.mp (show r*Real.sin α=0 by linarith)).resolve_left positive.ne'
  have eq := Real.sin_sq_add_cos_sq α
  rw [cx,sy] at eq
  norm_num at eq

private theorem whole_ring {P : Point → Prop} {o : Point} (closed : ∀ x, P x → P (sixtyDegreeTurn o x))
    {r θ : ℝ} (j : SectorIndex) (start : P (hexVertex o r θ j)) (k : SectorIndex) :
    P (hexVertex o r θ k) := by
  have walk (n : Nat) : P (hexVertex o r θ (advanceSector j n)) := by
    induction n with
    | zero => exact start
    | succ n ih => exact sixtyDegreeTurn_vertex o r θ (advanceSector j n) ▸ closed _ ih
  have reach : ∀ u v : SectorIndex, ∃ n : SectorIndex, advanceSector u n.val = v := by decide
  obtain ⟨n,hit⟩ := reach j k
  simpa only [hit] using walk n.val

/-- When a rotation-invariant general-position set has two or more points, it excludes the
centre. An orbit through any other point contains an antipode collinear with that centre. -/
theorem sixfold_centre_absent {S : Finset Point} {o : Point} (large : 1 < S.card)
    (gp : GeneralPosition S) (closed : ∀ x ∈ S, sixtyDegreeTurn o x ∈ S) : o ∉ S := by
  intro centre
  obtain ⟨p, member, different⟩ := Finset.exists_mem_ne large o
  obtain ⟨r,θ,positive,start⟩ := polar_parameters o p different
  have joined (i : SectorIndex) : hexVertex o r θ i ∈ S := whole_ring closed 0 (start.symm ▸ member) i
  have apart := (hex_vertex_injective o positive θ).ne (by decide : (0:SectorIndex) ≠ 3)
  have nonzero := (generalPosition_iff_orient_ne_zero S).mp gp _ (joined 0) _ centre _ (joined 3)
      (vertex_ne_centre o positive θ 0) apart (vertex_ne_centre o positive θ 3).symm
  apply nonzero
  simp only [hexVertex, Fin.val_zero, Nat.cast_zero, zero_mul, add_zero,
    show (3 : SectorIndex).val = 3 by decide, Nat.cast_ofNat,
    show (3:ℝ)*(Real.pi/3)=Real.pi by ring]
  simp [orient,polar,Real.cos_add_pi,Real.sin_add_pi]
  ring


/-- A finite set closed under a sixty-degree turn and excluding its centre is a disjoint
union of complete regular hexagons with positive radii. The empty set is included. -/
theorem decompose_sixfold_set (S : Finset Point) (o : Point) (absent : o ∉ S)
    (closed : ∀ x ∈ S, sixtyDegreeTurn o x ∈ S) :
    ∃ (m : Nat) (r θ : Fin m → ℝ), (∀ i, 0 < r i) ∧
      Function.Injective (fun p : Fin m × SectorIndex => hexVertex o (r p.1) (θ p.1) p.2) ∧
      orbitFamilyVertices o r θ = S := by
  classical
  have parameters (p : ↥S) : ∃ r θ : ℝ, 0 < r ∧ hexVertex o r θ 0 = p.val :=
    polar_parameters o p.val (fun eq => absent (eq ▸ p.property))
  choose radius phase positive starts using parameters
  let v (p : ↥S) := hexVertex o (radius p) (phase p)
  let orbit (p : ↥S) := orbitPoints (v p)
  have mem (p : ↥S) (x : Point) : x ∈ orbit p ↔ ∃ k, v p k = x := by simp [orbit,orbitPoints]
  have contains (p : ↥S) : p.val ∈ orbit p := (mem p p.val).2 ⟨0,starts p⟩
  have subset (p : ↥S) : orbit p ⊆ S := by
    intro x hx
    obtain ⟨k,rfl⟩ := (mem p x).1 hx
    exact whole_ring closed 0 ((starts p).symm ▸ p.property) k
  have stable (p : ↥S) : ∀ x ∈ orbit p, sixtyDegreeTurn o x ∈ orbit p := by
    intro x hx
    obtain ⟨k,rfl⟩ := (mem p x).1 hx
    exact (mem p _).2 ⟨k+1,(sixtyDegreeTurn_vertex o (radius p) (phase p) k).symm⟩
  have covers {p q : ↥S} {x : Point} (hp : x ∈ orbit p) (hq : x ∈ orbit q) : orbit p ⊆ orbit q := by
    obtain ⟨j,rfl⟩ := (mem p x).1 hp
    intro y hy
    obtain ⟨k,rfl⟩ := (mem p y).1 hy
    exact whole_ring (stable q) j hq k
  let orbits := Finset.univ.image orbit
  let e : Fin orbits.card ≃ ↥orbits := (Fintype.equivFinOfCardEq (by simp)).symm
  have pick (i : Fin orbits.card) : ∃ p : ↥S, orbit p = (e i).val := by
    obtain ⟨p,_,eq⟩ := Finset.mem_image.mp (e i).property
    exact ⟨p,eq⟩
  choose repr represents using pick
  let r (i : Fin orbits.card) := radius (repr i)
  let θ (i : Fin orbits.card) := phase (repr i)
  refine ⟨orbits.card, r, θ, fun i => positive (repr i), ?_, ?_⟩
  · rintro ⟨i,k⟩ ⟨j,l⟩ eq
    change v (repr i) k = v (repr j) l at eq
    have first : v (repr i) k ∈ orbit (repr i) := (mem _ _).2 ⟨k,rfl⟩
    have other : v (repr i) k ∈ orbit (repr j) := (mem _ _).2 ⟨l,eq.symm⟩
    have same : orbit (repr i) = orbit (repr j) := Finset.Subset.antisymm (covers first other) (covers other first)
    have ij : i = j := e.injective (Subtype.ext ((represents i).symm.trans (same.trans (represents j))))
    subst j
    exact Prod.ext rfl (hex_vertex_injective o (positive (repr i)) _ eq)
  · ext x
    constructor
    · intro hx
      obtain ⟨⟨i,k⟩,_,rfl⟩ := Finset.mem_image.mp hx
      exact subset (repr i) ((mem _ _).2 ⟨k,rfl⟩)
    · intro hx
      let p : ↥S := ⟨x,hx⟩
      have listed : orbit p ∈ orbits := Finset.mem_image.mpr ⟨p, Finset.mem_univ _, rfl⟩
      let i := e.symm ⟨orbit p,listed⟩
      have same : orbit (repr i) = orbit p := (represents i).trans (by simp [i])
      obtain ⟨k,eq⟩ := (mem (repr i) x).1 (same.symm ▸ contains p)
      exact Finset.mem_image.mpr ⟨(i,k),Finset.mem_univ _,eq⟩

/-- A sixty-degree rotation-invariant general-position set avoiding convex octagons has at
most sixty points, assuming the archived finite refutation. The centre may be supplied freely. -/
theorem sixfold_set_bound_of_refutation (S : Finset Point) (o : Point)
    (gp : GeneralPosition S) (closed : ∀ x ∈ S, sixtyDegreeTurn o x ∈ S)
    (no : ¬ HasConvexNGon 8 S)
    (refuted : Std.Sat.CNF.Unsat (ArchivedResearchCNF.formula ArchivedBase479e31a9e8d58d752c86.pages)) :
    S.card ≤ 60 := by
  by_cases small : S.card ≤ 1
  · omega
  obtain ⟨m,r,θ,positive,distinct,same⟩ := decompose_sixfold_set S o (sixfold_centre_absent (by omega) gp closed) closed
  rw [← same] at gp no ⊢
  exact (sixty_vertices_of_no_octagon o r θ positive distinct gp no refuted).2

theorem sixty_one_points_of_refutation (S : Finset Point) (o : Point)
    (gp : GeneralPosition S) (closed : ∀ x ∈ S, sixtyDegreeTurn o x ∈ S) (size : 61 ≤ S.card)
    (refuted : Std.Sat.CNF.Unsat (ArchivedResearchCNF.formula ArchivedBase479e31a9e8d58d752c86.pages)) :
    HasConvexNGon 8 S := by
  by_contra no
  have upper := sixfold_set_bound_of_refutation S o gp closed no refuted
  omega

end HistoricalSixfoldAngles
