import Mid.Verdict

/-!
# Every model has a normal form, and a model of a class is a model of every larger class

`Mod.normal`: Low, HighA and HighB names get the length of a longest chain of labels Σ0 / Σ1 as index, an LB name without incoming label Σ1
becomes the Low name of index 0. The indices do not grow, so names excluded before stay excluded.
`Mod.mono`: more free letters or more letters of `D` only allow more names and more label types.
-/

open TwoCase

namespace Mid

open B5Text (Nm Rows exists_rank)

theorem adm_zero {κ : Cls} {x y : Nm} : adm κ 0 x y = true ↔ 0 < κ.p + κ.r ∧ (y.kind = 0 → 1 ≤ y.idx) ∧ y.kind ≠ 4 ∧ y.kind ≠ 6 ∧
    (x.kind = 0 ∨ x.kind = 4 ∨ x.kind = 2 ∨ x.kind = 6) ∧ (x.kind = 0 → y.kind = 0 → x.idx < y.idx) ∧
    (x.kind = 2 → y.kind = 2 → y.idx < x.idx) := by
  unfold adm
  rw [if_pos rfl]
  by_cases h : y.kind = 0
  · rw [if_pos h]
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨fun H => ⟨H.1.1.1.1, fun _ => H.1.1.1.2, by omega, by omega, H.1.1.2, H.1.2, H.2⟩,
      fun H => ⟨⟨⟨⟨H.1, H.2.1 h⟩, H.2.2.2.2.1⟩, H.2.2.2.2.2.1⟩, H.2.2.2.2.2.2⟩⟩
  · rw [if_neg h]
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨fun H => ⟨H.1.1.1.1, fun k => absurd k h, H.1.1.1.2.1, H.1.1.1.2.2, H.1.1.2, H.1.2, H.2⟩,
      fun H => ⟨⟨⟨⟨H.1, H.2.2.1, H.2.2.2.1⟩, H.2.2.2.2.1⟩, H.2.2.2.2.2.1⟩, H.2.2.2.2.2.2⟩⟩

theorem adm_ten {κ : Cls} {x y : Nm} : adm κ 10 x y = true ↔ 0 < κ.q + κ.a ∧ (y.kind = 5 → 1 ≤ y.idx ∨ (κ.a ≠ 0 ∧ x.kind ≠ 5)) ∧
    (y.kind = 1 ∨ y.kind = 2 ∨ y.kind = 4 ∨ y.kind = 5 ∨ y.kind = 6) ∧ ¬ (y.kind = 6 ∧ x.kind = 6) ∧
    (x.kind = 0 ∨ x.kind = 3 ∨ x.kind = 5 ∨ x.kind = 6) ∧ (x.kind = 5 → y.kind = 5 → x.idx < y.idx) := by
  unfold adm
  rw [if_neg (by decide), if_pos rfl]
  by_cases h : y.kind = 5
  · rw [if_pos h]
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨fun H => ⟨H.1.1.1, fun _ => H.1.1.2, by omega, by omega, H.1.2, H.2⟩, fun H => ⟨⟨⟨H.1, H.2.1 h⟩, H.2.2.2.2.1⟩, H.2.2.2.2.2⟩⟩
  · rw [if_neg h]
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨fun H => ⟨H.1.1.1, fun k => absurd k h, by omega, by omega, H.1.2, H.2⟩, fun H => ⟨⟨⟨H.1, by omega⟩, H.2.2.2.2.1⟩, H.2.2.2.2.2⟩⟩

theorem adm_blk {κ : Cls} {l : ℕ} (h0 : l ≠ 0) (h1 : l ≠ 10) (x y : Nm) : adm κ l x y =
    decide (l ≤ 9 ∧ x.h ((l - 1) / 3) < 1 + (l - 1) % 3 ∧ 1 + (l - 1) % 3 ≤ y.h ((l - 1) / 3)) := by
  unfold adm; rw [if_neg h0, if_neg h1]

theorem adm_self (κ : Cls) (l : ℕ) (x : Nm) : adm κ l x x = false := by
  rw [Bool.eq_false_iff]
  intro h
  by_cases h0 : l = 0
  · subst h0; have := adm_zero.mp h; omega
  · by_cases h1 : l = 10
    · subst h1; have := adm_ten.mp h; omega
    · rw [adm_blk h0 h1] at h; have := of_decide_eq_true h; omega

/-! ### Larger classes -/

