/-!
# A kernel-evaluable check of the complete list of convex heptagons of a finite integer point set

Everything that the kernel evaluates uses the primitives `Nat.add`, `Nat.sub`, `Nat.mul`, `Nat.mod`,
`Nat.land`, `Nat.lor`, `Nat.beq`, `Nat.blt`, `Nat.ble`, Booleans and structural recursion on lists.
This file does not import Mathlib. The soundness proof is in `Es7NearMiss/Sound.lean`.

The points of a record are translated to pairs of natural numbers and listed from top to bottom
(`above p q`: the second coordinate of `q` is larger, or equal with a larger first coordinate).
For an anchor `p` the programme runs through the points above `p`:

* a set of points of the list `L` is stored as a *mask*, one bit for every position of `L`;
* a relation `S c b` on the list is stored as one number: the masks `{b | S c b}`, one for every `c`,
  in base `w = 2 ^ (m + 1)` (a field of `m + 1` bits for every `c`);
* `leftMask c b` is the mask of the points `x` with a counterclockwise triple `b, c, x`; all `x` are
  evaluated in one packed multiplication;
* level 2 is the relation "`b` comes before `c` in the counterclockwise order around `p`";
* level `k + 1` is the relation "`b` comes before `c`, and there is an `x` with `(x, b)` on level `k`
  and a left turn `x, b, c`".

Seven points in convex position with lowest point `p` give a pair on level 6. If level 6 is empty,
there is no convex heptagon with lowest point `p` among the allowed points. Listed heptagons are
excluded by removing, in all possible ways, one vertex of each of them.
-/

namespace NearMiss

/-- A point with natural number coordinates. -/
abbrev NP := Nat × Nat

/-- One saved point set: the number of the coordinate file, its rows in file order, and the reported
convex heptagons, each as a list of zero-based row numbers in counterclockwise boundary order. -/
structure Record where
  label : Nat
  rows : List (Int × Int)
  polys : List (List Nat)

/-- Auxiliary data for the check: a translation, a field width, and the translated points from top
to bottom. Nothing about `Aux` is assumed; all of it is checked. -/
structure Aux where
  s : Nat
  m : Nat
  L : List NP

noncomputable section

/-! ## Packed numbers -/

/-- `f a₀ + w f a₁ + w² f a₂ + …` (written with the recursor: the kernel evaluates this form faster) -/
def pkMap {α : Type} (w : Nat) (f : α → Nat) (l : List α) : Nat :=
  @List.rec α (fun _ => Nat) 0 (fun a _ ih => Nat.add (f a) (Nat.mul w ih)) l

/-- The mask of the members of the list that satisfy `f`. -/
def maskOf (f : NP → Bool) (l : List NP) : Nat := pkMap 2 (fun a => cond (f a) 1 0) l

/-- With `hi` = `2 ^ m` in every field and `md = 2 ^ m - 1`: the mask of the fields whose top bit is
set. -/
def flags (hi md v : Nat) : Nat := Nat.mod (Nat.land v hi) md

/-- The mask of the points `x` such that `b, c, x` is a counterclockwise triple. -/
def leftMask (one hi md cc px py : Nat) (c b : NP) : Nat :=
  flags hi md
    (Nat.sub
      (Nat.add (Nat.add (Nat.mul py c.1) (Nat.mul px b.2)) (Nat.add (Nat.mul (Nat.mul b.1 c.2) one) cc))
      (Nat.add (Nat.add (Nat.mul px c.2) (Nat.mul py b.1)) (Nat.mul (Nat.mul b.2 c.1) one)))

/-- All masks `leftMask c b`, one field for every `b`. -/
def col (w one hi md cc px py : Nat) (L : List NP) (c : NP) : Nat :=
  pkMap w (fun b => leftMask one hi md cc px py c b) L

/-! ## The dynamic programme of one anchor -/

/-- From level `k` (the number `B`) to level `k + 1`; `cols` are the columns of the points above the
anchor, `B2` is level 2. -/
def step (w hi md cc B2 : Nat) (cols : List Nat) (B : Nat) : Nat :=
  Nat.land B2 (pkMap w (fun bl => flags hi md (Nat.add (Nat.land B bl) cc)) cols)

/-- Level 2 for the anchor with column `cp`, restricted to the allowed points `f`. -/
def base (w cp : Nat) (f : NP → Bool) (pre : List NP) : Nat :=
  Nat.land cp (pkMap w (fun c => cond (f c) (maskOf f pre) 0) pre)

