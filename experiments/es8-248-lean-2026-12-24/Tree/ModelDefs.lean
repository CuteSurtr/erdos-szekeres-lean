import Tree.B5
import TwoCase.Bridge
import TwoCase.Frame
import ErdosSzekeres.Omission.BaekGeometry

/-!
# From `B5Cap` to a finite problem for the class (3,0,2)

`Model R K n` is what the CNF `G(3,0,2;m;R)` with norm = 0 describes: `n` names of words in the rows `R`, in order, with a
label type for every pair and a colour for every triple. `NoModel R K m` says that there is no model with `m` or more names.
The numbers of the label types are those of `gsq14.cpp`: 0 is Σ0, `1 + 3 (c-1) + (r-1)` is column `c`, row `r` of the block.
Letters: the block is {7,8,9,10}, `D` has two letters of {2,…,6}, and position `p` of the block is the letter `6 + p`.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.B5M

/-! ### The finite problem -/

/-- `kind`: 0 Low, 1 High0, 2 HighB, 3 top, 4 bottom; `idx` the index; `h` the heights in the three block columns. -/
structure Nm where
  kind : ℕ
  idx : ℕ
  rows : List (ℕ × ℕ)
  h : List ℕ
deriving DecidableEq

def names (R : List (ℕ × ℕ)) : List Nm :=
  R.flatMap (fun r => (List.range 4).map (fun t => ⟨0, t, [r], [r.2 - 2, r.1 - 1, 0]⟩) ++
    [⟨1, 0, [r], [3, r.2 - 1, r.1]⟩, ⟨2, 1, [r], [3, r.2 - 1, r.1]⟩, ⟨2, 2, [r], [3, r.2 - 1, r.1]⟩]) ++
  ([(1, 2, 3, 4), (2, 1, 3, 4), (3, 1, 2, 4), (4, 1, 2, 3)].map fun (x, i, j, k) =>
    (⟨3, x, R.filter fun r => decide (r = (i, j) ∨ r = (i, k) ∨ r = (j, k)), [k - 2, j - 1, i]⟩ : Nm)) ++
  ([1, 2, 3, 4].map fun x => (⟨4, x, R.filter fun r => decide (r.1 = x ∨ r.2 = x), [3, x - 1, 0]⟩ : Nm))

/-- label types allowed for `x` before `y` -/
def adm (l : ℕ) (x y : Nm) : Bool :=
  if l = 0 then
    (if y.kind = 0 then decide (1 ≤ y.idx) else decide (y.kind ≠ 4)) &&
    decide (x.kind = 0 ∨ x.kind = 4 ∨ x.kind = 2) &&
    decide (x.kind = 0 → y.kind = 0 → x.idx < y.idx) && decide (x.kind = 2 → y.kind = 2 → y.idx < x.idx)
  else decide (l ≤ 9 ∧ x.h.getD ((l - 1) / 3) 0 < 1 + (l - 1) % 3 ∧ 1 + (l - 1) % 3 ≤ y.h.getD ((l - 1) / 3) 0)

/-- labels `s`, `t` at the middle name `y` of a cap -/
def capOK (s : ℕ) (y : Nm) (t : ℕ) : Bool :=
  decide ((if s = 0 then 4 else 1 + (s - 1) / 3) < (if t = 0 then 4 else 1 + (t - 1) / 3) ∨ (s = 0 ∧ t = 0 ∧ y.kind = 2))

/-- labels `s`, `t` at the middle name `y` of a cup -/
def cupOK (s : ℕ) (y : Nm) (t : ℕ) : Bool :=
  decide ((if s = 0 then 0 else 1 + (s - 1) % 3) < (if t = 0 then 0 else 1 + (t - 1) % 3) ∨ (s = 0 ∧ t = 0 ∧ y.kind = 0))

/-- at most one colour change -/
def oneChange (a b c d : Bool) : Bool :=
  !((a != b && b != c) || (a != b && b != d) || (a != c && c != d) || (b != c && c != d))

/-- `g 0 < … < g i`, all consecutive triples have the colour `q` -/
def Chain {n : ℕ} (cap : Fin n → Fin n → Fin n → Bool) (q : Bool) (g : ℕ → Fin n) (i : ℕ) : Prop :=
  (∀ k < i, g k < g (k + 1)) ∧ ∀ k, k + 1 < i → cap (g k) (g (k + 1)) (g (k + 2)) = q

/-- does the name lie in one of the rows `Q`? -/
def Nm.inRows (x : Nm) (Q : List (ℕ × ℕ)) : Bool := x.rows.any fun r => Q.contains r

