import N857Geo.Model

/-!
# N857Geo.Owners: every point has one of the 56 states in `[1..3] × [1..5]`, distinct points have distinct states,
and states `0 = (0,0,0)` and `1 = (1,0,0)` are occupied when `n ≥ 2`.
-/

namespace N857Geo
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks N857Enc

theorem avoids_seven_of_five {n : ℕ} {cup : ℕ → ℕ → ℕ → Bool} {color : Bool}
    (h : Avoids n cup color 5) : Avoids n cup color 7 := by
  intro u v hv path
  obtain ⟨a, b, hb, hp⟩ := shorter_path path 5 (by omega) (by omega)
  exact h a b (by omega) hp

theorem label_bounds57 (M : Model) {u v : ℕ} (huv : u < v) (hv : v < M.n) :
    1 ≤ (labels M.cup u v).1 ∧ (labels M.cup u v).1 ≤ 3 ∧
    1 ≤ (labels M.cup u v).2 ∧ (labels M.cup u v).2 ≤ 5 := by
  have c := rank_lt_of_avoids M.n M.cup false 5 (by omega) M.noCap5 u v huv hv
  have q := rank_lt_of_avoids M.n M.cup true 7 (by omega) M.noCup7 u v huv hv
  have cl := (length_bounds (rank_attained M.cup false u v huv)).1
  have ql := (length_bounds (rank_attained M.cup true u v huv)).1
  simp only [labels]
  omega

theorem column_le_five (M : Model) {v : ℕ} (hv : v < M.n) (i : ℕ) : column M.cup v i ≤ 5 := by
  unfold column
  apply Finset.sup_le
  intro u hu
  have bd := label_bounds57 M (Finset.mem_range.mp hu) hv
  split_ifs <;> omega

theorem column_ge_three_eq_zero (M : Model) {v : ℕ} (hv : v < M.n) {i : ℕ} (hi : 3 ≤ i) :
    column M.cup v i = 0 := by
  apply Nat.eq_zero_of_le_zero
  unfold column
  apply Finset.sup_le
  intro u hu
  have bd := label_bounds57 M (Finset.mem_range.mp hu) hv
  split_ifs <;> omega

/-- Every nonincreasing triple `(a, b, c)` over `0..5` is in `stateList` (216 cases, kernel-checked). -/
def boxCheck56 : Bool :=
  (List.range 6).all fun a => (List.range 6).all fun b => (List.range 6).all fun c =>
    !(decide (b ≤ a) && decide (c ≤ b)) || stateList.any (fun p => decide (p = ((a, b, c) : Prof)))

theorem boxCheck56_true : boxCheck56 = true := by decide +kernel

theorem mem_stateList_of_bounds (a : ℕ) (ha : a < 6) (b : ℕ) (hb : b < 6) (c : ℕ) (hc : c < 6)
    (h1 : b ≤ a) (h2 : c ≤ b) : ((a, b, c) : Prof) ∈ stateList := by
  have h := boxCheck56_true
  unfold boxCheck56 at h
  have h := List.all_eq_true.1 h a (List.mem_range.2 ha)
  have h := List.all_eq_true.1 h b (List.mem_range.2 hb)
  have h := List.all_eq_true.1 h c (List.mem_range.2 hc)
  simp only [h1, h2, decide_true, Bool.and_self, Bool.not_true, Bool.false_or] at h
  obtain ⟨p, hp, he⟩ := List.any_eq_true.1 h
  rw [← of_decide_eq_true he]
  exact hp

theorem profOf_mem (M : Model) {v : ℕ} (hv : v < M.n) : profOf M.cup v ∈ stateList := by
  have anti := column_antitone M.cup v
  apply mem_stateList_of_bounds _ (by have := column_le_five M hv 0; omega)
    _ (by have := column_le_five M hv 1; omega)
    _ (by have := column_le_five M hv 2; omega)
  · exact anti (show 0 ≤ 1 by omega)
  · exact anti (show 1 ≤ 2 by omega)

theorem idxOf_lt (M : Model) {v : ℕ} (hv : v < M.n) : idxOf M.cup v < 56 := by
  rw [← stateList_length]
  exact List.idxOf_lt_length_of_mem (profOf_mem M hv)

