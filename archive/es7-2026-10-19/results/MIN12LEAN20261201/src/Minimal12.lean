import Mathlib.Data.Sign.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# A twelve-element abstract order type that is minimally nonrealizable (RESULTS row C11)

Data of `docs/MINIMAL12_OBSTRUCTION.md`: four tables of integer points define the signs; four comparisons and their images
under a group of order six refute realizability.
-/

namespace Minimal12

/-- The orientation determinant of three points. -/
def det {R : Type*} [CommRing R] (p q r : R × R) : R := (q.1 - p.1) * (r.2 - p.2) - (q.2 - p.2) * (r.1 - p.1)

/-- The four coordinate tables; the table `c` omits the label `c` (entry `(0, 0)`). The labels `0, …, 11` are the labels
`0, 2, 3, 4, 8, 10, 11, 12, 16, 18, 19, 20` of the note. -/
def cols : List (List (ℤ × ℤ)) :=
  [[(0, 0), (32, 7), (-37, 3), (-17, -27), (13, 10), (-16, -30), (7, 33), (1, 29), (2, -17), (-28, 16), (19, -24), (26, -6)],
   [(-12, 14), (0, 0), (-29, -4), (-23, -16), (8, 7), (-14, -36), (3, 29), (-6, 35), (-4, -17), (-10, 40), (13, -25), (22, -20)],
   [(-10, 25), (40, -19), (0, 0), (-66, -7), (25, 11), (-34, -31), (29, 46), (23, 45), (4, -25), (3, 52), (16, -65), (31, -33)],
   [(-20, 5), (24, -3), (-39, -5), (0, 0), (12, 5), (-20, -26), (12, 19), (6, 19), (-8, -20), (-18, 24), (10, -28), (20, -9)]]

/-- The point `i` of the table `c`. -/
def pt (c : ℕ) (i : Fin 12) : ℤ × ℤ := (cols.getD c []).getD i.val (0, 0)

/-- A table that contains the three labels. -/
def colOf (i j k : Fin 12) : ℕ :=
  if i.val ≠ 0 ∧ j.val ≠ 0 ∧ k.val ≠ 0 then 0
  else if i.val ≠ 1 ∧ j.val ≠ 1 ∧ k.val ≠ 1 then 1
  else if i.val ≠ 2 ∧ j.val ≠ 2 ∧ k.val ≠ 2 then 2 else 3

/-- The sign of an integer. -/
def sg (x : ℤ) : SignType := if 0 < x then 1 else if x < 0 then -1 else 0

/-- **The signs.** -/
def chi (i j k : Fin 12) : SignType := sg (det (pt (colOf i j k) i) (pt (colOf i j k) j) (pt (colOf i j k) k))

/-- The threefold symmetry. -/
def tauFun (i : Fin 12) : Fin 12 := i + 8

/-- Its inverse. -/
def tauInv (i : Fin 12) : Fin 12 := i + 4

/-- The threefold symmetry as a permutation. -/
def tau : Equiv.Perm (Fin 12) where
  toFun := tauFun
  invFun := tauInv
  left_inv := by decide
  right_inv := by decide

/-! ## Definitions -/

/-- A uniform acyclic rank-three chirotope (an abstract order type) on `n` labels. -/
structure AbstractOrderType {n : ℕ} (χ : Fin n → Fin n → Fin n → SignType) : Prop where
  swap : ∀ i j k, χ j i k = -χ i j k
  cyc : ∀ i j k, χ j k i = χ i j k
  unif : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → χ i j k ≠ 0
  /-- The three terms of a Grassmann–Plücker relation do not have one common sign. -/
  gp : ∀ a b c d e, [a, b, c, d, e].Nodup → ∀ s : SignType, s ≠ 0 →
    ¬(χ a b c * χ a d e = s ∧ -(χ a b d * χ a c e) = s ∧ χ a b e * χ a c d = s)
  /-- No positive circuit. -/
  acyclic : ∀ a b c d, [a, b, c, d].Nodup → ∀ s : SignType, s ≠ 0 →
    ¬(χ b c d = s ∧ -χ a c d = s ∧ χ a b d = s ∧ -χ a b c = s)

/-- Points of the real plane with the given signs on the labels outside `V`. -/
def RealizableOff {n : ℕ} (χ : Fin n → Fin n → Fin n → SignType) (V : Fin n → Prop) : Prop :=
  ∃ P : Fin n → ℝ × ℝ, ∀ i j k, ¬V i → ¬V j → ¬V k → i ≠ j → i ≠ k → j ≠ k →
    SignType.sign (det (P i) (P j) (P k)) = χ i j k

/-- Realizability over the reals. -/
def Realizable {n : ℕ} (χ : Fin n → Fin n → Fin n → SignType) : Prop := RealizableOff χ fun _ => False

/-- No label of `s` lies inside the triangle of three others. -/
def AbstractConvex {n : ℕ} (χ : Fin n → Fin n → Fin n → SignType) (s : Finset (Fin n)) : Prop :=
  ∀ a ∈ s, ∀ b ∈ s, ∀ c ∈ s, ∀ d ∈ s, [a, b, c, d].Nodup → ¬(χ a b c = χ a c d ∧ χ a c d = χ a d b)

