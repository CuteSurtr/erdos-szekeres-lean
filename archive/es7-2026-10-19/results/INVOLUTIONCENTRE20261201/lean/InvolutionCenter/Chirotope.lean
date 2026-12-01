import InvolutionCenter.Signs

/-!
# Chirotopes of rank three

The definitions used in the statement of the theorem, and the elementary consequences of the
chirotope axioms that its proof needs.  The ground set `E` is an arbitrary type, finite or not.
-/

namespace InvolutionCenter

variable {E : Type*}

/-- A chirotope of rank three on `E`: the usual axioms (B0), (B1), (B2) (Björner, Las Vergnas,
Sturmfels, White, Ziegler, *Oriented Matroids*, section 3.5), for `r = 3`.  The two swaps generate
all permutations of three arguments. -/
@[ext]
structure Chirotope3 (E : Type*) where
  /-- the sign of an ordered triple -/
  χ : E → E → E → SignType
  /-- (B0) -/
  nonzero : ∃ a b c, χ a b c ≠ 0
  /-- (B1), first swap -/
  swap12 : ∀ a b c, χ b a c = -χ a b c
  /-- (B1), second swap -/
  swap23 : ∀ a b c, χ a c b = -χ a b c
  /-- (B2) -/
  exchange : ∀ x₁ x₂ x₃ y₁ y₂ y₃,
    0 ≤ χ y₁ x₂ x₃ * χ x₁ y₂ y₃ → 0 ≤ χ y₂ x₂ x₃ * χ y₁ x₁ y₃ →
    0 ≤ χ y₃ x₂ x₃ * χ y₁ y₂ x₁ → 0 ≤ χ x₁ x₂ x₃ * χ y₁ y₂ y₃

namespace Chirotope3

/-- Every three distinct elements form a basis. -/
def Uniform (M : Chirotope3 E) : Prop :=
  ∀ a b c, a ≠ b → a ≠ c → b ≠ c → M.χ a b c ≠ 0

/-- Any two distinct elements are independent: no loops and no parallel elements. -/
def Simple (M : Chirotope3 E) : Prop :=
  ∀ a b, a ≠ b → ∃ c, M.χ a b c ≠ 0

open Classical in
/-- The sign vector of the linear dependence among `a, b, c, d`. -/
noncomputable def circuitVec (M : Chirotope3 E) (a b c d : E) : E → SignType := fun e =>
  if e = a then M.χ b c d else if e = b then -M.χ a c d else
    if e = c then M.χ a b d else if e = d then -M.χ a b c else 0

/-- The signed circuits: the nonzero sign vectors of the dependences among four distinct
elements.  (A circuit of rank three lies in four elements of rank three, unless there are only
three elements, and then there is no circuit.) -/
def IsCircuit (M : Chirotope3 E) (C : E → SignType) : Prop :=
  (∃ e, C e ≠ 0) ∧ ∃ a b c d, a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d ∧ C = M.circuitVec a b c d

/-- The signed cocircuits: the nonzero sign vectors `χ p q ·`.  Since `χ q p · = -χ p q ·`,
the family is closed under negation. -/
def IsCocircuit (M : Chirotope3 E) (X : E → SignType) : Prop :=
  (∃ e, X e ≠ 0) ∧ ∃ p q, X = M.χ p q

/-- An oriented matroid is acyclic when it has no positive circuit. -/
def Acyclic (M : Chirotope3 E) : Prop :=
  ∀ C, M.IsCircuit C → ¬ ∀ e, 0 ≤ C e

/-- The map `g` of the ground set preserves the chirotope.  A permutation with this property
is an orientation-preserving automorphism. -/
def Preserves (M : Chirotope3 E) (g : E → E) : Prop :=
  ∀ a b c, M.χ (g a) (g b) (g c) = M.χ a b c

/-- The map `g` of the ground set reverses the chirotope.  A permutation with this property
is an orientation-reversing automorphism. -/
def Reverses (M : Chirotope3 E) (g : E → E) : Prop :=
  ∀ a b c, M.χ (g a) (g b) (g c) = -M.χ a b c

