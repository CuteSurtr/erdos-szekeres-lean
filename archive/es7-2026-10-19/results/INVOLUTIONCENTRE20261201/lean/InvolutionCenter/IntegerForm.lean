import InvolutionCenter.General

/-!
# The theorem for integer-valued sign functions

The same theorem for functions with values in `{-1, 0, 1} ⊆ ℤ`.  The definitions `IsChirotope`,
`IsUniform` and `IsAcyclic` are restated, not imported, from a Lean file on a twelve-element
oriented matroid; the exchange axiom is the form (B2') of (B2), and the notion of acyclicity
implies that every four distinct elements have rank three.  (This file is not used in the proof
of the theorem.)
-/

namespace InvolutionCenter

namespace IntegerForm

variable {E : Type*}

/-- The chirotope axioms in rank three: a sign for every ordered triple, not all zero, alternating
(the swap and the three-cycle generate all permutations), and the basis-exchange condition: a
nonzero product of two basis signs is equal to the product after exchanging `x₁` with at least one
of the `yᵢ`. -/
structure IsChirotope (χ : E → E → E → Int) : Prop where
  sign : ∀ a b c, χ a b c = -1 ∨ χ a b c = 0 ∨ χ a b c = 1
  nonzero : ∃ a b c, χ a b c ≠ 0
  swap : ∀ a b c, χ a c b = -χ a b c
  cycle : ∀ a b c, χ b c a = χ a b c
  exchange : ∀ x₁ x₂ x₃ y₁ y₂ y₃, χ x₁ x₂ x₃ * χ y₁ y₂ y₃ ≠ 0 →
    χ y₁ x₂ x₃ * χ x₁ y₂ y₃ = χ x₁ x₂ x₃ * χ y₁ y₂ y₃ ∨
    χ y₂ x₂ x₃ * χ y₁ x₁ y₃ = χ x₁ x₂ x₃ * χ y₁ y₂ y₃ ∨
    χ y₃ x₂ x₃ * χ y₁ y₂ x₁ = χ x₁ x₂ x₃ * χ y₁ y₂ y₃

/-- Every three distinct elements form a basis. -/
def IsUniform (χ : E → E → E → Int) : Prop :=
  ∀ a b c, a ≠ b → a ≠ c → b ≠ c → χ a b c ≠ 0

/-- Every circuit vector on four distinct elements has a positive and a negative entry. -/
def IsAcyclic (χ : E → E → E → Int) : Prop :=
  ∀ a b c d, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
    (0 < χ b c d ∨ 0 < -χ a c d ∨ 0 < χ a b d ∨ 0 < -χ a b c) ∧
      (χ b c d < 0 ∨ -χ a c d < 0 ∨ χ a b d < 0 ∨ -χ a b c < 0)

/-- The sign of an integer. -/
def ofInt (n : Int) : SignType := if 0 < n then 1 else if n < 0 then -1 else 0

/-- A sign as an integer. -/
def toInt : SignType → Int
  | .zero => 0
  | .neg => -1
  | .pos => 1

theorem toInt_ofInt {n : Int} (h : n = -1 ∨ n = 0 ∨ n = 1) : toInt (ofInt n) = n := by
  rcases h with rfl | rfl | rfl <;> rfl

theorem ofInt_toInt : ∀ x : SignType, ofInt (toInt x) = x := by
  intro x; rcases sign_cases x with rfl | rfl | rfl <;> rfl

theorem toInt_neg : ∀ x : SignType, toInt (-x) = -toInt x := by
  intro x; rcases sign_cases x with rfl | rfl | rfl <;> rfl

theorem toInt_mul : ∀ x y : SignType, toInt (x * y) = toInt x * toInt y := by
  intro x y
  rcases sign_cases x with rfl | rfl | rfl <;> rcases sign_cases y with rfl | rfl | rfl <;> rfl

theorem toInt_inj {x y : SignType} (h : toInt x = toInt y) : x = y := by
  rw [← ofInt_toInt x, h, ofInt_toInt]

theorem toInt_sign (x : SignType) : toInt x = -1 ∨ toInt x = 0 ∨ toInt x = 1 := by
  rcases sign_cases x with rfl | rfl | rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)
  · exact Or.inl rfl

