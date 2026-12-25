import B5Text.Core

/-!
# The formulas for every class of middle windows: clause schemas

A class `κ = (p, q, r, a)`: `p` / `q` letters outside `D` below / above the block, `r` / `a` letters of `D` below / above it (`a ≤ 1`).
As in `B5Text` a generator that nobody has to trust lists instances of clause schemas and numbers the variables; `raw` refuses an instance
whose side condition fails. `Sound.lean` proves every accepted clause. `Nm`, `Var`, `Lit`, `Block` are those of `B5Text.Core`.
Kinds of names: 0 Low, 1 High0, 2 HighB, 3 top, 4 bottom, 5 HighA, 6 LB. Label types: 0 = Σ0, 1..9 = block cells, 10 = Σ1.
-/

namespace Mid

open B5Text (Nm Rows Var Lit sort3 Block oLit)
open Std.Sat B5Text.Lit

structure Cls where
  p : Nat
  q : Nat
  r : Nat
  a : Nat
deriving DecidableEq, Repr

def names (κ : Cls) (R : Rows) : List Nm :=
  R.flatMap (fun r => (List.range (κ.p + 1)).map (fun t => ⟨0, t, [r], r.2 - 2, r.1 - 1, 0⟩) ++
    (List.range κ.q).map (fun a => ⟨5, a, [r], 3, r.2 - 1, r.1⟩) ++ [⟨1, 0, [r], 3, r.2 - 1, r.1⟩] ++
    (List.range κ.r).map (fun d => ⟨2, d + 1, [r], 3, r.2 - 1, r.1⟩) ++
    if κ.a = 0 then [] else [⟨6, 1, [r], r.2 - 2, r.1 - 1, 0⟩]) ++
  ([(1, 2, 3, 4), (2, 1, 3, 4), (3, 1, 2, 4), (4, 1, 2, 3)].map fun (x, i, j, k) =>
    (⟨3, x, R.filter fun r => decide (r = (i, j) ∨ r = (i, k) ∨ r = (j, k)), k - 2, j - 1, i⟩ : Nm)) ++
  ([1, 2, 3, 4].map fun x => (⟨4, x, R.filter fun r => decide (r.1 = x ∨ r.2 = x), 3, x - 1, 0⟩ : Nm))

/-- may `l` be the type of the label of `x` before `y`? -/
def adm (κ : Cls) (l : Nat) (x y : Nm) : Bool :=
  if l = 0 then
    decide (0 < κ.p + κ.r) && (if y.kind = 0 then decide (1 ≤ y.idx) else decide (y.kind ≠ 4 ∧ y.kind ≠ 6)) &&
    decide (x.kind = 0 ∨ x.kind = 4 ∨ x.kind = 2 ∨ x.kind = 6) &&
    decide (x.kind = 0 → y.kind = 0 → x.idx < y.idx) && decide (x.kind = 2 → y.kind = 2 → y.idx < x.idx)
  else if l = 10 then
    decide (0 < κ.q + κ.a) && (if y.kind = 5 then decide (1 ≤ y.idx ∨ (κ.a ≠ 0 ∧ x.kind ≠ 5)) else
      decide (y.kind = 1 ∨ y.kind = 2 ∨ y.kind = 4 ∨ (y.kind = 6 ∧ x.kind ≠ 6))) &&
    decide (x.kind = 0 ∨ x.kind = 3 ∨ x.kind = 5 ∨ x.kind = 6) && decide (x.kind = 5 → y.kind = 5 → x.idx < y.idx)
  else decide (l ≤ 9 ∧ x.h ((l - 1) / 3) < 1 + (l - 1) % 3 ∧ 1 + (l - 1) % 3 ≤ y.h ((l - 1) / 3))

/-- the ranks of the label types in the two coordinates -/
def al (t : Nat) : Nat := if t = 0 then 4 else if t = 10 then 0 else 1 + (t - 1) / 3
def be (t : Nat) : Nat := if t = 0 then 0 else if t = 10 then 4 else 1 + (t - 1) % 3

/-- may `s`, `t` be the types at the middle name `y` of a cap (`q = true`) or cup? -/
def ok (q : Bool) (s : Nat) (y : Nm) (t : Nat) : Bool :=
  if q then decide (al s < al t ∨ (s = 0 ∧ t = 0 ∧ y.kind = 2) ∨ (s = 10 ∧ t = 10 ∧ y.kind = 6))
  else decide (be s < be t ∨ (s = 0 ∧ t = 0 ∧ y.kind = 0) ∨ (s = 10 ∧ t = 10 ∧ y.kind = 5))

/-- a chain has at most this number of edges: caps 5, cups 6 -/
def mx (q : Bool) : Nat := if q then 5 else 6

