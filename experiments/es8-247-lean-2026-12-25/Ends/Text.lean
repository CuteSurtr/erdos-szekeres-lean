import Five.Text

/-!
# Formulas for facts about the two ends of an edge

An *atom* is a condition on two points `v < y`: a cell `(r, j)` at one end (some edge that begins, or ends, there has a cap with `r` edges and a cup with `j`
edges on its side), or a bound on the label of the edge `v y` itself. A *fact* says: if all atoms of `pos` hold for `v < y`, then some atom of `neg` holds.
Names: 1 = `v`, 2 = `y`; the atom number `i` of `pos` has the names `3 + 10 i, …, 12 + 10 i`: the other end `w` of the edge of a cell, four points of the cap,
five points of the cup. Nothing is assumed about their places: two names may be the same point.
There are at most five atoms in `pos` (names below 61). A text is a list of rows, that is of instances of 22 clause schemas; the variables and the schemas 0 – 15 are those of `Five/Text.lean`.
-/

namespace Ends

open LockPts (mx)
open SixPts (t f)
open Five (L G H Row parseRows)

/-- `free`: the edge joins the end to some other point `w`; otherwise it is the edge `v y`. `y`: the end is `y`, not `v`. `out`: the edge begins at the end
(`w` is behind it). The edge has, on the side of `w`, a cap with `r` edges and a cup with `j` edges. -/
structure Atom where
  free : Bool
  y : Bool
  out : Bool
  r : Nat
  j : Nat

namespace Atom

/-- cell `(r, j)` in `I(v)`, `I(y)`, `O(v)`, `O(y)` -/
def iv (r j : Nat) : Atom := ⟨true, false, false, r, j⟩
def iy (r j : Nat) : Atom := ⟨true, true, false, r, j⟩
def ov (r j : Nat) : Atom := ⟨true, false, true, r, j⟩
def oy (r j : Nat) : Atom := ⟨true, true, true, r, j⟩
/-- the edge `v y` begins a cap with `r` edges and a cup with `j` edges -/
def first (r j : Nat) : Atom := ⟨false, false, true, r, j⟩
/-- the edge `v y` ends a cap with `r` edges and a cup with `j` edges -/
def last (r j : Nat) : Atom := ⟨false, true, false, r, j⟩

def len (a : Atom) (q : Bool) : Nat := if q then a.j else a.r
def fin (a : Atom) : Nat := if a.y then 2 else 1
/-- the name of the point number `m` of the chain of colour `q`, counted from the end -/
def nm (a : Atom) (i : Nat) (q : Bool) (m : Nat) : Nat :=
  if m = 0 then a.fin else if m = 1 then (if a.free then 3 + 10 * i else 3 - a.fin) else 2 + 10 * i + m + 4 * q.toNat
/-- three names in the order of the plane -/
def dir (a : Atom) (x y z : Nat) (q : Bool) : Int := if a.out then t q x y z else t q z y x
def ord (a : Atom) (s : Bool) (x y : Nat) : Int := if a.out then L s x y else L s y x
/-- the edge between the end `p` and `w` has a chain with `k` edges of colour `q` on the side of `w` -/
def has (a : Atom) (s q : Bool) (k p w : Nat) : Int := if a.out then H s q k p w else G s q k w p

end Atom

/-- if `a` is in front of `b` -/
def no (a b : Nat) : List Int := [L false a b]