/-- `κ ≤ κ'` in every number -/
structure Cls.Le (κ κ' : Cls) : Prop where
  p : κ.p ≤ κ'.p
  q : κ.q ≤ κ'.q
  r : κ.r ≤ κ'.r
  a : κ.a ≤ κ'.a

theorem mem_names {κ : Cls} {R : Rows} {x : Nm} : x ∈ names κ R ↔
    (∃ r ∈ R, (∃ t < κ.p + 1, x = ⟨0, t, [r], r.2 - 2, r.1 - 1, 0⟩) ∨ (∃ t < κ.q, x = ⟨5, t, [r], 3, r.2 - 1, r.1⟩) ∨
      x = ⟨1, 0, [r], 3, r.2 - 1, r.1⟩ ∨ (∃ t < κ.r, x = ⟨2, t + 1, [r], 3, r.2 - 1, r.1⟩) ∨
      (κ.a ≠ 0 ∧ x = ⟨6, 1, [r], r.2 - 2, r.1 - 1, 0⟩)) ∨ (x.kind = 3 ∨ x.kind = 4) ∧ x ∈ names ⟨0, 0, 0, 0⟩ R := by
  simp only [names, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_range, List.mem_singleton]
  constructor
  · rintro ((⟨r, hr, h⟩ | h) | h)
    · refine Or.inl ⟨r, hr, ?_⟩
      rcases h with (((⟨t, ht, rfl⟩ | ⟨t, ht, rfl⟩) | rfl) | ⟨t, ht, rfl⟩) | h
      · exact Or.inl ⟨t, ht, rfl⟩
      · exact Or.inr (Or.inl ⟨t, ht, rfl⟩)
      · exact Or.inr (Or.inr (Or.inl rfl))
      · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨t, ht, rfl⟩)))
      · split at h
        · exact absurd h List.not_mem_nil
        · next ha => exact Or.inr (Or.inr (Or.inr (Or.inr ⟨ha, List.mem_singleton.mp h⟩)))
    · exact Or.inr ⟨Or.inl (by obtain ⟨y, -, rfl⟩ := h; rfl), Or.inl (Or.inr h)⟩
    · exact Or.inr ⟨Or.inr (by obtain ⟨y, -, rfl⟩ := h; rfl), Or.inr h⟩
  · rintro (⟨r, hr, h⟩ | ⟨k, h⟩)
    · refine Or.inl (Or.inl ⟨r, hr, ?_⟩)
      rcases h with ⟨t, ht, rfl⟩ | ⟨t, ht, rfl⟩ | rfl | ⟨t, ht, rfl⟩ | ⟨ha, rfl⟩
      · exact Or.inl (Or.inl (Or.inl (Or.inl ⟨t, ht, rfl⟩)))
      · exact Or.inl (Or.inl (Or.inl (Or.inr ⟨t, ht, rfl⟩)))
      · exact Or.inl (Or.inl (Or.inr rfl))
      · exact Or.inl (Or.inr ⟨t, ht, rfl⟩)
      · exact Or.inr (by rw [if_neg ha]; exact List.mem_singleton_self _)
    · rcases h with (⟨r, hr, h⟩ | h) | h
      · rw [if_pos trivial] at h
        rcases h with (((⟨t, ht, rfl⟩ | ⟨t, ht, rfl⟩) | rfl) | ⟨t, ht, rfl⟩) | h
        any_goals exact absurd h List.not_mem_nil
        all_goals exact absurd k (by simp)
      · exact Or.inl (Or.inr h)
      · exact Or.inr h

theorem names_mono {κ κ' : Cls} (h : κ.Le κ') {R : Rows} {x : Nm} (hx : x ∈ names κ R) : x ∈ names κ' R := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  rw [mem_names] at hx ⊢
  rcases hx with ⟨r, hr, hx⟩ | hx
  · refine Or.inl ⟨r, hr, ?_⟩
    rcases hx with ⟨t, ht, e⟩ | ⟨t, ht, e⟩ | e | ⟨t, ht, e⟩ | ⟨ha, e⟩
    exacts [Or.inl ⟨t, by omega, e⟩, Or.inr (Or.inl ⟨t, by omega, e⟩), Or.inr (Or.inr (Or.inl e)),
      Or.inr (Or.inr (Or.inr (Or.inl ⟨t, by omega, e⟩))), Or.inr (Or.inr (Or.inr (Or.inr ⟨by omega, e⟩)))]
  · exact Or.inr hx

