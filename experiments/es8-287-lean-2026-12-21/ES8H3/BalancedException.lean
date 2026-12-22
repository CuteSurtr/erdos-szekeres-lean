import ES8H3.LockDisjoint
import ErdosSzekeres.Omission.Partition

/-!
# Analytic `5 × 5` Balanced Exception Bound and Universal Exchange Inequality

Purely analytic (zero `decide +kernel` catalog lookups!) formalization of:
1. The incoming `5 × 5` Ferrers diagram `inWord55` on any balanced configuration `z : Configuration m`.
2. The 70 shifted ordinary rows `balRows : Finset (Finset (Fin 10))` (`C ∈ interior55.powersetCard 4`):
   every row holds at most 7 vertices (`bal_row_card_le_seven`) via the one-step edge criterion
   `x_u(m) < α ≤ x_v(m)` and `hasConvexNGon_of_positive_cycle`.
3. Exact row multiplicities `(5, 5, 1, 1)` on the four corner sectors (`(T,T), (F,F), (F,T), (T,F)`),
   giving `5 * m + 4 * (initPrivP z \ initPrivE z).card ≤ 490 + 8 * u` for every `N66Bound u`.
4. Combining with `ErdosSzekeres.Omission.Partition` (`X = H ⊔ D`) and `Z = (H ∪ E0 ∪ M) \ L0`,
   proves the universal exchange inequality (zero `D_max`, zero Baek!):
     `10 * T ≤ 490 + 8 * u + (lockSet c nc noOct).card + 5 * ε + 5 * δ`.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
  ErdosSzekeres.Omission.Subsets ErdosSzekeres.Omission.SlopePartition
  ErdosSzekeres.Omission.Partition ErdosSzekeres.Omission.MinimumSlope
  L13.WordDeletion ES301Rows

namespace ES8H3

section BalancedDiagram55

variable {m : ℕ}

private noncomputable def inCol55 (z : Configuration m) (v : Fin m) (i : ℕ) : ℕ := by
  classical
  exact ((Finset.range 6).filter fun y =>
    y = 0 ∨ StateInterface.Incoming (ActualRanks.labels z.cup) v.val (i + 1, y)).max'
    ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩

private theorem inCol55_le_five (z : Configuration m) (v : Fin m) (i : ℕ) :
    inCol55 z v i ≤ 5 := by
  classical
  unfold inCol55
  set s := (Finset.range 6).filter fun y =>
    y = 0 ∨ StateInterface.Incoming (ActualRanks.labels z.cup) v.val (i + 1, y)
  have hne : s.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩
  exact Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp (Finset.max'_mem s hne)).1)

private theorem inCol55_iff (z : Configuration m) (v : Fin m) (i y : ℕ)
    (hy1 : 1 ≤ y) (hy5 : y ≤ 5) :
    StateInterface.Incoming (ActualRanks.labels z.cup) v.val (i + 1, y) ↔ y ≤ inCol55 z v i := by
  classical
  constructor
  · intro h
    unfold inCol55
    exact Finset.le_max' _ y (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inr h⟩)
  · intro hle
    unfold inCol55 at hle
    set s := (Finset.range 6).filter fun y =>
      y = 0 ∨ StateInterface.Incoming (ActualRanks.labels z.cup) v.val (i + 1, y)
    have hne : s.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩
    have hm := Finset.max'_mem s hne
    rcases (Finset.mem_filter.mp hm).2 with h0 | ⟨u, huv, h1, h2⟩
    · change y ≤ s.max' hne at hle; omega
    · exact ⟨u, huv, h1, le_trans hle h2⟩

private theorem inCol55_antitone (z : Configuration m) (v : Fin m) : Antitone (inCol55 z v) := by
  classical
  intro i j hij
  change inCol55 z v j ≤ inCol55 z v i
  unfold inCol55
  set sj := (Finset.range 6).filter fun y =>
    y = 0 ∨ StateInterface.Incoming (ActualRanks.labels z.cup) v.val (j + 1, y)
  have hnej : sj.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩
  have hm := Finset.max'_mem sj hnej
  apply Finset.le_max'
  refine Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hm).1, ?_⟩
  rcases (Finset.mem_filter.mp hm).2 with h0 | ⟨u, huv, h1, h2⟩
  · exact Or.inl h0
  · exact Or.inr ⟨u, huv, by omega, h2⟩

noncomputable def inWord55 (z : Configuration m) (v : Fin m) : List Bool :=
  L13.Boundary.path 5 5 (inCol55 z v)

noncomputable def inBit55 (z : Configuration m) (v : Fin m) (k : Fin 10) : Bool :=
  (inWord55 z v).getD k.val false

noncomputable def inTrueSet55 (z : Configuration m) (v : Fin m) : Finset (Fin 10) := by
  classical exact Finset.univ.filter fun k => inBit55 z v k = true

theorem inWord55_counts (z : Configuration m) (v : Fin m) :
    (inWord55 z v).count true = 5 ∧ (inWord55 z v).count false = 5 :=
  L13.Boundary.counts 5 5 (inCol55 z v) (inCol55_antitone z v) (inCol55_le_five z v 0)

theorem inWord55_length (z : Configuration m) (v : Fin m) : (inWord55 z v).length = 10 :=
  list_length_of_counts _ 5 5 (inWord55_counts z v).1 (inWord55_counts z v).2

theorem inBit55_ofFn (z : Configuration m) (v : Fin m) : List.ofFn (inBit55 z v) = inWord55 z v := by
  apply List.ext_getElem
  · simp [inWord55_length]
  · intro k h h'; simp only [List.getElem_ofFn, inBit55, List.getD_eq_getElem _ _ h']

theorem inTrueSet55_card (z : Configuration m) (v : Fin m) : (inTrueSet55 z v).card = 5 := by
  classical
  have h := countP_ofFn (inBit55 z v) (· == true)
  rw [inBit55_ofFn, ← List.count_eq_countP, (inWord55_counts z v).1] at h
  simpa [inTrueSet55] using h.symm

theorem inWord55_admissible (z : Configuration m) (nc : ¬ z.HasCap 7) (nu : ¬ z.HasCup 7) :
    Admissible (· < ·) (fun u v w : Fin m => z.cup u v w = false)
      (fun u v w : Fin m => z.cup u v w = true) (inWord55 z) 5 5
      (fun u v => ActualRanks.labels z.cup u.val v.val) := by
  have avCap : Avoids m z.cup false 7 :=
    avoids_of_no_cap m 7 z.cup fun h => nc (ListGeometry.hasCap_of_list z h)
  have avCup : Avoids m z.cup true 7 :=
    avoids_of_no_cup m 7 z.cup fun h => nu (ListGeometry.hasCup_of_list z h)
  have inc := ActualRanks.labels_increasing m z.cup
  refine ⟨inWord55_counts z, ?_, fun {u v w} uv vw => (inc u.val v.val w.val uv vw w.isLt).1,
    fun {u v w} uv vw => (inc u.val v.val w.val uv vw w.isLt).2⟩
  intro u v uv
  let lbl := ActualRanks.labels z.cup u.val v.val
  have hc := rank_lt_of_avoids m z.cup false 7 (by omega) avCap u.val v.val uv v.isLt
  have hq := rank_lt_of_avoids m z.cup true 7 (by omega) avCup u.val v.val uv v.isLt
  have cl := (length_bounds (rank_attained z.cup false u.val v.val uv)).1
  have ql := (length_bounds (rank_attained z.cup true u.val v.val uv)).1
  have ha : 0 < lbl.1 := by simp only [lbl, ActualRanks.labels]; omega
  have hA : lbl.1 ≤ 5 := by simp only [lbl, ActualRanks.labels]; omega
  have hb : 0 < lbl.2 := by simp only [lbl, ActualRanks.labels]; omega
  have hB : lbl.2 ≤ 5 := by simp only [lbl, ActualRanks.labels]; omega
  have adm := actual_incoming_admissible m z.cup u.val v.val uv v.isLt
  have idx : lbl.1 - 1 + 1 = lbl.1 := by omega
  have eq (w : Fin m) : StateInterface.Incoming (ActualRanks.labels z.cup) w.val lbl ↔
      lbl.1 ≤ x (inWord55 z w) (lbl.1 + 5 - lbl.2) := by
    rw [inWord55, L13.Boundary.cell (inCol55_antitone z w) (inCol55_le_five z w 0) ha hA hB]
    simpa only [idx, Prod.mk.eta] using inCol55_iff z w (lbl.1 - 1) lbl.2 hb hB
  exact ⟨ha, hA, hb, hB, Nat.lt_of_not_ge (fun h => adm.2 ((eq u).mpr h)), (eq v).mp adm.1⟩

