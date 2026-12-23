import ErdosSzekeres.Omission.ActualRanks
import ErdosSzekeres.Omission.Subsets
import L13.Boundary
import ES301Rows.Defs

/-!
# `N67Bound` from `N857Bound` via Ferrers word deletion

Proves `N857Bound C → N67Bound (9 * C / 4)` directly on ordered planar configurations
using `L13.WordDeletion.delete_prescribed` and `L13.Boundary.path`, yielding `N67Bound 94`
at `C = 42`. Also provides reusable word-admissibility and cap/cup-exclusion lemmas.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
  ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows

namespace ES8H3

/-- `N(8, 6, 7) ≤ T` on ordered real configurations (no 6-cap, no 7-cup, no convex 8-gon). -/
def N67Bound (T : ℕ) : Prop :=
  ∀ n : ℕ, ∀ c : Configuration n, ¬ c.HasCap 6 → ¬ c.HasCup 7 →
    ¬ HasConvexNGon 8 (Finset.univ.image c.point) → n ≤ T

private theorem impossible_strict_chain {N : ℕ} (r : Fin (N + 1) → ℕ)
    (bounds : ∀ i, 0 < r i ∧ r i ≤ N) (inc : ∀ i : Fin N, r i.castSucc < r i.succ) : False := by
  let f (i : Fin (N + 1)) : Fin N := ⟨r i - 1, by have := bounds i; omega⟩
  have mono : StrictMono f := Fin.strictMono_iff_lt_succ.mpr fun i => by
    change r i.castSucc - 1 < r i.succ - 1
    have := inc i
    have := bounds i.castSucc
    omega
  have := Fintype.card_le_of_injective f mono.injective
  simp at this

theorem cap_free_of_admissible {n A B : ℕ} {c : Configuration n} {s f}
    (h : Admissible (· < ·) (fun u v w : Fin n => c.cup u v w = false)
      (fun u v w : Fin n => c.cup u v w = true) s A B f) : ¬ c.HasCap (A + 2) := by
  rintro ⟨seq, mono, turn⟩
  apply impossible_strict_chain (fun i : Fin (A + 1) => (f (seq i.castSucc) (seq i.succ)).1)
  · intro i
    have e := h.edge (mono i.castSucc_lt_succ)
    exact ⟨e.xpos, e.xbound⟩
  · intro i
    have uv := mono i.castSucc.castSucc_lt_succ
    have vw := mono i.succ.castSucc_lt_succ
    exact h.cap_growth uv vw ((c.cup_false_iff _ _ _ uv vw).mpr
      (turn _ _ _ i.castSucc.castSucc_lt_succ i.succ.castSucc_lt_succ))

theorem cup_free_of_admissible {n A B : ℕ} {c : Configuration n} {s f}
    (h : Admissible (· < ·) (fun u v w : Fin n => c.cup u v w = false)
      (fun u v w : Fin n => c.cup u v w = true) s A B f) : ¬ c.HasCup (B + 2) := by
  rintro ⟨seq, mono, turn⟩
  apply impossible_strict_chain (fun i : Fin (B + 1) => (f (seq i.castSucc) (seq i.succ)).2)
  · intro i
    have e := h.edge (mono i.castSucc_lt_succ)
    exact ⟨e.ypos, e.ybound⟩
  · intro i
    have uv := mono i.castSucc.castSucc_lt_succ
    have vw := mono i.succ.castSucc_lt_succ
    exact h.cup_growth uv vw ((c.cup_true_iff _ _ _).mpr
      (turn _ _ _ i.castSucc.castSucc_lt_succ i.succ.castSucc_lt_succ))

theorem countP_ofFn {N : ℕ} {α : Type*} (f : Fin N → α) (q : α → Bool) :
    (List.ofFn f).countP q = ∑ i, if q (f i) then 1 else 0 := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [List.ofFn_succ, List.countP_cons, Fin.sum_univ_succ, ih]
    omega

theorem list_length_of_counts (s : List Bool) (A B : ℕ)
    (hA : s.count true = A) (hB : s.count false = B) : s.length = A + B := by
  have bits (l : List Bool) : l.count true + l.count false = l.length := by
    induction l with
    | nil => rfl
    | cons a l ih => cases a <;> simp_all <;> omega
  have := bits s
  omega

