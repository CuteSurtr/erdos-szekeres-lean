import ErdosSzekeres.HalfTurn.NormalForm
import Mathlib.Tactic.DeriveFintype
import Mathlib.Util.AssertNoSorry

/-! Each orientation variable of the archived encoder has a representative ordered triple.
A checked table gives a sequence of elementary geometric identities from every nonzero
ordered triple to that representative, including its sign. -/

namespace ErdosSzekeres.HalfTurn.Encoding

inductive Element where
  | center
  | even (i : Fin 17)
  | odd (i : Fin 17)
  deriving DecidableEq, Fintype, Inhabited

namespace Element

def number : Element → Nat
  | .center => 34
  | .even i => 2 * i.val
  | .odd i => 2 * i.val + 1

def ofIndex (k : Fin 34) : Element :=
  let ij := (@finProdFinEquiv 17 2).symm k
  if ij.2 = 0 then .even ij.1 else .odd ij.1

def ofNat (n : Nat) : Element := if h : n < 34 then ofIndex ⟨n, h⟩ else .center

def opposite : Element → Element
  | .center => .center
  | .even i => .odd i
  | .odd i => .even i

def point (c : Point) (r : Fin 17 → Point) : Element → Point
  | .center => c
  | .even i => r i
  | .odd i => reflect c (r i)

theorem point_opposite (c r) (e : Element) : point c r e.opposite = reflect c (point c r e) := by
  cases e <;> simp [opposite, point]

theorem point_ofIndex (c r) (k : Fin 34) : point c r (ofIndex k) = labelledPoint c r k := by
  dsimp only [ofIndex, labelledPoint]
  split <;> rfl

end Element

structure Triple where
  a : Element
  b : Element
  d : Element
  deriving DecidableEq, Inhabited

namespace Triple

def number (t : Triple) := (t.a.number * 35 + t.b.number) * 35 + t.d.number

def ofNat (n : Nat) : Triple :=
  ⟨Element.ofNat (n / 1225), Element.ofNat (n / 35 % 35), Element.ofNat (n % 35)⟩

def area (c r) (t : Triple) :=
  orient (Element.point c r t.a) (Element.point c r t.b) (Element.point c r t.d)

/-- Repeated labels or the centre and two endpoints of a diameter. -/
def forcedZero (t : Triple) : Bool := decide
  (t.a = t.b ∨ t.a = t.d ∨ t.b = t.d ∨
   (t.a = .center ∧ t.d = t.b.opposite) ∨ (t.b = .center ∧ t.d = t.a.opposite) ∨
   (t.d = .center ∧ t.b = t.a.opposite))

private def centerStep (t : Triple) : Triple :=
  if t.a = .center then {t with a := t.b.opposite}
  else if t.a = t.b.opposite then {t with a := .center} else t

private theorem center_scale (c r) (t : Triple) :
    ∃ k : ℝ, 0 < k ∧ (centerStep t).area c r = k * t.area c r := by
  obtain ⟨a,b,d⟩ := t
  by_cases h : a = .center
  · subst a
    refine ⟨2, by norm_num, ?_⟩
    change orient (Element.point c r b.opposite) (Element.point c r b) (Element.point c r d) =
      2 * orient c (Element.point c r b) (Element.point c r d)
    rw [Element.point_opposite, orient_antipode_double]
  · by_cases e : a = b.opposite
    · subst a
      refine ⟨1/2, by norm_num, ?_⟩
      simp only [centerStep, h, if_false, if_true, area]
      rw [Element.point_opposite, orient_antipode_double]
      change orient c _ _ = 1 / 2 * (2 * orient c _ _)
      ring
    · exact ⟨1, by norm_num, by simp [centerStep, h, e]⟩

end Triple

namespace Certificate

inductive Move | idle | swapAB | swapBD | rotate | center

private def decode : Nat → Move
  | 1 => .swapAB
  | 2 => .swapBD
  | 3 => .rotate
  | 4 => .center
  | _ => .idle

structure Signed where
  triple : Triple
  negative : Bool
  deriving DecidableEq

private def Signed.value (c : Point) (r : Fin 17 → Point) (s : Signed) : ℝ :=
  if s.negative then -s.triple.area c r else s.triple.area c r

private def applyMove (m : Move) (s : Signed) : Signed :=
  let t := s.triple
  match m with
  | .idle => s
  | .swapAB => ⟨⟨t.b,t.a,t.d⟩,!s.negative⟩
  | .swapBD => ⟨⟨t.a,t.d,t.b⟩,!s.negative⟩
  | .rotate => ⟨⟨t.a.opposite,t.b.opposite,t.d.opposite⟩,s.negative⟩
  | .center => ⟨t.centerStep,s.negative⟩

private theorem scale_move (c r) (m : Move) (s : Signed) :
    ∃ k : ℝ, 0 < k ∧ (applyMove m s).value c r = k * s.value c r := by
  obtain ⟨t,sign⟩ := s
  cases m with
  | idle => exact ⟨1, by norm_num, by simp [applyMove]⟩
  | swapAB =>
    refine ⟨1, by norm_num, ?_⟩
    cases sign <;> simp [applyMove, Signed.value, Triple.area, orient] <;> ring
  | swapBD =>
    refine ⟨1, by norm_num, ?_⟩
    cases sign <;> simp [applyMove, Signed.value, Triple.area, orient] <;> ring
  | rotate =>
    refine ⟨1, by norm_num, ?_⟩
    cases sign <;> simp [applyMove, Signed.value, Triple.area, Element.point_opposite]
  | center =>
    obtain ⟨k, hk, h⟩ := Triple.center_scale c r t
    refine ⟨k, hk, ?_⟩
    cases sign <;> simp [applyMove, Signed.value, h]

