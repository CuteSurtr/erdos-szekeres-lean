import CapSystem

/-!
# Order restrictions in the first row of the equality table

Population 6 + 2 with levels (4,2) and (1,1): the active orbit of the small family lies between the second and the third
maximal orbit of the large one, and exactly two of the four maximal orbits are active, both on the same side of it.
-/

namespace ErdosSzekeres.CapOrbit

namespace Sys

variable {α : Type} (S : Sys α)

/-- Three isolated maximal elements and two nonmaximal elements of one colour do not exist together. -/
theorem no_three_isolated {p1 p2 p3 n1 n2 : α} (L : List α) {k : Bool}
    (k1 : S.col p1 = k) (k2 : S.col p2 = k) (k3 : S.col p3 = k) (kn1 : S.col n1 = k) (kn2 : S.col n2 = k)
    (m1 : ∀ y ∈ L, ¬ S.sub p1 y) (m2 : ∀ y ∈ L, ¬ S.sub p2 y) (m3 : ∀ y ∈ L, ¬ S.sub p3 y)
    (i1 : ∀ z, ¬ S.sub z p1) (i2 : ∀ z, ¬ S.sub z p2) (i3 : ∀ z, ¬ S.sub z p3)
    (ln1 : n1 ∈ L) (ln2 : n2 ∈ L) (x1 : ¬ ∀ y ∈ L, ¬ S.sub n1 y) (x2 : ¬ ∀ y ∈ L, ¬ S.sub n2 y)
    (a : S.prec p1 p2) (b : S.prec p2 p3) (d : S.prec n1 n2) : False := by
  have iso : ∀ {m n : α}, (∀ y ∈ L, ¬ S.sub m y) → (∀ z, ¬ S.sub z m) → n ∈ L →
      (¬ ∀ y ∈ L, ¬ S.sub n y) → m ≠ n ∧ (S.prec m n ∨ S.prec n m) := by
    intro m n hm hz hn hx
    have hne : m ≠ n := fun h => hx (h ▸ hm)
    refine ⟨hne, ?_⟩
    rcases S.trich hne with h | h | h | h
    · exact (hm n hn h).elim
    · exact (hz n h).elim
    · exact Or.inl h
    · exact Or.inr h
  have i11 := iso m1 i1 ln1 x1
  have i12 := iso m1 i1 ln2 x2
  have i21 := iso m2 i2 ln1 x1
  have i22 := iso m2 i2 ln2 x2
  have i31 := iso m3 i3 ln1 x1
  have i32 := iso m3 i3 ln2 x2
  have ac := S.ptrans a b
  have hl := S.no_five (A := [p1, p2, p3, n1, n2]) (k := k)
    (by
      simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or]
      exact ⟨⟨S.ne a, S.ne ac, i11.1, i12.1⟩, ⟨S.ne b, i21.1, i22.1⟩, ⟨i31.1, i32.1⟩, S.ne d, by simp⟩)
    (by
      intro x hx
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with h | h | h | h | h <;> rw [h] <;> assumption)
    (by
      intro x hx y hy hne
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx hy
      rcases hx with rfl | rfl | rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl | rfl | rfl <;>
        first
        | exact (hne rfl).elim
        | exact Or.inl ‹S.prec _ _›
        | exact Or.inr ‹S.prec _ _›
        | exact i11.2 | exact i11.2.symm | exact i12.2 | exact i12.2.symm
        | exact i21.2 | exact i21.2.symm | exact i22.2 | exact i22.2.symm
        | exact i31.2 | exact i31.2.symm | exact i32.2 | exact i32.2.symm)
  simp at hl

