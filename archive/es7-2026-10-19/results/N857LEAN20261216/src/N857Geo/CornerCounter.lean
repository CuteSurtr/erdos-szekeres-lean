import N857Geo.TripleQuad

/-!
# N857Geo.CornerCounter: soundness of `fixedClauses`, `cornerClauses`, `sinzClauses`, and `cardLimitClauses`
-/

namespace N857Geo
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks N857Enc

/-! ## Soundness of `fixedClauses` -/

theorem holds_fixedClauses (M : Model) (hn : 2 ≤ M.n) : M.Holds fixedClauses := by
  intro cl hcl
  simp only [fixedClauses, List.mem_cons, List.not_mem_nil, or_false] at hcl
  rcases hcl with rfl | rfl
  · exact ⟨selLit ⟨0, by decide⟩ true, by simp, (agree_sel_true M _).2 (occ_zero M (by omega))⟩
  · exact ⟨selLit ⟨1, by decide⟩ true, by simp, (agree_sel_true M _).2 (occ_one M hn)⟩

/-! ## Soundness of `cornerClauses` -/

theorem finset_sup_attained_of_pos {α : Type} (s : Finset α) (f : α → ℕ)
    (hpos : 0 < s.sup f) : ∃ x ∈ s, f x = s.sup f := by
  have hne : s.Nonempty := by
    by_contra he
    rw [Finset.not_nonempty_iff_eq_empty] at he
    rw [he] at hpos; simp at hpos
  obtain ⟨x, hx, hmax⟩ := Finset.exists_max_image s f hne
  refine ⟨x, hx, le_antisymm (Finset.le_sup hx) (Finset.sup_le fun y hy => hmax y hy)⟩

/-- Every outer corner `(a+1, b)` of `profOf M.cup v` is attained by some `u < v` with `labels u v = (a+1, b)`. -/
theorem outer_corner_attained (M : Model) {v a : ℕ} (hv : v < M.n) (ha : a < 3)
    (hb : 0 < (profOf M.cup v).col a)
    (houter : ¬ (a + 1 < 3 ∧ (profOf M.cup v).col (a + 1) = (profOf M.cup v).col a)) :
    ∃ u < v, labels M.cup u v = (a + 1, (profOf M.cup v).col a) := by
  have hcol_eq : (profOf M.cup v).col a = column M.cup v a := by
    have := col_profOf M.cup v (a + 1) (by omega) (by omega)
    simpa using this
  rw [hcol_eq] at hb ⊢
  have hsup_eq : column M.cup v a = (Finset.range v).sup
      (fun u => if a + 1 ≤ (labels M.cup u v).1 then (labels M.cup u v).2 else 0) := rfl
  rw [hsup_eq] at hb
  obtain ⟨u, hu, hfu⟩ := finset_sup_attained_of_pos (Finset.range v)
    (fun u => if a + 1 ≤ (labels M.cup u v).1 then (labels M.cup u v).2 else 0) hb
  have huv : u < v := Finset.mem_range.1 hu
  have hbd := label_bounds57 M huv hv
  by_cases hge : a + 1 ≤ (labels M.cup u v).1
  · rw [if_pos hge] at hfu
    have hfu' : (labels M.cup u v).2 = column M.cup v a := hfu.trans hsup_eq.symm
    have heq1 : (labels M.cup u v).1 = a + 1 := by
      by_contra hne
      have hgt : a + 2 ≤ (labels M.cup u v).1 := by omega
      have ha1 : a + 1 < 3 := by omega
      have hcol_next_ge : (labels M.cup u v).2 ≤ column M.cup v (a + 1) := by
        have hle := Finset.le_sup
          (f := fun w => if a + 1 + 1 ≤ (labels M.cup w v).1 then (labels M.cup w v).2 else 0) hu
        dsimp only at hle
        rw [if_pos (by omega)] at hle
        exact hle
      have hcol_next_le : column M.cup v (a + 1) ≤ column M.cup v a :=
        column_antitone M.cup v (by omega)
      have heq_next : column M.cup v (a + 1) = column M.cup v a := by omega
      have hcol_next : (profOf M.cup v).col (a + 1) = column M.cup v (a + 1) := by
        have := col_profOf M.cup v (a + 2) (by omega) (by omega)
        simpa using this
      exact houter ⟨ha1, by rw [hcol_next, hcol_eq]; exact heq_next⟩
    exact ⟨u, huv, Prod.ext heq1 hfu'⟩
  · rw [if_neg hge] at hfu; omega