/-! ### Tables and literals -/

/-- the allowed types of a pair -/
def types (κ : Cls) (x y : Nm) : List Nat := (List.range 11).filter fun t => adm κ t x y

/-- which colours do the types allow for a triple? (cap, cup) -/
def cols (κ : Cls) (x y z : Nm) : Bool × Bool :=
  ((types κ x y).any fun s => (types κ y z).any fun t => ok true s y t, (types κ x y).any fun s => (types κ y z).any fun t => ok false s y t)

/-- the pairs `(w, t')` that may follow an edge `p y` of type `t` in a chain of colour `q` -/
def nexts (κ : Cls) (V : List Nm) (q : Bool) (p y : Nm) (t : Nat) : List (Nat × Nat) :=
  V.zipIdx.flatMap fun w => if (types κ p w.1).isEmpty then [] else ((types κ y w.1).filter (ok q t y)).map (w.2, ·)

structure Ctx where
  V : Array Nm
  Lt : Array (Array (List Nat))
  Kt : Array (Array (Array (Bool × Bool)))
  St : Bool → Array (Array (List (Nat × List (Nat × Nat))))

def mkCtx (κ : Cls) (R : Rows) : Ctx :=
  let V := (names κ R).toArray
  let S (q : Bool) := V.map fun x => V.map fun y => (types κ x y).map fun t => (t, nexts κ (names κ R) q x y t)
  let S1 := S true
  let S0 := S false
  ⟨V, V.map fun x => V.map fun y => types κ x y, V.map fun x => V.map fun y => V.map fun z => cols κ x y z,
    fun q => if q then S1 else S0⟩

namespace Ctx
variable (C : Ctx)

def L (a b : Nat) : List Nat := ((C.Lt[a]?).bind (·[b]?)).getD []
def K (a b c : Nat) : Bool × Bool := (((C.Kt[a]?).bind (·[b]?)).bind (·[c]?)).getD (false, false)
def kd (a : Nat) : Nat := (C.V[a]?.getD default).kind

/-- the literal "the pair has type `t`", a constant if only one type is allowed -/
def litZ (a b t : Nat) : Lit := if C.L a b = [t] then T else p (.z a b t)

/-- the literal "the triple is a cap", a constant if the types allow one colour only -/
def litK (a b c : Nat) : Lit :=
  let s := C.K a b c
  if s.1 = false then F else if s.2 = false then T else let t := sort3 a b c; p (.k t.1 t.2.1 t.2.2)

/-- the literal "the triple has the colour `q`" -/
def litC (q : Bool) (a b c : Nat) : Lit := if q then C.litK a b c else (C.litK a b c).neg

/-- the type of the arrow `w f a b`: out of a HighB name and into a Low name type 0, into a HighA or LB name type 10 -/
def arr (f : Bool) (b : Nat) : Nat := if f || C.kd b == 0 then 0 else 10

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
  | four (a b c d i : Nat) (s : Bool)
  | gon2 (q : Bool) (a b c : Nat)
  | ext (q : Bool) (a b c d j : Nat)
  | extEnd (q : Bool) (a b c d j : Nat)
  | typ (q : Bool) (x p y j t : Nat)
  | gh (q : Bool) (x p y j : Nat)
  | oct (x y i j : Nat)
  | arrE (f : Bool) (a b : Nat)
  | arrZ (f : Bool) (a b : Nat)
  | pred (y : Nat)
  | succ (y : Nat)
  | cnt0 (b i : Nat)
  | cntM (b i j : Nat)
  | cntS (b i j : Nat)
  | cntE (b i : Nat)
deriving Inhabited, Repr

/-- `r q x j p y t`: a chain of colour `q` from `x` with `j` edges may have the last edge `p y` with type `t`. -/
abbrev Reach := Bool → Nat → Nat → Nat → Nat → Nat → Bool

