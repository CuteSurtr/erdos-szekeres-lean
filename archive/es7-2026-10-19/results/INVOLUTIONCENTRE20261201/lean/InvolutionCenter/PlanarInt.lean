import InvolutionCenter.IntegerForm

/-!
# Integer point configurations in the plane, and examples

A check of the definitions, not used in the proof of the theorem.  The orientation signs of a
planar configuration of points with integer coordinates (not all on a line) form an acyclic
chirotope in the sense of `Chirotope.lean`.  If the configuration is centrally symmetric, then the
extension of the theorem is the configuration together with its centre of symmetry.  Two small
examples show that the hypotheses of the theorem can be satisfied, and a third that it is false for
the identity.
-/

namespace InvolutionCenter

namespace PlanarInt

open IntegerForm

variable {E : Type*}

/-- Twice the signed area of the triangle `A B C`. -/
def area (A B C : Int × Int) : Int := (B.1 - A.1) * (C.2 - A.2) - (B.2 - A.2) * (C.1 - A.1)

theorem area_swap12 (A B C : Int × Int) : area B A C = -area A B C := by unfold area; grind

theorem area_swap23 (A B C : Int × Int) : area A C B = -area A B C := by unfold area; grind

theorem area_sum (A B C D : Int × Int) :
    area B C D + -area A C D + area A B D + -area A B C = 0 := by unfold area; grind

theorem area_exchange (x₁ x₂ x₃ y₁ y₂ y₃ : Int × Int) :
    area x₁ x₂ x₃ * area y₁ y₂ y₃ = area y₁ x₂ x₃ * area x₁ y₂ y₃ +
      area y₂ x₂ x₃ * area y₁ x₁ y₃ + area y₃ x₂ x₃ * area y₁ y₂ x₁ := by unfold area; grind

/-! ### Signs of integers -/

theorem ofInt_eq_one {n : Int} : ofInt n = 1 ↔ 0 < n := by
  unfold ofInt
  split
  · exact ⟨fun _ => by assumption, fun _ => rfl⟩
  · split
    · exact ⟨fun h => absurd h (by decide), fun h => by omega⟩
    · exact ⟨fun h => absurd h (by decide), fun h => by omega⟩

theorem ofInt_eq_neg_one {n : Int} : ofInt n = -1 ↔ n < 0 := by
  unfold ofInt
  split
  · exact ⟨fun h => absurd h (by decide), fun h => by omega⟩
  · split
    · exact ⟨fun _ => by assumption, fun _ => rfl⟩
    · exact ⟨fun h => absurd h (by decide), fun h => by omega⟩

theorem ofInt_eq_zero {n : Int} : ofInt n = 0 ↔ n = 0 := by
  unfold ofInt
  split
  · exact ⟨fun h => absurd h (by decide), fun h => by omega⟩
  · split
    · exact ⟨fun h => absurd h (by decide), fun h => by omega⟩
    · exact ⟨fun _ => by omega, fun _ => rfl⟩

theorem ofInt_nonneg {n : Int} : 0 ≤ ofInt n ↔ 0 ≤ n := by
  have k : ∀ x : SignType, 0 ≤ x ↔ ¬ x = -1 := by decide
  rw [k, ofInt_eq_neg_one]
  omega

theorem ofInt_neg (n : Int) : ofInt (-n) = -ofInt n := by
  rcases Int.lt_trichotomy n 0 with h | h | h
  · rw [ofInt_eq_neg_one.mpr h, ofInt_eq_one.mpr (by omega)]; decide
  · rw [h]; decide
  · rw [ofInt_eq_one.mpr h, ofInt_eq_neg_one.mpr (by omega)]