theorem holds_cornerWitClauses (M : Model) (t s : Fin 56) (ca : Fin 4) (cb : Fin 6) :
    M.Holds (cornerWitClauses t s ca cb) := by
  intro cl hcl
  unfold cornerWitClauses at hcl
  simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hcl
  by_cases hw : M.CornerWit t ca cb s
  · obtain ⟨u, v, huv, hv, hu, hvt, hlab⟩ := hw
    have hlab1 : (labels M.cup u v).1 = ca.val := by rw [hlab]
    have hlab2 : (labels M.cup u v).2 = cb.val := by rw [hlab]
    have hne : s ≠ t := fun h => by
      have eq := idxOf_injective M (lt_trans huv hv) hv (hu.trans ((congrArg Fin.val h).trans hvt.symm))
      omega
    rcases hcl with (((((hcl | hcl) | hcl) | hcl) | hcl) | hcl)
    · rw [hcl]; exact ⟨selLit s true, by simp, (agree_sel_true M s).2 ⟨u, lt_trans huv hv, hu⟩⟩
    · rw [hcl]; exact ⟨befLit s t, by simp, (agree_befLit M hne (lt_trans huv hv) hv hu hvt).2 huv⟩
    · split at hcl
      · rw [List.mem_singleton.1 hcl]
        refine ⟨capGeLit s t ca true, by simp, ?_⟩
        rw [agree_capGeLit M ca true huv hv hu hvt]; simp; omega
      · simp at hcl
    · split at hcl
      · rename_i hcond
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hcond
        have hmod : (d4 (ca.val + 1)).val = ca.val + 1 := by unfold d4; exact Nat.mod_eq_of_lt (by omega)
        rw [List.mem_singleton.1 hcl]
        refine ⟨capGeLit s t (d4 (ca.val + 1)) false, by simp, ?_⟩
        rw [agree_capGeLit M _ false huv hv hu hvt, hmod]; simp; omega
      · simp at hcl
    · split at hcl
      · rw [List.mem_singleton.1 hcl]
        refine ⟨cupGeLit s t cb true, by simp, ?_⟩
        rw [agree_cupGeLit M cb true huv hv hu hvt]; simp; omega
      · simp at hcl
    · split at hcl
      · rename_i hcond
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hcond
        have hmod : (d6 (cb.val + 1)).val = cb.val + 1 := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
        rw [List.mem_singleton.1 hcl]
        refine ⟨cupGeLit s t (d6 (cb.val + 1)) false, by simp, ?_⟩
        rw [agree_cupGeLit M _ false huv hv hu hvt, hmod]; simp; omega
      · simp at hcl
  · have hnw : M.Agree (false, .cw t ca cb s) := by
      simp only [Model.Agree, Model.meaning, decide_eq_false_iff_not]; exact hw
    rcases hcl with (((((hcl | hcl) | hcl) | hcl) | hcl) | hcl)
    · rw [hcl]; exact ⟨_, by simp, hnw⟩
    · rw [hcl]; exact ⟨_, by simp, hnw⟩
    · split at hcl
      · rw [List.mem_singleton.1 hcl]; exact ⟨_, by simp, hnw⟩
      · simp at hcl
    · split at hcl
      · rw [List.mem_singleton.1 hcl]; exact ⟨_, by simp, hnw⟩
      · simp at hcl
    · split at hcl
      · rw [List.mem_singleton.1 hcl]; exact ⟨_, by simp, hnw⟩
      · simp at hcl
    · split at hcl
      · rw [List.mem_singleton.1 hcl]; exact ⟨_, by simp, hnw⟩
      · simp at hcl

