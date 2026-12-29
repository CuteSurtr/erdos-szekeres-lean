import N66L16.Atoms

/-!
# N66L16.Tail: the split counter "at most 16 unused" and the mirror block (Std-only)

`totGo` is pysat's `ITotalizer` (queue of inputs; the first two entries are merged, the result goes to the end; at most
`rhs` outputs; clause order: b alone, a alone, then a and b). Each merged node stores the set of its states as a bit mask;
output number t of a node with mask m means "at least t states of m are unused" (used = false) or "... are used"
(used = true). The order of the clauses is the frozen one (bytes compared); soundness uses only `tailChk`, a check of every
single clause from the meanings of its variables, so nothing depends on how pysat builds a totalizer.
-/

namespace N66L16
open N66E15

/-- D: the states of the points that end a 5-cap and a 5-cup. -/
def isD (s : Fin 70) : Bool := decide ((prof s).1 = 4) && decide (1 ≤ (prof s).2.2.2)
/-- C: the 3 x 3 box (states of points that end neither). -/
def isC (s : Fin 70) : Bool := decide ((prof s).1 ≤ 3) && decide ((prof s).2.2.2 = 0)
/-- The 68 states that are not fixed. -/
def isFree (s : Fin 70) : Bool := decide (2 ≤ s.val)

def maskOf (p : Fin 70 → Bool) : Nat := fr70.foldl (fun m s => if p s then m ||| (1 <<< s.val) else m) 0

/-- A node of a totalizer: its variables are `aux first .. aux (first + len - 1)`. -/
structure Node where
  first : Nat
  mask : Nat
  len : Nat
  used : Bool

structure Tot where
  next : Nat
  cls : List (List Lit)
  nodes : List Node
  out : List Lit

/-- pysat `to_UA`: b alone, a alone, both. -/
def merge (a b o : List Lit) : List (List Lit) :=
  (b.zip o).map (fun p => [p.1.neg, p.2]) ++ (a.zip o).map (fun p => [p.1.neg, p.2]) ++
    a.zipIdx.flatMap fun x => b.zipIdx.filterMap fun y => (o[x.2 + y.2 + 1]?).map fun z => [x.1.neg, y.1.neg, z]

def totGo (used : Bool) (rhs : Nat) : Nat → Nat → List (Nat × List Lit) → Tot
  | fuel + 1, next, (ma, a) :: (mb, b) :: q =>
    let m := min rhs (a.length + b.length)
    let o : List Lit := (List.range m).map fun i => (true, .aux (next + i))
    let r := totGo used rhs fuel (next + m) (q ++ [(ma ||| mb, o)])
    { r with cls := merge a b o ++ r.cls, nodes := ⟨next, ma ||| mb, m, used⟩ :: r.nodes }
  | _, next, (_, o) :: _ => ⟨next, [], [], o⟩
  | _, next, [] => ⟨next, [], [], []⟩

/-- The totalizer over the states with `p`, inputs "unused" (`used = false`) or "used". -/
def tot (used : Bool) (rhs next : Nat) (p : Fin 70 → Bool) : Tot :=
  totGo used rhs 70 next ((fr70.filter p).map fun s => (1 <<< s.val, [(used, .old (.sel s))]))

def outNeg (t : Tot) (i : Nat) : List Lit := (t.out[i]?).toList.map Lit.neg

def cntD : Tot := tot false 18 0 isD
def cntR : Tot := tot false 18 cntD.next fun s => isFree s && !isD s

/-- The 1,214 clauses "at most 16 of the 68 free states are unused". -/
def cntClauses : List (List Lit) :=
  cntD.cls ++ cntR.cls ++ [outNeg cntR 16] ++ (List.range 16).map (fun i => outNeg cntD i ++ outNeg cntR (15 - i)) ++
    [outNeg cntD 16]

def mirC : Tot := tot false 19 cntR.next fun s => isFree s && isC s
def mirD : Tot := tot true 21 mirC.next isD

/-- The 525 clauses "unused in D >= unused in C": not (at least i unused in C and at least 21 - i used in D). -/
def mirClauses : List (List Lit) :=
  mirC.cls ++ mirD.cls ++ (List.range 18).map (fun i => outNeg mirC i ++ outNeg mirD (19 - i))

/-- The tail behind the rows, in the frozen order. -/
def tailS : List (List Lit) := cntClauses ++ sbClauses.map lift ++ mirClauses

/-! ## The meaning of the auxiliary variables and the clause check -/

def nodes : List Node := cntD.nodes ++ cntR.nodes ++ mirC.nodes ++ mirD.nodes

/-- `(used, mask, t)`: "at least t states of mask are used / unused". -/
abbrev Fact := Bool × Nat × Nat

def auxFact (k : Nat) : Option Fact :=
  (nodes.find? fun d => decide (d.first ≤ k ∧ k < d.first + d.len)).map fun d => (d.used, d.mask, k - d.first + 1)

/-- The fact that a literal states (`none`: a negated auxiliary variable or another atom). -/
def litFact (l : Lit) : Option Fact :=
  match l with
  | (b, .old (.sel s)) => some (b, 1 <<< s.val, 1)
  | (true, .aux k) => auxFact k
  | _ => none

/-- Facts of one kind about pairwise disjoint sets together: union and sum. -/
def joinFacts (u : Bool) : List Lit → Option (Nat × Nat)
  | [] => some (0, 0)
  | l :: ls => match litFact l, joinFacts u ls with
    | some (u', m, t), some (m', t') => if u' = u ∧ m &&& m' = 0 then some (m ||| m', t + t') else none
    | _, _ => none

def freeMask : Nat := maskOf isFree
def cMask : Nat := maskOf isC
def dMask : Nat := maskOf isD

/-- (i) inner clause of a totalizer: disjoint facts give the last literal. -/
def okInner (cl : List Lit) : Bool :=
  match cl.getLast? with
  | some z => match litFact z with
    | some (u, mz, t) => match joinFacts u (cl.dropLast.map Lit.neg) with
      | some (m, s) => decide (m &&& mz = m ∧ t ≤ s)
      | none => false
    | none => false
  | none => false

/-- (ii) closing clause of the counter: at least 17 unused free states. -/
def okCount (cl : List Lit) : Bool :=
  match joinFacts false (cl.map Lit.neg) with
  | some (m, s) => decide (m &&& freeMask = m ∧ 17 ≤ s)
  | none => false

/-- (iii) closing clause of the mirror block. -/
def okMirror : List Lit → Bool
  | [x, y] => match litFact x.neg, litFact y.neg with
    | some (false, m, i), some (true, m', j) => decide (m &&& cMask = m ∧ m' &&& dMask = m' ∧ 21 ≤ i + j)
    | _, _ => false
  | _ => false

def tailChk : Bool :=
  cntClauses.all (fun cl => okInner cl || okCount cl) && mirClauses.all (fun cl => okInner cl || okMirror cl)

end N66L16