theorem ofInt_mul (m n : Int) : ofInt (m * n) = ofInt m * ofInt n := by
  rcases Int.lt_trichotomy m 0 with h | h | h
  · rcases Int.lt_trichotomy n 0 with k | k | k
    · rw [ofInt_eq_neg_one.mpr h, ofInt_eq_neg_one.mpr k,
        ofInt_eq_one.mpr (Int.mul_pos_of_neg_of_neg h k)]; decide
    · rw [k, Int.mul_zero, show ofInt 0 = 0 from rfl, mul_zero]
    · rw [ofInt_eq_neg_one.mpr h, ofInt_eq_one.mpr k,
        ofInt_eq_neg_one.mpr (Int.mul_neg_of_neg_of_pos h k)]; decide
  · rw [h, Int.zero_mul, show ofInt 0 = 0 from rfl, zero_mul]
  · rcases Int.lt_trichotomy n 0 with k | k | k
    · rw [ofInt_eq_one.mpr h, ofInt_eq_neg_one.mpr k,
        ofInt_eq_neg_one.mpr (Int.mul_neg_of_pos_of_neg h k)]; decide
    · rw [k, Int.mul_zero, show ofInt 0 = 0 from rfl, mul_zero]
    · rw [ofInt_eq_one.mpr h, ofInt_eq_one.mpr k, ofInt_eq_one.mpr (Int.mul_pos h k)]; decide

theorem bal4_ofInt {x y z w : Int} (h : x + y + z + w = 0) :
    Bal4 (ofInt x) (ofInt y) (ofInt z) (ofInt w) := by
  unfold Bal4
  simp only [ofInt_eq_one, ofInt_eq_neg_one, ofInt_eq_zero]
  omega

/-! ### The chirotope of a configuration -/

/-- The chirotope of a planar configuration of integer points, not all on a line. -/
def planar (P : E → Int × Int) (hP : ∃ a b c, area (P a) (P b) (P c) ≠ 0) : Chirotope3 E where
  χ a b c := ofInt (area (P a) (P b) (P c))
  nonzero := by
    obtain ⟨a, b, c, h⟩ := hP
    exact ⟨a, b, c, fun h0 => h (ofInt_eq_zero.mp h0)⟩
  swap12 a b c := by rw [area_swap12, ofInt_neg]
  swap23 a b c := by rw [area_swap23, ofInt_neg]
  exchange x₁ x₂ x₃ y₁ y₂ y₃ h1 h2 h3 := by
    rw [← ofInt_mul, ofInt_nonneg] at *
    rw [area_exchange]
    omega

theorem planar_acyclic (P : E → Int × Int) (hP : ∃ a b c, area (P a) (P b) (P c) ≠ 0) :
    (planar P hP).Acyclic := by
  refine Chirotope3.acyclic_of_bal4 fun a b c d _ _ _ _ _ _ => ?_
  show Bal4 (ofInt (area (P b) (P c) (P d))) (-ofInt (area (P a) (P c) (P d)))
    (ofInt (area (P a) (P b) (P d))) (-ofInt (area (P a) (P b) (P c)))
  rw [← ofInt_neg, ← ofInt_neg]
  exact bal4_ofInt (area_sum _ _ _ _)

/-- Distinct points, not all on a line, form a simple chirotope. -/
theorem planar_simple (P : E → Int × Int) (hP : ∃ a b c, area (P a) (P b) (P c) ≠ 0)
    (hinj : ∀ a b, P a = P b → a = b) : (planar P hP).Simple := by
  intro a b hab
  by_contra hcon
  have z : ∀ c, area (P a) (P b) (P c) = 0 := fun c => by
    by_contra hc
    exact hcon ⟨c, fun h0 => hc (ofInt_eq_zero.mp h0)⟩
  obtain ⟨x, y, w, hxyw⟩ := hP
  apply hxyw
  have hne : ¬ ((P b).1 - (P a).1 = 0 ∧ (P b).2 - (P a).2 = 0) := by
    intro h0
    refine hab (hinj a b (Prod.ext ?_ ?_))
    · omega
    · omega
  have hx := z x
  have hy := z y
  have hw := z w
  have k1 : ((P b).1 - (P a).1) * area (P x) (P y) (P w) = 0 := by
    unfold area at *
    grind
  have k2 : ((P b).2 - (P a).2) * area (P x) (P y) (P w) = 0 := by
    unfold area at *
    grind
  by_cases h1 : (P b).1 - (P a).1 = 0
  · by_cases h2 : (P b).2 - (P a).2 = 0
    · exact absurd ⟨h1, h2⟩ hne
    · exact (Int.mul_eq_zero.mp k2).resolve_left h2
  · exact (Int.mul_eq_zero.mp k1).resolve_left h1