/-- General slot builder for deleting a prescribed subset of positions with fixed values. -/
def mkSlot {V : Type*} (p : Option Bool) (data : V → Bool) : Slot V :=
  match p with
  | some b => .fixed b
  | none => .keep data

def mkSlots {N : ℕ} {V : Type*} (p : Fin N → Option Bool) (data : V → Fin N → Bool) :
    List (Slot V) :=
  List.ofFn fun k => mkSlot (p k) (fun v => data v k)

theorem word_mkSlots {N : ℕ} {V : Type*} (p : Fin N → Option Bool) (data : V → Fin N → Bool)
    (v : V) (realizes : ∀ k b, p k = some b → data v k = b) :
    word (mkSlots p data) v = List.ofFn (data v) := by
  rw [word, mkSlots, List.map_ofFn]
  congr 1
  funext k
  cases e : p k with
  | none => simp [mkSlot, e, Slot.read, Function.comp_apply]
  | some b => simp [mkSlot, e, Slot.read, Function.comp_apply, realizes k b e]

theorem fixed_mkSlots {N : ℕ} {V : Type*} (p : Fin N → Option Bool) (data : V → Fin N → Bool)
    (z : Bool) :
    fixed (mkSlots p data) z = ∑ k : Fin N, if p k = some z then 1 else 0 := by
  rw [fixed, mkSlots, countP_ofFn]
  apply Finset.sum_congr rfl
  intro k _
  cases h : p k with
  | none => simp [mkSlot, Slot.isFixed]
  | some b => cases b <;> cases z <;> simp [mkSlot, Slot.isFixed]

section N67Proof

variable {n : ℕ}

private noncomputable def inCol (c : Configuration n) (v : Fin n) (i : ℕ) : ℕ := by
  classical
  exact ((Finset.range 6).filter fun y =>
    y = 0 ∨ StateInterface.Incoming (ActualRanks.labels c.cup) v.val (i + 1, y)).max'
    ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩

private theorem inCol_le_five (c : Configuration n) (v : Fin n) (i : ℕ) :
    inCol c v i ≤ 5 := by
  classical
  unfold inCol
  set s := (Finset.range 6).filter fun y =>
    y = 0 ∨ StateInterface.Incoming (ActualRanks.labels c.cup) v.val (i + 1, y)
  have hne : s.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩
  have hm := Finset.max'_mem s hne
  have hr := (Finset.mem_filter.mp hm).1
  exact Nat.lt_succ_iff.mp (Finset.mem_range.mp hr)

private theorem inCol_incoming_iff (c : Configuration n) (v : Fin n) (i y : ℕ)
    (hy1 : 1 ≤ y) (hy5 : y ≤ 5) :
    StateInterface.Incoming (ActualRanks.labels c.cup) v.val (i + 1, y) ↔ y ≤ inCol c v i := by
  classical
  constructor
  · intro h
    unfold inCol
    exact Finset.le_max' _ y (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inr h⟩)
  · intro hle
    unfold inCol at hle
    set s := (Finset.range 6).filter fun y =>
      y = 0 ∨ StateInterface.Incoming (ActualRanks.labels c.cup) v.val (i + 1, y)
    have hne : s.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩
    have hm := Finset.max'_mem s hne
    rcases (Finset.mem_filter.mp hm).2 with h0 | hinc
    · change y ≤ s.max' hne at hle
      omega
    · rcases hinc with ⟨u, huv, h1, h2⟩
      exact ⟨u, huv, h1, le_trans hle h2⟩

private theorem inCol_antitone (c : Configuration n) (v : Fin n) : Antitone (inCol c v) := by
  classical
  intro i j hij
  change inCol c v j ≤ inCol c v i
  unfold inCol
  set sj := (Finset.range 6).filter fun y =>
    y = 0 ∨ StateInterface.Incoming (ActualRanks.labels c.cup) v.val (j + 1, y)
  have hnej : sj.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩
  have hm := Finset.max'_mem sj hnej
  apply Finset.le_max'
  refine Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hm).1, ?_⟩
  rcases (Finset.mem_filter.mp hm).2 with h0 | ⟨u, huv, h1, h2⟩
  · exact Or.inl h0
  · exact Or.inr ⟨u, huv, by omega, h2⟩

private noncomputable def inWord (c : Configuration n) (v : Fin n) : List Bool :=
  L13.Boundary.path 4 5 (inCol c v)

