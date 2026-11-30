import ErdosSzekeres.OrientationGeometry
import Mathlib.NumberTheory.Zsqrtd.ToReal
import Mathlib.Data.Fin.VecNotation
import Mathlib.Util.AssertNoSorry
import Mathlib.Tactic

/-! # Exact real orientations of the archived eightfold point configurations -/

set_option autoImplicit false
namespace EightfoldCoordinates
open ErdosSzekeres
abbrev Quad := Zsqrtd 2

noncomputable def realValue : Quad →+* ℝ := Zsqrtd.toReal (by decide : (0:ℤ)≤2)

/-- An exact strict sign test using integers. -/
def positive (z : Quad) : Bool :=
  if 0≤z.im then if 0<z.re then true else decide (z.re^2<2*z.im^2)
  else if 0≤z.re then decide (2*z.im^2<z.re^2) else false

theorem positive_iff (z : Quad) : positive z=true ↔ 0<realValue z := by
  rcases z with ⟨a,b⟩
  change _ ↔ 0<(a:ℝ)+(b:ℝ)*Real.sqrt 2
  have root : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have square : ((b:ℝ)*Real.sqrt 2)^2=2*(b:ℝ)^2 := by
    rw [mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ)≤2)]; ring
  by_cases hb : 0≤b
  · have hb' : (0:ℝ)≤b := by exact_mod_cast hb
    have prod := mul_nonneg hb' root.le
    by_cases ha : 0<a
    · simp only [positive,hb,ha,ite_true,true_iff]
      exact add_pos_of_pos_of_nonneg (by exact_mod_cast ha) prod
    · have ha' : (a:ℝ)≤0 := by exact_mod_cast (le_of_not_gt ha)
      simp only [positive,hb,ha,ite_true,ite_false,decide_eq_true_eq]
      calc (a^2<2*b^2) ↔ (-(a:ℝ))^2<((b:ℝ)*Real.sqrt 2)^2 := by
                              rw [square,neg_sq]; exact_mod_cast Iff.rfl
        _ ↔ _ := (sq_lt_sq₀ (neg_nonneg.mpr ha') prod).trans (by constructor <;> intro h <;> linarith)
  · have hb' : (b:ℝ)<0 := by exact_mod_cast (lt_of_not_ge hb)
    have prod := mul_neg_of_neg_of_pos hb' root
    by_cases ha : 0≤a
    · have ha' : (0:ℝ)≤a := by exact_mod_cast ha
      simp only [positive,hb,ha,ite_true,ite_false,decide_eq_true_eq]
      calc (2*b^2<a^2) ↔ (-((b:ℝ)*Real.sqrt 2))^2<(a:ℝ)^2 := by
                            rw [neg_sq,square]; exact_mod_cast Iff.rfl
        _ ↔ _ := (sq_lt_sq₀ (neg_nonneg.mpr prod.le) ha').trans (by constructor <;> intro h <;> linarith)
    · have ha' : (a:ℝ)<0 := by exact_mod_cast (lt_of_not_ge ha)
      simp only [positive,hb,ha,ite_false,Bool.false_eq_true,false_iff]
      linarith

/-- Coordinates in the original coefficient convention, scaled uniformly by √2. -/
def qpoint (w : Array ℤ) : Fin 2 → Quad :=
  let v := fun i : ℕ ↦ w[i]?.getD 0
  ![⟨v 1-v 3-v 5+v 7,v 0-v 4⟩,⟨v 1+v 3-v 5-v 7,v 2-v 6⟩]

noncomputable def point (a : Fin 2 → Quad) : Point := fun k ↦ realValue (a k)

theorem real_orient (a b c : Fin 2 → Quad) :
    orient (point a) (point b) (point c)=realValue (orient a b c) := by
  simp [orient,point]

theorem difference_pos (a b : Quad) : positive (b-a)=true ↔ realValue a<realValue b := by
  rw [positive_iff,map_sub]; exact sub_pos

def rows (s : String) : Array (Fin 2 → Quad) :=
  (((s.splitOn "\n").filter (· != "")).map (fun line ↦ qpoint ((line.splitOn " ").filterMap String.toInt?).toArray)).toArray

/-- Colexicographic rank of the increasing triple i,j,k in the sign table. -/
def rank (i j k : Nat) : Nat := k*(k-1)*(k-2)/6 + j*(j-1)/2 + i

def tableBit (b : ByteArray) (i j k : Nat) : Bool :=
  let r := rank i j k
  let x := (b[r/4]?.getD 48).toNat
  let h := if x≤57 then x-48 else x-87
  h.testBit (r%4)

def matchesBit (label : Bool) (z : Quad) := if label then positive z else positive (-z)

theorem matches_sign {label : Bool} {z : Quad} (ok : matchesBit label z=true) :
    realValue z≠0 ∧ (0<realValue z ↔ label=true) := by
  cases label with
  | false =>
    have h := (positive_iff (-z)).mp ok
    rw [map_neg] at h
    simp only [Bool.false_eq_true,iff_false]
    constructor <;> linarith
  | true =>
    have h := (positive_iff z).mp ok
    simp [h.ne',h]

def checked {n : Nat} (a : Fin n → Fin 2 → Quad) (bits : ByteArray) : Prop :=
  (∀ i j : Fin n, i<j → positive (a j 0-a i 0)=true) ∧
  (∀ i j k : Fin n, i<j → j<k → matchesBit (tableBit bits i j k) (orient (a i) (a j) (a k))=true)

instance {n : Nat} (a : Fin n → Fin 2 → Quad) (bits : ByteArray) : Decidable (checked a bits) := by
  unfold checked; infer_instance

theorem sorted_x {n : Nat} {a : Fin n → Fin 2 → Quad} {bits : ByteArray} (ok : checked a bits) :
    StrictMono (fun i ↦ point (a i) 0) := fun i j h ↦ (difference_pos _ _).mp (ok.1 i j h)

theorem table_orientation {n : Nat} {a : Fin n → Fin 2 → Quad} {bits : ByteArray}
    (ok : checked a bits) {i j k : Fin n} (ij : i<j) (jk : j<k) :
    orient (point (a i)) (point (a j)) (point (a k))≠0 ∧
    (0<orient (point (a i)) (point (a j)) (point (a k)) ↔ tableBit bits i j k=true) := by
  rw [real_orient]
  exact matches_sign (ok.2 i j k ij jk)

theorem general_position {n : Nat} {a : Fin n → Fin 2 → Quad} {bits : ByteArray} (ok : checked a bits) :
    GeneralPosition (Finset.univ.image fun i ↦ point (a i)) := by
  classical
  apply (generalPosition_iff_orient_ne_zero _).2
  intro u hu v hv w hw uv uw vw
  obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hu
  obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hv
  obtain ⟨k,_,rfl⟩ := Finset.mem_image.mp hw
  have ij : i≠j := fun e ↦ uv (e ▸ rfl)
  have ik : i≠k := fun e ↦ uw (e ▸ rfl)
  have jk : j≠k := fun e ↦ vw (e ▸ rfl)
  let P := fun i ↦ point (a i)
  have asc {x y z : Fin n} (a' : x<y) (b' : y<z) : orient (P x) (P y) (P z)≠0 :=
    (table_orientation ok a' b').1
  have rot {u v w : Point} (h : orient u v w≠0) : orient v w u≠0 := by rwa [orient_cycle]
  have flip {u v w : Point} (h : orient u v w≠0) : orient u w v≠0 := by
    rw [orient_swap]; exact neg_ne_zero.mpr h
  rcases lt_or_gt_of_ne ij with h|h
  · rcases lt_or_gt_of_ne jk with h'|h'
    · exact asc h h'
    · rcases lt_or_gt_of_ne ik with h''|h''
      · exact flip (asc h'' h')
      · exact rot (asc h'' h)
  · rcases lt_or_gt_of_ne ik with h'|h'
    · exact flip (rot (asc h h'))
    · rcases lt_or_gt_of_ne jk with h''|h''
      · exact rot (rot (asc h'' h'))
      · exact flip (rot (rot (asc h'' h)))

end EightfoldCoordinates

assert_no_sorry EightfoldCoordinates.positive_iff
assert_no_sorry EightfoldCoordinates.general_position
assert_no_sorry EightfoldCoordinates.table_orientation
