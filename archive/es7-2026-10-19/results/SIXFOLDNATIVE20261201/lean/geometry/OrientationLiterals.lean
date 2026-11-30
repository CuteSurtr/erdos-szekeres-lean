import OrbitTurns
import ErdosSzekeres.Orientation

namespace HistoricalSixfoldOrbits

open ErdosSzekeres ErdosSzekeres.SixfoldEncoding

abbrev Triple := Nat × Nat × Nat

private def parseTable (source : String) : Array Nat :=
  (source.splitOn " ").toArray.map String.toNat!

private def reps : Array Nat := parseTable (include_str "OrbitRepresentatives.txt")
private def labels : Array Nat := parseTable (include_str "RotationWitnesses.txt")

private def flatten (a b c : Nat) := (66 * a + b) * 66 + c
private def unpack (n : Nat) : Triple := (n / 4356, (n / 66) % 66, n % 66)
private def rep (v : Nat) := unpack (reps[v]?.getD 0)
private def label (a b c : Nat) := labels[flatten a b c]?.getD 0
private def var (code : Nat) := (code - 1) / 36
private def shift (code : Nat) := ((code - 1) / 6) % 6
private def order (code : Nat) := (code - 1) % 6

private def rotate (a n : Nat) := 6 * (a / 6) + (a % 6 + n) % 6
private def rotated (n : Nat) (t : Triple) : Triple :=
  (rotate t.1 n, rotate t.2.1 n, rotate t.2.2 n)

private def perm (i : Nat) (t : Triple) : Triple :=
  let (a,b,c) := t
  match i with
  | 0 => (a,b,c)
  | 1 => (b,c,a)
  | 2 => (c,a,b)
  | 3 => (a,c,b)
  | 4 => (c,b,a)
  | _ => (b,a,c)

private def valid (a b c : Fin 66) : Bool :=
  let code := label a b c
  if a ≠ b ∧ a ≠ c ∧ b ≠ c then
    decide (0 < code ∧ var code < 7634 ∧ perm (order code) (rotated (shift code) (rep (var code))) =
      (a.val, b.val, c.val))
  else code == 0

theorem layout_count : reps.size = 7634 ∧ labels.size = 66 ^ 3 := by native_decide

private theorem all_triples : ∀ a b c : Fin 66, valid a b c = true := by native_decide

/-- Every distinct ordered input triple has the asserted canonical variable, rotation and permutation. -/
theorem valid_witness (a b c : Fin 66) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let code := label a b c
    0 < code ∧ var code < 7634 ∧ perm (order code) (rotated (shift code) (rep (var code))) =
      (a.val, b.val, c.val) := by
  simpa [valid, ab, ac, bc] using all_triples a b c

noncomputable def point (o : Point) (r θ : Nat → ℝ) (a : Nat) : Point :=
  hexVertex o (r (a / 6)) (θ (a / 6)) ⟨a % 6, Nat.mod_lt _ (by decide)⟩

noncomputable def area (o : Point) (r θ : Nat → ℝ) (t : Triple) : ℝ :=
  orient (point o r θ t.1) (point o r θ t.2.1) (point o r θ t.2.2)

private theorem point_rotated (o : Point) (r θ : Nat → ℝ) (a n : Nat) :
    point o r θ (rotate a n) =
      hexVertex o (r (a / 6)) (θ (a / 6)) (advanceSector ⟨a % 6, Nat.mod_lt _ (by decide)⟩ n) := by
  have layer : rotate a n / 6 = a / 6 := by unfold rotate; omega
  unfold point
  rw [layer]
  apply congrArg (hexVertex o (r (a / 6)) (θ (a / 6)))
  apply Fin.ext
  rw [advance_sector_val]
  change (rotate a n) % 6 = (a % 6 + n) % 6
  unfold rotate
  omega

private theorem area_rotated (o : Point) (r θ : Nat → ℝ) (n : Nat) (t : Triple) :
    area o r θ (rotated n t) = area o r θ t := by
  obtain ⟨a,b,c⟩ := t
  simp only [rotated, area, point_rotated]
  exact turn_rotate_sectors o _ _ _ _ _ _ _ _ _ n

private theorem area_permuted (o : Point) (r θ : Nat → ℝ) (i : Nat) (hi : i < 6) (t : Triple) :
    area o r θ (perm i t) = if i < 3 then area o r θ t else -area o r θ t := by
  obtain ⟨a,b,c⟩ := t
  have signs := turn_permutations (point o r θ a) (point o r θ b) (point o r θ c)
  obtain ⟨s₁,s₂,s₃,s₄,s₅⟩ := signs
  interval_cases i <;> simp [perm, area, s₁, s₂, s₃, s₄, s₅]