/-- Four steps from level 2 to level 6; level 6 is empty. -/
def run4 (w hi md cc : Nat) (cols : List Nat) (B2 : Nat) : Bool :=
  Nat.beq (step w hi md cc B2 cols (step w hi md cc B2 cols
    (step w hi md cc B2 cols (step w hi md cc B2 cols B2)))) 0

/-- Equality of points. -/
def eqp (a b : NP) : Bool := Nat.beq a.1 b.1 && Nat.beq a.2 b.2

/-- `q` is above `p`. -/
def above (p q : NP) : Bool := Nat.blt p.2 q.2 || (Nat.beq p.2 q.2 && Nat.blt p.1 q.1)

/-- Every set of seven points in convex position with lowest point `p`, all other points allowed by
`f`, contains one of the listed polygons: one vertex of each polygon is removed, in all ways. -/
def runAll (w hi md cc : Nat) (pre : List NP) (cols : List Nat) (cp : Nat) (p : NP) :
    (NP → Bool) → List (List NP) → Bool
  | f, [] => run4 w hi md cc cols (base w cp f pre)
  | f, H :: Hs =>
      H.all fun v => eqp v p || runAll w hi md cc pre cols cp p (fun x => f x && !(eqp x v)) Hs

/-- `p` is the lowest vertex of the polygon `H`. -/
def bottomIs (p : NP) (H : List NP) : Bool :=
  H.any (eqp p) && H.all fun v => eqp v p || above p v

/-- All anchors, from top to bottom. -/
def runs (w hi md cc : Nat) (L : List NP) (cols : List Nat) (Hs : List (List NP)) :
    Nat → List NP → List Nat → Bool
  | _, [], _ => true
  | _, _ :: _, [] => false
  | i, p :: ps, cp :: cps =>
      (p :: ps).all (fun c => !(above p c)) &&
      (runAll w hi md cc (L.take i) (cols.take i) cp p (above p) (Hs.filter (bottomIs p)) &&
      runs w hi md cc L cols Hs (Nat.succ i) ps cps)

/-! ## General position -/

/-- For every pair `b, c` of the list, every point of the list is `b`, `c`, to the left of `b c` or to
the left of `c b`; and the points are distinct. -/
def gp (one hi md cc px py : Nat) (L : List NP) (full : Nat) : List NP → Bool
  | [] => true
  | b :: l =>
      l.all (fun c => !(eqp b c) &&
        Nat.beq (Nat.lor (Nat.lor (leftMask one hi md cc px py c b) (leftMask one hi md cc px py b c))
          (Nat.lor (maskOf (eqp b) L) (maskOf (eqp c) L))) full) &&
      gp one hi md cc px py L full l

/-! ## Convex position of the reported polygons -/

/-- `0 < orient a p r + orient p b r`, in natural numbers. -/
def supp (a p b r : NP) : Bool :=
  Nat.blt
    (Nat.add (Nat.add (Nat.add (Nat.mul a.2 p.1) (Nat.mul p.2 r.1)) (Nat.mul r.2 a.1))
      (Nat.add (Nat.add (Nat.mul p.2 b.1) (Nat.mul b.2 r.1)) (Nat.mul r.2 p.1)))
    (Nat.add (Nat.add (Nat.add (Nat.mul a.1 p.2) (Nat.mul p.1 r.2)) (Nat.mul r.1 a.2))
      (Nat.add (Nat.add (Nat.mul p.1 b.2) (Nat.mul b.1 r.2)) (Nat.mul r.1 p.2)))

/-- The cyclic triples `(previous, vertex, next)` of a closed polygon. -/
def triples : List NP → NP → NP → List (NP × NP × NP)
  | [], _, _ => []
  | [p], a, z => [(a, p, z)]
  | p :: q :: l, a, z => (a, p, q) :: triples (q :: l) p z

/-- Every vertex has a strict supporting line. -/
def convexOK (H : List NP) : Bool :=
  match H with
  | [] => true
  | h :: l => (triples (h :: l) ((h :: l).getLastD h) h).all fun t =>
      H.all fun r => eqp r t.2.1 || supp t.1 t.2.1 t.2.2 r

/-- Pairwise distinct points. -/
def nodupP : List NP → Bool
  | [] => true
  | a :: l => l.all (fun b => !(eqp a b)) && nodupP l

/-- Seven distinct points of the list in convex position. -/
def polyOK (L : List NP) (H : List NP) : Bool :=
  Nat.beq H.length 7 && nodupP H && H.all (fun v => L.any (eqp v)) && convexOK H