structure Model (R : List (ℕ × ℕ)) (K : List (List (ℕ × ℕ) × ℕ)) (n : ℕ) where
  nm : Fin n → Nm
  lab : Fin n → Fin n → ℕ
  cap : Fin n → Fin n → Fin n → Bool
  mem : ∀ v, nm v ∈ names R
  inj : Function.Injective nm
  label : ∀ u v, u < v → adm (lab u v) (nm u) (nm v) = true
  caps : ∀ u v z, u < v → v < z → cap u v z = true → capOK (lab u v) (nm v) (lab v z) = true
  cups : ∀ u v z, u < v → v < z → cap u v z = false → cupOK (lab u v) (nm v) (lab v z) = true
  four : ∀ a b c d, a < b → b < c → c < d → oneChange (cap a b c) (cap a b d) (cap a c d) (cap b c d) = true
  octagon : ∀ i j g h, 2 ≤ i → 2 ≤ j → 8 ≤ i + j → Chain cap true g i → Chain cap false h j → g 0 = h 0 → g i = h j → False
  count : ∀ q ∈ K, (Finset.univ.filter fun v => (nm v).inRows q.1 = true).card ≤ q.2

/-- **The named verdict**: no model has `m` or more names. -/
def NoModel (R : List (ℕ × ℕ)) (K : List (List (ℕ × ℕ) × ℕ)) (m : ℕ) : Prop := ∀ n, m ≤ n → IsEmpty (Model R K n)

def R4 : List (ℕ × ℕ) := [(1, 3), (1, 4), (2, 3), (2, 4)]
def R5 : List (ℕ × ℕ) := [(1, 3), (1, 4), (2, 3), (2, 4), (3, 4)]
def K4 : List (List (ℕ × ℕ) × ℕ) :=
  [([(1, 3)], 7), ([(1, 4)], 7), ([(2, 3)], 7), ([(2, 4)], 7), ([(1, 3), (1, 4)], 12), ([(1, 3), (2, 3)], 12),
    ([(1, 4), (2, 4)], 12), ([(2, 3), (2, 4)], 12)]
def K5 : List (List (ℕ × ℕ) × ℕ) :=
  K4 ++ [([(3, 4)], 7), ([(2, 4), (3, 4)], 12), ([(2, 3), (2, 4), (3, 4)], 16), ([(1, 4), (2, 4), (3, 4)], 16), (R4, 20)]

/-! ### Words and names -/

def Ds : List (List ℕ) := [[2, 3], [2, 4], [2, 5], [2, 6], [3, 4], [3, 5], [3, 6], [4, 5], [4, 6], [5, 6]]