private noncomputable def inBit (c : Configuration n) (v : Fin n) (k : Fin 9) : Bool :=
  (inWord c v).getD k.val false

private theorem inWord_counts (c : Configuration n) (v : Fin n) :
    (inWord c v).count true = 4 ∧ (inWord c v).count false = 5 :=
  L13.Boundary.counts 4 5 (inCol c v) (inCol_antitone c v) (inCol_le_five c v 0)

private theorem inWord_length (c : Configuration n) (v : Fin n) :
    (inWord c v).length = 9 :=
  list_length_of_counts _ 4 5 (inWord_counts c v).1 (inWord_counts c v).2

private theorem inBit_ofFn (c : Configuration n) (v : Fin n) :
    List.ofFn (inBit c v) = inWord c v := by
  apply List.ext_getElem
  · simp [inWord_length]
  · intro k h h'
    simp only [List.getElem_ofFn, inBit, List.getD_eq_getElem _ _ h']

private theorem inWord_admissible (c : Configuration n) (nc : ¬ c.HasCap 6) (nu : ¬ c.HasCup 7) :
    Admissible (· < ·) (fun u v w : Fin n => c.cup u v w = false)
      (fun u v w : Fin n => c.cup u v w = true) (inWord c) 4 5
      (fun u v => ActualRanks.labels c.cup u.val v.val) := by
  have avCap : Avoids n c.cup false 6 :=
    avoids_of_no_cap n 6 c.cup fun h => nc (ListGeometry.hasCap_of_list c h)
  have avCup : Avoids n c.cup true 7 :=
    avoids_of_no_cup n 7 c.cup fun h => nu (ListGeometry.hasCup_of_list c h)
  have inc := ActualRanks.labels_increasing n c.cup
  refine ⟨inWord_counts c, ?_, fun {u v w} uv vw => (inc u.val v.val w.val uv vw w.isLt).1,
    fun {u v w} uv vw => (inc u.val v.val w.val uv vw w.isLt).2⟩
  intro u v uv
  let z := ActualRanks.labels c.cup u.val v.val
  have hc := rank_lt_of_avoids n c.cup false 6 (by omega) avCap u.val v.val uv v.isLt
  have hq := rank_lt_of_avoids n c.cup true 7 (by omega) avCup u.val v.val uv v.isLt
  have cl := (length_bounds (rank_attained c.cup false u.val v.val uv)).1
  have ql := (length_bounds (rank_attained c.cup true u.val v.val uv)).1
  have ha : 0 < z.1 := by simp only [z, ActualRanks.labels]; omega
  have hA : z.1 ≤ 4 := by simp only [z, ActualRanks.labels]; omega
  have hb : 0 < z.2 := by simp only [z, ActualRanks.labels]; omega
  have hB : z.2 ≤ 5 := by simp only [z, ActualRanks.labels]; omega
  have adm := actual_incoming_admissible n c.cup u.val v.val uv v.isLt
  have idx : z.1 - 1 + 1 = z.1 := by omega
  have eq (w : Fin n) : StateInterface.Incoming (ActualRanks.labels c.cup) w.val z ↔
      z.1 ≤ x (inWord c w) (z.1 + 5 - z.2) := by
    rw [inWord, L13.Boundary.cell (inCol_antitone c w) (inCol_le_five c w 0) ha hA hB]
    simpa only [idx, Prod.mk.eta] using inCol_incoming_iff c w (z.1 - 1) z.2 hb hB
  exact ⟨ha, hA, hb, hB, Nat.lt_of_not_ge (fun h => adm.2 ((eq u).mpr h)), (eq v).mp adm.1⟩

private noncomputable def inFibre (c : Configuration n) (t : Fin 9) : Finset (Fin n) := by
  classical exact Finset.univ.filter fun v => inBit c v t = true

private theorem inFibre_card_le {C : ℕ} (hC : N857Bound C) (c : Configuration n)
    (nc : ¬ c.HasCap 6) (nu : ¬ c.HasCup 7)
    (no : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (t : Fin 9) :
    (inFibre c t).card ≤ C := by
  classical
  let S := inFibre c t
  let emb : Fin S.card ↪o Fin n := S.orderEmbOfFin rfl
  let p : Fin 9 → Option Bool := fun k => if k = t then some true else none
  let data (v : Fin S.card) := inBit c (emb v)
  let W := mkSlots p data
  have weq (v : Fin S.card) : word W v = inWord c (emb v) := by
    rw [← inBit_ofFn]
    apply word_mkSlots
    intro k b hk
    by_cases kt : k = t
    · subst kt
      simp only [p, ite_true, Option.some.injEq] at hk
      subst hk
      exact (Finset.mem_filter.mp (S.orderEmbOfFin_mem rfl v)).2
    · simp [p, kt] at hk
  have adm0 := inWord_admissible c nc nu
  have adm : Admissible (· < ·)
      (fun u v w : Fin S.card => (restrict c S).cup u v w = false)
      (fun u v w : Fin S.card => (restrict c S).cup u v w = true)
      (word W) 4 5 (fun u v => ActualRanks.labels c.cup (emb u).val (emb v).val) := by
    refine ⟨fun v => weq v ▸ adm0.counts (emb v), ?_, ?_, ?_⟩
    · intro u v uv
      have eq : word W = fun v => inWord c (emb v) := funext weq
      rw [eq]
      have e := adm0.edge (emb.strictMono uv)
      exact ⟨e.xpos, e.xbound, e.ypos, e.ybound, e.source, e.target⟩
    · intro u v w uv vw turn
      apply adm0.cap_growth (emb.strictMono uv) (emb.strictMono vw)
      simpa only [cup_eq c S u v w u.isLt v.isLt w.isLt, enum_eq S u u.isLt,
        enum_eq S v v.isLt, enum_eq S w w.isLt] using turn
    · intro u v w uv vw turn
      apply adm0.cup_growth (emb.strictMono uv) (emb.strictMono vw)
      simpa only [cup_eq c S u v w u.isLt v.isLt w.isLt, enum_eq S u u.isLt,
        enum_eq S v v.isLt, enum_eq S w w.isLt] using turn
  have reduced := delete_prescribed adm
  have fT : fixed W true = 1 := by
    rw [fixed_mkSlots]
    have : ∀ k : Fin 9, (if p k = some true then 1 else 0) = if k = t then 1 else 0 := by
      intro k; by_cases kt : k = t <;> simp [p, kt]
    simp [this]
  have fF : fixed W false = 0 := by
    rw [fixed_mkSlots]
    have : ∀ k : Fin 9, (if p k = some false then 1 else 0) = 0 := by
      intro k; by_cases kt : k = t <;> simp [p, kt]
    simp [this]
  have noCap5 : ¬ (restrict c S).HasCap 5 := by
    have := cap_free_of_admissible reduced
    rwa [fT] at this
  have noCup7 : ¬ (restrict c S).HasCup 7 := by
    have := cup_free_of_admissible reduced
    rwa [fF] at this
  exact hC S.card (restrict c S) noCap5 noCup7 (restrict_no_octagon c S no)

/-- Nine-face compression: `N(8, 5, 7) ≤ C → N(8, 6, 7) ≤ ⌊9C / 4⌋`. -/
theorem n67_of_n857 {C : ℕ} (hC : N857Bound C) : N67Bound (9 * C / 4) := by
  classical
  intro n c nc nu no
  have sum_eq : ∑ t : Fin 9, (inFibre c t).card = 4 * n := by
    have each (t : Fin 9) : (inFibre c t).card = ∑ v : Fin n, if inBit c v t = true then 1 else 0 := by
      simp [inFibre]
    simp_rw [each]
    rw [Finset.sum_comm]
    have row (v : Fin n) : (∑ t : Fin 9, if inBit c v t = true then 1 else 0) = 4 := by
      have h := countP_ofFn (inBit c v) (· == true)
      rw [inBit_ofFn, ← List.count_eq_countP, (inWord_counts c v).1] at h
      simpa using h.symm
    simp [row, Nat.mul_comm]
  have sum_le : ∑ t : Fin 9, (inFibre c t).card ≤ 9 * C := by
    calc ∑ t : Fin 9, (inFibre c t).card
        ≤ ∑ _t : Fin 9, C := Finset.sum_le_sum fun t _ => inFibre_card_le hC c nc nu no t
      _ = 9 * C := by simp
  omega

/-- Specialization at `C = 42`: `N(8, 5, 7) ≤ 42 → N(8, 6, 7) ≤ 94`. -/
theorem n67_94 (h : N857Bound 42) : N67Bound 94 := n67_of_n857 h

end N67Proof

end ES8H3
