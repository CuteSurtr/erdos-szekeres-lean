import PolarAngles

namespace ErdosSzekeres.SixfoldEncoding

/-- Encoder B records the first two vertices of a chain. Each extension prepends a vertex. -/
def BackReach (a : Point) (Q : Set Point) : ℕ → Point → Point → Prop
  | 0, _, _ => False
  | 1, _, _ => False
  | 2, x, y => x ∈ Q ∧ y ∈ Q ∧ 0 < orient a x y
  | n + 3, x, y => ∃ z, BackReach a Q (n + 2) y z ∧ x ∈ Q ∧
      0 < orient a x y ∧ 0 < orient x y z

theorem backward_start {a x y : Point} {Q : Set Point}
    (hx : x ∈ Q) (hy : y ∈ Q) (turn : 0 < orient a x y) : BackReach a Q 2 x y :=
  ⟨hx, hy, turn⟩

theorem backward_extend {n : ℕ} {a x y z : Point} {Q : Set Point}
    (chain : BackReach a Q (n + 2) y z) (hx : x ∈ Q)
    (radial : 0 < orient a x y) (turn : 0 < orient x y z) : BackReach a Q (n + 3) x y :=
  ⟨z, chain, hx, radial, turn⟩

/-- Both encoders' descriptions of a seven-vertex chain give the same forward witness. -/
theorem forward_of_backward_seven {a p₀ p₁ : Point} {Q : Set Point}
    (chain : BackReach a Q 7 p₀ p₁) : ∃ p₅ p₆, Reach a Q 7 p₅ p₆ := by
  obtain ⟨p₂, h₆, m₀, r₀₁, t₀₁₂⟩ := chain
  obtain ⟨p₃, h₅, m₁, r₁₂, t₁₂₃⟩ := h₆
  obtain ⟨p₄, h₄, m₂, r₂₃, t₂₃₄⟩ := h₅
  obtain ⟨p₅, h₃, m₃, r₃₄, t₃₄₅⟩ := h₄
  obtain ⟨p₆, h₂, m₄, r₄₅, t₄₅₆⟩ := h₃
  obtain ⟨m₅, m₆, r₅₆⟩ := h₂
  have f₂ := reach_start m₀ m₁ r₀₁
  have f₃ := reach_extend (n := 0) f₂ m₂ r₁₂ t₀₁₂
  have f₄ := reach_extend (n := 1) f₃ m₃ r₂₃ t₁₂₃
  have f₅ := reach_extend (n := 2) f₄ m₄ r₃₄ t₂₃₄
  have f₆ := reach_extend (n := 3) f₅ m₅ r₄₅ t₃₄₅
  exact ⟨p₅, p₆, reach_extend (n := 4) f₆ m₆ r₅₆ t₄₅₆⟩

/-- The terminal three-literal clause of the backward recurrence follows from
the absence of a convex octagon on the given nested rings. -/
theorem backward_terminal_for_rings {o x y z : Point} {r θ : ℝ} {Q : Set Point} {S : Finset Point}
    (ha : polar o r θ ∈ S) (inside : Q ⊆ (S : Set Point))
    (apart : ∀ u ∈ Q, u ≠ polar o r θ) (hr : 0 < r)
    (rings : ∀ u ∈ Q, ∃ ρ φ, 0 ≤ ρ ∧ ρ ≤ r ∧ u = polar o ρ φ)
    (avoids : ¬ HasConvexNGon 8 S) (hx : x ∈ Q) :
    ¬ (BackReach (polar o r θ) Q 6 y z ∧ 0 < orient (polar o r θ) x y ∧ 0 < orient x y z) := by
  rintro ⟨chain, radial, turn⟩
  obtain ⟨p₅, p₆, forward⟩ := forward_of_backward_seven (backward_extend (n := 4) chain hx radial turn)
  obtain ⟨p₄, earlier, m₆, r₅₆, t₄₅₆⟩ := forward
  exact terminal_clause_for_rings ha inside apart hr rings avoids m₆ ⟨earlier, r₅₆, t₄₅₆⟩

end ErdosSzekeres.SixfoldEncoding
