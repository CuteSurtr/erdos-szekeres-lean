import ErdosSzekeres.Minimal12.Cut
import ErdosSzekeres.IntegerCertificates

/-! The explicit twelve-label sign table, its real nonrealizability, and
integer realizations of every proper restriction. Coordinates of the missing
label in each deletion column are placeholders and are excluded in the statements. -/

namespace ErdosSzekeres.Minimal12

/-- An entry of the alternating sign table, with zero reserved for repeated labels. -/
def chi (t : Triple) : Int :=
  if t.a = t.b ∨ t.a = t.c ∨ t.b = t.c then 0
  else if ((positiveMasks[t.a.val]!)[t.b.val]!).testBit t.c.val then 1 else -1

def RealizesOn (S : Set Vertex) (p : Plane) : Prop :=
  ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S,
    (0 < orient (p a) (p b) (p c) ↔ 0 < chi ⟨a, b, c⟩) ∧
    (orient (p a) (p b) (p c) < 0 ↔ chi ⟨a, b, c⟩ < 0)

/-- All 28 seeds are positive in the complete twelve-point table. -/
theorem cut_signs : ∀ i : Fin 28, 0 < chi (seed i) := by decide +kernel

set_option maxRecDepth 10000 in
private theorem turn_table : ∀ a b c : Vertex,
    chi ⟨turn a, turn b, turn c⟩ = chi ⟨a, b, c⟩ := by decide +kernel

theorem turn_preserves_table (t : Triple) : chi (t.map turn) = chi t :=
  turn_table t.a t.b t.c

/-- There is no realization of the full sign table by ordinary points in the real plane. -/
theorem nonrealizable (p : Plane) : ¬ RealizesOn Set.univ p := by
  intro hp
  have sign (t : Triple) : 0 < t.area p ↔ 0 < chi t := (hp _ trivial _ trivial _ trivial).1
  apply cyclic_cut_impossible p
  · intro t ht
    exact (sign _).mpr ((turn_preserves_table t).symm ▸ (sign t).mp ht)
  · intro i
    exact (sign _).mpr (cut_signs i)

/-- Rotate the labels back so the omitted vertex belongs to the chosen original column. -/
def unshift (omitted v : Vertex) : Vertex :=
  ⟨3 * (v.val / 3) + (v.val + 3 - omitted.val % 3) % 3, by have := v.isLt; omega⟩

def deletionPoint (omitted v : Vertex) : Fin 2 → ℤ := fun i =>
  let pair := (coordinates[omitted.val / 3]!)[(unshift omitted v).val]!
  if i = 0 then pair.1 else pair.2

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem deletion_determinants : ∀ omitted a b c : Vertex,
    a ≠ omitted → b ≠ omitted → c ≠ omitted →
    (orient (deletionPoint omitted a) (deletionPoint omitted b) (deletionPoint omitted c)).sign =
      chi ⟨a, b, c⟩ := by decide +kernel

/-- The displayed integer coordinates realize every single-element deletion. -/
theorem deletion_realizes (v : Vertex) :
    RealizesOn ({v}ᶜ : Set Vertex) (fun a => integerToReal (deletionPoint v a)) := by
  intro a ha b hb c hc
  have e := deletion_determinants v a b c ha hb hc
  rw [orient_integerToReal, ← e]
  simp

/-- Any proper restriction of the example has a realization with integer coordinates. -/
theorem proper_restriction_integer_realizable (S : Set Vertex) (hs : S ≠ Set.univ) :
    ∃ p : Vertex → Fin 2 → ℤ, RealizesOn S (fun v => integerToReal (p v)) := by
  classical
  have hout : ∃ v : Vertex, v ∉ S := by
    by_contra! h
    exact hs (Set.eq_univ_of_forall h)
  obtain ⟨v, hv⟩ := hout
  refine ⟨deletionPoint v, ?_⟩
  intro a ha b hb c hc
  have sub : S ⊆ ({v}ᶜ : Set Vertex) := by
    intro u hu heq
    exact hv ((Set.mem_singleton_iff.mp heq) ▸ hu)
  exact deletion_realizes v _ (sub ha) _ (sub hb) _ (sub hc)

set_option maxRecDepth 10000 in
private theorem alt_table : ∀ a b c : Vertex,
    chi ⟨a,c,b⟩ = -chi ⟨a,b,c⟩ ∧ chi ⟨b,c,a⟩ = chi ⟨a,b,c⟩ := by decide +kernel

theorem signs_alternate (t : Triple) : chi t.swap = -chi t ∧ chi t.cycle = chi t :=
  alt_table t.a t.b t.c

theorem uniform (a b c : Vertex) :
    chi ⟨a, b, c⟩ ≠ 0 ↔ a ≠ b ∧ a ≠ c ∧ b ≠ c := by
  unfold chi
  split_ifs <;> norm_num <;> tauto

def reflect (v : Vertex) : Vertex := reflectionTable[v.val]!

set_option maxRecDepth 10000 in
private theorem reflect_table : ∀ a b c : Vertex,
    chi ⟨reflect a, reflect b, reflect c⟩ = -chi ⟨a,b,c⟩ := by decide +kernel

theorem reflection_reverses_table (t : Triple) : chi (t.map reflect) = -chi t :=
  reflect_table t.a t.b t.c

theorem dihedral_action : ∀ v : Vertex, turn (turn (turn v)) = v ∧ turn v ≠ v ∧
    reflect (reflect v) = v ∧ reflect (turn (reflect v)) = turn (turn v) := by decide +kernel

end ErdosSzekeres.Minimal12
