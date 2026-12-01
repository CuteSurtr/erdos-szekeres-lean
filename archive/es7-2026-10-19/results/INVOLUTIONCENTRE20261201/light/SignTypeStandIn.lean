/-! Stand-in for Mathlib's `SignType`, for checking the main files without Mathlib.

The definitions of the type, of its operations and of its order are those of Mathlib's
`Mathlib/Data/Sign/Defs.lean`; the lemmas have the names of the general Mathlib lemmas that the
development uses. -/

inductive SignType
  | zero | neg | pos
  deriving DecidableEq

namespace SignType

instance : Zero SignType := ⟨zero⟩
instance : One SignType := ⟨pos⟩
instance : Neg SignType := ⟨fun s => match s with | neg => pos | zero => zero | pos => neg⟩
instance : Mul SignType := ⟨fun x y => match x with | neg => -y | zero => zero | pos => y⟩

protected inductive LE : SignType → SignType → Prop
  | of_neg (a) : SignType.LE neg a
  | zero : SignType.LE zero zero
  | of_pos (a) : SignType.LE a pos

instance : LE SignType := ⟨SignType.LE⟩

instance LE.decidableRel : DecidableRel (α := SignType) (· ≤ ·) := fun a b => by
  cases a <;> cases b <;> first | exact isTrue (by constructor) | exact isFalse (by rintro ⟨_⟩)

end SignType

instance SignType.decAll (p : SignType → Prop) [∀ x, Decidable (p x)] : Decidable (∀ x, p x) :=
  decidable_of_iff (p .zero ∧ p .neg ∧ p .pos)
    ⟨fun h x => match x with | .zero => h.1 | .neg => h.2.1 | .pos => h.2.2,
      fun h => ⟨h _, h _, h _⟩⟩

@[simp] theorem mul_zero (a : SignType) : a * 0 = 0 := by revert a; decide
@[simp] theorem zero_mul (a : SignType) : 0 * a = 0 := by revert a; decide
@[simp] theorem mul_one (a : SignType) : a * 1 = a := by revert a; decide
@[simp] theorem one_mul (a : SignType) : 1 * a = a := by revert a; decide
@[simp] theorem neg_zero : -(0 : SignType) = 0 := by decide
@[simp] theorem neg_neg (a : SignType) : - -a = a := by revert a; decide
@[simp] theorem mul_neg (a b : SignType) : a * -b = -(a * b) := by revert a b; decide
@[simp] theorem neg_mul (a b : SignType) : -a * b = -(a * b) := by revert a b; decide
theorem mul_comm (a b : SignType) : a * b = b * a := by revert a b; decide
theorem mul_assoc (a b c : SignType) : a * b * c = a * (b * c) := by revert a b c; decide
theorem mul_left_comm (a b c : SignType) : a * (b * c) = b * (a * c) := by revert a b c; decide
theorem mul_ne_zero {a b : SignType} : a ≠ 0 → b ≠ 0 → a * b ≠ 0 := by revert a b; decide
theorem le_refl (a : SignType) : a ≤ a := by revert a; decide
instance : Std.Commutative (α := SignType) (· * ·) := ⟨mul_comm⟩
instance : Std.Associative (α := SignType) (· * ·) := ⟨mul_assoc⟩

macro "by_contra " h:ident : tactic =>
  `(tactic| (refine Classical.byContradiction ?_; intro $h:ident))
macro "Type*" : term => `(Type _)
