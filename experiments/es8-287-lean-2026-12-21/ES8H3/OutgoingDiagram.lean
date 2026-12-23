import ES8H3.N67
import ErdosSzekeres.Omission.ResidualRanks
import ErdosSzekeres.ConvexCycleCuts

/-!
# The `5 × 6` Outgoing Diagram, `z ≤ t`, and the 126 Shifted Ordinary Rows

For any ordered planar configuration `c : Configuration n` avoiding 7-caps and convex 8-gons:
- Defines ambient source sets `S = srcCup7 c` and `B = srcCap6 c`.
- Constructs the outgoing `5 × 6` Ferrers word `outWord c v` (length 11: 5 rights, 6 downs).
- Proves exact corner-sector equivalences (`bit 0 = false ↔ v ∈ B`, `bit 10 = true ↔ v ∈ S`).
- Proves `z = (B \ S).card ≤ T` given `N67Bound T` (giving `ε = T - z ≥ 0`).
- Proves every one of the 126 shifted ordinary rows has at most 7 occupied vertices
  via `L13.WordDeletion.delete_prescribed` and `hasConvexNGon_of_positive_cycle`.
- Proves the exact double-counting bound `n + 5 * (S \ B).card + 4 * (B \ S).card ≤ 882`
  (giving `ρ = 882 - n - 5a - 4z ≥ 0`).
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
  ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows

namespace ES8H3

section Outgoing

variable {n : ℕ}

/-- Ambient vertices starting a 7-cup (red 7-path). -/
noncomputable def srcCup7 (c : Configuration n) : Finset (Fin n) := by
  classical exact Finset.univ.filter fun v => ∃ w, ResidualRanks.StartingPath n c.cup true v.val w 7

/-- Ambient vertices starting a 6-cap (blue 6-path). -/
noncomputable def srcCap6 (c : Configuration n) : Finset (Fin n) := by
  classical exact Finset.univ.filter fun v => ∃ w, ResidualRanks.StartingPath n c.cup false v.val w 6

/-- Ambient vertices starting neither a 7-cup nor a 6-cap. -/
noncomputable def sectorO (c : Configuration n) : Finset (Fin n) :=
  (srcCup7 c ∪ srcCap6 c)ᶜ

theorem no_cup8_of_no_oct (c : Configuration n)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    ¬ (colorConfig c.cup true).HasNCup 8 (Finset.range n) :=
  fun h => noOct (ListGeometry.hasNCup_octagon c h)

theorem start_rank_lt_cap7 (c : Configuration n) (nc : ¬ c.HasCap 7)
    {u v : ℕ} (uv : u < v) (vn : v < n) :
    ResidualRanks.rank n c.cup false u v < 7 := by
  by_contra high
  have p := ResidualRanks.truncate (ResidualRanks.rank_attained n c.cup false u v uv vn)
    7 (by omega) (by omega)
  obtain ⟨xs, len, chain, inside⟩ := ResidualRanks.list_witness p
  exact nc (ListGeometry.hasCap_of_list c ⟨u :: v :: xs, ⟨(false_cup_iff_cap c.cup _).mp chain, len⟩, inside⟩)

theorem start_rank_lt_cup8 (c : Configuration n)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {u v : ℕ} (uv : u < v) (vn : v < n) :
    ResidualRanks.rank n c.cup true u v < 8 := by
  by_contra high
  have p := ResidualRanks.truncate (ResidualRanks.rank_attained n c.cup true u v uv vn)
    8 (by omega) (by omega)
  obtain ⟨xs, len, chain, inside⟩ := ResidualRanks.list_witness p
  exact no_cup8_of_no_oct c noOct ⟨u :: v :: xs, ⟨chain, len⟩, inside⟩

/-- Outgoing pair label in `{1..5} × {1..6}`. -/
noncomputable def outLabel (c : Configuration n) (u v : ℕ) : ℕ × ℕ :=
  (7 - ResidualRanks.rank n c.cup false u v, 8 - ResidualRanks.rank n c.cup true u v)

/-- Downward-closed outgoing Ferrers ideal at vertex `v`. -/
def OutState (c : Configuration n) (v : ℕ) (z : ℕ × ℕ) : Prop :=
  ∀ w, v < w → w < n → ¬ ((outLabel c v w).1 ≤ z.1 ∧ (outLabel c v w).2 ≤ z.2)

noncomputable def outCol (c : Configuration n) (v : Fin n) (i : ℕ) : ℕ := by
  classical
  exact ((Finset.range 7).filter fun y => y = 0 ∨ OutState c v.val (i + 1, y)).max'
    ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩

theorem outCol_le_six (c : Configuration n) (v : Fin n) (i : ℕ) : outCol c v i ≤ 6 := by
  classical
  unfold outCol
  set s := (Finset.range 7).filter fun y => y = 0 ∨ OutState c v.val (i + 1, y)
  have hne : s.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩
  exact Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp (Finset.max'_mem s hne)).1)

theorem outCol_iff (c : Configuration n) (v : Fin n) (i y : ℕ)
    (hy1 : 1 ≤ y) (hy6 : y ≤ 6) :
    OutState c v.val (i + 1, y) ↔ y ≤ outCol c v i := by
  classical
  constructor
  · intro h
    unfold outCol
    exact Finset.le_max' _ y (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inr h⟩)
  · intro hle
    unfold outCol at hle
    set s := (Finset.range 7).filter fun y => y = 0 ∨ OutState c v.val (i + 1, y)
    have hne : s.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩
    have hm := Finset.max'_mem s hne
    rcases (Finset.mem_filter.mp hm).2 with h0 | hout
    · change y ≤ s.max' hne at hle
      omega
    · intro w vw wn hbad
      exact hout w vw wn ⟨hbad.1, le_trans hbad.2 hle⟩

theorem outCol_antitone (c : Configuration n) (v : Fin n) : Antitone (outCol c v) := by
  classical
  intro i j hij
  change outCol c v j ≤ outCol c v i
  unfold outCol
  set sj := (Finset.range 7).filter fun y => y = 0 ∨ OutState c v.val (j + 1, y)
  have hnej : sj.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩
  have hm := Finset.max'_mem sj hnej
  apply Finset.le_max'
  refine Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hm).1, ?_⟩
  rcases (Finset.mem_filter.mp hm).2 with h0 | hout
  · exact Or.inl h0
  · refine Or.inr fun w vw wn hbad => hout w vw wn ⟨?_, hbad.2⟩
    omega

noncomputable def outWord (c : Configuration n) (v : Fin n) : List Bool :=
  L13.Boundary.path 5 6 (outCol c v)

noncomputable def outBit (c : Configuration n) (v : Fin n) (k : Fin 11) : Bool :=
  (outWord c v).getD k.val false

noncomputable def outTrueSet (c : Configuration n) (v : Fin n) : Finset (Fin 11) := by
  classical exact Finset.univ.filter fun k => outBit c v k = true

theorem outWord_counts (c : Configuration n) (v : Fin n) :
    (outWord c v).count true = 5 ∧ (outWord c v).count false = 6 :=
  L13.Boundary.counts 5 6 (outCol c v) (outCol_antitone c v) (outCol_le_six c v 0)

theorem outWord_length (c : Configuration n) (v : Fin n) : (outWord c v).length = 11 :=
  list_length_of_counts _ 5 6 (outWord_counts c v).1 (outWord_counts c v).2

