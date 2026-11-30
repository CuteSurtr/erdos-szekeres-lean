import ErdosSzekeres.Minimal12.OrderType

namespace ErdosSzekeres.Minimal12

/-- Six labels already fit inside a realized proper restriction, including repetitions. -/
private theorem realize_six (l : Fin 6 → Vertex) :
    ∃ p : Fin 6 → Point, ∀ a b c : Fin 6,
      (0 < orient (p a) (p b) (p c) ↔ 0 < chi ⟨l a,l b,l c⟩) ∧
      (orient (p a) (p b) (p c) < 0 ↔ chi ⟨l a,l b,l c⟩ < 0) := by
  classical
  let s : Finset Vertex := Finset.univ.image l
  have hcard : s.card ≤ 6 := by
    calc s.card ≤ (Finset.univ : Finset (Fin 6)).card := Finset.card_image_le
         _ = 6 := by simp
  have hs : (s : Set Vertex) ≠ Set.univ := by
    intro h
    have he : s = Finset.univ := by ext v; change v ∈ (s : Set Vertex) ↔ _; rw [h]; simp
    rw [he] at hcard
    norm_num at hcard
  obtain ⟨q,hq⟩ := proper_restriction_integer_realizable s hs
  have hm (i : Fin 6) : l i ∈ s := Finset.mem_image_of_mem _ (Finset.mem_univ _)
  exact ⟨fun i => integerToReal (q (l i)), fun i j k => hq _ (hm i) _ (hm j) _ (hm k)⟩

private theorem determinant_exchange (p : Fin 6 → Point) :
    orient (p 0) (p 1) (p 2) * orient (p 3) (p 4) (p 5) =
      orient (p 3) (p 1) (p 2) * orient (p 0) (p 4) (p 5) +
      orient (p 4) (p 1) (p 2) * orient (p 3) (p 0) (p 5) +
      orient (p 5) (p 1) (p 2) * orient (p 3) (p 4) (p 0) := by
  unfold orient
  ring

/-- The signed basis-exchange axiom for any two triples of the twelve labels.
A positive or negative basis product has an exchange term of the same sign. -/
theorem rank_three_exchange (l : Fin 6 → Vertex) :
    let s := fun a b c : Fin 6 => chi ⟨l a,l b,l c⟩
    let x := s 0 1 2 * s 3 4 5
    let y := s 3 1 2 * s 0 4 5
    let z := s 4 1 2 * s 3 0 5
    let w := s 5 1 2 * s 3 4 0
    (0 < x → 0 < y ∨ 0 < z ∨ 0 < w) ∧ (x < 0 → y < 0 ∨ z < 0 ∨ w < 0) := by
  obtain ⟨p, hp⟩ := realize_six l
  let D (a b c : Fin 6) := orient (p a) (p b) (p c)
  let s (a b c : Fin 6) := chi ⟨l a,l b,l c⟩
  have prod (a b c i j k : Fin 6) :
      (0 < D a b c * D i j k ↔ 0 < s a b c * s i j k) ∧
      (D a b c * D i j k < 0 ↔ s a b c * s i j k < 0) := by
    dsimp only [D, s]
    simp only [mul_pos_iff, mul_neg_iff, (hp a b c).1, (hp a b c).2, (hp i j k).1, (hp i j k).2, and_self]
  have e : D 0 1 2 * D 3 4 5 = D 3 1 2 * D 0 4 5 + D 4 1 2 * D 3 0 5 + D 5 1 2 * D 3 4 0 :=
    determinant_exchange p
  change (0 < s 0 1 2 * s 3 4 5 → 0 < s 3 1 2 * s 0 4 5 ∨ 0 < s 4 1 2 * s 3 0 5 ∨ 0 < s 5 1 2 * s 3 4 0) ∧
    (s 0 1 2 * s 3 4 5 < 0 → s 3 1 2 * s 0 4 5 < 0 ∨ s 4 1 2 * s 3 0 5 < 0 ∨ s 5 1 2 * s 3 4 0 < 0)
  rw [← (prod 0 1 2 3 4 5).1, ← (prod 3 1 2 0 4 5).1, ← (prod 4 1 2 3 0 5).1, ← (prod 5 1 2 3 4 0).1,
      ← (prod 0 1 2 3 4 5).2, ← (prod 3 1 2 0 4 5).2, ← (prod 4 1 2 3 0 5).2, ← (prod 5 1 2 3 4 0).2]
  constructor <;> intro hx <;> by_contra! h <;> obtain ⟨hy,hz,hw⟩ := h <;> linarith only [e,hx,hy,hz,hw]

/-- Each circuit on four distinct labels contains both signs. -/
def AcyclicCircuit (a b c d : Vertex) : Prop :=
  let coeff := [-chi ⟨b,c,d⟩, chi ⟨a,c,d⟩, -chi ⟨a,b,d⟩, chi ⟨a,b,c⟩]
  (1 ∈ coeff) ∧ (-1 ∈ coeff)
instance (a b c d : Vertex) : Decidable (AcyclicCircuit a b c d) := inferInstanceAs (Decidable (_ ∧ _))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem acyclic : ∀ a b c d : Vertex,
    a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → AcyclicCircuit a b c d :=
  by decide +kernel

end ErdosSzekeres.Minimal12