theorem profOf_of_idxOf (M : Model) {v : ℕ} (hv : v < M.n) :
    stateList[idxOf M.cup v]'(by rw [stateList_length]; exact idxOf_lt M hv) = profOf M.cup v :=
  EncB.getElem_idxOf _

theorem prof_idxOf (M : Model) {v : ℕ} (hv : v < M.n) :
    prof ⟨idxOf M.cup v, idxOf_lt M hv⟩ = profOf M.cup v := by
  unfold prof stateArr
  rw [Array.getD_eq_getD_getElem?, List.getElem?_toArray,
    List.getElem?_eq_getElem (by rw [stateList_length]; exact idxOf_lt M hv), Option.getD_some]
  exact profOf_of_idxOf M hv

/-- **Distinct points have distinct states.** -/
theorem idxOf_injective (M : Model) {u v : ℕ} (hu : u < M.n) (hv : v < M.n)
    (h : idxOf M.cup u = idxOf M.cup v) : u = v := by
  have hp : profOf M.cup u = profOf M.cup v := by
    rw [← profOf_of_idxOf M hu, ← profOf_of_idxOf M hv]
    simp only [h]
  simp only [profOf, Prod.mk.injEq] at hp
  obtain ⟨h0, h1, h2⟩ := hp
  have h3 : column M.cup u 3 = column M.cup v 3 := by
    rw [column_ge_three_eq_zero M hu (by omega), column_ge_three_eq_zero M hv (by omega)]
  have h4 : column M.cup u 4 = column M.cup v 4 := by
    rw [column_ge_three_eq_zero M hu (by omega), column_ge_three_eq_zero M hv (by omega)]
  have hinj := balancedState_injective M.n M.cup (avoids_seven_of_five M.noCap5) M.noCup7
  have := @hinj ⟨u, hu⟩ ⟨v, hv⟩ (by
    apply Subtype.ext
    funext i
    apply Fin.ext
    simp only [balancedState]
    fin_cases i
    · exact h0
    · exact h1
    · exact h2
    · exact h3
    · exact h4)
  exact congrArg Fin.val this

/-- Point `0` has state `0 = (0, 0, 0)`. -/
theorem idxOf_zero (M : Model) : idxOf M.cup 0 = 0 := by
  have hc : ∀ i, column M.cup 0 i = 0 := fun i => by simp [column]
  have hp : profOf M.cup 0 = (0, 0, 0) := by simp [profOf, hc]
  unfold idxOf
  rw [hp]
  decide

/-- Point `1` has state `1 = (1, 0, 0)`. -/
theorem idxOf_one (M : Model) : idxOf M.cup 1 = 1 := by
  have hrank : ∀ col, rank M.cup col 0 1 = 2 := fun col => by
    have hge : 2 ≤ rank M.cup col 0 1 := rank_ge (EndingPath.pair (by omega : 0 < 1))
    have h := rank_attained M.cup col 0 1 (by omega)
    generalize hr : rank M.cup col 0 1 = r at h hge
    cases h with
    | pair _ => rfl
    | step p _ _ =>
      have := (length_bounds p).2.2
      omega
  have hlab : labels M.cup 0 1 = (1, 1) := by
    simp [labels, hrank false, hrank true]
  have hc0 : column M.cup 1 0 = 1 := by
    simp [column, Finset.range_one, hlab]
  have hc1 : column M.cup 1 1 = 0 := by
    simp [column, Finset.range_one, hlab]
  have hc2 : column M.cup 1 2 = 0 := by
    simp [column, Finset.range_one, hlab]
  have hp : profOf M.cup 1 = (1, 0, 0) := by simp [profOf, hc0, hc1, hc2]
  unfold idxOf
  rw [hp]
  decide

theorem occ_zero (M : Model) (hn : 1 ≤ M.n) : M.occ ⟨0, by decide⟩ :=
  ⟨0, by omega, idxOf_zero M⟩

theorem occ_one (M : Model) (hn : 2 ≤ M.n) : M.occ ⟨1, by decide⟩ :=
  ⟨1, by omega, idxOf_one M⟩

end N857Geo
