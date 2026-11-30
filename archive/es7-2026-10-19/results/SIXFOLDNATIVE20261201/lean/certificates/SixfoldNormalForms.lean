import SixfoldArchiveCuts

/-! Exact chord inequalities for sixfold seeds ordered by radius in the first sextant. -/

set_option autoImplicit false
namespace SixfoldNormalForms
open CheckedQuadratic SixfoldOrientationCuts ErdosSzekeres

def A (x : Assignment 20) (i : Nat) := x (ix (6*i))
def B (x : Assignment 20) (i : Nat) := x (iy (6*i))
def direction (x : Assignment 20) (i j : Nat) := A x i*B x j-B x i*A x j
def normSq (x : Assignment 20) (i : Nat) := A x i*A x i+A x i*B x i+B x i*B x i

structure Normal (x : Assignment 20) : Prop where
  insideA : ∀ i : Nat,i<10 → 0<A x i
  axis : B x 0=0
  insideB : ∀ i : Nat, (0 < i) → i < 10 → 0 < B x i
  decreasing : ∀ i j : Nat,i<j → j<10 → normSq x j<normSq x i

theorem Normal.b_nonnegative {x : Assignment 20} (h : Normal x) {i : Nat} (hi : i<10) : 0≤B x i := by
  by_cases z:i=0
  · simp [z,h.axis]
  · exact (h.insideB i (Nat.pos_of_ne_zero z) hi).le

def phasePairs : List (Nat × Nat) :=
  (List.range' 1 9).flatMap fun i ↦ (List.range' (i+1) (9-i)).map fun j ↦ (i,j)
def phaseId (i j : Nat) := 5711+phasePairs.idxOf (i,j)

def RepresentsNormal (x : Assignment 20) (σ : Nat → Bool) : Prop :=
  Represents x σ ∧ ∀ i j : Nat, (0 < i) → i < j → j < 10 →
    if σ (phaseId i j) then 0<direction x i j else direction x i j<0

theorem standard_seed (x : Assignment 20) (i : Nat) :
    standard x (6*i)=![A x i+B x i/2,Real.sqrt 3*B x i/2] := by
  simp [standard,oblique,spin,A,B]

theorem euclidean_direction (x : Assignment 20) (i j : Nat) :
    orient ![0,0] (standard x (6*i)) (standard x (6*j))=Real.sqrt 3/2*direction x i j := by
  simp [standard_seed,orient,direction]
  ring

theorem euclidean_radius (x : Assignment 20) (i : Nat) :
    (standard x (6*i) 0)^2+(standard x (6*i) 1)^2=normSq x i := by
  simp [standard_seed,normSq]
  nlinarith only [show (Real.sqrt 3)^2=3 by norm_num,
    congrArg (fun z : ℝ ↦ z*(B x i)^2) (show (Real.sqrt 3)^2=3 by norm_num)]

inductive Q where
  | product (u v : Lin)
  | add (u v : Q)
  | sub (u v : Q)
  | scale (d : ℤ) (u : Q)

noncomputable def Q.eval (x : Assignment 20) : Q → ℝ
  | .product u v => dot u x*dot v x
  | .add u v => u.eval x+v.eval x
  | .sub u v => u.eval x-v.eval x
  | .scale d u => (d:ℝ)*u.eval x

def Q.mat : Q → Coeff 20
  | .product u v => symmetricProduct (store u) (store v)
  | .add u v => u.mat+v.mat
  | .sub u v => u.mat-v.mat
  | .scale d u => let a:=u.mat;fun i j ↦ d*a i j

theorem Q.form_mat (u : Q) (x : Assignment 20) : form u.mat x=2*u.eval x := by
  induction u with
  | product u v => simp [Q.mat,Q.eval,form_product];ring
  | add u v hu hv => simp only [Q.mat,Q.eval,form_add,hu,hv];ring
  | sub u v hu hv => simp only [Q.mat,Q.eval,form_sub,hu,hv];ring
  | scale d u h =>
    rw [Q.mat,scaled_form _ u.mat d (fun _ _ ↦ rfl),h,Q.eval]
    ring

def axisA (i : Nat) := basis (ix (6*i))
def axisB (i : Nat) := basis (iy (6*i))
def radial (i : Nat) : Q :=
  .add (.add (.product (axisA i) (axisA i)) (.product (axisA i) (axisB i))) (.product (axisB i) (axisB i))

def crossQ (u v : Lin × Lin) : Q := .sub (.product u.1 v.2) (.product u.2 v.1)
def triangle (a b c : Nat) : Q :=
  let u:=vectors a
  let v:=vectors b
  let w:=vectors c
  crossQ (v.1-u.1,v.2-u.2) (w.1-u.1,w.2-u.2)

@[simp] theorem eval_A (x : Assignment 20) (i : Nat) : dot (axisA i) x=A x i := dot_basis ..
@[simp] theorem eval_B (x : Assignment 20) (i : Nat) : dot (axisB i) x=B x i := dot_basis ..
@[simp] theorem eval_radial (x : Assignment 20) (i : Nat) : (radial i).eval x=normSq x i := by simp [radial,Q.eval,normSq]
@[simp] theorem eval_triangle (x : Assignment 20) (a b c : Nat) :
    (triangle a b c).eval x=orient (coordinates x a) (coordinates x b) (coordinates x c) := by
  have vx (v : Nat) := congrArg Prod.fst (eval_vectors v x)
  have vy (v : Nat) := congrArg Prod.snd (eval_vectors v x)
  simp only at vx vy
  simp [triangle,crossQ,Q.eval,coordinates,orient,vx,vy]

