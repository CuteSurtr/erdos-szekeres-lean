import ErdosSzekeres.Minimal12.Coverage

namespace ErdosSzekeres.Minimal12

/-- All three oriented sides of the triangle strictly separate the indicated
interior point from their opposite halfplanes. -/
def InteriorWitness.Strict (r : InteriorWitness) : Prop :=
  let o := chi ⟨r.a,r.b,r.c⟩
  0 < o * chi ⟨r.a,r.b,r.p⟩ ∧ 0 < o * chi ⟨r.b,r.c,r.p⟩ ∧ 0 < o * chi ⟨r.c,r.a,r.p⟩
instance (r : InteriorWitness) : Decidable r.Strict := inferInstanceAs (Decidable (_ ∧ _))

def InteriorWitness.InSet (r : InteriorWitness) (s : Finset Vertex) : Prop :=
  r.p ∈ s ∧ r.a ∈ s ∧ r.b ∈ s ∧ r.c ∈ s
instance (r : InteriorWitness) (s : Finset Vertex) : Decidable (r.InSet s) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Abstract convexity of a subset in a uniform rank-three sign table. -/
def AbstractlyConvex (s : Finset Vertex) : Prop :=
  ∀ p ∈ s, ∀ a ∈ s, ∀ b ∈ s, ∀ c ∈ s, ¬ (InteriorWitness.mk p a b c).Strict
instance (s : Finset Vertex) : Decidable (AbstractlyConvex s) := by unfold AbstractlyConvex; infer_instance

set_option maxRecDepth 10000 in
private theorem strict_witnesses : ∀ w ∈ interiorWitnesses.toList, w.Strict := by decide +kernel

/-- Every seven distinct labels contain an interior-point circuit. -/
theorem seven_has_interior (s : Finset Vertex) (hs : s.card = 7) :
    ∃ w : InteriorWitness, w.InSet s ∧ w.Strict := by
  obtain ⟨w, hw, hin⟩ := seven_contains_witness s hs
  exact ⟨w, hin, strict_witnesses w hw⟩

theorem convex_card_le_six (s : Finset Vertex) (h : AbstractlyConvex s) : s.card ≤ 6 := by
  by_contra! hn
  obtain ⟨t, hts, hcard⟩ := Finset.exists_subset_card_eq (show 7 ≤ s.card by omega)
  obtain ⟨w, ⟨hp, ha, hb, hc⟩, hw⟩ := seven_has_interior t hcard
  exact h _ (hts hp) _ (hts ha) _ (hts hb) _ (hts hc) hw

set_option maxRecDepth 10000 in
theorem convex_six : sixWitness.toList.toFinset.card = 6 ∧ AbstractlyConvex sixWitness.toList.toFinset :=
  by decide +kernel

theorem convex_maximum : IsGreatest {k : ℕ | ∃ s : Finset Vertex, s.card = k ∧ AbstractlyConvex s} 6 :=
  ⟨⟨_, convex_six.1, convex_six.2⟩, by
    rintro k ⟨s, rfl, h⟩
    exact convex_card_le_six s h⟩

/-- A contraction at a label has the rank-two signs `chi ⟨a,b,c⟩`.
These two-dimensional integer vector tables represent every such contraction. -/
def contractionVector (a b : Vertex) : ℤ × ℤ := (contractionVectors[a.val]!)[b.val]!

def det₂ (u v : ℤ × ℤ) : ℤ := u.1 * v.2 - u.2 * v.1

set_option maxRecDepth 10000 in
theorem contractions_realized : ∀ a b c : Vertex,
    (det₂ (contractionVector a b) (contractionVector a c)).sign = chi ⟨a,b,c⟩ :=
  by decide +kernel

/-- Each proper deletion and each one-point contraction has an integer representation. -/
theorem deletions_and_contractions :
    (∀ S : Set Vertex, S ≠ Set.univ →
      ∃ p : Vertex → Fin 2 → ℤ, RealizesOn S (fun v => integerToReal (p v))) ∧
    (∀ a : Vertex, ∃ q : Vertex → ℤ × ℤ, ∀ b c : Vertex, (det₂ (q b) (q c)).sign = chi ⟨a,b,c⟩) :=
  ⟨proper_restriction_integer_realizable, fun a => ⟨contractionVector a, contractions_realized a⟩⟩

end ErdosSzekeres.Minimal12
