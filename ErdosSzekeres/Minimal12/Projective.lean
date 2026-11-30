import ErdosSzekeres.Minimal12.OrderType
import Mathlib.LinearAlgebra.Matrix.Determinant.Misc

/-! A homogeneous vector realization would have an affine chart containing
every label on its positive side. Two disjoint supporting edges in the sign
table give the chart explicitly. -/

namespace ErdosSzekeres.Minimal12

def bracket₃ {R : Type*} [CommRing R] (a b c : Fin 3 → R) : R :=
  (a 1 * b 2 - a 2 * b 1) * c 0 +
  (a 2 * b 0 - a 0 * b 2) * c 1 +
  (a 0 * b 1 - a 1 * b 0) * c 2

theorem bracket₃_eq_det {R : Type*} [CommRing R] (a b c : Fin 3 → R) :
    bracket₃ a b c = Matrix.det ![a,b,c] := by
  rw [Matrix.det_fin_three]
  simp [bracket₃]
  ring

def VectorRealizes (p : Vertex → Fin 3 → ℝ) : Prop :=
  ∀ a b c : Vertex,
    (0 < bracket₃ (p a) (p b) (p c) ↔ 0 < chi ⟨a,b,c⟩) ∧
    (bracket₃ (p a) (p b) (p c) < 0 ↔ chi ⟨a,b,c⟩ < 0)

private def dot (u v : Fin 3 → ℝ) := u 0 * v 0 + u 1 * v 1 + u 2 * v 2

private def cross (u v : Fin 3 → ℝ) : Fin 3 → ℝ :=
  ![u 1*v 2-u 2*v 1, u 2*v 0-u 0*v 2, u 0*v 1-u 1*v 0]

private theorem separating_edges : ∀ v : Vertex,
    0 ≤ chi ⟨3,8,v⟩ ∧ 0 ≤ chi ⟨4,6,v⟩ ∧ (0 < chi ⟨3,8,v⟩ ∨ 0 < chi ⟨4,6,v⟩) := by
  decide +kernel

private theorem positive_chart {p : Vertex → Fin 3 → ℝ} (h : VectorRealizes p) :
    ∃ u : Fin 3 → ℝ, ∀ i, 0 < dot u (p i) := by
  let u := cross (p 3) (p 8) + cross (p 4) (p 6)
  refine ⟨u,fun i => ?_⟩
  have eq : dot u (p i) = bracket₃ (p 3) (p 8) (p i) + bracket₃ (p 4) (p 6) (p i) := by
    simp [u,cross,dot,bracket₃]
    ring
  rw [eq]
  obtain ⟨ha,hb,hc⟩ := separating_edges i
  have h₁ := (h 3 8 i).2.not.mpr (not_lt.mpr ha)
  have h₂ := (h 4 6 i).2.not.mpr (not_lt.mpr hb)
  rcases hc with hc | hc
  · exact add_pos_of_pos_of_nonneg ((h 3 8 i).1.mpr hc) (le_of_not_gt h₂)
  · exact add_pos_of_nonneg_of_pos (le_of_not_gt h₁) ((h 4 6 i).1.mpr hc)

private def nextAxis (k : Fin 3) : Fin 3 := k + 1

private noncomputable def project (u : Fin 3 → ℝ) (k : Fin 3) (x : Fin 3 → ℝ) : Point :=
  ![u k * x (nextAxis k) / dot u x, x (nextAxis (nextAxis k)) / dot u x]

private theorem project_area (u : Fin 3 → ℝ) (k : Fin 3) (x y z : Fin 3 → ℝ)
    (hx : dot u x ≠ 0) (hy : dot u y ≠ 0) (hz : dot u z ≠ 0) :
    orient (project u k x) (project u k y) (project u k z) * (dot u x * dot u y * dot u z) =
      u k ^ 2 * bracket₃ x y z := by
  have small : ∀ k : Fin 3, nextAxis k = ![1,2,0] k := by decide
  fin_cases k <;> simp [orient,project,small] <;> field_simp [hx,hy,hz] <;> unfold dot bracket₃ <;> ring

/-- A projective realization with the prescribed bracket signs yields an ordinary real-plane realization. -/
theorem affine_of_vectors {p : Vertex → Fin 3 → ℝ} (h : VectorRealizes p) :
    ∃ q : Plane, RealizesOn Set.univ q := by
  obtain ⟨u,hu⟩ := positive_chart h
  have nonzero : ∃ k : Fin 3, u k ≠ 0 := by
    by_contra! hz
    have pos := hu 0
    simp [dot,hz] at pos
  obtain ⟨k,hk⟩ := nonzero
  refine ⟨fun i => project u k (p i),?_⟩
  intro a _ b _ c _
  have den := mul_pos (mul_pos (hu a) (hu b)) (hu c)
  have num := sq_pos_of_ne_zero hk
  have eq := project_area u k (p a) (p b) (p c) (hu a).ne' (hu b).ne' (hu c).ne'
  constructor
  · rw [← (h a b c).1, ← mul_pos_iff_of_pos_right den,eq,mul_pos_iff_of_pos_left num]
  · have hn : (orient (project u k (p a)) (project u k (p b)) (project u k (p c)) *
          (dot u (p a) * dot u (p b) * dot u (p c)) < 0) ↔
          orient (project u k (p a)) (project u k (p b)) (project u k (p c)) < 0 := by
      simp [mul_neg_iff,den,not_lt_of_ge den.le]
    rw [← (h a b c).2,← hn,eq]
    simp [mul_neg_iff,num,not_lt_of_ge num.le]

/-- No twelve real homogeneous vectors realize the full rank-three sign table. -/
theorem vector_nonrealizable (p : Vertex → Fin 3 → ℝ) : ¬ VectorRealizes p := by
  intro h
  obtain ⟨q,hq⟩ := affine_of_vectors h
  exact nonrealizable q hq

/-- Relabeling, rescaling the individual vectors and reversing the ambient
orientation cannot produce a representation of the reorientation class. -/
theorem reorientation_nonrealizable (p : Vertex → Fin 3 → ℝ) (f : Equiv.Perm Vertex)
    (g : ℝ) (s : Vertex → ℝ) :
    ¬ ∀ a b c : Vertex,
      (0 < g * s a * s b * s c * bracket₃ (p (f a)) (p (f b)) (p (f c)) ↔ 0 < chi ⟨a,b,c⟩) ∧
      (g * s a * s b * s c * bracket₃ (p (f a)) (p (f b)) (p (f c)) < 0 ↔ chi ⟨a,b,c⟩ < 0) := by
  let q (i : Vertex) : Fin 3 → ℝ :=
    ![g * s i * p (f i) 0,s i * p (f i) 1,s i * p (f i) 2]
  have eq (a b c : Vertex) : bracket₃ (q a) (q b) (q c) =
      g * s a * s b * s c * bracket₃ (p (f a)) (p (f b)) (p (f c)) := by
    simp [q,bracket₃]
    ring
  intro h
  exact vector_nonrealizable q fun a b c => by rw [eq]; exact h a b c

end ErdosSzekeres.Minimal12
