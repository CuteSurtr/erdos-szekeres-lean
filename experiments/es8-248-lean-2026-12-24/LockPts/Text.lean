import EncB.Render

/-!
# The formula for five lock points

44 points in this order: 0, …, 4 and 5 are a 6-cup; for i = 0, …, 4 the points 5+7i, …, 11+7i are a 7-cup from the lock owner `s = 5+7i` to the
lock point `q = 11+7i`; 33, 39, 40, 41, 42, 43 are a 6-cap. The only further fact used is: `s q y` is a cap for `y` after `q`.

Variables (`code tag a b d`): `t a b d`: the triple is a cup. `f q j x r y`: a chain of `j` edges with colour `q` (true: cup) goes from `x` to `y`,
its last edge is `r y`. `g q j x y`: the same for some last edge; its number is that of `f` with `r = 0`.
-/

namespace LockPts

def code (tag a b d : Nat) : Nat := 1 + (a + 44 * (b + 44 * (d + 44 * tag)))
def nv : Nat := 937024

def lit (s : Bool) (v : Nat) : Int := if s then (v : Int) else -(v : Int)
/-- the literal "`a b d` has colour `q`" -/
def t (q : Bool) (a b d : Nat) : Int := lit q (code 0 a b d)
def f (s q : Bool) (j x r y : Nat) : Int := lit s (code (2 * j + q.toNat - 3) x r y)

/-- `a, …, b - 1` -/
def rng (a b : Nat) : List Nat := List.range' a (b - a)
def cols : List Bool := [false, true]
/-- largest number of edges of a chain of this colour: no 7-cap, no 8-cup -/
def mx (q : Bool) : Nat := if q then 6 else 5

/-- Four points: the colours of `abd, abe, ade, bde` change at most once. -/
def sigCl : List (List Int) :=
  (rng 0 44).flatMap fun a => (rng (a + 1) 44).flatMap fun b => (rng (b + 1) 44).flatMap fun d => (rng (d + 1) 44).flatMap fun e =>
    cols.flatMap fun q =>
      [[t q a b d, t (!q) a b e, t q a d e], [t q a b d, t (!q) a b e, t q b d e],
        [t q a b d, t (!q) a d e, t q b d e], [t q a b e, t (!q) a d e, t q b d e]]

/-- Chains: start, end, extension. -/
def chainCl : List (List Int) :=
  cols.flatMap fun q => (rng 0 44).flatMap fun x => (rng (x + 1) 44).flatMap fun r => (rng (r + 1) 44).flatMap fun y =>
    [t (!q) x r y, f true q 2 x r y] :: (rng 2 (mx q + 1)).flatMap fun j =>
      [f false q j x r y, f true q j x 0 y] :: (rng (y + 1) 44).map fun z =>
        [f false q j x r y, t (!q) r y z] ++ if j < mx q then [f true q (j + 1) x y z] else []

/-- No cap with `i` edges and cup with `8 - i` edges on the same two ends. -/
def octCl : List (List Int) :=
  (rng 0 44).flatMap fun x => (rng (x + 1) 44).flatMap fun y => (rng 2 6).map fun i => [f false false i x 0 y, f false true (8 - i) x 0 y]

/-- The 6-cup, the five 7-cups, `s q y` for `y` after `q`, the 6-cap. -/
def unitCl : List (List Int) :=
  ((rng 0 4).map fun k => [t true k (k + 1) (k + 2)]) ++
  ((rng 0 5).flatMap fun i => (rng 0 5).map fun j => [t true (5 + 7 * i + j) (5 + 7 * i + j + 1) (5 + 7 * i + j + 2)]) ++
  ((rng 0 5).flatMap fun i => (rng (12 + 7 * i) 44).map fun y => [t false (5 + 7 * i) (11 + 7 * i) y]) ++
  (rng 39 42).map fun k => [t false k (k + 1) (k + 2)]

/-- a clause that the parser accepts -/
def ok (cl : List Int) : Bool := cl.all fun l => decide (l ≠ 0 ∧ l.natAbs ≤ nv)

/-- **The formula.** The filter removes nothing (`print` checks this); it makes the round trip trivial. -/
def clauses : List (List Int) := (sigCl ++ chainCl ++ octCl ++ unitCl).filter ok

/-- **The text of the verdict.** -/
def lockText : String := EncB.render nv clauses

end LockPts
