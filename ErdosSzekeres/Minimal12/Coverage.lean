import ErdosSzekeres.Minimal12.OrderType

namespace ErdosSzekeres.Minimal12

private def labelsOf (m : Fin 4096) : Finset Vertex :=
  Finset.univ.filter fun v => m.val.testBit v.val

private theorem labelsOf_surjective (s : Finset Vertex) : ∃ m, labelsOf m = s := by
  induction s using Finset.induction_on with
  | empty => exact ⟨0, by ext x; simp [labelsOf]⟩
  | @insert v s hv ih =>
    obtain ⟨m, rfl⟩ := ih
    have hbit : (2:Nat)^v.val < 2^12 := Nat.pow_lt_pow_right (by decide) v.isLt
    refine ⟨⟨m.val ||| 2^v.val, Nat.or_lt_two_pow m.isLt hbit⟩, ?_⟩
    ext j
    simp only [labelsOf, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
      Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq, Fin.ext_iff]
    tauto

private def contained (m : Fin 4096) (r : InteriorWitness) : Bool :=
  (m.val.testBit r.p.val && m.val.testBit r.a.val && m.val.testBit r.b.val && m.val.testBit r.c.val)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem coverage : ∀ m : Fin 4096, (labelsOf m).card = 7 →
    interiorWitnesses.toList.any (contained m) = true := by decide +kernel

theorem seven_contains_witness (s : Finset Vertex) (h : s.card = 7) :
    ∃ w ∈ interiorWitnesses.toList, w.p ∈ s ∧ w.a ∈ s ∧ w.b ∈ s ∧ w.c ∈ s := by
  obtain ⟨m, rfl⟩ := labelsOf_surjective s
  obtain ⟨w, hw, hit⟩ := List.any_eq_true.mp (coverage m h)
  exact ⟨w, hw, by simpa [contained, labelsOf, and_assoc] using hit⟩

end ErdosSzekeres.Minimal12
