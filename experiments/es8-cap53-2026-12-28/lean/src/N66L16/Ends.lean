import N66L16.Sem

/-!
# N66L16.Ends: N6 (reversal exchanges ends and starts), N7 (D = points that end a 5-cap and a 5-cup), N8
-/

namespace N66L16
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks N66E15 N66G15

theorem sepath5_iff {cup : ℕ → ℕ → ℕ → Bool} {col : Bool} {p u q : ℕ} : SEPath cup col p u q 5 ↔
    ∃ x1 x2, p < x1 ∧ x1 < x2 ∧ x2 < u ∧ u < q ∧ cup p x1 x2 = col ∧ cup x1 x2 u = col ∧ cup x2 u q = col :=
  ⟨sepath5, fun ⟨_, _, h1, h2, h3, h4, c1, c2, c3⟩ => .step (.step (.step (.two h1) h2 c1) h3 c2) h4 c3⟩

/-! ## N6 -/

theorem Reversed.symm {n : ℕ} {cup cup' : ℕ → ℕ → ℕ → Bool} (h : Reversed n cup cup') : Reversed n cup' cup := by
  intro i j k hij hjk hk
  rw [h (n - 1 - k) (n - 1 - j) (n - 1 - i) (by omega) (by omega) (by omega)]
  congr 1 <;> omega

