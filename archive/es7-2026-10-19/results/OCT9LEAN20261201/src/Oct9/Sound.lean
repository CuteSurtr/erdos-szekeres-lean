import Oct9.Cell
import ES8Geo.ModelOfLabelling

/-!
# The clauses of a cube hold in the model of a configuration
-/

namespace Oct9
open EncB EncB.Geo ErdosSzekeres ErdosSzekeres.LayerLemma

variable {T : Finset Point} {c : Point}

/-- Twice the phase in units of 45°. -/
noncomputable def lx (L : PolarLabelling 8 16 T c) (l : ℕ) : ℝ := 8 * L.ψ l / Real.pi

/-- The inverse radius. -/
noncomputable def lu (L : PolarLabelling 8 16 T c) (l : ℕ) : ℝ := 1 / L.r l

/-- The configuration belongs to the cube: the phases of the window increase, and its first `r` layers are those below 22.5°. -/
structure CubeOk (q : Cube) (L : PolarLabelling 8 16 T c) : Prop where
  lo_pos : 0 < q.lo
  hi_lt : q.hi < 16
  mono : ∀ i j, q.lo ≤ i → i < j → j ≤ q.hi → L.ψ i < L.ψ j
  low : ∀ i, q.lo ≤ i → i ≤ q.hi → (i < q.lo + q.r ↔ lx L i < 1)

theorem lx_zero (L : PolarLabelling 8 16 T c) : lx L 0 = 0 := by simp [lx, L.ψ_zero]

theorem lx_pos (L : PolarLabelling 8 16 T c) {l : ℕ} (h0 : 0 < l) (h : l < 16) : 0 < lx L l := by
  have := L.ψ_pos l h0 h
  have := Real.pi_pos
  unfold lx
  positivity

theorem lx_lt (L : PolarLabelling 8 16 T c) {l : ℕ} (h : l < 16) : lx L l < 2 := by
  have h1 := L.ψ_lt l h
  have h2 := Real.pi_pos
  unfold lx
  rw [div_lt_iff₀ h2]
  push_cast at h1
  linarith

