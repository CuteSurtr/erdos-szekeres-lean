import Typed.Interval

/-!
# The count for interval rows

Row number `p < R` has its own kill sets `KV p`, `KY p`, a family `F p` with capacity `cap p` and a multiplier `y p`.
`Hits p t`: the type `t` is not dead and some word of the family fits. `Cover t g`: different rows that hit `t` have multipliers of
sum `≥ g`. `bound_of_cover`: if for every possible type `t` the covers of `t` and of its mirror type, the rows (B3), (B4),
`|L| ≤ |K|`, `|L| ≤ |V|` and the slack of the outgoing word reach `D2`, the certificate bounds the number of points.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.Typed

variable {n : ℕ}

/-- The type of the point in the mirror image. -/
def PType.mir (t : PType) : PType := ⟨t.o, t.i, t.ks, t.k⟩

theorem ptype_mir (c : Configuration n) (kd kd' : Fin n → Kind) (v : Fin n) :
    ptype (horizReflect c) kd' kd v.rev = (ptype c kd kd' v).mir := by
  simp only [ptype, PType.mir, inWord_mirror, rootWord_mirror, Fin.rev_rev]

structure Rows where
  /-- number of rows -/
  R : ℕ
  KV : ℕ → Cls → Prop
  KY : ℕ → Cls → Prop
  F : ℕ → List ℕ → Bool
  cap : ℕ → ℕ
  y : ℕ → ℕ

namespace Rows

/-- Every family has its capacity in all labelled systems of the root box. -/
def Ok (X : Rows) : Prop := ∀ p < X.R, Valid 5 6 (X.F p) (X.cap p)

def Hits (X : Rows) (p : ℕ) (t : PType) : Prop :=
  ¬ Dead condV condY (X.KV p) (X.KY p) t ∧ ∃ w, Fits condV condY Cls.lb (X.KV p) (X.KY p) t w ∧ X.F p w = true

def Cover (X : Rows) (t : PType) (g : ℕ) : Prop := ∃ S : Finset ℕ, (∀ p ∈ S, p < X.R ∧ X.Hits p t) ∧ g ≤ ∑ p ∈ S, X.y p

open Classical in
/-- Everything that the rows give a type. -/
noncomputable def tot (X : Rows) (t : PType) : ℕ := ∑ p ∈ Finset.range X.R, if X.Hits p t then X.y p else 0

theorem Cover.le {X : Rows} {t : PType} {g : ℕ} (h : X.Cover t g) : g ≤ X.tot t := by
  classical
  obtain ⟨S, hS, hg⟩ := h
  refine hg.trans ?_
  rw [tot, ← Finset.sum_filter]
  exact Finset.sum_le_sum_of_subset fun p hp => Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (hS p hp).1, (hS p hp).2⟩