/-! ## The deletions are realizable -/

/-- The table with the omitted label `v % 4`, relabelled. -/
def rel (v i : Fin 12) : ℤ × ℤ :=
  if v.val < 4 then pt v.val i else if v.val < 8 then pt (v.val - 4) (tauFun i) else pt (v.val - 8) (tauInv i)

theorem del_check : ∀ v i j k : Fin 12, i ≠ v → j ≠ v → k ≠ v →
    sg (det (rel v i) (rel v j) (rel v k)) = chi i j k := by decide +kernel

theorem chi_tau : ∀ i j k : Fin 12, chi (tauFun i) (tauFun j) (tauFun k) = chi i j k := by decide +kernel

theorem chi_unif : ∀ i j k : Fin 12, i ≠ j → i ≠ k → j ≠ k → chi i j k ≠ 0 := by decide +kernel

theorem sg_eq (x : ℤ) : SignType.sign ((x : ℤ) : ℝ) = sg x := by
  unfold sg
  split
  · rename_i h
    exact sign_pos (by exact_mod_cast h)
  · split
    · rename_i h
      exact sign_neg (by exact_mod_cast h)
    · have h0 : x = 0 := by omega
      rw [h0]; simp

/-- The real point of an integer point. -/
def toR (p : ℤ × ℤ) : ℝ × ℝ := (p.1, p.2)

theorem det_toR (p q r : ℤ × ℤ) : det (toR p) (toR q) (toR r) = ((det p q r : ℤ) : ℝ) := by
  simp only [det, toR]
  push_cast
  ring

theorem deletion (v : Fin 12) : RealizableOff chi fun i => i = v := by
  refine ⟨fun i => toR (rel v i), fun i j k hi hj hk _ _ _ => ?_⟩
  rw [det_toR, sg_eq, del_check v i j k hi hj hk]

/-! ## The axioms, from the realizations of the deletions -/

theorem sg_mul (x y : ℤ) : sg (x * y) = sg x * sg y := by
  have h : ((sg (x * y) : SignType)) = SignType.sign ((x * y : ℤ) : ℝ) := (sg_eq _).symm
  rw [h, Int.cast_mul, sign_mul, sg_eq, sg_eq]

theorem sg_neg (x : ℤ) : sg (-x) = -sg x := by
  rw [← sg_eq, ← sg_eq, Int.cast_neg, Left.sign_neg]

theorem sg_one {x : ℤ} : sg x = 1 ↔ 0 < x := by
  unfold sg
  split
  · simp_all
  · split
    · simp_all
    · simp_all

theorem sg_neg_one {x : ℤ} : sg x = -1 ↔ x < 0 := by
  unfold sg
  split
  · rename_i h
    constructor
    · intro h'; exact absurd h' (by decide)
    · intro h'; omega
  · split
    · simp_all
    · rename_i h1 h2
      constructor
      · intro h'; exact absurd h' (by decide)
      · intro h'; omega

theorem sum_zero_signs {x y z : ℤ} (h : x + y + z = 0) (s : SignType) (hs : s ≠ 0) :
    ¬(sg x = s ∧ sg y = s ∧ sg z = s) := by
  rintro ⟨h1, h2, h3⟩
  cases s
  · exact hs rfl
  · rw [show SignType.neg = -1 from rfl, sg_neg_one] at *; omega
  · rw [show SignType.pos = 1 from rfl, sg_one] at *; omega

theorem four_zero_signs {x y z w : ℤ} (h : x + y + z + w = 0) (s : SignType) (hs : s ≠ 0) :
    ¬(sg x = s ∧ sg y = s ∧ sg z = s ∧ sg w = s) := by
  rintro ⟨h1, h2, h3, h4⟩
  cases s
  · exact hs rfl
  · rw [show SignType.neg = -1 from rfl, sg_neg_one] at *; omega
  · rw [show SignType.pos = 1 from rfl, sg_one] at *; omega

/-- Some label is none of five given ones. -/
theorem exists_other (a b c d e : Fin 12) : ∃ v : Fin 12, a ≠ v ∧ b ≠ v ∧ c ≠ v ∧ d ≠ v ∧ e ≠ v := by
  have h : ({a, b, c, d, e} : Finset (Fin 12)).card < (Finset.univ : Finset (Fin 12)).card := by
    refine lt_of_le_of_lt Finset.card_le_five ?_
    rw [Finset.card_univ, Fintype.card_fin]; norm_num
  obtain ⟨v, -, hv⟩ := Finset.exists_mem_notMem_of_card_lt_card h
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hv
  exact ⟨v, fun h => hv.1 h.symm, fun h => hv.2.1 h.symm, fun h => hv.2.2.1 h.symm, fun h => hv.2.2.2.1 h.symm,
    fun h => hv.2.2.2.2 h.symm⟩