/-- `r` contains the first edges and is closed under extension by one edge, up to `mx q` edges. -/
def closed (C : Ctx) (r : Reach) : Bool :=
  let N := List.range C.V.size
  [true, false].all fun q => N.all fun x =>
    (N.all fun y => (C.L x y).all fun t => r q x 1 x y t) &&
    (List.range' 1 (mx q - 1)).all fun j => (C.St q).toList.zipIdx.all fun P => P.1.toList.zipIdx.all fun Y => Y.1.all fun t =>
      !r q x j P.2 Y.2 t.1 || t.2.all fun w => (C.L x w.1).isEmpty || r q x (j + 1) Y.2 w.1 w.2

/-- the predecessor clauses of the normal form: `x` before the Low, HighA or LB name `y` -/
def prev (κ : Cls) (x y : Nm) : Bool :=
  if y.kind = 0 then adm κ 0 x y && (if y.idx = 1 then x.kind != 0 || x.idx == 0 else x.kind == 0 && x.idx + 1 == y.idx)
  else if y.kind = 5 then adm κ 10 x y &&
    (if y.idx = 1 ∧ κ.a = 0 then x.kind != 5 || x.idx == 0 else x.kind == 5 && x.idx + 1 == y.idx)
  else adm κ 10 x y

/-- `x` after the HighB name `y` -/
def next (κ : Cls) (y x : Nm) : Bool := adm κ 0 y x && (if y.idx = 1 then x.kind != 2 else x.kind == 2 && x.idx + 1 == y.idx)

/-- does the name have a predecessor clause? -/
def hasPrev (y : Nm) : Bool := (y.kind == 0 && Nat.ble 1 y.idx) || (y.kind == 5 && Nat.ble 1 y.idx) || y.kind == 6

/-- block 0: at most `N - m` names do not occur; block `i + 1`: the cap number `i` -/
def blocks (κ : Cls) (R : Rows) (K : List (Rows × Nat)) (m : Nat) : Array Block :=
  let V := names κ R
  (⟨(List.range V.length).map (·, false), V.length - m⟩ ::
    K.map fun q => ⟨(List.range V.length).filterMap fun a => if (V.getD a default).inRows q.1 then some (a, true) else none, q.2⟩).toArray

/-- The clause of an instance, or `none`. `cl`: is `r` closed? -/
def raw (κ : Cls) (C : Ctx) (Bs : Array Block) (r : Reach) (cl : Bool) : Inst → Option (List Lit)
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
  | .four a b c d i s =>
    let t := [C.litK a b c, C.litK a b d, C.litK a c d, C.litK b c d].eraseIdx i
    let f (l : Lit) (b : Bool) : Lit := if b = s then l.neg else l
    some [n (.e a b), n (.e b c), n (.e c d), f (t.getD 0 T) true, f (t.getD 1 T) false, f (t.getD 2 T) true]
  | .gon2 q a b c => some [n (.e a b), n (.e b c), (C.litC q a b c).neg, p (.g q a b c 2)]
  | .ext q a b c d j => some [n (.g q a b c j), n (.e c d), (C.litC q b c d).neg, p (.g q a c d (j + 1))]
  | .extEnd q a b c d j => if Nat.ble (mx q) j then some [n (.g q a b c j), n (.e c d), (C.litC q b c d).neg] else none
  | .typ q x a b j t => if cl && Nat.ble j (mx q) && !r q x j a b t then some [n (.g q x a b j), n (.z a b t)] else none
  | .gh q x a b j => some [n (.g q x a b j), p (.h q x b j)]
  | .oct x y i j => if 2 ≤ i ∧ 2 ≤ j ∧ 8 ≤ i + j then some [n (.h true x y i), n (.h false x y j)] else none
  | .arrE f a b => some [n (.w f a b), p (.e a b)]
  | .arrZ f a b => some [n (.w f a b), C.litZ a b (C.arr f b)]
  | .pred y => match C.V[y]? with
    | some v => if hasPrev v then
        some (n (.o y) :: ((List.range C.V.size).filter fun x => prev κ (C.V[x]?.getD default) v).map fun x => p (.w false x y)) else none
    | none => none
  | .succ y => match C.V[y]? with
    | some v => if v.kind == 2 then
        some (n (.o y) :: ((List.range C.V.size).filter fun x => next κ v (C.V[x]?.getD default)).map fun x => p (.w true y x)) else none
    | none => none
  | .cnt0 b i => ((Bs[b]?.getD default).lits[i]?).map fun x => [(oLit x).neg, p (.c b i 0)]
  | .cntM b i j => some [n (.c b i j), p (.c b (i + 1) j)]
  | .cntS b i j => ((Bs[b]?.getD default).lits[i + 1]?).map fun x => [(oLit x).neg, n (.c b i j), p (.c b (i + 1) (j + 1))]
  | .cntE b i => (Bs[b]?).map fun B => [n (.c b i B.bound)]

/-! ### Numbering (as in `B5Text.Core`) -/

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
def body (κ : Cls) (R : Rows) (K : List (Rows × Nat)) (m : Nat) (G : GenOut) : CNF Nat :=
  let C := mkCtx κ R
  let Bs := blocks κ R K m
  let cl := closed C G.reach
  G.insts.toList.filterMap fun i => (raw κ C Bs G.reach cl i).bind G.clause

/-- the unit clauses of a cube -/
def units (G : GenOut) (P : List (Nat × Bool)) : CNF Nat := P.filterMap fun x => G.clause [oLit x]

end Mid
