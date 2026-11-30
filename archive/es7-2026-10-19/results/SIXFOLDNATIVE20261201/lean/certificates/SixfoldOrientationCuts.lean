import CheckedQuadratic
import ErdosSzekeres.Orientation
import Mathlib.Data.Fin.VecNotation

/-! # Incompatible strict orientation signs on ten sixfold orbits -/

set_option autoImplicit false
namespace SixfoldOrientationCuts
open CheckedQuadratic ErdosSzekeres

abbrev Index := Fin 20
abbrev Lin := Index → ℤ
abbrev XY := ℝ × ℝ

def spin {G : Type*} [AddGroup G] : Nat → G × G → G × G
  | 0,p => p
  | k+1,p => let v := spin k p; (-v.2,v.1+v.2)

def ix (v : Nat) : Index := ⟨v/6%10,by omega⟩
def iy (v : Nat) : Index := ⟨10+v/6%10,by omega⟩
def basis (j : Index) : Lin := fun i ↦ if i=j then 1 else 0
def vectors (v : Nat) : Lin × Lin := spin (v%6) (basis (ix v),basis (iy v))
def oblique (x : Assignment 20) (v : Nat) : XY := spin (v%6) (x (ix v),x (iy v))
def coordinates (x : Assignment 20) (v : Nat) : Fin 2 → ℝ := ![(oblique x v).1,(oblique x v).2]

@[simp] theorem dot_basis (j : Index) (x : Assignment 20) : dot (basis j) x=x j := by
  simp [dot,basis,ite_mul]
@[simp] theorem dot_neg (u : Lin) (x : Assignment 20) : dot (-u) x= -dot u x := by simp [dot,Finset.sum_neg_distrib]
@[simp] theorem dot_add (u v : Lin) (x : Assignment 20) : dot (u+v) x=dot u x+dot v x := by simp [dot,add_mul,Finset.sum_add_distrib]
@[simp] theorem dot_sub (u v : Lin) (x : Assignment 20) : dot (u-v) x=dot u x-dot v x := by simp [dot,sub_mul,Finset.sum_sub_distrib]

private theorem evaluate_spin (k : Nat) (w : Lin × Lin) (x : Assignment 20) :
    (dot (spin k w).1 x,dot (spin k w).2 x)=spin k (dot w.1 x,dot w.2 x) := by
  induction k with
  | zero => rfl
  | succ k ih => simp [spin,←ih]

theorem eval_vectors (v : Nat) (x : Assignment 20) :
    (dot (vectors v).1 x,dot (vectors v).2 x)=oblique x v := by
  simpa [vectors,oblique] using evaluate_spin (v%6) (basis (ix v),basis (iy v)) x

@[noinline] def store (v : Lin) : Lin :=
  let entries := Vector.ofFn v
  fun i ↦ entries[i.val]
@[simp] theorem store_eq (v : Lin) : store v=v := by ext i;simp [store]