private theorem endingPath_drop_first {c : ℕ → ℕ → ℕ → Bool} {color : Bool} {u v k : ℕ}
    (hp : ActualRanks.EndingPath c color u v k) (hk : 3 ≤ k) :
    ActualRanks.EndingPath c color u v (k - 1) := by
  induction hp with
  | pair _ => omega
  | @step a b d k' hp' hbd hcol ih =>
    by_cases hk' : k' = 2
    · subst hk'; exact .pair hbd
    · have hk2 := (ActualRanks.length_bounds hp').1
      have hsub := ih (by omega)
      simpa [show k' + 1 - 1 = k' - 1 + 1 by omega] using
        ActualRanks.EndingPath.step hsub hbd hcol

private theorem endingPath_le {c : ℕ → ℕ → ℕ → Bool} {color : Bool} {u v k len : ℕ}
    (hp : ActualRanks.EndingPath c color u v k) (hlen : 2 ≤ len) (hle : len ≤ k) :
    ActualRanks.EndingPath c color u v len := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hle
  induction d with
  | zero => simpa using hp
  | succ d ih =>
    exact ih (by simpa [Nat.add_assoc] using endingPath_drop_first hp (by omega)) (by omega)

/-- Corner bit 0: `0 ∈ inTrueSet55 z v ↔ v ends a 6-cup in z`. -/
theorem zero_mem_inTrueSet55_iff (z : Configuration m) (v : Fin m) :
    (0 : Fin 10) ∈ inTrueSet55 z v ↔ ∃ u, ActualRanks.EndingPath z.cup true u v.val 6 := by
  classical
  have hbit : (0 : Fin 10) ∈ inTrueSet55 z v ↔ 1 ≤ x (inWord55 z v) 1 := by
    simp only [inTrueSet55, Finset.mem_filter, Finset.mem_univ, true_and]
    rw [← inBit55_ofFn, x_ofFn]
    have hf : (Finset.univ.filter fun k : Fin 10 => k.val < 1 ∧ inBit55 z v k = true) =
        if inBit55 z v 0 = true then {0} else ∅ := by
      ext k
      by_cases h0 : k = 0
      · subst h0; cases hb : inBit55 z v 0 <;> simp [hb]
      · have hk : ¬ k.val < 1 := by omega
        cases inBit55 z v 0 <;> simp [h0]
    rw [hf]
    cases inBit55 z v 0 <;> simp
  have hcell := L13.Boundary.cell (inCol55_antitone z v) (inCol55_le_five z v 0)
    (show 0 < 1 by omega) (show 1 ≤ 5 by omega) (show 5 ≤ 5 by omega)
  have hinc : StateInterface.Incoming (ActualRanks.labels z.cup) v.val (1, 5) ↔
      ∃ u, ActualRanks.EndingPath z.cup true u v.val 6 := by
    constructor
    · rintro ⟨u, huv, _, h2⟩
      simp only [ActualRanks.labels] at h2
      have hpa := ActualRanks.rank_attained z.cup true u v.val huv
      exact ⟨u, endingPath_le hpa (by omega) (by omega)⟩
    · rintro ⟨u, hp⟩
      have huv := (ActualRanks.length_bounds hp).2.2
      have r1 := (ActualRanks.length_bounds (ActualRanks.rank_attained z.cup false u v.val huv)).1
      have r2 := ActualRanks.rank_ge hp
      exact ⟨u, huv, by simp only [ActualRanks.labels]; omega, by simp only [ActualRanks.labels]; omega⟩
  rw [hbit, inWord55,
    show x (L13.Boundary.path 5 5 (inCol55 z v)) 1 = x (L13.Boundary.path 5 5 (inCol55 z v)) (1 + 5 - 5) from rfl,
    hcell, ← inCol55_iff z v 0 5 (by omega) (by omega)]
  exact hinc

/-- Corner bit 9: `9 ∉ inTrueSet55 z v ↔ v ends a 6-cap in z`. -/
theorem nine_not_mem_inTrueSet55_iff (z : Configuration m) (v : Fin m) :
    (9 : Fin 10) ∉ inTrueSet55 z v ↔ ∃ u, ActualRanks.EndingPath z.cup false u v.val 6 := by
  classical
  have hbit : (9 : Fin 10) ∉ inTrueSet55 z v ↔ 5 ≤ x (inWord55 z v) 9 := by
    simp only [inTrueSet55, Finset.mem_filter, Finset.mem_univ, true_and]
    rw [← inBit55_ofFn, x_ofFn]
    have hsplit : (Finset.univ.filter fun k : Fin 10 => k.val < 9 ∧ inBit55 z v k = true) =
        (inTrueSet55 z v).erase 9 := by
      ext k; simp only [inTrueSet55, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_erase]
      constructor
      · rintro ⟨hlt, hb⟩; exact ⟨fun h => by subst h; omega, hb⟩
      · rintro ⟨hne, hb⟩; exact ⟨by have := k.isLt; omega, hb⟩
    rw [hsplit]
    have hc := inTrueSet55_card z v
    by_cases h9 : (9 : Fin 10) ∈ inTrueSet55 z v
    · rw [Finset.card_erase_of_mem h9, hc]
      have hb : inBit55 z v 9 = true := (Finset.mem_filter.mp h9).2
      simp [hb]
    · rw [Finset.erase_eq_of_notMem h9, hc]
      have hb : ¬ inBit55 z v 9 = true := fun h => h9 (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩)
      simp [hb]
  have hcell := L13.Boundary.cell (inCol55_antitone z v) (inCol55_le_five z v 0)
    (show 0 < 5 by omega) (show 5 ≤ 5 by omega) (show 1 ≤ 5 by omega)
  have hinc : StateInterface.Incoming (ActualRanks.labels z.cup) v.val (5, 1) ↔
      ∃ u, ActualRanks.EndingPath z.cup false u v.val 6 := by
    constructor
    · rintro ⟨u, huv, h1, _⟩
      simp only [ActualRanks.labels] at h1
      have hpa := ActualRanks.rank_attained z.cup false u v.val huv
      exact ⟨u, endingPath_le hpa (by omega) (by omega)⟩
    · rintro ⟨u, hp⟩
      have huv := (ActualRanks.length_bounds hp).2.2
      have r1 := ActualRanks.rank_ge hp
      have r2 := (ActualRanks.length_bounds (ActualRanks.rank_attained z.cup true u v.val huv)).1
      exact ⟨u, huv, by simp only [ActualRanks.labels]; omega, by simp only [ActualRanks.labels]; omega⟩
  rw [hbit, inWord55,
    show x (L13.Boundary.path 5 5 (inCol55 z v)) 9 = x (L13.Boundary.path 5 5 (inCol55 z v)) (5 + 5 - 1) from rfl,
    hcell, ← inCol55_iff z v 4 1 (by omega) (by omega)]
  exact hinc

/-! ### The 70 Shifted Ordinary Rows on `5 × 5` (Pure Analytic Proof!) -/

def interior55 : Finset (Fin 10) := ((Finset.univ : Finset (Fin 10)).erase 0).erase 9

def balRows : Finset (Finset (Fin 10)) := interior55.powersetCard 4

theorem interior55_card : interior55.card = 8 := by decide

theorem balRows_card : balRows.card = 70 := by
  rw [balRows, Finset.card_powersetCard, interior55_card]; decide

def inBalRow (z : Configuration m) (C : Finset (Fin 10)) (v : Fin m) : Prop :=
  C ⊆ inTrueSet55 z v ∨ inTrueSet55 z v ⊆ insert 0 (insert 9 C)

noncomputable def balRowSet (z : Configuration m) (C : Finset (Fin 10)) : Finset (Fin m) := by
  classical exact Finset.univ.filter (inBalRow z C)

private theorem x_inWord55_eq (z : Configuration m) (v : Fin m) (k : ℕ) :
    x (inWord55 z v) k = ((inTrueSet55 z v).filter fun i : Fin 10 => i.val < k).card := by
  classical
  rw [← inBit55_ofFn, x_ofFn]
  congr 1; ext i; simp [inTrueSet55, and_comm]

private def rowPrefix (C : Finset (Fin 10)) (k : ℕ) : ℕ :=
  (C.filter fun i : Fin 10 => i.val < k).card

/-- **One-step structure (Lemma 2.1):** For `C ∈ balRows`, `v ∈ balRowSet z C`, and `1 ≤ k ≤ 9`,
`x (inWord55 z v) k = rowPrefix C k + f_v(k)` with `f_v(k) ∈ {0, 1}`. -/
private theorem bal_row_x_decomp (z : Configuration m) {C : Finset (Fin 10)} (hC : C ∈ balRows)
    (v : Fin m) (hv : inBalRow z C v) :
    (inTrueSet55 z v = insert 9 C ∧ ∀ k, 1 ≤ k → k ≤ 9 → x (inWord55 z v) k = rowPrefix C k) ∨
    (inTrueSet55 z v = insert 0 C ∧ ∀ k, 1 ≤ k → k ≤ 9 → x (inWord55 z v) k = rowPrefix C k + 1) ∨
    (∃ j ∈ interior55, j ∉ C ∧ inTrueSet55 z v = insert j C ∧
      ∀ k, 1 ≤ k → k ≤ 9 → x (inWord55 z v) k = rowPrefix C k + if j.val < k then 1 else 0) ∨
    (∃ p ∈ C, inTrueSet55 z v = (insert 0 (insert 9 C)).erase p ∧
      ∀ k, 1 ≤ k → k ≤ 9 → x (inWord55 z v) k = rowPrefix C k + if k ≤ p.val then 1 else 0) := by
  classical
  have ⟨hCi, hCc⟩ := Finset.mem_powersetCard.mp hC
  have h0C : (0 : Fin 10) ∉ C := fun h => by have := hCi h; simp [interior55] at this
  have h9C : (9 : Fin 10) ∉ C := fun h => by have := hCi h; simp [interior55] at this
  have hTc : (inTrueSet55 z v).card = 5 := inTrueSet55_card z v
  rcases hv with hCsub | hTsub
  · have hsc : ((inTrueSet55 z v) \ C).card = 1 := by rw [Finset.card_sdiff_of_subset hCsub, hTc, hCc]
    obtain ⟨j, hj⟩ := Finset.card_eq_one.mp hsc
    have hjM : j ∈ (inTrueSet55 z v) \ C := hj ▸ Finset.mem_singleton_self j
    have hjC : j ∉ C := (Finset.mem_sdiff.mp hjM).2
    have hTeq : inTrueSet55 z v = insert j C := by
      have := Finset.sdiff_union_of_subset hCsub
      rw [hj, Finset.singleton_union] at this; exact this.symm
    have hx_ins (k : ℕ) : x (inWord55 z v) k =
        rowPrefix C k + if j.val < k then 1 else 0 := by
      rw [x_inWord55_eq, hTeq, Finset.filter_insert, rowPrefix]
      split_ifs with hjk
      · rw [Finset.card_insert_of_notMem (fun h => hjC (Finset.mem_filter.mp h).1)]
      · omega
    by_cases hj9 : j = 9
    · left; refine ⟨hj9 ▸ hTeq, fun k _ hk9 => ?_⟩
      rw [hx_ins k, hj9]; simp [show ¬ (9 : ℕ) < k by omega]
    · by_cases hj0 : j = 0
      · right; left; refine ⟨hj0 ▸ hTeq, fun k hk1 _ => ?_⟩
        rw [hx_ins k, hj0]; simp [show (0 : ℕ) < k by omega]
      · right; right; left
        refine ⟨j, by simp [interior55, hj0, hj9], hjC, hTeq, fun k _ _ => hx_ins k⟩
  · set E := insert (0 : Fin 10) (insert 9 C)
    have hEc : E.card = 6 := by
      rw [Finset.card_insert_of_notMem (by simp [h0C]),
        Finset.card_insert_of_notMem h9C, hCc]
    have hsc : (E \ inTrueSet55 z v).card = 1 := by rw [Finset.card_sdiff_of_subset hTsub, hEc, hTc]
    obtain ⟨p, hp⟩ := Finset.card_eq_one.mp hsc
    have hpM : p ∈ E \ inTrueSet55 z v := hp ▸ Finset.mem_singleton_self p
    have hpE : p ∈ E := (Finset.mem_sdiff.mp hpM).1
    have hTeq : inTrueSet55 z v = E.erase p := by
      ext y; simp only [Finset.mem_erase]
      constructor
      · intro hy; exact ⟨fun h => (Finset.mem_sdiff.mp hpM).2 (h ▸ hy), hTsub hy⟩
      · rintro ⟨hne, hyE⟩
        by_contra hyT
        have : y ∈ E \ inTrueSet55 z v := Finset.mem_sdiff.mpr ⟨hyE, hyT⟩
        rw [hp, Finset.mem_singleton] at this; exact hne this
    by_cases hp0 : p = 0
    · left
      have hTeq' : inTrueSet55 z v = insert 9 C := by
        rw [hTeq, hp0]; exact Finset.erase_insert (by simp [h0C])
      refine ⟨hTeq', fun k _ hk9 => ?_⟩
      rw [x_inWord55_eq, hTeq', Finset.filter_insert, rowPrefix]
      simp [show ¬ (9 : ℕ) < k by omega]
    · by_cases hp9 : p = 9
      · right; left
        have hTeq' : inTrueSet55 z v = insert 0 C := by
          ext y; rw [hTeq, hp9]
          simp only [E, Finset.mem_erase, Finset.mem_insert]
          constructor
          · rintro ⟨hne9, rfl | rfl | hyC⟩
            · exact Or.inl rfl
            · exact absurd rfl hne9
            · exact Or.inr hyC
          · rintro (rfl | hyC)
            · exact ⟨by decide, Or.inl rfl⟩
            · exact ⟨fun h => h9C (h ▸ hyC), Or.inr (Or.inr hyC)⟩
        refine ⟨hTeq', fun k hk1 _ => ?_⟩
        rw [x_inWord55_eq, hTeq', Finset.filter_insert, rowPrefix, if_pos (by omega),
          Finset.card_insert_of_notMem (fun h => h0C (Finset.mem_filter.mp h).1)]
      · right; right; right
        have hpC : p ∈ C := by simp [E, hp0, hp9] at hpE; exact hpE
        refine ⟨p, hpC, hTeq, fun k hk1 hk9 => ?_⟩
        rw [x_inWord55_eq, hTeq, rowPrefix]
        have hflt : (E.erase p).filter (fun i : Fin 10 => i.val < k) =
            (insert 0 (C.filter fun i : Fin 10 => i.val < k)).erase p := by
          ext y
          simp only [E, Finset.mem_filter, Finset.mem_erase, Finset.mem_insert]
          constructor
          · rintro ⟨⟨hne, rfl | rfl | hyC⟩, hyk⟩
            · exact ⟨hne, Or.inl rfl⟩
            · exact absurd hyk (by omega)
            · exact ⟨hne, Or.inr ⟨hyC, hyk⟩⟩
          · rintro ⟨hne, rfl | ⟨hyC, hyk⟩⟩
            · exact ⟨⟨hne, Or.inl rfl⟩, by omega⟩
            · exact ⟨⟨hne, Or.inr (Or.inr hyC)⟩, hyk⟩
        rw [hflt]
        have h0not : (0 : Fin 10) ∉ C.filter (fun i : Fin 10 => i.val < k) :=
          fun h => h0C (Finset.mem_filter.mp h).1
        by_cases hpk : p.val < k
        · have hpIn : p ∈ insert (0 : Fin 10) (C.filter fun i : Fin 10 => i.val < k) :=
            Finset.mem_insert_of_mem (Finset.mem_filter.mpr ⟨hpC, hpk⟩)
          rw [Finset.card_erase_of_mem hpIn, Finset.card_insert_of_notMem h0not]
          simp [show ¬ k ≤ p.val by omega]
        · have hpNot : p ∉ insert (0 : Fin 10) (C.filter fun i : Fin 10 => i.val < k) := by
            simp [hp0, hpk]
          rw [Finset.erase_eq_of_notMem hpNot, Finset.card_insert_of_notMem h0not]
          simp [show k ≤ p.val by omega]

/-- **Middle-vertex orientation rule (Lemma 2.3)** for any `u < v < w` in a `5 × 5` shifted row:
red middle (`0 ∉ T(v)`) gives a cup, blue middle (`0 ∈ T(v)`) gives a cap! -/
private theorem bal_row_middle_color (z : Configuration m) (nc : ¬ z.HasCap 7) (nu : ¬ z.HasCup 7)
    {C : Finset (Fin 10)} (hC : C ∈ balRows) {u v w : Fin m}
    (huv : u < v) (hvw : v < w) (hu : inBalRow z C u) (hv : inBalRow z C v) (hw : inBalRow z C w) :
    ((0 : Fin 10) ∉ inTrueSet55 z v → z.cup u.val v.val w.val = true) ∧
    ((0 : Fin 10) ∈ inTrueSet55 z v → z.cup u.val v.val w.val = false) := by
  classical
  have adm := inWord55_admissible z nc nu
  have e1 := adm.edge huv
  have e2 := adm.edge hvw
  set lbl1 := ActualRanks.labels z.cup u.val v.val
  set lbl2 := ActualRanks.labels z.cup v.val w.val
  set k1 := lbl1.1 + 5 - lbl1.2
  set k2 := lbl2.1 + 5 - lbl2.2
  have hk1 : 1 ≤ k1 ∧ k1 ≤ 9 := by have := e1.xpos; have := e1.xbound; have := e1.ypos; have := e1.ybound; omega
  have hk2 : 1 ≤ k2 ∧ k2 ≤ 9 := by have := e2.xpos; have := e2.xbound; have := e2.ypos; have := e2.ybound; omega
  have hmono : ∀ a b, a ≤ b → rowPrefix C a ≤ rowPrefix C b := fun a b hab =>
    Finset.card_le_card (fun i hi => Finset.mem_filter.mpr
      ⟨(Finset.mem_filter.mp hi).1, lt_of_lt_of_le (Finset.mem_filter.mp hi).2 hab⟩)
  have hlip : ∀ a b, a ≤ b → rowPrefix C b - rowPrefix C a ≤ b - a := by
    intro a b hab
    have hsub : C.filter (fun i : Fin 10 => i.val < a) ⊆ C.filter (fun i : Fin 10 => i.val < b) :=
      fun i hi => Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hi).1, lt_of_lt_of_le (Finset.mem_filter.mp hi).2 hab⟩
    have hdiff_sub : ((C.filter fun i : Fin 10 => i.val < b) \ (C.filter fun i : Fin 10 => i.val < a)).image Fin.val
        ⊆ Finset.Ico a b := by
      intro x hx
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hx
      have ⟨h1, h2⟩ := Finset.mem_sdiff.mp hi
      have hiC := (Finset.mem_filter.mp h1).1
      have hib := (Finset.mem_filter.mp h1).2
      have hia : ¬ i.val < a := fun h => h2 (Finset.mem_filter.mpr ⟨hiC, h⟩)
      exact Finset.mem_Ico.mpr ⟨by omega, hib⟩
    have hsd := Finset.card_sdiff_of_subset hsub
    have hle := Finset.card_le_card hdiff_sub
    rw [Finset.card_image_of_injective _ Fin.val_injective, Nat.card_Ico] at hle
    rw [rowPrefix, rowPrefix]
    omega
  -- Bounds `rowPrefix C k ≤ x_u k ≤ rowPrefix C k + 1` for every vertex in the row
  have hbounds : ∀ (q : Fin m), inBalRow z C q → ∀ k, 1 ≤ k → k ≤ 9 →
      rowPrefix C k ≤ x (inWord55 z q) k ∧ x (inWord55 z q) k ≤ rowPrefix C k + 1 := by
    intro q hq k hk_lo hk_hi
    rcases bal_row_x_decomp z hC q hq with ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, _, _, _, h⟩ | ⟨_, _, _, h⟩
    · rw [h k hk_lo hk_hi]; omega
    · rw [h k hk_lo hk_hi]; omega
    · rw [h k hk_lo hk_hi]; split_ifs <;> omega
    · rw [h k hk_lo hk_hi]; split_ifs <;> omega
  have hu1 := hbounds u hu k1 hk1.1 hk1.2
  have hw2 := hbounds w hw k2 hk2.1 hk2.2
  have hsrc1 : x (inWord55 z u) k1 < lbl1.1 := e1.source
  have htgt1 : lbl1.1 ≤ x (inWord55 z v) k1 := e1.target
  have hsrc2 : x (inWord55 z v) k2 < lbl2.1 := e2.source
  have htgt2 : lbl2.1 ≤ x (inWord55 z w) k2 := e2.target
  have h0C : (0 : Fin 10) ∉ C := fun h => by have := (Finset.mem_powersetCard.mp hC).1 h; simp [interior55] at this
  rcases bal_row_x_decomp z hC v hv with ⟨_, hxv⟩ | ⟨_, hxv⟩ | ⟨j, hjI, _, hTv, hxv⟩ | ⟨p, hpC, hTv, hxv⟩
  · -- First word: impossible in middle because `x v k1 = rowPrefix C k1 ≤ x u k1 < lbl1.1 ≤ x v k1`!
    have := hxv k1 hk1.1 hk1.2; omega
  · -- Last word: impossible in middle because `x v k2 = rowPrefix C k2 + 1 ≥ x w k2 ≥ lbl2.1 > x v k2`!
    have := hxv k2 hk2.1 hk2.2; omega
  · -- Red interior word `insert j C`: `0 ∉ T(v)`, `j < k1`, `k2 ≤ j`, so `k2 < k1` and `lbl1.1 = rowPrefix C k1 + 1`, `lbl2.1 = rowPrefix C k2 + 1`.
    have hv1 := hxv k1 hk1.1 hk1.2
    have hv2 := hxv k2 hk2.1 hk2.2
    have hjk1 : j.val < k1 := by by_contra h; simp [h] at hv1; omega
    have hk2j : ¬ j.val < k2 := by intro h; simp [h] at hv2; omega
    have hl1 : lbl1.1 = rowPrefix C k1 + 1 := by simp [hjk1] at hv1; omega
    have hl2 : lbl2.1 = rowPrefix C k2 + 1 := by simp [hk2j] at hv2; omega
    have hj0 : j ≠ 0 := fun h => by subst h; simp [interior55] at hjI
    have h0not : (0 : Fin 10) ∉ inTrueSet55 z v := by rw [hTv]; simp [hj0.symm, h0C]
    refine ⟨fun _ => ?_, fun h => absurd h h0not⟩
    cases hcol : z.cup u.val v.val w.val with
    | true => rfl
    | false =>
      have hg : lbl1.1 < lbl2.1 := adm.cap_growth huv hvw hcol
      have hle : rowPrefix C k2 ≤ rowPrefix C k1 := hmono k2 k1 (by omega)
      omega
  · -- Blue interior word `(insert 0 (insert 9 C)).erase p`: `0 ∈ T(v)`, `k1 ≤ p`, `p < k2`, so `k1 < k2`!
    have hv1 := hxv k1 hk1.1 hk1.2
    have hv2 := hxv k2 hk2.1 hk2.2
    have hk1p : k1 ≤ p.val := by by_contra h; simp [h] at hv1; omega
    have hpk2 : ¬ k2 ≤ p.val := by intro h; simp [h] at hv2; omega
    have hl1 : lbl1.1 = rowPrefix C k1 + 1 := by simp [hk1p] at hv1; omega
    have hl2 : lbl2.1 = rowPrefix C k2 + 1 := by simp [hpk2] at hv2; omega
    have hp0 : p ≠ 0 := fun h => h0C (h ▸ hpC)
    have h0in : (0 : Fin 10) ∈ inTrueSet55 z v := by
      rw [hTv]; exact Finset.mem_erase.mpr ⟨hp0.symm, Finset.mem_insert_self _ _⟩
    refine ⟨fun h => absurd h0in h, fun _ => ?_⟩
    cases hcol : z.cup u.val v.val w.val with
    | false => rfl
    | true =>
      have hg : lbl1.2 < lbl2.2 := adm.cup_growth huv hvw hcol
      have hdiff := hlip k1 k2 (by omega)
      have := e1.xbound; have := e1.ybound; have := e2.xbound; have := e2.ybound
      omega

/-- Every one of the 70 shifted ordinary rows of the `5 × 5` balanced diagram holds at most 7 points. -/
theorem bal_row_card_le_seven (z : Configuration m) (nc : ¬ z.HasCap 7) (nu : ¬ z.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image z.point))
    {C : Finset (Fin 10)} (hC : C ∈ balRows) :
    (balRowSet z C).card ≤ 7 := by
  classical
  by_contra hbig
  have h8 : 8 ≤ (balRowSet z C).card := by omega
  set S := balRowSet z C
  let v : Fin 8 → Fin m := fun i => S.orderEmbOfFin rfl ⟨i.val, by omega⟩
  have hv_mono : StrictMono v := fun i j ij => (S.orderEmbOfFin rfl).strictMono ij
  have hv_mem (i : Fin 8) : inBalRow z C (v i) :=
    (Finset.mem_filter.mp (S.orderEmbOfFin_mem rfl ⟨i.val, by omega⟩)).2
  let isRed (i : Fin 8) : Bool := decide ((0 : Fin 10) ∉ inTrueSet55 z (v i))
  have hcolor : ∀ i j l : Fin 8, i < j → j < l →
      (isRed j = true → 0 < orient (z.point (v i)) (z.point (v j)) (z.point (v l))) ∧
      (isRed j = false → orient (z.point (v i)) (z.point (v j)) (z.point (v l)) < 0) := by
    intro i j l ij jl
    have hm := bal_row_middle_color z nc nu hC (hv_mono ij) (hv_mono jl) (hv_mem i) (hv_mem j) (hv_mem l)
    constructor
    · intro hr
      have h0 : (0 : Fin 10) ∉ inTrueSet55 z (v j) := by simpa [isRed] using hr
      exact (z.cup_true_iff (v i) (v j) (v l)).mp (hm.1 h0)
    · intro hb
      have h0 : (0 : Fin 10) ∈ inTrueSet55 z (v j) := by
        by_contra hn; simp [isRed, hn] at hb
      exact (z.cup_false_iff (v i) (v j) (v l) (hv_mono ij) (hv_mono jl)).mp (hm.2 h0)
  let mid : List (Fin 8) := [1, 2, 3, 4, 5, 6]
  let L : List (Fin 8) := mid.filter (fun i => isRed i)
  let U : List (Fin 8) := mid.filter (fun i => !isRed i)
  let cyc : List (Fin 8) := [0] ++ L ++ [7] ++ U.reverse
  have hmid_sorted : mid.Pairwise (· < ·) := by decide
  have hLU_len : L.length + U.length = 6 := by
    have haux : ∀ (l : List (Fin 8)), (l.filter isRed).length + (l.filter (fun i => !isRed i)).length = l.length := by
      intro l; induction l with
      | nil => simp
      | cons x xs ih => cases h : isRed x <;> simp [h] <;> omega
    simpa [L, U, mid] using haux mid
  have hcyc_len : cyc.length = 8 := by
    simp [cyc, List.length_append, List.length_reverse]; omega
  let lower (i : Fin 8) : Bool := decide (i = 0 ∨ i = 7) || isRed i
  let cycLt (a b : Fin 8) : Prop :=
    (lower a = true ∧ lower b = true ∧ a < b) ∨
    (lower a = true ∧ lower b = false) ∨
    (lower a = false ∧ lower b = false ∧ b < a)
  have hL_low : ∀ x ∈ L, lower x = true ∧ (0 : Fin 8) < x ∧ x < 7 := by
    intro x hx
    have ⟨hm, hr⟩ := List.mem_filter.mp hx
    have hbd : (0 : Fin 8) < x ∧ x < 7 := by
      simp [mid] at hm; rcases hm with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
    exact ⟨by simp [lower, hr], hbd⟩
  have hU_up : ∀ x ∈ U, lower x = false ∧ (0 : Fin 8) < x ∧ x < 7 := by
    intro x hx
    have ⟨hm, hr⟩ := List.mem_filter.mp hx
    have hbd : (0 : Fin 8) < x ∧ x < 7 := by
      simp [mid] at hm; rcases hm with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
    have h0 : x ≠ 0 := ne_of_gt hbd.1
    have h7 : x ≠ 7 := ne_of_lt hbd.2
    have hred : isRed x = false := by cases h : isRed x <;> simp_all
    exact ⟨by simp [lower, h0, h7, hred], hbd⟩
  have hcyc_pw : cyc.Pairwise cycLt := by
    have hL_pw : L.Pairwise (· < ·) := hmid_sorted.filter _
    have hU_pw : U.Pairwise (· < ·) := hmid_sorted.filter _
    have hUr_pw : U.reverse.Pairwise (· > ·) := List.pairwise_reverse.mpr hU_pw
    have h0L7 : ([0] ++ L ++ [7]).Pairwise (· < ·) := by
      rw [List.pairwise_append, List.pairwise_append]
      refine ⟨⟨by simp, hL_pw, fun a ha b hb => ?_⟩, by simp, fun a ha b hb => ?_⟩
      · simp at ha; subst ha; exact (hL_low b hb).2.1
      · simp at hb; subst hb
        rcases List.mem_append.mp ha with h0 | hL
        · simp at h0; subst h0; decide
        · exact (hL_low a hL).2.2
    have h0L7_low : ∀ x ∈ [0] ++ L ++ [7], lower x = true := by
      intro x hx
      rcases List.mem_append.mp hx with hx1 | hx7
      · rcases List.mem_append.mp hx1 with hx0 | hxL
        · simp at hx0; subst hx0; simp [lower]
        · exact (hL_low x hxL).1
      · simp at hx7; subst hx7; simp [lower]
    rw [show cyc = ([0] ++ L ++ [7]) ++ U.reverse by rfl, List.pairwise_append]
    refine ⟨h0L7.imp_of_mem fun {a b} ha hb ab => Or.inl ⟨h0L7_low a ha, h0L7_low b hb, ab⟩,
      hUr_pw.imp_of_mem fun {a b} ha hb ab => Or.inr (Or.inr ⟨(hU_up a (List.mem_reverse.mp ha)).1,
        (hU_up b (List.mem_reverse.mp hb)).1, ab⟩),
      fun a ha b hb => Or.inr (Or.inl ⟨h0L7_low a ha, (hU_up b (List.mem_reverse.mp hb)).1⟩)⟩
  let idx : Fin 8 → Fin 8 := fun i => cyc.get ⟨i.val, by omega⟩
  have hidx_lt : ∀ i j : Fin 8, i < j → cycLt (idx i) (idx j) := fun i j ij =>
    List.Sorted.rel_get_of_lt hcyc_pw ij
  have hcycLt_irrefl : ∀ a, ¬ cycLt a a := by
    intro a h; rcases h with ⟨_, _, h⟩ | ⟨h1, h2⟩ | ⟨_, _, h⟩ <;> simp_all
  have hidx_inj : Function.Injective idx := by
    intro i j eq
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact False.elim (hcycLt_irrefl _ (eq ▸ hidx_lt i j hij))
    · rfl
    · exact False.elim (hcycLt_irrefl _ (eq ▸ hidx_lt j i hji))
  let f : Fin 8 → Fin m := fun i => v (idx i)
  have hf_inj : Function.Injective f := hv_mono.injective.comp hidx_inj
  have hp_inj : Function.Injective z.point := fun _ _ eq => z.xOrder.injective (congrArg (· 0) eq)
  apply noOct
  apply hasConvexNGon_of_positive_cycle (by omega) z.point hp_inj ⟨f, hf_inj⟩
    (fun _ => Finset.mem_image_of_mem z.point (Finset.mem_univ _))
  intro i j l hij hjl
  have hab := hidx_lt i j hij
  have hbd := hidx_lt j l hjl
  set a := idx i; set b := idx j; set d := idx l
  change 0 < orient (z.point (v a)) (z.point (v b)) (z.point (v d))
  change cycLt a b at hab; change cycLt b d at hbd
  have hmid_isRed (x : Fin 8) (hx0 : x ≠ 0) (hx7 : x ≠ 7) : lower x = isRed x := by
    simp [lower, hx0, hx7]
  have hlow_zero : ∀ x : Fin 8, lower x = false → x ≠ 0 ∧ x ≠ 7 := by
    intro x hx; constructor <;> rintro rfl <;> simp [lower] at hx
  have horient_dab : orient (z.point (v a)) (z.point (v b)) (z.point (v d)) =
      orient (z.point (v d)) (z.point (v a)) (z.point (v b)) := by unfold orient; ring
  have horient_dba : orient (z.point (v a)) (z.point (v b)) (z.point (v d)) =
      - orient (z.point (v d)) (z.point (v b)) (z.point (v a)) := by unfold orient; ring
  rcases hab with ⟨haT, hbT, hab_lt⟩ | ⟨haT, hbF⟩ | ⟨haF, hbF, hba_lt⟩
  · rcases hbd with ⟨_, hdT, hbd_lt⟩ | ⟨_, hdF⟩ | ⟨hbF, _, _⟩
    · have hb0 : b ≠ 0 := fun h => Fin.not_lt_zero _ (h ▸ hab_lt)
      have hb7 : b ≠ 7 := fun h => by have := congrArg Fin.val h; have : b.val < d.val := hbd_lt; omega
      exact (hcolor a b d hab_lt hbd_lt).1 (by rw [← hmid_isRed b hb0 hb7]; exact hbT)
    · have ⟨hd0, hd7⟩ := hlow_zero d hdF
      have hrd : isRed d = false := by rw [← hmid_isRed d hd0 hd7]; exact hdF
      rcases lt_trichotomy d b with hdb | hdb_eq | hbd_lt
      · rcases lt_trichotomy d a with hda | hda_eq | had_lt
        · have ha0 : a ≠ 0 := fun h => Fin.not_lt_zero _ (h ▸ hda)
          have ha7 : a ≠ 7 := fun h => by have := congrArg Fin.val h; have : a.val < b.val := hab_lt; omega
          rw [horient_dab]
          exact (hcolor d a b hda hab_lt).1 (by rw [← hmid_isRed a ha0 ha7]; exact haT)
        · rw [hda_eq] at hdF; simp [haT] at hdF
        · have hneg := (hcolor a d b had_lt hdb).2 hrd
          rw [orient_swap]; linarith
      · rw [hdb_eq] at hdF; simp [hbT] at hdF
      · have hb0 : b ≠ 0 := fun h => Fin.not_lt_zero _ (h ▸ hab_lt)
        have hb7 : b ≠ 7 := fun h => by have := congrArg Fin.val h; have : b.val < d.val := hbd_lt; omega
        exact (hcolor a b d hab_lt hbd_lt).1 (by rw [← hmid_isRed b hb0 hb7]; exact hbT)
    · simp [hbT] at hbF
  · rcases hbd with ⟨hbT, _, _⟩ | ⟨hbT, _⟩ | ⟨_, hdF, hdb_lt⟩
    · simp [hbF] at hbT
    · simp [hbF] at hbT
    · have ⟨hb0, hb7⟩ := hlow_zero b hbF
      have ⟨hd0, hd7⟩ := hlow_zero d hdF
      have hrb : isRed b = false := by rw [← hmid_isRed b hb0 hb7]; exact hbF
      have hrd : isRed d = false := by rw [← hmid_isRed d hd0 hd7]; exact hdF
      rcases lt_trichotomy a d with had_lt | had_eq | hda_lt
      · have hneg := (hcolor a d b had_lt hdb_lt).2 hrd
        rw [orient_swap]; linarith
      · rw [had_eq] at haT; simp [hdF] at haT
      · rcases lt_trichotomy a b with hab_lt | hab_eq | hba_lt
        · have ha0 : a ≠ 0 := fun h => Fin.not_lt_zero _ (h ▸ hda_lt)
          have ha7 : a ≠ 7 := fun h => by have := congrArg Fin.val h; have : a.val < b.val := hab_lt; omega
          rw [horient_dab]
          exact (hcolor d a b hda_lt hab_lt).1 (by rw [← hmid_isRed a ha0 ha7]; exact haT)
        · rw [hab_eq] at haT; simp [hbF] at haT
        · have hneg := (hcolor d b a hdb_lt hba_lt).2 hrb
          linarith
  · rcases hbd with ⟨hbT, _, _⟩ | ⟨hbT, _⟩ | ⟨_, hdF, hdb_lt⟩
    · simp [hbF] at hbT
    · simp [hbF] at hbT
    · have ⟨hb0, hb7⟩ := hlow_zero b hbF
      have hrb : isRed b = false := by rw [← hmid_isRed b hb0 hb7]; exact hbF
      have hneg := (hcolor d b a hdb_lt hba_lt).2 hrb
      linarith