theorem holds_cornerClauses (M : Model) : M.Holds cornerClauses := by
  intro cl hcl
  obtain ⟨t, -, ht⟩ := List.mem_flatMap.1 hcl
  obtain ⟨a, -, ha⟩ := List.mem_flatMap.1 ht
  unfold cornerClausesAt at ha
  split at ha
  · rename_i hta
    dsimp only at ha
    split at ha
    · rename_i hcorner
      obtain ⟨hb_pos, hb_le, houter⟩ := hcorner
      rcases List.mem_append.1 ha with hdef | hdisj
      · obtain ⟨s, -, hs⟩ := List.mem_flatMap.1 hdef
        exact holds_cornerWitClauses M t s _ _ cl hs
      · rw [List.mem_singleton.1 hdisj]
        by_cases hocc : M.occ t
        · obtain ⟨v, hv, hvt⟩ := hocc
          have hpv : prof t = profOf M.cup v := by
            have e : t = ⟨idxOf M.cup v, idxOf_lt M hv⟩ := Fin.ext hvt.symm
            rw [e]; exact prof_idxOf M hv
          have houter' : ¬ (a + 1 < 3 ∧ (profOf M.cup v).col (a + 1) = (profOf M.cup v).col a) := by
            intro h
            rw [hpv] at houter
            simp [h.1, h.2] at houter
          obtain ⟨u, huv, hlab⟩ := outer_corner_attained M hv hta.2 (hpv ▸ hb_pos) houter'
          let s : Fin 56 := ⟨idxOf M.cup u, idxOf_lt M (lt_trans huv hv)⟩
          have hs_ne : s ≠ t := fun h => by
            have eq := idxOf_injective M (lt_trans huv hv) hv ((congrArg Fin.val h).trans hvt.symm)
            omega
          have hs_can : can s t = true := (can_of_owners M huv hv rfl hvt).1
          have hs_dom : domRef (prof s) (prof t) (a + 1) ((prof t).col a) = true := by
            have hd := label_domRef M huv hv
            have et : (⟨idxOf M.cup v, idxOf_lt M hv⟩ : Fin 56) = t := Fin.ext hvt
            rw [et, hlab, ← hpv] at hd
            exact hd
          have hs_mem : s ∈ fr56.filter fun s' => s' ≠ t && can s' t && domRef (prof s') (prof t) (a + 1) ((prof t).col a) := by
            refine List.mem_filter.2 ⟨mem_fr56 s, ?_⟩
            simp [hs_ne, hs_can, hs_dom]
          have hca_val : (d4 (a + 1)).val = a + 1 := by unfold d4; exact Nat.mod_eq_of_lt (by omega)
          have hcb_val : (d6 ((prof t).col a)).val = (prof t).col a := by
            unfold d6; exact Nat.mod_eq_of_lt (by omega)
          refine ⟨(true, .cw t (d4 (a + 1)) (d6 ((prof t).col a)) s),
            List.mem_cons_of_mem _ (List.mem_map_of_mem hs_mem), ?_⟩
          simp only [Model.Agree, Model.meaning, decide_eq_true_eq]
          exact ⟨u, v, huv, hv, rfl, hvt, by rw [hlab, hca_val, hcb_val, hpv]⟩
        · exact ⟨selLit t false, List.mem_cons_self, (agree_sel_false M t).2 hocc⟩
    · simp at ha
  · simp at ha

/-! ## Soundness of `sinzClauses` and `cardLimitClauses` -/

open Classical in
theorem holesUpTo_succ (M : Model) (m : ℕ) :
    M.holesUpTo (m + 1) = M.holesUpTo m +
      (if ¬ M.occ ⟨(m + 2) % 56, Nat.mod_lt _ (by decide)⟩ then 1 else 0) := by
  unfold Model.holesUpTo
  rw [List.range_succ, List.filter_append, List.length_append]
  simp only [List.filter_cons, List.filter_nil]
  by_cases h : ¬ M.occ ⟨(m + 2) % 56, Nat.mod_lt _ (by decide)⟩ <;> simp [h]

