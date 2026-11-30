import SixfoldFinalPolynomial

/-! Checked finite historical certificates and their consequences for blocked model rows. -/

set_option autoImplicit false
namespace SixfoldBrackets
open SixfoldOrientationCuts CheckedQuadratic

inductive Certificate where
  | pluecker (clause : List ℤ) (row : Row)
  | polynomial (clause : List ℤ) (rows : List Comparison)
  deriving Inhabited

def Certificate.clause : Certificate → List ℤ
  | .pluecker cl _ | .polynomial cl _ => cl

def Certificate.check : Certificate → Bool
  | .pluecker cl r => decide (r.Good cl ∧ SameSigns r)
  | .polynomial cl rs => FinalValid rs cl

theorem Certificate.sound {c : Certificate} (ok : c.check=true)
    (x : Assignment 20) (σ : Nat → Bool) (model : Represents x σ) : Satisfies c.clause σ := by
  cases c with
  | pluecker cl r =>
    obtain ⟨good,signs⟩ := of_decide_eq_true ok
    exact gp_clause good signs x σ model
  | polynomial cl rs => exact final_clause ok x σ model

def ns (s : String) := ((s.splitOn " ").filterMap String.toNat?).toArray
def ints (s : String) := (s.splitOn " ").filterMap String.toInt?
def clauseLine (s : String) := (ints s).takeWhile (·!=0)
def field (v : Array Nat) (i : Nat) := v[i]?.getD 0
def label (v : Array Nat) (i : Nat) : Label :=
  ⟨field v i,field v (i+1),field v (i+2),field v (i+3)==1,field v (i+4)==1⟩

def readRow (v : Array Nat) : Row :=
  ⟨⟨field v 0,field v 1,field v 2,field v 3,field v 4⟩,
   (label v 5,label v 10),(label v 15,label v 20),(label v 25,label v 30)⟩

def readComparison (s : String) : Comparison :=
  let v := ns s
  ⟨readRow v,Fin.ofNat 3 (field v 35),Fin.ofNat 3 (field v 36),Fin.ofNat 3 (field v 37),field v 38⟩

def readCertificates (text : String) : List Certificate :=
  ((text.splitOn "\n\n").filter (·!="")).map (fun block ↦
    let ls := (block.splitOn "\n").filter (·!="")
    let cl := clauseLine (ls[1]?.getD "")
    if ls[0]?=some "gp" then .pluecker cl (readRow (ns (ls[2]?.getD "")))
    else .polynomial cl ((ls.drop 2).map readComparison))

structure Block where
  originalRow : Nat
  witness : Nat
  literals : Array ℤ
  deriving Inhabited

def readBlocks (text : String) : List Block :=
  ((text.splitOn "\n").filter (·!="")).map (fun line ↦
    let a := ints line
    ⟨(a[0]?.getD 0).toNat,(a[1]?.getD 0).toNat,((a.drop 2).takeWhile (·!=0)).toArray⟩)

def Block.assignment (b : Block) (v : Nat) : Bool := decide ((b.literals[v-1]?.getD 0)<0)

def Block.falseAt (b : Block) : Bool :=
  b.literals.toList.all fun lit ↦ b.assignment lit.natAbs != decide (0<lit)

def Block.check (cs : List Certificate) (b : Block) : Bool :=
  b.falseAt && (match cs[b.witness]? with
    | none => false
    | some c => c.clause.all (fun l ↦ b.literals.contains l))

theorem archived {cs : List Certificate} (ok : cs.all Certificate.check=true) :
    ∀ c∈cs,∀ x σ,Represents x σ → Satisfies c.clause σ :=
  fun _ hc ↦ Certificate.sound (List.all_eq_true.mp ok _ hc)

theorem original_blocks {cs : List Certificate} (ok : cs.all Certificate.check=true) {bs : List Block}
    (all : bs.all (Block.check cs)=true) :
    ∀ b∈bs,∀ x σ,Represents x σ → Satisfies b.literals.toList σ := by
  intro b hb x σ model
  have valid := (Bool.and_eq_true_iff.mp (List.all_eq_true.mp all b hb)).2
  cases eq : cs[b.witness]? with
  | none => simp [eq] at valid
  | some c =>
    have subset : c.clause.all (fun l ↦ b.literals.contains l) = true := by simpa [eq] using valid
    obtain ⟨l,hl,v⟩ := archived ok c (List.mem_of_getElem? eq) x σ model
    exact ⟨l,by simpa using List.all_eq_true.mp subset l hl,v⟩

theorem no_blocked_models {cs : List Certificate} (ok : cs.all Certificate.check=true) {bs : List Block}
    (all : bs.all (Block.check cs)=true) : ∀ b∈bs,∀ x,¬Represents x b.assignment := by
  intro b hb x model
  obtain ⟨l,hl,truth⟩ := original_blocks ok all b hb x _ model
  have falseAt := (Bool.and_eq_true_iff.mp (List.all_eq_true.mp all b hb)).1
  have differs := List.all_eq_true.mp falseAt l hl
  simp [truth] at differs

end SixfoldBrackets

assert_no_sorry SixfoldBrackets.archived
assert_no_sorry SixfoldBrackets.original_blocks
assert_no_sorry SixfoldBrackets.no_blocked_models
