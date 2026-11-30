import ErdosSzekeres.Minimal12.Data
import Mathlib.Algebra.BigOperators.Group.List.Lemmas
import Mathlib.Tactic.Linarith

/-! A forbidden pattern of 28 orientation signs for any real configuration
with the indicated cyclic action on signs. The proof multiplies 24 ordinary
Grassmann–Plücker comparisons. No geometric action on distances is required. -/

namespace ErdosSzekeres.Minimal12

abbrev Plane := Vertex → Fin 2 → ℝ

def seed (i : Fin 28) : Triple := cutSeeds[i.val]!
def factor (i : Factor) : Triple := phase (seed ⟨i.val / 3, by have := i.isLt; omega⟩) (i.val % 3)
def value (p : Plane) (i : Factor) : ℝ := (factor i).area p
def product (p : Plane) (k : FactorPair) : ℝ := value p k.1 * value p k.2

def PreservesPositiveSigns (p : Plane) : Prop :=
  ∀ t : Triple, 0 < t.area p → 0 < (t.map turn).area p

def HasCutSigns (p : Plane) : Prop := ∀ i : Fin 28, 0 < (seed i).area p

private theorem phase_pos (p : Plane) (h : PreservesPositiveSigns p) (t : Triple)
    (ht : 0 < t.area p) (k : Nat) : 0 < (phase t k).area p := by
  cases k with
  | zero => exact ht
  | succ k =>
    cases k with
    | zero => exact h t ht
    | succ k => exact h _ (h t ht)

private theorem value_pos {p : Plane} (hr : PreservesPositiveSigns p) (hc : HasCutSigns p)
    (i : Factor) : 0 < value p i :=
  phase_pos p hr _ (hc _) _

/-- Equality up to a cyclic permutation of three entries preserves a determinant. -/
def CyclicEq (x y : Triple) : Prop := x = y ∨ x = y.cycle ∨ x = y.cycle.cycle
instance (x y : Triple) : Decidable (CyclicEq x y) := inferInstanceAs (Decidable (_ ∨ _))

private theorem cyclic_area {x y : Triple} (h : CyclicEq x y) (p : Plane) :
    x.area p = y.area p := by
  rcases h with rfl | rfl | rfl
  · rfl
  · exact orient_cycle _ _ _
  · exact (orient_cycle _ _ _).trans (orient_cycle _ _ _)

def Aligned (t : Triple) (i : Factor) (neg : Bool) : Prop :=
  CyclicEq t (if neg then (factor i).swap else factor i)
instance (t : Triple) (i : Factor) (n : Bool) : Decidable (Aligned t i n) :=
  inferInstanceAs (Decidable (CyclicEq _ _))

private theorem aligned_area {t : Triple} {i : Factor} {n : Bool} (h : Aligned t i n)
    (p : Plane) : t.area p = if n then -value p i else value p i := by
  cases n with
  | false => exact cyclic_area h p
  | true => exact (cyclic_area h p).trans (orient_swap _ _ _)

def ProductMatches (u v : Triple) (k : FactorPair) (neg : Bool) : Prop :=
  (Aligned u k.1 false ∧ Aligned v k.2 neg) ∨ (Aligned u k.1 true ∧ Aligned v k.2 (!neg))
instance (u v : Triple) (k : FactorPair) (n : Bool) : Decidable (ProductMatches u v k n) :=
  inferInstanceAs (Decidable (_ ∨ _))

private theorem product_matches {u v : Triple} {k : FactorPair} {n : Bool}
    (h : ProductMatches u v k n) (p : Plane) :
    u.area p * v.area p = if n then -product p k else product p k := by
  rcases h with ⟨hu, hv⟩ | ⟨hu, hv⟩ <;>
    rw [aligned_area hu p, aligned_area hv p] <;> cases n <;> simp [product]

def Comparison.Valid (r : Comparison) : Prop :=
  ProductMatches ⟨r.a,r.b,r.d⟩ ⟨r.a,r.c,r.e⟩ r.large r.neg ∧
  ProductMatches ⟨r.a,r.b,r.c⟩ ⟨r.a,r.d,r.e⟩ r.small r.neg ∧
  ProductMatches ⟨r.a,r.b,r.e⟩ ⟨r.a,r.c,r.d⟩ r.other r.neg
instance (r : Comparison) : Decidable r.Valid := inferInstanceAs (Decidable (_ ∧ _))

