import Tri.Five
import Tri.Sound2

/-!
# Descriptors of the clauses of the fivefold formula

A descriptor `(f, a, b, c, d, e, g)` names a clause of the family `f` of `fiveAll` (`THMA20261201/src/Tri/Five.lean`). `mem_fiveAll`: the clause of a descriptor in range is in `fiveAll`.
-/

namespace Five
open EncB HT Tri

/-- The parameters. -/
abbrev P : Tri.Par := five35

/-- The clause of a descriptor. -/
def cl (f a b c d e g : Nat) : List Int :=
  match f with
  | 2 => if g = 0 then [-(P.oLit a (P.at a b)), P.oLit a (P.at a (b - 1))] else [-(P.oLit a (P.at a b)), P.oLit (P.at a 1) (P.at a b)]
  | 3 => [-(P.oLit a b), -(P.oLit b c), -(P.oLit c a), P.triLit a b c]
  | 4 => prodPart (P.oLit a b) (P.triLit a c d) (Nat.testBit g 2) (Nat.testBit g 3) ++ prodPart (-(P.oLit a c)) (P.triLit a b d) (Nat.testBit g 1) (Nat.testBit g 3) ++
      prodPart (P.oLit a d) (P.triLit a b c) (Nat.testBit g 0) (Nat.testBit g 3)
  | 5 => if g = 0 then [P.triLit a b c, -(P.triLit a b d), P.triLit a c d, -(P.triLit b c d)]
      else [-(P.triLit a b c), -(-(P.triLit a b d)), -(P.triLit a c d), -(-(P.triLit b c d))]
  | 6 =>
      let f := g == 1
      let s := P.triLit (P.at a b) (P.at a c) (P.at a d)
      let s' := if f then -s else s
      if e + 1 < P.K then [-(P.fLit f e a b c), s', P.fLit f (e + 1) a c d] else [-(P.fLit f e a b c), s', -(P.oLit a (P.at a d))]
  | 7 => [-(P.fLit (g == 1) e a b c), P.gLit (g == 1) e a c]
  | 8 => [-(P.gLit true e a b), -(P.gLit false (P.K + 2 - e) a b), -(P.oLit a (P.at a b))]
  | 9 => (P.symTurns [a, b]).map fun u => -(P.triLit u.1 u.2.1 u.2.2)
  | 10 => [-(P.oLit a b), -(P.oLit b c), -(P.oLit c d), -(P.triLit a b c), -(P.triLit b c d), P.wLit 4 a b c d]
  | 11 => [-(P.wLit e a b c d), -(P.oLit d g), -(P.triLit c d g), P.wLit (e + 1) a b d g]
  | 12 => [-(P.wLit (P.K - 1) a b c d), -(P.oLit d e), -(P.oLit e a), -(P.triLit c d e), -(P.triLit d e a), -(P.triLit e a b)]
  | 13 => [-(P.eLit a b), P.oLit a b]
  | 14 => [-(P.eLit a b), P.triLit a b c]
  | 15 => ((P.free []).filter (· < P.t)).flatMap fun x => (P.succ (P.free []) x).map fun y => P.eLit x y
  | 16 => -(P.eLit b a) :: (P.succ (P.free []) a).map fun y => P.eLit a y
  | 17 => (P.succ (rng 0 P.n) 0).map fun w => P.eLit 0 w
  | _ => []

/-- "the bracket `[x y]` is not known to be negative (or zero)" -/
def nk (x y : Nat) : Bool := P.kn x y != some false

