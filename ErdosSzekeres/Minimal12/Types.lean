import ErdosSzekeres.Orientation
import Mathlib.Data.List.Perm.Basic
import Mathlib.Tactic.FinCases

/-! Labels `3 * i + t` run through four orbits of size three, as in
`docs/certificates/minimal12/c3-cut.json`. A bracket uses an ordered triple. -/

namespace ErdosSzekeres.Minimal12

abbrev Vertex := Fin 12
abbrev Factor := Fin 84
abbrev FactorPair := Factor × Factor

structure Triple where
  a : Vertex
  b : Vertex
  c : Vertex
  deriving DecidableEq, Inhabited, Repr

def Triple.map (f : Vertex → Vertex) (t : Triple) : Triple := ⟨f t.a, f t.b, f t.c⟩
def Triple.cycle (t : Triple) : Triple := ⟨t.b, t.c, t.a⟩
def Triple.swap (t : Triple) : Triple := ⟨t.a, t.c, t.b⟩

def Triple.area {R : Type*} [CommRing R] (p : Vertex → Fin 2 → R) (t : Triple) : R :=
  orient (p t.a) (p t.b) (p t.c)

/-- The generator on labels changes only the phase within an orbit. -/
def turn (v : Vertex) : Vertex :=
  ⟨3 * (v.val / 3) + (v.val + 1) % 3, by have := v.isLt; omega⟩

def phase (t : Triple) (k : Nat) : Triple :=
  match k with
  | 0 => t
  | 1 => t.map turn
  | _ + 2 => (t.map turn).map turn

/-- The same sign multiplies all three *unsigned* products in the Plücker relation.
The middle product is the one larger in magnitude. -/
structure Comparison where
  a : Vertex
  b : Vertex
  c : Vertex
  d : Vertex
  e : Vertex
  large : FactorPair
  small : FactorPair
  other : FactorPair
  neg : Bool
  deriving Inhabited, Repr

structure InteriorWitness where
  p : Vertex
  a : Vertex
  b : Vertex
  c : Vertex
  deriving Inhabited, Repr, DecidableEq

end ErdosSzekeres.Minimal12
