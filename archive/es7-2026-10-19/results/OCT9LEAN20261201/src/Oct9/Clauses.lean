import Oct9.Sound

/-!
# All clauses of a cube hold
-/

namespace Oct9
open EncB EncB.Geo ErdosSzekeres ErdosSzekeres.LayerLemma

variable {T : Finset Point} {c : Point}

/-- The order of two layers as a literal. -/
theorem holds_ltLit (M : Model 8 9 16) {i j : ℕ} (hi : i < 16) (hj : j < 16) (hij : i ≠ j) : CodeLitHolds M.τc (ltLit 16 i j) ↔ M.psiLt i j = true := by
  unfold ltLit
  split
  · exact holds_y M hi hj
  · rw [codeLitHolds_neg (Ang.yLit_ne_zero 16 j i), holds_y M hj hi]
    constructor
    · intro h
      exact (M.psiLt_total i j hi hj hij).resolve_right h
    · intro h1 h2
      have := M.psiLt_trans i j i h1 h2
      rw [M.psiLt_irrefl] at this
      exact absurd this (by simp)

theorem ltLit_ne (i j : ℕ) : ltLit 16 i j ≠ 0 := by
  unfold ltLit
  split
  · exact Ang.yLit_ne_zero 16 i j
  · intro h
    exact Ang.yLit_ne_zero 16 j i (by omega)

theorem mem_freeOf3 {t : List Pt} {l : ℕ} : l ∈ freeOf3 t ↔ (∃ x ∈ t, x.1 = l) ∧ l ≠ 0 := by
  simp only [freeOf3, List.mem_filter, Ang.mem_eraseDups, List.mem_map, bne_iff_ne, ne_eq]

theorem nodup_freeOf3 (t : List Pt) : (freeOf3 t).Nodup := (Ang.nodup_eraseDups _).filter _

section
variable (L : PolarLabelling 8 16 T c) (hgp : GeneralPosition T) (hc : c ∉ T) (hinv : Invariant (rotAbout c (2 * Real.pi / (8 : ℕ))) T) (hno : ¬HasConvexNGon 9 T)

/-- The model of the configuration. -/
noncomputable def mdl : Model 8 9 16 := modelOfLabelling (by norm_num) (by decide) (by norm_num) (by norm_num) hgp hc hinv hno L

theorem mdl_psi : (mdl L hgp hc hinv hno).psiLt = L.psiLt := rfl

theorem mdl_chi : (mdl L hgp hc hinv hno).chi = L.chi := rfl

