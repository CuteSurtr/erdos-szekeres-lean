import Mirror910.Tree
import ErdosSzekeres.Omission.CycleSigns
import ErdosSzekeres.Omission.Realization
import ErdosSzekeres.Omission.BaekGeometry
import ErdosSzekeres.ConvexCycleCuts
import MirrorGen.Theorem

/-!
# Parametric `CA = 3` omission geometry for `N(G, 5, CB + 2)`

Proves soundness of:
- incoming state separation (`stateOf_inj`, `stateOf_zero`),
- Lemma R refined edge domains (`pair_in_refined`),
- 6-permutation bounding-box cycle rows (`cycleRow_sound`),
- Baek block rows for any `G ≥ 4` via `ErdosSzekeres.Vendor.ETV.Main.Main.main` (`baekRow_sound`),
- unified `etv_bound_of_cert` turning a kernel-checked certificate `(states, rowCerts, tree)` into
  `∀ X, MirrorGen.ETV G 5 (CB + 2) X → X.card ≤ states.length - budget - 1`.
-/

namespace Mirror910
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
open ErdosSzekeres.Omission.Domains ErdosSzekeres.Omission.CycleSigns ErdosSzekeres.Omission.BaekGeometry

/-- A `CA = 3` incoming state `(f1, f2, f3)` with `CB ≥ f1 ≥ f2 ≥ f3 ≥ 0`. -/
abbrev State3 := Nat × Nat × Nat

/-- Membership of a positive label `(a, b)` (`1 ≤ a ≤ 3`, `1 ≤ b`) in the down-set of `s`. -/
def contains3 (s : State3) (l : StateInterface.Label) : Bool :=
  (l.1 == 1 && decide (l.2 ≤ s.1)) ||
  (l.1 == 2 && decide (l.2 ≤ s.2.1)) ||
  (l.1 == 3 && decide (l.2 ≤ s.2.2))

/-- Maximum cap coordinate present in `s`: `#{a ∈ {1,2,3} : f_a ≥ 1}`. -/
def capH (s : State3) : Nat :=
  if 1 ≤ s.2.2 then 3 else if 1 ≤ s.2.1 then 2 else if 1 ≤ s.1 then 1 else 0

/-- Maximum cup coordinate present in `s`: `f_1`. -/
def cupH (s : State3) : Nat := s.1

/-- Closed-form O(1) bounding box of the directed difference `D(s → t)` for `CA = 3`. -/
def boxOf (_CB : Nat) (s t : State3) : Box :=
  let h1 := decide (s.1 < t.1)
  let h2 := decide (s.2.1 < t.2.1)
  let h3 := decide (s.2.2 < t.2.2)
  if !(h1 || h2 || h3) then ⟨false, 0, 0, 0, 0⟩
  else
    let xmin := if h1 then 1 else if h2 then 2 else 3
    let xmax := if h3 then 3 else if h2 then 2 else 1
    let y1 := if h1 then s.1 + 1 else 1000
    let y2 := if h2 then s.2.1 + 1 else 1000
    let y3 := if h3 then s.2.2 + 1 else 1000
    let z1 := if h1 then t.1 else 0
    let z2 := if h2 then t.2.1 else 0
    let z3 := if h3 then t.2.2 else 0
    ⟨true, xmin, xmax, min y1 (min y2 y3), max z1 (max z2 z3)⟩

/-- Lookup table of directed-difference bounding boxes for a state catalog. -/
def tableOf (CB : Nat) (states : List State3) (i j : Nat) : Box :=
  boxOf CB (states.getD i (0, 0, 0)) (states.getD j (0, 0, 0))

/-- A row certificate: either a cycle row (with cyclic state-index order) or a Baek block row (with 2-element
cap subset `{k1, k2} ⊂ {1, 2, 3}`). -/
inductive RowCert where
  | cycle (cyc : List Nat) (row : ORow)
  | baek (k1 k2 : Nat) (row : ORow)
  deriving Repr

def RowCert.toRow : RowCert → ORow
  | .cycle _ r => r
  | .baek _ _ r => r

/-- Check that `states` starts with `(0, 0, 0)`, has no duplicates, and contains every monotone triple
`f3 ≤ f2 ≤ f1 ≤ CB`. -/
def checkCatalog (CB : Nat) (states : List State3) : Bool :=
  (states.head? == some (0, 0, 0)) &&
  decide states.Nodup &&
  (List.range (CB + 1)).all fun f1 =>
    (List.range (f1 + 1)).all fun f2 =>
      (List.range (f2 + 1)).all fun f3 =>
        decide ((f1, f2, f3) ∈ states)

/-- Check all ordered triples `(a, b, c)` with `b` before `c` in `rest`. -/
def checkPairs (tbl : Nat → Nat → Box) (a : Nat) : List Nat → Bool
  | [] => true
  | b :: r2 => r2.all (fun c => CheckTriple tbl a b c) && checkPairs tbl a r2

/-- Check all ordered triples `(i < j < l)` in a cyclic list `cyc`. -/
def checkAllTriples (tbl : Nat → Nat → Box) : List Nat → Bool
  | [] => true
  | a :: rest => checkPairs tbl a rest && checkAllTriples tbl rest

/-- Check a single row certificate. -/
def checkRowCert (CB G : Nat) (states : List State3) : RowCert → Bool
  | .cycle cyc r =>
    decide cyc.Nodup &&
    decide r.support.Nodup &&
    cyc.all (fun s => decide (s < states.length)) &&
    r.support.all (fun s => decide (s ∈ cyc)) &&
    cyc.all (fun s => decide (s ∈ r.support)) &&
    decide (r.rhs ≤ cyc.length - (G - 1)) &&
    checkAllTriples (tableOf CB states) cyc
  | .baek k1 k2 r =>
    decide r.support.Nodup &&
    r.support.all (fun s => decide (s < states.length)) &&
    decide (r.rhs ≤ r.support.length - ((G - 1).choose 2 + 1)) &&
    r.support.all fun si =>
      let s := states.getD si (0, 0, 0)
      let ch := capH s + 1
      let uh := cupH s + 1
      r.support.all fun ti =>
        if si == ti then true
        else
          let t := states.getD ti (0, 0, 0)
          (if decide (s.1 < t.1) && decide (1 ≤ ch) && decide (s.1 + 1 ≤ uh) then (1 == k1) || (1 == k2) else true) &&
          (if decide (s.2.1 < t.2.1) && decide (2 ≤ ch) && decide (s.2.1 + 1 ≤ uh) then (2 == k1) || (2 == k2) else true) &&
          (if decide (s.2.2 < t.2.2) && decide (3 ≤ ch) && decide (s.2.2 + 1 ≤ uh) then (3 == k1) || (3 == k2) else true)