/-- Exact multiplicities `(5, 5, 1, 1)` on the 70 shifted ordinary rows of `5 × 5`. -/
private theorem bal_row_mult (T : Finset (Fin 10)) (hT : T.card = 5) :
    (balRows.filter fun C => C ⊆ T ∨ T ⊆ insert 0 (insert 9 C)).card =
      if ((0 : Fin 10) ∈ T ∧ (9 : Fin 10) ∈ T) ∨ ((0 : Fin 10) ∉ T ∧ (9 : Fin 10) ∉ T) then 5 else 1 := by
  classical
  by_cases h0 : (0 : Fin 10) ∈ T <;> by_cases h9 : (9 : Fin 10) ∈ T
  · simp only [h0, h9, and_self, true_or, ↓reduceIte]
    set M := (T.erase 0).erase 9
    have hMsub : M ⊆ interior55 := by
      intro x hx; simp [M, interior55] at hx ⊢; exact ⟨hx.1, hx.2.1⟩
    have hMcard : M.card = 3 := by
      have h1 : (T.erase 0).card = 4 := by rw [Finset.card_erase_of_mem h0, hT]
      have h9' : (9 : Fin 10) ∈ T.erase 0 := Finset.mem_erase.mpr ⟨by decide, h9⟩
      rw [Finset.card_erase_of_mem h9', h1]
    have hbij : balRows.filter (fun C => C ⊆ T ∨ T ⊆ insert 0 (insert 9 C)) =
        (interior55 \ M).image (fun k => insert k M) := by
      ext C
      simp only [Finset.mem_filter, Finset.mem_image, Finset.mem_sdiff, balRows, Finset.mem_powersetCard]
      constructor
      · rintro ⟨⟨hCi, hCc⟩, hCsub | hTsub⟩
        · exfalso
          have hsub : C ⊆ M := fun x hx => by
            have hxI := hCi hx; simp [interior55] at hxI
            exact Finset.mem_erase.mpr ⟨hxI.1, Finset.mem_erase.mpr ⟨hxI.2, hCsub hx⟩⟩
          have := Finset.card_le_card hsub; omega
        · have hMC : M ⊆ C := fun x hx => by
            have hxT := Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hx)
            have hx9 := Finset.ne_of_mem_erase hx
            have hx0 := Finset.ne_of_mem_erase (Finset.mem_of_mem_erase hx)
            have := hTsub hxT; simp [hx0, hx9] at this; exact this
          have hsc : (C \ M).card = 1 := by rw [Finset.card_sdiff_of_subset hMC, hCc, hMcard]
          obtain ⟨k, hk⟩ := Finset.card_eq_one.mp hsc
          have hkm : k ∈ C \ M := hk ▸ Finset.mem_singleton_self k
          refine ⟨k, ⟨hCi (Finset.mem_sdiff.mp hkm).1, (Finset.mem_sdiff.mp hkm).2⟩, ?_⟩
          have := Finset.sdiff_union_of_subset hMC
          rw [hk, Finset.singleton_union] at this; exact this
      · rintro ⟨k, ⟨hkI, hkM⟩, rfl⟩
        refine ⟨⟨Finset.insert_subset hkI hMsub, by rw [Finset.card_insert_of_notMem hkM, hMcard]⟩, Or.inr ?_⟩
        intro x hxT
        by_cases hx0 : x = 0
        · subst hx0; exact Finset.mem_insert_self _ _
        · by_cases hx9 : x = 9
          · subst hx9; exact Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
          · exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
              (Finset.mem_erase.mpr ⟨hx9, Finset.mem_erase.mpr ⟨hx0, hxT⟩⟩)))
    rw [hbij, Finset.card_image_of_injOn]
    · rw [Finset.card_sdiff_of_subset hMsub, interior55_card, hMcard]
    · intro k1 hk1 k2 hk2 eq
      dsimp only at eq
      have h1 : k1 ∈ insert k2 M := eq ▸ Finset.mem_insert_self k1 M
      rcases Finset.mem_insert.mp h1 with rfl | hM
      · rfl
      · exact False.elim ((Finset.mem_sdiff.mp hk1).2 hM)
  · simp only [h0, h9, and_false, not_true_eq_false, false_and, or_self, ↓reduceIte]
    have hbij : balRows.filter (fun C => C ⊆ T ∨ T ⊆ insert 0 (insert 9 C)) = {T.erase 0} := by
      ext C
      simp only [Finset.mem_filter, Finset.mem_singleton, balRows, Finset.mem_powersetCard]
      constructor
      · rintro ⟨⟨hCi, hCc⟩, hCsub | hTsub⟩
        · apply Finset.eq_of_subset_of_card_le
          · intro x hx; have hxI := hCi hx; simp [interior55] at hxI
            exact Finset.mem_erase.mpr ⟨hxI.2, hCsub hx⟩
          · rw [Finset.card_erase_of_mem h0, hT, hCc]
        · apply (Finset.eq_of_subset_of_card_le (s := T.erase 0) (t := C) ?_ ?_).symm
          · intro x hx
            have hx0 := Finset.ne_of_mem_erase hx
            have hxT := Finset.mem_of_mem_erase hx
            have hx9 : x ≠ 9 := fun h => h9 (h ▸ hxT)
            have := hTsub hxT; simp [hx0, hx9] at this; exact this
          · rw [Finset.card_erase_of_mem h0, hT, hCc]
      · rintro rfl
        refine ⟨⟨?_, by rw [Finset.card_erase_of_mem h0, hT]⟩, Or.inl (Finset.erase_subset _ _)⟩
        intro x hx
        have hx0 := Finset.ne_of_mem_erase hx
        have hx9 : x ≠ 9 := fun h => h9 (h ▸ Finset.mem_of_mem_erase hx)
        simp [interior55, hx0, hx9]
    rw [hbij, Finset.card_singleton]
  · simp only [h0, h9, false_and, not_true_eq_false, and_false, or_self, ↓reduceIte]
    have hbij : balRows.filter (fun C => C ⊆ T ∨ T ⊆ insert 0 (insert 9 C)) = {T.erase 9} := by
      ext C
      simp only [Finset.mem_filter, Finset.mem_singleton, balRows, Finset.mem_powersetCard]
      constructor
      · rintro ⟨⟨hCi, hCc⟩, hCsub | hTsub⟩
        · apply Finset.eq_of_subset_of_card_le
          · intro x hx; have hxI := hCi hx; simp [interior55] at hxI
            exact Finset.mem_erase.mpr ⟨hxI.1, hCsub hx⟩
          · rw [Finset.card_erase_of_mem h9, hT, hCc]
        · apply (Finset.eq_of_subset_of_card_le (s := T.erase 9) (t := C) ?_ ?_).symm
          · intro x hx
            have hx9 := Finset.ne_of_mem_erase hx
            have hxT := Finset.mem_of_mem_erase hx
            have hx0 : x ≠ 0 := fun h => h0 (h ▸ hxT)
            have := hTsub hxT; simp [hx0, hx9] at this; exact this
          · rw [Finset.card_erase_of_mem h9, hT, hCc]
      · rintro rfl
        refine ⟨⟨?_, by rw [Finset.card_erase_of_mem h9, hT]⟩, Or.inl (Finset.erase_subset _ _)⟩
        intro x hx
        have hx9 := Finset.ne_of_mem_erase hx
        have hx0 : x ≠ 0 := fun h => h0 (h ▸ Finset.mem_of_mem_erase hx)
        simp [interior55, hx0, hx9]
    rw [hbij, Finset.card_singleton]
  · simp only [h0, h9, and_self, not_false_eq_true, or_true, ↓reduceIte]
    have hTsub : T ⊆ interior55 := fun x hx => by
      simp [interior55]; exact ⟨fun h => h9 (h ▸ hx), fun h => h0 (h ▸ hx)⟩
    have hbij : balRows.filter (fun C => C ⊆ T ∨ T ⊆ insert 0 (insert 9 C)) = T.powersetCard 4 := by
      ext C
      simp only [Finset.mem_filter, balRows, Finset.mem_powersetCard]
      constructor
      · rintro ⟨⟨hCi, hCc⟩, hCsub | hTsup⟩
        · exact ⟨hCsub, hCc⟩
        · exfalso
          have hsub : T ⊆ C := fun x hx => by
            have hx0 : x ≠ 0 := fun h => h0 (h ▸ hx)
            have hx9 : x ≠ 9 := fun h => h9 (h ▸ hx)
            have := hTsup hx; simp [hx0, hx9] at this; exact this
          have := Finset.card_le_card hsub; omega
      · rintro ⟨hCT, hCc⟩
        exact ⟨⟨hCT.trans hTsub, hCc⟩, Or.inl hCT⟩
    rw [hbij, Finset.card_powersetCard, hT]; decide