/-- The determinant of each labeled triple agrees with the signed variable
used in the archived encoder for any eleven regular hexagons about one centre. -/
theorem signed_turn (o : Point) (r θ : Nat → ℝ) (a b c : Fin 66)
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let code := label a b c
    area o r θ (a.val, b.val, c.val) =
      if order code < 3 then area o r θ (rep (var code)) else -area o r θ (rep (var code)) := by
  let code := label a b c
  have matchTriple := (valid_witness a b c ab ac bc).2.2
  change perm (order code) (rotated (shift code) (rep (var code))) = _ at matchTriple
  change area o r θ (a.val,b.val,c.val) = _
  have within : order code < 6 := Nat.mod_lt _ (by decide)
  rw [← matchTriple, area_permuted o r θ (order code) within _, area_rotated]

/-- Positive and negative orientation literals both agree with the strict turn test
on triples in general position. Encoder B's one-based DIMACS variable is 46 + var. -/
theorem literal_truth (o : Point) (r θ : Nat → ℝ) (a b c : Fin 66)
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (nonzero : area o r θ (a.val,b.val,c.val) ≠ 0) :
    let code := label a b c
    (0 < area o r θ (a.val,b.val,c.val)) ↔
      (if order code < 3 then 0 < area o r θ (rep (var code)) else ¬ 0 < area o r θ (rep (var code))) := by
  have eq := signed_turn o r θ a b c ab ac bc
  dsimp only at eq ⊢
  split_ifs at eq ⊢ with positive
  · rw [eq]
  · constructor <;> intro h <;> by_contra! contra <;> apply nonzero <;> linarith

/-- The original one-based DIMACS variable and its sign in encoder B. -/
def dimacsVariable (a b c : Fin 66) := 46 + var (label a b c)
def literalPolarity (a b c : Fin 66) := decide (order (label a b c) < 3)

noncomputable def orbitAssignment (o : Point) (r θ : Nat → ℝ) (rest : Nat → Bool) (v : Nat) : Bool :=
  if 46 ≤ v ∧ v < 7680 then decide (0 < area o r θ (rep (v - 46))) else rest v

theorem dimacs_range (a b c : Fin 66) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    46 ≤ dimacsVariable a b c ∧ dimacsVariable a b c < 7680 := by
  have h := (valid_witness a b c ab ac bc).2.1
  unfold dimacsVariable
  omega

theorem other_variables (o : Point) (r θ : Nat → ℝ) (rest : Nat → Bool) (v : Nat)
    (outside : v < 46 ∨ 7680 ≤ v) : orbitAssignment o r θ rest v = rest v := by
  have out : ¬ (46 ≤ v ∧ v < 7680) := by omega
  simp [orbitAssignment, out]

/-- Reading the actual signed DIMACS variable from its geometric assignment
returns exactly the sign of the determinant of the ordered input triple. -/
theorem archived_literal_evaluates (o : Point) (r θ : Nat → ℝ) (rest : Nat → Bool)
    (a b c : Fin 66) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (nonzero : area o r θ (a.val,b.val,c.val) ≠ 0) :
    (orbitAssignment o r θ rest (dimacsVariable a b c) = literalPolarity a b c) ↔
      0 < area o r θ (a.val,b.val,c.val) := by
  let code := label a b c
  have range := dimacs_range a b c ab ac bc
  have sign := literal_truth o r θ a b c ab ac bc nonzero
  rw [orbitAssignment, if_pos range]
  change (decide (0 < area o r θ (rep ((46 + var code) - 46))) = decide (order code < 3)) ↔ _
  rw [show (46 + var code) - 46 = var code by omega]
  change (0 < area o r θ (a.val,b.val,c.val)) ↔
    (if order code < 3 then 0 < area o r θ (rep (var code)) else ¬ 0 < area o r θ (rep (var code))) at sign
  by_cases even : order code < 3 <;> simpa [even] using sign.symm

/-- One assignment interprets every orientation literal for a labeled configuration
of 66 distinct points in general position. -/
theorem all_literals_in_general_position (o : Point) (r θ : Nat → ℝ) (rest : Nat → Bool)
    {S : Finset Point} (gp : GeneralPosition S) (inside : ∀ a : Fin 66, point o r θ a.val ∈ S)
    (inj : Function.Injective (fun a : Fin 66 => point o r θ a.val))
    (a b c : Fin 66) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    (orbitAssignment o r θ rest (dimacsVariable a b c) = literalPolarity a b c) ↔
      0 < orient (point o r θ a.val) (point o r θ b.val) (point o r θ c.val) := by
  apply archived_literal_evaluates o r θ rest a b c ab ac bc
  exact (generalPosition_iff_orient_ne_zero S).mp gp _ (inside a) _ (inside b) _ (inside c)
    (inj.ne ab) (inj.ne ac) (inj.ne bc)

end HistoricalSixfoldOrbits
