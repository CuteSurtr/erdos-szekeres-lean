import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic
import Mathlib.Util.AssertNoSorry

/-! # Exact positive semidefiniteness by integer elimination -/

set_option autoImplicit false
namespace CheckedQuadratic

abbrev Coeff (n : Nat) := Fin n → Fin n → ℤ
abbrev Assignment (n : Nat) := Fin n → ℝ

def dot {n : Nat} (b : Fin n → ℤ) (x : Assignment n) : ℝ := ∑ i,(b i:ℝ)*x i

def form {n : Nat} (A : Coeff n) (x : Assignment n) : ℝ := ∑ i, x i * dot (A i) x

def Nonnegative {n : Nat} (A : Coeff n) : Prop := ∀ x,0 ≤ form A x

abbrev Box (n : Nat) := Vector (Vector ℤ n) n
def pack {n : Nat} (A : Coeff n) : Box n := Vector.ofFn fun i ↦ Vector.ofFn (A i)
def entry {n : Nat} (B : Box n) : Coeff n := fun i j ↦ B[i.val][j.val]
@[simp] theorem entry_pack {n : Nat} (A : Coeff n) : entry (pack A)=A := by
  funext i j;simp [pack,entry]

def tail {n : Nat} (A : Coeff (n+1)) : Coeff n := fun i j ↦ A i.succ j.succ

def crossTerm {n : Nat} (A : Coeff (n+1)) (i j : Fin n) :=
  A 0 0 * tail A i j - A 0 i.succ * A 0 j.succ

def reduced {n : Nat} (A : Coeff (n+1)) (d : ℤ) : Coeff n := fun i j ↦ crossTerm A i j / d

private theorem split_form {n : Nat} (A : Coeff (n+1)) (x : Assignment (n+1))
    (symm : ∀ i : Fin n,A i.succ 0=A 0 i.succ) :
    form A x = (A 0 0:ℝ)*(x 0)^2 + 2*x 0*dot (fun i : Fin n ↦ A 0 i.succ) (x ∘ Fin.succ)
      + form (tail A) (x ∘ Fin.succ) := by
  simp only [form,dot,Fin.sum_univ_succ,Function.comp_apply,tail]
  simp_rw [mul_add,Finset.sum_add_distrib,symm]
  rw [Finset.mul_sum]
  have same : (∑ i : Fin n,x i.succ*((A 0 i.succ:ℝ)*x 0)) =
      ∑ i : Fin n,x 0*((A 0 i.succ:ℝ)*x i.succ) := by
    apply Finset.sum_congr rfl
    intro i _
    ring
  rw [same,←Finset.mul_sum]
  ring

private theorem cross_form {n : Nat} (A : Coeff (n+1)) (y : Assignment n) :
    form (crossTerm A) y = (A 0 0:ℝ)*form (tail A) y - (dot (fun i : Fin n ↦ A 0 i.succ) y)^2 := by
  simp only [form,dot,crossTerm,Int.cast_sub,Int.cast_mul,sub_mul,Finset.sum_sub_distrib,mul_sub]
  congr 1
  · rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    simp only [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  · rw [pow_two,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    simp only [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring

theorem scaled_form {n : Nat} (A B : Coeff n) (d : ℤ) (eq : ∀ i j,A i j=d*B i j) (x : Assignment n) :
    form A x=(d:ℝ)*form B x := by
  simp only [form,dot,Finset.mul_sum,eq,Int.cast_mul]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

private theorem zero_head {n : Nat} (A : Coeff (n+1)) (zero : A 0 0=0)
    (pair : ∀ i : Fin n,A i.succ 0=A 0 i.succ) (empty : ∀ i : Fin n,A 0 i.succ=0)
    (rest : Nonnegative (tail A)) : Nonnegative A := by
  intro x
  simpa [split_form A x pair,zero,dot,empty] using rest (x ∘ Fin.succ)

private theorem positive_head {n : Nat} (A : Coeff (n+1)) (d : ℤ) (hd : 0<d)
    (pivot : 0<A 0 0) (pair : ∀ i : Fin n,A i.succ 0=A 0 i.succ)
    (eq : ∀ i j,crossTerm A i j=d*reduced A d i j) (rest : Nonnegative (reduced A d)) : Nonnegative A := by
  intro x
  let y : Assignment n := x ∘ Fin.succ
  have pivot' : (0:ℝ)<(A 0 0:ℝ) := by exact_mod_cast pivot
  have pos := mul_nonneg (by exact_mod_cast hd.le : (0:ℝ)≤(d:ℝ)) (rest y)
  rw [←scaled_form (crossTerm A) (reduced A d) d eq y,cross_form] at pos
  rw [split_form A x pair]
  change 0 ≤ (A 0 0:ℝ)*(x 0)^2 + 2*x 0*dot (fun i : Fin n ↦ A 0 i.succ) y + form (tail A) y
  apply nonneg_of_mul_nonneg_right _ pivot'
  nlinarith [sq_nonneg ((A 0 0:ℝ)*x 0+dot (fun i : Fin n ↦ A 0 i.succ) y)]

/-- Fraction-free symmetric elimination. All exact divisions are independently checked. -/
def check : (n : Nat) → Box n → ℤ → Bool
  | 0,_,_ => true
  | n+1,B,d =>
    let A := entry B
    let p := A 0 0
    decide (∀ i : Fin n,A i.succ 0=A 0 i.succ) &&
    if p=0 then
      decide (∀ i : Fin n,A 0 i.succ=0) && check n (pack (tail A)) d
    else
      let next := pack (reduced A d)
      decide (0<p) && (decide (∀ i j,crossTerm A i j=d*entry next i j) && check n next p)

theorem check_sound {n : Nat} (B : Box n) (d : ℤ) (positive : 0<d) (ok : check n B d=true) :
    Nonnegative (entry B) := by
  induction n generalizing d with
  | zero => intro x;simp [form]
  | succ n ih =>
    unfold check at ok
    have pair := of_decide_eq_true (Bool.and_eq_true_iff.mp ok).1
    have branch := (Bool.and_eq_true_iff.mp ok).2
    by_cases hz : entry B 0 0=0
    · simp only [hz,ite_true] at branch
      have first := of_decide_eq_true (Bool.and_eq_true_iff.mp branch).1
      have last := ih _ d positive (Bool.and_eq_true_iff.mp branch).2
      exact zero_head _ hz pair first (by simpa only [entry_pack] using last)
    · simp only [hz,ite_false] at branch
      have hp := of_decide_eq_true (Bool.and_eq_true_iff.mp branch).1
      have rest := Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp branch).2
      apply positive_head _ d positive hp pair
      · simpa only [entry_pack] using of_decide_eq_true rest.1
      · simpa only [entry_pack] using ih _ _ hp rest.2

end CheckedQuadratic

assert_no_sorry CheckedQuadratic.check_sound