theorem end_to_start {n : ℕ} {cup cup' : ℕ → ℕ → ℕ → Bool} (h : Reversed n cup cup') {v : ℕ} (hv : v < n) (col : Bool)
    (hp : ∃ p u, SEPath cup' col p u v 5) : ∃ u q, q < n ∧ SEPath cup col (n - 1 - v) u q 5 := by
  obtain ⟨p, u, hp⟩ := hp
  obtain ⟨x1, x2, h1, h2, h3, h4, c1, c2, c3⟩ := sepath5 hp
  rw [h _ _ _ (by omega) (by omega) (by omega)] at c1 c2 c3
  exact ⟨n - 1 - x1, n - 1 - p, by omega, sepath5_iff.2
    ⟨n - 1 - u, n - 1 - x2, by omega, by omega, by omega, by omega, c3, c2, c1⟩⟩

theorem start_to_end {n : ℕ} {cup cup' : ℕ → ℕ → ℕ → Bool} (h : Reversed n cup cup') {v : ℕ} (col : Bool)
    (hp : ∃ u q, q < n ∧ SEPath cup' col v u q 5) : ∃ p u, SEPath cup col p u (n - 1 - v) 5 := by
  obtain ⟨u, q, hq, hp⟩ := hp
  obtain ⟨x1, x2, h1, h2, h3, h4, c1, c2, c3⟩ := sepath5 hp
  rw [h _ _ _ (by omega) (by omega) (by omega)] at c1 c2 c3
  exact ⟨n - 1 - q, n - 1 - x1, sepath5_iff.2
    ⟨n - 1 - u, n - 1 - x2, by omega, by omega, by omega, by omega, c3, c2, c1⟩⟩

/-- **N6.** -/
theorem ends_reverse : ∀ n (cup cup' : ℕ → ℕ → ℕ → Bool), Reversed n cup cup' → ∀ v < n,
    (EndsBoth cup' v ↔ StartsBoth cup n (n - 1 - v)) ∧ (StartsBoth cup' n v ↔ EndsBoth cup (n - 1 - v)) := by
  intro n cup cup' h v hv
  have e : n - 1 - (n - 1 - v) = v := by omega
  refine ⟨⟨fun ⟨a, b⟩ => ⟨end_to_start h hv _ a, end_to_start h hv _ b⟩, fun ⟨a, b⟩ => ?_⟩,
    ⟨fun ⟨a, b⟩ => ⟨start_to_end h _ a, start_to_end h _ b⟩, fun ⟨a, b⟩ => ?_⟩⟩
  · have ha := start_to_end h.symm _ a
    have hb := start_to_end h.symm _ b
    rw [e] at ha hb
    exact ⟨ha, hb⟩
  · have ha := end_to_start h.symm (by omega) _ a
    have hb := end_to_start h.symm (by omega) _ b
    rw [e] at ha hb
    exact ⟨ha, hb⟩

/-! ## Bridge to the ranks -/

theorem ending_of_sepath {cup : ℕ → ℕ → ℕ → Bool} {col : Bool} {p u v k : ℕ} (h : SEPath cup col p u v k) :
    EndingPath cup col u v k := by
  induction h with
  | two h => exact .pair h
  | step _ h c ih => exact .step ih h c

theorem sepath_of_ending {cup : ℕ → ℕ → ℕ → Bool} {col : Bool} {u v k : ℕ} (h : EndingPath cup col u v k) :
    ∃ p, SEPath cup col p u v k := by
  induction h with
  | pair h => exact ⟨_, .two h⟩
  | step _ h c ih => exact ih.imp fun _ hp => .step hp h c

theorem avoids_of (M : Model) (col : Bool) : Avoids M.n M.cup col 6 := by
  cases col
  · exact M.noCap6
  · exact M.noCup6

/-- With no 6-path, a rank of at least 5 is a path of 5 points. -/
theorem ends5_iff_rank (M : Model) (col : Bool) {v : ℕ} (hv : v < M.n) :
    (∃ p u, SEPath M.cup col p u v 5) ↔ ∃ u < v, 5 ≤ rank M.cup col u v := by
  constructor
  · rintro ⟨p, u, h⟩
    exact ⟨u, h.last_lt, rank_ge (ending_of_sepath h)⟩
  · rintro ⟨u, huv, h⟩
    have h6 := rank_lt_of_avoids M.n M.cup col 6 (by omega) (avoids_of M col) u v huv hv
    have h5 : rank M.cup col u v = 5 := by omega
    obtain ⟨p, hp⟩ := sepath_of_ending (rank_attained M.cup col u v huv)
    rw [h5] at hp
    exact ⟨p, u, hp⟩

theorem ends_cup_iff (M : Model) {v : ℕ} (hv : v < M.n) :
    (∃ p u, SEPath M.cup true p u v 5) ↔ column M.cup v 0 = 4 := by
  rw [ends5_iff_rank M true hv]
  have h4 := column_le_four M hv 0
  have hi := column_ge_iff M.cup v 0 3
  constructor
  · rintro ⟨u, huv, h⟩
    have := hi.2 ⟨u, huv, (label_bounds6 M huv hv).1, by simp only [labels]; omega⟩
    omega
  · intro h
    obtain ⟨u, huv, _, h2⟩ := hi.1 (by omega)
    simp only [labels] at h2
    exact ⟨u, huv, by omega⟩

theorem ends_cap_iff (M : Model) {v : ℕ} (hv : v < M.n) :
    (∃ p u, SEPath M.cup false p u v 5) ↔ 1 ≤ column M.cup v 3 := by
  rw [ends5_iff_rank M false hv]
  have hi := column_ge_iff M.cup v 3 0
  constructor
  · rintro ⟨u, huv, h⟩
    exact hi.2 ⟨u, huv, by simp only [labels]; omega, (label_bounds6 M huv hv).2.2.1⟩
  · intro h
    obtain ⟨u, huv, h1, _⟩ := hi.1 h
    simp only [labels] at h1
    exact ⟨u, huv, by omega⟩

/-! ## N7, N8 -/

theorem mask_table : ∀ k : Fin 70,
    (dMask.testBit k.val = true ↔ (stateArr.getD k.val (0, 0, 0, 0)).1 = 4 ∧ 1 ≤ (stateArr.getD k.val (0, 0, 0, 0)).2.2.2) ∧
    (cMask.testBit k.val = true ↔ (stateArr.getD k.val (0, 0, 0, 0)).1 ≤ 3 ∧ (stateArr.getD k.val (0, 0, 0, 0)).2.2.2 = 0) := by
  decide +kernel

theorem profOf_getD (M : Model) {v : ℕ} (hv : v < M.n) :
    stateArr.getD (idxOf M.cup v) (0, 0, 0, 0) = profOf M.cup v := by
  have h := idxOf_lt M hv
  rw [← profOf_of_idxOf M hv]
  simp [stateArr, Array.getD, stateList_length, h]

theorem mask_point (M : Model) {v : ℕ} (hv : v < M.n) :
    (dMask.testBit (idxOf M.cup v) = true ↔ column M.cup v 0 = 4 ∧ 1 ≤ column M.cup v 3) ∧
    (cMask.testBit (idxOf M.cup v) = true ↔ column M.cup v 0 ≤ 3 ∧ column M.cup v 3 = 0) := by
  have h := mask_table ⟨idxOf M.cup v, idxOf_lt M hv⟩
  simp only [profOf_getD M hv] at h
  exact h

/-- **N7.** -/
theorem endsBoth_iff_D (M : Model) : ∀ v < M.n, EndsBoth M.cup v ↔ dMask.testBit (idxOf M.cup v) = true := by
  intro v hv
  rw [(mask_point M hv).1, EndsBoth, ends_cap_iff M hv, ends_cup_iff M hv]
  exact and_comm

/-- A point that ends a 5-path of one colour starts no 5-path of the other colour: the triple of the last two points and the
next one would extend one of the two to a 6-path. -/
theorem no_end_start (M : Model) (col : Bool) {v : ℕ} (he : ∃ p u, SEPath M.cup col p u v 5)
    (hs : ∃ u q, q < M.n ∧ SEPath M.cup (!col) v u q 5) : False := by
  obtain ⟨p, t, he⟩ := he
  obtain ⟨u, q, hq, hs⟩ := hs
  obtain ⟨x1, x2, h1, h2, h3, h4, c1, c2, c3⟩ := sepath5 hs
  have ht := he.last_lt
  by_cases hc : M.cup t v x1 = col
  · exact avoids_of M col v x1 (by omega) (.step (ending_of_sepath he) h1 hc)
  · have hc' : M.cup t v x1 = !col := by cases hx : M.cup t v x1 <;> cases col <;> simp_all
    exact avoids_of M (!col) u q hq
      (.step (.step (.step (.step (.pair ht) h1 hc') h2 c1) h3 c2) h4 c3)

/-- **N8.** -/
theorem startsBoth_C (M : Model) : ∀ v < M.n, StartsBoth M.cup M.n v → cMask.testBit (idxOf M.cup v) = true := by
  intro v hv ⟨hcap, hcup⟩
  rw [(mask_point M hv).2]
  have h1 : ¬ column M.cup v 0 = 4 := fun h => no_end_start M true ((ends_cup_iff M hv).2 h) hcap
  have h2 : ¬ 1 ≤ column M.cup v 3 := fun h => no_end_start M false ((ends_cap_iff M hv).2 h) hcup
  have h3 := column_le_four M hv 0
  omega

end N66L16

#print axioms N66L16.ends_reverse
#print axioms N66L16.endsBoth_iff_D
#print axioms N66L16.startsBoth_C