theorem toInt_zero : toInt 0 = 0 := rfl

theorem toInt_eq_zero {x : SignType} : toInt x = 0 ↔ x = 0 :=
  ⟨fun h => toInt_inj (by rw [h]; rfl), fun h => by rw [h]; rfl⟩

private theorem x1 : ∀ p p₁ p₂ p₃ : SignType, (p ≠ 0 → p₁ = p ∨ p₂ = p ∨ p₃ = p) →
    0 ≤ p₁ → 0 ≤ p₂ → 0 ≤ p₃ → 0 ≤ p := by decide

/-- The chirotope with the signs of an integer-valued one. -/
def ofIsChirotope (χ : E → E → E → Int) (h : IsChirotope χ) : Chirotope3 E where
  χ a b c := ofInt (χ a b c)
  nonzero := by
    obtain ⟨a, b, c, habc⟩ := h.nonzero
    refine ⟨a, b, c, fun h0 => habc ?_⟩
    rw [← toInt_ofInt (h.sign a b c), h0]
    rfl
  swap12 a b c := by
    apply toInt_inj
    rw [toInt_neg, toInt_ofInt (h.sign _ _ _), toInt_ofInt (h.sign _ _ _), h.swap b c a,
      h.cycle a b c]
  swap23 a b c := by
    apply toInt_inj
    rw [toInt_neg, toInt_ofInt (h.sign _ _ _), toInt_ofInt (h.sign _ _ _), h.swap a b c]
  exchange x₁ x₂ x₃ y₁ y₂ y₃ := by
    refine x1 _ _ _ _ fun hne => ?_
    have conv : ∀ a b c a' b' c', toInt (ofInt (χ a b c) * ofInt (χ a' b' c')) =
        χ a b c * χ a' b' c' := fun a b c a' b' c' => by
      rw [toInt_mul, toInt_ofInt (h.sign _ _ _), toInt_ofInt (h.sign _ _ _)]
    have e := h.exchange x₁ x₂ x₃ y₁ y₂ y₃ (by
      rw [← conv]
      exact fun h0 => hne (toInt_eq_zero.mp h0))
    rw [← conv, ← conv, ← conv, ← conv] at e
    rcases e with e | e | e
    · exact Or.inl (toInt_inj e)
    · exact Or.inr (Or.inl (toInt_inj e))
    · exact Or.inr (Or.inr (toInt_inj e))

private theorem x2 : ∀ p p₁ p₂ p₃ : SignType, (0 ≤ p₁ → 0 ≤ p₂ → 0 ≤ p₃ → 0 ≤ p) →
    (0 ≤ -p₁ → 0 ≤ -p₂ → 0 ≤ -p₃ → 0 ≤ -p) → p ≠ 0 → p₁ = p ∨ p₂ = p ∨ p₃ = p := by decide

/-- The integer-valued signs of a chirotope. -/
theorem isChirotope_toInt (M : Chirotope3 E) : IsChirotope fun a b c => toInt (M.χ a b c) where
  sign a b c := toInt_sign _
  nonzero := by
    obtain ⟨a, b, c, habc⟩ := M.nonzero
    exact ⟨a, b, c, fun h0 => habc (toInt_eq_zero.mp h0)⟩
  swap a b c := by rw [M.swap23 a b c, toInt_neg]
  cycle a b c := by rw [M.cyc a b c]
  exchange x₁ x₂ x₃ y₁ y₂ y₃ hne := by
    rw [← toInt_mul, ← toInt_mul, ← toInt_mul, ← toInt_mul] at *
    have e1 := M.exchange x₁ x₂ x₃ y₁ y₂ y₃
    have e2 := M.exchange x₁ x₃ x₂ y₁ y₂ y₃
    rw [M.swap23 y₁ x₂ x₃, M.swap23 y₂ x₂ x₃, M.swap23 y₃ x₂ x₃, M.swap23 x₁ x₂ x₃, neg_mul,
      neg_mul, neg_mul, neg_mul] at e2
    rcases x2 _ _ _ _ e1 e2 (fun h0 => hne (toInt_eq_zero.mpr h0)) with e | e | e
    · exact Or.inl (by rw [e])
    · exact Or.inr (Or.inl (by rw [e]))
    · exact Or.inr (Or.inr (by rw [e]))