private theorem grassmann_pluecker (p : Plane) (a b c d e : Vertex) :
    (Triple.mk a b d).area p * (Triple.mk a c e).area p =
      (Triple.mk a b c).area p * (Triple.mk a d e).area p +
      (Triple.mk a b e).area p * (Triple.mk a c d).area p := by
  unfold Triple.area orient
  ring

theorem Comparison.identity {r : Comparison} (h : r.Valid) (p : Plane) :
    product p r.large = product p r.small + product p r.other := by
  have e := grassmann_pluecker p r.a r.b r.c r.d r.e
  rw [product_matches h.1 p, product_matches h.2.1 p, product_matches h.2.2 p] at e
  by_cases hn : r.neg = true <;> simp [hn] at e <;> linarith only [e]

def sides (rows : List Comparison) (side : Comparison → FactorPair) : List Factor :=
  rows.flatMap fun r => [(side r).1, (side r).2]

private theorem sides_prod (rows : List Comparison) (s : Comparison → FactorPair) (p : Plane) :
    ((sides rows s).map (value p)).prod = (rows.map fun r => product p (s r)).prod := by
  induction rows with
  | nil => rfl
  | cons r rs ih => simp [sides, product] at ih ⊢; rw [ih]; ring

/-- Strict pointwise improvement of positive factors strictly increases a nonempty product. -/
private theorem products_strict {α : Type*} (f g : α → ℝ) (l : List α)
    (h : ∀ x ∈ l, 0 < f x ∧ f x < g x) :
    0 < (l.map f).prod ∧ (l.map f).prod ≤ (l.map g).prod ∧
      (l ≠ [] → (l.map f).prod < (l.map g).prod) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    obtain ⟨hp, hle, _⟩ := ih (fun x hx => h x (by simp [hx]))
    have hlt := mul_lt_mul ha.2 hle hp (ha.1.trans ha.2).le
    simpa only [List.map_cons, List.prod_cons] using
      (show 0 < f a * (l.map f).prod ∧ f a * (l.map f).prod ≤ g a * (l.map g).prod ∧
        (a :: l ≠ [] → f a * (l.map f).prod < g a * (l.map g).prod) from
        ⟨mul_pos ha.1 hp, hlt.le, fun _ => hlt⟩)

set_option maxRecDepth 10000 in
private theorem valid_rows : ∀ r ∈ comparisons.toList, r.Valid := by decide +kernel

set_option maxRecDepth 10000 in
private theorem balanced_sides :
    (sides comparisons.toList Comparison.small).Perm (sides comparisons.toList Comparison.large) :=
  by decide +kernel

set_option maxHeartbeats 2200000 in
/-- Every real configuration preserving the indicated three-cycle violates one
of the 28 sign requirements of the archived filter. -/
theorem cyclic_cut_impossible (p : Plane) (hr : PreservesPositiveSigns p) : ¬ HasCutSigns p := by
  intro hc
  have hp (k : FactorPair) : 0 < product p k :=
    mul_pos (value_pos hr hc _) (value_pos hr hc _)
  have step (r : Comparison) (mem : r ∈ comparisons.toList) :
      0 < product p r.small ∧ product p r.small < product p r.large := by
    refine ⟨hp _, ?_⟩
    rw [Comparison.identity (valid_rows r mem) p]
    exact lt_add_of_pos_right _ (hp r.other)
  have hlt := (products_strict (fun r => product p r.small) (fun r => product p r.large)
    comparisons.toList step).2.2 (List.cons_ne_nil _ _)
  have heq := (balanced_sides.map (value p)).prod_eq
  rw [sides_prod, sides_prod] at heq
  exact (ne_of_lt hlt) heq

/-- The reflected sign pattern is forbidden as well. -/
theorem cyclic_reversed_cut_impossible (p : Plane) (hr : ∀ t : Triple,
    t.area p < 0 → (t.map turn).area p < 0) : ¬ ∀ i : Fin 28, (seed i).area p < 0 := by
  let q : Plane := fun v i => if i = 0 then -(p v i) else p v i
  have flip (t : Triple) : t.area q = -t.area p := by
    simp [q, Triple.area, orient]; ring
  intro hc
  apply cyclic_cut_impossible q
  · intro t ht
    rw [flip] at ht ⊢
    exact neg_pos.mpr (hr t (neg_pos.mp ht))
  · intro i
    rw [flip]
    exact neg_pos.mpr (hc i)

end ErdosSzekeres.Minimal12
