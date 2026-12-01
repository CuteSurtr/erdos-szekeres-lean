import NestedOrbitsSharp

/-!
# Degenerate cases, corollaries and controls

* Degenerate cases of the definitions: the orbit of the centre, irreflexivity, and the fact that
  strict nesting only has to be checked for one point of the inner orbit.
* Corollaries: heptagons meet at least five orbits; the bound for any rotation of order three.
* Control: without nesting the hexagon theorem fails.
-/

namespace ErdosSzekeres.NestedOrbits

/-! ## 1. Degenerate cases -/

theorem orbit3_centre (o : Point) : orbit3 o o = {o} := by
  ext x
  rw [mem_orbit3, rot_centre, rot_centre, Finset.mem_singleton]
  tauto

/-- An orbit has three points exactly when it is not the centre. -/
theorem card_orbit3_eq_three_iff (o p : Point) : (orbit3 o p).card = 3 ↔ p ≠ o := by
  constructor
  · intro h hpo
    rw [hpo, orbit3_centre, Finset.card_singleton] at h
    omega
  · exact card_orbit3

/-- Nothing is strictly inside the orbit of the centre. -/
theorem not_nested_centre (o q : Point) : ¬ StrictlyNested o o q :=
  fun h => h.ne_centre rfl

/-- The centre itself is strictly inside every other orbit, so it is allowed as the innermost
orbit in the upper bounds (it then contributes a single point). -/
theorem centre_nested {o p : Point} (hp : p ≠ o) : StrictlyNested o p o := by
  have h3 := orient_edge_centre_pos (rot_ne_centre (rot_ne_centre hp))
  rw [rot_rot_rot] at h3
  exact strictlyNested_iff_orient.2
    ⟨orient_edge_centre_pos hp, orient_edge_centre_pos (rot_ne_centre hp), h3⟩

/-- No orbit is strictly inside itself. -/
theorem not_nested_self (o p : Point) : ¬ StrictlyNested o p p :=
  fun h => ne_left (h.orient_pos (self_mem_orbit3 o p)) rfl

/-- Strict nesting is not symmetric. -/
theorem StrictlyNested.asymm {o p q : Point} (h : StrictlyNested o p q) :
    ¬ StrictlyNested o q p :=
  fun h' => not_nested_self o p (h.trans h')

/-- It is enough that one point of the inner orbit is in the interior of the outer triangle. -/
theorem strictlyNested_iff_mem_interior {o p q : Point} :
    StrictlyNested o p q ↔ q ∈ interior (tri o p) := by
  constructor
  · intro h
    exact h (subset_convexHull ℝ _ (Finset.mem_coe.2 (self_mem_orbit3 o q)))
  · intro h
    have e1 : tri o (rot o p) = tri o p := by
      unfold tri
      rw [orbit3_rot]
    have e2 : tri o (rot o (rot o p)) = tri o p := by
      unfold tri
      rw [orbit3_rot, orbit3_rot]
    have h1 := orient_pos_of_mem_interior (p := rot o p) (by rw [e1]; exact h)
    have h2 := orient_pos_of_mem_interior (p := rot o (rot o p)) (by rw [e2]; exact h)
    rw [rot_rot_rot] at h2
    exact strictlyNested_iff_orient.2 ⟨orient_pos_of_mem_interior h, h1, h2⟩

/-- A strictly nested family of `h` orbits other than the centre has `3 h` different points. -/
theorem config_card' {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) (h0 : ∀ i, p i ≠ o) :
    (config o p).card = 3 * h := config_card hp h0

/-! ## 2. Corollaries -/

/-- `h` strictly nested threefold orbits contain no convex `(h+3)`-gon. -/
theorem no_convex_ngon {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) :
    ¬ HasConvexNGon (h + 3) (config o p) := by
  rintro ⟨T, hTS, hcard, hT⟩
  have := card_le_add_two hp hTS hT
  omega

/-- Four strictly nested threefold orbits contain no convex heptagon. -/
theorem no_convex_heptagon_four {o : Point} {p : Fin 4 → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) :
    ¬ HasConvexNGon 7 (config o p) := no_convex_ngon hp

/-- A convex heptagon on strictly nested threefold orbits meets at least five of them. -/
theorem heptagon_meets_five {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) {T : Finset Point}
    (hsub : T ⊆ config o p) (hT : ConvexPosition T) (h7 : T.card = 7) :
    5 ≤ (represented o p T).card := by
  have := card_le_represented_add_two hp hsub hT
  omega