private theorem pos_iff (x : SignType) : 0 < toInt x ↔ x = 1 := by
  rcases sign_cases x with rfl | rfl | rfl <;> decide

private theorem neg_iff (x : SignType) : toInt x < 0 ↔ x = -1 := by
  rcases sign_cases x with rfl | rfl | rfl <;> decide

/-- For the signs of a chirotope in which four distinct elements always have a nonzero
dependence, the two notions of acyclicity agree. -/
theorem isAcyclic_iff (M : Chirotope3 E) : IsAcyclic (fun a b c => toInt (M.χ a b c)) ↔
    M.Acyclic ∧ ∀ a b c d, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      ¬ (M.χ b c d = 0 ∧ -M.χ a c d = 0 ∧ M.χ a b d = 0 ∧ -M.χ a b c = 0) := by
  constructor
  · intro h
    have key : ∀ a b c d, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
        (M.χ b c d = 1 ∨ -M.χ a c d = 1 ∨ M.χ a b d = 1 ∨ -M.χ a b c = 1) ∧
        (M.χ b c d = -1 ∨ -M.χ a c d = -1 ∨ M.χ a b d = -1 ∨ -M.χ a b c = -1) := by
      intro a b c d h1 h2 h3 h4 h5 h6
      have e := h a b c d h1 h2 h3 h4 h5 h6
      simp only [← toInt_neg, pos_iff, neg_iff] at e
      exact e
    refine ⟨Chirotope3.acyclic_of_bal4 fun a b c d h1 h2 h3 h4 h5 h6 =>
      Or.inr (key a b c d h1 h2 h3 h4 h5 h6), ?_⟩
    rintro a b c d h1 h2 h3 h4 h5 h6 ⟨z1, z2, z3, z4⟩
    have e := (key a b c d h1 h2 h3 h4 h5 h6).1
    rw [z1, z2, z3, z4] at e
    exact absurd e (by decide)
  · rintro ⟨ha, hn⟩ a b c d h1 h2 h3 h4 h5 h6
    have e := ha.bal4 a b c d
    simp only [← toInt_neg, pos_iff, neg_iff]
    rcases e with e | e
    · exact absurd e (hn a b c d h1 h2 h3 h4 h5 h6)
    · exact e

theorem ofIsChirotope_toInt {χ : E → E → E → Int} (h : IsChirotope χ) (a b c : E) :
    toInt ((ofIsChirotope χ h).χ a b c) = χ a b c := toInt_ofInt (h.sign a b c)

/-- `ψ` is an acyclic one-element extension of `χ` in which `h` fixes the new element and
preserves all signs. -/
def IsFixedExtension (χ : E → E → E → Int) (h : E → E)
    (ψ : Option E → Option E → Option E → Int) : Prop :=
  IsChirotope ψ ∧ IsAcyclic ψ ∧ (∀ a b c, ψ (some a) (some b) (some c) = χ a b c) ∧
    ∀ x y z, ψ (Option.map h x) (Option.map h y) (Option.map h z) = ψ x y z

