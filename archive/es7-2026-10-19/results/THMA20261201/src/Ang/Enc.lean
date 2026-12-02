import HT.Text

/-!
# An angular encoder for rotation-symmetric sets (Std-only)

`n` points `0 … n-1` sorted by angle about the centre; the rotation is `q ↦ q + t` (mod `n`). `pos p q` says that the
bracket `[p q] = det(P_p, P_q)` is positive (`q` lies in the open half-turn after `p`); it is a constant of the
formula.

Variables (codes): orbits of triples (`triLit`; triples whose closed triangle contains the centre are constants), far and
near chains in the windows `pos a ·` (`fLit`, `gLit`), chains around the centre (`wLit`), hull edges (`eLit`).
-/

namespace Ang
open EncB HT

/-- Parameters of the encoder. -/
structure Par where
  n : Nat
  t : Nat
  m : Nat
  K : Nat
  pos : Nat → Nat → Bool

variable (p : Par)

/-- Codes start at 2; the code 1 is the constant true. -/
def code (n tag a b y z : Nat) : Nat := ((((tag * n + a) * n + b) * n + y) * n + z) + 2

/-- Sort three labels; the flag says whether the permutation is even. -/
def sort3 (a b d : Nat) : Nat × Nat × Nat × Bool :=
  if a < b then
    if b < d then (a, b, d, true) else if a < d then (a, d, b, false) else (d, a, b, true)
  else if a < d then (b, a, d, false) else if b < d then (b, d, a, true) else (d, b, a, false)

/-- The closed triangle `x, y, z` (in this cyclic order) contains the centre. -/
def Par.inside (x y z : Nat) : Bool := !(p.pos y x) && !(p.pos z y) && !(p.pos x z)

/-- The code of the sorted image of a triple under `k` rotations, with the parity of the sorting. -/
def Par.cand (x y z k : Nat) : Nat × Bool :=
  let s := sort3 ((x + k * p.t) % p.n) ((y + k * p.t) % p.n) ((z + k * p.t) % p.n)
  (code p.n 0 0 s.1 s.2.1 s.2.2.1, s.2.2.2)

/-- Keep the pair with the smaller first entry. -/
def minC (u v : Nat × Bool) : Nat × Bool := if v.1 < u.1 then v else u

/-- The representative of the orbit of a triple: the smallest code of its images. -/
def Par.repr (x y z : Nat) : Nat × Bool :=
  (List.range p.m).foldl (fun u k => minC u (p.cand x y z k)) (p.cand x y z 0)

/-- The literal "the triple `a, b, d` is counterclockwise". -/
def Par.triLit (a b d : Nat) : Int :=
  let s := sort3 a b d
  if p.inside s.1 s.2.1 s.2.2.1 then (if s.2.2.2 then 1 else -1)
  else
    let c := p.repr s.1 s.2.1 s.2.2.1
    if c.2 == s.2.2.2 then (c.1 : Int) else -(c.1 : Int)

/-- The label `a + d`. -/
def Par.at (a d : Nat) : Nat := (a + d) % p.n

/-- The offsets of the window of `a`: the labels in the open half-turn after `a`. -/
def Par.win (a : Nat) : List Nat := (rng 1 p.n).filter fun d => p.pos a (p.at a d)

/-- Literal of a far (`f = true`) or near chain of `k` points from `a` with the last edge at the offsets `y, z`. -/
def Par.fLit (f : Bool) (k a y z : Nat) : Int :=
  if k ≤ 3 then (if f then p.triLit a (p.at a y) (p.at a z) else -(p.triLit a (p.at a y) (p.at a z)))
  else (code p.n (if f then k else p.K + k) a 0 y z : Int)

/-- Literal of a far or near chain of `k` points from `a` to the offset `z`. -/
def Par.gLit (f : Bool) (k a z : Nat) : Int := (code p.n (if f then 2 * p.K + k else 3 * p.K + k) a 0 0 z : Int)

