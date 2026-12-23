import B5Text.Verdict

/-!
# Normal forms: every model has a normal form

The index of a Low name becomes the length of the longest chain of type-0 edges into it (counting predecessors that are not Low once),
the index of a HighB name the length of the longest such chain out of it; index 0 turns HighB into High0. Order, colours, label types,
rows and heights stay, so the caps and rule H5 stay too. The new names are distinct because no name is admissible before itself.
-/

open TwoCase

namespace B5Text

/-! ### Ranks -/

theorem exists_rank {α : Type*} [Fintype α] (E : α → α → Prop) (wf : WellFounded E) (L : α → Prop) :
    ∃ f : α → ℕ, (∀ u v, E u v → 1 ≤ f v ∧ (L u → f u < f v)) ∧
      (∀ v, 1 ≤ f v → ∃ u, E u v ∧ if f v = 1 then (L u → f u = 0) else L u ∧ f u + 1 = f v) ∧
      ∀ g : α → ℕ, (∀ u v, E u v → L v → 1 ≤ g v ∧ (L u → g u < g v)) → ∀ v, L v → f v ≤ g v := by
  classical
  obtain ⟨f, hf⟩ : ∃ f : α → ℕ, ∀ v, f v = if ∃ u, E u v then 1 + (Finset.univ.filter fun u => E u v ∧ L u).sup f else 0 := by
    let F (v : α) (ih : ∀ u, E u v → ℕ) : ℕ :=
      if ∃ u, E u v then 1 + Finset.univ.sup fun u => if h : E u v ∧ L u then ih u h.1 else 0 else 0
    refine ⟨wf.fix F, fun v => ?_⟩
    rw [wf.fix_eq]
    simp only [F]
    refine if_congr Iff.rfl (congrArg (1 + ·) (le_antisymm (Finset.sup_le fun u _ => ?_) (Finset.sup_le fun u hu => ?_))) rfl
    · by_cases h : E u v ∧ L u
      · rw [dif_pos h]; exact Finset.le_sup (f := wf.fix F) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩)
      · rw [dif_neg h]; exact Nat.zero_le _
    · have := Finset.le_sup (f := fun u => if h : E u v ∧ L u then wf.fix F u else 0) (Finset.mem_univ u)
      simpa only [dif_pos (Finset.mem_filter.mp hu).2] using this
  have le {u v} (e : E u v) (l : L u) : f u ≤ (Finset.univ.filter fun u => E u v ∧ L u).sup f :=
    Finset.le_sup (Finset.mem_filter.mpr ⟨Finset.mem_univ _, e, l⟩)
  refine ⟨f, fun u v e => ?_, fun v hv => ?_, fun g hg v => ?_⟩
  · rw [hf v, if_pos ⟨u, e⟩]
    exact ⟨by omega, fun l => by have := le e l; omega⟩
  · by_cases h : ∃ u, E u v
    · have h1 := hf v
      rw [if_pos h] at h1
      by_cases h0 : (Finset.univ.filter fun u => E u v ∧ L u).sup f = 0
      · obtain ⟨u, e⟩ := h
        exact ⟨u, e, by rw [if_pos (by omega)]; intro l; have := le e l; omega⟩
      · have ne : (Finset.univ.filter fun u => E u v ∧ L u).Nonempty := by
          rw [Finset.nonempty_iff_ne_empty]; intro h; rw [h] at h0; exact h0 rfl
        obtain ⟨u, hu, e⟩ := Finset.exists_mem_eq_sup _ ne f
        have hu := (Finset.mem_filter.mp hu).2
        exact ⟨u, hu.1, by rw [if_neg (by omega)]; exact ⟨hu.2, by omega⟩⟩
    · rw [hf v, if_neg h] at hv; omega
  · induction v using wf.induction with
    | _ v ih =>
      intro l
      rw [hf v]
      split
      · next h =>
        obtain ⟨u, e⟩ := h
        have := (hg u v e l).1
        have : (Finset.univ.filter fun u => E u v ∧ L u).sup f ≤ g v - 1 := Finset.sup_le fun w hw => by
          have hw := (Finset.mem_filter.mp hw).2
          have := ih w hw.1 hw.2
          have := (hg w v hw.1 l).2 hw.2
          omega
        omega
      · omega

