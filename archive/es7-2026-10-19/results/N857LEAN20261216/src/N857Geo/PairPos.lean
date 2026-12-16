import N857Geo.Sem

/-!
# N857Geo.PairPos: soundness of `pairClauses`, `monoClauses`, and `ttClauses`

Proves:
- State separation + Lemma R (`label_domRef`): for owners `X < Y`, `labels X Y ∈ D'(idx X → idx Y)`.
- Min/max bounds over `drefList`: `mn0 ≤ d1 ≤ mx0` and `mn1 ≤ d2 ≤ mx1`, `can = true`.
- Soundness of `pairClauses`, `monoClauses`, and `ttClauses` (six-permutation test `TT`).
-/

namespace N857Geo
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
  ErdosSzekeres.Omission.StateInterface N857Enc

/-! ## State separation and Lemma R -/

theorem endingPath_pred {cup : ℕ → ℕ → ℕ → Bool} {color : Bool} {u v L : ℕ}
    (h : EndingPath cup color u v L) (hL : 3 ≤ L) :
    ∃ t, t < u ∧ EndingPath cup color t u (L - 1) ∧ cup t u v = color := by
  cases h with
  | pair _ => omega
  | step path _ same => exact ⟨_, (length_bounds path).2.2, by simpa using path, same⟩

theorem lemmaR_cup (M : Model) {X Y : ℕ} (hXY : X < Y) (hY : Y < M.n) :
    (labels M.cup X Y).2 ≤ column M.cup X 0 + 1 := by
  have hL := length_bounds (rank_attained M.cup true X Y hXY)
  by_cases h3 : 3 ≤ rank M.cup true X Y
  · obtain ⟨t, htX, path, -⟩ := endingPath_pred (rank_attained M.cup true X Y hXY) h3
    have hr := rank_ge path
    have hone := label_bounds57 M htX (lt_trans hXY hY)
    have hcol : (if 0 + 1 ≤ (labels M.cup t X).1 then (labels M.cup t X).2 else 0) ≤ column M.cup X 0 :=
      Finset.le_sup (f := fun u => if 0 + 1 ≤ (labels M.cup u X).1 then (labels M.cup u X).2 else 0)
        (Finset.mem_range.2 htX)
    rw [if_pos (by omega)] at hcol
    simp only [labels] at hcol ⊢
    omega
  · simp only [labels]; omega

theorem lemmaR_cap (M : Model) {X Y : ℕ} (hXY : X < Y) (hY : Y < M.n) (h2 : 2 ≤ (labels M.cup X Y).1) :
    1 ≤ column M.cup X ((labels M.cup X Y).1 - 2) := by
  have h3 : 3 ≤ rank M.cup false X Y := by simp only [labels] at h2; omega
  obtain ⟨t, htX, path, -⟩ := endingPath_pred (rank_attained M.cup false X Y hXY) h3
  have hr := rank_ge path
  have hone := label_bounds57 M htX (lt_trans hXY hY)
  have hcol : (if (labels M.cup X Y).1 - 2 + 1 ≤ (labels M.cup t X).1 then (labels M.cup t X).2 else 0) ≤
      column M.cup X ((labels M.cup X Y).1 - 2) :=
    Finset.le_sup (f := fun u => if (labels M.cup X Y).1 - 2 + 1 ≤ (labels M.cup u X).1 then
      (labels M.cup u X).2 else 0) (Finset.mem_range.2 htX)
  rw [if_pos (by simp only [labels] at hone ⊢; omega)] at hcol
  omega

theorem capH_profOf_ge (M : Model) {X Y : ℕ} (hXY : X < Y) (hY : Y < M.n) :
    (labels M.cup X Y).1 ≤ capH (profOf M.cup X) + 1 := by
  have bd := label_bounds57 M hXY hY
  have anti := column_antitone M.cup X
  unfold capH profOf
  simp only
  by_cases h2 : 2 ≤ (labels M.cup X Y).1
  · have hc := lemmaR_cap M hXY hY h2
    have a01 := anti (show 0 ≤ 1 by omega)
    rcases (show (labels M.cup X Y).1 = 2 ∨ (labels M.cup X Y).1 = 3 by omega)
      with e | e <;> rw [e] at hc <;> simp at hc <;> split_ifs <;> omega
  · omega

