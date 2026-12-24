import Wide.Cover
import Split.Edges
import Split.RowsH5

/-!
# The count for interval rows with any list of classes

The text of `Wide.Cover`, with a general system of classes `G : Sys ε` instead of the 345 classes. `G.Real`: every point set without a
7-cap and without a convex octagon has edge classes in `G` whose labels obey rule H5 (for split classes these are `real_split` and
`Wide.real_h5`). So a capacity may use H5 (`ValidH 1`); a capacity without the rule is one with it (`Valid.validH`).
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3 TwoCase.Typed

namespace TwoCase.Split

variable {n : ℕ} {ε : Type}

/-- Classes with their conditions on the types of the first and the second point and their labels. -/
structure Sys (ε : Type) where
  V : ε → PType → Prop
  Y : ε → PType → Prop
  lb : ε → ℕ × ℕ

theorem h5_congr {c : Configuration n} {f g : Fin n → Fin n → ℕ × ℕ} (h : ∀ u v, u < v → g u v = f u v) (H : H5 c f) : H5 c g :=
  fun x y z xy yz => by rw [h y z yz, h x z (xy.trans yz)]; exact H x y z xy yz

def Sys.Real (G : Sys ε) : Prop := ∀ {n : ℕ} (c : Configuration n) {nc oct nc' oct'} {kd kd' : Fin n → Kind}, Wide.Sets c nc oct kd →
  Wide.Sets (horizReflect c) nc' oct' kd' → ∃ cl, Classes c (ptype c kd kd') cl G.V G.Y G.lb ∧ H5 c fun u v => G.lb (cl u v)

structure Rows (G : Sys ε) where
  /-- number of rows -/
  R : ℕ
  KV : ℕ → ε → Prop
  KY : ℕ → ε → Prop
  F : ℕ → List ℕ → Bool
  cap : ℕ → ℕ
  y : ℕ → ℕ

namespace Rows

variable {G : Sys ε}

/-- Every family has its capacity in all labelled systems of the root box that obey H5. -/
def Ok (X : Rows G) : Prop := ∀ p < X.R, ValidH 1 5 6 (X.F p) (X.cap p)

def Hits (X : Rows G) (p : ℕ) (t : PType) : Prop :=
  ¬ Dead G.V G.Y (X.KV p) (X.KY p) t ∧ ∃ w, Fits G.V G.Y G.lb (X.KV p) (X.KY p) t w ∧ X.F p w = true

def Cover (X : Rows G) (t : PType) (g : ℕ) : Prop := ∃ S : Finset ℕ, (∀ p ∈ S, p < X.R ∧ X.Hits p t) ∧ g ≤ ∑ p ∈ S, X.y p

open Classical in
/-- Everything that the rows give a type. -/
noncomputable def tot (X : Rows G) (t : PType) : ℕ := ∑ p ∈ Finset.range X.R, if X.Hits p t then X.y p else 0

theorem Cover.le {X : Rows G} {t : PType} {g : ℕ} (h : X.Cover t g) : g ≤ X.tot t := by
  classical
  obtain ⟨S, hS, hg⟩ := h
  refine hg.trans ?_
  rw [tot, ← Finset.sum_filter]
  exact Finset.sum_le_sum_of_subset fun p hp => Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (hS p hp).1, (hS p hp).2⟩

theorem sum_tot (hG : G.Real) {X : Rows G} (hX : X.Ok) {c : Configuration n} (nc : ¬ c.HasCap 7)
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) {nc' oct'} {kd kd' : Fin n → Kind} (t : Wide.Sets c nc oct kd)
    (t' : Wide.Sets (horizReflect c) nc' oct' kd') : ∑ v, X.tot (ptype c kd kd' v) ≤ ∑ p ∈ Finset.range X.R, X.y p * X.cap p := by
  classical
  obtain ⟨cl, H, h5⟩ := hG c t t'
  simp only [tot]
  rw [Finset.sum_comm]
  refine Finset.sum_le_sum fun p hp => ?_
  have h := interval_rowX H h5 oct (X.KV p) (X.KY p) (weight_of_validX (hX p (Finset.mem_range.mp hp)))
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

/-- **The count for interval rows.** `A` carries the multipliers of the rows on types only (`A.sys` is not used). `z` is the
multiplier of an optional row on lock points; with `z = 0` nothing about them is assumed. -/
theorem bound_of_cover {G : Sys ε} (hG : G.Real) {A : Side} {X : Rows G} (hX : X.Ok) {z q : ℕ} (hL : z = 0 ∨ LockSum q) {C D2 S N : ℕ} (hC : ∑ p ∈ Finset.range X.R, X.y p * X.cap p ≤ C)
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
  obtain ⟨kd, T⟩ := Wide.sets_exists c nc oct h66 h67
  obtain ⟨kd', T'⟩ := Wide.sets_exists (horizReflect c) nc' oct' h66 h67
  have t := T.ty
  have t' := T'.ty
  have hcc : horizReflect (horizReflect c) = c := horizReflect_horizReflect c
  have l3 : z * ∑ v, (kd v).lk + z * ∑ v, (kd' v).lk ≤ z * q := by
    rw [sum_lk T.L, sum_lk T'.L, ← Nat.mul_add]
    rcases hL with rfl | hL
    · simp
    · exact Nat.mul_le_mul_left _ (hL n c nc oct nc' oct')
  rw [← Equiv.sum_comp Fin.revPerm fun v => (kd' v).lk] at l3
  simp only [Fin.revPerm_apply] at l3
  have r1 := (X.sum_tot hG hX nc oct T T').trans hC
  have r2 := (X.sum_tot hG hX nc' oct' T' (T.cast hcc (by rwa [hcc]) (by rwa [hcc]))).trans hC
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

end TwoCase.Split

#print axioms TwoCase.Split.bound_of_cover
