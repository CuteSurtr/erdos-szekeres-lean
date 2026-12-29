import N66L16.Sem

/-!
# N66L16.Assembly: `N66Bound 53` from the leaf verdicts, the row verdicts and `Gaps16` (no `sorry` in this file)

Order of the choices: first the reversal (mirror inequality), then the colour exchange (lex condition), then the leaf.
-/

namespace N66L16
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks N66E15 N66G15

/-- A list of November that holds, holds after the lift. -/
theorem holds16_lift {M : Model} {F : List (List SLit)} (h : M.Holds F) : Holds16 M (F.map lift) := by
  intro cl hcl
  obtain ⟨s, hs, rfl⟩ := List.mem_map.1 hcl
  obtain ⟨l, hl, hm⟩ := h s hs
  exact ⟨(l.1, .old l.2), List.mem_map_of_mem hl, hm⟩

theorem holds16_append {M : Model} {F G : List (List Lit)} (hF : Holds16 M F) (hG : Holds16 M G) :
    Holds16 M (F ++ G) := fun cl h => (List.mem_append.1 h).elim (hF cl) (hG cl)

/-- The tail holds: every clause was checked by the kernel (`tailChk_true`). -/
theorem holds16_tail (g : Gaps16) {M : Model} (hh : cnt M.occ false freeMask ≤ 16) (hm : MirIneq M.occ)
    (hl : M.Lex) : Holds16 M tailS := by
  have hk := tailChk_true
  simp only [tailChk, Bool.and_eq_true, List.all_eq_true, Bool.or_eq_true] at hk
  refine holds16_append (holds16_append ?_ (holds16_lift (holds_sb M hl))) ?_
  · intro cl hcl
    exact (hk.1 cl hcl).elim (g.inner M cl) (g.count M cl hh)
  · intro cl hcl
    exact (hk.2 cl hcl).elim (g.inner M cl) (g.mirror M cl hm)

/-- **Any split tree.** If the formula of every leaf is unsatisfiable, the formula without leaf literals has no model. -/
theorem no_base_model16 {R : List (List (Fin 70))} (t : SplitTree)
    (h : ∀ c ∈ t.leaves, ¬ EncB.DimacsSatisfiable (fullCnf16 R c)) (M : Model) (hM : Holds16 M (baseS16 R)) : False := by
  classical
  obtain ⟨c, hc, hcx⟩ := covers_leaves t (fun s => decide (M.occ s))
  refine h c hc ⟨_, dimacsSat_of_holds16 (meaning16 M) (fullS16 R c) ?_⟩
  intro cl hcl
  simp only [fullS16, unitS, rowS, List.map_append, List.mem_append] at hcl
  have hb : cl ∈ baseS16 R ∨ cl ∈ (c.map cubeUnit).map lift := by
    simp only [baseS16, List.map_append, List.mem_append]
    tauto
  rcases hb with hb | hb
  · exact hM cl hb
  · obtain ⟨s, hs, rfl⟩ := List.mem_map.1 hb
    obtain ⟨z, hz, rfl⟩ := List.mem_map.1 hs
    exact ⟨(z.2, .old (.sel z.1)), List.mem_singleton_self _, hcx z hz⟩