/-- `N` is a one-element extension of `M`, of the same rank, by the new element `none`: the
restriction of `N` to the old elements is `M`. -/
def Extends (N : Chirotope3 (Option E)) (M : Chirotope3 E) : Prop :=
  ∀ a b c, N.χ (some a) (some b) (some c) = M.χ a b c

/-! ### Alternation -/

section basic

variable (M : Chirotope3 E)

theorem cyc (a b c : E) : M.χ b c a = M.χ a b c := by
  rw [M.swap23 b a c, M.swap12 a b c, neg_neg]

theorem cyc' (a b c : E) : M.χ c a b = M.χ a b c := by
  rw [← M.cyc c a b]

theorem swap13 (a b c : E) : M.χ c b a = -M.χ a b c := by
  rw [M.swap12 b c a, M.cyc a b c]

theorem self12 (a b : E) : M.χ a a b = 0 := eq_zero_of_eq_neg (M.swap12 a a b)

theorem self23 (a b : E) : M.χ a b b = 0 := eq_zero_of_eq_neg (M.swap23 a b b)

theorem self13 (a b : E) : M.χ a b a = 0 := by rw [M.swap23 a a b, M.self12, neg_zero]

/-! ### Circuits and cocircuits are orthogonal -/

private theorem lead_key : ∀ p q r t : SignType, (q ≤ 0 → r ≤ 0 → t ≤ 0 → 0 ≤ p) →
    (0 ≤ q → 0 ≤ r → 0 ≤ t → p ≤ 0) → p ≠ 0 → q = -p ∨ r = -p ∨ t = -p := by decide

private theorem bal4_key : ∀ p q r t : SignType, (p ≠ 0 → -q = -p ∨ r = -p ∨ -t = -p) →
    (q ≠ 0 → -p = -q ∨ -r = -q ∨ t = -q) → (r ≠ 0 → p = -r ∨ -q = -r ∨ -t = -r) →
    (t ≠ 0 → -p = -t ∨ q = -t ∨ -r = -t) → Bal4 p (-q) r (-t) := by
  intro p q r t
  rcases sign_cases p with rfl | rfl | rfl <;> rcases sign_cases q with rfl | rfl | rfl <;>
    rcases sign_cases r with rfl | rfl | rfl <;> rcases sign_cases t with rfl | rfl | rfl <;>
    decide

