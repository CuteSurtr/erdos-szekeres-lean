import Cluster8.Blow
import ErdosSzekeres.ConvexCycleCuts
import Mathlib.Data.Prod.Lex

/-!
# Convex polygons of the blow-up (the necessary condition (i) of Proposition C)

`W` is a cap of the cluster with slopes above `ct m (m - x)`, `Z` a cup with slopes below `ct m x`. With `W` at the vertex `0`, one point at each of the vertices `1, …, m - x - 1` and
`Z` at the vertex `m - x` one gets `|W| + |Z| + m - x - 1` points in convex position.
-/

namespace Cluster8

open ErdosSzekeres ErdosSzekeres.LowerBound CatalanSets

theorem rot3 (a b c : Point) : orient b c a = orient a b c := by simp only [orient]; ring
theorem swap12 (a b c : Point) : orient b a c = -orient a b c := by simp only [orient]; ring
theorem rev3 (a b c : Point) : orient c b a = -orient a b c := by simp only [orient]; ring

/-- Points in a linear order with positive triples contain a convex polygon. -/
theorem convex_of_order {α : Type*} [LinearOrder α] (E : Finset α) (π : α → Point) {S : Finset Point} (hS : ∀ e ∈ E, π e ∈ S)
    (hpos : ∀ a ∈ E, ∀ b ∈ E, ∀ c ∈ E, a < b → b < c → 0 < orient (π a) (π b) (π c)) {k : ℕ} (hk : 4 ≤ k) (hE : k ≤ E.card) : HasConvexNGon k S := by
  set q : Fin E.card → Point := fun i => π (E.orderEmbOfFin rfl i) with hq
  have hm : ∀ i, E.orderEmbOfFin rfl i ∈ E := fun i => E.orderEmbOfFin_mem rfl i
  have hp : ∀ i j l : Fin E.card, i < j → j < l → 0 < orient (q i) (q j) (q l) := fun i j l hij hjl =>
    hpos _ (hm i) _ (hm j) _ (hm l) ((E.orderEmbOfFin rfl).strictMono hij) ((E.orderEmbOfFin rfl).strictMono hjl)
  have hlt : ∀ i j : Fin E.card, i < j → q i ≠ q j := by
    intro i j hij he
    by_cases hj : j.val + 1 < E.card
    · have := hp i j ⟨j.val + 1, hj⟩ hij (Fin.lt_def.2 (by simp))
      rw [he] at this
      simp only [orient] at this
      linarith
    · by_cases hi : 0 < i.val
      · have := hp ⟨0, by omega⟩ i j (Fin.lt_def.2 (by simpa using hi)) hij
        rw [he] at this
        simp only [orient] at this
        linarith
      · have h1 : (⟨0, by omega⟩ : Fin E.card) = i := Fin.ext (by simp; omega)
        have := hp i ⟨1, by omega⟩ j (Fin.lt_def.2 (by simp; omega)) (Fin.lt_def.2 (by simp; omega))
        rw [he] at this
        simp only [orient] at this
        linarith
  have hinj : Function.Injective q := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact absurd he (hlt i j h)
    · exact h
    · exact absurd he.symm (hlt j i h)
  refine hasConvexNGon_of_positive_cycle hk q hinj (Fin.castLEEmb hE) (fun i => hS _ (hm _)) fun i j l hij hjl => ?_
  exact hp _ _ _ (by simpa using hij) (by simpa using hjl)

section

variable {m : ℕ} {C : Finset Point} {p : ℕ → Point → Point} (hm : 3 ≤ m) (hB : Blow m C p) (hx : DistinctX C)

include hB in
theorem tri' {j k l : ℕ} (hjk : j < k) (hkl : k < l) (hl : l < m) {c d e : Point} (hc : c ∈ C) (hd : d ∈ C) (he : e ∈ C) :
    0 < orient (p j c) (p k d) (p l e) := by
  have := hB.tri j (k - j) (l - j) (by omega) (by omega) (by omega) c hc d hd e he
  rwa [show j + (k - j) = k by omega, show j + (l - j) = l by omega] at this

