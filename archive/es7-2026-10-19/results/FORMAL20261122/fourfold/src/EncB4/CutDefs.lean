import EncB.Satisfiable
import EncB.Compose

/-!
# Fourfold 32-point cuts for encoder B at (m, K, t) = (4, 7, 8): definitions and checkers (Std-only)

Encoder B's formula `encB 4 7 8` (base) is satisfiable; `EncB/…` gives a model of it from a real counterexample. The
base formula lacks most chirotope axioms, so its models need not be realizable. The extra clauses ("cuts") come from
two kinds of certificates, both of which refute *real* point configurations:

* `Cut.gp`: a three-term Grassmann–Plücker relation `[abc][ade] − [abd][ace] + [abe][acd] = 0` whose three products
  all have the same sign under the six orientation bits of the cut, which is impossible for real numbers;
* `Cut.bq`: a biquadratic final polynomial, i.e. rows of such relations in which one product has the unique minority
  sign, so it is strictly larger in absolute value than the others; positive integer weights make the exponents of
  all brackets cancel, and then the product of the strict inequalities says `0 > 0`.

Each cut has a list of signed ordered triples (`Cut.trips`); its clause (`Cut.clause`) is "not all of these
orientations have these signs", in the codes of `EncB` (variables of `encB`), where the literal of an ordered triple
is `olit`. Labels are `lab x = (x / 4, x % 4)` for the code `x = 4 i + k < 32` (`i` layer, `k` sector).

Nothing here is evaluated except by `decide +kernel` (`Cut.ok`, `EncB4.CutOk`) and by the printing executable.
-/

namespace EncB.Cut4

open EncB

/-- Label of the code `x = 4 i + k`. -/
def lab (x : Nat) : Pt := (x / 4, x % 4)

/-- Bit `i` of a word of six orientation signs. -/
def bit (s i : Nat) : Bool := Nat.testBit s i

/-! ## The six ordered triples of an anchored relation -/

/-- The six ordered triples of `[abc][ade] − [abd][ace] + [abe][acd]`, with their signs (bits 0..5 of `s`). -/
def trips (a b c d e s : Nat) : List (Nat × Nat × Nat × Bool) :=
  [(a, b, c, bit s 0), (a, d, e, bit s 1), (a, b, d, bit s 2), (a, c, e, bit s 3), (a, b, e, bit s 4),
   (a, c, d, bit s 5)]

/-- The codes are valid labels and pairwise distinct. -/
def codesOk (a b c d e : Nat) : Bool :=
  decide (a < 32) && decide (b < 32) && decide (c < 32) && decide (d < 32) && decide (e < 32) &&
  (a != b) && (a != c) && (a != d) && (a != e) && (b != c) && (b != d) && (b != e) && (c != d) && (c != e) &&
  (d != e)

/-- Signs of the three products: `T₀ = [abc][ade]`, `T₁ = −[abd][ace]`, `T₂ = [abe][acd]` (`true` = positive). -/
def termPos (s : Nat) : Nat → Bool
  | 0 => bit s 0 == bit s 1
  | 1 => bit s 2 != bit s 3
  | _ => bit s 4 == bit s 5

/-- The Grassmann–Plücker cut: all three products have one sign, so their sum cannot be zero. -/
def gpOk (a b c d e s : Nat) : Bool :=
  codesOk a b c d e && (termPos s 0 == termPos s 1) && (termPos s 1 == termPos s 2)

/-! ## Biquadratic rows -/

/-- A weighted row: the relation anchored at `a` with the other labels `b c d e` and the signs `s`, the index `mi` of
the minority product and `o` of another one (`|T_mi| > |T_o|`), with weight `w`. -/
structure Row where
  w : Nat
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  s : Nat
  mi : Nat
  o : Nat
  deriving DecidableEq, Repr

/-- The two ordered triples of the product `T_i` (`i = 0,1,2`). -/
def Row.trip (r : Row) : Nat → (Nat × Nat × Nat) × (Nat × Nat × Nat)
  | 0 => ((r.a, r.b, r.c), (r.a, r.d, r.e))
  | 1 => ((r.a, r.b, r.d), (r.a, r.c, r.e))
  | _ => ((r.a, r.b, r.e), (r.a, r.c, r.d))