/-- A convex heptagon that meets exactly five orbits has multiplicities `3, 1, 1, 1, 1` with the
full orbit innermost, or `2, 2, 1, 1, 1`. -/
theorem heptagon_on_five {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) {T : Finset Point}
    (hsub : T ⊆ config o p) (hT : ConvexPosition T) (h7 : T.card = 7)
    (h5 : (represented o p T).card = 5) :
    (∃ i, (T ∩ orbit3 o (p i)).card = 3 ∧ (∀ k, i < k → (T ∩ orbit3 o (p k)).card = 0) ∧
      ∀ k, k ≠ i → (T ∩ orbit3 o (p k)).card ≤ 1) ∨
    (∃ i j, i < j ∧ (T ∩ orbit3 o (p i)).card = 2 ∧ (T ∩ orbit3 o (p j)).card = 2 ∧
      ∀ k, k ≠ i → k ≠ j → (T ∩ orbit3 o (p k)).card ≤ 1) :=
  multiplicities_of_card_eq hp hsub hT (by omega)

/-- The bound `h + 2` for an arbitrary rotation of order three: `R` is the rotation by `θ` about
`o`, `R³` is the identity and `R` is not. -/
theorem card_le_add_two_of_order_three {h : ℕ} {o : Point} {θ : ℝ} {p : Fin h → Point}
    (h3 : ∀ x, rotAbout o θ (rotAbout o θ (rotAbout o θ x)) = x)
    (h1 : ∃ x, rotAbout o θ x ≠ x)
    (hp : ∀ i j, i < j → convexHull ℝ
        (({p j, rotAbout o θ (p j), rotAbout o θ (rotAbout o θ (p j))} : Finset Point) :
          Set Point) ⊆
      interior (convexHull ℝ
        (({p i, rotAbout o θ (p i), rotAbout o θ (rotAbout o θ (p i))} : Finset Point) :
          Set Point)))
    {T : Finset Point}
    (hsub : T ⊆ Finset.univ.biUnion
      (fun i => ({p i, rotAbout o θ (p i), rotAbout o θ (rotAbout o θ (p i))} : Finset Point)))
    (hT : ConvexPosition T) : T.card ≤ h + 2 := by
  refine card_le_add_two (o := o) (p := p) ?_ ?_ hT
  · intro i j hij
    have h2 := hp i j hij
    rw [orbit_of_order_three h3 h1, orbit_of_order_three h3 h1] at h2
    exact h2
  · intro x hx
    obtain ⟨i, hi, hxi⟩ := Finset.mem_biUnion.1 (hsub hx)
    rw [orbit_of_order_three h3 h1] at hxi
    exact Finset.mem_biUnion.2 ⟨i, hi, hxi⟩

/-! ## 3. Control: nesting is needed -/

/-- Points of the unit circle are in convex position. -/
theorem convexPosition_of_unit {S : Finset Point} (hS : ∀ p ∈ S, p 0 ^ 2 + p 1 ^ 2 = 1) :
    ConvexPosition S := by
  apply Suk.convexPosition_of_strict_supports
  intro p hp
  refine ⟨p + (![-(p 1), p 0] : Point), fun r hr hrp => ?_⟩
  rw [orient_dir, vec_zero, vec_one]
  have h1 := hS p hp
  have h2 := hS r hr
  have h3 := sq_pos_of_ne hrp
  linarith