theorem col_profOf (cup : ℕ → ℕ → ℕ → Bool) (v x : ℕ) (h1 : 1 ≤ x) (h3 : x ≤ 3) :
    (profOf cup v).col (x - 1) = column cup v (x - 1) := by
  unfold Prof.col profOf
  rcases (show x = 1 ∨ x = 2 ∨ x = 3 by omega) with rfl | rfl | rfl <;> simp

theorem label_cells (M : Model) {u v : ℕ} (huv : u < v) (hv : v < M.n) :
    cellIn (profOf M.cup v) (labels M.cup u v).1 (labels M.cup u v).2 = true ∧
    cellIn (profOf M.cup u) (labels M.cup u v).1 (labels M.cup u v).2 = false := by
  have bd := label_bounds57 M huv hv
  have adm := actual_incoming_admissible M.n M.cup u v huv hv
  have e : labels M.cup u v = ((labels M.cup u v).1 - 1 + 1, (labels M.cup u v).2) := by
    ext <;> simp; omega
  have hV := (incoming_iff_column M.cup v ((labels M.cup u v).1 - 1) (labels M.cup u v).2 (by omega)).1
    (by rw [← e]; exact adm.1)
  have hU : ¬ (labels M.cup u v).2 ≤ column M.cup u ((labels M.cup u v).1 - 1) := fun h =>
    adm.2 (by rw [e]; exact (incoming_iff_column M.cup u _ _ (by omega)).2 h)
  refine ⟨?_, ?_⟩
  · simp only [cellIn, decide_eq_true_eq]
    rw [col_profOf M.cup v _ bd.1 bd.2.1]
    omega
  · simp only [cellIn, decide_eq_false_iff_not]
    rw [col_profOf M.cup u _ bd.1 bd.2.1]
    omega

theorem mem_grid_of_bounds {x y : ℕ} (h1 : 1 ≤ x) (h2 : x ≤ 3) (h3 : 1 ≤ y) (h4 : y ≤ 5) :
    (x, y) ∈ grid := by
  unfold grid
  simp only [List.mem_flatMap, List.mem_map, List.mem_range, Prod.mk.injEq]
  exact ⟨x - 1, by omega, y - 1, by omega, by omega, by omega⟩

theorem label_domRef (M : Model) {X Y : ℕ} (hXY : X < Y) (hY : Y < M.n) :
    domRef (prof ⟨idxOf M.cup X, idxOf_lt M (lt_trans hXY hY)⟩)
      (prof ⟨idxOf M.cup Y, idxOf_lt M hY⟩) (labels M.cup X Y).1 (labels M.cup X Y).2 = true := by
  have hc := label_cells M hXY hY
  rw [prof_idxOf M (lt_trans hXY hY), prof_idxOf M hY]
  unfold domRef
  rw [hc.1, hc.2]
  simp only [Bool.not_false, Bool.true_and, decide_eq_true_eq]
  exact ⟨capH_profOf_ge M hXY hY, by simpa [cupH, profOf] using lemmaR_cup M hXY hY⟩

theorem label_mem_drefList (M : Model) {u v : Fin 56} {X Y : ℕ}
    (hXY : X < Y) (hY : Y < M.n) (hu : idxOf M.cup X = u.val) (hv : idxOf M.cup Y = v.val) :
    labels M.cup X Y ∈ drefList (prof u) (prof v) := by
  have bd := label_bounds57 M hXY hY
  have hd := label_domRef M hXY hY
  have eu : (⟨idxOf M.cup X, idxOf_lt M (lt_trans hXY hY)⟩ : Fin 56) = u := Fin.ext hu
  have ev : (⟨idxOf M.cup Y, idxOf_lt M hY⟩ : Fin 56) = v := Fin.ext hv
  rw [eu, ev] at hd
  exact List.mem_filter.2 ⟨mem_grid_of_bounds bd.1 bd.2.1 bd.2.2.1 bd.2.2.2, hd⟩

/-! ## Min/max and `can` over `drefList` -/

