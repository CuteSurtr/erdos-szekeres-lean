import PagedFormula

set_option autoImplicit false
namespace SixfoldEncoderReflection
open Std.Sat ArchivedResearchCNF

abbrev Lit := Literal Nat
abbrev Cl := CNF.Clause Nat
abbrev Lookup := Nat → Option Cl
abbrev Hint := Nat × Nat

def flip (l : Lit) : Lit := (l.1, !l.2)

def value (a : Nat → Bool) (l : Lit) : Bool := a l.1 == l.2

@[simp] theorem value_flip (a : Nat → Bool) (l : Lit) : value a (flip l) = !value a l := by
  obtain ⟨i,s⟩ := l
  cases s <;> cases h : a i <;> simp [value,flip,h]

theorem present (a : Nat → Bool) {c : Cl} {l : Lit} (hl : l∈c) (v : value a l=true) :
    c.eval a=true := List.any_eq_true.mpr ⟨l,hl,v⟩

def fixedFalse (lookup : Lookup) (units : Array Nat) (l : Lit) : Bool :=
  lookup (units[l.1]?.getD 0) == some [flip l]

def weakens (lookup : Lookup) (units : Array Nat) (source target : Cl) : Bool :=
  source.all (fun l ↦ target.contains l || fixedFalse lookup units l)

def trueClauses (lookup : Lookup) (a : Nat → Bool) : Prop :=
  ∀ i c, lookup i=some c → c.eval a=true

theorem weaker_true {lookup : Lookup} {units : Array Nat} {source target : Cl} {a : Nat → Bool}
    (database : trueClauses lookup a) (hs : source.eval a=true)
    (ok : weakens lookup units source target=true) : target.eval a=true := by
  obtain ⟨l,hl,val⟩ := List.any_eq_true.mp hs
  change value a l=true at val
  rcases Bool.or_eq_true_iff.mp (List.all_eq_true.mp ok l hl) with mem | known
  · exact present a (by simpa using mem) val
  · have bound : lookup (units[l.1]?.getD 0) = some [flip l] := by simpa [fixedFalse] using known
    have opposite := database _ _ bound
    change (value a (flip l) || false) = true at opposite
    simp [val] at opposite

def tautology (target : Cl) : Bool := target.any (fun l ↦ target.contains (flip l))

theorem tautology_true (a : Nat → Bool) {target : Cl} (h : tautology target=true) : target.eval a=true := by
  obtain ⟨l,hl,opposite⟩ := List.any_eq_true.mp h
  have hf : flip l∈target := by simpa using opposite
  cases val : value a l with
  | true => exact present a hl val
  | false => exact present a hf (by simp [val])

def resolved (lookup : Lookup) (units : Array Nat) (source order target : Cl) : Bool :=
  order.any (fun pivot ↦ weakens lookup units order (pivot::target) &&
     weakens lookup units source (flip pivot::target))

theorem resolution_true {lookup : Lookup} {units : Array Nat} {source order target : Cl} {a : Nat → Bool}
    (db : trueClauses lookup a) (hs : source.eval a=true) (ht : order.eval a=true)
    (ok : resolved lookup units source order target=true) : target.eval a=true := by
  obtain ⟨p,_,hp⟩ := List.any_eq_true.mp ok
  obtain ⟨one,two⟩ := Bool.and_eq_true_iff.mp hp
  have first := weaker_true db ht one
  have second := weaker_true db hs two
  change (value a p || target.eval a)=true at first
  change (value a (flip p) || target.eval a)=true at second
  cases val : value a p with
  | false => simpa [val] using first
  | true => simpa [val] using second

def validHint (lookup : Lookup) (units : Array Nat) (target : Cl) (h : Hint) : Bool :=
  if h.1=0 then tautology target else
    match lookup h.1 with
    | none => false
    | some source =>
      if h.2=0 then weakens lookup units source target else
        match lookup h.2 with
        | none => false
        | some order => resolved lookup units source order target

