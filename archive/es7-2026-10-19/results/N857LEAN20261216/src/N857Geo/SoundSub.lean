import N857Geo.CornerCounter

/-!
# N857Geo.SoundSub: soundness of `sub_diag.cpp` (`subCnf S`) for coupled-row certificates

Proves `sub_row_valid`: for any duplicate-free support `S : List (Fin 56)`, if `¬ EncB.DimacsSatisfiable (subCnf S)`,
then no geometric `Model M` has every state of `S` occupied (`M.Holds [rowClause S]`).
-/

namespace N857Geo
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks N857Enc

theorem mem_subIdxList_lt {S : List (Fin 56)} {i : Fin 56} (hi : i ∈ subIdxList S) :
    i.val < S.length := by
  unfold subIdxList at hi
  obtain ⟨k, -, hk⟩ := List.mem_map.1 hi
  have hval : i.val = k.val := congrArg Fin.val hk.symm
  have hklt := k.isLt
  omega

theorem subState_mem {S : List (Fin 56)} {i : Fin 56} (hi : i ∈ subIdxList S) :
    subState S i ∈ S := by
  have hlt := mem_subIdxList_lt hi
  unfold subState
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlt, Option.getD_some]
  exact List.getElem_mem hlt

theorem subState_inj {S : List (Fin 56)} (hnd : S.Nodup) {i j : Fin 56}
    (hi : i ∈ subIdxList S) (hj : j ∈ subIdxList S) (hij : i ≠ j) :
    subState S i ≠ subState S j := by
  have hli := mem_subIdxList_lt hi
  have hlj := mem_subIdxList_lt hj
  unfold subState
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hli, Option.getD_some,
      List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlj, Option.getD_some]
  intro heq
  have := (List.Nodup.getElem_inj_iff hnd).1 heq
  exact hij (Fin.ext this)

/-! ### Sub-model literal agreement -/

theorem subAgree_neg (M : Model) (S : List (Fin 56)) (l : SLit) :
    M.SubAgree S l.neg ↔ ¬ M.SubAgree S l := by
  unfold Model.SubAgree SLit.neg
  cases M.subMeaning S l.2 <;> cases l.1 <;> simp

theorem subAgree_flipIf (M : Model) (S : List (Fin 56)) (bit : Bool) (l : SLit) (v : Bool)
    (hl : M.SubAgree S l ↔ v = true) : M.SubAgree S (flipIf bit l) ↔ v ≠ bit := by
  unfold flipIf
  cases bit
  · simp only [Bool.false_eq_true, if_false, ne_eq]
    rw [hl]; cases v <;> simp
  · simp only [if_true, ne_eq]
    rw [subAgree_neg, hl]