/-- The vertex sets of the polygons are pairwise different. -/
def distinctPolys : List (List NP) → Bool
  | [] => true
  | H :: Hs => Hs.all (fun K => H.any fun v => K.all fun u => !(eqp u v)) && distinctPolys Hs

/-! ## The whole check -/

/-- Translation to natural numbers. -/
def shiftPt (s : Nat) (r : Int × Int) : NP := ((r.1 + (s : Int)).toNat, (r.2 + (s : Int)).toNat)

/-- The translated coordinates are not truncated. -/
def okRow (s : Nat) (r : Int × Int) : Bool := Nat.ble r.1.natAbs s && Nat.ble r.2.natAbs s

/-- Insertion into a list sorted from top to bottom. -/
def ins (a : NP) : List NP → List NP
  | [] => [a]
  | b :: l => cond (above b a) (a :: b :: l) (b :: ins a l)

/-- Insertion sort from top to bottom. -/
def isort : List NP → List NP
  | [] => []
  | a :: l => ins a (isort l)

/-- Equality of lists of points. -/
def eqL : List NP → List NP → Bool
  | [], [] => true
  | a :: l, b :: k => eqp a b && eqL l k
  | _, _ => false

/-- The polygons as lists of translated points; `N` are the translated rows in file order. -/
def polyPts (N : List NP) (polys : List (List Nat)) : List (List NP) :=
  polys.map fun h => h.map fun i => N.getD i (0, 0)

/-- The part of the check that uses the packed numbers. -/
def core (L : List NP) (Hs : List (List NP)) (w md one hi cc px py : Nat)
    (cols : List Nat) : Bool :=
  gp one hi md cc px py L (maskOf (fun _ => true) L) L && runs w hi md cc L cols Hs 0 L cols

/-- The whole check of one record. -/
def check (r : Record) (a : Aux) : Bool :=
  r.rows.all (okRow a.s) &&
  (eqL (isort (r.rows.map (shiftPt a.s))) a.L &&
  (r.polys.all (fun h => h.all fun i => Nat.blt i r.rows.length) &&
  ((Nat.blt (12 * (a.s * a.s)) (2 ^ a.m) && Nat.blt (Nat.succ a.L.length) a.m) &&
  ((polyPts (r.rows.map (shiftPt a.s)) r.polys).all (polyOK a.L) &&
  (distinctPolys (polyPts (r.rows.map (shiftPt a.s)) r.polys) &&
  core a.L (polyPts (r.rows.map (shiftPt a.s)) r.polys) (2 ^ (a.m + 1)) (2 ^ a.m - 1)
    (pkMap (2 ^ (a.m + 1)) (fun _ => 1) a.L)
    (pkMap (2 ^ (a.m + 1)) (fun _ => 2 ^ a.m) a.L)
    (pkMap (2 ^ (a.m + 1)) (fun _ => 2 ^ a.m - 1) a.L)
    (pkMap (2 ^ (a.m + 1)) Prod.fst a.L)
    (pkMap (2 ^ (a.m + 1)) Prod.snd a.L)
    (a.L.map (col (2 ^ (a.m + 1))
      (pkMap (2 ^ (a.m + 1)) (fun _ => 1) a.L)
      (pkMap (2 ^ (a.m + 1)) (fun _ => 2 ^ a.m) a.L) (2 ^ a.m - 1)
      (pkMap (2 ^ (a.m + 1)) (fun _ => 2 ^ a.m - 1) a.L)
      (pkMap (2 ^ (a.m + 1)) Prod.fst a.L)
      (pkMap (2 ^ (a.m + 1)) Prod.snd a.L) a.L)))))))

end

/-! ## Lists of records -/

theorem all_nil : ∀ q ∈ ([] : List (Record × Aux)), check q.1 q.2 = true := by simp

theorem all_cons {r : Record} {a : Aux} {l : List (Record × Aux)} (h : check r a = true)
    (t : ∀ q ∈ l, check q.1 q.2 = true) : ∀ q ∈ (r, a) :: l, check q.1 q.2 = true := by
  intro q hq
  rcases List.mem_cons.mp hq with rfl | hq
  · exact h
  · exact t q hq

theorem all_append {k l : List (Record × Aux)} (h : ∀ q ∈ k, check q.1 q.2 = true)
    (t : ∀ q ∈ l, check q.1 q.2 = true) : ∀ q ∈ k ++ l, check q.1 q.2 = true := by
  intro q hq
  rcases List.mem_append.mp hq with hq | hq
  · exact h q hq
  · exact t q hq

end NearMiss