theorem chi_eq {v i j k : Fin 12} (hi : i ≠ v) (hj : j ≠ v) (hk : k ≠ v) :
    chi i j k = sg (det (rel v i) (rel v j) (rel v k)) := (del_check v i j k hi hj hk).symm

theorem abstract : AbstractOrderType chi where
  swap := fun i j k => by
    obtain ⟨v, hi, hj, hk, -, -⟩ := exists_other i j k k k
    rw [chi_eq hj hi hk, chi_eq hi hj hk, ← sg_neg]
    congr 1; simp only [det]; ring
  cyc := fun i j k => by
    obtain ⟨v, hi, hj, hk, -, -⟩ := exists_other i j k k k
    rw [chi_eq hj hk hi, chi_eq hi hj hk]
    congr 1; simp only [det]; ring
  unif := chi_unif
  gp := fun a b c d e _ s hs => by
    obtain ⟨v, ha, hb, hc, hd, he⟩ := exists_other a b c d e
    rw [chi_eq ha hb hc, chi_eq ha hd he, chi_eq ha hb hd, chi_eq ha hc he, chi_eq ha hb he, chi_eq ha hc hd, ← sg_mul,
      ← sg_mul, ← sg_mul, ← sg_neg]
    refine sum_zero_signs ?_ s hs
    simp only [det]; ring
  acyclic := fun a b c d _ s hs => by
    obtain ⟨v, ha, hb, hc, hd, -⟩ := exists_other a b c d d
    rw [chi_eq hb hc hd, chi_eq ha hc hd, chi_eq ha hb hd, chi_eq ha hb hc, ← sg_neg, ← sg_neg]
    refine four_zero_signs ?_ s hs
    simp only [det]; ring

/-! ## No abstract convex seven -/

/-- The label `a` lies inside the triangle `b, c, d`. -/
def insideB (a b c d : Fin 12) : Bool := decide (chi a b c = chi a c d) && decide (chi a c d = chi a d b)

/-- The interior-point circuits `(a; b, c, d)`. -/
def circ : List (Fin 12 × Fin 12 × Fin 12 × Fin 12) :=
  [
   (0, 1, 2, 7), (0, 1, 2, 9), (0, 1, 3, 7), (0, 1, 3, 9), (0, 2, 4, 7), (0, 2, 4, 9), (0, 2, 5, 7), (0, 2, 5,
   9), (0, 2, 6, 7), (0, 2, 6, 9), (0, 2, 7, 8), (0, 2, 7, 10), (0, 2, 7, 11), (0, 2, 8, 9), (0, 2, 9, 10), (0,
   2, 9, 11), (0, 3, 4, 7), (0, 3, 4, 9), (0, 3, 5, 7), (0, 3, 5, 9), (0, 3, 6, 7), (0, 3, 6, 9), (0, 3, 7, 8),
   (0, 3, 7, 10), (0, 3, 7, 11), (0, 3, 8, 9), (0, 3, 9, 10), (0, 3, 9, 11), (3, 0, 2, 5), (3, 1, 2, 5), (3, 2,
   4, 5), (3, 2, 5, 6), (3, 2, 5, 7), (3, 2, 5, 8), (3, 2, 5, 9), (3, 2, 5, 10), (3, 2, 5, 11), (4, 0, 1, 6), (4,
   0, 1, 7), (4, 0, 6, 11), (4, 0, 7, 11), (4, 1, 2, 6), (4, 1, 2, 7), (4, 1, 3, 6), (4, 1, 3, 7), (4, 1, 5, 6),
   (4, 1, 5, 7), (4, 1, 6, 8), (4, 1, 6, 9), (4, 1, 6, 10), (4, 1, 7, 8), (4, 1, 7, 9), (4, 1, 7, 10), (4, 2, 6,
   11), (4, 2, 7, 11), (4, 3, 6, 11), (4, 3, 7, 11), (4, 5, 6, 11), (4, 5, 7, 11), (4, 6, 8, 11), (4, 6, 9, 11),
   (4, 6, 10, 11), (4, 7, 8, 11), (4, 7, 9, 11), (4, 7, 10, 11), (7, 0, 6, 9), (7, 1, 6, 9), (7, 2, 6, 9), (7, 3,
   6, 9), (7, 4, 6, 9), (7, 5, 6, 9), (7, 6, 8, 9), (7, 6, 9, 10), (7, 6, 9, 11), (8, 0, 3, 10), (8, 0, 3, 11),
   (8, 0, 5, 10), (8, 0, 5, 11), (8, 1, 3, 10), (8, 1, 3, 11), (8, 1, 5, 10), (8, 1, 5, 11), (8, 2, 3, 10), (8,
   2, 3, 11), (8, 2, 5, 10), (8, 2, 5, 11), (8, 3, 4, 10), (8, 3, 4, 11), (8, 3, 6, 10), (8, 3, 6, 11), (8, 3, 7,
   10), (8, 3, 7, 11), (8, 3, 9, 10), (8, 3, 9, 11), (8, 4, 5, 10), (8, 4, 5, 11), (8, 5, 6, 10), (8, 5, 6, 11),
   (8, 5, 7, 10), (8, 5, 7, 11), (8, 5, 9, 10), (8, 5, 9, 11), (11, 0, 1, 10), (11, 1, 2, 10), (11, 1, 3, 10),
   (11, 1, 4, 10), (11, 1, 5, 10), (11, 1, 6, 10), (11, 1, 7, 10), (11, 1, 8, 10), (11, 1, 9, 10)]

