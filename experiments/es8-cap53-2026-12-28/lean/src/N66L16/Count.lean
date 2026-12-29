import N66L16.Sem

/-!
# N66L16.Count: counting lemmas for masks, and N1-N4, N9, N10
-/

namespace N66L16
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks N66E15 N66G15

/-! ## Counting in masks -/

theorem testBit_of_sub {m m' : ℕ} (h : m &&& m' = m) {i : ℕ} (hi : m.testBit i = true) : m'.testBit i = true := by
  have := congrArg (fun n => n.testBit i) h
  simp only [Nat.testBit_and, hi, Bool.true_and] at this
  exact this

theorem cnt_mono {x : Fin 70 → Prop} {u : Bool} {m m' : ℕ} (h : m &&& m' = m) : cnt x u m ≤ cnt x u m' := by
  classical
  unfold cnt
  apply Finset.card_le_card
  intro s hs
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hs ⊢
  exact ⟨testBit_of_sub h hs.1, hs.2⟩

theorem cnt_disj {x : Fin 70 → Prop} {u : Bool} {m m' : ℕ} (h : m &&& m' = 0) :
    cnt x u (m ||| m') = cnt x u m + cnt x u m' := by
  classical
  unfold cnt
  rw [← Finset.card_union_of_disjoint]
  · congr 1
    ext s
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_union, Nat.testBit_or, Bool.or_eq_true]
    tauto
  · rw [Finset.disjoint_left]
    intro s h1 h2
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at h1 h2
    have := congrArg (fun n => n.testBit s.val) h
    simp [Nat.testBit_and, h1.1, h2.1] at this

theorem cnt_compl (x : Fin 70 → Prop) (m : ℕ) :
    cnt x true m + cnt x false m = (Finset.univ.filter fun s : Fin 70 => m.testBit s.val = true).card := by
  classical
  unfold cnt
  rw [← Finset.card_union_of_disjoint]
  · congr 1
    ext s
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_union, Bool.false_eq_true]
    tauto
  · rw [Finset.disjoint_left]
    intro s h1 h2
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Bool.false_eq_true, iff_false, iff_true] at h1 h2
    exact h2.2 h1.2

theorem testBit_single (s t : Fin 70) : (1 <<< s.val).testBit t.val = true ↔ t = s := by
  rw [Nat.one_shiftLeft, Nat.testBit_two_pow, decide_eq_true_eq, Fin.ext_iff]
  exact eq_comm

theorem one_le_cnt_single (x : Fin 70 → Prop) (u : Bool) (s : Fin 70) :
    1 ≤ cnt x u (1 <<< s.val) ↔ (x s ↔ u = true) := by
  classical
  unfold cnt
  rw [Nat.one_le_iff_ne_zero, ← Nat.pos_iff_ne_zero, Finset.card_pos]
  constructor
  · rintro ⟨t, ht⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, testBit_single] at ht
    obtain ⟨rfl, h⟩ := ht
    exact h
  · intro h
    exact ⟨s, by simp only [Finset.mem_filter, Finset.mem_univ, true_and, testBit_single]; exact h⟩

/-! ## Facts of literals -/

/-- The statement of a fact in the model. -/
def FactT (M : Model) (f : Fact) : Prop := f.2.2 ≤ cnt M.occ f.1 f.2.1

theorem litFact_iff (M : Model) {l : Lit} {f : Fact} (h : litFact l = some f) :
    meaning16 M l.2 = l.1 ↔ FactT M f := by
  classical
  obtain ⟨b, v⟩ := l
  cases v with
  | old a =>
    cases a with
    | sel s =>
      simp only [litFact, Option.some.injEq] at h
      subst h
      simp only [FactT, one_le_cnt_single, meaning16, meaning_sel]
      cases b <;> simp
    | _ => cases b <;> simp [litFact] at h
  | aux k =>
    cases b with
    | true =>
      simp only [litFact] at h
      obtain ⟨u, m, t⟩ := f
      simp only [meaning16, h, FactT, decide_eq_true_eq]
    | false => simp [litFact] at h