/-- the letters of the word with name `x` -/
def lettersOf (D : List ℕ) (x : Nm) : List ℕ :=
  let free := (List.range' 1 6).filter fun l => !D.contains l
  let blk := match x.kind with
    | 3 => ([1, 2, 3, 4].filter (· ≠ x.idx)).map (6 + ·)
    | 4 => [6 + x.idx]
    | _ => x.rows.flatMap fun r => [6 + r.1, 6 + r.2]
  match x.kind with
  | 0 => free.getD x.idx 0 :: D ++ blk
  | 1 => 11 :: D ++ blk
  | 2 => 1 :: 11 :: D.eraseIdx (x.idx - 1) ++ blk
  | 3 => D ++ blk
  | _ => 1 :: 11 :: D ++ blk

/-- the word with name `x` as a list of heights -/
def wordOf (D : List ℕ) (x : Nm) : List ℕ :=
  (((List.range 11).map (11 - ·)).filter (lettersOf D x).contains).zipIdx.map fun p => p.1 + p.2 - 5

def inR (D : List ℕ) (R : List (ℕ × ℕ)) (w : List ℕ) : Bool := (names R).any fun x => decide (wordOf D x = w)

/-- the type of the cell in column `a` (from 0) and row `b` -/
def ty (p : ℕ × ℕ) : ℕ := if p.1 < 3 ∧ 4 ≤ p.2 then 1 + 3 * p.1 + (p.2 - 4) else 0

def cells : List (ℕ × ℕ) := (List.range 5).flatMap fun a => (List.range' 1 6).map (a, ·)

/-- is the cell in the ideal of the word? -/
def inI (w : List ℕ) (p : ℕ × ℕ) : Bool := Nat.ble p.2 (hgt w p.1)

/-- cells that lie in some, but not in all ideals -/
def live (D : List ℕ) (R : List (ℕ × ℕ)) : List (ℕ × ℕ) :=
  cells.filter fun p => (names R).any (fun x => inI (wordOf D x) p) && (names R).any fun x => !inI (wordOf D x) p

/-! ### Windows that give the caps of smaller row sets -/

/-- candidate windows: fixed letters `D` and one letter of the block; and one window of the transposed box -/
def specs (D : List ℕ) : List (Bool × List ℕ × ℕ × ℕ) :=
  ([7, 8, 9, 10].flatMap fun e => ([7, 8, 9, 10].flatMap fun a => [1, 2, 3].map fun k => (false, e :: D, a, k))) ++
  [(true, ((List.range' 2 6).filter fun l => !D.contains l).map (12 - ·), 2, 3)]

def specMem (s : Bool × List ℕ × ℕ × ℕ) (w : List ℕ) : Bool :=
  bif s.1 then inWin 11 s.2.1 s.2.2.1 s.2.2.2 (tr 6 w) else inWin 11 s.2.1 s.2.2.1 s.2.2.2 w

def specCap (s : Bool × List ℕ × ℕ × ℕ) : Option ℕ :=
  bif s.1 then leafCap 3 6 5 (.win s.2.1 s.2.2.1 s.2.2.2) else leafCap 3 5 6 (.win s.2.1 s.2.2.1 s.2.2.2)

/-! ### The finite tables, for one `D` -/

/-- A cell of the difference of two ideals has an allowed label type. -/
def LabelT (R : List (ℕ × ℕ)) (D : List ℕ) : Prop :=
  ∀ p ∈ live D R, ∀ x ∈ names R, inI (wordOf D x) p = false → ∀ y ∈ names R, inI (wordOf D y) p = true → adm (ty p) x y = true

/-- Growth of a coordinate gives the colour rules. -/
def ColourT (R : List (ℕ × ℕ)) (D : List ℕ) : Prop :=
  ∀ y ∈ names R, ∀ s ∈ live D R, inI (wordOf D y) s = true → ∀ t ∈ live D R, inI (wordOf D y) t = false →
    (s.1 < t.1 → capOK (ty s) y (ty t) = true) ∧ (s.2 < t.2 → cupOK (ty s) y (ty t) = true)

/-- Every smaller row set lies in a window with the stated cap. -/
def CapT (R : List (ℕ × ℕ)) (D : List ℕ) : Prop :=
  ∀ q ∈ K5.take 12, ∃ s ∈ specs D, specCap s = some q.2 ∧ ∀ x ∈ names R, x.inRows q.1 = true → specMem s (wordOf D x) = true

def SquareT (D : List ℕ) : Prop := ∀ x ∈ names R5, x.inRows R4 = true → inR D R4 (wordOf D x) = true

/-- Every word of the five rows has a name. -/
def LetterT (D : List ℕ) : Prop :=
  ∀ C ∈ [[7, 9], [7, 10], [8, 9], [8, 10], [9, 10]],
    (∀ l ∈ Finset.Icc 1 11, l ∉ D.toFinset ∪ C.toFinset →
      ∃ x ∈ names R5, (lettersOf D x).toFinset = insert l (D.toFinset ∪ C.toFinset)) ∧
    ∀ l ∈ D.toFinset ∪ C.toFinset, ∃ x ∈ names R5,
      (lettersOf D x).toFinset = (insert 1 (insert 11 (D.toFinset ∪ C.toFinset))).erase l

/-- `wordOf` gives the heights of the word with the letters `lettersOf`. -/
def WordT (D : List ℕ) : Prop :=
  ∀ x ∈ names R5, (wordOf D x).length = 5 ∧ hgt (wordOf D x) 0 ≤ 6 ∧
    (∀ i < 4, hgt (wordOf D x) (i + 1) ≤ hgt (wordOf D x) i) ∧
    ∀ a < 5, ∀ b < 6, a + 1 ≤ above (lettersOf D x).toFinset (6 - a + b) ↔ b + 1 ≤ hgt (wordOf D x) a

theorem pairs_table : ∀ D ∈ (Finset.Icc 2 6).powersetCard 2, ∃ E ∈ Ds, E.toFinset = D := by decide +kernel

theorem rows_table : ∀ C ∈ ({{7, 9}, {7, 10}, {8, 9}, {8, 10}, {9, 10}} : Finset (Finset ℕ)),
    ∃ l ∈ [[7, 9], [7, 10], [8, 9], [8, 10], [9, 10]], l.toFinset = C := by decide +kernel

end TwoCase.B5M
