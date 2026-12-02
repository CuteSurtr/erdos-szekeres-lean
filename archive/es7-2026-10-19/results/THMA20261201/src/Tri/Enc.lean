import Ang.Sound

/-!
# An angular encoder with unknown centre orientations (Std-only)

As `Ang.Enc`, but the signs of some brackets `[a b] = det(P_a, P_b)` are variables: `kn a b = some v` if the sign is known
(`v = true`: positive), `none` otherwise. All brackets of different points are nonzero.
-/

namespace Tri
open EncB HT Ang

/-- Parameters of the encoder. -/
structure Par where
  n : Nat
  t : Nat
  m : Nat
  K : Nat
  kn : Nat → Nat → Option Bool

variable (p : Par)

/-- The label `a + d`. -/
def Par.at (a d : Nat) : Nat := (a + d) % p.n

/-- The literal "the bracket `[a b]` is positive". -/
def Par.oLit (a b : Nat) : Int :=
  match p.kn a b with
  | some true => 1
  | some false => -1
  | none =>
    if 2 * ((b + p.n - a) % p.n) < p.n then
      (code p.n (5 * p.K + 1) 0 0 (a % p.t) ((b + p.n - (a - a % p.t)) % p.n) : Int)
    else -(code p.n (5 * p.K + 1) 0 0 (b % p.t) ((a + p.n - (b - b % p.t)) % p.n) : Int)

/-- The triangle `x, y, z` (in this cyclic order) is known to contain the centre. -/
def Par.inside (x y z : Nat) : Bool := p.kn x y == some true && p.kn y z == some true && p.kn z x == some true

/-- The code of the sorted image of a triple under `k` rotations, with the parity of the sorting. -/
def Par.cand (x y z k : Nat) : Nat × Bool :=
  let s := sort3 ((x + k * p.t) % p.n) ((y + k * p.t) % p.n) ((z + k * p.t) % p.n)
  (code p.n 0 0 s.1 s.2.1 s.2.2.1, s.2.2.2)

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

/-- The offsets of the window of `a`: the labels whose bracket with `a` may be positive. -/
def Par.win (a : Nat) : List Nat := (rng 1 p.n).filter fun d => p.kn a (p.at a d) != some false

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

/-- Monotonicity of the bracket signs. -/
def Par.monoCl : List (List Int) :=
  (rng 0 p.t).flatMap fun a => (rng 2 p.n).flatMap fun d =>
    [[-(p.oLit a (p.at a d)), p.oLit a (p.at a (d - 1))], [-(p.oLit a (p.at a d)), p.oLit (p.at a 1) (p.at a d)]]

/-- A triangle with three positive brackets is counterclockwise. -/
def Par.insCl : List (List Int) :=
  (rng 0 p.t).flatMap fun x => (rng (x + 1) p.n).flatMap fun y => (rng (y + 1) p.n).map fun z =>
    [-(p.oLit x y), -(p.oLit y z), -(p.oLit z x), p.triLit x y z]

/-- The two literals that say "the sign literal `u` is `b` and `v` agrees with it (`g = true`) or not", negated. -/
def prodPart (u v : Int) (b g : Bool) : List Int := [if b then -u else u, if b == g then -v else v]

/-- Three-term relations anchored at `a` with the centre: the three products do not have a common sign `g`. -/
def Par.gpCl : List (List Int) :=
  (rng 0 p.t).flatMap fun a =>
    let l := (rng 0 p.n).filter (· != a)
    l.flatMap fun b => (l.filter (b < ·)).flatMap fun d => (l.filter (d < ·)).flatMap fun e =>
      [true, false].flatMap fun g => [true, false].flatMap fun b₁ => [true, false].flatMap fun b₂ =>
        [true, false].map fun b₃ =>
          prodPart (p.oLit a b) (p.triLit a d e) b₁ g ++ prodPart (-(p.oLit a d)) (p.triLit a b e) b₂ g ++
            prodPart (p.oLit a e) (p.triLit a b d) b₃ g

/-- Four points are not in "alternating" position. -/
def Par.acycCl : List (List Int) :=
  (rng 0 p.t).flatMap fun a => (rng (a + 1) p.n).flatMap fun b => (rng (b + 1) p.n).flatMap fun d =>
    (rng (d + 1) p.n).flatMap fun e =>
      let x := p.triLit a b d
      let y := -(p.triLit a b e)
      let z := p.triLit a d e
      let w := -(p.triLit b d e)
      [[x, y, z, w], [-x, -y, -z, -w]]