/-- Initial-private incoming vertices of a balanced configuration: end neither a 6-cup nor a 6-cap. -/
noncomputable def initPrivP (z : Configuration m) : Finset (Fin m) := by
  classical
  exact Finset.univ.filter fun v =>
    (¬ ∃ u, ActualRanks.EndingPath z.cup true u v.val 6) ∧
    (¬ ∃ u, ActualRanks.EndingPath z.cup false u v.val 6)

/-- Terminal-private incoming vertices of a balanced configuration: end both a 6-cup and a 6-cap. -/
noncomputable def termPrivP (z : Configuration m) : Finset (Fin m) := by
  classical
  exact Finset.univ.filter fun v =>
    (∃ u, ActualRanks.EndingPath z.cup true u v.val 6) ∧
    (∃ u, ActualRanks.EndingPath z.cup false u v.val 6)

/-- Initial-private outgoing vertices of a balanced configuration: start both a 6-cup and a 6-cap. -/
noncomputable def initPrivE (z : Configuration m) : Finset (Fin m) := by
  classical
  exact Finset.univ.filter fun v =>
    (∃ w, ResidualRanks.StartingPath m z.cup true v.val w 6) ∧
    (∃ w, ResidualRanks.StartingPath m z.cup false v.val w 6)

/-- **Analytic 70-Row Double Counting on Any Balanced Configuration:**
`5 * m ≤ 490 + 4 * |initPrivP z| + 4 * |termPrivP z|`. -/
theorem balanced_row_sum_bound (z : Configuration m)
    (nc : ¬ z.HasCap 7) (nu : ¬ z.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image z.point)) :
    5 * m ≤ 490 + 4 * (initPrivP z).card + 4 * (termPrivP z).card := by
  classical
  have hsum_le : ∑ C ∈ balRows, (balRowSet z C).card ≤ 490 := by
    calc ∑ C ∈ balRows, (balRowSet z C).card
        ≤ ∑ _C ∈ balRows, 7 := Finset.sum_le_sum fun C hC => bal_row_card_le_seven z nc nu noOct hC
      _ = 70 * 7 := by simp [balRows_card]
      _ = 490 := by decide
  have hsum_eq : ∑ C ∈ balRows, (balRowSet z C).card =
      ∑ v : Fin m, (balRows.filter fun C => inBalRow z C v).card := by
    have h1 (C : Finset (Fin 10)) : (balRowSet z C).card = ∑ v : Fin m, if inBalRow z C v then 1 else 0 := by
      simp [balRowSet]
    have h2 (v : Fin m) : (balRows.filter fun C => inBalRow z C v).card =
        ∑ C ∈ balRows, if inBalRow z C v then 1 else 0 := by simp
    simp_rw [h1, h2]; exact Finset.sum_comm
  have hpt (v : Fin m) : (balRows.filter fun C => inBalRow z C v).card +
      (if v ∈ initPrivP z then 4 else 0) + (if v ∈ termPrivP z then 4 else 0) = 5 := by
    have hm := bal_row_mult (inTrueSet55 z v) (inTrueSet55_card z v)
    have h0 := zero_mem_inTrueSet55_iff z v
    have h9 := nine_not_mem_inTrueSet55_iff z v
    have hflt : (balRows.filter fun C => inBalRow z C v) =
        (balRows.filter fun C => C ⊆ inTrueSet55 z v ∨ inTrueSet55 z v ⊆ insert 0 (insert 9 C)) := by
      ext C; simp [inBalRow]
    rw [hflt, hm]
    by_cases he0 : (0 : Fin 10) ∈ inTrueSet55 z v <;> by_cases he9 : (9 : Fin 10) ∈ inTrueSet55 z v
    · have hI : v ∉ initPrivP z := fun h => (Finset.mem_filter.mp h).2.1 (h0.mp he0)
      have hT : v ∉ termPrivP z := fun h => h9.mpr (Finset.mem_filter.mp h).2.2 he9
      simp [he0, he9, hI, hT]
    · have hI : v ∉ initPrivP z := fun h => (Finset.mem_filter.mp h).2.1 (h0.mp he0)
      have hT : v ∈ termPrivP z := Finset.mem_filter.mpr ⟨Finset.mem_univ v, h0.mp he0, h9.mp he9⟩
      simp [he0, he9, hI, hT]
    · have hI : v ∈ initPrivP z := Finset.mem_filter.mpr
        ⟨Finset.mem_univ v, fun h => he0 (h0.mpr h), fun h => h9.mpr h he9⟩
      have hT : v ∉ termPrivP z := fun h => he0 (h0.mpr (Finset.mem_filter.mp h).2.1)
      simp [he0, he9, hI, hT]
    · have hI : v ∉ initPrivP z := fun h => (Finset.mem_filter.mp h).2.2 (h9.mp he9)
      have hT : v ∉ termPrivP z := fun h => he0 (h0.mpr (Finset.mem_filter.mp h).2.1)
      simp [he0, he9, hI, hT]
  have htot : (∑ v : Fin m, (balRows.filter fun C => inBalRow z C v).card) +
      4 * (initPrivP z).card + 4 * (termPrivP z).card = 5 * m := by
    have h4I : 4 * (initPrivP z).card = ∑ v : Fin m, if v ∈ initPrivP z then 4 else 0 := by
      rw [← Finset.sum_filter, Finset.sum_const, smul_eq_mul, mul_comm]; simp
    have h4T : 4 * (termPrivP z).card = ∑ v : Fin m, if v ∈ termPrivP z then 4 else 0 := by
      rw [← Finset.sum_filter, Finset.sum_const, smul_eq_mul, mul_comm]; simp
    rw [h4I, h4T, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    calc ∑ v : Fin m, ((balRows.filter fun C => inBalRow z C v).card +
          (if v ∈ initPrivP z then 4 else 0) + (if v ∈ termPrivP z then 4 else 0))
        = ∑ _v : Fin m, 5 := Finset.sum_congr rfl fun v _ => hpt v
      _ = 5 * m := by simp [mul_comm]
  omega

theorem termPrivP_horizReflect_card (z : Configuration m) :
    (termPrivP (horizReflect z)).card = (initPrivE z).card := by
  classical
  have hEq : termPrivP (horizReflect z) = (initPrivE z).image Fin.rev := by
    ext w
    simp only [termPrivP, initPrivE, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨w.rev, ⟨(endCup6_horizReflect_iff z true w).mp h1,
        (endCup6_horizReflect_iff z false w).mp h2⟩, Fin.rev_rev w⟩
    · rintro ⟨v, ⟨h1, h2⟩, rfl⟩
      exact ⟨(endCup6_horizReflect_iff z true v.rev).mpr (by simpa [Fin.rev_rev] using h1),
        (endCup6_horizReflect_iff z false v.rev).mpr (by simpa [Fin.rev_rev] using h2)⟩
  rw [hEq, Finset.card_image_of_injective _ Fin.rev_injective]

theorem initPrivP_card_le {u : ℕ} (hu : N66Bound u) (z : Configuration m)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image z.point)) :
    (initPrivP z).card ≤ u := by
  classical
  apply hu _ (restrict z (initPrivP z)) _ _ (restrict_no_octagon z _ noOct)
  · apply restrict_no_cap
    rintro ⟨xs, ⟨hcap, hlen⟩, hinside⟩
    obtain ⟨a, b, d, e, w, t, rfl⟩ := ES301Rows.six_list hlen
    have htMem := hinside t (by simp)
    have htn : t < m := Finset.mem_range.mp (natSet_bounded _ htMem)
    have htP := (natSet_member _ ⟨t, htn⟩).mp htMem
    have hcapF := (false_cup_iff_cap _ _).mpr hcap
    have hend : ActualRanks.EndingPath z.cup false w t 6 := by
      simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hcapF
      obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, h56⟩ := hcapF
      exact .step (.step (.step (.step (.pair h12) h23 c1) h34 c2) h45 c3) h56 c4
    exact (Finset.mem_filter.mp htP).2.2 ⟨w, hend⟩
  · apply restrict_no_cup
    rintro ⟨xs, ⟨hcup, hlen⟩, hinside⟩
    obtain ⟨a, b, d, e, w, t, rfl⟩ := ES301Rows.six_list hlen
    have htMem := hinside t (by simp)
    have htn : t < m := Finset.mem_range.mp (natSet_bounded _ htMem)
    have htP := (natSet_member _ ⟨t, htn⟩).mp htMem
    have hend : ActualRanks.EndingPath z.cup true w t 6 := by
      simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hcup
      obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, h56⟩ := hcup
      exact .step (.step (.step (.step (.pair h12) h23 c1) h34 c2) h45 c3) h56 c4
    exact (Finset.mem_filter.mp htP).2.1 ⟨w, hend⟩