include hm hB hx in
/-- **The polygon.** -/
theorem polygon {x : ℕ} (hx1 : 1 ≤ x) (hxm : x < m) {Z W : Finset Point} (hZ : Z ⊆ C) (hW : W ⊆ C) (hZc : IsChain 1 Z) (hWc : IsChain (-1) W)
    (hZs : SlopeLT (ct m x) Z) (hWs : SlopeGT (ct m (m - x)) W) (hZ1 : 1 ≤ Z.card) (hcard : x + 2 ≤ Z.card + W.card) {S : Finset Point}
    (hS : ∀ j < m, ∀ c ∈ C, p j c ∈ S) : HasConvexNGon (m + 1) S := by
  classical
  obtain ⟨w, hw, hor⟩ := hB.same
  obtain ⟨c₀, hc₀⟩ := Finset.card_pos.1 hZ1
  have hc₀C := hZ hc₀
  set s := m - x with hs
  -- the point with a given abscissa
  obtain ⟨g, hg⟩ : ∃ g : ℝ → Point, ∀ c ∈ C, g (c 0) = c := by
    refine ⟨fun t => if h : ∃ c ∈ C, c 0 = t then h.choose else 0, fun c hc => ?_⟩
    have h : ∃ d ∈ C, d 0 = c 0 := ⟨c, hc, rfl⟩
    simp only [dif_pos h]
    exact hx (Finset.mem_coe.2 h.choose_spec.1) (Finset.mem_coe.2 hc) h.choose_spec.2
  set π : ℕ ×ₗ ℝ → Point := fun e => if (ofLex e).1 = 0 then p 0 (g (-(ofLex e).2)) else if (ofLex e).1 = s then p s (g (ofLex e).2) else p (ofLex e).1 c₀ with hπ
  set E1 : Finset (ℕ ×ₗ ℝ) := W.image fun c => toLex (0, -(c 0)) with hE1
  set E2 : Finset (ℕ ×ₗ ℝ) := (Finset.Ico 1 s).image fun j => toLex (j, 0) with hE2
  set E3 : Finset (ℕ ×ₗ ℝ) := Z.image fun c => toLex (s, c 0) with hE3
  -- what an index means
  have kind : ∀ e ∈ E1 ∪ E2 ∪ E3, (∃ c ∈ W, e = toLex (0, -(c 0)) ∧ π e = p 0 c) ∨ (∃ j, 1 ≤ j ∧ j < s ∧ e = toLex (j, (0 : ℝ)) ∧ π e = p j c₀) ∨
      (∃ c ∈ Z, e = toLex (s, c 0) ∧ π e = p s c) := by
    intro e he
    rcases Finset.mem_union.1 he with he | he
    · rcases Finset.mem_union.1 he with he | he
      · obtain ⟨c, hc, rfl⟩ := Finset.mem_image.1 he
        refine Or.inl ⟨c, hc, rfl, ?_⟩
        simp only [hπ, ofLex_toLex, if_true, neg_neg]
        rw [hg c (hW hc)]
      · obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 he
        rw [Finset.mem_Ico] at hj
        refine Or.inr (Or.inl ⟨j, hj.1, hj.2, rfl, ?_⟩)
        simp only [hπ, ofLex_toLex]
        rw [if_neg (by omega), if_neg (by omega)]
    · obtain ⟨c, hc, rfl⟩ := Finset.mem_image.1 he
      refine Or.inr (Or.inr ⟨c, hc, rfl, ?_⟩)
      simp only [hπ, ofLex_toLex, if_true]
      rw [if_neg (by omega), hg c (hZ hc)]
  -- two points of the cap and a later vertex
  have hW2 : ∀ c ∈ W, ∀ c' ∈ W, c' 0 < c 0 → ∀ j, 1 ≤ j → j ≤ s → ∀ d ∈ C, 0 < orient (p 0 c) (p 0 c') (p j d) := by
    intro c hc c' hc' hlt j hj1 hj2 d hd
    have h1 := hWs c' hc' c hc hlt
    have h2 := mul_le_mul_of_nonneg_right (ct_le (by omega : 1 ≤ m) hj1 hj2 (by omega)) (sub_nonneg.2 hlt.le)
    have h3 := hB.gt 0 j hj1 (by omega) c' (hW hc') c (hW hc) d hd hlt (h2.trans_lt h1)
    rw [Nat.zero_add, swap12] at h3
    linarith
  have hZ2 : ∀ c ∈ Z, ∀ c' ∈ Z, c 0 < c' 0 → ∀ j, j < s → ∀ d ∈ C, 0 < orient (p j d) (p s c) (p s c') := by
    intro c hc c' hc' hlt j hj d hd
    have h1 := hZs c hc c' hc' hlt
    have h2 := mul_le_mul_of_nonneg_right (ct_le (by omega : 1 ≤ m) hx1 (show x ≤ x + j by omega) (by omega)) (sub_nonneg.2 hlt.le)
    have h3 := hB.lt s (x + j) (by omega) (by omega) c (hZ hc) c' (hZ hc') d hd hlt (h1.trans_le h2)
    rw [show s + (x + j) = j + m by omega, hB.per, rot3] at h3
    exact h3
  have hW3 : ∀ c ∈ W, ∀ c' ∈ W, ∀ c'' ∈ W, c' 0 < c 0 → c'' 0 < c' 0 → 0 < orient (p 0 c) (p 0 c') (p 0 c'') := by
    intro c hc c' hc' c'' hc'' h1 h2
    rw [hor, rev3]
    have := hWc c'' hc'' c' hc' c hc h2 h1
    exact mul_pos hw (by linarith)
  have hZ3 : ∀ c ∈ Z, ∀ c' ∈ Z, ∀ c'' ∈ Z, c 0 < c' 0 → c' 0 < c'' 0 → 0 < orient (p s c) (p s c') (p s c'') := by
    intro c hc c' hc' c'' hc'' h1 h2
    rw [hor]
    have := hZc c hc c' hc' c'' hc'' h1 h2
    exact mul_pos hw (by linarith)
  have hlex : ∀ {j k : ℕ} {a b : ℝ}, (toLex (j, a) : ℕ ×ₗ ℝ) < toLex (k, b) ↔ j < k ∨ j = k ∧ a < b := fun {j k a b} => Prod.Lex.lt_iff
  refine convex_of_order (E1 ∪ E2 ∪ E3) π ?_ ?_ (by omega) ?_
  · intro e he
    rcases kind e he with ⟨c, hc, -, h⟩ | ⟨j, hj1, hj2, -, h⟩ | ⟨c, hc, -, h⟩ <;> rw [h]
    · exact hS 0 (by omega) c (hW hc)
    · exact hS j (by omega) c₀ hc₀C
    · exact hS s (by omega) c (hZ hc)
  · intro e1 h1 e2 h2 e3 h3 h12 h23
    rcases kind e1 h1 with ⟨c1, hc1, k1, q1⟩ | ⟨j1, hj1, hj1', k1, q1⟩ | ⟨c1, hc1, k1, q1⟩ <;>
    rcases kind e2 h2 with ⟨c2, hc2, k2, q2⟩ | ⟨j2, hj2, hj2', k2, q2⟩ | ⟨c2, hc2, k2, q2⟩ <;>
    rcases kind e3 h3 with ⟨c3, hc3, k3, q3⟩ | ⟨j3, hj3, hj3', k3, q3⟩ | ⟨c3, hc3, k3, q3⟩ <;>
    (rw [q1, q2, q3]; rw [k1, k2, hlex] at h12; rw [k2, k3, hlex] at h23)
    · exact hW3 c1 hc1 c2 hc2 c3 hc3 (by rcases h12 with h | ⟨-, h⟩ <;> linarith) (by rcases h23 with h | ⟨-, h⟩ <;> linarith)
    · exact hW2 c1 hc1 c2 hc2 (by rcases h12 with h | ⟨-, h⟩ <;> linarith) j3 hj3 hj3'.le c₀ hc₀C
    · exact hW2 c1 hc1 c2 hc2 (by rcases h12 with h | ⟨-, h⟩ <;> linarith) s (by omega) le_rfl c3 (hZ hc3)
    · exfalso; rcases h23 with h | ⟨h, -⟩ <;> omega
    · exact tri' hB (by omega) (by rcases h23 with h | ⟨-, h⟩; exact h; exact absurd h (lt_irrefl _)) (by omega) (hW hc1) hc₀C hc₀C
    · exact tri' hB (by omega) hj2' (by omega) (hW hc1) hc₀C (hZ hc3)
    · exfalso; rcases h23 with h | ⟨h, -⟩ <;> omega
    · exfalso; rcases h23 with h | ⟨h, -⟩ <;> omega
    · exact hZ2 c2 hc2 c3 hc3 (by rcases h23 with h | ⟨-, h⟩; omega; exact h) 0 (by omega) c1 (hW hc1)
    · exfalso; rcases h12 with h | ⟨h, -⟩ <;> omega
    · exfalso; rcases h12 with h | ⟨h, -⟩ <;> omega
    · exfalso; rcases h12 with h | ⟨h, -⟩ <;> omega
    · exfalso; rcases h23 with h | ⟨h, -⟩ <;> omega
    · exact tri' hB (by rcases h12 with h | ⟨-, h⟩; exact h; exact absurd h (lt_irrefl _)) (by rcases h23 with h | ⟨-, h⟩; exact h; exact absurd h (lt_irrefl _)) (by omega)
        hc₀C hc₀C hc₀C
    · exact tri' hB (by rcases h12 with h | ⟨-, h⟩; exact h; exact absurd h (lt_irrefl _)) hj2' (by omega) hc₀C hc₀C (hZ hc3)
    · exfalso; rcases h23 with h | ⟨h, -⟩ <;> omega
    · exfalso; rcases h23 with h | ⟨h, -⟩ <;> omega
    · exact hZ2 c2 hc2 c3 hc3 (by rcases h23 with h | ⟨-, h⟩; omega; exact h) j1 hj1' c₀ hc₀C
    · exfalso; rcases h12 with h | ⟨h, -⟩ <;> omega
    · exfalso; rcases h12 with h | ⟨h, -⟩ <;> omega
    · exfalso; rcases h12 with h | ⟨h, -⟩ <;> omega
    · exfalso; rcases h12 with h | ⟨h, -⟩ <;> omega
    · exfalso; rcases h12 with h | ⟨h, -⟩ <;> omega
    · exfalso; rcases h12 with h | ⟨h, -⟩ <;> omega
    · exfalso; rcases h23 with h | ⟨h, -⟩ <;> omega
    · exfalso; rcases h23 with h | ⟨h, -⟩ <;> omega
    · exact hZ3 c1 hc1 c2 hc2 c3 hc3 (by rcases h12 with h | ⟨-, h⟩; omega; exact h) (by rcases h23 with h | ⟨-, h⟩; omega; exact h)
  · -- the number of indices
    have inj1 : Set.InjOn (fun c : Point => (toLex (0, -(c 0)) : ℕ ×ₗ ℝ)) W := by
      intro c hc c' hc' he
      have h1 : -(c 0) = -(c' 0) := congrArg (fun e : ℕ ×ₗ ℝ => (ofLex e).2) he
      exact hx (Finset.mem_coe.2 (hW (Finset.mem_coe.1 hc))) (Finset.mem_coe.2 (hW (Finset.mem_coe.1 hc'))) (neg_injective h1)
    have inj3 : Set.InjOn (fun c : Point => (toLex (s, c 0) : ℕ ×ₗ ℝ)) Z := by
      intro c hc c' hc' he
      have h1 : c 0 = c' 0 := congrArg (fun e : ℕ ×ₗ ℝ => (ofLex e).2) he
      exact hx (Finset.mem_coe.2 (hZ (Finset.mem_coe.1 hc))) (Finset.mem_coe.2 (hZ (Finset.mem_coe.1 hc'))) h1
    have inj2 : Function.Injective fun j : ℕ => (toLex (j, (0 : ℝ)) : ℕ ×ₗ ℝ) := by
      intro j k he
      exact congrArg (fun e : ℕ ×ₗ ℝ => (ofLex e).1) he
    have d12 : Disjoint E1 E2 := by
      rw [Finset.disjoint_left]
      intro e he he'
      obtain ⟨c, -, rfl⟩ := Finset.mem_image.1 he
      obtain ⟨j, hj, hje⟩ := Finset.mem_image.1 he'
      have h1 : j = 0 := congrArg (fun e : ℕ ×ₗ ℝ => (ofLex e).1) hje
      rw [Finset.mem_Ico] at hj
      omega
    have d3 : Disjoint (E1 ∪ E2) E3 := by
      rw [Finset.disjoint_left]
      intro e he he'
      obtain ⟨c, -, hce⟩ := Finset.mem_image.1 he'
      rcases Finset.mem_union.1 he with he | he
      · obtain ⟨c', -, hce'⟩ := Finset.mem_image.1 he
        have h1 : s = 0 := congrArg (fun e : ℕ ×ₗ ℝ => (ofLex e).1) (hce.trans hce'.symm)
        omega
      · obtain ⟨j, hj, hje⟩ := Finset.mem_image.1 he
        have h1 : s = j := congrArg (fun e : ℕ ×ₗ ℝ => (ofLex e).1) (hce.trans hje.symm)
        rw [Finset.mem_Ico] at hj
        omega
    rw [Finset.card_union_of_disjoint d3, Finset.card_union_of_disjoint d12, hE1, hE2, hE3, Finset.card_image_of_injOn inj1, Finset.card_image_of_injective _ inj2,
      Finset.card_image_of_injOn inj3, Nat.card_Ico]
    omega

end

end Cluster8