theorem adm_mono {κ κ' : Cls} (h : κ.Le κ') {l : ℕ} {x y : Nm} (hx : adm κ l x y = true) : adm κ' l x y = true := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  by_cases h0 : l = 0
  · subst h0; rw [adm_zero] at hx ⊢; omega
  · by_cases h1 : l = 10
    · subst h1; rw [adm_ten] at hx ⊢; omega
    · rwa [adm_blk h0 h1] at hx ⊢

section
variable {κ : Cls} {R : Rows} {K : List (Rows × ℕ)} {n : ℕ}

/-- **A model of a class is a model of every larger class**, with the same names. -/
def Mod.mono {κ' : Cls} (h : κ.Le κ') (M : Mod κ R K n) : Mod κ' R K n :=
  { M with mem := fun v => names_mono h (M.mem v), label := fun u v uv => adm_mono h (M.label u v uv) }

/-! ### The normal form -/

/-- the new name; `b`: an LB name keeps its kind -/
def rename (x : Nm) (b : Bool) (t s d : ℕ) : Nm :=
  { x with
    kind := if x.kind = 6 ∧ b = false then 0 else if x.kind = 2 ∧ d = 0 then 1 else x.kind
    idx := if x.kind = 0 then t else if x.kind = 6 ∧ b = false then 0 else if x.kind = 5 then s else if x.kind = 2 then d else x.idx }