/-! ### Names whose index changes -/

theorem low_mem {R : Rows} {x : Nm} (h : x ∈ names R) (k : x.kind = 0) :
    x.idx ≤ 3 ∧ ∀ t ≤ 3, ({ x with idx := t } : Nm) ∈ names R := by
  simp only [names, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_cons, List.not_mem_nil, or_false, List.mem_range] at h
  rcases h with (⟨r, hr, ⟨t, ht, rfl⟩ | rfl | rfl | rfl⟩ | ⟨p, -, rfl⟩) | ⟨p, -, rfl⟩
  · refine ⟨by show t ≤ 3; omega, fun s hs => ?_⟩
    simp only [names, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_range]
    exact Or.inl (Or.inl ⟨r, hr, Or.inl ⟨s, by omega, rfl⟩⟩)
  all_goals exact absurd k (by simp)

theorem high_mem {R : Rows} {x : Nm} (h : x ∈ names R) (k : x.kind = 2) :
    1 ≤ x.idx ∧ x.idx ≤ 2 ∧ ∀ d ≤ 2, ({ x with kind := if d = 0 then 1 else 2, idx := d } : Nm) ∈ names R := by
  simp only [names, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_cons, List.not_mem_nil, or_false, List.mem_range] at h
  rcases h with (⟨r, hr, ⟨t, ht, rfl⟩ | rfl | rfl | rfl⟩ | ⟨p, -, rfl⟩) | ⟨p, -, rfl⟩
  case inl.inl.inr.inr.inl | inl.inl.inr.inr.inr =>
    refine ⟨by simp, by simp, fun d hd => ?_⟩
    simp only [names, List.mem_append, List.mem_flatMap, List.mem_cons]
    refine Or.inl (Or.inl ⟨r, hr, Or.inr ?_⟩)
    obtain rfl | rfl | rfl : d = 0 ∨ d = 1 ∨ d = 2 := by omega
    all_goals simp
  all_goals exact absurd k (by simp)

theorem adm_self (l : ℕ) (x : Nm) : adm l x x = false := by
  rw [Bool.eq_false_iff]
  intro h
  unfold adm at h
  split at h
  · simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
    rcases h2 with h2 | h2 | h2
    · exact lt_irrefl _ (h3 h2 h2)
    · simp [h2] at h1
    · exact lt_irrefl _ (h4 h2 h2)
  · have := of_decide_eq_true h; omega

/-- the new name -/
def rename (x : Nm) (t d : ℕ) : Nm :=
  if x.kind = 0 then { x with idx := t } else if x.kind = 2 then { x with kind := if d = 0 then 1 else 2, idx := d } else x

section
variable {R : Rows} {K : List (Rows × ℕ)} {h5 n : ℕ}

theorem rename_h (x : Nm) (t d i : ℕ) : (rename x t d).h i = x.h i := by
  unfold rename; split
  · rfl
  · split <;> rfl

theorem rename_rows (x : Nm) (t d : ℕ) : (rename x t d).rows = x.rows := by
  unfold rename; split
  · rfl
  · split <;> rfl

theorem kind0 {x : Nm} {t d : ℕ} : (rename x t d).kind = 0 ↔ x.kind = 0 := by
  unfold rename; split
  · rfl
  · split
    · next h => simp only [h]; split <;> omega
    · rfl

theorem kind4 {x : Nm} {t d : ℕ} : (rename x t d).kind = 4 ↔ x.kind = 4 := by
  unfold rename; split
  · rfl
  · split
    · next h => simp only [h]; split <;> omega
    · rfl

