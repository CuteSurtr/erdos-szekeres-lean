import LeanLB.G.Five
import LeanLB.Geometry
import LeanLB.Statement

/-!
# Fivefold sets and an order-type invariant

* `SameOrderType`: some bijection keeps the orientations of all triples, or reverses all of them.
* `inv`: a number computed from the orientations of a set; `inv_eq`: it does not change under a bijection that keeps them.
* `Dat`: the data of one fivefold set (rows of its file, exact coordinates with certified approximations); `Dat.ok` is a
  Boolean program, `Dat.sound` says what it proves; `Dat.inv_pos`, `Dat.inv_neg` compute the invariants from the data.

The checker and its soundness are those of `LEANLB20261111` (`LeanLB.G`).
-/

namespace SymSets

open ErdosSzekeres LeanLB LeanLB.G Real

/-- `S` and `T` have the same order type up to reflection: a bijection keeps the orientation signs of all triples, or
reverses all of them. -/
def SameOrderType (S T : Finset Point) : Prop :=
  ∃ f : Point → Point, Set.BijOn f S T ∧
    ((∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, SignType.sign (orient (f a) (f b) (f c)) = SignType.sign (orient a b c)) ∨
     (∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, SignType.sign (orient (f a) (f b) (f c)) = -SignType.sign (orient a b c)))

/-! ## The invariant -/

section Invariant
open Classical

variable {α β : Type*}

/-- The number of `r ∈ S` with `o p q r`. -/
noncomputable def lev (o : α → α → α → Prop) (S : Finset α) (p q : α) : ℕ := (S.filter (o p q)).card

/-- A weighted count over the `r ∈ S` with `o p q r`. -/
noncomputable def cc (o : α → α → α → Prop) (S : Finset α) (p q : α) : ℕ := ∑ r ∈ S.filter (o p q), (lev o S p r ^ 3 + 1)

/-- The invariant. -/
noncomputable def inv (o : α → α → α → Prop) (S : Finset α) : ℕ := ∑ p ∈ S, ∑ q ∈ S, cc o S p q ^ 2