inductive Rule where
  | triple (r : Record)
  | phase (i j : Nat) (positive : Bool) (w : Nat)
  | wedge (i j : Nat) (plus : Bool) (w : Nat)
  | radius (i j w : Nat)
  deriving DecidableEq,Inhabited

def Rule.weight : Rule → Nat
  | .triple r => r.weight
  | .phase _ _ _ w | .wedge _ _ _ w | .radius _ _ w => w

def Rule.expr : Rule → Q
  | .triple r => .scale (if r.positive then 2 else -2) (triangle r.a r.b r.c)
  | .phase i j positive _ => .scale (if positive then 1 else -1) (crossQ (axisA i,axisB i) (axisA j,axisB j))
  | .wedge i j plus _ => .scale 2 (.add (.add (.product (axisA i) (axisA j))
      (if plus then .product (axisA i) (axisB j) else .product (axisB i) (axisA j))) (.product (axisB i) (axisB j)))
  | .radius i j _ => .scale 2 (.sub (radial i) (radial j))

def contrary (v : Nat) (s : Bool) : ℤ := if s then -(v:ℤ) else v
def Rule.Good (cl : List ℤ) : Rule → Prop
  | .triple r => r.a<r.b ∧ r.b<r.c ∧ r.c<60 ∧ boundVariable r=true ∧ contrary r.variableId r.positive∈cl
  | .phase i j pos _ => i<j ∧ j<10 ∧ (if i=0 then pos=true else contrary (phaseId i j) pos∈cl)
  | .wedge i j _ _ | .radius i j _ => i<j ∧ j<10

instance (cl : List ℤ) (r : Rule) : Decidable (r.Good cl) := by
  cases r <;> unfold Rule.Good <;> infer_instance

private theorem fixed_sign {cl : List ℤ} {v : Nat} {s : Bool} (positive : 0<v)
    (member : contrary v s∈cl) (σ : Nat → Bool) (fails : ¬Satisfies cl σ) : σ v=s := by
  by_contra bad
  apply fails
  refine ⟨contrary v s,member,?_⟩
  cases s <;> cases h:σ v <;> simp [contrary,h,positive] at bad ⊢

theorem Rule.positive {cl : List ℤ} {r : Rule} (ok : r.Good cl) (x : Assignment 20) (σ : Nat → Bool)
    (normal : Normal x) (model : RepresentsNormal x σ) (fails : ¬Satisfies cl σ) : 0<r.expr.eval x := by
  cases r with
  | triple r =>
    obtain ⟨ab,bc,cc,bind,lit⟩ := ok
    obtain ⟨id,canonical⟩ := Bool.and_eq_true_iff.mp bind
    have id_pos := of_decide_eq_true id
    have s := model.1 _ _ _ _ ab bc cc id_pos (beq_iff_eq.mp canonical)
    simp only [fixed_sign id_pos lit σ fails,oriented_standard] at s
    have scale : (0:ℝ)<Real.sqrt 3/2 := by positivity
    cases e:r.positive
    · simp only [e,Bool.false_eq_true,ite_false] at s
      have hd : orient (coordinates x r.a) (coordinates x r.b) (coordinates x r.c)<0 := by
        by_contra! h
        exact (not_lt_of_ge (mul_nonneg scale.le h)) s
      simp [Rule.expr,e,Q.eval]
      linarith only [hd]
    · simp only [e,ite_true] at s
      have hd := (mul_pos_iff_of_pos_left scale).mp s
      simp [Rule.expr,e,Q.eval]
      linarith only [hd]
  | phase i j s w =>
    obtain ⟨ij,j10,lit⟩ := ok
    have sg : if s then 0<direction x i j else direction x i j<0 := by
      by_cases empty:i=0
      · subst i
        simp at lit
        simp [lit,direction,normal.axis,mul_pos (normal.insideA 0 (by decide)) (normal.insideB j ij j10)]
      · simp [empty] at lit
        have hp : 0<phaseId i j := by unfold phaseId;omega
        simpa [fixed_sign hp lit σ fails] using model.2 i j (Nat.pos_of_ne_zero empty) ij j10
    cases s <;> simpa [Rule.expr,Q.eval,crossQ,direction] using sg
  | wedge i j plus w =>
    obtain ⟨ij,j10⟩ := ok
    have i10:=lt_trans ij j10
    have aa:=mul_pos (normal.insideA i i10) (normal.insideA j j10)
    have bb:=mul_nonneg (normal.b_nonnegative i10) (normal.b_nonnegative j10)
    cases plus <;> simp [Rule.expr,Q.eval] <;>
      nlinarith only [aa,bb,mul_nonneg (normal.insideA i i10).le (normal.b_nonnegative j10),
        mul_nonneg (normal.b_nonnegative i10) (normal.insideA j j10).le]
  | radius i j w =>
    obtain ⟨ij,j10⟩ := ok
    simp [Rule.expr,Q.eval,normal.decreasing i j ij j10]

end SixfoldNormalForms

assert_no_sorry SixfoldNormalForms.Rule.positive