/-- Full certificate check (catalog + all rows + exclusion tree with state 0 occupied). -/
def checkCert (CB G budget : Nat) (states : List State3) (rcerts : List RowCert) (tree : OTree) : Bool :=
  checkCatalog CB states &&
  rcerts.all (checkRowCert CB G states) &&
  checkTree states.length (rcerts.map RowCert.toRow) budget [0] [] tree

theorem checkCert_of_parts {CB G budget : Nat} {states : List State3} {rcerts : List RowCert} {tree : OTree}
    (h1 : checkCatalog CB states = true)
    (h2 : rcerts.all (checkRowCert CB G states) = true)
    (h3 : checkTree states.length (rcerts.map RowCert.toRow) budget [0] [] tree = true) :
    checkCert CB G budget states rcerts tree = true := by
  simp [checkCert, h1, h2, h3]

theorem all_append_of {α : Type} {f : α → Bool} {a b : List α} (ha : a.all f = true) (hb : b.all f = true) :
    (a ++ b).all f = true := by
  rw [List.all_append, ha, hb]; rfl

/-! ### Bounding box helper -/

theorem boxOf_fits {CB : Nat} {s t : State3} {l : StateInterface.Label}
    (ha1 : 1 ≤ l.1) (ha3 : l.1 ≤ 3) (_hb1 : 1 ≤ l.2) (_hbCB : l.2 ≤ CB)
    (ht : contains3 t l = true) (hs : contains3 s l = false) :
    Fits (boxOf CB s t) l := by
  unfold contains3 at ht hs
  have hc : l.1 = 1 ∨ l.1 = 2 ∨ l.1 = 3 := by omega
  unfold boxOf Fits
  rcases hc with h | h | h
  · simp [h] at ht hs
    have h1 : s.1 < t.1 := by omega
    simp only [h1, decide_true, Bool.true_or, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    refine ⟨trivial, ?_, ?_, ?_, ?_⟩
    · dsimp only; omega
    · dsimp only; split_ifs <;> omega
    · dsimp only; exact le_trans (min_le_left _ _) (by omega)
    · dsimp only; exact le_trans (by omega) (le_max_left _ _)
  · simp [h] at ht hs
    have h2 : s.2.1 < t.2.1 := by omega
    simp only [h2, decide_true, Bool.or_true, Bool.true_or, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    refine ⟨trivial, ?_, ?_, ?_, ?_⟩
    · dsimp only; split_ifs <;> omega
    · dsimp only; split_ifs <;> omega
    · dsimp only; exact le_trans (min_le_right _ _) (le_trans (min_le_left _ _) (by omega))
    · dsimp only; exact le_trans (by omega) (le_trans (le_max_left _ _) (le_max_right _ _))
  · simp [h] at ht hs
    have h3 : s.2.2 < t.2.2 := by omega
    simp only [h3, decide_true, Bool.or_true, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    refine ⟨trivial, ?_, ?_, ?_, ?_⟩
    · dsimp only; split_ifs <;> omega
    · dsimp only; omega
    · dsimp only; exact le_trans (min_le_right _ _) (le_trans (min_le_right _ _) (by omega))
    · dsimp only; exact le_trans (by omega) (le_trans (le_max_right _ _) (le_max_right _ _))

/-! ### Incoming states of a `Configuration n` with `CA = 3` -/

/-- Maximum cup coordinate `d_2(u, v)` among `u < v` with `d_1(u, v) ≥ a`, or `0` if none. -/
noncomputable def maxCup {n : Nat} (c : Configuration n) (a : Nat) (v : Fin n) : Nat := by
  classical
  let s := (Finset.univ.filter fun u : Fin n => u < v ∧ a ≤ (labels c.cup u v).1).image
    (fun u : Fin n => (labels c.cup u v).2)
  exact if h : s.Nonempty then s.max' h else 0

/-- Incoming `CA = 3` state of vertex `v` in `c`. -/
noncomputable def stateOf {n : Nat} (c : Configuration n) (v : Fin n) : State3 :=
  (maxCup c 1 v, maxCup c 2 v, maxCup c 3 v)

theorem le_maxCup_iff {n : Nat} (c : Configuration n) {a b : Nat} (hb : 1 ≤ b) (v : Fin n) :
    b ≤ maxCup c a v ↔ ∃ u : Fin n, u < v ∧ a ≤ (labels c.cup u v).1 ∧ b ≤ (labels c.cup u v).2 := by
  classical
  unfold maxCup
  set s := (Finset.univ.filter fun u : Fin n => u < v ∧ a ≤ (labels c.cup u v).1).image
    (fun u : Fin n => (labels c.cup u v).2)
  by_cases hne : s.Nonempty
  · rw [dif_pos hne]
    constructor
    · intro hle
      obtain ⟨u, hu, heq⟩ := Finset.mem_image.1 (Finset.max'_mem s hne)
      have ⟨huv, ha⟩ := (Finset.mem_filter.1 hu).2
      exact ⟨u, huv, ha, by omega⟩
    · rintro ⟨u, huv, ha, hbu⟩
      have hmem : (labels c.cup u v).2 ∈ s :=
        Finset.mem_image.2 ⟨u, Finset.mem_filter.2 ⟨Finset.mem_univ _, huv, ha⟩, rfl⟩
      exact le_trans hbu (Finset.le_max' s _ hmem)
  · rw [dif_neg hne]
    constructor
    · intro h; omega
    · rintro ⟨u, huv, ha, _⟩
      exfalso
      exact hne ⟨(labels c.cup u v).2,
        Finset.mem_image.2 ⟨u, Finset.mem_filter.2 ⟨Finset.mem_univ _, huv, ha⟩, rfl⟩⟩

theorem maxCup_antitone {n : Nat} (c : Configuration n) {a1 a2 : Nat} (ha : a1 ≤ a2) (v : Fin n) :
    maxCup c a2 v ≤ maxCup c a1 v := by
  by_cases h0 : maxCup c a2 v = 0
  · omega
  · have hpos : 1 ≤ maxCup c a2 v := by omega
    obtain ⟨u, huv, ha2, hle⟩ := (le_maxCup_iff c hpos v).1 le_rfl
    exact (le_maxCup_iff c hpos v).2 ⟨u, huv, le_trans ha ha2, hle⟩

theorem labels_bounds {n CB : Nat} (c : Configuration n)
    (noCap : ¬c.HasCap 5) (noCup : ¬c.HasCup (CB + 2))
    (u v : Fin n) (huv : u < v) :
    1 ≤ (labels c.cup u v).1 ∧ (labels c.cup u v).1 ≤ 3 ∧
    1 ≤ (labels c.cup u v).2 ∧ (labels c.cup u v).2 ≤ CB := by
  have hcap := rank_lt_of_avoids n c.cup false 5 (by omega) (c.avoids_of_noCap noCap) u v huv v.isLt
  have hcup := rank_lt_of_avoids n c.cup true (CB + 2) (by omega) (c.avoids_of_noCup noCup) u v huv v.isLt
  have cl := (length_bounds (rank_attained c.cup false u v huv)).1
  have ql := (length_bounds (rank_attained c.cup true u v huv)).1
  simp only [labels]
  omega

theorem stateOf_mono {n CB : Nat} (c : Configuration n)
    (noCap : ¬c.HasCap 5) (noCup : ¬c.HasCup (CB + 2)) (v : Fin n) :
    (stateOf c v).2.2 ≤ (stateOf c v).2.1 ∧ (stateOf c v).2.1 ≤ (stateOf c v).1 ∧ (stateOf c v).1 ≤ CB := by
  refine ⟨maxCup_antitone c (by omega) v, maxCup_antitone c (by omega) v, ?_⟩
  by_cases h0 : maxCup c 1 v = 0
  · simp [stateOf, h0]
  · have hpos : 1 ≤ maxCup c 1 v := by omega
    obtain ⟨u, huv, -, hle⟩ := (le_maxCup_iff c hpos v).1 le_rfl
    have hb := (labels_bounds c noCap noCup u v huv).2.2.2
    simp only [stateOf]
    omega

theorem contains3_stateOf_iff {n : Nat} (c : Configuration n) {l : StateInterface.Label}
    (ha1 : 1 ≤ l.1) (ha3 : l.1 ≤ 3) (hb1 : 1 ≤ l.2) (v : Fin n) :
    contains3 (stateOf c v) l = true ↔
      ∃ u : Fin n, u < v ∧ l.1 ≤ (labels c.cup u v).1 ∧ l.2 ≤ (labels c.cup u v).2 := by
  unfold contains3 stateOf
  have hc : l.1 = 1 ∨ l.1 = 2 ∨ l.1 = 3 := by omega
  rcases hc with h | h | h <;> simp [h, le_maxCup_iff c hb1 v]

/-- State separation: for `u < v`, `labels c.cup u v` is in `stateOf c v` and NOT in `stateOf c u`. -/
theorem pair_in_diff {n CB : Nat} (c : Configuration n)
    (noCap : ¬c.HasCap 5) (noCup : ¬c.HasCup (CB + 2))
    (u v : Fin n) (huv : u < v) :
    contains3 (stateOf c v) (labels c.cup u v) = true ∧
    contains3 (stateOf c u) (labels c.cup u v) = false := by
  have hb := labels_bounds c noCap noCup u v huv
  refine ⟨(contains3_stateOf_iff c hb.1 hb.2.1 hb.2.2.1 v).2 ⟨u, huv, le_rfl, le_rfl⟩, ?_⟩
  rw [Bool.eq_false_iff]
  intro hmem
  obtain ⟨t, htu, h1, h2⟩ := (contains3_stateOf_iff c hb.1 hb.2.1 hb.2.2.1 u).1 hmem
  have g := labels_increasing n c.cup t u v htu huv v.isLt
  cases hc : c.cup t u v
  · have := g.1 hc; omega
  · have := g.2 hc; omega

theorem stateOf_inj {n CB : Nat} (c : Configuration n)
    (noCap : ¬c.HasCap 5) (noCup : ¬c.HasCup (CB + 2)) :
    Function.Injective (stateOf c) := by
  intro u v heq
  rcases lt_trichotomy u v with huv | rfl | hvu
  · have ⟨h1, h2⟩ := pair_in_diff c noCap noCup u v huv
    rw [heq] at h2
    rw [h1] at h2
    exact absurd h2 (by decide)
  · rfl
  · have ⟨h1, h2⟩ := pair_in_diff c noCap noCup v u hvu
    rw [heq] at h1
    rw [h1] at h2
    exact absurd h2 (by decide)

theorem stateOf_zero {n : Nat} (c : Configuration n) (hn : 0 < n) :
    stateOf c ⟨0, hn⟩ = (0, 0, 0) := by
  have hz : ∀ a, maxCup c a ⟨0, hn⟩ = 0 := by
    intro a
    by_contra hne
    have hpos : 1 ≤ maxCup c a ⟨0, hn⟩ := by omega
    obtain ⟨u, hu, -⟩ := (le_maxCup_iff c hpos ⟨0, hn⟩).1 le_rfl
    exact Nat.not_lt_zero u.val hu
  simp [stateOf, hz]

/-- **Lemma R (Rank Attainment):** for `u < v`, `d_1(u, v) ≤ capH (stateOf c u) + 1` and
`d_2(u, v) ≤ cupH (stateOf c u) + 1`. -/
theorem pair_refined {n CB : Nat} (c : Configuration n)
    (noCap : ¬c.HasCap 5) (noCup : ¬c.HasCup (CB + 2))
    (u v : Fin n) (huv : u < v) :
    (labels c.cup u v).1 ≤ capH (stateOf c u) + 1 ∧
    (labels c.cup u v).2 ≤ cupH (stateOf c u) + 1 := by
  have hb := labels_bounds c noCap noCup u v huv
  constructor
  · by_cases h1 : (labels c.cup u v).1 ≤ 1
    · omega
    · have hpath := rank_attained c.cup false u v huv
      generalize hr : rank c.cup false u v = r at hpath
      have h1' : ¬(r - 1 ≤ 1) := by rw [← hr]; exact h1
      cases hpath with
      | pair _ => omega
      | @step t _ _ l p' _ _ =>
        have htu : t < u.val := (length_bounds p').2.2
        have hlt : t < n := lt_trans htu u.isLt
        have hrk : l ≤ rank c.cup false t u := rank_ge p'
        have hl2 : 2 ≤ l := (length_bounds p').1
        have hq := (length_bounds (rank_attained c.cup true t u htu)).1
        have hd1 : (labels c.cup u v).1 - 1 ≤ (labels c.cup t u).1 := by
          simp only [labels, hr] at *; omega
        have hd2 : 1 ≤ (labels c.cup t u).2 := by simp only [labels]; omega
        have hmem := (le_maxCup_iff c (a := (labels c.cup u v).1 - 1) (b := 1) le_rfl u).2
          ⟨⟨t, hlt⟩, htu, hd1, hd2⟩
        unfold capH stateOf
        have hc : (labels c.cup u v).1 = 2 ∨ (labels c.cup u v).1 = 3 := by omega
        rcases hc with h2 | h3
        · rw [h2] at hmem ⊢
          have hm1 : 1 ≤ maxCup c 1 u := le_trans hmem (maxCup_antitone c (by omega) u)
          split_ifs <;> omega
        · rw [h3] at hmem ⊢
          split_ifs <;> omega
  · by_cases h1 : (labels c.cup u v).2 ≤ 1
    · omega
    · have hpath := rank_attained c.cup true u v huv
      generalize hr : rank c.cup true u v = r at hpath
      have h1' : ¬(r - 1 ≤ 1) := by rw [← hr]; exact h1
      cases hpath with
      | pair _ => omega
      | @step t _ _ l p' _ _ =>
        have htu : t < u.val := (length_bounds p').2.2
        have hlt : t < n := lt_trans htu u.isLt
        have hrk : l ≤ rank c.cup true t u := rank_ge p'
        have hl2 : 2 ≤ l := (length_bounds p').1
        have hc1 := (length_bounds (rank_attained c.cup false t u htu)).1
        have hd1 : 1 ≤ (labels c.cup t u).1 := by simp only [labels]; omega
        have hd2 : (labels c.cup u v).2 - 1 ≤ (labels c.cup t u).2 := by
          simp only [labels, hr] at *; omega
        have hmem := (le_maxCup_iff c (a := 1) (b := (labels c.cup u v).2 - 1) (by omega) u).2
          ⟨⟨t, hlt⟩, htu, hd1, hd2⟩
        unfold cupH stateOf
        omega

/-! ### Owner index into a checked catalog -/

theorem mem_states_of_checkCatalog {CB : Nat} {states : List State3}
    (hcat : checkCatalog CB states = true) {s : State3}
    (h1 : s.2.2 ≤ s.2.1) (h2 : s.2.1 ≤ s.1) (h3 : s.1 ≤ CB) : s ∈ states := by
  unfold checkCatalog at hcat
  simp only [Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hcat
  have h := hcat.2 s.1 (List.mem_range.2 (by omega)) s.2.1 (List.mem_range.2 (by omega))
    s.2.2 (List.mem_range.2 (by omega))
  simpa using h

theorem states_zero_eq {CB : Nat} {states : List State3} (hcat : checkCatalog CB states = true) :
    states.getD 0 (0, 0, 0) = (0, 0, 0) ∧ 0 < states.length := by
  unfold checkCatalog at hcat
  simp only [Bool.and_eq_true, beq_iff_eq] at hcat
  cases states with
  | nil => simp at hcat
  | cons x xs =>
    simp only [List.head?_cons, Option.some.injEq] at hcat
    exact ⟨hcat.1.1, Nat.zero_lt_succ _⟩

noncomputable def ownerIdx {n : Nat} (c : Configuration n) (states : List State3) (v : Fin n) : Nat :=
  states.idxOf (stateOf c v)

theorem ownerIdx_lt {n CB : Nat} (c : Configuration n) {states : List State3}
    (noCap : ¬c.HasCap 5) (noCup : ¬c.HasCup (CB + 2))
    (hcat : checkCatalog CB states = true) (v : Fin n) :
    ownerIdx c states v < states.length := by
  have hm := stateOf_mono c noCap noCup v
  exact List.idxOf_lt_length_of_mem (mem_states_of_checkCatalog hcat hm.1 hm.2.1 hm.2.2)

theorem getElem_idxOf_beq {α : Type} [BEq α] [LawfulBEq α] :
    ∀ {l : List α} {a : α} (h : l.idxOf a < l.length), l[l.idxOf a] = a
  | [], _, h => absurd h (Nat.not_lt_zero _)
  | x :: xs, a, h => by
    by_cases hxa : x = a
    · subst hxa; simp
    · have hb : (x == a) = false := by simpa using hxa
      have h' : xs.idxOf a < xs.length := by simp [List.idxOf_cons, hb] at h; omega
      simp only [List.idxOf_cons, hb, cond_false, List.getElem_cons_succ]
      exact getElem_idxOf_beq h'

theorem states_getD_ownerIdx {n CB : Nat} (c : Configuration n) {states : List State3}
    (noCap : ¬c.HasCap 5) (noCup : ¬c.HasCup (CB + 2))
    (hcat : checkCatalog CB states = true) (v : Fin n) :
    states.getD (ownerIdx c states v) (0, 0, 0) = stateOf c v := by
  have hlt := ownerIdx_lt c noCap noCup hcat v
  unfold ownerIdx at hlt ⊢
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlt, Option.getD_some]
  exact getElem_idxOf_beq hlt

theorem ownerIdx_inj {n CB : Nat} (c : Configuration n) {states : List State3}
    (noCap : ¬c.HasCap 5) (noCup : ¬c.HasCup (CB + 2))
    (hcat : checkCatalog CB states = true) :
    Function.Injective (ownerIdx c states) := by
  intro u v h
  apply stateOf_inj c noCap noCup
  rw [← states_getD_ownerIdx c noCap noCup hcat u, ← states_getD_ownerIdx c noCap noCup hcat v, h]

theorem ownerIdx_zero {n : Nat} (c : Configuration n) {states : List State3}
    (hcat : checkCatalog CB states = true) (hn : 0 < n) :
    ownerIdx c states ⟨0, hn⟩ = 0 := by
  unfold ownerIdx
  rw [stateOf_zero c hn]
  unfold checkCatalog at hcat
  simp only [Bool.and_eq_true, beq_iff_eq] at hcat
  cases states with
  | nil => simp at hcat
  | cons x xs =>
    simp only [List.head?_cons, Option.some.injEq] at hcat
    rw [hcat.1.1]
    simp

/-! ### Cycle row soundness -/

theorem checkPairs_spec {tbl : Nat → Nat → Box} {a : Nat} :
    ∀ {xs : List Nat}, checkPairs tbl a xs = true →
      ∀ u v : Fin xs.length, u < v → CheckTriple tbl a xs[u] xs[v] = true
  | [], _, u, _, _ => Fin.elim0 u
  | b :: r2, hg, u, v, huv => by
    unfold checkPairs at hg
    have ⟨hall, hnext⟩ := (Bool.and_eq_true _ _).mp hg
    cases u using Fin.cases with
    | zero =>
      cases v using Fin.cases with
      | zero => exact absurd huv (lt_irrefl _)
      | succ v' => exact List.all_eq_true.1 hall _ (List.getElem_mem v'.isLt)
    | succ u' =>
      cases v using Fin.cases with
      | zero => exact absurd huv (Nat.not_lt_zero _)
      | succ v' => exact checkPairs_spec hnext u' v' (Nat.lt_of_succ_lt_succ huv)

theorem checkAllTriples_spec {tbl : Nat → Nat → Box} :
    ∀ {cyc : List Nat}, checkAllTriples tbl cyc = true →
      ∀ i j l : Fin cyc.length, i < j → j < l → CheckTriple tbl cyc[i] cyc[j] cyc[l] = true
  | [], _, i, _, _, _, _ => Fin.elim0 i
  | a :: rest, h, i, j, l, hij, hjl => by
    unfold checkAllTriples at h
    have ⟨hgo, hrest⟩ := (Bool.and_eq_true _ _).mp h
    cases i using Fin.cases with
    | zero =>
      cases j using Fin.cases with
      | zero => exact absurd hij (lt_irrefl _)
      | succ j' =>
        cases l using Fin.cases with
        | zero => exact absurd (lt_trans hij hjl) (lt_irrefl _)
        | succ l' => exact checkPairs_spec hgo j' l' (Nat.lt_of_succ_lt_succ hjl)
    | succ i' =>
      cases j using Fin.cases with
      | zero => exact absurd hij (Nat.not_lt_zero _)
      | succ j' =>
        cases l using Fin.cases with
        | zero => exact absurd hjl (Nat.not_lt_zero _)
        | succ l' => exact checkAllTriples_spec hrest i' j' l' (Nat.lt_of_succ_lt_succ hij) (Nat.lt_of_succ_lt_succ hjl)

theorem cycleRow_sound {n CB G : Nat} (c : Configuration n) {states : List State3}
    (hG : 4 ≤ G) (noCap : ¬c.HasCap 5) (noCup : ¬c.HasCup (CB + 2))
    (noGon : ¬HasConvexNGon G (Finset.univ.image c.point))
    (hcat : checkCatalog CB states = true)
    {cyc : List Nat} {r : ORow}
    (hchk : checkRowCert CB G states (.cycle cyc r) = true) :
    r.rhs ≤ r.support.countP (fun s => decide (s ∉ Finset.univ.image (ownerIdx c states))) := by
  classical
  unfold checkRowCert at hchk
  simp only [Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hchk
  obtain ⟨⟨⟨⟨⟨⟨hndC, hndR⟩, _⟩, hsub1⟩, hsub2⟩, hrhs⟩, htri⟩ := hchk
  set occ := Finset.univ.image (ownerIdx c states)
  have hperm_cnt : r.support.countP (fun s => decide (s ∉ occ)) =
      (cyc.toFinset \ occ).card := by
    have heq : r.support.toFinset = cyc.toFinset := by
      ext x; simp only [List.mem_toFinset]; exact ⟨hsub1 x, hsub2 x⟩
    rw [← heq, List.countP_eq_length_filter]
    have hfl : (r.support.filter (fun s => decide (s ∉ occ))).toFinset = r.support.toFinset \ occ := by
      ext x; simp
    rw [← hfl, List.toFinset_card_of_nodup (hndR.filter _)]
  rw [hperm_cnt]
  have hcyc_card : cyc.toFinset.card = cyc.length := List.toFinset_card_of_nodup hndC
  have hcap : (cyc.toFinset ∩ occ).card ≤ G - 1 := by
    let e : Fin cyc.length → Nat := fun i => cyc[i]
    have he : Function.Injective e := fun i j hij =>
      Fin.ext ((List.Nodup.getElem_inj_iff hndC).1 hij)
    let sel := Finset.univ.filter fun i : Fin cyc.length => e i ∈ occ
    have himg : sel.image e = cyc.toFinset ∩ occ := by
      ext z
      simp only [sel, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_inter,
        List.mem_toFinset]
      constructor
      · rintro ⟨i, hi, rfl⟩; exact ⟨List.getElem_mem i.isLt, hi⟩
      · rintro ⟨hz, ho⟩
        obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.1 hz
        exact ⟨⟨i, hi⟩, ho, rfl⟩
    rw [← himg, Finset.card_image_of_injective _ he]
    by_contra hgt
    have hGe : G ≤ sel.card := by omega
    let t : Fin G → Fin cyc.length := fun i => sel.orderEmbOfFin rfl ⟨i.val, by omega⟩
    have ht : StrictMono t := fun i j hij => (sel.orderEmbOfFin rfl).strictMono hij
    have full (i : Fin G) : ∃ v : Fin n, ownerIdx c states v = e (t i) := by
      have hm := sel.orderEmbOfFin_mem rfl ⟨i.val, by omega⟩
      obtain ⟨v, -, hv⟩ := Finset.mem_image.1 (Finset.mem_filter.1 hm).2
      exact ⟨v, hv⟩
    let f : Fin G → Fin n := fun i => Classical.choose (full i)
    have hf (i : Fin G) : ownerIdx c states (f i) = e (t i) := Classical.choose_spec (full i)
    have hfinj : Function.Injective f := fun i j h =>
      ht.injective (he (by rw [← hf i, ← hf j, h]))
    have hpinj : Function.Injective c.point := fun i j h =>
      c.xOrder.injective (congrArg (· 0) h)
    apply noGon
    apply hasConvexNGon_of_positive_cycle hG c.point hpinj ⟨f, hfinj⟩
      (fun _ => Finset.mem_image_of_mem c.point (Finset.mem_univ _))
    intro i j l hij hjl
    apply checked_triple_positive n (tableOf CB states) (ownerIdx c states) c.cup (labels c.cup) c.point
      (labels_increasing n c.cup) ?_ (fun a b d _ _ => c.cup_true_iff a b d) c.generalPosition
      (f i) (f j) (f l) (hfinj.ne hij.ne) (hfinj.ne hjl.ne) (hfinj.ne (hij.trans hjl).ne)
    · rw [hf i, hf j, hf l]
      exact checkAllTriples_spec htri (t i) (t j) (t l) (ht hij) (ht hjl)
    · intro a b hab
      unfold tableOf
      rw [states_getD_ownerIdx c noCap noCup hcat a, states_getD_ownerIdx c noCap noCup hcat b]
      have hb := labels_bounds c noCap noCup a b hab
      have hd := pair_in_diff c noCap noCup a b hab
      exact boxOf_fits hb.1 hb.2.1 hb.2.2.1 hb.2.2.2 hd.1 hd.2
  have hcount := Finset.card_sdiff_add_card_inter cyc.toFinset occ
  omega

/-! ### General Baek block row soundness for any `G ≥ 4` -/

theorem hasNGon_general {n G : Nat} (c : Configuration n)
    (gon : (colorConfig c.cup true).HasNGon G (Finset.range n)) :
    HasConvexNGon G (Finset.univ.image c.point) := by
  obtain ⟨xs, ys, hgon, xi, yi⟩ := gon
  let k := xs.length - 2
  let l := ys.length - 2
  have hx : xs.length = k + 2 := by have := hgon.1.1; dsimp [k]; omega
  have hy : ys.length = l + 2 := by have := hgon.1.2.2.1; dsimp [l]; omega
  have hG : l + k + 2 = G := by have := hgon.2; omega
  have h := BoundaryGeometry.boundary_polygon (boundaryOfGon c xs ys k l hx hy xi yi hgon.1)
    (Finset.univ.image c.point) (by
      simpa only [Finset.coe_image, Finset.coe_univ, Set.image_univ] using
        boundaryOfGon_inside c xs ys k l hx hy xi yi hgon.1)
  simpa only [hG] using h

theorem baek_capacity_general {n G : Nat} (hG : 3 ≤ G) (c : Configuration n) (S : Finset Nat)
    (inside : S ⊆ Finset.range n)
    (noCap : ¬(colorConfig c.cup true).HasNCap 4 S)
    (noGon : ¬HasConvexNGon G (Finset.univ.image c.point)) :
    S.card ≤ (G - 1).choose 2 + 1 := by
  by_contra hgt
  have hsize : (G - 3 + 2).choose 2 + 2 ≤ S.card := by
    have : G - 3 + 2 = G - 1 := by omega
    rw [this]; omega
  rcases main (G - 3) (colorConfig c.cup true) S hsize with hcap | hgon
  · exact noCap hcap
  · have hG' : G - 3 + 3 = G := by omega
    rw [hG'] at hgon
    obtain ⟨xs, ys, hg, xi, yi⟩ := hgon
    exact noGon (hasNGon_general c ⟨xs, ys, hg, fun a ha => inside (xi a ha), fun a ha => inside (yi a ha)⟩)

theorem baekRow_sound {n CB G : Nat} (c : Configuration n) {states : List State3}
    (hG : 3 ≤ G) (noCap : ¬c.HasCap 5) (noCup : ¬c.HasCup (CB + 2))
    (noGon : ¬HasConvexNGon G (Finset.univ.image c.point))
    (hcat : checkCatalog CB states = true)
    {k1 k2 : Nat} {r : ORow}
    (hchk : checkRowCert CB G states (.baek k1 k2 r) = true) :
    r.rhs ≤ r.support.countP (fun s => decide (s ∉ Finset.univ.image (ownerIdx c states))) := by
  classical
  unfold checkRowCert at hchk
  simp only [Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hchk
  obtain ⟨⟨⟨hndR, _⟩, hrhs⟩, hdom⟩ := hchk
  set occ := Finset.univ.image (ownerIdx c states)
  have hcnt : r.support.countP (fun s => decide (s ∉ occ)) = (r.support.toFinset \ occ).card := by
    rw [List.countP_eq_length_filter]
    have hfl : (r.support.filter (fun s => decide (s ∉ occ))).toFinset = r.support.toFinset \ occ := by
      ext x; simp
    rw [← hfl, List.toFinset_card_of_nodup (hndR.filter _)]
  rw [hcnt]
  let S : Finset Nat := (Finset.univ.filter fun v : Fin n => ownerIdx c states v ∈ r.support).image Fin.val
  have hScard : S.card = (r.support.toFinset ∩ occ).card := by
    have himg : (Finset.univ.filter fun v : Fin n => ownerIdx c states v ∈ r.support).image (ownerIdx c states) =
        r.support.toFinset ∩ occ := by
      ext z
      simp only [Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_inter,
        List.mem_toFinset, occ]
      constructor
      · rintro ⟨v, hv, rfl⟩; exact ⟨hv, v, rfl⟩
      · rintro ⟨hz, v, rfl⟩; exact ⟨v, hz, rfl⟩
    rw [← himg, Finset.card_image_of_injective _ (ownerIdx_inj c noCap noCup hcat)]
    exact Finset.card_image_of_injective _ Fin.val_injective
  have hSsub : S ⊆ Finset.range n := by
    intro u hu
    obtain ⟨v, _, rfl⟩ := Finset.mem_image.1 hu
    exact Finset.mem_range.2 v.isLt
  have hSmem : ∀ (u : Fin n), u.val ∈ S → ownerIdx c states u ∈ r.support := by
    intro u hu
    obtain ⟨v, hv, heq⟩ := Finset.mem_image.1 hu
    have : v = u := Fin.ext heq
    subst this
    exact (Finset.mem_filter.1 hv).2
  have hno4 : ¬(colorConfig c.cup true).HasNCap 4 S := by
    rintro ⟨xs, ⟨hcap, hlen⟩, hxs⟩
    rcases xs with _ | ⟨a, _ | ⟨b, _ | ⟨d, _ | ⟨e, rest⟩⟩⟩⟩
    · simp at hlen
    · simp at hlen
    · simp at hlen
    · simp at hlen
    · cases rest with
      | cons _ _ => simp at hlen
      | nil =>
        have hlt : a < b ∧ b < d ∧ d < e := by
          have hp := hcap.1.pairwise
          simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false] at hp
          exact ⟨hp.1 b (Or.inl rfl), hp.2.1 d (Or.inl rfl), hp.2.2.1 e rfl⟩
        have hcap3 : c.cup a b d = false ∧ c.cup b d e = false := by
          have hc := hcap.2
          have h1 : (colorConfig c.cup true).Cap3 a b d := (List.chain3'_cons.mp hc).1
          have h2 : (colorConfig c.cup true).Cap3 b d e := (List.chain3'_cons.mp (List.chain3'_cons.mp hc).2).1
          change ¬ c.cup a b d = true at h1
          change ¬ c.cup b d e = true at h2
          exact ⟨Bool.eq_false_iff.2 h1, Bool.eq_false_iff.2 h2⟩
        have ha : a < n := Finset.mem_range.1 (hSsub (hxs a (by simp)))
        have hb : b < n := Finset.mem_range.1 (hSsub (hxs b (by simp)))
        have hd : d < n := Finset.mem_range.1 (hSsub (hxs d (by simp)))
        have he : e < n := Finset.mem_range.1 (hSsub (hxs e (by simp)))
        have hin : ∀ (u v : Fin n), u < v → u.val ∈ S → v.val ∈ S →
            (labels c.cup u v).1 = k1 ∨ (labels c.cup u v).1 = k2 := by
          intro u v huv hu hv
          have huR := hSmem u hu
          have hvR := hSmem v hv
          have hne : ownerIdx c states u ≠ ownerIdx c states v :=
            (ownerIdx_inj c noCap noCup hcat).ne (ne_of_lt huv)
          have hlb := labels_bounds c noCap noCup u v huv
          have hdiff := pair_in_diff c noCap noCup u v huv
          have href := pair_refined c noCap noCup u v huv
          have hcell := hdom (ownerIdx c states u) huR (ownerIdx c states v) hvR
          have hneB : (ownerIdx c states u == ownerIdx c states v) = false := by simpa using hne
          rw [hneB] at hcell
          simp only [Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true] at hcell
          rw [states_getD_ownerIdx c noCap noCup hcat u, states_getD_ownerIdx c noCap noCup hcat v] at hcell
          obtain ⟨⟨hc1, hc2⟩, hc3⟩ := hcell
          have hd1 := hdiff.1; have hd2 := hdiff.2
          unfold contains3 at hd1 hd2
          have hcase : (labels c.cup u v).1 = 1 ∨ (labels c.cup u v).1 = 2 ∨ (labels c.cup u v).1 = 3 := by omega
          rcases hcase with h | h | h
          · simp [h] at hd1 hd2
            have hcond : ((stateOf c u).1 < (stateOf c v).1 ∧ 1 ≤ capH (stateOf c u) + 1) ∧ (stateOf c u).1 + 1 ≤ cupH (stateOf c u) + 1 := by
              have := href.1; have := href.2; omega
            rw [if_pos hcond] at hc1
            rw [h]; simpa [Bool.or_eq_true, beq_iff_eq] using hc1
          · simp [h] at hd1 hd2
            have hcond : ((stateOf c u).2.1 < (stateOf c v).2.1 ∧ 2 ≤ capH (stateOf c u) + 1) ∧ (stateOf c u).2.1 + 1 ≤ cupH (stateOf c u) + 1 := by
              have := href.1; have := href.2; omega
            rw [if_pos hcond] at hc2
            rw [h]; simpa [Bool.or_eq_true, beq_iff_eq] using hc2
          · simp [h] at hd1 hd2
            have hcond : ((stateOf c u).2.2 < (stateOf c v).2.2 ∧ 3 ≤ capH (stateOf c u) + 1) ∧ (stateOf c u).2.2 + 1 ≤ cupH (stateOf c u) + 1 := by
              have := href.1; have := href.2; omega
            rw [if_pos hcond] at hc3
            rw [h]; simpa [Bool.or_eq_true, beq_iff_eq] using hc3
        have h1 := hin ⟨a, ha⟩ ⟨b, hb⟩ hlt.1 (hxs a (by simp)) (hxs b (by simp))
        have h2 := hin ⟨b, hb⟩ ⟨d, hd⟩ hlt.2.1 (hxs b (by simp)) (hxs d (by simp))
        have h3 := hin ⟨d, hd⟩ ⟨e, he⟩ hlt.2.2 (hxs d (by simp)) (hxs e (by simp))
        dsimp only at h1 h2 h3
        have g1 := (labels_increasing n c.cup a b d hlt.1 hlt.2.1 hd).1 hcap3.1
        have g2 := (labels_increasing n c.cup b d e hlt.2.1 hlt.2.2 he).1 hcap3.2
        omega
  have hle := baek_capacity_general hG c S hSsub hno4 noGon
  rw [hScard] at hle
  have hcount := Finset.card_sdiff_add_card_inter r.support.toFinset occ
  have hrlen : r.support.toFinset.card = r.support.length := List.toFinset_card_of_nodup hndR
  omega

/-! ### Unified theorem from a checked certificate to `MirrorGen.ETV` -/

theorem etv_bound_of_cert {CB G budget : Nat} {states : List State3} {rcerts : List RowCert} {tree : OTree}
    (hG : 4 ≤ G)
    (hchk : checkCert CB G budget states rcerts tree = true)
    (X : Finset Point) (hX : MirrorGen.ETV G 5 (CB + 2) X) :
    X.card ≤ states.length - budget - 1 := by
  classical
  unfold checkCert at hchk
  simp only [Bool.and_eq_true, List.all_eq_true] at hchk
  obtain ⟨⟨hcat, hrc⟩, htree⟩ := hchk
  by_contra hgt
  have hpos : 0 < X.card := by omega
  -- Sort `X` by x-coordinate via `orderEmbOfFin` on `X.image (· 0)` to obtain a `Configuration X.card`
  let xs : Finset ℝ := X.image (fun p : Point => p 0)
  have hxs_card : xs.card = X.card := Finset.card_image_of_injOn hX.hx
  let emb : Fin X.card ↪o ℝ := xs.orderEmbOfFin hxs_card
  have hex : ∀ i : Fin X.card, ∃ q ∈ X, q 0 = emb i := by
    intro i
    exact Finset.mem_image.1 (xs.orderEmbOfFin_mem hxs_card i)
  let p : Fin X.card → Point := fun i => Classical.choose (hex i)
  have hp_mem : ∀ i, p i ∈ X := fun i => (Classical.choose_spec (hex i)).1
  have hp_x0 : ∀ i, p i 0 = emb i := fun i => (Classical.choose_spec (hex i)).2
  have hp_x : StrictMono (fun i => p i 0) := by
    intro i j hij
    dsimp only
    rw [hp_x0 i, hp_x0 j]
    exact emb.strictMono hij
  have hp_img : Finset.univ.image p = X := by
    ext q
    simp only [Finset.mem_image, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨i, rfl⟩; exact hp_mem i
    · intro hq
      have hqx : q 0 ∈ xs := Finset.mem_image_of_mem _ hq
      have hrange : q 0 ∈ Set.range emb := by
        rw [Finset.range_orderEmbOfFin]
        exact hqx
      obtain ⟨i, hi⟩ := hrange
      refine ⟨i, hX.hx (hp_mem i) hq ?_⟩
      dsimp only
      rw [hp_x0 i, hi]
  let c : Configuration X.card := Configuration.ofGeneralPosition p hp_x (by rw [hp_img]; exact hX.gp)
  have hnoGon : ¬HasConvexNGon G (Finset.univ.image c.point) := by
    change ¬HasConvexNGon G (Finset.univ.image p)
    rw [hp_img]; exact hX.noGon
  have hnoCap : ¬c.HasCap 5 := by
    rintro ⟨f, hf, hcap⟩
    let C := Finset.univ.image (fun i : Fin 5 => p (f i))
    have hCsub : C ⊆ X := by
      intro q hq; obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hq; exact hp_mem (f i)
    have hfinj : Function.Injective (fun i : Fin 5 => p (f i)) :=
      fun i j h => hf.injective (hp_x.injective (congrArg (· 0) h))
    have hCcard : C.card = 5 := by rw [Finset.card_image_of_injective _ hfinj, Finset.card_univ, Fintype.card_fin]
    refine hX.noCap C hCsub hCcard ?_
    intro a ha b hb d hd hab hbd
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hb
    obtain ⟨l, -, rfl⟩ := Finset.mem_image.1 hd
    exact hcap i j l (hf.lt_iff_lt.1 (hp_x.lt_iff_lt.1 hab)) (hf.lt_iff_lt.1 (hp_x.lt_iff_lt.1 hbd))
  have hnoCup : ¬c.HasCup (CB + 2) := by
    rintro ⟨f, hf, hcup⟩
    let C := Finset.univ.image (fun i : Fin (CB + 2) => p (f i))
    have hCsub : C ⊆ X := by
      intro q hq; obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hq; exact hp_mem (f i)
    have hfinj : Function.Injective (fun i : Fin (CB + 2) => p (f i)) :=
      fun i j h => hf.injective (hp_x.injective (congrArg (· 0) h))
    have hCcard : C.card = CB + 2 := by rw [Finset.card_image_of_injective _ hfinj, Finset.card_univ, Fintype.card_fin]
    refine hX.noCup C hCsub hCcard ?_
    intro a ha b hb d hd hab hbd
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hb
    obtain ⟨l, -, rfl⟩ := Finset.mem_image.1 hd
    exact hcup i j l (hf.lt_iff_lt.1 (hp_x.lt_iff_lt.1 hab)) (hf.lt_iff_lt.1 (hp_x.lt_iff_lt.1 hbd))
  -- Define the hole vector `h s := decide (s ∉ occ)`
  set occ := Finset.univ.image (ownerIdx c states)
  let h : Nat → Bool := fun s => decide (s ∉ occ)
  have hocc_sub : occ ⊆ Finset.range states.length := by
    intro s hs
    obtain ⟨v, -, rfl⟩ := Finset.mem_image.1 hs
    exact Finset.mem_range.2 (ownerIdx_lt c hnoCap hnoCup hcat v)
  have hocc_card : occ.card = X.card := by
    rw [Finset.card_image_of_injective _ (ownerIdx_inj c hnoCap hnoCup hcat), Finset.card_univ, Fintype.card_fin]
  have hbud : (List.range states.length).countP h ≤ budget := by
    rw [List.countP_eq_length_filter]
    have hfl : ((List.range states.length).filter h).toFinset = Finset.range states.length \ occ := by
      ext s; simp [h]
    have hsd := Finset.card_sdiff_add_card_eq_card hocc_sub
    rw [Finset.card_range, hocc_card] at hsd
    rw [← List.toFinset_card_of_nodup (List.nodup_range.filter _), hfl]
    omega
  have h0 : 0 ∈ occ := Finset.mem_image.2 ⟨⟨0, hpos⟩, Finset.mem_univ _, ownerIdx_zero c hcat hpos⟩
  refine checkTree_sound [0] [] tree htree h hbud ?_ (fun _ hm => absurd hm List.not_mem_nil) List.nodup_nil ?_ ?_
  · intro v hv
    rw [List.mem_singleton.1 hv]
    simp [h, h0]
  · intro r hr
    obtain ⟨rc, hrcm, rfl⟩ := List.mem_map.1 hr
    cases rc with
    | cycle cyc row => exact cycleRow_sound c hG hnoCap hnoCup hnoGon hcat (hrc _ hrcm)
    | baek k1 k2 row => exact baekRow_sound c (by omega) hnoCap hnoCup hnoGon hcat (hrc _ hrcm)
  · intro r hr
    obtain ⟨rc, hrcm, rfl⟩ := List.mem_map.1 hr
    have hck := hrc _ hrcm
    cases rc with
    | cycle cyc row =>
      unfold checkRowCert at hck
      simp only [Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hck
      exact ⟨hck.1.1.1.1.1.2, fun v hv => hck.1.1.1.1.2 v (hck.1.1.1.2 v hv)⟩
    | baek k1 k2 row =>
      unfold checkRowCert at hck
      simp only [Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hck
      exact ⟨hck.1.1.1, hck.1.1.2⟩

end Mirror910