theorem lx_lt_lx (L : PolarLabelling 8 16 T c) {l l' : ℕ} : lx L l < lx L l' ↔ L.ψ l < L.ψ l' := by
  have h2 := Real.pi_pos
  unfold lx
  rw [div_lt_div_iff_of_pos_right h2]
  constructor <;> intro h <;> linarith

/-! ## The orientation -/

/-- The orientation of three labels is a positive multiple of the sum of `cellSg_sound`. -/
theorem orient_eq (L : PolarLabelling 8 16 T c) {a b d : Pt} (ha : a.1 < 16) (hb : b.1 < 16) (hd : d.1 < 16) :
    orient (L.P a) (L.P b) (L.P d) = L.r a.1 * L.r b.1 * L.r d.1 * (lu L a.1 * Real.sin (2 * ang (lx L) a b d (0, -1, 1) 0) +
      lu L b.1 * Real.sin (2 * ang (lx L) a b d (1, 0, -1) 0) + lu L d.1 * Real.sin (2 * ang (lx L) a b d (-1, 1, 0) 0)) := by
  have ra := (L.r_pos a.1 ha).ne'
  have rb := (L.r_pos b.1 hb).ne'
  have rd := (L.r_pos d.1 hd).ne'
  have hpi := Real.pi_pos.ne'
  have e1 : L.φ + L.ψ b.1 + (b.2 : ℝ) * (2 * Real.pi / (8 : ℕ)) - (L.φ + L.ψ a.1 + (a.2 : ℝ) * (2 * Real.pi / (8 : ℕ))) = 2 * ang (lx L) a b d (-1, 1, 0) 0 := by
    simp only [ang, form, secC, lx]; push_cast; field_simp; ring
  have e2 : L.φ + L.ψ d.1 + (d.2 : ℝ) * (2 * Real.pi / (8 : ℕ)) - (L.φ + L.ψ b.1 + (b.2 : ℝ) * (2 * Real.pi / (8 : ℕ))) = 2 * ang (lx L) a b d (0, -1, 1) 0 := by
    simp only [ang, form, secC, lx]; push_cast; field_simp; ring
  have e3 : L.φ + L.ψ a.1 + (a.2 : ℝ) * (2 * Real.pi / (8 : ℕ)) - (L.φ + L.ψ d.1 + (d.2 : ℝ) * (2 * Real.pi / (8 : ℕ))) = 2 * ang (lx L) a b d (1, 0, -1) 0 := by
    simp only [ang, form, secC, lx]; push_cast; field_simp; ring
  simp only [PolarLabelling.P]
  rw [LayerLemma.orient_polar, e1, e2, e3]
  simp only [lu]
  field_simp
  ring

/-- **The sign of a cell gives the orientation.** -/
theorem chi_of_sg (L : PolarLabelling 8 16 T c) (hgp : GeneralPosition T) (hc : c ∉ T) {a b d : Pt} (ha : PtOk 8 16 a) (hb : PtOk 8 16 b) (hd : PtOk 8 16 d) (hdist : Distinct3 a b d) {s : Sg}
    (hs : SgOk s (lu L a.1 * Real.sin (2 * ang (lx L) a b d (0, -1, 1) 0) + lu L b.1 * Real.sin (2 * ang (lx L) a b d (1, 0, -1) 0) +
      lu L d.1 * Real.sin (2 * ang (lx L) a b d (-1, 1, 0) 0))) :
    (s.1 = true → L.chi a b d = true) ∧ (s.2 = true → L.chi a b d = false) := by
  have ho := orient_eq L ha.1 hb.1 hd.1
  have hne := labelling_orient_ne_zero (by norm_num) hgp hc L a b d ha hb hd hdist
  have hr : 0 < L.r a.1 * L.r b.1 * L.r d.1 := mul_pos (mul_pos (L.r_pos _ ha.1) (L.r_pos _ hb.1)) (L.r_pos _ hd.1)
  constructor
  · intro h
    simp only [PolarLabelling.chi, decide_eq_true_eq]
    refine lt_of_le_of_ne ?_ hne.symm
    rw [ho]
    exact mul_nonneg hr.le (hs.1 h)
  · intro h
    simp only [PolarLabelling.chi, decide_eq_false_iff_not, not_lt]
    rw [ho]
    exact mul_nonpos_of_nonneg_of_nonpos hr.le (hs.2 h)

/-! ## Orders -/

/-- A sorted list splits at 1. -/
theorem exists_split {X : ℕ → ℝ} : ∀ {p : List ℕ}, p.Pairwise (fun l l' => X l ≤ X l') → ∃ k, k < p.length + 1 ∧ (∀ l ∈ p.take k, X l < 1) ∧ ∀ l ∈ p.drop k, 1 ≤ X l
  | [], _ => ⟨0, by simp, by simp, by simp⟩
  | l :: p, hp => by
    obtain ⟨h1, h2⟩ := List.pairwise_cons.1 hp
    rcases lt_or_ge (X l) 1 with h | h
    · obtain ⟨k, hk, hk1, hk2⟩ := exists_split h2
      refine ⟨k + 1, by simp; omega, fun x hx => ?_, fun x hx => hk2 x (by simpa using hx)⟩
      rw [List.take_succ_cons] at hx
      rcases List.mem_cons.1 hx with rfl | hx
      · exact h
      · exact hk1 x hx
    · refine ⟨0, by simp, by simp, fun x hx => ?_⟩
      rw [List.drop_zero] at hx
      rcases List.mem_cons.1 hx with rfl | hx
      · exact h
      · exact h.trans (h1 x hx)

/-- The order of the layers is the order of their phases. -/
def Sorted (L : PolarLabelling 8 16 T c) (p : List ℕ) : Prop := p.Pairwise fun l l' => L.ψ l < L.ψ l'

theorem orderSg_sound (L : PolarLabelling 8 16 T c) {q : Cube} (hq : CubeOk q L) {p : List ℕ} (hp : Sorted L p) (hmem : ∀ l ∈ p, 0 < l ∧ l < 16) {a b d : Pt}
    (ha : PtOk 8 16 a) (hb : PtOk 8 16 b) (hd : PtOk 8 16 d) (ha' : a.1 = 0 ∨ a.1 ∈ p) (hb' : b.1 = 0 ∨ b.1 ∈ p) (hd' : d.1 = 0 ∨ d.1 ∈ p) :
    SgOk (orderSg q p a b d) (lu L a.1 * Real.sin (2 * ang (lx L) a b d (0, -1, 1) 0) + lu L b.1 * Real.sin (2 * ang (lx L) a b d (1, 0, -1) 0) +
      lu L d.1 * Real.sin (2 * ang (lx L) a b d (-1, 1, 0) 0)) := by
  have hle : p.Pairwise fun l l' => lx L l ≤ lx L l' := hp.imp fun {u v} h => ((lx_lt_lx L).2 h).le
  obtain ⟨k, hk, hk1, hk2⟩ := exists_split hle
  have hcell : CellOk (p.take k) (p.drop k) (lx L) := by
    refine ⟨?_, fun l hl => ⟨(lx_pos L (hmem l (List.mem_of_mem_take hl)).1 (hmem l (List.mem_of_mem_take hl)).2).le, (hk1 l hl).le⟩,
      fun l hl => ⟨hk2 l hl, (lx_lt L (hmem l (List.mem_of_mem_drop hl)).2).le⟩, hle.sublist (List.take_sublist k p), hle.sublist (List.drop_sublist k p)⟩
    rw [List.take_append_drop]
    exact hp.imp fun {u v} h e => by rw [e] at h; exact lt_irrefl _ h
  have hbins : q.okBins (p.take k) (p.drop k) = true := by
    simp only [Cube.okBins, Bool.and_eq_true, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true', Cube.inW, Cube.low, decide_eq_true_eq, decide_eq_false_iff_not]
    constructor
    · intro l hl
      by_cases hw : q.lo ≤ l ∧ l ≤ q.hi
      · exact Or.inr ((hq.low l hw.1 hw.2).2 (hk1 l hl))
      · left
        rw [Bool.and_eq_false_iff, decide_eq_false_iff_not, decide_eq_false_iff_not]
        omega
    · intro l hl
      by_cases hw : q.lo ≤ l ∧ l ≤ q.hi
      · exact Or.inr fun h => absurd ((hq.low l hw.1 hw.2).1 h) (not_lt.2 (hk2 l hl))
      · left
        rw [Bool.and_eq_false_iff, decide_eq_false_iff_not, decide_eq_false_iff_not]
        omega
  have hat : ∀ x : Pt, (x.1 = 0 ∨ x.1 ∈ p) → (x.1 ∈ p.take k ++ p.drop k ∨ lx L x.1 = 0) := by
    intro x hx
    rw [List.take_append_drop]
    rcases hx with h | h
    · right; rw [h]; exact lx_zero L
    · exact Or.inl h
  have hlt : ∀ l ∈ [a.1, b.1, d.1], l < 16 := by
    intro l hl
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hl
    rcases hl with rfl | rfl | rfl
    · exact ha.1
    · exact hb.1
    · exact hd.1
  have hs := cellSg_sound (U := lu L) hcell (hat a ha') (hat b hb') (hat d hd') (fun l hl => by have := L.r_pos l (hlt l hl); unfold lu; positivity)
    (fun l hl l' hl' hll => by
      have h1 := L.r_pos l' (hlt l' hl')
      have h2 := L.r_anti l l' hll (hlt l' hl')
      exact one_div_le_one_div_of_le h1 h2)
  have hin : cellSg (p.take k) (p.drop k) a b d ∈ (List.range (p.length + 1)).filterMap fun k => if q.okBins (p.take k) (p.drop k) then some (cellSg (p.take k) (p.drop k) a b d) else none :=
    List.mem_filterMap.2 ⟨k, List.mem_range.2 hk, by rw [hbins]; rfl⟩
  constructor
  · intro h
    simp only [orderSg] at h
    exact hs.1 (List.all_eq_true.1 h _ hin)
  · intro h
    simp only [orderSg] at h
    exact hs.2 (List.all_eq_true.1 h _ hin)

/-! ## Permutations -/

theorem perm_of_mem_permsAux : ∀ (n : ℕ) (l p : List ℕ), l.length = n → p ∈ permsAux n l → p.Perm l
  | 0, l, p, hl, hp => by
    simp only [permsAux, List.mem_singleton] at hp
    subst hp
    rw [List.length_eq_zero_iff.1 hl]
  | n + 1, l, p, hl, hp => by
    simp only [permsAux, List.mem_flatMap, List.mem_map] at hp
    obtain ⟨x, hx, p', hp', rfl⟩ := hp
    have h1 := perm_of_mem_permsAux n (l.erase x) p' (by rw [List.length_erase_of_mem hx, hl]; rfl) hp'
    exact (h1.cons x).trans (List.perm_cons_erase hx).symm

theorem perm_of_mem_perms {l p : List ℕ} (h : p ∈ perms l) : p.Perm l := perm_of_mem_permsAux _ _ _ rfl h

theorem pairwise_of_pairs {R : ℕ → ℕ → Prop} : ∀ {l : List ℕ}, (∀ x ∈ pairs l, R x.1 x.2) → l.Pairwise R
  | [], _ => List.Pairwise.nil
  | a :: l, h => by
    refine List.pairwise_cons.2 ⟨fun b hb => h (a, b) ?_, pairwise_of_pairs fun x hx => h x ?_⟩
    · simp only [pairs, List.mem_append, List.mem_map]
      exact Or.inl ⟨b, hb, rfl⟩
    · simp only [pairs, List.mem_append]
      exact Or.inr hx

theorem rel_of_pairs {R : ℕ → ℕ → Prop} {l : List ℕ} (h : l.Pairwise R) {x : ℕ × ℕ} (hx : x ∈ pairs l) : R x.1 x.2 := by
  have hs := sublist_of_mem_pairs (x := x.1) (y := x.2) hx
  have := h.sublist hs
  simpa using this

/-! ## Clauses with premises -/

/-- A clause list made from outcomes holds. -/
theorem angClOf_sound {τ : ℕ → Prop} {outs : List (List ℤ × Option ℤ)} (h0 : ∀ o ∈ outs, ∀ x ∈ o.1, x ≠ 0) (h1 : ∀ o ∈ outs, (∀ x ∈ o.1, CodeLitHolds τ x) → ∀ l, o.2 = some l → CodeLitHolds τ l)
    (h2 : ∃ o ∈ outs, ∀ x ∈ o.1, CodeLitHolds τ x) : ∀ cl ∈ angClOf outs, ∃ x ∈ cl, CodeLitHolds τ x := by
  intro cl hcl
  unfold angClOf at hcl
  split at hcl
  · next l hl =>
    rw [List.mem_singleton] at hcl
    subst hcl
    obtain ⟨o, ho, hp⟩ := h2
    exact ⟨l, List.mem_singleton_self l, h1 o ho hp l (Ang.unitOf_some hl o ho)⟩
  · rw [List.mem_filterMap] at hcl
    obtain ⟨o, ho, he⟩ := hcl
    rw [Option.map_eq_some_iff] at he
    obtain ⟨l, hl, rfl⟩ := he
    by_cases hp : ∀ x ∈ o.1, CodeLitHolds τ x
    · exact ⟨l, by simp, h1 o ho hp l hl⟩
    · push_neg at hp
      obtain ⟨x, hx, hnx⟩ := hp
      exact ⟨-x, List.mem_append.2 (Or.inl (List.mem_map.2 ⟨x, hx, rfl⟩)), (codeLitHolds_neg (h0 o ho x hx)).2 hnx⟩

end Oct9
