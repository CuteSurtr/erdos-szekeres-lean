import SixfoldPluecker

/-! A weighted cycle of strict logarithmic bracket-product inequalities is inconsistent. -/

set_option autoImplicit false
namespace SixfoldBrackets
open CheckedQuadratic SixfoldOrientationCuts
open scoped BigOperators

abbrev Atom := Nat × ℤ

def Comparison.atoms (c : Comparison) : List Atom :=
  let big := c.row.labels c.large
  let small := c.row.labels c.small
  let w := (c.weight:ℤ)
  [(big.1.var,w),(big.2.var,w),(small.1.var,-w),(small.2.var,-w)]

def coefficient (atoms : List Atom) (k : Nat) : ℤ :=
  (atoms.map fun a ↦ if a.1=k then a.2 else 0).sum

def coordinatesUsed (atoms : List Atom) := (atoms.map Prod.fst).toFinset

def balanced (atoms : List Atom) : Bool := decide (∀ k∈coordinatesUsed atoms,coefficient atoms k=0)

noncomputable def evaluate (atoms : List Atom) (f : Nat → ℝ) :=
  (atoms.map fun a ↦ (a.2:ℝ)*f a.1).sum

theorem coefficient_sum (atoms : List Atom) (ids : Finset Nat) (f : Nat → ℝ)
    (covered : ∀ a∈atoms,a.1∈ids) :
    ∑ k∈ids,(coefficient atoms k:ℝ)*f k=evaluate atoms f := by
  induction atoms with
  | nil => simp [coefficient,evaluate]
  | cons a rest ih =>
    have head := covered _ List.mem_cons_self
    have tail := ih (fun u hu ↦ covered _ (List.mem_cons_of_mem _ hu))
    have split (k : Nat) : coefficient (a::rest) k=(if a.1=k then a.2 else 0)+coefficient rest k := by
      simp [coefficient]
    simp only [split,Int.cast_add,add_mul,Finset.sum_add_distrib,tail,evaluate,List.map_cons,List.sum_cons]
    congr 1
    simp [apply_ite,ite_mul,head]

theorem balanced_zero {atoms : List Atom} (ok : balanced atoms=true) (f : Nat → ℝ) : evaluate atoms f=0 := by
  have h : ∀ k∈coordinatesUsed atoms,coefficient atoms k=0 := by
    simpa [balanced] using ok
  rw [←coefficient_sum atoms (coordinatesUsed atoms) f (fun a ha ↦ by simpa [coordinatesUsed] using List.mem_map_of_mem (f:=Prod.fst) ha)]
  apply Finset.sum_eq_zero
  intro k hk
  simp [h k hk]

theorem Comparison.strict {c : Comparison} {cl : List ℤ} (ok : c.Good cl)
    (x : Assignment 20) (σ : Nat → Bool) (model : Represents x σ) (fails : ¬Satisfies cl σ) :
    0<evaluate c.atoms (fun v ↦ Real.log (magnitude x v)) := by
  have signs := c.row.terms ok.1 x σ model fails
  have bigger := Real.log_lt_log (signs c.small).1 (c.increases ok x σ model fails)
  have positives (i : Fin 3) := And.intro
    (factor ((ok.1 i).1) x σ model fails).1 (factor ((ok.1 i).2) x σ model fails).1
  simp only [Row.product,Real.log_mul (positives _).1.ne' (positives _).2.ne'] at bigger
  have hw : (0:ℝ)<c.weight := by exact_mod_cast ok.2.2.2.2.1
  have positive := mul_pos hw (sub_pos.mpr bigger)
  simp [Comparison.atoms,evaluate]
  linarith only [positive]

private theorem eval_append (a b : List Atom) (f : Nat → ℝ) :
    evaluate (a++b) f=evaluate a f+evaluate b f := by simp [evaluate]

private theorem strict_sum (cs : List Comparison) (f : Nat → ℝ)
    (all : ∀ c∈cs,0<evaluate c.atoms f) (nonempty : cs≠[]) : 0<evaluate (cs.flatMap Comparison.atoms) f := by
  induction cs with
  | nil => exact (nonempty rfl).elim
  | cons c cs ih =>
    have first := all c List.mem_cons_self
    cases cs with
    | nil => simpa using first
    | cons d ds =>
      exact (eval_append _ _ f) ▸ add_pos first (ih (fun u hu ↦ all _ (List.mem_cons_of_mem _ hu)) (by simp))

def FinalValid (cs : List Comparison) (cl : List ℤ) : Bool :=
  !cs.isEmpty && (cs.all (fun c ↦ decide (c.Good cl)) && balanced (cs.flatMap Comparison.atoms))

theorem final_clause {cs : List Comparison} {cl : List ℤ} (ok : FinalValid cs cl=true)
    (x : Assignment 20) (σ : Nat → Bool) (model : Represents x σ) : Satisfies cl σ := by
  obtain ⟨hne,hr⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨checked,bal⟩ := Bool.and_eq_true_iff.mp hr
  by_contra fails
  let f := fun v ↦ Real.log (magnitude x v)
  have gt := strict_sum cs f (fun c hc ↦ c.strict (of_decide_eq_true (List.all_eq_true.mp checked c hc)) x σ model fails)
    (by intro eq;simp [eq] at hne)
  exact (ne_of_gt gt) (balanced_zero bal f)

end SixfoldBrackets

assert_no_sorry SixfoldBrackets.final_clause
