import Lean
/-! Reader of the text file written by `Export.lean`. The same source is compiled with v4.24.0 (round trip) and v4.33.1 (kernel check). Any malformed line stops the program. -/
set_option linter.unusedVariables false
open Lean
namespace Rd
structure Tab where
  names : Array Name := #[.anonymous]
  levels : Array Level := #[.zero]
  exprs : Array Expr := #[]
inductive Decl where
  | ax (c : ConstantVal) | defn (c : ConstantVal) (v : Expr) (h : ReducibilityHints) | thm (c : ConstantVal) (v : Expr) | opq (c : ConstantVal) (v : Expr) | quot (c : ConstantVal)
  | recu (c : ConstantVal) (nums : Array Nat) (rules : List RecursorRule) | ind (ts : Array (ConstantVal × Nat × Array ConstantVal))
def Decl.name : Decl → Name | .ax c => c.name | .defn c _ _ => c.name | .thm c _ => c.name | .opq c _ => c.name | .quot c => c.name | .recu c _ _ => c.name | .ind ts => ts[0]!.1.name
abbrev P := StateT (List String) (Except String)
def tok : P String := do
  match ← get with
  | t :: r => do set r; return t
  | [] => throw "line too short"
def nat : P Nat := do
  let t ← tok
  match t.toNat? with
  | some n => return n
  | none => throw s!"not a number: {t}"
def hx (c : Char) : Except String Nat := if '0' ≤ c ∧ c ≤ '9' then .ok (c.toNat - 48) else if 'a' ≤ c ∧ c ≤ 'f' then .ok (c.toNat - 87) else .error s!"bad digit {c}"
/-- hexadecimal number, by halves -/
partial def hexNat (a : Array Nat) (i j : Nat) : Nat := if j ≤ i then 0 else if j = i + 1 then a[i]! else let m := (i + j) / 2; hexNat a i m * 16 ^ (j - m) + hexNat a m j
def hexN (cs : List Char) : Except String Nat := do
  if cs.isEmpty then throw "empty number"
  let a ← cs.mapM hx
  return hexNat a.toArray 0 a.length
def hexS (s : String) : Except String String := do
  let 'x' :: cs := s.toList | throw "bad string"
  let rec go : List Char → ByteArray → Except String ByteArray
    | a :: b :: r, o => do go r (o.push (UInt8.ofNat ((← hx a) * 16 + (← hx b))))
    | [], o => .ok o
    | _, _ => .error "odd string"
  let some r := String.fromUTF8? (← go cs .empty) | throw "bad UTF-8"
  return r
def many (p : P α) : P (Array α) := do
  let k ← nat
  let mut a := #[]
  for _ in [0:k] do a := a.push (← p)
  return a
def ix (a : Array α) : P α := do
  let i ← nat
  match a[i]? with
  | some x => return x
  | none => throw s!"index {i} of {a.size}"
def bi : P BinderInfo := do match ← tok with | "0" => return .default | "1" => return .implicit | "2" => return .strictImplicit | "3" => return .instImplicit | _ => throw "binder"
def cval (t : Tab) : P ConstantVal := do let name ← ix t.names; let us ← many (ix t.names); return { name, levelParams := us.toList, type := ← ix t.exprs }
def fin (p : P α) (l : List String) : Except String α := do
  let (a, r) ← p.run l
  unless r.isEmpty do throw "line too long"
  return a
/-- without the line end -/
def line1 (s : String) : String := if s.back == '\n' then (s.toList.dropLast).foldl String.push "" else s
/-- one line: either a longer table or a declaration -/
def line (t : Tab) (s : String) : Except String (Tab × Option Decl) := do
  let T : List String := (s.splitOn " ").filter (· ≠ "")   -- an empty list leaves a double space; no token is empty
  let some h := T.head? | throw "empty"
  let r := T.tail
  let e (p : P Expr) : Except String (Tab × Option Decl) := do let x ← fin p r; return ({ t with exprs := t.exprs.push x }, none)
  let l (p : P Level) : Except String (Tab × Option Decl) := do let x ← fin p r; return ({ t with levels := t.levels.push x }, none)
  let d (p : P Decl) : Except String (Tab × Option Decl) := do let x ← fin p r; return (t, some x)
  match h with
  | "EA" => e do let f ← ix t.exprs; return .app f (← ix t.exprs)
  | "EC" => e do let n ← ix t.names; return .const n (← many (ix t.levels)).toList
  | "EL" => e do let i ← bi; let n ← ix t.names; let a ← ix t.exprs; return .lam n a (← ix t.exprs) i
  | "EP" => e do let i ← bi; let n ← ix t.names; let a ← ix t.exprs; return .forallE n a (← ix t.exprs) i
  | "EZ" => e do let i ← nat; let n ← ix t.names; let a ← ix t.exprs; let v ← ix t.exprs; return .letE n a v (← ix t.exprs) (i == 1)
  | "EV" => e do return .bvar (← nat)
  | "ES" => e do return .sort (← ix t.levels)
  | "EJ" => e do let n ← ix t.names; let i ← nat; return .proj n i (← ix t.exprs)
  | "EN" => e do return .lit (.natVal (← hexN (← tok).toList))
  | "ET" => e do return .lit (.strVal (← hexS (← tok)))
  | "N" => do
    let x ← fin (do let p ← ix t.names; let s ← tok; match s.toList with | '#' :: cs => return Name.num p (← hexN cs) | _ => return Name.str p (← hexS s)) r
    return ({ t with names := t.names.push x }, none)
  | "US" => l do return .succ (← ix t.levels)
  | "UM" => l do let a ← ix t.levels; return .max a (← ix t.levels)
  | "UI" => l do let a ← ix t.levels; return .imax a (← ix t.levels)
  | "UP" => l do return .param (← ix t.names)
  | "DA" => d do return .ax (← cval t)
  | "DD" => d do
    let c ← cval t; let v ← ix t.exprs
    match (← tok).toList with
    | ['o'] => return .defn c v .opaque
    | ['a'] => return .defn c v .abbrev
    | 'r' :: k => match (String.ofList' k).toNat? with | some k => return .defn c v (.regular k.toUInt32) | none => throw "hint"
    | _ => throw "hint"
  | "DT" => d do let c ← cval t; return .thm c (← ix t.exprs)
  | "DO" => d do let c ← cval t; return .opq c (← ix t.exprs)
  | "DQ" => d do return .quot (← cval t)
  | "DR" => d do
    let c ← cval t
    let mut a := #[]
    for _ in [0:5] do a := a.push (← nat)
    let rs ← many do let k ← ix t.names; let n ← nat; return { ctor := k, nfields := n, rhs := ← ix t.exprs : RecursorRule }
    return .recu c a rs.toList
  | "DI" => d do return .ind (← many do let c ← cval t; let np ← nat; return (c, np, ← many (cval t)))
  | _ => throw s!"unknown line {h}"
where String.ofList' (l : List Char) : String := l.foldl String.push ""
end Rd
