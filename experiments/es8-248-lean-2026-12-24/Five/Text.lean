import SixPts.Text
import Five.Rows

/-!
# Two formulas on six blocks of lock points and the end chains between them

`nl` blocks and then `6 - nl` reflected blocks. Names `1 … 42`: the 7-cups of the blocks, block `i` has the names `7 i + 1, …, 7 i + 7`; `Q = 7 nl` is the last
lock point. Names `43 … 46`: the points `r3 … r6` of a 6-cap that starts with the last block `s q`. Names `47 … 50`: the points `z3 … z6` of a 6-cap that ends
with the first reflected block `u t`, from right to left. Nothing is assumed about the places of the last eight names: they may be points of blocks, or two of them the
same point. For this there are order variables `L a b` (`a` is in front of `b`).
Variables as in `SixPts/Text.lean` (`t`, `f`), and `G q j r y`: some chain of the configuration with `j` edges of colour `q` ends with the edge `r y`;
`H q j r y`: such a chain begins with the edge `r y`.
A text is a list of rows, that is of instances of 25 clause schemas.
-/

namespace Five

open LockPts (lit mx)
open SixPts (code t f)

def nv : Nat := 4194304

def L (s : Bool) (a b : Nat) : Int := lit s (code 11 a b 0)
def G (s q : Bool) (j r y : Nat) : Int := lit s (code (12 + q.toNat) r y j)
def H (s q : Bool) (j r y : Nat) : Int := lit s (code (14 + q.toNat) r y j)

/-- The place of the names says that `a` is in front of `b`. -/
def known (Q a b : Nat) : Bool :=
  decide (1 ≤ a ∧ ((a < b ∧ b < 43) ∨ (43 ≤ a ∧ a < b ∧ b < 47) ∨ (47 ≤ b ∧ b < a ∧ a < 51) ∨ (a ≤ Q ∧ 43 ≤ b ∧ b < 47) ∨ (47 ≤ a ∧ a < 51 ∧ Q < b ∧ b < 43)))

/-- the condition "if `a` is in front of `b`" -/
def no (Q a b : Nat) : List Int := if known Q a b then [] else [L false a b]

/-- A row: family, names, colour, number of edges. -/
structure Row where
  k : Nat
  a : Nat
  b : Nat
  d : Nat
  e : Nat
  q : Bool
  j : Nat

/-- names of the points `s q r3 … r6` -/
def rn (Q i : Nat) : Nat := if i = 0 then Q - 6 else if i = 1 then Q else 41 + i
/-- names of the points `z6 … z3 u t` -/
def zn (Q i : Nat) : Nat := if i < 4 then 50 - i else if i = 4 then Q + 1 else Q + 7