/-- Literal of a chain around the centre with `k` points, first edge `a, b`, last edge `y, z`. -/
def Par.wLit (k a b y z : Nat) : Int := (code p.n (4 * p.K + k) a b y z : Int)

/-- Literal of the hull edge `x, y` of the points outside the used orbits. -/
def Par.eLit (x y : Nat) : Int := (code p.n (5 * p.K) 0 0 (x % p.t) ((y + p.n - (x - x % p.t)) % p.n) : Int)

/-! ## Clause families -/

/-- The constant. -/
def trueCl : List (List Int) := [[1]]

/-- Three-term relations anchored at `a` with the centre. -/
def Par.gpCl : List (List Int) :=
  (rng 0 p.t).flatMap fun a =>
    let l := (rng 0 p.n).filter fun x => p.pos a x || p.pos x a
    l.flatMap fun b => (l.filter (b < ·)).flatMap fun d => (l.filter (d < ·)).flatMap fun e =>
      let x := if p.pos a b then p.triLit a d e else -(p.triLit a d e)
      let y := if p.pos a d then -(p.triLit a b e) else p.triLit a b e
      let z := if p.pos a e then p.triLit a b d else -(p.triLit a b d)
      [[x, y, z], [-x, -y, -z]]

/-- Four points are not in "alternating" position. -/
def Par.acycCl : List (List Int) :=
  (rng 0 p.t).flatMap fun a => (rng (a + 1) p.n).flatMap fun b => (rng (b + 1) p.n).flatMap fun d =>
    (rng (d + 1) p.n).flatMap fun e =>
      let x := p.triLit a b d
      let y := -(p.triLit a b e)
      let z := p.triLit a d e
      let w := -(p.triLit b d e)
      [[x, y, z, w], [-x, -y, -z, -w]]

/-- Extension of far and near chains; chains of `K` points are forbidden. -/
def Par.winCl : List (List Int) :=
  [true, false].flatMap fun f => (rng 0 p.t).flatMap fun a =>
    let l := p.win a
    (rng 3 p.K).flatMap fun k => l.flatMap fun y => (l.filter (y < ·)).flatMap fun z =>
      (l.filter (z < ·)).map fun w =>
        let s := p.triLit (p.at a y) (p.at a z) (p.at a w)
        let s' := if f then -s else s
        if k + 1 < p.K then [-(p.fLit f k a y z), s', p.fLit f (k + 1) a z w] else [-(p.fLit f k a y z), s']

/-- The ends of far and near chains. -/
def Par.endCl : List (List Int) :=
  [true, false].flatMap fun f => (rng 0 p.t).flatMap fun a =>
    let l := p.win a
    (rng 3 p.K).flatMap fun k => l.flatMap fun y => (l.filter (y < ·)).map fun z =>
      [-(p.fLit f k a y z), p.gLit f k a z]

/-- No far chain of `k` points and near chain of `K + 2 - k` points with common ends. -/
def Par.combCl : List (List Int) :=
  (rng 3 p.K).flatMap fun k => (rng 0 p.t).flatMap fun a => (p.win a).map fun z =>
    [-(p.gLit true k a z), -(p.gLit false (p.K + 2 - k) a z)]

/-- Chains around the centre: start, extension, closing. -/
def Par.cycCl : List (List Int) :=
  (rng 0 p.t).flatMap fun a => ((rng (a + 1) p.n).filter (p.pos a ·)).flatMap fun b =>
    (((rng (b + 1) p.n).filter (p.pos b ·)).flatMap fun y => ((rng (y + 1) p.n).filter (p.pos y ·)).map fun z =>
      [-(p.triLit a b y), -(p.triLit b y z), p.wLit 4 a b y z]) ++
    ((rng 4 (p.K - 1)).flatMap fun k => (rng (b + k - 3) p.n).flatMap fun x =>
      ((rng (x + 1) p.n).filter (p.pos x ·)).flatMap fun y => ((rng (y + 1) p.n).filter (p.pos y ·)).map fun z =>
        [-(p.wLit k a b x y), -(p.triLit x y z), p.wLit (k + 1) a b y z]) ++
    ((rng (b + p.K - 4) p.n).flatMap fun x => ((rng (x + 1) p.n).filter (p.pos x ·)).flatMap fun y =>
      ((rng (y + 1) p.n).filter fun z => p.pos y z && p.pos z a).map fun z =>
        [-(p.wLit (p.K - 1) a b x y), -(p.triLit x y z), -(p.triLit y z a), -(p.triLit z a b)])