/-- **Existence and uniqueness, uniform case, integer form.**  A uniform acyclic chirotope of rank
three with a nonidentity involution which preserves all signs has exactly one acyclic one-element
extension in which the involution fixes the new element and preserves all signs. -/
theorem exists_unique_fixed_extension {χ : E → E → E → Int} (hχ : IsChirotope χ)
    (hu : IsUniform χ) (ha : IsAcyclic χ) {h : E → E} (hinv : ∀ e, h (h e) = e)
    (hne : ∃ e, h e ≠ e) (hpres : ∀ a b c, χ (h a) (h b) (h c) = χ a b c) :
    ∃ ψ, IsFixedExtension χ h ψ ∧ (∀ ψ', IsFixedExtension χ h ψ' → ψ' = ψ) ∧
      ∀ p q, ψ (some p) (some q) none = χ p q (h p) := by
  let M : Chirotope3 E := ofIsChirotope χ hχ
  have hM : ∀ a b c, toInt (M.χ a b c) = χ a b c := ofIsChirotope_toInt hχ
  have hMz : ∀ a b c, M.χ a b c = 0 ↔ χ a b c = 0 := fun a b c => by
    rw [← hM a b c, toInt_eq_zero]
  have hMu : M.Uniform := fun a b c h1 h2 h3 h0 => hu a b c h1 h2 h3 ((hMz a b c).mp h0)
  have hMf : (fun a b c => toInt (M.χ a b c)) = χ := by
    funext a b c; exact hM a b c
  have hMa : M.Acyclic := by
    refine ((isAcyclic_iff M).mp ?_).1
    rw [hMf]; exact ha
  have hMp : M.Preserves h := fun a b c => toInt_inj (by rw [hM, hM, hpres])
  have H : HalfTurn M h := HalfTurn.of_uniform hMu hMa hinv hne hMp
  refine ⟨fun x y z => toInt (H.center.χ x y z), ⟨isChirotope_toInt _, ?_, ?_, ?_⟩, ?_, ?_⟩
  · refine (isAcyclic_iff H.center).mpr ⟨H.center_acyclic, ?_⟩
    rintro a b c d h1 h2 h3 h4 h5 h6 ⟨z1, z2, z3, z4⟩
    have n : ∀ {a b c : E}, some a ≠ some b → some a ≠ some c → some b ≠ some c →
        H.center.χ (some a) (some b) (some c) ≠ 0 := fun {a b c} h1 h2 h3 =>
      hMu a b c (fun e => h1 (congrArg some e)) (fun e => h2 (congrArg some e))
        (fun e => h3 (congrArg some e))
    have neg0 : ∀ x : SignType, -x = 0 → x = 0 := by decide
    rcases a with _ | a
    · rcases b with _ | b
      · exact h1 rfl
      rcases c with _ | c
      · exact h2 rfl
      rcases d with _ | d
      · exact h3 rfl
      exact n h4 h5 h6 z1
    · rcases b with _ | b
      · rcases c with _ | c
        · exact h4 rfl
        rcases d with _ | d
        · exact h5 rfl
        exact n h2 h3 h6 (neg0 _ z2)
      · rcases c with _ | c
        · rcases d with _ | d
          · exact h6 rfl
          exact n h1 h3 h5 z3
        · exact n h1 h2 h4 (neg0 _ z4)
  · intro a b c
    exact hM a b c
  · intro x y z
    exact congrArg toInt (H.center_fixed x y z)
  · rintro ψ' ⟨hψ, hψa, hψe, hψf⟩
    have hN : ∀ a b c, toInt ((ofIsChirotope ψ' hψ).χ a b c) = ψ' a b c := ofIsChirotope_toInt hψ
    have hNf : (fun a b c => toInt ((ofIsChirotope ψ' hψ).χ a b c)) = ψ' := by
      funext a b c; exact hN a b c
    have e : ofIsChirotope ψ' hψ = H.center := by
      refine H.eq_center_of_preserves ?_ ?_ ?_
      · intro a b c
        exact toInt_inj (by rw [hN, hψe, hM])
      · refine ((isAcyclic_iff _).mp ?_).1
        rw [hNf]; exact hψa
      · intro x y z
        exact toInt_inj (by rw [hN, hN, hψf])
    funext x y z
    rw [← hN, e]
  · intro p q
    exact hM p q (h p)

end IntegerForm

end InvolutionCenter