/-- The clauses of an orbit. -/
theorem orbit_sound {q : Cube} (hq : CubeOk q L) {t : List Pt} (ht : t ∈ orbList 8 16) :
    ∀ cl ∈ angClOf (outsOf q t), ∃ x ∈ cl, CodeLitHolds (mdl L hgp hc hinv hno).τc x := by
  obtain ⟨a, b, d, rfl, ha, hb, hd, hdist⟩ := orbListSpec 8 16 t ht
  set M := mdl L hgp hc hinv hno with hM
  have hfree : ∀ l ∈ freeOf3 [a, b, d], 0 < l ∧ l < 16 := by
    intro l hl
    obtain ⟨⟨x, hx, rfl⟩, h0⟩ := mem_freeOf3.1 hl
    refine ⟨Nat.pos_of_ne_zero h0, ?_⟩
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl
    · exact ha.1
    · exact hb.1
    · exact hd.1
  -- what an order of the free layers gives
  have hin : ∀ p ∈ perms (freeOf3 [a, b, d]), ∀ x ∈ [a, b, d], x.1 = 0 ∨ x.1 ∈ p := by
    intro p hp x hx
    by_cases h0 : x.1 = 0
    · exact Or.inl h0
    · exact Or.inr ((perm_of_mem_perms hp).mem_iff.2 (mem_freeOf3.2 ⟨⟨x, hx, rfl⟩, h0⟩))
  have hmem : ∀ p ∈ perms (freeOf3 [a, b, d]), ∀ l ∈ p, 0 < l ∧ l < 16 := fun p hp l hl => hfree l ((perm_of_mem_perms hp).mem_iff.1 hl)
  have hne : ∀ p ∈ perms (freeOf3 [a, b, d]), ∀ x ∈ pairs p, x.1 ≠ x.2 := fun p hp x hx =>
    rel_of_pairs (R := fun u v => u ≠ v) ((perm_of_mem_perms hp).nodup_iff.2 (nodup_freeOf3 _)) hx
  have hpm : ∀ {p : List ℕ} {x : ℕ × ℕ}, x ∈ pairs p → x.1 ∈ p ∧ x.2 ∈ p := by
    intro p x hx
    have hs := sublist_of_mem_pairs (x := x.1) (y := x.2) hx
    exact ⟨hs.subset (by simp), hs.subset (by simp)⟩
  -- premises give a sorted order
  have hsorted : ∀ p ∈ perms (freeOf3 [a, b, d]), q.okOrder p = true → (∀ x ∈ premOf q p, CodeLitHolds M.τc x) → Sorted L p := by
    intro p hp hok hprem
    refine pairwise_of_pairs (R := fun l l' => L.ψ l < L.ψ l') fun x hx => ?_
    by_cases hw : (q.inW x.1 && q.inW x.2) = true
    · have h1 : x.1 < x.2 := by
        have := List.all_eq_true.1 hok x hx
        simpa [hw] using this
      simp only [Cube.inW, Bool.and_eq_true, decide_eq_true_eq] at hw
      exact hq.mono x.1 x.2 hw.1.1 h1 hw.2.2
    · have h1 : ltLit 16 x.1 x.2 ∈ premOf q p := List.mem_filterMap.2 ⟨x, hx, by rw [if_neg hw]⟩
      have h2 := (holds_ltLit M (hmem p hp x.1 (hpm hx).1).2 (hmem p hp x.2 (hpm hx).2).2 (hne p hp x hx)).1 (hprem _ h1)
      simpa [hM, mdl_psi, PolarLabelling.psiLt] using h2
  apply angClOf_sound
  · -- premises are not zero
    intro o ho x hx
    obtain ⟨p, -, rfl⟩ := List.mem_map.1 ho
    obtain ⟨y, -, hy⟩ := List.mem_filterMap.1 hx
    split at hy
    · exact absurd hy (by simp)
    · rw [Option.some.injEq] at hy
      rw [← hy]
      exact ltLit_ne _ _
  · -- a pattern whose premises hold gives its literal
    intro o ho hprem l hl
    obtain ⟨p, hp, rfl⟩ := List.mem_map.1 ho
    obtain ⟨hp, hok⟩ := List.mem_filter.1 hp
    have hs := orderSg_sound L hq (hsorted p hp hok hprem) (hmem p hp) ha hb hd (hin p hp a (by simp)) (hin p hp b (by simp)) (hin p hp d (by simp))
    have hchi := chi_of_sg L hgp hc ha hb hd hdist hs
    simp only [litSg] at hl
    split at hl
    · next h1 =>
      rw [Option.some.injEq] at hl
      rw [← hl, holds_orb M ha hb hd]
      exact hchi.1 (by rw [h1])
    · next h1 =>
      rw [Option.some.injEq] at hl
      rw [← hl, codeLitHolds_neg (by simp only [orbCode, oBase]; omega), holds_orb M ha hb hd]
      have := hchi.2 (by rw [h1])
      rw [hM, mdl_chi, this]
      simp
    · exact absurd hl (by simp)
  · -- the true order is one of the patterns
    have hirr : ∀ x ∈ freeOf3 [a, b, d], L.psiLt x x = false := fun x _ => labelling_psiLt_irrefl L x
    obtain ⟨hperm, hpw⟩ := sortSpec ℕ L.psiLt (freeOf3 [a, b, d])
    have hpw' := hpw (nodup_freeOf3 _) hirr (fun x _ y _ z _ => labelling_psiLt_trans L x y z)
      (fun x hx y hy hxy => labelling_psiLt_total L x y (hfree x hx).2 (hfree y hy).2 hxy)
    set p := insSort L.psiLt (freeOf3 [a, b, d]) with hp
    have hpp : p ∈ perms (freeOf3 [a, b, d]) := mem_perms (nodup_freeOf3 _) hperm
    have hS : ∀ x ∈ pairs p, L.ψ x.1 < L.ψ x.2 := fun x hx => by
      have := rel_of_pairs hpw' hx
      simpa [PolarLabelling.psiLt] using this
    refine ⟨(premOf q p, litSg [a, b, d] (orderSg q p a b d)), List.mem_map.2 ⟨p, List.mem_filter.2 ⟨hpp, ?_⟩, rfl⟩, ?_⟩
    · refine List.all_eq_true.2 fun x hx => ?_
      rw [Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq]
      by_cases hw : (q.inW x.1 && q.inW x.2) = true
      · right
        simp only [Cube.inW, Bool.and_eq_true, decide_eq_true_eq] at hw
        by_contra hle
        rcases (not_lt.1 hle).lt_or_eq with h | h
        · exact absurd (hq.mono x.2 x.1 hw.2.1 h hw.1.2) (not_lt.2 (hS x hx).le)
        · exact hne p hpp x hx h.symm
      · left
        simpa using hw
    · intro x hx
      obtain ⟨y, hy, hxy⟩ := List.mem_filterMap.1 hx
      split at hxy
      · exact absurd hxy (by simp)
      · rw [Option.some.injEq] at hxy
        rw [← hxy, holds_ltLit M (hmem p hpp y.1 (hpm hy).1).2 (hmem p hpp y.2 (hpm hy).2).2 (hne p hpp y hy)]
        simpa [hM, mdl_psi, PolarLabelling.psiLt] using hS y hy

