import Std.Sat.CNF
import Std.Data.HashMap

/-!
# The CNF of `gsq14.cpp` for the class (3,0,2): clause schemas

`Inst` is an instance of a clause schema. `raw` writes its clause, or refuses it if a side condition fails. A generator that
nobody has to trust (`Gen.lean`) lists instances and numbers the variables in the order of `gsq14.cpp`. `formula` keeps the
clauses that `raw` accepts and whose variables all have a number. `Sound.lean` proves that every such clause is true in a model.
Only the core library is imported, so that the text can be written by compiled code.
-/

namespace B5Text

open Std.Sat

/-! ### Names and label types (as in `Tree/ModelDefs.lean`; the equality is proved in `Sound.lean`) -/

structure Nm where
  kind : Nat
  idx : Nat
  rows : List (Nat × Nat)
  h1 : Nat
  h2 : Nat
  h3 : Nat
deriving DecidableEq, Inhabited, Repr

abbrev Rows := List (Nat × Nat)

def names (R : Rows) : List Nm :=
  R.flatMap (fun r => (List.range 4).map (fun t => ⟨0, t, [r], r.2 - 2, r.1 - 1, 0⟩) ++
    [⟨1, 0, [r], 3, r.2 - 1, r.1⟩, ⟨2, 1, [r], 3, r.2 - 1, r.1⟩, ⟨2, 2, [r], 3, r.2 - 1, r.1⟩]) ++
  ([(1, 2, 3, 4), (2, 1, 3, 4), (3, 1, 2, 4), (4, 1, 2, 3)].map fun (x, i, j, k) =>
    (⟨3, x, R.filter fun r => decide (r = (i, j) ∨ r = (i, k) ∨ r = (j, k)), k - 2, j - 1, i⟩ : Nm)) ++
  ([1, 2, 3, 4].map fun x => (⟨4, x, R.filter fun r => decide (r.1 = x ∨ r.2 = x), 3, x - 1, 0⟩ : Nm))

def Nm.h (x : Nm) : Nat → Nat
  | 0 => x.h1 | 1 => x.h2 | 2 => x.h3 | _ => 0

def adm (l : Nat) (x y : Nm) : Bool :=
  if l = 0 then
    (if y.kind = 0 then decide (1 ≤ y.idx) else decide (y.kind ≠ 4)) &&
    decide (x.kind = 0 ∨ x.kind = 4 ∨ x.kind = 2) &&
    decide (x.kind = 0 → y.kind = 0 → x.idx < y.idx) && decide (x.kind = 2 → y.kind = 2 → y.idx < x.idx)
  else decide (l ≤ 9 ∧ x.h ((l - 1) / 3) < 1 + (l - 1) % 3 ∧ 1 + (l - 1) % 3 ≤ y.h ((l - 1) / 3))

/-- may `s`, `t` be the labels at the middle name `y` of a cap (`q = true`) or cup? -/
def ok (q : Bool) (s : Nat) (y : Nm) (t : Nat) : Bool :=
  if q then decide ((if s = 0 then 4 else 1 + (s - 1) / 3) < (if t = 0 then 4 else 1 + (t - 1) / 3) ∨ (s = 0 ∧ t = 0 ∧ y.kind = 2))
  else decide ((if s = 0 then 0 else 1 + (s - 1) % 3) < (if t = 0 then 0 else 1 + (t - 1) % 3) ∨ (s = 0 ∧ t = 0 ∧ y.kind = 0))

/-- the ranks of the label types -/
def al (t : Nat) : Nat := if t = 0 then 4 else 1 + (t - 1) / 3
def be (t : Nat) : Nat := if t = 0 then 0 else 1 + (t - 1) % 3

/-- Rule H5 on the types of a triple `a, b, c` of colour `q`: `s` is the type of `ac`; `t` is the type of `bc` for
`h = 1` (labels that enter `c`), and of `ab` for `h = 2` (mirror form, labels that leave `a`). -/
def slopeOK (h : Nat) (q : Bool) (s t : Nat) : Bool :=
  decide ((s = 0 ∧ t = 0) ∨ if q = (h == 1) then al s ≤ al t ∧ be t ≤ be s else al t ≤ al s ∧ be s ≤ be t)

/-- `nf`: the formula is about models in normal form (norm = 6 of `gsq14.cpp`); `h5`: 0, or the form 1 or 2 of rule H5 (`gsqh.cpp`) -/
structure Opt where
  nf : Bool := false
  h5 : Nat := 0

