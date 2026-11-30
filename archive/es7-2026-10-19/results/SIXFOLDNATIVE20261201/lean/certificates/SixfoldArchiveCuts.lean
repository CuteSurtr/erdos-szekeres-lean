import SixfoldOrbitClauses

/-! # Transfer a geometric refutation to the original, possibly longer, SAT clause -/

set_option autoImplicit false
namespace SixfoldOrientationCuts
open CheckedQuadratic

def opposite (r : Record) : ℤ := if r.positive then -(r.variableId:ℤ) else r.variableId
def Satisfies (clause : List ℤ) (σ : Nat → Bool) : Prop := ∃ lit∈clause,σ lit.natAbs=decide (0<lit)

theorem weaken {rs : List Record} (ok : verified rs=true) {clause : List ℤ}
    (subset : ∀ r∈rs,opposite r∈clause) (x : Assignment 20) (σ : Nat → Bool) (model : Represents x σ) :
    Satisfies clause σ := by
  obtain ⟨r,hr,flip⟩ := clause_holds ok x σ model
  have av := List.all_eq_true.mp (Bool.and_eq_true_iff.mp ok).1 _ hr
  have positive : 0<r.variableId := of_decide_eq_true (Bool.and_eq_true_iff.mp av).1
  refine ⟨opposite r,subset _ hr,?_⟩
  cases b:r.positive <;> cases h:σ r.variableId <;> simp [opposite,b,h,positive] at flip ⊢

structure ArchiveCut where
  file : Nat
  row : Nat
  witness : Nat
  literals : List ℤ
  deriving Inhabited

def cutMatches (ws : List (List Record)) (v : ArchiveCut) : Bool :=
  match ws[v.witness]? with
  | none => false
  | some rs => rs.all (fun r ↦ decide (opposite r∈v.literals))

def parseCut (s : String) : ArchiveCut :=
  let vals := (s.splitOn " ").filterMap String.toInt?
  ⟨(vals[0]?.getD 0).toNat,(vals[1]?.getD 0).toNat,(vals[2]?.getD 0).toNat,vals.drop 3⟩
def cuts (s : String) := ((s.splitOn "\n").filter (·!="")).map parseCut

theorem historical_clauses {ws : List (List Record)} (checked : ws.all verified=true)
    {input : List ArchiveCut} (covered : input.all (cutMatches ws)=true) :
    ∀ v∈input,∀ x σ,Represents x σ → Satisfies v.literals σ := by
  intro v hv x σ model
  have actual := List.all_eq_true.mp covered _ hv
  cases eq : ws[v.witness]? with
  | none => simp [cutMatches,eq] at actual
  | some rs =>
    have member : rs∈ws := List.mem_of_getElem? eq
    apply weaken (List.all_eq_true.mp checked _ member) _ x σ model
    have bound : rs.all (fun r ↦ decide (opposite r∈v.literals))=true := by simpa [cutMatches,eq] using actual
    intro r hr
    exact of_decide_eq_true (List.all_eq_true.mp bound _ hr)

end SixfoldOrientationCuts

assert_no_sorry SixfoldOrientationCuts.weaken
assert_no_sorry SixfoldOrientationCuts.historical_clauses