/-- **All clauses of the cube.** -/
theorem clausesOf_sound {q : Cube} (hq : CubeOk q L) : ∀ cl ∈ clausesOf q, ∃ x ∈ cl, CodeLitHolds (mdl L hgp hc hinv hno).τc x := by
  intro cl hcl
  simp only [clausesOf, List.mem_append, List.mem_flatMap, List.mem_map] at hcl
  rcases hcl with (((hcl | hcl) | ⟨outs, ⟨t, ht, rfl⟩, hcl⟩) | ⟨l, hl, rfl⟩) | ⟨i, hi, hcl⟩
  · exact transCl_sound _ cl hcl
  · obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hcl
    have hs := sublist_of_mem_pairs (x := x.1) (y := x.2) hx
    have hm1 := mem_rng.1 (hs.subset (by simp : x.1 ∈ [x.1, x.2]))
    have hm2 := mem_rng.1 (hs.subset (by simp : x.2 ∈ [x.1, x.2]))
    have hlt : x.1 < x.2 := rel_of_pairs (rng_pairwise _ _) hx
    have h16 := hq.hi_lt
    refine ⟨_, List.mem_singleton_self _, (holds_y _ (by omega) (by omega)).2 ?_⟩
    simp only [mdl_psi, PolarLabelling.psiLt, decide_eq_true_eq]
    exact hq.mono x.1 x.2 hm1.1 hlt (by omega)
  · exact orbit_sound L hgp hc hinv hno hq ht cl hcl
  · exact ⟨l, List.mem_singleton_self _, nestLits_sound _ (by norm_num) l hl⟩
  · exact chainCl_sound _ _ i hi cl hcl

include hgp hc hinv hno in
/-- **A cube whose text is unsatisfiable has no configuration.** -/
theorem cube_false {q : Cube} (h : TextUnsat (textOf 8 9 16 (clausesOf q))) (hq : CubeOk q L) : False := no_model_of_text h _ (clausesOf_sound L hgp hc hinv hno hq)

end

end Oct9