theorem joinFacts_sound (M : Model) (u : Bool) : ∀ (ls : List Lit) (m t : ℕ), joinFacts u ls = some (m, t) →
    (∀ l ∈ ls, meaning16 M l.2 = l.1) → t ≤ cnt M.occ u m
  | [], m, t, h, _ => by
    simp only [joinFacts, Option.some.injEq, Prod.mk.injEq] at h
    omega
  | l :: ls, m, t, h, hall => by
    simp only [joinFacts] at h
    split at h
    · rename_i u' m1 t1 m2 t2 h1 h2
      split at h
      · rename_i hc
        obtain ⟨rfl, hd⟩ := hc
        simp only [Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨rfl, rfl⟩ := h
        have ih := joinFacts_sound M u' ls m2 t2 h2 fun l hl => hall l (List.mem_cons_of_mem _ hl)
        have hf : t1 ≤ cnt M.occ u' m1 := (litFact_iff M h1).1 (hall l List.mem_cons_self)
        rw [cnt_disj hd]
        omega
      · cases h
    · cases h

/-- If no literal of `cl` is true, all negated literals are. -/
theorem neg_all {M : Model} {cl : List Lit} (h : ¬ ∃ l ∈ cl, meaning16 M l.2 = l.1) :
    ∀ l ∈ cl.map Lit.neg, meaning16 M l.2 = l.1 := by
  intro l hl
  obtain ⟨l0, h0, rfl⟩ := List.mem_map.1 hl
  have : ¬ meaning16 M l0.2 = l0.1 := fun he => h ⟨l0, h0, he⟩
  show meaning16 M l0.2 = !l0.1
  cases h1 : meaning16 M l0.2 <;> cases h2 : l0.1 <;> simp_all

/-! ## N1-N3 -/

/-- **N1.** -/
theorem okInner_sound (M : Model) (cl : List Lit) (h : okInner cl = true) : ∃ l ∈ cl, meaning16 M l.2 = l.1 := by
  by_contra hno
  have hn := neg_all hno
  unfold okInner at h
  split at h
  · rename_i z hz
    split at h
    · rename_i u mz t hf
      split at h
      · rename_i m s hj
        simp only [decide_eq_true_eq] at h
        have h1 := joinFacts_sound M u _ m s hj fun l hl => by
          obtain ⟨l0, h0, rfl⟩ := List.mem_map.1 hl
          exact hn _ (List.mem_map_of_mem (List.dropLast_subset _ h0))
        have h2 := cnt_mono (x := M.occ) (u := u) h.1
        exact hno ⟨z, List.mem_of_getLast? hz, (litFact_iff M hf).2 (by simp only [FactT]; omega)⟩
      · cases h
    · cases h
  · cases h

/-- **N2.** -/
theorem okCount_sound (M : Model) (cl : List Lit) (hh : cnt M.occ false freeMask ≤ 16) (h : okCount cl = true) :
    ∃ l ∈ cl, meaning16 M l.2 = l.1 := by
  by_contra hno
  unfold okCount at h
  split at h
  · rename_i m s hj
    simp only [decide_eq_true_eq] at h
    have h1 := joinFacts_sound M false _ m s hj (neg_all hno)
    have h2 := cnt_mono (x := M.occ) (u := false) h.1
    omega
  · cases h

theorem card_cMask : (Finset.univ.filter fun s : Fin 70 => cMask.testBit s.val = true).card = 20 := by decide +kernel

theorem card_freeMask : (Finset.univ.filter fun s : Fin 70 => freeMask.testBit s.val = true).card = 68 := by
  decide +kernel

/-- **N3.** -/
theorem okMirror_sound (M : Model) (cl : List Lit) (hm : MirIneq M.occ) (h : okMirror cl = true) :
    ∃ l ∈ cl, meaning16 M l.2 = l.1 := by
  by_contra hno
  have hn := neg_all hno
  unfold okMirror at h
  split at h
  · rename_i x y
    split at h
    · rename_i m i m' j hx hy
      simp only [decide_eq_true_eq] at h
      have h1 : i ≤ cnt M.occ false m := (litFact_iff M hx).1 (hn _ (by simp))
      have h2 : j ≤ cnt M.occ true m' := (litFact_iff M hy).1 (hn _ (by simp))
      have h3 := cnt_mono (x := M.occ) (u := false) h.1
      have h4 := cnt_mono (x := M.occ) (u := true) h.2.1
      have h5 := cnt_compl M.occ cMask
      rw [card_cMask] at h5
      unfold MirIneq at hm
      omega
    · cases h
  · cases h

/-! ## N9, N4, N10 -/

/-- **N9.** -/
theorem cnt_points (M : Model) (m : ℕ) :
    cnt M.occ true m = ((Finset.range M.n).filter fun v => m.testBit (idxOf M.cup v) = true).card := by
  classical
  unfold cnt
  symm
  have hv : ∀ v ∈ (Finset.range M.n).filter (fun v => m.testBit (idxOf M.cup v) = true), v < M.n := fun v h =>
    Finset.mem_range.1 (Finset.mem_filter.1 h).1
  refine Finset.card_bij (fun v h => ⟨idxOf M.cup v, idxOf_lt M (hv v h)⟩) ?_ ?_ ?_
  · intro v h
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
    exact ⟨(Finset.mem_filter.1 h).2, v, hv v h, rfl⟩
  · intro a ha b hb he
    exact idxOf_injective M (hv a ha) (hv b hb) (congrArg Fin.val he)
  · intro s hs
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, iff_true] at hs
    obtain ⟨hs1, v, hvn, he⟩ := hs
    exact ⟨v, Finset.mem_filter.2 ⟨Finset.mem_range.2 hvn, by rw [he]; exact hs1⟩, Fin.ext he⟩

