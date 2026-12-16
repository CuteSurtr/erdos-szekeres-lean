import N857Geo.PairPos

/-!
# N857Geo.TripleQuad: soundness of `tripleClauses`, `endpointClauses`, `allSigClauses`, and `allChStepClauses`
-/

namespace N857Geo
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks N857Enc

theorem ne_of_can {u v : Fin 56} (h : can u v = true) : u ≠ v := by
  rw [can_eq] at h
  unfold canF at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

theorem SEPath.start_lt_end {cup : ℕ → ℕ → ℕ → Bool} {color : Bool} {p u v k : ℕ}
    (h : SEPath cup color p u v k) : p < v := by
  induction h with
  | two hpv => exact hpv
  | step _ huv _ ih => exact lt_trans ih huv

theorem packet_ne_bad : ∀ p0 p1 p2 p3 : Bool, PacketValid p0 p1 p2 p3 →
    ∀ q ∈ bad4, ¬ (p0 = q.1 ∧ p1 = q.2.1 ∧ p2 = q.2.2.1 ∧ p3 = q.2.2.2) := by
  intro p0 p1 p2 p3 hp q hq heq
  obtain ⟨h0, h1, h2, h3⟩ := heq
  simp only [bad4, List.mem_cons, List.not_mem_nil, or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> (subst h0 h1 h2 h3; revert hp; decide)

/-! ## Soundness of `tripleClauses` -/

theorem holds_tripleClausesAt (M : Model) (a b c : Fin 56) : M.Holds (tripleClausesAt a b c) := by
  intro cl hcl
  unfold tripleClausesAt at hcl
  split at hcl
  · rename_i htri
    simp only [Bool.and_eq_true, decide_eq_true_eq] at htri
    obtain ⟨⟨hcab, hca⟩, hcbc⟩ := htri
    have hab : a ≠ b := ne_of_can hcab
    have hbc : b ≠ c := ne_of_can hcbc
    have hac : a ≠ c := hca.symm
    split at hcl
    · -- !can a c: only transitivity
      rw [List.mem_singleton.1 hcl]
      apply holds_of_owners3 (a := a) (b := b) (c := c) (by simp)
      intro X Y Z hX hY hZ hXa hYb hZc
      by_cases hXY : X < Y
      · by_cases hYZ : Y < Z
        · exact ⟨befLit a c, by simp, (agree_befLit M hac hX hZ hXa hZc).2 (lt_trans hXY hYZ)⟩
        · exact ⟨(befLit b c).neg, by simp, (agree_neg M _).2 (fun h => hYZ ((agree_befLit M hbc hY hZ hYb hZc).1 h))⟩
      · exact ⟨(befLit a b).neg, by simp, (agree_neg M _).2 (fun h => hXY ((agree_befLit M hab hX hY hXa hYb).1 h))⟩
    · -- can a c
      simp only [List.mem_append] at hcl
      rcases hcl with ((hcl | hcl) | hcl) | hcl
      · -- transitivity
        rw [List.mem_singleton.1 hcl]
        apply holds_of_owners3 (a := a) (b := b) (c := c) (by simp)
        intro X Y Z hX hY hZ hXa hYb hZc
        by_cases hXY : X < Y
        · by_cases hYZ : Y < Z
          · exact ⟨befLit a c, by simp, (agree_befLit M hac hX hZ hXa hZc).2 (lt_trans hXY hYZ)⟩
          · exact ⟨(befLit b c).neg, by simp, (agree_neg M _).2 (fun h => hYZ ((agree_befLit M hbc hY hZ hYb hZc).1 h))⟩
        · exact ⟨(befLit a b).neg, by simp, (agree_neg M _).2 (fun h => hXY ((agree_befLit M hab hX hY hXa hYb).1 h))⟩
      · -- cap growth (k ∈ [1, 2, 3])
        obtain ⟨k, hkmem, hk⟩ := List.mem_flatMap.1 hcl
        split at hk
        · simp at hk
        · rename_i hskip
          simp only [Bool.or_eq_true, decide_eq_true_eq, not_or] at hskip
          rw [List.mem_singleton.1 hk]
          apply holds_of_owners3 (a := a) (b := b) (c := c) (by simp)
          intro X Y Z hX hY hZ hXa hYb hZc
          by_cases hXY : X < Y
          · by_cases hYZ : Y < Z
            · by_cases hcup : M.cup X Y Z = true
              · refine ⟨oriLit a b c, by simp, (agree_oriLit M hab hbc hac hX hY hZ hXa hYb hZc).2 ?_⟩
                rw [ori3_lt M.cup hXY hYZ]; exact hcup
              · have hcap : M.cup X Y Z = false := by cases h : M.cup X Y Z <;> simp_all
                have hinc := (labels_increasing M.n M.cup X Y Z hXY hYZ hZ).1 hcap
                have bd1 := label_bounds57 M hXY hY
                have bd2 := label_bounds57 M hYZ hZ
                have bXY := can_of_owners M hXY hY hXa hYb
                have hk13 : k = 1 ∨ k = 2 ∨ k = 3 := by
                  simp only [List.mem_cons, List.not_mem_nil, or_false] at hkmem; exact hkmem
                by_cases hge : k ≤ (labels M.cup X Y).1
                · have hk3 : k < 3 := by omega
                  have hmod : (d4 (k + 1)).val = k + 1 := by unfold d4; exact Nat.mod_eq_of_lt (by omega)
                  refine ⟨capGeLit b c (d4 (k + 1)) true, by simp [hk3], ?_⟩
                  rw [agree_capGeLit M _ true hYZ hZ hYb hZc, hmod]; simp; omega
                · have hk2 : k ≥ 2 := by omega
                  have hmn : mn0 a b < k := by omega
                  have hmod : (d4 k).val = k := by unfold d4; exact Nat.mod_eq_of_lt (by omega)
                  refine ⟨capGeLit a b (d4 k) false, by simp [hk2, hmn], ?_⟩
                  rw [agree_capGeLit M _ false hXY hY hXa hYb, hmod]; simp; omega
            · exact ⟨(befLit b c).neg, by simp, (agree_neg M _).2 (fun h => hYZ ((agree_befLit M hbc hY hZ hYb hZc).1 h))⟩
          · exact ⟨(befLit a b).neg, by simp, (agree_neg M _).2 (fun h => hXY ((agree_befLit M hab hX hY hXa hYb).1 h))⟩
      · -- cup growth (k ∈ [1, 2, 3, 4, 5])
        obtain ⟨k, hkmem, hk⟩ := List.mem_flatMap.1 hcl
        split at hk
        · simp at hk
        · rename_i hskip
          rw [List.mem_singleton.1 hk]
          apply holds_of_owners3 (a := a) (b := b) (c := c) (by simp)
          intro X Y Z hX hY hZ hXa hYb hZc
          by_cases hXY : X < Y
          · by_cases hYZ : Y < Z
            · by_cases hcup : M.cup X Y Z = true
              · have hinc := (labels_increasing M.n M.cup X Y Z hXY hYZ hZ).2 hcup
                have bd1 := label_bounds57 M hXY hY
                have bd2 := label_bounds57 M hYZ hZ
                have bXY := can_of_owners M hXY hY hXa hYb
                have hk15 : 1 ≤ k ∧ k ≤ 5 := by
                  simp only [List.mem_cons, List.not_mem_nil, or_false] at hkmem
                  rcases hkmem with rfl | rfl | rfl | rfl | rfl <;> omega
                by_cases hge : k ≤ (labels M.cup X Y).2
                · have hk5 : k < 5 := by omega
                  have hmod : (d6 (k + 1)).val = k + 1 := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
                  refine ⟨cupGeLit b c (d6 (k + 1)) true, by simp [hk5], ?_⟩
                  rw [agree_cupGeLit M _ true hYZ hZ hYb hZc, hmod]; simp; omega
                · have hk2 : k ≥ 2 := by omega
                  have hmn : mn1 a b < k := by omega
                  have hmod : (d6 k).val = k := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
                  refine ⟨cupGeLit a b (d6 k) false, by simp [hk2, hmn], ?_⟩
                  rw [agree_cupGeLit M _ false hXY hY hXa hYb, hmod]; simp; omega
              · refine ⟨(oriLit a b c).neg, by simp, (agree_neg M _).2 ?_⟩
                rw [agree_oriLit M hab hbc hac hX hY hZ hXa hYb hZc, ori3_lt M.cup hXY hYZ]
                exact hcup
            · exact ⟨(befLit b c).neg, by simp, (agree_neg M _).2 (fun h => hYZ ((agree_befLit M hbc hY hZ hYb hZc).1 h))⟩
          · exact ⟨(befLit a b).neg, by simp, (agree_neg M _).2 (fun h => hXY ((agree_befLit M hab hX hY hXa hYb).1 h))⟩
      · -- chainCls
        split at hcl
        · simp at hcl
        · simp only [List.mem_append] at hcl
          rcases hcl with ((hcl | hcl) | hcl) | hcl
          · -- cBds (k ∈ [3, 4])
            obtain ⟨k, hkmem, hk⟩ := List.mem_flatMap.1 hcl
            have hk34 : k = 3 ∨ k = 4 := by
              simp only [List.mem_cons, List.not_mem_nil, or_false] at hkmem; exact hkmem
            have hd5 : (d5 k).val = k := by unfold d5; rcases hk34 with rfl | rfl <;> decide
            split at hk
            · rcases List.mem_append.1 hk with hlo | hhi
              · split at hlo
                · rw [List.mem_singleton.1 hlo]
                  apply holds_of_owners3 (a := a) (b := b) (c := c) (by simp)
                  intro X Y Z hX hY hZ hXa hYb hZc
                  by_cases hch : M.ExactChain false k a b c
                  · obtain ⟨p, u, v, hv, hp, hu, hvc, hpath⟩ := hch
                    have eu := idxOf_injective M (lt_trans hpath.last_lt hv) hY (hu.trans hYb.symm)
                    have ev := idxOf_injective M hv hZ (hvc.trans hZc.symm)
                    subst eu ev
                    have hlab : (labels M.cup u v).1 = k - 1 := by
                      simpa [labelCoord] using hpath.last_label
                    have hmod : (d4 (k - 1)).val = k - 1 := by unfold d4; rcases hk34 with rfl | rfl <;> decide
                    refine ⟨capGeLit b c (d4 (k - 1)) true, by simp, ?_⟩
                    rw [agree_capGeLit M _ true hpath.last_lt hv hYb hZc, hmod]; simp; omega
                  · refine ⟨(false, .chC (d5 k) a b c), by simp, ?_⟩
                    simp only [Model.Agree, Model.meaning, hd5, decide_eq_false_iff_not]; exact hch
                · simp at hlo
              · split at hhi
                · rename_i hcond
                  rw [List.mem_singleton.1 hhi]
                  apply holds_of_owners3 (a := a) (b := b) (c := c) (by simp)
                  intro X Y Z hX hY hZ hXa hYb hZc
                  by_cases hch : M.ExactChain false k a b c
                  · obtain ⟨p, u, v, hv, hp, hu, hvc, hpath⟩ := hch
                    have eu := idxOf_injective M (lt_trans hpath.last_lt hv) hY (hu.trans hYb.symm)
                    have ev := idxOf_injective M hv hZ (hvc.trans hZc.symm)
                    subst eu ev
                    have hlab : (labels M.cup u v).1 = k - 1 := by
                      simpa [labelCoord] using hpath.last_label
                    have hk3 : k = 3 := by
                      simp only [Bool.and_eq_true, decide_eq_true_eq] at hcond; omega
                    have hmod : (d4 k).val = k := by unfold d4; subst hk3; decide
                    refine ⟨capGeLit b c (d4 k) false, by simp, ?_⟩
                    rw [agree_capGeLit M _ false hpath.last_lt hv hYb hZc, hmod]; simp; omega
                  · refine ⟨(false, .chC (d5 k) a b c), by simp, ?_⟩
                    simp only [Model.Agree, Model.meaning, hd5, decide_eq_false_iff_not]; exact hch
                · simp at hhi
            · simp at hk
          · -- uBds (k ∈ [3, 4, 5, 6])
            obtain ⟨k, hkmem, hk⟩ := List.mem_flatMap.1 hcl
            have hk36 : 3 ≤ k ∧ k ≤ 6 := by
              simp only [List.mem_cons, List.not_mem_nil, or_false] at hkmem
              rcases hkmem with rfl | rfl | rfl | rfl <;> omega
            have hd7 : (d7 k).val = k := by unfold d7; exact Nat.mod_eq_of_lt (by omega)
            split at hk
            · rcases List.mem_append.1 hk with hlo | hhi
              · split at hlo
                · rw [List.mem_singleton.1 hlo]
                  apply holds_of_owners3 (a := a) (b := b) (c := c) (by simp)
                  intro X Y Z hX hY hZ hXa hYb hZc
                  by_cases hch : M.ExactChain true k a b c
                  · obtain ⟨p, u, v, hv, hp, hu, hvc, hpath⟩ := hch
                    have eu := idxOf_injective M (lt_trans hpath.last_lt hv) hY (hu.trans hYb.symm)
                    have ev := idxOf_injective M hv hZ (hvc.trans hZc.symm)
                    subst eu ev
                    have hlab : (labels M.cup u v).2 = k - 1 := by
                      simpa [labelCoord] using hpath.last_label
                    have hmod : (d6 (k - 1)).val = k - 1 := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
                    refine ⟨cupGeLit b c (d6 (k - 1)) true, by simp, ?_⟩
                    rw [agree_cupGeLit M _ true hpath.last_lt hv hYb hZc, hmod]; simp; omega
                  · refine ⟨(false, .chU (d7 k) a b c), by simp, ?_⟩
                    simp only [Model.Agree, Model.meaning, hd7, decide_eq_false_iff_not]; exact hch
                · simp at hlo
              · split at hhi
                · rename_i hcond
                  rw [List.mem_singleton.1 hhi]
                  apply holds_of_owners3 (a := a) (b := b) (c := c) (by simp)
                  intro X Y Z hX hY hZ hXa hYb hZc
                  by_cases hch : M.ExactChain true k a b c
                  · obtain ⟨p, u, v, hv, hp, hu, hvc, hpath⟩ := hch
                    have eu := idxOf_injective M (lt_trans hpath.last_lt hv) hY (hu.trans hYb.symm)
                    have ev := idxOf_injective M hv hZ (hvc.trans hZc.symm)
                    subst eu ev
                    have hlab : (labels M.cup u v).2 = k - 1 := by
                      simpa [labelCoord] using hpath.last_label
                    have hk5 : k ≤ 5 := by
                      simp only [Bool.and_eq_true, decide_eq_true_eq] at hcond; exact hcond.1
                    have hmod : (d6 k).val = k := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
                    refine ⟨cupGeLit b c (d6 k) false, by simp, ?_⟩
                    rw [agree_cupGeLit M _ false hpath.last_lt hv hYb hZc, hmod]; simp; omega
                  · refine ⟨(false, .chU (d7 k) a b c), by simp, ?_⟩
                    simp only [Model.Agree, Model.meaning, hd7, decide_eq_false_iff_not]; exact hch
                · simp at hhi
            · simp at hk
          · -- c3 base case
            split at hcl
            · rw [List.mem_singleton.1 hcl]
              apply holds_of_owners3 (a := a) (b := b) (c := c) (by simp)
              intro X Y Z hX hY hZ hXa hYb hZc
              by_cases hXY : X < Y
              · by_cases hYZ : Y < Z
                · by_cases hcup : M.cup X Y Z = true
                  · refine ⟨oriLit a b c, by simp, (agree_oriLit M hab hbc hac hX hY hZ hXa hYb hZc).2 ?_⟩
                    rw [ori3_lt M.cup hXY hYZ]; exact hcup
                  · have hcap : M.cup X Y Z = false := by cases h : M.cup X Y Z <;> simp_all
                    have bd1 := label_bounds57 M hXY hY
                    have bXY := can_of_owners M hXY hY hXa hYb
                    have bYZ := can_of_owners M hYZ hZ hYb hZc
                    by_cases h1 : 2 ≤ (labels M.cup X Y).1
                    · have hmx : mx0 a b ≥ 2 := by omega
                      exact ⟨capGeLit a b ⟨2, by decide⟩ true, by simp [hmx],
                        (agree_capGeLit M _ true hXY hY hXa hYb).2 h1⟩
                    · by_cases h2 : 3 ≤ (labels M.cup Y Z).1
                      · have hmx : mx0 b c ≥ 3 := by omega
                        exact ⟨capGeLit b c ⟨3, by decide⟩ true, by simp [hmx],
                          (agree_capGeLit M _ true hYZ hZ hYb hZc).2 h2⟩
                      · have hinc := (labels_increasing M.n M.cup X Y Z hXY hYZ hZ).1 hcap
                        have hl1 : labelCoord M.cup false X Y = 1 := by simp [labelCoord]; omega
                        have hl2 : labelCoord M.cup false Y Z = 2 := by simp [labelCoord]; omega
                        refine ⟨(true, .chC ⟨3, by decide⟩ a b c), by simp, ?_⟩
                        simp only [Model.Agree, Model.meaning, decide_eq_true_eq]
                        exact ⟨X, Y, Z, hZ, hXa, hYb, hZc, ExactSEPath.base hXY hYZ hcap hl1 hl2⟩
                · exact ⟨(befLit b c).neg, by simp, (agree_neg M _).2 (fun h => hYZ ((agree_befLit M hbc hY hZ hYb hZc).1 h))⟩
              · exact ⟨(befLit a b).neg, by simp, (agree_neg M _).2 (fun h => hXY ((agree_befLit M hab hX hY hXa hYb).1 h))⟩
            · simp at hcl
          · -- u3 base case
            split at hcl
            · rw [List.mem_singleton.1 hcl]
              apply holds_of_owners3 (a := a) (b := b) (c := c) (by simp)
              intro X Y Z hX hY hZ hXa hYb hZc
              by_cases hXY : X < Y
              · by_cases hYZ : Y < Z
                · by_cases hcup : M.cup X Y Z = true
                  · have bd1 := label_bounds57 M hXY hY
                    have bXY := can_of_owners M hXY hY hXa hYb
                    have bYZ := can_of_owners M hYZ hZ hYb hZc
                    by_cases h1 : 2 ≤ (labels M.cup X Y).2
                    · have hmx : mx1 a b ≥ 2 := by omega
                      exact ⟨cupGeLit a b ⟨2, by decide⟩ true, by simp [hmx],
                        (agree_cupGeLit M _ true hXY hY hXa hYb).2 h1⟩
                    · by_cases h2 : 3 ≤ (labels M.cup Y Z).2
                      · have hmx : mx1 b c ≥ 3 := by omega
                        exact ⟨cupGeLit b c ⟨3, by decide⟩ true, by simp [hmx],
                          (agree_cupGeLit M _ true hYZ hZ hYb hZc).2 h2⟩
                      · have hinc := (labels_increasing M.n M.cup X Y Z hXY hYZ hZ).2 hcup
                        have hl1 : labelCoord M.cup true X Y = 1 := by simp [labelCoord]; omega
                        have hl2 : labelCoord M.cup true Y Z = 2 := by simp [labelCoord]; omega
                        refine ⟨(true, .chU ⟨3, by decide⟩ a b c), by simp, ?_⟩
                        simp only [Model.Agree, Model.meaning, decide_eq_true_eq]
                        exact ⟨X, Y, Z, hZ, hXa, hYb, hZc, ExactSEPath.base hXY hYZ hcup hl1 hl2⟩
                  · refine ⟨(oriLit a b c).neg, by simp, (agree_neg M _).2 ?_⟩
                    rw [agree_oriLit M hab hbc hac hX hY hZ hXa hYb hZc, ori3_lt M.cup hXY hYZ]
                    exact hcup
                · exact ⟨(befLit b c).neg, by simp, (agree_neg M _).2 (fun h => hYZ ((agree_befLit M hbc hY hZ hYb hZc).1 h))⟩
              · exact ⟨(befLit a b).neg, by simp, (agree_neg M _).2 (fun h => hXY ((agree_befLit M hab hX hY hXa hYb).1 h))⟩
            · simp at hcl
  · simp at hcl

theorem holds_tripleClauses (M : Model) : M.Holds tripleClauses := by
  intro cl hcl
  obtain ⟨a, -, ha⟩ := List.mem_flatMap.1 hcl
  obtain ⟨b, -, hb⟩ := List.mem_flatMap.1 ha
  obtain ⟨c, -, hc⟩ := List.mem_flatMap.1 hb
  exact holds_tripleClausesAt M a b c cl hc

/-! ## Soundness of `endpointClauses` -/

theorem holds_endpointClauses (M : Model) : M.Holds endpointClauses := by
  intro cl hcl
  rcases List.mem_append.1 hcl with hlink | hexcl
  · obtain ⟨p, -, hp⟩ := List.mem_flatMap.1 hlink
    obtain ⟨u, -, hu⟩ := List.mem_flatMap.1 hp
    obtain ⟨q, -, hq⟩ := List.mem_flatMap.1 hu
    unfold endpointLinkAt at hq
    split at hq
    · rcases List.mem_append.1 hq with hc | hu'
      · split at hc
        · rw [List.mem_singleton.1 hc]
          by_cases hch : M.ExactChain false 4 p u q
          · obtain ⟨x, y, z, hz, hx, -, hzq, hpath⟩ := hch
            refine ⟨(true, .ce p q), by simp, ?_⟩
            simp only [Model.Agree, Model.meaning, decide_eq_true_eq]
            exact ⟨x, y, z, hz, hx, hzq, hpath⟩
          · refine ⟨(false, .chC ⟨4, by decide⟩ p u q), by simp, ?_⟩
            simp only [Model.Agree, Model.meaning, decide_eq_false_iff_not]; exact hch
        · simp at hc
      · split at hu'
        · rw [List.mem_singleton.1 hu']
          by_cases hch : M.ExactChain true 6 p u q
          · obtain ⟨x, y, z, hz, hx, -, hzq, hpath⟩ := hch
            refine ⟨(true, .ue p q), by simp, ?_⟩
            simp only [Model.Agree, Model.meaning, decide_eq_true_eq]
            exact ⟨x, y, z, hz, hx, hzq, hpath⟩
          · refine ⟨(false, .chU ⟨6, by decide⟩ p u q), by simp, ?_⟩
            simp only [Model.Agree, Model.meaning, decide_eq_false_iff_not]; exact hch
        · simp at hu'
    · simp at hq
  · obtain ⟨p, -, hp⟩ := List.mem_flatMap.1 hexcl
    obtain ⟨q, -, hq⟩ := List.mem_flatMap.1 hp
    split at hq
    · rw [List.mem_singleton.1 hq]
      by_cases hce : M.ExactEnd false 4 p q
      · by_cases hue : M.ExactEnd true 6 p q
        · exfalso
          obtain ⟨x1, u1, y1, hy1, hx1, hy1q, hpath1⟩ := hce
          obtain ⟨x2, u2, y2, hy2, hx2, hy2q, hpath2⟩ := hue
          have hse1 := hpath1.toSEPath
          have hse2 := hpath2.toSEPath
          have hx1_lt : x1 < M.n := lt_trans hse1.start_lt_end hy1
          have hx2_lt : x2 < M.n := lt_trans hse2.start_lt_end hy2
          have ex := idxOf_injective M hx1_lt hx2_lt (hx1.trans hx2.symm)
          have ey := idxOf_injective M hy1 hy2 (hy1q.trans hy2q.symm)
          subst ex ey
          exact M.noCapCup46 x1 u1 u2 y1 hy1 hse1 hse2
        · refine ⟨(false, .ue p q), by simp, ?_⟩
          simp only [Model.Agree, Model.meaning, decide_eq_false_iff_not]; exact hue
      · refine ⟨(false, .ce p q), by simp, ?_⟩
        simp only [Model.Agree, Model.meaning, decide_eq_false_iff_not]; exact hce
    · simp at hq

/-! ## Soundness of `allSigClauses` and `allChStepClauses` -/

theorem holds_sigClausesAt (M : Model) (a b c d : Fin 56) : M.Holds (sigClausesAt a b c d) := by
  intro cl hcl
  unfold sigClausesAt at hcl
  split at hcl
  · rename_i hdist
    simp only [distinct4, decide_eq_true_eq] at hdist
    obtain ⟨hab, hac, had, hbc, hbd, hcd⟩ := hdist
    obtain ⟨pat, hpat, rfl⟩ := List.mem_map.1 hcl
    apply holds_of_owners4 (a := a) (b := b) (c := c) (d := d) (by simp)
    intro X Y Z W hX hY hZ hW hXa hYb hZc hWd
    by_cases hXY : X < Y
    · by_cases hYZ : Y < Z
      · by_cases hZW : Z < W
        · have t0 := agree_oriLit M hab hbc hac hX hY hZ hXa hYb hZc
          have t1 := agree_oriLit M hab hbd had hX hY hW hXa hYb hWd
          have t2 := agree_oriLit M hac hcd had hX hZ hW hXa hZc hWd
          have t3 := agree_oriLit M hbc hcd hbd hY hZ hW hYb hZc hWd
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
                exact ⟨_, by simp, (agree_flipIf M _ _ _ t3).2 e3⟩
              · exact ⟨_, by simp, (agree_flipIf M _ _ _ t2).2 e2⟩
            · exact ⟨_, by simp, (agree_flipIf M _ _ _ t1).2 e1⟩
          · exact ⟨_, by simp, (agree_flipIf M _ _ _ t0).2 e0⟩
        · exact ⟨(befLit c d).neg, by simp, (agree_neg M _).2 (fun h => hZW ((agree_befLit M hcd hZ hW hZc hWd).1 h))⟩
      · exact ⟨(befLit b c).neg, by simp, (agree_neg M _).2 (fun h => hYZ ((agree_befLit M hbc hY hZ hYb hZc).1 h))⟩
    · exact ⟨(befLit a b).neg, by simp, (agree_neg M _).2 (fun h => hXY ((agree_befLit M hab hX hY hXa hYb).1 h))⟩
  · simp at hcl

theorem holds_allSigClauses (M : Model) : M.Holds allSigClauses := by
  intro cl hcl
  obtain ⟨a, -, ha⟩ := List.mem_flatMap.1 hcl
  obtain ⟨b, -, hb⟩ := List.mem_flatMap.1 ha
  obtain ⟨c, -, hc⟩ := List.mem_flatMap.1 hb
  obtain ⟨d, -, hd⟩ := List.mem_flatMap.1 hc
  exact holds_sigClausesAt M a b c d cl hd

theorem holds_chStepClauseAt (M : Model) (kind : Bool) (k : ℕ) (a b c d : Fin 56) :
    M.Holds (chStepClauseAt kind k a b c d) := by
  intro cl hcl
  unfold chStepClauseAt at hcl
  split at hcl
  · simp at hcl
  · rename_i hdist
    have hdist' : distinct4 a b c d = true := by cases h : distinct4 a b c d <;> simp_all
    simp only [distinct4, decide_eq_true_eq] at hdist'
    obtain ⟨hab, hac, had, hbc, hbd, hcd⟩ := hdist'
    cases kind
    · -- cap step k = 3 → 4
      simp only [Bool.not_false, ↓reduceIte] at hcl
      split at hcl
      · rw [List.mem_singleton.1 hcl]
        apply holds_of_owners4 (a := a) (b := b) (c := c) (d := d) (by simp)
        intro X Y Z W hX hY hZ hW hXa hYb hZc hWd
        by_cases hch : M.ExactChain false 3 a b c
        · obtain ⟨p, u, v, hv, hp, hu, hvc, hpath⟩ := hch
          have eu := idxOf_injective M (lt_trans hpath.last_lt hv) hY (hu.trans hYb.symm)
          have ev := idxOf_injective M hv hZ (hvc.trans hZc.symm)
          subst eu ev
          by_cases hZW : v < W
          · by_cases hcup : M.cup u v W = true
            · refine ⟨oriLit b c d, by simp, (agree_oriLit M hbc hcd hbd hY hZ hW hYb hZc hWd).2 ?_⟩
              rw [ori3_lt M.cup hpath.last_lt hZW]; exact hcup
            · have hcap : M.cup u v W = false := by cases h : M.cup u v W <;> simp_all
              have hinc := (labels_increasing M.n M.cup u v W hpath.last_lt hZW hW).1 hcap
              have hlab2 : (labels M.cup u v).1 = 2 := by simpa [labelCoord] using hpath.last_label
              have bdW := label_bounds57 M hZW hW
              have hlab3 : labelCoord M.cup false v W = 3 := by simp [labelCoord]; omega
              refine ⟨(true, .chC ⟨4, by decide⟩ a c d), by simp, ?_⟩
              simp only [Model.Agree, Model.meaning, decide_eq_true_eq]
              exact ⟨p, v, W, hW, hp, hvc, hWd, ExactSEPath.step hpath hZW hcap hlab3⟩
          · exact ⟨(befLit c d).neg, by simp, (agree_neg M _).2 (fun h => hZW ((agree_befLit M hcd hZ hW hZc hWd).1 h))⟩
        · refine ⟨(false, .chC ⟨3, by decide⟩ a b c), by simp, ?_⟩
          simp only [Model.Agree, Model.meaning, decide_eq_false_iff_not]; exact hch
      · simp at hcl
    · -- cup step k ∈ {3, 4, 5} → k + 1
      simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hcl
      split at hcl
      · rename_i hk35
        split at hcl
        · rw [List.mem_singleton.1 hcl]
          apply holds_of_owners4 (a := a) (b := b) (c := c) (d := d) (by simp)
          intro X Y Z W hX hY hZ hW hXa hYb hZc hWd
          by_cases hch : M.ExactChain true k a b c
          · obtain ⟨p, u, v, hv, hp, hu, hvc, hpath⟩ := hch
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
                  have hmx : mx1 c d ≥ k + 1 := by omega
                  have hmod : (d6 (k + 1)).val = k + 1 := by unfold d6; exact Nat.mod_eq_of_lt (by omega)
                  refine ⟨cupGeLit c d (d6 (k + 1)) true, by simp [hk1, hmx], ?_⟩
                  rw [agree_cupGeLit M _ true hZW hW hZc hWd, hmod]; simp; omega
                · have hlab_k : labelCoord M.cup true v W = k := by simp [labelCoord]; omega
                  refine ⟨(true, .chU ⟨k + 1, by omega⟩ a c d), by simp, ?_⟩
                  simp only [Model.Agree, Model.meaning, decide_eq_true_eq]
                  exact ⟨p, v, W, hW, hp, hvc, hWd, ExactSEPath.step hpath hZW hcup hlab_k⟩
              · refine ⟨(oriLit b c d).neg, by simp, (agree_neg M _).2 ?_⟩
                rw [agree_oriLit M hbc hcd hbd hY hZ hW hYb hZc hWd, ori3_lt M.cup hpath.last_lt hZW]
                exact hcup
            · exact ⟨(befLit c d).neg, by simp, (agree_neg M _).2 (fun h => hZW ((agree_befLit M hcd hZ hW hZc hWd).1 h))⟩
          · refine ⟨(false, .chU ⟨k, by omega⟩ a b c), by simp, ?_⟩
            simp only [Model.Agree, Model.meaning, decide_eq_false_iff_not]; exact hch
        · simp at hcl
      · simp at hcl

theorem holds_allChStepClauses (M : Model) : M.Holds allChStepClauses := by
  intro cl hcl
  obtain ⟨kind, -, h1⟩ := List.mem_flatMap.1 hcl
  obtain ⟨k, -, h2⟩ := List.mem_flatMap.1 h1
  obtain ⟨a, -, h3⟩ := List.mem_flatMap.1 h2
  obtain ⟨b, -, h4⟩ := List.mem_flatMap.1 h3
  obtain ⟨c, -, h5⟩ := List.mem_flatMap.1 h4
  obtain ⟨d, -, h6⟩ := List.mem_flatMap.1 h5
  exact holds_chStepClauseAt M kind k a b c d cl h6

end N857Geo