/-- Four distinct labels. -/
def dist4 (a b c d : Fin 12) : Bool := a != b && a != c && a != d && b != c && b != d && c != d

theorem circ_all : (circ.all fun t => dist4 t.1 t.2.1 t.2.2.1 t.2.2.2 && insideB t.1 t.2.1 t.2.2.1 t.2.2.2) = true := by
  decide +kernel

theorem circ_ok : ∀ t ∈ circ, [t.1, t.2.1, t.2.2.1, t.2.2.2].Nodup ∧ insideB t.1 t.2.1 t.2.2.1 t.2.2.2 = true := by
  intro t ht
  have h := List.all_eq_true.1 circ_all t ht
  rw [Bool.and_eq_true] at h
  refine ⟨?_, h.2⟩
  have h1 := h.1
  simp only [dist4, Bool.and_eq_true, bne_iff_ne, ne_eq] at h1
  simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or, not_false_eq_true, List.nodup_nil, and_true]
  exact ⟨⟨h1.1.1.1.1.1, h1.1.1.1.1.2, h1.1.1.1.2⟩, ⟨h1.1.1.2, h1.1.2⟩, h1.2⟩

/-- Some circuit lies in the list. -/
def hit (l : List ℕ) : Bool :=
  circ.any fun t => l.contains t.1.val && l.contains t.2.1.val && l.contains t.2.2.1.val && l.contains t.2.2.2.val

/-- All choices of `k` more labels below `f` hit a circuit. -/
def allHit : ℕ → ℕ → List ℕ → Bool
  | _, 0, l => hit l
  | 0, _ + 1, _ => true
  | f + 1, k + 1, l => allHit f k (f :: l) && allHit f (k + 1) l

theorem allHit_sound : ∀ (f k : ℕ) (l : List ℕ) (s : Finset ℕ), allHit f k l = true → (∀ x ∈ s, x < f) → s.card = k →
    ∃ l' : List ℕ, (∀ x, x ∈ l' ↔ x ∈ s ∨ x ∈ l) ∧ hit l' = true
  | f, 0, l, s, h, _, hc => by
    rw [Finset.card_eq_zero] at hc
    refine ⟨l, fun x => by simp [hc], ?_⟩
    cases f <;> simpa [allHit] using h
  | 0, k + 1, l, s, _, hs, hc => by
    have : s = ∅ := Finset.eq_empty_of_forall_notMem fun x hx => absurd (hs x hx) (Nat.not_lt_zero x)
    rw [this] at hc
    simp at hc
  | f + 1, k + 1, l, s, h, hs, hc => by
    simp only [allHit, Bool.and_eq_true] at h
    by_cases hf : f ∈ s
    · obtain ⟨l', h1, h2⟩ := allHit_sound f k (f :: l) (s.erase f) h.1
        (fun x hx => by
          have h3 := hs x (Finset.mem_of_mem_erase hx)
          have h4 := Finset.ne_of_mem_erase hx
          omega)
        (by rw [Finset.card_erase_of_mem hf, hc]; rfl)
      refine ⟨l', fun x => ?_, h2⟩
      rw [h1, Finset.mem_erase, List.mem_cons]
      by_cases hx : x = f
      · subst hx; simp [hf]
      · simp [hx]
    · obtain ⟨l', h1, h2⟩ := allHit_sound f (k + 1) l s h.2
        (fun x hx => by
          have h3 := hs x hx
          have h4 : x ≠ f := fun h => hf (h ▸ hx)
          omega) hc
      exact ⟨l', h1, h2⟩

theorem all_hit : allHit 12 7 [] = true := by decide +kernel