theorem fullBits : ∀ s : Fin 70, (3 ||| freeMask).testBit s.val = true := by decide +kernel

/-- **N4.** -/
theorem unused_le (M : Model) (hn : 54 ≤ M.n) : cnt M.occ false freeMask ≤ 16 := by
  have h1 : cnt M.occ true (3 ||| freeMask) = M.n := by
    rw [cnt_points, Finset.filter_true_of_mem, Finset.card_range]
    intro v hv
    exact fullBits ⟨idxOf M.cup v, idxOf_lt M (Finset.mem_range.1 hv)⟩
  have h2 : (3 : ℕ) &&& freeMask = 0 := by decide +kernel
  rw [cnt_disj h2] at h1
  have h3 := cnt_compl M.occ 3
  have h4 : (Finset.univ.filter fun s : Fin 70 => (3 : ℕ).testBit s.val = true).card = 2 := by decide +kernel
  have h5 := cnt_compl M.occ freeMask
  rw [card_freeMask] at h5
  omega

theorem cnt_tau_of {m : ℕ} (hm : ∀ s : Fin 70, m.testBit (tau s).val = m.testBit s.val) (x : Fin 70 → Prop) :
    cnt (fun s => x (tau s)) true m = cnt x true m := by
  classical
  unfold cnt
  refine Finset.card_nbij' tau tau ?_ ?_ ?_ ?_ <;> intro s hs
  · simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_setOf_eq] at hs ⊢
    exact ⟨by rw [hm]; exact hs.1, hs.2⟩
  · simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_setOf_eq] at hs ⊢
    exact ⟨by rw [hm]; exact hs.1, by rw [tau_tau]; exact hs.2⟩
  · exact tau_tau s
  · exact tau_tau s

/-- **N10.** -/
theorem cnt_tau (x : Fin 70 → Prop) : cnt (fun s => x (tau s)) true dMask = cnt x true dMask ∧
    cnt (fun s => x (tau s)) true cMask = cnt x true cMask :=
  ⟨cnt_tau_of (by decide +kernel) x, cnt_tau_of (by decide +kernel) x⟩

end N66L16

#print axioms N66L16.okInner_sound
#print axioms N66L16.okCount_sound
#print axioms N66L16.okMirror_sound
#print axioms N66L16.unused_le
#print axioms N66L16.cnt_points
#print axioms N66L16.cnt_tau
