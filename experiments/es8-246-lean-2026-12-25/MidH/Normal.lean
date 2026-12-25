import Mid.Normal

/-!
# The normal form keeps labels and colours

`Mod.normal` (`Mid.Normal`) says only that a normal form exists. The construction renames points and keeps `lab` and `cap`;
`Mod.normalH` is the same proof with this in the statement (the last conjunct, proved by `rfl`).
-/

open TwoCase

namespace Mid

open B5Text (Nm Rows exists_rank)

section
variable {κ : Cls} {R : Rows} {K : List (Rows × ℕ)} {n : ℕ}

theorem Mod.normalH (M : Mod κ R K n) : ∃ M' : Mod κ R K n, M'.NF ∧
    (∀ v, (M'.nm v).kind = 2 → (M.nm v).kind = 2 ∧ (M'.nm v).idx ≤ (M.nm v).idx) ∧ M'.lab = M.lab ∧ M'.cap = M.cap := by
  classical
  let b (v : Fin n) : Bool := decide (∃ u, u < v ∧ M.lab u v = 10)
  obtain ⟨t, t1, t2, t3⟩ := exists_rank (fun u v : Fin n => u < v ∧ M.lab u v = 0)
    (Subrelation.wf (fun h => h.1) (wellFounded_lt (α := Fin n))) fun u => (M.nm u).kind = 0 ∨ ((M.nm u).kind = 6 ∧ b u = false)
  obtain ⟨s, s1, s2, s3⟩ := exists_rank (fun u v : Fin n => u < v ∧ M.lab u v = 10 ∧ (κ.a = 0 ∨ (M.nm u).kind = 5))
    (Subrelation.wf (fun h => h.1) (wellFounded_lt (α := Fin n))) fun u => (M.nm u).kind = 5
  obtain ⟨d, d1, d2, d3⟩ := exists_rank (fun w v : Fin n => v < w ∧ M.lab v w = 0)
    (Subrelation.wf (fun h => h.1) (wellFounded_gt (α := Fin n))) fun u => (M.nm u).kind = 2
  have z {u v} (uv : u < v) (h : M.lab u v = 0) := adm_zero.mp (h ▸ M.label u v uv)
  have e {u v} (uv : u < v) (h : M.lab u v = 10) := adm_ten.mp (h ▸ M.label u v uv)
  have hb {u v} (uv : u < v) (h : M.lab u v = 10) : b v = true := decide_eq_true ⟨u, uv, h⟩
  have t3 := t3 (fun v => if (M.nm v).kind = 0 then (M.nm v).idx else 0) fun u v h l => by
    have o := z h.1 h.2
    have kv : (M.nm v).kind = 0 := l.resolve_right fun k => o.2.2.2.1 k.1
    simp only [kv, if_true]
    have o1 := o.2.1 kv
    exact ⟨o1, fun _ => by split
                           · next k => exact o.2.2.2.2.2.1 k kv
                           · exact o1⟩
  have s3 := s3 (fun v => (M.nm v).idx) fun u v h l => by
    have o := e h.1 h.2.1
    have ha := h.2.2
    have o1 := o.2.1 l
    refine ⟨?_, fun k => o.2.2.2.2.2 k l⟩
    rcases ha with ha | ha
    · rcases o1 with o1 | o1
      exacts [o1, absurd ha o1.1]
    · exact Nat.lt_of_le_of_lt (Nat.zero_le _) (o.2.2.2.2.2 ha l)
  have d3 := d3 (fun v => (M.nm v).idx) fun w v h l => by
    have o := z h.1 h.2
    exact ⟨idx_pos (M.mem v) l, fun k => o.2.2.2.2.2.2 l k⟩
  let nm' (v : Fin n) := rename (M.nm v) (b v) (t v) (s v) (d v)
  have kd (v) : (nm' v).kind = if (M.nm v).kind = 6 ∧ b v = false then 0 else if (M.nm v).kind = 2 ∧ d v = 0 then 1 else (M.nm v).kind := rfl
  have ix (v) : (nm' v).idx = if (M.nm v).kind = 0 then t v else if (M.nm v).kind = 6 ∧ b v = false then 0 else
    if (M.nm v).kind = 5 then s v else if (M.nm v).kind = 2 then d v else (M.nm v).idx := rfl
  have t0 (v) (h : (M.nm v).kind = 6 ∧ b v = false) : t v = 0 := by
    have := t3 v (Or.inr h); dsimp only at this; rw [if_neg (by omega)] at this; omega
  have lab' : ∀ u v, u < v → adm κ (M.lab u v) (nm' u) (nm' v) = true := by
    intro u v uv
    by_cases h : M.lab u v = 0
    · rw [h]
      exact adm_rename0 (h ▸ M.label u v uv) (t1 u v ⟨uv, h⟩) (d1 v u ⟨uv, h⟩)
    · by_cases h1 : M.lab u v = 10
      · rw [h1]
        show adm κ 10 (rename _ _ _ _ _) (rename _ (b v) _ _ _) = true
        rw [hb uv h1]
        exact adm_rename10 (h1 ▸ M.label u v uv) (fun _ k => (s1 u v ⟨uv, h1, k⟩).1) fun k _ => (s1 u v ⟨uv, h1, .inr k⟩).2 k
      · have o := M.label u v uv
        rw [adm_blk h h1] at o ⊢
        exact o
  have kc (v) : ((M.nm v).kind = 6 ∧ b v = false ∧ (nm' v).kind = 0) ∨ ((M.nm v).kind = 2 ∧ d v = 0 ∧ (nm' v).kind = 1) ∨
      (((M.nm v).kind ≠ 6 ∨ b v = true) ∧ ((M.nm v).kind ≠ 2 ∨ d v ≠ 0) ∧ (nm' v).kind = (M.nm v).kind) := by
    rw [kd]
    by_cases h1 : (M.nm v).kind = 6 ∧ b v = false
    · exact .inl ⟨h1.1, h1.2, if_pos h1⟩
    · rw [if_neg h1]
      by_cases h2 : (M.nm v).kind = 2 ∧ d v = 0
      · exact .inr (.inl ⟨h2.1, h2.2, if_pos h2⟩)
      · refine .inr (.inr ⟨?_, by omega, if_neg h2⟩)
        by_cases h3 : (M.nm v).kind = 6
        · exact .inr (by simpa [h3] using h1)
        · exact .inl h3
  have k0 {v} : (nm' v).kind = 0 ↔ (M.nm v).kind = 0 ∨ ((M.nm v).kind = 6 ∧ b v = false) := by
    rcases kc v with h | h | h
    · exact ⟨fun _ => .inr ⟨h.1, h.2.1⟩, fun _ => h.2.2⟩
    · exact ⟨fun k => by omega, fun k => by omega⟩
    · rw [h.2.2]
      refine ⟨.inl, fun k => k.elim id fun k => ?_⟩
      rcases h.1 with x | x
      · exact absurd k.1 x
      · rw [k.2] at x; exact absurd x (by decide)
  have k2 {v} : (nm' v).kind = 2 ↔ (M.nm v).kind = 2 ∧ d v ≠ 0 := by have := kc v; omega
  have k5 {v} : (nm' v).kind = 5 ↔ (M.nm v).kind = 5 := by have := kc v; omega
  have k6 {v} : (nm' v).kind = 6 ↔ (M.nm v).kind = 6 ∧ b v = true := by
    rcases kc v with h | h | h
    · exact ⟨fun k => by omega, fun k => by rw [h.2.1] at k; exact absurd k.2 (by decide)⟩
    · exact ⟨fun k => by omega, fun k => by omega⟩
    · rw [h.2.2]; exact ⟨fun k => ⟨k, h.1.resolve_left (absurd k)⟩, fun k => k.1⟩
  have i0 {v} (k : (nm' v).kind = 0) : (nm' v).idx = t v := by
    rw [ix]
    rcases k0.mp k with k | k
    · rw [if_pos k]
    · rw [if_neg (by omega), if_pos k, t0 v k]
  have i2 {v} (k : (nm' v).kind = 2) : (nm' v).idx = d v := by
    have k := (k2.mp k).1
    rw [ix, if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos k]
  have i5 {v} (k : (nm' v).kind = 5) : (nm' v).idx = s v := by
    have k := k5.mp k
    rw [ix, if_neg (by omega), if_neg (by omega), if_pos k]
  refine ⟨⟨nm', M.lab, M.cap, fun v => ?_, fun u v h => ?_, lab', fun u v w uv vw => ?_, M.four, M.len, M.octagon, fun q hq => ?_⟩, ⟨?_, ?_⟩, ?_, rfl, rfl⟩
  · refine rename_mem (M.mem v) (fun k => ?_) (fun k => s3 v k) (fun k => d3 v k)
    have := t3 v (.inl k); dsimp only at this; rwa [if_pos k] at this
  · rcases lt_trichotomy u v with uv | uv | uv
    · have := lab' u v uv; rw [h, adm_self] at this; exact absurd this (by decide)
    · exact uv
    · have := lab' v u uv; rw [h, adm_self] at this; exact absurd this (by decide)
  · have o := M.col u v w uv vw
    revert o
    generalize M.cap u v w = q
    unfold ok
    cases q
    · simp only [Bool.false_eq_true, if_false, decide_eq_true_eq]
      exact Or.imp_right (Or.imp (fun h => ⟨h.1, h.2.1, k0.mpr (.inl h.2.2)⟩) fun h => ⟨h.1, h.2.1, k5.mpr h.2.2⟩)
    · simp only [if_true, decide_eq_true_eq]
      exact Or.imp_right (Or.imp (fun h => ⟨h.1, h.2.1, k2.mpr ⟨h.2.2, by have := (d1 w v ⟨vw, h.2.1⟩).1; omega⟩⟩)
        fun h => ⟨h.1, h.2.1, k6.mpr ⟨h.2.2, hb uv h.1⟩⟩)
  · exact M.count q hq
  · intro v h
    show ∃ u, u < v ∧ M.lab u v = into (nm' v) ∧ prev κ (nm' u) (nm' v) = true
    simp only [hasPrev, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at h
    rcases h with (⟨k, i⟩ | ⟨k, i⟩) | k
    · have i := i0 k ▸ Nat.le_of_ble_eq_true i
      obtain ⟨u, ⟨uv, h0⟩, h⟩ := t2 v i
      refine ⟨u, uv, by rw [h0, into, if_pos k], ?_⟩
      rw [prev, if_pos k, Bool.and_eq_true, i0 k]
      refine ⟨h0 ▸ lab' u v uv, ?_⟩
      by_cases e : t v = 1
      · rw [if_pos e] at h ⊢
        by_cases ku : (nm' u).kind = 0
        · simp [i0 ku, h (k0.mp ku)]
        · simp [ku]
      · rw [if_neg e] at h ⊢
        have ku := k0.mpr h.1
        simp [ku, i0 ku, h.2]
    · have i := i5 k ▸ Nat.le_of_ble_eq_true i
      obtain ⟨u, ⟨uv, h0, ha⟩, h⟩ := s2 v i
      refine ⟨u, uv, by rw [h0, into, if_neg (by omega)], ?_⟩
      rw [prev, if_neg (by omega), if_pos k, Bool.and_eq_true, i5 k]
      refine ⟨h0 ▸ lab' u v uv, ?_⟩
      by_cases e : s v = 1
      · rw [if_pos e] at h
        by_cases a0 : κ.a = 0
        · rw [if_pos ⟨e, a0⟩]
          by_cases ku : (nm' u).kind = 5
          · simp [i5 ku, h (k5.mp ku)]
          · simp [ku]
        · have ku := ha.resolve_left a0
          rw [if_neg fun x => a0 x.2]
          simp [k5.mpr ku, i5 (k5.mpr ku), h ku, e]
      · rw [if_neg e] at h
        rw [if_neg fun x => e x.1]
        simp [k5.mpr h.1, i5 (k5.mpr h.1), h.2]
    · obtain ⟨u, uv, h0⟩ := of_decide_eq_true (k6.mp k).2
      refine ⟨u, uv, by rw [h0, into, if_neg (by omega)], ?_⟩
      rw [prev, if_neg (by omega), if_neg (by omega)]
      exact h0 ▸ lab' u v uv
  · intro v k
    show ∃ w, v < w ∧ M.lab v w = 0 ∧ next κ (nm' v) (nm' w) = true
    have k : (nm' v).kind = 2 := k
    obtain ⟨w, ⟨vw, h0⟩, h⟩ := d2 v (Nat.one_le_iff_ne_zero.mpr (k2.mp k).2)
    refine ⟨w, vw, h0, ?_⟩
    rw [next, Bool.and_eq_true, i2 k]
    refine ⟨h0 ▸ lab' v w vw, ?_⟩
    by_cases e : d v = 1
    · rw [if_pos e] at h ⊢
      have : (nm' w).kind ≠ 2 := fun x => (k2.mp x).2 (h (k2.mp x).1)
      simp [this]
    · rw [if_neg e] at h ⊢
      have kw := k2.mpr ⟨h.1, show d w ≠ 0 by omega⟩
      simp [kw, i2 kw, h.2]
  · intro v k
    have k : (nm' v).kind = 2 := k
    exact ⟨(k2.mp k).1, (i2 k).trans_le (d3 v (k2.mp k).1)⟩

end

end Mid