theorem initPrivE_subset_initPrivP (z : Configuration m)
    (noCap : ¬ z.HasCap 7) (noCup : ¬ z.HasCup 7) :
    initPrivE z ⊆ initPrivP z := by
  classical
  intro v hv
  have ⟨⟨wR, hR⟩, ⟨wB, hB⟩⟩ := (Finset.mem_filter.mp hv).2
  obtain ⟨xsR, lenR, chainR, insideR⟩ := ResidualRanks.list_witness hR
  have hlenR : xsR.length = 4 := by simp at lenR; omega
  obtain ⟨r3, r4, r5, r6, rfl⟩ := List.length_eq_four.mp hlenR
  have hr6 : r6 < m := Finset.mem_range.mp (insideR r6 (by simp))
  obtain ⟨xsB, lenB, chainB, insideB⟩ := ResidualRanks.list_witness hB
  have hlenB : xsB.length = 4 := by simp at lenB; omega
  obtain ⟨b3, b4, b5, b6, rfl⟩ := List.length_eq_four.mp hlenB
  have hb6 : b6 < m := Finset.mem_range.mp (insideB b6 (by simp))
  refine Finset.mem_filter.mpr ⟨Finset.mem_univ v, ?_, ?_⟩
  · rintro ⟨u, hend⟩
    obtain ⟨xs, len, chain, _⟩ := ActualRanks.list_witness hend
    have hlen : xs.length = 4 := by simp at len; omega
    obtain ⟨x1, x2, x3, x4, rfl⟩ := List.length_eq_four.mp hlen
    have hinc : (colorConfig z.cup true).Cup [x1, x2, x3, x4, u, v.val] := by simpa using chain
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hinc chainB
    obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, huv⟩ := hinc
    obtain ⟨hvb, k1, hb23, k2, hb34, k3, hb45, k4, hb56⟩ := chainB
    cases h : z.cup u v.val wB with
    | true =>
      apply noCup; apply ListGeometry.hasCup_of_list z
      refine ⟨[x1, x2, x3, x4, u, v.val, wB], ⟨?_, rfl⟩, ?_⟩
      · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
          And.intro h12 (And.intro c1 ⟨h23, c2, h34, c3, h45, c4, huv, h, hvb⟩)
      · intro a ha; simp at ha; apply Finset.mem_range.mpr; omega
    | false =>
      apply noCap; apply ListGeometry.hasCap_of_list z
      refine ⟨[u, v.val, wB, b3, b4, b5, b6], ⟨(false_cup_iff_cap _ _).mp ?_, rfl⟩, ?_⟩
      · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
          And.intro huv (And.intro h ⟨hvb, k1, hb23, k2, hb34, k3, hb45, k4, hb56⟩)
      · intro a ha; simp at ha; apply Finset.mem_range.mpr; omega
  · rintro ⟨u, hend⟩
    obtain ⟨xs, len, chain, _⟩ := ActualRanks.list_witness hend
    have hlen : xs.length = 4 := by simp at len; omega
    obtain ⟨x1, x2, x3, x4, rfl⟩ := List.length_eq_four.mp hlen
    have hinc : (colorConfig z.cup false).Cup [x1, x2, x3, x4, u, v.val] := by simpa using chain
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hinc chainR
    obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, huv⟩ := hinc
    obtain ⟨hvr, k1, hr23, k2, hr34, k3, hr45, k4, hr56⟩ := chainR
    cases h : z.cup u v.val wR with
    | false =>
      apply noCap; apply ListGeometry.hasCap_of_list z
      refine ⟨[x1, x2, x3, x4, u, v.val, wR], ⟨(false_cup_iff_cap _ _).mp ?_, rfl⟩, ?_⟩
      · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
          And.intro h12 (And.intro c1 ⟨h23, c2, h34, c3, h45, c4, huv, h, hvr⟩)
      · intro a ha; simp at ha; apply Finset.mem_range.mpr; omega
    | true =>
      apply noCup; apply ListGeometry.hasCup_of_list z
      refine ⟨[u, v.val, wR, r3, r4, r5, r6], ⟨?_, rfl⟩, ?_⟩
      · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
          And.intro huv (And.intro h ⟨hvr, k1, hr23, k2, hr34, k3, hr45, k4, hr56⟩)
      · intro a ha; simp at ha; apply Finset.mem_range.mpr; omega