theorem outBit_ofFn (c : Configuration n) (v : Fin n) :
    List.ofFn (outBit c v) = outWord c v := by
  apply List.ext_getElem
  · simp [outWord_length]
  · intro k h h'
    simp only [List.getElem_ofFn, outBit, List.getD_eq_getElem _ _ h']

theorem outTrueSet_card (c : Configuration n) (v : Fin n) : (outTrueSet c v).card = 5 := by
  classical
  have h := countP_ofFn (outBit c v) (· == true)
  rw [outBit_ofFn, ← List.count_eq_countP, (outWord_counts c v).1] at h
  simpa [outTrueSet] using h.symm

theorem outLabel_bounds (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {u v : ℕ} (uv : u < v) (vn : v < n) :
    1 ≤ (outLabel c u v).1 ∧ (outLabel c u v).1 ≤ 5 ∧
    1 ≤ (outLabel c u v).2 ∧ (outLabel c u v).2 ≤ 6 := by
  have hb := start_rank_lt_cap7 c nc uv vn
  have hr := start_rank_lt_cup8 c noOct uv vn
  have lb := (ResidualRanks.path_bounds (ResidualRanks.rank_attained n c.cup false u v uv vn)).1
  have lr := (ResidualRanks.path_bounds (ResidualRanks.rank_attained n c.cup true u v uv vn)).1
  simp only [outLabel]
  omega

theorem outLabel_growth (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {u v w : ℕ} (uv : u < v) (vw : v < w) (wn : w < n) :
    (c.cup u v w = false → (outLabel c u v).1 < (outLabel c v w).1) ∧
    (c.cup u v w = true → (outLabel c u v).2 < (outLabel c v w).2) := by
  constructor
  · intro h
    have g := ResidualRanks.rank_growth n c.cup false u v w uv vw wn h
    have b := start_rank_lt_cap7 c nc uv (by omega)
    simp only [outLabel]; omega
  · intro h
    have g := ResidualRanks.rank_growth n c.cup true u v w uv vw wn h
    have b := start_rank_lt_cup8 c noOct uv (by omega)
    simp only [outLabel]; omega

theorem outWord_admissible (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    Admissible (· < ·) (fun u v w : Fin n => c.cup u v w = false)
      (fun u v w : Fin n => c.cup u v w = true) (outWord c) 5 6
      (fun u v => outLabel c u.val v.val) := by
  refine ⟨outWord_counts c, ?_, fun {u v w} uv vw => (outLabel_growth c nc noOct uv vw w.isLt).1,
    fun {u v w} uv vw => (outLabel_growth c nc noOct uv vw w.isLt).2⟩
  intro u v uv
  let z := outLabel c u.val v.val
  obtain ⟨ha, hA, hb, hB⟩ := outLabel_bounds c nc noOct uv v.isLt
  have hnotu : ¬ OutState c u.val z := fun h => h v.val uv v.isLt ⟨le_rfl, le_rfl⟩
  have hinv : OutState c v.val z := by
    intro w vw wn hbad
    have g := outLabel_growth c nc noOct uv vw wn
    cases hc : c.cup u.val v.val w with
    | false => have := g.1 hc; dsimp [z] at hbad; omega
    | true => have := g.2 hc; dsimp [z] at hbad; omega
  have idx : z.1 - 1 + 1 = z.1 := Nat.sub_add_cancel ha
  have eq (w : Fin n) : OutState c w.val z ↔ z.1 ≤ x (outWord c w) (z.1 + 6 - z.2) := by
    rw [outWord, L13.Boundary.cell (outCol_antitone c w) (outCol_le_six c w 0) ha hA hB]
    simpa only [idx, Prod.mk.eta] using outCol_iff c w (z.1 - 1) z.2 hb hB
  exact ⟨ha, hA, hb, hB, Nat.lt_of_not_ge (fun h => hnotu ((eq u).mpr h)), (eq v).mp hinv⟩

/-! ### Exact corner-sector equivalences -/

private theorem path_first {A B : ℕ} (hA : 1 ≤ A) {h : ℕ → ℕ} (top : h 0 ≤ B) :
    (L13.Boundary.path A B h).getD 0 false = true ↔ h 0 = B := by
  obtain ⟨A', rfl⟩ : ∃ A', A = A' + 1 := ⟨A - 1, by omega⟩
  rw [L13.Boundary.path_succ]
  by_cases hB : h 0 = B
  · simp [hB]
  · obtain ⟨k, hk⟩ : ∃ k, B - h 0 = k + 1 := ⟨B - h 0 - 1, by omega⟩
    simp [hk, List.replicate_succ, hB]

private theorem true_cons_replicate_getElem (k : ℕ) :
    (true :: List.replicate k false)[k]'(by simp) = true ↔ k = 0 := by
  cases k <;> simp

private theorem path_last (A B : ℕ) (h : ℕ → ℕ) (hA : 1 ≤ A) (anti : Antitone h) (top : h 0 ≤ B) :
    (L13.Boundary.path A B h).getD (A + B - 1) false = true ↔ h (A - 1) = 0 := by
  induction A generalizing B h with
  | zero => omega
  | succ A ih =>
    rw [L13.Boundary.path_succ]
    cases A with
    | zero =>
      simp only [L13.Boundary.path_zero, Nat.sub_self]
      have hidx : 1 + B - 1 = (B - h 0) + h 0 := by omega
      rw [hidx]
      have hlen : (List.replicate (B - h 0) false).length = B - h 0 := List.length_replicate
      rw [List.getD_eq_getElem _ _ (by simp)]
      rw [List.getElem_append_right (by omega)]
      simp only [hlen, Nat.add_sub_cancel_left]
      exact true_cons_replicate_getElem (h 0)
    | succ A' =>
      have anti' : Antitone (fun i => h (i + 1)) := fun i j ij => anti (by omega)
      have top' : h 1 ≤ h 0 := anti (by omega)
      have lenP : (L13.Boundary.path (A' + 1) (h 0) (fun i => h (i + 1))).length = A' + 1 + h 0 := by
        have hc := L13.Boundary.counts (A' + 1) (h 0) (fun i => h (i + 1)) anti' top'
        exact list_length_of_counts _ _ _ hc.1 hc.2
      have hlt : A' + 1 + 1 + B - 1 < (List.replicate (B - h 0) false ++
          true :: L13.Boundary.path (A' + 1) (h 0) (fun i => h (i + 1))).length := by
        rw [List.length_append, List.length_replicate, List.length_cons, lenP]; omega
      rw [List.getD_eq_getElem _ _ hlt]
      have hge : (List.replicate (B - h 0) false).length ≤ A' + 1 + 1 + B - 1 := by
        simp; omega
      rw [List.getElem_append_right hge]
      have hpos : A' + 1 + 1 + B - 1 - (List.replicate (B - h 0) false).length =
          (A' + 1 + h 0 - 1) + 1 := by simp; omega
      simp only [hpos, List.getElem_cons_succ]
      rw [← List.getD_eq_getElem _ false (by rw [lenP]; omega)]
      simpa using ih (h 0) (fun i => h (i + 1)) (by omega) anti' top'

theorem outBit_zero_iff (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (v : Fin n) :
    outBit c v 0 = false ↔ v ∈ srcCap6 c := by
  classical
  have h0 : outBit c v 0 = true ↔ outCol c v 0 = 6 :=
    path_first (by omega) (outCol_le_six c v 0)
  have hcol : outCol c v 0 = 6 ↔ OutState c v.val (1, 6) := by
    have hle := outCol_le_six c v 0
    have hiff := outCol_iff c v 0 6 (by omega) (by omega)
    constructor
    · intro h; exact hiff.mpr (by omega)
    · intro h; have := hiff.mp h; omega
  have hnot : ¬ OutState c v.val (1, 6) ↔ v ∈ srcCap6 c := by
    simp only [OutState, srcCap6, Finset.mem_filter, Finset.mem_univ, true_and,
      not_forall, not_not]
    constructor
    · rintro ⟨w, vw, wn, h1, _⟩
      have hb := start_rank_lt_cap7 c nc vw wn
      have hr : ResidualRanks.rank n c.cup false v.val w = 6 := by simp only [outLabel] at h1; omega
      exact ⟨w, hr ▸ ResidualRanks.rank_attained n c.cup false v.val w vw wn⟩
    · rintro ⟨w, p⟩
      have pb := ResidualRanks.path_bounds p
      have hge := ResidualRanks.rank_ge p
      have hbd := outLabel_bounds c nc noOct pb.2.2.1 pb.2.2.2
      refine ⟨w, pb.2.2.1, pb.2.2.2, ?_, hbd.2.2.2⟩
      simp only [outLabel]; omega
  cases hb : outBit c v 0 with
  | false =>
    simp only [true_iff]
    apply hnot.mp
    intro hs
    have : outBit c v 0 = true := h0.mpr (hcol.mpr hs)
    rw [hb] at this; exact Bool.noConfusion this
  | true =>
    simp only [Bool.true_eq_false, false_iff]
    intro hv
    exact hnot.mpr hv (hcol.mp (h0.mp hb))

theorem outBit_ten_iff (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (v : Fin n) :
    outBit c v 10 = true ↔ v ∈ srcCup7 c := by
  classical
  have h10 : outBit c v 10 = true ↔ outCol c v 4 = 0 := by
    have := path_last 5 6 (outCol c v) (by omega) (outCol_antitone c v) (outCol_le_six c v 0)
    simpa [outBit] using this
  have hcol : outCol c v 4 = 0 ↔ ¬ OutState c v.val (5, 1) := by
    have hiff := outCol_iff c v 4 1 (by omega) (by omega)
    constructor
    · intro h hs; have := hiff.mp hs; omega
    · intro h; by_contra hne; exact h (hiff.mpr (by omega))
  rw [h10, hcol]
  simp only [OutState, srcCup7, Finset.mem_filter, Finset.mem_univ, true_and,
    not_forall, not_not]
  constructor
  · rintro ⟨w, vw, wn, _, h2⟩
    have hr := start_rank_lt_cup8 c noOct vw wn
    have heq : ResidualRanks.rank n c.cup true v.val w = 7 := by simp only [outLabel] at h2; omega
    exact ⟨w, heq ▸ ResidualRanks.rank_attained n c.cup true v.val w vw wn⟩
  · rintro ⟨w, p⟩
    have pb := ResidualRanks.path_bounds p
    have hge := ResidualRanks.rank_ge p
    have hbd := outLabel_bounds c nc noOct pb.2.2.1 pb.2.2.2
    refine ⟨w, pb.2.2.1, pb.2.2.2, hbd.2.1, ?_⟩
    simp only [outLabel]; omega

/-! ### Double-excluded slice bound: `z = |B \ S| ≤ T` -/

theorem card_B_sdiff_S_le {T : ℕ} (hT : N67Bound T) (c : Configuration n)
    (nc : ¬ c.HasCap 7) (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    (srcCap6 c \ srcCup7 c).card ≤ T := by
  classical
  let Z := srcCap6 c \ srcCup7 c
  let emb : Fin Z.card ↪o Fin n := Z.orderEmbOfFin rfl
  let p : Fin 11 → Option Bool := fun k =>
    if k = 0 then some false else if k = 10 then some false else none
  let data (v : Fin Z.card) := outBit c (emb v)
  let W := mkSlots p data
  have weq (v : Fin Z.card) : word W v = outWord c (emb v) := by
    rw [← outBit_ofFn]
    apply word_mkSlots
    intro k b hk
    have hmem := Finset.mem_sdiff.mp (Z.orderEmbOfFin_mem rfl v)
    have hb0 : outBit c (emb v) 0 = false := (outBit_zero_iff c nc noOct (emb v)).mpr hmem.1
    have hb10 : outBit c (emb v) 10 = false := by
      cases h : outBit c (emb v) 10 with
      | false => rfl
      | true => exact False.elim (hmem.2 ((outBit_ten_iff c nc noOct (emb v)).mp h))
    by_cases k0 : k = 0
    · subst k0; simp only [p, ite_true, Option.some.injEq] at hk; subst hk; exact hb0
    · by_cases k10 : k = 10
      · subst k10; simp only [p, k0, ite_false, ite_true, Option.some.injEq] at hk; subst hk; exact hb10
      · simp [p, k0, k10] at hk
  have adm0 := outWord_admissible c nc noOct
  have adm : Admissible (· < ·)
      (fun u v w : Fin Z.card => (restrict c Z).cup u v w = false)
      (fun u v w : Fin Z.card => (restrict c Z).cup u v w = true)
      (word W) 5 6 (fun u v => outLabel c (emb u).val (emb v).val) := by
    refine ⟨fun v => weq v ▸ adm0.counts (emb v), ?_, ?_, ?_⟩
    · intro u v uv
      have eq : word W = fun v => outWord c (emb v) := funext weq
      rw [eq]
      have e := adm0.edge (emb.strictMono uv)
      exact ⟨e.xpos, e.xbound, e.ypos, e.ybound, e.source, e.target⟩
    · intro u v w uv vw turn
      apply adm0.cap_growth (emb.strictMono uv) (emb.strictMono vw)
      simpa only [cup_eq c Z u v w u.isLt v.isLt w.isLt, enum_eq Z u u.isLt,
        enum_eq Z v v.isLt, enum_eq Z w w.isLt] using turn
    · intro u v w uv vw turn
      apply adm0.cup_growth (emb.strictMono uv) (emb.strictMono vw)
      simpa only [cup_eq c Z u v w u.isLt v.isLt w.isLt, enum_eq Z u u.isLt,
        enum_eq Z v v.isLt, enum_eq Z w w.isLt] using turn
  have reduced := delete_prescribed adm
  have fT : fixed W true = 0 := by
    rw [fixed_mkSlots]
    have : ∀ k : Fin 11, (if p k = some true then 1 else 0) = 0 := by
      intro k; by_cases h0 : k = 0 <;> by_cases h10 : k = 10 <;> simp [p, h0, h10]
    simp [this]
  have fF : fixed W false = 2 := by
    rw [fixed_mkSlots]
    have : ∀ k : Fin 11, (if p k = some false then 1 else 0) =
        (if k = 0 then 1 else 0) + (if k = 10 then 1 else 0) := by
      intro k
      by_cases h0 : k = 0
      · subst h0; simp [p]
      · by_cases h10 : k = 10 <;> simp [p, h0, h10]
    simp_rw [this, Finset.sum_add_distrib]
    simp
  have noCap7 : ¬ (restrict c Z).HasCap 7 := by
    have := cap_free_of_admissible reduced; rwa [fT] at this
  have noCup6 : ¬ (restrict c Z).HasCup 6 := by
    have := cup_free_of_admissible reduced; rwa [fF] at this
  exact hT Z.card (reflectConfig (restrict c Z))
    (fun h => noCup6 ((reflectConfig_hasCap_iff _).mp h))
    (fun h => noCap7 ((reflectConfig_hasCup_iff _).mp h))
    (reflectConfig_no_gon _ (restrict_no_octagon c Z noOct))

/-! ### The 126 Shifted Ordinary Rows -/

def interior : Finset (Fin 11) := ((Finset.univ : Finset (Fin 11)).erase 0).erase 10

def ordinaryRows : Finset (Finset (Fin 11)) := interior.powersetCard 4

theorem interior_card : interior.card = 9 := by decide

theorem ordinaryRows_card : ordinaryRows.card = 126 := by
  rw [ordinaryRows, Finset.card_powersetCard, interior_card]
  decide

def inRow (c : Configuration n) (C : Finset (Fin 11)) (v : Fin n) : Prop :=
  C ⊆ outTrueSet c v ∨ outTrueSet c v ⊆ insert 0 (insert 10 C)

noncomputable def rowSet (c : Configuration n) (C : Finset (Fin 11)) : Finset (Fin n) := by
  classical exact Finset.univ.filter (inRow c C)

/-! #### Prefix/suffix counting helpers on `List.ofFn` -/

theorem x_ofFn {N : ℕ} (f : Fin N → Bool) (m : ℕ) :
    x (List.ofFn f) m = (Finset.univ.filter fun k : Fin N => k.val < m ∧ f k = true).card := by
  induction N generalizing m with
  | zero => simp [x]
  | succ N ih =>
    cases m with
    | zero => simp [x]
    | succ m =>
      rw [x, List.ofFn_succ, List.take_succ_cons, List.count_cons, ← x, ih]
      rw [Fin.card_filter_univ_succ]
      cases f 0 <;> simp [Nat.add_comm]

theorem y_ofFn {N : ℕ} (f : Fin N → Bool) (m : ℕ) :
    y (List.ofFn f) m = (Finset.univ.filter fun k : Fin N => m ≤ k.val ∧ f k = false).card := by
  induction N generalizing m with
  | zero => simp [y]
  | succ N ih =>
    cases m with
    | zero =>
      simp only [y, List.drop_zero, Nat.zero_le, true_and]
      have h := countP_ofFn f (· == false)
      rw [← List.count_eq_countP] at h
      simpa using h
    | succ m =>
      rw [y, List.ofFn_succ, List.drop_succ_cons, ← y, ih]
      rw [Fin.card_filter_univ_succ]
      simp

private theorem row_mem_cases (c : Configuration n) {C : Finset (Fin 11)} (hC : C ∈ ordinaryRows)
    {v : Fin n} (hv : inRow c C v) :
    (∃ j : Fin 11, j ∉ C ∧ outTrueSet c v = insert j C) ∨
    (∃ k : Fin 11, k ∈ C ∧ outTrueSet c v = (insert 0 (insert 10 C)).erase k) := by
  classical
  have hCsub : C ⊆ interior := (Finset.mem_powersetCard.mp hC).1
  have hCcard : C.card = 4 := (Finset.mem_powersetCard.mp hC).2
  have h0C : (0 : Fin 11) ∉ C := fun h => by
    have := hCsub h; simp [interior] at this
  have h10C : (10 : Fin 11) ∉ C := fun h => by
    have := hCsub h; simp [interior] at this
  have hTcard := outTrueSet_card c v
  rcases hv with hsub | hsup
  · have hscard : (outTrueSet c v \ C).card = 1 := by
      have := Finset.card_sdiff_of_subset hsub; omega
    obtain ⟨j, hj⟩ := Finset.card_eq_one.mp hscard
    have hjmem : j ∈ outTrueSet c v \ C := hj ▸ Finset.mem_singleton_self j
    left
    refine ⟨j, (Finset.mem_sdiff.mp hjmem).2, ?_⟩
    have := Finset.sdiff_union_of_subset hsub
    rw [hj, Finset.singleton_union] at this
    exact this.symm
  · set H := insert (0 : Fin 11) (insert (10 : Fin 11) C)
    have hHcard : H.card = 6 := by
      simp [H, Finset.card_insert_of_notMem, h0C, h10C, hCcard]
    have hscard : (H \ outTrueSet c v).card = 1 := by
      have := Finset.card_sdiff_of_subset hsup; omega
    obtain ⟨k, hk⟩ := Finset.card_eq_one.mp hscard
    have hkmem : k ∈ H \ outTrueSet c v := hk ▸ Finset.mem_singleton_self k
    have hTeq : outTrueSet c v = H.erase k := by
      ext t
      simp only [Finset.mem_erase]
      constructor
      · intro ht
        refine ⟨?_, hsup ht⟩
        rintro rfl
        exact (Finset.mem_sdiff.mp hkmem).2 ht
      · rintro ⟨hne, htH⟩
        by_contra hnt
        have : t ∈ H \ outTrueSet c v := Finset.mem_sdiff.mpr ⟨htH, hnt⟩
        rw [hk, Finset.mem_singleton] at this
        exact hne this
    rcases Finset.mem_insert.mp (Finset.mem_sdiff.mp hkmem).1 with rfl | hk1
    · left
      refine ⟨10, h10C, ?_⟩
      rw [hTeq]; ext t; simp [H]; aesop
    · rcases Finset.mem_insert.mp hk1 with rfl | hkC
      · left
        refine ⟨0, h0C, ?_⟩
        rw [hTeq]; ext t; simp [H]; aesop
      · right
        exact ⟨k, hkC, hTeq⟩

private theorem x_le_insert_zero (c : Configuration n) {C : Finset (Fin 11)} (hC : C ∈ ordinaryRows)
    {v w : Fin n} (hw : inRow c C w) (hv : outTrueSet c v = insert 0 C) (m : ℕ) :
    x (outWord c w) m ≤ x (outWord c v) m := by
  classical
  have hCsub : C ⊆ interior := (Finset.mem_powersetCard.mp hC).1
  have h0C : (0 : Fin 11) ∉ C := fun h => by have := hCsub h; simp [interior] at this
  have h10C : (10 : Fin 11) ∉ C := fun h => by have := hCsub h; simp [interior] at this
  have xeq (u : Fin n) : x (outWord c u) m = ((outTrueSet c u).filter fun k : Fin 11 => k.val < m).card := by
    rw [← outBit_ofFn, x_ofFn]
    congr 1; ext k; simp [outTrueSet, and_comm]
  rw [xeq w, xeq v, hv]
  rcases row_mem_cases c hC hw with ⟨j, hjC, hwT⟩ | ⟨k, hkC, hwT⟩
  · rw [hwT]
    have h1 : ((insert j C).filter (fun k : Fin 11 => k.val < m)).card =
        (if j.val < m then 1 else 0) + (C.filter (fun k : Fin 11 => k.val < m)).card := by
      rw [Finset.filter_insert]
      split_ifs with h
      · rw [Finset.card_insert_of_notMem (by simp [hjC])]; omega
      · omega
    have h2 : ((insert 0 C).filter (fun k : Fin 11 => k.val < m)).card =
        (if (0 : Fin 11).val < m then 1 else 0) + (C.filter (fun k : Fin 11 => k.val < m)).card := by
      rw [Finset.filter_insert]
      split_ifs with h
      · rw [Finset.card_insert_of_notMem (by simp [h0C])]; omega
      · omega
    rw [h1, h2]
    have : (0 : Fin 11).val ≤ j.val := Nat.zero_le _
    split_ifs <;> omega
  · rw [hwT]
    have hk0 : k ≠ 0 := fun h => h0C (h ▸ hkC)
    have hk10 : k ≠ 10 := fun h => h10C (h ▸ hkC)
    have hrewrite : (insert (0 : Fin 11) (insert (10 : Fin 11) C)).erase k =
        insert 10 (insert 0 (C.erase k)) := by
      ext t; simp [Finset.mem_erase, Finset.mem_insert]; aesop
    rw [hrewrite]
    have h1 : ((insert 10 (insert 0 (C.erase k))).filter (fun t : Fin 11 => t.val < m)).card =
        (if (10 : Fin 11).val < m then 1 else 0) +
        ((insert 0 (C.erase k)).filter (fun t : Fin 11 => t.val < m)).card := by
      rw [Finset.filter_insert]
      split_ifs with h
      · rw [Finset.card_insert_of_notMem (by simp [h10C])]; omega
      · omega
    have h2 : ((insert 0 C).filter (fun t : Fin 11 => t.val < m)).card =
        (if k.val < m then 1 else 0) +
        ((insert 0 (C.erase k)).filter (fun t : Fin 11 => t.val < m)).card := by
      have : insert (0 : Fin 11) C = insert k (insert 0 (C.erase k)) := by
        ext t; simp [Finset.mem_insert, Finset.mem_erase]
        by_cases htk : t = k <;> simp [htk, hkC]
      rw [this, Finset.filter_insert]
      split_ifs with h
      · rw [Finset.card_insert_of_notMem (by simp [hk0])]; omega
      · omega
    rw [h1, h2]
    have : k.val ≤ (10 : Fin 11).val := by omega
    split_ifs <;> omega

private theorem x_insert_ten_le (c : Configuration n) {C : Finset (Fin 11)} (hC : C ∈ ordinaryRows)
    {u v : Fin n} (hu : inRow c C u) (hv : outTrueSet c v = insert 10 C) (m : ℕ) :
    x (outWord c v) m ≤ x (outWord c u) m := by
  classical
  have hCsub : C ⊆ interior := (Finset.mem_powersetCard.mp hC).1
  have h0C : (0 : Fin 11) ∉ C := fun h => by have := hCsub h; simp [interior] at this
  have h10C : (10 : Fin 11) ∉ C := fun h => by have := hCsub h; simp [interior] at this
  have xeq (t : Fin n) : x (outWord c t) m = ((outTrueSet c t).filter fun k : Fin 11 => k.val < m).card := by
    rw [← outBit_ofFn, x_ofFn]
    congr 1; ext k; simp [outTrueSet, and_comm]
  rw [xeq v, xeq u, hv]
  rcases row_mem_cases c hC hu with ⟨j, hjC, huT⟩ | ⟨k, hkC, huT⟩
  · rw [huT]
    have h1 : ((insert 10 C).filter (fun k : Fin 11 => k.val < m)).card =
        (if (10 : Fin 11).val < m then 1 else 0) + (C.filter (fun k : Fin 11 => k.val < m)).card := by
      rw [Finset.filter_insert]
      split_ifs with h
      · rw [Finset.card_insert_of_notMem (by simp [h10C])]; omega
      · omega
    have h2 : ((insert j C).filter (fun k : Fin 11 => k.val < m)).card =
        (if j.val < m then 1 else 0) + (C.filter (fun k : Fin 11 => k.val < m)).card := by
      rw [Finset.filter_insert]
      split_ifs with h
      · rw [Finset.card_insert_of_notMem (by simp [hjC])]; omega
      · omega
    rw [h1, h2]
    have : j.val ≤ (10 : Fin 11).val := by omega
    split_ifs <;> omega
  · rw [huT]
    have hk0 : k ≠ 0 := fun h => h0C (h ▸ hkC)
    have hk10 : k ≠ 10 := fun h => h10C (h ▸ hkC)
    have hrewrite : (insert (0 : Fin 11) (insert (10 : Fin 11) C)).erase k =
        insert 0 (insert 10 (C.erase k)) := by
      ext t; simp [Finset.mem_erase, Finset.mem_insert]; aesop
    rw [hrewrite]
    have h1 : ((insert 10 C).filter (fun t : Fin 11 => t.val < m)).card =
        (if k.val < m then 1 else 0) +
        ((insert 10 (C.erase k)).filter (fun t : Fin 11 => t.val < m)).card := by
      have : insert (10 : Fin 11) C = insert k (insert 10 (C.erase k)) := by
        ext t; simp [Finset.mem_insert, Finset.mem_erase]
        by_cases htk : t = k <;> simp [htk, hkC]
      rw [this, Finset.filter_insert]
      split_ifs with h
      · rw [Finset.card_insert_of_notMem (by simp [hk10])]; omega
      · omega
    have h2 : ((insert 0 (insert 10 (C.erase k))).filter (fun t : Fin 11 => t.val < m)).card =
        (if (0 : Fin 11).val < m then 1 else 0) +
        ((insert 10 (C.erase k)).filter (fun t : Fin 11 => t.val < m)).card := by
      rw [Finset.filter_insert]
      split_ifs with h
      · rw [Finset.card_insert_of_notMem (by simp [h0C])]; omega
      · omega
    rw [h1, h2]
    have : (0 : Fin 11).val ≤ k.val := Nat.zero_le _
    split_ifs <;> omega

/-- A middle vertex of a triple in a row is strictly internal: either internal red (`0, 10 ∉ T`)
or internal blue (`0, 10 ∈ T`). -/
theorem row_middle_internal (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {C : Finset (Fin 11)} (hC : C ∈ ordinaryRows)
    {u v w : Fin n} (uv : u < v) (vw : v < w)
    (hu : inRow c C u) (hv : inRow c C v) (hw : inRow c C w) :
    (∃ i : Fin 11, i ∈ interior ∧ i ∉ C ∧ outTrueSet c v = insert i C) ∨
    (∃ k : Fin 11, k ∈ C ∧ outTrueSet c v = (insert 0 (insert 10 C)).erase k) := by
  classical
  have adm := outWord_admissible c nc noOct
  rcases row_mem_cases c hC hv with ⟨j, hjC, hvT⟩ | hblue
  · by_cases h0 : j = 0
    · exfalso
      subst h0
      have e := adm.edge vw
      have hle := x_le_insert_zero c hC hw hvT ((outLabel c v.val w.val).1 + 6 - (outLabel c v.val w.val).2)
      have := e.source; have := e.target; omega
    · by_cases h10 : j = 10
      · exfalso
        subst h10
        have e := adm.edge uv
        have hle := x_insert_ten_le c hC hu hvT ((outLabel c u.val v.val).1 + 6 - (outLabel c u.val v.val).2)
        have := e.source; have := e.target; omega
      · left
        exact ⟨j, by simp [interior, h0, h10], hjC, hvT⟩
  · exact Or.inr hblue

/-! #### Deletion helper on a 3-point subtype `{u, v, w}` -/

private theorem triple_delete_admissible (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {u v w : Fin n} (uv : u < v) (vw : v < w)
    (p : Fin 11 → Option Bool)
    (real : ∀ (t : Fin 3) (k : Fin 11) (b : Bool), p k = some b →
      outBit c (![u, v, w] t) k = b) :
    let data : Fin 3 → Fin 11 → Bool := fun t => outBit c (![u, v, w] t)
    let W := mkSlots p data
    Admissible (· < ·)
      (fun a b d : Fin 3 => c.cup (![u, v, w] a).val (![u, v, w] b).val (![u, v, w] d).val = false)
      (fun a b d : Fin 3 => c.cup (![u, v, w] a).val (![u, v, w] b).val (![u, v, w] d).val = true)
      (shortened W) (5 - fixed W true) (6 - fixed W false)
      (fun a b => project W 6 (outLabel c (![u, v, w] a).val (![u, v, w] b).val)) := by
  intro data W
  have hmono : StrictMono (![u, v, w] : Fin 3 → Fin n) := by
    intro a b ab
    fin_cases a <;> fin_cases b <;> simp_all [lt_trans uv vw]
  have weq (t : Fin 3) : word W t = outWord c (![u, v, w] t) := by
    rw [← outBit_ofFn]
    exact word_mkSlots p data t (real t)
  have adm0 := outWord_admissible c nc noOct
  apply delete_prescribed
  refine ⟨fun t => weq t ▸ adm0.counts _, ?_, ?_, ?_⟩
  · intro a b ab
    have eq : word W = fun t => outWord c (![u, v, w] t) := funext weq
    rw [eq]
    have e := adm0.edge (hmono ab)
    exact ⟨e.xpos, e.xbound, e.ypos, e.ybound, e.source, e.target⟩
  · intro a b d ab bd turn
    exact adm0.cap_growth (hmono ab) (hmono bd) turn
  · intro a b d ab bd turn
    exact adm0.cup_growth (hmono ab) (hmono bd) turn

/-- Diagonal identity for any `Edge`: gives `y` inequalities from `x` inequalities. -/
private theorem edge_y_bounds {V : Type*} {s : V → List Bool} {A B : ℕ} {u v : V} {a b : ℕ}
    (hc : ∀ t, (s t).count true = A ∧ (s t).count false = B)
    (e : Edge s A B u v a b) :
    y (s u) (a + B - b) < b ∧ b ≤ y (s v) (a + B - b) := by
  have diag (t : V) : y (s t) (a + B - b) + (a + B - b) = x (s t) (a + B - b) + B := by
    have hlen : (s t).length = A + B := list_length_of_counts (s t) A B (hc t).1 (hc t).2
    have hle : a + B - b ≤ (s t).length := by have := e.xbound; omega
    have part : ((s t).take (a + B - b)).count false + ((s t).drop (a + B - b)).count false = B := by
      rw [← List.count_append, List.take_append_drop, (hc t).2]
    have bits (l : List Bool) : l.count true + l.count false = l.length := by
      induction l with
      | nil => rfl
      | cons z l ih => cases z <;> simp_all <;> omega
    have hb := bits ((s t).take (a + B - b))
    rw [List.length_take_of_le hle] at hb
    unfold x y
    omega
  have du := diag u; have dv := diag v
  have := e.source; have := e.target; have := e.ybound
  omega

/-- Auxiliary: if `s` has length `L`, `s.getD 0 false = true`, `s.getD (L-1) false = true`,
and `s.count true = 2`, then for `1 ≤ m ≤ L - 1`, `x s m = 1`. -/
private theorem x_eq_one_of_two_ends (s : List Bool) (L : ℕ) (hL : 2 ≤ L)
    (hlen : s.length = L) (hc : s.count true = 2)
    (h0 : s.getD 0 false = true) (hlast : s.getD (L - 1) false = true)
    (m : ℕ) (hm1 : 1 ≤ m) (hm2 : m ≤ L - 1) : x s m = 1 := by
  have hsplit : (s.take m).count true + (s.drop m).count true = 2 := by
    rw [← List.count_append, List.take_append_drop, hc]
  have hge1 : 1 ≤ (s.take m).count true := by
    have hmem : true ∈ s.take m := by
      have : (s.take m)[0]'(by simp [hlen]; omega) = true := by
        rw [List.getElem_take, ← List.getD_eq_getElem s false (by omega)]; exact h0
      rw [← this]; exact List.getElem_mem _
    exact List.count_pos_iff.mpr hmem
  have hge2 : 1 ≤ (s.drop m).count true := by
    have hmem : true ∈ s.drop m := by
      have hi : L - 1 - m < (s.drop m).length := by simp [hlen]; omega
      have : (s.drop m)[L - 1 - m]'hi = true := by
        rw [List.getElem_drop]
        have hidx : m + (L - 1 - m) = L - 1 := by omega
        simp only [hidx]
        rw [← List.getD_eq_getElem s false (by omega)]; exact hlast
      rw [← this]; exact List.getElem_mem _
    exact List.count_pos_iff.mpr hmem
  unfold x; omega

/-- Dual auxiliary: if `s` has length `L`, `s.getD 0 false = false`, `s.getD (L-1) false = false`,
and `s.count false = 2`, then for `1 ≤ m ≤ L - 1`, `y s m = 1`. -/
private theorem y_eq_one_of_two_ends (s : List Bool) (L : ℕ) (hL : 2 ≤ L)
    (hlen : s.length = L) (hc : s.count false = 2)
    (h0 : s.getD 0 false = false) (hlast : s.getD (L - 1) false = false)
    (m : ℕ) (hm1 : 1 ≤ m) (hm2 : m ≤ L - 1) : y s m = 1 := by
  have hsplit : (s.take m).count false + (s.drop m).count false = 2 := by
    rw [← List.count_append, List.take_append_drop, hc]
  have hge1 : 1 ≤ (s.take m).count false := by
    have hmem : false ∈ s.take m := by
      have : (s.take m)[0]'(by simp [hlen]; omega) = false := by
        rw [List.getElem_take, ← List.getD_eq_getElem s false (by omega)]; exact h0
      rw [← this]; exact List.getElem_mem _
    exact List.count_pos_iff.mpr hmem
  have hge2 : 1 ≤ (s.drop m).count false := by
    have hmem : false ∈ s.drop m := by
      have hi : L - 1 - m < (s.drop m).length := by simp [hlen]; omega
      have : (s.drop m)[L - 1 - m]'hi = false := by
        rw [List.getElem_drop]
        have hidx : m + (L - 1 - m) = L - 1 := by omega
        simp only [hidx]
        rw [← List.getD_eq_getElem s false (by omega)]; exact hlast
      rw [← this]; exact List.getElem_mem _
    exact List.count_pos_iff.mpr hmem
  unfold y; omega

private theorem shortened_ends_kept {V : Type*} (p : Fin 11 → Option Bool) (data : V → Fin 11 → Bool)
    (hp0 : p 0 = none) (hp10 : p 10 = none) (t : V) :
    let s := shortened (mkSlots p data) t
    s.getD 0 false = data t 0 ∧ s.getD (s.length - 1) false = data t 10 := by
  intro s
  have hfirst : s.getD 0 false = data t 0 := by
    simp [s, shortened, mkSlots, List.ofFn_succ, hp0, mkSlot, Slot.retain]
  have hlast : s.getD (s.length - 1) false = data t 10 := by
    have hsnoc : mkSlots p data =
        List.ofFn (fun k : Fin 10 => mkSlot (p k.castSucc) (fun v => data v k.castSucc)) ++
        [mkSlot (p 10) (fun v => data v 10)] := by
      simp [mkSlots]
    have hs : s = (List.ofFn (fun k : Fin 10 => mkSlot (p k.castSucc) (fun v => data v k.castSucc))).filterMap
        (Slot.retain t) ++ [data t 10] := by
      rw [show s = (mkSlots p data).filterMap (Slot.retain t) from rfl, hsnoc, List.filterMap_append]
      simp [hp10, mkSlot, Slot.retain]
    rw [hs]
    set pref := (List.ofFn (fun k : Fin 10 => mkSlot (p k.castSucc) (fun v => data v k.castSucc))).filterMap (Slot.retain t)
    rw [List.length_append, List.length_singleton, Nat.add_sub_cancel]
    rw [List.getD_eq_getElem _ _ (by simp)]
    simp [List.getElem_append_right]
  exact ⟨hfirst, hlast⟩

/-- Helper to evaluate `x` on a `shortened` word of a kept-index Finset when `0` and `10` are kept. -/
private theorem shortened_head_tail_counts {V : Type*} (p : Fin 11 → Option Bool)
    (data : V → Fin 11 → Bool) (t : V) (m : ℕ) :
    let W := mkSlots p data
    x (shortened W t) m ≤ m := by
  intro W
  unfold x
  exact (List.count_le_length).trans (List.length_take_le _ _)

/-- Exact `x` count on a shortened list whose ONLY `false`s are at index `0` and `L-1`:
for `1 ≤ m ≤ L - 1`, `x s m = m - 1`. -/
private theorem x_of_two_false_ends (s : List Bool) (L : ℕ) (hL : 2 ≤ L)
    (hlen : s.length = L) (hc : s.count false = 2)
    (h0 : s.getD 0 false = false) (hlast : s.getD (L - 1) false = false)
    (m : ℕ) (hm1 : 1 ≤ m) (hm2 : m ≤ L - 1) : x s m = m - 1 := by
  have hy := y_eq_one_of_two_ends s L hL hlen hc h0 hlast m hm1 hm2
  have part : (s.take m).count false + (s.drop m).count false = 2 := by
    rw [← List.count_append, List.take_append_drop, hc]
  have bits (l : List Bool) : l.count true + l.count false = l.length := by
    induction l with
    | nil => rfl
    | cons a l ih => cases a <;> simp_all <;> omega
  have hb := bits (s.take m)
  rw [List.length_take_of_le (by omega)] at hb
  unfold x y at *
  omega

/-- Dual: exact `y` count on a shortened list whose ONLY `true`s are at index `0` and `L-1`:
for `1 ≤ m ≤ L - 1`, `y s m = L - m - 1`. -/
private theorem y_of_two_true_ends (s : List Bool) (L : ℕ) (hL : 2 ≤ L)
    (hlen : s.length = L) (hc : s.count true = 2)
    (h0 : s.getD 0 false = true) (hlast : s.getD (L - 1) false = true)
    (m : ℕ) (hm1 : 1 ≤ m) (hm2 : m ≤ L - 1) : y s m = L - m - 1 := by
  have hx := x_eq_one_of_two_ends s L hL hlen hc h0 hlast m hm1 hm2
  have part : (s.take m).count true + (s.drop m).count true = 2 := by
    rw [← List.count_append, List.take_append_drop, hc]
  have bits (l : List Bool) : l.count true + l.count false = l.length := by
    induction l with
    | nil => rfl
    | cons a l ih => cases a <;> simp_all <;> omega
  have hb := bits (s.drop m)
  rw [List.length_drop, hlen] at hb
  unfold x y at *
  omega

/-- Key inequality for a list `s` with `s.getD p false = false`:
if `x s m = m`, then `m ≤ p`; and if `x s m < m - 1` when `s` has at most 2 `false`s
(one of them at `p`), then `p < m`. Let's state the clean exact version via `List.getElem`. -/
private theorem pos_le_of_x_eq (s : List Bool) (p m : ℕ) (hp : p < s.length)
    (hs : s[p] = false) (hx : x s m = m) : m ≤ p := by
  by_contra hlt
  have hpm : p < m := by omega
  have hmem : false ∈ s.take m := by
    have hi : p < (s.take m).length := by simp; omega
    have : (s.take m)[p]'hi = false := by rw [List.getElem_take]; exact hs
    rw [← this]; exact List.getElem_mem _
  have hf : 1 ≤ (s.take m).count false := List.count_pos_iff.mpr hmem
  have bits (l : List Bool) : l.count true + l.count false = l.length := by
    induction l with
    | nil => rfl
    | cons a l ih => cases a <;> simp_all <;> omega
  have hb := bits (s.take m)
  have hle := List.length_take_le m s
  unfold x at hx; omega

private theorem pos_lt_of_x_lt (s : List Bool) (p m : ℕ) (hp : p < s.length)
    (hs : s[p] = false) (hcnt : s.count false = 2) (hml : m ≤ s.length)
    (hx : x s m < m - 1) : p < m := by
  by_contra hge
  have hmp : m ≤ p := by omega
  have hmem : false ∈ s.drop m := by
    have hi : p - m < (s.drop m).length := by simp; omega
    have : (s.drop m)[p - m]'hi = false := by
      rw [List.getElem_drop]; simp only [Nat.add_sub_cancel' hmp]; exact hs
    rw [← this]; exact List.getElem_mem _
  have hf_drop : 1 ≤ (s.drop m).count false := List.count_pos_iff.mpr hmem
  have part : (s.take m).count false + (s.drop m).count false = 2 := by
    rw [← List.count_append, List.take_append_drop, hcnt]
  have bits (l : List Bool) : l.count true + l.count false = l.length := by
    induction l with
    | nil => rfl
    | cons a l ih => cases a <;> simp_all <;> omega
  have hb := bits (s.take m)
  rw [List.length_take_of_le hml] at hb
  unfold x at hx; omega

/-- Dual for `y` and `true` at position `p`: -/
private theorem lt_pos_of_y_eq (s : List Bool) (p m : ℕ) (hp : p < s.length)
    (hs : s[p] = true) (hy : y s m = s.length - m) : p < m := by
  by_contra hge
  have hmp : m ≤ p := by omega
  have hmem : true ∈ s.drop m := by
    have hi : p - m < (s.drop m).length := by simp; omega
    have : (s.drop m)[p - m]'hi = true := by
      rw [List.getElem_drop]; simp only [Nat.add_sub_cancel' hmp]; exact hs
    rw [← this]; exact List.getElem_mem _
  have ht : 1 ≤ (s.drop m).count true := List.count_pos_iff.mpr hmem
  have bits (l : List Bool) : l.count true + l.count false = l.length := by
    induction l with
    | nil => rfl
    | cons a l ih => cases a <;> simp_all <;> omega
  have hb := bits (s.drop m)
  rw [List.length_drop] at hb
  unfold y at hy; omega

private theorem le_pos_of_y_lt (s : List Bool) (p m : ℕ) (hp : p < s.length)
    (hs : s[p] = true) (hcnt : s.count true = 2) (hml : m ≤ s.length)
    (hy : y s m < s.length - m - 1) : m ≤ p := by
  by_contra hlt
  have hpm : p < m := by omega
  have hmem : true ∈ s.take m := by
    have hi : p < (s.take m).length := by simp; omega
    have : (s.take m)[p]'hi = true := by rw [List.getElem_take]; exact hs
    rw [← this]; exact List.getElem_mem _
  have ht_take : 1 ≤ (s.take m).count true := List.count_pos_iff.mpr hmem
  have part : (s.take m).count true + (s.drop m).count true = 2 := by
    rw [← List.count_append, List.take_append_drop, hcnt]
  have bits (l : List Bool) : l.count true + l.count false = l.length := by
    induction l with
    | nil => rfl
    | cons a l ih => cases a <;> simp_all <;> omega
  have hb := bits (s.drop m)
  rw [List.length_drop] at hb
  unfold y at hy; omega

/-- Position of a kept index `idx : Fin 11` inside `shortened (mkSlots p data) t`. -/
private theorem shortened_getElem_of_kept {V : Type*} (p : Fin 11 → Option Bool)
    (data : V → Fin 11 → Bool) (idx : Fin 11) (hk : p idx = none) (t : V) :
    let pos := cut (mkSlots p data) idx.val
    ∃ hpos : pos < (shortened (mkSlots p data) t).length,
      (shortened (mkSlots p data) t)[pos]'hpos = data t idx := by
  have haux : ∀ (N : ℕ) (p : Fin N → Option Bool) (d : V → Fin N → Bool) (idx : Fin N),
      p idx = none →
      let pos := cut (mkSlots p d) idx.val
      ∃ hpos : pos < (shortened (mkSlots p d) t).length,
        (shortened (mkSlots p d) t)[pos]'hpos = d t idx := by
    intro N
    induction N with
    | zero => intro _ _ idx; exact idx.elim0
    | succ N ih =>
      intro p d idx
      refine Fin.cases ?_ ?_ idx
      · intro hk
        simp only [Fin.val_zero, cut, List.take_zero, List.countP_nil, mkSlots, List.ofFn_succ,
          hk, mkSlot, shortened, List.filterMap_cons, Slot.retain]
        exact ⟨Nat.zero_lt_succ _, rfl⟩
      · intro j hk
        cases hp0 : p 0 with
        | some b =>
          simp only [Fin.val_succ, cut, mkSlots, List.ofFn_succ, hp0, mkSlot, List.take_succ_cons,
            List.countP_cons, Slot.isKept, Bool.false_eq_true, ↓reduceIte, Nat.add_zero,
            shortened, List.filterMap_cons, Slot.retain]
          exact ih (fun k => p k.succ) (fun v k => d v k.succ) j hk
        | none =>
          obtain ⟨hpos, heq⟩ := ih (fun k => p k.succ) (fun v k => d v k.succ) j hk
          simp only [Fin.val_succ, cut, mkSlots, List.ofFn_succ, hp0, mkSlot, List.take_succ_cons,
            List.countP_cons, Slot.isKept, ↓reduceIte, shortened, List.filterMap_cons, Slot.retain]
          refine ⟨Nat.succ_lt_succ hpos, ?_⟩
          simpa using heq
  exact haux 11 p data idx hk

/-! #### The Middle-Vertex Triple Color Theorem for Shifted Ordinary Rows -/

private theorem outBit_eq_true_iff (c : Configuration n) (v : Fin n) (k : Fin 11) :
    outBit c v k = true ↔ k ∈ outTrueSet c v := by
  classical simp [outTrueSet]

private theorem outBit_eq_false_iff (c : Configuration n) (v : Fin n) (k : Fin 11) :
    outBit c v k = false ↔ k ∉ outTrueSet c v := by
  classical
  cases h : outBit c v k <;> simp [outTrueSet, h]

/-- If the middle vertex `v` of `u < v < w` in `rowSet c C` is internal RED (`C ⊂ T(v)`),
then `c.cup u v w = true`. -/
theorem row_triple_red (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {C : Finset (Fin 11)} (hC : C ∈ ordinaryRows)
    {u v w : Fin n} (uv : u < v) (vw : v < w)
    (hu : inRow c C u) (hw : inRow c C w)
    {i : Fin 11} (hiInt : i ∈ interior) (hiC : i ∉ C) (hvT : outTrueSet c v = insert i C) :
    c.cup u.val v.val w.val = true := by
  classical
  have hCsub : C ⊆ interior := (Finset.mem_powersetCard.mp hC).1
  have hCcard : C.card = 4 := (Finset.mem_powersetCard.mp hC).2
  have h0C : (0 : Fin 11) ∉ C := fun h => by have := hCsub h; simp [interior] at this
  have h10C : (10 : Fin 11) ∉ C := fun h => by have := hCsub h; simp [interior] at this
  have hi0 : i ≠ 0 := by intro h; subst h; simp [interior] at hiInt
  have hi10 : i ≠ 10 := by intro h; subst h; simp [interior] at hiInt
  by_contra hnot
  have hcap : c.cup u.val v.val w.val = false := by
    cases h : c.cup u.val v.val w.val <;> simp_all
  rcases row_mem_cases c hC hu with ⟨ju, hjuC, huT⟩ | ⟨ku, hkuC, huT⟩
  · rcases row_mem_cases c hC hw with ⟨jw, hjwC, hwT⟩ | ⟨kw, hkwC, hwT⟩
    · -- Case 1: u, v, w all contain C (4 fixed trues -> A' = 1)
      let p : Fin 11 → Option Bool := fun k => if k ∈ C then some true else none
      have real : ∀ (t : Fin 3) (k : Fin 11) (b : Bool), p k = some b →
          outBit c (![u, v, w] t) k = b := by
        intro t k b hk
        by_cases hkC : k ∈ C
        · simp only [p, hkC, ite_true, Option.some.injEq] at hk; subst hk
          fin_cases t <;> rw [outBit_eq_true_iff] <;> simp [huT, hvT, hwT, hkC]
        · simp [p, hkC] at hk
      have adm := triple_delete_admissible c nc noOct uv vw p real
      have fT : fixed (mkSlots p (fun t => outBit c (![u, v, w] t))) true = 4 := by
        rw [fixed_mkSlots]
        have : ∀ k : Fin 11, (if p k = some true then 1 else 0) = if k ∈ C then 1 else 0 := by
          intro k; by_cases hk : k ∈ C <;> simp [p, hk]
        simp [this, hCcard]
      have e1 := adm.edge (show (0 : Fin 3) < 1 by decide)
      have e2 := adm.edge (show (1 : Fin 3) < 2 by decide)
      have g := adm.cap_growth (show (0 : Fin 3) < 1 by decide) (show (1 : Fin 3) < 2 by decide) hcap
      have := e1.xpos; have := e2.xbound; rw [fT] at this; omega
    · -- Case 2: u, v contain C; w is internal blue missing kw ∈ C (delete C \ {kw} -> A' = 2, a2 = 1)
      let D := C.erase kw
      let p : Fin 11 → Option Bool := fun k => if k ∈ D then some true else none
      have hDcard : D.card = 3 := by rw [Finset.card_erase_of_mem hkwC, hCcard]
      have real : ∀ (t : Fin 3) (k : Fin 11) (b : Bool), p k = some b →
          outBit c (![u, v, w] t) k = b := by
        intro t k b hk
        by_cases hkD : k ∈ D
        · simp only [p, hkD, ite_true, Option.some.injEq] at hk; subst hk
          have hkC := Finset.mem_of_mem_erase hkD
          have hne := Finset.ne_of_mem_erase hkD
          fin_cases t <;> rw [outBit_eq_true_iff] <;> simp [huT, hvT, hwT, hkC, hne]
        · simp [p, hkD] at hk
      have adm := triple_delete_admissible c nc noOct uv vw p real
      set W := mkSlots p (fun t => outBit c (![u, v, w] t))
      have fT : fixed W true = 3 := by
        rw [fixed_mkSlots]
        have : ∀ k : Fin 11, (if p k = some true then 1 else 0) = if k ∈ D then 1 else 0 := by
          intro k; by_cases hk : k ∈ D <;> simp [p, hk]
        simp [this, hDcard]
      have fF : fixed W false = 0 := by
        rw [fixed_mkSlots]
        have : ∀ k : Fin 11, (if p k = some false then 1 else 0) = 0 := by
          intro k; by_cases hk : k ∈ D <;> simp [p, hk]
        simp [this]
      have hp0 : p 0 = none := by simp [p, D, h0C]
      have hp10 : p 10 = none := by simp [p, D, h10C]
      have ends := shortened_ends_kept p (fun t => outBit c (![u, v, w] t)) hp0 hp10 2
      have hcnt2 := adm.counts 2
      rw [fT, fF] at hcnt2
      have hlen2 : (shortened W 2).length = 8 := list_length_of_counts _ 2 6 hcnt2.1 hcnt2.2
      have hw0 : outBit c w 0 = true := (outBit_eq_true_iff c w 0).mpr (by
        rw [hwT]; exact Finset.mem_erase.mpr ⟨fun h => h0C (h ▸ hkwC), Finset.mem_insert_self _ _⟩)
      have hw10 : outBit c w 10 = true := (outBit_eq_true_iff c w 10).mpr (by
        rw [hwT]; exact Finset.mem_erase.mpr ⟨fun h => h10C (h ▸ hkwC),
          Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)⟩)
      have e1 := adm.edge (show (0 : Fin 3) < 1 by decide)
      have e2 := adm.edge (show (1 : Fin 3) < 2 by decide)
      have g := adm.cap_growth (show (0 : Fin 3) < 1 by decide) (show (1 : Fin 3) < 2 by decide) hcap
      have ha1 := e1.xpos; have ha2 := e2.xpos; have hA2 := e2.xbound; have hb2 := e2.ypos; have hB2 := e2.ybound
      change 0 < (project W 6 (outLabel c u.val v.val)).1 at ha1
      change 0 < (project W 6 (outLabel c v.val w.val)).1 at ha2
      change (project W 6 (outLabel c v.val w.val)).1 ≤ 5 - fixed W true at hA2
      change 0 < (project W 6 (outLabel c v.val w.val)).2 at hb2
      change (project W 6 (outLabel c v.val w.val)).2 ≤ 6 - fixed W false at hB2
      change (project W 6 (outLabel c u.val v.val)).1 < (project W 6 (outLabel c v.val w.val)).1 at g
      rw [fT] at hA2; rw [fF] at hB2
      let m2 := (project W 6 (outLabel c v.val w.val)).1 + (6 - fixed W false) - (project W 6 (outLabel c v.val w.val)).2
      have hm2_1 : 1 ≤ m2 := by dsimp [m2]; omega
      have hm2_2 : m2 ≤ 7 := by dsimp [m2]; omega
      have hx2 := x_eq_one_of_two_ends (shortened W 2) 8 (by omega) hlen2 hcnt2.1
        (by simpa [W] using ends.1.trans hw0) (by simpa [W, hlen2] using ends.2.trans hw10) m2 hm2_1 hm2_2
      have ht2 := e2.target
      change (project W 6 (outLabel c v.val w.val)).1 ≤ x (shortened W 2) m2 at ht2
      omega
  · rcases row_mem_cases c hC hw with ⟨jw, hjwC, hwT⟩ | ⟨kw, hkwC, hwT⟩
    · -- Case 3: u is internal blue missing ku ∈ C; v, w contain C (delete C \ {ku} -> A' = 2, a1 = 2)
      let D := C.erase ku
      let p : Fin 11 → Option Bool := fun k => if k ∈ D then some true else none
      have hDcard : D.card = 3 := by rw [Finset.card_erase_of_mem hkuC, hCcard]
      have real : ∀ (t : Fin 3) (k : Fin 11) (b : Bool), p k = some b →
          outBit c (![u, v, w] t) k = b := by
        intro t k b hk
        by_cases hkD : k ∈ D
        · simp only [p, hkD, ite_true, Option.some.injEq] at hk; subst hk
          have hkC := Finset.mem_of_mem_erase hkD
          have hne := Finset.ne_of_mem_erase hkD
          fin_cases t <;> rw [outBit_eq_true_iff] <;> simp [huT, hvT, hwT, hkC, hne]
        · simp [p, hkD] at hk
      have adm := triple_delete_admissible c nc noOct uv vw p real
      set W := mkSlots p (fun t => outBit c (![u, v, w] t))
      have fT : fixed W true = 3 := by
        rw [fixed_mkSlots]
        have : ∀ k : Fin 11, (if p k = some true then 1 else 0) = if k ∈ D then 1 else 0 := by
          intro k; by_cases hk : k ∈ D <;> simp [p, hk]
        simp [this, hDcard]
      have fF : fixed W false = 0 := by
        rw [fixed_mkSlots]
        have : ∀ k : Fin 11, (if p k = some false then 1 else 0) = 0 := by
          intro k; by_cases hk : k ∈ D <;> simp [p, hk]
        simp [this]
      have hp0 : p 0 = none := by simp [p, D, h0C]
      have hp10 : p 10 = none := by simp [p, D, h10C]
      have ends := shortened_ends_kept p (fun t => outBit c (![u, v, w] t)) hp0 hp10 0
      have hcnt0 := adm.counts 0
      rw [fT, fF] at hcnt0
      have hlen0 : (shortened W 0).length = 8 := list_length_of_counts _ 2 6 hcnt0.1 hcnt0.2
      have hu0 : outBit c u 0 = true := (outBit_eq_true_iff c u 0).mpr (by
        rw [huT]; exact Finset.mem_erase.mpr ⟨fun h => h0C (h ▸ hkuC), Finset.mem_insert_self _ _⟩)
      have hu10 : outBit c u 10 = true := (outBit_eq_true_iff c u 10).mpr (by
        rw [huT]; exact Finset.mem_erase.mpr ⟨fun h => h10C (h ▸ hkuC),
          Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)⟩)
      have e1 := adm.edge (show (0 : Fin 3) < 1 by decide)
      have e2 := adm.edge (show (1 : Fin 3) < 2 by decide)
      have g := adm.cap_growth (show (0 : Fin 3) < 1 by decide) (show (1 : Fin 3) < 2 by decide) hcap
      have ha1 := e1.xpos; have hA1 := e1.xbound; have hb1 := e1.ypos; have hB1 := e1.ybound; have hA2 := e2.xbound
      change 0 < (project W 6 (outLabel c u.val v.val)).1 at ha1
      change (project W 6 (outLabel c u.val v.val)).1 ≤ 5 - fixed W true at hA1
      change 0 < (project W 6 (outLabel c u.val v.val)).2 at hb1
      change (project W 6 (outLabel c u.val v.val)).2 ≤ 6 - fixed W false at hB1
      change (project W 6 (outLabel c v.val w.val)).1 ≤ 5 - fixed W true at hA2
      change (project W 6 (outLabel c u.val v.val)).1 < (project W 6 (outLabel c v.val w.val)).1 at g
      rw [fT] at hA1 hA2; rw [fF] at hB1
      let m1 := (project W 6 (outLabel c u.val v.val)).1 + (6 - fixed W false) - (project W 6 (outLabel c u.val v.val)).2
      have hm1_1 : 1 ≤ m1 := by dsimp [m1]; omega
      have hm1_2 : m1 ≤ 7 := by dsimp [m1]; omega
      have hx0 := x_eq_one_of_two_ends (shortened W 0) 8 (by omega) hlen0 hcnt0.1
        (by simpa [W] using ends.1.trans hu0) (by simpa [W, hlen0] using ends.2.trans hu10) m1 hm1_1 hm1_2
      have hs1 := e1.source
      change x (shortened W 0) m1 < (project W 6 (outLabel c u.val v.val)).1 at hs1
      omega
    · -- Case 4: BOTH u and w are internal blue; v is internal red C ∪ {i}.
      -- Delete F = interior \ (insert i C) (4 fixed falses -> 5 × 2 rectangle, length 7).
      let F := interior \ insert i C
      let p : Fin 11 → Option Bool := fun k => if k ∈ F then some false else none
      have hFcard : F.card = 4 := by
        have hsub : insert i C ⊆ interior := Finset.insert_subset hiInt hCsub
        rw [Finset.card_sdiff_of_subset hsub, interior_card, Finset.card_insert_of_notMem hiC, hCcard]
      have real : ∀ (t : Fin 3) (k : Fin 11) (b : Bool), p k = some b →
          outBit c (![u, v, w] t) k = b := by
        intro t k b hk
        by_cases hkF : k ∈ F
        · simp only [p, hkF, ite_true, Option.some.injEq] at hk; subst hk
          have hkInt := (Finset.mem_sdiff.mp hkF).1
          have hkNot := (Finset.mem_sdiff.mp hkF).2
          have hk0 : k ≠ 0 := fun h => by subst h; simp [interior] at hkInt
          have hk10 : k ≠ 10 := fun h => by subst h; simp [interior] at hkInt
          have hkC : k ∉ C := fun h => hkNot (Finset.mem_insert_of_mem h)
          fin_cases t <;> rw [outBit_eq_false_iff]
          · change k ∉ outTrueSet c u; rw [huT]; simp [hk0, hk10, hkC]
          · change k ∉ outTrueSet c v; rw [hvT]; exact hkNot
          · change k ∉ outTrueSet c w; rw [hwT]; simp [hk0, hk10, hkC]
        · simp [p, hkF] at hk
      have adm := triple_delete_admissible c nc noOct uv vw p real
      set W := mkSlots p (fun t => outBit c (![u, v, w] t))
      have fT : fixed W true = 0 := by
        rw [fixed_mkSlots]
        have : ∀ k : Fin 11, (if p k = some true then 1 else 0) = 0 := by
          intro k; by_cases hk : k ∈ F <;> simp [p, hk]
        simp [this]
      have fF : fixed W false = 4 := by
        rw [fixed_mkSlots]
        have : ∀ k : Fin 11, (if p k = some false then 1 else 0) = if k ∈ F then 1 else 0 := by
          intro k; by_cases hk : k ∈ F <;> simp [p, hk]
        simp [this, hFcard]
      have hp0 : p 0 = none := by simp [p, F, interior]
      have hp10 : p 10 = none := by simp [p, F, interior]
      have hpi : p i = none := by simp [p, F]
      have ends1 := shortened_ends_kept p (fun t => outBit c (![u, v, w] t)) hp0 hp10 1
      have hcnt0 := adm.counts 0; have hcnt1 := adm.counts 1; have hcnt2 := adm.counts 2
      rw [fT, fF] at hcnt0 hcnt1 hcnt2
      have hlen0 : (shortened W 0).length = 7 := list_length_of_counts _ 5 2 hcnt0.1 hcnt0.2
      have hlen1 : (shortened W 1).length = 7 := list_length_of_counts _ 5 2 hcnt1.1 hcnt1.2
      have hlen2 : (shortened W 2).length = 7 := list_length_of_counts _ 5 2 hcnt2.1 hcnt2.2
      have hv0 : outBit c v 0 = false := (outBit_eq_false_iff c v 0).mpr (by rw [hvT]; simp [hi0.symm, h0C])
      have hv10 : outBit c v 10 = false := (outBit_eq_false_iff c v 10).mpr (by rw [hvT]; simp [hi10.symm, h10C])
      have hui : outBit c u i = false := (outBit_eq_false_iff c u i).mpr (by rw [huT]; simp [hi0, hi10, hiC])
      have hwi : outBit c w i = false := (outBit_eq_false_iff c w i).mpr (by rw [hwT]; simp [hi0, hi10, hiC])
      obtain ⟨hpos0, hget0⟩ := shortened_getElem_of_kept p (fun t => outBit c (![u, v, w] t)) i hpi 0
      obtain ⟨hpos2, hget2⟩ := shortened_getElem_of_kept p (fun t => outBit c (![u, v, w] t)) i hpi 2
      let pos := cut W i.val
      have e1 := adm.edge (show (0 : Fin 3) < 1 by decide)
      have e2 := adm.edge (show (1 : Fin 3) < 2 by decide)
      have g := adm.cap_growth (show (0 : Fin 3) < 1 by decide) (show (1 : Fin 3) < 2 by decide) hcap
      have ey1 := edge_y_bounds adm.counts e1
      have ey2 := edge_y_bounds adm.counts e2
      set a1 := (project W 6 (outLabel c u.val v.val)).1
      set b1 := (project W 6 (outLabel c u.val v.val)).2
      set a2 := (project W 6 (outLabel c v.val w.val)).1
      set b2 := (project W 6 (outLabel c v.val w.val)).2
      have ha1 : 0 < a1 := e1.xpos; have hA1 : a1 ≤ 5 - fixed W true := e1.xbound
      have hb1 : 0 < b1 := e1.ypos; have hB1 : b1 ≤ 6 - fixed W false := e1.ybound
      have ha2 : 0 < a2 := e2.xpos; have hA2 : a2 ≤ 5 - fixed W true := e2.xbound
      have hb2 : 0 < b2 := e2.ypos; have hB2 : b2 ≤ 6 - fixed W false := e2.ybound
      have hg : a1 < a2 := g
      rw [fT] at hA1 hA2; rw [fF] at hB1 hB2
      let m1 := a1 + (6 - fixed W false) - b1
      let m2 := a2 + (6 - fixed W false) - b2
      have hm1_1 : 1 ≤ m1 := by dsimp [m1]; omega
      have hm1_2 : m1 ≤ 6 := by dsimp [m1]; omega
      have hm2_1 : 1 ≤ m2 := by dsimp [m2]; omega
      have hm2_2 : m2 ≤ 6 := by dsimp [m2]; omega
      have hyv1 := y_eq_one_of_two_ends (shortened W 1) 7 (by omega) hlen1 hcnt1.2
        (by simpa [W] using ends1.1.trans hv0) (by simpa [W, hlen1] using ends1.2.trans hv10) m1 hm1_1 hm1_2
      have hyv2 := y_eq_one_of_two_ends (shortened W 1) 7 (by omega) hlen1 hcnt1.2
        (by simpa [W] using ends1.1.trans hv0) (by simpa [W, hlen1] using ends1.2.trans hv10) m2 hm2_1 hm2_2
      have hb1_eq : b1 = 1 := by have := ey1.2; change b1 ≤ y (shortened W 1) m1 at this; omega
      have hb2_eq : b2 = 2 := by have := ey2.1; change y (shortened W 1) m2 < b2 at this; omega
      have hm1_eq : m1 = a1 + 1 := by dsimp [m1]; omega
      have hm2_eq : m2 = a2 := by dsimp [m2]; omega
      have hx0_lt : x (shortened W 0) m1 < m1 - 1 := by
        have := e1.source; change x (shortened W 0) m1 < a1 at this; omega
      have hpos_lt : pos < m1 :=
        pos_lt_of_x_lt (shortened W 0) pos m1 hpos0 (by simpa [W, pos] using hget0.trans hui)
          hcnt0.2 (by omega) hx0_lt
      have hx2_eq : x (shortened W 2) m2 = m2 := by
        have h1 : m2 ≤ x (shortened W 2) m2 := by
          have := e2.target; change a2 ≤ x (shortened W 2) m2 at this; omega
        have h2 : x (shortened W 2) m2 ≤ m2 := shortened_head_tail_counts p _ 2 m2
        omega
      have hm2_le : m2 ≤ pos :=
        pos_le_of_x_eq (shortened W 2) pos m2 hpos2 (by simpa [W, pos] using hget2.trans hwi) hx2_eq
      omega

/-- Dual: if the middle vertex `v` of `u < v < w` in `rowSet c C` is internal BLUE
(`T(v) = (C ∪ {0, 10}) \ {k}`), then `c.cup u v w = false`. -/
theorem row_triple_blue (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {C : Finset (Fin 11)} (hC : C ∈ ordinaryRows)
    {u v w : Fin n} (uv : u < v) (vw : v < w)
    (hu : inRow c C u) (hw : inRow c C w)
    {k : Fin 11} (hkC : k ∈ C) (hvT : outTrueSet c v = (insert 0 (insert 10 C)).erase k) :
    c.cup u.val v.val w.val = false := by
  classical
  have hCsub : C ⊆ interior := (Finset.mem_powersetCard.mp hC).1
  have hCcard : C.card = 4 := (Finset.mem_powersetCard.mp hC).2
  have h0C : (0 : Fin 11) ∉ C := fun h => by have := hCsub h; simp [interior] at this
  have h10C : (10 : Fin 11) ∉ C := fun h => by have := hCsub h; simp [interior] at this
  have hk0 : k ≠ 0 := fun h => h0C (h ▸ hkC)
  have hk10 : k ≠ 10 := fun h => h10C (h ▸ hkC)
  by_contra hnot
  have hcup : c.cup u.val v.val w.val = true := by
    cases h : c.cup u.val v.val w.val <;> simp_all
  -- Split u, w into whether they are internal red (with 0, 10 ∉ T) or in B_C (T ⊆ C ∪ {0, 10}).
  have mem_split (t : Fin n) (ht : inRow c C t) :
      outTrueSet c t ⊆ insert 0 (insert 10 C) ∨
      ∃ j : Fin 11, j ∈ interior ∧ j ∉ C ∧ outTrueSet c t = insert j C := by
    rcases row_mem_cases c hC ht with ⟨j, hjC, htT⟩ | ⟨kt, hktC, htT⟩
    · by_cases h0 : j = 0
      · left; subst h0; rw [htT]; intro x hx; rcases Finset.mem_insert.mp hx with rfl | hxC
        · exact Finset.mem_insert_self _ _
        · exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hxC)
      · by_cases h10 : j = 10
        · left; subst h10; rw [htT]; intro x hx; rcases Finset.mem_insert.mp hx with rfl | hxC
          · exact Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
          · exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hxC)
        · right; exact ⟨j, by simp [interior, h0, h10], hjC, htT⟩
    · left; rw [htT]; exact Finset.erase_subset _ _
  rcases mem_split u hu with huB | ⟨iu, hiuInt, hiuC, huT⟩
  · rcases mem_split w hw with hwB | ⟨iw, hiwInt, hiwC, hwT⟩
    · -- Case 1: u, v, w all in B_C (delete interior \ C, 5 fixed falses -> B' = 1)
      let F := interior \ C
      let p : Fin 11 → Option Bool := fun t => if t ∈ F then some false else none
      have hFcard : F.card = 5 := by rw [Finset.card_sdiff_of_subset hCsub, interior_card, hCcard]
      have real : ∀ (t : Fin 3) (x : Fin 11) (b : Bool), p x = some b →
          outBit c (![u, v, w] t) x = b := by
        intro t x b hx
        by_cases hxF : x ∈ F
        · simp only [p, hxF, ite_true, Option.some.injEq] at hx; subst hx
          have hxInt := (Finset.mem_sdiff.mp hxF).1
          have hxC := (Finset.mem_sdiff.mp hxF).2
          have hx0 : x ≠ 0 := fun h => by subst h; simp [interior] at hxInt
          have hx10 : x ≠ 10 := fun h => by subst h; simp [interior] at hxInt
          have hnotH : x ∉ insert (0 : Fin 11) (insert (10 : Fin 11) C) := by simp [hx0, hx10, hxC]
          fin_cases t <;> rw [outBit_eq_false_iff]
          · change x ∉ outTrueSet c u; exact fun h => hnotH (huB h)
          · change x ∉ outTrueSet c v; rw [hvT]; exact fun h => hnotH (Finset.mem_of_mem_erase h)
          · change x ∉ outTrueSet c w; exact fun h => hnotH (hwB h)
        · simp [p, hxF] at hx
      have adm := triple_delete_admissible c nc noOct uv vw p real
      have fF : fixed (mkSlots p (fun t => outBit c (![u, v, w] t))) false = 5 := by
        rw [fixed_mkSlots]
        have : ∀ x : Fin 11, (if p x = some false then 1 else 0) = if x ∈ F then 1 else 0 := by
          intro x; by_cases hx : x ∈ F <;> simp [p, hx]
        simp [this, hFcard]
      have e1 := adm.edge (show (0 : Fin 3) < 1 by decide)
      have e2 := adm.edge (show (1 : Fin 3) < 2 by decide)
      have g := adm.cup_growth (show (0 : Fin 3) < 1 by decide) (show (1 : Fin 3) < 2 by decide) hcup
      have := e1.ypos; have := e2.ybound; rw [fF] at this; omega
    · -- Case 2: u, v ∈ B_C; w is internal red C ∪ {iw} (delete interior \ (insert iw C) -> B' = 2, b2 = 1)
      let F := interior \ insert iw C
      let p : Fin 11 → Option Bool := fun x => if x ∈ F then some false else none
      have hFcard : F.card = 4 := by
        rw [Finset.card_sdiff_of_subset (Finset.insert_subset hiwInt hCsub), interior_card,
          Finset.card_insert_of_notMem hiwC, hCcard]
      have hiw0 : iw ≠ 0 := fun h => by subst h; simp [interior] at hiwInt
      have hiw10 : iw ≠ 10 := fun h => by subst h; simp [interior] at hiwInt
      have real : ∀ (t : Fin 3) (x : Fin 11) (b : Bool), p x = some b →
          outBit c (![u, v, w] t) x = b := by
        intro t x b hx
        by_cases hxF : x ∈ F
        · simp only [p, hxF, ite_true, Option.some.injEq] at hx; subst hx
          have hxInt := (Finset.mem_sdiff.mp hxF).1
          have hxNot := (Finset.mem_sdiff.mp hxF).2
          have hx0 : x ≠ 0 := fun h => by subst h; simp [interior] at hxInt
          have hx10 : x ≠ 10 := fun h => by subst h; simp [interior] at hxInt
          have hxC : x ∉ C := fun h => hxNot (Finset.mem_insert_of_mem h)
          have hnotH : x ∉ insert (0 : Fin 11) (insert (10 : Fin 11) C) := by simp [hx0, hx10, hxC]
          fin_cases t <;> rw [outBit_eq_false_iff]
          · change x ∉ outTrueSet c u; exact fun h => hnotH (huB h)
          · change x ∉ outTrueSet c v; rw [hvT]; exact fun h => hnotH (Finset.mem_of_mem_erase h)
          · change x ∉ outTrueSet c w; rw [hwT]; exact hxNot
        · simp [p, hxF] at hx
      have adm := triple_delete_admissible c nc noOct uv vw p real
      set W := mkSlots p (fun t => outBit c (![u, v, w] t))
      have fT : fixed W true = 0 := by
        rw [fixed_mkSlots]
        have : ∀ x : Fin 11, (if p x = some true then 1 else 0) = 0 := by
          intro x; by_cases hx : x ∈ F <;> simp [p, hx]
        simp [this]
      have fF : fixed W false = 4 := by
        rw [fixed_mkSlots]
        have : ∀ x : Fin 11, (if p x = some false then 1 else 0) = if x ∈ F then 1 else 0 := by
          intro x; by_cases hx : x ∈ F <;> simp [p, hx]
        simp [this, hFcard]
      have hp0 : p 0 = none := by simp [p, F, interior]
      have hp10 : p 10 = none := by simp [p, F, interior]
      have ends2 := shortened_ends_kept p (fun t => outBit c (![u, v, w] t)) hp0 hp10 2
      have hcnt2 := adm.counts 2; rw [fT, fF] at hcnt2
      have hlen2 : (shortened W 2).length = 7 := list_length_of_counts _ 5 2 hcnt2.1 hcnt2.2
      have hw0 : outBit c w 0 = false := (outBit_eq_false_iff c w 0).mpr (by rw [hwT]; simp [hiw0.symm, h0C])
      have hw10 : outBit c w 10 = false := (outBit_eq_false_iff c w 10).mpr (by rw [hwT]; simp [hiw10.symm, h10C])
      have e1 := adm.edge (show (0 : Fin 3) < 1 by decide)
      have e2 := adm.edge (show (1 : Fin 3) < 2 by decide)
      have g := adm.cup_growth (show (0 : Fin 3) < 1 by decide) (show (1 : Fin 3) < 2 by decide) hcup
      have ey2 := edge_y_bounds adm.counts e2
      have ha2 : 0 < (project W 6 (outLabel c v.val w.val)).1 := e2.xpos
      have hA2 : (project W 6 (outLabel c v.val w.val)).1 ≤ 5 - fixed W true := e2.xbound
      have hb2 : 0 < (project W 6 (outLabel c v.val w.val)).2 := e2.ypos
      have hB2 : (project W 6 (outLabel c v.val w.val)).2 ≤ 6 - fixed W false := e2.ybound
      have hb1 : 0 < (project W 6 (outLabel c u.val v.val)).2 := e1.ypos
      have hg : (project W 6 (outLabel c u.val v.val)).2 < (project W 6 (outLabel c v.val w.val)).2 := g
      rw [fT] at hA2; rw [fF] at hB2
      let m2 := (project W 6 (outLabel c v.val w.val)).1 + (6 - fixed W false) - (project W 6 (outLabel c v.val w.val)).2
      have hm2_1 : 1 ≤ m2 := by dsimp [m2]; omega
      have hm2_2 : m2 ≤ 6 := by dsimp [m2]; omega
      have hyw2 := y_eq_one_of_two_ends (shortened W 2) 7 (by omega) hlen2 hcnt2.2
        (by simpa [W] using ends2.1.trans hw0) (by simpa [W, hlen2] using ends2.2.trans hw10) m2 hm2_1 hm2_2
      have := ey2.2; change (project W 6 (outLabel c v.val w.val)).2 ≤ y (shortened W 2) m2 at this
      omega
  · rcases mem_split w hw with hwB | ⟨iw, hiwInt, hiwC, hwT⟩
    · -- Case 3: u is internal red C ∪ {iu}; v, w ∈ B_C (delete interior \ (insert iu C) -> B' = 2, b1 = 2)
      let F := interior \ insert iu C
      let p : Fin 11 → Option Bool := fun x => if x ∈ F then some false else none
      have hFcard : F.card = 4 := by
        rw [Finset.card_sdiff_of_subset (Finset.insert_subset hiuInt hCsub), interior_card,
          Finset.card_insert_of_notMem hiuC, hCcard]
      have hiu0 : iu ≠ 0 := fun h => by subst h; simp [interior] at hiuInt
      have hiu10 : iu ≠ 10 := fun h => by subst h; simp [interior] at hiuInt
      have real : ∀ (t : Fin 3) (x : Fin 11) (b : Bool), p x = some b →
          outBit c (![u, v, w] t) x = b := by
        intro t x b hx
        by_cases hxF : x ∈ F
        · simp only [p, hxF, ite_true, Option.some.injEq] at hx; subst hx
          have hxInt := (Finset.mem_sdiff.mp hxF).1
          have hxNot := (Finset.mem_sdiff.mp hxF).2
          have hx0 : x ≠ 0 := fun h => by subst h; simp [interior] at hxInt
          have hx10 : x ≠ 10 := fun h => by subst h; simp [interior] at hxInt
          have hxC : x ∉ C := fun h => hxNot (Finset.mem_insert_of_mem h)
          have hnotH : x ∉ insert (0 : Fin 11) (insert (10 : Fin 11) C) := by simp [hx0, hx10, hxC]
          fin_cases t <;> rw [outBit_eq_false_iff]
          · change x ∉ outTrueSet c u; rw [huT]; exact hxNot
          · change x ∉ outTrueSet c v; rw [hvT]; exact fun h => hnotH (Finset.mem_of_mem_erase h)
          · change x ∉ outTrueSet c w; exact fun h => hnotH (hwB h)
        · simp [p, hxF] at hx
      have adm := triple_delete_admissible c nc noOct uv vw p real
      set W := mkSlots p (fun t => outBit c (![u, v, w] t))
      have fT : fixed W true = 0 := by
        rw [fixed_mkSlots]
        have : ∀ x : Fin 11, (if p x = some true then 1 else 0) = 0 := by
          intro x; by_cases hx : x ∈ F <;> simp [p, hx]
        simp [this]
      have fF : fixed W false = 4 := by
        rw [fixed_mkSlots]
        have : ∀ x : Fin 11, (if p x = some false then 1 else 0) = if x ∈ F then 1 else 0 := by
          intro x; by_cases hx : x ∈ F <;> simp [p, hx]
        simp [this, hFcard]
      have hp0 : p 0 = none := by simp [p, F, interior]
      have hp10 : p 10 = none := by simp [p, F, interior]
      have ends0 := shortened_ends_kept p (fun t => outBit c (![u, v, w] t)) hp0 hp10 0
      have hcnt0 := adm.counts 0; rw [fT, fF] at hcnt0
      have hlen0 : (shortened W 0).length = 7 := list_length_of_counts _ 5 2 hcnt0.1 hcnt0.2
      have hu0 : outBit c u 0 = false := (outBit_eq_false_iff c u 0).mpr (by rw [huT]; simp [hiu0.symm, h0C])
      have hu10 : outBit c u 10 = false := (outBit_eq_false_iff c u 10).mpr (by rw [huT]; simp [hiu10.symm, h10C])
      have e1 := adm.edge (show (0 : Fin 3) < 1 by decide)
      have e2 := adm.edge (show (1 : Fin 3) < 2 by decide)
      have g := adm.cup_growth (show (0 : Fin 3) < 1 by decide) (show (1 : Fin 3) < 2 by decide) hcup
      have ey1 := edge_y_bounds adm.counts e1
      have ha1 : 0 < (project W 6 (outLabel c u.val v.val)).1 := e1.xpos
      have hA1 : (project W 6 (outLabel c u.val v.val)).1 ≤ 5 - fixed W true := e1.xbound
      have hb1 : 0 < (project W 6 (outLabel c u.val v.val)).2 := e1.ypos
      have hB1 : (project W 6 (outLabel c u.val v.val)).2 ≤ 6 - fixed W false := e1.ybound
      have hB2 : (project W 6 (outLabel c v.val w.val)).2 ≤ 6 - fixed W false := e2.ybound
      have hg : (project W 6 (outLabel c u.val v.val)).2 < (project W 6 (outLabel c v.val w.val)).2 := g
      rw [fT] at hA1; rw [fF] at hB1 hB2
      let m1 := (project W 6 (outLabel c u.val v.val)).1 + (6 - fixed W false) - (project W 6 (outLabel c u.val v.val)).2
      have hm1_1 : 1 ≤ m1 := by dsimp [m1]; omega
      have hm1_2 : m1 ≤ 6 := by dsimp [m1]; omega
      have hyu1 := y_eq_one_of_two_ends (shortened W 0) 7 (by omega) hlen0 hcnt0.2
        (by simpa [W] using ends0.1.trans hu0) (by simpa [W, hlen0] using ends0.2.trans hu10) m1 hm1_1 hm1_2
      have := ey1.1; change y (shortened W 0) m1 < (project W 6 (outLabel c u.val v.val)).2 at this
      omega
    · -- Case 4: BOTH u and w are internal red; v is internal blue missing k ∈ C.
      -- Delete D = C.erase k (3 fixed trues -> 2 × 6 rectangle, length 8).
      let D := C.erase k
      let p : Fin 11 → Option Bool := fun x => if x ∈ D then some true else none
      have hDcard : D.card = 3 := by rw [Finset.card_erase_of_mem hkC, hCcard]
      have real : ∀ (t : Fin 3) (x : Fin 11) (b : Bool), p x = some b →
          outBit c (![u, v, w] t) x = b := by
        intro t x b hx
        by_cases hxD : x ∈ D
        · simp only [p, hxD, ite_true, Option.some.injEq] at hx; subst hx
          have hxC := Finset.mem_of_mem_erase hxD
          have hne := Finset.ne_of_mem_erase hxD
          fin_cases t <;> rw [outBit_eq_true_iff] <;> simp [huT, hvT, hwT, hxC, hne]
        · simp [p, hxD] at hx
      have adm := triple_delete_admissible c nc noOct uv vw p real
      set W := mkSlots p (fun t => outBit c (![u, v, w] t))
      have fT : fixed W true = 3 := by
        rw [fixed_mkSlots]
        have : ∀ x : Fin 11, (if p x = some true then 1 else 0) = if x ∈ D then 1 else 0 := by
          intro x; by_cases hx : x ∈ D <;> simp [p, hx]
        simp [this, hDcard]
      have fF : fixed W false = 0 := by
        rw [fixed_mkSlots]
        have : ∀ x : Fin 11, (if p x = some false then 1 else 0) = 0 := by
          intro x; by_cases hx : x ∈ D <;> simp [p, hx]
        simp [this]
      have hp0 : p 0 = none := by simp [p, D, h0C]
      have hp10 : p 10 = none := by simp [p, D, h10C]
      have hpk : p k = none := by simp [p, D]
      have ends1 := shortened_ends_kept p (fun t => outBit c (![u, v, w] t)) hp0 hp10 1
      have hcnt0 := adm.counts 0; have hcnt1 := adm.counts 1; have hcnt2 := adm.counts 2
      rw [fT, fF] at hcnt0 hcnt1 hcnt2
      have hlen0 : (shortened W 0).length = 8 := list_length_of_counts _ 2 6 hcnt0.1 hcnt0.2
      have hlen1 : (shortened W 1).length = 8 := list_length_of_counts _ 2 6 hcnt1.1 hcnt1.2
      have hlen2 : (shortened W 2).length = 8 := list_length_of_counts _ 2 6 hcnt2.1 hcnt2.2
      have hv0 : outBit c v 0 = true := (outBit_eq_true_iff c v 0).mpr (by
        rw [hvT]; exact Finset.mem_erase.mpr ⟨hk0.symm, Finset.mem_insert_self _ _⟩)
      have hv10 : outBit c v 10 = true := (outBit_eq_true_iff c v 10).mpr (by
        rw [hvT]; exact Finset.mem_erase.mpr ⟨hk10.symm,
          Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)⟩)
      have huk : outBit c u k = true := (outBit_eq_true_iff c u k).mpr (by rw [huT]; simp [hkC])
      have hwk : outBit c w k = true := (outBit_eq_true_iff c w k).mpr (by rw [hwT]; simp [hkC])
      obtain ⟨hpos0, hget0⟩ := shortened_getElem_of_kept p (fun t => outBit c (![u, v, w] t)) k hpk 0
      obtain ⟨hpos2, hget2⟩ := shortened_getElem_of_kept p (fun t => outBit c (![u, v, w] t)) k hpk 2
      let pos := cut W k.val
      have e1 := adm.edge (show (0 : Fin 3) < 1 by decide)
      have e2 := adm.edge (show (1 : Fin 3) < 2 by decide)
      have g := adm.cup_growth (show (0 : Fin 3) < 1 by decide) (show (1 : Fin 3) < 2 by decide) hcup
      have ey1 := edge_y_bounds adm.counts e1
      have ey2 := edge_y_bounds adm.counts e2
      set a1 := (project W 6 (outLabel c u.val v.val)).1
      set b1 := (project W 6 (outLabel c u.val v.val)).2
      set a2 := (project W 6 (outLabel c v.val w.val)).1
      set b2 := (project W 6 (outLabel c v.val w.val)).2
      have ha1 : 0 < a1 := e1.xpos; have hA1 : a1 ≤ 5 - fixed W true := e1.xbound
      have hb1 : 0 < b1 := e1.ypos; have hB1 : b1 ≤ 6 - fixed W false := e1.ybound
      have ha2 : 0 < a2 := e2.xpos; have hA2 : a2 ≤ 5 - fixed W true := e2.xbound
      have hb2 : 0 < b2 := e2.ypos; have hB2 : b2 ≤ 6 - fixed W false := e2.ybound
      have hg : b1 < b2 := g
      rw [fT] at hA1 hA2; rw [fF] at hB1 hB2
      let m1 := a1 + (6 - fixed W false) - b1
      let m2 := a2 + (6 - fixed W false) - b2
      have hm1_1 : 1 ≤ m1 := by dsimp [m1]; omega
      have hm1_2 : m1 ≤ 7 := by dsimp [m1]; omega
      have hm2_1 : 1 ≤ m2 := by dsimp [m2]; omega
      have hm2_2 : m2 ≤ 7 := by dsimp [m2]; omega
      have hxv1 := x_eq_one_of_two_ends (shortened W 1) 8 (by omega) hlen1 hcnt1.1
        (by simpa [W] using ends1.1.trans hv0) (by simpa [W, hlen1] using ends1.2.trans hv10) m1 hm1_1 hm1_2
      have hxv2 := x_eq_one_of_two_ends (shortened W 1) 8 (by omega) hlen1 hcnt1.1
        (by simpa [W] using ends1.1.trans hv0) (by simpa [W, hlen1] using ends1.2.trans hv10) m2 hm2_1 hm2_2
      have ha1_eq : a1 = 1 := by have := e1.target; change a1 ≤ x (shortened W 1) m1 at this; omega
      have ha2_eq : a2 = 2 := by have := e2.source; change x (shortened W 1) m2 < a2 at this; omega
      have hm1_eq : m1 = 7 - b1 := by dsimp [m1]; omega
      have hm2_eq : m2 = 8 - b2 := by dsimp [m2]; omega
      have hy0_lt : y (shortened W 0) m1 < (shortened W 0).length - m1 - 1 := by
        have := ey1.1; change y (shortened W 0) m1 < b1 at this; omega
      have hm1_le : m1 ≤ pos :=
        le_pos_of_y_lt (shortened W 0) pos m1 hpos0 (by simpa [W, pos] using hget0.trans huk)
          hcnt0.1 (by omega) hy0_lt
      have hy2_eq : y (shortened W 2) m2 = (shortened W 2).length - m2 := by
        have h1 : b2 ≤ y (shortened W 2) m2 := ey2.2
        have h2 : y (shortened W 2) m2 ≤ (shortened W 2).length - m2 := by
          unfold y; exact (List.count_le_length).trans (by rw [List.length_drop])
        omega
      have hpos_lt : pos < m2 :=
        lt_pos_of_y_eq (shortened W 2) pos m2 hpos2 (by simpa [W, pos] using hget2.trans hwk) hy2_eq
      omega

/-! #### Convex 8-gon from any 8 occupied vertices in a shifted ordinary row -/

theorem row_card_le_seven (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {C : Finset (Fin 11)} (hC : C ∈ ordinaryRows) :
    (rowSet c C).card ≤ 7 := by
  classical
  by_contra hbig
  have h8 : 8 ≤ (rowSet c C).card := by omega
  set S := rowSet c C
  let v : Fin 8 → Fin n := fun i => S.orderEmbOfFin rfl ⟨i.val, by omega⟩
  have hv_mono : StrictMono v := fun i j ij => (S.orderEmbOfFin rfl).strictMono ij
  have hv_mem (i : Fin 8) : inRow c C (v i) :=
    (Finset.mem_filter.mp (S.orderEmbOfFin_mem rfl ⟨i.val, by omega⟩)).2
  -- Classify each middle index i ∈ {1..6} as red (0 ∉ outTrueSet) or blue (0 ∈ outTrueSet).
  let isRed (i : Fin 8) : Bool := decide ((0 : Fin 11) ∉ outTrueSet c (v i))
  have hcolor : ∀ i j l : Fin 8, i < j → j < l →
      (isRed j = true → 0 < orient (c.point (v i)) (c.point (v j)) (c.point (v l))) ∧
      (isRed j = false → orient (c.point (v i)) (c.point (v j)) (c.point (v l)) < 0) := by
    intro i j l ij jl
    have hmid := row_middle_internal c nc noOct hC (hv_mono ij) (hv_mono jl)
      (hv_mem i) (hv_mem j) (hv_mem l)
    have hCsub : C ⊆ interior := (Finset.mem_powersetCard.mp hC).1
    have h0C : (0 : Fin 11) ∉ C := fun h => by have := hCsub h; simp [interior] at this
    rcases hmid with ⟨m, hmInt, hmC, hjT⟩ | ⟨k, hkC, hjT⟩
    · have hm0 : m ≠ 0 := fun h => by subst h; simp [interior] at hmInt
      have h0not : (0 : Fin 11) ∉ outTrueSet c (v j) := by rw [hjT]; simp [hm0.symm, h0C]
      have hred : isRed j = true := by simp [isRed, h0not]
      have hcup := row_triple_red c nc noOct hC (hv_mono ij) (hv_mono jl) (hv_mem i) (hv_mem l) hmInt hmC hjT
      exact ⟨fun _ => (c.cup_true_iff (v i) (v j) (v l)).mp hcup, fun h => by rw [hred] at h; exact Bool.noConfusion h⟩
    · have hk0 : k ≠ 0 := fun h => h0C (h ▸ hkC)
      have h0in : (0 : Fin 11) ∈ outTrueSet c (v j) := by
        rw [hjT]; exact Finset.mem_erase.mpr ⟨hk0.symm, Finset.mem_insert_self _ _⟩
      have hblue : isRed j = false := by simp [isRed, h0in]
      have hcap := row_triple_blue c nc noOct hC (hv_mono ij) (hv_mono jl) (hv_mem i) (hv_mem l) hkC hjT
      exact ⟨fun h => by rw [hblue] at h; exact Bool.noConfusion h,
        fun _ => (c.cup_false_iff (v i) (v j) (v l) (hv_mono ij) (hv_mono jl)).mp hcap⟩
  -- Build cyclic 8-list: [0] ++ L ++ [7] ++ U.reverse
  let mid : List (Fin 8) := [1, 2, 3, 4, 5, 6]
  let L : List (Fin 8) := mid.filter (fun i => isRed i)
  let U : List (Fin 8) := mid.filter (fun i => !isRed i)
  let cyc : List (Fin 8) := [0] ++ L ++ [7] ++ U.reverse
  have hmid_sorted : mid.Pairwise (· < ·) := by decide
  have hmid_nodup : mid.Nodup := by decide
  have hLU_len : L.length + U.length = 6 := by
    have haux : ∀ (l : List (Fin 8)), (l.filter isRed).length + (l.filter (fun i => !isRed i)).length = l.length := by
      intro l; induction l with
      | nil => simp
      | cons x xs ih => cases h : isRed x <;> simp [h] <;> omega
    simpa [L, U, mid] using haux mid
  have hcyc_len : cyc.length = 8 := by
    simp [cyc, List.length_append, List.length_reverse]; omega
  -- Key position helper: give each element of `Fin 8` a rank in `cyc` or simply compare positions!
  -- Even simpler: define `tag : Fin 8 → Bool` where `tag 0 = true, tag 7 = true`, `tag i = isRed i` for middle.
  -- Notice `cyc` is strictly sorted by the linear order:
  --   lower elements (0, L, 7) first in increasing `Fin 8` order, then upper elements (U) in decreasing `Fin 8` order!
  let lower (i : Fin 8) : Bool := decide (i = 0 ∨ i = 7) || isRed i
  let cycLt (a b : Fin 8) : Prop :=
    (lower a = true ∧ lower b = true ∧ a < b) ∨
    (lower a = true ∧ lower b = false) ∨
    (lower a = false ∧ lower b = false ∧ b < a)
  have hL_low : ∀ x ∈ L, lower x = true ∧ (0 : Fin 8) < x ∧ x < 7 := by
    intro x hx
    have ⟨hm, hr⟩ := List.mem_filter.mp hx
    have hbd : (0 : Fin 8) < x ∧ x < 7 := by
      simp [mid] at hm; rcases hm with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
    exact ⟨by simp [lower, hr], hbd⟩
  have hU_up : ∀ x ∈ U, lower x = false ∧ (0 : Fin 8) < x ∧ x < 7 := by
    intro x hx
    have ⟨hm, hr⟩ := List.mem_filter.mp hx
    have hbd : (0 : Fin 8) < x ∧ x < 7 := by
      simp [mid] at hm; rcases hm with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
    have h0 : x ≠ 0 := ne_of_gt hbd.1
    have h7 : x ≠ 7 := ne_of_lt hbd.2
    have hred : isRed x = false := by cases h : isRed x <;> simp_all
    exact ⟨by simp [lower, h0, h7, hred], hbd⟩
  have hcyc_pw : cyc.Pairwise cycLt := by
    have hL_pw : L.Pairwise (· < ·) := hmid_sorted.filter _
    have hU_pw : U.Pairwise (· < ·) := hmid_sorted.filter _
    have hUr_pw : U.reverse.Pairwise (· > ·) := List.pairwise_reverse.mpr hU_pw
    have h0L7 : ([0] ++ L ++ [7]).Pairwise (· < ·) := by
      rw [List.pairwise_append, List.pairwise_append]
      refine ⟨⟨by simp, hL_pw, fun a ha b hb => ?_⟩, by simp, fun a ha b hb => ?_⟩
      · simp at ha; subst ha; exact (hL_low b hb).2.1
      · simp at hb; subst hb
        rcases List.mem_append.mp ha with h0 | hL
        · simp at h0; subst h0; decide
        · exact (hL_low a hL).2.2
    have h0L7_low : ∀ x ∈ [0] ++ L ++ [7], lower x = true := by
      intro x hx
      rcases List.mem_append.mp hx with hx1 | hx7
      · rcases List.mem_append.mp hx1 with hx0 | hxL
        · simp at hx0; subst hx0; simp [lower]
        · exact (hL_low x hxL).1
      · simp at hx7; subst hx7; simp [lower]
    rw [show cyc = ([0] ++ L ++ [7]) ++ U.reverse by rfl, List.pairwise_append]
    refine ⟨h0L7.imp_of_mem fun {a b} ha hb ab => Or.inl ⟨h0L7_low a ha, h0L7_low b hb, ab⟩,
      hUr_pw.imp_of_mem fun {a b} ha hb ab => Or.inr (Or.inr ⟨(hU_up a (List.mem_reverse.mp ha)).1,
        (hU_up b (List.mem_reverse.mp hb)).1, ab⟩),
      fun a ha b hb => Or.inr (Or.inl ⟨h0L7_low a ha, (hU_up b (List.mem_reverse.mp hb)).1⟩)⟩
  let idx : Fin 8 → Fin 8 := fun i => cyc.get ⟨i.val, by omega⟩
  have hidx_lt : ∀ i j : Fin 8, i < j → cycLt (idx i) (idx j) := fun i j ij =>
    List.Sorted.rel_get_of_lt hcyc_pw ij
  have hcycLt_irrefl : ∀ a, ¬ cycLt a a := by
    intro a h; rcases h with ⟨_, _, h⟩ | ⟨h1, h2⟩ | ⟨_, _, h⟩ <;> simp_all
  have hidx_inj : Function.Injective idx := by
    intro i j eq
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact False.elim (hcycLt_irrefl _ (eq ▸ hidx_lt i j hij))
    · rfl
    · exact False.elim (hcycLt_irrefl _ (eq ▸ hidx_lt j i hji))
  let f : Fin 8 → Fin n := fun i => v (idx i)
  have hf_inj : Function.Injective f := hv_mono.injective.comp hidx_inj
  have hp_inj : Function.Injective c.point := fun _ _ eq => c.xOrder.injective (congrArg (· 0) eq)
  apply noOct
  apply hasConvexNGon_of_positive_cycle (by omega) c.point hp_inj ⟨f, hf_inj⟩
    (fun _ => Finset.mem_image_of_mem c.point (Finset.mem_univ _))
  intro i j l hij hjl
  -- Let a = idx i, b = idx j, d = idx l. We have cycLt a b, cycLt b d, cycLt a d.
  have hab := hidx_lt i j hij
  have hbd := hidx_lt j l hjl
  have had := hidx_lt i l (lt_trans hij hjl)
  set a := idx i; set b := idx j; set d := idx l
  change 0 < orient (c.point (v a)) (c.point (v b)) (c.point (v d))
  change cycLt a b at hab
  change cycLt b d at hbd
  change cycLt a d at had
  have hmid_isRed (x : Fin 8) (hx0 : x ≠ 0) (hx7 : x ≠ 7) : lower x = isRed x := by
    simp [lower, hx0, hx7]
  have hlow_zero : ∀ x : Fin 8, lower x = false → x ≠ 0 ∧ x ≠ 7 := by
    intro x hx; constructor <;> rintro rfl <;> simp [lower] at hx
  have horient_dab : orient (c.point (v a)) (c.point (v b)) (c.point (v d)) =
      orient (c.point (v d)) (c.point (v a)) (c.point (v b)) := by unfold orient; ring
  have horient_dba : orient (c.point (v a)) (c.point (v b)) (c.point (v d)) =
      - orient (c.point (v d)) (c.point (v b)) (c.point (v a)) := by unfold orient; ring
  -- Case split on (lower a, lower b, lower d):
  -- Since cycLt prevents false before true, only 4 combinations are possible!
  rcases hab with ⟨haT, hbT, hab_lt⟩ | ⟨haT, hbF⟩ | ⟨haF, hbF, hba_lt⟩
  · rcases hbd with ⟨_, hdT, hbd_lt⟩ | ⟨_, hdF⟩ | ⟨hbF, _, _⟩
    · -- (T, T, T): a < b < d, b is strictly between a and d, so b ≠ 0, 7 and lower b = true => isRed b = true!
      have hb0 : b ≠ 0 := fun h => Fin.not_lt_zero _ (h ▸ hab_lt)
      have hb7 : b ≠ 7 := fun h => by have := congrArg Fin.val h; have : b.val < d.val := hbd_lt; omega
      have hrb : isRed b = true := by rw [← hmid_isRed b hb0 hb7]; exact hbT
      exact (hcolor a b d hab_lt hbd_lt).1 hrb
    · -- (T, T, F): a < b, d is upper (0 < d < 7). Compare d with a and b!
      have ⟨hd0, hd7⟩ := hlow_zero d hdF
      have hrd : isRed d = false := by rw [← hmid_isRed d hd0 hd7]; exact hdF
      rcases lt_trichotomy d b with hdb | hdb_eq | hbd_lt
      · rcases lt_trichotomy d a with hda | hda_eq | had_lt
        · -- d < a < b: middle is a (lower = T => isRed a = T), orient a b d = orient d a b > 0!
          have ha0 : a ≠ 0 := fun h => Fin.not_lt_zero _ (h ▸ hda)
          have ha7 : a ≠ 7 := fun h => by have := congrArg Fin.val h; have : a.val < b.val := hab_lt; omega
          have hra : isRed a = true := by rw [← hmid_isRed a ha0 ha7]; exact haT
          rw [horient_dab]
          exact (hcolor d a b hda hab_lt).1 hra
        · rw [hda_eq] at hdF; simp [haT] at hdF
        · -- a < d < b: middle is d (isRed d = F => orient a d b < 0 => orient a b d > 0)!
          have hneg := (hcolor a d b had_lt hdb).2 hrd
          rw [orient_swap]; linarith
      · rw [hdb_eq] at hdF; simp [hbT] at hdF
      · -- a < b < d: middle is b (lower = T => isRed b = T), orient a b d > 0!
        have hb0 : b ≠ 0 := fun h => Fin.not_lt_zero _ (h ▸ hab_lt)
        have hb7 : b ≠ 7 := fun h => by have := congrArg Fin.val h; have : b.val < d.val := hbd_lt; omega
        have hrb : isRed b = true := by rw [← hmid_isRed b hb0 hb7]; exact hbT
        exact (hcolor a b d hab_lt hbd_lt).1 hrb
    · simp [hbT] at hbF
  · rcases hbd with ⟨hbT, _, _⟩ | ⟨hbT, _⟩ | ⟨_, hdF, hdb_lt⟩
    · simp [hbF] at hbT
    · simp [hbF] at hbT
    · -- (T, F, F): d < b, both b, d upper; a is lower. Compare a with d < b!
      have ⟨hb0, hb7⟩ := hlow_zero b hbF
      have ⟨hd0, hd7⟩ := hlow_zero d hdF
      have hrb : isRed b = false := by rw [← hmid_isRed b hb0 hb7]; exact hbF
      have hrd : isRed d = false := by rw [← hmid_isRed d hd0 hd7]; exact hdF
      rcases lt_trichotomy a d with had_lt | had_eq | hda_lt
      · -- a < d < b: middle is d (isRed d = F => orient a d b < 0 => orient a b d > 0)!
        have hneg := (hcolor a d b had_lt hdb_lt).2 hrd
        rw [orient_swap]; linarith
      · rw [had_eq] at haT; simp [hdF] at haT
      · rcases lt_trichotomy a b with hab_lt | hab_eq | hba_lt
        · -- d < a < b: middle is a (lower = T => isRed a = T), orient a b d = orient d a b > 0!
          have ha0 : a ≠ 0 := fun h => Fin.not_lt_zero _ (h ▸ hda_lt)
          have ha7 : a ≠ 7 := fun h => by have := congrArg Fin.val h; have : a.val < b.val := hab_lt; omega
          have hra : isRed a = true := by rw [← hmid_isRed a ha0 ha7]; exact haT
          rw [horient_dab]
          exact (hcolor d a b hda_lt hab_lt).1 hra
        · rw [hab_eq] at haT; simp [hbF] at haT
        · -- d < b < a: middle is b (isRed b = F => orient d b a < 0 => orient a b d > 0)!
          have hneg := (hcolor d b a hdb_lt hba_lt).2 hrb
          linarith
  · rcases hbd with ⟨hbT, _, _⟩ | ⟨hbT, _⟩ | ⟨_, hdF, hdb_lt⟩
    · simp [hbF] at hbT
    · simp [hbF] at hbT
    · -- (F, F, F): d < b < a, middle is b (isRed b = F => orient d b a < 0 => orient a b d > 0)!
      have ⟨hb0, hb7⟩ := hlow_zero b hbF
      have hrb : isRed b = false := by rw [← hmid_isRed b hb0 hb7]; exact hbF
      have hneg := (hcolor d b a hdb_lt hba_lt).2 hrb
      linarith

/-! #### Exact Multiplicities `(6, 5, 1, 1)` and Double-Counting Inequality `n + 5a + 4z ≤ 882` -/

private theorem row_mult_of_subset (T : Finset (Fin 11)) (hT : T.card = 5) :
    (ordinaryRows.filter fun C => C ⊆ T ∨ T ⊆ insert 0 (insert 10 C)).card =
      if (0 : Fin 11) ∈ T ∧ (10 : Fin 11) ∈ T then 6
      else if (0 : Fin 11) ∉ T ∧ (10 : Fin 11) ∉ T then 5
      else 1 := by
  classical
  by_cases h0 : (0 : Fin 11) ∈ T <;> by_cases h10 : (10 : Fin 11) ∈ T
  · -- 0 ∈ T, 10 ∈ T: C ⊆ T is impossible (|T ∩ interior| = 3 < 4), so T ⊆ insert 0 (insert 10 C)
    -- iff (T \ {0, 10}) ⊆ C; there are 9 - 3 = 6 choices of C ∈ powersetCard 4 interior!
    simp only [h0, h10, and_self, ↓reduceIte]
    set M := (T.erase 0).erase 10
    have hMsub : M ⊆ interior := by
      intro x hx; simp [M, interior] at hx ⊢; exact ⟨hx.1, hx.2.1⟩
    have hMcard : M.card = 3 := by
      have h1 : (T.erase 0).card = 4 := by rw [Finset.card_erase_of_mem h0, hT]
      have h10' : (10 : Fin 11) ∈ T.erase 0 := Finset.mem_erase.mpr ⟨by decide, h10⟩
      rw [Finset.card_erase_of_mem h10', h1]
    have hbij : ordinaryRows.filter (fun C => C ⊆ T ∨ T ⊆ insert 0 (insert 10 C)) =
        (interior \ M).image (fun k => insert k M) := by
      ext C
      simp only [Finset.mem_filter, Finset.mem_image, Finset.mem_sdiff, ordinaryRows,
        Finset.mem_powersetCard]
      constructor
      · rintro ⟨⟨hCi, hCc⟩, hCsub | hTsub⟩
        · exfalso
          have hsub : C ⊆ M := by
            intro x hx
            have hxI := hCi hx
            simp [interior] at hxI
            exact Finset.mem_erase.mpr ⟨hxI.1, Finset.mem_erase.mpr ⟨hxI.2, hCsub hx⟩⟩
          have := Finset.card_le_card hsub; omega
        · have hMC : M ⊆ C := by
            intro x hx
            have hxT : x ∈ T := Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hx)
            have hx10 : x ≠ 10 := Finset.ne_of_mem_erase hx
            have hx0 : x ≠ 0 := Finset.ne_of_mem_erase (Finset.mem_of_mem_erase hx)
            have := hTsub hxT
            simp [hx0, hx10] at this; exact this
          have hsc : (C \ M).card = 1 := by rw [Finset.card_sdiff_of_subset hMC, hCc, hMcard]
          obtain ⟨k, hk⟩ := Finset.card_eq_one.mp hsc
          have hkm : k ∈ C \ M := hk ▸ Finset.mem_singleton_self k
          refine ⟨k, ⟨hCi (Finset.mem_sdiff.mp hkm).1, (Finset.mem_sdiff.mp hkm).2⟩, ?_⟩
          have := Finset.sdiff_union_of_subset hMC
          rw [hk, Finset.singleton_union] at this; exact this
      · rintro ⟨k, ⟨hkI, hkM⟩, rfl⟩
        refine ⟨⟨Finset.insert_subset hkI hMsub, by rw [Finset.card_insert_of_notMem hkM, hMcard]⟩, Or.inr ?_⟩
        intro x hxT
        by_cases hx0 : x = 0
        · subst hx0; exact Finset.mem_insert_self _ _
        · by_cases hx10 : x = 10
          · subst hx10; exact Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
          · exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
              (Finset.mem_erase.mpr ⟨hx10, Finset.mem_erase.mpr ⟨hx0, hxT⟩⟩)))
    rw [hbij, Finset.card_image_of_injOn]
    · rw [Finset.card_sdiff_of_subset hMsub, interior_card, hMcard]
    · intro k1 hk1 k2 hk2 eq
      dsimp only at eq
      have h1 : k1 ∈ insert k2 M := eq ▸ Finset.mem_insert_self k1 M
      rcases Finset.mem_insert.mp h1 with rfl | hM
      · rfl
      · exact False.elim ((Finset.mem_sdiff.mp hk1).2 hM)
  · -- 0 ∈ T, 10 ∉ T: unique C = T.erase 0!
    simp only [h0, h10, and_false, not_true_eq_false, false_and, ↓reduceIte]
    have hbij : ordinaryRows.filter (fun C => C ⊆ T ∨ T ⊆ insert 0 (insert 10 C)) = {T.erase 0} := by
      ext C
      simp only [Finset.mem_filter, Finset.mem_singleton, ordinaryRows, Finset.mem_powersetCard]
      constructor
      · rintro ⟨⟨hCi, hCc⟩, hCsub | hTsub⟩
        · apply Finset.eq_of_subset_of_card_le
          · intro x hx
            have hxI := hCi hx; simp [interior] at hxI
            exact Finset.mem_erase.mpr ⟨hxI.2, hCsub hx⟩
          · rw [Finset.card_erase_of_mem h0, hT, hCc]
        · apply (Finset.eq_of_subset_of_card_le (s := T.erase 0) (t := C) ?_ ?_).symm
          · intro x hx
            have hx0 : x ≠ 0 := Finset.ne_of_mem_erase hx
            have hxT : x ∈ T := Finset.mem_of_mem_erase hx
            have hx10 : x ≠ 10 := fun h => h10 (h ▸ hxT)
            have := hTsub hxT; simp [hx0, hx10] at this; exact this
          · rw [Finset.card_erase_of_mem h0, hT, hCc]
      · rintro rfl
        refine ⟨⟨?_, by rw [Finset.card_erase_of_mem h0, hT]⟩, Or.inl (Finset.erase_subset _ _)⟩
        intro x hx
        have hx0 : x ≠ 0 := Finset.ne_of_mem_erase hx
        have hx10 : x ≠ 10 := fun h => h10 (h ▸ Finset.mem_of_mem_erase hx)
        simp [interior, hx0, hx10]
    rw [hbij, Finset.card_singleton]
  · -- 0 ∉ T, 10 ∈ T: unique C = T.erase 10!
    simp only [h0, h10, false_and, not_true_eq_false, and_false, ↓reduceIte]
    have hbij : ordinaryRows.filter (fun C => C ⊆ T ∨ T ⊆ insert 0 (insert 10 C)) = {T.erase 10} := by
      ext C
      simp only [Finset.mem_filter, Finset.mem_singleton, ordinaryRows, Finset.mem_powersetCard]
      constructor
      · rintro ⟨⟨hCi, hCc⟩, hCsub | hTsub⟩
        · apply Finset.eq_of_subset_of_card_le
          · intro x hx
            have hxI := hCi hx; simp [interior] at hxI
            exact Finset.mem_erase.mpr ⟨hxI.1, hCsub hx⟩
          · rw [Finset.card_erase_of_mem h10, hT, hCc]
        · apply (Finset.eq_of_subset_of_card_le (s := T.erase 10) (t := C) ?_ ?_).symm
          · intro x hx
            have hx10 : x ≠ 10 := Finset.ne_of_mem_erase hx
            have hxT : x ∈ T := Finset.mem_of_mem_erase hx
            have hx0 : x ≠ 0 := fun h => h0 (h ▸ hxT)
            have := hTsub hxT; simp [hx0, hx10] at this; exact this
          · rw [Finset.card_erase_of_mem h10, hT, hCc]
      · rintro rfl
        refine ⟨⟨?_, by rw [Finset.card_erase_of_mem h10, hT]⟩, Or.inl (Finset.erase_subset _ _)⟩
        intro x hx
        have hx10 : x ≠ 10 := Finset.ne_of_mem_erase hx
        have hx0 : x ≠ 0 := fun h => h0 (h ▸ Finset.mem_of_mem_erase hx)
        simp [interior, hx0, hx10]
    rw [hbij, Finset.card_singleton]
  · -- 0 ∉ T, 10 ∉ T: T ⊆ interior, |T| = 5, so C ⊆ T has 5 choices (and T ⊆ insert 0 (insert 10 C) impossible!)
    simp only [h0, h10, and_self, not_false_eq_true, ↓reduceIte]
    have hTsub : T ⊆ interior := by
      intro x hx; simp [interior]
      exact ⟨fun h => h10 (h ▸ hx), fun h => h0 (h ▸ hx)⟩
    have hbij : ordinaryRows.filter (fun C => C ⊆ T ∨ T ⊆ insert 0 (insert 10 C)) = T.powersetCard 4 := by
      ext C
      simp only [Finset.mem_filter, ordinaryRows, Finset.mem_powersetCard]
      constructor
      · rintro ⟨⟨hCi, hCc⟩, hCsub | hTsup⟩
        · exact ⟨hCsub, hCc⟩
        · exfalso
          have hsub : T ⊆ C := by
            intro x hx
            have hx0 : x ≠ 0 := fun h => h0 (h ▸ hx)
            have hx10 : x ≠ 10 := fun h => h10 (h ▸ hx)
            have := hTsup hx; simp [hx0, hx10] at this; exact this
          have := Finset.card_le_card hsub; omega
      · rintro ⟨hCT, hCc⟩
        exact ⟨⟨hCT.trans hTsub, hCc⟩, Or.inl hCT⟩
    rw [hbij, Finset.card_powersetCard, hT]; decide

/-- Exact row-slack identity on the 126 shifted ordinary rows:
`n + 5 * |S \ B| + 4 * |B \ S| ≤ 882`. -/
theorem shifted_rows_bound (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    n + 5 * (srcCup7 c \ srcCap6 c).card + 4 * (srcCap6 c \ srcCup7 c).card ≤ 882 := by
  classical
  have hsum_le : ∑ C ∈ ordinaryRows, (rowSet c C).card ≤ 882 := by
    calc ∑ C ∈ ordinaryRows, (rowSet c C).card
        ≤ ∑ _C ∈ ordinaryRows, 7 := Finset.sum_le_sum fun C hC => row_card_le_seven c nc noOct hC
      _ = 126 * 7 := by simp [ordinaryRows_card]
      _ = 882 := by decide
  have hsum_eq : ∑ C ∈ ordinaryRows, (rowSet c C).card =
      ∑ v : Fin n, (ordinaryRows.filter fun C => inRow c C v).card := by
    have h1 (C : Finset (Fin 11)) :
        (rowSet c C).card = ∑ v : Fin n, if inRow c C v then 1 else 0 := by
      simp [rowSet]
    have h2 (v : Fin n) :
        (ordinaryRows.filter fun C => inRow c C v).card =
        ∑ C ∈ ordinaryRows, if inRow c C v then 1 else 0 := by
      simp
    simp_rw [h1, h2]
    exact Finset.sum_comm
  have hvertex (v : Fin n) : (ordinaryRows.filter fun C => inRow c C v).card =
      1 + (if v ∈ srcCup7 c \ srcCap6 c then 5 else 0) +
          (if v ∈ srcCap6 c \ srcCup7 c then 4 else 0) := by
    have hm := row_mult_of_subset (outTrueSet c v) (outTrueSet_card c v)
    have h0 : (0 : Fin 11) ∈ outTrueSet c v ↔ v ∉ srcCap6 c := by
      rw [← outBit_eq_true_iff]
      have := outBit_zero_iff c nc noOct v
      cases h : outBit c v 0 <;> simp_all
    have h10 : (10 : Fin 11) ∈ outTrueSet c v ↔ v ∈ srcCup7 c := by
      rw [← outBit_eq_true_iff]
      exact outBit_ten_iff c nc noOct v
    have hfeq : (ordinaryRows.filter fun C => inRow c C v) =
        (ordinaryRows.filter fun C => C ⊆ outTrueSet c v ∨ outTrueSet c v ⊆ insert 0 (insert 10 C)) := by
      ext C; simp [inRow]
    rw [hfeq, hm]
    by_cases hS : v ∈ srcCup7 c <;> by_cases hB : v ∈ srcCap6 c
    · have h0' : (0 : Fin 11) ∉ outTrueSet c v := fun h => (h0.mp h) hB
      have h10' : (10 : Fin 11) ∈ outTrueSet c v := h10.mpr hS
      simp [h0', h10', hS, hB]
    · have h0' : (0 : Fin 11) ∈ outTrueSet c v := h0.mpr hB
      have h10' : (10 : Fin 11) ∈ outTrueSet c v := h10.mpr hS
      simp [h0', h10', hS, hB]
    · have h0' : (0 : Fin 11) ∉ outTrueSet c v := fun h => (h0.mp h) hB
      have h10' : (10 : Fin 11) ∉ outTrueSet c v := fun h => hS (h10.mp h)
      simp [h0', h10', hS, hB]
    · have h0' : (0 : Fin 11) ∈ outTrueSet c v := h0.mpr hB
      have h10' : (10 : Fin 11) ∉ outTrueSet c v := fun h => hS (h10.mp h)
      simp [h0', h10', hS, hB]
  rw [hsum_eq] at hsum_le
  simp_rw [hvertex, Finset.sum_add_distrib] at hsum_le
  have h1 : (∑ _v : Fin n, (1 : ℕ)) = n := by simp
  have hsum_const (T : Finset (Fin n)) (k : ℕ) :
      (∑ v : Fin n, if v ∈ T then k else 0) = k * T.card := by
    rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, smul_eq_mul, Nat.mul_comm]
    have : Finset.univ.filter (fun v : Fin n => v ∈ T) = T := by ext x; simp
    rw [this]
  have h2 := hsum_const (srcCup7 c \ srcCap6 c) 5
  have h3 := hsum_const (srcCap6 c \ srcCup7 c) 4
  omega

end Outgoing

end ES8H3
