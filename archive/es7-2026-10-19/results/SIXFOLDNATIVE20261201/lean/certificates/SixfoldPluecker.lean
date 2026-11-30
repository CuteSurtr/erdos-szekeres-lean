import SixfoldBrackets

/-! The three-term Grassmann–Plücker identity for the historical sign clauses. -/

set_option autoImplicit false
namespace SixfoldBrackets
open ErdosSzekeres SixfoldOrientationCuts CheckedQuadratic

structure Five where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  deriving Inhabited,DecidableEq

def Five.pairs (q : Five) : Fin 3 → Triple × Triple :=
  ![(⟨q.a,q.b,q.c⟩,⟨q.a,q.d,q.e⟩),(⟨q.a,q.b,q.d⟩,⟨q.a,q.c,q.e⟩),(⟨q.a,q.b,q.e⟩,⟨q.a,q.c,q.d⟩)]

structure Row where
  q : Five
  p0 : Label × Label
  p1 : Label × Label
  p2 : Label × Label
  deriving Inhabited,DecidableEq

def Row.labels (r : Row) : Fin 3 → Label × Label := ![r.p0,r.p1,r.p2]

def Row.Good (r : Row) (cl : List ℤ) : Prop :=
  ∀ i : Fin 3,Valid cl (r.q.pairs i).1 (r.labels i).1 ∧ Valid cl (r.q.pairs i).2 (r.labels i).2

instance (r : Row) (cl : List ℤ) : Decidable (r.Good cl) := inferInstanceAs (Decidable (∀ _ : Fin 3,_ ∧ _))

def Row.termSign (r : Row) (i : Fin 3) : Bool :=
  (((r.labels i).1.sign == (r.labels i).2.sign) != decide (i=1))

noncomputable def Row.product (r : Row) (x : Assignment 20) (i : Fin 3) : ℝ :=
  magnitude x (r.labels i).1.var * magnitude x (r.labels i).2.var

noncomputable def Five.term (q : Five) (x : Assignment 20) (i : Fin 3) : ℝ :=
  signed (decide (i≠1)) ((q.pairs i).1.area x*(q.pairs i).2.area x)

private theorem plane_identity (a b c d e : Fin 2 → ℝ) :
    orient a b c * orient a d e - orient a b d * orient a c e + orient a b e * orient a c d=0 := by
  unfold orient
  ring

theorem Five.identity (q : Five) (x : Assignment 20) :
    q.term x 0+q.term x 1+q.term x 2=0 := by
  change _ + -_ + _ = 0
  simpa only [sub_eq_add_neg,neg_mul] using plane_identity (standard x q.a) (standard x q.b)
    (standard x q.c) (standard x q.d) (standard x q.e)

private theorem signed_product (a b c : Bool) (x y : ℝ) :
    signed (!c) (signed a x * signed b y) = signed ((a==b)!=c) (x*y) := by
  cases a <;> cases b <;> cases c <;> simp [signed]

theorem Row.terms {r : Row} {cl : List ℤ} (good : r.Good cl) (x : Assignment 20) (σ : Nat → Bool)
    (model : Represents x σ) (fails : ¬Satisfies cl σ) (i : Fin 3) :
    0<r.product x i ∧ r.q.term x i=signed (r.termSign i) (r.product x i) := by
  obtain ⟨pa,ea⟩ := factor (good i).1 x σ model fails
  obtain ⟨pb,eb⟩ := factor (good i).2 x σ model fails
  refine ⟨mul_pos pa pb,?_⟩
  unfold Five.term Row.termSign Row.product
  rw [ea,eb]
  simpa only [decide_not] using signed_product (r.labels i).1.sign (r.labels i).2.sign (decide (i=1)) _ _

def SameSigns (r : Row) : Prop := r.termSign 0=r.termSign 1 ∧ r.termSign 0=r.termSign 2
instance (r : Row) : Decidable (SameSigns r) := inferInstanceAs (Decidable (_ ∧ _))

theorem gp_clause {r : Row} {cl : List ℤ} (good : r.Good cl) (same : SameSigns r)
    (x : Assignment 20) (σ : Nat → Bool) (model : Represents x σ) : Satisfies cl σ := by
  by_contra fails
  have h := r.terms good x σ model fails
  have eq := r.q.identity x
  rw [(h 0).2,(h 1).2,(h 2).2,←same.1,←same.2] at eq
  cases s : r.termSign 0 <;> simp [signed,s] at eq <;> linarith only [eq,(h 0).1,(h 1).1,(h 2).1]

/-- Permuting the three terms leaves their sum unchanged. -/
private theorem permute_sum (z : Fin 3 → ℝ) (i j k : Fin 3) (ij : i≠j) (jk : j≠k) (ik : i≠k) :
    z i+z j+z k=z 0+z 1+z 2 := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> first | contradiction | ac_rfl

structure Comparison where
  row : Row
  large : Fin 3
  small : Fin 3
  third : Fin 3
  weight : Nat
  deriving Inhabited,DecidableEq

def Comparison.Good (c : Comparison) (cl : List ℤ) : Prop :=
  c.row.Good cl ∧ c.large≠c.small ∧ c.small≠c.third ∧ c.large≠c.third ∧
    0<c.weight ∧ c.row.termSign c.large≠c.row.termSign c.small ∧ c.row.termSign c.small=c.row.termSign c.third

instance (c : Comparison) (cl : List ℤ) : Decidable (c.Good cl) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))

theorem Comparison.increases {c : Comparison} {cl : List ℤ} (good : c.Good cl)
    (x : Assignment 20) (σ : Nat → Bool) (model : Represents x σ) (fails : ¬Satisfies cl σ) :
    c.row.product x c.small<c.row.product x c.large := by
  obtain ⟨ok,ij,jk,ik,_,diff,same⟩ := good
  have eq := (permute_sum (c.row.q.term x) c.large c.small c.third ij jk ik).trans (c.row.q.identity x)
  have h := c.row.terms ok x σ model fails
  rw [(h _).2,(h _).2,(h _).2,←same] at eq
  cases s:c.row.termSign c.large <;> cases t:c.row.termSign c.small <;>
    simp [s,t,signed] at diff eq <;> linarith only [eq,(h c.third).1]

end SixfoldBrackets

assert_no_sorry SixfoldBrackets.gp_clause
assert_no_sorry SixfoldBrackets.Comparison.increases