/-- **First row of the equality table.** -/
theorem first_row {c1 c2 c3 c4 n1 n2 e f : α} (L : List α) {k : Bool}
    (kc1 : S.col c1 = k) (kc2 : S.col c2 = k) (kc3 : S.col c3 = k) (kc4 : S.col c4 = k)
    (kn1 : S.col n1 = k) (kn2 : S.col n2 = k) (ke : S.col e ≠ k)
    (m1 : ∀ y ∈ L, ¬ S.sub c1 y) (m2 : ∀ y ∈ L, ¬ S.sub c2 y) (m3 : ∀ y ∈ L, ¬ S.sub c3 y)
    (m4 : ∀ y ∈ L, ¬ S.sub c4 y) (ln1 : n1 ∈ L) (ln2 : n2 ∈ L)
    (x1 : ¬ ∀ y ∈ L, ¬ S.sub n1 y) (x2 : ¬ ∀ y ∈ L, ¬ S.sub n2 y)
    (a : S.prec c1 c2) (b : S.prec c2 c3) (c : S.prec c3 c4) (d : S.prec n1 n2) (sf : S.sub f e) :
    S.prec c2 e ∧ S.prec e c3 ∧
      (((∃ z, S.sub z c1) ∧ (∃ z, S.sub z c2) ∧ (∀ z, ¬ S.sub z c3) ∧ ∀ z, ¬ S.sub z c4) ∨
       ((∀ z, ¬ S.sub z c1) ∧ (∀ z, ¬ S.sub z c2) ∧ (∃ z, S.sub z c3) ∧ ∃ z, S.sub z c4)) := by
  have mid2 : S.prec c2 e := by
    rcases S.cmp (x := c2) (y := e) (by rw [kc2]; exact fun h => ke h.symm) with h | h
    · exact h
    · exact (S.p13 (u := c2) (v := c3) (w := c4) (by rw [kc2, kc3]) (by rw [kc2, kc4])
        (by rw [kc2]; exact ke) sf h b c).elim
  have mid3 : S.prec e c3 := by
    rcases S.cmp (x := e) (y := c3) (by rw [kc3]; exact ke) with h | h
    · exact h
    · exact (S.p31 (u := c1) (v := c2) (w := c3) (by rw [kc1, kc2]) (by rw [kc1, kc3])
        (by rw [kc1]; exact ke) sf a b h).elim
  have p1 : S.prec c1 e := S.ptrans a mid2
  have p4 : S.prec e c4 := S.ptrans mid3 c
  -- an active element on the left and one on the right are impossible
  have cross : ∀ {u v zu zv : α}, S.col u = k → S.col v = k → S.prec u e → S.prec e v → S.sub zu u →
      S.sub zv v → False := by
    intro u v zu zv ku kv pu pv su sv
    exact S.pC (x := u) (y := v) (d := e) (by rw [ku, kv]) (by rw [ku]; exact ke) su sv pu pv
  have dec : ∀ u : α, (∃ z, S.sub z u) ∨ ∀ z, ¬ S.sub z u := by
    intro u
    by_cases h : ∃ z, S.sub z u
    · exact Or.inl h
    · exact Or.inr fun z hz => h ⟨z, hz⟩
  refine ⟨mid2, mid3, ?_⟩
  rcases dec c1 with ⟨z1, h1⟩ | h1
  · have h3 : ∀ z, ¬ S.sub z c3 := fun z hz => cross kc1 kc3 p1 mid3 h1 hz
    have h4 : ∀ z, ¬ S.sub z c4 := fun z hz => cross kc1 kc4 p1 p4 h1 hz
    rcases dec c2 with h2 | h2
    · exact Or.inl ⟨⟨z1, h1⟩, h2, h3, h4⟩
    · exact (S.no_three_isolated L kc2 kc3 kc4 kn1 kn2 m2 m3 m4 h2 h3 h4 ln1 ln2 x1 x2 b c d).elim
  · rcases dec c2 with ⟨z2, h2⟩ | h2
    · have h3 : ∀ z, ¬ S.sub z c3 := fun z hz => cross kc2 kc3 mid2 mid3 h2 hz
      have h4 : ∀ z, ¬ S.sub z c4 := fun z hz => cross kc2 kc4 mid2 p4 h2 hz
      exact (S.no_three_isolated L kc1 kc3 kc4 kn1 kn2 m1 m3 m4 h1 h3 h4 ln1 ln2 x1 x2 (S.ptrans a b) c d).elim
    · rcases dec c3 with h3 | h3
      · rcases dec c4 with h4 | h4
        · exact Or.inr ⟨h1, h2, h3, h4⟩
        · exact (S.no_three_isolated L kc1 kc2 kc4 kn1 kn2 m1 m2 m4 h1 h2 h4 ln1 ln2 x1 x2 a (S.ptrans b c) d).elim
      · exact (S.no_three_isolated L kc1 kc2 kc3 kn1 kn2 m1 m2 m3 h1 h2 h3 ln1 ln2 x1 x2 a b d).elim

#print axioms first_row

end Sys

end ErdosSzekeres.CapOrbit