theorem foldl_min_le : ∀ (l : List (ℕ × ℕ)) (f : ℕ × ℕ → ℕ) (x : ℕ),
    l.foldl (fun acc xy => min acc (f xy)) x ≤ x ∧
    ∀ z ∈ l, l.foldl (fun acc xy => min acc (f xy)) x ≤ f z
  | [], _, x => ⟨le_refl x, fun _ h => absurd h List.not_mem_nil⟩
  | a :: l, f, x => by
    obtain ⟨h1, h2⟩ := foldl_min_le l f (min x (f a))
    simp only [List.foldl_cons]
    refine ⟨le_trans h1 (Nat.min_le_left _ _), fun z hz => ?_⟩
    rcases List.mem_cons.1 hz with rfl | hz
    · exact le_trans h1 (Nat.min_le_right _ _)
    · exact h2 z hz

theorem le_foldl_max : ∀ (l : List (ℕ × ℕ)) (f : ℕ × ℕ → ℕ) (x : ℕ),
    x ≤ l.foldl (fun acc xy => max acc (f xy)) x ∧
    ∀ z ∈ l, f z ≤ l.foldl (fun acc xy => max acc (f xy)) x
  | [], _, x => ⟨le_refl x, fun _ h => absurd h List.not_mem_nil⟩
  | a :: l, f, x => by
    obtain ⟨h1, h2⟩ := le_foldl_max l f (max x (f a))
    simp only [List.foldl_cons]
    refine ⟨le_trans (Nat.le_max_left _ _) h1, fun z hz => ?_⟩
    rcases List.mem_cons.1 hz with rfl | hz
    · exact le_trans (Nat.le_max_right _ _) h1
    · exact h2 z hz

theorem can_of_owners (M : Model) {u v : Fin 56} {X Y : ℕ}
    (hXY : X < Y) (hY : Y < M.n) (hu : idxOf M.cup X = u.val) (hv : idxOf M.cup Y = v.val) :
    can u v = true ∧
    mn0 u v ≤ (labels M.cup X Y).1 ∧ (labels M.cup X Y).1 ≤ mx0 u v ∧
    mn1 u v ≤ (labels M.cup X Y).2 ∧ (labels M.cup X Y).2 ≤ mx1 u v := by
  have hmem := label_mem_drefList M hXY hY hu hv
  have hne : u ≠ v := fun h => by
    have eq := idxOf_injective M (lt_trans hXY hY) hY (hu.trans ((congrArg Fin.val h).trans hv.symm))
    omega
  rw [can_eq, mn0_eq, mx0_eq, mn1_eq, mx1_eq]
  refine ⟨?_, (foldl_min_le _ Prod.fst 99).2 _ hmem, (le_foldl_max _ Prod.fst 0).2 _ hmem,
    (foldl_min_le _ Prod.snd 99).2 _ hmem, (le_foldl_max _ Prod.snd 0).2 _ hmem⟩
  unfold canF
  cases hL : drefList (prof u) (prof v)
  · rw [hL] at hmem; simp at hmem
  · simp [hne]

/-! ## Soundness of `pairClauses` -/