theorem hint_true {lookup : Lookup} {units : Array Nat} {target : Cl} {h : Hint} {a : Nat → Bool}
    (db : trueClauses lookup a) (ok : validHint lookup units target h=true) : target.eval a=true := by
  unfold validHint at ok
  split at ok
  · exact tautology_true a ok
  · cases src : lookup h.1 with
    | none => simp [src] at ok
    | some source =>
      simp only [src] at ok
      split at ok
      · exact weaker_true db (db _ _ src) ok
      · cases order : lookup h.2 with
        | none => simp [order] at ok
        | some other =>
          simp only [order] at ok
          exact resolution_true db (db _ _ src) (db _ _ order) ok

def mapped (variables : Array Lit) (l : Lit) : Lit :=
  let v := variables[l.1]?.getD (l.1,true)
  if l.2 then v else flip v

def reflected (variables : Array Lit) (a : Nat → Bool) (i : Nat) : Bool :=
  value a (variables[i]?.getD (i,true))

theorem mapped_value (variables : Array Lit) (a : Nat → Bool) (l : Lit) :
    value a (mapped variables l) = value (reflected variables a) l := by
  obtain ⟨i,b⟩ := l
  cases b with
  | false =>
    change value a (flip (variables[i]?.getD (i,true))) = (value a (variables[i]?.getD (i,true)) == false)
    simp
  | true =>
    change value a (variables[i]?.getD (i,true)) = (value a (variables[i]?.getD (i,true)) == true)
    simp

theorem mapped_clause (variables : Array Lit) (a : Nat → Bool) (c : Cl) :
    CNF.Clause.eval a (c.map (mapped variables)) = c.eval (reflected variables a) := by
  induction c with
  | nil => rfl
  | cons l rest ih =>
    change (value a (mapped variables l) || CNF.Clause.eval a (rest.map (mapped variables))) =
      (value (reflected variables a) l || CNF.Clause.eval (reflected variables a) rest)
    rw [mapped_value, ih]

def rowsChecked (lookup : Lookup) (units : Array Nat) (variables : Array Lit) : CNF Nat → List Hint → Bool
  | [], [] => true
  | c::cs, h::hs => validHint lookup units (c.map (mapped variables)) h && rowsChecked lookup units variables cs hs
  | _,_ => false

theorem rows_true {lookup : Lookup} {units : Array Nat} {variables : Array Lit} {a : Nat → Bool}
    (db : trueClauses lookup a) (rows : CNF Nat) (hints : List Hint)
    (ok : rowsChecked lookup units variables rows hints=true) : CNF.eval (reflected variables a) rows=true := by
  induction rows generalizing hints with
  | nil => rfl
  | cons c cs ih =>
    cases hints with
    | nil => simp [rowsChecked] at ok
    | cons h hs =>
      obtain ⟨one,two⟩ := Bool.and_eq_true_iff.mp ok
      exact Bool.and_eq_true_iff.mpr ⟨(mapped_clause variables a c).symm.trans (hint_true db one),ih hs two⟩

def hints (s : String) : List Hint :=
  (s.splitOn "\n").filterMap fun row ↦ match (row.splitOn " ").filterMap String.toNat? with
    | [x,y] => some (x,y)
    | _ => none

def pagesChecked (lookup : Lookup) (units : Array Nat) (variables : Array Lit) : List String → List String → Bool
  | [], [] => true
  | s::ss, h::hs => rowsChecked lookup units variables (Erdos810.SixteenCertificate.readDimacs s) (hints h) &&
      pagesChecked lookup units variables ss hs
  | _,_ => false

