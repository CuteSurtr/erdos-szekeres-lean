import Mid.Formula
import Tree.Model

/-!
# Middle windows of a box: words, membership test, finite tables

A window of the box `A × B` (`S = A + B` letters): `D` has `A - 3` letters of {2, …, S-1}, the block is {f, …, f+3}; its six rows are `D` and
two letters of the block. `clsOf S D f` is its class, `word A S D f x` the word (heights) with the name `x`, `inMid S D f` a membership test
that a certificate can evaluate. `Tab A B D f` collects the finite checks for one window; the kernel evaluates it.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets ES301Rows ES8H3 TwoCase

namespace Mid

open B5Text (Nm Rows R6 caps0)
open B5M (inI)

section
variable (S : ℕ) (D : List ℕ) (f : ℕ)

/-- free letters below and above the block -/
def lo : List ℕ := (List.range' 2 (f - 2)).filter fun l => !D.contains l
def hi : List ℕ := (List.range' (f + 4) (S - f - 4)).filter fun l => !D.contains l
/-- letters of `D` below and above the block -/
def dl : List ℕ := D.filter fun d => Nat.blt d f
def dh : List ℕ := D.filter fun d => Nat.blt (f + 3) d

def clsOf : Cls := ⟨(lo D f).length, (hi S D f).length, (dl D f).length, (dh D f).length⟩

/-- the letters of the word with name `x`; position `i` of the block is the letter `f - 1 + i` -/
def lettersOf (x : Nm) : List ℕ :=
  let row := x.rows.flatMap fun r => [f - 1 + r.1, f - 1 + r.2]
  match x.kind with
  | 0 => (1 :: lo D f).getD x.idx 0 :: D ++ row
  | 1 => S :: D ++ row
  | 2 => 1 :: S :: D.erase ((dl D f).getD (x.idx - 1) 0) ++ row
  | 3 => D ++ ([1, 2, 3, 4].filter (· ≠ x.idx)).map (f - 1 + ·)
  | 4 => 1 :: S :: D ++ [f - 1 + x.idx]
  | 5 => (hi S D f).getD x.idx 0 :: D ++ row
  | _ => 1 :: S :: D.erase ((dh D f).getD 0 0) ++ row

/-- the word with name `x` as a list of `A` heights -/
def word (A : ℕ) (x : Nm) : List ℕ :=
  (((List.range S).map (S - ·)).filter (lettersOf S D f x).contains).zipIdx.map fun p => p.1 + p.2 - A

/-- Membership in the window: rows `D f + {f+1, f+2, f+3}`, `D (f+1) + {f+2, f+3}`, `D (f+2) + (f+3)`. -/
def inMid (w : List ℕ) : Bool :=
  inWin S (f :: D) (f + 1) 3 w || inWin S ((f + 1) :: D) (f + 2) 2 w || inWin S ((f + 2) :: D) (f + 3) 1 w

/-- the type of the cell in column `p.1` (from 0) and row `p.2` -/
def ty (p : ℕ × ℕ) : ℕ :=
  let ra := (dh D f).length
  let b := f - 2 - (dl D f).length
  bif Nat.ble ra p.1 && Nat.blt p.1 (ra + 3) && Nat.blt b p.2 && Nat.ble p.2 (b + 3) then 1 + 3 * (p.1 - ra) + (p.2 - b - 1)
  else bif Nat.ble p.1 ra then 10 else 0

/-- One-letter windows (`true`: of the transposed box) that contain the row sets of `caps0`, in this order. -/
def specs : List (Bool × List ℕ × ℕ × ℕ) :=
  let e (i j k : ℕ) := (false, (f - 1 + i) :: D, f - 1 + j, k)
  let g (i j : ℕ) := (true, ((f - 1 + i) :: lo D f ++ hi S D f).map (S + 1 - ·), S + 2 - f - j, 3)
  [e 1 2 1, e 1 3 1, e 1 4 1, e 2 3 1, e 2 4 1, e 3 4 1, e 1 2 2, e 1 3 2, e 3 1 2, e 4 1 2, e 2 3 2, e 4 2 2, e 1 2 3, g 4 3, g 1 4, e 4 1 3]

end

section
variable (A B : ℕ) (D : List ℕ) (f : ℕ)

def cells : List (ℕ × ℕ) := (List.range A).flatMap fun a => (List.range' 1 B).map (a, ·)

/-- names of the window with their words -/
def table : List (Nm × List ℕ) := (names (clsOf (A + B) D f) R6).map fun x => (x, word (A + B) D f A x)

/-- cells that lie in some, but not in all ideals -/
def liveOf (T : List (Nm × List ℕ)) : List (ℕ × ℕ) := (cells A B).filter fun p => T.any (fun x => inI x.2 p) && T.any fun x => !inI x.2 p

def specMem (s : Bool × List ℕ × ℕ × ℕ) (w : List ℕ) : Bool :=
  bif s.1 then inWin (B + A) s.2.1 s.2.2.1 s.2.2.2 (tr B w) else inWin (A + B) s.2.1 s.2.2.1 s.2.2.2 w

def specCap (s : Bool × List ℕ × ℕ × ℕ) : Option ℕ :=
  bif s.1 then leafCap 3 B A (.win s.2.1 s.2.2.1 s.2.2.2) else leafCap 3 A B (.win s.2.1 s.2.2.1 s.2.2.2)

/-- a cell of the difference of two ideals has an allowed label type -/
def labelB (T : List (Nm × List ℕ)) : Bool := (liveOf A B T).all fun p => T.all fun x => inI x.2 p || T.all fun y => !inI y.2 p ||
  adm (clsOf (A + B) D f) (ty D f p) x.1 y.1

/-- growth of a coordinate gives the colour rules -/
def colourB (T : List (Nm × List ℕ)) : Bool := T.all fun y => (liveOf A B T).all fun s => !inI y.2 s || (liveOf A B T).all fun t => inI y.2 t ||
  ((!Nat.blt s.1 t.1 || ok true (ty D f s) y.1 (ty D f t)) && (!Nat.blt s.2 t.2 || ok false (ty D f s) y.1 (ty D f t)))

/-- the built-in caps are caps of one-letter windows -/
def capB (T : List (Nm × List ℕ)) : Bool := caps0.length == (specs (A + B) D f).length && (caps0.zip (specs (A + B) D f)).all fun q =>
  specCap A B q.2 == some q.1.2 && T.all fun x => !x.1.inRows q.1.1 || specMem A B q.2 x.2

/-- the membership test finds named words only, and the test for the mirror window agrees with it -/
def memB (T : List (Nm × List ℕ)) : Bool := (words A B).all fun w => !inMid (A + B) D f w || T.any fun x => x.2 == w
def mirB : Bool := (words A B).all fun w => inMid (A + B) (D.map (A + B + 1 - ·)) (A + B - 2 - f) w == inMid (A + B) D f (rev B w)

/-- the finite tables of one window -/
structure Tab : Prop where
  label : labelB A B D f (table A B D f) = true
  colour : colourB A B D f (table A B D f) = true
  cap : capB A B D f (table A B D f) = true
  mem : memB A B D f (table A B D f) = true
  mir : mirB A B D f = true

end

/-- the windows of the root box whose class has at most one letter of `D` above the block, without the end windows; one of each mirror pair (not used) -/
def rootWin : List (List ℕ × ℕ) :=
  [([2, 3], 6), ([2, 4], 6), ([2, 5], 6), ([3, 4], 6), ([3, 5], 6), ([4, 5], 6), ([2, 3], 5), ([2, 4], 5), ([3, 4], 5), ([2, 3], 4),
    ([2, 7], 3), ([2, 8], 3), ([2, 9], 3), ([2, 10], 3), ([2, 8], 4), ([2, 9], 4), ([2, 10], 4), ([3, 8], 4), ([3, 9], 4), ([3, 10], 4)]

/-- the windows of the box 4 × 6 with the letter of `D` below the block (not used) -/
def faceWin : List (List ℕ × ℕ) :=
  [([2], 6), ([3], 6), ([4], 6), ([5], 6), ([2], 5), ([3], 5), ([4], 5), ([2], 4), ([3], 4), ([2], 3)]

end Mid