def outer (u v : Lin) : Coeff 20 := fun i j ↦ u i*v j
theorem form_outer (u v : Lin) (x : Assignment 20) : form (outer u v) x=dot u x*dot v x := by
  simp only [form,dot,outer,Int.cast_mul]
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  simp only [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem form_add (A B : Coeff 20) (x : Assignment 20) : form (A+B) x=form A x+form B x := by
  simp [form,dot,add_mul,mul_add,Finset.sum_add_distrib]

theorem form_sub (A B : Coeff 20) (x : Assignment 20) : form (A-B) x=form A x-form B x := by
  simp [form,dot,sub_mul,mul_sub,Finset.sum_sub_distrib]

def symmetricProduct (u v : Lin) := outer u v+outer v u
theorem form_product (u v : Lin) (x : Assignment 20) : form (symmetricProduct u v) x=2*dot u x*dot v x := by
  rw [symmetricProduct,form_add,form_outer,form_outer];ring

structure Record where
  a : Nat
  b : Nat
  c : Nat
  variableId : Nat
  positive : Bool
  weight : Nat
  deriving Inhabited,DecidableEq

def signedArea (r : Record) (x : Assignment 20) : ℝ :=
  let d := orient (coordinates x r.a) (coordinates x r.b) (coordinates x r.c)
  if r.positive then d else -d

def areaMatrix (r : Record) : Coeff 20 :=
  let a := vectors r.a
  let b := vectors r.b
  let c := vectors r.c
  symmetricProduct (store (b.1-a.1)) (store (c.2-a.2))-symmetricProduct (store (b.2-a.2)) (store (c.1-a.1))

theorem form_area (r : Record) (x : Assignment 20) :
    form (areaMatrix r) x=2*orient (coordinates x r.a) (coordinates x r.b) (coordinates x r.c) := by
  have first (k : Nat) : dot (vectors k).1 x=(oblique x k).1 := congrArg Prod.fst (eval_vectors k x)
  have second (k : Nat) : dot (vectors k).2 x=(oblique x k).2 := congrArg Prod.snd (eval_vectors k x)
  simp only [areaMatrix,store_eq,form_sub,form_product,dot_sub,first,second,orient,coordinates,
    Matrix.cons_val_zero,Matrix.cons_val_one]
  ring

def signedMatrix (r : Record) : Coeff 20 :=
  let A := areaMatrix r
  let d : ℤ := if r.positive then -(r.weight:ℤ) else (r.weight:ℤ)
  fun i j ↦ d*A i j

theorem form_signed (r : Record) (x : Assignment 20) :
    form (signedMatrix r) x= -2*((r.weight:ℝ)*signedArea r x) := by
  unfold signedMatrix
  rw [scaled_form _ (areaMatrix r) _ (fun _ _ ↦ rfl),form_area]
  cases s : r.positive <;> simp [signedArea,s] <;> ring

def sumMatrices (ms : List (Coeff 20)) : Coeff 20 := fun i j ↦ (ms.map (fun m ↦ m i j)).sum

/-- The integer factors are materialized once per orientation record. -/
structure Factors where
  bx : Vector ℤ 20
  by' : Vector ℤ 20
  cx : Vector ℤ 20
  cy : Vector ℤ 20
  weight : ℤ

def factors (r : Record) : Factors :=
  let a := vectors r.a
  let b := vectors r.b
  let c := vectors r.c
  ⟨Vector.ofFn (b.1-a.1),Vector.ofFn (b.2-a.2),Vector.ofFn (c.1-a.1),Vector.ofFn (c.2-a.2),
   if r.positive then -(r.weight:ℤ) else r.weight⟩

def factorsMatrix (f : Factors) : Coeff 20 := fun i j ↦
  f.weight*((f.bx[i.val]*f.cy[j.val]+f.cy[i.val]*f.bx[j.val])-
            (f.by'[i.val]*f.cx[j.val]+f.cx[i.val]*f.by'[j.val]))

@[simp] theorem factors_matrix (r : Record) : factorsMatrix (factors r)=signedMatrix r := by
  funext i j
  simp [factorsMatrix,factors,signedMatrix,areaMatrix,symmetricProduct,outer]

def matrix (rs : List Record) : Box 20 :=
  let data := rs.map factors
  pack (sumMatrices (data.map factorsMatrix))

private theorem form_list (rs : List Record) (x : Assignment 20) :
    form (sumMatrices (rs.map signedMatrix)) x= -2*((rs.map (fun r ↦ (r.weight:ℝ)*signedArea r x)).sum) := by
  induction rs with
  | nil => simp [sumMatrices,form,dot]
  | cons r rs ih =>
    have add : sumMatrices ((r::rs).map signedMatrix) = signedMatrix r+sumMatrices (rs.map signedMatrix) := by
      funext i j;simp [sumMatrices]
    rw [add,form_add,form_signed,ih]
    simp only [List.map_cons,List.sum_cons]
    ring

def valid (rs : List Record) : Bool :=
  (!rs.isEmpty) && (rs.all (fun r ↦ decide (r.a<r.b ∧ r.b<r.c ∧ r.c<60 ∧ 0<r.weight)) &&
    check 20 (matrix rs) 1)

theorem excludes {rs : List Record} (ok : valid rs=true) (x : Assignment 20) :
    ¬∀ r∈rs,0<signedArea r x := by
  intro all
  obtain ⟨nonempty,both⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨bounds,pos⟩ := Bool.and_eq_true_iff.mp both
  have weight (r : Record) (h : r∈rs) : (0:ℝ)<r.weight := by
    exact_mod_cast (of_decide_eq_true (List.all_eq_true.mp bounds _ h)).2.2.2
  have terms (r : Record) (h : r∈rs) := mul_pos (weight _ h) (all _ h)
  have sum_pos {ys : List Record} (cover : ∀ r∈ys,r∈rs) (ne : ys≠[]) :
      0<(ys.map (fun r ↦ (r.weight:ℝ)*signedArea r x)).sum := by
    induction ys with
    | nil => exact (ne rfl).elim
    | cons r qs ih =>
      have first := terms r (cover _ (List.mem_cons_self ..))
      cases qs with
      | nil => simpa using first
      | cons b bs =>
        exact add_pos first (ih (fun z h ↦ cover _ (List.mem_cons_of_mem _ h)) (by simp))
  have strict := sum_pos (ys:=rs) (fun _ h ↦ h) (by intro eq;simp [eq] at nonempty)
  have good := check_sound (matrix rs) 1 (by decide) pos x
  have cache : entry (matrix rs)=sumMatrices (rs.map signedMatrix) := by
    simp [matrix,List.map_map,Function.comp_def]
  rw [cache,form_list] at good
  linarith

end SixfoldOrientationCuts

assert_no_sorry SixfoldOrientationCuts.excludes