/-- A map of the index set realized by the point reflection at `o` preserves the chirotope. -/
theorem planar_preserves (P : E → Int × Int) (hP : ∃ a b c, area (P a) (P b) (P c) ≠ 0)
    (o : Int × Int) (h : E → E)
    (hr : ∀ e, (P (h e)).1 = 2 * o.1 - (P e).1 ∧ (P (h e)).2 = 2 * o.2 - (P e).2) :
    (planar P hP).Preserves h := by
  intro a b c
  have e : area (P (h a)) (P (h b)) (P (h c)) = area (P a) (P b) (P c) := by
    unfold area
    rw [(hr a).1, (hr a).2, (hr b).1, (hr b).2, (hr c).1, (hr c).2]
    grind
  show ofInt (area (P (h a)) (P (h b)) (P (h c))) = ofInt (area (P a) (P b) (P c))
  rw [e]

/-- **The centre of symmetry.**  If the point reflection at `o` induces the map `h` of the index
set of a configuration of distinct points, and `h` is not the identity, then every acyclic
extension in which `h` fixes the new element is the configuration with the point `o` added. -/
theorem planar_center (P : E → Int × Int) (hP : ∃ a b c, area (P a) (P b) (P c) ≠ 0)
    (hinj : ∀ a b, P a = P b → a = b) (o : Int × Int) (h : E → E)
    (hr : ∀ e, (P (h e)).1 = 2 * o.1 - (P e).1 ∧ (P (h e)).2 = 2 * o.2 - (P e).2)
    (hne : ∃ e, h e ≠ e) {N : Chirotope3 (Option E)} (hN : N.Extends (planar P hP))
    (hac : N.Acyclic) (hfix : N.Preserves (Option.map h) ∨ N.Reverses (Option.map h))
    (x y z : Option E) :
    N.χ x y z = ofInt (area (x.elim o P) (y.elim o P) (z.elim o P)) := by
  have hP' : ∃ a b c : Option E, area (a.elim o P) (b.elim o P) (c.elim o P) ≠ 0 := by
    obtain ⟨a, b, c, habc⟩ := hP
    exact ⟨some a, some b, some c, habc⟩
  have H : SignInvolution (planar P hP) h :=
    { acyclic := planar_acyclic P hP
      inv := fun e => by
        apply hinj
        have h1 := hr (h e)
        have h2 := hr e
        exact Prod.ext (by omega) (by omega)
      pres := planar_preserves P hP o h hr }
  have K : (planar (fun e : Option E => e.elim o P) hP').Preserves (Option.map h) := by
    refine planar_preserves _ _ o _ fun e => ?_
    rcases e with _ | e
    · constructor
      · show o.1 = 2 * o.1 - o.1
        omega
      · show o.2 = 2 * o.2 - o.2
        omega
    · exact hr e
  obtain ⟨N₀, -, -, -, huniq⟩ := H.exists_extension (moves_of_simple (planar_simple P hP hinj) hne)
  have e1 := huniq N hN hac hfix
  have e2 := huniq (planar (fun e : Option E => e.elim o P) hP') (fun _ _ _ => rfl)
    (planar_acyclic _ _) (Or.inl K)
  rw [e1, ← e2]
  rfl

/-! ### Examples -/

/-- A square. -/
def square : Fin 4 → Int × Int
  | 0 => (1, 0)
  | 1 => (0, 1)
  | 2 => (-1, 0)
  | 3 => (0, -1)

/-- The half-turn of the square. -/
def squareTurn : Fin 4 → Fin 4
  | 0 => 2
  | 1 => 3
  | 2 => 0
  | 3 => 1

theorem square_spans : ∃ a b c, area (square a) (square b) (square c) ≠ 0 :=
  ⟨0, 1, 2, by decide⟩

/-- The hypotheses of the uniform theorem hold for the square and its half-turn. -/
theorem square_hypotheses : (planar square square_spans).Uniform ∧
    (planar square square_spans).Acyclic ∧ (∀ e, squareTurn (squareTurn e) = e) ∧
    (∃ e, squareTurn e ≠ e) ∧ (planar square square_spans).Preserves squareTurn := by
  refine ⟨?_, planar_acyclic _ _, by decide, ⟨0, by decide⟩, ?_⟩
  · unfold Chirotope3.Uniform
    decide
  · refine planar_preserves _ _ (0, 0) _ ?_
    decide

/-- Six points, four of them on one line through the centre. -/
def cross : Fin 6 → Int × Int
  | 0 => (1, 0)
  | 1 => (2, 0)
  | 2 => (0, 1)
  | 3 => (-1, 0)
  | 4 => (-2, 0)
  | 5 => (0, -1)

/-- The half-turn of the six points. -/
def crossTurn : Fin 6 → Fin 6
  | 0 => 3
  | 1 => 4
  | 2 => 5
  | 3 => 0
  | 4 => 1
  | 5 => 2

theorem cross_spans : ∃ a b c, area (cross a) (cross b) (cross c) ≠ 0 := ⟨0, 1, 2, by decide⟩

/-- The hypotheses of the simple theorem hold for six points which are not in general position. -/
theorem cross_hypotheses : (planar cross cross_spans).Simple ∧
    ¬ (planar cross cross_spans).Uniform ∧ (planar cross cross_spans).Acyclic ∧
    (∀ e, crossTurn (crossTurn e) = e) ∧ (∀ e, crossTurn e ≠ e) ∧
    (planar cross cross_spans).Preserves crossTurn := by
  refine ⟨planar_simple _ _ (by decide), ?_, planar_acyclic _ _, by decide, by decide, ?_⟩
  · intro hu
    exact hu 0 1 3 (by decide) (by decide) (by decide) (by decide)
  · refine planar_preserves _ _ (0, 0) _ ?_
    decide

/-- A triangle. -/
def triangle : Fin 3 → Int × Int
  | 0 => (0, 0)
  | 1 => (1, 0)
  | 2 => (0, 1)

theorem triangle_spans : ∃ a b c, area (triangle a) (triangle b) (triangle c) ≠ 0 :=
  ⟨0, 1, 2, by decide⟩

/-- The theorem is false for the identity: the triangle has at least two acyclic extensions in
which the identity fixes the new element and preserves all signs. -/
theorem identity_not_unique : ∃ N N' : Chirotope3 (Option (Fin 3)), N ≠ N' ∧
    (N.Extends (planar triangle triangle_spans) ∧ N.Acyclic ∧ N.Preserves (Option.map id)) ∧
    (N'.Extends (planar triangle triangle_spans) ∧ N'.Acyclic ∧ N'.Preserves (Option.map id)) := by
  have fixed : ∀ z, ((planar triangle triangle_spans).parallelCopy z).Extends
      (planar triangle triangle_spans) ∧
      ((planar triangle triangle_spans).parallelCopy z).Acyclic ∧
      ((planar triangle triangle_spans).parallelCopy z).Preserves (Option.map id) := fun z =>
    ⟨Chirotope3.parallelCopy_extends _ z, Chirotope3.parallelCopy_acyclic (planar_acyclic _ _) z,
      Chirotope3.parallelCopy_preserves (planar_acyclic _ _) (fun _ _ _ => rfl)
        (fun x => Chirotope3.self12 _ z x)⟩
  refine ⟨_, _, fun e => ?_, fixed 0, fixed 2⟩
  have e' : (planar triangle triangle_spans).χ 0 1 0 = (planar triangle triangle_spans).χ 0 1 2 :=
    congrArg (fun N : Chirotope3 (Option (Fin 3)) => N.χ (some 0) (some 1) none) e
  exact absurd e' (by decide)

end PlanarInt

end InvolutionCenter