theorem sum_tot {X : Rows} (hX : X.Ok) {c : Configuration n} (nc : ¬ c.HasCap 7)
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) {kd kd' : Fin n → Kind} (t : Typing c kd)
    (t' : Typing (horizReflect c) kd') : ∑ v, X.tot (ptype c kd kd' v) ≤ ∑ p ∈ Finset.range X.R, X.y p * X.cap p := by
  classical
  simp only [tot]
  rw [Finset.sum_comm]
  refine Finset.sum_le_sum fun p hp => ?_
  have h := interval_row (real_classes nc oct t t') oct (X.KV p) (X.KY p) (weight_of_valid (hX p (Finset.mem_range.mp hp)))
    (g := fun v => if X.Hits p (ptype c kd kd' v) then 1 else 0) fun v => by
      by_cases hv : X.Hits p (ptype c kd kd' v)
      · obtain ⟨hd, w, hw, hF⟩ := hv
        exact .inr ⟨hd, w, hw, by simp only [hF, cond_true]; split <;> simp⟩
      · exact .inl (if_neg hv)
  calc ∑ v, (if X.Hits p (ptype c kd kd' v) then X.y p else 0)
      = X.y p * ∑ v, (if X.Hits p (ptype c kd kd' v) then 1 else 0) := by
        rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun v _ => by split <;> simp
    _ ≤ X.y p * X.cap p := Nat.mul_le_mul_left _ h

end Rows

/-- A bound for the number of lock points of a set plus the number of lock points of its mirror image. -/
def LockSum (q : ℕ) : Prop := ∀ (n : ℕ) (c : Configuration n) (nc : ¬ c.HasCap 7)
  (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (nc' : ¬ (horizReflect c).HasCap 7)
  (oct' : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect c).point)),
  (lockSet c nc oct).card + (lockSet (horizReflect c) nc' oct').card ≤ q

/-- 1 for a lock point. -/
def Kind.lk : Kind → ℕ
  | .L => 1
  | _ => 0

theorem sum_lk {kd : Fin n → Kind} {L : Finset (Fin n)} (h : ∀ v, kd v = .L ↔ v ∈ L) : ∑ v, (kd v).lk = L.card := by
  classical
  have e (v) : (kd v).lk = if v ∈ L then 1 else 0 := by
    by_cases hv : v ∈ L
    · rw [(h v).mpr hv, if_pos hv]; rfl
    · rw [if_neg hv]; have := (h v).not.mpr hv; cases hk : kd v <;> simp_all [Kind.lk]
  simp [e]

/-- **The count for interval rows.** `A` carries the multipliers of the rows on types only (`A.sys` is not used). `z` is the
multiplier of an optional row on lock points; with `z = 0` nothing about them is assumed. -/
theorem bound_of_cover {A : Side} {X : Rows} (hX : X.Ok) {z q : ℕ} (hL : z = 0 ∨ LockSum q) {C D2 S N : ℕ} (hC : ∑ p ∈ Finset.range X.R, X.y p * X.cap p ≤ C)
    {sl : List ℕ → ℕ} (hS : ((words 5 6).map sl).sum ≤ S)
    (pt : ∀ t : PType, IsWord 5 6 t.i → IsWord 5 6 t.o → compat t.i t.o = true → kindOK t.k t.i t.o = true →
      kindOK t.ks t.o t.i = true → ∃ g g', X.Cover t g ∧ X.Cover t.mir g' ∧
        D2 + 2 * A.M ≤ (g + (A.ext t.k t.o + z * t.k.lk)) + (g' + (A.ext t.ks t.i + z * t.ks.lk)) + sl t.o)
    (num : 2 * (C + 54 * A.yI + 94 * A.yY) + z * q + S < (N + 1) * D2)
    (h66 : N66Bound 54) (h67 : N67Bound 94) : AsymmetricBound N := by
  classical
  intro n c nc oct
  have nc' : ¬ (horizReflect c).HasCap 7 := fun h => nc ((horizReflect_hasCap_iff c).mp h)
  have oct' := horizReflect_no_gon c oct
  obtain ⟨kd, t, l1⟩ := typing_lock c nc oct h66 h67
  obtain ⟨kd', t', l2⟩ := typing_lock (horizReflect c) nc' oct' h66 h67
  have l3 : z * ∑ v, (kd v).lk + z * ∑ v, (kd' v).lk ≤ z * q := by
    rw [sum_lk l1, sum_lk l2, ← Nat.mul_add]
    rcases hL with rfl | hL
    · simp
    · exact Nat.mul_le_mul_left _ (hL n c nc oct nc' oct')
  rw [← Equiv.sum_comp Fin.revPerm fun v => (kd' v).lk] at l3
  simp only [Fin.revPerm_apply] at l3
  have r1 := (X.sum_tot hX nc oct t t').trans hC
  have r2 := (X.sum_tot hX nc' oct' t' (by rw [horizReflect_horizReflect]; exact t)).trans hC
  rw [← Equiv.sum_comp Fin.revPerm] at r2
  simp only [Fin.revPerm_apply, ptype_mir] at r2
  have e1 := sum_ext A t
  have e2 := sum_ext A t'
  rw [← Equiv.sum_comp Fin.revPerm] at e2
  simp only [Fin.revPerm_apply, rootWord_mirror] at e2
  have s3 : ∑ v, sl (rootWord c v) ≤ S := (sum_words (root_system c nc oct) sl).trans hS
  have point (v : Fin n) : D2 + 2 * A.M ≤ (X.tot (ptype c kd kd' v) + (A.ext (kd v) (rootWord c v) + z * (kd v).lk)) +
      (X.tot (ptype c kd kd' v).mir + (A.ext (kd' v.rev) (inWord c v) + z * (kd' v.rev).lk)) + sl (rootWord c v) := by
    obtain ⟨g, g', hg, hg', h⟩ := pt (ptype c kd kd' v) (isWord_rootWord _ _) (isWord_rootWord _ _) (compat_ok c nc oct v)
      (t.ok v) (by have := t'.ok v.rev; rwa [inWord_mirror, rootWord_mirror] at this)
    have a := hg.le
    have b := hg'.le
    simp only [ptype] at a b h ⊢
    omega
  have total := Finset.sum_le_sum fun v (_ : v ∈ Finset.univ) => point v
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    smul_eq_mul] at total
  have fin : n * D2 < (N + 1) * D2 := by
    have e : n * (2 * A.M) = n * A.M + n * A.M := by ring
    omega
  have := Nat.lt_of_mul_lt_mul_right fin
  omega

end TwoCase.Typed

#print axioms TwoCase.Typed.bound_of_cover
