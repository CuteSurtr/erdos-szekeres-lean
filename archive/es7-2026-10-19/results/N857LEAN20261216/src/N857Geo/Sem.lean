import N857Geo.Owners

/-!
# N857Geo.Sem: literal-agreement lemmas for `Model.meaning` and `Model.subMeaning`
-/

namespace N857Geo
open ErdosSzekeres ErdosSzekeres.Omission.ActualRanks N857Enc

theorem agree_neg (M : Model) (l : SLit) : M.Agree l.neg ↔ ¬ M.Agree l := by
  unfold Model.Agree SLit.neg
  cases M.meaning l.2 <;> cases l.1 <;> simp

theorem agree_flipIf (M : Model) (bit : Bool) (l : SLit) (v : Bool) (hl : M.Agree l ↔ v = true) :
    M.Agree (flipIf bit l) ↔ v ≠ bit := by
  unfold flipIf
  cases bit
  · simp only [Bool.false_eq_true, if_false, ne_eq]
    rw [hl]; cases v <;> simp
  · simp only [if_true, ne_eq]
    rw [agree_neg, hl]

theorem agree_sel (M : Model) (s : Fin 56) (pol : Bool) :
    M.Agree (selLit s pol) ↔ (if pol then M.occ s else ¬ M.occ s) := by
  unfold Model.Agree selLit Model.meaning
  cases pol <;> simp

theorem agree_sel_false (M : Model) (s : Fin 56) : M.Agree (selLit s false) ↔ ¬ M.occ s := by
  simpa using agree_sel M s false

theorem agree_sel_true (M : Model) (s : Fin 56) : M.Agree (selLit s true) ↔ M.occ s := by
  simpa using agree_sel M s true

theorem ori3_swap12 (cup : ℕ → ℕ → ℕ → Bool) {u v w : ℕ} (huv : u ≠ v) (hvw : v ≠ w) (huw : u ≠ w) :
    ori3 cup v u w = !ori3 cup u v w := by
  unfold ori3
  by_cases h1 : u < v <;> by_cases h2 : v < w <;> by_cases h3 : u < w
  · simp [h1, h2, (show ¬ v < u by omega)]
  · omega
  · simp [h1, h2, h3, (show ¬ v < u by omega)]
  · simp [h1, h2, h3, (show ¬ v < u by omega)]
  · simp [h1, h3, (show v < u by omega)]
  · simp [h1, h2, h3, (show v < u by omega)]
  · omega
  · simp [h1, h2, h3, (show v < u by omega)]

theorem ori3_swap23 (cup : ℕ → ℕ → ℕ → Bool) {u v w : ℕ} (_huv : u ≠ v) (hvw : v ≠ w) (_huw : u ≠ w) :
    ori3 cup u w v = !ori3 cup u v w := by
  unfold ori3
  by_cases h1 : u < v <;> by_cases h2 : v < w <;> by_cases h3 : u < w
  · simp [h1, h2, h3, (show ¬ w < v by omega)]
  · omega
  · simp [h1, h2, h3, (show w < v by omega)]
  · simp [h1, h2, h3]
  · simp [h1, h3, (show ¬ w < v by omega)]
  · simp [h1, h2, h3, (show ¬ w < v by omega)]
  · omega
  · simp [h1, h2, h3, (show w < v by omega)]