theorem pages_true {lookup : Lookup} {units : Array Nat} {variables : Array Lit} {a : Nat → Bool}
    (db : trueClauses lookup a) (pages proofs : List String) (ok : pagesChecked lookup units variables pages proofs=true) :
    CNF.eval (reflected variables a) (pages.flatMap Erdos810.SixteenCertificate.readDimacs)=true := by
  induction pages generalizing proofs with
  | nil => rfl
  | cons s ss ih =>
    cases proofs with
    | nil => simp [pagesChecked] at ok
    | cons h hs =>
      obtain ⟨one,two⟩ := Bool.and_eq_true_iff.mp ok
      simp only [List.flatMap_cons,CNF.eval_append,Bool.and_eq_true]
      exact ⟨rows_true db _ _ one,ih hs two⟩

def database (blocks : Array String) : Array (Array Cl) :=
  blocks.map fun s ↦ (Erdos810.SixteenCertificate.readDimacs s).toArray

def original (data : Array (Array Cl)) (id : Nat) : Option Cl := do
  if id=0 then none else
    let page ← data[(id-1)/8192]?
    page[(id-1)%8192]?

theorem original_true {b : Array String} {a : Nat → Bool} (model : CNF.eval a (formula b)=true) :
    trueClauses (original (database b)) a := by
  intro id c h
  unfold original at h
  split at h
  · contradiction
  · cases pg : (database b)[(id-1)/8192]? with
    | none => simp [pg] at h
    | some page =>
      have line : page[(id-1)%8192]?=some c := by simpa [pg] using h
      obtain ⟨hi,hval⟩ := getElem?_eq_some_iff.mp line
      have cin := Array.getElem_mem_toList (xs:=page) (i:=(id-1)%8192) hi
      rw [hval] at cin
      obtain ⟨hb,bval⟩ := getElem?_eq_some_iff.mp pg
      have pm := Array.getElem_mem_toList (xs:=database b) (i:=(id-1)/8192) hb
      rw [bval] at pm
      simp [database] at pm
      obtain ⟨s,member,rfl⟩ := pm
      exact List.all_eq_true.mp model _ (List.mem_flatMap.mpr ⟨s,by simpa using member,by simpa using cin⟩)

theorem model_reflection {b left : Array String} {units : Array Nat} {variables : Array Lit} {proofs : List String}
    (ok : pagesChecked (original (database b)) units variables left.toList proofs=true)
    (a : Nat → Bool) (model : CNF.eval a (formula b)=true) :
    CNF.eval (reflected variables a) (formula left)=true := pages_true (original_true model) _ _ ok

def cubeUnits (cube : Cl) : CNF Nat := cube.map (fun lit ↦ [lit])

theorem reflected_units (variables : Array Lit) (a : Nat → Bool) (cube : Cl) :
    CNF.eval a (cubeUnits (cube.map (mapped variables))) = CNF.eval (reflected variables a) (cubeUnits cube) := by
  induction cube with
  | nil => rfl
  | cons l ls ih =>
    change ((value a (mapped variables l) || false) && CNF.eval a (cubeUnits (ls.map (mapped variables)))) =
      ((value (reflected variables a) l || false) && CNF.eval (reflected variables a) (cubeUnits ls))
    rw [mapped_value, ih]

theorem transfer_refutation {left right : CNF Nat} {variables : Array Lit} {aCube bCube : Cl}
    (transfer : ∀ b, CNF.eval b right=true → CNF.eval (reflected variables b) left=true)
    (matching : aCube.map (mapped variables)=bCube)
    (refuted : CNF.Unsat (left ++ cubeUnits aCube)) : CNF.Unsat (right ++ cubeUnits bCube) := by
  intro b
  cases both : CNF.eval b (right ++ cubeUnits bCube) with
  | false => rfl
  | true =>
    simp only [CNF.eval_append, Bool.and_eq_true] at both
    have unitValues := both.2
    rw [← matching, reflected_units] at unitValues
    have impossible := refuted (reflected variables b)
    simp [transfer b both.1,unitValues] at impossible

end SixfoldEncoderReflection

assert_no_sorry SixfoldEncoderReflection.model_reflection
#print axioms SixfoldEncoderReflection.model_reflection
assert_no_sorry SixfoldEncoderReflection.transfer_refutation
#print axioms SixfoldEncoderReflection.transfer_refutation

