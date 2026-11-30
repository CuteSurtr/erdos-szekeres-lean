import SixfoldNormalForms

/-! Verified weighted exclusion of chord, phase-order and radius sign patterns. -/

set_option autoImplicit false
namespace SixfoldNormalForms
open CheckedQuadratic SixfoldOrientationCuts

def weighted (r : Rule) : Q := .scale (-(r.weight:ℤ)) r.expr
def matrixFor (rs : List Rule) : Box 20 := pack (sumMatrices (rs.map fun r ↦ (weighted r).mat))

private theorem list_form (rs : List Rule) (x : Assignment 20) :
    form (sumMatrices (rs.map (fun r ↦ (weighted r).mat))) x =
      -2*(rs.map (fun r ↦ (r.weight:ℝ)*r.expr.eval x)).sum := by
  induction rs with
  | nil => simp [sumMatrices,form,dot]
  | cons r rs ih =>
    have add : sumMatrices ((r::rs).map (fun r ↦ (weighted r).mat))=
        (weighted r).mat+sumMatrices (rs.map (fun s ↦ (weighted s).mat)) := by
      funext i j
      simp [sumMatrices]
    rw [add,form_add,Q.form_mat,ih]
    simp only [weighted,Q.eval,Int.cast_neg,Int.cast_natCast,List.map_cons,List.sum_cons]
    ring

private theorem all_positive {α : Type*} (rs : List α) (f : α → ℝ)
    (positive : ∀ r∈rs,0<f r) (nonempty : rs≠[]) : 0<(rs.map f).sum := by
  induction rs with
  | nil => exact (nonempty rfl).elim
  | cons r rs ih =>
    have hp := positive r List.mem_cons_self
    cases rs with
    | nil => simpa using hp
    | cons s ss =>
      exact add_pos hp (ih (fun x hx ↦ positive x (List.mem_cons_of_mem _ hx)) (by simp))

structure Certificate where
  clause : List ℤ
  rules : List Rule
  deriving Inhabited

def Certificate.valid (c : Certificate) : Bool := !c.rules.isEmpty &&
  (c.rules.all (fun r ↦ decide (0<r.weight ∧ r.Good c.clause)) && check 20 (matrixFor c.rules) 1)

theorem clause_holds {c : Certificate} (ok : c.valid=true) (x : Assignment 20) (σ : Nat → Bool)
    (normal : Normal x) (model : RepresentsNormal x σ) : Satisfies c.clause σ := by
  obtain ⟨ne,both⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨valid,psd⟩ := Bool.and_eq_true_iff.mp both
  by_contra fails
  have upper := check_sound (matrixFor c.rules) 1 (by decide) psd x
  simp only [matrixFor,entry_pack,list_form] at upper
  have pos (r : Rule) (hr : r∈c.rules) : 0<(r.weight:ℝ)*r.expr.eval x := by
    obtain ⟨pw,bound⟩ := of_decide_eq_true (List.all_eq_true.mp valid _ hr)
    exact mul_pos (by exact_mod_cast pw) (r.positive bound x σ normal model fails)
  have lower := all_positive c.rules _ pos (by intro empty;simp [empty] at ne)
  linarith

def decode (s : String) : Rule :=
  let ns := ((s.splitOn " ").filterMap String.toNat?).toArray
  let f := fun k : Nat ↦ ns[k]?.getD 0
  match f 0 with
  | 0 => .triple ⟨f 1,f 2,f 3,f 4,f 5==1,f 6⟩
  | 1 => .phase (f 1) (f 2) (f 3==1) (f 4)
  | 2 => .wedge (f 1) (f 2) (f 3==1) (f 4)
  | _ => .radius (f 1) (f 2) (f 3)

def clauseText (s : String) := ((s.splitOn " ").filterMap String.toInt?).takeWhile (·!=0)
def certList (s : String) : List Certificate :=
  ((s.splitOn "\n\n").filter (·!="")).map (fun block ↦
    let fields := (block.splitOn "\n").filter (·!="")
    ⟨clauseText (fields[0]?.getD ""),fields.tail.map decode⟩)

structure Inherited where
  row : Nat
  witness : Nat
  literals : List ℤ
  deriving Inhabited

def inheritedList (s : String) : List Inherited :=
  ((s.splitOn "\n").filter (·!="")).map (fun line ↦
    let v := (line.splitOn " ").filterMap String.toInt?
    ⟨(v[0]?.getD 0).toNat,(v[1]?.getD 0).toNat,(v.drop 2).takeWhile (·!=0)⟩)

def Inherited.valid (cs : List Certificate) (r : Inherited) : Bool :=
  match cs[r.witness]? with
  | some c => c.clause.all (fun l ↦ decide (l∈r.literals))
  | none => false

theorem direct_clauses {cs : List Certificate} (ok : cs.all Certificate.valid=true) :
    ∀ c∈cs,∀ x σ,Normal x → RepresentsNormal x σ → Satisfies c.clause σ :=
  fun c hc ↦ clause_holds (List.all_eq_true.mp ok c hc)

theorem inherited_clauses {cs : List Certificate} (ok : cs.all Certificate.valid=true) {rs : List Inherited}
    (all : rs.all (Inherited.valid cs)=true) :
    ∀ r∈rs,∀ x σ,Normal x → RepresentsNormal x σ → Satisfies r.literals σ := by
  intro r hr x σ normal model
  have matched := List.all_eq_true.mp all r hr
  cases idx : cs[r.witness]? with
  | none => simp [Inherited.valid,idx] at matched
  | some c =>
    have sub : c.clause.all (fun l ↦ decide (l∈r.literals))=true := by simpa [Inherited.valid,idx] using matched
    obtain ⟨l,hl,sign⟩ := direct_clauses ok c (List.mem_of_getElem? idx) x σ normal model
    exact ⟨l,of_decide_eq_true (List.all_eq_true.mp sub l hl),sign⟩

end SixfoldNormalForms

assert_no_sorry SixfoldNormalForms.clause_holds
assert_no_sorry SixfoldNormalForms.direct_clauses
assert_no_sorry SixfoldNormalForms.inherited_clauses