/-- Two orbits on the unit circle form a convex hexagon.  So the hexagon theorem fails for three
orbits of one rotation that are not nested. -/
theorem control_not_nested (c : Point) :
    HasConvexNGon 6 (orbit3 0 (![1, 0] : Point) ∪ orbit3 0 (![-1, 0] : Point) ∪ orbit3 0 c) := by
  have hs := sqrt_three_mul_self
  have key : ∀ x : Point, x 0 ^ 2 + x 1 ^ 2 = 1 → ∀ y ∈ orbit3 0 x, y 0 ^ 2 + y 1 ^ 2 = 1 := by
    have step : ∀ x : Point, x 0 ^ 2 + x 1 ^ 2 = 1 → rot 0 x 0 ^ 2 + rot 0 x 1 ^ 2 = 1 := by
      intro x hx
      rw [rot0_zero, rot0_one]
      linear_combination hx + ((x 0 ^ 2 + x 1 ^ 2) / 4) * hs
    intro x hx y hy
    rcases mem_orbit3.1 hy with h | h | h
    · rw [h]; exact hx
    · rw [h]; exact step x hx
    · rw [h]; exact step _ (step x hx)
  have u1 : (![1, 0] : Point) 0 ^ 2 + (![1, 0] : Point) 1 ^ 2 = 1 := by
    rw [vec_zero, vec_one]; norm_num
  have u2 : (![-1, 0] : Point) 0 ^ 2 + (![-1, 0] : Point) 1 ^ 2 = 1 := by
    rw [vec_zero, vec_one]; norm_num
  have n1 : (![1, 0] : Point) ≠ 0 := by
    intro h
    have h0 := congrFun h 0
    rw [vec_zero, Pi.zero_apply] at h0
    exact one_ne_zero h0
  have n2 : (![-1, 0] : Point) ≠ 0 := by
    intro h
    have h0 := congrFun h 0
    rw [vec_zero, Pi.zero_apply] at h0
    norm_num at h0
  have x1 : ∀ y ∈ orbit3 0 (![1, 0] : Point), y 0 = 1 ∨ y 0 = -(1 / 2) := by
    intro y hy
    rcases mem_orbit3.1 hy with h | h | h
    · left; rw [h, vec_zero]
    · right; rw [h, rot0_zero, vec_zero, vec_one]; ring
    · right
      rw [h, rot0_zero, rot0_zero, rot0_one, vec_zero, vec_one]
      linear_combination (-(1 / 4)) * hs
  have x2 : ∀ y ∈ orbit3 0 (![-1, 0] : Point), y 0 = -1 ∨ y 0 = 1 / 2 := by
    intro y hy
    rcases mem_orbit3.1 hy with h | h | h
    · left; rw [h, vec_zero]
    · right; rw [h, rot0_zero, vec_zero, vec_one]; ring
    · right
      rw [h, rot0_zero, rot0_zero, rot0_one, vec_zero, vec_one]
      linear_combination (1 / 4) * hs
  have hdisj : Disjoint (orbit3 0 (![1, 0] : Point)) (orbit3 0 (![-1, 0] : Point)) := by
    rw [Finset.disjoint_left]
    intro y hy1 hy2
    rcases x1 y hy1 with h1 | h1 <;> rcases x2 y hy2 with h2 | h2 <;> rw [h1] at h2 <;>
      norm_num at h2
  refine ⟨orbit3 0 (![1, 0] : Point) ∪ orbit3 0 (![-1, 0] : Point),
    Finset.subset_union_left, ?_, ?_⟩
  · rw [Finset.card_union_of_disjoint hdisj, card_orbit3 n1, card_orbit3 n2]
  · apply convexPosition_of_unit
    intro y hy
    rcases Finset.mem_union.1 hy with h | h
    · exact key _ u1 y h
    · exact key _ u2 y h

/-- The same control as a negated statement: the conclusion of `no_convex_hexagon` fails for some
three orbits about the origin. -/
theorem control_false_without_nesting :
    ¬ ∀ a b c : Point, ¬ HasConvexNGon 6 (orbit3 0 a ∪ orbit3 0 b ∪ orbit3 0 c) :=
  fun h => h _ _ _ (control_not_nested 0)

/-- Control: six cannot be replaced by five in the hexagon theorem. -/
theorem control_pentagon :
    ∃ a b c : Point, StrictlyNested 0 a b ∧ StrictlyNested 0 b c ∧ c ≠ 0 ∧
      HasConvexNGon 5 (orbit3 0 a ∪ orbit3 0 b ∪ orbit3 0 c) := by
  obtain ⟨p, hp, hc, -, -, hg, -⟩ := sharp 3 (by norm_num)
  refine ⟨p 0, p 1, p 2, hp 0 1 (by decide), hp 1 2 (by decide),
    (card_orbit3_eq_three_iff 0 (p 2)).1 (hc 2), ?_⟩
  obtain ⟨T, hTS, hcard, hT⟩ := hg
  refine ⟨T, ?_, hcard, hT⟩
  intro x hx
  obtain ⟨i, -, hi⟩ := Finset.mem_biUnion.1 (hTS hx)
  rw [Finset.mem_union, Finset.mem_union]
  fin_cases i
  · exact Or.inl (Or.inl hi)
  · exact Or.inl (Or.inr hi)
  · exact Or.inr hi

end ErdosSzekeres.NestedOrbits