theorem holds_sinzClauses (M : Model) (Lstop : ℕ) : M.Holds (sinzClauses Lstop) := by
  intro cl hcl
  unfold sinzClauses at hcl
  rcases List.mem_append.1 hcl with hinit | hsteps
  · split at hinit
    · rw [List.mem_singleton.1 hinit]
      by_cases ho : M.occ ⟨2, by decide⟩
      · exact ⟨selLit ⟨2, by decide⟩ true, by simp, (agree_sel_true M _).2 ho⟩
      · refine ⟨(true, .sc ⟨0, by decide⟩ ⟨1, by decide⟩), by simp, ?_⟩
        simp only [Model.Agree, Model.meaning, decide_eq_true_eq]
        have h1 := holesUpTo_succ M 0
        have h0 : M.holesUpTo 0 = 0 := by simp [Model.holesUpTo]
        have hfin : (⟨(0 + 2) % 56, Nat.mod_lt _ (by decide)⟩ : Fin 56) = ⟨2, by decide⟩ := rfl
        rw [hfin, h0] at h1
        simp only [ho, not_false_eq_true, ↓reduceIte] at h1
        omega
    · simp at hinit
  · obtain ⟨idx, -, hidx⟩ := List.mem_flatMap.1 hsteps
    dsimp only at hidx
    have hmod : (idx.val + 1 + 2) % 56 = idx.val + 3 := Nat.mod_eq_of_lt (by omega)
    have hfin : (⟨(idx.val + 1 + 2) % 56, Nat.mod_lt _ (by decide)⟩ : Fin 56) = ⟨idx.val + 3, by omega⟩ :=
      Fin.ext hmod
    have hsucc := holesUpTo_succ M (idx.val + 1)
    rw [hfin] at hsucc
    rcases List.mem_append.1 hidx with hj1 | hjmore
    · split at hj1
      · simp only [List.mem_cons, List.not_mem_nil, or_false] at hj1
        rcases hj1 with rfl | rfl
        · by_cases ho : M.occ ⟨idx.val + 3, by omega⟩
          · exact ⟨selLit ⟨idx.val + 3, by omega⟩ true, by simp, (agree_sel_true M _).2 ho⟩
          · refine ⟨(true, .sc ⟨idx.val + 1, by omega⟩ ⟨1, by decide⟩), by simp, ?_⟩
            simp only [Model.Agree, Model.meaning, decide_eq_true_eq]
            simp only [ho, not_false_eq_true, ↓reduceIte] at hsucc
            omega
        · by_cases hprev : 1 ≤ M.holesUpTo (idx.val + 1)
          · refine ⟨(true, .sc ⟨idx.val + 1, by omega⟩ ⟨1, by decide⟩), by simp, ?_⟩
            simp only [Model.Agree, Model.meaning, decide_eq_true_eq]
            omega
          · refine ⟨(false, .sc ⟨idx.val, by omega⟩ ⟨1, by decide⟩), by simp, ?_⟩
            simp only [Model.Agree, Model.meaning, decide_eq_false_iff_not]; exact hprev
      · simp at hj1
    · obtain ⟨dj, -, hdj⟩ := List.mem_flatMap.1 hjmore
      split at hdj
      · rename_i hjlt
        rcases List.mem_append.1 hdj with hcopy | hinc
        · split at hcopy
          · rw [List.mem_singleton.1 hcopy]
            by_cases hprev : dj + 2 ≤ M.holesUpTo (idx.val + 1)
            · refine ⟨(true, .sc ⟨idx.val + 1, by omega⟩ ⟨dj + 2, hjlt⟩), by simp, ?_⟩
              simp only [Model.Agree, Model.meaning, decide_eq_true_eq]; omega
            · refine ⟨(false, .sc ⟨idx.val, by omega⟩ ⟨dj + 2, hjlt⟩), by simp, ?_⟩
              simp only [Model.Agree, Model.meaning, decide_eq_false_iff_not]; exact hprev
          · simp at hcopy
        · rw [List.mem_singleton.1 hinc]
          by_cases ho : M.occ ⟨idx.val + 3, by omega⟩
          · exact ⟨selLit ⟨idx.val + 3, by omega⟩ true, by simp, (agree_sel_true M _).2 ho⟩
          · by_cases hprev : dj + 2 - 1 ≤ M.holesUpTo (idx.val + 1)
            · refine ⟨(true, .sc ⟨idx.val + 1, by omega⟩ ⟨dj + 2, hjlt⟩), by simp, ?_⟩
              simp only [Model.Agree, Model.meaning, decide_eq_true_eq]
              simp only [ho, not_false_eq_true, ↓reduceIte] at hsucc
              omega
            · refine ⟨(false, .sc ⟨idx.val, by omega⟩ ⟨dj + 2 - 1, by omega⟩), by simp, ?_⟩
              simp only [Model.Agree, Model.meaning, decide_eq_false_iff_not]; exact hprev
      · simp at hdj