/-- The ranges of the descriptors. -/
def okD (f a b c d e g : Nat) : Bool :=
  match f with
  | 2 => decide (a < 7) && decide (2 ≤ b) && decide (b < 35) && decide (g < 2)
  | 3 => decide (a < 7) && decide (a < b) && decide (b < c) && decide (c < 35)
  | 4 => decide (a < 7) && decide (b < c) && decide (c < d) && decide (d < 35) && b != a && c != a && d != a && decide (g < 16)
  | 5 => decide (a < 7) && decide (a < b) && decide (b < c) && decide (c < d) && decide (d < 35) && decide (g < 2)
  | 6 => decide (a < 7) && decide (3 ≤ e) && decide (e < 7) && decide (1 ≤ b) && decide (b < c) && decide (c < d) && decide (d < 35) && nk a (P.at a b) && nk a (P.at a c) &&
      nk a (P.at a d) && decide (g < 2)
  | 7 => decide (a < 7) && decide (3 ≤ e) && decide (e < 7) && decide (1 ≤ b) && decide (b < c) && decide (c < 35) && nk a (P.at a b) && nk a (P.at a c) && decide (g < 2)
  | 8 => decide (3 ≤ e) && decide (e < 7) && decide (a < 7) && decide (1 ≤ b) && decide (b < 35) && nk a (P.at a b)
  | 9 => (Ang.combos 2 0 7).any fun L => L == [a, b]
  | 10 => decide (a < 7) && decide (a < b) && decide (b < c) && decide (c < d) && decide (d < 35) && nk a b && nk b c && nk c d
  | 11 => decide (a < 7) && decide (a < b) && decide (b < 35) && nk a b && decide (4 ≤ e) && decide (e < 6) && decide (b + e - 3 ≤ c) && decide (c < d) && decide (d < g) && decide (g < 35) && nk c d && nk d g
  | 12 => decide (a < 7) && decide (a < b) && decide (b < 35) && nk a b && decide (b + 3 ≤ c) && decide (c < d) && decide (d < e) && decide (e < 35) && nk c d && nk d e && nk e a
  | 13 => decide (a < 7) && decide (b < 35) && b != a && nk a b
  | 14 => decide (a < 7) && decide (b < 35) && b != a && nk a b && decide (c < 35) && c != a && c != b
  | 15 => true
  | 16 => decide (a < 7) && decide (b < 35) && b != a && nk b a
  | 17 => true
  | _ => false

theorem nk_iff {x y : Nat} : nk x y = true ↔ P.kn x y ≠ some false := by
  unfold nk
  rw [bne_iff_ne]

theorem mem_next {a b : Nat} : b ∈ P.next a ↔ a + 1 ≤ b ∧ b < 35 ∧ P.kn a b ≠ some false := by
  unfold Par.next
  rw [List.mem_filter, mem_rng, bne_iff_ne]
  exact ⟨fun h => ⟨h.1.1, h.1.2, h.2⟩, fun h => ⟨⟨h.1, h.2.1⟩, h.2.2⟩⟩

theorem mem_fr {z : Nat} : z ∈ P.free [] ↔ z < 35 := by
  rw [mem_free]
  exact ⟨fun h => h.1, fun h => ⟨h, by simp⟩⟩

theorem in_base {cl : List Int} (h : cl ∈ P.baseCl 2) : cl ∈ fiveAll := by
  unfold fiveAll
  rw [List.mem_append, List.mem_append]
  exact Or.inl (Or.inl h)

theorem in_edge {cl : List Int} (h : cl ∈ P.edgeCl []) : cl ∈ fiveAll := by
  unfold fiveAll
  rw [List.mem_append, List.mem_append]
  exact Or.inl (Or.inr h)

