import LockPts.Text
import SixPts.Core
import Std.Data.HashSet

/-!
# Three formulas on blocks of lock points

As `LockPts/Text.lean` (names `lit`, `rng`, `cols`, `mx` from there), but with up to 64 points and with the facts about the points as data.
Variables (`code tag a b d`): `t a b d`: the triple is a cup. `f q j x r y`: a chain of `j` edges with colour `q` (true: cup) goes from `x` to `y`,
its last edge is `r y`; `r = 0`: the same for some last edge.
-/

namespace SixPts

open LockPts (lit rng cols mx)

def code (tag a b d : Nat) : Nat := 1 + (a + 64 * (b + 64 * (d + 64 * tag)))
def nv : Nat := 2883584

/-- the literal "`a b d` has colour `q`" -/
def t (q : Bool) (a b d : Nat) : Int := lit q (code 0 a b d)
def f (s q : Bool) (j x r y : Nat) : Int := lit s (code (2 * j + q.toNat - 3) x r y)

/-- What a formula says about its points `0, …, m - 1`. A block has 7 points `s, …, s + 6` that are a 7-cup. -/
structure Spec where
  m : Nat
  /-- (colour, first point, number of triples): neighbouring points form a chain -/
  runs : List (Bool × Nat × Nat)
  /-- first points of the blocks owner … lock point: `s q y` is a cap for `y` after `q = s + 6` -/
  Ls : List Nat
  /-- first points of the reflected blocks: `y s t` is a cap for `y` before `s`, `t = s + 6` -/
  Ms : List Nat
  extra : List (Bool × Nat × Nat × Nat)
  /-- clauses that stay in the text -/
  keep : List Int → Bool

/-- The triples with a given colour. -/
def Spec.units (S : Spec) : List (Bool × Nat × Nat × Nat) :=
  (S.runs.flatMap fun u => (rng 0 u.2.2).map fun k => (u.1, u.2.1 + k, u.2.1 + k + 1, u.2.1 + k + 2)) ++
  (S.Ls.flatMap fun s => (rng (s + 7) S.m).map fun y => (false, s, s + 6, y)) ++
  (S.Ms.flatMap fun s => (rng 0 s).map fun y => (false, y, s, s + 6)) ++ S.extra

/-- Four points: the colours of `abd, abe, ade, bde` change at most once. -/
def sigCl (m : Nat) : List (List Int) :=
  (rng 0 m).flatMap fun a => (rng (a + 1) m).flatMap fun b => (rng (b + 1) m).flatMap fun d => (rng (d + 1) m).flatMap fun e =>
    cols.flatMap fun q =>
      [[t q a b d, t (!q) a b e, t q a d e], [t q a b d, t (!q) a b e, t q b d e],
        [t q a b d, t (!q) a d e, t q b d e], [t q a b e, t (!q) a d e, t q b d e]]

/-- Chains: start, end, extension. -/
def chainCl (m : Nat) : List (List Int) :=
  cols.flatMap fun q => (rng 0 m).flatMap fun x => (rng (x + 1) m).flatMap fun r => (rng (r + 1) m).flatMap fun y =>
    [t (!q) x r y, f true q 2 x r y] :: (rng 2 (mx q + 1)).flatMap fun j =>
      [f false q j x r y, f true q j x 0 y] :: (rng (y + 1) m).map fun z =>
        [f false q j x r y, t (!q) r y z] ++ if j < mx q then [f true q (j + 1) x y z] else []

/-- No cap with `i` edges and cup with `8 - i` edges on the same two ends. -/
def octCl (m : Nat) : List (List Int) :=
  (rng 0 m).flatMap fun x => (rng (x + 1) m).flatMap fun y => (rng 2 6).map fun i => [f false false i x 0 y, f false true (8 - i) x 0 y]

def unitCl (S : Spec) : List (List Int) :=
  (S.units.filter fun u => u.2.1 < S.m ∧ u.2.2.1 < S.m ∧ u.2.2.2 < S.m).map fun u => [t u.1 u.2.1 u.2.2.1 u.2.2.2]

/-- a clause that the parser accepts -/
def ok (cl : List Int) : Bool := cl.all fun l => decide (l ≠ 0 ∧ l.natAbs ≤ nv)

/-- **The formula.** -/
def Spec.clauses (S : Spec) : List (List Int) :=
  (sigCl S.m ++ chainCl S.m ++ octCl S.m ++ unitCl S).filter fun cl => ok cl && S.keep cl

/-- **The text of the verdict.** -/
def Spec.text (S : Spec) : String := EncB.render nv S.clauses

/-- A block and a reflected block with a common point 10: 6-cap `0 1 2 3 10 16`, 7-cups `4 … 10` and `10 … 16`, 6-cap `4 10 17 18 19 20`. -/
def ll : Spec := ⟨21, [(false, 0, 2), (true, 4, 5), (true, 10, 5), (false, 17, 2)], [4], [10], [(false, 2, 3, 10), (false, 10, 17, 18)], fun _ => true⟩

/-- A reflected block in front of a block: 6-cap `0 … 4 10`, 7-cups `4 … 10` and `11 … 17`, 6-cap `11 17 … 21`. -/
def ml : Spec := ⟨22, [(false, 0, 3), (true, 4, 5), (true, 11, 5), (false, 17, 3)], [11], [4], [], fun _ => true⟩

def core : Std.HashSet (List Int) :=
  .ofList ((coreData.splitOn ";").map fun l => (l.splitOn " ").filterMap String.toInt?)

/-- Four blocks and then three reflected blocks: 6-cup `0 … 5`, 7-cups `5 + 7 i, …, 11 + 7 i`, 6-cup `53 … 58`. -/
def l4m3 : Spec :=
  ⟨59, [(true, 0, 4), (true, 5, 5), (true, 12, 5), (true, 19, 5), (true, 26, 5), (true, 33, 5), (true, 40, 5), (true, 47, 5), (true, 53, 4)],
    [5, 12, 19, 26], [33, 40, 47], [], core.contains⟩

end SixPts