/-- If `M.n ≥ 56 - Lstop` and `2 ≤ M.n`, then `M.holesUpTo 54 ≤ Lstop`. -/
theorem holesUpTo_54_le (M : Model) (hn : 2 ≤ M.n) : M.holesUpTo 54 = 56 - M.n := by
  classical
  -- Count occupied states in Fin 56
  let occSet : Finset (Fin 56) := Finset.univ.filter (fun s => M.occ s)
  let holeSet : Finset (Fin 56) := Finset.univ.filter (fun s => ¬ M.occ s)
  have hpart : occSet.card + holeSet.card = 56 := by
    have := Finset.filter_card_add_filter_neg_card_eq_card (s := (Finset.univ : Finset (Fin 56)))
      (p := fun s => M.occ s)
    simpa [occSet, holeSet] using this
  -- occSet has cardinality M.n via v ↦ ⟨idxOf v, idxOf_lt⟩
  have hocc_card : occSet.card = M.n := by
    let f : Fin M.n → Fin 56 := fun v => ⟨idxOf M.cup v.val, idxOf_lt M v.isLt⟩
    have hfinj : Function.Injective f := fun u v h =>
      Fin.ext (idxOf_injective M u.isLt v.isLt (congrArg Fin.val h))
    have himg : Finset.univ.image f = occSet := by
      ext s
      simp only [Finset.mem_image, Finset.mem_univ, true_and, occSet, Finset.mem_filter, Model.occ]
      constructor
      · rintro ⟨v, rfl⟩; exact ⟨v.val, v.isLt, rfl⟩
      · rintro ⟨v, hv, hvs⟩; exact ⟨⟨v, hv⟩, Fin.ext hvs⟩
    rw [← himg, Finset.card_image_of_injective _ hfinj, Finset.card_fin]
  -- holeSet matches the filtered list over 2..55 since 0 and 1 are occupied
  have h0 : M.occ ⟨0, by decide⟩ := occ_zero M (by omega)
  have h1 : M.occ ⟨1, by decide⟩ := occ_one M hn
  have hholes_eq : M.holesUpTo 54 = holeSet.card := by
    unfold Model.holesUpTo
    let g : ℕ → Fin 56 := fun i => ⟨(i + 2) % 56, Nat.mod_lt _ (by decide)⟩
    have hnd : ((List.range 54).filter fun i => ¬ M.occ (g i)).Nodup :=
      List.Nodup.filter _ List.nodup_range
    have hnd_map : (((List.range 54).filter fun i => ¬ M.occ (g i)).map g).Nodup := by
      refine List.Nodup.map_on ?_ hnd
      intro a ha b hb hab
      have ha' : a < 54 := List.mem_range.1 (List.mem_filter.1 ha).1
      have hb' : b < 54 := List.mem_range.1 (List.mem_filter.1 hb).1
      have := congrArg Fin.val hab
      simp only [g, Nat.mod_eq_of_lt (show a + 2 < 56 by omega),
        Nat.mod_eq_of_lt (show b + 2 < 56 by omega)] at this
      omega
    rw [← List.length_map g, ← List.toFinset_card_of_nodup hnd_map]
    congr 1
    ext s
    simp only [List.mem_toFinset, List.mem_map, List.mem_filter, List.mem_range, decide_eq_true_eq,
      holeSet, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨i, ⟨-, hni⟩, rfl⟩; exact hni
    · intro hns
      have hs2 : 2 ≤ s.val := by
        by_contra hlt
        rcases (show s.val = 0 ∨ s.val = 1 by omega) with e | e
        · have : s = ⟨0, by decide⟩ := Fin.ext e; exact hns (this ▸ h0)
        · have : s = ⟨1, by decide⟩ := Fin.ext e; exact hns (this ▸ h1)
      refine ⟨s.val - 2, ⟨by omega, ?_⟩, ?_⟩
      · have hg : g (s.val - 2) = s := Fin.ext (by
          show (s.val - 2 + 2) % 56 = s.val
          rw [Nat.sub_add_cancel hs2, Nat.mod_eq_of_lt s.isLt])
        rw [hg]; exact hns
      · exact Fin.ext (by
          show (s.val - 2 + 2) % 56 = s.val
          rw [Nat.sub_add_cancel hs2, Nat.mod_eq_of_lt s.isLt])
  omega

theorem holds_cardLimitClauses (M : Model) (Lstop : ℕ) (hn : 2 ≤ M.n) (hbig : 56 - Lstop ≤ M.n) :
    M.Holds (cardLimitClauses Lstop) := by
  intro cl hcl
  unfold cardLimitClauses at hcl
  split at hcl
  · rename_i hle
    rw [List.mem_singleton.1 hcl]
    refine ⟨(false, .sc ⟨53, by decide⟩ ⟨Lstop + 1, by omega⟩), by simp, ?_⟩
    simp only [Model.Agree, Model.meaning, decide_eq_false_iff_not]
    have hh : M.holesUpTo (53 + 1) = 56 - M.n := holesUpTo_54_le M hn
    omega
  · simp at hcl

end N857Geo