/-- The model of a configuration of the class (November's `modelOf` with the proved octagon lemma). -/
noncomputable def mdl {n : ℕ} (c : Configuration n) (hc : InClass c) : Model :=
  modelOf c hc (capCup55_holds n c hc.2.2)

open Classical in
noncomputable def nEnd (cup : ℕ → ℕ → ℕ → Bool) (n : ℕ) : ℕ := ((Finset.range n).filter (EndsBoth cup)).card
open Classical in
noncomputable def nStart (cup : ℕ → ℕ → ℕ → Bool) (n : ℕ) : ℕ := ((Finset.range n).filter (StartsBoth cup n)).card

theorem card_rev {n : ℕ} {p q : ℕ → Prop} [DecidablePred p] [DecidablePred q] (h : ∀ v < n, p v ↔ q (n - 1 - v)) :
    ((Finset.range n).filter p).card = ((Finset.range n).filter q).card := by
  refine Finset.card_nbij' (fun v => n - 1 - v) (fun v => n - 1 - v) ?_ ?_ ?_ ?_ <;> intro v hv <;>
    simp only [Finset.coe_filter, Finset.mem_range, Set.mem_setOf_eq] at hv ⊢
  · exact ⟨by omega, (h v hv.1).1 hv.2⟩
  · refine ⟨by omega, (h _ (by omega)).2 ?_⟩
    rw [show n - 1 - (n - 1 - v) = v by omega]
    exact hv.2
  · omega
  · omega

theorem used_D (g : Gaps16) (M : Model) : cnt M.occ true dMask = nEnd M.cup M.n := by
  classical
  rw [g.cnt_points]
  unfold nEnd
  congr 1
  apply Finset.filter_congr
  intro v hv
  exact (g.ends_D M v (Finset.mem_range.1 hv)).symm

theorem used_C (g : Gaps16) (M : Model) : nStart M.cup M.n ≤ cnt M.occ true cMask := by
  classical
  rw [g.cnt_points]
  unfold nStart
  apply Finset.card_le_card
  intro v hv
  simp only [Finset.mem_filter, Finset.mem_range] at hv ⊢
  exact ⟨hv.1, g.starts_C M v hv.1 hv.2⟩

/-- **P3, first choice**: a configuration of the class or its reversal has the mirror inequality. -/
theorem reverseChoice (g : Gaps16) {n : ℕ} (c : Configuration n) (hc : InClass c) :
    ∃ c' : Configuration n, InClass c' ∧ MirIneq (n66Occ c'.cup n) := by
  classical
  rcases Nat.le_total (nEnd c.cup n) (nStart c.cup n) with h | h
  · exact ⟨c, hc, (used_D g (mdl c hc)).trans_le (h.trans (used_C g (mdl c hc)))⟩
  · obtain ⟨c', hc', hr⟩ := g.reverse n c hc
    have e1 : nEnd c'.cup n = nStart c.cup n := card_rev fun v hv => (g.ends_rev n _ _ hr v hv).1
    have e2 : nStart c'.cup n = nEnd c.cup n := card_rev fun v hv => (g.ends_rev n _ _ hr v hv).2
    refine ⟨c', hc', (used_D g (mdl c' hc')).trans_le (le_trans ?_ (used_C g (mdl c' hc')))⟩
    change nEnd c'.cup n ≤ nStart c'.cup n
    omega

/-- **Second choice**: the colour exchange keeps the inequality and gives the lex condition. -/
theorem bothChoices (g : Gaps16) {n : ℕ} (c : Configuration n) (hc : InClass c) :
    ∃ c' : Configuration n, InClass c' ∧ MirIneq (n66Occ c'.cup n) ∧ LexOcc (n66Occ c'.cup n) := by
  obtain ⟨c1, hc1, hm⟩ := reverseChoice g c hc
  rcases lexChoice (n66Occ c1.cup n) with hl | hl
  · exact ⟨c1, hc1, hm, hl⟩
  · obtain ⟨c2, hc2, hocc⟩ := mirror_holds n c1 hc1
    have heq : n66Occ c2.cup n = fun s => n66Occ c1.cup n (tau s) := funext fun s => propext (hocc s)
    refine ⟨c2, hc2, ?_, by rw [heq]; exact hl⟩
    rw [heq]
    unfold MirIneq
    rw [(g.cnt_tau _).1, (g.cnt_tau _).2]
    exact hm

/-- **The end theorem for any split tree, from the lemma list.** -/
theorem n66_bound_53_of_gaps (g : Gaps16) (t : SplitTree) (cubes : LeavesUnsat t)
    (rows : N66R15Geo.RowCertsUnsat) : OmissionZRow.N66Bound 53 := by
  intro n c hcap hcup hoct
  by_contra hn
  have hn54 : 54 ≤ n := by omega
  obtain ⟨c', hc', hmir, hlex⟩ := bothChoices g c ⟨hcap, hcup, hoct⟩
  have old : Gaps := N66R15Geo.gaps_proved
  let M := mdl c' hc'
  have hMn : M.n = n := rfl
  refine no_base_model16 t cubes M (holds16_append (holds16_lift ?_)
    (holds16_tail g (g.unused M (by rw [hMn]; exact hn54)) hmir (fun j p hp hb h1 => hlex j p hp hb h1)))
  have hrow : M.Holds (R16.map rowClause) := by
    intro cl hcl
    obtain ⟨T, hT, rfl⟩ := List.mem_map.1 hcl
    obtain ⟨s, hs, hno⟩ := g.rows rows T hT n c' hc'
    refine ⟨(false, Atom.sel s), List.mem_map_of_mem hs, ?_⟩
    simp only [meaning_sel, decide_eq_false_iff_not]
    exact hno
  intro cl hcl
  simp only [List.mem_append] at hcl
  rcases hcl with ((h | h) | h) | h
  · exact old.eager M cl h
  · exact old.quad M cl h
  · exact old.fixed M (by rw [hMn]; omega) cl h
  · exact hrow cl h

end N66L16

/-- info: 'N66L16.n66_bound_53_of_gaps' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms N66L16.n66_bound_53_of_gaps