private def walk : Nat → Nat → Signed → Signed
  | 0, _, s => s
  | n + 1, code, s => walk n (code / 5) (applyMove (decode (code % 5)) s)

private theorem scale_walk (c r) (n code : Nat) (s : Signed) :
    ∃ k : ℝ, 0 < k ∧ (walk n code s).value c r = k * s.value c r := by
  induction n generalizing code s with
  | zero => exact ⟨1, by norm_num, by simp [walk]⟩
  | succ n ih =>
    obtain ⟨u, hu, h⟩ := scale_move c r (decode (code % 5)) s
    obtain ⟨v, hv, g⟩ := ih (code / 5) (applyMove (decode (code % 5)) s)
    exact ⟨v * u, mul_pos hv hu, by rw [walk, g, h, mul_assoc]⟩

private def readNumbers (text : String) : Array Nat :=
  ((text.splitOn "\n").filterMap String.toNat?).toArray

private def paths := readNumbers (include_str "../../research/c2/geometry/paths.txt")
private def roots := readNumbers (include_str "../../research/c2/geometry/roots.txt")
private def entry (t : Triple) := paths[t.number]?.getD 0
-- The lower 13 bits store twice the variable number plus the sign bit. The
-- remaining digits are read in base five, with the first move in the units place.
private def variableNumber (t : Triple) := (entry t % 8192) / 2
private def negative (t : Triple) : Bool := entry t % 2 == 1
private def root (v : Nat) := Triple.ofNat (roots[v-1]?.getD 0)

private def valid (t : Triple) : Bool :=
  if t.forcedZero then entry t == 0 else
  decide (0 < variableNumber t ∧ variableNumber t ≤ 2856 ∧
    walk 12 (entry t / 8192) ⟨t,false⟩ = ⟨root (variableNumber t), negative t⟩)

private theorem all_valid : paths.size = 42875 ∧ roots.size = 2856 ∧
    ∀ a b d, valid ⟨a,b,d⟩ = true := by native_decide

/-- The actual signed one-based DIMACS number of an ordered triple, or zero for a forced zero. -/
def literal (t : Triple) : Int :=
  if negative t then -(variableNumber t : Int) else (variableNumber t : Int)

/-- Truth of a one-based signed DIMACS integer. -/
def Holds (assign : Nat → Bool) (z : Int) : Prop :=
  z ≠ 0 ∧ assign z.natAbs = decide (0 < z)

/-- Geometric assignment to the first 2,856 variables, with DIMACS numbering. -/
noncomputable def assignment (c : Point) (r : Fin 17 → Point) (v : Nat) : Bool := decide (0 < (root v).area c r)

theorem literal_zero {t : Triple} (h : t.forcedZero = true) : literal t = 0 := by
  obtain ⟨a,b,d⟩ := t
  have ok := all_valid.2.2 a b d
  simp [valid, h] at ok
  simp [literal, variableNumber, negative, ok]

/-- The checker proves the sign of every genuine triple by positive rescalings of its area. -/
theorem literal_correct (c r) (t : Triple) (live : t.forcedZero = false)
    (nonzero : t.area c r ≠ 0) : Holds (assignment c r) (literal t) ↔ 0 < t.area c r := by
  have ok := all_valid.2.2 t.a t.b t.d
  change valid t = true at ok
  simp only [valid, live, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at ok
  obtain ⟨pos, _, path⟩ := ok
  have ipos : (0 : Int) < variableNumber t := by exact_mod_cast pos
  obtain ⟨k, hk, eq⟩ := scale_walk c r 12 (entry t / 8192) ⟨t,false⟩
  rw [path] at eq
  cases sign : negative t with
  | false =>
    simp [Signed.value, sign] at eq
    simp [Holds, literal, sign, Nat.ne_of_gt pos, pos, assignment, eq, mul_pos_iff_of_pos_left hk]
  | true =>
    simp [Signed.value, sign] at eq
    have ry : (root (variableNumber t)).area c r ≠ 0 := by
      intro hy
      have he := mul_ne_zero hk.ne' nonzero
      exact he (by simpa [hy] using eq.symm)
    have iffneg : (root (variableNumber t)).area c r ≤ 0 ↔ 0 < t.area c r := by
      rw [le_iff_lt_or_eq, or_iff_left ry, ← neg_pos, eq, mul_pos_iff_of_pos_left hk]
    simpa [Holds, literal, sign, Nat.ne_of_gt pos, not_lt.mpr ipos.le, assignment] using iffneg

theorem literal_ne_zero {t : Triple} (live : t.forcedZero = false) : literal t ≠ 0 := by
  have ok := all_valid.2.2 t.a t.b t.d
  change valid t = true at ok
  simp only [valid, live, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at ok
  have pos : 0 < (variableNumber t : Int) := by exact_mod_cast ok.1
  unfold literal
  split <;> omega

end Certificate
end ErdosSzekeres.HalfTurn.Encoding

assert_no_sorry ErdosSzekeres.HalfTurn.Encoding.Certificate.literal_correct
#print axioms ErdosSzekeres.HalfTurn.Encoding.Certificate.literal_correct