/-- **Balanced Exception Inequality (zero subtraction, valid for all `u`):**
`5 * m + 4 * (initPrivP z \ initPrivE z).card ≤ 490 + 8 * u`. -/
theorem balanced_exception_bound {u : ℕ} (hu : N66Bound u) (z : Configuration m)
    (noCap : ¬ z.HasCap 7) (noCup : ¬ z.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image z.point)) :
    5 * m + 4 * (initPrivP z \ initPrivE z).card ≤ 490 + 8 * u := by
  set zr := horizReflect z
  have noCap' : ¬ zr.HasCap 7 := fun h => noCap ((horizReflect_hasCap_iff z).mp h)
  have noCup' : ¬ zr.HasCup 7 := fun h => noCup ((horizReflect_hasCup_iff z).mp h)
  have noOct' : ¬ HasConvexNGon 8 (Finset.univ.image zr.point) := horizReflect_no_gon z noOct
  have hrow := balanced_row_sum_bound zr noCap' noCup' noOct'
  rw [termPrivP_horizReflect_card z] at hrow
  have hP := initPrivP_card_le hu z noOct
  have hPr := initPrivP_card_le hu zr noOct'
  have hsub := Finset.card_sdiff_add_card_eq_card (initPrivE_subset_initPrivP z noCap noCup)
  omega

/-- Classical zero-SAT bound `N(8, 6, 6) ≤ C(8, 4) = 70` directly from `inTrueSet55` injectivity! -/
theorem n66_classical : N66Bound 70 := by
  classical
  intro n c nc6 nu6 _
  have nc7 : ¬ c.HasCap 7 := fun ⟨f, hf, hneg⟩ =>
    nc6 ⟨fun i => f i.castSucc, fun i j hij => hf (Fin.castSucc_lt_castSucc_iff.mpr hij),
      fun i j l hij hjl => hneg _ _ _ (Fin.castSucc_lt_castSucc_iff.mpr hij) (Fin.castSucc_lt_castSucc_iff.mpr hjl)⟩
  have nu7 : ¬ c.HasCup 7 := fun ⟨f, hf, hpos⟩ =>
    nu6 ⟨fun i => f i.castSucc, fun i j hij => hf (Fin.castSucc_lt_castSucc_iff.mpr hij),
      fun i j l hij hjl => hpos _ _ _ (Fin.castSucc_lt_castSucc_iff.mpr hij) (Fin.castSucc_lt_castSucc_iff.mpr hjl)⟩
  have adm := inWord55_admissible c nc7 nu7
  let S (v : Fin n) : Finset (Fin 10) := (inTrueSet55 c v).erase 9
  have h09 (v : Fin n) : (0 : Fin 10) ∉ inTrueSet55 c v ∧ (9 : Fin 10) ∈ inTrueSet55 c v := by
    constructor
    · intro h0
      obtain ⟨_, hp⟩ := (zero_mem_inTrueSet55_iff c v).mp h0
      exact nu6 (c.endingPath_hasCup hp v.isLt)
    · by_contra h9
      obtain ⟨_, hp⟩ := (nine_not_mem_inTrueSet55_iff c v).mp h9
      exact nc6 (c.endingPath_hasCap hp v.isLt)
  have hS_sub (v : Fin n) : S v ∈ interior55.powersetCard 4 := by
    refine Finset.mem_powersetCard.mpr ⟨?_, ?_⟩
    · intro k hk
      have hne9 := Finset.ne_of_mem_erase hk
      have hkT := Finset.mem_of_mem_erase hk
      have hne0 : k ≠ 0 := fun h => (h09 v).1 (h ▸ hkT)
      simp [interior55, hne0, hne9]
    · rw [Finset.card_erase_of_mem (h09 v).2, inTrueSet55_card]
  have hS_inj : Function.Injective S := by
    intro u v heq
    have hT : inTrueSet55 c u = inTrueSet55 c v := by
      rw [← Finset.insert_erase (h09 u).2, ← Finset.insert_erase (h09 v).2]
      exact congrArg (insert 9) heq
    have hw : inWord55 c u = inWord55 c v := by
      rw [← inBit55_ofFn, ← inBit55_ofFn]
      congr 1; funext k
      have hk : k ∈ inTrueSet55 c u ↔ k ∈ inTrueSet55 c v := by rw [hT]
      simp only [inTrueSet55, Finset.mem_filter, Finset.mem_univ, true_and] at hk
      cases hu' : inBit55 c u k <;> cases hv' : inBit55 c v k <;> simp_all
    rcases lt_trichotomy u v with huv | rfl | hvu
    · have e := adm.edge huv
      have hs := e.source; have ht := e.target
      rw [hw] at hs; exact False.elim (not_lt_of_ge ht hs)
    · rfl
    · have e := adm.edge hvu
      have hs := e.source; have ht := e.target
      rw [← hw] at hs; exact False.elim (not_lt_of_ge ht hs)
  have himg : Finset.univ.image S ⊆ balRows := fun s hs => by
    obtain ⟨v, _, rfl⟩ := Finset.mem_image.mp hs; exact hS_sub v
  calc n = (Finset.univ : Finset (Fin n)).card := by simp
    _ = (Finset.univ.image S).card := (Finset.card_image_of_injective _ hS_inj).symm
    _ ≤ balRows.card := Finset.card_le_card himg
    _ = 70 := balRows_card

end BalancedDiagram55

/-! ### Part 3: Universal Exchange Lower Bound (No `D_max`, No Baek!) -/

section UniversalExchange

private def embNat {n : ℕ} (S : Finset (Fin n)) (i : ℕ) : ℕ :=
  if hi : i < S.card then (S.orderEmbOfFin rfl ⟨i, hi⟩).val else 0

private theorem lift_cup6_restrict {n : ℕ} (c : Configuration n) (S : Finset (Fin n)) (color : Bool)
    {p1 p2 p3 p4 p5 p6 : ℕ} (hp6 : p6 < S.card)
    (h : (colorConfig (restrict c S).cup color).Cup [p1, p2, p3, p4, p5, p6]) :
    (colorConfig c.cup color).Cup
      [embNat S p1, embNat S p2, embNat S p3, embNat S p4, embNat S p5, embNat S p6] ∧
    embNat S p1 ∈ natSet S ∧ embNat S p2 ∈ natSet S ∧ embNat S p3 ∈ natSet S ∧
    embNat S p4 ∈ natSet S ∧ embNat S p5 ∈ natSet S ∧ embNat S p6 ∈ natSet S := by
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at h
  obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, h56⟩ := h
  have hp1 : p1 < S.card := by omega
  have hp2 : p2 < S.card := by omega
  have hp3 : p3 < S.card := by omega
  have hp4 : p4 < S.card := by omega
  have hp5 : p5 < S.card := by omega
  let emb : Fin S.card ↪o Fin n := S.orderEmbOfFin rfl
  have hlt : ∀ {a b : ℕ} (ha : a < S.card) (hb : b < S.card), a < b → (emb ⟨a, ha⟩).val < (emb ⟨b, hb⟩).val :=
    fun {a b} ha hb hab => emb.strictMono (show (⟨a, ha⟩ : Fin S.card) < ⟨b, hb⟩ from hab)
  have hcup : ∀ {a b d : ℕ} (ha : a < S.card) (hb : b < S.card) (hd : d < S.card),
      (restrict c S).cup a b d = c.cup (emb ⟨a, ha⟩).val (emb ⟨b, hb⟩).val (emb ⟨d, hd⟩).val := by
    intro a b d ha hb hd
    simpa only [enum_eq S a ha, enum_eq S b hb, enum_eq S d hd] using cup_eq c S a b d ha hb hd
  have hmem : ∀ {a : ℕ} (ha : a < S.card), (emb ⟨a, ha⟩).val ∈ natSet S := fun {a} ha =>
    (natSet_member S (emb ⟨a, ha⟩)).mpr (S.orderEmbOfFin_mem rfl ⟨a, ha⟩)
  simp only [embNat, dif_pos hp1, dif_pos hp2, dif_pos hp3, dif_pos hp4, dif_pos hp5, dif_pos hp6]
  refine ⟨?_, hmem hp1, hmem hp2, hmem hp3, hmem hp4, hmem hp5, hmem hp6⟩
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig]
  rw [hcup hp1 hp2 hp3] at c1
  rw [hcup hp2 hp3 hp4] at c2
  rw [hcup hp3 hp4 hp5] at c3
  rw [hcup hp4 hp5 hp6] at c4
  exact ⟨hlt hp1 hp2 h12, c1, hlt hp2 hp3 h23, c2, hlt hp3 hp4 h34, c3,
    hlt hp4 hp5 h45, c4, hlt hp5 hp6 h56⟩

private theorem lift_cup7_restrict {n : ℕ} (c : Configuration n) (S : Finset (Fin n)) (color : Bool)
    {p1 p2 p3 p4 p5 p6 p7 : ℕ} (hp7 : p7 < S.card)
    (h : (colorConfig (restrict c S).cup color).Cup [p1, p2, p3, p4, p5, p6, p7]) :
    (colorConfig c.cup color).Cup
      [embNat S p1, embNat S p2, embNat S p3, embNat S p4, embNat S p5, embNat S p6, embNat S p7] ∧
    embNat S p1 ∈ natSet S ∧ embNat S p7 ∈ natSet S := by
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at h
  obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, h56, c5, h67⟩ := h
  have hp1 : p1 < S.card := by omega
  have hp2 : p2 < S.card := by omega
  have hp3 : p3 < S.card := by omega
  have hp4 : p4 < S.card := by omega
  have hp5 : p5 < S.card := by omega
  have hp6 : p6 < S.card := by omega
  let emb : Fin S.card ↪o Fin n := S.orderEmbOfFin rfl
  have hlt : ∀ {a b : ℕ} (ha : a < S.card) (hb : b < S.card), a < b → (emb ⟨a, ha⟩).val < (emb ⟨b, hb⟩).val :=
    fun {a b} ha hb hab => emb.strictMono (show (⟨a, ha⟩ : Fin S.card) < ⟨b, hb⟩ from hab)
  have hcup : ∀ {a b d : ℕ} (ha : a < S.card) (hb : b < S.card) (hd : d < S.card),
      (restrict c S).cup a b d = c.cup (emb ⟨a, ha⟩).val (emb ⟨b, hb⟩).val (emb ⟨d, hd⟩).val := by
    intro a b d ha hb hd
    simpa only [enum_eq S a ha, enum_eq S b hb, enum_eq S d hd] using cup_eq c S a b d ha hb hd
  have hmem : ∀ {a : ℕ} (ha : a < S.card), (emb ⟨a, ha⟩).val ∈ natSet S := fun {a} ha =>
    (natSet_member S (emb ⟨a, ha⟩)).mpr (S.orderEmbOfFin_mem rfl ⟨a, ha⟩)
  simp only [embNat, dif_pos hp1, dif_pos hp2, dif_pos hp3, dif_pos hp4, dif_pos hp5, dif_pos hp6, dif_pos hp7]
  refine ⟨?_, hmem hp1, hmem hp7⟩
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig]
  rw [hcup hp1 hp2 hp3] at c1
  rw [hcup hp2 hp3 hp4] at c2
  rw [hcup hp3 hp4 hp5] at c3
  rw [hcup hp4 hp5 hp6] at c4
  rw [hcup hp5 hp6 hp7] at c5
  exact ⟨hlt hp1 hp2 h12, c1, hlt hp2 hp3 h23, c2, hlt hp3 hp4 h34, c3,
    hlt hp4 hp5 h45, c4, hlt hp5 hp6 h56, c5, hlt hp6 hp7 h67⟩

