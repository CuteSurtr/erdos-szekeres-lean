/-!
# The clauses: labels, variable numbers, literals, text

Plain computable definitions over core Lean, no imports. They follow the encoder `c3cnf.py`
(`archive/es7-2026-10-19/results/C3a/c3cnf.py` of the public repository,
SHA-256 `cf73093932ef3914c33e7e909e6cf4f97f6b0b0ac30997d2050afa9508e53b3a`) and the clause generator of
21 October 2026.

* Points are the labels `0, …, 3m-1`; the symmetry acts on labels by `R i = (i - m) mod 3m`. The orbit of the
  label `x` is `x mod m`; the label of the `j`-th point of orbit `b` is `(b - j m) mod 3m`.
* One variable per `R`-orbit of three-element sets of labels: "the orientation of the lexicographically first
  member of the orbit, read in ascending order, is counterclockwise". The variables of these `T` literals are
  numbered consecutively, in the lexicographic order of the first members, after the variables of the other
  blocks of the encoder (`tBase m` of them).
* The literal of an ordered triple is the variable of its orbit, negated if the permutation that sorts the
  rotated copy is odd.
-/

namespace OrbitNAE

/-- The triples `a < b < c < n` in lexicographic order (`itertools.combinations(range(n), 3)`). -/
def triples (n : Nat) : List (Nat × Nat × Nat) :=
  (List.range n).flatMap fun a =>
    (List.range' (a + 1) (n - (a + 1))).flatMap fun b =>
      (List.range' (b + 1) (n - (b + 1))).map fun c => (a, b, c)

/-- The symmetry on labels, `R i = (i - m) mod 3m` for `i < 3m`. -/
def rot (m i : Nat) : Nat := if i < m then i + 2 * m else i - m

/-- The ascending rearrangement of three numbers; the flag says that the sorting permutation is odd
(`parity_sort` of the encoder). -/
def sort3 (x y z : Nat) : (Nat × Nat × Nat) × Bool :=
  if x < y then
    if y < z then ((x, y, z), false)
    else if x < z then ((x, z, y), true)
    else ((z, x, y), false)
  else
    if x < z then ((y, x, z), true)
    else if y < z then ((y, z, x), false)
    else ((z, y, x), true)

/-- A number that orders the triples of labels below `n` lexicographically. -/
def code (n : Nat) (t : Nat × Nat × Nat) : Nat := (t.1 * n + t.2.1) * n + t.2.2

/-- The triple with a given code. -/
def decode (n k : Nat) : Nat × Nat × Nat := (k / n / n, k / n % n, k % n)

/-- The three rotated copies of an ordered triple, sorted. -/
def copy0 (x y z : Nat) : (Nat × Nat × Nat) × Bool := sort3 x y z
def copy1 (m x y z : Nat) : (Nat × Nat × Nat) × Bool := sort3 (rot m x) (rot m y) (rot m z)
def copy2 (m x y z : Nat) : (Nat × Nat × Nat) × Bool :=
  sort3 (rot m (rot m x)) (rot m (rot m y)) (rot m (rot m z))

/-- No rotated copy of the ascending triple `t` comes before `t` in lexicographic order. -/
def isFirst (m : Nat) (t : Nat × Nat × Nat) : Bool :=
  Nat.ble (code (3 * m) t) (code (3 * m) (copy1 m t.1 t.2.1 t.2.2).1) &&
    Nat.ble (code (3 * m) t) (code (3 * m) (copy2 m t.1 t.2.1 t.2.2).1)

/-- The first members of the `R`-orbits of three-element sets of labels, in lexicographic order, as codes. -/
def firstCodes (m : Nat) : List Nat := ((triples (3 * m)).filter (isFirst m)).map (code (3 * m))

/-- The lexicographically earlier one of two sorted triples. -/
def earlier (n : Nat) (u v : (Nat × Nat × Nat) × Bool) : (Nat × Nat × Nat) × Bool :=
  if code n v.1 < code n u.1 then v else u

/-- The lexicographically first rotated copy of an ordered triple, sorted, with the parity of the sorting. -/
def firstCopy (m x y z : Nat) : (Nat × Nat × Nat) × Bool :=
  earlier (3 * m) (earlier (3 * m) (copy0 x y z) (copy1 m x y z)) (copy2 m x y z)

/-- The number of variables before the `T` block: one `C` variable per orbit, `m` variables `s`, and the
variables `inv` and `B` of the pairs of labels. -/
def tBase (m : Nat) : Nat := (firstCodes m).length + m + 3 * m * (3 * m - 1)

/-- The variable of the orbit whose first member has code `k`. -/
def tVar (m k : Nat) : Nat := tBase m + 1 + (firstCodes m).idxOf k

/-- The encoder's literal `ccw(x, y, z)`: "the labels `x, y, z` are in counterclockwise order". -/
def ccw (m x y z : Nat) : Int :=
  if (firstCopy m x y z).2 then -(tVar m (code (3 * m) (firstCopy m x y z).1) : Int)
  else (tVar m (code (3 * m) (firstCopy m x y z).1) : Int)

/-- The label `(b - j m) mod 3m` of the `j`-th point of the orbit `b < m`, `j = 0, 1, 2`. -/
def label (m b j : Nat) : Nat := (b + (3 - j) * m) % (3 * m)

/-- The three literals of the phase `s` of the orbits `a, b, c`:
the orientations of `(A 0, B j, C (s - j))`, `j = 0, 1, 2`. -/
def phase (m a b c s : Nat) : List Int :=
  [0, 1, 2].map fun j => ccw m a (label m b j) (label m c ((s + (3 - j)) % 3))

/-- The clause list: for orbits `a < b < c < m` and phases `s = 0, 1, 2` the two clauses
"not all three negative" and "not all three positive". -/
def clauses (m : Nat) : List (List Int) :=
  (triples m).flatMap fun t => [0, 1, 2].flatMap fun s =>
    [phase m t.1 t.2.1 t.2.2 s, (phase m t.1 t.2.1 t.2.2 s).map fun l => -l]

/-- An integer in decimal digits, with a minus sign if it is negative. -/
def litChars : Int → List Char
  | Int.ofNat n => Nat.toDigits 10 n
  | Int.negSucc n => '-' :: Nat.toDigits 10 (n + 1)

/-- One clause in DIMACS form: the literals, each followed by a space, then `0` and the end of the line. -/
def clauseChars (c : List Int) : List Char :=
  (c.flatMap fun l => litChars l ++ [' ']) ++ ['0', '\n']

/-- The clauses in DIMACS form, one per line, without a header line. -/
def dimacs (cs : List (List Int)) : String := String.mk (cs.flatMap clauseChars)

end OrbitNAE