theorem holds_pairClausesAt (M : Model) (u v : Fin 56) : M.Holds (pairClausesAt u v) := by
  intro cl hcl
  unfold pairClausesAt at hcl
  by_cases huv_eq : (u == v) = true
  · simp [huv_eq] at hcl
  · have hne : u ≠ v := fun h => huv_eq (by simp [h])
    simp only [huv_eq, Bool.false_eq_true, ↓reduceIte] at hcl
    by_cases hcan : can u v = true
    · simp only [hcan, Bool.not_true, Bool.false_eq_true, ↓reduceIte, List.mem_append] at hcl
      rcases hcl with (hcl | hcl) | hcl
      · -- capBds
        obtain ⟨k, -, hk⟩ := List.mem_flatMap.1 hcl
        rcases List.mem_append.1 hk with hk | hk
        · split at hk
          · rename_i hmx
            rw [List.mem_singleton.1 hk]
            apply holds_of_owners2 (u := u) (v := v) (by simp)
            intro X Y hX hY hXu hYv
            by_cases hXY : X < Y
            · have hb := can_of_owners M hXY hY hXu hYv
              refine ⟨capGeLit u v k false, by simp, ?_⟩
              rw [agree_capGeLit M k false hXY hY hXu hYv]; simp; omega
            · exact ⟨(befLit u v).neg, by simp, (agree_neg M _).2 (fun h => hXY ((agree_befLit M hne hX hY hXu hYv).1 h))⟩
          · simp at hk
        · split at hk
          · rename_i hmn
            rw [List.mem_singleton.1 hk]
            apply holds_of_owners2 (u := u) (v := v) (by simp)
            intro X Y hX hY hXu hYv
            by_cases hXY : X < Y
            · have hb := can_of_owners M hXY hY hXu hYv
              refine ⟨capGeLit u v k true, by simp, ?_⟩
              rw [agree_capGeLit M k true hXY hY hXu hYv]; simp; omega
            · exact ⟨(befLit u v).neg, by simp, (agree_neg M _).2 (fun h => hXY ((agree_befLit M hne hX hY hXu hYv).1 h))⟩
          · simp at hk
      · -- cupBds
        obtain ⟨k, -, hk⟩ := List.mem_flatMap.1 hcl
        rcases List.mem_append.1 hk with hk | hk
        · split at hk
          · rename_i hmx
            rw [List.mem_singleton.1 hk]
            apply holds_of_owners2 (u := u) (v := v) (by simp)
            intro X Y hX hY hXu hYv
            by_cases hXY : X < Y
            · have hb := can_of_owners M hXY hY hXu hYv
              refine ⟨cupGeLit u v k false, by simp, ?_⟩
              rw [agree_cupGeLit M k false hXY hY hXu hYv]; simp; omega
            · exact ⟨(befLit u v).neg, by simp, (agree_neg M _).2 (fun h => hXY ((agree_befLit M hne hX hY hXu hYv).1 h))⟩
          · simp at hk
        · split at hk
          · rename_i hmn
            rw [List.mem_singleton.1 hk]
            apply holds_of_owners2 (u := u) (v := v) (by simp)
            intro X Y hX hY hXu hYv
            by_cases hXY : X < Y
            · have hb := can_of_owners M hXY hY hXu hYv
              refine ⟨cupGeLit u v k true, by simp, ?_⟩
              rw [agree_cupGeLit M k true hXY hY hXu hYv]; simp; omega
            · exact ⟨(befLit u v).neg, by simp, (agree_neg M _).2 (fun h => hXY ((agree_befLit M hne hX hY hXu hYv).1 h))⟩
          · simp at hk
      · -- domain holes
        obtain ⟨da, -, hda⟩ := List.mem_flatMap.1 hcl
        obtain ⟨db, -, hdb⟩ := List.mem_flatMap.1 hda
        split at hdb
        · rename_i hcond
          obtain ⟨ha3, hb5, hndom⟩ := hcond
          rw [List.mem_singleton.1 hdb]
          apply holds_of_owners2 (u := u) (v := v) (by simp)
          intro X Y hX hY hXu hYv
          by_cases hXY : X < Y
          · have bd := label_bounds57 M hXY hY
            have hmem := label_mem_drefList M hXY hY hXu hYv
            have hdom : domRef (prof u) (prof v) (labels M.cup X Y).1 (labels M.cup X Y).2 = true :=
              (List.mem_filter.1 hmem).2
            set a := mn0 u v + da
            set b := mn1 u v + db
            have hne_ab : (labels M.cup X Y).1 ≠ a ∨ (labels M.cup X Y).2 ≠ b := by
              by_contra hboth
              push_neg at hboth
              rw [hboth.1, hboth.2] at hdom
              simp [hdom] at hndom
            by_cases hlt1 : (labels M.cup X Y).1 < a
            · have ha2 : a ≥ 2 := by omega
              have hmod : (d4 a).val = a := by unfold d4; exact Nat.mod_eq_of_lt (by omega)
              refine ⟨capGeLit u v (d4 a) false, by simp [ha2], ?_⟩
              rw [agree_capGeLit M (d4 a) false hXY hY hXu hYv, hmod]; simp; omega
            · by_cases hgt1 : a < (labels M.cup X Y).1
              · have ha3' : a < 3 := by omega
                have hmod : (d4 (a + 1)).val = a + 1 := by unfold d4; exact Nat.mod_eq_of_lt (by omega)
                refine ⟨capGeLit u v (d4 (a + 1)) true, by simp [ha3'], ?_⟩
                rw [agree_capGeLit M (d4 (a + 1)) true hXY hY hXu hYv, hmod]; simp; omega
              · by_cases hlt2 : (labels M.cup X Y).2 < b
                · have hb2 : b ≥ 2 := by omega
                  have hmod : (d6 b).val = b := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
                  refine ⟨cupGeLit u v (d6 b) false, by simp [hb2], ?_⟩
                  rw [agree_cupGeLit M (d6 b) false hXY hY hXu hYv, hmod]; simp; omega
                · have hgt2 : b < (labels M.cup X Y).2 := by omega
                  have hb5' : b < 5 := by omega
                  have hmod : (d6 (b + 1)).val = b + 1 := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
                  refine ⟨cupGeLit u v (d6 (b + 1)) true, by simp [hb5'], ?_⟩
                  rw [agree_cupGeLit M (d6 (b + 1)) true hXY hY hXu hYv, hmod]; simp; omega
          · exact ⟨(befLit u v).neg, by simp, (agree_neg M _).2 (fun h => hXY ((agree_befLit M hne hX hY hXu hYv).1 h))⟩
        · simp at hdb
    · -- empty domain: !can u v
      have hcanf : can u v = false := by cases h : can u v <;> simp_all
      simp only [hcanf, Bool.not_false, ↓reduceIte] at hcl
      rw [List.mem_singleton.1 hcl]
      apply holds_of_owners2 (u := u) (v := v) (by simp)
      intro X Y hX hY hXu hYv
      by_cases hXY : X < Y
      · exfalso
        have := (can_of_owners M hXY hY hXu hYv).1
        rw [hcanf] at this; exact Bool.false_ne_true this
      · exact ⟨(befLit u v).neg, by simp, (agree_neg M _).2 (fun h => hXY ((agree_befLit M hne hX hY hXu hYv).1 h))⟩

theorem holds_pairClauses (M : Model) : M.Holds pairClauses := by
  intro cl hcl
  obtain ⟨u, -, hu⟩ := List.mem_flatMap.1 hcl
  obtain ⟨v, -, hv⟩ := List.mem_flatMap.1 hu
  exact holds_pairClausesAt M u v cl hv

/-! ## Soundness of `monoClauses` -/

theorem holds_monoClauses (M : Model) : M.Holds monoClauses := by
  intro cl hcl
  obtain ⟨i, -, hi⟩ := List.mem_flatMap.1 hcl
  obtain ⟨j, -, hj⟩ := List.mem_flatMap.1 hi
  unfold monoClausesAt at hj
  split at hj
  · rename_i hij
    have hne : i ≠ j := fun h => by subst h; omega
    rcases List.mem_append.1 hj with hc | hc
    · rw [List.mem_singleton.1 hc]
      apply holds_of_owners2 (u := i) (v := j) (by simp)
      intro X Y hX hY hXi hYj
      have hXY_ne : X ≠ Y := fun h => hne (Fin.ext (by rw [← hXi, ← hYj, h]))
      rcases lt_or_gt_of_ne hXY_ne with hXY | hYX
      · by_cases h3 : 3 ≤ (labels M.cup X Y).1
        · refine ⟨capGeLit i j ⟨2, by decide⟩ true, by simp, ?_⟩
          rw [agree_capGeLit M _ true hXY hY hXi hYj]; simp; omega
        · refine ⟨capGeLit i j ⟨3, by decide⟩ false, by simp, ?_⟩
          rw [agree_capGeLit M _ false hXY hY hXi hYj]; simp; omega
      · have hcomm : ∀ k pol, capGeLit i j k pol = capGeLit j i k pol := fun k pol => by
          unfold capGeLit; rw [if_pos hij, if_neg (by omega)]
        by_cases h3 : 3 ≤ (labels M.cup Y X).1
        · refine ⟨capGeLit i j ⟨2, by decide⟩ true, by simp, ?_⟩
          rw [hcomm, agree_capGeLit M _ true hYX hX hYj hXi]; simp; omega
        · refine ⟨capGeLit i j ⟨3, by decide⟩ false, by simp, ?_⟩
          rw [hcomm, agree_capGeLit M _ false hYX hX hYj hXi]; simp; omega
    · obtain ⟨k, hkmem, rfl⟩ := List.mem_map.1 hc
      have hk5 : k.val + 1 < 6 := by simp at hkmem; rcases hkmem with rfl | rfl | rfl <;> decide
      have hmod : (d6 (k.val + 1)).val = k.val + 1 := by unfold d6; exact Nat.mod_eq_of_lt hk5
      apply holds_of_owners2 (u := i) (v := j) (by simp)
      intro X Y hX hY hXi hYj
      have hXY_ne : X ≠ Y := fun h => hne (Fin.ext (by rw [← hXi, ← hYj, h]))
      rcases lt_or_gt_of_ne hXY_ne with hXY | hYX
      · by_cases hk : k.val + 1 ≤ (labels M.cup X Y).2
        · refine ⟨cupGeLit i j k true, by simp, ?_⟩
          rw [agree_cupGeLit M k true hXY hY hXi hYj]; simp; omega
        · refine ⟨cupGeLit i j (d6 (k.val + 1)) false, by simp, ?_⟩
          rw [agree_cupGeLit M _ false hXY hY hXi hYj, hmod]; simp; omega
      · have hcomm : ∀ k' pol, cupGeLit i j k' pol = cupGeLit j i k' pol := fun k' pol => by
          unfold cupGeLit; rw [if_pos hij, if_neg (by omega)]
        by_cases hk : k.val + 1 ≤ (labels M.cup Y X).2
        · refine ⟨cupGeLit i j k true, by simp, ?_⟩
          rw [hcomm, agree_cupGeLit M k true hYX hX hYj hXi]; simp; omega
        · refine ⟨cupGeLit i j (d6 (k.val + 1)) false, by simp, ?_⟩
          rw [hcomm, agree_cupGeLit M _ false hYX hX hYj hXi, hmod]; simp; omega
  · simp at hj

/-! ## Soundness of `ttClauses` (forced positive triples `TT`) -/

theorem forced_color (M : Model) {p q r : Fin 56} {P Q R : ℕ}
    (hPQ : P < Q) (hQR : Q < R) (hR : R < M.n)
    (hp : idxOf M.cup P = p.val) (hq : idxOf M.cup Q = q.val) (hr : idxOf M.cup R = r.val)
    (coord : Bool) (hcond : ttCond coord p q r = true) :
    M.cup P Q R = !coord := by
  have bPQ := can_of_owners M hPQ (lt_trans hQR hR) hp hq
  have bQR := can_of_owners M hQR hR hq hr
  have bPR := can_of_owners M (lt_trans hPQ hQR) hR hp hr
  rw [can_eq] at bPQ bQR bPR
  rw [mn0_eq, mx0_eq, mn1_eq, mx1_eq] at bPQ bQR bPR
  unfold ttCond at hcond
  rw [bPQ.1, bQR.1, bPR.1] at hcond
  simp only [Bool.and_self, Bool.not_true, Bool.false_or, decide_eq_true_eq] at hcond
  have hinc := labels_increasing M.n M.cup P Q R hPQ hQR hR
  cases coord
  · -- coord = false (cap): mx0 q r ≤ mn0 p q ⇒ d1(Q, R) ≤ d1(P, Q), so not cap ⇒ cup = true
    simp only [Bool.false_eq_true, ↓reduceIte] at hcond
    have hle : (labels M.cup Q R).1 ≤ (labels M.cup P Q).1 := by omega
    by_contra h
    have hfalse : M.cup P Q R = false := by cases hc : M.cup P Q R <;> simp_all
    have hgt : (labels M.cup P Q).1 < (labels M.cup Q R).1 := hinc.1 hfalse
    omega
  · -- coord = true (cup): mx1 q r ≤ mn1 p q ⇒ d2(Q, R) ≤ d2(P, Q), so not cup ⇒ cap = false
    simp only [↓reduceIte] at hcond
    have hle : (labels M.cup Q R).2 ≤ (labels M.cup P Q).2 := by omega
    by_contra h
    have htrue : M.cup P Q R = true := by cases hc : M.cup P Q R <;> simp_all
    have hgt : (labels M.cup P Q).2 < (labels M.cup Q R).2 := hinc.2 htrue
    omega

theorem ori3_of_tt (M : Model) {a b c : Fin 56} (htt : tt a b c = true)
    {X Y Z : ℕ} (hX : X < M.n) (hY : Y < M.n) (hZ : Z < M.n)
    (ha : idxOf M.cup X = a.val) (hb : idxOf M.cup Y = b.val) (hc : idxOf M.cup Z = c.val) :
    ori3 M.cup X Y Z = true := by
  rw [tt_eq] at htt
  unfold ttF at htt
  simp only [Bool.and_eq_true, decide_eq_true_eq] at htt
  obtain ⟨⟨⟨⟨⟨⟨⟨hab, hac, hbc⟩, c0⟩, c1⟩, c2⟩, c3⟩, c4⟩, c5⟩ := htt
  have hXY : X ≠ Y := fun h => hab (Fin.ext (by rw [← ha, ← hb, h]))
  have hXZ : X ≠ Z := fun h => hac (Fin.ext (by rw [← ha, ← hc, h]))
  have hYZ : Y ≠ Z := fun h => hbc (Fin.ext (by rw [← hb, ← hc, h]))
  unfold ori3
  by_cases h1 : X < Y
  · rw [if_pos h1]
    by_cases h2 : Y < Z
    · rw [if_pos h2]; exact forced_color M h1 h2 hZ ha hb hc false c0
    · rw [if_neg h2]
      by_cases h3 : X < Z
      · rw [if_pos h3]; have := forced_color M h3 (by omega) hY ha hc hb true c1; simp [this]
      · rw [if_neg h3]; exact forced_color M (by omega) h1 hY hc ha hb false c4
  · rw [if_neg h1]
    by_cases h3 : X < Z
    · rw [if_pos h3]; have := forced_color M (by omega) h3 hZ hb ha hc true c2; simp [this]
    · rw [if_neg h3]
      by_cases h2 : Y < Z
      · rw [if_pos h2]; exact forced_color M h2 (by omega) hX hb hc ha false c3
      · rw [if_neg h2]; have := forced_color M (by omega) (by omega) hX hc hb ha true c5; simp [this]

theorem holds_ttClauses (M : Model) : M.Holds ttClauses := by
  intro cl hcl
  obtain ⟨a, -, ha⟩ := List.mem_flatMap.1 hcl
  obtain ⟨b, -, hb⟩ := List.mem_flatMap.1 ha
  obtain ⟨c, -, hc⟩ := List.mem_flatMap.1 hb
  unfold ttClausesAt at hc
  split at hc
  · rename_i hord
    have hab : a ≠ b := fun h => by subst h; omega
    have hbc : b ≠ c := fun h => by subst h; omega
    have hac : a ≠ c := fun h => by subst h; omega
    rcases List.mem_append.1 hc with h1 | h2
    · split at h1
      · rename_i htt
        rw [List.mem_singleton.1 h1]
        apply holds_of_owners3 (a := a) (b := b) (c := c) (by simp)
        intro X Y Z hX hY hZ hXa hYb hZc
        exact ⟨oriLit a b c, by simp,
          (agree_oriLit M hab hbc hac hX hY hZ hXa hYb hZc).2 (ori3_of_tt M htt hX hY hZ hXa hYb hZc)⟩
      · simp at h1
    · split at h2
      · rename_i htt
        rw [List.mem_singleton.1 h2]
        apply holds_of_owners3 (a := a) (b := b) (c := c) (by simp)
        intro X Y Z hX hY hZ hXa hYb hZc
        have hpos := ori3_of_tt M htt hX hZ hY hXa hZc hYb
        have hXY : X ≠ Y := fun h => hab (Fin.ext (by rw [← hXa, ← hYb, h]))
        have hYZ : Y ≠ Z := fun h => hbc (Fin.ext (by rw [← hYb, ← hZc, h]))
        have hXZ : X ≠ Z := fun h => hac (Fin.ext (by rw [← hXa, ← hZc, h]))
        rw [ori3_swap23 M.cup hXY hYZ hXZ] at hpos
        refine ⟨(oriLit a b c).neg, by simp, (agree_neg M _).2 ?_⟩
        rw [agree_oriLit M hab hbc hac hX hY hZ hXa hYb hZc]
        cases h : ori3 M.cup X Y Z <;> simp_all
      · simp at h2
  · simp at hc

end N857Geo