private theorem start_cup7_of_list {n : ℕ} (c : Configuration n) {s a b d v u t : ℕ}
    (h : (colorConfig c.cup true).Cup [s, a, b, d, v, u, t]) (ht : t < n) :
    ResidualRanks.StartingPath n c.cup true s a 7 := by
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at h
  obtain ⟨sa, c1, ab, c2, bd, c3, dv, c4, vu, c5, ut⟩ := h
  exact .step (.step (.step (.step (.step (.pair ut ht) vu c5) dv c4) bd c3) ab c2) sa c1

private theorem start_cap6_of_list {n : ℕ} (c : Configuration n) {s q r3 r4 r5 r6 : ℕ}
    (h : (colorConfig c.cup false).Cup [s, q, r3, r4, r5, r6]) (hr : r6 < n) :
    ResidualRanks.StartingPath n c.cup false s q 6 := by
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at h
  obtain ⟨sq, c1, qr3, c2, r34, c3, r45, c4, r56⟩ := h
  exact .step (.step (.step (.step (.pair r56 hr) r45 c4) r34 c3) qr3 c2) sq c1

private theorem end_cup6_of_list {n : ℕ} (c : Configuration n) {x1 x2 x3 x4 x5 s : ℕ}
    (h : (colorConfig c.cup true).Cup [x1, x2, x3, x4, x5, s]) :
    ActualRanks.EndingPath c.cup true x5 s 6 := by
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at h
  obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, h5s⟩ := h
  exact .step (.step (.step (.step (.pair h12) h23 c1) h34 c2) h45 c3) h5s c4