/-- **The clause of a descriptor in range is in the formula.** -/
theorem mem_fiveAll {f a b c d e g : Nat} (h : okD f a b c d e g = true) : cl f a b c d e g ∈ fiveAll := by
  unfold okD at h
  split at h
  · -- 2
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
    apply in_base
    simp only [Par.baseCl, List.mem_append]
    refine Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr ?_))))))))
    unfold Par.monoCl
    simp only [List.mem_flatMap, mem_rng, List.mem_cons, List.not_mem_nil, or_false]
    refine ⟨a, ⟨Nat.zero_le _, h1⟩, b, ⟨h2, h3⟩, ?_⟩
    rcases (by omega : g = 0 ∨ g = 1) with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr rfl
  · -- 3
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
    apply in_base
    simp only [Par.baseCl, List.mem_append]
    refine Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr ?_)))))))
    unfold Par.insCl
    simp only [List.mem_flatMap, List.mem_map, mem_rng]
    exact ⟨a, ⟨Nat.zero_le _, h1⟩, b, ⟨h2, (by omega : b < 35)⟩, c, ⟨h3, h4⟩, rfl⟩
  · -- 4
    simp only [Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq] at h
    obtain ⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩ := h
    apply in_base
    simp only [Par.baseCl, List.mem_append]
    refine Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr ?_))))))
    unfold Par.gpCl
    simp only [List.mem_flatMap, List.mem_map, mem_rng, List.mem_filter, bne_iff_ne, ne_eq, decide_eq_true_eq]
    have hb : ∀ x : Bool, x ∈ [true, false] := by decide
    exact ⟨a, ⟨Nat.zero_le _, h1⟩, b, ⟨⟨Nat.zero_le _, (by omega : b < 35)⟩, h5⟩, c, ⟨⟨⟨Nat.zero_le _, (by omega : c < 35)⟩, h6⟩, h2⟩, d, ⟨⟨⟨Nat.zero_le _, h4⟩, h7⟩, h3⟩,
      _, hb (Nat.testBit g 3), _, hb (Nat.testBit g 2), _, hb (Nat.testBit g 1), _, hb (Nat.testBit g 0), rfl⟩
  · -- 5
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := h
    apply in_base
    simp only [Par.baseCl, List.mem_append]
    refine Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr ?_)))))
    unfold Par.acycCl
    simp only [List.mem_flatMap, mem_rng, List.mem_cons, List.not_mem_nil, or_false]
    refine ⟨a, ⟨Nat.zero_le _, h1⟩, b, ⟨h2, (by omega : b < 35)⟩, c, ⟨h3, (by omega : c < 35)⟩, d, ⟨h4, h5⟩, ?_⟩
    rcases (by omega : g = 0 ∨ g = 1) with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr rfl
  · -- 6
    simp only [Bool.and_eq_true, decide_eq_true_eq, nk_iff] at h
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩, h11⟩ := h
    apply in_base
    simp only [Par.baseCl, List.mem_append]
    refine Or.inl (Or.inl (Or.inl (Or.inl (Or.inr ?_))))
    unfold Par.winCl
    simp only [List.mem_flatMap, List.mem_map, mem_rng, List.mem_filter, decide_eq_true_eq]
    have hb : ∀ x : Bool, x ∈ [true, false] := by decide
    exact ⟨g == 1, hb _, a, ⟨Nat.zero_le _, h1⟩, e, ⟨h2, h3⟩, b, mem_win.2 ⟨h4, (by omega : b < 35), h8⟩, c, ⟨mem_win.2 ⟨(by omega : 1 ≤ c), (by omega : c < 35), h9⟩, h5⟩,
      d, ⟨mem_win.2 ⟨(by omega : 1 ≤ d), h7, h10⟩, h6⟩, rfl⟩
  · -- 7
    simp only [Bool.and_eq_true, decide_eq_true_eq, nk_iff] at h
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩ := h
    apply in_base
    simp only [Par.baseCl, List.mem_append]
    refine Or.inl (Or.inl (Or.inl (Or.inr ?_)))
    unfold Par.endCl
    simp only [List.mem_flatMap, List.mem_map, mem_rng, List.mem_filter, decide_eq_true_eq]
    have hb : ∀ x : Bool, x ∈ [true, false] := by decide
    exact ⟨g == 1, hb _, a, ⟨Nat.zero_le _, h1⟩, e, ⟨h2, h3⟩, b, mem_win.2 ⟨h4, (by omega : b < 35), h7⟩, c, ⟨mem_win.2 ⟨(by omega : 1 ≤ c), h6, h8⟩, h5⟩, rfl⟩
  · -- 8
    simp only [Bool.and_eq_true, decide_eq_true_eq, nk_iff] at h
    obtain ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := h
    apply in_base
    simp only [Par.baseCl, List.mem_append]
    refine Or.inl (Or.inl (Or.inr ?_))
    unfold Par.combCl
    simp only [List.mem_flatMap, List.mem_map, mem_rng]
    exact ⟨e, ⟨h1, h2⟩, a, ⟨Nat.zero_le _, h3⟩, b, mem_win.2 ⟨h4, h5, h6⟩, rfl⟩
  · -- 9
    rw [List.any_eq_true] at h
    obtain ⟨L, hL, he⟩ := h
    obtain rfl : L = [a, b] := by simpa using he
    apply in_base
    simp only [Par.baseCl, List.mem_append]
    refine Or.inl (Or.inr ?_)
    unfold Par.symCl
    exact List.mem_map.2 ⟨[a, b], hL, rfl⟩
  · -- 10
    simp only [Bool.and_eq_true, decide_eq_true_eq, nk_iff] at h
    obtain ⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩ := h
    apply in_base
    simp only [Par.baseCl, List.mem_append]
    refine Or.inr ?_
    unfold Par.cycCl
    simp only [List.mem_flatMap, List.mem_append, List.mem_map, mem_rng]
    exact ⟨a, ⟨Nat.zero_le _, h1⟩, b, mem_next.2 ⟨h2, by omega, h6⟩, Or.inl (Or.inl ⟨c, mem_next.2 ⟨h3, by omega, h7⟩, d, mem_next.2 ⟨h4, h5, h8⟩, rfl⟩)⟩
  · -- 11
    simp only [Bool.and_eq_true, decide_eq_true_eq, nk_iff] at h
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩, h11⟩, h12⟩ := h
    apply in_base
    simp only [Par.baseCl, List.mem_append]
    refine Or.inr ?_
    unfold Par.cycCl
    simp only [List.mem_flatMap, List.mem_append, List.mem_map, mem_rng]
    exact ⟨a, ⟨Nat.zero_le _, h1⟩, b, mem_next.2 ⟨h2, h3, h4⟩, Or.inl (Or.inr ⟨e, ⟨h5, h6⟩, c, ⟨h7, (by omega : c < 35)⟩, d, mem_next.2 ⟨h8, by omega, h11⟩, g, mem_next.2 ⟨h9, h10, h12⟩, rfl⟩)⟩
  · -- 12
    simp only [Bool.and_eq_true, decide_eq_true_eq, nk_iff] at h
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩, h11⟩ := h
    apply in_base
    simp only [Par.baseCl, List.mem_append]
    refine Or.inr ?_
    unfold Par.cycCl
    simp only [List.mem_flatMap, List.mem_append, List.mem_map, mem_rng, List.mem_filter, bne_iff_ne, ne_eq]
    exact ⟨a, ⟨Nat.zero_le _, h1⟩, b, mem_next.2 ⟨h2, h3, h4⟩, Or.inr ⟨c, ⟨h5, (by omega : c < 35)⟩, d, mem_next.2 ⟨h6, by omega, h9⟩, e, ⟨mem_next.2 ⟨h7, h8, h10⟩, h11⟩, rfl⟩⟩
  · -- 13
    simp only [Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq, nk_iff] at h
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
    apply in_edge
    unfold Par.edgeCl
    simp only [List.mem_append, List.mem_flatMap, List.mem_cons, List.mem_filter, decide_eq_true_eq]
    exact Or.inl (Or.inl ⟨a, ⟨mem_fr.2 (by omega), h1⟩, b, mem_succ.2 ⟨mem_fr.2 h2, h3, h4⟩, Or.inl rfl⟩)
  · -- 14
    simp only [Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq, nk_iff] at h
    obtain ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩ := h
    apply in_edge
    unfold Par.edgeCl
    simp only [List.mem_append, List.mem_flatMap, List.mem_cons, List.mem_map, List.mem_filter, decide_eq_true_eq, Bool.and_eq_true, bne_iff_ne, ne_eq]
    exact Or.inl (Or.inl ⟨a, ⟨mem_fr.2 (by omega), h1⟩, b, mem_succ.2 ⟨mem_fr.2 h2, h3, h4⟩, Or.inr ⟨c, ⟨mem_fr.2 h5, h6, h7⟩, rfl⟩⟩)
  · -- 15
    apply in_edge
    unfold Par.edgeCl
    simp only [List.mem_append, List.mem_singleton]
    exact Or.inl (Or.inr rfl)
  · -- 16
    simp only [Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq, nk_iff] at h
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
    apply in_edge
    unfold Par.edgeCl
    simp only [List.mem_append, List.mem_flatMap, List.mem_map, List.mem_filter, decide_eq_true_eq, Bool.and_eq_true, bne_iff_ne, ne_eq]
    exact Or.inr ⟨a, ⟨mem_fr.2 (by omega), h1⟩, b, ⟨mem_fr.2 h2, h3, h4⟩, rfl⟩
  · -- 17
    unfold fiveAll
    rw [List.mem_append]
    right
    unfold Par.startCl
    exact List.mem_singleton.2 rfl
  · exact absurd h (by simp)

end Five