def clause (pos neg : List Atom) : Row → List Int
  | ⟨k, a, b, d, e, q, j⟩ =>
    match k with
    | 0 => (match j with
        | 0 => [t q a b d, t (!q) a b e, t q a d e]
        | 1 => [t q a b d, t (!q) a b e, t q b d e]
        | 2 => [t q a b d, t (!q) a d e, t q b d e]
        | _ => [t q a b e, t (!q) a d e, t q b d e]) ++ no a b ++ no b d ++ no d e
    | 1 => no a b ++ no b d ++ [L true a d]
    | 2 => (match j with
        | 0 => [t q a d e, t (!q) b d e]
        | 1 => [t q d a e, t (!q) d b e]
        | _ => [t q d e a, t (!q) d e b]) ++ [L true a b, L true b a]
    | 3 => [t (!q) a b d, f true q 2 a b d] ++ no a b ++ no b d
    | 4 => [f false q j a b d, f true q j a 0 d]
    | 5 => [f false q j a b d, t (!q) b d e] ++ (if j < mx q then [f true q (j + 1) a d e] else []) ++ no d e
    | 6 => [f false false j a 0 b, f false true (8 - j) a 0 b]
    | 7 => [G false q j a b, H false q (mx q + 2 - j) a b]
    | 8 => [t (!q) a b d, G true q 2 b d] ++ no a b ++ no b d
    | 9 => [t (!q) a b d, H true q 2 a b] ++ no a b ++ no b d
    | 10 => [t (!q) a b d, G false q j a b] ++ (if j < mx q then [G true q (j + 1) b d] else []) ++ no b d
    | 11 => [t (!q) a b d, H false q j b d] ++ (if j < mx q then [H true q (j + 1) a b] else []) ++ no a b
    | 12 => [t (!q) a b d, G false q j a b, G true q j a d] ++ no a b ++ no b d
    | 13 => [t (!q) a b d, H false q j b d, H true q j a d] ++ no a b ++ no b d
    | 14 => [t q a b d, H false q j a d, H true q j b d] ++ no a b ++ no b d
    | 15 => [t q a b d, G false q j a d, G true q j a b] ++ no a b ++ no b d
    -- order
    | 16 => [L false a b, L false b a]
    | 17 => [L true 1 2]
    -- the atom number `a` of `pos` holds: order and colours of its chain of colour `q`, and its edge has this chain
    | 18 => (match pos[a]? with | some A => [A.ord true (A.nm a q j) (A.nm a q (j + 1))] | none => [])
    | 19 => (match pos[a]? with | some A => [A.dir (A.nm a q j) (A.nm a q (j + 1)) (A.nm a q (j + 2)) q] | none => [])
    | 20 => (match pos[a]? with | some A => [A.has true q (A.len q) (A.nm a q 0) (A.nm a q 1)] | none => [])
    -- the atom number `a` of `neg` does not hold, seen at the point `b`
    | 21 => (match neg[a]? with
        | some A => (if A.free then [A.ord false A.fin b] else []) ++ (if 1 < A.r then [A.has false false A.r A.fin b] else []) ++
            (if 1 < A.j then [A.has false true A.j A.fin b] else [])
        | none => [])
    | _ => []

/-- The side conditions of a row. -/
def good (pos neg : List Atom) : Row → Bool
  | ⟨k, a, b, d, e, q, j⟩ => decide (a < 61 ∧ b < 61 ∧ d < 61 ∧ e < 61) &&
    match k with
    | 0 | 1 | 2 | 8 | 9 | 16 | 17 => true
    | 3 => decide (b ≠ 0)
    | 4 | 5 => decide (b ≠ 0 ∧ d ≠ 0 ∧ 2 ≤ j ∧ j ≤ mx q)
    | 6 => decide (2 ≤ j ∧ j ≤ 5)
    | 7 | 10 | 11 | 12 | 13 | 14 | 15 => decide (2 ≤ j ∧ j ≤ mx q)
    | 18 => (match pos[a]? with | some A => decide (a < 5 ∧ j < A.len q ∧ A.len q ≤ mx q) | none => false)
    | 19 => (match pos[a]? with | some A => decide (a < 5 ∧ j + 1 < A.len q ∧ A.len q ≤ mx q) | none => false)
    | 20 => (match pos[a]? with | some A => decide (a < 5 ∧ 1 ≤ A.len q ∧ A.len q ≤ mx q) | none => false)
    | 21 => (match neg[a]? with | some A => decide (1 ≤ A.r ∧ A.r ≤ 5 ∧ 1 ≤ A.j ∧ A.j ≤ 6 ∧ (A.free = true ∨ A.y = !A.out ∧ b = 3 - A.fin)) | none => false)
    | _ => false

def clauses (pos neg : List Atom) (rows : List Row) : List (List Int) := ((rows.filter (good pos neg)).map (clause pos neg)).filter Five.ok

/-- **The text of the verdict** for the fact `pos → neg`. -/
def text (pos neg : List Atom) (rows : List Row) : String := EncB.render Five.nv (clauses pos neg rows)

end Ends