/-- **Universal Exchange Lower Bound (No `D_max`, No Baek, No `u ≤ 70`):**
For any `Q_8` configuration `c : Configuration n` with `n ≥ 2`:
`10 * T ≤ 490 + 8 * u + (lockSet c nc noOct).card + 5 * ε + 5 * δ`. -/
theorem universal_exchange_bound {n u T : ℕ} (hu : N66Bound u) (hT : N67Bound T)
    (c : Configuration n) (hn : 2 ≤ n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    let L := lockSet c nc noOct
    let ε := T - (srcCap6 c \ srcCup7 c).card
    let δ := (u - (domainI c).card) + (T - (domainY c nc noOct).card) +
      (∑ q ∈ L, ((penultSet c nc noOct q).card - 1)) + (L \ sectorO c).card
    10 * T ≤ 490 + 8 * u + L.card + 5 * ε + 5 * δ := by
  classical
  obtain ⟨m⟩ := exists_min_neighbors c hn
  set H := balancedPart m
  set D := residualPart m
  set S := srcCup7 c
  set B := srcCap6 c
  set Gstar := H ∩ S
  set E0 := D \ S
  set M := (D ∩ S ∩ B).filter fun v =>
    ∃ a b d e f : ℕ, (colorConfig c.cup true).Cup [a, b, d, e, f, v.val] ∧
      a ∈ natSet D ∧ b ∈ natSet D ∧ d ∈ natSet D ∧ e ∈ natSet D ∧ f ∈ natSet D
  have hHD_cover : H ∪ D = Finset.univ := parts_cover m
  have hHD_disj : Disjoint H D := parts_disjoint m
  have hHD_card : H.card + D.card = n := by
    have := Finset.card_union_of_disjoint hHD_disj
    simpa only [hHD_cover, Finset.card_univ, Fintype.card_fin] using this.symm
  have hGstar_sub_K : Gstar ⊆ lockOwners c := by
    intro s hs
    have ⟨hsH, hsS⟩ := Finset.mem_inter.mp hs
    obtain ⟨a, hp⟩ := (Finset.mem_filter.mp hsS).2
    obtain ⟨xs, len, chain, inside⟩ := ResidualRanks.list_witness hp
    have hlen : xs.length = 5 := by simp at len; omega
    obtain ⟨b, d, v, u0, t, rfl⟩ := ES301Rows.five_list hlen
    have ht : t < n := Finset.mem_range.mp (inside t (by simp))
    have hsNotLow : s ∉ lower m := fun hL =>
      seven_cup_start_not_lower m s.val a b d v u0 t chain ht noOct ((natSet_member _ s).mpr hL)
    have hsJ : s ∈ junctions m := (Finset.mem_union.mp hsH).resolve_left hsNotLow
    obtain ⟨x1, x2, x3, x4, x5, q, r3, r4, r5, r6, hinc, hcap, _, hr6⟩ := junction_chains m s hsJ
    have hsB : s ∈ B := Finset.mem_filter.mpr ⟨Finset.mem_univ s, ⟨q, start_cap6_of_list c hcap hr6⟩⟩
    exact Finset.mem_filter.mpr ⟨Finset.mem_inter.mpr ⟨hsS, hsB⟩, ⟨x5, end_cup6_of_list c hinc⟩⟩
  have hSB_sub_D : S \ B ⊆ D := by
    intro v hv
    have ⟨hvS, hvNotB⟩ := Finset.mem_sdiff.mp hv
    have hcov : v ∈ H ∪ D := by rw [hHD_cover]; exact Finset.mem_univ v
    rcases Finset.mem_union.mp hcov with hvH | hvD
    · exact False.elim (hvNotB (Finset.mem_inter.mp (Finset.mem_filter.mp
        (hGstar_sub_K (Finset.mem_inter.mpr ⟨hvH, hvS⟩))).1).2)
    · exact hvD
  have hM_sub_K : M ⊆ lockOwners c := by
    intro v hv
    obtain ⟨hvDSB, a, b, d, e, f, hcup, _⟩ := Finset.mem_filter.mp hv
    have ⟨hvDS, hvB⟩ := Finset.mem_inter.mp hvDSB
    have hvS := (Finset.mem_inter.mp hvDS).2
    exact Finset.mem_filter.mpr ⟨Finset.mem_inter.mpr ⟨hvS, hvB⟩, ⟨f, end_cup6_of_list c hcup⟩⟩
  set AD := (D ∩ S ∩ B) \ M
  have hAD_le : AD.card ≤ u := by
    apply hu _ (restrict c AD) _ _ (restrict_no_octagon c AD noOct)
    · apply restrict_no_cap
      have hcaps : ¬ (colorConfig c.cup true).HasNCap 7 (Finset.range n) :=
        fun h => nc (ListGeometry.hasCap_of_list c h)
      have hDcap := residual_no_six_cap m hcaps
      rintro ⟨xs, hcap, hin⟩
      exact hDcap ⟨xs, hcap, fun x hx =>
        natSet_mono (Finset.sdiff_subset.trans (Finset.inter_subset_left.trans Finset.inter_subset_left))
          (hin x hx)⟩
    · apply restrict_no_cup
      rintro ⟨xs, ⟨hcup, hlen⟩, hin⟩
      obtain ⟨a, b, d, e, f, t, rfl⟩ := ES301Rows.six_list hlen
      have htMem := hin t (by simp)
      have htn : t < n := Finset.mem_range.mp (natSet_bounded _ htMem)
      have htAD := (natSet_member _ ⟨t, htn⟩).mp htMem
      have hsubD : AD ⊆ D := Finset.sdiff_subset.trans (Finset.inter_subset_left.trans Finset.inter_subset_left)
      have hsubNat : natSet AD ⊆ natSet D := natSet_mono hsubD
      have htM : (⟨t, htn⟩ : Fin n) ∈ M :=
        Finset.mem_filter.mpr ⟨(Finset.mem_sdiff.mp htAD).1,
          a, b, d, e, f, hcup,
          hsubNat (hin a (by simp)), hsubNat (hin b (by simp)),
          hsubNat (hin d (by simp)), hsubNat (hin e (by simp)), hsubNat (hin f (by simp))⟩
      exact (Finset.mem_sdiff.mp htAD).2 htM
  have hD_card : D.card ≤ E0.card + (S \ B).card + u + M.card := by
    have h1 := Finset.card_sdiff_add_card_inter D S
    have h2 : (D ∩ S).card = (S \ B).card + (D ∩ S ∩ B).card := by
      have hEq : (D ∩ S) \ B = S \ B := by
        ext v; simp only [Finset.mem_sdiff, Finset.mem_inter]
        exact ⟨fun h => ⟨h.1.2, h.2⟩, fun h => ⟨⟨hSB_sub_D (Finset.mem_sdiff.mpr h), h.1⟩, h.2⟩⟩
      have h3 := Finset.card_sdiff_add_card_inter (D ∩ S) B
      rw [hEq] at h3; exact h3.symm
    have h3 : AD.card + M.card = (D ∩ S ∩ B).card :=
      Finset.card_sdiff_add_card_eq_card (Finset.filter_subset _ _)
    change E0.card + (D ∩ S).card = D.card at h1
    omega
  set L0 := (Gstar ∪ M).image (lockOf c nc noOct)
  have hL0_sub_L : L0 ⊆ lockSet c nc noOct :=
    Finset.image_subset_image (Finset.union_subset hGstar_sub_K hM_sub_K)
  have hL0_le_L : L0.card ≤ (lockSet c nc noOct).card := Finset.card_le_card hL0_sub_L
  set Z := (H ∪ E0 ∪ M) \ L0
  set cZ := restrict c Z
  have hDisj_HE0 : Disjoint H E0 := hHD_disj.mono_right Finset.sdiff_subset
  have hDisj_HM : Disjoint H M :=
    hHD_disj.mono_right ((Finset.filter_subset _ _).trans (Finset.inter_subset_left.trans Finset.inter_subset_left))
  have hDisj_E0M : Disjoint E0 M := Finset.disjoint_left.mpr fun v hvE0 hvM =>
    (Finset.mem_sdiff.mp hvE0).2 (Finset.mem_inter.mp (Finset.mem_inter.mp (Finset.mem_filter.mp hvM).1).1).2
  have hZ_card : H.card + E0.card + M.card ≤ Z.card + L0.card := by
    have hu_card : (H ∪ E0 ∪ M).card = H.card + E0.card + M.card := by
      rw [Finset.card_union_of_disjoint (Finset.disjoint_union_left.mpr ⟨hDisj_HM, hDisj_E0M⟩),
        Finset.card_union_of_disjoint hDisj_HE0]
    have hs := Finset.card_sdiff_add_card_inter (H ∪ E0 ∪ M) L0
    have hi : ((H ∪ E0 ∪ M) ∩ L0).card ≤ L0.card := Finset.card_le_card Finset.inter_subset_right
    change Z.card + ((H ∪ E0 ∪ M) ∩ L0).card = (H ∪ E0 ∪ M).card at hs
    omega
  have hZS_sub : Z ∩ S ⊆ Gstar ∪ M := by
    intro v hv
    have ⟨hvZ, hvS⟩ := Finset.mem_inter.mp hv
    rcases Finset.mem_union.mp (Finset.mem_sdiff.mp hvZ).1 with hHE0 | hM
    · rcases Finset.mem_union.mp hHE0 with hH | hE0
      · exact Finset.mem_union_left _ (Finset.mem_inter.mpr ⟨hH, hvS⟩)
      · exact False.elim ((Finset.mem_sdiff.mp hE0).2 hvS)
    · exact Finset.mem_union_right _ hM
  have hZ_noCap : ¬ cZ.HasCap 7 := by
    apply restrict_no_cap
    rintro ⟨xs, hcap, hin⟩
    exact nc (ListGeometry.hasCap_of_list c ⟨xs, hcap, fun x hx => natSet_bounded Z (hin x hx)⟩)
  have hZ_noOct : ¬ HasConvexNGon 8 (Finset.univ.image cZ.point) := restrict_no_octagon c Z noOct
  have hZ_noCup : ¬ cZ.HasCup 7 := by
    rintro ⟨f, hf, hpos⟩
    have hcup : (colorConfig cZ.cup true).Cup
        [(f 0).val, (f 1).val, (f 2).val, (f 3).val, (f 4).val, (f 5).val, (f 6).val] := by
      simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig]
      refine ⟨hf (by decide), (cZ.cup_true_iff _ _ _).mpr (hpos 0 1 2 (by decide) (by decide)),
        hf (by decide), (cZ.cup_true_iff _ _ _).mpr (hpos 1 2 3 (by decide) (by decide)),
        hf (by decide), (cZ.cup_true_iff _ _ _).mpr (hpos 2 3 4 (by decide) (by decide)),
        hf (by decide), (cZ.cup_true_iff _ _ _).mpr (hpos 3 4 5 (by decide) (by decide)),
        hf (by decide), (cZ.cup_true_iff _ _ _).mpr (hpos 4 5 6 (by decide) (by decide)),
        hf (by decide)⟩
    have hp1 : (f 0).val < Z.card := (f 0).isLt
    have hp7 : (f 6).val < Z.card := (f 6).isLt
    have hlift := (lift_cup7_restrict c Z true hp7 hcup).1
    simp only [embNat, dif_pos hp1, dif_pos hp7] at hlift
    set v1 := Z.orderEmbOfFin rfl ⟨(f 0).val, hp1⟩
    set v7 := Z.orderEmbOfFin rfl ⟨(f 6).val, hp7⟩
    have hv1Z : v1 ∈ Z := Z.orderEmbOfFin_mem rfl ⟨(f 0).val, hp1⟩
    have hv7Z : v7 ∈ Z := Z.orderEmbOfFin_mem rfl ⟨(f 6).val, hp7⟩
    have hv1S : v1 ∈ S :=
      Finset.mem_filter.mpr ⟨Finset.mem_univ v1, ⟨_, start_cup7_of_list c hlift v7.isLt⟩⟩
    have hv1GM : v1 ∈ Gstar ∪ M := hZS_sub (Finset.mem_inter.mpr ⟨hv1Z, hv1S⟩)
    have hv1K : v1 ∈ lockOwners c := (Finset.union_subset hGstar_sub_K hM_sub_K) hv1GM
    have huniq := (lockOf_spec c nc noOct hv1K).1 _ _ _ _ _ v7.val hlift v7.isLt
    have hv7L0 : v7 ∈ L0 := by
      have : v7 = lockOf c nc noOct v1 := Fin.ext huniq
      rw [this]; exact Finset.mem_image_of_mem _ hv1GM
    exact (Finset.mem_sdiff.mp hv7Z).2 hv7L0
  have hGM_sub_Z : Gstar ∪ M ⊆ Z := by
    intro v hv
    refine Finset.mem_sdiff.mpr ⟨?_, fun hvL0 => ?_⟩
    · rcases Finset.mem_union.mp hv with hvG | hvM
      · exact Finset.mem_union_left _ (Finset.mem_union_left _ (Finset.mem_inter.mp hvG).1)
      · exact Finset.mem_union_right _ hvM
    · have hvK := (Finset.union_subset hGstar_sub_K hM_sub_K) hv
      have hvB := (Finset.mem_inter.mp (Finset.mem_filter.mp hvK).1).2
      exact Finset.disjoint_left.mp (lockSet_disjoint_B c nc noOct) (hL0_sub_L hvL0) hvB
  have hL0_le_exc : L0.card ≤ (initPrivP cZ \ initPrivE cZ).card := by
    let own (q : Fin n) : Finset (Fin n) := (Gstar ∪ M).filter fun s => lockOf c nc noOct s = q
    have hown_ne : ∀ q ∈ L0, (own q).Nonempty := by
      intro q hq
      obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp hq
      exact ⟨s, Finset.mem_filter.mpr ⟨hs, rfl⟩⟩
    let emb : Fin Z.card ↪o Fin n := Z.orderEmbOfFin rfl
    have himgZ : Finset.univ.image emb = Z :=
      Finset.eq_of_subset_of_card_le
        (fun x hx => by obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hx; exact Z.orderEmbOfFin_mem rfl i)
        (by rw [Finset.card_image_of_injective _ emb.injective, Finset.card_univ, Fintype.card_fin])
    have hemb_surj : ∀ v ∈ Z, ∃ idx : Fin Z.card, emb idx = v := by
      intro v hv
      have hmem : v ∈ Finset.univ.image emb := himgZ.symm ▸ hv
      exact (Finset.mem_image.mp hmem).imp fun idx h => h.2
    by_cases hL0_ne : L0.Nonempty
    · obtain ⟨q0, hq0⟩ := hL0_ne
      have hZ_pos : 0 < Z.card := Finset.card_pos.mpr ⟨(own q0).min' (hown_ne q0 hq0),
        hGM_sub_Z (Finset.mem_filter.mp (Finset.min'_mem _ (hown_ne q0 hq0))).1⟩
      let g : Fin n → Fin Z.card := fun q =>
        if hq : q ∈ L0 then
          Classical.choose (hemb_surj ((own q).min' (hown_ne q hq))
            (hGM_sub_Z (Finset.mem_filter.mp (Finset.min'_mem _ (hown_ne q hq))).1))
        else ⟨0, hZ_pos⟩
      have hg_spec : ∀ q (hq : q ∈ L0), emb (g q) = (own q).min' (hown_ne q hq) := by
        intro q hq
        simp only [g, dif_pos hq]
        exact Classical.choose_spec (hemb_surj ((own q).min' (hown_ne q hq))
          (hGM_sub_Z (Finset.mem_filter.mp (Finset.min'_mem _ (hown_ne q hq))).1))
      have hg_inj : Set.InjOn g L0 := by
        intro q1 hq1 q2 hq2 heq
        have h1 := Finset.mem_filter.mp (Finset.min'_mem _ (hown_ne q1 hq1))
        have h2 := Finset.mem_filter.mp (Finset.min'_mem _ (hown_ne q2 hq2))
        have hemb : emb (g q1) = emb (g q2) := congrArg emb heq
        rw [hg_spec q1 hq1, hg_spec q2 hq2] at hemb
        rw [← h1.2, ← h2.2, hemb]
      have hg_maps : L0.image g ⊆ initPrivP cZ \ initPrivE cZ := by
        intro idx hidx
        obtain ⟨q, hqL0, rfl⟩ := Finset.mem_image.mp hidx
        set s := (own q).min' (hown_ne q hqL0)
        have hs_mem := Finset.mem_filter.mp (Finset.min'_mem _ (hown_ne q hqL0))
        have hsGM : s ∈ Gstar ∪ M := hs_mem.1
        have hsq : lockOf c nc noOct s = q := hs_mem.2
        have hsK : s ∈ lockOwners c := (Finset.union_subset hGstar_sub_K hM_sub_K) hsGM
        have hsS : s ∈ S := (Finset.mem_inter.mp (Finset.mem_filter.mp hsK).1).1
        have hgs : emb (g q) = s := hg_spec q hqL0
        refine Finset.mem_sdiff.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_, ?_⟩, ?_⟩
        · rintro ⟨u, hend⟩
          obtain ⟨xs, len, chain, _⟩ := ActualRanks.list_witness hend
          have hlen : xs.length = 4 := by simp at len; omega
          obtain ⟨x1, x2, x3, x4, rfl⟩ := List.length_eq_four.mp hlen
          have hcupZ : (colorConfig cZ.cup true).Cup [x1, x2, x3, x4, u, (g q).val] := by simpa using chain
          have hlift := (lift_cup6_restrict c Z true (g q).isLt hcupZ).1
          have ho := hcupZ.1; simp only [List.isChain_cons_cons] at ho
          have hx1 : x1 < Z.card := by omega
          have hx2 : x2 < Z.card := by omega
          have hx3 : x3 < Z.card := by omega
          have hx4 : x4 < Z.card := by omega
          have hu' : u < Z.card := by omega
          simp only [embNat, dif_pos hx1, dif_pos hx2, dif_pos hx3, dif_pos hx4, dif_pos hu', dif_pos (g q).isLt] at hlift
          set v1 := emb ⟨x1, hx1⟩
          set v5 := emb ⟨u, hu'⟩
          have hv1Z : v1 ∈ Z := Z.orderEmbOfFin_mem rfl ⟨x1, hx1⟩
          have h5s : v5.val < s.val := by
            rw [← hgs]; exact emb.strictMono (show (⟨u, hu'⟩ : Fin Z.card) < g q from ho.2.2.2.2.1)
          have hF1 : c.cup v5.val s.val q.val = true := by
            have := lock_fact_F1 c nc noOct hsK h5s; rwa [hsq] at this
          have hsq_lt : s.val < q.val := by
            obtain ⟨_, _, _, ⟨r3, r4, r5, r6, hcap, _⟩⟩ := lockOf_spec c nc noOct hsK
            rw [hsq] at hcap; exact (List.isChain_cons_cons.mp hcap.1).1
          have hcup7 : (colorConfig c.cup true).Cup
              [v1.val, (emb ⟨x2, hx2⟩).val, (emb ⟨x3, hx3⟩).val,
               (emb ⟨x4, hx4⟩).val, v5.val, s.val, q.val] := by
            simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hlift ⊢
            change (emb ⟨x1, hx1⟩).val < (emb ⟨x2, hx2⟩).val ∧ _ at hlift
            rw [hgs] at hlift
            obtain ⟨a1, c1, a2, c2, a3, c3, a4, c4, a5⟩ := hlift
            exact ⟨a1, c1, a2, c2, a3, c3, a4, c4, a5, hF1, hsq_lt⟩
          have hv1S : v1 ∈ S :=
            Finset.mem_filter.mpr ⟨Finset.mem_univ v1, ⟨_, start_cup7_of_list c hcup7 q.isLt⟩⟩
          have hv1GM : v1 ∈ Gstar ∪ M := hZS_sub (Finset.mem_inter.mpr ⟨hv1Z, hv1S⟩)
          have hv1K : v1 ∈ lockOwners c := (Finset.union_subset hGstar_sub_K hM_sub_K) hv1GM
          have hv1Lock : lockOf c nc noOct v1 = q :=
            Fin.ext ((lockOf_spec c nc noOct hv1K).1 _ _ _ _ _ q.val hcup7 q.isLt).symm
          have hle : s ≤ v1 := Finset.min'_le _ v1 (Finset.mem_filter.mpr ⟨hv1GM, hv1Lock⟩)
          have hlt1 : v1 < s := by
            rw [← hgs]
            exact emb.strictMono (Fin.lt_def.mpr (show x1 < (g q).val by omega))
          exact not_lt_of_ge hle hlt1
        · rintro ⟨u, hend⟩
          obtain ⟨xs, len, chain, _⟩ := ActualRanks.list_witness hend
          have hlen : xs.length = 4 := by simp at len; omega
          obtain ⟨x1, x2, x3, x4, rfl⟩ := List.length_eq_four.mp hlen
          have hcapZ : (colorConfig cZ.cup false).Cup [x1, x2, x3, x4, u, (g q).val] := by simpa using chain
          have hlift := (lift_cup6_restrict c Z false (g q).isLt hcapZ).1
          simp only [embNat, dif_pos (g q).isLt] at hlift
          change (colorConfig c.cup false).Cup [_, _, _, _, _, (emb (g q)).val] at hlift
          rw [hgs] at hlift
          exact not_srcCup7_of_endCap6 c nc noOct s.isLt hlift hsS
        · intro hE
          obtain ⟨w, hB⟩ := (Finset.mem_filter.mp hE).2.2
          obtain ⟨xs, len, chain, inside⟩ := ResidualRanks.list_witness hB
          have hlen : xs.length = 4 := by simp at len; omega
          obtain ⟨r3, r4, r5, r6, rfl⟩ := List.length_eq_four.mp hlen
          have hr6 : r6 < Z.card := Finset.mem_range.mp (inside r6 (by simp))
          have ho := chain.1; simp only [List.isChain_cons_cons] at ho
          have hw : w < Z.card := by omega
          have hlift := (lift_cup6_restrict c Z false hr6 chain).1
          simp only [embNat, dif_pos (g q).isLt, dif_pos hw, dif_pos hr6] at hlift
          change (colorConfig c.cup false).Cup [(emb (g q)).val, (emb ⟨w, hw⟩).val, _, _, _, (emb ⟨r6, hr6⟩).val] at hlift
          rw [hgs] at hlift
          have huniq := (lockOf_spec c nc noOct hsK).2.1 _ _ _ _ _ hlift (emb ⟨r6, hr6⟩).isLt
          rw [hsq] at huniq
          have hqZ : q ∈ Z := by
            have : q = emb ⟨w, hw⟩ := Fin.ext huniq.symm
            rw [this]; exact Z.orderEmbOfFin_mem rfl ⟨w, hw⟩
          exact (Finset.mem_sdiff.mp hqZ).2 hqL0
      calc L0.card = (L0.image g).card := (Finset.card_image_of_injOn hg_inj).symm
        _ ≤ (initPrivP cZ \ initPrivE cZ).card := Finset.card_le_card hg_maps
    · have : L0 = ∅ := Finset.not_nonempty_iff_eq_empty.mp hL0_ne
      simp [this]
  have hbal := balanced_exception_bound hu cZ hZ_noCap hZ_noCup hZ_noOct
  have hpart := sector_partition_card c
  have hdef := exact_sector_deficit_identity hu hT c nc noOct
  have hz := card_B_sdiff_S_le hT c nc noOct
  change 5 * Z.card + 4 * (initPrivP cZ \ initPrivE cZ).card ≤ 490 + 8 * u at hbal
  change (S \ B).card + (B \ S).card + (S ∩ B).card + (sectorO c).card = n at hpart
  change u + T = (S ∩ B).card + (sectorO c).card + (u - (domainI c).card) +
    (T - (domainY c nc noOct).card) + (∑ q ∈ lockSet c nc noOct, ((penultSet c nc noOct q).card - 1)) +
    (lockSet c nc noOct \ sectorO c).card at hdef
  change (B \ S).card ≤ T at hz
  dsimp only
  change 10 * T ≤ 490 + 8 * u + (lockSet c nc noOct).card + 5 * (T - (B \ S).card) +
    5 * ((u - (domainI c).card) + (T - (domainY c nc noOct).card) +
      (∑ q ∈ lockSet c nc noOct, ((penultSet c nc noOct q).card - 1)) +
      (lockSet c nc noOct \ sectorO c).card)
  omega

end UniversalExchange

end ES8H3