def Row.clause (nl : Nat) : Row → List Int
  | ⟨k, a, b, d, e, q, j⟩ =>
    let Q := 7 * nl
    let s := 7 * a + 1
    match k with
    -- four points: the colours of `abd, abe, ade, bde` change at most once
    | 0 => (match j with
        | 0 => [t q a b d, t (!q) a b e, t q a d e]
        | 1 => [t q a b d, t (!q) a b e, t q b d e]
        | 2 => [t q a b d, t (!q) a d e, t q b d e]
        | _ => [t q a b e, t (!q) a d e, t q b d e]) ++ no Q a b ++ no Q b d ++ no Q d e
    -- order
    | 1 => no Q a b ++ no Q b d ++ if known Q d a then [] else [L true a d]
    -- `a` and `b` are the same point
    | 2 => (match j with
        | 0 => [t q a d e, t (!q) b d e]
        | 1 => [t q d a e, t (!q) d b e]
        | _ => [t q d e a, t (!q) d e b]) ++ [L true a b, L true b a]
    -- chains with a fixed first point
    | 3 => [t (!q) a b d, f true q 2 a b d] ++ no Q a b ++ no Q b d
    | 4 => [f false q j a b d, f true q j a 0 d]
    | 5 => [f false q j a b d, t (!q) b d e] ++ (if j < mx q then [f true q (j + 1) a d e] else []) ++ no Q d e
    -- no cap with `j` edges and cup with `8 - j` edges on the same two ends
    | 6 => [f false false j a 0 b, f false true (8 - j) a 0 b]
    -- chains that end or begin with a given edge
    | 7 => [G false q j a b, H false q (mx q + 2 - j) a b]
    | 8 => [t (!q) a b d, G true q 2 b d] ++ no Q a b ++ no Q b d
    | 9 => [t (!q) a b d, H true q 2 a b] ++ no Q a b ++ no Q b d
    | 10 => [t (!q) a b d, G false q j a b] ++ (if j < mx q then [G true q (j + 1) b d] else []) ++ no Q b d
    | 11 => [t (!q) a b d, H false q j b d] ++ (if j < mx q then [H true q (j + 1) a b] else []) ++ no Q a b
    -- slope rule
    | 12 => [t (!q) a b d, G false q j a b, G true q j a d] ++ no Q a b ++ no Q b d
    | 13 => [t (!q) a b d, H false q j b d, H true q j a d] ++ no Q a b ++ no Q b d
    | 14 => [t q a b d, H false q j a d, H true q j b d] ++ no Q a b ++ no Q b d
    | 15 => [t q a b d, G false q j a d, G true q j a b] ++ no Q a b ++ no Q b d
    -- the 7-cups and the two 6-caps
    | 16 => [t true a (a + 1) (a + 2)]
    | 17 => [t false (rn Q a) (rn Q (a + 1)) (rn Q (a + 2))]
    | 18 => [t false (zn Q a) (zn Q (a + 1)) (zn Q (a + 2))]
    -- block `a`, its point number `b`: `y q w` is a cap; reflected: `w u y` is a cap
    | 19 => [t false (s + b) (s + 6) d] ++ no Q (s + 6) d
    | 20 => [t false d s (s + b)] ++ no Q d s
    -- `y q …` begins a 6-cap; `… u y` ends one
    | 21 => [H true false 5 (s + b) (s + 6)]
    | 22 => [G true false 5 s (s + b)]
    -- the 6-cup that ends in `s`, the 6-cup that begins in `t`
    | 23 => [G true true 6 s d, G true false 2 s d] ++ no Q s d
    | 24 => [H true true 6 d (s + 6), H true false 2 d (s + 6)] ++ no Q d (s + 6)
    | _ => []

/-- The side conditions of a row. -/
def Row.good (nl : Nat) : Row → Bool
  | ⟨k, a, b, d, e, q, j⟩ => decide (a < 51 ∧ b < 51 ∧ d < 51 ∧ e < 51) &&
    match k with
    | 0 | 1 | 2 | 8 | 9 => true
    | 3 => decide (b ≠ 0)
    | 4 | 5 => decide (b ≠ 0 ∧ d ≠ 0 ∧ 2 ≤ j ∧ j ≤ mx q)
    | 6 => decide (2 ≤ j ∧ j ≤ 5)
    | 7 | 10 | 11 | 12 | 13 | 14 | 15 => decide (2 ≤ j ∧ j ≤ mx q)
    | 16 => decide (1 ≤ a ∧ a ≤ 40 ∧ (a - 1) % 7 < 5)
    | 17 | 18 => decide (a < 4)
    | 19 | 21 => decide (a < nl ∧ b < 6)
    | 20 | 22 => decide (nl ≤ a ∧ a < 6 ∧ 1 ≤ b ∧ b < 7)
    | 23 => decide (a < nl)
    | 24 => decide (nl ≤ a ∧ a < 6)
    | _ => false

/-- a clause that the parser accepts -/
def ok (cl : List Int) : Bool := cl.all fun l => decide (l ≠ 0 ∧ l.natAbs ≤ nv)

def clauses (nl : Nat) (rows : List Row) : List (List Int) := ((rows.filter (Row.good nl)).map (Row.clause nl)).filter ok

/-- **The text of the verdict.** -/
def text (nl : Nat) (rows : List Row) : String := EncB.render nv (clauses nl rows)

def parseRows (s : String) : List Row :=
  (s.splitOn ";").filterMap fun l => match (l.splitOn " ").filterMap String.toNat? with
    | [k, a, b, d, e, q, j] => some ⟨k, a, b, d, e, q == 1, j⟩
    | _ => none

/-- four blocks and two reflected blocks -/
def l4m2 : String := text 4 (parseRows l4m2Data)
/-- three blocks and three reflected blocks -/
def l3m3 : String := text 3 (parseRows l3m3Data)

end Five