theorem subAgree_befLit (M : Model) (S : List (Fin 56)) {i j : Fin 56}
    (hne : subState S i ≠ subState S j) {u v : ℕ}
    (hu : u < M.n) (hv : v < M.n)
    (hi : idxOf M.cup u = (subState S i).val) (hj : idxOf M.cup v = (subState S j).val) :
    M.SubAgree S (befLit i j) ↔ u < v := by
  have huv_ne : u ≠ v := fun h => hne (Fin.ext (by rw [← hi, ← hj, h]))
  unfold Model.SubAgree befLit
  by_cases hlt : i.val < j.val
  · rw [if_pos hlt]
    simp only [Model.subMeaning, decide_eq_true_eq]
    constructor
    · rintro ⟨x, y, hxy, hy, hx, hy'⟩
      have ex := idxOf_injective M (lt_trans hxy hy) hu (hx.trans hi.symm)
      have ey := idxOf_injective M hy hv (hy'.trans hj.symm)
      omega
    · intro huv; exact ⟨u, v, huv, hv, hi, hj⟩
  · rw [if_neg hlt]
    simp only [Model.subMeaning, decide_eq_false_iff_not]
    constructor
    · intro hnot
      by_contra hle
      exact hnot ⟨v, u, by omega, hu, hj, hi⟩
    · rintro huv ⟨x, y, hxy, hy, hx, hy'⟩
      have ex := idxOf_injective M (lt_trans hxy hy) hv (hx.trans hj.symm)
      have ey := idxOf_injective M hy hu (hy'.trans hi.symm)
      omega

theorem subAgree_capGeLit (M : Model) (S : List (Fin 56)) {i j : Fin 56} (k : Fin 4) (pol : Bool)
    {u v : ℕ} (huv : u < v) (hv : v < M.n)
    (hi : idxOf M.cup u = (subState S i).val) (hj : idxOf M.cup v = (subState S j).val) :
    M.SubAgree S (capGeLit i j k pol) ↔
      (if pol then k.val ≤ (labels M.cup u v).1 else ¬ k.val ≤ (labels M.cup u v).1) := by
  have hiff : M.LabGe false (subState S (if i.val < j.val then i else j))
      (subState S (if i.val < j.val then j else i)) k.val ↔ k.val ≤ (labels M.cup u v).1 := by
    constructor
    · rintro ⟨x, y, hxy, hy, hord, hk⟩
      have hord' : (idxOf M.cup x = (subState S i).val ∧ idxOf M.cup y = (subState S j).val) ∨
          (idxOf M.cup x = (subState S j).val ∧ idxOf M.cup y = (subState S i).val) := by
        split_ifs at hord <;> [exact hord; exact hord.symm]
      rcases hord' with ⟨hx, hy'⟩ | ⟨hx, hy'⟩
      · have ex := idxOf_injective M (lt_trans hxy hy) (lt_trans huv hv) (hx.trans hi.symm)
        have ey := idxOf_injective M hy hv (hy'.trans hj.symm)
        subst ex ey; exact hk
      · have ex := idxOf_injective M (lt_trans hxy hy) hv (hx.trans hj.symm)
        have ey := idxOf_injective M hy (lt_trans huv hv) (hy'.trans hi.symm)
        omega
    · intro hk
      refine ⟨u, v, huv, hv, ?_, hk⟩
      split_ifs <;> [exact Or.inl ⟨hi, hj⟩; exact Or.inr ⟨hi, hj⟩]
  unfold Model.SubAgree capGeLit
  by_cases hlt : i.val < j.val
  · simp only [hlt, if_true, Model.subMeaning] at hiff ⊢
    cases pol <;> simp [hiff]
  · simp only [hlt, if_false, Model.subMeaning] at hiff ⊢
    cases pol <;> simp [hiff]

theorem subAgree_cupGeLit (M : Model) (S : List (Fin 56)) {i j : Fin 56} (k : Fin 6) (pol : Bool)
    {u v : ℕ} (huv : u < v) (hv : v < M.n)
    (hi : idxOf M.cup u = (subState S i).val) (hj : idxOf M.cup v = (subState S j).val) :
    M.SubAgree S (cupGeLit i j k pol) ↔
      (if pol then k.val ≤ (labels M.cup u v).2 else ¬ k.val ≤ (labels M.cup u v).2) := by
  have hiff : M.LabGe true (subState S (if i.val < j.val then i else j))
      (subState S (if i.val < j.val then j else i)) k.val ↔ k.val ≤ (labels M.cup u v).2 := by
    constructor
    · rintro ⟨x, y, hxy, hy, hord, hk⟩
      have hord' : (idxOf M.cup x = (subState S i).val ∧ idxOf M.cup y = (subState S j).val) ∨
          (idxOf M.cup x = (subState S j).val ∧ idxOf M.cup y = (subState S i).val) := by
        split_ifs at hord <;> [exact hord; exact hord.symm]
      rcases hord' with ⟨hx, hy'⟩ | ⟨hx, hy'⟩
      · have ex := idxOf_injective M (lt_trans hxy hy) (lt_trans huv hv) (hx.trans hi.symm)
        have ey := idxOf_injective M hy hv (hy'.trans hj.symm)
        subst ex ey; exact hk
      · have ex := idxOf_injective M (lt_trans hxy hy) hv (hx.trans hj.symm)
        have ey := idxOf_injective M hy (lt_trans huv hv) (hy'.trans hi.symm)
        omega
    · intro hk
      refine ⟨u, v, huv, hv, ?_, hk⟩
      split_ifs <;> [exact Or.inl ⟨hi, hj⟩; exact Or.inr ⟨hi, hj⟩]
  unfold Model.SubAgree cupGeLit
  by_cases hlt : i.val < j.val
  · simp only [hlt, if_true, Model.subMeaning] at hiff ⊢
    cases pol <;> simp [hiff]
  · simp only [hlt, if_false, Model.subMeaning] at hiff ⊢
    cases pol <;> simp [hiff]

theorem subAgree_oriLit (M : Model) (S : List (Fin 56)) {a b c : Fin 56}
    (hab : subState S a ≠ subState S b) (hbc : subState S b ≠ subState S c) (hac : subState S a ≠ subState S c)
    {u v w : ℕ} (hu : u < M.n) (hv : v < M.n) (hw : w < M.n)
    (ha : idxOf M.cup u = (subState S a).val) (hb : idxOf M.cup v = (subState S b).val)
    (hc : idxOf M.cup w = (subState S c).val) :
    M.SubAgree S (oriLit a b c) ↔ ori3 M.cup u v w = true := by
  have huv : u ≠ v := fun h => hab (Fin.ext (by rw [← ha, ← hb, h]))
  have hvw : v ≠ w := fun h => hbc (Fin.ext (by rw [← hb, ← hc, h]))
  have huw : u ≠ w := fun h => hac (Fin.ext (by rw [← ha, ← hc, h]))
  unfold Model.SubAgree oriLit
  split_ifs with h1 h2 h3 h4 h5
  · simp only [Model.subMeaning, decide_eq_true_eq]
    exact ori_iff M hu hv hw ha hb hc
  · simp only [Model.subMeaning, decide_eq_false_iff_not]
    rw [ori_iff M hu hw hv ha hc hb, ori3_swap23 M.cup huv hvw huw]
    cases ori3 M.cup u v w <;> simp
  · simp only [Model.subMeaning, decide_eq_true_eq]
    rw [ori_iff M hw hu hv hc ha hb, ori3_swap12 M.cup huw hvw.symm huv,
      ori3_swap23 M.cup huv hvw huw]
    cases ori3 M.cup u v w <;> simp
  · simp only [Model.subMeaning, decide_eq_false_iff_not]
    rw [ori_iff M hv hu hw hb ha hc, ori3_swap12 M.cup huv hvw huw]
    cases ori3 M.cup u v w <;> simp
  · simp only [Model.subMeaning, decide_eq_true_eq]
    rw [ori_iff M hv hw hu hb hc ha, ori3_swap23 M.cup huv.symm huw hvw,
      ori3_swap12 M.cup huv hvw huw]
    cases ori3 M.cup u v w <;> simp
  · simp only [Model.subMeaning, decide_eq_false_iff_not]
    rw [ori_iff M hw hv hu hc hb ha, ori3_swap12 M.cup hvw huw.symm huv.symm,
      ori3_swap23 M.cup huv.symm huw hvw, ori3_swap12 M.cup huv hvw huw]
    cases ori3 M.cup u v w <;> simp

/-! ### Soundness of all 6 families of `subClauses S` -/

theorem holds_subClauses (M : Model) (S : List (Fin 56)) (hnd : S.Nodup)
    (hocc : ∀ s ∈ S, M.occ s) : M.SubHolds S (subClauses S) := by
  intro cl hcl
  unfold subClauses at hcl
  simp only [List.mem_append] at hcl
  have getOwn : ∀ i ∈ subIdxList S, ∃ X < M.n, idxOf M.cup X = (subState S i).val :=
    fun i hi => hocc (subState S i) (subState_mem hi)
  rcases hcl with (((((hcl | hcl) | hcl) | hcl) | hcl) | hcl)
  · -- 1. subPairClausesAt
    obtain ⟨u, hu, h1⟩ := List.mem_flatMap.1 hcl
    obtain ⟨v, hv, h2⟩ := List.mem_flatMap.1 h1
    obtain ⟨X, hX, hXu⟩ := getOwn u hu
    obtain ⟨Y, hY, hYv⟩ := getOwn v hv
    unfold subPairClausesAt at h2
    dsimp only at h2
    by_cases huv_eq : (u == v) = true
    · simp [huv_eq] at h2
    · have hne_uv : u ≠ v := fun h => huv_eq (by simp [h])
      have hne : subState S u ≠ subState S v := subState_inj hnd hu hv hne_uv
      simp only [huv_eq, Bool.false_eq_true, ↓reduceIte] at h2
      by_cases hcan : can (subState S u) (subState S v) = true
      · simp only [hcan, Bool.not_true, Bool.false_eq_true, ↓reduceIte, List.mem_append] at h2
        rcases h2 with (h2 | h2) | h2
        · obtain ⟨k, -, hk⟩ := List.mem_flatMap.1 h2
          rcases List.mem_append.1 hk with hk | hk
          · split at hk
            · rename_i hmx; rw [List.mem_singleton.1 hk]
              by_cases hXY : X < Y
              · have hb := can_of_owners M hXY hY hXu hYv
                refine ⟨capGeLit u v k false, by simp, ?_⟩
                rw [subAgree_capGeLit M S k false hXY hY hXu hYv]; simp; omega
              · exact ⟨(befLit u v).neg, by simp, (subAgree_neg M S _).2 (fun h => hXY ((subAgree_befLit M S hne hX hY hXu hYv).1 h))⟩
            · simp at hk
          · split at hk
            · rename_i hmn; rw [List.mem_singleton.1 hk]
              by_cases hXY : X < Y
              · have hb := can_of_owners M hXY hY hXu hYv
                refine ⟨capGeLit u v k true, by simp, ?_⟩
                rw [subAgree_capGeLit M S k true hXY hY hXu hYv]; simp; omega
              · exact ⟨(befLit u v).neg, by simp, (subAgree_neg M S _).2 (fun h => hXY ((subAgree_befLit M S hne hX hY hXu hYv).1 h))⟩
            · simp at hk
        · obtain ⟨k, -, hk⟩ := List.mem_flatMap.1 h2
          rcases List.mem_append.1 hk with hk | hk
          · split at hk
            · rename_i hmx; rw [List.mem_singleton.1 hk]
              by_cases hXY : X < Y
              · have hb := can_of_owners M hXY hY hXu hYv
                refine ⟨cupGeLit u v k false, by simp, ?_⟩
                rw [subAgree_cupGeLit M S k false hXY hY hXu hYv]; simp; omega
              · exact ⟨(befLit u v).neg, by simp, (subAgree_neg M S _).2 (fun h => hXY ((subAgree_befLit M S hne hX hY hXu hYv).1 h))⟩
            · simp at hk
          · split at hk
            · rename_i hmn; rw [List.mem_singleton.1 hk]
              by_cases hXY : X < Y
              · have hb := can_of_owners M hXY hY hXu hYv
                refine ⟨cupGeLit u v k true, by simp, ?_⟩
                rw [subAgree_cupGeLit M S k true hXY hY hXu hYv]; simp; omega
              · exact ⟨(befLit u v).neg, by simp, (subAgree_neg M S _).2 (fun h => hXY ((subAgree_befLit M S hne hX hY hXu hYv).1 h))⟩
            · simp at hk
        · obtain ⟨da, -, hda⟩ := List.mem_flatMap.1 h2
          obtain ⟨db, -, hdb⟩ := List.mem_flatMap.1 hda
          split at hdb
          · rename_i hcond; obtain ⟨ha3, hb5, hndom⟩ := hcond
            rw [List.mem_singleton.1 hdb]
            by_cases hXY : X < Y
            · have bd := label_bounds57 M hXY hY
              have hmem := label_mem_drefList M hXY hY hXu hYv
              have hdom : domRef (prof (subState S u)) (prof (subState S v)) (labels M.cup X Y).1 (labels M.cup X Y).2 = true :=
                (List.mem_filter.1 hmem).2
              set a := mn0 (subState S u) (subState S v) + da
              set b := mn1 (subState S u) (subState S v) + db
              have hne_ab : (labels M.cup X Y).1 ≠ a ∨ (labels M.cup X Y).2 ≠ b := by
                by_contra hboth; push_neg at hboth; rw [hboth.1, hboth.2] at hdom; simp [hdom] at hndom
              by_cases hlt1 : (labels M.cup X Y).1 < a
              · have ha2 : a ≥ 2 := by omega
                have hmod : (d4 a).val = a := by unfold d4; exact Nat.mod_eq_of_lt (by omega)
                refine ⟨capGeLit u v (d4 a) false, by simp [ha2], ?_⟩
                rw [subAgree_capGeLit M S _ false hXY hY hXu hYv, hmod]; simp; omega
              · by_cases hgt1 : a < (labels M.cup X Y).1
                · have ha3' : a < 3 := by omega
                  have hmod : (d4 (a + 1)).val = a + 1 := by unfold d4; exact Nat.mod_eq_of_lt (by omega)
                  refine ⟨capGeLit u v (d4 (a + 1)) true, by simp [ha3'], ?_⟩
                  rw [subAgree_capGeLit M S _ true hXY hY hXu hYv, hmod]; simp; omega
                · by_cases hlt2 : (labels M.cup X Y).2 < b
                  · have hb2 : b ≥ 2 := by omega
                    have hmod : (d6 b).val = b := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
                    refine ⟨cupGeLit u v (d6 b) false, by simp [hb2], ?_⟩
                    rw [subAgree_cupGeLit M S _ false hXY hY hXu hYv, hmod]; simp; omega
                  · have hgt2 : b < (labels M.cup X Y).2 := by omega
                    have hb5' : b < 5 := by omega
                    have hmod : (d6 (b + 1)).val = b + 1 := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
                    refine ⟨cupGeLit u v (d6 (b + 1)) true, by simp [hb5'], ?_⟩
                    rw [subAgree_cupGeLit M S _ true hXY hY hXu hYv, hmod]; simp; omega
            · exact ⟨(befLit u v).neg, by simp, (subAgree_neg M S _).2 (fun h => hXY ((subAgree_befLit M S hne hX hY hXu hYv).1 h))⟩
          · simp at hdb
      · have hcanf : can (subState S u) (subState S v) = false := by
          cases h : can (subState S u) (subState S v) <;> simp_all
        simp only [hcanf, Bool.not_false, ↓reduceIte, List.mem_singleton] at h2
        rw [h2]
        by_cases hXY : X < Y
        · exfalso; have := (can_of_owners M hXY hY hXu hYv).1; rw [hcanf] at this; exact Bool.false_ne_true this
        · exact ⟨(befLit u v).neg, by simp, (subAgree_neg M S _).2 (fun h => hXY ((subAgree_befLit M S hne hX hY hXu hYv).1 h))⟩
  · -- 2. subMonoClausesAt
    obtain ⟨i, hi, h1⟩ := List.mem_flatMap.1 hcl
    obtain ⟨j, hj, h2⟩ := List.mem_flatMap.1 h1
    obtain ⟨X, hX, hXi⟩ := getOwn i hi
    obtain ⟨Y, hY, hYj⟩ := getOwn j hj
    unfold subMonoClausesAt at h2
    split at h2
    · rename_i hij
      have hne_ij : i ≠ j := fun h => by subst h; omega
      have hne : subState S i ≠ subState S j := subState_inj hnd hi hj hne_ij
      have hXY_ne : X ≠ Y := fun h => hne (Fin.ext (by rw [← hXi, ← hYj, h]))
      rcases List.mem_append.1 h2 with hc | hc
      · rw [List.mem_singleton.1 hc]
        rcases lt_or_gt_of_ne hXY_ne with hXY | hYX
        · by_cases h3 : 3 ≤ (labels M.cup X Y).1
          · refine ⟨capGeLit i j ⟨2, by decide⟩ true, by simp, ?_⟩
            rw [subAgree_capGeLit M S _ true hXY hY hXi hYj]; simp; omega
          · refine ⟨capGeLit i j ⟨3, by decide⟩ false, by simp, ?_⟩
            rw [subAgree_capGeLit M S _ false hXY hY hXi hYj]; simp; omega
        · have hcomm : ∀ k pol, capGeLit i j k pol = capGeLit j i k pol := fun k pol => by
            unfold capGeLit; rw [if_pos hij, if_neg (by omega)]
          by_cases h3 : 3 ≤ (labels M.cup Y X).1
          · refine ⟨capGeLit i j ⟨2, by decide⟩ true, by simp, ?_⟩
            rw [hcomm, subAgree_capGeLit M S _ true hYX hX hYj hXi]; simp; omega
          · refine ⟨capGeLit i j ⟨3, by decide⟩ false, by simp, ?_⟩
            rw [hcomm, subAgree_capGeLit M S _ false hYX hX hYj hXi]; simp; omega
      · obtain ⟨k, hkmem, rfl⟩ := List.mem_map.1 hc
        have hk5 : k.val + 1 < 6 := by simp at hkmem; rcases hkmem with rfl | rfl | rfl <;> decide
        have hmod : (d6 (k.val + 1)).val = k.val + 1 := by unfold d6; exact Nat.mod_eq_of_lt hk5
        rcases lt_or_gt_of_ne hXY_ne with hXY | hYX
        · by_cases hk : k.val + 1 ≤ (labels M.cup X Y).2
          · refine ⟨cupGeLit i j k true, by simp, ?_⟩
            rw [subAgree_cupGeLit M S k true hXY hY hXi hYj]; simp; omega
          · refine ⟨cupGeLit i j (d6 (k.val + 1)) false, by simp, ?_⟩
            rw [subAgree_cupGeLit M S _ false hXY hY hXi hYj, hmod]; simp; omega
        · have hcomm : ∀ k' pol, cupGeLit i j k' pol = cupGeLit j i k' pol := fun k' pol => by
            unfold cupGeLit; rw [if_pos hij, if_neg (by omega)]
          by_cases hk : k.val + 1 ≤ (labels M.cup Y X).2
          · refine ⟨cupGeLit i j k true, by simp, ?_⟩
            rw [hcomm, subAgree_cupGeLit M S k true hYX hX hYj hXi]; simp; omega
          · refine ⟨cupGeLit i j (d6 (k.val + 1)) false, by simp, ?_⟩
            rw [hcomm, subAgree_cupGeLit M S _ false hYX hX hYj hXi, hmod]; simp; omega
    · simp at h2
  · -- 3. subTtClausesAt
    obtain ⟨a, ha, h1⟩ := List.mem_flatMap.1 hcl
    obtain ⟨b, hb, h2⟩ := List.mem_flatMap.1 h1
    obtain ⟨c, hc, h3⟩ := List.mem_flatMap.1 h2
    obtain ⟨X, hX, hXa⟩ := getOwn a ha
    obtain ⟨Y, hY, hYb⟩ := getOwn b hb
    obtain ⟨Z, hZ, hZc⟩ := getOwn c hc
    unfold subTtClausesAt at h3
    split at h3
    · rename_i hord
      have hab : subState S a ≠ subState S b := subState_inj hnd ha hb (fun h => by subst h; omega)
      have hbc : subState S b ≠ subState S c := subState_inj hnd hb hc (fun h => by subst h; omega)
      have hac : subState S a ≠ subState S c := subState_inj hnd ha hc (fun h => by subst h; omega)
      rcases List.mem_append.1 h3 with ht1 | ht2
      · split at ht1
        · rename_i htt; rw [List.mem_singleton.1 ht1]
          exact ⟨oriLit a b c, by simp,
            (subAgree_oriLit M S hab hbc hac hX hY hZ hXa hYb hZc).2 (ori3_of_tt M htt hX hY hZ hXa hYb hZc)⟩
        · simp at ht1
      · split at ht2
        · rename_i htt; rw [List.mem_singleton.1 ht2]
          have hpos := ori3_of_tt M htt hX hZ hY hXa hZc hYb
          have hXY : X ≠ Y := fun h => hab (Fin.ext (by rw [← hXa, ← hYb, h]))
          have hYZ : Y ≠ Z := fun h => hbc (Fin.ext (by rw [← hYb, ← hZc, h]))
          have hXZ : X ≠ Z := fun h => hac (Fin.ext (by rw [← hXa, ← hZc, h]))
          rw [ori3_swap23 M.cup hXY hYZ hXZ] at hpos
          refine ⟨(oriLit a b c).neg, by simp, (subAgree_neg M S _).2 ?_⟩
          rw [subAgree_oriLit M S hab hbc hac hX hY hZ hXa hYb hZc]
          cases h : ori3 M.cup X Y Z <;> simp_all
        · simp at ht2
    · simp at h3
  · -- 4. subTripleClausesAt
    obtain ⟨a, ha, h1⟩ := List.mem_flatMap.1 hcl
    obtain ⟨b, hb, h2⟩ := List.mem_flatMap.1 h1
    obtain ⟨c, hc, h3⟩ := List.mem_flatMap.1 h2
    obtain ⟨X, hX, hXa⟩ := getOwn a ha
    obtain ⟨Y, hY, hYb⟩ := getOwn b hb
    obtain ⟨Z, hZ, hZc⟩ := getOwn c hc
    unfold subTripleClausesAt at h3
    dsimp only at h3
    split at h3
    · rename_i htri
      simp only [Bool.and_eq_true, decide_eq_true_eq] at htri
      obtain ⟨⟨hcab, hca⟩, hcbc⟩ := htri
      have hab : subState S a ≠ subState S b := ne_of_can hcab
      have hbc : subState S b ≠ subState S c := ne_of_can hcbc
      have hac : subState S a ≠ subState S c := subState_inj hnd ha hc hca.symm
      split at h3
      · rw [List.mem_singleton.1 h3]
        by_cases hXY : X < Y
        · by_cases hYZ : Y < Z
          · exact ⟨befLit a c, by simp, (subAgree_befLit M S hac hX hZ hXa hZc).2 (lt_trans hXY hYZ)⟩
          · exact ⟨(befLit b c).neg, by simp, (subAgree_neg M S _).2 (fun h => hYZ ((subAgree_befLit M S hbc hY hZ hYb hZc).1 h))⟩
        · exact ⟨(befLit a b).neg, by simp, (subAgree_neg M S _).2 (fun h => hXY ((subAgree_befLit M S hab hX hY hXa hYb).1 h))⟩
      · simp only [List.mem_append] at h3
        rcases h3 with ((h3 | h3) | h3) | h3
        · rw [List.mem_singleton.1 h3]
          by_cases hXY : X < Y
          · by_cases hYZ : Y < Z
            · exact ⟨befLit a c, by simp, (subAgree_befLit M S hac hX hZ hXa hZc).2 (lt_trans hXY hYZ)⟩
            · exact ⟨(befLit b c).neg, by simp, (subAgree_neg M S _).2 (fun h => hYZ ((subAgree_befLit M S hbc hY hZ hYb hZc).1 h))⟩
          · exact ⟨(befLit a b).neg, by simp, (subAgree_neg M S _).2 (fun h => hXY ((subAgree_befLit M S hab hX hY hXa hYb).1 h))⟩
        · obtain ⟨k, hkmem, hk⟩ := List.mem_flatMap.1 h3
          split at hk
          · simp at hk
          · rw [List.mem_singleton.1 hk]
            by_cases hXY : X < Y
            · by_cases hYZ : Y < Z
              · by_cases hcup : M.cup X Y Z = true
                · refine ⟨oriLit a b c, by simp, (subAgree_oriLit M S hab hbc hac hX hY hZ hXa hYb hZc).2 ?_⟩
                  rw [ori3_lt M.cup hXY hYZ]; exact hcup
                · have hcap : M.cup X Y Z = false := by cases h : M.cup X Y Z <;> simp_all
                  have hinc := (labels_increasing M.n M.cup X Y Z hXY hYZ hZ).1 hcap
                  have bd1 := label_bounds57 M hXY hY; have bd2 := label_bounds57 M hYZ hZ
                  have bXY := can_of_owners M hXY hY hXa hYb
                  have hk13 : k = 1 ∨ k = 2 ∨ k = 3 := by simp only [List.mem_cons, List.not_mem_nil, or_false] at hkmem; exact hkmem
                  by_cases hge : k ≤ (labels M.cup X Y).1
                  · have hk3 : k < 3 := by omega
                    have hmod : (d4 (k + 1)).val = k + 1 := by unfold d4; exact Nat.mod_eq_of_lt (by omega)
                    refine ⟨capGeLit b c (d4 (k + 1)) true, by simp [hk3], ?_⟩
                    rw [subAgree_capGeLit M S _ true hYZ hZ hYb hZc, hmod]; simp; omega
                  · have hk2 : k ≥ 2 := by omega
                    have hmn : mn0 (subState S a) (subState S b) < k := by omega
                    have hmod : (d4 k).val = k := by unfold d4; exact Nat.mod_eq_of_lt (by omega)
                    refine ⟨capGeLit a b (d4 k) false, by simp [hk2, hmn], ?_⟩
                    rw [subAgree_capGeLit M S _ false hXY hY hXa hYb, hmod]; simp; omega
              · exact ⟨(befLit b c).neg, by simp, (subAgree_neg M S _).2 (fun h => hYZ ((subAgree_befLit M S hbc hY hZ hYb hZc).1 h))⟩
            · exact ⟨(befLit a b).neg, by simp, (subAgree_neg M S _).2 (fun h => hXY ((subAgree_befLit M S hab hX hY hXa hYb).1 h))⟩
        · obtain ⟨k, hkmem, hk⟩ := List.mem_flatMap.1 h3
          split at hk
          · simp at hk
          · rw [List.mem_singleton.1 hk]
            by_cases hXY : X < Y
            · by_cases hYZ : Y < Z
              · by_cases hcup : M.cup X Y Z = true
                · have hinc := (labels_increasing M.n M.cup X Y Z hXY hYZ hZ).2 hcup
                  have bd1 := label_bounds57 M hXY hY; have bd2 := label_bounds57 M hYZ hZ
                  have bXY := can_of_owners M hXY hY hXa hYb
                  have hk15 : 1 ≤ k ∧ k ≤ 5 := by
                    simp only [List.mem_cons, List.not_mem_nil, or_false] at hkmem
                    rcases hkmem with rfl | rfl | rfl | rfl | rfl <;> omega
                  by_cases hge : k ≤ (labels M.cup X Y).2
                  · have hk5 : k < 5 := by omega
                    have hmod : (d6 (k + 1)).val = k + 1 := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
                    refine ⟨cupGeLit b c (d6 (k + 1)) true, by simp [hk5], ?_⟩
                    rw [subAgree_cupGeLit M S _ true hYZ hZ hYb hZc, hmod]; simp; omega
                  · have hk2 : k ≥ 2 := by omega
                    have hmn : mn1 (subState S a) (subState S b) < k := by omega
                    have hmod : (d6 k).val = k := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
                    refine ⟨cupGeLit a b (d6 k) false, by simp [hk2, hmn], ?_⟩
                    rw [subAgree_cupGeLit M S _ false hXY hY hXa hYb, hmod]; simp; omega
                · refine ⟨(oriLit a b c).neg, by simp, (subAgree_neg M S _).2 ?_⟩
                  rw [subAgree_oriLit M S hab hbc hac hX hY hZ hXa hYb hZc, ori3_lt M.cup hXY hYZ]
                  exact hcup
              · exact ⟨(befLit b c).neg, by simp, (subAgree_neg M S _).2 (fun h => hYZ ((subAgree_befLit M S hbc hY hZ hYb hZc).1 h))⟩
            · exact ⟨(befLit a b).neg, by simp, (subAgree_neg M S _).2 (fun h => hXY ((subAgree_befLit M S hab hX hY hXa hYb).1 h))⟩
        · split at h3
          · simp at h3
          · simp only [List.mem_append] at h3
            rcases h3 with ((h3 | h3) | h3) | h3
            · obtain ⟨k, hkmem, hk⟩ := List.mem_flatMap.1 h3
              have hk34 : k = 3 ∨ k = 4 := by simp only [List.mem_cons, List.not_mem_nil, or_false] at hkmem; exact hkmem
              have hd5 : (d5 k).val = k := by unfold d5; rcases hk34 with rfl | rfl <;> decide
              split at hk
              · rcases List.mem_append.1 hk with hlo | hhi
                · split at hlo
                  · rw [List.mem_singleton.1 hlo]
                    by_cases hch : M.ExactChain false k (subState S a) (subState S b) (subState S c)
                    · obtain ⟨p, u, v, hv, hp, hu, hvc, hpath⟩ := hch
                      have eu := idxOf_injective M (lt_trans hpath.last_lt hv) hY (hu.trans hYb.symm)
                      have ev := idxOf_injective M hv hZ (hvc.trans hZc.symm)
                      subst eu ev
                      have hlab : (labels M.cup u v).1 = k - 1 := by simpa [labelCoord] using hpath.last_label
                      have hmod : (d4 (k - 1)).val = k - 1 := by unfold d4; rcases hk34 with rfl | rfl <;> decide
                      refine ⟨capGeLit b c (d4 (k - 1)) true, by simp, ?_⟩
                      rw [subAgree_capGeLit M S _ true hpath.last_lt hv hYb hZc, hmod]; simp; omega
                    · refine ⟨(false, .chC (d5 k) a b c), by simp, ?_⟩
                      simp only [Model.SubAgree, Model.subMeaning, hd5, decide_eq_false_iff_not]; exact hch
                  · simp at hlo
                · split at hhi
                  · rename_i hcond; rw [List.mem_singleton.1 hhi]
                    by_cases hch : M.ExactChain false k (subState S a) (subState S b) (subState S c)
                    · obtain ⟨p, u, v, hv, hp, hu, hvc, hpath⟩ := hch
                      have eu := idxOf_injective M (lt_trans hpath.last_lt hv) hY (hu.trans hYb.symm)
                      have ev := idxOf_injective M hv hZ (hvc.trans hZc.symm)
                      subst eu ev
                      have hlab : (labels M.cup u v).1 = k - 1 := by simpa [labelCoord] using hpath.last_label
                      have hk3 : k = 3 := by simp only [Bool.and_eq_true, decide_eq_true_eq] at hcond; omega
                      have hmod : (d4 k).val = k := by unfold d4; subst hk3; decide
                      refine ⟨capGeLit b c (d4 k) false, by simp, ?_⟩
                      rw [subAgree_capGeLit M S _ false hpath.last_lt hv hYb hZc, hmod]; simp; omega
                    · refine ⟨(false, .chC (d5 k) a b c), by simp, ?_⟩
                      simp only [Model.SubAgree, Model.subMeaning, hd5, decide_eq_false_iff_not]; exact hch
                  · simp at hhi
              · simp at hk
            · obtain ⟨k, hkmem, hk⟩ := List.mem_flatMap.1 h3
              have hk36 : 3 ≤ k ∧ k ≤ 6 := by
                simp only [List.mem_cons, List.not_mem_nil, or_false] at hkmem
                rcases hkmem with rfl | rfl | rfl | rfl <;> omega
              have hd7 : (d7 k).val = k := by unfold d7; exact Nat.mod_eq_of_lt (by omega)
              split at hk
              · rcases List.mem_append.1 hk with hlo | hhi
                · split at hlo
                  · rw [List.mem_singleton.1 hlo]
                    by_cases hch : M.ExactChain true k (subState S a) (subState S b) (subState S c)
                    · obtain ⟨p, u, v, hv, hp, hu, hvc, hpath⟩ := hch
                      have eu := idxOf_injective M (lt_trans hpath.last_lt hv) hY (hu.trans hYb.symm)
                      have ev := idxOf_injective M hv hZ (hvc.trans hZc.symm)
                      subst eu ev
                      have hlab : (labels M.cup u v).2 = k - 1 := by simpa [labelCoord] using hpath.last_label
                      have hmod : (d6 (k - 1)).val = k - 1 := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
                      refine ⟨cupGeLit b c (d6 (k - 1)) true, by simp, ?_⟩
                      rw [subAgree_cupGeLit M S _ true hpath.last_lt hv hYb hZc, hmod]; simp; omega
                    · refine ⟨(false, .chU (d7 k) a b c), by simp, ?_⟩
                      simp only [Model.SubAgree, Model.subMeaning, hd7, decide_eq_false_iff_not]; exact hch
                  · simp at hlo
                · split at hhi
                  · rename_i hcond; rw [List.mem_singleton.1 hhi]
                    by_cases hch : M.ExactChain true k (subState S a) (subState S b) (subState S c)
                    · obtain ⟨p, u, v, hv, hp, hu, hvc, hpath⟩ := hch
                      have eu := idxOf_injective M (lt_trans hpath.last_lt hv) hY (hu.trans hYb.symm)
                      have ev := idxOf_injective M hv hZ (hvc.trans hZc.symm)
                      subst eu ev
                      have hlab : (labels M.cup u v).2 = k - 1 := by simpa [labelCoord] using hpath.last_label
                      have hk5 : k ≤ 5 := by simp only [Bool.and_eq_true, decide_eq_true_eq] at hcond; exact hcond.1
                      have hmod : (d6 k).val = k := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
                      refine ⟨cupGeLit b c (d6 k) false, by simp, ?_⟩
                      rw [subAgree_cupGeLit M S _ false hpath.last_lt hv hYb hZc, hmod]; simp; omega
                    · refine ⟨(false, .chU (d7 k) a b c), by simp, ?_⟩
                      simp only [Model.SubAgree, Model.subMeaning, hd7, decide_eq_false_iff_not]; exact hch
                  · simp at hhi
              · simp at hk
            · split at h3
              · rw [List.mem_singleton.1 h3]
                by_cases hXY : X < Y
                · by_cases hYZ : Y < Z
                  · by_cases hcup : M.cup X Y Z = true
                    · refine ⟨oriLit a b c, by simp, (subAgree_oriLit M S hab hbc hac hX hY hZ hXa hYb hZc).2 ?_⟩
                      rw [ori3_lt M.cup hXY hYZ]; exact hcup
                    · have hcap : M.cup X Y Z = false := by cases h : M.cup X Y Z <;> simp_all
                      have bd1 := label_bounds57 M hXY hY
                      have bXY := can_of_owners M hXY hY hXa hYb; have bYZ := can_of_owners M hYZ hZ hYb hZc
                      by_cases h1 : 2 ≤ (labels M.cup X Y).1
                      · have hmx : mx0 (subState S a) (subState S b) ≥ 2 := by omega
                        exact ⟨capGeLit a b ⟨2, by decide⟩ true, by simp [hmx], (subAgree_capGeLit M S _ true hXY hY hXa hYb).2 h1⟩
                      · by_cases h2 : 3 ≤ (labels M.cup Y Z).1
                        · have hmx : mx0 (subState S b) (subState S c) ≥ 3 := by omega
                          exact ⟨capGeLit b c ⟨3, by decide⟩ true, by simp [hmx], (subAgree_capGeLit M S _ true hYZ hZ hYb hZc).2 h2⟩
                        · have hinc := (labels_increasing M.n M.cup X Y Z hXY hYZ hZ).1 hcap
                          have hl1 : labelCoord M.cup false X Y = 1 := by simp [labelCoord]; omega
                          have hl2 : labelCoord M.cup false Y Z = 2 := by simp [labelCoord]; omega
                          refine ⟨(true, .chC ⟨3, by decide⟩ a b c), by simp, ?_⟩
                          simp only [Model.SubAgree, Model.subMeaning, decide_eq_true_eq]
                          exact ⟨X, Y, Z, hZ, hXa, hYb, hZc, ExactSEPath.base hXY hYZ hcap hl1 hl2⟩
                  · exact ⟨(befLit b c).neg, by simp, (subAgree_neg M S _).2 (fun h => hYZ ((subAgree_befLit M S hbc hY hZ hYb hZc).1 h))⟩
                · exact ⟨(befLit a b).neg, by simp, (subAgree_neg M S _).2 (fun h => hXY ((subAgree_befLit M S hab hX hY hXa hYb).1 h))⟩
              · simp at h3
            · split at h3
              · rw [List.mem_singleton.1 h3]
                by_cases hXY : X < Y
                · by_cases hYZ : Y < Z
                  · by_cases hcup : M.cup X Y Z = true
                    · have bd1 := label_bounds57 M hXY hY
                      have bXY := can_of_owners M hXY hY hXa hYb; have bYZ := can_of_owners M hYZ hZ hYb hZc
                      by_cases h1 : 2 ≤ (labels M.cup X Y).2
                      · have hmx : mx1 (subState S a) (subState S b) ≥ 2 := by omega
                        exact ⟨cupGeLit a b ⟨2, by decide⟩ true, by simp [hmx], (subAgree_cupGeLit M S _ true hXY hY hXa hYb).2 h1⟩
                      · by_cases h2 : 3 ≤ (labels M.cup Y Z).2
                        · have hmx : mx1 (subState S b) (subState S c) ≥ 3 := by omega
                          exact ⟨cupGeLit b c ⟨3, by decide⟩ true, by simp [hmx], (subAgree_cupGeLit M S _ true hYZ hZ hYb hZc).2 h2⟩
                        · have hinc := (labels_increasing M.n M.cup X Y Z hXY hYZ hZ).2 hcup
                          have hl1 : labelCoord M.cup true X Y = 1 := by simp [labelCoord]; omega
                          have hl2 : labelCoord M.cup true Y Z = 2 := by simp [labelCoord]; omega
                          refine ⟨(true, .chU ⟨3, by decide⟩ a b c), by simp, ?_⟩
                          simp only [Model.SubAgree, Model.subMeaning, decide_eq_true_eq]
                          exact ⟨X, Y, Z, hZ, hXa, hYb, hZc, ExactSEPath.base hXY hYZ hcup hl1 hl2⟩
                    · refine ⟨(oriLit a b c).neg, by simp, (subAgree_neg M S _).2 ?_⟩
                      rw [subAgree_oriLit M S hab hbc hac hX hY hZ hXa hYb hZc, ori3_lt M.cup hXY hYZ]; exact hcup
                  · exact ⟨(befLit b c).neg, by simp, (subAgree_neg M S _).2 (fun h => hYZ ((subAgree_befLit M S hbc hY hZ hYb hZc).1 h))⟩
                · exact ⟨(befLit a b).neg, by simp, (subAgree_neg M S _).2 (fun h => hXY ((subAgree_befLit M S hab hX hY hXa hYb).1 h))⟩
              · simp at h3
    · simp at h3
  · -- 5. subQuadClausesAt (signotope packets + chain steps)
    obtain ⟨a, ha, h1⟩ := List.mem_flatMap.1 hcl
    obtain ⟨b, hb, h2⟩ := List.mem_flatMap.1 h1
    obtain ⟨c, hc, h3⟩ := List.mem_flatMap.1 h2
    obtain ⟨d, hd, h4⟩ := List.mem_flatMap.1 h3
    obtain ⟨X, hX, hXa⟩ := getOwn a ha; obtain ⟨Y, hY, hYb⟩ := getOwn b hb
    obtain ⟨Z, hZ, hZc⟩ := getOwn c hc; obtain ⟨W, hW, hWd⟩ := getOwn d hd
    unfold subQuadClausesAt at h4
    dsimp only at h4
    split at h4
    · rename_i hq
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hq
      obtain ⟨⟨⟨⟨⟨⟨⟨⟨hcab, hca⟩, hcbc⟩, hcac⟩, hccd⟩, hda⟩, hdb⟩, hcad⟩, hcbd⟩ := hq
      have hab : subState S a ≠ subState S b := ne_of_can hcab
      have hbc : subState S b ≠ subState S c := ne_of_can hcbc
      have hac : subState S a ≠ subState S c := ne_of_can hcac
      have hcd : subState S c ≠ subState S d := ne_of_can hccd
      have had : subState S a ≠ subState S d := ne_of_can hcad
      have hbd : subState S b ≠ subState S d := ne_of_can hcbd
      rcases List.mem_append.1 h4 with hsig | hch
      · obtain ⟨pat, hpat, rfl⟩ := List.mem_map.1 hsig
        by_cases hXY : X < Y
        · by_cases hYZ : Y < Z
          · by_cases hZW : Z < W
            · have t0 := subAgree_oriLit M S hab hbc hac hX hY hZ hXa hYb hZc
              have t1 := subAgree_oriLit M S hab hbd had hX hY hW hXa hYb hWd
              have t2 := subAgree_oriLit M S hac hcd had hX hZ hW hXa hZc hWd
              have t3 := subAgree_oriLit M S hbc hcd hbd hY hZ hW hYb hZc hWd
              rw [ori3_lt M.cup hXY hYZ] at t0
              rw [ori3_lt M.cup hXY (lt_trans hYZ hZW)] at t1
              rw [ori3_lt M.cup (lt_trans hXY hYZ) hZW] at t2
              rw [ori3_lt M.cup hYZ hZW] at t3
              have hpk := M.signotope X Y Z W hXY hYZ hZW hW
              have hne := packet_ne_bad _ _ _ _ hpk pat hpat
              by_cases e0 : M.cup X Y Z = pat.1
              · by_cases e1 : M.cup X Y W = pat.2.1
                · by_cases e2 : M.cup X Z W = pat.2.2.1
                  · have e3 : M.cup Y Z W ≠ pat.2.2.2 := fun e3 => hne ⟨e0, e1, e2, e3⟩
                    exact ⟨_, by simp, (subAgree_flipIf M S _ _ _ t3).2 e3⟩
                  · exact ⟨_, by simp, (subAgree_flipIf M S _ _ _ t2).2 e2⟩
                · exact ⟨_, by simp, (subAgree_flipIf M S _ _ _ t1).2 e1⟩
              · exact ⟨_, by simp, (subAgree_flipIf M S _ _ _ t0).2 e0⟩
            · exact ⟨(befLit c d).neg, by simp, (subAgree_neg M S _).2 (fun h => hZW ((subAgree_befLit M S hcd hZ hW hZc hWd).1 h))⟩
          · exact ⟨(befLit b c).neg, by simp, (subAgree_neg M S _).2 (fun h => hYZ ((subAgree_befLit M S hbc hY hZ hYb hZc).1 h))⟩
        · exact ⟨(befLit a b).neg, by simp, (subAgree_neg M S _).2 (fun h => hXY ((subAgree_befLit M S hab hX hY hXa hYb).1 h))⟩
      · split at hch
        · simp at hch
        · rcases List.mem_append.1 hch with hcs | hus
          · split at hcs
            · rw [List.mem_singleton.1 hcs]
              by_cases hprev : M.ExactChain false 3 (subState S a) (subState S b) (subState S c)
              · obtain ⟨p, u, v, hv, hp, hu, hvc, hpath⟩ := hprev
                have eu := idxOf_injective M (lt_trans hpath.last_lt hv) hY (hu.trans hYb.symm)
                have ev := idxOf_injective M hv hZ (hvc.trans hZc.symm)
                subst eu ev
                by_cases hZW : v < W
                · by_cases hcup : M.cup u v W = true
                  · refine ⟨oriLit b c d, by simp, (subAgree_oriLit M S hbc hcd hbd hY hZ hW hYb hZc hWd).2 ?_⟩
                    rw [ori3_lt M.cup hpath.last_lt hZW]; exact hcup
                  · have hcap : M.cup u v W = false := by cases h : M.cup u v W <;> simp_all
                    have hinc := (labels_increasing M.n M.cup u v W hpath.last_lt hZW hW).1 hcap
                    have hlab2 : (labels M.cup u v).1 = 2 := by simpa [labelCoord] using hpath.last_label
                    have bdW := label_bounds57 M hZW hW
                    have hlab3 : labelCoord M.cup false v W = 3 := by simp [labelCoord]; omega
                    refine ⟨(true, .chC ⟨4, by decide⟩ a c d), by simp, ?_⟩
                    simp only [Model.SubAgree, Model.subMeaning, decide_eq_true_eq]
                    exact ⟨p, v, W, hW, hp, hvc, hWd, ExactSEPath.step hpath hZW hcap hlab3⟩
                · exact ⟨(befLit c d).neg, by simp, (subAgree_neg M S _).2 (fun h => hZW ((subAgree_befLit M S hcd hZ hW hZc hWd).1 h))⟩
              · refine ⟨(false, .chC ⟨3, by decide⟩ a b c), by simp, ?_⟩
                simp only [Model.SubAgree, Model.subMeaning, decide_eq_false_iff_not]; exact hprev
            · simp at hcs
          · obtain ⟨k, -, hk⟩ := List.mem_flatMap.1 hus
            split at hk
            · rename_i hk35
              split at hk
              · rw [List.mem_singleton.1 hk]
                by_cases hprev : M.ExactChain true k (subState S a) (subState S b) (subState S c)
                · obtain ⟨p, u, v, hv, hp, hu, hvc, hpath⟩ := hprev
                  have eu := idxOf_injective M (lt_trans hpath.last_lt hv) hY (hu.trans hYb.symm)
                  have ev := idxOf_injective M hv hZ (hvc.trans hZc.symm)
                  subst eu ev
                  by_cases hZW : v < W
                  · by_cases hcup : M.cup u v W = true
                    · have hinc := (labels_increasing M.n M.cup u v W hpath.last_lt hZW hW).2 hcup
                      have hlab_prev : (labels M.cup u v).2 = k - 1 := by simpa [labelCoord] using hpath.last_label
                      have bdW := label_bounds57 M hZW hW
                      have bZW := can_of_owners M hZW hW hZc hWd
                      by_cases hgt : k + 1 ≤ (labels M.cup v W).2
                      · have hk1 : k + 1 ≤ 5 := by omega
                        have hmx : mx1 (subState S c) (subState S d) ≥ k + 1 := by omega
                        have hmod : (d6 (k + 1)).val = k + 1 := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
                        refine ⟨cupGeLit c d (d6 (k + 1)) true, by simp [hk1, hmx], ?_⟩
                        rw [subAgree_cupGeLit M S _ true hZW hW hZc hWd, hmod]; simp; omega
                      · have hlab_k : labelCoord M.cup true v W = k := by simp [labelCoord]; omega
                        refine ⟨(true, .chU ⟨k + 1, by omega⟩ a c d), by simp, ?_⟩
                        simp only [Model.SubAgree, Model.subMeaning, decide_eq_true_eq]
                        exact ⟨p, v, W, hW, hp, hvc, hWd, ExactSEPath.step hpath hZW hcup hlab_k⟩
                    · refine ⟨(oriLit b c d).neg, by simp, (subAgree_neg M S _).2 ?_⟩
                      rw [subAgree_oriLit M S hbc hcd hbd hY hZ hW hYb hZc hWd, ori3_lt M.cup hpath.last_lt hZW]; exact hcup
                  · exact ⟨(befLit c d).neg, by simp, (subAgree_neg M S _).2 (fun h => hZW ((subAgree_befLit M S hcd hZ hW hZc hWd).1 h))⟩
                · refine ⟨(false, .chU ⟨k, by omega⟩ a b c), by simp, ?_⟩
                  simp only [Model.SubAgree, Model.subMeaning, decide_eq_false_iff_not]; exact hprev
              · simp at hk
            · simp at hk
    · simp at h4
  · -- 6. subEndpointClauses
    unfold subEndpointClauses at hcl
    rcases List.mem_append.1 hcl with hlink | hexcl
    · obtain ⟨p, -, hp⟩ := List.mem_flatMap.1 hlink
      obtain ⟨u, -, hu⟩ := List.mem_flatMap.1 hp
      obtain ⟨q, -, hq⟩ := List.mem_flatMap.1 hu
      dsimp only at hq
      split at hq
      · rcases List.mem_append.1 hq with hc | hu'
        · split at hc
          · rw [List.mem_singleton.1 hc]
            by_cases hch : M.ExactChain false 4 (subState S p) (subState S u) (subState S q)
            · obtain ⟨x, y, z, hz, hx, -, hzq, hpath⟩ := hch
              refine ⟨(true, .ce p q), by simp, ?_⟩
              simp only [Model.SubAgree, Model.subMeaning, decide_eq_true_eq]
              exact ⟨x, y, z, hz, hx, hzq, hpath⟩
            · refine ⟨(false, .chC ⟨4, by decide⟩ p u q), by simp, ?_⟩
              simp only [Model.SubAgree, Model.subMeaning, decide_eq_false_iff_not]; exact hch
          · simp at hc
        · split at hu'
          · rw [List.mem_singleton.1 hu']
            by_cases hch : M.ExactChain true 6 (subState S p) (subState S u) (subState S q)
            · obtain ⟨x, y, z, hz, hx, -, hzq, hpath⟩ := hch
              refine ⟨(true, .ue p q), by simp, ?_⟩
              simp only [Model.SubAgree, Model.subMeaning, decide_eq_true_eq]
              exact ⟨x, y, z, hz, hx, hzq, hpath⟩
            · refine ⟨(false, .chU ⟨6, by decide⟩ p u q), by simp, ?_⟩
              simp only [Model.SubAgree, Model.subMeaning, decide_eq_false_iff_not]; exact hch
          · simp at hu'
      · simp at hq
    · obtain ⟨p, -, hp⟩ := List.mem_flatMap.1 hexcl
      obtain ⟨q, -, hq⟩ := List.mem_flatMap.1 hp
      split at hq
      · rw [List.mem_singleton.1 hq]
        by_cases hce : M.ExactEnd false 4 (subState S p) (subState S q)
        · by_cases hue : M.ExactEnd true 6 (subState S p) (subState S q)
          · exfalso
            obtain ⟨x1, u1, y1, hy1, hx1, hy1q, hpath1⟩ := hce
            obtain ⟨x2, u2, y2, hy2, hx2, hy2q, hpath2⟩ := hue
            have hse1 := hpath1.toSEPath; have hse2 := hpath2.toSEPath
            have hx1_lt : x1 < M.n := lt_trans hse1.start_lt_end hy1
            have hx2_lt : x2 < M.n := lt_trans hse2.start_lt_end hy2
            have ex := idxOf_injective M hx1_lt hx2_lt (hx1.trans hx2.symm)
            have ey := idxOf_injective M hy1 hy2 (hy1q.trans hy2q.symm)
            subst ex ey
            exact M.noCapCup46 x1 u1 u2 y1 hy1 hse1 hse2
          · refine ⟨(false, .ue p q), by simp, ?_⟩
            simp only [Model.SubAgree, Model.subMeaning, decide_eq_false_iff_not]; exact hue
        · refine ⟨(false, .ce p q), by simp, ?_⟩
          simp only [Model.SubAgree, Model.subMeaning, decide_eq_false_iff_not]; exact hce
      · simp at hq

/-- **Coupled-row soundness:** if `S.Nodup` and `subCnf S` is UNSAT, then no geometric `Model M`
occupies every state of `S` (so `rowClause S` holds in `M`). -/
theorem sub_row_valid (M : Model) (S : List (Fin 56)) (hnd : S.Nodup)
    (hunsat : ¬ EncB.DimacsSatisfiable (subCnf S)) :
    ∃ l ∈ rowClause S, M.Agree l := by
  by_contra hall
  have hocc : ∀ s ∈ S, M.occ s := by
    intro s hs
    by_contra hns
    exact hall ⟨selLit s false, List.mem_map_of_mem hs, (agree_sel_false M s).2 hns⟩
  exact hunsat ⟨_, sub_dimacsSat_of_holds S (M.subMeaning S) (holds_subClauses M S hnd hocc)⟩

theorem holds_rowClauses (M : Model) (R : List (List (Fin 56)))
    (hR_nodup : ∀ T ∈ R, T.Nodup) (hrows : RowsUnsat R) :
    M.Holds (rowClauses R) := by
  intro cl hcl
  obtain ⟨T, hT, rfl⟩ := List.mem_map.1 hcl
  exact sub_row_valid M T (hR_nodup T hT) (hrows T hT)

end N857Geo