/-- The increasing lists of length `s` with entries in `[lo, hi)`. -/
def combos : Nat → Nat → Nat → List (List Nat)
  | 0, _, _ => [[]]
  | s + 1, lo, hi => (rng lo hi).flatMap fun x => (combos s (x + 1) hi).map (x :: ·)

/-- The turns of the symmetric polygon with the representatives `L`. -/
def Par.symTurns (L : List Nat) : List (Nat × Nat × Nat) :=
  let seq := L ++ L.map (· + p.t)
  (List.range L.length).map fun i => (seq.getD i 0, seq.getD (i + 1) 0, seq.getD (i + 2) 0)

/-- No symmetric polygon with `s` representatives. -/
def Par.symCl (s : Nat) : List (List Int) :=
  (combos s 0 p.t).map fun L => (p.symTurns L).map fun u => -(p.triLit u.1 u.2.1 u.2.2)

/-- The base formula (`s`: number of representatives of the excluded symmetric polygons). -/
def Par.baseCl (s : Nat) : List (List Int) :=
  trueCl ++ p.gpCl ++ p.acycCl ++ p.winCl ++ p.endCl ++ p.combCl ++ p.symCl s ++ p.cycCl

/-- The labels outside the used orbits. -/
def Par.free (U : List Nat) : List Nat := (rng 0 p.n).filter fun z => !(U.contains (z % p.t))

/-- Edge variables of the hull of the points outside the used orbits `U`: definition, existence, successor. -/
def Par.edgeCl (U : List Nat) : List (List Int) :=
  let Q := p.free U
  let reps := Q.filter (· < p.t)
  (reps.flatMap fun x => (Q.filter (p.pos x ·)).flatMap fun y =>
    (Q.filter fun z => z != x && z != y).map fun z => [-(p.eLit x y), p.triLit x y z]) ++
  [reps.flatMap fun x => (Q.filter (p.pos x ·)).map fun y => p.eLit x y] ++
  (reps.flatMap fun x => (Q.filter (p.pos · x)).map fun w =>
    -(p.eLit w x) :: (Q.filter (p.pos x ·)).map fun y => p.eLit x y)

/-- The edge `0, w` exists for some `w` (the label `0` is a hull vertex). -/
def Par.startCl : List (List Int) := [((rng 0 p.n).filter (p.pos 0 ·)).map fun w => p.eLit 0 w]

/-- The edges of a layer: consecutive entries of `L` and the last entry to the image of the first. -/
def Par.layerEdges (L : List Nat) : List (Nat × Nat) :=
  let seq := L ++ [L.headD 0 + p.t]
  (List.range L.length).map fun i => (seq.getD i 0, seq.getD (i + 1) 0)

/-- The negation of "the hull of the points outside `U` has exactly the edges of the layer `L`". -/
def Par.notLayer (L : List Nat) : List Int := (p.layerEdges L).map fun e => -(p.eLit e.1 e.2)

/-- The orientation units of a layer `L` of the points outside `U`. -/
def Par.layerUnits (U L : List Nat) : List (List Int) :=
  (p.layerEdges L).flatMap fun e => ((p.free U).filter fun z => z != e.1 && z != e.2).map fun z =>
    [p.triLit e.1 e.2 z]

end Ang