theorem agree_befLit (M : Model) {i j : Fin 56} (hij : i ≠ j) {u v : ℕ}
    (hu : u < M.n) (hv : v < M.n) (hi : idxOf M.cup u = i.val) (hj : idxOf M.cup v = j.val) :
    M.Agree (befLit i j) ↔ u < v := by
  have huv_ne : u ≠ v := fun h => hij (Fin.ext (by rw [← hi, ← hj, h]))
  unfold Model.Agree befLit
  by_cases hlt : i.val < j.val
  · rw [if_pos hlt]
    simp only [Model.meaning, decide_eq_true_eq]
    constructor
    · rintro ⟨x, y, hxy, hy, hx, hy'⟩
      have ex := idxOf_injective M (lt_trans hxy hy) hu (hx.trans hi.symm)
      have ey := idxOf_injective M hy hv (hy'.trans hj.symm)
      omega
    · intro huv; exact ⟨u, v, huv, hv, hi, hj⟩
  · rw [if_neg hlt]
    simp only [Model.meaning, decide_eq_false_iff_not]
    constructor
    · intro hnot
      by_contra hle
      have hvu : v < u := by omega
      exact hnot ⟨v, u, hvu, hu, hj, hi⟩
    · rintro huv ⟨x, y, hxy, hy, hx, hy'⟩
      have ex := idxOf_injective M (lt_trans hxy hy) hv (hx.trans hj.symm)
      have ey := idxOf_injective M hy hu (hy'.trans hi.symm)
      omega

theorem agree_capGeLit (M : Model) {i j : Fin 56} (k : Fin 4) (pol : Bool) {u v : ℕ}
    (huv : u < v) (hv : v < M.n) (hi : idxOf M.cup u = i.val) (hj : idxOf M.cup v = j.val) :
    M.Agree (capGeLit i j k pol) ↔ (if pol then k.val ≤ (labels M.cup u v).1 else ¬ k.val ≤ (labels M.cup u v).1) := by
  have hiff : M.LabGe false (if i.val < j.val then i else j) (if i.val < j.val then j else i) k.val ↔
      k.val ≤ (labels M.cup u v).1 := by
    constructor
    · rintro ⟨x, y, hxy, hy, hord, hk⟩
      have hord' : (idxOf M.cup x = i.val ∧ idxOf M.cup y = j.val) ∨
          (idxOf M.cup x = j.val ∧ idxOf M.cup y = i.val) := by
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
  unfold Model.Agree capGeLit
  by_cases hlt : i.val < j.val
  · simp only [hlt, if_true, Model.meaning] at hiff ⊢
    cases pol <;> simp [hiff]
  · simp only [hlt, if_false, Model.meaning] at hiff ⊢
    cases pol <;> simp [hiff]

theorem agree_cupGeLit (M : Model) {i j : Fin 56} (k : Fin 6) (pol : Bool) {u v : ℕ}
    (huv : u < v) (hv : v < M.n) (hi : idxOf M.cup u = i.val) (hj : idxOf M.cup v = j.val) :
    M.Agree (cupGeLit i j k pol) ↔ (if pol then k.val ≤ (labels M.cup u v).2 else ¬ k.val ≤ (labels M.cup u v).2) := by
  have hiff : M.LabGe true (if i.val < j.val then i else j) (if i.val < j.val then j else i) k.val ↔
      k.val ≤ (labels M.cup u v).2 := by
    constructor
    · rintro ⟨x, y, hxy, hy, hord, hk⟩
      have hord' : (idxOf M.cup x = i.val ∧ idxOf M.cup y = j.val) ∨
          (idxOf M.cup x = j.val ∧ idxOf M.cup y = i.val) := by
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
  unfold Model.Agree cupGeLit
  by_cases hlt : i.val < j.val
  · simp only [hlt, if_true, Model.meaning] at hiff ⊢
    cases pol <;> simp [hiff]
  · simp only [hlt, if_false, Model.meaning] at hiff ⊢
    cases pol <;> simp [hiff]

theorem ori_iff (M : Model) {a b c : Fin 56} {u v w : ℕ}
    (hu : u < M.n) (hv : v < M.n) (hw : w < M.n)
    (ha : idxOf M.cup u = a.val) (hb : idxOf M.cup v = b.val) (hc : idxOf M.cup w = c.val) :
    M.Ori a b c ↔ ori3 M.cup u v w = true := by
  constructor
  · rintro ⟨x, y, z, hx, hy, hz, hxa, hyb, hzc, ho⟩
    have ex := idxOf_injective M hx hu (hxa.trans ha.symm)
    have ey := idxOf_injective M hy hv (hyb.trans hb.symm)
    have ez := idxOf_injective M hz hw (hzc.trans hc.symm)
    subst ex ey ez; exact ho
  · intro ho; exact ⟨u, v, w, hu, hv, hw, ha, hb, hc, ho⟩

theorem agree_oriLit (M : Model) {a b c : Fin 56} (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c)
    {u v w : ℕ} (hu : u < M.n) (hv : v < M.n) (hw : w < M.n)
    (ha : idxOf M.cup u = a.val) (hb : idxOf M.cup v = b.val) (hc : idxOf M.cup w = c.val) :
    M.Agree (oriLit a b c) ↔ ori3 M.cup u v w = true := by
  have huv : u ≠ v := fun h => hab (Fin.ext (by rw [← ha, ← hb, h]))
  have hvw : v ≠ w := fun h => hbc (Fin.ext (by rw [← hb, ← hc, h]))
  have huw : u ≠ w := fun h => hac (Fin.ext (by rw [← ha, ← hc, h]))
  unfold Model.Agree oriLit
  split_ifs with h1 h2 h3 h4 h5
  · simp only [Model.meaning, decide_eq_true_eq]
    exact ori_iff M hu hv hw ha hb hc
  · simp only [Model.meaning, decide_eq_false_iff_not]
    rw [ori_iff M hu hw hv ha hc hb, ori3_swap23 M.cup huv hvw huw]
    cases ori3 M.cup u v w <;> simp
  · simp only [Model.meaning, decide_eq_true_eq]
    rw [ori_iff M hw hu hv hc ha hb, ori3_swap12 M.cup huw hvw.symm huv,
      ori3_swap23 M.cup huv hvw huw]
    cases ori3 M.cup u v w <;> simp
  · simp only [Model.meaning, decide_eq_false_iff_not]
    rw [ori_iff M hv hu hw hb ha hc, ori3_swap12 M.cup huv hvw huw]
    cases ori3 M.cup u v w <;> simp
  · simp only [Model.meaning, decide_eq_true_eq]
    rw [ori_iff M hv hw hu hb hc ha, ori3_swap23 M.cup huv.symm huw hvw,
      ori3_swap12 M.cup huv hvw huw]
    cases ori3 M.cup u v w <;> simp
  · simp only [Model.meaning, decide_eq_false_iff_not]
    rw [ori_iff M hw hv hu hc hb ha, ori3_swap12 M.cup hvw huw.symm huv.symm,
      ori3_swap23 M.cup huv.symm huw hvw, ori3_swap12 M.cup huv hvw huw]
    cases ori3 M.cup u v w <;> simp

/-- Helper: reduce a clause guarded by `¬sel[u], ¬sel[v]` to the case of concrete owners `X, Y`. -/
theorem holds_of_owners2 {M : Model} {u v : Fin 56} {cl : List SLit}
    (hg : selLit u false ∈ cl ∧ selLit v false ∈ cl)
    (h : ∀ X Y, X < M.n → Y < M.n → idxOf M.cup X = u.val → idxOf M.cup Y = v.val →
      ∃ l ∈ cl, M.Agree l) : ∃ l ∈ cl, M.Agree l := by
  by_cases hu : M.occ u
  · by_cases hv : M.occ v
    · obtain ⟨X, hX, hXu⟩ := hu; obtain ⟨Y, hY, hYv⟩ := hv
      exact h X Y hX hY hXu hYv
    · exact ⟨selLit v false, hg.2, (agree_sel_false M v).2 hv⟩
  · exact ⟨selLit u false, hg.1, (agree_sel_false M u).2 hu⟩

theorem holds_of_owners3 {M : Model} {a b c : Fin 56} {cl : List SLit}
    (hg : selLit a false ∈ cl ∧ selLit b false ∈ cl ∧ selLit c false ∈ cl)
    (h : ∀ X Y Z, X < M.n → Y < M.n → Z < M.n →
      idxOf M.cup X = a.val → idxOf M.cup Y = b.val → idxOf M.cup Z = c.val →
      ∃ l ∈ cl, M.Agree l) : ∃ l ∈ cl, M.Agree l := by
  by_cases ha : M.occ a
  · by_cases hb : M.occ b
    · by_cases hc : M.occ c
      · obtain ⟨X, hX, hXa⟩ := ha; obtain ⟨Y, hY, hYb⟩ := hb; obtain ⟨Z, hZ, hZc⟩ := hc
        exact h X Y Z hX hY hZ hXa hYb hZc
      · exact ⟨selLit c false, hg.2.2, (agree_sel_false M c).2 hc⟩
    · exact ⟨selLit b false, hg.2.1, (agree_sel_false M b).2 hb⟩
  · exact ⟨selLit a false, hg.1, (agree_sel_false M a).2 ha⟩

theorem holds_of_owners4 {M : Model} {a b c d : Fin 56} {cl : List SLit}
    (hg : selLit a false ∈ cl ∧ selLit b false ∈ cl ∧ selLit c false ∈ cl ∧ selLit d false ∈ cl)
    (h : ∀ X Y Z W, X < M.n → Y < M.n → Z < M.n → W < M.n →
      idxOf M.cup X = a.val → idxOf M.cup Y = b.val → idxOf M.cup Z = c.val → idxOf M.cup W = d.val →
      ∃ l ∈ cl, M.Agree l) : ∃ l ∈ cl, M.Agree l := by
  by_cases ha : M.occ a
  · by_cases hb : M.occ b
    · by_cases hc : M.occ c
      · by_cases hd : M.occ d
        · obtain ⟨X, hX, hXa⟩ := ha; obtain ⟨Y, hY, hYb⟩ := hb
          obtain ⟨Z, hZ, hZc⟩ := hc; obtain ⟨W, hW, hWd⟩ := hd
          exact h X Y Z W hX hY hZ hW hXa hYb hZc hWd
        · exact ⟨selLit d false, hg.2.2.2, (agree_sel_false M d).2 hd⟩
      · exact ⟨selLit c false, hg.2.2.1, (agree_sel_false M c).2 hc⟩
    · exact ⟨selLit b false, hg.2.1, (agree_sel_false M b).2 hb⟩
  · exact ⟨selLit a false, hg.1, (agree_sel_false M a).2 ha⟩

end N857Geo