/-- Extension of far and near chains; chains of `K` points in a half-turn are forbidden. -/
def Par.winCl : List (List Int) :=
  [true, false].flatMap fun f => (rng 0 p.t).flatMap fun a =>
    let l := p.win a
    (rng 3 p.K).flatMap fun k => l.flatMap fun y => (l.filter (y < ·)).flatMap fun z =>
      (l.filter (z < ·)).map fun w =>
        let s := p.triLit (p.at a y) (p.at a z) (p.at a w)
        let s' := if f then -s else s
        if k + 1 < p.K then [-(p.fLit f k a y z), s', p.fLit f (k + 1) a z w]
        else [-(p.fLit f k a y z), s', -(p.oLit a (p.at a w))]

/-- The ends of far and near chains. -/
def Par.endCl : List (List Int) :=
  [true, false].flatMap fun f => (rng 0 p.t).flatMap fun a =>
    let l := p.win a
    (rng 3 p.K).flatMap fun k => l.flatMap fun y => (l.filter (y < ·)).map fun z =>
      [-(p.fLit f k a y z), p.gLit f k a z]

/-- No far chain of `k` points and near chain of `K + 2 - k` points with common ends in a half-turn. -/
def Par.combCl : List (List Int) :=
  (rng 3 p.K).flatMap fun k => (rng 0 p.t).flatMap fun a => (p.win a).map fun z =>
    [-(p.gLit true k a z), -(p.gLit false (p.K + 2 - k) a z), -(p.oLit a (p.at a z))]

/-- The labels after `a` (without wrapping) whose bracket with `a` may be positive. -/
def Par.next (a : Nat) : List Nat := (rng (a + 1) p.n).filter fun b => p.kn a b != some false

/-- Chains around the centre: start, extension, closing. -/
def Par.cycCl : List (List Int) :=
  (rng 0 p.t).flatMap fun a => (p.next a).flatMap fun b =>
    ((p.next b).flatMap fun y => (p.next y).map fun z =>
      [-(p.oLit a b), -(p.oLit b y), -(p.oLit y z), -(p.triLit a b y), -(p.triLit b y z), p.wLit 4 a b y z]) ++
    ((rng 4 (p.K - 1)).flatMap fun k => (rng (b + k - 3) p.n).flatMap fun x =>
      (p.next x).flatMap fun y => (p.next y).map fun z =>
        [-(p.wLit k a b x y), -(p.oLit y z), -(p.triLit x y z), p.wLit (k + 1) a b y z]) ++
    ((rng (b + p.K - 4) p.n).flatMap fun x => (p.next x).flatMap fun y =>
      ((p.next y).filter fun z => p.kn z a != some false).map fun z =>
        [-(p.wLit (p.K - 1) a b x y), -(p.oLit y z), -(p.oLit z a), -(p.triLit x y z), -(p.triLit y z a),
          -(p.triLit z a b)])

/-- The turns of the symmetric polygon with the representatives `L`. -/
def Par.symTurns (L : List Nat) : List (Nat × Nat × Nat) :=
  let seq := L ++ L.map (· + p.t)
  (List.range L.length).map fun i => (seq.getD i 0, seq.getD (i + 1) 0, seq.getD (i + 2) 0)

/-- No symmetric polygon with `s` representatives. -/
def Par.symCl (s : Nat) : List (List Int) :=
  (combos s 0 p.t).map fun L => (p.symTurns L).map fun u => -(p.triLit u.1 u.2.1 u.2.2)

/-- The base formula (`s`: number of representatives of the excluded symmetric polygons). -/
def Par.baseCl (s : Nat) : List (List Int) :=
  trueCl ++ p.monoCl ++ p.insCl ++ p.gpCl ++ p.acycCl ++ p.winCl ++ p.endCl ++ p.combCl ++ p.symCl s ++ p.cycCl

/-- The labels outside the used orbits. -/
def Par.free (U : List Nat) : List Nat := (rng 0 p.n).filter fun z => !(U.contains (z % p.t))

/-- The free labels that may follow `x` on a hull edge. -/
def Par.succ (Q : List Nat) (x : Nat) : List Nat := Q.filter fun y => y != x && p.kn x y != some false

/-- Edge variables of the hull of the points outside the used orbits `U`: definition, existence, successor. -/
def Par.edgeCl (U : List Nat) : List (List Int) :=
  let Q := p.free U
  let reps := Q.filter (· < p.t)
  (reps.flatMap fun x => (p.succ Q x).flatMap fun y => [-(p.eLit x y), p.oLit x y] ::
    (Q.filter fun z => z != x && z != y).map fun z => [-(p.eLit x y), p.triLit x y z]) ++
  [reps.flatMap fun x => (p.succ Q x).map fun y => p.eLit x y] ++
  (reps.flatMap fun x => (Q.filter fun w => w != x && p.kn w x != some false).map fun w =>
    -(p.eLit w x) :: (p.succ Q x).map fun y => p.eLit x y)

/-- The edge `0, w` exists for some `w` (the label `0` is a hull vertex). -/
def Par.startCl : List (List Int) := [(p.succ (rng 0 p.n) 0).map fun w => p.eLit 0 w]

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

/-! ## Removing the constant -/

/-- Drop clauses with the constant, remove its negation. -/
def simpC (cls : List (List Int)) : List (List Int) :=
  cls.filterMap fun cl => if cl.contains 1 then none else some (cl.filter (· != -1))

/-- The text of a formula after removing the constant. -/
def textT (bound : Nat) (cls : List (List Int)) : String := textOf bound (simpC cls)

theorem no_model_of_textT {bound : Nat} {cls : List (List Int)} (h : TextUnsat (textT bound cls)) (τ : Nat → Prop)
    (h1 : τ 1) (hτ : ∀ cl ∈ cls, ∃ x ∈ cl, CodeLitHolds τ x) : False := by
  refine no_model_of_text h τ ?_
  intro d hd
  rw [simpC, List.mem_filterMap] at hd
  obtain ⟨cl, hcl, hd⟩ := hd
  split at hd
  · exact absurd hd (by simp)
  · have hd := Option.some.inj hd
    subst hd
    obtain ⟨x, hx, hh⟩ := hτ cl hcl
    refine ⟨x, List.mem_filter.2 ⟨hx, ?_⟩, hh⟩
    rw [bne_iff_ne]
    rintro rfl
    rcases hh with ⟨hpos, -⟩ | ⟨-, hn⟩
    · exact absurd hpos (by decide)
    · exact hn h1

end Tri