theorem adm_rename0 {x y : Nm} {b b' : Bool} {t t' s s' d d' : ℕ} (o : adm κ 0 x y = true)
    (h1 : 1 ≤ t' ∧ (x.kind = 0 ∨ x.kind = 6 ∧ b = false → t < t')) (h2 : 1 ≤ d ∧ (y.kind = 2 → d' < d)) :
    adm κ 0 (rename x b t s d) (rename y b' t' s' d') = true := by
  rw [adm_zero] at o ⊢
  obtain ⟨o0, o1, o2, o3, o4, o5, o6⟩ := o
  have y6 (e : Bool) : ¬ (y.kind = 6 ∧ e = false) := fun h => o3 h.1
  have ky : (rename y b' t' s' d').kind = if y.kind = 2 ∧ d' = 0 then 1 else y.kind := by simp only [rename, if_neg (y6 b')]
  have iy : (rename y b' t' s' d').idx = if y.kind = 0 then t' else if y.kind = 5 then s' else if y.kind = 2 then d' else y.idx := by
    simp only [rename, if_neg (y6 b')]
  have hx : (((rename x b t s d).kind = 0 ∧ (rename x b t s d).idx < t') ∨ (rename x b t s d).kind = 4 ∨
      ((rename x b t s d).kind = 2 ∧ (rename x b t s d).idx = d) ∨ (rename x b t s d).kind = 6) := by
    rcases o4 with k | k | k | k
    · exact .inl ⟨by simp [rename, k], by simpa [rename, k] using h1.2 (.inl k)⟩
    · exact .inr (.inl (by simp [rename, k]))
    · exact .inr (.inr (.inl ⟨by simp [rename, k]; omega, by simp [rename, k]⟩))
    · cases b
      · exact .inl ⟨by simp [rename, k], by simp [rename, k]; omega⟩
      · exact .inr (.inr (.inr (by simp [rename, k])))
  rw [ky, iy]
  generalize (rename x b t s d).kind = k1 at *
  generalize (rename x b t s d).idx = i1 at *
  generalize y.kind = k2 at *
  clear ky iy o1 o4 o5 o6 y6
  refine ⟨o0, fun k => ?_, ?_, ?_, by omega, fun k k' => ?_, fun k k' => ?_⟩
  · split_ifs at k ⊢ <;> omega
  · split_ifs <;> omega
  · split_ifs <;> omega
  · split_ifs at k' ⊢ <;> omega
  · split_ifs at k' ⊢ <;> omega

theorem adm_rename10 {x y : Nm} {b : Bool} {t t' s s' d d' : ℕ} (o : adm κ 10 x y = true)
    (h1 : y.kind = 5 → (κ.a = 0 ∨ x.kind = 5) → 1 ≤ s') (h2 : x.kind = 5 → y.kind = 5 → s < s') :
    adm κ 10 (rename x b t s d) (rename y true t' s' d') = true := by
  rw [adm_ten] at o ⊢
  obtain ⟨o0, o1, o2, o3, o4, o5⟩ := o
  have ky : (rename y true t' s' d').kind = if y.kind = 2 ∧ d' = 0 then 1 else y.kind := by simp [rename]
  have iy : y.kind = 5 → (rename y true t' s' d').idx = s' := fun k => by simp [rename, k]
  have hx : (x.kind ≠ 5 ∧ (rename x b t s d).kind = 0) ∨ (x.kind ≠ 5 ∧ (rename x b t s d).kind = 3) ∨
      (x.kind = 5 ∧ (rename x b t s d).kind = 5 ∧ (rename x b t s d).idx = s) ∨ (x.kind = 6 ∧ (rename x b t s d).kind = 6) := by
    rcases o4 with k | k | k | k
    · exact .inl ⟨by omega, by simp [rename, k]⟩
    · exact .inr (.inl ⟨by omega, by simp [rename, k]⟩)
    · exact .inr (.inr (.inl ⟨k, by simp [rename, k], by simp [rename, k]⟩))
    · cases b
      · exact .inl ⟨by omega, by simp [rename, k]⟩
      · exact .inr (.inr (.inr ⟨k, by simp [rename, k]⟩))
  have k5 : (rename y true t' s' d').kind = 5 ↔ y.kind = 5 := by rw [ky]; split <;> omega
  have k6 : (rename y true t' s' d').kind = 6 ↔ y.kind = 6 := by rw [ky]; split <;> omega
  refine ⟨o0, fun k => ?_, by rw [ky]; split <;> omega, fun k => ?_, by omega, fun k k' => ?_⟩
  · have k := k5.mp k
    rw [iy k]
    by_cases ha : κ.a = 0 ∨ x.kind = 5
    · exact .inl (h1 k ha)
    · exact .inr (by omega)
  · have := k6.mp k.1; omega
  · have k' := k5.mp k'
    rw [iy k']
    have : x.kind = 5 := by omega
    have := h2 this k'; omega

theorem rename_mem {x : Nm} {b : Bool} {t s d : ℕ} (hx : x ∈ names κ R) (ht : x.kind = 0 → t ≤ x.idx) (hs : x.kind = 5 → s ≤ x.idx)
    (hd : x.kind = 2 → d ≤ x.idx) : rename x b t s d ∈ names κ R := by
  rw [mem_names] at hx ⊢
  rcases hx with ⟨r, hr, hx⟩ | ⟨k, hx⟩
  · refine Or.inl ⟨r, hr, ?_⟩
    rcases hx with ⟨i, hi, rfl⟩ | ⟨i, hi, rfl⟩ | rfl | ⟨i, hi, rfl⟩ | ⟨ha, rfl⟩
    · exact Or.inl ⟨t, by have := ht rfl; dsimp only at this; omega, by simp [rename]⟩
    · exact Or.inr (Or.inl ⟨s, by have := hs rfl; dsimp only at this; omega, by simp [rename]⟩)
    · exact Or.inr (Or.inr (Or.inl (by simp [rename])))
    · have := hd rfl; dsimp only at this
      rcases Nat.eq_zero_or_pos d with rfl | h
      · exact Or.inr (Or.inr (Or.inl (by simp [rename])))
      · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨d - 1, by omega, by simp [rename, show d ≠ 0 by omega, show d - 1 + 1 = d by omega]⟩)))
    · cases b
      · exact Or.inl ⟨0, by omega, by simp [rename]⟩
      · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨ha, by simp [rename]⟩)))
  · have : rename x b t s d = x := by
      obtain ⟨kd, _, _, _, _, _⟩ := x
      dsimp only at k
      rcases k with rfl | rfl <;> simp [rename]
    rw [this]; exact Or.inr ⟨k, hx⟩

theorem idx_pos {x : Nm} (hx : x ∈ names κ R) (k : x.kind = 2) : 1 ≤ x.idx := by
  rw [mem_names] at hx
  rcases hx with ⟨r, -, ⟨i, -, rfl⟩ | ⟨i, -, rfl⟩ | rfl | ⟨i, -, rfl⟩ | ⟨-, rfl⟩⟩ | ⟨h, -⟩
  exacts [absurd k (by simp), absurd k (by simp), absurd k (by simp), Nat.succ_pos i, absurd k (by simp), by omega]

/-- **Normal form.** The HighB indices do not grow. -/
theorem Mod.normal (M : Mod κ R K n) : ∃ M' : Mod κ R K n, M'.NF ∧ ∀ v, (M'.nm v).kind = 2 → (M.nm v).kind = 2 ∧ (M'.nm v).idx ≤ (M.nm v).idx := by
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
  refine ⟨⟨nm', M.lab, M.cap, fun v => ?_, fun u v h => ?_, lab', fun u v w uv vw => ?_, M.four, M.len, M.octagon, fun q hq => ?_⟩, ⟨?_, ?_⟩, ?_⟩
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