theorem kind2 {x : Nm} {t d : ℕ} : (rename x t d).kind = 2 ↔ x.kind = 2 ∧ d ≠ 0 := by
  unfold rename; split
  · next h => simp only [h]; omega
  · split
    · next h => simp only [h, true_and]; split <;> simp_all
    · next h => simp only [h, false_and]

theorem idx0 {x : Nm} {t d : ℕ} (h : x.kind = 0) : (rename x t d).idx = t := by rw [rename, if_pos h]
theorem idx2 {x : Nm} {t d : ℕ} (h : x.kind = 2) : (rename x t d).idx = d := by rw [rename, if_neg (by omega), if_pos h]

theorem adm_zero {x y : Nm} : adm 0 x y = true ↔ (if y.kind = 0 then 1 ≤ y.idx else y.kind ≠ 4) ∧ (x.kind = 0 ∨ x.kind = 4 ∨ x.kind = 2) ∧
    (x.kind = 0 → y.kind = 0 → x.idx < y.idx) ∧ (x.kind = 2 → y.kind = 2 → y.idx < x.idx) := by
  unfold adm
  rw [if_pos rfl]
  simp only [Bool.and_eq_true, decide_eq_true_eq, and_assoc]
  split <;> simp

/-- **Normal form** for every row set, all caps and with or without rule H5 -/
theorem Mod.normal (M : Mod R K h5 n) : ∃ M' : Mod R K h5 n, M'.NF := by
  obtain ⟨t, t1, t2, t3⟩ := exists_rank (fun u v : Fin n => u < v ∧ M.lab u v = 0)
    (Subrelation.wf (fun h => h.1) (wellFounded_lt (α := Fin n))) fun u => (M.nm u).kind = 0
  obtain ⟨d, d1, d2, d3⟩ := exists_rank (fun w v : Fin n => v < w ∧ M.lab v w = 0)
    (Subrelation.wf (fun h => h.1) (wellFounded_gt (α := Fin n))) fun u => (M.nm u).kind = 2
  have old {u v} (uv : u < v) (h : M.lab u v = 0) := adm_zero.mp (h ▸ M.label u v uv)
  have t3 := t3 (fun v => (M.nm v).idx) fun u v e l => by
    have o := old e.1 e.2
    rw [if_pos l] at o
    exact ⟨o.1, fun k => o.2.2.1 k l⟩
  have d3 := d3 (fun v => (M.nm v).idx) fun w v e l =>
    ⟨(high_mem (M.mem v) l).1, fun k => (old e.1 e.2).2.2.2 l k⟩
  let nm' (v : Fin n) := rename (M.nm v) (t v) (d v)
  have lab' : ∀ u v, u < v → adm (M.lab u v) (nm' u) (nm' v) = true := by
    intro u v uv
    have o := M.label u v uv
    by_cases h : M.lab u v = 0
    · rw [h] at o ⊢
      have o := adm_zero.mp o
      have a := t1 u v ⟨uv, h⟩
      have b := d1 v u ⟨uv, h⟩
      rw [adm_zero]
      simp only [nm', kind0, kind2, kind4, ne_eq]
      refine ⟨?_, ?_, fun ku kv => ?_, fun ku kv => ?_⟩
      · split
        · next kv => rw [idx0 kv]; exact a.1
        · next kv => rw [if_neg kv] at o; exact o.1
      · rcases o.2.1 with k | k | k
        exacts [Or.inl k, Or.inr (Or.inl k), Or.inr (Or.inr ⟨k, by have := b.1; omega⟩)]
      · rw [idx0 ku, idx0 kv]; exact a.2 ku
      · rw [idx2 ku.1, idx2 kv.1]; exact b.2 kv.1
    · unfold adm at o ⊢
      rw [if_neg h] at o ⊢
      simpa only [nm', rename_h] using o
  refine ⟨⟨nm', M.lab, M.cap, fun v => ?_, fun u v e => ?_, lab', fun u v z uv vz => ?_, M.slope, M.four, M.octagon, fun q hq => ?_⟩, ?_⟩
  · have hm := M.mem v
    simp only [nm', rename]
    split
    · next k => exact (low_mem hm k).2 _ ((t3 v k).trans (low_mem hm k).1)
    · split
      · next k => exact (high_mem hm k).2.2 _ ((d3 v k).trans (high_mem hm k).2.1)
      · exact hm
  · rcases lt_trichotomy u v with uv | uv | uv
    · have := lab' u v uv; rw [e, adm_self] at this; exact absurd this (by decide)
    · exact uv
    · have := lab' v u uv; rw [e, adm_self] at this; exact absurd this (by decide)
  · have o := M.col u v z uv vz
    revert o
    generalize M.cap u v z = q
    have b (h : M.lab v z = 0) := (d1 z v ⟨vz, h⟩).1
    unfold ok
    cases q
    · simp only [Bool.false_eq_true, if_false, decide_eq_true_eq, nm', rename]
      refine Or.imp_right fun h => ⟨h.1, h.2.1, by rw [if_pos h.2.2]; exact h.2.2⟩
    · simp only [if_true, decide_eq_true_eq, nm', rename]
      refine Or.imp_right fun h => ⟨h.1, h.2.1, ?_⟩
      have := b h.2.1
      rw [if_neg (by omega), if_pos h.2.2]
      exact if_neg (by omega)
  · refine le_trans (le_of_eq ?_) (M.count q hq)
    simp only [Nm.inRows, nm', rename_rows]
  · constructor
    · intro v k i
      have k := kind0.mp k
      have i : 1 ≤ t v := (idx0 (t := t v) (d := d v) k).symm ▸ i
      obtain ⟨u, ⟨uv, h0⟩, h⟩ := t2 v i
      refine ⟨u, uv, h0, ?_⟩
      show prevLow (nm' u) (nm' v) = true
      rw [prevLow, Bool.and_eq_true, show (nm' v).idx = t v from idx0 k]
      refine ⟨h0 ▸ lab' u v uv, ?_⟩
      by_cases e : t v = 1
      · rw [if_pos e] at h ⊢
        by_cases ku : (M.nm u).kind = 0
        · simp [show (nm' u).idx = t u from idx0 ku, h ku]
        · simp [show ¬ (nm' u).kind = 0 from fun x => ku (kind0.mp x)]
      · rw [if_neg e] at h ⊢
        simp [show (nm' u).idx = t u from idx0 h.1, show (nm' u).kind = 0 from kind0.mpr h.1, h.2]
    · intro v k
      obtain ⟨k, i⟩ := kind2.mp k
      obtain ⟨w, ⟨vw, h0⟩, h⟩ := d2 v (by omega)
      refine ⟨w, vw, h0, ?_⟩
      show nextHB (nm' v) (nm' w) = true
      rw [nextHB, Bool.and_eq_true, show (nm' v).idx = d v from idx2 k]
      refine ⟨h0 ▸ lab' v w vw, ?_⟩
      by_cases e : d v = 1
      · rw [if_pos e] at h ⊢
        simp [show ¬ (nm' w).kind = 2 from fun x => (kind2.mp x).2 (h (kind2.mp x).1)]
      · rw [if_neg e] at h ⊢
        simp [show (nm' w).idx = d w from idx2 h.1, show (nm' w).kind = 2 from kind2.mpr ⟨h.1, by omega⟩, h.2]

/-- **From a verdict to "no model"**, for every row set `R`, all caps `K`, every size `m`, every generator output and all flags. -/
theorem Refuted.no_model {m : ℕ} {O : Opt} {G : GenOut} {cores : List ℕ} (V : Refuted R K m O G cores) (hN : (names R).Nodup)
    (hm : m ≤ n) : IsEmpty (Mod R K O.h5 n) :=
  ⟨fun M => by obtain ⟨M', h⟩ := M.normal; exact V.no_mod hN hm M' fun _ => h⟩

end

end B5Text