/-- Index arithmetic is mod 3. -/
def Row.ok (r : Row) : Bool :=
  codesOk r.a r.b r.c r.d r.e && decide (0 < r.w) && decide (r.mi < 3) && decide (r.o < 3) && (r.mi != r.o) &&
  (termPos r.s r.mi != termPos r.s ((r.mi + 1) % 3)) && (termPos r.s r.mi != termPos r.s ((r.mi + 2) % 3))

/-! ## The bracket exponents -/

/-- The key of an unordered triple of codes: sorted, then a base-32 number. -/
def key3 (x y z : Nat) : Nat :=
  let enc (x y z : Nat) := (x * 32 + y) * 32 + z
  if x < y then
    if y < z then enc x y z else if x < z then enc x z y else enc z x y
  else
    if x < z then enc y x z else if y < z then enc y z x else enc z y x

def keyT (p : Nat × Nat × Nat) : Nat := key3 p.1 p.2.1 p.2.2

/-- Add `w` to the coefficient of `k` in an association list (first match). -/
def addC (k : Nat) (w : Int) : List (Nat × Int) → List (Nat × Int)
  | [] => [(k, w)]
  | (k', w') :: l => if k = k' then (k', w' + w) :: l else (k', w') :: addC k w l

/-- The four bracket-exponent contributions of a row: `+w` on the two triples of the minority product and `−w` on
the two triples of the other product. -/
def rowEntries (r : Row) : List (Nat × Int) :=
  [(keyT (r.trip r.mi).1, (r.w : Int)), (keyT (r.trip r.mi).2, (r.w : Int)),
   (keyT (r.trip r.o).1, -(r.w : Int)), (keyT (r.trip r.o).2, -(r.w : Int))]

/-- Combined coefficients. -/
def coeffs (es : List (Nat × Int)) : List (Nat × Int) := es.foldr (fun e acc => addC e.1 e.2 acc) []

/-- The biquadratic cut: every row is a valid minority row, and all bracket exponents cancel. -/
def bqOk (rows : List Row) : Bool :=
  (rows != []) && rows.all Row.ok && (coeffs (rows.flatMap rowEntries)).all (fun e => e.2 == 0)

/-! ## Cuts -/

inductive Cut where
  /-- Grassmann–Plücker relation, anchor `a`, signs `s` -/
  | gp (a b c d e s : Nat)
  /-- biquadratic final polynomial -/
  | bq (rows : List Row)

def Cut.ok : Cut → Bool
  | .gp a b c d e s => gpOk a b c d e s
  | .bq rows => bqOk rows

/-- The signed ordered triples whose signs a cut forbids (together). -/
def Cut.trips : Cut → List (Nat × Nat × Nat × Bool)
  | .gp a b c d e s => Cut4.trips a b c d e s
  | .bq rows => rows.flatMap fun r => Cut4.trips r.a r.b r.c r.d r.e r.s

/-! ## Clauses -/

/-- The code literal of `orientation (x, y, z) has sign s` negated: the literal that holds iff this sign is wrong. -/
def litOf (p : Nat × Nat × Nat × Bool) : Option Int :=
  (olit 4 (orbVarC 4 8) (lab p.1) (lab p.2.1) (lab p.2.2.1)).map fun l => if p.2.2.2 then -l else l

/-- Remove duplicates of a list of integers. -/
def dedupI : List Int → List Int
  | [] => []
  | x :: l => let r := dedupI l; if x ∈ r then r else x :: r

theorem mem_dedupI {x : Int} : ∀ {l : List Int}, x ∈ dedupI l ↔ x ∈ l
  | [] => Iff.rfl
  | y :: l => by
    have ih := mem_dedupI (x := x) (l := l)
    by_cases h : y ∈ dedupI l
    · simp only [dedupI, h, if_true, List.mem_cons, ih]
      constructor
      · intro hx
        exact Or.inr hx
      · rintro (rfl | hx)
        · exact (mem_dedupI (x := x) (l := l)).1 h
        · exact hx
    · simp only [dedupI, h, if_false, List.mem_cons, ih]

/-- "Not all of the listed orientations have the listed signs", as literal codes of `encB`. -/
def Cut.clause (C : Cut) : List Int := dedupI (C.trips.filterMap litOf)

end EncB.Cut4
