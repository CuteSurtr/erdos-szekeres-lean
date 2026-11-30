import SixfoldOrientationCuts

/-! # Historical orbit variables and exact Euclidean sign exclusions -/

set_option autoImplicit false
namespace SixfoldOrientationCuts
open CheckedQuadratic ErdosSzekeres

def key (a b c : Nat) := (a*60+b)*60+c
def rotated (x k : Nat) := 6*(x/6)+(x%6+k)%6
def sortedKey (a b c : Nat) :=
  let small := min a (min b c)
  let big := max a (max b c)
  key small (a+b+c-small-big) big

/-- Representatives in the historical encoder's order of first occurrence. -/
def orbitKeys : Array Nat :=
  ((List.range 60).flatMap fun a ↦ (List.range' (a+1) (59-a)).flatMap fun b ↦
    (List.range' (b+1) (59-b)).filterMap fun c ↦
      if (List.range 6).all (fun k ↦ decide (key a b c ≤ sortedKey (rotated a k) (rotated b k) (rotated c k)))
      then some (key a b c) else none).toArray

def boundVariable (r : Record) : Bool :=
  decide (0<r.variableId) && (orbitKeys[r.variableId-1]?==some (key r.a r.b r.c))

/-- These are the Euclidean coordinates of a point in a sixfold orbit from its two oblique components. -/
noncomputable def standard (x : Assignment 20) (v : Nat) : Fin 2 → ℝ :=
  let p := oblique x v
  ![p.1+p.2/2,Real.sqrt 3*p.2/2]

theorem oriented_standard (x : Assignment 20) (a b c : Nat) :
    orient (standard x a) (standard x b) (standard x c) =
      Real.sqrt 3/2*orient (coordinates x a) (coordinates x b) (coordinates x c) := by
  simp [standard,coordinates,orient];ring

def Patterns (rs : List Record) (x : Assignment 20) : Prop :=
  ∀ r∈rs,let det:=orient (standard x r.a) (standard x r.b) (standard x r.c)
         if r.positive then 0<det else det<0

/-- A positive variable means that its canonical sorted triple has positive Euclidean orientation. -/
def Represents (x : Assignment 20) (σ : Nat → Bool) : Prop :=
  ∀ a b c v : Nat,a<b → b<c → c<60 → 0<v → orbitKeys[v-1]?=some (key a b c) →
    let det:=orient (standard x a) (standard x b) (standard x c)
    if σ v then 0<det else det<0

def verified (rs : List Record) : Bool := rs.all boundVariable && valid rs

theorem no_pattern {rs : List Record} (ok : verified rs=true) (x : Assignment 20) : ¬Patterns rs x := by
  intro geom
  apply excludes (Bool.and_eq_true_iff.mp ok).2 x
  intro r hr
  have g:=geom r hr
  have s : (0:ℝ)<Real.sqrt 3/2 := by positivity
  cases h:r.positive <;> simp only [h,oriented_standard,Bool.false_eq_true,
    ite_false,ite_true,signedArea,neg_pos] at g ⊢
  · by_contra! hz
    exact (not_lt_of_ge (mul_nonneg s.le hz)) g
  · exact (mul_pos_iff_of_pos_left s).mp g

theorem clause_holds {rs : List Record} (ok : verified rs=true) (x : Assignment 20) (σ : Nat → Bool)
    (model : Represents x σ) : ∃ r∈rs,σ r.variableId≠r.positive := by
  by_contra! equal
  apply no_pattern ok x
  intro r hr
  have variableBound := List.all_eq_true.mp (Bool.and_eq_true_iff.mp ok).1 _ hr
  have av := Bool.and_eq_true_iff.mp variableBound
  have general := (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp ok).2).2).1
  have limits := of_decide_eq_true (List.all_eq_true.mp general _ hr)
  simpa only [equal _ hr] using model r.a r.b r.c r.variableId limits.1 limits.2.1 limits.2.2.1
    (of_decide_eq_true av.1) (beq_iff_eq.mp av.2)

def record (line : String) : Record :=
  let a := ((line.splitOn " ").filterMap String.toNat?).toArray
  ⟨a[0]?.getD 0,a[1]?.getD 0,a[2]?.getD 0,a[3]?.getD 0,a[4]?.getD 0==1,a[5]?.getD 0⟩

def groups (text : String) : List (List Record) :=
  (((text.splitOn "\n").filter (·!="")).map (fun s ↦ (s.splitOn ",").map record))

theorem batch_geometric {rs : List (List Record)} (ok : rs.all verified=true) :
    ∀ r∈rs,∀ x,¬Patterns r x :=
  fun _ hr ↦ no_pattern (List.all_eq_true.mp ok _ hr)

theorem batch_clauses {rs : List (List Record)} (ok : rs.all verified=true) :
    ∀ r∈rs,∀ x σ,Represents x σ → ∃ v∈r,σ v.variableId≠v.positive :=
  fun _ hr ↦ clause_holds (List.all_eq_true.mp ok _ hr)

end SixfoldOrientationCuts

assert_no_sorry SixfoldOrientationCuts.no_pattern
assert_no_sorry SixfoldOrientationCuts.clause_holds
assert_no_sorry SixfoldOrientationCuts.batch_geometric
assert_no_sorry SixfoldOrientationCuts.batch_clauses
