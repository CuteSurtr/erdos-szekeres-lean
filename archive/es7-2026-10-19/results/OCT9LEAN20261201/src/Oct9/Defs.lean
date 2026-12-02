import Oct9.Encode

/-!
# The formula of a cube (Std-only)

Sixteen nested regular octagons (`m = 8`, `K = 9`, `t = 16`); a window `lo … hi` of layers whose phases increase, `r` of them below 22.5°. Angles are measured in units of 45°, `X` is twice the phase of a layer
(`0 ≤ X < 2`; layer 0 has `X = 0`). A cell of the phase space is given by the order of the layers with `X ≤ 1` (`B0`) and of those with `X ≥ 1` (`B1`).
-/

namespace Oct9
open EncB

/-! ## Linear forms on a cell -/

/-- The maximum of `Σ eᵢ Xᵢ` over `0 ≤ X₁ ≤ … ≤ Xₙ ≤ 1`. -/
def chainMax : List Int → Int
  | [] => 0
  | e :: es => max (e + es.sum) (chainMax es)

/-- The minimum. -/
def chainMin (es : List Int) : Int := -chainMax (es.map fun e => -e)

/-- The coefficient of layer `l` in `e.1 X(a) + e.2.1 X(b) + e.2.2 X(d)`. -/
def coefAt (a b d : Pt) (e : Int × Int × Int) (l : Nat) : Int :=
  (if a.1 = l then e.1 else 0) + ((if b.1 = l then e.2.1 else 0) + (if d.1 = l then e.2.2 else 0))

/-- The range of `C + e.1 X(a) + e.2.1 X(b) + e.2.2 X(d)` on the cell. -/
def rangeOf (B0 B1 : List Nat) (a b d : Pt) (e : Int × Int × Int) (C : Int) : Int × Int :=
  let c0 := B0.map (coefAt a b d e)
  let c1 := B1.map (coefAt a b d e)
  (C + (c1.sum + (chainMin c0 + chainMin c1)), C + (c1.sum + (chainMax c0 + chainMax c1)))

/-! ## Signs -/

/-- What is known of the sign of a number: (it is `≥ 0`, it is `≤ 0`). -/
abbrev Sg := Bool × Bool

/-- The sign of `sin (π V / 16)` for `V` in a range. -/
def sinSg (r : Int × Int) : Sg :=
  let n := r.1 / 16
  let ok := decide (r.2 ≤ 16 * (n + 1))
  let z := decide (r.2 ≤ r.1) && decide (r.1 % 16 = 0)
  ((ok && decide (n % 2 = 0)) || z, (ok && decide (n % 2 = 1)) || z)

def mulSg (s t : Sg) : Sg := ((s.1 && t.1) || (s.2 && t.2), (s.1 && t.2) || (s.2 && t.1))

def negSg (s : Sg) : Sg := (s.2, s.1)

/-- `C` for the three points: an integer combination of the sectors. -/
def secC (a b d : Pt) (e : Int × Int × Int) : Int := e.1 * a.2 + (e.2.1 * b.2 + e.2.2 * d.2)

/-- Sign of `sin` of the angle `(π/16)(s·(e · (X + 2 k)) + o)`. -/
def formSg (B0 B1 : List Nat) (a b d : Pt) (e : Int × Int × Int) (o : Int) : Sg := sinSg (rangeOf B0 B1 a b d e (2 * secC a b d e + o))

/-- Sign of the coefficient sum over the points selected by the three Booleans (at least one). -/
def sumSg (B0 B1 : List Nat) (a b d : Pt) (ia ib id : Bool) : Sg :=
  match ia, ib, id with
  | true, true, true => negSg (mulSg (mulSg (formSg B0 B1 a b d (0, -1, 1) 0) (formSg B0 B1 a b d (1, 0, -1) 0)) (formSg B0 B1 a b d (-1, 1, 0) 0))
  | true, true, false => negSg (mulSg (formSg B0 B1 a b d (-1, 1, 0) 0) (formSg B0 B1 a b d (-1, -1, 2) 8))
  | false, true, true => negSg (mulSg (formSg B0 B1 a b d (0, -1, 1) 0) (formSg B0 B1 a b d (2, -1, -1) 8))
  | true, false, true => negSg (mulSg (formSg B0 B1 a b d (1, 0, -1) 0) (formSg B0 B1 a b d (-1, 2, -1) 8))
  | true, false, false => formSg B0 B1 a b d (0, -2, 2) 0
  | false, true, false => formSg B0 B1 a b d (2, 0, -2) 0
  | false, false, true => formSg B0 B1 a b d (-2, 2, 0) 0
  | false, false, false => (false, false)