theorem no_seven (s : Finset (Fin 12)) (hs : s.card = 7) : ¬AbstractConvex chi s := by
  intro hc
  obtain ⟨l, hl, hh⟩ := allHit_sound 12 7 [] (s.map Fin.valEmbedding) all_hit
    (fun x hx => by
      obtain ⟨y, -, rfl⟩ := Finset.mem_map.1 hx
      exact y.isLt) (by rw [Finset.card_map, hs])
  have hmem : ∀ i : Fin 12, i.val ∈ l → i ∈ s := fun i hi => by
    rcases (hl i.val).1 hi with h | h
    · obtain ⟨y, hy, hyi⟩ := Finset.mem_map.1 h
      rwa [← Fin.ext (show y.val = i.val from hyi)]
    · simp at h
  simp only [hit, List.any_eq_true, Bool.and_eq_true, List.contains_iff_mem] at hh
  obtain ⟨t, ht, ⟨⟨ha, hb⟩, hc'⟩, hd⟩ := hh
  obtain ⟨hn, hi⟩ := circ_ok t ht
  simp only [insideB, Bool.and_eq_true, decide_eq_true_eq] at hi
  exact hc t.1 (hmem _ ha) t.2.1 (hmem _ hb) t.2.2.1 (hmem _ hc') t.2.2.2 (hmem _ hd) hn hi

/-! ## Nonrealizability: 24 comparisons whose product is a contradiction -/

/-- The code of the sorted triple. -/
def key (i j k : Fin 12) : ℕ :=
  if i.val < j.val then
    if j.val < k.val then (i.val * 12 + j.val) * 12 + k.val
    else if i.val < k.val then (i.val * 12 + k.val) * 12 + j.val else (k.val * 12 + i.val) * 12 + j.val
  else if i.val < k.val then (j.val * 12 + i.val) * 12 + k.val
  else if j.val < k.val then (j.val * 12 + k.val) * 12 + i.val else (k.val * 12 + j.val) * 12 + i.val

/-- A comparison: the labels `a, b, c, d, e` of a Grassmann–Plücker relation, the term of the minority sign and a smaller
term. -/
def rows : List (Fin 12 × Fin 12 × Fin 12 × Fin 12 × Fin 12 × Fin 3 × Fin 3) :=
  [
   (0, 1, 2, 3, 7, 1, 2), (0, 10, 9, 7, 3, 1, 2), (8, 9, 10, 11, 3, 1, 2), (4, 2, 1, 11, 7, 1, 2), (4, 5, 6, 7,
   11, 1, 2), (8, 6, 5, 3, 11, 1, 2), (1, 2, 9, 10, 11, 1, 2), (10, 9, 2, 1, 11, 1, 2), (9, 10, 5, 6, 7, 1, 2),
   (2, 1, 6, 5, 3, 1, 2), (5, 6, 1, 2, 3, 1, 2), (6, 5, 10, 9, 7, 1, 2), (1, 4, 7, 9, 11, 2, 0), (10, 8, 3, 2,
   11, 2, 0), (9, 0, 3, 5, 7, 2, 0), (2, 0, 7, 6, 3, 2, 0), (5, 8, 11, 1, 3, 2, 0), (6, 4, 11, 10, 7, 2, 0), (3,
   0, 1, 2, 10, 2, 0), (7, 0, 10, 9, 1, 2, 0), (11, 8, 9, 10, 6, 2, 0), (11, 4, 2, 1, 5, 2, 0), (7, 4, 5, 6, 2,
   2, 0), (3, 8, 6, 5, 9, 2, 0)]

/-- The two triples of a term. -/
def trip (a b c d e : Fin 12) : Fin 3 → (Fin 12 × Fin 12 × Fin 12) × (Fin 12 × Fin 12 × Fin 12)
  | 0 => ((a, b, c), (a, d, e))
  | 1 => ((a, b, d), (a, c, e))
  | 2 => ((a, b, e), (a, c, d))

/-- The sign of a term. -/
def sgn (a b c d e : Fin 12) (w : Fin 3) : SignType :=
  let t := trip a b c d e w
  let s := chi t.1.1 t.1.2.1 t.1.2.2 * chi t.2.1 t.2.2.1 t.2.2.2
  if w = 1 then -s else s

/-- The keys of a term. -/
def keys (a b c d e : Fin 12) (w : Fin 3) : List ℕ :=
  let t := trip a b c d e w
  [key t.1.1 t.1.2.1 t.1.2.2, key t.2.1 t.2.2.1 t.2.2.2]

/-- Five distinct labels. -/
def dist5 (a b c d e : Fin 12) : Bool := dist4 a b c d && a != e && b != e && c != e && d != e

/-- The five labels of a comparison are distinct, its first term has the sign opposite to the two others. -/
def rowOk (r : Fin 12 × Fin 12 × Fin 12 × Fin 12 × Fin 12 × Fin 3 × Fin 3) : Bool :=
  dist5 r.1 r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2.1 && r.2.2.2.2.2.1 != r.2.2.2.2.2.2 &&
    ([0, 1, 2] : List (Fin 3)).all fun w => w == r.2.2.2.2.2.1 ||
      sgn r.1 r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2.1 w != sgn r.1 r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2.1 r.2.2.2.2.2.1

theorem rows_ok : (rows.all rowOk) = true := by decide +kernel

/-- The keys of the larger terms. -/
def bigKeys : List ℕ := rows.flatMap fun r => keys r.1 r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2.1 r.2.2.2.2.2.1

/-- The keys of the smaller terms. -/
def smallKeys : List ℕ := rows.flatMap fun r => keys r.1 r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2.1 r.2.2.2.2.2.2

theorem rows_cancel : bigKeys.Perm smallKeys := by decide +kernel

/-! ### The real part -/

/-- The label of a number. -/
def lab (m : ℕ) : Fin 12 := ⟨m % 12, Nat.mod_lt _ (by norm_num)⟩

/-- The logarithm of the absolute determinant of the triple with a given key. -/
noncomputable def G (P : Fin 12 → ℝ × ℝ) (n : ℕ) : ℝ :=
  Real.log |det (P (lab (n / 144))) (P (lab (n / 12))) (P (lab n))|

theorem G_code (P : Fin 12 → ℝ × ℝ) (x y z : Fin 12) :
    G P ((x.val * 12 + y.val) * 12 + z.val) = Real.log |det (P x) (P y) (P z)| := by
  have hx := x.isLt
  have hy := y.isLt
  have hz := z.isLt
  have h1 : lab (((x.val * 12 + y.val) * 12 + z.val) / 144) = x := Fin.ext (by simp only [lab]; omega)
  have h2 : lab (((x.val * 12 + y.val) * 12 + z.val) / 12) = y := Fin.ext (by simp only [lab]; omega)
  have h3 : lab ((x.val * 12 + y.val) * 12 + z.val) = z := Fin.ext (by simp only [lab]; omega)
  rw [G, h1, h2, h3]

theorem abs_swap (p q r : ℝ × ℝ) : |det q p r| = |det p q r| := by
  rw [show det q p r = -det p q r by simp only [det]; ring, abs_neg]

theorem abs_cyc (p q r : ℝ × ℝ) : |det q r p| = |det p q r| := by
  rw [show det q r p = det p q r by simp only [det]; ring]

theorem G_key (P : Fin 12 → ℝ × ℝ) (i j k : Fin 12) : G P (key i j k) = Real.log |det (P i) (P j) (P k)| := by
  unfold key
  split_ifs
  · rw [G_code]
  · rw [G_code, ← abs_cyc (P i) (P k) (P j), abs_swap, ← abs_cyc, ← abs_cyc, ← abs_cyc]
  · rw [G_code, abs_cyc (P k) (P i) (P j)]
  · rw [G_code, abs_swap]
  · rw [G_code, ← abs_cyc (P i) (P j) (P k)]
  · rw [G_code, abs_swap, abs_cyc (P i) (P j) (P k)]

/-- A term of the Grassmann–Plücker relation. -/
noncomputable def T (P : Fin 12 → ℝ × ℝ) (a b c d e : Fin 12) (w : Fin 3) : ℝ :=
  let t := trip a b c d e w
  let x := det (P t.1.1) (P t.1.2.1) (P t.1.2.2) * det (P t.2.1) (P t.2.2.1) (P t.2.2.2)
  if w = 1 then -x else x

theorem T_zero (P : Fin 12 → ℝ × ℝ) (a b c d e : Fin 12) :
    T P a b c d e 0 = det (P a) (P b) (P c) * det (P a) (P d) (P e) := by
  simp only [T, trip]
  rw [if_neg (by decide)]

theorem T_one (P : Fin 12 → ℝ × ℝ) (a b c d e : Fin 12) :
    T P a b c d e 1 = -(det (P a) (P b) (P d) * det (P a) (P c) (P e)) := by
  simp only [T, trip]
  rw [if_pos (by decide)]

theorem T_two (P : Fin 12 → ℝ × ℝ) (a b c d e : Fin 12) :
    T P a b c d e 2 = det (P a) (P b) (P e) * det (P a) (P c) (P d) := by
  simp only [T, trip]
  rw [if_neg (by decide)]

theorem T_sum (P : Fin 12 → ℝ × ℝ) (a b c d e : Fin 12) : T P a b c d e 0 + T P a b c d e 1 + T P a b c d e 2 = 0 := by
  rw [T_zero, T_one, T_two]
  simp only [det]
  ring

theorem neg_ne {s : SignType} (h : s ≠ 0) : -s ≠ 0 := by revert h; cases s <;> decide

theorem three_lt (t : Fin 3 → ℝ) (hsum : t 0 + t 1 + t 2 = 0) {mi o : Fin 3} (hmo : mi ≠ o)
    (hp : ∀ w, w ≠ mi → 0 < t w) : t o < -t mi := by
  obtain rfl | rfl | rfl : mi = 0 ∨ mi = 1 ∨ mi = 2 := by fin_cases mi <;> simp
  · have a := hp 1 (by decide)
    have b := hp 2 (by decide)
    obtain rfl | rfl : o = 1 ∨ o = 2 := by fin_cases o <;> simp_all
    all_goals linarith
  · have a := hp 0 (by decide)
    have b := hp 2 (by decide)
    obtain rfl | rfl : o = 0 ∨ o = 2 := by fin_cases o <;> simp_all
    all_goals linarith
  · have a := hp 0 (by decide)
    have b := hp 1 (by decide)
    obtain rfl | rfl : o = 0 ∨ o = 1 := by fin_cases o <;> simp_all
    all_goals linarith

section
variable {P : Fin 12 → ℝ × ℝ}
  (hP : ∀ i j k : Fin 12, i ≠ j → i ≠ k → j ≠ k → SignType.sign (det (P i) (P j) (P k)) = chi i j k)
include hP

theorem T_sign {a b c d e : Fin 12} (h : dist5 a b c d e = true) (w : Fin 3) :
    SignType.sign (T P a b c d e w) = sgn a b c d e w := by
  simp only [dist5, dist4, Bool.and_eq_true, bne_iff_ne, ne_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨hab, hac⟩, had⟩, hbc⟩, hbd⟩, hcd⟩, hae⟩, hbe⟩, hce⟩, hde⟩ := h
  fin_cases w
  · simp only [T, sgn, trip, Fin.zero_eta, Fin.isValue, zero_ne_one, if_false, sign_mul]
    rw [hP a b c hab hac hbc, hP a d e had hae hde]
  · simp only [T, sgn, trip, Fin.mk_one, Fin.isValue, if_true, Left.sign_neg, sign_mul]
    rw [hP a b d hab had hbd, hP a c e hac hae hce]
  · simp only [T, sgn, trip, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, if_false, sign_mul]
    rw [hP a b e hab hae hbe, hP a c d hac had hcd]

theorem T_ne {a b c d e : Fin 12} (h : dist5 a b c d e = true) (w : Fin 3) : T P a b c d e w ≠ 0 := by
  intro h0
  have h1 := T_sign hP h w
  rw [h0, sign_zero] at h1
  simp only [dist5, dist4, Bool.and_eq_true, bne_iff_ne, ne_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨hab, hac⟩, had⟩, hbc⟩, hbd⟩, hcd⟩, hae⟩, hbe⟩, hce⟩, hde⟩ := h
  have key : sgn a b c d e w ≠ 0 := by
    fin_cases w
    · simp only [sgn, trip, Fin.zero_eta, Fin.isValue, zero_ne_one, if_false]
      exact mul_ne_zero (chi_unif a b c hab hac hbc) (chi_unif a d e had hae hde)
    · simp only [sgn, trip, Fin.mk_one, Fin.isValue, if_true]
      exact neg_ne (mul_ne_zero (chi_unif a b d hab had hbd) (chi_unif a c e hac hae hce))
    · simp only [sgn, trip, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, if_false]
      exact mul_ne_zero (chi_unif a b e hab hae hbe) (chi_unif a c d hac had hcd)
  exact key h1.symm

omit hP in
theorem log_T (a b c d e : Fin 12) (w : Fin 3) (hne : T P a b c d e w ≠ 0) :
    Real.log |T P a b c d e w| = ((keys a b c d e w).map (G P)).sum := by
  have h : |T P a b c d e w| = |det (P (trip a b c d e w).1.1) (P (trip a b c d e w).1.2.1) (P (trip a b c d e w).1.2.2)| *
      |det (P (trip a b c d e w).2.1) (P (trip a b c d e w).2.2.1) (P (trip a b c d e w).2.2.2)| := by
    rw [← abs_mul]
    simp only [T]
    split
    · rw [abs_neg]
    · rfl
  have hne' := abs_ne_zero.2 hne
  rw [h] at hne'
  rw [h, Real.log_mul (left_ne_zero_of_mul hne') (right_ne_zero_of_mul hne')]
  simp only [keys, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero, G_key]

/-- A comparison. -/
theorem row_lt {a b c d e : Fin 12} {mi o : Fin 3} (h : dist5 a b c d e = true) (hmo : mi ≠ o)
    (hs : ∀ w : Fin 3, w ≠ mi → sgn a b c d e w ≠ sgn a b c d e mi) :
    ((keys a b c d e o).map (G P)).sum < ((keys a b c d e mi).map (G P)).sum := by
  have hn := T_ne hP h
  rw [← log_T a b c d e o (hn o), ← log_T a b c d e mi (hn mi)]
  refine Real.log_lt_log (abs_pos.2 (hn o)) ?_
  have hsum := T_sum P a b c d e
  have hopp : ∀ w : Fin 3, w ≠ mi → (0 < T P a b c d e w ↔ T P a b c d e mi < 0) := by
    intro w hw
    have h1 := hs w hw
    rw [← T_sign hP h w, ← T_sign hP h mi] at h1
    rcases lt_or_gt_of_ne (hn w) with hw0 | hw0 <;> rcases lt_or_gt_of_ne (hn mi) with hm0 | hm0
    · rw [sign_neg hw0, sign_neg hm0] at h1; exact absurd rfl h1
    · constructor <;> intro <;> linarith
    · constructor <;> intro <;> assumption
    · rw [sign_pos hw0, sign_pos hm0] at h1; exact absurd rfl h1
  have hneg : ∀ w : Fin 3, w ≠ mi → (T P a b c d e w < 0 ↔ 0 < T P a b c d e mi) := by
    intro w hw
    have h1 := hopp w hw
    rcases lt_or_gt_of_ne (hn w) with hw0 | hw0 <;> rcases lt_or_gt_of_ne (hn mi) with hm0 | hm0
    · exact absurd (h1.2 hm0) (by linarith)
    · exact ⟨fun _ => hm0, fun _ => hw0⟩
    · constructor <;> intro <;> linarith
    · exact absurd (h1.1 hw0) (by linarith)
  rcases lt_or_gt_of_ne (hn mi) with hm | hm
  · have hp : ∀ w : Fin 3, w ≠ mi → 0 < T P a b c d e w := fun w hw => (hopp w hw).2 hm
    rw [abs_of_neg hm, abs_of_pos (hp o (Ne.symm hmo))]
    exact three_lt (T P a b c d e) hsum hmo hp
  · have hp : ∀ w : Fin 3, w ≠ mi → T P a b c d e w < 0 := fun w hw => (hneg w hw).2 hm
    rw [abs_of_pos hm, abs_of_neg (hp o (Ne.symm hmo))]
    have h1 := three_lt (fun w => -T P a b c d e w) (by linarith) hmo fun w hw => by linarith [hp w hw]
    linarith

end

theorem sum_flatMap_lt {α : Type*} (g : ℕ → ℝ) (f f' : α → List ℕ) : ∀ l : List α, l ≠ [] →
    (∀ r ∈ l, ((f r).map g).sum < ((f' r).map g).sum) → ((l.flatMap f).map g).sum < ((l.flatMap f').map g).sum
  | [], h, _ => absurd rfl h
  | [r], _, h => by simpa using h r (by simp)
  | r :: r' :: l, _, h => by
    have h1 := h r (by simp)
    have h2 := sum_flatMap_lt g f f' (r' :: l) (by simp) fun x hx => h x (List.mem_cons_of_mem _ hx)
    rw [List.flatMap_cons, List.flatMap_cons (f := f'), List.map_append, List.map_append, List.sum_append, List.sum_append]
    exact add_lt_add h1 h2

/-- **Not realizable over the reals.** -/
theorem not_realizable : ¬Realizable chi := by
  rintro ⟨P, hP⟩
  have hP' : ∀ i j k : Fin 12, i ≠ j → i ≠ k → j ≠ k → SignType.sign (det (P i) (P j) (P k)) = chi i j k :=
    fun i j k h1 h2 h3 => hP i j k (fun h => h) (fun h => h) (fun h => h) h1 h2 h3
  have hlt : (smallKeys.map (G P)).sum < (bigKeys.map (G P)).sum := by
    refine sum_flatMap_lt (G P) _ _ rows (by simp [rows]) fun r hr => ?_
    have h := List.all_eq_true.1 rows_ok r hr
    simp only [rowOk, Bool.and_eq_true, bne_iff_ne, ne_eq, List.all_eq_true] at h
    refine row_lt hP' h.1.1 h.1.2 fun w hw => ?_
    have h3 := h.2 w (by fin_cases w <;> simp)
    simp only [Bool.or_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at h3
    exact h3.resolve_left hw
  have heq := (rows_cancel.map (G P)).sum_eq
  linarith

/-! ## A convex six and the theorem -/

/-- The outer layer. -/
def six : List (Fin 12) := [1, 6, 9, 2, 5, 10]

theorem six_all : (six.all fun a => six.all fun b => six.all fun c => six.all fun d =>
    !(dist4 a b c d) || !(insideB a b c d)) = true := by decide +kernel

theorem six_convex : AbstractConvex chi six.toFinset := by
  intro a ha b hb c hc d hd hn hi
  rw [List.mem_toFinset] at ha hb hc hd
  have h := List.all_eq_true.1 (List.all_eq_true.1 (List.all_eq_true.1 (List.all_eq_true.1 six_all a ha) b hb) c hc) d hd
  simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or, not_false_eq_true, List.nodup_nil,
    and_true] at hn
  obtain ⟨⟨h1, h2, h3⟩, ⟨h4, h5⟩, h6⟩ := hn
  rw [Bool.or_eq_true, Bool.not_eq_true', Bool.not_eq_true'] at h
  rcases h with h | h
  · have : dist4 a b c d = true := by simp [dist4, h1, h2, h3, h4, h5, h6]
    rw [this] at h; exact absurd h (by simp)
  · have : insideB a b c d = true := by simp [insideB, hi.1, hi.2]
    rw [this] at h; exact absurd h (by simp)

/-- **RESULTS row C11.** The signs `chi` form a uniform acyclic rank-three chirotope on twelve labels with a free threefold
symmetry; it is not realizable over the reals, every deletion of one label is realizable; some six labels are in abstract
convex position and no seven are. -/
theorem minimal12 : AbstractOrderType chi ∧
    ((tau ^ 3 = 1 ∧ ∀ i, tau i ≠ i) ∧ ∀ i j k, chi (tau i) (tau j) (tau k) = chi i j k) ∧
    ¬Realizable chi ∧ (∀ v, RealizableOff chi fun i => i = v) ∧
    (∃ s : Finset (Fin 12), s.card = 6 ∧ AbstractConvex chi s) ∧
    ∀ s : Finset (Fin 12), s.card = 7 → ¬AbstractConvex chi s :=
  ⟨abstract, ⟨⟨by decide, by decide⟩, chi_tau⟩, not_realizable, deletion, ⟨six.toFinset, by decide, six_convex⟩, no_seven⟩

end Minimal12