/-- Axiom (B2) as the orthogonality of the cocircuit `χ a b ·` and the dependence among
`w, x, y, z`. -/
theorem orth4 (a b w x y z : E) :
    Bal4 (M.χ a b w * M.χ x y z) (-(M.χ a b x * M.χ w y z)) (M.χ a b y * M.χ w x z)
      (-(M.χ a b z * M.χ w x y)) := by
  have k1 : ∀ t : SignType, -t ≤ 0 → 0 ≤ t := by decide
  have k2 : ∀ t : SignType, t ≤ 0 → 0 ≤ -t := by decide
  have k3 : ∀ t : SignType, 0 ≤ -t → t ≤ 0 := by decide
  have k4 : ∀ t : SignType, 0 ≤ t → -t ≤ 0 := by decide
  have lead1 : ∀ a b w x y z : E,
      -(M.χ a b x * M.χ w y z) ≤ 0 → M.χ a b y * M.χ w x z ≤ 0 →
      -(M.χ a b z * M.χ w x y) ≤ 0 → 0 ≤ M.χ a b w * M.χ x y z := by
    intro a b w x y z h1 h2 h3
    have e := M.exchange w a b x y z
    rw [M.cyc' a b x, M.cyc' a b y, M.cyc' a b z, M.cyc' a b w, M.swap12 w x z,
      M.cyc w x y, mul_neg] at e
    exact e (k1 _ h1) (k2 _ h2) (k1 _ h3)
  have lead2 : ∀ a b w x y z : E,
      0 ≤ -(M.χ a b x * M.χ w y z) → 0 ≤ M.χ a b y * M.χ w x z →
      0 ≤ -(M.χ a b z * M.χ w x y) → M.χ a b w * M.χ x y z ≤ 0 := by
    intro a b w x y z h1 h2 h3
    have e := lead1 b a w x y z
    rw [M.swap12 a b w, M.swap12 a b x, M.swap12 a b y, M.swap12 a b z, neg_mul, neg_mul,
      neg_mul, neg_mul, neg_neg, neg_neg] at e
    exact k3 _ (e (k3 _ h1) (k4 _ h2) (k3 _ h3))
  have lead : ∀ a b w x y z : E, M.χ a b w * M.χ x y z ≠ 0 →
      -(M.χ a b x * M.χ w y z) = -(M.χ a b w * M.χ x y z) ∨
      M.χ a b y * M.χ w x z = -(M.χ a b w * M.χ x y z) ∨
      -(M.χ a b z * M.χ w x y) = -(M.χ a b w * M.χ x y z) := fun a b w x y z =>
    lead_key _ _ _ _ (lead1 a b w x y z) (lead2 a b w x y z)
  have l1 := lead a b w x y z
  have l2 := lead a b x w y z
  have l3 := lead a b y w x z
  have l4 := lead a b z w x y
  rw [M.swap12 w x z, M.swap12 w x y, mul_neg, mul_neg, neg_neg] at l2
  rw [M.swap12 w y z, M.cyc' w x y, M.swap12 x y z, mul_neg, mul_neg, neg_neg] at l3
  rw [M.cyc' w y z, M.cyc' w x z, M.cyc' x y z] at l4
  exact bal4_key _ _ _ _ l1 l2 l3 l4

/-- The three-term relation at the pivot `p`. -/
theorem gp3 (p b c d e : E) :
    Bal3 (M.χ p b c * M.χ p d e) (-(M.χ p b d * M.χ p c e)) (M.χ p b e * M.χ p c d) := by
  have h := M.orth4 p b c d e p
  rw [M.cyc p d e, M.cyc p c e, M.cyc p c d, M.self13 p b, zero_mul, neg_zero] at h
  exact h.toBal3

/-- Three elements of a line through independent elements `a, b` are dependent. -/
theorem closure {a b x u v w : E} (hx : M.χ a b x ≠ 0) (hu : M.χ a b u = 0)
    (hv : M.χ a b v = 0) (hw : M.χ a b w = 0) : M.χ u v w = 0 := by
  have h := M.orth4 a b x u v w
  rw [hu, hv, hw, zero_mul, zero_mul, zero_mul, neg_zero] at h
  by_contra hne
  have key : ∀ t s : SignType, t ≠ 0 → s ≠ 0 → ¬ Bal4 (t * s) 0 0 0 := by decide
  exact key _ _ hx hne h

/-- Two elements parallel to a nonloop are dependent. -/
theorem parallel {a b x u v : E} (hx : M.χ a b x ≠ 0) (hu : ∀ y, M.χ a u y = 0)
    (hv : ∀ y, M.χ a v y = 0) (y : E) : M.χ u v y = 0 := by
  have h := M.orth4 v y u a b x
  rw [M.cyc a v y, hv y, M.swap12 a u x, hu x, M.swap12 a u b, hu b, neg_zero,
    zero_mul, mul_zero, mul_zero, neg_zero] at h
  by_contra hne
  have key : ∀ t s : SignType, t ≠ 0 → s ≠ 0 → ¬ Bal4 (t * s) 0 0 0 := by decide
  refine key _ _ ?_ hx h
  rwa [M.cyc u v y]

/-! ### Acyclicity by four-element dependences -/

theorem circuitVec_a (a b c d : E) : M.circuitVec a b c d a = M.χ b c d := by
  simp [circuitVec]

theorem circuitVec_b {a : E} (b c d : E) (hab : a ≠ b) :
    M.circuitVec a b c d b = -M.χ a c d := by
  simp [circuitVec, hab.symm]

theorem circuitVec_c {a : E} (b c d : E) (hac : a ≠ c) (hbc : b ≠ c) :
    M.circuitVec a b c d c = M.χ a b d := by
  simp [circuitVec, hac.symm, hbc.symm]

theorem circuitVec_d {a : E} (b c d : E) (had : a ≠ d) (hbd : b ≠ d) (hcd : c ≠ d) :
    M.circuitVec a b c d d = -M.χ a b c := by
  simp [circuitVec, had.symm, hbd.symm, hcd.symm]

theorem circuitVec_other {a b c d e : E} (ha : e ≠ a) (hb : e ≠ b) (hc : e ≠ c) (hd : e ≠ d) :
    M.circuitVec a b c d e = 0 := by
  simp [circuitVec, ha, hb, hc, hd]

set_option synthInstance.maxSize 1000 in
private theorem acyclic_key : ∀ p q r t : SignType,
    (0 ≤ p → 0 ≤ -q → 0 ≤ r → 0 ≤ -t → p = 0 ∧ -q = 0 ∧ r = 0 ∧ -t = 0) →
    (0 ≤ q → 0 ≤ -p → 0 ≤ -r → 0 ≤ t → q = 0 ∧ -p = 0 ∧ -r = 0 ∧ t = 0) →
    Bal4 p (-q) r (-t) := by
  intro p q r t
  rcases sign_cases p with rfl | rfl | rfl <;> rcases sign_cases q with rfl | rfl | rfl <;>
    rcases sign_cases r with rfl | rfl | rfl <;> rcases sign_cases t with rfl | rfl | rfl <;>
    decide

/-- The dependence among any four elements of an acyclic chirotope is zero or has both signs.
The elements need not be distinct. -/
theorem Acyclic.bal4 {M : Chirotope3 E} (hM : M.Acyclic) (a b c d : E) :
    Bal4 (M.χ b c d) (-M.χ a c d) (M.χ a b d) (-M.χ a b c) := by
  have two : ∀ t : SignType, Bal4 t (-t) 0 0 ∧ Bal4 t 0 (-t) 0 ∧ Bal4 t 0 0 (-t) ∧
      Bal4 0 (-t) t 0 ∧ Bal4 0 (-t) 0 t ∧ Bal4 0 0 t (-t) := by decide
  rcases Classical.em (a = b) with rfl | hab
  · rw [M.self12, M.self12, neg_zero]
    exact (two _).1
  rcases Classical.em (a = c) with rfl | hac
  · rw [M.self12, M.self13, neg_zero, M.swap12 a b d]
    have := (two (-M.χ a b d)).2.1
    rwa [neg_neg] at this
  rcases Classical.em (a = d) with rfl | had
  · rw [M.self13, M.self13, neg_zero, M.cyc a b c]
    exact (two _).2.2.1
  rcases Classical.em (b = c) with rfl | hbc
  · rw [M.self12, M.self23, neg_zero]
    exact (two _).2.2.2.1
  rcases Classical.em (b = d) with rfl | hbd
  · rw [M.self13, M.self23, M.swap23 a b c]
    have := (two (-M.χ a b c)).2.2.2.2.1
    simpa using this
  rcases Classical.em (c = d) with rfl | hcd
  · rw [M.self23, M.self23, neg_zero]
    exact (two _).2.2.2.2.2
  replace hab : a ≠ b := hab
  replace hac : a ≠ c := hac
  replace had : a ≠ d := had
  replace hbc : b ≠ c := hbc
  replace hbd : b ≠ d := hbd
  replace hcd : c ≠ d := hcd
  have pos : ∀ a b c d : E, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      0 ≤ M.χ b c d → 0 ≤ -M.χ a c d → 0 ≤ M.χ a b d → 0 ≤ -M.χ a b c →
      M.χ b c d = 0 ∧ -M.χ a c d = 0 ∧ M.χ a b d = 0 ∧ -M.χ a b c = 0 := by
    intro a b c d hab hac had hbc hbd hcd h1 h2 h3 h4
    by_contra hne
    refine hM (M.circuitVec a b c d) ⟨?_, a, b, c, d, hab, hac, had, hbc, hbd, hcd, rfl⟩ ?_
    · by_contra h0
      have h0' : ∀ e, M.circuitVec a b c d e = 0 := fun e => by
        by_contra he
        exact h0 ⟨e, he⟩
      apply hne
      refine ⟨?_, ?_, ?_, ?_⟩
      · rw [← M.circuitVec_a a b c d]; exact h0' a
      · rw [← M.circuitVec_b b c d hab]; exact h0' b
      · rw [← M.circuitVec_c b c d hac hbc]; exact h0' c
      · rw [← M.circuitVec_d b c d had hbd hcd]; exact h0' d
    · intro e
      unfold circuitVec
      split
      · exact h1
      · split
        · exact h2
        · split
          · exact h3
          · split
            · exact h4
            · exact le_refl _
  have p1 := pos a b c d hab hac had hbc hbd hcd
  have p2 := pos b a c d hab.symm hbc hbd hac had hcd
  rw [M.swap12 a b d, M.swap12 a b c, neg_neg] at p2
  exact acyclic_key _ _ _ _ p1 p2

/-- For acyclicity it suffices to look at four distinct elements. -/
theorem acyclic_of_bal4 {M : Chirotope3 E}
    (h : ∀ a b c d, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      Bal4 (M.χ b c d) (-M.χ a c d) (M.χ a b d) (-M.χ a b c)) : M.Acyclic := by
  rintro C ⟨⟨e, he⟩, a, b, c, d, hab, hac, had, hbc, hbd, hcd, rfl⟩ hpos
  have ha := hpos a
  have hb := hpos b
  have hc := hpos c
  have hd := hpos d
  rw [M.circuitVec_a] at ha
  rw [M.circuitVec_b b c d hab] at hb
  rw [M.circuitVec_c b c d hac hbc] at hc
  rw [M.circuitVec_d b c d had hbd hcd] at hd
  have key : ∀ p q r t : SignType, Bal4 p q r t → 0 ≤ p → 0 ≤ q → 0 ≤ r → 0 ≤ t →
      p = 0 ∧ q = 0 ∧ r = 0 ∧ t = 0 := by decide
  obtain ⟨h1, h2, h3, h4⟩ := key _ _ _ _ (h a b c d hab hac had hbc hbd hcd) ha hb hc hd
  apply he
  unfold circuitVec
  split
  · exact h1
  · split
    · exact h2
    · split
      · exact h3
      · split
        · exact h4
        · rfl

/-- Acyclicity in terms of the dependences of four arbitrary elements. -/
theorem acyclic_iff_bal4 {M : Chirotope3 E} : M.Acyclic ↔
    ∀ a b c d, Bal4 (M.χ b c d) (-M.χ a c d) (M.χ a b d) (-M.χ a b c) :=
  ⟨fun h => h.bal4, fun h => acyclic_of_bal4 fun a b c d _ _ _ _ _ _ => h a b c d⟩

end basic

/-- Uniform chirotopes are simple. -/
theorem Uniform.simple {M : Chirotope3 E} (hM : M.Uniform) : M.Simple := by
  intro a b hab
  obtain ⟨x, y, z, hxyz⟩ := M.nonzero
  have hxy : x ≠ y := by rintro rfl; exact hxyz (M.self12 _ _)
  have hxz : x ≠ z := by rintro rfl; exact hxyz (M.self13 _ _)
  have hyz : y ≠ z := by rintro rfl; exact hxyz (M.self23 _ _)
  have : ∃ c, c ≠ a ∧ c ≠ b := by
    by_contra hcon'
    have hcon : ∀ c, c ≠ a → c = b := fun c hc => by
      by_contra hcb
      exact hcon' ⟨c, hc, hcb⟩
    have hx := hcon x
    have hy := hcon y
    have hz := hcon z
    by_cases h1 : x = a
    · have h2 : y = b := hy (fun h => hxy (h1.trans h.symm))
      have h3 : z = b := hz (fun h => hxz (h1.trans h.symm))
      exact hyz (h2.trans h3.symm)
    · have h2 : x = b := hx h1
      by_cases h3 : y = a
      · have h4 : z = b := hz (fun h => hyz (h3.trans h.symm))
        exact hxz (h2.trans h4.symm)
      · exact hxy (h2.trans (hy h3).symm)
  obtain ⟨c, hca, hcb⟩ := this
  exact ⟨c, hM a b c hab hca.symm hcb.symm⟩

end Chirotope3

end InvolutionCenter