def Nm.inRows (x : Nm) (Q : Rows) : Bool := x.rows.any fun r => Q.contains r

/-! ### Variables and literals; names are numbers `a < N` -/

/-- `o a`: the name occurs; `e a b`: `a` before `b`; `z a b t`: the label type of the pair is `t`
(if `a` is not before `b`: `t` is the first allowed type); `k a b c`: the triple is a cap;
`g q x p y j`: a chain of colour `q` with `j` edges from `x` with last edge `p y`; `h q x y j`: the same for some `p`;
`w f a b`: `a` before `b` with type 0; `c b i j`: at least `j+1` of the literals `0..i` of the block `b` hold. -/
inductive Var where
  | o (a : Nat)
  | e (a b : Nat)
  | z (a b t : Nat)
  | k (a b c : Nat)
  | g (q : Bool) (x p y j : Nat)
  | h (q : Bool) (x y j : Nat)
  | w (f : Bool) (a b : Nat)
  | c (b i j : Nat)
deriving DecidableEq, Hashable, Inhabited, Repr

inductive Lit where
  | T
  | F
  | p (v : Var)
  | n (v : Var)
deriving DecidableEq, Inhabited, Repr

def Lit.neg : Lit → Lit
  | T => F | F => T | p v => n v | n v => p v

open Lit

/-- the three numbers in increasing order -/
def sort3 (a b c : Nat) : Nat × Nat × Nat :=
  (min a (min b c), max (min a b) (min (max a b) c), max a (max b c))

/-- the allowed types of a pair -/
def types (x y : Nm) : List Nat := (List.range 10).filter fun t => adm t x y

/-- which colours do the label types allow for a triple? (cap, cup) -/
def cols (x y z : Nm) : Bool × Bool :=
  ((types x y).any fun s => (types y z).any fun t => ok true s y t, (types x y).any fun s => (types y z).any fun t => ok false s y t)

/-- the pairs `(w, t')` that may follow an edge `p y` of type `t` in a chain of colour `q` -/
def nexts (V : List Nm) (q : Bool) (p y : Nm) (t : Nat) : List (Nat × Nat) :=
  V.zipIdx.flatMap fun w => if (types p w.1).isEmpty then [] else ((types y w.1).filter (ok q t y)).map (w.2, ·)

/-- names, and tables of `types`, `cols` and `nexts` -/
structure Ctx where
  V : Array Nm
  Lt : Array (Array (List Nat))
  Kt : Array (Array (Array (Bool × Bool)))
  St : Bool → Array (Array (List (Nat × List (Nat × Nat))))

def mkCtx (R : Rows) : Ctx :=
  let V := (names R).toArray
  let S (q : Bool) := V.map fun x => V.map fun y => (types x y).map fun t => (t, nexts (names R) q x y t)
  let S1 := S true
  let S0 := S false
  ⟨V, V.map fun x => V.map fun y => types x y, V.map fun x => V.map fun y => V.map fun z => cols x y z,
    fun q => if q then S1 else S0⟩

namespace Ctx
variable (C : Ctx)

def L (a b : Nat) : List Nat := ((C.Lt[a]?).bind (·[b]?)).getD []
def K (a b c : Nat) : Bool × Bool := (((C.Kt[a]?).bind (·[b]?)).bind (·[c]?)).getD (false, false)

/-- the literal "the pair has type `t`", a constant if only one type is allowed -/
def litZ (a b t : Nat) : Lit := if C.L a b = [t] then T else p (.z a b t)

/-- the literal "the triple is a cap", a constant if the types allow one colour only -/
def litK (a b c : Nat) : Lit :=
  let s := C.K a b c
  if s.1 = false then F else if s.2 = false then T else let t := sort3 a b c; p (.k t.1 t.2.1 t.2.2)

/-- the literal "the triple has the colour `q`" -/
def litC (q : Bool) (a b c : Nat) : Lit := if q then C.litK a b c else (C.litK a b c).neg

end Ctx

/-! ### Clause schemas -/

