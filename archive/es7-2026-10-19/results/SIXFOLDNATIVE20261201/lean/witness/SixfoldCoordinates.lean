import EightfoldVerifiedChains
import ErdosSzekeres.Suk.Reflection

/-! # The sixfold archive's oblique coordinates and its Euclidean realization -/

set_option autoImplicit false
namespace SixfoldCoordinates
open ErdosSzekeres EightfoldCoordinates

def oblique (w : Array ℤ) : ℤ × ℤ :=
  let v := fun i : Nat ↦ w[i]?.getD 0
  (v 0-v 2-v 3+v 5,v 1+v 2-v 4-v 5)

def rows (text : String) : Array (ℤ × ℤ) :=
  (((text.splitOn "\n").filter (· != "")).map (fun s ↦ oblique ((s.splitOn " ").filterMap String.toInt?).toArray)).toArray

/-- Read the exact historical coefficient text, including comments and blank lines. -/
def sourceRows (text : String) : Array (ℤ × ℤ) :=
  let lines := (text.splitOn "\n").map (fun s ↦ ((s.splitOn "#").head!).trim)
  ((lines.filter (· != "")).map (fun s ↦ oblique ((s.splitOn " ").filterMap String.toInt?).toArray)).toArray

/-- Integer coordinates with strictly ordered first component in the six supplied examples. -/
def chart (p : ℤ × ℤ) : Fin 2 → Quad := ![⟨p.1+3*p.2,0⟩,⟨p.2,0⟩]

/-- The usual real plane with sixth root of unity (1/2, √3/2). -/
noncomputable def euclidean (p : ℤ × ℤ) : Point := ![(p.1:ℝ)+(p.2:ℝ)/2, Real.sqrt 3*(p.2:ℝ)/2]

noncomputable def toEuclidean : Point ≃ₗ[ℝ] Point where
  toFun p := ![p 0-5*p 1/2,Real.sqrt 3*p 1/2]
  invFun p := ![p 0+5*p 1/Real.sqrt 3,2*p 1/Real.sqrt 3]
  left_inv p := by
    have h : Real.sqrt 3 ≠ 0 := (Real.sqrt_pos.mpr (by norm_num)).ne'
    ext i;fin_cases i <;> simp <;> field_simp; ring
  right_inv p := by
    have h : Real.sqrt 3 ≠ 0 := (Real.sqrt_pos.mpr (by norm_num)).ne'
    ext i;fin_cases i <;> simp <;> field_simp; ring
  map_add' p q := by ext i;fin_cases i <;> simp <;> ring
  map_smul' r p := by ext i;fin_cases i <;> simp <;> ring

@[simp] theorem chart_euclidean (p : ℤ × ℤ) : toEuclidean (point (chart p))=euclidean p := by
  ext i
  fin_cases i <;> simp [toEuclidean,point,chart,euclidean,realValue,Zsqrtd.toReal]; ring

theorem euclidean_injective : Function.Injective euclidean := by
  intro p q eq
  have s : (0:ℝ)<Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have a := congrArg (fun x : Point ↦ x 0) eq
  have b := congrArg (fun x : Point ↦ x 1) eq
  simp [euclidean] at a b
  have y : (p.2:ℝ)=q.2 := by nlinarith
  have x : (p.1:ℝ)=q.1 := by linarith
  exact Prod.ext (by exact_mod_cast x) (by exact_mod_cast y)

theorem gp_image {W : Finset Point} (gp : GeneralPosition W) : GeneralPosition (W.image toEuclidean) := by
  classical
  rw [generalPosition_iff_orient_ne_zero] at gp ⊢
  intro a ha b hb c hc ab ac bc
  obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp ha
  obtain ⟨v,hv,rfl⟩ := Finset.mem_image.mp hb
  obtain ⟨w,hw,rfl⟩ := Finset.mem_image.mp hc
  have before := gp u hu v hv w hw (fun e ↦ ab (congrArg toEuclidean e))
    (fun e ↦ ac (congrArg toEuclidean e)) (fun e ↦ bc (congrArg toEuclidean e))
  have det : orient (toEuclidean u) (toEuclidean v) (toEuclidean w) = Real.sqrt 3/2*orient u v w := by
    simp [toEuclidean,orient];ring
  rw [det]
  exact mul_ne_zero (by positivity) before

theorem bound_image {W : Finset Point} {m : Nat} (bd : LowerBound.ConvexBound m W) (e : Point ≃ₗ[ℝ] Point) :
    LowerBound.ConvexBound m (W.image e) := by
  classical
  intro T sub conv
  have selected : HasConvexNGon T.card (W.image e) := ⟨T,sub,rfl,conv⟩
  have back : HasConvexNGon T.card W := by
    simpa [Finset.image_image,Function.comp_def] using selected.linearEquiv e.symm
  obtain ⟨U,inside,size,cv⟩ := back
  exact size ▸ bd U inside cv

def next (p : ℤ × ℤ) : ℤ × ℤ := (-p.2,p.1+p.2)
noncomputable def sixtyDegrees (x : Point) : Point :=
  ![x 0/2-Real.sqrt 3*x 1/2,Real.sqrt 3*x 0/2+x 1/2]

theorem euclidean_next (p : ℤ × ℤ) : euclidean (next p)=sixtyDegrees (euclidean p) := by
  have h := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)
  ext i;fin_cases i
  · simp [euclidean,next,sixtyDegrees]
    linear_combination (p.2:ℝ)/4 * h
  · simp [euclidean,next,sixtyDegrees]
    ring

theorem closed {n : Nat} {xy : Fin n → ℤ × ℤ} (h : ∀ i, ∃ j, next (xy i)=xy j) :
    ∀ p ∈ Finset.univ.image (fun i ↦ euclidean (xy i)), sixtyDegrees p ∈ Finset.univ.image (fun i ↦ euclidean (xy i)) := by
  intro p hp
  obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hp
  obtain ⟨j,hj⟩ := h i
  exact Finset.mem_image.mpr ⟨j,Finset.mem_univ j,(congrArg euclidean hj).symm.trans (euclidean_next _)⟩

theorem avoids_origin {n : Nat} {xy : Fin n → ℤ × ℤ} (h : ∀ i, xy i≠(0,0)) :
    (0:Point)∉Finset.univ.image (fun i ↦ euclidean (xy i)) := by
  intro bad
  obtain ⟨i,_,eq⟩ := Finset.mem_image.mp bad
  apply h i
  apply euclidean_injective
  rw [eq]
  ext j;fin_cases j <;> simp [euclidean]

end SixfoldCoordinates

assert_no_sorry SixfoldCoordinates.gp_image
assert_no_sorry SixfoldCoordinates.bound_image
assert_no_sorry SixfoldCoordinates.closed