theorem inv_eq {o : α → α → α → Prop} {o' : β → β → β → Prop} {S : Finset α} {T : Finset β} {f : α → β}
    (hf : Set.BijOn f S T) (h : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, o a b c ↔ o' (f a) (f b) (f c)) : inv o S = inv o' T := by
  have hm : ∀ a ∈ S, f a ∈ T := fun a ha => hf.mapsTo ha
  have hfm : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S.filter (o a b), f c ∈ T.filter (o' (f a) (f b)) := by
    intro a ha b hb c hc
    rw [Finset.mem_filter] at hc ⊢
    exact ⟨hm c hc.1, (h a ha b hb c hc.1).1 hc.2⟩
  have hfi : ∀ a b, Set.InjOn f (S.filter (o a b)) := fun a b x hx y hy hxy =>
    hf.injOn (Finset.mem_of_mem_filter x hx) (Finset.mem_of_mem_filter y hy) hxy
  have hfs : ∀ a ∈ S, ∀ b ∈ S, Set.SurjOn f (S.filter (o a b)) (T.filter (o' (f a) (f b))) := by
    intro a ha b hb y hy
    rw [Finset.mem_coe, Finset.mem_filter] at hy
    obtain ⟨x, hx, rfl⟩ := hf.surjOn hy.1
    exact ⟨x, by rw [Finset.mem_coe, Finset.mem_filter]; exact ⟨hx, (h a ha b hb x hx).2 hy.2⟩, rfl⟩
  have hlev : ∀ a ∈ S, ∀ b ∈ S, lev o S a b = lev o' T (f a) (f b) := fun a ha b hb =>
    Finset.card_nbij f (hfm a ha b hb) (hfi a b) (hfs a ha b hb)
  have hcc : ∀ a ∈ S, ∀ b ∈ S, cc o S a b = cc o' T (f a) (f b) := fun a ha b hb =>
    Finset.sum_nbij f (hfm a ha b hb) (hfi a b) (hfs a ha b hb)
      (fun c hc => by rw [hlev a ha c (Finset.mem_of_mem_filter c hc)])
  refine Finset.sum_nbij f hm hf.injOn hf.surjOn fun a ha => ?_
  exact Finset.sum_nbij f hm hf.injOn hf.surjOn fun b hb => by rw [hcc a ha b hb]

end Invariant

/-! ## The invariant of a list -/

section ListInv

variable {P : Type}

/-- `lev` of a list. -/
def levL (op : P → P → P → Bool) (L : List P) (p q : P) : ℕ := (L.filter (op p q)).length

/-- `cc` of a list. -/
def ccL (op : P → P → P → Bool) (L : List P) (p q : P) : ℕ :=
  ((L.filter (op p q)).map fun r => levL op L p r ^ 3 + 1).sum

/-- `inv` of a list. -/
def invL (op : P → P → P → Bool) (L : List P) : ℕ := (L.map fun p => (L.map fun q => ccL op L p q ^ 2).sum).sum

open Classical in
theorem invL_eq [DecidableEq P] (op : P → P → P → Bool) {L : List P} (hnd : L.Nodup) :
    invL op L = inv (fun a b c => op a b c = true) L.toFinset := by
  have hlev : ∀ p q, levL op L p q = lev (fun a b c => op a b c = true) L.toFinset p q := by
    intro p q
    unfold levL lev
    rw [← List.toFinset_card_of_nodup (hnd.filter _)]
    congr 1
    ext r
    simp
  have hcc : ∀ p q, ccL op L p q = cc (fun a b c => op a b c = true) L.toFinset p q := by
    intro p q
    unfold ccL cc
    rw [← List.sum_toFinset _ (hnd.filter _)]
    refine Finset.sum_congr (by ext r; simp) fun r _ => by rw [hlev]
  unfold invL inv
  rw [List.sum_toFinset _ hnd]
  congr 1
  refine List.map_congr_left fun p _ => ?_
  rw [List.sum_toFinset _ hnd]
  simp only [hcc]

end ListInv

/-! ## One fivefold set -/

/-- The data of a fivefold set: the rows of its file (`Σ_j w_j ζ^j`), and the exact coordinates with integer approximations
of scale `sc`, translated by `(s0, s1)` and at most `Mx`. -/
structure Dat where
  rows : List (List ℤ)
  L : List (Q × NP)
  s0 : ℤ
  s1 : ℤ
  sc : ℤ
  Mx : ℕ

namespace Dat

variable (d : Dat)

/-- The point set. -/
noncomputable def set : Finset Point := (d.rows.map (cycPoint 5)).toFinset

/-- Certified positive orientation. -/
def op : Q × NP → Q × NP → Q × NP → Bool := opA (8 * d.Mx + 8)

/-- Certified negative orientation. -/
def on (a b c : Q × NP) : Bool := d.op a c b

/-- The check: `n` points, certified approximations, general position, no `B + 2` points in convex position, fivefold. -/
def ok (n B : ℕ) : Bool :=
  Nat.beq d.L.length n && decide (0 < d.sc) && d.L.all (certOK lo5 D5 d.sc d.s0 d.s1 d.Mx) &&
    gpOK d.op (abA 1 (2 + 2 * 1)) d.L && checkAll d.op (abA 1 (2 + 2 * 1)) B d.L &&
    decide (d.L.map Prod.fst = d.rows.map lat5) && d.rows.all fun w => decide (cycShift 5 w ∈ d.rows)

/-- The point of a data entry. -/
noncomputable def pt (p : Q × NP) : Point := embT t5 s5 p.1

variable {d} {n B : ℕ}

theorem ok_parts (h : d.ok n B = true) : d.L.length = n ∧ 0 < d.sc ∧
    (∀ p ∈ d.L, certOK lo5 D5 d.sc d.s0 d.s1 d.Mx p = true) ∧ gpOK d.op (abA 1 (2 + 2 * 1)) d.L = true ∧
    checkAll d.op (abA 1 (2 + 2 * 1)) B d.L = true ∧ d.L.map Prod.fst = d.rows.map lat5 ∧
    ∀ w ∈ d.rows, cycShift 5 w ∈ d.rows := by
  unfold ok at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h
  obtain ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩ := h
  exact ⟨Nat.eq_of_beq_eq_true h1, h2, h3, h4, h5, h6, h7⟩

theorem set_eq (h : d.ok n B = true) : d.set = (d.L.map pt).toFinset := by
  obtain ⟨-, -, -, -, -, hlink, -⟩ := ok_parts h
  have e : d.L.map pt = (d.L.map Prod.fst).map (embT t5 s5) := by rw [List.map_map]; rfl
  unfold set
  rw [e, hlink, List.map_map]
  congr 1
  exact List.map_congr_left fun w _ => cycPoint_five w

theorem op_sound (h : d.ok n B = true) : ∀ a ∈ d.L, ∀ b ∈ d.L, ∀ c ∈ d.L, d.op a b c = true →
    0 < orient (pt a) (pt b) (pt c) := by
  obtain ⟨-, hsc, hcert, -, -, -, -⟩ := ok_parts h
  have hD : (0 : ℤ) < D5 := by unfold D5; norm_num
  have hlo : (0 : ℤ) < lo5 := by unfold lo5; norm_num
  exact fun a ha b hb c hc h' => opA_sound hD hlo hsc s5_pos t5_bounds.1 t5_bounds.2 (hcert a ha) (hcert b hb) (hcert c hc) h'

theorem bridge (h : d.ok n B = true) (hB : 1 ≤ B) (hn : 3 ≤ n) :
    ((d.L.map pt).toFinset).card = d.L.length ∧ GeneralPosition (d.L.map pt).toFinset ∧
      ¬ HasConvexNGon (B + 2) (d.L.map pt).toFinset := by
  obtain ⟨hlen, hsc, hcert, hgp, hchk, -, -⟩ := ok_parts h
  have hD : (0 : ℤ) < D5 := by unfold D5; norm_num
  have hlo : (0 : ℤ) < lo5 := by unfold lo5; norm_num
  exact lowerBound (op := d.op) (ab := abA 1 (2 + 2 * 1)) (B := B) (L := d.L) (φ := pt)
    (hgt := fun p => evT t5 p.1.2 + ((1 : ℕ) : ℝ) * evT t5 p.1.1) (op_sound h) (opA_cyc _)
    (fun p hp q hq h' => abA_sound hD hlo hsc t5_bounds.1 t5_bounds.2 1 (hcert p hp) (hcert q hq) h') hB (by omega) hgp hchk

/-- **Soundness of the check.** -/
theorem sound (h : d.ok n B = true) (hB : 1 ≤ B) (hn : 3 ≤ n) :
    d.set.card = n ∧ GeneralPosition d.set ∧ Invariant (rotAbout 0 (2 * Real.pi / 5)) d.set ∧
      ¬ HasConvexNGon (B + 2) d.set := by
  obtain ⟨hlen, -, -, -, -, -, hclosed⟩ := ok_parts h
  obtain ⟨hc, hg, hne⟩ := bridge h hB hn
  have hinv := invariant_of_rows (f := rotAbout 0 (2 * π / 5)) (P := cycPoint 5) (R := cycShift 5) d.rows
    (fun w => by have := rot_cycPoint 5 (by norm_num) w; push_cast at this; exact this) hclosed
  refine ⟨?_, ?_, hinv, ?_⟩
  · rw [set_eq h, hc, hlen]
  · rw [set_eq h]; exact hg
  · rw [set_eq h]; exact hne

theorem pt_nodup (h : d.ok n B = true) (hB : 1 ≤ B) (hn : 3 ≤ n) : (d.L.map pt).Nodup := by
  have hc := (bridge h hB hn).1
  rw [List.card_toFinset] at hc
  rw [← List.dedup_eq_self]
  exact (List.dedup_sublist _).eq_of_length (by rw [hc, List.length_map])

theorem op_iff (h : d.ok n B = true) : ∀ a ∈ d.L, ∀ b ∈ d.L, ∀ c ∈ d.L,
    (d.op a b c = true ↔ 0 < orient (pt a) (pt b) (pt c)) ∧ (d.on a b c = true ↔ orient (pt a) (pt b) (pt c) < 0) := by
  intro a ha b hb c hc
  obtain ⟨-, -, -, hgp, -, -, -⟩ := ok_parts h
  obtain ⟨-, hdec⟩ := gpOK_sound (op := d.op) (opA_cyc _) d.L hgp
  have hp := op_sound h a ha b hb c hc
  have hq : d.op a c b = true → orient (pt a) (pt b) (pt c) < 0 := fun h' => by
    have := op_sound h a ha c hc b hb h'
    rw [orient_swap] at this
    linarith
  have hdeg : (a = b ∨ a = c ∨ b = c) → orient (pt a) (pt b) (pt c) = 0 := by
    rintro (rfl | rfl | rfl)
    · exact orient_self12 _ _
    · exact orient_self13 _ _
    · exact orient_self23 _ _
  by_cases hne : a = b ∨ a = c ∨ b = c
  · have h0 := hdeg hne
    rw [h0] at hp hq ⊢
    exact ⟨⟨hp, fun h' => absurd h' (lt_irrefl _)⟩, ⟨hq, fun h' => absurd h' (lt_irrefl _)⟩⟩
  · rw [not_or, not_or] at hne
    have hd := hdec a ha b hb c hc hne.1 hne.2.1 hne.2.2
    rw [Bool.or_eq_true] at hd
    refine ⟨⟨hp, fun h' => ?_⟩, ⟨hq, fun h' => ?_⟩⟩
    · exact hd.resolve_right fun h2 => absurd (hq h2) (not_lt.2 h'.le)
    · exact hd.resolve_left fun h1 => absurd (hp h1) (not_lt.2 h'.le)

theorem bijOn (h : d.ok n B = true) (hB : 1 ≤ B) (hn : 3 ≤ n) : Set.BijOn pt (d.L.toFinset : Set (Q × NP)) (d.set : Set Point) := by
  have hnd := pt_nodup h hB hn
  rw [set_eq h]
  refine ⟨fun x hx => ?_, fun x hx y hy hxy => ?_, fun y hy => ?_⟩
  · rw [Finset.mem_coe, List.mem_toFinset] at hx ⊢
    exact List.mem_map_of_mem hx
  · rw [Finset.mem_coe, List.mem_toFinset] at hx hy
    exact List.inj_on_of_nodup_map hnd hx hy hxy
  · rw [Finset.mem_coe, List.mem_toFinset, List.mem_map] at hy
    obtain ⟨x, hx, rfl⟩ := hy
    exact ⟨x, by rw [Finset.mem_coe, List.mem_toFinset]; exact hx, rfl⟩

/-- The invariant of the set, from the data. -/
theorem inv_pos (h : d.ok n B = true) (hB : 1 ≤ B) (hn : 3 ≤ n) :
    inv (fun a b c => 0 < orient a b c) d.set = invL d.op d.L := by
  rw [invL_eq d.op (List.Nodup.of_map pt (pt_nodup h hB hn))]
  refine (inv_eq (bijOn h hB hn) fun a ha b hb c hc => ?_).symm
  rw [List.mem_toFinset] at ha hb hc
  exact (op_iff h a ha b hb c hc).1

/-- The invariant of the mirror image, from the data. -/
theorem inv_neg (h : d.ok n B = true) (hB : 1 ≤ B) (hn : 3 ≤ n) :
    inv (fun a b c => orient a b c < 0) d.set = invL d.on d.L := by
  rw [invL_eq d.on (List.Nodup.of_map pt (pt_nodup h hB hn))]
  refine (inv_eq (bijOn h hB hn) fun a ha b hb c hc => ?_).symm
  rw [List.mem_toFinset] at ha hb hc
  exact (op_iff h a ha b hb c hc).2

end Dat

/-- Different invariants, also against the mirror image, exclude the same order type. -/
theorem not_same {S T : Finset Point} (h1 : inv (fun a b c => 0 < orient a b c) S ≠ inv (fun a b c => 0 < orient a b c) T)
    (h2 : inv (fun a b c => 0 < orient a b c) S ≠ inv (fun a b c => orient a b c < 0) T) : ¬SameOrderType S T := by
  rintro ⟨f, hf, h | h⟩
  · refine h1 (inv_eq hf fun a ha b hb c hc => ?_)
    have := h a ha b hb c hc
    rw [← sign_eq_one_iff, ← sign_eq_one_iff, this]
  · refine h2 (inv_eq hf fun a ha b hb c hc => ?_)
    have := h a ha b hb c hc
    rw [← sign_eq_one_iff, ← sign_eq_neg_one_iff, this, neg_inj]

end SymSets