/-- Sign of the orientation of three labels on the cell, for all admissible radii. -/
def cellSg (B0 B1 : List Nat) (a b d : Pt) : Sg :=
  let gs := [a.1, b.1, d.1].map fun l => sumSg B0 B1 a b d (decide (l ≤ a.1)) (decide (l ≤ b.1)) (decide (l ≤ d.1))
  (gs.all (·.1), gs.all (·.2))

/-! ## Cubes -/

/-- The window `lo … hi`, `r` of its layers in the lower half. -/
structure Cube where
  lo : Nat
  hi : Nat
  r : Nat
  deriving Repr, DecidableEq

def Cube.inW (q : Cube) (l : Nat) : Bool := decide (q.lo ≤ l) && decide (l ≤ q.hi)

def Cube.low (q : Cube) (l : Nat) : Bool := decide (l < q.lo + q.r)

/-- The order `p` agrees with the window. -/
def Cube.okOrder (q : Cube) (p : List Nat) : Bool := (pairs p).all fun x => !(q.inW x.1 && q.inW x.2) || decide (x.1 < x.2)

/-- The bins agree with the cube. -/
def Cube.okBins (q : Cube) (B0 B1 : List Nat) : Bool := (B0.all fun l => !q.inW l || q.low l) && (B1.all fun l => !q.inW l || !q.low l)

/-- The sign on every cell of the order `p` that agrees with the cube. -/
def orderSg (q : Cube) (p : List Nat) (a b d : Pt) : Sg :=
  let ss := (List.range (p.length + 1)).filterMap fun k => if q.okBins (p.take k) (p.drop k) then some (cellSg (p.take k) (p.drop k) a b d) else none
  (ss.all (·.1), ss.all (·.2))

/-- `ψ_i < ψ_j` as a literal. -/
def ltLit (t i j : Nat) : Int := if i < j then yLit t i j else -yLit t j i

/-- The free layers of a triple. -/
def freeOf3 (c : List Pt) : List Nat := ((c.map (·.1)).eraseDups).filter (· != 0)

/-- The premises that are not known from the window. -/
def premOf (q : Cube) (p : List Nat) : List Int := (pairs p).filterMap fun x => if q.inW x.1 && q.inW x.2 then none else some (ltLit 16 x.1 x.2)

/-- The literal of an orbit representative with a sign. -/
def litSg (c : List Pt) (s : Sg) : Option Int :=
  match s with
  | (true, false) => some (orbCode 8 16 c)
  | (false, true) => some (-(orbCode 8 16 c : Int))
  | _ => none

/-- The outcomes of an orbit, order by order. -/
def outsOf (q : Cube) (c : List Pt) : List (List Int × Option Int) :=
  match c with
  | [a, b, d] => ((perms (freeOf3 c)).filter q.okOrder).map fun p => (premOf q p, litSg c (orderSg q p a b d))
  | _ => []

/-- The window units. -/
def yUnits (q : Cube) : List (List Int) := (pairs (rng q.lo (q.hi + 1))).map fun x => [yLit 16 x.1 x.2]

/-- All clauses of a cube. -/
def clausesOf (q : Cube) : List (List Int) :=
  let outs := (orbList 8 16).map (outsOf q)
  let nest := nestLits 8 16
  let isF := isFalseIn (forcedOf (fBase 8 16) (outs.filterMap unitOf ++ nest))
  transCl 16 ++ yUnits q ++ outs.flatMap angClOf ++ nest.map (fun l => [l]) ++ (rng 0 16).flatMap (chainCl 8 9 16 isF)

end Oct9