inductive Inst where
  | noEdge (a b : Nat)
  | total (a b : Nat)
  | asym (a b : Nat)
  | occL (a b : Nat)
  | occR (a b : Nat)
  | lab (a b : Nat)
  | labX (a b t t' : Nat)
  | trans (a b c : Nat)
  | rule (q : Bool) (a b c s : Nat)
  | slope (q : Bool) (a b c s : Nat)
  | four (a b c d i : Nat) (s : Bool)
  | gon2 (q : Bool) (a b c : Nat)
  | ext (q : Bool) (a b c d j : Nat)
  | extEnd (q : Bool) (a b c d j : Nat)
  | typ (q : Bool) (x p y j t : Nat)
  | gh (q : Bool) (x p y j : Nat)
  | oct (x y i j : Nat)
  | arrE (f : Bool) (a b : Nat)
  | arrZ (f : Bool) (a b : Nat)
  | predLow (y : Nat)
  | predHB (y : Nat)
  | cnt0 (b i : Nat)
  | cntM (b i j : Nat)
  | cntS (b i j : Nat)
  | cntE (b i : Nat)
deriving Inhabited, Repr

/-- `r q x j p y t`: a chain of colour `q` from `x` with `j` edges may have the last edge `p y` with type `t`. -/
abbrev Reach := Bool → Nat → Nat → Nat → Nat → Nat → Bool

/-- `r` contains the first edges and is closed under extension by one edge, up to seven edges. -/
def closed (C : Ctx) (r : Reach) : Bool :=
  let N := List.range C.V.size
  [true, false].all fun q => N.all fun x =>
    (N.all fun y => (C.L x y).all fun t => r q x 1 x y t) &&
    (List.range' 1 6).all fun j => (C.St q).toList.zipIdx.all fun P => P.1.toList.zipIdx.all fun Y => Y.1.all fun t =>
      !r q x j P.2 Y.2 t.1 || t.2.all fun w => (C.L x w.1).isEmpty || r q x (j + 1) Y.2 w.1 w.2

/-- conditions of the predecessor clauses of the normal form (`gsq14.cpp`, norm = 1) -/
def prevLow (x y : Nm) : Bool := adm 0 x y && (if y.idx = 1 then x.kind != 0 || x.idx == 0 else x.kind == 0 && x.idx + 1 == y.idx)
def nextHB (y x : Nm) : Bool := adm 0 y x && (if y.idx = 1 then x.kind != 2 else x.kind == 2 && x.idx + 1 == y.idx)

/-- a block of literals `o a` (`true`) or `¬ o a` (`false`), of which at most `bound` hold -/
structure Block where
  lits : List (Nat × Bool)
  bound : Nat
deriving Inhabited

/-- block 0: at most `N - m` names do not occur; block `i + 1`: the cap number `i` -/
def blocks (R : Rows) (K : List (Rows × Nat)) (m : Nat) : Array Block :=
  let V := names R
  (⟨(List.range V.length).map (·, false), V.length - m⟩ ::
    K.map fun q => ⟨(List.range V.length).filterMap fun a => if (V.getD a default).inRows q.1 then some (a, true) else none, q.2⟩).toArray

def oLit (x : Nat × Bool) : Lit := if x.2 then p (.o x.1) else n (.o x.1)

/-- The clause of an instance, or `none`. `cl`: is `r` closed? -/
def raw (C : Ctx) (Bs : Array Block) (O : Opt) (r : Reach) (cl : Bool) : Inst → Option (List Lit)
  | .noEdge a b => if (C.L a b).isEmpty then some [n (.e a b)] else none
  | .total a b => if a = b then none else some ([n (.o a), n (.o b)] ++ (if (C.L a b).isEmpty then [] else [p (.e a b)]) ++
      (if (C.L b a).isEmpty then [] else [p (.e b a)]))
  | .asym a b => some [n (.e a b), n (.e b a)]
  | .occL a b => some [n (.e a b), p (.o a)]
  | .occR a b => some [n (.e a b), p (.o b)]
  | .lab a b => if (C.L a b).isEmpty then none else some ((C.L a b).map fun t => C.litZ a b t)
  | .labX a b t t' => if t = t' then none else some [n (.z a b t), n (.z a b t')]
  | .trans a b c => some ([n (.e a b), n (.e b c)] ++ if (C.L a c).isEmpty then [] else [p (.e a c)])
  | .rule q a b c s => some ([n (.e a b), n (.e b c), (C.litZ a b s).neg, (C.litC q a b c).neg] ++
      ((C.L b c).filter fun t => ok q s (C.V[b]?.getD default) t).map fun t => C.litZ b c t)
  | .slope q a b c s => if O.h5 = 0 then none else
    let u := if O.h5 = 1 then b else a
    let v := if O.h5 = 1 then c else b
    some ([n (.e a b), n (.e b c), (C.litZ a c s).neg, (C.litC q a b c).neg] ++
      ((C.L u v).filter (slopeOK O.h5 q s)).map fun t => C.litZ u v t)
  | .four a b c d i s =>
    let t := [C.litK a b c, C.litK a b d, C.litK a c d, C.litK b c d].eraseIdx i
    let f (l : Lit) (b : Bool) : Lit := if b = s then l.neg else l
    some [n (.e a b), n (.e b c), n (.e c d), f (t.getD 0 T) true, f (t.getD 1 T) false, f (t.getD 2 T) true]
  | .gon2 q a b c => some [n (.e a b), n (.e b c), (C.litC q a b c).neg, p (.g q a b c 2)]
  | .ext q a b c d j => some [n (.g q a b c j), n (.e c d), (C.litC q b c d).neg, p (.g q a c d (j + 1))]
  | .extEnd q a b c d j => if cl && Nat.ble j 6 && (C.L c d).all fun t => !r q a (j + 1) c d t then
      some [n (.g q a b c j), n (.e c d), (C.litC q b c d).neg] else none
  | .typ q x a b j t => if cl && Nat.ble j 7 && !r q x j a b t then some [n (.g q x a b j), n (.z a b t)] else none
  | .gh q x a b j => some [n (.g q x a b j), p (.h q x b j)]
  | .oct x y i j => if 2 ≤ i ∧ 2 ≤ j ∧ 8 ≤ i + j then some [n (.h true x y i), n (.h false x y j)] else none
  | .arrE f a b => some [n (.w f a b), p (.e a b)]
  | .arrZ f a b => some [n (.w f a b), C.litZ a b 0]
  | .predLow y => match C.V[y]? with
    | some v => if O.nf && v.kind == 0 && Nat.ble 1 v.idx then
        some (n (.o y) :: ((List.range C.V.size).filter fun x => prevLow (C.V[x]?.getD default) v).map fun x => p (.w false x y)) else none
    | none => none
  | .predHB y => match C.V[y]? with
    | some v => if O.nf && v.kind == 2 then
        some (n (.o y) :: ((List.range C.V.size).filter fun x => nextHB v (C.V[x]?.getD default)).map fun x => p (.w true y x)) else none
    | none => none
  | .cnt0 b i => ((Bs[b]?.getD default).lits[i]?).map fun x => [(oLit x).neg, p (.c b i 0)]
  | .cntM b i j => some [n (.c b i j), p (.c b (i + 1) j)]
  | .cntS b i j => ((Bs[b]?.getD default).lits[i + 1]?).map fun x => [(oLit x).neg, n (.c b i j), p (.c b (i + 1) (j + 1))]
  | .cntE b i => (Bs[b]?).map fun B => [n (.c b i B.bound)]

/-! ### Numbering -/

/-- What the generator returns: nothing here is trusted. Variable number `i` (from 0) is `order[i]`. -/
structure GenOut where
  insts : Array Inst
  order : Array Var
  num : Std.HashMap Var Nat
  reach : Reach

/-- the number of a variable, if `num` and `order` agree -/
def GenOut.var (G : GenOut) (v : Var) : Option Nat :=
  match G.num[v]? with
  | some i => if G.order[i]? = some v then some i else none
  | none => none

/-- Constants are removed; a clause with a true constant or with a variable without number is dropped (`none`). -/
def GenOut.clause (G : GenOut) : List Lit → Option (CNF.Clause Nat)
  | [] => some []
  | T :: _ => none
  | F :: l => G.clause l
  | p v :: l => match G.var v, G.clause l with
    | some i, some l => some ((i, true) :: l)
    | _, _ => none
  | n v :: l => match G.var v, G.clause l with
    | some i, some l => some ((i, false) :: l)
    | _, _ => none

/-- the clauses common to all cubes -/
def body (R : Rows) (K : List (Rows × Nat)) (m : Nat) (O : Opt) (G : GenOut) : CNF Nat :=
  let C := mkCtx R
  let Bs := blocks R K m
  let cl := closed C G.reach
  G.insts.toList.filterMap fun i => (raw C Bs O G.reach cl i).bind G.clause

/-- the unit clauses of a cube -/
def units (G : GenOut) (P : List (Nat × Bool)) : CNF Nat := P.filterMap fun x => G.clause [oLit x]

end B5Text
